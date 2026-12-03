package com.swd3emozillaonline.providers.downloads;

import android.content.ContentValues;
import android.content.Context;
import android.net.http.AndroidHttpClient;
import android.os.FileUtils;
import android.os.PowerManager;
import android.os.Process;
import android.text.TextUtils;
import android.util.Log;
import android.util.Pair;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.SyncFailedException;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.Locale;
import org.apache.http.Header;
import org.apache.http.HttpResponse;
import org.apache.http.client.methods.HttpGet;

/* JADX INFO: loaded from: classes.dex */
public class DownloadThread extends Thread {
    private Context mContext;
    private DownloadInfo mInfo;
    private SystemFacade mSystemFacade;

    public DownloadThread(Context context, SystemFacade systemFacade, DownloadInfo info) {
        this.mContext = context;
        this.mSystemFacade = systemFacade;
        this.mInfo = info;
    }

    private String userAgent() {
        String userAgent = this.mInfo.mUserAgent;
        if (userAgent == null) {
            return Constants.DEFAULT_USER_AGENT;
        }
        return userAgent;
    }

    private static class State {
        public String mFilename;
        public String mMimeType;
        public String mNewUri;
        public String mRequestUri;
        public FileOutputStream mStream;
        public boolean mCountRetry = false;
        public int mRetryAfter = 0;
        public int mRedirectCount = 0;
        public boolean mGotData = false;

        public State(DownloadInfo info) {
            this.mMimeType = DownloadThread.sanitizeMimeType(info.mMimeType);
            this.mRequestUri = info.mUri;
            this.mFilename = info.mFileName;
        }
    }

    private static class InnerState {
        public int mBytesNotified;
        public int mBytesSoFar;
        public boolean mContinuingDownload;
        public String mHeaderContentDisposition;
        public String mHeaderContentLength;
        public String mHeaderContentLocation;
        public String mHeaderETag;
        public long mTimeLastNotification;

        private InnerState() {
            this.mBytesSoFar = 0;
            this.mContinuingDownload = false;
            this.mBytesNotified = 0;
            this.mTimeLastNotification = 0L;
        }

        /* synthetic */ InnerState(InnerState innerState) {
            this();
        }
    }

    private class StopRequest extends Throwable {
        private static final long serialVersionUID = 1;
        public int mFinalStatus;

        public StopRequest(int finalStatus, String message) {
            super(message);
            this.mFinalStatus = finalStatus;
        }

        public StopRequest(int finalStatus, String message, Throwable throwable) {
            super(message, throwable);
            this.mFinalStatus = finalStatus;
        }
    }

    private class RetryDownload extends Throwable {
        private static final long serialVersionUID = 1;

        private RetryDownload() {
        }

        /* synthetic */ RetryDownload(DownloadThread downloadThread, RetryDownload retryDownload) {
            this();
        }
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        Process.setThreadPriority(10);
        State state = new State(this.mInfo);
        AndroidHttpClient client = null;
        PowerManager.WakeLock wakeLock = null;
        try {
            try {
                PowerManager pm = (PowerManager) this.mContext.getSystemService("power");
                PowerManager.WakeLock wakeLock2 = pm.newWakeLock(1, Constants.TAG);
                wakeLock2.acquire();
                if (Constants.LOGV) {
                    Log.v(Constants.TAG, "initiating download for " + this.mInfo.mUri);
                }
                AndroidHttpClient client2 = AndroidHttpClient.newInstance(userAgent(), this.mContext);
                boolean finished = false;
                while (!finished) {
                    Log.i(Constants.TAG, "Initiating request for download " + this.mInfo.mId);
                    HttpGet request = new HttpGet(state.mRequestUri);
                    try {
                        executeDownload(state, client2, request);
                        finished = true;
                        request.abort();
                    } catch (RetryDownload e) {
                        request.abort();
                    } catch (Throwable th) {
                        request.abort();
                        throw th;
                    }
                }
                if (Constants.LOGV) {
                    Log.v(Constants.TAG, "download completed for " + this.mInfo.mUri);
                }
                finalizeDestinationFile(state);
                if (wakeLock2 != null) {
                    wakeLock2.release();
                }
                if (client2 != null) {
                    client2.close();
                }
                cleanupDestination(state, 200);
                notifyDownloadCompleted(200, state.mCountRetry, state.mRetryAfter, state.mGotData, state.mFilename, state.mNewUri, state.mMimeType);
                this.mInfo.mHasActiveThread = false;
            } catch (StopRequest error) {
                Log.w(Constants.TAG, "Aborting request for download " + this.mInfo.mId + ": " + error.getMessage());
                int finalStatus = error.mFinalStatus;
                if (0 != 0) {
                    wakeLock.release();
                }
                if (0 != 0) {
                    client.close();
                }
                cleanupDestination(state, finalStatus);
                notifyDownloadCompleted(finalStatus, state.mCountRetry, state.mRetryAfter, state.mGotData, state.mFilename, state.mNewUri, state.mMimeType);
                this.mInfo.mHasActiveThread = false;
            } catch (Throwable ex) {
                Log.w(Constants.TAG, "Exception for id " + this.mInfo.mId + ": " + ex);
                if (0 != 0) {
                    wakeLock.release();
                }
                if (0 != 0) {
                    client.close();
                }
                cleanupDestination(state, 491);
                notifyDownloadCompleted(491, state.mCountRetry, state.mRetryAfter, state.mGotData, state.mFilename, state.mNewUri, state.mMimeType);
                this.mInfo.mHasActiveThread = false;
            }
        } catch (Throwable th2) {
            if (0 != 0) {
                wakeLock.release();
            }
            if (0 != 0) {
                client.close();
            }
            cleanupDestination(state, 491);
            notifyDownloadCompleted(491, state.mCountRetry, state.mRetryAfter, state.mGotData, state.mFilename, state.mNewUri, state.mMimeType);
            this.mInfo.mHasActiveThread = false;
            throw th2;
        }
    }

    private void executeDownload(State state, AndroidHttpClient client, HttpGet request) throws RetryDownload, StopRequest {
        InnerState innerState = new InnerState(null);
        byte[] data = new byte[4096];
        setupDestinationFile(state, innerState);
        addRequestHeaders(innerState, request);
        checkConnectivity(state);
        HttpResponse response = sendRequest(state, client, request);
        handleExceptionalStatus(state, innerState, response);
        if (Constants.LOGV) {
            Log.v(Constants.TAG, "received response for " + this.mInfo.mUri);
        }
        processResponseHeaders(state, innerState, response);
        InputStream entityStream = openResponseEntity(state, response);
        transferData(state, innerState, data, entityStream);
    }

    private void checkConnectivity(State state) throws StopRequest {
        int networkUsable = this.mInfo.checkCanUseNetwork();
        if (networkUsable != 1) {
            int status = 195;
            if (networkUsable == 3) {
                status = 196;
                this.mInfo.notifyPauseDueToSize(true);
            } else if (networkUsable == 4) {
                status = 196;
                this.mInfo.notifyPauseDueToSize(false);
            }
            throw new StopRequest(status, this.mInfo.getLogMessageForNetworkError(networkUsable));
        }
    }

    private void transferData(State state, InnerState innerState, byte[] data, InputStream entityStream) throws StopRequest {
        while (true) {
            int bytesRead = readFromResponse(state, innerState, data, entityStream);
            if (bytesRead == -1) {
                handleEndOfStream(state, innerState);
                return;
            }
            state.mGotData = true;
            writeDataToDestination(state, data, bytesRead);
            innerState.mBytesSoFar += bytesRead;
            reportProgress(state, innerState);
            if (Constants.LOGVV) {
                Log.v(Constants.TAG, "downloaded " + innerState.mBytesSoFar + " for " + this.mInfo.mUri);
            }
            checkPausedOrCanceled(state);
        }
    }

    private void finalizeDestinationFile(State state) throws Throwable {
        FileUtils.setPermissions(state.mFilename, 420, -1, -1);
        syncDestination(state);
    }

    private void cleanupDestination(State state, int finalStatus) {
        closeDestination(state);
        if (state.mFilename != null && Downloads.isStatusError(finalStatus)) {
            new File(state.mFilename).delete();
            state.mFilename = null;
        }
    }

    private void syncDestination(State state) throws Throwable {
        FileOutputStream downloadedFileStream = null;
        try {
            try {
                FileOutputStream downloadedFileStream2 = new FileOutputStream(state.mFilename, true);
                try {
                    downloadedFileStream2.getFD().sync();
                    if (downloadedFileStream2 != null) {
                        try {
                            downloadedFileStream2.close();
                            downloadedFileStream = downloadedFileStream2;
                        } catch (IOException ex) {
                            Log.w(Constants.TAG, "IOException while closing synced file: ", ex);
                            downloadedFileStream = downloadedFileStream2;
                        } catch (RuntimeException ex2) {
                            Log.w(Constants.TAG, "exception while closing file: ", ex2);
                            downloadedFileStream = downloadedFileStream2;
                        }
                    } else {
                        downloadedFileStream = downloadedFileStream2;
                    }
                } catch (FileNotFoundException e) {
                    ex = e;
                    downloadedFileStream = downloadedFileStream2;
                    Log.w(Constants.TAG, "file " + state.mFilename + " not found: " + ex);
                    if (downloadedFileStream != null) {
                        try {
                            downloadedFileStream.close();
                        } catch (IOException ex3) {
                            Log.w(Constants.TAG, "IOException while closing synced file: ", ex3);
                        } catch (RuntimeException ex4) {
                            Log.w(Constants.TAG, "exception while closing file: ", ex4);
                        }
                    }
                } catch (SyncFailedException e2) {
                    ex = e2;
                    downloadedFileStream = downloadedFileStream2;
                    Log.w(Constants.TAG, "file " + state.mFilename + " sync failed: " + ex);
                    if (downloadedFileStream != null) {
                        try {
                            downloadedFileStream.close();
                        } catch (IOException ex5) {
                            Log.w(Constants.TAG, "IOException while closing synced file: ", ex5);
                        } catch (RuntimeException ex6) {
                            Log.w(Constants.TAG, "exception while closing file: ", ex6);
                        }
                    }
                } catch (IOException e3) {
                    ex = e3;
                    downloadedFileStream = downloadedFileStream2;
                    Log.w(Constants.TAG, "IOException trying to sync " + state.mFilename + ": " + ex);
                    if (downloadedFileStream != null) {
                        try {
                            downloadedFileStream.close();
                        } catch (IOException ex7) {
                            Log.w(Constants.TAG, "IOException while closing synced file: ", ex7);
                        } catch (RuntimeException ex8) {
                            Log.w(Constants.TAG, "exception while closing file: ", ex8);
                        }
                    }
                } catch (RuntimeException e4) {
                    ex = e4;
                    downloadedFileStream = downloadedFileStream2;
                    Log.w(Constants.TAG, "exception while syncing file: ", ex);
                    if (downloadedFileStream != null) {
                        try {
                            downloadedFileStream.close();
                        } catch (IOException ex9) {
                            Log.w(Constants.TAG, "IOException while closing synced file: ", ex9);
                        } catch (RuntimeException ex10) {
                            Log.w(Constants.TAG, "exception while closing file: ", ex10);
                        }
                    }
                } catch (Throwable th) {
                    th = th;
                    downloadedFileStream = downloadedFileStream2;
                    if (downloadedFileStream != null) {
                        try {
                            downloadedFileStream.close();
                        } catch (IOException ex11) {
                            Log.w(Constants.TAG, "IOException while closing synced file: ", ex11);
                        } catch (RuntimeException ex12) {
                            Log.w(Constants.TAG, "exception while closing file: ", ex12);
                        }
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (FileNotFoundException e5) {
            ex = e5;
        } catch (SyncFailedException e6) {
            ex = e6;
        } catch (IOException e7) {
            ex = e7;
        } catch (RuntimeException e8) {
            ex = e8;
        }
    }

    private void closeDestination(State state) {
        try {
            if (state.mStream != null) {
                state.mStream.close();
                state.mStream = null;
            }
        } catch (IOException ex) {
            if (Constants.LOGV) {
                Log.v(Constants.TAG, "exception when closing the file after download : " + ex);
            }
        }
    }

    private void checkPausedOrCanceled(State state) throws StopRequest {
        synchronized (this.mInfo) {
            if (this.mInfo.mControl == 1) {
                throw new StopRequest(193, "download paused by owner");
            }
        }
        if (this.mInfo.mStatus == 490) {
            throw new StopRequest(490, "download canceled");
        }
    }

    private void reportProgress(State state, InnerState innerState) {
        long now = this.mSystemFacade.currentTimeMillis();
        if (innerState.mBytesSoFar - innerState.mBytesNotified > 4096 && now - innerState.mTimeLastNotification > Constants.MIN_PROGRESS_TIME) {
            ContentValues values = new ContentValues();
            values.put(Downloads.COLUMN_CURRENT_BYTES, Integer.valueOf(innerState.mBytesSoFar));
            this.mContext.getContentResolver().update(this.mInfo.getAllDownloadsUri(), values, null, null);
            innerState.mBytesNotified = innerState.mBytesSoFar;
            innerState.mTimeLastNotification = now;
        }
    }

    private void writeDataToDestination(State state, byte[] data, int bytesRead) throws StopRequest {
        try {
            if (state.mStream == null) {
                state.mStream = new FileOutputStream(state.mFilename, true);
            }
            state.mStream.write(data, 0, bytesRead);
            if (this.mInfo.mDestination == 0) {
                closeDestination(state);
            }
        } catch (IOException ex) {
            if (!Helpers.isExternalMediaMounted()) {
                throw new StopRequest(499, "external media not mounted while writing destination file");
            }
            long availableBytes = Helpers.getAvailableBytes(Helpers.getFilesystemRoot(state.mFilename));
            if (availableBytes < bytesRead) {
                throw new StopRequest(498, "insufficient space while writing destination file", ex);
            }
            throw new StopRequest(492, "while writing destination file: " + ex.toString(), ex);
        }
    }

    private void handleEndOfStream(State state, InnerState innerState) throws StopRequest {
        ContentValues values = new ContentValues();
        values.put(Downloads.COLUMN_CURRENT_BYTES, Integer.valueOf(innerState.mBytesSoFar));
        if (innerState.mHeaderContentLength == null) {
            values.put(Downloads.COLUMN_TOTAL_BYTES, Integer.valueOf(innerState.mBytesSoFar));
        }
        this.mContext.getContentResolver().update(this.mInfo.getAllDownloadsUri(), values, null, null);
        boolean lengthMismatched = (innerState.mHeaderContentLength == null || innerState.mBytesSoFar == Integer.parseInt(innerState.mHeaderContentLength)) ? false : true;
        if (lengthMismatched) {
            if (cannotResume(innerState)) {
                throw new StopRequest(489, "mismatched content length");
            }
            throw new StopRequest(getFinalStatusForHttpError(state), "closed socket before end of file");
        }
    }

    private boolean cannotResume(InnerState innerState) {
        return innerState.mBytesSoFar > 0 && !this.mInfo.mNoIntegrity && innerState.mHeaderETag == null;
    }

    private int readFromResponse(State state, InnerState innerState, byte[] data, InputStream entityStream) throws StopRequest {
        try {
            return entityStream.read(data);
        } catch (IOException ex) {
            logNetworkState();
            ContentValues values = new ContentValues();
            values.put(Downloads.COLUMN_CURRENT_BYTES, Integer.valueOf(innerState.mBytesSoFar));
            this.mContext.getContentResolver().update(this.mInfo.getAllDownloadsUri(), values, null, null);
            if (cannotResume(innerState)) {
                String message = "while reading response: " + ex.toString() + ", can't resume interrupted download with no ETag";
                throw new StopRequest(489, message, ex);
            }
            throw new StopRequest(getFinalStatusForHttpError(state), "while reading response: " + ex.toString(), ex);
        }
    }

    private InputStream openResponseEntity(State state, HttpResponse response) throws StopRequest {
        try {
            return response.getEntity().getContent();
        } catch (IOException ex) {
            logNetworkState();
            throw new StopRequest(getFinalStatusForHttpError(state), "while getting entity: " + ex.toString(), ex);
        }
    }

    private void logNetworkState() {
    }

    private void processResponseHeaders(State state, InnerState innerState, HttpResponse response) throws StopRequest {
        if (!innerState.mContinuingDownload) {
            readResponseHeaders(state, innerState, response);
            try {
                state.mFilename = Helpers.generateSaveFile(this.mContext, this.mInfo.mUri, this.mInfo.mHint, innerState.mHeaderContentDisposition, innerState.mHeaderContentLocation, state.mMimeType, this.mInfo.mDestination, innerState.mHeaderContentLength != null ? Long.parseLong(innerState.mHeaderContentLength) : 0L, this.mInfo.mIsPublicApi);
                try {
                    state.mStream = new FileOutputStream(state.mFilename);
                    if (Constants.LOGV) {
                        Log.v(Constants.TAG, "writing " + this.mInfo.mUri + " to " + state.mFilename);
                    }
                    updateDatabaseFromHeaders(state, innerState);
                    checkConnectivity(state);
                } catch (FileNotFoundException exc) {
                    throw new StopRequest(492, "while opening destination file: " + exc.toString(), exc);
                }
            } catch (Helpers.GenerateSaveFileError exc2) {
                throw new StopRequest(exc2.mStatus, exc2.mMessage);
            }
        }
    }

    private void updateDatabaseFromHeaders(State state, InnerState innerState) {
        ContentValues values = new ContentValues();
        values.put(Downloads._DATA, state.mFilename);
        if (innerState.mHeaderETag != null) {
            values.put(Constants.ETAG, innerState.mHeaderETag);
        }
        if (state.mMimeType != null) {
            values.put(Downloads.COLUMN_MIME_TYPE, state.mMimeType);
        }
        values.put(Downloads.COLUMN_TOTAL_BYTES, Long.valueOf(this.mInfo.mTotalBytes));
        this.mContext.getContentResolver().update(this.mInfo.getAllDownloadsUri(), values, null, null);
    }

    private void readResponseHeaders(State state, InnerState innerState, HttpResponse response) throws StopRequest {
        Header header;
        Header header2 = response.getFirstHeader("Content-Disposition");
        if (header2 != null) {
            innerState.mHeaderContentDisposition = header2.getValue();
        }
        Header header3 = response.getFirstHeader("Content-Location");
        if (header3 != null) {
            innerState.mHeaderContentLocation = header3.getValue();
        }
        if (state.mMimeType == null && (header = response.getFirstHeader("Content-Type")) != null) {
            state.mMimeType = sanitizeMimeType(header.getValue());
        }
        Header header4 = response.getFirstHeader("ETag");
        if (header4 != null) {
            innerState.mHeaderETag = header4.getValue();
        }
        String headerTransferEncoding = null;
        Header header5 = response.getFirstHeader("Transfer-Encoding");
        if (header5 != null) {
            headerTransferEncoding = header5.getValue();
        }
        if (headerTransferEncoding == null) {
            Header header6 = response.getFirstHeader("Content-Length");
            if (header6 != null) {
                innerState.mHeaderContentLength = header6.getValue();
                this.mInfo.mTotalBytes = Long.parseLong(innerState.mHeaderContentLength);
            }
        } else if (Constants.LOGVV) {
            Log.v(Constants.TAG, "ignoring content-length because of xfer-encoding");
        }
        if (Constants.LOGVV) {
            Log.v(Constants.TAG, "Content-Disposition: " + innerState.mHeaderContentDisposition);
            Log.v(Constants.TAG, "Content-Length: " + innerState.mHeaderContentLength);
            Log.v(Constants.TAG, "Content-Location: " + innerState.mHeaderContentLocation);
            Log.v(Constants.TAG, "Content-Type: " + state.mMimeType);
            Log.v(Constants.TAG, "ETag: " + innerState.mHeaderETag);
            Log.v(Constants.TAG, "Transfer-Encoding: " + headerTransferEncoding);
        }
        boolean noSizeInfo = innerState.mHeaderContentLength == null && (headerTransferEncoding == null || !headerTransferEncoding.equalsIgnoreCase("chunked"));
        if (!this.mInfo.mNoIntegrity && noSizeInfo) {
            throw new StopRequest(495, "can't know size of download, giving up");
        }
    }

    private void handleExceptionalStatus(State state, InnerState innerState, HttpResponse response) throws RetryDownload, StopRequest {
        int statusCode = response.getStatusLine().getStatusCode();
        if (statusCode == 503 && this.mInfo.mNumFailed < 5) {
            handleServiceUnavailable(state, response);
        }
        if (statusCode == 301 || statusCode == 302 || statusCode == 303 || statusCode == 307) {
            handleRedirect(state, response, statusCode);
        }
        int expectedStatus = innerState.mContinuingDownload ? 206 : 200;
        if (statusCode != expectedStatus) {
            handleOtherStatus(state, innerState, statusCode);
        }
    }

    private void handleOtherStatus(State state, InnerState innerState, int statusCode) throws StopRequest {
        int finalStatus;
        if (Downloads.isStatusError(statusCode)) {
            finalStatus = statusCode;
        } else if (statusCode >= 300 && statusCode < 400) {
            finalStatus = 493;
        } else if (innerState.mContinuingDownload && statusCode == 200) {
            finalStatus = 489;
        } else {
            finalStatus = 494;
        }
        throw new StopRequest(finalStatus, "http error " + statusCode);
    }

    private void handleRedirect(State state, HttpResponse response, int statusCode) throws RetryDownload, StopRequest {
        if (Constants.LOGVV) {
            Log.v(Constants.TAG, "got HTTP redirect " + statusCode);
        }
        if (state.mRedirectCount >= 5) {
            throw new StopRequest(497, "too many redirects");
        }
        Header header = response.getFirstHeader("Location");
        if (header == null) {
            return;
        }
        if (Constants.LOGVV) {
            Log.v(Constants.TAG, "Location :" + header.getValue());
        }
        try {
            String newUri = new URI(this.mInfo.mUri).resolve(new URI(header.getValue())).toString();
            state.mRedirectCount++;
            state.mRequestUri = newUri;
            if (statusCode == 301 || statusCode == 303) {
                state.mNewUri = newUri;
            }
            throw new RetryDownload(this, null);
        } catch (URISyntaxException e) {
            if (Constants.LOGV) {
                Log.d(Constants.TAG, "Couldn't resolve redirect URI " + header.getValue() + " for " + this.mInfo.mUri);
            }
            throw new StopRequest(495, "Couldn't resolve redirect URI");
        }
    }

    private void handleServiceUnavailable(State state, HttpResponse response) throws StopRequest {
        if (Constants.LOGVV) {
            Log.v(Constants.TAG, "got HTTP response code 503");
        }
        state.mCountRetry = true;
        Header header = response.getFirstHeader("Retry-After");
        if (header != null) {
            try {
                if (Constants.LOGVV) {
                    Log.v(Constants.TAG, "Retry-After :" + header.getValue());
                }
                state.mRetryAfter = Integer.parseInt(header.getValue());
                if (state.mRetryAfter < 0) {
                    state.mRetryAfter = 0;
                } else {
                    if (state.mRetryAfter < 30) {
                        state.mRetryAfter = 30;
                    } else if (state.mRetryAfter > 86400) {
                        state.mRetryAfter = 86400;
                    }
                    state.mRetryAfter += Helpers.sRandom.nextInt(31);
                    state.mRetryAfter *= 1000;
                }
            } catch (NumberFormatException e) {
            }
        }
        throw new StopRequest(194, "got 503 Service Unavailable, will retry later");
    }

    private HttpResponse sendRequest(State state, AndroidHttpClient client, HttpGet request) throws StopRequest {
        try {
            return client.execute(request);
        } catch (IOException ex) {
            logNetworkState();
            throw new StopRequest(getFinalStatusForHttpError(state), "while trying to execute request: " + ex.toString(), ex);
        } catch (IllegalArgumentException ex2) {
            throw new StopRequest(495, "while trying to execute request: " + ex2.toString(), ex2);
        }
    }

    private int getFinalStatusForHttpError(State state) {
        if (!Helpers.isNetworkAvailable(this.mSystemFacade)) {
            return 195;
        }
        if (this.mInfo.mNumFailed < 5) {
            state.mCountRetry = true;
            return 194;
        }
        Log.w(Constants.TAG, "reached max retries for " + this.mInfo.mId);
        return 495;
    }

    private void setupDestinationFile(State state, InnerState innerState) throws StopRequest {
        if (!TextUtils.isEmpty(state.mFilename)) {
            if (!Helpers.isFilenameValid(state.mFilename)) {
                throw new StopRequest(492, "found invalid internal destination filename");
            }
            File f = new File(state.mFilename);
            if (f.exists()) {
                long fileLength = f.length();
                if (fileLength == 0) {
                    f.delete();
                    state.mFilename = null;
                } else {
                    if (this.mInfo.mETag == null && !this.mInfo.mNoIntegrity) {
                        f.delete();
                        throw new StopRequest(489, "Trying to resume a download that can't be resumed");
                    }
                    try {
                        state.mStream = new FileOutputStream(state.mFilename, true);
                        innerState.mBytesSoFar = (int) fileLength;
                        if (this.mInfo.mTotalBytes != -1) {
                            innerState.mHeaderContentLength = Long.toString(this.mInfo.mTotalBytes);
                        }
                        innerState.mHeaderETag = this.mInfo.mETag;
                        innerState.mContinuingDownload = true;
                    } catch (FileNotFoundException exc) {
                        throw new StopRequest(492, "while opening destination for resuming: " + exc.toString(), exc);
                    }
                }
            }
        }
        if (state.mStream != null && this.mInfo.mDestination == 0) {
            closeDestination(state);
        }
    }

    private void addRequestHeaders(InnerState innerState, HttpGet request) {
        for (Pair<String, String> header : this.mInfo.getHeaders()) {
            request.addHeader((String) header.first, (String) header.second);
        }
        if (innerState.mContinuingDownload) {
            if (innerState.mHeaderETag != null) {
                request.addHeader("If-Match", innerState.mHeaderETag);
            }
            request.addHeader("Range", "bytes=" + innerState.mBytesSoFar + "-");
        }
    }

    private void notifyDownloadCompleted(int status, boolean countRetry, int retryAfter, boolean gotData, String filename, String uri, String mimeType) {
        notifyThroughDatabase(status, countRetry, retryAfter, gotData, filename, uri, mimeType);
        if (Downloads.isStatusCompleted(status)) {
            this.mInfo.sendIntentIfRequested();
        }
    }

    private void notifyThroughDatabase(int status, boolean countRetry, int retryAfter, boolean gotData, String filename, String uri, String mimeType) {
        ContentValues values = new ContentValues();
        values.put("status", Integer.valueOf(status));
        values.put(Downloads._DATA, filename);
        if (uri != null) {
            values.put("uri", uri);
        }
        values.put(Downloads.COLUMN_MIME_TYPE, mimeType);
        values.put(Downloads.COLUMN_LAST_MODIFICATION, Long.valueOf(this.mSystemFacade.currentTimeMillis()));
        values.put(Constants.RETRY_AFTER_X_REDIRECT_COUNT, Integer.valueOf(retryAfter));
        if (!countRetry) {
            values.put(Constants.FAILED_CONNECTIONS, (Integer) 0);
        } else if (gotData) {
            values.put(Constants.FAILED_CONNECTIONS, (Integer) 1);
        } else {
            values.put(Constants.FAILED_CONNECTIONS, Integer.valueOf(this.mInfo.mNumFailed + 1));
        }
        this.mContext.getContentResolver().update(this.mInfo.getAllDownloadsUri(), values, null, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String sanitizeMimeType(String mimeType) {
        try {
            String mimeType2 = mimeType.trim().toLowerCase(Locale.ENGLISH);
            int semicolonIndex = mimeType2.indexOf(59);
            if (semicolonIndex != -1) {
                return mimeType2.substring(0, semicolonIndex);
            }
            return mimeType2;
        } catch (NullPointerException e) {
            return null;
        }
    }
}

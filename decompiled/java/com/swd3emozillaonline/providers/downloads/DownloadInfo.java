package com.swd3emozillaonline.providers.downloads;

import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.database.CharArrayBuffer;
import android.database.Cursor;
import android.net.Uri;
import android.util.Log;
import android.util.Pair;
import com.google.android.gms.drive.DriveFile;
import com.swd3emozillaonline.providers.DownloadManager;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DownloadInfo {
    public static final String EXTRA_IS_WIFI_REQUIRED = "isWifiRequired";
    public static final int NETWORK_CANNOT_USE_ROAMING = 5;
    public static final int NETWORK_NO_CONNECTION = 2;
    public static final int NETWORK_OK = 1;
    public static final int NETWORK_RECOMMENDED_UNUSABLE_DUE_TO_SIZE = 4;
    public static final int NETWORK_TYPE_DISALLOWED_BY_REQUESTOR = 6;
    public static final int NETWORK_UNUSABLE_DUE_TO_SIZE = 3;
    public boolean mAllowRoaming;
    public int mAllowedNetworkTypes;
    public int mBypassRecommendedSizeLimit;
    public String mClass;
    private Context mContext;
    public int mControl;
    public String mCookies;
    public long mCurrentBytes;
    public boolean mDeleted;
    public String mDescription;
    public int mDestination;
    public String mETag;
    public String mExtras;
    public String mFileName;
    public int mFuzz;
    public volatile boolean mHasActiveThread;
    public String mHint;
    public long mId;
    public boolean mIsPublicApi;
    public long mLastMod;
    public String mMimeType;
    public boolean mNoIntegrity;
    public int mNumFailed;
    public String mPackage;
    public String mReferer;
    private List<Pair<String, String>> mRequestHeaders;
    public int mRetryAfter;
    public int mStatus;
    private SystemFacade mSystemFacade;
    public String mTitle;
    public long mTotalBytes;
    public String mUri;
    public String mUserAgent;
    public int mVisibility;

    public static class Reader {
        private Cursor mCursor;
        private CharArrayBuffer mNewChars;
        private CharArrayBuffer mOldChars;
        private ContentResolver mResolver;

        public Reader(ContentResolver resolver, Cursor cursor) {
            this.mResolver = resolver;
            this.mCursor = cursor;
        }

        public DownloadInfo newDownloadInfo(Context context, SystemFacade systemFacade) {
            DownloadInfo info = new DownloadInfo(context, systemFacade, null);
            updateFromDatabase(info);
            readRequestHeaders(info);
            return info;
        }

        public void updateFromDatabase(DownloadInfo info) {
            info.mId = getLong("_id").longValue();
            info.mUri = getString(info.mUri, "uri");
            info.mNoIntegrity = getInt(Downloads.COLUMN_NO_INTEGRITY).intValue() == 1;
            info.mHint = getString(info.mHint, Downloads.COLUMN_FILE_NAME_HINT);
            info.mFileName = getString(info.mFileName, Downloads._DATA);
            info.mMimeType = getString(info.mMimeType, Downloads.COLUMN_MIME_TYPE);
            info.mDestination = getInt(Downloads.COLUMN_DESTINATION).intValue();
            info.mVisibility = getInt(Downloads.COLUMN_VISIBILITY).intValue();
            info.mStatus = getInt("status").intValue();
            info.mNumFailed = getInt(Constants.FAILED_CONNECTIONS).intValue();
            int retryRedirect = getInt(Constants.RETRY_AFTER_X_REDIRECT_COUNT).intValue();
            info.mRetryAfter = 268435455 & retryRedirect;
            info.mLastMod = getLong(Downloads.COLUMN_LAST_MODIFICATION).longValue();
            info.mPackage = getString(info.mPackage, Downloads.COLUMN_NOTIFICATION_PACKAGE);
            info.mClass = getString(info.mClass, Downloads.COLUMN_NOTIFICATION_CLASS);
            info.mExtras = getString(info.mExtras, Downloads.COLUMN_NOTIFICATION_EXTRAS);
            info.mCookies = getString(info.mCookies, Downloads.COLUMN_COOKIE_DATA);
            info.mUserAgent = getString(info.mUserAgent, Downloads.COLUMN_USER_AGENT);
            info.mReferer = getString(info.mReferer, Downloads.COLUMN_REFERER);
            info.mTotalBytes = getLong(Downloads.COLUMN_TOTAL_BYTES).longValue();
            info.mCurrentBytes = getLong(Downloads.COLUMN_CURRENT_BYTES).longValue();
            info.mETag = getString(info.mETag, Constants.ETAG);
            info.mDeleted = getInt(Downloads.COLUMN_DELETED).intValue() == 1;
            info.mIsPublicApi = getInt(Downloads.COLUMN_IS_PUBLIC_API).intValue() != 0;
            info.mAllowedNetworkTypes = getInt(Downloads.COLUMN_ALLOWED_NETWORK_TYPES).intValue();
            info.mAllowRoaming = getInt(Downloads.COLUMN_ALLOW_ROAMING).intValue() != 0;
            info.mTitle = getString(info.mTitle, "title");
            info.mDescription = getString(info.mDescription, "description");
            info.mBypassRecommendedSizeLimit = getInt(Downloads.COLUMN_BYPASS_RECOMMENDED_SIZE_LIMIT).intValue();
            synchronized (this) {
                info.mControl = getInt(Downloads.COLUMN_CONTROL).intValue();
            }
        }

        private void readRequestHeaders(DownloadInfo info) {
            info.mRequestHeaders.clear();
            Uri headerUri = Uri.withAppendedPath(info.getAllDownloadsUri(), Downloads.RequestHeaders.URI_SEGMENT);
            Cursor cursor = this.mResolver.query(headerUri, null, null, null, null);
            try {
                int headerIndex = cursor.getColumnIndexOrThrow(Downloads.RequestHeaders.COLUMN_HEADER);
                int valueIndex = cursor.getColumnIndexOrThrow(Downloads.RequestHeaders.COLUMN_VALUE);
                cursor.moveToFirst();
                while (!cursor.isAfterLast()) {
                    addHeader(info, cursor.getString(headerIndex), cursor.getString(valueIndex));
                    cursor.moveToNext();
                }
                cursor.close();
                if (info.mCookies != null) {
                    addHeader(info, "Cookie", info.mCookies);
                }
                if (info.mReferer != null) {
                    addHeader(info, "Referer", info.mReferer);
                }
            } catch (Throwable th) {
                cursor.close();
                throw th;
            }
        }

        private void addHeader(DownloadInfo info, String header, String value) {
            info.mRequestHeaders.add(Pair.create(header, value));
        }

        private String getString(String old, String column) {
            int index = this.mCursor.getColumnIndexOrThrow(column);
            if (old == null) {
                return this.mCursor.getString(index);
            }
            if (this.mNewChars == null) {
                this.mNewChars = new CharArrayBuffer(128);
            }
            this.mCursor.copyStringToBuffer(index, this.mNewChars);
            int length = this.mNewChars.sizeCopied;
            if (length != old.length()) {
                return new String(this.mNewChars.data, 0, length);
            }
            if (this.mOldChars == null || this.mOldChars.sizeCopied < length) {
                this.mOldChars = new CharArrayBuffer(length);
            }
            char[] oldArray = this.mOldChars.data;
            char[] newArray = this.mNewChars.data;
            old.getChars(0, length, oldArray, 0);
            for (int i = length - 1; i >= 0; i--) {
                if (oldArray[i] != newArray[i]) {
                    return new String(newArray, 0, length);
                }
            }
            return old;
        }

        private Integer getInt(String column) {
            return Integer.valueOf(this.mCursor.getInt(this.mCursor.getColumnIndexOrThrow(column)));
        }

        private Long getLong(String column) {
            return Long.valueOf(this.mCursor.getLong(this.mCursor.getColumnIndexOrThrow(column)));
        }
    }

    private DownloadInfo(Context context, SystemFacade systemFacade) {
        this.mRequestHeaders = new ArrayList();
        this.mContext = context;
        this.mSystemFacade = systemFacade;
        this.mFuzz = Helpers.sRandom.nextInt(1001);
    }

    /* synthetic */ DownloadInfo(Context context, SystemFacade systemFacade, DownloadInfo downloadInfo) {
        this(context, systemFacade);
    }

    public Collection<Pair<String, String>> getHeaders() {
        return Collections.unmodifiableList(this.mRequestHeaders);
    }

    public void sendIntentIfRequested() {
        Intent intent;
        if (this.mPackage != null) {
            if (this.mIsPublicApi) {
                intent = new Intent(DownloadManager.ACTION_DOWNLOAD_COMPLETE);
                intent.setPackage(this.mPackage);
                intent.putExtra(DownloadManager.EXTRA_DOWNLOAD_ID, this.mId);
            } else if (this.mClass != null) {
                intent = new Intent(Downloads.ACTION_DOWNLOAD_COMPLETED);
                intent.setClassName(this.mPackage, this.mClass);
                if (this.mExtras != null) {
                    intent.putExtra(Downloads.COLUMN_NOTIFICATION_EXTRAS, this.mExtras);
                }
                intent.setData(getMyDownloadsUri());
            } else {
                return;
            }
            this.mSystemFacade.sendBroadcast(intent);
        }
    }

    public long restartTime(long now) {
        if (this.mNumFailed != 0) {
            if (this.mRetryAfter > 0) {
                long now2 = this.mLastMod + ((long) this.mRetryAfter);
                return now2;
            }
            long now3 = this.mLastMod + ((long) ((this.mFuzz + 1000) * 30 * (1 << (this.mNumFailed - 1))));
            return now3;
        }
        return now;
    }

    private boolean isReadyToStart(long now) {
        if (this.mHasActiveThread || this.mControl == 1) {
            return false;
        }
        switch (this.mStatus) {
            case 0:
            case 190:
            case 192:
                return true;
            case 194:
                return restartTime(now) <= now;
            case 195:
            case 196:
                return checkCanUseNetwork() == 1;
            default:
                return false;
        }
    }

    public boolean hasCompletionNotification() {
        return Downloads.isStatusCompleted(this.mStatus) && this.mVisibility == 1;
    }

    public int checkCanUseNetwork() {
        Integer networkType = this.mSystemFacade.getActiveNetworkType();
        if (networkType == null) {
            return 2;
        }
        if (!isRoamingAllowed() && this.mSystemFacade.isNetworkRoaming()) {
            return 5;
        }
        return checkIsNetworkTypeAllowed(networkType.intValue());
    }

    private boolean isRoamingAllowed() {
        if (this.mIsPublicApi) {
            return this.mAllowRoaming;
        }
        return true;
    }

    public String getLogMessageForNetworkError(int networkError) {
        switch (networkError) {
            case 2:
                return "no network connection available";
            case 3:
                return "download size exceeds limit for mobile network";
            case 4:
                return "download size exceeds recommended limit for mobile network";
            case 5:
                return "download cannot use the current network connection because it is roaming";
            case 6:
                return "download was requested to not use the current network type";
            default:
                return "unknown error with network connectivity";
        }
    }

    private int checkIsNetworkTypeAllowed(int networkType) {
        if (this.mIsPublicApi) {
            int flag = translateNetworkTypeToApiFlag(networkType);
            if ((this.mAllowedNetworkTypes & flag) == 0) {
                return 6;
            }
        }
        return checkSizeAllowedForNetwork(networkType);
    }

    private int translateNetworkTypeToApiFlag(int networkType) {
        switch (networkType) {
            case 0:
                return 1;
            case 1:
                return 2;
            default:
                return 0;
        }
    }

    private int checkSizeAllowedForNetwork(int networkType) {
        Long recommendedMaxBytesOverMobile;
        if (this.mTotalBytes <= 0 || networkType == 1) {
            return 1;
        }
        Long maxBytesOverMobile = this.mSystemFacade.getMaxBytesOverMobile();
        if (maxBytesOverMobile == null || this.mTotalBytes <= maxBytesOverMobile.longValue()) {
            return (this.mBypassRecommendedSizeLimit != 0 || (recommendedMaxBytesOverMobile = this.mSystemFacade.getRecommendedMaxBytesOverMobile()) == null || this.mTotalBytes <= recommendedMaxBytesOverMobile.longValue()) ? 1 : 4;
        }
        return 3;
    }

    void startIfReady(long now) {
        if (isReadyToStart(now)) {
            if (Constants.LOGV) {
                Log.v(Constants.TAG, "Service spawning thread to handle download " + this.mId);
            }
            if (this.mHasActiveThread) {
                throw new IllegalStateException("Multiple threads on same download");
            }
            if (this.mStatus != 192) {
                this.mStatus = 192;
                ContentValues values = new ContentValues();
                values.put("status", Integer.valueOf(this.mStatus));
                this.mContext.getContentResolver().update(getAllDownloadsUri(), values, null, null);
                return;
            }
            DownloadThread downloader = new DownloadThread(this.mContext, this.mSystemFacade, this);
            this.mHasActiveThread = true;
            this.mSystemFacade.startThread(downloader);
        }
    }

    public Uri getMyDownloadsUri() {
        return ContentUris.withAppendedId(Downloads.CONTENT_URI, this.mId);
    }

    public Uri getAllDownloadsUri() {
        return ContentUris.withAppendedId(Downloads.ALL_DOWNLOADS_CONTENT_URI, this.mId);
    }

    public void logVerboseInfo() {
        Log.v(Constants.TAG, "Service adding new entry");
        Log.v(Constants.TAG, "ID      : " + this.mId);
        Log.v(Constants.TAG, "URI     : " + (this.mUri != null ? "yes" : "no"));
        Log.v(Constants.TAG, "NO_INTEG: " + this.mNoIntegrity);
        Log.v(Constants.TAG, "HINT    : " + this.mHint);
        Log.v(Constants.TAG, "FILENAME: " + this.mFileName);
        Log.v(Constants.TAG, "MIMETYPE: " + this.mMimeType);
        Log.v(Constants.TAG, "DESTINAT: " + this.mDestination);
        Log.v(Constants.TAG, "VISIBILI: " + this.mVisibility);
        Log.v(Constants.TAG, "CONTROL : " + this.mControl);
        Log.v(Constants.TAG, "STATUS  : " + this.mStatus);
        Log.v(Constants.TAG, "FAILED_C: " + this.mNumFailed);
        Log.v(Constants.TAG, "RETRY_AF: " + this.mRetryAfter);
        Log.v(Constants.TAG, "LAST_MOD: " + this.mLastMod);
        Log.v(Constants.TAG, "PACKAGE : " + this.mPackage);
        Log.v(Constants.TAG, "CLASS   : " + this.mClass);
        Log.v(Constants.TAG, "COOKIES : " + (this.mCookies != null ? "yes" : "no"));
        Log.v(Constants.TAG, "AGENT   : " + this.mUserAgent);
        Log.v(Constants.TAG, "REFERER : " + (this.mReferer != null ? "yes" : "no"));
        Log.v(Constants.TAG, "TOTAL   : " + this.mTotalBytes);
        Log.v(Constants.TAG, "CURRENT : " + this.mCurrentBytes);
        Log.v(Constants.TAG, "ETAG    : " + this.mETag);
        Log.v(Constants.TAG, "DELETED : " + this.mDeleted);
    }

    long nextAction(long now) {
        if (Downloads.isStatusCompleted(this.mStatus)) {
            return -1L;
        }
        if (this.mStatus != 194) {
            return 0L;
        }
        long when = restartTime(now);
        if (when > now) {
            return when - now;
        }
        return 0L;
    }

    void notifyPauseDueToSize(boolean isWifiRequired) {
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setData(getAllDownloadsUri());
        intent.setClassName(SizeLimitActivity.class.getPackage().getName(), SizeLimitActivity.class.getName());
        intent.setFlags(DriveFile.MODE_READ_ONLY);
        intent.putExtra("isWifiRequired", isWifiRequired);
        this.mContext.startActivity(intent);
    }
}

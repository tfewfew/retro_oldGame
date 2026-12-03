package com.swd3emozillaonline.providers.downloads.ui;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Resources;
import android.database.Cursor;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.text.format.Formatter;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CursorAdapter;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.TextView;
import com.softstar.swd3e.R;
import com.swd3emozillaonline.providers.DownloadManager;
import java.text.DateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DownloadAdapter extends CursorAdapter {
    private Context mContext;
    private final int mCurrentBytesColumnId;
    private Cursor mCursor;
    private final int mDateColumnId;
    private DateFormat mDateFormat;
    private DownloadItem.DownloadSelectListener mDownloadSelectionListener;
    private final int mIdColumnId;
    private final int mMediaTypeColumnId;
    private final int mReasonColumnId;
    private Resources mResources;
    private final int mStatusColumnId;
    private DateFormat mTimeFormat;
    private final int mTitleColumnId;
    private final int mTotalBytesColumnId;

    public DownloadAdapter(Context context, Cursor cursor, DownloadItem.DownloadSelectListener selectionListener) {
        super(context, cursor);
        this.mContext = context;
        this.mCursor = cursor;
        this.mResources = this.mContext.getResources();
        this.mDownloadSelectionListener = selectionListener;
        this.mDateFormat = DateFormat.getDateInstance(3);
        this.mTimeFormat = DateFormat.getTimeInstance(3);
        this.mIdColumnId = cursor.getColumnIndexOrThrow("_id");
        this.mTitleColumnId = cursor.getColumnIndexOrThrow("title");
        this.mStatusColumnId = cursor.getColumnIndexOrThrow("status");
        this.mReasonColumnId = cursor.getColumnIndexOrThrow(DownloadManager.COLUMN_REASON);
        this.mTotalBytesColumnId = cursor.getColumnIndexOrThrow(DownloadManager.COLUMN_TOTAL_SIZE_BYTES);
        this.mCurrentBytesColumnId = cursor.getColumnIndexOrThrow(DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR);
        this.mMediaTypeColumnId = cursor.getColumnIndexOrThrow(DownloadManager.COLUMN_MEDIA_TYPE);
        this.mDateColumnId = cursor.getColumnIndexOrThrow(DownloadManager.COLUMN_LAST_MODIFIED_TIMESTAMP);
    }

    public View newView() {
        DownloadItem view = (DownloadItem) LayoutInflater.from(this.mContext).inflate(R.layout.download_list_item, (ViewGroup) null);
        view.setSelectListener(this.mDownloadSelectionListener);
        return view;
    }

    public void bindView(View convertView) {
        if (convertView instanceof DownloadItem) {
            long downloadId = this.mCursor.getLong(this.mIdColumnId);
            ((DownloadItem) convertView).setDownloadId(downloadId);
            retrieveAndSetIcon(convertView);
            String title = this.mCursor.getString(this.mTitleColumnId);
            long totalBytes = this.mCursor.getLong(this.mTotalBytesColumnId);
            long currentBytes = this.mCursor.getLong(this.mCurrentBytesColumnId);
            int status = this.mCursor.getInt(this.mStatusColumnId);
            if (title.length() == 0) {
                title = this.mResources.getString(R.string.missing_title);
            }
            setTextForView(convertView, R.id.download_title, title);
            int progress = getProgressValue(totalBytes, currentBytes);
            boolean indeterminate = status == 1;
            ProgressBar progressBar = (ProgressBar) convertView.findViewById(R.id.download_progress);
            progressBar.setIndeterminate(indeterminate);
            if (!indeterminate) {
                progressBar.setProgress(progress);
            }
            if (status == 16 || status == 8) {
                progressBar.setVisibility(8);
            } else {
                progressBar.setVisibility(0);
            }
            setTextForView(convertView, R.id.size_text, getSizeText(totalBytes));
            setTextForView(convertView, R.id.status_text, this.mResources.getString(getStatusStringId(status)));
            setTextForView(convertView, R.id.last_modified_date, getDateString());
            CheckBox checkBox = (CheckBox) convertView.findViewById(R.id.download_checkbox);
            checkBox.setChecked(this.mDownloadSelectionListener.isDownloadSelected(downloadId));
        }
    }

    private String getDateString() {
        Date date = new Date(this.mCursor.getLong(this.mDateColumnId));
        return date.before(getStartOfToday()) ? this.mDateFormat.format(date) : this.mTimeFormat.format(date);
    }

    private Date getStartOfToday() {
        Calendar today = new GregorianCalendar();
        today.set(11, 0);
        today.set(12, 0);
        today.set(13, 0);
        today.set(14, 0);
        return today.getTime();
    }

    public int getProgressValue(long totalBytes, long currentBytes) {
        if (totalBytes == -1) {
            return 0;
        }
        return (int) ((100 * currentBytes) / totalBytes);
    }

    private String getSizeText(long totalBytes) {
        if (totalBytes < 0) {
            return "";
        }
        String sizeText = Formatter.formatFileSize(this.mContext, totalBytes);
        return sizeText;
    }

    private int getStatusStringId(int status) {
        switch (status) {
            case 1:
            case 2:
                return R.string.download_running;
            case 4:
                if (this.mCursor.getInt(this.mReasonColumnId) == 3) {
                    return R.string.download_queued;
                }
                return R.string.download_paused;
            case 8:
                return R.string.download_success;
            case 16:
                return R.string.download_error;
            default:
                throw new IllegalStateException("Unknown status: " + this.mCursor.getInt(this.mStatusColumnId));
        }
    }

    private void retrieveAndSetIcon(View convertView) {
        String mediaType = this.mCursor.getString(this.mMediaTypeColumnId);
        ImageView iconView = (ImageView) convertView.findViewById(R.id.download_icon);
        iconView.setVisibility(4);
        if (mediaType != null) {
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setDataAndType(Uri.fromParts("file", "", null), mediaType);
            PackageManager pm = this.mContext.getPackageManager();
            List<ResolveInfo> list = pm.queryIntentActivities(intent, 65536);
            if (list.size() != 0) {
                Drawable icon = list.get(0).activityInfo.loadIcon(pm);
                iconView.setImageDrawable(icon);
            }
            iconView.setVisibility(0);
        }
    }

    private void setTextForView(View parent, int textViewId, String text) {
        TextView view = (TextView) parent.findViewById(textViewId);
        view.setText(text);
    }

    @Override // android.widget.CursorAdapter
    public View newView(Context context, Cursor cursor, ViewGroup parent) {
        return newView();
    }

    @Override // android.widget.CursorAdapter
    public void bindView(View view, Context context, Cursor cursor) {
        bindView(view);
    }
}

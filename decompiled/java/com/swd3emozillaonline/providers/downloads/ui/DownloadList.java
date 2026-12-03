package com.swd3emozillaonline.providers.downloads.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.DialogInterface;
import android.content.Intent;
import android.database.ContentObserver;
import android.database.Cursor;
import android.database.DataSetObserver;
import android.net.Uri;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.util.Log;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AnimationUtils;
import android.widget.AdapterView;
import android.widget.Button;
import android.widget.ExpandableListView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.Toast;
import com.softstar.swd3e.R;
import com.swd3emozillaonline.providers.DownloadManager;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class DownloadList extends Activity implements ExpandableListView.OnChildClickListener, AdapterView.OnItemClickListener, DownloadItem.DownloadSelectListener, View.OnClickListener, DialogInterface.OnCancelListener {
    private static final String LOG_TAG = "DownloadList";
    private ExpandableListView mDateOrderedListView;
    private DateSortedDownloadAdapter mDateSortedAdapter;
    private Cursor mDateSortedCursor;
    private DownloadManager mDownloadManager;
    private View mEmptyView;
    private int mIdColumnId;
    private int mLocalUriColumnId;
    private int mMediaTypeColumnId;
    private AlertDialog mQueuedDialog;
    private int mReasonColumndId;
    private Button mSelectionDeleteButton;
    private ViewGroup mSelectionMenuView;
    private ListView mSizeOrderedListView;
    private DownloadAdapter mSizeSortedAdapter;
    private Cursor mSizeSortedCursor;
    private int mStatusColumnId;
    private MyContentObserver mContentObserver = new MyContentObserver();
    private MyDataSetObserver mDataSetObserver = new MyDataSetObserver(this, null);
    private boolean mIsSortedBySize = false;
    private Set<Long> mSelectedIds = new HashSet();
    private Long mQueuedDownloadId = null;

    private class MyContentObserver extends ContentObserver {
        public MyContentObserver() {
            super(new Handler());
        }

        @Override // android.database.ContentObserver
        public void onChange(boolean selfChange) {
            DownloadList.this.handleDownloadsChanged();
        }
    }

    private class MyDataSetObserver extends DataSetObserver {
        private MyDataSetObserver() {
        }

        /* synthetic */ MyDataSetObserver(DownloadList downloadList, MyDataSetObserver myDataSetObserver) {
            this();
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            DownloadList.this.chooseListToShow();
            DownloadList.this.ensureSomeGroupIsExpanded();
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle icicle) {
        super.onCreate(icicle);
        setupViews();
        this.mDownloadManager = new DownloadManager(getContentResolver(), getPackageName());
        this.mDownloadManager.setAccessAllDownloads(true);
        DownloadManager.Query baseQuery = new DownloadManager.Query().setOnlyIncludeVisibleInDownloadsUi(true);
        this.mDateSortedCursor = this.mDownloadManager.query(baseQuery);
        this.mSizeSortedCursor = this.mDownloadManager.query(baseQuery.orderBy(DownloadManager.COLUMN_TOTAL_SIZE_BYTES, 2));
        if (haveCursors()) {
            startManagingCursor(this.mDateSortedCursor);
            startManagingCursor(this.mSizeSortedCursor);
            this.mStatusColumnId = this.mDateSortedCursor.getColumnIndexOrThrow("status");
            this.mIdColumnId = this.mDateSortedCursor.getColumnIndexOrThrow("_id");
            this.mLocalUriColumnId = this.mDateSortedCursor.getColumnIndexOrThrow(DownloadManager.COLUMN_LOCAL_URI);
            this.mMediaTypeColumnId = this.mDateSortedCursor.getColumnIndexOrThrow(DownloadManager.COLUMN_MEDIA_TYPE);
            this.mReasonColumndId = this.mDateSortedCursor.getColumnIndexOrThrow(DownloadManager.COLUMN_REASON);
            this.mDateSortedAdapter = new DateSortedDownloadAdapter(this, this.mDateSortedCursor, this);
            this.mDateOrderedListView.setAdapter(this.mDateSortedAdapter);
            this.mSizeSortedAdapter = new DownloadAdapter(this, this.mSizeSortedCursor, this);
            this.mSizeOrderedListView.setAdapter((ListAdapter) this.mSizeSortedAdapter);
            ensureSomeGroupIsExpanded();
        }
        chooseListToShow();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ensureSomeGroupIsExpanded() {
        this.mDateOrderedListView.post(new Runnable() { // from class: com.swd3emozillaonline.providers.downloads.ui.DownloadList.1
            @Override // java.lang.Runnable
            public void run() {
                if (DownloadList.this.mDateSortedAdapter.getGroupCount() != 0) {
                    for (int group = 0; group < DownloadList.this.mDateSortedAdapter.getGroupCount(); group++) {
                        if (DownloadList.this.mDateOrderedListView.isGroupExpanded(group)) {
                            return;
                        }
                    }
                    DownloadList.this.mDateOrderedListView.expandGroup(0);
                }
            }
        });
    }

    private void setupViews() {
        setContentView(R.layout.download_list);
        setTitle(getText(R.string.download_title));
        this.mDateOrderedListView = (ExpandableListView) findViewById(R.id.date_ordered_list);
        this.mDateOrderedListView.setOnChildClickListener(this);
        this.mSizeOrderedListView = (ListView) findViewById(R.id.size_ordered_list);
        this.mSizeOrderedListView.setOnItemClickListener(this);
        this.mEmptyView = findViewById(R.id.empty);
        this.mSelectionMenuView = (ViewGroup) findViewById(R.id.selection_menu);
        this.mSelectionDeleteButton = (Button) findViewById(R.id.selection_delete);
        this.mSelectionDeleteButton.setOnClickListener(this);
        ((Button) findViewById(R.id.deselect_all)).setOnClickListener(this);
    }

    private boolean haveCursors() {
        return (this.mDateSortedCursor == null || this.mSizeSortedCursor == null) ? false : true;
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        if (haveCursors()) {
            this.mDateSortedCursor.registerContentObserver(this.mContentObserver);
            this.mDateSortedCursor.registerDataSetObserver(this.mDataSetObserver);
            refresh();
        }
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        if (haveCursors()) {
            this.mDateSortedCursor.unregisterContentObserver(this.mContentObserver);
            this.mDateSortedCursor.unregisterDataSetObserver(this.mDataSetObserver);
        }
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle outState) {
        super.onSaveInstanceState(outState);
        outState.putBoolean("isSortedBySize", this.mIsSortedBySize);
        outState.putLongArray("selection", getSelectionAsArray());
    }

    private long[] getSelectionAsArray() {
        long[] selectedIds = new long[this.mSelectedIds.size()];
        Iterator<Long> iterator = this.mSelectedIds.iterator();
        for (int i = 0; i < selectedIds.length; i++) {
            selectedIds[i] = iterator.next().longValue();
        }
        return selectedIds;
    }

    @Override // android.app.Activity
    protected void onRestoreInstanceState(Bundle savedInstanceState) {
        super.onRestoreInstanceState(savedInstanceState);
        this.mIsSortedBySize = savedInstanceState.getBoolean("isSortedBySize");
        this.mSelectedIds.clear();
        for (long selectedId : savedInstanceState.getLongArray("selection")) {
            this.mSelectedIds.add(Long.valueOf(selectedId));
        }
        chooseListToShow();
        showOrHideSelectionMenu();
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        if (haveCursors()) {
            MenuInflater inflater = getMenuInflater();
            inflater.inflate(R.menu.download_ui_menu, menu);
            return true;
        }
        return true;
    }

    @Override // android.app.Activity
    public boolean onPrepareOptionsMenu(Menu menu) {
        menu.findItem(R.id.download_menu_sort_by_size).setVisible(!this.mIsSortedBySize);
        menu.findItem(R.id.download_menu_sort_by_date).setVisible(this.mIsSortedBySize);
        return super.onPrepareOptionsMenu(menu);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem item) {
        switch (item.getItemId()) {
            case R.id.download_menu_sort_by_size /* 2131427388 */:
                this.mIsSortedBySize = true;
                chooseListToShow();
                return true;
            case R.id.download_menu_sort_by_date /* 2131427389 */:
                this.mIsSortedBySize = false;
                chooseListToShow();
                return true;
            default:
                return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void chooseListToShow() {
        this.mDateOrderedListView.setVisibility(8);
        this.mSizeOrderedListView.setVisibility(8);
        if (this.mDateSortedCursor == null || this.mDateSortedCursor.getCount() == 0) {
            this.mEmptyView.setVisibility(0);
            return;
        }
        this.mEmptyView.setVisibility(8);
        activeListView().setVisibility(0);
        activeListView().invalidateViews();
    }

    private ListView activeListView() {
        return this.mIsSortedBySize ? this.mSizeOrderedListView : this.mDateOrderedListView;
    }

    private DialogInterface.OnClickListener getDeleteClickHandler(final long downloadId) {
        return new DialogInterface.OnClickListener() { // from class: com.swd3emozillaonline.providers.downloads.ui.DownloadList.2
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialog, int which) {
                DownloadList.this.deleteDownload(downloadId);
            }
        };
    }

    private DialogInterface.OnClickListener getPauseClickHandler(final long downloadId) {
        return new DialogInterface.OnClickListener() { // from class: com.swd3emozillaonline.providers.downloads.ui.DownloadList.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialog, int which) {
                DownloadList.this.mDownloadManager.pauseDownload(downloadId);
            }
        };
    }

    private DialogInterface.OnClickListener getResumeClickHandler(final long downloadId) {
        return new DialogInterface.OnClickListener() { // from class: com.swd3emozillaonline.providers.downloads.ui.DownloadList.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialog, int which) {
                DownloadList.this.mDownloadManager.resumeDownload(downloadId);
            }
        };
    }

    private DialogInterface.OnClickListener getRestartClickHandler(final long downloadId) {
        return new DialogInterface.OnClickListener() { // from class: com.swd3emozillaonline.providers.downloads.ui.DownloadList.5
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialog, int which) {
                DownloadList.this.mDownloadManager.restartDownload(downloadId);
            }
        };
    }

    private void openCurrentDownload(Cursor cursor) {
        Uri localUri = Uri.parse(cursor.getString(this.mLocalUriColumnId));
        try {
            getContentResolver().openFileDescriptor(localUri, "r").close();
        } catch (FileNotFoundException exc) {
            Log.d(LOG_TAG, "Failed to open download " + cursor.getLong(this.mIdColumnId), exc);
            showFailedDialog(cursor.getLong(this.mIdColumnId), getString(R.string.dialog_file_missing_body));
            return;
        } catch (IOException e) {
        }
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setDataAndType(localUri, cursor.getString(this.mMediaTypeColumnId));
        intent.setFlags(268435457);
        try {
            startActivity(intent);
        } catch (ActivityNotFoundException e2) {
            Toast.makeText(this, R.string.download_no_application_title, 1).show();
        }
    }

    private void handleItemClick(Cursor cursor) {
        long id = cursor.getInt(this.mIdColumnId);
        switch (cursor.getInt(this.mStatusColumnId)) {
            case 1:
            case 2:
                showRunningDialog(id);
                break;
            case 4:
                if (isPausedForWifi(cursor)) {
                    this.mQueuedDownloadId = Long.valueOf(id);
                    this.mQueuedDialog = new AlertDialog.Builder(this).setTitle(R.string.dialog_title_queued_body).setMessage(R.string.dialog_queued_body).setPositiveButton(R.string.keep_queued_download, (DialogInterface.OnClickListener) null).setNegativeButton(R.string.remove_download, getDeleteClickHandler(id)).setOnCancelListener(this).show();
                } else {
                    showPausedDialog(id);
                }
                break;
            case 8:
                openCurrentDownload(cursor);
                break;
            case 16:
                showFailedDialog(id, getErrorMessage(cursor));
                break;
        }
    }

    private String getErrorMessage(Cursor cursor) {
        switch (cursor.getInt(this.mReasonColumndId)) {
            case DownloadManager.ERROR_INSUFFICIENT_SPACE /* 1006 */:
                if (isOnExternalStorage(cursor)) {
                    return getString(R.string.dialog_insufficient_space_on_external);
                }
                return getString(R.string.dialog_insufficient_space_on_cache);
            case DownloadManager.ERROR_DEVICE_NOT_FOUND /* 1007 */:
                return getString(R.string.dialog_media_not_found);
            case DownloadManager.ERROR_CANNOT_RESUME /* 1008 */:
                return getString(R.string.dialog_cannot_resume);
            case DownloadManager.ERROR_FILE_ALREADY_EXISTS /* 1009 */:
                if (isOnExternalStorage(cursor)) {
                    return getString(R.string.dialog_file_already_exists);
                }
                return getUnknownErrorMessage();
            default:
                return getUnknownErrorMessage();
        }
    }

    private boolean isOnExternalStorage(Cursor cursor) {
        String localUriString = cursor.getString(this.mLocalUriColumnId);
        if (localUriString == null) {
            return false;
        }
        Uri localUri = Uri.parse(localUriString);
        if (!localUri.getScheme().equals("file")) {
            return false;
        }
        String path = localUri.getPath();
        String externalRoot = Environment.getExternalStorageDirectory().getPath();
        return path.startsWith(externalRoot);
    }

    private String getUnknownErrorMessage() {
        return getString(R.string.dialog_failed_body);
    }

    private void showRunningDialog(long downloadId) {
        new AlertDialog.Builder(this).setTitle(R.string.download_running).setMessage(R.string.dialog_running_body).setNegativeButton(R.string.cancel_running_download, getDeleteClickHandler(downloadId)).setPositiveButton(R.string.pause_download, getPauseClickHandler(downloadId)).show();
    }

    private void showPausedDialog(long downloadId) {
        new AlertDialog.Builder(this).setTitle(R.string.download_queued).setMessage(R.string.dialog_paused_body).setNegativeButton(R.string.delete_download, getDeleteClickHandler(downloadId)).setPositiveButton(R.string.resume_download, getResumeClickHandler(downloadId)).show();
    }

    private void showFailedDialog(long downloadId, String dialogBody) {
        new AlertDialog.Builder(this).setTitle(R.string.dialog_title_not_available).setMessage(dialogBody).setNegativeButton(R.string.delete_download, getDeleteClickHandler(downloadId)).setPositiveButton(R.string.retry_download, getRestartClickHandler(downloadId)).show();
    }

    @Override // android.widget.ExpandableListView.OnChildClickListener
    public boolean onChildClick(ExpandableListView parent, View v, int groupPosition, int childPosition, long id) {
        this.mDateSortedAdapter.moveCursorToChildPosition(groupPosition, childPosition);
        handleItemClick(this.mDateSortedCursor);
        return true;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public void onItemClick(AdapterView<?> parent, View view, int position, long id) {
        this.mSizeSortedCursor.moveToPosition(position);
        handleItemClick(this.mSizeSortedCursor);
    }

    @Override // com.swd3emozillaonline.providers.downloads.ui.DownloadItem.DownloadSelectListener
    public void onDownloadSelectionChanged(long downloadId, boolean isSelected) {
        if (isSelected) {
            this.mSelectedIds.add(Long.valueOf(downloadId));
        } else {
            this.mSelectedIds.remove(Long.valueOf(downloadId));
        }
        showOrHideSelectionMenu();
    }

    private void showOrHideSelectionMenu() {
        boolean shouldBeVisible = !this.mSelectedIds.isEmpty();
        boolean isVisible = this.mSelectionMenuView.getVisibility() == 0;
        if (shouldBeVisible) {
            updateSelectionMenu();
            if (!isVisible) {
                this.mSelectionMenuView.setVisibility(0);
                this.mSelectionMenuView.startAnimation(AnimationUtils.loadAnimation(this, R.anim.footer_appear));
                return;
            }
            return;
        }
        if (!shouldBeVisible && isVisible) {
            this.mSelectionMenuView.setVisibility(8);
            this.mSelectionMenuView.startAnimation(AnimationUtils.loadAnimation(this, R.anim.footer_disappear));
        }
    }

    private void updateSelectionMenu() {
        int deleteButtonStringId = R.string.delete_download;
        if (this.mSelectedIds.size() == 1) {
            Cursor cursor = this.mDownloadManager.query(new DownloadManager.Query().setFilterById(this.mSelectedIds.iterator().next().longValue()));
            try {
                cursor.moveToFirst();
                switch (cursor.getInt(this.mStatusColumnId)) {
                    case 1:
                        deleteButtonStringId = R.string.remove_download;
                        break;
                    case 2:
                    case 4:
                        deleteButtonStringId = R.string.cancel_running_download;
                        break;
                    case 16:
                        deleteButtonStringId = R.string.delete_download;
                        break;
                }
                cursor.close();
            } catch (Throwable th) {
                cursor.close();
                throw th;
            }
        }
        this.mSelectionDeleteButton.setText(deleteButtonStringId);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View v) {
        switch (v.getId()) {
            case R.id.selection_delete /* 2131427368 */:
                for (Long downloadId : this.mSelectedIds) {
                    deleteDownload(downloadId.longValue());
                }
                clearSelection();
                break;
            case R.id.deselect_all /* 2131427369 */:
                clearSelection();
                break;
        }
    }

    private void refresh() {
        this.mDateSortedCursor.requery();
        this.mSizeSortedCursor.requery();
    }

    private void clearSelection() {
        this.mSelectedIds.clear();
        showOrHideSelectionMenu();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void deleteDownload(long downloadId) {
        if (moveToDownload(downloadId)) {
            int status = this.mDateSortedCursor.getInt(this.mStatusColumnId);
            boolean isComplete = status == 8 || status == 16;
            String localUri = this.mDateSortedCursor.getString(this.mLocalUriColumnId);
            if (isComplete && localUri != null) {
                String path = Uri.parse(localUri).getPath();
                if (path.startsWith(Environment.getExternalStorageDirectory().getPath())) {
                    this.mDownloadManager.markRowDeleted(downloadId);
                    return;
                }
            }
        }
        this.mDownloadManager.remove(downloadId);
    }

    @Override // com.swd3emozillaonline.providers.downloads.ui.DownloadItem.DownloadSelectListener
    public boolean isDownloadSelected(long id) {
        return this.mSelectedIds.contains(Long.valueOf(id));
    }

    void handleDownloadsChanged() {
        checkSelectionForDeletedEntries();
        if (this.mQueuedDownloadId != null && moveToDownload(this.mQueuedDownloadId.longValue())) {
            if (this.mDateSortedCursor.getInt(this.mStatusColumnId) != 4 || !isPausedForWifi(this.mDateSortedCursor)) {
                this.mQueuedDialog.cancel();
            }
        }
    }

    private boolean isPausedForWifi(Cursor cursor) {
        return cursor.getInt(this.mReasonColumndId) == 3;
    }

    private void checkSelectionForDeletedEntries() {
        Set<Long> allIds = new HashSet<>();
        this.mDateSortedCursor.moveToFirst();
        while (!this.mDateSortedCursor.isAfterLast()) {
            allIds.add(Long.valueOf(this.mDateSortedCursor.getLong(this.mIdColumnId)));
            this.mDateSortedCursor.moveToNext();
        }
        Iterator<Long> iterator = this.mSelectedIds.iterator();
        while (iterator.hasNext()) {
            if (!allIds.contains(iterator.next())) {
                iterator.remove();
            }
        }
    }

    private boolean moveToDownload(long downloadId) {
        this.mDateSortedCursor.moveToFirst();
        while (!this.mDateSortedCursor.isAfterLast()) {
            if (this.mDateSortedCursor.getLong(this.mIdColumnId) != downloadId) {
                this.mDateSortedCursor.moveToNext();
            } else {
                return true;
            }
        }
        return false;
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialog) {
        this.mQueuedDownloadId = null;
        this.mQueuedDialog = null;
    }
}

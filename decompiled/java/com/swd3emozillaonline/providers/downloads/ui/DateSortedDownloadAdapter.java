package com.swd3emozillaonline.providers.downloads.ui;

import android.content.Context;
import android.database.Cursor;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import com.swd3emozillaonline.providers.DownloadManager;

/* JADX INFO: loaded from: classes.dex */
public class DateSortedDownloadAdapter extends DateSortedExpandableListAdapter {
    private DownloadAdapter mDelegate;

    public DateSortedDownloadAdapter(Context context, Cursor cursor, DownloadItem.DownloadSelectListener selectionListener) {
        super(context, cursor, cursor.getColumnIndexOrThrow(DownloadManager.COLUMN_LAST_MODIFIED_TIMESTAMP));
        this.mDelegate = new DownloadAdapter(context, cursor, selectionListener);
    }

    @Override // com.swd3emozillaonline.providers.downloads.ui.DateSortedExpandableListAdapter, android.widget.ExpandableListAdapter
    public View getChildView(int groupPosition, int childPosition, boolean isLastChild, View convertView, ViewGroup parent) {
        if (convertView == null || !(convertView instanceof RelativeLayout)) {
            convertView = this.mDelegate.newView();
        }
        if (moveCursorToChildPosition(groupPosition, childPosition)) {
            this.mDelegate.bindView(convertView);
        }
        return convertView;
    }
}

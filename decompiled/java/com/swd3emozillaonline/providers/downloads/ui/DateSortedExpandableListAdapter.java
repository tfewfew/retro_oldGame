package com.swd3emozillaonline.providers.downloads.ui;

import android.content.Context;
import android.database.ContentObserver;
import android.database.Cursor;
import android.database.DataSetObserver;
import android.os.Handler;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.DateSorter;
import android.widget.ExpandableListAdapter;
import android.widget.ExpandableListView;
import android.widget.TextView;
import com.softstar.swd3e.R;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class DateSortedExpandableListAdapter implements ExpandableListAdapter {
    private Context mContext;
    private Cursor mCursor;
    private int mDateIndex;
    private DateSorter mDateSorter;
    private int mIdIndex;
    private int[] mItemMap;
    private int mNumberOfBins;
    private Vector<DataSetObserver> mObservers = new Vector<>();

    private class ChangeObserver extends ContentObserver {
        public ChangeObserver() {
            super(new Handler());
        }

        @Override // android.database.ContentObserver
        public boolean deliverSelfNotifications() {
            return true;
        }

        @Override // android.database.ContentObserver
        public void onChange(boolean selfChange) {
            DateSortedExpandableListAdapter.this.refreshData();
        }
    }

    private class MyDataSetObserver extends DataSetObserver {
        private MyDataSetObserver() {
        }

        /* synthetic */ MyDataSetObserver(DateSortedExpandableListAdapter dateSortedExpandableListAdapter, MyDataSetObserver myDataSetObserver) {
            this();
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            DateSortedExpandableListAdapter.this.buildMap();
            for (DataSetObserver o : DateSortedExpandableListAdapter.this.mObservers) {
                o.onChanged();
            }
        }
    }

    public DateSortedExpandableListAdapter(Context context, Cursor cursor, int dateIndex) {
        this.mContext = context;
        this.mDateSorter = new DateSorter(context);
        this.mCursor = cursor;
        this.mIdIndex = cursor.getColumnIndexOrThrow("_id");
        cursor.registerContentObserver(new ChangeObserver());
        cursor.registerDataSetObserver(new MyDataSetObserver(this, null));
        this.mDateIndex = dateIndex;
        buildMap();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildMap() {
        int[] array = new int[5];
        for (int j = 0; j < 5; j++) {
            array[j] = 0;
        }
        this.mNumberOfBins = 0;
        int dateIndex = -1;
        if (this.mCursor.moveToFirst() && this.mCursor.getCount() > 0) {
            while (!this.mCursor.isAfterLast()) {
                long date = getLong(this.mDateIndex);
                int index = this.mDateSorter.getIndex(date);
                if (index > dateIndex) {
                    this.mNumberOfBins++;
                    if (index == 4) {
                        array[index] = this.mCursor.getCount() - this.mCursor.getPosition();
                        break;
                    }
                    dateIndex = index;
                }
                array[dateIndex] = array[dateIndex] + 1;
                this.mCursor.moveToNext();
            }
        }
        this.mItemMap = array;
    }

    byte[] getBlob(int cursorIndex) {
        return this.mCursor.getBlob(cursorIndex);
    }

    Context getContext() {
        return this.mContext;
    }

    int getInt(int cursorIndex) {
        return this.mCursor.getInt(cursorIndex);
    }

    long getLong(int cursorIndex) {
        return this.mCursor.getLong(cursorIndex);
    }

    String getString(int cursorIndex) {
        return this.mCursor.getString(cursorIndex);
    }

    int groupFromChildId(long childId) {
        int group = -1;
        this.mCursor.moveToFirst();
        while (!this.mCursor.isAfterLast()) {
            if (getLong(this.mIdIndex) != childId) {
                this.mCursor.moveToNext();
            } else {
                int bin = this.mDateSorter.getIndex(getLong(this.mDateIndex));
                if (5 != this.mNumberOfBins) {
                    group = 0;
                    for (int i = 0; i < bin; i++) {
                        if (this.mItemMap[i] != 0) {
                            group++;
                        }
                    }
                    break;
                }
                return bin;
            }
        }
        return group;
    }

    private int groupPositionToBin(int groupPosition) {
        if (groupPosition < 0 || groupPosition >= 5) {
            throw new AssertionError("group position out of range");
        }
        if (5 == this.mNumberOfBins || this.mNumberOfBins == 0) {
            return groupPosition;
        }
        int arrayPosition = -1;
        while (groupPosition > -1) {
            arrayPosition++;
            if (this.mItemMap[arrayPosition] != 0) {
                groupPosition--;
            }
        }
        return arrayPosition;
    }

    boolean moveCursorToPackedChildPosition(long packedPosition) {
        if (ExpandableListView.getPackedPositionType(packedPosition) != 1) {
            return false;
        }
        int groupPosition = ExpandableListView.getPackedPositionGroup(packedPosition);
        int childPosition = ExpandableListView.getPackedPositionChild(packedPosition);
        return moveCursorToChildPosition(groupPosition, childPosition);
    }

    boolean moveCursorToChildPosition(int groupPosition, int childPosition) {
        if (this.mCursor.isClosed()) {
            return false;
        }
        int groupPosition2 = groupPositionToBin(groupPosition);
        int index = childPosition;
        for (int i = 0; i < groupPosition2; i++) {
            index += this.mItemMap[i];
        }
        return this.mCursor.moveToPosition(index);
    }

    void refreshData() {
        if (!this.mCursor.isClosed()) {
            this.mCursor.requery();
        }
    }

    @Override // android.widget.ExpandableListAdapter
    public View getGroupView(int groupPosition, boolean isExpanded, View convertView, ViewGroup parent) {
        TextView item;
        if (convertView == null || !(convertView instanceof TextView)) {
            LayoutInflater factory = LayoutInflater.from(this.mContext);
            item = (TextView) factory.inflate(R.layout.list_group_header, (ViewGroup) null);
        } else {
            item = (TextView) convertView;
        }
        String label = this.mDateSorter.getLabel(groupPositionToBin(groupPosition));
        item.setText(label);
        return item;
    }

    @Override // android.widget.ExpandableListAdapter
    public View getChildView(int groupPosition, int childPosition, boolean isLastChild, View convertView, ViewGroup parent) {
        return null;
    }

    @Override // android.widget.ExpandableListAdapter
    public boolean areAllItemsEnabled() {
        return true;
    }

    @Override // android.widget.ExpandableListAdapter
    public boolean isChildSelectable(int groupPosition, int childPosition) {
        return true;
    }

    @Override // android.widget.ExpandableListAdapter
    public int getGroupCount() {
        return this.mNumberOfBins;
    }

    @Override // android.widget.ExpandableListAdapter
    public int getChildrenCount(int groupPosition) {
        return this.mItemMap[groupPositionToBin(groupPosition)];
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getGroup(int groupPosition) {
        return null;
    }

    @Override // android.widget.ExpandableListAdapter
    public Object getChild(int groupPosition, int childPosition) {
        return null;
    }

    @Override // android.widget.ExpandableListAdapter
    public long getGroupId(int groupPosition) {
        return groupPosition;
    }

    @Override // android.widget.ExpandableListAdapter
    public long getChildId(int groupPosition, int childPosition) {
        if (moveCursorToChildPosition(groupPosition, childPosition)) {
            return getLong(this.mIdIndex);
        }
        return 0L;
    }

    @Override // android.widget.ExpandableListAdapter
    public boolean hasStableIds() {
        return true;
    }

    @Override // android.widget.ExpandableListAdapter
    public void registerDataSetObserver(DataSetObserver observer) {
        this.mObservers.add(observer);
    }

    @Override // android.widget.ExpandableListAdapter
    public void unregisterDataSetObserver(DataSetObserver observer) {
        this.mObservers.remove(observer);
    }

    @Override // android.widget.ExpandableListAdapter
    public void onGroupExpanded(int groupPosition) {
    }

    @Override // android.widget.ExpandableListAdapter
    public void onGroupCollapsed(int groupPosition) {
    }

    @Override // android.widget.ExpandableListAdapter
    public long getCombinedChildId(long groupId, long childId) {
        return childId;
    }

    @Override // android.widget.ExpandableListAdapter
    public long getCombinedGroupId(long groupId) {
        return groupId;
    }

    @Override // android.widget.ExpandableListAdapter
    public boolean isEmpty() {
        return this.mCursor.isClosed() || this.mCursor.getCount() == 0;
    }
}

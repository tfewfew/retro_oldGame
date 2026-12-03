package com.swd3emozillaonline.providers.downloads.ui;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.CheckBox;
import android.widget.RelativeLayout;
import com.softstar.swd3e.R;

/* JADX INFO: loaded from: classes.dex */
public class DownloadItem extends RelativeLayout {
    private static float CHECKMARK_AREA = -1.0f;
    private CheckBox mCheckBox;
    private long mDownloadId;
    private boolean mIsInDownEvent;
    private DownloadSelectListener mListener;

    interface DownloadSelectListener {
        boolean isDownloadSelected(long j);

        void onDownloadSelectionChanged(long j, boolean z);
    }

    public DownloadItem(Context context, AttributeSet attrs, int defStyle) {
        super(context, attrs, defStyle);
        this.mIsInDownEvent = false;
        initialize();
    }

    public DownloadItem(Context context, AttributeSet attrs) {
        super(context, attrs);
        this.mIsInDownEvent = false;
        initialize();
    }

    public DownloadItem(Context context) {
        super(context);
        this.mIsInDownEvent = false;
        initialize();
    }

    private void initialize() {
        if (CHECKMARK_AREA == -1.0f) {
            CHECKMARK_AREA = getResources().getDimensionPixelSize(R.dimen.checkmark_area);
        }
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.mCheckBox = (CheckBox) findViewById(R.id.download_checkbox);
    }

    public void setDownloadId(long downloadId) {
        this.mDownloadId = downloadId;
    }

    public void setSelectListener(DownloadSelectListener listener) {
        this.mListener = listener;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent event) {
        boolean handled = false;
        switch (event.getAction()) {
            case 0:
                if (event.getX() < CHECKMARK_AREA) {
                    this.mIsInDownEvent = true;
                    handled = true;
                }
                break;
            case 1:
                if (this.mIsInDownEvent && event.getX() < CHECKMARK_AREA) {
                    toggleCheckMark();
                    handled = true;
                }
                this.mIsInDownEvent = false;
                break;
            case 3:
                this.mIsInDownEvent = false;
                break;
        }
        if (handled) {
            postInvalidate();
            return handled;
        }
        return super.onTouchEvent(event);
    }

    private void toggleCheckMark() {
        this.mCheckBox.toggle();
        this.mListener.onDownloadSelectionChanged(this.mDownloadId, this.mCheckBox.isChecked());
    }
}

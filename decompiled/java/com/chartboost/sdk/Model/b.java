package com.chartboost.sdk.Model;

import com.chartboost.sdk.Libraries.f;
import com.google.android.gms.plus.PlusShare;
import com.google.android.vending.expansion.downloader.DownloaderClientMarshaller;

/* JADX INFO: loaded from: classes.dex */
public class b {
    private static f.a d = f.a(f.a(PlusShare.KEY_CALL_TO_ACTION_URL, f.a()), f.a("id", f.a()), f.a("local-file", f.a()), f.a("buffer", f.a(f.b())));
    private static f.a e = f.a(f.a(PlusShare.KEY_CALL_TO_ACTION_URL, f.a()), f.a("checksum", f.a()), f.a("scale", f.a(f.b())), f.a("offset", f.a(f.b(f.a("x", f.b()), f.a("y", f.b())))));
    private static f.a f = f.b(f.a("video-landscape", f.a(d)), f.a("video-portrait", f.a(d)), f.a("ad-landscape", f.a(e)), f.a("frame-landscape", f.a(e)), f.a("close-landscape", f.a(e)), f.a("replay-landscape", f.a(e)), f.a("ad-portrait", f.a(e)), f.a("frame-portrait", f.a(e)), f.a("close-portrait", f.a(e)), f.a("replay-portrait", f.a(e)), f.a("video-click-button", f.a(e)), f.a("post-video-icon", f.a(e)), f.a("post-video-button", f.a(e)), f.a("video-confirmation-icon", f.a(e)), f.a("video-confirmation-button", f.a(e)), f.a("post-video-reward-icon", f.a(e)), f.a("blur-background", f.a(e)));
    private static f.a g = f.a(f.b(f.a(DownloaderClientMarshaller.PARAM_PROGRESS, f.a(f.b(f.a("delay", f.b()), f.a("background-color", f.a()), f.a("progress-color", f.a()), f.a("border-color", f.a()), f.a("radius", f.b())))), f.a("video-controls-togglable", f.a(f.c())), f.a("video-controls-background", f.b(f.a("color", f.a()), f.a("border-color", f.a()))), f.a("post-video-toaster", f.a(f.b(f.a("title", f.a()), f.a("tagline", f.a())))), f.a("pre-popup", f.a(f.b(f.a("title", f.a()), f.a("text", f.a()), f.a("confirm", f.a()), f.a("cancel", f.a())))), f.a("post-popup", f.a(f.b(f.a("title", f.a()), f.a("text", f.a()), f.a("confirm", f.a())))), f.a("cancel-popup", f.a(f.b(f.a("title", f.a()), f.a("text", f.a()), f.a("confirm", f.a()), f.a("cancel", f.a())))), f.a("confirmation", f.a(f.b(f.a("text", f.a()), f.a("color", f.a())))), f.a("video-progress-timer-enabled", f.a(f.c())), f.a("post-video-reward-toaster", f.a(f.b(f.a("text", f.a()), f.a("position", f.a("inside-top", "outside-bottom"))))), f.a("play-another-popup", f.a(f.b(f.a("skip-confirmation", f.c()), f.a("title", f.a()), f.a("text", f.a()), f.a("cancel", f.a()), f.a("confirm", f.a()))))));
    public static f.a a = f.b(f.a("close", e), f.a("header-center", e), f.a("header-tile", e));
    private static f.a h = f.b(f.a(f.a("type", f.a()), f.a("name", f.a()), f.a("cgn", f.a()), f.a("more_type", f.a()), f.a("assets", f.a(f.a("icon", e))), f.a("text", f.a()), f.a("link", f.a(f.a())), f.a("itunes_id", f.a(f.a()))));
    public static f.a b = f.a(f.a("status", com.chartboost.sdk.Libraries.a.a), f.a("ad_id", f.a()), f.a("to", f.a()), f.a("type", f.a()), f.a("native", f.a(f.a())), f.a("message", f.a()), f.a("link", f.a()), f.a("cgn", f.a()), f.a("creative", f.a()), f.a("assets", f), f.a("ux", g), f.a("reward", f.a(f.a((Class<?>) Object.class))));
    public static f.a c = f.a(f.a("status", com.chartboost.sdk.Libraries.a.a), f.a("message", f.a()), f.a("type", f.a()), f.a("assets", a), f.a("cells", h));
}

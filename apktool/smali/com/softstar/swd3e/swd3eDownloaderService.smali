.class public Lcom/softstar/swd3e/swd3eDownloaderService;
.super Lcom/google/android/vending/expansion/downloader/impl/DownloaderService;
.source "swd3eDownloaderService.java"


# static fields
.field private static final BASE64_PUBLIC_KEY:Ljava/lang/String; = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAhjZuZdfvdAPVRv5/pfwDql/34s9nqz59xN4uDqNp1uLup7KJ8GzW3ugYwoEmMxWyRiGQe4deVJHgmGlVsKAjuK01v5gV3BJJPTlh0zTwCOEaOTc5rEinTNKtgtuLH06QyQWW5mYl7VujfQVITDJy1FQ5gzl2LQlW9MPjt3dz5CmoQO84ilkMoSPc8A96CsToMH6W5ufm5oRFKSgMK+VbaqRi9IMZzCx+2rhCSWs5DQXwiaEkjB6jBgBBTfFY/uI4PF9eNKHOtj0UGAmSqSWvECmh87zxNfv8eLZ73V/TEBa3HnR2l8h2kyWbVzllPWGHDvJ8pRmC0G1lSuwtAv6xdQIDAQAB"

.field private static final SALT:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 29
    const/16 v0, 0x14

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/softstar/swd3e/swd3eDownloaderService;->SALT:[B

    .line 32
    return-void

    .line 29
    :array_0
    .array-data 1
        0x1t
        0x2bt
        -0xct
        -0x1t
        0x36t
        0x62t
        -0x64t
        -0xct
        0x2bt
        0x2t
        -0x8t
        -0x4t
        0x9t
        0x5t
        -0x6at
        -0x6ct
        -0x21t
        0x2dt
        -0x1t
        0x54t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 25
    invoke-direct {p0}, Lcom/google/android/vending/expansion/downloader/impl/DownloaderService;-><init>()V

    return-void
.end method


# virtual methods
.method public getAlarmReceiverClassName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 60
    const-class v0, Lcom/softstar/swd3e/swd3eAlarmReceiver;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPublicKey()Ljava/lang/String;
    .locals 1

    .prologue
    .line 40
    const-string v0, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAhjZuZdfvdAPVRv5/pfwDql/34s9nqz59xN4uDqNp1uLup7KJ8GzW3ugYwoEmMxWyRiGQe4deVJHgmGlVsKAjuK01v5gV3BJJPTlh0zTwCOEaOTc5rEinTNKtgtuLH06QyQWW5mYl7VujfQVITDJy1FQ5gzl2LQlW9MPjt3dz5CmoQO84ilkMoSPc8A96CsToMH6W5ufm5oRFKSgMK+VbaqRi9IMZzCx+2rhCSWs5DQXwiaEkjB6jBgBBTfFY/uI4PF9eNKHOtj0UGAmSqSWvECmh87zxNfv8eLZ73V/TEBa3HnR2l8h2kyWbVzllPWGHDvJ8pRmC0G1lSuwtAv6xdQIDAQAB"

    return-object v0
.end method

.method public getSALT()[B
    .locals 1

    .prologue
    .line 50
    sget-object v0, Lcom/softstar/swd3e/swd3eDownloaderService;->SALT:[B

    return-object v0
.end method

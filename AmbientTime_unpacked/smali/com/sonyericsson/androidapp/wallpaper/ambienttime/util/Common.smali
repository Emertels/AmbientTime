.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;
.super Ljava/lang/Object;
.source "Common.java"


# static fields
.field private static final CLASS_NAME:Ljava/lang/String; = "Common"

.field public static final DEBUG:Z

.field public static final ERROR:Z

.field public static final WARNING:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 100
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 113
    return-void
.end method

.method public static getStringLength(I)I
    .locals 1
    .param p0, "number"    # I

    .prologue
    .line 86
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0
.end method

.method public static traceError(Ljava/lang/String;Ljava/lang/Error;)V
    .locals 0
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "er"    # Ljava/lang/Error;

    .prologue
    .line 78
    return-void
.end method

.method public static traceException(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 0
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "ex"    # Ljava/lang/Exception;

    .prologue
    .line 56
    return-void
.end method

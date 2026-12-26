.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;
.super Ljava/lang/Object;
.source "PairArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "S:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final CLASS_NAME:Ljava/lang/String; = "PairArray"

.field private static final HEADER:Ljava/lang/String; = "<?xml verion=\'1.0\' encoding=\'utf-8\'?>\n"

.field private static final PAIR_ARRAY_ED_TAG:Ljava/lang/String; = "</PairArray>\n"

.field private static final PAIR_ARRAY_ST_TAG:Ljava/lang/String; = "<PairArray>\n"


# instance fields
.field private mKeyClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<TT;>;"
        }
    .end annotation
.end field

.field private mObjectClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<TS;>;"
        }
    .end annotation
.end field

.field private mValues:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair",
            "<TT;TS;>;>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>()V
    .locals 0

    .prologue
    .line 48
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->init()V

    .line 50
    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<TT;>;",
            "Ljava/lang/Class",
            "<TS;>;)V"
        }
    .end annotation

    .prologue
    .line 56
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    .local p1, "keyclass":Ljava/lang/Class;, "Ljava/lang/Class<TT;>;"
    .local p2, "objectclass":Ljava/lang/Class;, "Ljava/lang/Class<TS;>;"
    invoke-direct {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mKeyClass:Ljava/lang/Class;

    .line 59
    iput-object p2, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mObjectClass:Ljava/lang/Class;

    .line 60
    return-void
.end method

.method private getClassTypeObject(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 406
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    const/4 v1, 0x0

    .line 407
    .local v1, "retValue":Ljava/lang/Object;
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 409
    .local v2, "typeClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 410
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 431
    .end local v1    # "retValue":Ljava/lang/Object;
    :goto_0
    return-object v1

    .line 411
    .restart local v1    # "retValue":Ljava/lang/Object;
    :cond_0
    const-class v3, Ljava/lang/Integer;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 412
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .local v1, "retValue":Ljava/lang/Integer;
    goto :goto_0

    .line 413
    .local v1, "retValue":Ljava/lang/Object;
    :cond_1
    const-class v3, Ljava/lang/Long;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 414
    invoke-static {p2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    .local v1, "retValue":Ljava/lang/Long;
    goto :goto_0

    .line 415
    .local v1, "retValue":Ljava/lang/Object;
    :cond_2
    const-class v3, Ljava/lang/Float;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 416
    invoke-static {p2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    .local v1, "retValue":Ljava/lang/Float;
    goto :goto_0

    .line 417
    .local v1, "retValue":Ljava/lang/Object;
    :cond_3
    const-class v3, Ljava/lang/Double;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 418
    invoke-static {p2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v1

    .local v1, "retValue":Ljava/lang/Double;
    goto :goto_0

    .line 419
    .local v1, "retValue":Ljava/lang/Object;
    :cond_4
    const-class v3, Ljava/lang/Byte;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 420
    invoke-static {p2}, Ljava/lang/Byte;->valueOf(Ljava/lang/String;)Ljava/lang/Byte;

    move-result-object v1

    .local v1, "retValue":Ljava/lang/Byte;
    goto :goto_0

    .line 421
    .local v1, "retValue":Ljava/lang/Object;
    :cond_5
    const-class v3, Ljava/lang/Short;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 422
    invoke-static {p2}, Ljava/lang/Short;->valueOf(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object v1

    .local v1, "retValue":Ljava/lang/Short;
    goto :goto_0

    .line 423
    .local v1, "retValue":Ljava/lang/Object;
    :cond_6
    const-class v3, Ljava/lang/Boolean;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 424
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    .local v1, "retValue":Ljava/lang/Boolean;
    goto :goto_0

    .line 426
    .local v1, "retValue":Ljava/lang/Object;
    :cond_7
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 427
    .local v0, "cce":Ljava/lang/ClassCastException;
    invoke-virtual {v0}, Ljava/lang/ClassCastException;->fillInStackTrace()Ljava/lang/Throwable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/ClassCastException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 428
    throw v0
.end method

.method private getParsePairS(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 11
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")TS;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 363
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    const/4 v7, 0x0

    .line 365
    .local v7, "keyValue":Ljava/lang/Object;, "TS;"
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 366
    .local v5, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getClassTypeObject(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 367
    .local v6, "keyObj":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 370
    .local v0, "constructors":[Ljava/lang/reflect/Constructor;
    :try_start_0
    iget-object v8, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mObjectClass:Ljava/lang/Class;

    invoke-virtual {v8, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 371
    iget-object v8, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mObjectClass:Ljava/lang/Class;

    invoke-virtual {v5, v8}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 372
    :cond_0
    array-length v1, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 373
    .local v1, "count":I
    const/4 v4, 0x0

    .line 374
    .local v4, "isOk":Z
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-lt v3, v1, :cond_2

    .line 385
    .end local v7    # "keyValue":Ljava/lang/Object;, "TS;"
    :goto_1
    if-nez v4, :cond_1

    .line 386
    const/4 v7, 0x0

    .line 393
    .end local v1    # "count":I
    .end local v3    # "i":I
    .end local v4    # "isOk":Z
    :cond_1
    :goto_2
    return-object v7

    .line 376
    .restart local v1    # "count":I
    .restart local v3    # "i":I
    .restart local v4    # "isOk":Z
    .restart local v7    # "keyValue":Ljava/lang/Object;, "TS;"
    :cond_2
    :try_start_1
    aget-object v8, v0, v3

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v6, v9, v10

    invoke-virtual {v8, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v7

    .line 381
    const/4 v4, 0x1

    .line 382
    goto :goto_1

    .line 377
    :catch_0
    move-exception v2

    .line 374
    .local v2, "ex":Ljava/lang/Exception;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 389
    .end local v1    # "count":I
    .end local v2    # "ex":Ljava/lang/Exception;
    .end local v3    # "i":I
    .end local v4    # "isOk":Z
    :catch_1
    move-exception v2

    .line 390
    .restart local v2    # "ex":Ljava/lang/Exception;
    const-string v8, "PairArray"

    invoke-static {v8, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->traceException(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_2
.end method

.method private getParsePairT(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 11
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 322
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    const/4 v7, 0x0

    .line 324
    .local v7, "keyValue":Ljava/lang/Object;, "TT;"
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 325
    .local v5, "keyClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getClassTypeObject(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 326
    .local v6, "keyObj":Ljava/lang/Object;
    iget-object v8, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mKeyClass:Ljava/lang/Class;

    .line 327
    invoke-virtual {v8}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 329
    .local v0, "constructors":[Ljava/lang/reflect/Constructor;
    iget-object v8, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mKeyClass:Ljava/lang/Class;

    invoke-virtual {v8, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 330
    iget-object v8, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mKeyClass:Ljava/lang/Class;

    invoke-virtual {v8, v6}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 331
    array-length v1, v0

    .line 332
    .local v1, "count":I
    const/4 v4, 0x0

    .line 333
    .local v4, "isOk":Z
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-lt v3, v1, :cond_1

    .line 344
    :goto_1
    if-nez v4, :cond_0

    .line 345
    const/4 v7, 0x0

    .line 349
    .end local v1    # "count":I
    .end local v3    # "i":I
    .end local v4    # "isOk":Z
    .end local v7    # "keyValue":Ljava/lang/Object;, "TT;"
    :cond_0
    return-object v7

    .line 335
    .restart local v1    # "count":I
    .restart local v3    # "i":I
    .restart local v4    # "isOk":Z
    .restart local v7    # "keyValue":Ljava/lang/Object;, "TT;"
    :cond_1
    :try_start_0
    aget-object v8, v0, v3

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v7, v9, v10

    invoke-virtual {v8, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v7

    .line 340
    const/4 v4, 0x1

    .line 341
    goto :goto_1

    .line 336
    :catch_0
    move-exception v2

    .line 333
    .local v2, "ex":Ljava/lang/Exception;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method private parseSetPair(Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .param p1, "data"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 271
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    const/4 v8, 0x0

    .line 272
    .local v8, "ret":Ljava/lang/String;
    const-string v9, "<Pair "

    invoke-virtual {p1, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 273
    .local v0, "index":I
    if-ltz v0, :cond_1

    .line 274
    const-string v9, "<Pair "

    .line 275
    const-string v10, "<Pair "

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v10, v0

    .line 274
    invoke-virtual {p1, v9, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    .line 276
    .local v4, "nextIndex":I
    if-ltz v4, :cond_0

    .line 277
    const-string v9, "<Pair "

    .line 278
    const-string v10, "<Pair "

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v10, v0

    .line 277
    invoke-virtual {p1, v9, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v9

    invoke-virtual {p1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 280
    :cond_0
    const-string v9, "key_type="

    invoke-virtual {p1, v9, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 281
    const-string v9, "key_value="

    invoke-virtual {p1, v9, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    .line 282
    const-string v9, "key_type="

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v9, v0

    .line 283
    add-int/lit8 v10, v4, -0x1

    .line 282
    invoke-virtual {p1, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 285
    .local v2, "keyType":Ljava/lang/String;
    move v0, v4

    .line 286
    const-string v9, "object_type="

    invoke-virtual {p1, v9, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    .line 288
    const-string v9, "key_value="

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v9, v0

    add-int/lit8 v10, v4, -0x1

    .line 287
    invoke-virtual {p1, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 290
    .local v1, "keyString":Ljava/lang/String;
    move v0, v4

    .line 291
    const-string v9, "object_value="

    invoke-virtual {p1, v9, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    .line 293
    const-string v9, "object_type="

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v9, v0

    add-int/lit8 v10, v4, -0x1

    .line 292
    invoke-virtual {p1, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 295
    .local v6, "objectType":Ljava/lang/String;
    move v0, v4

    .line 296
    const-string v9, "/>\n"

    invoke-virtual {p1, v9, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    .line 298
    const-string v9, "object_value="

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v9, v0

    .line 297
    invoke-virtual {p1, v9, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 300
    .local v5, "objectString":Ljava/lang/String;
    invoke-direct {p0, v2, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getParsePairT(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 302
    .local v3, "keyValue":Ljava/lang/Object;, "TT;"
    invoke-direct {p0, v6, v5}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getParsePairS(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 304
    .local v7, "objectValue":Ljava/lang/Object;, "TS;"
    if-eqz v3, :cond_1

    .line 305
    invoke-virtual {p0, v3, v7}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 308
    .end local v1    # "keyString":Ljava/lang/String;
    .end local v2    # "keyType":Ljava/lang/String;
    .end local v3    # "keyValue":Ljava/lang/Object;, "TT;"
    .end local v4    # "nextIndex":I
    .end local v5    # "objectString":Ljava/lang/String;
    .end local v6    # "objectType":Ljava/lang/String;
    .end local v7    # "objectValue":Ljava/lang/Object;, "TS;"
    :cond_1
    return-object v8
.end method


# virtual methods
.method public add(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TS;)V"
        }
    .end annotation

    .prologue
    .line 142
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    .local p1, "key":Ljava/lang/Object;, "TT;"
    .local p2, "object":Ljava/lang/Object;, "TS;"
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    new-instance v1, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    invoke-direct {v1, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    return-void
.end method

.method public get(I)Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;
    .locals 1
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair",
            "<TT;TS;>;"
        }
    .end annotation

    .prologue
    .line 188
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    return-object v0
.end method

.method public getObject(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TS;"
        }
    .end annotation

    .prologue
    .line 75
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    .local p1, "key":Ljava/lang/Object;, "TT;"
    const/4 v3, 0x0

    .line 77
    .local v3, "object":Ljava/lang/Object;, "TS;"
    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 80
    .local v0, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v0, :cond_0

    .line 92
    .end local v3    # "object":Ljava/lang/Object;, "TS;"
    :goto_1
    return-object v3

    .line 81
    .restart local v3    # "object":Ljava/lang/Object;, "TS;"
    :cond_0
    :try_start_0
    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    .line 82
    .local v4, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    iget-object v5, v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mKey:Ljava/lang/Object;

    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 83
    iget-object v3, v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 84
    goto :goto_1

    .line 80
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 88
    .end local v4    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    :catch_0
    move-exception v1

    .line 89
    .local v1, "ex":Ljava/lang/Exception;
    const-string v5, "PairArray"

    invoke-static {v5, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->traceException(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_1
.end method

.method public getObject(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TS;)TS;"
        }
    .end annotation

    .prologue
    .line 102
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    .local p1, "key":Ljava/lang/Object;, "TT;"
    .local p2, "defret":Ljava/lang/Object;, "TS;"
    invoke-virtual {p0, p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->getObject(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 103
    .local v0, "ret":Ljava/lang/Object;, "TS;"
    if-nez v0, :cond_0

    .line 104
    move-object v0, p2

    .line 106
    :cond_0
    return-object v0
.end method

.method public hasKey(Ljava/lang/Object;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .prologue
    .line 115
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    .local p1, "key":Ljava/lang/Object;, "TT;"
    const/4 v2, 0x0

    .line 117
    .local v2, "hasKey":Z
    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 120
    .local v0, "count":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-lt v3, v0, :cond_0

    .line 132
    :goto_1
    return v2

    .line 121
    :cond_0
    :try_start_0
    iget-object v5, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    .line 122
    .local v4, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    iget-object v5, v4, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mKey:Ljava/lang/Object;

    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v5

    if-eqz v5, :cond_1

    .line 123
    const/4 v2, 0x1

    .line 124
    goto :goto_1

    .line 120
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 128
    .end local v4    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    :catch_0
    move-exception v1

    .line 129
    .local v1, "ex":Ljava/lang/Exception;
    const-string v5, "PairArray"

    invoke-static {v5, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->traceException(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_1
.end method

.method protected init()V
    .locals 1

    .prologue
    .line 66
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    .line 67
    return-void
.end method

.method public perseSet(Ljava/lang/String;)Z
    .locals 5
    .param p1, "data"    # Ljava/lang/String;

    .prologue
    .line 240
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    const/4 v3, 0x0

    .line 242
    .local v3, "ret":Z
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    .line 244
    const-string v4, "<PairArray>\n"

    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 245
    .local v1, "index":I
    if-ltz v1, :cond_1

    .line 248
    :try_start_0
    const-string v4, "<PairArray>\n"

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v1

    .line 247
    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 251
    .local v2, "nextdata":Ljava/lang/String;
    :cond_0
    invoke-direct {p0, v2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->parseSetPair(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 252
    if-nez v2, :cond_0

    .line 254
    const/4 v3, 0x1

    .line 261
    .end local v2    # "nextdata":Ljava/lang/String;
    :cond_1
    :goto_0
    return v3

    .line 255
    :catch_0
    move-exception v0

    .line 256
    .local v0, "ex":Ljava/lang/Exception;
    const-string v4, "PairArray"

    invoke-static {v4, v0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->traceException(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 257
    invoke-virtual {p0}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->removeAll()V

    goto :goto_0
.end method

.method public remove(Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 150
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    .local p1, "key":Ljava/lang/Object;, "TT;"
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 153
    .local v0, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v0, :cond_0

    .line 164
    :goto_1
    return-void

    .line 154
    :cond_0
    :try_start_0
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    .line 155
    .local v3, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    iget-object v4, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mKey:Ljava/lang/Object;

    if-ne v4, p1, :cond_1

    .line 156
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 161
    .end local v3    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    :catch_0
    move-exception v1

    .line 162
    .local v1, "ex":Ljava/lang/Exception;
    const-string v4, "PairArray"

    invoke-static {v4, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->traceException(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_1

    .line 153
    .end local v1    # "ex":Ljava/lang/Exception;
    .restart local v3    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public removeAll()V
    .locals 1

    .prologue
    .line 170
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 171
    return-void
.end method

.method public replace(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TS;)V"
        }
    .end annotation

    .prologue
    .line 197
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    .local p1, "key":Ljava/lang/Object;, "TT;"
    .local p2, "object":Ljava/lang/Object;, "TS;"
    invoke-virtual {p0, p1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->hasKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 198
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 200
    .local v0, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v0, :cond_0

    .line 214
    .end local v0    # "count":I
    .end local v2    # "i":I
    :goto_1
    return-void

    .line 201
    .restart local v0    # "count":I
    .restart local v2    # "i":I
    :cond_0
    :try_start_0
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    .line 202
    .local v3, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    iget-object v4, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mKey:Ljava/lang/Object;

    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 203
    iput-object p2, v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->mObject:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 207
    .end local v3    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    :catch_0
    move-exception v1

    .line 208
    .local v1, "ex":Ljava/lang/Exception;
    const-string v4, "PairArray"

    invoke-static {v4, v1}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Common;->traceException(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_1

    .line 200
    .end local v1    # "ex":Ljava/lang/Exception;
    .restart local v3    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 212
    .end local v0    # "count":I
    .end local v2    # "i":I
    .end local v3    # "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1
.end method

.method public serialize()Ljava/lang/String;
    .locals 5

    .prologue
    .line 221
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 223
    .local v1, "count":I
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 224
    .local v0, "buf":Ljava/lang/StringBuffer;
    const-string v4, "<?xml verion=\'1.0\' encoding=\'utf-8\'?>\n<PairArray>\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 225
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v1, :cond_0

    .line 229
    const-string v4, "</PairArray>\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 231
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 226
    :cond_0
    iget-object v4, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;

    .line 227
    .local v3, "pair":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair<TT;TS;>;"
    invoke-virtual {v3}, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/Pair;->serialize()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 225
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public size()I
    .locals 1

    .prologue
    .line 178
    .local p0, "this":Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;, "Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray<TT;TS;>;"
    iget-object v0, p0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/util/PairArray;->mValues:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

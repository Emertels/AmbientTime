.class public Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/StaticField;
.super Ljava/lang/Object;
.source "StaticField.java"


# static fields
.field private static final APP_ATTRIBUTE:I = 0x0

.field public static final APP_ATTRIB_BROWER_ALPHA:I = 0x101

.field public static final APP_ATTRIB_FADE_ALPHA:I = 0x102

.field public static final CLOCK_BITMAP_COUNT:I = 0x35

.field public static final CLOCK_BITMAP_POS_AM:I = 0x33

.field public static final CLOCK_BITMAP_POS_CLOCK_NUM_ED:I = 0xb

.field public static final CLOCK_BITMAP_POS_CLOCK_NUM_ST:I = 0x1

.field public static final CLOCK_BITMAP_POS_COLON:I = 0x0

.field public static final CLOCK_BITMAP_POS_DATE_DAY_ED:I = 0x12

.field public static final CLOCK_BITMAP_POS_DATE_DAY_ST:I = 0xc

.field public static final CLOCK_BITMAP_POS_DATE_MONTH_ED:I = 0x1e

.field public static final CLOCK_BITMAP_POS_DATE_MONTH_ST:I = 0x13

.field public static final CLOCK_BITMAP_POS_DATE_NUM_ED:I = 0x28

.field public static final CLOCK_BITMAP_POS_DATE_NUM_ST:I = 0x1f

.field public static final CLOCK_BITMAP_POS_PM:I = 0x34

.field public static final CLOCK_BITMAP_POS_YEAR_NUM_ED:I = 0x32

.field public static final CLOCK_BITMAP_POS_YEAR_NUM_ST:I = 0x29

.field private static final DB_ATTRIBUTE:I = 0x10000000

.field public static final DB_NUMBER_DWAW_MODE:I = 0x30000001

.field public static final DEFAULT_ANIMATION_WITH_BLUR:Z = true

.field public static final DRAW_DEFAULT_ALPHA:I = 0xff

.field public static final DRAW_MAX_ALPHA_RATE:D = 1.0

.field public static final FADE_TIME:I = 0x1f4

.field public static final ICON_INFO_ATTRIB_BUTTERY_LEVEL:I = 0x10000

.field public static final ICON_INFO_ATTRIB_HOME:I = 0x10004

.field public static final ICON_INFO_ATTRIB_MISSED_CALL:I = 0x10002

.field public static final ICON_INFO_ATTRIB_SIGNAL_STRENGTH:I = 0x10003

.field public static final ICON_INFO_ATTRIB_UNREAD_MAIL:I = 0x10001

.field public static final LANG_CODE_EN:Ljava/lang/String; = "en"

.field public static final LANG_CODE_JA:Ljava/lang/String; = "ja"

.field public static final MAJOR_REVISION:I = 0x0

.field public static final MAX_OBJECT_COUNT:I = 0x6

.field public static final MINOR_REVISION:I = 0x0

.field public static final OBJECT_ANGLE_ALPHA:I = 0x9

.field public static final OBJECT_ANGLE_LENGTH:I = 0x8

.field public static final OBJECT_BACK_DOWN_TIME:I = 0x1e

.field public static final OBJECT_COLOR_INDEX:I = 0x11

.field public static final OBJECT_CONTEXT:I = 0x50

.field public static final OBJECT_DEFAULT_COLORS:[I

.field public static final OBJECT_DEVICE_SHAKE_DIRECTION:I = 0x1a

.field public static final OBJECT_DEVICE_SHAKE_VALUE_X:I = 0x1b

.field public static final OBJECT_DEVICE_SHAKE_VALUE_Y:I = 0x1c

.field public static final OBJECT_DEVICE_SHAKE_VALUE_Z:I = 0x1d

.field public static final OBJECT_DRAW_LAYER:I = 0xe

.field public static final OBJECT_FIRST_COLORS:[I

.field public static final OBJECT_FLING_REVOLUTION:I = 0x18

.field public static final OBJECT_IS_CATCH:I = 0x3

.field public static final OBJECT_IS_DEVICE_SHAKE:I = 0x19

.field public static final OBJECT_IS_FLING:I = 0x17

.field public static final OBJECT_IS_MOVE:I = 0x2

.field public static final OBJECT_IS_MOVE_DISPOSE:I = 0x1

.field public static final OBJECT_IS_SINGLE_TAP:I = 0x10

.field public static final OBJECT_MOVE_X:I = 0xb

.field public static final OBJECT_MOVE_Y:I = 0xc

.field public static final OBJECT_OBJECT_UNLOCK:I = 0x40

.field public static final OBJECT_RADIAN_OF_TIME_HOUR:I = 0x4

.field public static final OBJECT_RADIAN_OF_TIME_MILISEC:I = 0x7

.field public static final OBJECT_RADIAN_OF_TIME_MINUTE:I = 0x5

.field public static final OBJECT_RADIAN_OF_TIME_SEC:I = 0x6

.field public static final OBJECT_RENDER_TIME:I = 0x12

.field public static final OBJECT_SIZE:I = 0xd

.field public static final OBJECT_SPEED:I = 0xa

.field public static final OBJECT_TARGET_ANGLE_ALPHA:I = 0x14

.field public static final OBJECT_TARGET_ANGLE_LENGTH:I = 0x13

.field public static final OBJECT_TARGET_RADIAN_OF_TIME_HOUR:I = 0x15

.field public static final OBJECT_TARGET_RADIAN_OF_TIME_MINUTE:I = 0x16

.field public static final OBJECT_UNREAD_MAIL_ORB:I = 0xf

.field public static final VERSION:I = 0x1

.field public static final lOCAL_ATTRIBUTE:I = 0x70000000


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .prologue
    const/16 v9, 0xe0

    const/16 v8, 0x80

    const/16 v7, 0x1f

    const/16 v6, 0xc8

    const/16 v5, 0xff

    .line 53
    const/16 v0, 0x11

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 54
    invoke-static {v5, v6, v7, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x1

    .line 55
    const/16 v2, 0x73

    invoke-static {v5, v6, v2, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x2

    .line 56
    invoke-static {v5, v6, v6, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x3

    .line 57
    const/16 v2, 0x96

    invoke-static {v5, v2, v6, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x4

    .line 58
    invoke-static {v5, v7, v6, v7}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x5

    .line 59
    invoke-static {v5, v7, v6, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x6

    .line 60
    const/16 v2, 0x88

    invoke-static {v5, v7, v2, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x7

    .line 61
    invoke-static {v5, v7, v7, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0x8

    .line 62
    const/16 v2, 0x96

    invoke-static {v5, v2, v7, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0x9

    .line 63
    invoke-static {v5, v6, v7, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0xa

    .line 64
    const/16 v2, 0xd0

    invoke-static {v5, v2, v8, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0xb

    .line 65
    const/16 v2, 0x96

    invoke-static {v5, v8, v2, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0xc

    .line 66
    const/16 v2, 0xca

    invoke-static {v5, v8, v2, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0xd

    .line 67
    invoke-static {v5, v8, v9, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0xe

    .line 68
    const/16 v2, 0xcb

    const/16 v3, 0xcb

    const/16 v4, 0xcb

    invoke-static {v5, v2, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0xf

    .line 69
    invoke-static {v5, v9, v9, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/16 v1, 0x10

    .line 70
    const/16 v2, 0xa0

    invoke-static {v5, v9, v2, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    .line 53
    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/StaticField;->OBJECT_DEFAULT_COLORS:[I

    .line 72
    const/4 v0, 0x6

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 73
    invoke-static {v5, v7, v8, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x1

    .line 74
    const/16 v2, 0x27

    const/16 v3, 0x6f

    invoke-static {v5, v2, v3, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x2

    .line 75
    const/16 v2, 0x2f

    const/16 v3, 0x5f

    invoke-static {v5, v2, v3, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x3

    .line 76
    const/16 v2, 0x37

    const/16 v3, 0x4f

    invoke-static {v5, v2, v3, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x4

    .line 77
    const/16 v2, 0x3f

    const/16 v3, 0x3f

    invoke-static {v5, v2, v3, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    const/4 v1, 0x5

    .line 78
    const/16 v2, 0x47

    const/16 v3, 0x2f

    invoke-static {v5, v2, v3, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    aput v2, v0, v1

    .line 72
    sput-object v0, Lcom/sonyericsson/androidapp/wallpaper/ambienttime/view/StaticField;->OBJECT_FIRST_COLORS:[I

    .line 27
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

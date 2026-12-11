.class public final Lcom/hook/doubaoime/style/DrawTraceHook;
.super Lcom/hook/doubaoime/style/xp/XC_MethodHook;
.source "DrawTraceHook.smali"

.field private static final COUNT_RECT:Ljava/util/concurrent/atomic/AtomicInteger;
.field private static final COUNT_TEXT10:Ljava/util/concurrent/atomic/AtomicInteger;
.field private static final COUNT_TEXT9:Ljava/util/concurrent/atomic/AtomicInteger;
.field private static final COUNT_GRADIENT:Ljava/util/concurrent/atomic/AtomicInteger;
.field private static final COUNT_FILL_PATH:Ljava/util/concurrent/atomic/AtomicInteger;
.field private static final COUNT_FILL_ROUND:Ljava/util/concurrent/atomic/AtomicInteger;
.field private static final COUNT_FILL_GRADIENT:Ljava/util/concurrent/atomic/AtomicInteger;
.field private static final COUNT_SHADOW:Ljava/util/concurrent/atomic/AtomicInteger;
.field private static final COUNT_XY_SHADOW:Ljava/util/concurrent/atomic/AtomicInteger;
.field private static keyRewriteCount:I
.field private final channel:Ljava/lang/String;
.field private final counter:Ljava/util/concurrent/atomic/AtomicInteger;

.method static constructor <clinit>()V
    .registers 2
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    sput-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_RECT:Ljava/util/concurrent/atomic/AtomicInteger;
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    sput-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_TEXT10:Ljava/util/concurrent/atomic/AtomicInteger;
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    sput-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_TEXT9:Ljava/util/concurrent/atomic/AtomicInteger;
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    sput-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_GRADIENT:Ljava/util/concurrent/atomic/AtomicInteger;
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    sput-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_FILL_PATH:Ljava/util/concurrent/atomic/AtomicInteger;
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    sput-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_FILL_ROUND:Ljava/util/concurrent/atomic/AtomicInteger;
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    sput-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_FILL_GRADIENT:Ljava/util/concurrent/atomic/AtomicInteger;
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    sput-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_SHADOW:Ljava/util/concurrent/atomic/AtomicInteger;
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    sput-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_XY_SHADOW:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    invoke-direct {p0}, Lcom/hook/doubaoime/style/xp/XC_MethodHook;-><init>()V
    iput-object p1, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;

    const-string v0, "drawRect"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_text10
    sget-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_RECT:Ljava/util/concurrent/atomic/AtomicInteger;
    iput-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->counter:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void

    :cond_text10
    const-string v0, "drawText10"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_text9
    sget-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_TEXT10:Ljava/util/concurrent/atomic/AtomicInteger;
    iput-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->counter:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void

    :cond_text9
    const-string v0, "drawText9"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_fill_path
    sget-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_TEXT9:Ljava/util/concurrent/atomic/AtomicInteger;
    iput-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->counter:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void

    :cond_fill_path
    const-string v0, "fillRectPath"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_fill_round
    sget-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_FILL_PATH:Ljava/util/concurrent/atomic/AtomicInteger;
    iput-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->counter:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void

    :cond_fill_round
    const-string v0, "fillRectRound"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_fill_gradient
    sget-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_FILL_ROUND:Ljava/util/concurrent/atomic/AtomicInteger;
    iput-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->counter:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void

    :cond_fill_gradient
    const-string v0, "fillRectGradient"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_gradient
    sget-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_FILL_GRADIENT:Ljava/util/concurrent/atomic/AtomicInteger;
    iput-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->counter:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void

    :cond_gradient
    const-string v0, "drawShadow"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_xy_shadow
    sget-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_SHADOW:Ljava/util/concurrent/atomic/AtomicInteger;
    iput-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->counter:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void

    :cond_xy_shadow
    const-string v0, "drawXYAxisShadow"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_gradient_default
    sget-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_XY_SHADOW:Ljava/util/concurrent/atomic/AtomicInteger;
    iput-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->counter:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void

    :cond_gradient_default
    sget-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT_GRADIENT:Ljava/util/concurrent/atomic/AtomicInteger;
    iput-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->counter:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void
.end method


.method public beforeHookedMethod(Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;)V
    .locals 10
    :try_start_key
    # Recolor opaque/semitransparent black text to the Nijing dark blue.
    iget-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;
    const-string v1, "drawText10"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :check_shadow_channel

    invoke-virtual {p1}, Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;->getArgs()[Ljava/lang/Object;
    move-result-object v2
    array-length v3, v2
    const/16 v1, 0xa
    if-ne v3, v1, :key_done

    const/4 v1, 0x4
    aget-object v4, v2, v1
    instance-of v3, v4, Ljava/lang/Integer;
    if-eqz v3, :key_done
    check-cast v4, Ljava/lang/Integer;
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I
    move-result v4
    const v5, 0x00ffffff
    and-int v6, v4, v5
    if-nez v6, :key_done
    # Keep the original alpha, replace only RGB with #263B5A.
    const/high16 v5, -0x1000000
    and-int v6, v4, v5
    const v5, 0x00263b5a
    or-int/2addr v6, v5
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    const/4 v1, 0x4
    aput-object v9, v2, v1
    goto :key_done

    :check_shadow_channel
    # Soften the keyboard's actual XY shadow without changing its geometry.
    iget-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;
    const-string v1, "drawXYAxisShadow"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :check_fill_round

    invoke-virtual {p1}, Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;->getArgs()[Ljava/lang/Object;
    move-result-object v2
    array-length v3, v2
    const/16 v1, 0xb
    if-ne v3, v1, :key_done
    const/16 v1, 0x8
    const v4, 0x26000000
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    aput-object v9, v2, v1
    goto :key_done

    :check_fill_round
    iget-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;
    const-string v1, "fillRectRound"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :key_done

    invoke-virtual {p1}, Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;->getArgs()[Ljava/lang/Object;
    move-result-object v2
    array-length v3, v2
    const/4 v1, 0x7
    if-ne v3, v1, :key_done

    const/4 v1, 0x0
    aget-object v4, v2, v1
    instance-of v3, v4, Ljava/lang/Integer;
    if-eqz v3, :key_done
    check-cast v4, Ljava/lang/Integer;
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I
    move-result v4

    const/4 v1, 0x1
    aget-object v5, v2, v1
    instance-of v3, v5, Ljava/lang/Integer;
    if-eqz v3, :key_done
    check-cast v5, Ljava/lang/Integer;
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I
    move-result v5

    const/4 v1, 0x4
    aget-object v6, v2, v1
    instance-of v3, v6, Ljava/lang/Integer;
    if-eqz v3, :key_done

    # Round38 palette: background #F6F6F6, function keys #E1E7EF, enter #D5DFEC.
    # Full keyboard background.
    const/4 v7, 0x0
    if-ne v4, v7, :key_enter
    if-nez v5, :key_enter
    const v8, -592138
    goto :key_store

    :key_enter
    # Enter key region: x=983, y=583.
    const/16 v7, 0x3d7
    if-ne v4, v7, :key_function
    const/16 v7, 0x247
    if-ne v5, v7, :key_right_function
    const v8, -2760724
    goto :key_store

    :key_right_function
    const v8, -1972241
    goto :key_store

    :key_function
    # Left rail, right-side function rail, and three bottom function keys.
    const/16 v7, 0xd
    if-ne v4, v7, :key_right_rail
    const v8, -1972241
    goto :key_store

    :key_right_rail
    const/16 v7, 0x3d7
    if-ne v4, v7, :key_bottom
    const v8, -1972241
    goto :key_store

    :key_bottom
    const/16 v7, 0x30c
    if-ne v5, v7, :key_done
    const/16 v7, 0xe9
    if-eq v4, v7, :key_bottom_match
    const/16 v7, 0x181
    if-eq v4, v7, :key_bottom_match
    const/16 v7, 0x33f
    if-ne v4, v7, :key_done
    :key_bottom_match
    const v8, -1972241

    :key_store
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    const/4 v1, 0x4
    aput-object v9, v2, v1

    sget v1, Lcom/hook/doubaoime/style/DrawTraceHook;->keyRewriteCount:I
    add-int/lit8 v1, v1, 0x1
    sput v1, Lcom/hook/doubaoime/style/DrawTraceHook;->keyRewriteCount:I
    const/16 v3, 0x28
    if-gt v1, v3, :key_done
    const-string v3, "[NijingKeyFillColor] REWRITE_BEFORE x="
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v3, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    const-string v6, " y="
    invoke-virtual {v3, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v3, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    const-string v6, " color="
    invoke-virtual {v3, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static {v8}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v3, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V

    :key_done
    :try_end_key
    return-void
    .catch Ljava/lang/Throwable; {:try_start_key .. :try_end_key} :key_catch
    :key_catch
    move-exception v0
    const-string v1, "[NijingKeyFillColor] BEFORE_ERROR "
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public afterHookedMethod(Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;)V
    .locals 13
    :try_start_0
    iget-object v0, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->counter:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    move-result v1
    const/16 v2, 0x1f4
    if-gt v1, v2, :cond_cap

    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "[DoubaoDrawTrace] #"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " channel="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v4, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3

    invoke-virtual {p1}, Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;->getArgs()[Ljava/lang/Object;
    move-result-object v5
    array-length v6, v5
    const-string v4, " argc="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " viewHash="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {p1}, Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;->getThisObject()Ljava/lang/Object;
    move-result-object v4
    invoke-static {v4}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " textLen="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v4, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;
    const-string v7, "drawRect"
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :cond_no_text_length
    const-string v7, "fillRect"
    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v7
    if-nez v7, :cond_no_text_length
    const-string v7, "drawShadow"
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :cond_no_text_length
    const-string v7, "drawXYAxisShadow"
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :cond_text_length
    :cond_no_text_length
    const/4 v10, -0x1
    goto :goto_text_length
    :cond_text_length
    const/4 v10, 0x0
    aget-object v8, v5, v10
    if-eqz v8, :goto_text_length
    check-cast v8, Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->length()I
    move-result v10
    :goto_text_length
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " args="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3

    iget-object v4, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;
    const-string v7, "drawRect"
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :cond_start_zero
    const-string v7, "drawShadow"
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :cond_start_zero
    const-string v7, "drawXYAxisShadow"
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :cond_start_zero
    const-string v7, "fillRect"
    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :cond_start_two
    :cond_start_zero
    const/4 v7, 0x0
    goto :goto_loop
    :cond_start_two
    const/4 v7, 0x2

    :goto_loop
    if-ge v7, v6, :cond_log
    const-string v4, "["
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "]="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    aget-object v8, v5, v7
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, ";"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    add-int/lit8 v7, v7, 0x1
    goto :goto_loop

    :cond_log
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-static {v4}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V

    # Emit compact Rect coordinates separately so LSPosed cannot truncate them.
    iget-object v11, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;
    const-string v12, "drawText9"
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
    if-eqz v12, :cond_rect_text10
    const/4 v12, 0x7
    goto :goto_rect_index
    :cond_rect_text10
    const-string v12, "drawText10"
    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12
    if-eqz v12, :goto_done
    const/16 v12, 0x8
    :goto_rect_index
    aget-object v8, v5, v12
    instance-of v12, v8, Landroid/graphics/Rect;
    if-eqz v12, :goto_done
    check-cast v8, Landroid/graphics/Rect;
    new-instance v9, Ljava/lang/StringBuilder;
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V
    const-string v10, "[DoubaoDrawTrace] RECT "
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    const-string v10, " l="
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    iget v10, v8, Landroid/graphics/Rect;->left:I
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    const-string v10, " t="
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    iget v10, v8, Landroid/graphics/Rect;->top:I
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    const-string v10, " r="
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    iget v10, v8, Landroid/graphics/Rect;->right:I
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    const-string v10, " b="
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    iget v10, v8, Landroid/graphics/Rect;->bottom:I
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v10
    invoke-static {v10}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    goto :goto_done

    :cond_cap
    const/16 v2, 0x1f5
    if-ne v1, v2, :goto_done
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "[DoubaoDrawTrace] CAP reached for "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "; further records suppressed"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V

    :goto_done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_all
    return-void

    :catch_all
    move-exception v0
    return-void
.end method

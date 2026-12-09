.class public final Lcom/hook/doubaoime/style/KeyFillColorHook;
.super Lcom/hook/doubaoime/style/xp/XC_MethodHook;
.source "KeyFillColorHook.smali"

.field private static logCount:I

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Lcom/hook/doubaoime/style/xp/XC_MethodHook;-><init>()V
    return-void
.end method

.method public beforeHookedMethod(Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;)V
    .registers 14
    :try_start_0
    invoke-virtual {p1}, Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;->getArgs()[Ljava/lang/Object;
    move-result-object v0
    array-length v1, v0
    const/4 v2, 0x7
    if-ne v1, v2, :return_void

    # Log the first 40 actual callbacks so we can see the runtime argument order.
    sget v7, Lcom/hook/doubaoime/style/KeyFillColorHook;->logCount:I
    const/16 v8, 0x28
    if-ge v7, v8, :after_log
    add-int/lit8 v7, v7, 0x1
    sput v7, Lcom/hook/doubaoime/style/KeyFillColorHook;->logCount:I
    const-string v8, "[NijingKeyFillColor] CALL "
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v8, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-static {v8}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V

    :after_log
    # Do not depend on color/radius/flag values: identify only by observed key geometry.
    const/4 v1, 0x0
    aget-object v4, v0, v1
    instance-of v3, v4, Ljava/lang/Integer;
    if-eqz v3, :return_void
    check-cast v4, Ljava/lang/Integer;
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I
    move-result v4

    const/4 v1, 0x1
    aget-object v5, v0, v1
    instance-of v3, v5, Ljava/lang/Integer;
    if-eqz v3, :return_void
    check-cast v5, Ljava/lang/Integer;
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I
    move-result v5

    const/4 v1, 0x4
    aget-object v2, v0, v1
    instance-of v3, v2, Ljava/lang/Integer;
    if-eqz v3, :return_void

    # Bottom-right enter key: x=983, y=583.
    const/16 v6, 0x3d7
    if-ne v4, v6, :check_rails
    const/16 v6, 0x247
    if-ne v5, v6, :check_right_rail
    const v2, -16711936
    goto :store_color

    :check_right_rail
    # Right rail keys.
    const/16 v6, 0x190
    if-ne v5, v6, :check_right_rail_second
    const v2, -65281
    goto :store_color
    :check_right_rail_second
    const/16 v6, 0x183
    if-ne v5, v6, :check_rails
    const v2, -65281
    goto :store_color

    :check_rails
    # Left rail keys, plus the lower function strip.
    const/16 v6, 0xd
    if-ne v4, v6, :check_bottom
    const v2, -65281
    goto :store_color

    :check_bottom
    const/16 v6, 0x30c
    if-ne v5, v6, :return_void
    const/16 v6, 0xe9
    if-eq v4, v6, :bottom_match
    const/16 v6, 0x181
    if-eq v4, v6, :bottom_match
    const/16 v6, 0x33f
    if-ne v4, v6, :return_void
    :bottom_match
    const v2, -256

    :store_color
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    const/4 v1, 0x4
    aput-object v3, v0, v1
    const-string v8, "[NijingKeyFillColor] REWRITE x="
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v8, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v9, " y="
    invoke-virtual {v8, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v8, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-static {v8}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V

    :return_void
    return-void
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_all

    :catch_all
    move-exception v0
    const-string v1, "[NijingKeyFillColor] ERROR "
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method

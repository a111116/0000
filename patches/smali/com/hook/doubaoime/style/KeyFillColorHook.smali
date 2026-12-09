.class public final Lcom/hook/doubaoime/style/KeyFillColorHook;
.super Lcom/hook/doubaoime/style/xp/XC_MethodHook;
.source "KeyFillColorHook.smali"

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

    # Match the observed rounded-key callback only: radius=20, flag=false.
    const/4 v1, 0x5
    aget-object v2, v0, v1
    instance-of v3, v2, Ljava/lang/Float;
    if-eqz v3, :return_void
    check-cast v2, Ljava/lang/Float;
    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F
    move-result v2
    const/high16 v3, 0x41a00000    # 20.0f
    cmpl-float v6, v2, v3
    if-nez v6, :return_void

    const/4 v1, 0x6
    aget-object v2, v0, v1
    instance-of v3, v2, Ljava/lang/Boolean;
    if-eqz v3, :return_void
    check-cast v2, Ljava/lang/Boolean;
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v2
    if-nez v2, :return_void

    # Read the observed 9-key layout coordinates.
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
    check-cast v2, Ljava/lang/Integer;
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I
    move-result v2

    # Left/right function rails: x=13 or x=983, original cool grey.
    const v3, -591543608
    if-ne v2, v3, :check_blue
    const/16 v6, 0xd
    if-ne v4, v6, :check_right_rail
    const v2, -1513240
    goto :store_color
    :check_right_rail
    const/16 v6, 0x3d7
    if-ne v4, v6, :return_void
    const v2, -1513240
    goto :store_color

    :check_blue
    # Enter key: exact observed bottom-right rectangle.
    const v3, -598768385
    if-ne v2, v3, :check_bottom_row
    const/16 v6, 0x3d7
    if-ne v4, v6, :return_void
    const/16 v6, 0x247
    if-ne v5, v6, :return_void
    const v2, -2960686
    goto :store_color

    :check_bottom_row
    # Bottom row function keys: x=233/385/831 and y=780.
    const v3, -587202561
    if-ne v2, v3, :return_void
    const/16 v6, 0x30c
    if-ne v5, v6, :return_void
    const/16 v6, 0xe9
    if-eq v4, v6, :bottom_match
    const/16 v6, 0x181
    if-eq v4, v6, :bottom_match
    const/16 v6, 0x33f
    if-ne v4, v6, :return_void
    :bottom_match
    const v2, -1513240

    :store_color
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    const/4 v1, 0x4
    aput-object v3, v0, v1

    :return_void
    return-void
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_all

    :catch_all
    move-exception v0
    return-void
.end method

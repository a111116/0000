.class public final Lcom/hook/doubaoime/style/KeyFillColorHook;
.super Lcom/hook/doubaoime/style/xp/XC_MethodHook;
.source "KeyFillColorHook.smali"

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Lcom/hook/doubaoime/style/xp/XC_MethodHook;-><init>()V
    return-void
.end method

.method public beforeHookedMethod(Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;)V
    .registers 12
    :try_start_0
    invoke-virtual {p1}, Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;->getArgs()[Ljava/lang/Object;
    move-result-object v0
    array-length v1, v0
    const/4 v2, 0x7
    if-ne v1, v2, :return_void

    # Only touch the known rounded-key callback shape: radius=20, final flag=false.
    const/4 v1, 0x5
    aget-object v2, v0, v1
    instance-of v3, v2, Ljava/lang/Float;
    if-eqz v3, :return_void
    check-cast v2, Ljava/lang/Float;
    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F
    move-result v2
    const/high16 v3, 0x41a00000    # 20.0f
    cmpl-float v4, v2, v3
    if-nez v4, :return_void

    const/4 v1, 0x6
    aget-object v2, v0, v1
    instance-of v3, v2, Ljava/lang/Boolean;
    if-eqz v3, :return_void
    check-cast v2, Ljava/lang/Boolean;
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v2
    if-nez v2, :return_void

    const/4 v1, 0x4
    aget-object v2, v0, v1
    instance-of v3, v2, Ljava/lang/Integer;
    if-eqz v3, :return_void
    check-cast v2, Ljava/lang/Integer;
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I
    move-result v2

    # Original cool-grey function keys -> Nijing neutral grey #E8E8E8.
    const v3, -591543608
    if-ne v2, v3, :check_blue
    const v2, -1513240
    goto :store_color

    :check_blue
    # Original blue enter key -> Nijing soft-grey enter key #D2D2D2.
    const v3, -598768385
    if-ne v2, v3, :check_white_bottom
    const v2, -2960686
    goto :store_color

    :check_white_bottom
    # Bottom-row space / mode keys use grey assets in the Nijing theme.
    const v3, -587202561
    if-ne v2, v3, :return_void
    const/4 v3, 0x1
    aget-object v4, v0, v3
    instance-of v5, v4, Ljava/lang/Integer;
    if-eqz v5, :return_void
    check-cast v4, Ljava/lang/Integer;
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I
    move-result v4
    const/16 v5, 0x30c
    if-lt v4, v5, :return_void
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

.class public final Lcom/hook/doubaoime/style/DrawTraceInstaller;
.super Ljava/lang/Object;
.source "DrawTraceInstaller.smali"

.method private constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static install(Ljava/lang/ClassLoader;)V
    .registers 13
    :try_start_0
    const-string v0, "[DoubaoDrawTrace] INSTALL_BEGIN"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V

    const-string v2, "com.bytedance.android.input.keyboard.KeyboardView"
    invoke-virtual {p0, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v3
    const-string v0, "[DoubaoDrawTrace] KEYBOARD_VIEW_LOADED"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    sget-object v4, Lcom/hook/doubaoime/style/HookTargets;->INSTANCE:Lcom/hook/doubaoime/style/HookTargets;
    if-eqz v4, :try_end_0

    # drawRect(int,int,int,int,int,int,float)
    move-object v5, v3
    const-string v6, "drawRect"
    const/4 v7, 0x7
    new-array v7, v7, [Ljava/lang/String;
    const/4 v8, 0x0
    const-string v9, "int"
    aput-object v9, v7, v8
    const/4 v8, 0x1
    aput-object v9, v7, v8
    const/4 v8, 0x2
    aput-object v9, v7, v8
    const/4 v8, 0x3
    aput-object v9, v7, v8
    const/4 v8, 0x4
    aput-object v9, v7, v8
    const/4 v8, 0x5
    aput-object v9, v7, v8
    const/4 v8, 0x6
    const-string v9, "float"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v9, "drawRect"
    invoke-direct {v8, v9}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v9, "DoubaoDrawTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z

    # drawText(String,Typeface,int,int,int,boolean,float,float,Rect,boolean)
    move-object v5, v3
    const-string v6, "drawText"
    const/16 v7, 0xa
    new-array v7, v7, [Ljava/lang/String;
    const/4 v8, 0x0
    const-string v9, "java.lang.String"
    aput-object v9, v7, v8
    const/4 v8, 0x1
    const-string v9, "android.graphics.Typeface"
    aput-object v9, v7, v8
    const/4 v8, 0x2
    const-string v9, "int"
    aput-object v9, v7, v8
    const/4 v8, 0x3
    aput-object v9, v7, v8
    const/4 v8, 0x4
    aput-object v9, v7, v8
    const/4 v8, 0x5
    const-string v9, "boolean"
    aput-object v9, v7, v8
    const/4 v8, 0x6
    const-string v9, "float"
    aput-object v9, v7, v8
    const/4 v8, 0x7
    aput-object v9, v7, v8
    const/16 v8, 0x8
    const-string v9, "android.graphics.Rect"
    aput-object v9, v7, v8
    const/16 v8, 0x9
    const-string v9, "boolean"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v9, "drawText10"
    invoke-direct {v8, v9}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v9, "DoubaoDrawTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z

    # drawText(String,Typeface,int,int,boolean,float,float,Rect,boolean)
    move-object v5, v3
    const-string v6, "drawText"
    const/16 v7, 0x9
    new-array v7, v7, [Ljava/lang/String;
    const/4 v8, 0x0
    const-string v9, "java.lang.String"
    aput-object v9, v7, v8
    const/4 v8, 0x1
    const-string v9, "android.graphics.Typeface"
    aput-object v9, v7, v8
    const/4 v8, 0x2
    const-string v9, "int"
    aput-object v9, v7, v8
    const/4 v8, 0x3
    aput-object v9, v7, v8
    const/4 v8, 0x4
    const-string v9, "boolean"
    aput-object v9, v7, v8
    const/4 v8, 0x5
    const-string v9, "float"
    aput-object v9, v7, v8
    const/4 v8, 0x6
    aput-object v9, v7, v8
    const/4 v8, 0x7
    const-string v9, "android.graphics.Rect"
    aput-object v9, v7, v8
    const/16 v8, 0x8
    const-string v9, "boolean"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v9, "drawText9"
    invoke-direct {v8, v9}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v9, "DoubaoDrawTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z

    # drawLinerGradientText(String,Typeface,int,int,int,int,int,boolean,float,float,Rect,boolean)
    move-object v5, v3
    const-string v6, "drawLinerGradientText"
    const/16 v7, 0xc
    new-array v7, v7, [Ljava/lang/String;
    const/4 v8, 0x0
    const-string v9, "java.lang.String"
    aput-object v9, v7, v8
    const/4 v8, 0x1
    const-string v9, "android.graphics.Typeface"
    aput-object v9, v7, v8
    const/4 v8, 0x2
    const-string v9, "int"
    aput-object v9, v7, v8
    const/4 v8, 0x3
    aput-object v9, v7, v8
    const/4 v8, 0x4
    aput-object v9, v7, v8
    const/4 v8, 0x5
    aput-object v9, v7, v8
    const/4 v8, 0x6
    aput-object v9, v7, v8
    const/4 v8, 0x7
    const-string v9, "boolean"
    aput-object v9, v7, v8
    const/16 v8, 0x8
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x9
    aput-object v9, v7, v8
    const/16 v8, 0xa
    const-string v9, "android.graphics.Rect"
    aput-object v9, v7, v8
    const/16 v8, 0xb
    const-string v9, "boolean"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v9, "drawLinerGradientText"
    invoke-direct {v8, v9}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v9, "DoubaoDrawTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z


    # fillRect — exact original KeyboardView overload
    move-object v5, v3
    const-string v6, "fillRect"
    const/16 v7, 0xa
    new-array v7, v7, [Ljava/lang/String;
    const/16 v8, 0x0
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x1
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x2
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x3
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x4
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x5
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x6
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x7
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x8
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x9
    const-string v9, "boolean"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v9, "fillRectPath"
    invoke-direct {v8, v9}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v9, "DoubaoDrawTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z

    # fillRect — exact original KeyboardView overload
    move-object v5, v3
    const-string v6, "fillRect"
    const/16 v7, 0x7
    new-array v7, v7, [Ljava/lang/String;
    const/16 v8, 0x0
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x1
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x2
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x3
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x4
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x5
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x6
    const-string v9, "boolean"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v9, "fillRectRound"
    invoke-direct {v8, v9}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v9, "DoubaoDrawTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z

    # fillRect — exact original KeyboardView overload
    move-object v5, v3
    const-string v6, "fillRect"
    const/16 v7, 0xb
    new-array v7, v7, [Ljava/lang/String;
    const/16 v8, 0x0
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x1
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x2
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x3
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x4
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x5
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x6
    const-string v9, "boolean"
    aput-object v9, v7, v8
    const/16 v8, 0x7
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x8
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x9
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0xa
    const-string v9, "float"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v9, "fillRectGradient"
    invoke-direct {v8, v9}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v9, "DoubaoDrawTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z

    # Round87: trace the actual asset-name lookup used by the native keyboard renderer.
    move-object v5, v3
    const-string v6, "getBitmapFromAssets"
    const/4 v7, 0x1
    new-array v7, v7, [Ljava/lang/String;
    const/4 v8, 0x0
    const-string v9, "java.lang.String"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/AssetLoadTraceHook;
    invoke-direct {v8}, Lcom/hook/doubaoime/style/AssetLoadTraceHook;-><init>()V
    const-string v9, "DoubaoAssetTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z
    move-result v11
    if-eqz v11, :asset_register_failed
    const-string v0, "[DoubaoAssetTrace] REGISTER_OK getBitmapFromAssets"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    goto :asset_register_logged
    :asset_register_failed
    const-string v0, "[DoubaoAssetTrace] REGISTER_FAILED getBitmapFromAssets"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    :asset_register_logged

    # Round84: reuse verifier-tested DrawTraceHook for observational drawImage tracing.
    # Exact original KeyboardView signature: drawImage(Bitmap, Rect, Rect, int).
    move-object v5, v3
    const-string v6, "drawImage"
    const/4 v7, 0x4
    new-array v7, v7, [Ljava/lang/String;
    const/4 v8, 0x0
    const-string v9, "android.graphics.Bitmap"
    aput-object v9, v7, v8
    const/4 v8, 0x1
    const-string v9, "android.graphics.Rect"
    aput-object v9, v7, v8
    const/4 v8, 0x2
    aput-object v9, v7, v8
    const/4 v8, 0x3
    const-string v9, "int"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v9, "drawImage"
    invoke-direct {v8, v9}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v9, "DoubaoDrawTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z
    move-result v11
    if-eqz v11, :image_register_failed
    const-string v0, "[DoubaoDrawTrace] REGISTER_OK drawImage"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    goto :image_register_logged
    :image_register_failed
    const-string v0, "[DoubaoDrawTrace] REGISTER_FAILED drawImage"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    :image_register_logged

    # ImageTraceHook remains disabled; drawImage is traced through the verified shared hook.
    const-string v0, "[DoubaoRound84] DRAWIMAGE_TRACE_SHARED_HOOK"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V



    # Round85: verifier-safe GIF observation through the shared DrawTraceHook.
    # Exact signature: drawGif(Movie, long, Rect).
    move-object v5, v3
    const-string v6, "drawGif"
    const/4 v7, 0x3
    new-array v7, v7, [Ljava/lang/String;
    const/4 v8, 0x0
    const-string v9, "android.graphics.Movie"
    aput-object v9, v7, v8
    const/4 v8, 0x1
    const-string v9, "long"
    aput-object v9, v7, v8
    const/4 v8, 0x2
    const-string v9, "android.graphics.Rect"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v9, "drawGif"
    invoke-direct {v8, v9}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v9, "DoubaoDrawTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z
    move-result v11
    if-eqz v11, :gif_register_failed
    const-string v0, "[DoubaoDrawTrace] REGISTER_OK drawGif"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    goto :gif_register_logged
    :gif_register_failed
    const-string v0, "[DoubaoDrawTrace] REGISTER_FAILED drawGif"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    :gif_register_logged

    # drawShadow exact signature from original KeyboardView DEX
    move-object v5, v3
    const-string v6, "drawShadow"
    const/16 v7, 0xa
    new-array v7, v7, [Ljava/lang/String;
    const/16 v8, 0x0
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x1
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x2
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x3
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x4
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x5
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x6
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x7
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x8
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x9
    const-string v9, "float"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v9, "drawShadow"
    invoke-direct {v8, v9}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v9, "DoubaoDrawTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z
    move-result v11
    if-eqz v11, :shadow_register_failed
    const-string v0, "[DoubaoDrawTrace] REGISTER_OK drawShadow"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    goto :shadow_register_logged
    :shadow_register_failed
    const-string v0, "[DoubaoDrawTrace] REGISTER_FAILED drawShadow"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    :shadow_register_logged

    # Round36: skip GifTraceHook; device logs proved its class fails ART verification.
    const-string v0, "[DoubaoRound36] GIF_TRACE_SKIPPED verifier-safe"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V



    # drawXYAxisShadow exact signature from original KeyboardView DEX
    move-object v5, v3
    const-string v6, "drawXYAxisShadow"
    const/16 v7, 0xb
    new-array v7, v7, [Ljava/lang/String;
    const/16 v8, 0x0
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x1
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x2
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x3
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x4
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x5
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x6
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x7
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0x8
    const-string v9, "int"
    aput-object v9, v7, v8
    const/16 v8, 0x9
    const-string v9, "float"
    aput-object v9, v7, v8
    const/16 v8, 0xa
    const-string v9, "float"
    aput-object v9, v7, v8
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v7
    new-instance v8, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v9, "drawXYAxisShadow"
    invoke-direct {v8, v9}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v9, "DoubaoDrawTrace"
    const/4 v10, 0x0
    invoke-virtual/range {v4 .. v10}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z
    move-result v11
    if-eqz v11, :xy_shadow_register_failed
    const-string v0, "[DoubaoDrawTrace] REGISTER_OK drawXYAxisShadow"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    goto :xy_shadow_register_logged
    :xy_shadow_register_failed
    const-string v0, "[DoubaoDrawTrace] REGISTER_FAILED drawXYAxisShadow"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    :xy_shadow_register_logged

    const-string v0, "[DoubaoDrawTrace] INSTALL_DONE"
    invoke-static {v0}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_all
    return-void

    :catch_all
    move-exception v0
    const-string v1, "[DoubaoDrawTrace] INSTALL_ERROR "
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method

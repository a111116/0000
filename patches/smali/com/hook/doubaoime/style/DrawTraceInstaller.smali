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
    sget-object v0, Lcom/hook/doubaoime/style/SwipeConfig;->INSTANCE:Lcom/hook/doubaoime/style/SwipeConfig;
    if-eqz v0, :try_end_0
    invoke-virtual {v0}, Lcom/hook/doubaoime/style/SwipeConfig;->getPrefs$app()Landroid/content/SharedPreferences;
    move-result-object v1
    if-eqz v1, :try_end_0
    const-string v2, "diag_draw_trace"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    if-eqz v2, :try_end_0

    const-string v2, "com.bytedance.android.input.keyboard.KeyboardView"
    invoke-virtual {p0, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v3
    sget-object v4, Lcom/hook/doubaoime/style/HookTargets;->INSTANCE:Lcom/hook/doubaoime/style/HookTargets;
    if-eqz v4, :try_end_0

    # drawRect(int,int,int,int,int,int,float)
    const-string v5, "drawRect"
    const/4 v6, 0x7
    new-array v6, v6, [Ljava/lang/String;
    const/4 v7, 0x0
    const-string v8, "int"
    aput-object v8, v6, v7
    const/4 v7, 0x1
    aput-object v8, v6, v7
    const/4 v7, 0x2
    aput-object v8, v6, v7
    const/4 v7, 0x3
    aput-object v8, v6, v7
    const/4 v7, 0x4
    aput-object v8, v6, v7
    const/4 v7, 0x5
    aput-object v8, v6, v7
    const/4 v7, 0x6
    const-string v8, "float"
    aput-object v8, v6, v7
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v6
    new-instance v7, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v8, "drawRect"
    invoke-direct {v7, v8}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v8, "DoubaoDrawTrace"
    const/4 v9, 0x0
    invoke-virtual/range {v4 .. v9}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z

    # drawText(String,Typeface,int,int,int,boolean,float,float,Rect,boolean)
    const-string v5, "drawText"
    const/16 v6, 0xa
    new-array v6, v6, [Ljava/lang/String;
    const/4 v7, 0x0
    const-string v8, "java.lang.String"
    aput-object v8, v6, v7
    const/4 v7, 0x1
    const-string v8, "android.graphics.Typeface"
    aput-object v8, v6, v7
    const/4 v7, 0x2
    const-string v8, "int"
    aput-object v8, v6, v7
    const/4 v7, 0x3
    aput-object v8, v6, v7
    const/4 v7, 0x4
    aput-object v8, v6, v7
    const/4 v7, 0x5
    const-string v8, "boolean"
    aput-object v8, v6, v7
    const/4 v7, 0x6
    const-string v8, "float"
    aput-object v8, v6, v7
    const/4 v7, 0x7
    aput-object v8, v6, v7
    const/16 v7, 0x8
    const-string v8, "android.graphics.Rect"
    aput-object v8, v6, v7
    const/16 v7, 0x9
    const-string v8, "boolean"
    aput-object v8, v6, v7
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v6
    new-instance v7, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v8, "drawText10"
    invoke-direct {v7, v8}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v8, "DoubaoDrawTrace"
    const/4 v9, 0x0
    invoke-virtual/range {v4 .. v9}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z

    # drawText(String,Typeface,int,int,boolean,float,float,Rect,boolean)
    const-string v5, "drawText"
    const/16 v6, 0x9
    new-array v6, v6, [Ljava/lang/String;
    const/4 v7, 0x0
    const-string v8, "java.lang.String"
    aput-object v8, v6, v7
    const/4 v7, 0x1
    const-string v8, "android.graphics.Typeface"
    aput-object v8, v6, v7
    const/4 v7, 0x2
    const-string v8, "int"
    aput-object v8, v6, v7
    const/4 v7, 0x3
    aput-object v8, v6, v7
    const/4 v7, 0x4
    const-string v8, "boolean"
    aput-object v8, v6, v7
    const/4 v7, 0x5
    const-string v8, "float"
    aput-object v8, v6, v7
    const/4 v7, 0x6
    aput-object v8, v6, v7
    const/4 v7, 0x7
    const-string v8, "android.graphics.Rect"
    aput-object v8, v6, v7
    const/16 v7, 0x8
    const-string v8, "boolean"
    aput-object v8, v6, v7
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v6
    new-instance v7, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v8, "drawText9"
    invoke-direct {v7, v8}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v8, "DoubaoDrawTrace"
    const/4 v9, 0x0
    invoke-virtual/range {v4 .. v9}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z

    # drawLinerGradientText(String,Typeface,int,int,int,int,int,boolean,float,float,Rect,boolean)
    const-string v5, "drawLinerGradientText"
    const/16 v6, 0xc
    new-array v6, v6, [Ljava/lang/String;
    const/4 v7, 0x0
    const-string v8, "java.lang.String"
    aput-object v8, v6, v7
    const/4 v7, 0x1
    const-string v8, "android.graphics.Typeface"
    aput-object v8, v6, v7
    const/4 v7, 0x2
    const-string v8, "int"
    aput-object v8, v6, v7
    const/4 v7, 0x3
    aput-object v8, v6, v7
    const/4 v7, 0x4
    aput-object v8, v6, v7
    const/4 v7, 0x5
    aput-object v8, v6, v7
    const/4 v7, 0x6
    aput-object v8, v6, v7
    const/4 v7, 0x7
    const-string v8, "boolean"
    aput-object v8, v6, v7
    const/16 v7, 0x8
    const-string v8, "float"
    aput-object v8, v6, v7
    const/16 v7, 0x9
    aput-object v8, v6, v7
    const/16 v7, 0xa
    const-string v8, "android.graphics.Rect"
    aput-object v8, v6, v7
    const/16 v7, 0xb
    const-string v8, "boolean"
    aput-object v8, v6, v7
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v6
    new-instance v7, Lcom/hook/doubaoime/style/DrawTraceHook;
    const-string v8, "drawLinerGradientText"
    invoke-direct {v7, v8}, Lcom/hook/doubaoime/style/DrawTraceHook;-><init>(Ljava/lang/String;)V
    const-string v8, "DoubaoDrawTrace"
    const/4 v9, 0x0
    invoke-virtual/range {v4 .. v9}, Lcom/hook/doubaoime/style/HookTargets;->hookMethodByNameOrSignature(Ljava/lang/Class;Ljava/lang/String;Ljava/util/List;Lcom/hook/doubaoime/style/xp/XC_MethodHook;Ljava/lang/String;Z)Z

    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_all
    return-void

    :catch_all
    move-exception v0
    return-void
.end method

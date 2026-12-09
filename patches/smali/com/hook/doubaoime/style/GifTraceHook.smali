.class public final Lcom/hook/doubaoime/style/GifTraceHook;
.super Lcom/hook/doubaoime/style/xp/XC_MethodHook;
.source "GifTraceHook.smali"

.field private static count:I

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Lcom/hook/doubaoime/style/xp/XC_MethodHook;-><init>()V
    return-void
.end method

.method public afterHookedMethod(Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;)V
    .registers 10
    :try_start_0
    invoke-virtual {p1}, Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;->getArgs()[Ljava/lang/Object;
    move-result-object v0
    array-length v1, v0
    const/4 v2, 0x3
    if-ne v1, v2, :done

    const/4 v1, 0x0
    aget-object v1, v0, v1
    instance-of v2, v1, Landroid/graphics/Movie;
    if-eqz v2, :done
    check-cast v1, Landroid/graphics/Movie;
    invoke-virtual {v1}, Landroid/graphics/Movie;->width()I
    move-result v2
    invoke-virtual {v1}, Landroid/graphics/Movie;->height()I
    move-result v3
    invoke-virtual {v1}, Landroid/graphics/Movie;->duration()I
    move-result v4

    sget v5, Lcom/hook/doubaoime/style/GifTraceHook;->count:I
    add-int/lit8 v5, v5, 0x1
    sput v5, Lcom/hook/doubaoime/style/GifTraceHook;->count:I
    const/16 v6, 0x64
    if-gt v5, v6, :done

    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "[DoubaoGifTrace] #"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, " movie="
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, "x"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, " duration="
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, " time="
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    move-result-object v6
    const/4 v7, 0x1
    aget-object v7, v0, v7
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, " dst="
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const/4 v7, 0x2
    aget-object v7, v0, v7
    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-static {v6}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V

    :done
    :try_end_0
    return-void
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_all
    :catch_all
    move-exception v0
    return-void
.end method

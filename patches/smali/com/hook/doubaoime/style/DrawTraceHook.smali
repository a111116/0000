.class public final Lcom/hook/doubaoime/style/DrawTraceHook;
.super Lcom/hook/doubaoime/style/xp/XC_MethodHook;
.source "DrawTraceHook.smali"

.field private static final COUNT:Ljava/util/concurrent/atomic/AtomicInteger;
.field private final channel:Ljava/lang/String;

.method static constructor <clinit>()V
    .registers 2
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    sput-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2
    invoke-direct {p0}, Lcom/hook/doubaoime/style/xp/XC_MethodHook;-><init>()V
    iput-object p1, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;
    return-void
.end method

.method public afterHookedMethod(Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;)V
    .registers 12
    :try_start_0
    sget-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    move-result v1
    const/16 v2, 0xc8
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
    const-string v4, " viewId="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {p1}, Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;->getThisObject()Ljava/lang/Object;
    move-result-object v4
    invoke-static {v4}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " args="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3

    iget-object v4, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;
    const-string v7, "drawRect"
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :cond_start_zero
    const/4 v7, 0x2
    goto :goto_loop
    :cond_start_zero
    const/4 v7, 0x0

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
    goto :goto_done

    :cond_cap
    const/16 v2, 0xc9
    if-ne v1, v2, :goto_done
    const-string v2, "[DoubaoDrawTrace] CAP reached; further records suppressed"
    invoke-static {v2}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V

    :goto_done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_all
    return-void

    :catch_all
    move-exception v0
    return-void
.end method

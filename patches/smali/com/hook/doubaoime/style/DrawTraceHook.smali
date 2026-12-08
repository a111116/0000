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

.method protected afterHookedMethod(Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;)V
    .registers 7
    :try_start_0
    sget-object v0, Lcom/hook/doubaoime/style/DrawTraceHook;->COUNT:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    move-result v1
    const/16 v2, 0xc8
    if-gt v1, v2, :cond_cap

    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "[DoubaoDrawTrace] #"
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " channel="
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, p0, Lcom/hook/doubaoime/style/DrawTraceHook;->channel:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " argc="
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {p1}, Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;->getArgs()[Ljava/lang/Object;
    move-result-object v3
    array-length v3, v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " viewId="
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {p1}, Lcom/hook/doubaoime/style/xp/XC_MethodHook$MethodHookParam;->getThisObject()Ljava/lang/Object;
    move-result-object v3
    invoke-static {v3}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v3
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Lcom/hook/doubaoime/style/xp/XposedBridge;->log(Ljava/lang/String;)V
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

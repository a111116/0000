.class public final Lcom/hook/doubaoime/style/DrawTraceSettings;
.super Ljava/lang/Object;
.source "DrawTraceSettings.smali"

.method private constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static install(Landroid/app/Activity;)V
    .registers 10
    :try_start_0
    const-string v0, "config"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v2
    if-eqz v2, :goto_done

    new-instance v3, Landroid/widget/Switch;
    invoke-direct {v3, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V
    const-string v4, "绘制诊断（临时）"
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const-string v4, "diag_draw_trace"
    const/4 v5, 0x0
    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v5
    invoke-virtual {v3, v5}, Landroid/widget/CompoundButton;->setChecked(Z)V

    new-instance v6, Lcom/hook/doubaoime/style/DrawTraceSettings$1;
    invoke-direct {v6, v2}, Lcom/hook/doubaoime/style/DrawTraceSettings$1;-><init>(Landroid/content/SharedPreferences;)V
    invoke-virtual {v3, v6}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v4, 0x1020002
    invoke-virtual {p0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v4
    instance-of v5, v4, Landroid/view/ViewGroup;
    if-eqz v5, :goto_done
    check-cast v4, Landroid/view/ViewGroup;
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v5
    if-lez v5, :cond_use_root
    const/4 v6, 0x0
    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    instance-of v7, v6, Landroid/widget/ScrollView;
    if-eqz v7, :cond_check_group
    check-cast v6, Landroid/widget/ScrollView;
    invoke-virtual {v6}, Landroid/widget/ScrollView;->getChildCount()I
    move-result v7
    if-lez v7, :cond_use_root
    const/4 v7, 0x0
    invoke-virtual {v6, v7}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    :cond_check_group
    instance-of v7, v6, Landroid/view/ViewGroup;
    if-eqz v7, :cond_use_root
    move-object v4, v6
    check-cast v4, Landroid/view/ViewGroup;

    :cond_use_root
    new-instance v6, Landroid/view/ViewGroup$LayoutParams;
    const/4 v7, -0x1
    const/4 v8, -0x2
    invoke-direct {v6, v7, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual {v4, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_all
    return-void
    :catch_all
    move-exception v0
    return-void
.end method

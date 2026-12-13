# Lcom/daudio/app/dipo/ui/DipoActivity;->onResume()V (from ecohmcse_usa_v013_241127)
.method protected onResume()V
.registers 9
const v7, 0x7f02000e
const/16 v6, 0x2d0
const/16 v5, 0x8
const/4 v4, 0x1
const/4 v3, 0x0
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->LOG_TAG:Ljava/lang/String;
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "[LIFE CYCLE] onResume() isLocalScreenOnOffstate : "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v2
invoke-virtual {v2}, Lcom/daudio/app/dipo/service/DipoService;->dB()Z
move-result v2
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->k(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/e/b;
move-result-object v0
if-eqz v0, :cond_nem_show
iget-boolean v0, v0, Lcom/daudio/app/dipo/e/b;->nemWait:Z
if-eqz v0, :cond_nem_show
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->LOG_TAG:Ljava/lang/String;
const-string v1, "no CarPlay session yet: not showing an empty screen"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
invoke-super {p0}, Landroid/app/Activity;->onResume()V
invoke-virtual {p0}, Landroid/app/Activity;->finish()V
return-void
:cond_nem_show
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->iO:Lcom/hkmc/split/manager/SplitScreenManager;
if-eqz v0, :cond_34
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->iO:Lcom/hkmc/split/manager/SplitScreenManager;
const-string v1, "com.daudio.app.dipo.ui.DipoActivity"
invoke-virtual {v0, v4, v1}, Lcom/hkmc/split/manager/SplitScreenManager;->setFreezeSS(ZLjava/lang/String;)Z
:cond_34
invoke-virtual {p0, v3, v3}, Landroid/app/Activity;->overridePendingTransition(II)V
invoke-super {p0}, Landroid/app/Activity;->onResume()V
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->dB()Z
move-result v0
if-eqz v0, :cond_4a
const/4 v0, 0x7
const-wide/16 v1, 0xbb8
invoke-direct {p0, v0, v1, v2}, Lcom/daudio/app/dipo/ui/DipoActivity;->b(IJ)V
:cond_4a
const v0, 0x7f070002
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/view/SurfaceView;
iput-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kL:Landroid/view/SurfaceView;
const v0, 0x7f070001
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/widget/LinearLayout;
iput-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kU:Landroid/widget/LinearLayout;
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kU:Landroid/widget/LinearLayout;
invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V
invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;
move-result-object v0
invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
move-result-object v1
iget v0, v1, Landroid/content/res/Configuration;->uiMode:I
iput v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kV:I
invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;
move-result-object v0
invoke-static {v0}, Lcom/daudio/app/dipo/i/e;->f(Landroid/content/Context;)Z
move-result v0
if-eqz v0, :cond_232
const v0, 0x7f070004
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/widget/LinearLayout;
iput-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kS:Landroid/widget/LinearLayout;
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
if-eqz v0, :cond_1e4
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->fx()Z
move-result v0
if-nez v0, :cond_1e4
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->LOG_TAG:Ljava/lang/String;
const-string v2, "onResume SSEnable"
invoke-static {v0, v2}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->gd:Landroid/phoneprojection/PPManager;
if-eqz v0, :cond_a6
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->gd:Landroid/phoneprojection/PPManager;
invoke-virtual {v0, v3}, Landroid/phoneprojection/PPManager;->setPPFullscreenMode(Z)V
:cond_a6
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->LOG_TAG:Ljava/lang/String;
const-string v2, "onResume setPPFullscreenMode false "
invoke-static {v0, v2}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->iO:Lcom/hkmc/split/manager/SplitScreenManager;
invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
move-result-object v2
invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;
move-result-object v2
invoke-virtual {v0, v2}, Lcom/hkmc/split/manager/SplitScreenManager;->removeBtnOffScreen(Ljava/lang/String;)Z
invoke-static {}, Lcom/daudio/app/dipo/i/e;->isME()Z
move-result v0
if-eqz v0, :cond_19d
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->fG()Z
move-result v0
if-eqz v0, :cond_1a4
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->iO:Lcom/hkmc/split/manager/SplitScreenManager;
if-eqz v0, :cond_18c
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->iO:Lcom/hkmc/split/manager/SplitScreenManager;
invoke-virtual {v0}, Lcom/hkmc/split/manager/SplitScreenManager;->isSSUserOn()Z
move-result v0
if-eqz v0, :cond_18c
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->LOG_TAG:Ljava/lang/String;
const-string v2, "onResume isSSUserOn true "
invoke-static {v0, v2}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kS:Landroid/widget/LinearLayout;
invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V
:cond_e2
:goto_e2
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kQ:Landroid/widget/TextView;
if-nez v0, :cond_f1
const v0, 0x7f070007
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/widget/TextView;
iput-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kQ:Landroid/widget/TextView;
:cond_f1
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kP:Landroid/widget/TextView;
if-nez v0, :cond_100
const v0, 0x7f070005
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/widget/TextView;
iput-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kP:Landroid/widget/TextView;
:cond_100
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kT:Landroid/widget/ImageView;
if-nez v0, :cond_136
const v0, 0x7f070006
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/widget/ImageView;
iput-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kT:Landroid/widget/ImageView;
invoke-static {}, Lcom/daudio/app/dipo/i/e;->hW()Z
move-result v0
if-eqz v0, :cond_1bd
invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;
move-result-object v0
invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
move-result-object v0
invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
move-result-object v0
iget v0, v0, Landroid/content/res/Configuration;->uiMode:I
and-int/lit8 v0, v0, 0x30
const/16 v2, 0x20
if-eq v0, v2, :cond_1ab
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kT:Landroid/widget/ImageView;
invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;
move-result-object v2
invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
move-result-object v2
invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
:cond_136
:goto_136
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
if-eqz v0, :cond_159
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kQ:Landroid/widget/TextView;
if-eqz v0, :cond_159
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->getDeviceName()Ljava/lang/String;
move-result-object v0
if-nez v0, :cond_14c
const-string v0, ""
:cond_14c
const-string v2, " "
const-string v3, "\u00a0"
invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
move-result-object v0
iget-object v2, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kQ:Landroid/widget/TextView;
invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
:cond_159
new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
const/16 v2, 0x500
invoke-direct {v0, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
iget-object v2, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kL:Landroid/view/SurfaceView;
invoke-virtual {v2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
invoke-static {}, Lcom/daudio/app/dipo/i/e;->hW()Z
move-result v0
if-eqz v0, :cond_172
invoke-static {v1}, Lcom/daudio/app/dipo/ui/DipoActivity;->a(Landroid/content/res/Configuration;)Z
move-result v0
invoke-direct {p0, v0}, Lcom/daudio/app/dipo/ui/DipoActivity;->X(Z)V
:cond_172
:goto_172
invoke-direct {p0}, Lcom/daudio/app/dipo/ui/DipoActivity;->dC()V
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
if-eqz v0, :cond_18b
invoke-static {v4}, Lcom/daudio/app/dipo/i/f;->aO(Z)V
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->eF()Z
move-result v0
if-nez v0, :cond_18b
invoke-virtual {p0}, Lcom/daudio/app/dipo/ui/DipoActivity;->gD()V
:cond_18b
return-void
:cond_18c
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->LOG_TAG:Ljava/lang/String;
const-string v2, "onResume isSSUserOn false "
invoke-static {v0, v2}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->fw()Z
move-result v0
if-nez v0, :cond_e2
:cond_19d
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kS:Landroid/widget/LinearLayout;
invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V
goto/16 :goto_e2
:cond_1a4
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kS:Landroid/widget/LinearLayout;
invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V
goto/16 :goto_e2
:cond_1ab
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kT:Landroid/widget/ImageView;
invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;
move-result-object v2
const v3, 0x7f02000f
invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
move-result-object v2
invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
goto/16 :goto_136
:cond_1bd
invoke-static {}, Lcom/daudio/app/dipo/i/e;->hX()Z
move-result v0
if-eqz v0, :cond_1d2
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kT:Landroid/widget/ImageView;
invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;
move-result-object v2
invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
move-result-object v2
invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
goto/16 :goto_136
:cond_1d2
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kT:Landroid/widget/ImageView;
invoke-virtual {p0}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;
move-result-object v2
const v3, 0x7f02000c
invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
move-result-object v2
invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
goto/16 :goto_136
:cond_1e4
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->LOG_TAG:Ljava/lang/String;
const-string v1, "onResume SSDisabled"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->iO:Lcom/hkmc/split/manager/SplitScreenManager;
invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/hkmc/split/manager/SplitScreenManager;->addBtnOffScreen(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->gd:Landroid/phoneprojection/PPManager;
if-eqz v0, :cond_201
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->gd:Landroid/phoneprojection/PPManager;
invoke-virtual {v0, v4}, Landroid/phoneprojection/PPManager;->setPPFullscreenMode(Z)V
:cond_201
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->LOG_TAG:Ljava/lang/String;
const-string v1, "onResume setPPFullscreenMode true "
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kS:Landroid/widget/LinearLayout;
invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V
new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
const/16 v1, 0x780
invoke-direct {v0, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
iget-object v1, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->kL:Landroid/view/SurfaceView;
invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
if-eqz v0, :cond_172
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->er()Z
move-result v0
if-eqz v0, :cond_172
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->fv()V
goto/16 :goto_172
:cond_232
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->gd:Landroid/phoneprojection/PPManager;
if-eqz v0, :cond_23b
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->gd:Landroid/phoneprojection/PPManager;
invoke-virtual {v0, v4}, Landroid/phoneprojection/PPManager;->setPPFullscreenMode(Z)V
:cond_23b
iget-object v0, p0, Lcom/daudio/app/dipo/ui/DipoActivity;->LOG_TAG:Ljava/lang/String;
const-string v1, "onResume none wide screen model setPPFullscreenMode true"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
goto/16 :goto_172
.end method

# Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->onCreate(Landroid/os/Bundle;)V (from ecohmcse_usa_v013_241127)
.method protected onCreate(Landroid/os/Bundle;)V
.registers 9
invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
move-result-object v0
invoke-static {v0}, Lcom/daudio/app/phoneprojection/d;->h(Landroid/content/Context;)V
new-instance v0, Landroid/content/Intent;
const-class v1, Lcom/daudio/app/phoneprojection/service/PhoneProjectionService;
invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
const v6, 0x7f0a0073
const v5, 0x7f0a0072
const/16 v4, 0x19
const v3, 0x7f0a007d
const/16 v2, 0x8
if-eqz p1, :cond_52
invoke-virtual {p1}, Landroid/os/Bundle;->clone()Ljava/lang/Object;
move-result-object v0
check-cast v0, Landroid/os/Bundle;
invoke-super {p0, v0}, Lcom/daudio/app/phoneprojection/settings/ui/BaseFragmentActivity;->onCreate(Landroid/os/Bundle;)V
:goto_18
sget-object v0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->TAG:Ljava/lang/String;
const-string v1, "onCreate()"
invoke-static {v0, v1}, Lcom/daudio/app/phoneprojection/b/c;->i(Ljava/lang/String;Ljava/lang/String;)V
invoke-static {}, Lcom/daudio/app/phoneprojection/a/a;->ao()I
move-result v0
if-lt v0, v4, :cond_57
invoke-static {}, Lcom/daudio/app/phoneprojection/d;->dW()Z
move-result v0
if-nez v0, :cond_31
invoke-static {}, Lcom/daudio/app/phoneprojection/d;->dR()Z
move-result v0
if-eqz v0, :cond_57
:cond_31
sget-object v0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->TAG:Ljava/lang/String;
const-string v1, "showUnavailablePopup()"
invoke-static {v0, v1}, Lcom/daudio/app/phoneprojection/b/c;->i(Ljava/lang/String;Ljava/lang/String;)V
new-instance v0, Landroid/content/Intent;
const-string v1, "com.daudio.app.PhoneProjection.COMMON_POPUP"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v1, "type_common"
const/4 v2, 0x5
invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->sendBroadcast(Landroid/content/Intent;)V
invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z
move-result v0
if-nez v0, :cond_51
invoke-virtual {p0}, Landroid/app/Activity;->finish()V
:cond_51
:goto_51
return-void
:cond_52
const/4 v0, 0x0
invoke-super {p0, v0}, Lcom/daudio/app/phoneprojection/settings/ui/BaseFragmentActivity;->onCreate(Landroid/os/Bundle;)V
goto :goto_18
:cond_57
const v0, 0x7f0a0071
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cn:Landroid/view/View;
invoke-static {}, Lcom/daudio/app/phoneprojection/a/a;->ao()I
move-result v0
if-ge v0, v4, :cond_120
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cn:Landroid/view/View;
invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/widget/TextView;
const v1, 0x7f07005d
invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cn:Landroid/view/View;
new-instance v1, Lcom/daudio/app/phoneprojection/settings/ui/ax;
invoke-direct {v1, p0}, Lcom/daudio/app/phoneprojection/settings/ui/ax;-><init>(Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;)V
invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
:goto_7e
invoke-static {}, Lcom/daudio/app/phoneprojection/a/b;->isChina()Z
move-result v0
if-eqz v0, :cond_12d
invoke-virtual {p0, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Co:Landroid/view/View;
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Co:Landroid/view/View;
invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/widget/TextView;
const v1, 0x7f07005e
invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Co:Landroid/view/View;
new-instance v1, Lcom/daudio/app/phoneprojection/settings/ui/av;
invoke-direct {v1, p0}, Lcom/daudio/app/phoneprojection/settings/ui/av;-><init>(Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;)V
invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
invoke-virtual {p0, v6}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cp:Landroid/view/View;
invoke-static {}, Lcom/daudio/app/phoneprojection/a/b;->isCarLifeSupport()Z
move-result v0
if-eqz v0, :cond_127
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cp:Landroid/view/View;
invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/widget/TextView;
const v1, 0x7f07005f
invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cp:Landroid/view/View;
new-instance v1, Lcom/daudio/app/phoneprojection/settings/ui/at;
invoke-direct {v1, p0}, Lcom/daudio/app/phoneprojection/settings/ui/at;-><init>(Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;)V
invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
:goto_c6
const v0, 0x7f0a0074
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cq:Landroid/view/View;
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cq:Landroid/view/View;
invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
const v0, 0x7f0a0075
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cr:Landroid/view/View;
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cr:Landroid/view/View;
invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
const v0, 0x7f0a0076
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cs:Landroid/view/View;
:cond_eb
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cs:Landroid/view/View;
invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
:goto_f0
new-instance v0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings$7;
invoke-direct {v0, p0}, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings$7;-><init>(Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;)V
invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cm:Ljava/util/List;
new-instance v0, Landroid/content/IntentFilter;
invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V
const-string v1, "com.daudio.app.phoneprojection.UPDATE_ANDROIDAUTO"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
const-string v1, "com.daudio.app.phoneprojection.UPDATE_CARPLAY"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
const-string v1, "com.daudio.app.phoneprojection.UPDATE_CARLIFE"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
const-string v1, "com.daudio.app.phoneprojection.UPDATE_MIRRORLINK"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
const-string v1, "com.telechips.android.iap2.start"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
iget-object v1, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cx:Landroid/content/BroadcastReceiver;
invoke-virtual {p0, v1, v0}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
goto/16 :goto_51
:cond_120
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cn:Landroid/view/View;
invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
goto/16 :goto_7e
:cond_127
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cp:Landroid/view/View;
invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
goto :goto_c6
:cond_12d
invoke-virtual {p0, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Co:Landroid/view/View;
invoke-virtual {p0, v6}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cp:Landroid/view/View;
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Co:Landroid/view/View;
invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cp:Landroid/view/View;
invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
const v0, 0x7f0a0074
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cq:Landroid/view/View;
invoke-static {}, Lcom/daudio/app/phoneprojection/a/b;->isAndroidAutoSupport()Z
move-result v0
if-eqz v0, :cond_1c1
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cq:Landroid/view/View;
invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/widget/TextView;
const v1, 0x7f070061
invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V
const/4 v0, -0x1
invoke-static {v0}, Lcom/daudio/app/phoneprojection/d;->ak(I)Z
move-result v0
iput-boolean v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cw:Z
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cq:Landroid/view/View;
new-instance v1, Lcom/daudio/app/phoneprojection/settings/ui/as;
invoke-direct {v1, p0}, Lcom/daudio/app/phoneprojection/settings/ui/as;-><init>(Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;)V
invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
:goto_171
const v0, 0x7f0a0075
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cr:Landroid/view/View;
invoke-static {}, Lcom/daudio/app/phoneprojection/a/b;->isMirrorLinkSupport()Z
move-result v0
if-eqz v0, :cond_1c7
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cr:Landroid/view/View;
invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/widget/TextView;
const v1, 0x7f070062
invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cr:Landroid/view/View;
new-instance v1, Lcom/daudio/app/phoneprojection/settings/ui/av;
invoke-direct {v1, p0}, Lcom/daudio/app/phoneprojection/settings/ui/av;-><init>(Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;)V
invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
:goto_198
const v0, 0x7f0a0076
invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
move-result-object v0
iput-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cs:Landroid/view/View;
invoke-static {}, Lcom/daudio/app/phoneprojection/a/b;->isCarPlaySupport()Z
move-result v0
if-eqz v0, :cond_eb
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cs:Landroid/view/View;
invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;
move-result-object v0
check-cast v0, Landroid/widget/TextView;
const v1, 0x7f070063
invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cs:Landroid/view/View;
new-instance v1, Lcom/daudio/app/phoneprojection/settings/ui/at;
invoke-direct {v1, p0}, Lcom/daudio/app/phoneprojection/settings/ui/at;-><init>(Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;)V
invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
goto/16 :goto_f0
:cond_1c1
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cq:Landroid/view/View;
invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
goto :goto_171
:cond_1c7
iget-object v0, p0, Lcom/daudio/app/phoneprojection/settings/ui/DeviceConnectionSettings;->Cr:Landroid/view/View;
invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
goto :goto_198
.end method

# Lcom/daudio/app/dipo/ui/b;->handleMessage(Landroid/os/Message;)V (from ecohmcse_usa_v013_241127)
.method public final handleMessage(Landroid/os/Message;)V
.registers 9
const/4 v1, 0x0
if-nez p1, :cond_f
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-static {v0}, Lcom/daudio/app/dipo/ui/DipoActivity;->a(Lcom/daudio/app/dipo/ui/DipoActivity;)Ljava/lang/String;
move-result-object v0
const-string v1, "DipoActivityHandler msg is null"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
:cond_e
:goto_e
return-void
:cond_f
iget v0, p1, Landroid/os/Message;->what:I
packed-switch v0, :pswitch_data_ce
goto :goto_e
:pswitch_15
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-static {v0}, Lcom/daudio/app/dipo/ui/DipoActivity;->m(Lcom/daudio/app/dipo/ui/DipoActivity;)V
goto :goto_e
:pswitch_1b
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
instance-of v0, v0, Landroid/view/SurfaceHolder;
if-eqz v0, :cond_e
iget-object v1, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/view/SurfaceHolder;
invoke-static {v1, v0}, Lcom/daudio/app/dipo/ui/DipoActivity;->a(Lcom/daudio/app/dipo/ui/DipoActivity;Landroid/view/SurfaceHolder;)V
goto :goto_e
:pswitch_2b
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-static {v0}, Lcom/daudio/app/dipo/ui/DipoActivity;->l(Lcom/daudio/app/dipo/ui/DipoActivity;)Landroid/widget/LinearLayout;
move-result-object v0
if-eqz v0, :cond_e
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-static {v0}, Lcom/daudio/app/dipo/ui/DipoActivity;->l(Lcom/daudio/app/dipo/ui/DipoActivity;)Landroid/widget/LinearLayout;
move-result-object v0
const/16 v1, 0x8
invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
goto :goto_e
:pswitch_3f
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-static {v0}, Lcom/daudio/app/dipo/ui/DipoActivity;->l(Lcom/daudio/app/dipo/ui/DipoActivity;)Landroid/widget/LinearLayout;
move-result-object v0
if-eqz v0, :cond_e
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
if-eqz v0, :cond_e
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->fw()Z
move-result v0
if-nez v0, :cond_e
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-static {v0}, Lcom/daudio/app/dipo/ui/DipoActivity;->l(Lcom/daudio/app/dipo/ui/DipoActivity;)Landroid/widget/LinearLayout;
move-result-object v0
invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
goto :goto_e
:pswitch_61
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
const/4 v1, 0x1
invoke-static {v0, v1}, Lcom/daudio/app/dipo/ui/DipoActivity;->b(Lcom/daudio/app/dipo/ui/DipoActivity;Z)V
goto :goto_e
:pswitch_68
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-static {v0, v1}, Lcom/daudio/app/dipo/ui/DipoActivity;->b(Lcom/daudio/app/dipo/ui/DipoActivity;Z)V
goto :goto_e
:pswitch_6e
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-static {v0}, Lcom/daudio/app/dipo/ui/DipoActivity;->a(Lcom/daudio/app/dipo/ui/DipoActivity;)Ljava/lang/String;
move-result-object v0
const-string v1, "HANDLER_MESSAGE_ACTIVITY_FINISH"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-virtual {v0}, Landroid/app/Activity;->finish()V
goto :goto_e
:pswitch_7f
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-static {v0}, Lcom/daudio/app/dipo/ui/DipoActivity;->a(Lcom/daudio/app/dipo/ui/DipoActivity;)Ljava/lang/String;
move-result-object v0
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "HANDLER_MESSAGE_SCREEN_MODE_CHECK isLocalScreenOnOffstate() : "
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
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->fM()Lcom/daudio/app/dipo/service/i;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/i;->getScreen()I
move-result v0
const/4 v1, 0x2
if-ne v0, v1, :cond_nw
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->dB()Z
move-result v0
if-eqz v0, :cond_e
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-static {v0}, Lcom/daudio/app/dipo/ui/DipoActivity;->a(Lcom/daudio/app/dipo/ui/DipoActivity;)Ljava/lang/String;
move-result-object v0
const-string v1, "HANDLER_MESSAGE_SCREEN_MODE_CHECK Current Screen Mode Accessory"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
move-result-wide v0
iget-wide v2, p0, Lcom/daudio/app/dipo/ui/b;->nrqT:J
const-wide/16 v4, 0x0
cmp-long v6, v2, v4
if-nez v6, :np_cond_d6
iput-wide v0, p0, Lcom/daudio/app/dipo/ui/b;->nrqT:J
move-wide v2, v0
:np_cond_d6
sub-long/2addr v0, v2
const-wide/16 v4, 0x3a98
cmp-long v6, v0, v4
if-gtz v6, :np_cond_ec
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->bC()Lcom/daudio/app/dipo/service/DipoService;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->o()V
const/4 v0, 0x7
const-wide/16 v4, 0x3e8
invoke-virtual {p0, v0, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_e
:np_cond_ec
iget-object v0, p0, Lcom/daudio/app/dipo/ui/b;->p:Lcom/daudio/app/dipo/ui/DipoActivity;
invoke-virtual {v0}, Landroid/app/Activity;->finish()V
goto/16 :goto_e
:cond_nw
if-nez v0, :cond_e
invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J
move-result-wide v0
iget-wide v2, p0, Lcom/daudio/app/dipo/ui/b;->nrqT:J
const-wide/16 v4, 0x0
cmp-long v6, v2, v4
if-nez v6, :cond_nw2
iput-wide v0, p0, Lcom/daudio/app/dipo/ui/b;->nrqT:J
move-wide v2, v0
:cond_nw2
sub-long/2addr v0, v2
const-wide/16 v4, 0x3a98
cmp-long v6, v0, v4
if-gtz v6, :cond_e
const/4 v0, 0x7
const-wide/16 v4, 0x3e8
invoke-virtual {p0, v0, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_e
nop
:pswitch_data_ce
.packed-switch 0x0
:pswitch_15
:pswitch_1b
:pswitch_2b
:pswitch_3f
:pswitch_61
:pswitch_68
:pswitch_6e
:pswitch_7f
.end packed-switch
.end method

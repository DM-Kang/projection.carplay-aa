# Lcom/daudio/app/dipo/service/q;->a(ILjava/lang/String;)V (from ecohmcse_usa_v013_241127)
# ref patch: DipoService.W(I) is X(I) there, dipoActivated (CarPlayTransportType, e/b.T().f(II), a(ZI))
.method public final a(ILjava/lang/String;)V
.registers 8
const/4 v2, 0x0
const/4 v4, 0x1
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->access$000()Ljava/lang/String;
move-result-object v0
const-string v1, "BGKim_WL onIap2Connected() ===start"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->l(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/i/e;
move-result-object v0
if-eqz v0, :cond_1c
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->l(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/i/e;
move-result-object v0
invoke-virtual {v0, v2}, Lcom/daudio/app/dipo/i/e;->aj(Z)V
:cond_1c
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0, v2}, Lcom/daudio/app/dipo/service/DipoService;->C(Lcom/daudio/app/dipo/service/DipoService;Z)Z
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->aC(Lcom/daudio/app/dipo/service/DipoService;)Z
move-result v0
if-nez v0, :cond_8a
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->bE()Z
move-result v0
if-eqz v0, :cond_8a
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->access$000()Ljava/lang/String;
move-result-object v0
const-string v1, "onIap2Connected() provisioning state"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->l(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/i/e;
move-result-object v0
if-eqz v0, :cond_80
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->l(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/i/e;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/i/e;->iz()V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-virtual {v0, v4}, Lcom/daudio/app/dipo/service/DipoService;->af(I)V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->cb(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/receiver/b;
move-result-object v0
if-eqz v0, :cond_76
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->access$000()Ljava/lang/String;
move-result-object v0
const-string v1, "onIap2Connected() call onEmergency"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->cb(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/receiver/b;
move-result-object v0
const/4 v1, 0x3
invoke-interface {v0, v4, v2, v1}, Lcom/daudio/app/dipo/receiver/b;->a(ZZI)V
:goto_6b
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0, v4}, Lcom/daudio/app/dipo/service/DipoService;->E(Lcom/daudio/app/dipo/service/DipoService;Z)Z
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0, v4}, Lcom/daudio/app/dipo/service/DipoService;->C(Lcom/daudio/app/dipo/service/DipoService;Z)Z
:goto_75
return-void
:cond_76
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->access$000()Ljava/lang/String;
move-result-object v0
const-string v1, "onIap2Connected() mDipoReceiverListener is null"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->e(Ljava/lang/String;Ljava/lang/String;)V
goto :goto_6b
:cond_80
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->access$000()Ljava/lang/String;
move-result-object v0
const-string v1, "onIap2Connected() mCarPlayUtils is null"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->d(Ljava/lang/String;Ljava/lang/String;)V
goto :goto_75
:cond_8a
invoke-static {}, Lcom/daudio/app/dipo/i/e;->hL()Z
move-result v0
if-eqz v0, :cond_b7
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->l(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/i/e;
move-result-object v0
iget-object v1, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-virtual {v1}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;
move-result-object v1
iget-object v2, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v2}, Lcom/daudio/app/dipo/service/DipoService;->cc(Lcom/daudio/app/dipo/service/DipoService;)Landroid/phoneprojection/PPManager;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/daudio/app/dipo/i/e;->a(Landroid/content/Context;Landroid/phoneprojection/PPManager;)Z
move-result v0
if-nez v0, :cond_b7
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->access$000()Ljava/lang/String;
move-result-object v0
const-string v1, "isCarPlayEnabled() false"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->bP()V
goto :goto_75
:cond_b7
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->aC(Lcom/daudio/app/dipo/service/DipoService;)Z
move-result v0
if-nez v0, :cond_d7
invoke-static {}, Lcom/daudio/app/dipo/i/e;->jl()Z
move-result v0
if-eqz v0, :cond_d1
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->l(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/i/e;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/i/e;->jn()Z
move-result v0
if-nez v0, :cond_d7
:cond_d1
invoke-static {}, Lcom/daudio/app/dipo/i/e;->kb()Z
move-result v0
if-eqz v0, :cond_13d
:cond_d7
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->access$000()Ljava/lang/String;
move-result-object v0
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "stop dipo : isEmergency() : "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v2, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v2}, Lcom/daudio/app/dipo/service/DipoService;->aC(Lcom/daudio/app/dipo/service/DipoService;)Z
move-result v2
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
const-string v2, " isSupportValetMode() : "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-static {}, Lcom/daudio/app/dipo/i/e;->jl()Z
move-result v2
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
const-string v2, " isValetModeOn() : "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v2, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v2}, Lcom/daudio/app/dipo/service/DipoService;->l(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/i/e;
move-result-object v2
invoke-virtual {v2}, Lcom/daudio/app/dipo/i/e;->jn()Z
move-result v2
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
const-string v2, " isRestore() : "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-static {}, Lcom/daudio/app/dipo/i/e;->kb()Z
move-result v2
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->aC(Lcom/daudio/app/dipo/service/DipoService;)Z
move-result v0
if-eqz v0, :cond_134
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0, v4}, Lcom/daudio/app/dipo/service/DipoService;->C(Lcom/daudio/app/dipo/service/DipoService;Z)Z
:cond_134
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
const/16 v1, 0x1c
const-wide/16 v2, 0x0
invoke-virtual {v0, v1, v2, v3}, Lcom/daudio/app/dipo/service/DipoService;->b(IJ)V
:cond_13d
invoke-static {}, Lcom/daudio/app/dipo/i/e;->hJ()Z
move-result v0
if-eqz v0, :cond_154
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->cd(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/service/ao;
move-result-object v0
if-eqz v0, :cond_154
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->cd(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/service/ao;
move-result-object v0
invoke-virtual {v0, v4}, Lcom/daudio/app/dipo/service/ao;->aM(Z)V
:cond_154
if-ne p1, v4, :cond_1b8
if-nez p2, :cond_214
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->access$000()Ljava/lang/String;
move-result-object v0
const-string v1, "onIap2Connected serial is null!!"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->e(Ljava/lang/String;Ljava/lang/String;)V
:goto_161
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->access$000()Ljava/lang/String;
move-result-object v0
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "getDipoConnectedMode() = "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {p0}, Lcom/daudio/app/dipo/service/q;->aR()I
move-result v2
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v1
const-string v2, ", isAndroidAutoConnected() = "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v2, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-virtual {v2}, Lcom/daudio/app/dipo/service/DipoService;->fB()Z
move-result v2
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
invoke-virtual {p0}, Lcom/daudio/app/dipo/service/q;->aR()I
move-result v0
if-nez v0, :cond_1b8
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->fB()Z
move-result v0
if-nez v0, :cond_1b8
invoke-static {}, Lcom/daudio/app/dipo/i/e;->jl()Z
move-result v0
if-eqz v0, :cond_21f
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->l(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/i/e;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/i/e;->jn()Z
move-result v0
if-eqz v0, :cond_21f
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->access$000()Ljava/lang/String;
move-result-object v0
const-string v1, "onIap2Connected does not display reading usb osd"
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->e(Ljava/lang/String;Ljava/lang/String;)V
:cond_1b8
:goto_1b8
const/4 v1, 0x0
const/16 v0, 0x5
if-ne p1, v0, :np_cond_1d1
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-virtual {v0, v1}, Lcom/daudio/app/dipo/service/DipoService;->I(Z)V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-virtual {v0}, Lcom/daudio/app/dipo/service/DipoService;->nemEnsureAddr()V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
const/4 v1, 0x1
invoke-virtual {v0, v1}, Lcom/daudio/app/dipo/service/DipoService;->W(I)V
const/4 v1, 0x0
const/16 v0, 0x5
:np_cond_1d1
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->q(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/i/c;
move-result-object v0
if-nez v0, :cond_1ca
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
new-instance v1, Lcom/daudio/app/dipo/i/c;
invoke-direct {v1}, Lcom/daudio/app/dipo/i/c;-><init>()V
invoke-static {v0, v1}, Lcom/daudio/app/dipo/service/DipoService;->a(Lcom/daudio/app/dipo/service/DipoService;Lcom/daudio/app/dipo/i/c;)V
:cond_1ca
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
const/4 v1, 0x0
invoke-virtual {v0, v4, v1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->cf(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/a/f;
move-result-object v0
invoke-virtual {v0}, Lcom/daudio/app/dipo/a/f;->kL()V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0, v4}, Lcom/daudio/app/dipo/service/DipoService;->E(Lcom/daudio/app/dipo/service/DipoService;Z)Z
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->gr()Ljava/lang/Object;
move-result-object v1
monitor-enter v1
:try_start_1e3
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->cg(Lcom/daudio/app/dipo/service/DipoService;)Z
monitor-exit v1
:try_end_1e9
.catchall {:try_start_1e3 .. :try_end_1e9} :catchall_225
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->ch(Lcom/daudio/app/dipo/service/DipoService;)V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-virtual {v0, v4}, Lcom/daudio/app/dipo/service/DipoService;->af(I)V
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-virtual {v0, v4}, Lcom/daudio/app/dipo/service/DipoService;->ab(I)V
const/16 v1, 0x5
if-ne p1, v1, :np_cond_21b
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
const/4 v1, 0x4
invoke-virtual {v0, v1}, Lcom/daudio/app/dipo/service/DipoService;->af(I)V
:np_cond_21b
invoke-static {}, Lcom/daudio/app/dipo/service/DipoService;->access$000()Ljava/lang/String;
move-result-object v0
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "BGKim_WL onIap2Connected() ===== end result = "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v0, v1}, Lcom/daudio/app/dipo/a/a;->i(Ljava/lang/String;Ljava/lang/String;)V
goto/16 :goto_75
:cond_214
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->l(Lcom/daudio/app/dipo/service/DipoService;)Lcom/daudio/app/dipo/i/e;
move-result-object v0
invoke-virtual {v0, p2}, Lcom/daudio/app/dipo/i/e;->V(Ljava/lang/String;)V
goto/16 :goto_161
:cond_21f
iget-object v0, p0, Lcom/daudio/app/dipo/service/q;->R:Lcom/daudio/app/dipo/service/DipoService;
invoke-static {v0}, Lcom/daudio/app/dipo/service/DipoService;->ce(Lcom/daudio/app/dipo/service/DipoService;)V
goto/16 :goto_1b8
:catchall_225
move-exception v0
:try_start_226
monitor-exit v1
:try_end_227
.catchall {:try_start_226 .. :try_end_227} :catchall_225
throw v0
.end method

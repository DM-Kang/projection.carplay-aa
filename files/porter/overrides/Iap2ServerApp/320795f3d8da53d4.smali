# Lcom/tcc/iap2server/Iap2Service;->onSendConnected(ILcom/tcc/iap2/IIap2Listener;Ljava/lang/String;)V (from hyundai_kor_v040_261103)
# stock's change: a listener's RuntimeException is logged and the call returns
.method public onSendConnected(ILcom/tcc/iap2/IIap2Listener;Ljava/lang/String;)V
.registers 7
const-string v0, "Iap2Service"
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "onSendConnected listener "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v1
const-string v2, ", mDeviceSerial "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
const/4 v0, 0x0
if-eqz p1, :cond_29
invoke-static {}, Lcom/tcc/iap2server/Iap2Service;->aE()I
move-result v0
:cond_29
invoke-interface {p2}, Lcom/tcc/iap2/IIap2Listener;->asBinder()Landroid/os/IBinder;
move-result-object v1
invoke-interface {v1}, Landroid/os/IBinder;->isBinderAlive()Z
move-result v1
if-eqz v1, :cond_36
:try_start_33
invoke-interface {p2, v0, p3}, Lcom/tcc/iap2/IIap2Listener;->connected(ILjava/lang/String;)V
:try_end_36
.catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_36} :catch_37
.catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_36} :nem_epp_catch_rt1
:cond_36
:goto_36
return-void
:catch_37
move-exception v0
invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V
goto :goto_36
:nem_epp_catch_rt1
move-exception v1
const-string v2, "Iap2Service"
const-string v0, "onSendConnected: the listener threw (EPP)"
invoke-static {v2, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
goto :goto_36
.end method

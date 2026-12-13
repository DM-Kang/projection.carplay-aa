# Lcom/tcc/iap2server/Iap2Service;->onSendConnected(ILjava/lang/String;)V (from hyundai_kor_v040_261103)
# stock's change: a listener's RuntimeException is logged and the next listener gets the call
.method public onSendConnected(ILjava/lang/String;)V
.registers 9
const/4 v0, 0x0
if-eqz p1, :cond_a7
invoke-static {}, Lcom/tcc/iap2server/Iap2Service;->aE()I
move-result v0
move v1, v0
:goto_8
const-string v0, "Iap2Service"
new-instance v2, Ljava/lang/StringBuilder;
invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "onSendConnected result "
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v2
const-string v3, ", mDeviceSerial "
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v2
invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
invoke-static {}, Lcom/tcc/iap2server/Iap2Service;->at()V
invoke-static {}, Lcom/tcc/iap2server/Iap2Service;->isConnected()Z
move-result v0
if-nez v0, :cond_3b
const-string v0, "Iap2Service"
const-string v1, "onSendConnected end( not connected )"
invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
:goto_3a
return-void
:cond_3b
invoke-static {}, Lcom/tcc/iap2server/Iap2Service;->ae()Ljava/lang/Object;
move-result-object v2
monitor-enter v2
:try_start_40
sget-boolean v0, Lcom/tcc/iap2server/Iap2Service;->debug:Z
if-eqz v0, :cond_62
const-string v0, "Iap2Service"
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, " mListenerList size "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
sget-object v4, Lcom/tcc/iap2server/Iap2Service;->cJ:Ljava/util/HashMap;
invoke-virtual {v4}, Ljava/util/HashMap;->size()I
move-result v4
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
:cond_62
sget-object v0, Lcom/tcc/iap2server/Iap2Service;->cJ:Ljava/util/HashMap;
invoke-virtual {v0}, Ljava/util/HashMap;->size()I
move-result v0
if-lez v0, :cond_9e
sget-object v0, Lcom/tcc/iap2server/Iap2Service;->cJ:Ljava/util/HashMap;
invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;
move-result-object v0
invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
move-result-object v3
:cond_74
:goto_74
invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z
move-result v0
if-eqz v0, :cond_9e
invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;
move-result-object v0
check-cast v0, Lcom/tcc/iap2/IIap2Listener;
invoke-static {}, Lcom/tcc/iap2server/Iap2Service;->isConnected()Z
move-result v4
if-nez v4, :cond_8b
monitor-exit v2
goto :goto_3a
:catchall_88
move-exception v0
monitor-exit v2
:try_end_8a
.catchall {:try_start_40 .. :try_end_8a} :catchall_88
throw v0
:cond_8b
:try_start_8b
invoke-interface {v0}, Lcom/tcc/iap2/IIap2Listener;->asBinder()Landroid/os/IBinder;
move-result-object v4
invoke-interface {v4}, Landroid/os/IBinder;->isBinderAlive()Z
:try_end_92
.catchall {:try_start_8b .. :try_end_92} :catchall_88
move-result v4
if-eqz v4, :cond_74
:try_start_95
invoke-interface {v0, v1, p2}, Lcom/tcc/iap2/IIap2Listener;->connected(ILjava/lang/String;)V
:try_end_98
.catch Landroid/os/RemoteException; {:try_start_95 .. :try_end_98} :catch_99
.catch Ljava/lang/RuntimeException; {:try_start_95 .. :try_end_98} :nem_epp_catch_rt
.catchall {:try_start_95 .. :try_end_98} :catchall_88
goto :goto_74
:catch_99
move-exception v0
:try_start_9a
invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V
goto :goto_74
:cond_9e
monitor-exit v2
:try_end_9f
.catchall {:try_start_9a .. :try_end_9f} :catchall_88
const-string v0, "Iap2Service"
const-string v1, "onSendConnected end"
invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
goto :goto_3a
:cond_a7
move v1, v0
goto/16 :goto_8
:nem_epp_catch_rt
move-exception v0
const-string v4, "Iap2Service"
const-string v5, "onSendConnected: a listener threw, going on with the next (EPP)"
invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
goto :goto_74
.end method

# Lcom/tcc/iap2server/Iap2Service;->onCreate()V (from hyundai_kor_v040_261103)
# stock's change: the receiver also gets android.bluetooth.device.action.ACL_DISCONNECTED
.method public onCreate()V
.registers 6
const/4 v4, 0x1
invoke-super {p0}, Landroid/app/Service;->onCreate()V
const/16 v0, -0x13
invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V
invoke-virtual {p0}, Lcom/tcc/iap2server/Iap2Service;->R()V
sget-boolean v0, Lcom/tcc/iap2server/Iap2Service;->debug:Z
if-eqz v0, :cond_17
const-string v0, "Iap2Service"
const-string v1, "onCreate"
invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
:cond_17
invoke-static {}, Lcom/tcc/iap2server/Iap2Service;->ae()Ljava/lang/Object;
move-result-object v1
monitor-enter v1
:try_start_1c
sget-object v0, Lcom/tcc/iap2server/Iap2Service;->cJ:Ljava/util/HashMap;
invoke-virtual {v0}, Ljava/util/HashMap;->clear()V
sget-boolean v0, Lcom/tcc/iap2server/Iap2Service;->debug:Z
if-eqz v0, :cond_43
const-string v0, "Iap2Service"
new-instance v2, Ljava/lang/StringBuilder;
invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, " mListenerList size "
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
sget-object v3, Lcom/tcc/iap2server/Iap2Service;->cJ:Ljava/util/HashMap;
invoke-virtual {v3}, Ljava/util/HashMap;->size()I
move-result v3
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v2
invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
:cond_43
monitor-exit v1
:try_end_44
.catchall {:try_start_1c .. :try_end_44} :catchall_ce
invoke-virtual {p0}, Lcom/tcc/iap2server/Iap2Service;->getApplicationContext()Landroid/content/Context;
move-result-object v0
sput-object v0, Lcom/tcc/iap2server/Iap2Service;->mContext:Landroid/content/Context;
invoke-static {}, Lcom/tcc/iap2server/c;->d()Lcom/tcc/iap2server/c;
move-result-object v0
sget-object v1, Lcom/tcc/iap2server/Iap2Service;->mContext:Landroid/content/Context;
invoke-virtual {v0, v1}, Lcom/tcc/iap2server/c;->a(Landroid/content/Context;)V
invoke-static {}, Lcom/tcc/iap2server/c;->d()Lcom/tcc/iap2server/c;
move-result-object v0
iget-object v1, p0, Lcom/tcc/iap2server/Iap2Service;->cV:Lcom/tcc/iap2server/q;
invoke-virtual {v0, v1}, Lcom/tcc/iap2server/c;->a(Lcom/tcc/iap2server/r;)V
invoke-virtual {p0}, Lcom/tcc/iap2server/Iap2Service;->aD()V
invoke-static {}, Lcom/tcc/iap2server/Iap2Service;->ah()V
const-string v0, "persist.iap2.daudio.enable"
invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;
move-result-object v0
invoke-static {}, Lcom/tcc/iap2server/c;->d()Lcom/tcc/iap2server/c;
move-result-object v1
invoke-virtual {v1}, Lcom/tcc/iap2server/c;->m()Z
move-result v1
sput-boolean v1, Lcom/tcc/iap2server/Iap2Service;->cE:Z
const-string v1, "t"
invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_82
const-string v1, "T"
invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_84
:cond_82
sput-boolean v4, Lcom/tcc/iap2server/Iap2Service;->cE:Z
:cond_84
sget-boolean v0, Lcom/tcc/iap2server/Iap2Service;->cE:Z
if-eqz v0, :cond_93
:try_start_88
sget-object v0, Lcom/tcc/iap2server/Iap2Service;->dC:Ljava/util/concurrent/BlockingQueue;
const/4 v1, 0x0
const/4 v2, 0x1
invoke-static {v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;
move-result-object v1
invoke-interface {v0, v1}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
:try_end_93
.catch Ljava/lang/InterruptedException; {:try_start_88 .. :try_end_93} :catch_d1
:cond_93
:goto_93
new-instance v0, Lcom/tcc/iap2server/k;
sget-object v1, Lcom/tcc/iap2server/Iap2Service;->cg:Ljava/util/concurrent/BlockingQueue;
invoke-direct {v0, p0, v1}, Lcom/tcc/iap2server/k;-><init>(Lcom/tcc/iap2server/Iap2Service;Ljava/util/concurrent/BlockingQueue;)V
iput-object v0, p0, Lcom/tcc/iap2server/Iap2Service;->dy:Lcom/tcc/iap2server/k;
new-instance v0, Landroid/content/IntentFilter;
invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V
const-string v1, "android.hardware.usb.action.CARPLAY_DEVICE_ATTACHED"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
const-string v1, "android.hardware.usb.action.CARPLAY_DEVICE_DETACHED"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
const-string v1, "android.hardware.usb.action.DIGITAL_AUDIO_DEVICE_ATTACHED"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
const-string v1, "android.hardware.usb.action.DIGITAL_AUDIO_DEVICE_DETACHED"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
const-string v1, "android.tcc.iap2.debug.trigger"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
const-string v1, "android.bluetooth.device.action.ACL_DISCONNECTED"
invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
iget-object v1, p0, Lcom/tcc/iap2server/Iap2Service;->dI:Landroid/content/BroadcastReceiver;
invoke-virtual {p0, v1, v0}, Lcom/tcc/iap2server/Iap2Service;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
new-instance v0, Lcom/tcc/iap2server/e;
iget-object v1, p0, Lcom/tcc/iap2server/Iap2Service;->cL:Lcom/tcc/iap2server/o;
invoke-direct {v0, v1}, Lcom/tcc/iap2server/e;-><init>(Lcom/tcc/iap2server/b;)V
sput-object v0, Lcom/tcc/iap2server/Iap2Service;->cM:Lcom/tcc/iap2server/e;
return-void
:catchall_ce
move-exception v0
:try_start_cf
monitor-exit v1
:try_end_d0
.catchall {:try_start_cf .. :try_end_d0} :catchall_ce
throw v0
:catch_d1
move-exception v0
invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V
goto :goto_93
.end method

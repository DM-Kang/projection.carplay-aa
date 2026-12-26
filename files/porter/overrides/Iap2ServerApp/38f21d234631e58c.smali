# Lcom/tcc/iap2server/Iap2Service$1;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V (from hyundai_kor_v040_261103)
# stock's change: the debug-trigger comp/serial branch and the Apple ACL_DISCONNECTED branch
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.registers 10
const/4 v6, 0x2
const/4 v5, 0x1
const/4 v4, 0x0
invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;
move-result-object v0
const-string v1, "android.hardware.usb.action.CARPLAY_DEVICE_ATTACHED"
invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_4a
const-string v0, "serial"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
move-result-object v0
const-string v1, "Iap2Service"
new-instance v2, Ljava/lang/StringBuilder;
invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "Carplay Device Attached ("
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
const-string v3, ") - in Iap2Service tid "
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/Thread;->getId()J
move-result-wide v3
invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v2
invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
iget-object v1, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
invoke-static {v1, v0}, Lcom/tcc/iap2server/Iap2Service;->access$500(Lcom/tcc/iap2server/Iap2Service;Ljava/lang/String;)V
iget-object v0, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
invoke-static {v0, v5}, Lcom/tcc/iap2server/Iap2Service;->access$600(Lcom/tcc/iap2server/Iap2Service;I)V
:cond_49
:goto_49
return-void
:cond_4a
invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;
move-result-object v0
const-string v1, "android.hardware.usb.action.CARPLAY_DEVICE_DETACHED"
invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_81
const-string v0, "Iap2Service"
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "Carplay Device Detached - in Iap2Service tid "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
move-result-object v2
invoke-virtual {v2}, Ljava/lang/Thread;->getId()J
move-result-wide v2
invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
iget-object v0, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
invoke-static {v0, v4}, Lcom/tcc/iap2server/Iap2Service;->access$500(Lcom/tcc/iap2server/Iap2Service;Ljava/lang/String;)V
iget-object v0, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
invoke-static {v0, v5}, Lcom/tcc/iap2server/Iap2Service;->access$700(Lcom/tcc/iap2server/Iap2Service;I)V
goto :goto_49
:cond_81
invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;
move-result-object v0
const-string v1, "android.hardware.usb.action.DIGITAL_AUDIO_DEVICE_ATTACHED"
invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_c8
const-string v0, "serial"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
move-result-object v0
const-string v1, "Iap2Service"
new-instance v2, Ljava/lang/StringBuilder;
invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "Digital Audio Device Attached ("
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
const-string v3, ") - in Iap2Service tid "
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/Thread;->getId()J
move-result-wide v3
invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v2
invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
iget-object v1, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
invoke-static {v1, v0}, Lcom/tcc/iap2server/Iap2Service;->access$500(Lcom/tcc/iap2server/Iap2Service;Ljava/lang/String;)V
iget-object v0, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
invoke-static {v0, v6}, Lcom/tcc/iap2server/Iap2Service;->access$600(Lcom/tcc/iap2server/Iap2Service;I)V
goto :goto_49
:cond_c8
invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;
move-result-object v0
const-string v1, "android.hardware.usb.action.DIGITAL_AUDIO_DEVICE_DETACHED"
invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_100
const-string v0, "Iap2Service"
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "Digital Audio Device Detached - in Iap2Service tid "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
move-result-object v2
invoke-virtual {v2}, Ljava/lang/Thread;->getId()J
move-result-wide v2
invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
iget-object v0, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
invoke-static {v0, v4}, Lcom/tcc/iap2server/Iap2Service;->access$500(Lcom/tcc/iap2server/Iap2Service;Ljava/lang/String;)V
iget-object v0, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
invoke-static {v0, v6}, Lcom/tcc/iap2server/Iap2Service;->access$700(Lcom/tcc/iap2server/Iap2Service;I)V
goto/16 :goto_49
:cond_100
invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;
move-result-object v0
const-string v1, "android.tcc.iap2.debug.trigger"
invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_113
const-string v3, "comp"
const/4 v4, -0x1
invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v3
if-lez v3, :nem_np_check_drop
const-string v4, "serial"
invoke-virtual {p2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
move-result-object v4
iget-object v5, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
if-eqz v4, :nem_np_cond_122
invoke-static {v5, v4}, Lcom/tcc/iap2server/Iap2Service;->access$500(Lcom/tcc/iap2server/Iap2Service;Ljava/lang/String;)V
:nem_np_cond_122
invoke-static {v5, v3}, Lcom/tcc/iap2server/Iap2Service;->access$600(Lcom/tcc/iap2server/Iap2Service;I)V
goto/16 :goto_49
:nem_np_check_drop
if-nez v3, :nem_np_cond_127
iget-object v5, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
invoke-static {v5}, Lcom/tcc/iap2server/Iap2Service;->nemDropComp5(Lcom/tcc/iap2server/Iap2Service;)V
goto/16 :goto_49
:nem_np_cond_127
iget-object v0, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
invoke-virtual {v0}, Lcom/tcc/iap2server/Iap2Service;->S()V
goto/16 :goto_49
:cond_113
invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;
move-result-object v0
const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"
invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :nem_np_cond_162
const-string v0, "android.bluetooth.adapter.extra.STATE"
const/high16 v1, -0x80000000
invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v0
invoke-static {}, Lcom/tcc/iap2server/c;->d()Lcom/tcc/iap2server/c;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/tcc/iap2server/c;->c(I)Z
move-result v0
if-eqz v0, :cond_49
:try_start_131
sget-object v0, Lcom/tcc/iap2server/Iap2Service;->mMsgQueue:Ljava/util/concurrent/BlockingQueue;
const/4 v1, 0x0
const/16 v2, 0xd
const/4 v3, 0x0
const/4 v4, 0x0
invoke-static {v1, v2, v3, v4}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;
move-result-object v1
invoke-interface {v0, v1}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
:try_end_13f
.catch Ljava/lang/InterruptedException; {:try_start_131 .. :try_end_13f} :catch_141
goto/16 :goto_49
:catch_141
move-exception v0
invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
goto/16 :goto_49
:nem_np_cond_162
invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;
move-result-object v3
const-string v4, "android.bluetooth.device.action.ACL_DISCONNECTED"
invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v4
if-eqz v4, :nem_np_cond_186
const-string v4, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {p2, v4}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
if-eqz v0, :nem_np_cond_186
check-cast v0, Landroid/bluetooth/BluetoothDevice;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getVendor()I
move-result v1
const/16 v2, 0x4c
if-ne v1, v2, :nem_np_cond_186
iget-object v1, p0, Lcom/tcc/iap2server/Iap2Service$1;->this$0:Lcom/tcc/iap2server/Iap2Service;
const/4 v2, 0x3
invoke-static {v1, v2}, Lcom/tcc/iap2server/Iap2Service;->access$700(Lcom/tcc/iap2server/Iap2Service;I)V
:nem_np_cond_186
return-void
.end method

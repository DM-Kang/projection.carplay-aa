# Lcom/broadcom/bt/service/btcmservice/h;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V (from ecohmcse_usa_v013_241127)
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.registers 12
const/16 v6, 0xc
const/16 v1, 0x80
const/4 v8, 0x0
const/4 v7, 0x1
const/4 v2, 0x0
if-eqz p2, :cond_b
if-nez p1, :cond_c
:cond_b
:goto_b
return-void
:cond_c
new-instance v0, Ljava/lang/StringBuilder;
invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "mbtcmReceiver::: "
invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;
move-result-object v3
invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;
move-result-object v0
const-string v3, "android.bluetooth.adapter.action.STATE_CHANGED"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_1fa
const-string v0, "android.bluetooth.adapter.extra.STATE"
const/4 v1, -0x1
invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v0
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "mbtcmReceiver::: ACTION_STATE_CHANGED "
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v1, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
if-ne v0, v6, :cond_9d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->l(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->y(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->z(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_6d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->g(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
:cond_6d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e7
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xc8
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x1f4
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xc8
const-wide/16 v2, 0x0
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_b
:cond_9d
const/16 v1, 0xa
if-ne v0, v1, :cond_b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->A(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_163
const-string v0, "Default reset BT off! + "
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/android/bluetooth/a;->P()Z
move-result v0
if-eqz v0, :cond_129
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/securedata/com.android.bluetooth/bluetooth/bt_config.xml"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/securedata/com.android.bluetooth/bluetooth/bt_config.old"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
:goto_c7
const-string v0, "Stack Device List File remove! + "
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/oem_data/bluetooth/user_active.properties"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
invoke-static {}, Lcom/android/bluetooth/a;->P()Z
move-result v0
if-eqz v0, :cond_138
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/securedata/com.android.bluetooth/btcm_device_data.old"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/securedata/com.android.bluetooth/btcm_device_data_user1.old"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/securedata/com.android.bluetooth/btcm_device_data_user2.old"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/securedata/com.android.bluetooth/btcm_device_data.xml"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/securedata/com.android.bluetooth/btcm_device_data_user1.xml"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/securedata/com.android.bluetooth/btcm_device_data_user2.xml"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
:goto_103
invoke-static {}, Landroid/os/FileUtils;->sync()V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e7
const-wide/16 v3, 0x64
invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
new-instance v0, Landroid/content/Intent;
const-string v1, "hkmc.action.deleteAllSuccess"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v1, "fromInit"
invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
goto/16 :goto_b
:cond_129
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/oem_data/bluetooth/bt_config.xml"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/oem_data/bluetooth/bt_config.old"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
goto :goto_c7
:cond_138
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/oem_data/bluetooth/btcm_device_data.xml"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/oem_data/bluetooth/btcm_device_data_user1.xml"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/oem_data/bluetooth/btcm_device_data_user2.xml"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/data/data/com.android.bluetooth/shared_prefs/btcm_device_data.xml"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/data/data/com.android.bluetooth/shared_prefs/btcm_device_data_user1.xml"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "/data/data/com.android.bluetooth/shared_prefs/btcm_device_data_user2.xml"
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)V
goto :goto_103
:cond_163
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I
move-result v0
if-eq v6, v0, :cond_18d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
if-eqz v0, :cond_18d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
if-eqz v0, :cond_18d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
const/16 v1, 0xfa2
invoke-virtual {v0, v1, v8}, Lcom/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V
:cond_18d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->B(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
new-instance v0, Ljava/lang/StringBuilder;
invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
const-string v1, "btcmIsReady() = "
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmIsReady()Z
move-result v1
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v0
const-string v1, "mNeedEnableAdapter"
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->C(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dF()Z
move-result v0
if-nez v0, :cond_1f3
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmIsReady()Z
move-result v0
if-nez v0, :cond_1f3
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->C(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-ne v0, v7, :cond_1f3
const-string v0, "Bluetooth State is OFF and btcm Is not Ready() so, BTCM_ENABLE_BT_ADAPTER"
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e7
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e7
const-wide/16 v3, 0x3a98
invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
:cond_1f3
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->l(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
goto/16 :goto_b
:cond_1fa
const-string v3, "android.bluetooth.device.action.ACL_CONNECTED"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_29a
const-string v0, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
check-cast v0, Landroid/bluetooth/BluetoothDevice;
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "mbtcmReceiver::: ACTION_ACL_CONNECTED - "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v1, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
if-eqz v0, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
if-eqz v1, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
const-string v2, "00:00:00:00:00:00"
invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dK()Z
move-result v1
if-eqz v1, :cond_262
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ay(Ljava/lang/String;)Z
move-result v1
if-nez v1, :cond_262
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ar(Ljava/lang/String;)Z
move-result v1
if-eqz v1, :cond_262
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->Z(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_262
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->removeAcl()Z
move-result v1
if-nez v1, :cond_b
:cond_262
invoke-static {}, Lcom/android/bluetooth/a;->i()Z
move-result v1
if-eqz v1, :cond_27d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ay(Ljava/lang/String;)Z
move-result v1
if-eqz v1, :cond_27d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->au(Ljava/lang/String;)Z
:cond_27d
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xfa0
iput v2, v1, Landroid/os/Message;->what:I
const/16 v2, 0xa
iput v2, v1, Landroid/os/Message;->arg1:I
const/4 v2, 0x2
iput v2, v1, Landroid/os/Message;->arg2:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
goto/16 :goto_b
:cond_29a
const-string v3, "android.bluetooth.device.action.ACL_DISCONNECTED"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_310
const-string v0, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
check-cast v0, Landroid/bluetooth/BluetoothDevice;
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "mbtcmReceiver::: ACTION_ACL_DISCONNECTED - "
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v1, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
if-eqz v0, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->clearOff(Ljava/lang/String;)V
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
if-eqz v1, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
const-string v3, "00:00:00:00:00:00"
invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_b
invoke-static {}, Lcom/android/bluetooth/a;->i()Z
move-result v1
if-eqz v1, :cond_2ef
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v3
invoke-virtual {v1, v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ay(Ljava/lang/String;)Z
move-result v1
if-eqz v1, :cond_2ef
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v3
invoke-virtual {v1, v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->av(Ljava/lang/String;)Z
:cond_2ef
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v8}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)V
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v3, 0xfa0
iput v3, v1, Landroid/os/Message;->what:I
const/16 v3, 0xa
iput v3, v1, Landroid/os/Message;->arg1:I
iput v2, v1, Landroid/os/Message;->arg2:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
goto/16 :goto_b
:cond_310
const-string v3, "android.bluetooth.device.action.BOND_STATE_CHANGED"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_473
const-string v0, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
check-cast v0, Landroid/bluetooth/BluetoothDevice;
const-string v1, "android.bluetooth.device.extra.PREVIOUS_BOND_STATE"
const/16 v3, 0xa
invoke-virtual {p2, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v1
const-string v3, "android.bluetooth.device.extra.BOND_STATE"
const/16 v4, 0xa
invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v3
const-string v4, "android.bluetooth.device.extra.REASON"
invoke-virtual {p2, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v4
new-instance v5, Ljava/lang/StringBuilder;
invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
const-string v6, "mbtcmReceiver::: ACTION_BOND_STATE_CHANGED - "
invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v5
invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v5
const-string v6, ", N: "
invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v5
invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v5
const-string v6, ", P:"
invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v5
invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v1
const-string v5, ", R: "
invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v1, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
if-eqz v0, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
if-eqz v1, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
const-string v5, "00:00:00:00:00:00"
invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_b
packed-switch v3, :pswitch_data_1094
goto/16 :goto_b
:pswitch_383
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v3, 0xb88
invoke-virtual {v1, v3}, Landroid/os/Handler;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->y(Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->T(Z)V
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->D(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_3a8
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->w(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
:cond_3a8
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v8}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)V
invoke-static {}, Lcom/android/bluetooth/a;->i()Z
move-result v1
if-eqz v1, :cond_b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->av(Ljava/lang/String;)Z
goto/16 :goto_b
:pswitch_3be
sget v1, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v3, 0xc8
if-ge v1, v3, :cond_3f1
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v3
invoke-virtual {v1, v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ay(Ljava/lang/String;)Z
move-result v1
if-eqz v1, :cond_3f1
if-nez v4, :cond_3f1
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v3
iget-object v5, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->E(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v5
iget-object v6, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->F(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v6
invoke-virtual {v1, v3, v5, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetSupportServices(Ljava/lang/String;ZZ)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->n(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->o(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
:cond_3f1
invoke-static {}, Lcom/android/bluetooth/a;->i()Z
move-result v1
if-eqz v1, :cond_40c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v3
invoke-virtual {v1, v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ay(Ljava/lang/String;)Z
move-result v1
if-nez v1, :cond_40c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v3
invoke-virtual {v1, v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->az(Ljava/lang/String;)V
:cond_40c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->y(Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->D(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_41e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->G(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
:cond_41e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0x28
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iput v4, v1, Landroid/os/Message;->arg1:I
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v2
invoke-virtual {v2, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v8}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)V
invoke-static {}, Lcom/android/bluetooth/a;->i()Z
move-result v1
if-eqz v1, :cond_b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ay(Ljava/lang/String;)Z
move-result v1
if-eqz v1, :cond_b
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "BOND_BONDED btcmSppOpen "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v1, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->au(Ljava/lang/String;)Z
goto/16 :goto_b
:pswitch_46c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)V
goto/16 :goto_b
:cond_473
const-string v3, "android.bluetooth.device.action.UUID"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_4e2
const-string v0, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
check-cast v0, Landroid/bluetooth/BluetoothDevice;
const-string v1, "android.bluetooth.device.extra.REASON"
const/high16 v2, -0x80000000
invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v1
new-instance v2, Ljava/lang/StringBuilder;
invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "mbtcmReceiver::: ACTION_UUID - "
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v2
const-string v3, ", R: "
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v2
invoke-static {v2, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
if-eqz v0, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v2
if-eqz v2, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v2
const-string v3, "00:00:00:00:00:00"
invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v2
if-nez v2, :cond_b
new-instance v2, Landroid/os/Message;
invoke-direct {v2}, Landroid/os/Message;-><init>()V
const/16 v3, 0xfa1
iput v3, v2, Landroid/os/Message;->what:I
iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;
new-instance v0, Landroid/os/Bundle;
invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
const-string v3, "stateReason"
invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
invoke-virtual {v2, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0, v2}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
goto/16 :goto_b
:cond_4e2
const-string v3, "android.bluetooth.device.action.PAIRING_REQUEST"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_53a
const-string v0, "handleBtcmReceivedEvent::: ACTION_PAIRING_REQUEST"
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
const-string v0, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
if-eqz v1, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
const-string v2, "00:00:00:00:00:00"
invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)V
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xb
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
const-string v0, "android.bluetooth.device.extra.PAIRING_VARIANT"
const/high16 v2, -0x80000000
invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v0
iput v0, v1, Landroid/os/Message;->arg1:I
const-string v0, "android.bluetooth.device.extra.PAIRING_KEY"
const/high16 v2, -0x80000000
invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v0
iput v0, v1, Landroid/os/Message;->arg2:I
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
goto/16 :goto_b
:cond_53a
const-string v3, "com.broadcom.bt.hfdevice.profile.action.CONNECTION_STATE_CHANGED"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_63f
const-string v0, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
check-cast v0, Landroid/bluetooth/BluetoothDevice;
const-string v1, "android.bluetooth.profile.extra.PREVIOUS_STATE"
invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v1
const-string v3, "android.bluetooth.profile.extra.STATE"
invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v3
const-string v4, "android.bluetooth.device.extra.REASON"
invoke-virtual {p2, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v4
new-instance v5, Ljava/lang/StringBuilder;
invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
const-string v6, "handleBtcmReceivedEvent::: HFP-ACTION_CONNECTION_STATE_CHANGED - "
invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v5
invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v5
const-string v6, ", N: "
invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v5
invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v5
const-string v6, ", P:"
invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v5
invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v5
const-string v6, ", R: "
invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v5
invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v5
invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v5
invoke-static {v5, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v5, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v5, v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;I)I
if-eq v3, v7, :cond_59a
const/4 v5, 0x3
if-ne v3, v5, :cond_5f1
:cond_59a
iget-object v5, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v5, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
:goto_59f
if-eqz v0, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v5
if-eqz v5, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v5
const-string v6, "00:00:00:00:00:00"
invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v5
if-nez v5, :cond_b
invoke-static {}, Lcom/android/bluetooth/a;->i()Z
move-result v5
if-eqz v5, :cond_5d7
iget-object v5, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->H(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)I
move-result v5
if-nez v5, :cond_5d7
iget-object v5, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v5, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v5
if-nez v5, :cond_5d7
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->keep(Landroid/bluetooth/BluetoothDevice;)Z
move-result v5
if-nez v5, :cond_5d7
const-string v5, "device will disconnect so spp also Close - "
invoke-static {v5, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v5, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v6
invoke-virtual {v5, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->av(Ljava/lang/String;)Z
:cond_5d7
invoke-static {}, Lcom/android/bluetooth/a;->p()Z
move-result v5
if-eqz v5, :cond_5f7
iget-object v5, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->z(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v5
if-eqz v5, :cond_5f7
const-string v0, "mbtcmReceiver::: btcm received handsfree connection request in changing user state, ignore it"
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->g(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_b
:cond_5f1
iget-object v5, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v5, v8}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
goto :goto_59f
:cond_5f7
new-instance v2, Landroid/os/Message;
invoke-direct {v2}, Landroid/os/Message;-><init>()V
const/16 v5, 0xbb8
iput v5, v2, Landroid/os/Message;->what:I
iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;
const/16 v5, 0x64
iput v5, v2, Landroid/os/Message;->arg1:I
iput v3, v2, Landroid/os/Message;->arg2:I
iget-object v5, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v5
invoke-virtual {v5, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
new-instance v2, Landroid/os/Message;
invoke-direct {v2}, Landroid/os/Message;-><init>()V
const/16 v5, 0xfa0
iput v5, v2, Landroid/os/Message;->what:I
const/16 v5, 0x64
iput v5, v2, Landroid/os/Message;->arg1:I
iput v3, v2, Landroid/os/Message;->arg2:I
iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;
new-instance v0, Landroid/os/Bundle;
invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
const-string v3, "prevState"
invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
const-string v1, "stateReason"
invoke-virtual {v0, v1, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
invoke-virtual {v2, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0, v2}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
goto/16 :goto_b
:cond_63f
const-string v3, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_728
const-string v0, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
check-cast v0, Landroid/bluetooth/BluetoothDevice;
const-string v1, "android.bluetooth.profile.extra.PREVIOUS_STATE"
invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v1
const-string v3, "android.bluetooth.profile.extra.STATE"
invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v3
const-string v4, "android.bluetooth.device.extra.REASON"
invoke-virtual {p2, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v2
new-instance v4, Ljava/lang/StringBuilder;
invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
const-string v5, "handleBtcmReceivedEvent::: A2DP-ACTION_CONNECTION_STATE_CHANGED - "
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v4
const-string v5, ", N: "
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v4
const-string v5, ", P:"
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v4
const-string v5, ", R: "
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v4
invoke-static {v4, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
if-eqz v0, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v4
if-eqz v4, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v4
const-string v5, "00:00:00:00:00:00"
invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v4
if-nez v4, :cond_b
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v4, v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;I)I
if-eq v3, v7, :cond_6b3
const/4 v4, 0x3
if-ne v3, v4, :cond_722
:cond_6b3
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v4, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
:goto_6b8
invoke-static {}, Lcom/android/bluetooth/a;->i()Z
move-result v4
if-eqz v4, :cond_6dc
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v4}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->I(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)I
move-result v4
if-nez v4, :cond_6dc
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v4, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->N(Landroid/bluetooth/BluetoothDevice;)Z
move-result v4
if-nez v4, :cond_6dc
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->keep(Landroid/bluetooth/BluetoothDevice;)Z
move-result v4
if-nez v4, :cond_6dc
const-string v4, "device will disconnect so spp also Close - "
invoke-static {v4, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v5
invoke-virtual {v4, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->av(Ljava/lang/String;)Z
:cond_6dc
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v4, v0, v3}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->aaMedia(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;I)V
new-instance v4, Landroid/os/Message;
invoke-direct {v4}, Landroid/os/Message;-><init>()V
const/16 v5, 0xbb8
iput v5, v4, Landroid/os/Message;->what:I
iput-object v0, v4, Landroid/os/Message;->obj:Ljava/lang/Object;
const/4 v5, 0x2
iput v5, v4, Landroid/os/Message;->arg1:I
iput v3, v4, Landroid/os/Message;->arg2:I
iget-object v5, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v5
invoke-virtual {v5, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
new-instance v4, Landroid/os/Message;
invoke-direct {v4}, Landroid/os/Message;-><init>()V
const/16 v5, 0xfa0
iput v5, v4, Landroid/os/Message;->what:I
const/4 v5, 0x2
iput v5, v4, Landroid/os/Message;->arg1:I
iput v3, v4, Landroid/os/Message;->arg2:I
iput-object v0, v4, Landroid/os/Message;->obj:Ljava/lang/Object;
new-instance v0, Landroid/os/Bundle;
invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
const-string v3, "prevState"
invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
const-string v1, "stateReason"
invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
invoke-virtual {v4, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0, v4}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
goto/16 :goto_b
:cond_722
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v4, v8}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
goto :goto_6b8
:cond_728
const-string v3, "com.broadcom.bt.avrcp.profile.action.CONNECTION_STATE_CHANGED"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_7ef
const-string v0, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
check-cast v0, Landroid/bluetooth/BluetoothDevice;
const-string v1, "android.bluetooth.profile.extra.PREVIOUS_STATE"
invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v1
const-string v3, "android.bluetooth.profile.extra.STATE"
invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v3
const-string v4, "android.bluetooth.device.extra.REASON"
invoke-virtual {p2, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v2
new-instance v4, Ljava/lang/StringBuilder;
invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
const-string v5, "handleBtcmReceivedEvent::: AVRCP-ACTION_CONNECTION_STATE_CHANGED - "
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v4
const-string v5, ", N: "
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v4
const-string v5, ", P:"
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v4
const-string v5, ", R: "
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v4
invoke-static {v4, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
if-eqz v0, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v4
if-eqz v4, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v4
const-string v5, "00:00:00:00:00:00"
invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v4
if-nez v4, :cond_b
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v4, v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;I)I
if-eq v3, v7, :cond_79c
const/4 v4, 0x3
if-ne v3, v4, :cond_7e9
:cond_79c
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v4, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
:goto_7a1
new-instance v4, Landroid/os/Message;
invoke-direct {v4}, Landroid/os/Message;-><init>()V
const/16 v5, 0xbb8
iput v5, v4, Landroid/os/Message;->what:I
iput-object v0, v4, Landroid/os/Message;->obj:Ljava/lang/Object;
const/16 v5, 0x66
iput v5, v4, Landroid/os/Message;->arg1:I
iput v3, v4, Landroid/os/Message;->arg2:I
iget-object v5, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v5
invoke-virtual {v5, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
new-instance v4, Landroid/os/Message;
invoke-direct {v4}, Landroid/os/Message;-><init>()V
const/16 v5, 0xfa0
iput v5, v4, Landroid/os/Message;->what:I
const/16 v5, 0x66
iput v5, v4, Landroid/os/Message;->arg1:I
iput v3, v4, Landroid/os/Message;->arg2:I
iput-object v0, v4, Landroid/os/Message;->obj:Ljava/lang/Object;
new-instance v0, Landroid/os/Bundle;
invoke-direct {v0}, Landroid/os/Bundle;-><init>()V
const-string v3, "prevState"
invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
const-string v1, "stateReason"
invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
invoke-virtual {v4, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0, v4}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
goto/16 :goto_b
:cond_7e9
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v4, v8}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
goto :goto_7a1
:cond_7ef
const-string v3, "com.broadcom.bt.action.EXTRA_HFP_DEVICE"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_a04
const-string v0, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
check-cast v0, Landroid/bluetooth/BluetoothDevice;
const-string v1, "android.bluetooth.device.extra.UUID"
invoke-virtual {p2, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v1
check-cast v1, Landroid/os/ParcelUuid;
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: MOBIS_HFP_AUTH_INTERNAL - "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
if-eqz v0, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v3
if-eqz v3, :cond_b
if-eqz v1, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v3
const-string v4, "00:00:00:00:00:00"
invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-nez v3, :cond_b
invoke-static {}, Lcom/android/bluetooth/a;->p()Z
move-result v3
if-eqz v3, :cond_848
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->z(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v3
if-eqz v3, :cond_848
const-string v0, "mbtcmReceiver::: Connection Request But btcm is on changing user, so ignore it."
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_b
:cond_848
sget-boolean v3, Lcom/mobis/config/MobisBuildFeature;->USE_BLUETOOTH_COMMERCIAL:Z
if-eqz v3, :cond_85a
const-string v3, "mbtcmReceiver::: USE_BLUETOOTH_COMMERCIAL"
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_85a
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectionCancelingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v3
invoke-virtual {v0, v3}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_88b
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " It is canceling device"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_88b
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v3
if-ne v7, v3, :cond_8b8
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " HFP is already connecting, Not allow at this time"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_8b8
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v3
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v3
if-eqz v3, :cond_907
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v3
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v3
invoke-virtual {v0, v3}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v3
if-nez v3, :cond_907
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " HFP is not allowed by progress for "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v4}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v4
invoke-virtual {v4}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v4
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_907
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dK()Z
move-result v3
if-eqz v3, :cond_934
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " HFP connection is not allowed by CarPlay"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_934
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
if-eqz v3, :cond_96c
sget v3, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v4, 0xc8
if-ge v3, v4, :cond_947
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->g(Landroid/bluetooth/BluetoothDevice;I)Z
:cond_947
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " HFP connection is allowed by Connectivity"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v7, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_96c
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dP()Z
move-result v3
if-eqz v3, :cond_999
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " HFP connection is not allowed in Connectivity Connection Status"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_999
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->Q(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
if-eqz v3, :cond_9df
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dz()Landroid/bluetooth/BluetoothDevice;
move-result-object v3
if-nez v3, :cond_9df
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
if-nez v3, :cond_9ba
const/4 v3, 0x2
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v4}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCountConnectedDevices()I
move-result v4
if-le v3, v4, :cond_9df
:cond_9ba
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " HFP connection is allowed"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v7, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_9df
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " HFP connection is not allowed"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_a04
const-string v3, "com.broadcom.bt.action.EXTRA_A2DP_DEVICE"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_c45
const-string v0, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v0
check-cast v0, Landroid/bluetooth/BluetoothDevice;
const-string v1, "android.bluetooth.device.extra.UUID"
invoke-virtual {p2, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
move-result-object v1
check-cast v1, Landroid/os/ParcelUuid;
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: MOBIS_A2DP_AUTH_INTERNAL - "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
if-eqz v0, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v3
if-eqz v3, :cond_b
if-eqz v1, :cond_b
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v3
const-string v4, "00:00:00:00:00:00"
invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-nez v3, :cond_b
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectionCancelingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v3
invoke-virtual {v0, v3}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_a79
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " It is canceling device"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_a79
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->L(Landroid/bluetooth/BluetoothDevice;)I
move-result v3
if-ne v7, v3, :cond_aa6
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " A2DP/AVRCP is already connecting, Not allow at this time"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_aa6
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v3
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v3
if-eqz v3, :cond_af5
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v3
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v3
invoke-virtual {v0, v3}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v3
if-nez v3, :cond_af5
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " A2DP/AVRCP is not allowed by progress for "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v4}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v4
invoke-virtual {v4}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v4
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_af5
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
if-nez v3, :cond_b09
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v4
invoke-virtual {v3, v4}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ar(Ljava/lang/String;)Z
move-result v3
if-eqz v3, :cond_b2e
:cond_b09
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " A2DP/AVRCP connection is not allowed by Phone Projection"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_b2e
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ab(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
if-eqz v3, :cond_b5b
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " A2DP/AVRCP connection is not allowed by iPod"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_b5b
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->R(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
if-eqz v3, :cond_c20
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
if-eqz v3, :cond_b90
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " A2DP/AVRCP connection is allowed by already connected"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v7, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_b90
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dK()Z
move-result v3
if-eqz v3, :cond_bc5
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCountConnectedDevices()I
move-result v3
if-eqz v3, :cond_bc5
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " A2DP/AVRCP connection is not allowed by CarPlay"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_bc5
const/4 v3, 0x2
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v4}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCountConnectedDevices()I
move-result v4
if-gt v3, v4, :cond_bfb
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
if-nez v3, :cond_bfb
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " A2DP/AVRCP connection is not allowed, there is no slot"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_bfb
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " A2DP/AVRCP connection is allowed"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v7, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_c20
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "mbtcmReceiver::: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, " A2DP/AVRCP connection is not allowed by not set"
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-static {v3, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3, v0, v1, v2, v2}, Landroid/bluetooth/BluetoothAdapter;->authorizeService(Landroid/bluetooth/BluetoothDevice;Landroid/os/ParcelUuid;ZZ)Z
goto/16 :goto_b
:cond_c45
const-string v3, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_FACTORY_RESET_REQUEST"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_c76
const-string v0, "mbtcmReceiver::: ACTION_BTCM_FACTORY_RESET_REQUEST"
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->p(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x960
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x960
const-wide/16 v2, 0x0
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_b
:cond_c76
const-string v3, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_FACTORY_RESET_CONNECTION_CLEARED"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_c85
const-string v0, "mbtcmReceiver::: ACTION_BTCM_FACTORY_RESET_CONNECTION_CLEARED"
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_b
:cond_c85
const-string v3, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_FACTORY_RESET_FINISHED"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_cb8
const-string v0, "mbtcmReceiver::: ACTION_BTCM_FACTORY_RESET_FINISHED"
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->p(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetConnectableMode()Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dM()Z
move-result v0
if-eqz v0, :cond_b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8a2
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_b
:cond_cb8
const-string v3, "com.android.bluetooth_data_backup"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_cd1
const-string v0, "mbtcmReceiver::: USB Update is started ==> Set Not Ready status && Disable BT Stack"
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->V(Z)Z
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->disable()Z
goto/16 :goto_b
:cond_cd1
const-string v3, "com.android.settings_data_restore"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_ce6
const-string v0, "mbtcmReceiver::: restore is started ==> check File is exist and copy it"
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/android/bluetooth/a;->p()Z
move-result v0
if-eqz v0, :cond_b
goto/16 :goto_b
:cond_ce6
const-string v3, "com.hkmc.intent.action.VALET_ON"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_d1f
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eb()Z
move-result v3
if-eqz v3, :cond_d1f
const-string v0, "mbtcmReceiver::: ACTION_VALET_ON"
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->q(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xaf0
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xaf0
const-wide/16 v2, 0x0
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_b
:cond_d1f
const-string v3, "com.hkmc.intent.action.VALET_OFF"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_d58
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eb()Z
move-result v3
if-eqz v3, :cond_d58
const-string v0, "mbtcmReceiver::: ACTION_VALET_OFF"
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v8}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->C(Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->q(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xaf0
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
const-wide/16 v2, 0x3e8
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_b
:cond_d58
const-string v3, "com.mobis.intent.action.STOP_AUTOCONNECTION"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_d87
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmIsAutoConnection()Z
move-result v0
if-eqz v0, :cond_d6d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
:cond_d6d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb89
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb89
const-wide/16 v2, 0x0
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_b
:cond_d87
const-string v3, "com.mobis.intent.action.USER_SWITCH_CHECK"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_deb
const-string v0, "userNum"
invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v0
if-ne v0, v1, :cond_d98
move v0, v2
:cond_d98
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "USER_SWITCH_CHECK ... User Number=  "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v1
const-string v2, " mCurrentUserID = "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->et()I
move-result v2
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-static {v1, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
if-gez v0, :cond_dd6
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "USER_SWITCH_CHECK user number is  invaild User Number=  "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_b
:cond_dd6
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->et()I
move-result v1
if-eq v1, v0, :cond_b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->t(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v8, v8, v7, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetUserProfileDevice(Ljava/lang/String;Ljava/lang/String;ZZ)V
goto/16 :goto_b
:cond_deb
const-string v3, "com.android.settings.ACTION_SYSTEM_DEFAULT"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_f03
new-instance v0, Lcom/hkmc/userprofile/UserProfileManager;
invoke-direct {v0, p1}, Lcom/hkmc/userprofile/UserProfileManager;-><init>(Landroid/content/Context;)V
if-eqz v0, :cond_1090
invoke-virtual {v0}, Lcom/hkmc/userprofile/UserProfileManager;->getUserType()I
move-result v0
:goto_dfe
const-string v3, "user_type"
invoke-virtual {p2, v3}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
move-result v3
if-eqz v3, :cond_108d
const-string v3, "user_type"
invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v3
:goto_e0c
if-gez v3, :cond_e30
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "Reset System info... invaild User Number=  "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v1
const-string v2, " currentUser = "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_b
:cond_e30
new-instance v4, Ljava/lang/StringBuilder;
invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
const-string v5, "Reset System info... User Number=  "
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v4
const-string v5, " currentUser = "
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v4
invoke-static {v4, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
if-eq v0, v3, :cond_e94
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I
move-result v0
if-ne v6, v0, :cond_e88
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
if-eqz v0, :cond_e74
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0x3e6
invoke-virtual {v0, v2, v8}, Lcom/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V
:cond_e74
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->s(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
if-nez v3, :cond_108a
move v0, v1
:goto_e7c
invoke-static {v0}, Lcom/android/bluetooth/a;->d(I)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v1
invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothAdapter;->setUserNumber(I)Z
goto/16 :goto_b
:cond_e88
const-string v0, "Reset System info... BluetoothAdapter.STATE_OFF "
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->s(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
goto/16 :goto_b
:cond_e94
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getUserNumber()I
move-result v0
if-ne v0, v1, :cond_e9f
move v0, v2
:cond_e9f
new-instance v4, Ljava/lang/StringBuilder;
invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V
const-string v5, "Reset System info... User Number=  "
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v4
const-string v5, " stackUserType = "
invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v4
invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v4
invoke-static {v4, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
if-eq v0, v3, :cond_efc
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I
move-result v0
if-ne v6, v0, :cond_ef6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
if-eqz v0, :cond_ee3
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0x3e6
invoke-virtual {v0, v2, v8}, Lcom/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V
:cond_ee3
if-nez v3, :cond_1087
:goto_ee5
invoke-static {v1}, Lcom/android/bluetooth/a;->d(I)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->setUserNumber(I)Z
:goto_eef
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->s(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
goto/16 :goto_b
:cond_ef6
const-string v0, "Reset System info... BluetoothAdapter.STATE_OFF "
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto :goto_eef
:cond_efc
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->s(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
goto/16 :goto_b
:cond_f03
const-string v3, "com.android.settings.ACTION_SYSTEM_DEFAULT_CUR_USER"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_fa6
new-instance v0, Lcom/hkmc/userprofile/UserProfileManager;
invoke-direct {v0, p1}, Lcom/hkmc/userprofile/UserProfileManager;-><init>(Landroid/content/Context;)V
if-eqz v0, :cond_1084
invoke-virtual {v0}, Lcom/hkmc/userprofile/UserProfileManager;->getUserType()I
move-result v0
:goto_f16
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
if-eqz v3, :cond_b
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v3
invoke-virtual {v3}, Landroid/bluetooth/BluetoothAdapter;->getUserNumber()I
move-result v3
if-ne v3, v1, :cond_1081
:goto_f26
if-nez v0, :cond_b
if-eq v2, v0, :cond_f83
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "ACTION_SYSTEM_DEFAULT_CUR_USER... User Number=  "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v0
const-string v3, " stackUserType = "
invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I
move-result v0
if-ne v6, v0, :cond_f7d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
if-eqz v0, :cond_f6c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0x3e6
invoke-virtual {v0, v2, v8}, Lcom/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V
:cond_f6c
invoke-static {v1}, Lcom/android/bluetooth/a;->d(I)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->setUserNumber(I)Z
:goto_f76
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->s(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
goto/16 :goto_b
:cond_f7d
const-string v0, "ACTION_SYSTEM_DEFAULT_CUR_USER ... BluetoothAdapter.STATE_OFF "
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto :goto_f76
:cond_f83
const-string v0, "ACTION_SYSTEM_DEFAULT_CUR_USER... same case "
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I
move-result v0
if-ne v6, v0, :cond_f9a
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->z(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_b
:cond_f9a
const-string v0, "ACTION_SYSTEM_DEFAULT_CUR_USER = 0 ... BluetoothAdapter.STATE_OFF "
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v7}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->s(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
goto/16 :goto_b
:cond_fa6
const-string v3, "com.android.settings.ACTION_SYSTEM_DEFAULT_ALL_USER"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-nez v3, :cond_b
const-string v3, "com.mobis.intent.action.USER_PROFILE_DEVLIST_UPDATE"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v3
if-eqz v3, :cond_fd9
const-string v0, "UserBtDeviceInfo"
invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;
move-result-object v0
if-eqz v0, :cond_fd2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/util/List;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
const-wide/16 v2, 0x1f4
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_b
:cond_fd2
const-string v0, "userBtDeviceInfomation is null, ignore!!"
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_b
:cond_fd9
const-string v3, "android.bluetooth.adapter.action.ACTION_USER_NUMBER_CHANGED"
invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dM()Z
move-result v0
if-eqz v0, :cond_ff6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v3, 0x8a2
const-wide/16 v4, 0x7d0
invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
:cond_ff6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
const-string v0, "android.bluetooth.adapter.extra.USER_NUMBER"
invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
move-result v2
new-instance v0, Lcom/hkmc/userprofile/UserProfileManager;
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;
move-result-object v3
invoke-direct {v0, v3}, Lcom/hkmc/userprofile/UserProfileManager;-><init>(Landroid/content/Context;)V
if-eqz v0, :cond_b
invoke-virtual {v0}, Lcom/hkmc/userprofile/UserProfileManager;->getUserType()I
move-result v0
if-gez v0, :cond_102c
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "user number is  invaild User Number=  "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_b
:cond_102c
if-nez v0, :cond_107f
:goto_102e
new-instance v0, Ljava/lang/StringBuilder;
invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "stack user number :: "
invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
new-instance v0, Ljava/lang/StringBuilder;
invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "user profile number :: "
invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
if-eq v2, v1, :cond_b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/h;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->J(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_106b
const-string v0, "Stack\'s user number is different with user number of Userprofile, so change user again afer remove device."
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_b
:cond_106b
const-string v0, "Stack\'s user number is different with user number of Userprofile, so change user again."
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
if-eqz v0, :cond_b
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->setUserNumber(I)Z
goto/16 :goto_b
:cond_107f
move v1, v0
goto :goto_102e
:cond_1081
move v2, v3
goto/16 :goto_f26
:cond_1084
move v0, v2
goto/16 :goto_f16
:cond_1087
move v1, v3
goto/16 :goto_ee5
:cond_108a
move v0, v3
goto/16 :goto_e7c
:cond_108d
move v3, v2
goto/16 :goto_e0c
:cond_1090
move v0, v2
goto/16 :goto_dfe
nop
:pswitch_data_1094
.packed-switch 0xa
:pswitch_383
:pswitch_46c
:pswitch_3be
.end packed-switch
.end method

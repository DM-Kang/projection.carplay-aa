# Lcom/broadcom/bt/service/btcmservice/t;->handleMessage(Landroid/os/Message;)V (from ecohmcse_usa_v013_241127)
.method public handleMessage(Landroid/os/Message;)V
.registers 10
const/16 v7, 0x8a2
const/4 v0, 0x0
const/4 v6, 0x0
const/4 v5, 0x1
const-wide/16 v3, 0x1f4
if-nez p1, :cond_a
:cond_9
:goto_9
return-void
:cond_a
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "handleMessage: "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget v2, p1, Landroid/os/Message;->what:I
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v1
const-string v2, ", "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget v1, p1, Landroid/os/Message;->what:I
sparse-switch v1, :sswitch_data_16ba
goto :goto_9
:sswitch_3a
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->f(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
goto :goto_9
:sswitch_40
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dF()Z
move-result v1
if-nez v1, :cond_a4
const/16 v0, 0xc
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getState()I
move-result v1
if-ne v0, v1, :cond_95
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->g(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
invoke-static {}, Lcom/android/bluetooth/a;->p()Z
move-result v0
if-eqz v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dX()Z
move-result v0
if-eqz v0, :cond_9
new-instance v0, Ljava/lang/StringBuilder;
invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
const-string v1, " UserProfileChange request flag clear"
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dX()Z
move-result v1
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:cond_95
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xc8
const-wide/16 v2, 0xbb8
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_a4
const/16 v1, 0xc
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v2
invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->getState()I
move-result v2
if-ne v1, v2, :cond_13c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_c5
const-string v0, " removeDeviceAll Current User is diffrent so, need change user"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_9
:cond_c5
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dG()Z
move-result v1
if-ne v1, v5, :cond_da
const-string v0, " Already Bluetooth Adapter State On"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_9
:cond_da
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
if-eqz v1, :cond_f7
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0x3e6
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/d;->sendMessage(ILjava/lang/Object;)V
:cond_f7
invoke-static {v6}, Lcom/android/bluetooth/a;->d(I)V
invoke-static {v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->U(Z)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->y(Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v5, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-nez v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dK()Z
move-result v0
if-nez v0, :cond_126
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v0
if-nez v0, :cond_126
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/E;
move-result-object v0
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/E;->dh()Z
move-result v0
if-nez v0, :cond_12d
:cond_126
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_12d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
if-nez v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetConnectableMode()Z
goto/16 :goto_9
:cond_13c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->c(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xc8
const-wide/16 v2, 0xbb8
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:sswitch_150
new-instance v0, Lcom/hkmc/userprofile/UserProfileManager;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-direct {v0, v1}, Lcom/hkmc/userprofile/UserProfileManager;-><init>(Landroid/content/Context;)V
if-eqz v0, :cond_9
invoke-virtual {v0}, Lcom/hkmc/userprofile/UserProfileManager;->getUserType()I
move-result v0
if-gez v0, :cond_181
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "onUserType changed but invalid "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_9
:cond_181
if-nez v0, :cond_185
const/16 v0, 0x80
:cond_185
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "onUserType changed so user switch Try "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
const/16 v1, 0xc
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v2
invoke-virtual {v2}, Landroid/bluetooth/BluetoothAdapter;->getState()I
move-result v2
if-ne v1, v2, :cond_1df
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v1
invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothAdapter;->setUserNumber(I)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->l(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_9
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "bondedList renewing "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->y(Z)V
goto/16 :goto_9
:cond_1df
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "onUserType chip is turned off try check again"
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x12c
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x12c
const-wide/16 v2, 0x64
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:sswitch_215
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->disable()Z
goto/16 :goto_9
:sswitch_21e
const-string v0, "handle Message Check : BTCM_CONNECTION_HANDLE_BY_DEFAULT_RESET"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
packed-switch v0, :pswitch_data_1728
goto/16 :goto_9
:pswitch_239
invoke-static {}, Lcom/android/bluetooth/a;->p()Z
move-result v0
if-eqz v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x190
const-wide/16 v2, 0x514
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_24e
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb54
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_260
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_29a
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-nez v0, :cond_29a
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_28d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_28d
:goto_28d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb54
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_29a
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_28d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-nez v0, :cond_28d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_28d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto :goto_28d
:pswitch_2c8
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb54
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:sswitch_2d5
const/16 v0, 0xa
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getState()I
move-result v1
if-ne v0, v1, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e7
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e7
const-wide/16 v2, 0x3a98
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->enable()Z
goto/16 :goto_9
:sswitch_302
const/16 v0, 0xc
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getState()I
move-result v1
if-eq v0, v1, :cond_352
new-instance v0, Ljava/lang/StringBuilder;
invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
const-string v1, "A140401*"
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-static {}, Lcom/android/bluetooth/vcrm/a;->getUTCTime()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
const-string v1, "*"
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
const-string v1, "BT_MODULE_ERROR"
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "[iDTC]"
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
invoke-static {v0}, Lcom/android/bluetooth/a;->m(Ljava/lang/String;)V
goto/16 :goto_9
:cond_352
const-string v0, "Bluetooth chip is turned on, passed"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_9
:sswitch_35f
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x3e8
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x44c
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eb()Z
move-result v1
if-eqz v1, :cond_38c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_38c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_38c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/E;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/E;->dh()Z
move-result v1
if-eqz v1, :cond_3cd
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetPairedDevicesCount()I
move-result v1
if-lt v1, v5, :cond_3af
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v1
if-nez v1, :cond_3af
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v6, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
goto/16 :goto_9
:cond_3af
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v0
if-eqz v0, :cond_3be
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_3be
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
if-nez v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetConnectableMode()Z
goto/16 :goto_9
:cond_3cd
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:sswitch_3d4
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x3e8
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x44c
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eb()Z
move-result v1
if-eqz v1, :cond_401
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_401
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_401
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/E;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/E;->dh()Z
move-result v1
if-eqz v1, :cond_457
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetPairedDevicesCount()I
move-result v1
if-ge v1, v5, :cond_41d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetUserProfileDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_42c
:cond_41d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v1
if-nez v1, :cond_42c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v5, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
goto/16 :goto_9
:cond_42c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v0
if-eqz v0, :cond_449
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
:cond_439
:goto_439
const-string v0, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_AUTO_CONNECTION_NOT_STARTED"
new-instance v1, Landroid/content/Intent;
invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:cond_449
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
if-nez v0, :cond_439
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetConnectableMode()Z
goto :goto_439
:cond_457
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:sswitch_45e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x7d0
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/E;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/E;->dh()Z
move-result v1
if-nez v1, :cond_9
sget v1, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v2, 0xc8
if-lt v1, v2, :cond_485
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->n(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->C(Landroid/bluetooth/BluetoothDevice;)V
:cond_485
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_494
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dR()Z
goto/16 :goto_9
:cond_494
const/4 v0, 0x2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
if-ne v0, v1, :cond_4b6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_4b6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->dropProjection(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_4b6
const/4 v0, 0x2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
if-ne v0, v1, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->dropProjection(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:sswitch_4d8
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x834
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eb()Z
move-result v1
if-eqz v1, :cond_4fa
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_4fa
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_4fa
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/E;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/E;->dh()Z
move-result v1
if-eqz v1, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v1
if-nez v1, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->o(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-nez v1, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dK()Z
move-result v1
if-eqz v1, :cond_777
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->er()Landroid/phoneprojection/PPManager;
move-result-object v1
if-eqz v1, :cond_556
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->er()Landroid/phoneprojection/PPManager;
move-result-object v2
invoke-virtual {v2}, Landroid/phoneprojection/PPManager;->getCPConnectedBTAddress()Ljava/lang/String;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
:goto_531
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_1736
goto/16 :goto_9
:pswitch_53c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->p(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_728
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->e(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e8
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_556
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
goto :goto_531
:pswitch_55c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-nez v0, :cond_582
const-string v0, "carplay connected and other device conneting but connecting device is null so check again"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x834
const-wide/16 v2, 0x3e8
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_582
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->cpSpp(Ljava/lang/String;)Z
move-result v1
if-eqz v1, :cond_nemcancel
const/16 v0, 0x834
const-wide/16 v2, 0x3e8
invoke-virtual {p0, v0, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_nemcancel
if-eqz v0, :cond_590
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ar(Ljava/lang/String;)Z
move-result v1
if-nez v1, :cond_5a8
:cond_590
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dJ()Ljava/lang/String;
move-result-object v1
if-nez v1, :cond_5a8
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-nez v1, :cond_5a8
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-eqz v1, :cond_9
:cond_5a8
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->e(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ar(Ljava/lang/String;)Z
move-result v1
if-nez v1, :cond_5f9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->T(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_5f9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dJ()Ljava/lang/String;
move-result-object v1
if-nez v1, :cond_5f9
const/4 v1, 0x2
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCountConnectedDevices()I
move-result v2
if-le v1, v2, :cond_5f9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-eqz v1, :cond_5f3
const-string v1, "carplay connected and other device hfp conneting and a2dp connected so only hfp cancel"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelHfConnection()Z
:goto_5ea
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "CANCELED_DEVICE_BY_CARPLAY"
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
goto/16 :goto_9
:cond_5f3
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
goto :goto_5ea
:cond_5f9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
goto :goto_5ea
:pswitch_5ff
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dJ()Ljava/lang/String;
move-result-object v1
if-eqz v1, :cond_61d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->dropForCp(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Z
move-result v0
if-nez v0, :cond_nemkept
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_nemkept
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "DISCONNECTED_DEVICE_BY_CARPLAY"
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
goto/16 :goto_9
:cond_61d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_66a
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->awaiting(Ljava/lang/String;)Z
move-result v0
if-eqz v0, :cond_nemgo
const/16 v0, 0x834
const-wide/16 v2, 0x3e8
invoke-virtual {p0, v0, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_nemgo
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->aaAddr(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v0
if-eqz v0, :cond_nemstock
const/16 v0, 0x834
const-wide/16 v2, 0x3e8
invoke-virtual {p0, v0, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_nemstock
const/4 v0, 0x2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCountConnectedDevices()I
move-result v1
if-ne v0, v1, :cond_64c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CARPLAY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
goto/16 :goto_9
:cond_64c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyHfpDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CARPLAY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
goto/16 :goto_9
:cond_66a
const/4 v1, 0x2
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCountConnectedDevices()I
move-result v2
if-ne v1, v2, :cond_6ab
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->es()Landroid/bluetooth/BluetoothA2dp;
move-result-object v1
if-eqz v1, :cond_681
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->es()Landroid/bluetooth/BluetoothA2dp;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothA2dp;->getCurrentStreamingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
:cond_681
if-eqz v0, :cond_70b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-eqz v1, :cond_6ba
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CARPLAY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
:cond_6ab
:goto_6ab
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->p(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->e(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
goto/16 :goto_9
:cond_6ba
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_6e3
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CARPLAY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
goto :goto_6ab
:cond_6e3
const-string v0, "BTCM_CONNECTION_HANDLE_BY_CARPLAY: Streaming Play device not null but it is not matched connected device?"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CARPLAY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
goto :goto_6ab
:cond_70b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CARPLAY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
goto :goto_6ab
:cond_728
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
if-eqz v0, :cond_74e
const/16 v0, 0x17
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getScanMode()I
move-result v1
if-ne v0, v1, :cond_747
const-string v0, "BTCM_CONNECTION_HANDLE_BY_CARPLAY: BluetoothAdapter.SCAN_MODE_CONNECTABLE_DISCOVERABLE do not set connectable mode"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_9
:cond_747
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetConnectableMode()Z
goto/16 :goto_9
:cond_74e
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetConnectableMode()Z
goto/16 :goto_9
:pswitch_755
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->p(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_9
const-string v0, "Carplay is connected from the H/U and the device being automatically connected is being canceled After completing the cancellation"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x834
const-wide/16 v2, 0x3e8
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_777
const/4 v1, 0x3
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v2
if-eq v1, v2, :cond_789
const/4 v1, 0x4
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v2
if-ne v1, v2, :cond_798
:cond_789
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x834
const-wide/16 v2, 0x3e8
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_798
sget v1, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v2, 0xc8
if-lt v1, v2, :cond_825
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
if-ne v5, v1, :cond_7cb
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "CANCELED_DEVICE_BY_CARPLAY"
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x834
const-wide/16 v2, 0x3e8
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_7cb
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->q(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ay(Ljava/lang/String;)Z
move-result v1
if-eqz v1, :cond_818
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->q(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
const-string v2, "com.hkmc.software.connectivity.carplay_wireless"
invoke-static {v2}, Lcom/hkmc/Feature;->hasFeature(Ljava/lang/String;)Z
move-result v2
if-eqz v2, :cond_811
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dK()Z
move-result v2
if-nez v2, :cond_811
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dL()I
move-result v2
if-ne v2, v5, :cond_811
const-string v1, "Do not start auto-connection in case of wireless-CP"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
:goto_80a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
goto/16 :goto_9
:cond_811
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2, v1}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->cpEnded(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
if-nez v3, :goto_80a
const/4 v3, 0x2
invoke-virtual {v2, v3, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
goto :goto_80a
:cond_818
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const/4 v2, 0x2
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
goto/16 :goto_9
:cond_825
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v6, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
goto/16 :goto_9
:sswitch_831
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
invoke-virtual {v1, v7}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eb()Z
move-result v1
if-eqz v1, :cond_851
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_851
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_851
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dM()Z
move-result v1
if-eqz v1, :cond_bd2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/E;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/E;->dh()Z
move-result v1
if-nez v1, :cond_872
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const-wide/16 v1, 0x7d0
invoke-virtual {v0, v7, v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_872
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_1744
goto/16 :goto_9
:pswitch_87d
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_CONNECTIVITY_POSSIBLE"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
if-eqz v0, :cond_8a1
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->hasMessages(I)Z
move-result v0
if-nez v0, :cond_8a9
:cond_8a1
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmIsAutoConnection()Z
move-result v0
if-eqz v0, :cond_9
:cond_8a9
new-instance v0, Ljava/lang/StringBuilder;
invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
const-string v1, "BTCM_CONNECTION_HANDLE_ATTACH_CONNECTIVITY STATE_BTCM_DISCONNECTED:  "
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmIsAutoConnection()Z
move-result v1
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const-wide/16 v1, 0x7d0
invoke-virtual {v0, v7, v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_8d8
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_903
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-eqz v1, :cond_903
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_903
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_917
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_92b
:cond_917
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_983
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-eqz v1, :cond_983
:cond_92b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->N(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_967
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_957
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->f(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "CANCELED_DEVICE_BY_CONNECTIVITY"
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_957
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_CONNECTIVITY_POSSIBLE"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:cond_967
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->f(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "CANCELED_DEVICE_BY_CONNECTIVITY"
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_983
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->f(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "CANCELED_DEVICE_BY_CONNECTIVITY"
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_99f
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_b3f
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_b3f
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->N(Landroid/bluetooth/BluetoothDevice;)Z
move-result v2
if-eqz v2, :cond_9f8
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-eqz v0, :cond_9e8
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyA2dpDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "DISCONNECTED_DEVICE_BY_CONNECTIVITY"
invoke-virtual {v0, v2, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_9e8
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_CONNECTIVITY_POSSIBLE"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:cond_9f8
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
if-eqz v2, :cond_a56
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-eqz v0, :cond_a2f
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyHfpDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CONNECTIVITY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_a2f
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CONNECTIVITY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_a56
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v2
if-eqz v2, :cond_a7b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "DISCONNECTED_DEVICE_BY_CONNECTIVITY"
invoke-virtual {v0, v2, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_a7b
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->es()Landroid/bluetooth/BluetoothA2dp;
move-result-object v1
if-eqz v1, :cond_a89
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->es()Landroid/bluetooth/BluetoothA2dp;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothA2dp;->getCurrentStreamingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
:cond_a89
if-eqz v0, :cond_b18
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-eqz v1, :cond_abe
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CONNECTIVITY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_abe
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_af1
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CONNECTIVITY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_af1
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CONNECTIVITY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_b18
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CONNECTIVITY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_b3f
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->N(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_b88
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_b78
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyA2dpDisconnect(Ljava/lang/String;)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "DISCONNECTED_DEVICE_BY_CONNECTIVITY"
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_b78
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_CONNECTIVITY_POSSIBLE"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:cond_b88
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_bb7
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyHfpDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v1, "DISCONNECTED_DEVICE_BY_CONNECTIVITY"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_bb7
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_CONNECTIVITY_POSSIBLE"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:pswitch_bc7
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_bd2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_1752
:pswitch_bdb
goto/16 :goto_9
:pswitch_bdd
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v6, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
goto/16 :goto_9
:sswitch_be4
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x8ac
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eb()Z
move-result v1
if-eqz v1, :cond_c06
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_c06
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_c06
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/E;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/E;->dh()Z
move-result v1
if-eqz v1, :cond_c71
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetPairedDevicesCount()I
move-result v1
if-lt v1, v5, :cond_c71
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v1
if-nez v1, :cond_c71
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->o(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-nez v1, :cond_c71
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_175c
goto/16 :goto_9
:pswitch_c35
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const/4 v3, 0x3
invoke-virtual {v2, v3, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
goto/16 :goto_9
:pswitch_c4e
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "CANCELED_DEVICE_BY_CONNECTIVITY"
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
:pswitch_c64
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8ac
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_c71
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
goto/16 :goto_9
:sswitch_c78
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x8b6
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_176a
goto/16 :goto_9
:pswitch_c8e
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "BTCM_CONNECTION_HANDLE_AFTER_CONNECTIVITY: "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->s(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v2
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->s(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->f(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v6, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
goto/16 :goto_9
:pswitch_cc4
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8b6
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_cd1
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v2
if-eqz v2, :cond_d04
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyA2dpDisconnect(Ljava/lang/String;)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "DISCONNECTED_DEVICE_BY_CONNECTIVITY"
invoke-virtual {v0, v2, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8b6
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_d04
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "BTCM_CONNECTION_HANDLE_AFTER_CONNECTIVITY: "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->s(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v2
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->s(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->f(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v6, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
goto/16 :goto_9
:sswitch_d3a
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8fc
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_d54
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
goto/16 :goto_9
:cond_d54
const/4 v0, 0x2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
if-ne v0, v1, :cond_d76
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_d76
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_d76
const/4 v0, 0x2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
if-ne v0, v1, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:sswitch_d98
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x960
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
packed-switch v0, :pswitch_data_1778
const-string v0, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_FACTORY_RESET_CONNECTION_CLEARED"
new-instance v1, Landroid/content/Intent;
invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:pswitch_dbc
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dR()Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x960
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_dd0
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_df6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_de7
:goto_de7
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x960
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_df6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_de7
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto :goto_de7
:pswitch_e0e
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x960
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:sswitch_e1d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0xa8c
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x9c4
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->t(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_1784
goto/16 :goto_9
:pswitch_e46
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e8
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
invoke-static {}, Lcom/android/bluetooth/a;->p()Z
move-result v0
if-nez v0, :cond_e76
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
const-wide/16 v2, 0x64
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_e76
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x12c
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_HFP_ICON_INFO"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.extra.BTCM_PROFILE_ICON_STATE"
invoke-virtual {v0, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_A2DP_ICON_INFO"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.extra.BTCM_PROFILE_ICON_STATE"
invoke-virtual {v0, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->l(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-nez v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->g(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:pswitch_eb6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
move-result v0
if-nez v0, :cond_9
const-string v0, "cancel fail ,so check after 500 ms "
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xa8c
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_edb
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmIsBusy()Z
move-result v1
if-eqz v1, :cond_f00
const-string v0, "current is connected but btcm is busy,so check after 500 ms "
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xa8c
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_f00
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_f34
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_f34
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_f34
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_f68
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_f68
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_f68
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_f7e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_f94
:cond_f7e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_9
:cond_f94
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_fb4
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
:cond_fa7
:goto_fa7
if-eqz v0, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_fb4
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_fa7
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
goto :goto_fa7
:pswitch_fc3
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
const-string v0, "It will soon change to a disconnected state or connected state"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xa8c
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:sswitch_fe0
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x9c4
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetUserProfileDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_11dd
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_1792
goto/16 :goto_9
:pswitch_ffe
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e8
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_1026
sget v1, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v2, 0xc8
if-lt v1, v2, :cond_1080
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-eqz v1, :cond_103f
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:cond_103f
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_1063
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_1063
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
goto/16 :goto_9
:cond_1063
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v0
if-nez v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
goto/16 :goto_9
:cond_1080
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v0
if-nez v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
goto/16 :goto_9
:pswitch_10b0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_1148
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_1148
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_10f4
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-nez v0, :cond_10f4
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_10f4
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_1120
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-nez v0, :cond_1120
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_1120
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e8
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_1148
sget v1, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v2, 0xc8
if-lt v1, v2, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_1182
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_1163
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:cond_1163
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-eqz v0, :cond_1172
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:cond_1172
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyHfpDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_1182
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->u(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-nez v1, :cond_119f
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyHfpConnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_119f
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->v(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_11cf
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e8
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_11cf
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:pswitch_11d6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:cond_11dd
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:sswitch_11e4
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_17a0
goto/16 :goto_9
:pswitch_11ef
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e8
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->w(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
goto/16 :goto_9
:pswitch_121c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_122e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_1268
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_1268
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_125b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_125b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_1268
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_12a2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_12a2
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_1295
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_1295
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_12a2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_12b8
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_12ce
:cond_12b8
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_9
:cond_12ce
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_12f4
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
:cond_12dc
:goto_12dc
if-eqz v0, :cond_12e7
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_12e7
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_12f4
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_12dc
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
goto :goto_12dc
:pswitch_1303
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:sswitch_1310
const-string v0, "Timeout is occured while updating device list, clear flag"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:sswitch_1322
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Ljava/lang/String;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0xa28
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
if-eqz v0, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->x(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/hfdevice/BluetoothHfDevice;
move-result-object v1
if-eqz v1, :cond_136a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->x(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/hfdevice/BluetoothHfDevice;
move-result-object v1
const/16 v2, 0xa
invoke-virtual {v1, v2}, Lcom/broadcom/bt/hfdevice/BluetoothHfDevice;->getMobisBTStatus(I)I
move-result v1
if-eqz v1, :cond_136a
const-string v1, "BTCM_ACTION_AFTER_REMOVE_HIDDENDEVICE: Calling...."
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xa28
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendMessageDelayed(Landroid/os/Message;J)Z
goto/16 :goto_9
:cond_136a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_17ae
goto/16 :goto_9
:pswitch_1375
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_1382
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmRemoveDevice(Landroid/bluetooth/BluetoothDevice;)Z
:cond_1382
sget v0, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v1, 0xc8
if-lt v0, v1, :cond_1429
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8ac
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8ac
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_13a0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_13c9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xa28
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendMessageDelayed(Landroid/os/Message;J)Z
goto/16 :goto_9
:cond_13c9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_13d6
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmRemoveDevice(Landroid/bluetooth/BluetoothDevice;)Z
:cond_13d6
sget v0, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v1, 0xc8
if-lt v0, v1, :cond_13f4
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8ac
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8ac
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_13f4
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8ac
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8ac
const-wide/16 v2, 0x1388
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_140e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xa28
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendMessageDelayed(Landroid/os/Message;J)Z
goto/16 :goto_9
:cond_1429
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8ac
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8ac
const-wide/16 v2, 0x1388
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_1443
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xa28
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendMessageDelayed(Landroid/os/Message;J)Z
goto/16 :goto_9
:sswitch_1459
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xaf0
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
packed-switch v0, :pswitch_data_17bc
goto/16 :goto_9
:pswitch_146f
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dR()Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xaf0
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_1483
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_14a9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_149a
:goto_149a
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xaf0
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_14a9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_149a
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto :goto_149a
:pswitch_14c1
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xaf0
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:sswitch_14d0
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
iget v1, p1, Landroid/os/Message;->arg1:I
iget v2, p1, Landroid/os/Message;->arg2:I
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "BTCM_PROFILE_EVENT_NOTIFICATION: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, ", "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, ", "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v4}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v4
invoke-static {v3, v4}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Landroid/bluetooth/BluetoothDevice;II)V
sparse-switch v1, :sswitch_data_17c8
goto/16 :goto_9
:sswitch_1512
new-instance v1, Landroid/content/Intent;
const-string v3, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_A2DP_STATE_CHANGED"
invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v3, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
const-string v3, "com.broadcom.bt.hfdevice.hfbtcm.extra.BTCM_A2DP_STATE"
invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v4, "android.permission.BLUETOOTH"
invoke-virtual {v3, v1, v4}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->T(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_15ac
const/4 v1, 0x2
if-ne v1, v2, :cond_15ac
const-string v0, "BTCM_PROFILE_EVENT_NOTIFICATION::: A2DP ICON - ON"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_A2DP_ICON_INFO"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.extra.BTCM_PROFILE_ICON_STATE"
invoke-virtual {v0, v1, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendStickyBroadcast(Landroid/content/Intent;)V
goto/16 :goto_9
:sswitch_1553
new-instance v1, Landroid/content/Intent;
const-string v3, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_HFP_STATE_CHANGED"
invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v3, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
const-string v0, "com.broadcom.bt.hfdevice.hfbtcm.extra.BTCM_HFP_STATE"
invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v3, "android.permission.BLUETOOTH"
invoke-virtual {v0, v1, v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
const/4 v0, 0x2
if-ne v0, v2, :cond_158c
const-string v0, "BTCM_PROFILE_EVENT_NOTIFICATION::: HFP ICON - ON"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_HFP_ICON_INFO"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.extra.BTCM_PROFILE_ICON_STATE"
invoke-virtual {v0, v1, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendStickyBroadcast(Landroid/content/Intent;)V
goto/16 :goto_9
:cond_158c
if-nez v2, :cond_9
const-string v0, "BTCM_PROFILE_EVENT_NOTIFICATION::: HFP ICON - OFF"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_HFP_ICON_INFO"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.extra.BTCM_PROFILE_ICON_STATE"
invoke-virtual {v0, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendStickyBroadcast(Landroid/content/Intent;)V
goto/16 :goto_9
:cond_15ac
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->T(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-nez v0, :cond_9
if-nez v2, :cond_9
const-string v0, "BTCM_PROFILE_EVENT_NOTIFICATION::: A2DP ICON - OFF"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_A2DP_ICON_INFO"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.extra.BTCM_PROFILE_ICON_STATE"
invoke-virtual {v0, v1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendStickyBroadcast(Landroid/content/Intent;)V
goto/16 :goto_9
:sswitch_15d4
new-instance v1, Landroid/content/Intent;
const-string v3, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_AVRCP_STATE_CHANGED"
invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v3, "android.bluetooth.device.extra.DEVICE"
invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
const-string v0, "com.broadcom.bt.hfdevice.hfbtcm.extra.BTCM_AVRCP_STATE"
invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:sswitch_15ee
const-string v0, "ro.product.bt.device.name"
invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;
move-result-object v0
new-instance v1, Landroid/content/Intent;
const-string v2, "com.broadcom.bt.hfdevice.hfbtcm.action.VCRM_BT_BOOTUP"
invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v2, "com.broadcom.bt.hfdevice.hfbtcm.extra.VCRM_BT_BOOTUP_CARNAME"
invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
const-string v0, "com.broadcom.bt.hfdevice.hfbtcm.extra.VCRM_BT_BOOTUP_SW_VERSION"
invoke-virtual {v1, v0, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
const-string v0, "com.broadcom.bt.hfdevice.hfbtcm.extra.VCRM_BT_BOOTUP_FW_VERSION"
invoke-virtual {v1, v0, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.VCRM_PAIRED_LIST_NUM"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.extra.VCRM_PAIRED_LIST_NUM"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetPairedDevicesCount()I
move-result v2
invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:sswitch_162c
const-string v0, "BTCM_DEVLIST_BOND_STATE_CHECK"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->y(Z)V
goto/16 :goto_9
:sswitch_163e
const-string v0, "BTCM_STOP_AUTO_CONNECTION_CHECK"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
if-eqz v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/d;->aw()V
goto/16 :goto_9
:sswitch_165c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb8a
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-nez v0, :cond_167a
const-string v0, "BTCM_CONNECTION_HANDLE_FOR_SPP_OPEN device is null"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_9
:cond_167a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_17d6
:pswitch_1683
const-string v0, "BTCM_CONNECTION_HANDLE_FOR_SPP_OPEN FAIL "
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_9
:pswitch_1690
const-string v1, "BTCM_CONNECTION_HANDLE_FOR_SPP_OPEN "
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyHfpConnect(Ljava/lang/String;)Z
goto/16 :goto_9
:pswitch_16a6
const-string v1, "BTCM_CONNECTION_HANDLE_FOR_SPP_OPEN CHECK "
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const/16 v2, 0x1f4
invoke-static {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;I)V
goto/16 :goto_9
:sswitch_data_16ba
.sparse-switch
0x64 -> :sswitch_3a
0xc8 -> :sswitch_40
0x12c -> :sswitch_150
0x190 -> :sswitch_215
0x1f4 -> :sswitch_302
0x3e7 -> :sswitch_2d5
0x3e8 -> :sswitch_35f
0x44c -> :sswitch_3d4
0x7d0 -> :sswitch_45e
0x834 -> :sswitch_4d8
0x8a2 -> :sswitch_831
0x8ac -> :sswitch_be4
0x8b6 -> :sswitch_c78
0x8fc -> :sswitch_d3a
0x960 -> :sswitch_d98
0x9c4 -> :sswitch_fe0
0xa28 -> :sswitch_1322
0xa8c -> :sswitch_e1d
0xaf0 -> :sswitch_1459
0xb54 -> :sswitch_21e
0xb86 -> :sswitch_11e4
0xb87 -> :sswitch_1310
0xb88 -> :sswitch_162c
0xb89 -> :sswitch_163e
0xb8a -> :sswitch_165c
0xbb8 -> :sswitch_14d0
0xfa0 -> :sswitch_15ee
.end sparse-switch
:pswitch_data_1728
.packed-switch 0x0
:pswitch_239
:pswitch_24e
:pswitch_260
:pswitch_2c8
:pswitch_2c8
.end packed-switch
:pswitch_data_1736
.packed-switch 0x0
:pswitch_53c
:pswitch_55c
:pswitch_5ff
:pswitch_755
:pswitch_755
.end packed-switch
:pswitch_data_1744
.packed-switch 0x0
:pswitch_87d
:pswitch_8d8
:pswitch_99f
:pswitch_bc7
:pswitch_bc7
.end packed-switch
:pswitch_data_1752
.packed-switch 0x0
:pswitch_bdd
:pswitch_bdb
:pswitch_bdd
.end packed-switch
:pswitch_data_175c
.packed-switch 0x0
:pswitch_c35
:pswitch_c4e
:pswitch_c35
:pswitch_c64
:pswitch_c64
.end packed-switch
:pswitch_data_176a
.packed-switch 0x0
:pswitch_c8e
:pswitch_cc4
:pswitch_cd1
:pswitch_cc4
:pswitch_cc4
.end packed-switch
:pswitch_data_1778
.packed-switch 0x1
:pswitch_dbc
:pswitch_dd0
:pswitch_e0e
:pswitch_e0e
.end packed-switch
:pswitch_data_1784
.packed-switch 0x0
:pswitch_e46
:pswitch_eb6
:pswitch_edb
:pswitch_fc3
:pswitch_fc3
.end packed-switch
:pswitch_data_1792
.packed-switch 0x0
:pswitch_ffe
:pswitch_1026
:pswitch_10b0
:pswitch_11d6
:pswitch_11d6
.end packed-switch
:pswitch_data_17a0
.packed-switch 0x0
:pswitch_11ef
:pswitch_121c
:pswitch_122e
:pswitch_1303
:pswitch_1303
.end packed-switch
:pswitch_data_17ae
.packed-switch 0x0
:pswitch_1375
:pswitch_140e
:pswitch_13a0
:pswitch_1443
:pswitch_1443
.end packed-switch
:pswitch_data_17bc
.packed-switch 0x1
:pswitch_146f
:pswitch_1483
:pswitch_14c1
:pswitch_14c1
.end packed-switch
:sswitch_data_17c8
.sparse-switch
0x2 -> :sswitch_1512
0x64 -> :sswitch_1553
0x66 -> :sswitch_15d4
.end sparse-switch
:pswitch_data_17d6
.packed-switch 0x0
:pswitch_1690
:pswitch_1683
:pswitch_1690
:pswitch_16a6
.end packed-switch
.end method

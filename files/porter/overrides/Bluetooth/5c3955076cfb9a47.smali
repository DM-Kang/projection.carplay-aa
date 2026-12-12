# Lcom/broadcom/bt/service/btcmservice/t;->handleMessage(Landroid/os/Message;)V (from hyundai_kor_v040_261103)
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
sparse-switch v1, :sswitch_data_166e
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
packed-switch v0, :pswitch_data_16dc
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
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
goto/16 :goto_9
:sswitch_309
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
if-eqz v1, :cond_336
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_336
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_336
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/E;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/E;->dh()Z
move-result v1
if-eqz v1, :cond_377
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetPairedDevicesCount()I
move-result v1
if-lt v1, v5, :cond_359
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v1
if-nez v1, :cond_359
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v6, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
goto/16 :goto_9
:cond_359
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v0
if-eqz v0, :cond_368
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_368
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
if-nez v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetConnectableMode()Z
goto/16 :goto_9
:cond_377
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:sswitch_37e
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
if-eqz v1, :cond_3ab
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_3ab
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_3ab
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/E;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/E;->dh()Z
move-result v1
if-eqz v1, :cond_401
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetPairedDevicesCount()I
move-result v1
if-ge v1, v5, :cond_3c7
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetUserProfileDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_3d6
:cond_3c7
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v1
if-nez v1, :cond_3d6
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v5, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
goto/16 :goto_9
:cond_3d6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v0
if-eqz v0, :cond_3f3
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
:cond_3e3
:goto_3e3
const-string v0, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_AUTO_CONNECTION_NOT_STARTED"
new-instance v1, Landroid/content/Intent;
invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:cond_3f3
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
if-nez v0, :cond_3e3
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetConnectableMode()Z
goto :goto_3e3
:cond_401
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:sswitch_408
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
if-lt v1, v2, :cond_42f
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->n(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->C(Landroid/bluetooth/BluetoothDevice;)V
:cond_42f
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_43e
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dR()Z
goto/16 :goto_9
:cond_43e
const/4 v0, 0x2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
if-ne v0, v1, :cond_460
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_460
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->dropProjection(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)V
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_460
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
:sswitch_482
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x834
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eb()Z
move-result v1
if-eqz v1, :cond_4a4
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_4a4
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_4a4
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
if-eqz v1, :cond_721
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->er()Landroid/phoneprojection/PPManager;
move-result-object v1
if-eqz v1, :cond_500
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->er()Landroid/phoneprojection/PPManager;
move-result-object v2
invoke-virtual {v2}, Landroid/phoneprojection/PPManager;->getCPConnectedBTAddress()Ljava/lang/String;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
:goto_4db
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_16ea
goto/16 :goto_9
:pswitch_4e6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->p(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_6d2
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->e(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x3e8
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_500
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
goto :goto_4db
:pswitch_506
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/d;
move-result-object v0
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-nez v0, :cond_52c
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
:cond_52c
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
if-eqz v0, :cond_53a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ar(Ljava/lang/String;)Z
move-result v1
if-nez v1, :cond_552
:cond_53a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dJ()Ljava/lang/String;
move-result-object v1
if-nez v1, :cond_552
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-nez v1, :cond_552
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-eqz v1, :cond_9
:cond_552
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->e(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ar(Ljava/lang/String;)Z
move-result v1
if-nez v1, :cond_5a3
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->T(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_5a3
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dJ()Ljava/lang/String;
move-result-object v1
if-nez v1, :cond_5a3
const/4 v1, 0x2
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCountConnectedDevices()I
move-result v2
if-le v1, v2, :cond_5a3
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-eqz v1, :cond_59d
const-string v1, "carplay connected and other device hfp conneting and a2dp connected so only hfp cancel"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelHfConnection()Z
:goto_594
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "CANCELED_DEVICE_BY_CARPLAY"
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
goto/16 :goto_9
:cond_59d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
goto :goto_594
:cond_5a3
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
goto :goto_594
:pswitch_5a9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dJ()Ljava/lang/String;
move-result-object v1
if-eqz v1, :cond_5c7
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
:cond_5c7
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_614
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
if-ne v0, v1, :cond_5f6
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
:cond_5f6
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
:cond_614
const/4 v1, 0x2
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCountConnectedDevices()I
move-result v2
if-ne v1, v2, :cond_655
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->es()Landroid/bluetooth/BluetoothA2dp;
move-result-object v1
if-eqz v1, :cond_62b
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->es()Landroid/bluetooth/BluetoothA2dp;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothA2dp;->getCurrentStreamingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
:cond_62b
if-eqz v0, :cond_6b5
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-eqz v1, :cond_664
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
:cond_655
:goto_655
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->p(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->e(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)Z
goto/16 :goto_9
:cond_664
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_68d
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
goto :goto_655
:cond_68d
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
goto :goto_655
:cond_6b5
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
goto :goto_655
:cond_6d2
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v0
if-eqz v0, :cond_6f8
const/16 v0, 0x17
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eq()Landroid/bluetooth/BluetoothAdapter;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getScanMode()I
move-result v1
if-ne v0, v1, :cond_6f1
const-string v0, "BTCM_CONNECTION_HANDLE_BY_CARPLAY: BluetoothAdapter.SCAN_MODE_CONNECTABLE_DISCOVERABLE do not set connectable mode"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_9
:cond_6f1
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetConnectableMode()Z
goto/16 :goto_9
:cond_6f8
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetConnectableMode()Z
goto/16 :goto_9
:pswitch_6ff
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
:cond_721
const/4 v1, 0x3
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v2
if-eq v1, v2, :cond_733
const/4 v1, 0x4
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v2
if-ne v1, v2, :cond_742
:cond_733
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x834
const-wide/16 v2, 0x3e8
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_742
sget v1, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v2, 0xc8
if-lt v1, v2, :cond_7cf
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
if-ne v5, v1, :cond_775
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
:cond_775
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->q(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ay(Ljava/lang/String;)Z
move-result v1
if-eqz v1, :cond_7c2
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
if-eqz v2, :cond_7bb
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dK()Z
move-result v2
if-nez v2, :cond_7bb
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dL()I
move-result v2
if-ne v2, v5, :cond_7bb
const-string v1, "Do not start auto-connection in case of wireless-CP"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->i(Ljava/lang/String;Landroid/content/Context;)V
:goto_7b4
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
goto/16 :goto_9
:cond_7bb
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2, v1}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->cpEnded(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
if-nez v3, :goto_7b4
const/4 v3, 0x2
invoke-virtual {v2, v3, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
goto :goto_7b4
:cond_7c2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const/4 v2, 0x2
invoke-virtual {v1, v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
goto/16 :goto_9
:cond_7cf
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v6, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
goto/16 :goto_9
:sswitch_7db
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
invoke-virtual {v1, v7}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eb()Z
move-result v1
if-eqz v1, :cond_7fb
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_7fb
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_7fb
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dM()Z
move-result v1
if-eqz v1, :cond_b7c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/E;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/E;->dh()Z
move-result v1
if-nez v1, :cond_81c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const-wide/16 v1, 0x7d0
invoke-virtual {v0, v7, v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_81c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_16f8
goto/16 :goto_9
:pswitch_827
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_CONNECTIVITY_POSSIBLE"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
if-eqz v0, :cond_84b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->hasMessages(I)Z
move-result v0
if-nez v0, :cond_853
:cond_84b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmIsAutoConnection()Z
move-result v0
if-eqz v0, :cond_9
:cond_853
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
:pswitch_882
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_8ad
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-eqz v1, :cond_8ad
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_8ad
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_8c1
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_8d5
:cond_8c1
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_92d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-eqz v1, :cond_92d
:cond_8d5
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->N(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_911
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_901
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
:cond_901
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_CONNECTIVITY_POSSIBLE"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:cond_911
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
:cond_92d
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
:pswitch_949
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_ae9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_ae9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->N(Landroid/bluetooth/BluetoothDevice;)Z
move-result v2
if-eqz v2, :cond_9a2
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-eqz v0, :cond_992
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
:cond_992
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_CONNECTIVITY_POSSIBLE"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:cond_9a2
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
if-eqz v2, :cond_a00
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-eqz v0, :cond_9d9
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
:cond_9d9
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
:cond_a00
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v2
if-eqz v2, :cond_a25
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
:cond_a25
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->es()Landroid/bluetooth/BluetoothA2dp;
move-result-object v1
if-eqz v1, :cond_a33
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->es()Landroid/bluetooth/BluetoothA2dp;
move-result-object v0
invoke-virtual {v0}, Landroid/bluetooth/BluetoothA2dp;->getCurrentStreamingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
:cond_a33
if-eqz v0, :cond_ac2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-eqz v1, :cond_a68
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
:cond_a68
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetA2dpConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_a9b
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
:cond_a9b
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
:cond_ac2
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
:cond_ae9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->N(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_b32
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_b22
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
:cond_b22
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_CONNECTIVITY_POSSIBLE"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:cond_b32
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_b61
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
:cond_b61
new-instance v0, Landroid/content/Intent;
const-string v1, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_CONNECTIVITY_POSSIBLE"
invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:pswitch_b71
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
invoke-virtual {v0, v7, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_b7c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_1706
:pswitch_b85
goto/16 :goto_9
:pswitch_b87
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v6, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(ILandroid/bluetooth/BluetoothDevice;)Z
goto/16 :goto_9
:sswitch_b8e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x8ac
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->eb()Z
move-result v1
if-eqz v1, :cond_bb0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->m(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-eqz v1, :cond_bb0
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_9
:cond_bb0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/E;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/E;->dh()Z
move-result v1
if-eqz v1, :cond_c1b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetPairedDevicesCount()I
move-result v1
if-lt v1, v5, :cond_c1b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dQ()Z
move-result v1
if-nez v1, :cond_c1b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->o(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-nez v1, :cond_c1b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_1710
goto/16 :goto_9
:pswitch_bdf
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
:pswitch_bf8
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
:pswitch_c0e
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8ac
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_c1b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Ljava/lang/String;
goto/16 :goto_9
:sswitch_c22
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v1
const/16 v2, 0x8b6
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_171e
goto/16 :goto_9
:pswitch_c38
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
:pswitch_c6e
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8b6
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_c7b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->r(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Ljava/lang/String;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v2
if-eqz v2, :cond_cae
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
:cond_cae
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
:sswitch_ce4
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x8fc
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_cfe
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
goto/16 :goto_9
:cond_cfe
const/4 v0, 0x2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
if-ne v0, v1, :cond_d20
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_d20
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_d20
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
:sswitch_d42
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x960
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
packed-switch v0, :pswitch_data_172c
const-string v0, "com.broadcom.bt.hfdevice.hfbtcm.action.BTCM_FACTORY_RESET_CONNECTION_CLEARED"
new-instance v1, Landroid/content/Intent;
invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const-string v2, "android.permission.BLUETOOTH"
invoke-virtual {v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
goto/16 :goto_9
:pswitch_d66
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dR()Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x960
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_d7a
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_da0
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_d91
:goto_d91
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x960
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_da0
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_d91
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto :goto_d91
:pswitch_db8
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x960
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:sswitch_dc7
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
packed-switch v1, :pswitch_data_1738
goto/16 :goto_9
:pswitch_df0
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
if-nez v0, :cond_e20
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x44c
const-wide/16 v2, 0x64
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_e20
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
:pswitch_e60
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
:pswitch_e85
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmIsBusy()Z
move-result v1
if-eqz v1, :cond_eaa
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
:cond_eaa
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_ede
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_ede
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
:cond_ede
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_f12
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_f12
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
:cond_f12
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_f28
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_f3e
:cond_f28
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
:cond_f3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_f5e
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
:cond_f51
:goto_f51
if-eqz v0, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_f5e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_f51
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
goto :goto_f51
:pswitch_f6d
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
:sswitch_f8a
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0x9c4
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetUserProfileDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_1187
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_1746
goto/16 :goto_9
:pswitch_fa8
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
:pswitch_fd0
sget v1, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v2, 0xc8
if-lt v1, v2, :cond_102a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectingDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-eqz v1, :cond_fe9
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:cond_fe9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_100d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_100d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
goto/16 :goto_9
:cond_100d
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
:cond_102a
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
:pswitch_105a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_10f2
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v1
if-nez v1, :cond_10f2
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_109e
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-nez v0, :cond_109e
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
:cond_109e
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_10ca
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-nez v0, :cond_10ca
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
:cond_10ca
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
:cond_10f2
sget v1, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v2, 0xc8
if-lt v1, v2, :cond_9
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_112c
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_110d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:cond_110d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
if-eqz v0, :cond_111c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:cond_111c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyHfpDisconnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_112c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->u(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v1
if-nez v1, :cond_1149
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyHfpConnect(Ljava/lang/String;)Z
goto/16 :goto_9
:cond_1149
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->v(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Z
move-result v0
if-eqz v0, :cond_1179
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
:cond_1179
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:pswitch_1180
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:cond_1187
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:sswitch_118e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_1754
goto/16 :goto_9
:pswitch_1199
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
:pswitch_11c6
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmCancelConnection()Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_11d8
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_1212
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_1212
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_1205
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_1205
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_1212
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_124c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_124c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_123f
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_123f
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_124c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_1262
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ac(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-nez v1, :cond_1278
:cond_1262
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
:cond_1278
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_129e
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
:cond_1286
:goto_1286
if-eqz v0, :cond_1291
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_1291
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_129e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_1286
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
goto :goto_1286
:pswitch_12ad
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb86
invoke-virtual {v0, v1, v3, v4}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:sswitch_12ba
const-string v0, "Timeout is occured while updating device list, clear flag"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->k(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Z)V
goto/16 :goto_9
:sswitch_12cc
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
if-eqz v1, :cond_1314
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->x(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/hfdevice/BluetoothHfDevice;
move-result-object v1
const/16 v2, 0xa
invoke-virtual {v1, v2}, Lcom/broadcom/bt/hfdevice/BluetoothHfDevice;->getMobisBTStatus(I)I
move-result v1
if-eqz v1, :cond_1314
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
:cond_1314
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_1762
goto/16 :goto_9
:pswitch_131f
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_132c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmRemoveDevice(Landroid/bluetooth/BluetoothDevice;)Z
:cond_132c
sget v0, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v1, 0xc8
if-lt v0, v1, :cond_13d3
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
:pswitch_134a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v2
invoke-virtual {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_1373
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
:cond_1373
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->as(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_1380
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmRemoveDevice(Landroid/bluetooth/BluetoothDevice;)Z
:cond_1380
sget v0, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v1, 0xc8
if-lt v0, v1, :cond_139e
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
:cond_139e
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
:pswitch_13b8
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
:cond_13d3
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
:pswitch_13ed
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
:sswitch_1403
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xaf0
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v0
packed-switch v0, :pswitch_data_1770
goto/16 :goto_9
:pswitch_1419
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dR()Z
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xaf0
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:pswitch_142d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_1453
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
:cond_1444
:goto_1444
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xaf0
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:cond_1453
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v0
if-eqz v0, :cond_1444
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmDisconnect(Ljava/lang/String;)Z
goto :goto_1444
:pswitch_146b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xaf0
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Lcom/broadcom/bt/service/btcmservice/t;->sendEmptyMessageDelayed(IJ)Z
goto/16 :goto_9
:sswitch_147a
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
iget v1, p1, Landroid/os/Message;->arg1:I
iget v2, p1, Landroid/os/Message;->arg2:I
if-eqz v0, :cond_14bc
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "BTCM_PROFILE_EVENT_NOTIFICATION: "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->toString()Ljava/lang/String;
move-result-object v4
invoke-static {v4}, Lcom/android/bluetooth/a;->i(Ljava/lang/String;)Ljava/lang/String;
move-result-object v4
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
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
:cond_14bc
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v3, v0, v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->d(Landroid/bluetooth/BluetoothDevice;II)V
sparse-switch v1, :sswitch_data_177c
goto/16 :goto_9
:sswitch_14c6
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
if-nez v1, :cond_1560
const/4 v1, 0x2
if-ne v1, v2, :cond_1560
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
:sswitch_1507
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
if-ne v0, v2, :cond_1540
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
:cond_1540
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
:cond_1560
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
:sswitch_1588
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
:sswitch_15a2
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
:sswitch_15e0
const-string v0, "BTCM_DEVLIST_BOND_STATE_CHECK"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v0, v6}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->y(Z)V
goto/16 :goto_9
:sswitch_15f2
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
:sswitch_1610
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->h(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;)Lcom/broadcom/bt/service/btcmservice/t;
move-result-object v0
const/16 v1, 0xb8a
invoke-virtual {v0, v1}, Lcom/broadcom/bt/service/btcmservice/t;->removeMessages(I)V
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-nez v0, :cond_162e
const-string v0, "BTCM_CONNECTION_HANDLE_FOR_SPP_OPEN device is null"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_9
:cond_162e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetCurrentState()I
move-result v1
packed-switch v1, :pswitch_data_178a
:pswitch_1637
const-string v0, "BTCM_CONNECTION_HANDLE_FOR_SPP_OPEN FAIL "
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_9
:pswitch_1644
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
:pswitch_165a
const-string v1, "BTCM_CONNECTION_HANDLE_FOR_SPP_OPEN CHECK "
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
invoke-virtual {v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->j(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/t;->aM:Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
const/16 v2, 0x1f4
invoke-static {v1, v0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Landroid/bluetooth/BluetoothDevice;I)V
goto/16 :goto_9
:sswitch_data_166e
.sparse-switch
0x64 -> :sswitch_3a
0xc8 -> :sswitch_40
0x12c -> :sswitch_150
0x190 -> :sswitch_215
0x1f4 -> :sswitch_302
0x3e7 -> :sswitch_2d5
0x3e8 -> :sswitch_309
0x44c -> :sswitch_37e
0x7d0 -> :sswitch_408
0x834 -> :sswitch_482
0x8a2 -> :sswitch_7db
0x8ac -> :sswitch_b8e
0x8b6 -> :sswitch_c22
0x8fc -> :sswitch_ce4
0x960 -> :sswitch_d42
0x9c4 -> :sswitch_f8a
0xa28 -> :sswitch_12cc
0xa8c -> :sswitch_dc7
0xaf0 -> :sswitch_1403
0xb54 -> :sswitch_21e
0xb86 -> :sswitch_118e
0xb87 -> :sswitch_12ba
0xb88 -> :sswitch_15e0
0xb89 -> :sswitch_15f2
0xb8a -> :sswitch_1610
0xbb8 -> :sswitch_147a
0xfa0 -> :sswitch_15a2
.end sparse-switch
:pswitch_data_16dc
.packed-switch 0x0
:pswitch_239
:pswitch_24e
:pswitch_260
:pswitch_2c8
:pswitch_2c8
.end packed-switch
:pswitch_data_16ea
.packed-switch 0x0
:pswitch_4e6
:pswitch_506
:pswitch_5a9
:pswitch_6ff
:pswitch_6ff
.end packed-switch
:pswitch_data_16f8
.packed-switch 0x0
:pswitch_827
:pswitch_882
:pswitch_949
:pswitch_b71
:pswitch_b71
.end packed-switch
:pswitch_data_1706
.packed-switch 0x0
:pswitch_b87
:pswitch_b85
:pswitch_b87
.end packed-switch
:pswitch_data_1710
.packed-switch 0x0
:pswitch_bdf
:pswitch_bf8
:pswitch_bdf
:pswitch_c0e
:pswitch_c0e
.end packed-switch
:pswitch_data_171e
.packed-switch 0x0
:pswitch_c38
:pswitch_c6e
:pswitch_c7b
:pswitch_c6e
:pswitch_c6e
.end packed-switch
:pswitch_data_172c
.packed-switch 0x1
:pswitch_d66
:pswitch_d7a
:pswitch_db8
:pswitch_db8
.end packed-switch
:pswitch_data_1738
.packed-switch 0x0
:pswitch_df0
:pswitch_e60
:pswitch_e85
:pswitch_f6d
:pswitch_f6d
.end packed-switch
:pswitch_data_1746
.packed-switch 0x0
:pswitch_fa8
:pswitch_fd0
:pswitch_105a
:pswitch_1180
:pswitch_1180
.end packed-switch
:pswitch_data_1754
.packed-switch 0x0
:pswitch_1199
:pswitch_11c6
:pswitch_11d8
:pswitch_12ad
:pswitch_12ad
.end packed-switch
:pswitch_data_1762
.packed-switch 0x0
:pswitch_131f
:pswitch_13b8
:pswitch_134a
:pswitch_13ed
:pswitch_13ed
.end packed-switch
:pswitch_data_1770
.packed-switch 0x1
:pswitch_1419
:pswitch_142d
:pswitch_146b
:pswitch_146b
.end packed-switch
:sswitch_data_177c
.sparse-switch
0x2 -> :sswitch_14c6
0x64 -> :sswitch_1507
0x66 -> :sswitch_1588
.end sparse-switch
:pswitch_data_178a
.packed-switch 0x0
:pswitch_1644
:pswitch_1637
:pswitch_1644
:pswitch_165a
.end packed-switch
.end method

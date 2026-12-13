# Lcom/broadcom/bt/service/btcmservice/z;->processMessage(Landroid/os/Message;)Z (from ecohmcse_usa_v013_241127)
.method public processMessage(Landroid/os/Message;)Z
.registers 11
const/16 v7, 0x515
const/4 v2, 0x2
const/4 v1, 0x3
const/4 v6, 0x1
const/4 v5, 0x0
if-nez p1, :cond_9
:goto_8
return v5
:cond_9
new-instance v0, Ljava/lang/StringBuilder;
invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "Disconnecting:: processMessage "
invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
iget v4, p1, Landroid/os/Message;->what:I
invoke-static {v3, v4}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;I)Ljava/lang/String;
move-result-object v3
invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
const-string v3, ", "
invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-static {v0, v3}, Lcom/broadcom/bt/service/btcmservice/d;->c(Ljava/lang/String;Landroid/content/Context;)V
iget v0, p1, Landroid/os/Message;->what:I
sparse-switch v0, :sswitch_data_c60
:cond_3e
:goto_3e
move v5, v6
goto :goto_8
:sswitch_40
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x44d
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x44e
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
invoke-virtual {v0, v7}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x456
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x578
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
new-instance v0, Landroid/os/Message;
invoke-direct {v0}, Landroid/os/Message;-><init>()V
const/16 v1, 0x212
iput v1, v0, Landroid/os/Message;->what:I
iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/d;->aA(Lcom/broadcom/bt/service/btcmservice/d;Landroid/os/Message;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
monitor-enter v1
:try_start_95
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->k(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/q;
move-result-object v2
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/d;->ad(Lcom/broadcom/bt/service/btcmservice/d;Lcom/android/internal/util/IState;)V
monitor-exit v1
goto :goto_3e
:catchall_a2
move-exception v0
monitor-exit v1
:try_end_a4
.catchall {:try_start_95 .. :try_end_a4} :catchall_a2
throw v0
:sswitch_a5
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x44d
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x44e
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
invoke-virtual {v0, v7}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x456
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x578
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
new-instance v0, Landroid/os/Message;
invoke-direct {v0}, Landroid/os/Message;-><init>()V
const/16 v1, 0x214
iput v1, v0, Landroid/os/Message;->what:I
iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/d;->aB(Lcom/broadcom/bt/service/btcmservice/d;Landroid/os/Message;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
monitor-enter v1
:try_start_fa
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->k(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/q;
move-result-object v2
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/d;->ae(Lcom/broadcom/bt/service/btcmservice/d;Lcom/android/internal/util/IState;)V
monitor-exit v1
goto/16 :goto_3e
:catchall_108
move-exception v0
monitor-exit v1
:try_end_10a
.catchall {:try_start_fa .. :try_end_10a} :catchall_108
throw v0
:sswitch_10b
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x44c
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x44d
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x44e
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
invoke-virtual {v0, v7}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x456
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const/16 v1, 0x578
invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
new-instance v0, Landroid/os/Message;
invoke-direct {v0}, Landroid/os/Message;-><init>()V
const/16 v1, 0x213
iput v1, v0, Landroid/os/Message;->what:I
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/d;->aC(Lcom/broadcom/bt/service/btcmservice/d;Landroid/os/Message;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
monitor-enter v1
:try_start_164
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->k(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/q;
move-result-object v2
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/d;->af(Lcom/broadcom/bt/service/btcmservice/d;Lcom/android/internal/util/IState;)V
monitor-exit v1
goto/16 :goto_3e
:catchall_172
move-exception v0
monitor-exit v1
:try_end_174
.catchall {:try_start_164 .. :try_end_174} :catchall_172
throw v0
:sswitch_175
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_3e
sget v2, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v3, 0xc8
if-lt v2, v3, :cond_18a
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v2
invoke-virtual {v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->C(Landroid/bluetooth/BluetoothDevice;)V
:cond_18a
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v2
invoke-virtual {v2, v7}, Landroid/os/Handler;->removeMessages(I)V
new-instance v2, Landroid/os/Message;
invoke-direct {v2}, Landroid/os/Message;-><init>()V
iput v7, v2, Landroid/os/Message;->what:I
iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v3
const-wide/16 v7, 0x3a98
invoke-virtual {v3, v2, v7, v8}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
const/16 v2, 0x13ec
iput v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->gh:I
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2, v1, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/4 v3, 0x7
invoke-static {v2, v0, v1, v1, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->U(Landroid/bluetooth/BluetoothDevice;)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/d;->i(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;)V
goto/16 :goto_3e
:sswitch_1c6
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_3e
new-instance v2, Landroid/os/Message;
invoke-direct {v2}, Landroid/os/Message;-><init>()V
iput v7, v2, Landroid/os/Message;->what:I
iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v3
const-wide/16 v7, 0x3a98
invoke-virtual {v3, v2, v7, v8}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
const/16 v2, 0x13ed
iput v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->gh:I
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2, v1, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0x8
invoke-static {v2, v0, v1, v1, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->U(Landroid/bluetooth/BluetoothDevice;)Z
invoke-virtual {p1}, Landroid/os/Message;->peekData()Landroid/os/Bundle;
move-result-object v0
if-eqz v0, :cond_c5c
const-string v1, "prevState"
invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
move-result v4
const-string v1, "stateReason"
invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
move-result v5
:goto_20b
iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v1, Landroid/bluetooth/BluetoothDevice;
iget v2, p1, Landroid/os/Message;->arg1:I
iget v3, p1, Landroid/os/Message;->arg2:I
move-object v0, p0
invoke-direct/range {v0 .. v5}, Lcom/broadcom/bt/service/btcmservice/z;->a(Landroid/bluetooth/BluetoothDevice;IIII)V
goto/16 :goto_3e
:sswitch_219
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_3e
new-instance v2, Landroid/os/Message;
invoke-direct {v2}, Landroid/os/Message;-><init>()V
iput v7, v2, Landroid/os/Message;->what:I
iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v3
const-wide/16 v7, 0x3a98
invoke-virtual {v3, v2, v7, v8}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
const/16 v2, 0x13ee
iput v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->gh:I
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2, v1, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0x9
invoke-static {v2, v0, v1, v1, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->U(Landroid/bluetooth/BluetoothDevice;)Z
invoke-virtual {p1}, Landroid/os/Message;->peekData()Landroid/os/Bundle;
move-result-object v0
if-eqz v0, :cond_c59
const-string v1, "prevState"
invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
move-result v4
const-string v1, "stateReason"
invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
move-result v5
:goto_25e
iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v1, Landroid/bluetooth/BluetoothDevice;
iget v2, p1, Landroid/os/Message;->arg1:I
iget v3, p1, Landroid/os/Message;->arg2:I
move-object v0, p0
invoke-direct/range {v0 .. v5}, Lcom/broadcom/bt/service/btcmservice/z;->a(Landroid/bluetooth/BluetoothDevice;IIII)V
goto/16 :goto_3e
:sswitch_26c
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_3e
sget v2, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v3, 0xc8
if-lt v2, v3, :cond_281
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v2
invoke-virtual {v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->C(Landroid/bluetooth/BluetoothDevice;)V
:cond_281
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v2
invoke-virtual {v2, v7}, Landroid/os/Handler;->removeMessages(I)V
new-instance v2, Landroid/os/Message;
invoke-direct {v2}, Landroid/os/Message;-><init>()V
iput v7, v2, Landroid/os/Message;->what:I
iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v3
const-wide/16 v7, 0x3a98
invoke-virtual {v3, v2, v7, v8}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
const/16 v2, 0x13ef
iput v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->gh:I
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2, v1, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0xd
invoke-static {v2, v0, v1, v1, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->U(Landroid/bluetooth/BluetoothDevice;)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/d;->i(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;)V
goto/16 :goto_3e
:sswitch_2be
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_3e
sget v2, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v3, 0xc8
if-lt v2, v3, :cond_2d3
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v2
invoke-virtual {v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->C(Landroid/bluetooth/BluetoothDevice;)V
:cond_2d3
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v2
invoke-virtual {v2, v7}, Landroid/os/Handler;->removeMessages(I)V
new-instance v2, Landroid/os/Message;
invoke-direct {v2}, Landroid/os/Message;-><init>()V
iput v7, v2, Landroid/os/Message;->what:I
iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v3
const-wide/16 v7, 0x3a98
invoke-virtual {v3, v2, v7, v8}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
const/16 v2, 0x13f2
iput v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->gh:I
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2, v1, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0xa
invoke-static {v2, v0, v1, v1, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->N(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_3e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0x44c
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
goto/16 :goto_3e
:sswitch_322
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_3e
sget v2, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v3, 0xc8
if-lt v2, v3, :cond_337
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v2
invoke-virtual {v2, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->C(Landroid/bluetooth/BluetoothDevice;)V
:cond_337
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v2
invoke-virtual {v2, v7}, Landroid/os/Handler;->removeMessages(I)V
new-instance v2, Landroid/os/Message;
invoke-direct {v2}, Landroid/os/Message;-><init>()V
iput v7, v2, Landroid/os/Message;->what:I
iput-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v3
const-wide/16 v7, 0x3a98
invoke-virtual {v3, v2, v7, v8}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
const/16 v2, 0x13f3
iput v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->gh:I
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2, v1, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0xb
invoke-static {v2, v0, v1, v1, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->P(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_384
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0x44e
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v2
invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
:cond_384
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_3e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0x44d
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
goto/16 :goto_3e
:sswitch_3a6
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_413
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->L(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_413
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->M(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_413
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->Z(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_nemdone
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->keep(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_3f4
:cond_nemdone
iget-boolean v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
if-nez v1, :cond_3e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xdc
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
iput-boolean v6, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
goto/16 :goto_3e
:cond_3f4
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v1
invoke-virtual {v1, v7}, Landroid/os/Handler;->removeMessages(I)V
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
iput v7, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const-wide/16 v2, 0x3e8
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
goto/16 :goto_3e
:cond_413
iget v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->gh:I
packed-switch v1, :pswitch_data_caa
goto/16 :goto_3e
:pswitch_41a
iget-boolean v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
if-nez v1, :cond_3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->L(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-ne v2, v1, :cond_44a
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xdc
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
iput-boolean v6, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
goto/16 :goto_3e
:cond_44a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->L(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->M(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_3e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xdc
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
iput-boolean v6, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
goto/16 :goto_3e
:pswitch_476
iget-boolean v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
if-nez v1, :cond_3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->L(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-ne v2, v1, :cond_4a6
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xdc
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
iput-boolean v6, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
goto/16 :goto_3e
:cond_4a6
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->M(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_3e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xdc
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
iput-boolean v6, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
goto/16 :goto_3e
:sswitch_4d2
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_3e
const/16 v2, 0x13ee
iput v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->gh:I
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2, v1, v0, v6}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0x9
invoke-static {v2, v0, v1, v1, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->U(Landroid/bluetooth/BluetoothDevice;)Z
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_52d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->L(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_52d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->M(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_52d
iget-boolean v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
if-nez v1, :cond_3e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xdc
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
iput-boolean v6, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
goto/16 :goto_3e
:cond_52d
iget-boolean v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
if-nez v1, :cond_3e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0x456
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
iput-boolean v6, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
goto/16 :goto_3e
:sswitch_54b
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_58d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->L(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_58d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->M(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-nez v1, :cond_58d
iget-boolean v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
if-nez v1, :cond_3e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xdc
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
iput-boolean v6, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
goto/16 :goto_3e
:cond_58d
iget-boolean v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
if-nez v1, :cond_3e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0x456
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const-wide/16 v2, 0x7d0
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
iput-boolean v6, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
goto/16 :goto_3e
:sswitch_5ab
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->Z(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_5f3
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->removeAcl()Z
move-result v1
if-eqz v1, :cond_5db
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0x578
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const-wide/16 v2, 0x1f40
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
goto/16 :goto_3e
:cond_5db
iget-boolean v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
if-nez v1, :cond_3e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xdc
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
iput-boolean v6, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
goto/16 :goto_3e
:cond_5f3
iget-boolean v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
if-nez v1, :cond_3e
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0xdc
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
iput-boolean v6, p0, Lcom/broadcom/bt/service/btcmservice/z;->gi:Z
goto/16 :goto_3e
:sswitch_60b
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v1
const/16 v3, 0x44c
invoke-virtual {v1, v3}, Landroid/os/Handler;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v1
const/16 v3, 0x44d
invoke-virtual {v1, v3}, Landroid/os/Handler;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v1
const/16 v3, 0x44e
invoke-virtual {v1, v3}, Landroid/os/Handler;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v1
invoke-virtual {v1, v7}, Landroid/os/Handler;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v1
const/16 v3, 0x456
invoke-virtual {v1, v3}, Landroid/os/Handler;->removeMessages(I)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v1
const/16 v3, 0x578
invoke-virtual {v1, v3}, Landroid/os/Handler;->removeMessages(I)V
if-eqz v0, :cond_3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->K(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-eq v2, v1, :cond_672
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->L(Landroid/bluetooth/BluetoothDevice;)I
move-result v1
if-eq v2, v1, :cond_672
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->U(Landroid/bluetooth/BluetoothDevice;)Z
:cond_672
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0x64
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v4}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v4
invoke-virtual {v4, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->N(Landroid/bluetooth/BluetoothDevice;)Z
move-result v4
invoke-static {v1, v0, v3, v4}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;IZ)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
invoke-static {v1, v0, v2, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;IZ)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0x66
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->P(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
invoke-static {v1, v0, v2, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;IZ)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice1()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-nez v1, :cond_6bb
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetConnectedDevice2()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-eqz v1, :cond_6d1
:cond_6bb
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0x19a
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->gh:I
iput v0, v1, Landroid/os/Message;->arg1:I
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
goto/16 :goto_3e
:cond_6d1
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0x1fe
iput v2, v1, Landroid/os/Message;->what:I
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
iget v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->gh:I
iput v0, v1, Landroid/os/Message;->arg1:I
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v0, v1}, Lcom/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V
goto/16 :goto_3e
:sswitch_6e7
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_766
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "Connected:: Bluetooth is disconnected ("
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;
move-result-object v4
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, ", "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, ") from "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
iget v7, p1, Landroid/os/Message;->arg1:I
invoke-static {v4, v7}, Lcom/broadcom/bt/service/btcmservice/d;->d(Lcom/broadcom/bt/service/btcmservice/d;I)Ljava/lang/String;
move-result-object v4
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v4}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v4
invoke-static {v3, v4}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
iget v3, p1, Landroid/os/Message;->arg1:I
packed-switch v3, :pswitch_data_cb2
:pswitch_72e
move v1, v5
:goto_72f
:pswitch_72f
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const-string v4, "com.broadcom.bt.hfdevice.hfbtcm.action.VCRM_DISCONNECTION_INFO"
invoke-static {v3, v4, v0, v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;I)V
iget v1, p1, Landroid/os/Message;->arg1:I
packed-switch v1, :pswitch_data_cc6
:pswitch_73b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v6}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_9f4
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0x63
invoke-static {v1, v0, v5, v2, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
:goto_753
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
:cond_758
:goto_758
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v0
iget-object v0, v0, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->iS:Ljava/util/Queue;
invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z
move-result v0
if-eqz v0, :cond_9fd
:cond_766
:goto_766
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
monitor-enter v1
:try_start_769
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->p(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/H;
move-result-object v2
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/d;->ag(Lcom/broadcom/bt/service/btcmservice/d;Lcom/android/internal/util/IState;)V
monitor-exit v1
goto/16 :goto_3e
:catchall_777
move-exception v0
monitor-exit v1
:try_end_779
.catchall {:try_start_769 .. :try_end_779} :catchall_777
throw v0
:pswitch_77a
move v1, v2
goto :goto_72f
:pswitch_77c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v6}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_799
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/4 v3, 0x7
invoke-static {v1, v0, v5, v2, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
:goto_793
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
goto :goto_758
:cond_799
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/4 v2, 0x7
invoke-static {v1, v0, v5, v5, v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
goto :goto_793
:pswitch_7a0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_7f3
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0x8
invoke-static {v1, v0, v5, v2, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
:goto_7b8
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v1
const/16 v2, 0x5dc
invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0x5dc
iput v2, v1, Landroid/os/Message;->what:I
sget v2, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v3, 0xc8
if-lt v2, v3, :cond_7d9
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
:cond_7d9
iput v6, v1, Landroid/os/Message;->arg1:I
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const-wide/16 v2, 0x1194
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
const-string v0, "BTCMSM_CMD_CHECK_POSSIBLE_AUTOCONNECTION"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_758
:cond_7f3
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0x8
invoke-static {v1, v0, v5, v5, v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
goto :goto_7b8
:pswitch_7fb
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_853
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0x9
invoke-static {v1, v0, v5, v2, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
:goto_813
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v1
const/16 v3, 0x5dc
invoke-virtual {v1, v3}, Landroid/os/Handler;->removeMessages(I)V
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v3, 0x5dc
iput v3, v1, Landroid/os/Message;->what:I
iput v2, v1, Landroid/os/Message;->arg1:I
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v2
const-wide/16 v3, 0x1194
invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
const-string v1, "BTCMSM_CMD_CHECK_POSSIBLE_AUTOCONNECTION"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->g(Lcom/broadcom/bt/service/btcmservice/d;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-nez v1, :cond_85b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
goto/16 :goto_758
:cond_853
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0x9
invoke-static {v1, v0, v5, v5, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
goto :goto_813
:cond_85b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->h(Lcom/broadcom/bt/service/btcmservice/d;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-nez v1, :cond_758
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/d;->b(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
goto/16 :goto_758
:pswitch_86a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->r(Lcom/broadcom/bt/service/btcmservice/d;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/4 v4, 0x0
invoke-virtual {v3, v4}, Lcom/broadcom/bt/service/btcmservice/d;->k(Landroid/bluetooth/BluetoothDevice;)V
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3, v5, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
if-eqz v3, :cond_8d9
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v4, 0xd
invoke-static {v3, v0, v5, v2, v4}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
:goto_88e
if-eqz v1, :cond_8e1
new-instance v0, Ljava/lang/StringBuilder;
invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "Bluetooth start Connection by Change Bluetooth Device - "
invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v2
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v0
const-string v2, "BT"
const-string v3, "Start BT Connection by Change Bluetooth Device"
invoke-virtual {v0, v2, v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->n(Ljava/lang/String;Ljava/lang/String;)V
new-instance v0, Landroid/os/Message;
invoke-direct {v0}, Landroid/os/Message;-><init>()V
const/16 v2, 0xa
iput v2, v0, Landroid/os/Message;->what:I
iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/d;->aD(Lcom/broadcom/bt/service/btcmservice/d;Landroid/os/Message;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v0
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_758
:cond_8d9
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0xd
invoke-static {v2, v0, v5, v5, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
goto :goto_88e
:cond_8e1
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
goto/16 :goto_758
:pswitch_8e8
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_95b
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "Profile Status ("
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->N(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
const-string v3, ", "
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
const-string v3, ", "
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->P(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
const-string v3, ")"
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-static {v1, v3}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v2, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0xa
invoke-static {v1, v0, v5, v2, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
goto/16 :goto_758
:cond_95b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v6}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0xa
invoke-static {v1, v0, v5, v5, v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
goto/16 :goto_758
:pswitch_96e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-virtual {v1, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->S(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
if-eqz v1, :cond_9e1
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v3, "Profile Status ("
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->N(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
const-string v3, ", "
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->O(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
const-string v3, ", "
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->P(Landroid/bluetooth/BluetoothDevice;)Z
move-result v3
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
const-string v3, ")"
invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-static {v1, v3}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v2, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0xb
invoke-static {v1, v0, v5, v2, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
goto/16 :goto_758
:cond_9e1
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v6}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0xb
invoke-static {v1, v0, v5, v5, v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
goto/16 :goto_758
:cond_9f4
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0x63
invoke-static {v1, v0, v5, v5, v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
goto/16 :goto_753
:cond_9fd
new-instance v0, Landroid/os/Handler;
invoke-direct {v0}, Landroid/os/Handler;-><init>()V
new-instance v1, Lcom/broadcom/bt/service/btcmservice/D;
invoke-direct {v1, p0}, Lcom/broadcom/bt/service/btcmservice/D;-><init>(Lcom/broadcom/bt/service/btcmservice/z;)V
const-wide/16 v2, 0x64
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
goto/16 :goto_766
:sswitch_a0e
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_a8a
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "Disconnected:: Bluetooth is disconnected ("
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;
move-result-object v4
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, ", "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, ") from "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
iget v7, p1, Landroid/os/Message;->arg1:I
invoke-static {v4, v7}, Lcom/broadcom/bt/service/btcmservice/d;->d(Lcom/broadcom/bt/service/btcmservice/d;I)Ljava/lang/String;
move-result-object v4
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
iget-object v4, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v4}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v4
invoke-static {v3, v4}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-virtual {v3, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->U(Landroid/bluetooth/BluetoothDevice;)Z
iget v3, p1, Landroid/os/Message;->arg1:I
packed-switch v3, :pswitch_data_cda
:pswitch_a5e
move v1, v5
:goto_a5f
:pswitch_a5f
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const-string v4, "com.broadcom.bt.hfdevice.hfbtcm.action.VCRM_DISCONNECTION_INFO"
invoke-static {v3, v4, v0, v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;I)V
iget v1, p1, Landroid/os/Message;->arg1:I
packed-switch v1, :pswitch_data_cee
:pswitch_a6b
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v6}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0x63
invoke-static {v1, v0, v5, v5, v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
:cond_a7c
:goto_a7c
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v0
iget-object v0, v0, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->iS:Ljava/util/Queue;
invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z
move-result v0
if-eqz v0, :cond_bf7
:cond_a8a
:goto_a8a
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
monitor-enter v1
:try_start_a8d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->k(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/q;
move-result-object v2
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/d;->ah(Lcom/broadcom/bt/service/btcmservice/d;Lcom/android/internal/util/IState;)V
monitor-exit v1
goto/16 :goto_3e
:catchall_a9b
move-exception v0
monitor-exit v1
:try_end_a9d
.catchall {:try_start_a8d .. :try_end_a9d} :catchall_a9b
throw v0
:pswitch_a9e
move v1, v2
goto :goto_a5f
:pswitch_aa0
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v6}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/4 v2, 0x7
invoke-static {v1, v0, v5, v5, v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
goto :goto_a7c
:pswitch_ab1
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v6}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0xa
invoke-static {v1, v0, v5, v5, v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
goto :goto_a7c
:pswitch_ac3
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v6}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0xb
invoke-static {v1, v0, v5, v5, v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
goto :goto_a7c
:pswitch_ad5
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v2, 0x8
invoke-static {v1, v0, v5, v5, v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
const-string v1, "make Auto-connection condition by disconnection from phone"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v1
const/16 v2, 0x5dc
invoke-virtual {v1, v2}, Landroid/os/Handler;->removeMessages(I)V
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v2, 0x5dc
iput v2, v1, Landroid/os/Message;->what:I
sget v2, Lcom/hkmc/BuildInfo;->BT_IQS_VER:I
const/16 v3, 0xc8
if-lt v2, v3, :cond_b0d
iput-object v0, v1, Landroid/os/Message;->obj:Ljava/lang/Object;
:cond_b0d
iput v6, v1, Landroid/os/Message;->arg1:I
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v0
const-wide/16 v2, 0x1194
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
const-string v0, "BTCMSM_CMD_CHECK_POSSIBLE_AUTOCONNECTION"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
goto/16 :goto_a7c
:pswitch_b27
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0x9
invoke-static {v1, v0, v5, v5, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
const-string v1, "make Auto-connection condition by linkloss"
iget-object v3, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v3
invoke-static {v1, v3}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v1
const/16 v3, 0x5dc
invoke-virtual {v1, v3}, Landroid/os/Handler;->removeMessages(I)V
new-instance v1, Landroid/os/Message;
invoke-direct {v1}, Landroid/os/Message;-><init>()V
const/16 v3, 0x5dc
iput v3, v1, Landroid/os/Message;->what:I
iput v2, v1, Landroid/os/Message;->arg1:I
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/w;
move-result-object v2
const-wide/16 v3, 0x1194
invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
const-string v1, "BTCMSM_CMD_CHECK_POSSIBLE_AUTOCONNECTION"
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->g(Lcom/broadcom/bt/service/btcmservice/d;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-nez v1, :cond_b7e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
goto/16 :goto_a7c
:cond_b7e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->h(Lcom/broadcom/bt/service/btcmservice/d;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
if-nez v1, :cond_a7c
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/d;->b(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
goto/16 :goto_a7c
:pswitch_b8d
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->r(Lcom/broadcom/bt/service/btcmservice/d;)Landroid/bluetooth/BluetoothDevice;
move-result-object v1
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/4 v3, 0x0
invoke-virtual {v2, v3}, Lcom/broadcom/bt/service/btcmservice/d;->k(Landroid/bluetooth/BluetoothDevice;)V
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2, v5, v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;ILandroid/bluetooth/BluetoothDevice;Z)V
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
const/16 v3, 0xd
invoke-static {v2, v0, v5, v5, v3}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;Landroid/bluetooth/BluetoothDevice;III)V
if-eqz v1, :cond_bf0
new-instance v0, Ljava/lang/StringBuilder;
invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "Bluetooth start Connection by Change Bluetooth Device - "
invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
iget-object v2, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v2}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v2
invoke-static {v0, v2}, Lcom/broadcom/bt/service/btcmservice/d;->d(Ljava/lang/String;Landroid/content/Context;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v0
const-string v2, "BT"
const-string v3, "Start BT Connection by Change Bluetooth Device"
invoke-virtual {v0, v2, v3}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->n(Ljava/lang/String;Ljava/lang/String;)V
new-instance v0, Landroid/os/Message;
invoke-direct {v0}, Landroid/os/Message;-><init>()V
const/16 v2, 0xa
iput v2, v0, Landroid/os/Message;->what:I
iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1, v0}, Lcom/broadcom/bt/service/btcmservice/d;->aE(Lcom/broadcom/bt/service/btcmservice/d;Landroid/os/Message;)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v6}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v0
invoke-virtual {v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSetHiddenMode()Z
goto/16 :goto_a7c
:cond_bf0
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, v5}, Lcom/broadcom/bt/service/btcmservice/d;->c(Lcom/broadcom/bt/service/btcmservice/d;Z)V
goto/16 :goto_a7c
:cond_bf7
new-instance v0, Landroid/os/Handler;
invoke-direct {v0}, Landroid/os/Handler;-><init>()V
new-instance v1, Lcom/broadcom/bt/service/btcmservice/C;
invoke-direct {v1, p0}, Lcom/broadcom/bt/service/btcmservice/C;-><init>(Lcom/broadcom/bt/service/btcmservice/z;)V
const-wide/16 v2, 0x64
invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
goto/16 :goto_a8a
:sswitch_c08
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
if-eqz v0, :cond_3e
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-virtual {v1}, Lcom/broadcom/bt/service/btcmservice/d;->au()Landroid/bluetooth/BluetoothDevice;
move-result-object v1
invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_c3a
invoke-virtual {p1}, Landroid/os/Message;->peekData()Landroid/os/Bundle;
move-result-object v0
if-eqz v0, :cond_c57
const-string v1, "prevState"
invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
move-result v4
const-string v1, "stateReason"
invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
move-result v5
:goto_c2c
iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v1, Landroid/bluetooth/BluetoothDevice;
iget v2, p1, Landroid/os/Message;->arg1:I
iget v3, p1, Landroid/os/Message;->arg2:I
move-object v0, p0
invoke-direct/range {v0 .. v5}, Lcom/broadcom/bt/service/btcmservice/z;->a(Landroid/bluetooth/BluetoothDevice;IIII)V
goto/16 :goto_3e
:cond_c3a
const-string v0, "Do Not handle it in this state, Defer to next state"
iget-object v1, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v1}, Lcom/broadcom/bt/service/btcmservice/d;->a(Lcom/broadcom/bt/service/btcmservice/d;)Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/d;->c(Ljava/lang/String;Landroid/content/Context;)V
new-instance v0, Landroid/os/Message;
invoke-direct {v0}, Landroid/os/Message;-><init>()V
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/z;->dl:Lcom/broadcom/bt/service/btcmservice/d;
invoke-static {v0, p1}, Lcom/broadcom/bt/service/btcmservice/d;->aF(Lcom/broadcom/bt/service/btcmservice/d;Landroid/os/Message;)V
goto/16 :goto_3e
:sswitch_c51
iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
check-cast v0, Landroid/bluetooth/BluetoothDevice;
goto/16 :goto_3e
:cond_c57
move v4, v5
goto :goto_c2c
:cond_c59
move v4, v5
goto/16 :goto_25e
:cond_c5c
move v4, v5
goto/16 :goto_20b
nop
:sswitch_data_c60
.sparse-switch
0xc8 -> :sswitch_175
0xc9 -> :sswitch_1c6
0xca -> :sswitch_219
0xce -> :sswitch_2be
0xcf -> :sswitch_322
0xd2 -> :sswitch_5ab
0xd3 -> :sswitch_3a6
0xd4 -> :sswitch_54b
0xd5 -> :sswitch_4d2
0xdc -> :sswitch_60b
0xfa -> :sswitch_26c
0x19a -> :sswitch_6e7
0x1fe -> :sswitch_a0e
0x3e6 -> :sswitch_10b
0x3e7 -> :sswitch_40
0xfa0 -> :sswitch_c08
0xfa1 -> :sswitch_c51
0xfa2 -> :sswitch_a5
.end sparse-switch
:pswitch_data_caa
.packed-switch 0x13f2
:pswitch_41a
:pswitch_476
.end packed-switch
:pswitch_data_cb2
.packed-switch 0x13ec
:pswitch_77a
:pswitch_72f
:pswitch_72f
:pswitch_77a
:pswitch_72e
:pswitch_72e
:pswitch_77a
:pswitch_77a
.end packed-switch
:pswitch_data_cc6
.packed-switch 0x13ec
:pswitch_77c
:pswitch_7a0
:pswitch_7fb
:pswitch_86a
:pswitch_73b
:pswitch_73b
:pswitch_8e8
:pswitch_96e
.end packed-switch
:pswitch_data_cda
.packed-switch 0x13ec
:pswitch_a9e
:pswitch_a5f
:pswitch_a5f
:pswitch_a9e
:pswitch_a5e
:pswitch_a5e
:pswitch_a9e
:pswitch_a9e
.end packed-switch
:pswitch_data_cee
.packed-switch 0x13ec
:pswitch_aa0
:pswitch_ad5
:pswitch_b27
:pswitch_b8d
:pswitch_a6b
:pswitch_a6b
:pswitch_ab1
:pswitch_ac3
.end packed-switch
.end method

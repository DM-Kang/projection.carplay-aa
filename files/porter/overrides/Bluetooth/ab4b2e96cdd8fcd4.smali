# Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->E(Landroid/bluetooth/BluetoothDevice;)Z (from ecohmcse_usa_v013_241127)
.method public E(Landroid/bluetooth/BluetoothDevice;)Z
.registers 5
const/4 v0, 0x0
sget-boolean v1, Lcom/mobis/config/MobisBuildFeature;->USE_BLUETOOTH_COMMERCIAL:Z
if-eqz v1, :cond_f
const-string v1, "btcmHfpConnect:: USE_BLUETOOTH_COMMERCIAL!!!! Reject request"
invoke-virtual {p0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->b(Ljava/lang/String;Landroid/content/Context;)V
:goto_e
return v0
:cond_f
invoke-direct {p0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->do()Z
move-result v1
if-eqz v1, :cond_1d
if-eqz p1, :cond_1d
invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v1
invoke-static {p0, v1}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->noHf(Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;Ljava/lang/String;)Z
move-result v1
if-nez v1, :cond_1d
iget-object v0, p0, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->hM:Lcom/broadcom/bt/hfdevice/BluetoothHfDevice;
invoke-virtual {v0, p1}, Lcom/broadcom/bt/hfdevice/BluetoothHfDevice;->connect(Landroid/bluetooth/BluetoothDevice;)Z
move-result v0
:cond_1d
new-instance v1, Ljava/lang/StringBuilder;
invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
const-string v2, "btcmHfpConnect: "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v1
const-string v2, ", "
invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
move-result-object v1
invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v1
invoke-virtual {p0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v2
invoke-static {v1, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Ljava/lang/String;Landroid/content/Context;)V
goto :goto_e
.end method

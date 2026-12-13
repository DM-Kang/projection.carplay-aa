# Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmSppConnect(Ljava/lang/String;)Z (from ecohmcse_usa_v013_241127)
.method public btcmSppConnect(Ljava/lang/String;)Z
.registers 8
const/16 v5, 0x1f4
const/4 v0, 0x0
if-nez p1, :cond_6
:cond_5
:goto_5
return v0
:cond_6
invoke-static {p1}, Lcom/broadcom/bt/service/btcmservice/Wlcp;->clearOff(Ljava/lang/String;)V
invoke-static {}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->nemListen()V
invoke-virtual {p0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->az(Ljava/lang/String;)V
sget-object v1, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->mAdapter:Landroid/bluetooth/BluetoothAdapter;
invoke-virtual {v1, p1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
move-result-object v2
if-eqz v2, :cond_5
invoke-direct {p0, v2}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->af(Landroid/bluetooth/BluetoothDevice;)Z
move-result v1
new-instance v3, Ljava/lang/StringBuilder;
invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
const-string v4, "btcmSppConnect :: device is "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v3
const-string v4, "vendor id = "
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v2}, Landroid/bluetooth/BluetoothDevice;->getVendor()I
move-result v4
invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v3
invoke-virtual {p0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v4
invoke-static {v3, v4}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Ljava/lang/String;Landroid/content/Context;)V
invoke-virtual {v2}, Landroid/bluetooth/BluetoothDevice;->getVendor()I
move-result v3
const/16 v4, 0x4c
if-eq v3, v4, :cond_68
invoke-virtual {p0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmGetHfpConnectedDevice()Landroid/bluetooth/BluetoothDevice;
move-result-object v3
if-eqz v3, :cond_58
invoke-virtual {v2, v3}, Landroid/bluetooth/BluetoothDevice;->equals(Ljava/lang/Object;)Z
move-result v3
if-nez v3, :cond_5
if-eqz v1, :cond_56
invoke-direct {p0, v2, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->o(Landroid/bluetooth/BluetoothDevice;I)V
:cond_56
move v0, v1
goto :goto_5
:cond_58
if-eqz v1, :cond_5f
invoke-direct {p0, v2, v5}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->o(Landroid/bluetooth/BluetoothDevice;I)V
move v0, v1
goto :goto_5
:cond_5f
invoke-virtual {v2}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;
move-result-object v0
invoke-virtual {p0, v0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->btcmOnlyHfpConnect(Ljava/lang/String;)Z
move-result v0
goto :goto_5
:cond_68
invoke-virtual {p0, p1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->au(Ljava/lang/String;)Z
move-result v0
goto :goto_5
.end method

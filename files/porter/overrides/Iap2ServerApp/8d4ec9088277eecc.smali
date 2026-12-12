# Lcom/tcc/iap2server/Iap2Service;->updateWirelessCarplayStatus(Ljava/lang/Object;)V (from hyundai_kor_v040_261103)
# ref patch: mMsgQueue is dA there (receiveConnect B(I) and receiveDisconnect C(I) put on it; w takes from it and sends Wi-Fi on 0xc)
.method private static updateWirelessCarplayStatus(Ljava/lang/Object;)V
.registers 10
const/4 v2, 0x0
const/4 v3, 0x0
const/4 v4, 0x0
const/4 v5, 0x0
const/4 v6, 0x0
const/4 v7, 0x0
const/4 v8, 0x0
new-instance v0, Lcom/tcc/iap2/Iap2NotiMsg;
check-cast p0, Landroid/os/Parcel;
invoke-direct {v0, p0}, Lcom/tcc/iap2/Iap2NotiMsg;-><init>(Landroid/os/Parcel;)V
invoke-static {v0}, Lcom/tcc/iap2server/Iap2Service;->setWirelessCarplayStatusMsg(Lcom/tcc/iap2/Iap2NotiMsg;)V
invoke-virtual {v0}, Lcom/tcc/iap2/Iap2NotiMsg;->getItemGroup()Lcom/tcc/iap2/Iap2NotiMsg$Iap2ObjGroup;
move-result-object v1
if-eqz v1, :np_cond_56
invoke-virtual {v1}, Lcom/tcc/iap2/Iap2NotiMsg$Iap2ObjGroup;->getItemCnt()I
move-result v2
:np_goto_1b
if-ge v3, v2, :np_cond_56
invoke-virtual {v1, v3}, Lcom/tcc/iap2/Iap2NotiMsg$Iap2ObjGroup;->getObjItem(I)Lcom/tcc/iap2/Iap2NotiMsg$Iap2ObjItem;
move-result-object v4
if-eqz v4, :np_cond_53
invoke-virtual {v4}, Lcom/tcc/iap2/Iap2NotiMsg$Iap2ObjItem;->getItemId()I
move-result v5
if-nez v5, :np_cond_53
invoke-virtual {v4}, Lcom/tcc/iap2/Iap2NotiMsg$Iap2ObjItem;->getItemIntArray()[I
move-result-object v6
if-eqz v6, :np_cond_56
array-length v5, v6
if-lez v5, :np_cond_56
const/4 v5, 0x0
aget v5, v6, v5
const/4 v7, 0x1
if-ne v5, v7, :cond_unavail
const-string v4, "Iap2Service"
const-string v8, "DeviceWirelessCarPlayStatus available, send Wi-Fi"
invoke-static {v4, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
:np_try_start_3f
const/4 v5, 0x0
const/16 v7, 0xc
const/4 v4, 0x0
const/4 v3, 0x0
invoke-static {v5, v7, v4, v3}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;
move-result-object v8
sget-object v4, Lcom/tcc/iap2server/Iap2Service;->mMsgQueue:Ljava/util/concurrent/BlockingQueue;
invoke-interface {v4, v8}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
:np_try_end_4d
.catch Ljava/lang/InterruptedException; {:np_try_start_3f .. :np_try_end_4d} :np_catch_4e
return-void
:np_catch_4e
move-exception v8
invoke-virtual {v8}, Ljava/lang/InterruptedException;->printStackTrace()V
return-void
:np_cond_53
add-int/lit8 v3, v3, 0x1
goto :np_goto_1b
:cond_unavail
const-string v4, "Iap2Service"
const-string v8, "DeviceWirelessCarPlayStatus unavailable, CarPlay idle"
invoke-static {v4, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
const-string v8, "com.nemesis.carplay.IDLE"
invoke-static {v8}, Lcom/tcc/iap2server/Iap2Service;->nemCpStatus(Ljava/lang/String;)V
:np_cond_56
return-void
.end method

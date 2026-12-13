# Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->ar(Ljava/lang/String;)Z (from ecohmcse_usa_v013_241127)
.method public ar(Ljava/lang/String;)Z
.registers 4
invoke-virtual {p0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->dK()Z
move-result v0
if-eqz v0, :cond_3a
if-eqz p1, :cond_3a
sget-object v0, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->mPPManager:Landroid/phoneprojection/PPManager;
if-eqz v0, :cond_3a
sget-object v0, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->mPPManager:Landroid/phoneprojection/PPManager;
invoke-virtual {v0}, Landroid/phoneprojection/PPManager;->getCPConnectedBTAddress()Ljava/lang/String;
move-result-object v0
if-eqz v0, :cond_3a
invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
move-result-object v0
invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
move-result v0
if-eqz v0, :cond_3a
new-instance v0, Ljava/lang/StringBuilder;
invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
const-string v1, "btcmIsSameCarPlayDevice: "
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
const-string v1, " is Same with CarPlay Device"
invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
invoke-virtual {p0}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->getApplicationContext()Landroid/content/Context;
move-result-object v1
invoke-static {v0, v1}, Lcom/broadcom/bt/service/btcmservice/HfDeviceBTCMService;->a(Ljava/lang/String;Landroid/content/Context;)V
const/4 v0, 0x1
:goto_39
return v0
:cond_3a
const/4 v0, 0x0
goto :goto_39
.end method

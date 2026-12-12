# Lcom/tcc/iap2server/Iap2Service;->OnSendWifiInformation()V (from hyundai_kor_v040_261103)
# stock's change: SSID/PSK from the hotspot config when ConnectivitySSID is empty, then the send log
.method private OnSendWifiInformation()V
.registers 11
const/4 v5, 0x2
const/4 v1, 0x1
const/4 v6, 0x0
const-string v0, "Iap2Service"
const-string v2, "OnSendWifiInformation start"
invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
:try_start_a
const-string v0, "wifi"
invoke-virtual {p0, v0}, Lcom/tcc/iap2server/Iap2Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
move-result-object v0
check-cast v0, Landroid/net/wifi/WifiManager;
if-eqz v0, :cond_b1
invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
move-result-object v2
const-string v3, "getWifiApConfiguration"
const/4 v4, 0x0
new-array v4, v4, [Ljava/lang/Class;
invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
move-result-object v2
const-string v3, "Iap2Service"
const-string v4, "start to get wifi information "
invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
if-eqz v2, :cond_a9
const/4 v3, 0x0
new-array v3, v3, [Ljava/lang/Object;
invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
move-result-object v0
check-cast v0, Landroid/net/wifi/WifiConfiguration;
if-eqz v0, :cond_a1
invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getAuthType()I
move-result v2
packed-switch v2, :pswitch_data_ba
move v5, v6
:goto_3d
const/4 v7, 0x0
iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->ConnectivitySSID:Ljava/lang/String;
if-eqz v1, :nem_np_cond_47
invoke-virtual {v1}, Ljava/lang/String;->length()I
move-result v2
if-nez v2, :nem_np_cond_58
:nem_np_cond_47
iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;
invoke-static {v1}, Lcom/tcc/iap2server/Iap2Service;->stripWifiSsid(Ljava/lang/String;)Ljava/lang/String;
move-result-object v1
if-eqz v1, :nem_np_cond_8b
invoke-virtual {v1}, Ljava/lang/String;->length()I
move-result v2
if-eqz v2, :nem_np_cond_8b
iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;
goto :nem_np_goto_5a
:nem_np_cond_58
iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->ConnectivityPSK:Ljava/lang/String;
:nem_np_goto_5a
const/4 v2, 0x0
const/4 v4, 0x0
if-eqz v3, :nem_np_cond_62
invoke-virtual {v3}, Ljava/lang/String;->length()I
move-result v4
:nem_np_cond_62
if-eqz v4, :nem_np_cond_65
const/4 v2, 0x1
:nem_np_cond_65
const/4 v4, 0x1
const/4 v6, 0x0
const-string v8, "OnSendWifiInformation send "
new-instance v9, Ljava/lang/StringBuilder;
invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V
invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v9
invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v9
invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v8
const-string v9, "Iap2Service"
invoke-static {v9, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
move-object v0, p0
invoke-virtual/range {v0 .. v7}, Lcom/tcc/iap2server/Iap2Service;->a(Ljava/lang/String;ZLjava/lang/String;ZIZI)Z
:try_end_48
.catch Ljava/lang/Exception; {:try_start_a .. :try_end_48} :catch_58
:goto_48
const-string v0, "Iap2Service"
const-string v1, "OnSendWifiInformation end"
invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
return-void
:nem_np_cond_8b
const-string v0, "Iap2Service"
const-string v1, "OnSendWifiInformation ConnectivitySSID empty"
invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
goto :goto_48
:pswitch_50
:try_start_50
const-string v1, "Iap2Service"
const-string v2, "Wifi Access Auth Type :  WPA_PSK"
invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
:try_end_57
.catch Ljava/lang/Exception; {:try_start_50 .. :try_end_57} :catch_58
goto :goto_3d
:catch_58
move-exception v0
const-string v1, "Iap2Service"
new-instance v2, Ljava/lang/StringBuilder;
invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
move-result-object v3
invoke-virtual {v3}, Ljava/lang/Class;->toString()Ljava/lang/String;
move-result-object v3
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
const-string v3, ""
invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
move-result-object v2
invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
move-result-object v0
invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
move-result-object v0
invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
goto :goto_48
:pswitch_7e
:try_start_7e
const-string v1, "Iap2Service"
const-string v2, "Wifi Access Auth Type :  WPA2_PSK"
invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
goto :goto_3d
:pswitch_86
const-string v2, "Iap2Service"
const-string v3, "Wifi Access Auth Type :  WPA_EAP"
invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
move v5, v1
goto :goto_3d
:pswitch_8f
const-string v1, "Iap2Service"
const-string v2, "Wifi Access Auth Type :  NONE"
invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
move v5, v6
goto :goto_3d
:pswitch_98
const-string v1, "Iap2Service"
const-string v2, "Wifi Access Auth Type :  IEEE8021X"
invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
move v5, v6
goto :goto_3d
:cond_a1
const-string v0, "Iap2Service"
const-string v1, "wifiConfiguration is null"
invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
goto :goto_48
:cond_a9
const-string v0, "Iap2Service"
const-string v1, "getWifiApConfigurationMethod is null"
invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
goto :goto_48
:cond_b1
const-string v0, "Iap2Service"
const-string v1, "wifiManager is null"
invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
:try_end_b8
.catch Ljava/lang/Exception; {:try_start_7e .. :try_end_b8} :catch_58
goto :goto_48
nop
:pswitch_data_ba
.packed-switch 0x0
:pswitch_8f
:pswitch_50
:pswitch_86
:pswitch_98
:pswitch_7e
.end packed-switch
.end method

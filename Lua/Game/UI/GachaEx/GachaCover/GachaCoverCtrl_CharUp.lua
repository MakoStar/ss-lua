local GachaCoverCtrl_CharUp = class("GachaCoverCtrl_CharUp", BaseCtrl)
local nExchangePoolId = 10166
local nExchangePageId = 4
GachaCoverCtrl_CharUp._mapNodeConfig = {
  root = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "Transform"
  },
  imgTimeBg = {},
  imgFirstTenShowBg = {},
  Guarantee = {},
  GuaranteeGet = {},
  imgGuaranteeHeadShow = {},
  imgGuaranteeHeadMask = {},
  imgGuaranteeBg = {},
  TMPCountDown = {sComponentName = "TMP_Text"},
  TMPRemianCount = {sComponentName = "TMP_Text"},
  TMPFirstTenTip = {sComponentName = "TMP_Text"},
  TMPGuaranteeRemianCount = {sComponentName = "TMP_Text"},
  TMPGuaranteeRemainTip = {sComponentName = "TMP_Text"},
  TMPFes = {
    sComponentName = "TMP_Text",
    sLanguageId = "Gacha_FesGacha"
  },
  TMPGuaranteeGetTip = {
    sComponentName = "TMP_Text",
    sLanguageId = "GachaCover_GuaranteeGetTip"
  },
  TMPGuaranteeGetOver = {
    sComponentName = "TMP_Text",
    sLanguageId = "GachaCover_GuaranteeGetOverTip"
  },
  btnCharIcon = {
    nCount = 2,
    sComponentName = "UIButton",
    callback = "OnBtnClick_ShowSlotCharDetail"
  },
  itemChar = {
    nCount = 2,
    sCtrlName = "Game.UI.TemplateEx.TemplateItemCtrl"
  },
  btnUpCharDetail = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_ShowCharUpMainDetail"
  },
  btnGuaranteeCanGet = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_GuaranteeGet"
  },
  imgGuaranteeCharHead = {sComponentName = "Image"},
  iconProprety = {sComponentName = "Image"},
  TMPNpcName = {sComponentName = "TMP_Text"},
  TMPRateUp = {
    sComponentName = "TMP_Text",
    sLanguageId = "Gacha_Cover_CharUpTitle"
  },
  btnEntranceGo = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_EntranceGo"
  },
  txtBtnEntranceGo = {
    sComponentName = "TMP_Text",
    sLanguageId = "Trial_Btn_GotoTrial"
  },
  imgFes = {}
}
GachaCoverCtrl_CharUp._mapEventConfig = {
  GachaGuaranteeReceived = "OnEvent_GachaGuaranteeReceived",
  [EventId.CoinResChange] = "RefreshExchangeCount"
}

function GachaCoverCtrl_CharUp:ParsePrefab(goCover)
  local trThirdSlot = goCover and goCover.transform:Find("----SafeAreaRoot----/grpSpecialChrRateUpPanel/grpCharicon/btnCharIcon3/AnimRoot/itemChar3")
  if trThirdSlot and self._mapNodeConfig.btnCharIcon.nCount == 2 then
    self._mapNodeConfig = clone(self._mapNodeConfig)
    self._mapNodeConfig.btnCharIcon.nCount = 3
    self._mapNodeConfig.itemChar.nCount = 3
  end
  BaseCtrl.ParsePrefab(self, goCover)
end

function GachaCoverCtrl_CharUp:Awake()
  local trExchange = self._mapNode.root:Find("btn_Exchange")
  if trExchange then
    local trContent = trExchange:Find("AnimRoot")
    self.btnExchange = trExchange:GetComponent("UIButton")
    self.txtExchange = trContent:Find("txt_Exchange"):GetComponent(typeof(CS.TMPro.TMP_Text))
    self.txtExchangeNum = trContent:Find("txt_ExchangeNum"):GetComponent(typeof(CS.TMPro.TMP_Text))
    self.imgExchange = trContent:Find("imgBg/iconRing"):GetComponent("Image")
    
    function self.onExchangeClick()
      if not PlayerData.Gacha:CheckPoolOpen(self.nId) then
        EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Activity_End_Notice"))
        return
      end
      EventManager.Hit(EventId.OpenPanel, PanelId.Mall, AllEnum.MallToggle.Shop, nExchangePageId)
    end
  end
end

function GachaCoverCtrl_CharUp:FadeIn()
end

function GachaCoverCtrl_CharUp:FadeOut()
end

function GachaCoverCtrl_CharUp:OnEnable()
  if self.btnExchange then
    self.btnExchange.onClick:AddListener(self.onExchangeClick)
    self:RefreshExchangeCount()
  end
  local trDetail = self._mapNode.imgGuaranteeBg.transform:Find("btnSpecialUpCharDetail")
  if trDetail then
    self._btnSpecialUpCharDetail = trDetail:GetComponent("UIButton")
    
    function self._onSpecialDetailClick()
      EventManager.Hit(EventId.OpenPanel, PanelId.SpecialCharConsumablePanel, false, self.nId)
    end
    
    self._btnSpecialUpCharDetail.onClick:AddListener(self._onSpecialDetailClick)
  end
  local btnDetail1, btnDetail2, btnDetail3, btnDetail4
  
  local function func_MarkAllNode(trRoot)
    local nChildCount = trRoot.childCount - 1
    for i = 0, nChildCount do
      local trChild = trRoot:GetChild(i)
      if trChild.name == "btnDetail1" then
        btnDetail1 = trChild
      end
      if trChild.name == "btnDetail2" then
        btnDetail2 = trChild
      end
      if trChild.name == "btnDetail3" then
        btnDetail3 = trChild
      end
      if trChild.name == "btnDetail4" then
        btnDetail4 = trChild
      end
      if trChild.childCount > 0 then
        func_MarkAllNode(trChild)
      end
    end
  end
  
  func_MarkAllNode(self._mapNode.root)
  
  local function callback1()
    EventManager.Hit("GachaPoolDetail", 1)
  end
  
  local function callback2()
    EventManager.Hit("GachaPoolDetail", 2)
  end
  
  local function callback3()
    EventManager.Hit("GachaPoolDetail", 3)
  end
  
  local function callback4()
    EventManager.Hit("GachaPoolDetail", 4)
  end
  
  if btnDetail1 ~= nil then
    local btn = btnDetail1:GetComponent("UIButton")
    if btn ~= nil then
      btn.onClick:AddListener(callback1)
    end
  end
  if btnDetail2 ~= nil then
    local btn = btnDetail2:GetComponent("UIButton")
    if btn ~= nil then
      btn.onClick:AddListener(callback2)
    end
  end
  if btnDetail3 ~= nil then
    local btn = btnDetail3:GetComponent("UIButton")
    if btn ~= nil then
      btn.onClick:AddListener(callback3)
    end
  end
  if btnDetail4 ~= nil then
    local btn = btnDetail4:GetComponent("UIButton")
    if btn ~= nil then
      btn.onClick:AddListener(callback4)
    end
  end
  self.tbMainCharId = {}
  self.tbSlotCharId = {}
end

function GachaCoverCtrl_CharUp:OnDisable()
  if self.btnExchange then
    self.btnExchange.onClick:RemoveListener(self.onExchangeClick)
  end
  if self._btnSpecialUpCharDetail then
    self._btnSpecialUpCharDetail.onClick:RemoveListener(self._onSpecialDetailClick)
    self._btnSpecialUpCharDetail = nil
    self._onSpecialDetailClick = nil
  end
end

function GachaCoverCtrl_CharUp:OnDestroy()
end

function GachaCoverCtrl_CharUp:OnRelease()
end

function GachaCoverCtrl_CharUp:PlayInAnim()
  local anim = self.gameObject.transform:GetComponent("Animator")
  anim:SetTrigger("tIn")
end

function GachaCoverCtrl_CharUp:SetCover(nId)
  self.nId = nId
  if self.btnExchange then
    local mapPage = nId == nExchangePoolId and ConfigTable.GetData("MallShopPage", nExchangePageId)
    local nCoinId = mapPage and mapPage.ShopCoin[1]
    self.btnExchange.gameObject:SetActive(not not nCoinId)
    if nCoinId and self.nExchangeCoinId ~= nCoinId then
      self:SetPngSprite(self.imgExchange, ConfigTable.GetData_Item(nCoinId).Icon)
      local sTitleId = DataTable.UIText.GachaCover_GoExchange and "GachaCover_GoExchange" or "ExchangeShop"
      NovaAPI.SetTMPText(self.txtExchange, ConfigTable.GetUIText(sTitleId))
    end
    self.nExchangeCoinId = nCoinId
    self:RefreshExchangeCount()
  end
  self.tbMainCharId = {}
  self.tbSlotCharId = {}
  local nAupMissing = PlayerData.Gacha:GetAupMissTimesById(nId)
  local bFirstTenReward = PlayerData.Gacha:GetRecvFirstTenReward(nId)
  local mapGachaData = ConfigTable.GetData("Gacha", nId)
  if mapGachaData ~= nil then
    self._mapNode.imgFes:SetActive(mapGachaData.GachaType == 8 or mapGachaData.GachaType == 9)
    local nStorage = mapGachaData.StorageId
    local mapStorage = ConfigTable.GetData("GachaStorage", nStorage)
    local nRewardCount = 0
    if mapStorage ~= nil then
      local nMaxMissing = mapStorage.AUpGuaranteeTimes
      local nSum = nMaxMissing - nAupMissing
      local text = orderedFormat(ConfigTable.GetUIText("GachaCover_RemainCount"), nSum)
      local mapReward = decodeJson(mapStorage.GiveItems)
      if mapReward ~= nil then
        for _, nCount in pairs(mapReward) do
          nRewardCount = tonumber(nCount) or 0
        end
      end
      NovaAPI.SetTMPText(self._mapNode.TMPRemianCount, text)
    end
    if bFirstTenReward then
      self._mapNode.imgFirstTenShowBg:SetActive(true)
      local text = orderedFormat(ConfigTable.GetUIText("GachaCover_OneRewardTip"), nRewardCount)
      NovaAPI.SetTMPText(self._mapNode.TMPFirstTenTip, text)
    else
      self._mapNode.imgFirstTenShowBg:SetActive(true)
      local text = orderedFormat(ConfigTable.GetUIText("GachaCover_FirstTenTip"), nRewardCount * 10 * mapGachaData.FirstTenShow, mapGachaData.FirstTenShow)
      NovaAPI.SetTMPText(self._mapNode.TMPFirstTenTip, text)
    end
    local sTimeStr = mapGachaData.EndTime
    if sTimeStr ~= "" then
      self._mapNode.imgTimeBg:SetActive(true)
      local nEndTime = CS.ClientManager.Instance:ISO8601StrToTimeStamp(sTimeStr)
      local curTime = CS.ClientManager.Instance.serverTimeStamp
      local remainTime = nEndTime - curTime
      if 86400 <= remainTime then
        local day = math.floor(remainTime / 86400)
        local hour = math.floor((remainTime - day * 86400) / 3600)
        if hour == 0 then
          day = day - 1
          hour = 24
        end
        sTimeStr = orderedFormat(ConfigTable.GetUIText("Energy_LeftTime_Day"), day, hour)
      elseif 3600 <= remainTime then
        local hour = math.floor(remainTime / 3600)
        local min = math.floor((remainTime - hour * 3600) / 60)
        if min == 0 then
          hour = hour - 1
          min = 60
        end
        sTimeStr = orderedFormat(ConfigTable.GetUIText("Energy_LeftTime_Hour"), hour, min)
      else
        sTimeStr = ConfigTable.GetUIText("Energy_LeftTime_LessThenHour")
      end
      local text = orderedFormat(ConfigTable.GetUIText("GachaCover_TimeCountDown"), sTimeStr)
      NovaAPI.SetTMPText(self._mapNode.TMPCountDown, text)
    else
      self._mapNode.imgTimeBg:SetActive(false)
    end
    local mapPkgData = ConfigTable.Get("GachaPkg")
    local nHistoryPkgId = mapGachaData.AHistoryUpTypePKg or 0
    local nHistoryCharId
    if mapPkgData ~= nil then
      ForEachTableLine(mapPkgData, function(mapData)
        if 0 < nHistoryPkgId and mapData.PkgId == nHistoryPkgId and 0 < mapData.Weight and not nHistoryCharId then
          nHistoryCharId = mapData.GoodsId
        end
        if mapData.PkgId == mapGachaData.ATypeUpPkg then
          table.insert(self.tbMainCharId, mapData.GoodsId)
        elseif mapData.PkgId == mapGachaData.BTypeUpPkg and #self.tbSlotCharId < 2 then
          table.insert(self.tbSlotCharId, mapData.GoodsId)
        end
      end)
    end
    self:RefreshGuaranteeReward()
    if self._mapNode.btnCharIcon[3] then
      if nHistoryCharId then
        table.insert(self.tbSlotCharId, 1, nHistoryCharId)
      end
      self._mapNode.btnCharIcon[3].gameObject:SetActive(self.tbSlotCharId[3] ~= nil)
    end
    for i, item in ipairs(self._mapNode.itemChar) do
      item:SetItem(self.tbSlotCharId[i])
    end
    local nUpChar = self.tbMainCharId[1]
    if nUpChar ~= nil then
      do
        local mapCfgData_Char = ConfigTable.GetData_Character(nUpChar)
        local mapCfgData_Item = ConfigTable.GetData_Item(nUpChar)
        if mapCfgData_Item ~= nil then
          local sTitle = orderedFormat(ConfigTable.GetUIText("Gacha_Cover_UpItemTitle") or "", mapCfgData_Item.Title)
          NovaAPI.SetTMPText(self._mapNode.TMPNpcName, sTitle)
        end
        if mapCfgData_Char ~= nil then
          self:SetAtlasSprite(self._mapNode.iconProprety, "12_rare", AllEnum.Star_Element[mapCfgData_Char.EET].icon)
        end
        return
      end
    end
  end
end

function GachaCoverCtrl_CharUp:EnableCover()
end

function GachaCoverCtrl_CharUp:DisableCover()
end

function GachaCoverCtrl_CharUp:RefreshGuaranteeReward()
  self._mapNode.imgGuaranteeBg:SetActive(false)
  self._mapNode.Guarantee:SetActive(false)
  self._mapNode.GuaranteeGet:SetActive(false)
  self._mapNode.imgGuaranteeHeadShow:SetActive(false)
  self._mapNode.imgGuaranteeHeadMask:SetActive(false)
  self._mapNode.btnGuaranteeCanGet.gameObject:SetActive(false)
  local bGuaranteeReward = PlayerData.Gacha:GetRecvGuaranteeReward(self.nId)
  local nGachaTotalTimes = PlayerData.Gacha:GetGachaTotalTimes(self.nId)
  local mapGachaData = ConfigTable.GetData("Gacha", self.nId)
  self._bSelectGuarantee = mapGachaData ~= nil and next(decodeJson(mapGachaData.GuaranteePreferred)) ~= nil
  if self._btnSpecialUpCharDetail then
    self._btnSpecialUpCharDetail.gameObject:SetActive(self._bSelectGuarantee and not bGuaranteeReward and nGachaTotalTimes < mapGachaData.GuaranteeTimes)
  end
  if not mapGachaData then
    return
  end
  local mapCfg = mapGachaData.GuaranteeTid > 0 and ConfigTable.GetData_Item(mapGachaData.GuaranteeTid)
  if not mapCfg and not self._bSelectGuarantee then
    return
  end
  if mapCfg and mapCfg.Type == GameEnum.itemType.Disc then
    self:SetPngSprite(self._mapNode.imgGuaranteeCharHead, mapCfg.Icon .. AllEnum.OutfitIconSurfix.Item)
  elseif mapCfg and mapCfg.Type == GameEnum.itemType.CharacterSkin then
    local mapCfgData_Skin = ConfigTable.GetData_CharacterSkin(mapGachaData.GuaranteeTid)
    self:SetPngSprite(self._mapNode.imgGuaranteeCharHead, mapCfgData_Skin.Icon, AllEnum.CharHeadIconSurfix.S)
  else
    local nCharId
    if mapCfg and mapCfg.Type == GameEnum.itemType.Char then
      nCharId = mapGachaData.GuaranteeTid
    elseif self._bSelectGuarantee then
      nCharId = self.tbMainCharId[1]
    end
    local mapChar = nCharId and ConfigTable.GetData_Character(nCharId)
    local mapSkin = mapChar and ConfigTable.GetData_CharacterSkin(mapChar.DefaultSkinId)
    if mapSkin then
      self:SetPngSprite(self._mapNode.imgGuaranteeCharHead, mapSkin.Icon, AllEnum.CharHeadIconSurfix.S)
    end
  end
  self._mapNode.imgGuaranteeBg:SetActive(true)
  if bGuaranteeReward then
    self._mapNode.GuaranteeGet:SetActive(true)
    self._mapNode.imgGuaranteeHeadMask:SetActive(true)
  elseif nGachaTotalTimes >= mapGachaData.GuaranteeTimes then
    self._mapNode.btnGuaranteeCanGet.gameObject:SetActive(true)
    self._mapNode.imgGuaranteeHeadShow:SetActive(true)
  else
    self._mapNode.Guarantee:SetActive(true)
    local sTipId = self._bSelectGuarantee and "GachaCover_GuaranteeRemainTip_Return" or "GachaCover_GuaranteeRemainTip"
    NovaAPI.SetTMPText(self._mapNode.TMPGuaranteeRemainTip, ConfigTable.GetUIText(sTipId))
    local text = orderedFormat(ConfigTable.GetUIText("GachaCover_GuaranteeRemainCount"), mapGachaData.GuaranteeTimes - nGachaTotalTimes)
    NovaAPI.SetTMPText(self._mapNode.TMPGuaranteeRemianCount, text)
  end
end

function GachaCoverCtrl_CharUp:OnBtnClick_ShowCharUpMainDetail()
  if #self.tbMainCharId < 1 then
    return
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.CharBgTrialPanel, PanelId.CharInfoTrial, self.tbMainCharId[1], self.tbMainCharId, true)
end

function GachaCoverCtrl_CharUp:OnBtnClick_ShowSlotCharDetail(btn, nIdx)
  if self.tbSlotCharId[nIdx] == nil then
    return
  end
  local nDetailCharId = self.tbSlotCharId[nIdx]
  EventManager.Hit(EventId.OpenPanel, PanelId.CharBgTrialPanel, PanelId.CharInfoTrial, nDetailCharId)
end

function GachaCoverCtrl_CharUp:OnEvent_GachaGuaranteeReceived(nPoolId)
  if self.nId == nPoolId then
    self:RefreshGuaranteeReward()
  end
end

function GachaCoverCtrl_CharUp:OnBtnClick_GuaranteeGet()
  if self._bSelectGuarantee then
    EventManager.Hit(EventId.OpenPanel, PanelId.SpecialCharConsumablePanel, true, self.nId)
    return
  end
  
  local function GachaCallback(mapData)
    self:RefreshGuaranteeReward()
    UTILS.OpenReceiveByChangeInfo(mapData)
  end
  
  PlayerData.Gacha:SendGachaGuaranteeRewardReq(self.nId, GachaCallback)
end

function GachaCoverCtrl_CharUp:OnBtnClick_EntranceGo()
  EventManager.Hit("OnBtnClickGachaCoverEntranceGo")
end

function GachaCoverCtrl_CharUp:RefreshExchangeCount(nChangedId)
  if self.nExchangeCoinId and (not nChangedId or nChangedId == self.nExchangeCoinId) then
    local nCount = PlayerData.Item:GetItemCountByID(self.nExchangeCoinId)
    NovaAPI.SetTMPText(self.txtExchangeNum, "x" .. nCount)
  end
end

return GachaCoverCtrl_CharUp

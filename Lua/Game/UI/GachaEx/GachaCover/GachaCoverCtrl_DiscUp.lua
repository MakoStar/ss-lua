local GachaCoverCtrl_DiscUp = class("GachaCoverCtrl_DiscUp", BaseCtrl)
local nExchangePoolId = 20166
local nExchangePageId = 5
GachaCoverCtrl_DiscUp._mapNodeConfig = {
  root = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "Transform"
  },
  imgTimeBg = {},
  TMPFes = {
    sComponentName = "TMP_Text",
    sLanguageId = "Gacha_FesGacha"
  },
  TMPCountDown = {sComponentName = "TMP_Text"},
  TMPRemianCount = {sComponentName = "TMP_Text"},
  btnUpDiscDetail = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_ShowDiscUpMainDetail"
  },
  imgOutfit = {sComponentName = "Image", nCount = 3},
  iconProprety = {sComponentName = "Image"},
  TMPNpcName = {sComponentName = "TMP_Text"},
  TMPRateUp = {
    sComponentName = "TMP_Text",
    sLanguageId = "Gacha_Cover_DiscUpTitle"
  },
  imgFes = {}
}
GachaCoverCtrl_DiscUp._mapEventConfig = {
  [EventId.CoinResChange] = "RefreshExchangeCount"
}

function GachaCoverCtrl_DiscUp:Awake()
  local trFourthSlot = self._mapNode.imgOutfit[2].transform.parent:Find("imgOutfit4")
  if trFourthSlot then
    self.imgOutfit4 = trFourthSlot:GetComponent("Image")
  end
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

function GachaCoverCtrl_DiscUp:FadeIn()
end

function GachaCoverCtrl_DiscUp:FadeOut()
end

function GachaCoverCtrl_DiscUp:OnEnable()
  if self.btnExchange then
    self.btnExchange.onClick:AddListener(self.onExchangeClick)
    self:RefreshExchangeCount()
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
end

function GachaCoverCtrl_DiscUp:OnDisable()
  if self.btnExchange then
    self.btnExchange.onClick:RemoveListener(self.onExchangeClick)
  end
end

function GachaCoverCtrl_DiscUp:OnDestroy()
end

function GachaCoverCtrl_DiscUp:OnRelease()
end

function GachaCoverCtrl_DiscUp:PlayInAnim()
  local anim = self.gameObject.transform:GetComponent("Animator")
  anim:SetTrigger("tIn")
end

function GachaCoverCtrl_DiscUp:SetCover(nId)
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
  local nAupMissing = PlayerData.Gacha:GetAupMissTimesById(nId)
  local mapGachaData = ConfigTable.GetData("Gacha", nId)
  if mapGachaData ~= nil then
    self._mapNode.imgFes:SetActive(mapGachaData.GachaType == 8 or mapGachaData.GachaType == 9)
    local nStorage = mapGachaData.StorageId
    local mapStorage = ConfigTable.GetData("GachaStorage", nStorage)
    if mapStorage ~= nil then
      local nMaxMissing = mapStorage.AUpGuaranteeTimes
      local nSum = nMaxMissing - nAupMissing
      local text = orderedFormat(ConfigTable.GetUIText("GachaCover_DiscRemainCount"), nSum)
      NovaAPI.SetTMPText(self._mapNode.TMPRemianCount, text)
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
    local nHistoryDiscId
    local tbSubDiscId = {}
    self.nMainDiscId = nil
    if mapPkgData then
      ForEachTableLine(mapPkgData, function(mapData)
        if mapData.PkgId == mapGachaData.ATypeUpPkg then
          self.nMainDiscId = self.nMainDiscId or mapData.GoodsId
        elseif mapData.PkgId == mapGachaData.BTypeUpPkg then
          table.insert(tbSubDiscId, mapData.GoodsId)
        end
        if 0 < nHistoryPkgId and mapData.PkgId == nHistoryPkgId and 0 < mapData.Weight then
          nHistoryDiscId = nHistoryDiscId or mapData.GoodsId
        end
      end)
    end
    local tbOutfit = self._mapNode.imgOutfit
    self:SetDiscSlot(tbOutfit[2], self.nMainDiscId)
    if self.imgOutfit4 and nHistoryDiscId then
      self:SetDiscSlot(tbOutfit[1], nHistoryDiscId)
      self:SetDiscSlot(tbOutfit[3], tbSubDiscId[1])
      self:SetDiscSlot(self.imgOutfit4, tbSubDiscId[2])
    else
      self:SetDiscSlot(tbOutfit[1], tbSubDiscId[1])
      self:SetDiscSlot(tbOutfit[3], tbSubDiscId[2])
      if self.imgOutfit4 then
        self.imgOutfit4.gameObject:SetActive(false)
      end
    end
  end
end

function GachaCoverCtrl_DiscUp:SetDiscSlot(imgOutfit, nDiscId)
  local mapItem = nDiscId and ConfigTable.GetData_Item(nDiscId)
  local mapDisc = nDiscId and ConfigTable.GetData("Disc", nDiscId)
  imgOutfit.gameObject:SetActive(mapItem ~= nil and mapDisc ~= nil)
  if not mapItem or not mapDisc then
    return
  end
  self:SetPngSprite(imgOutfit, mapItem.Icon .. AllEnum.OutfitIconSurfix.Item)
  local imgProperty = imgOutfit.transform:Find("imgProperty"):GetComponent("Image")
  self:SetAtlasSprite(imgProperty, "12_rare", AllEnum.ElementIconType.Icon .. mapDisc.EET)
  local imgStar = imgOutfit.transform:Find("imgRare"):GetComponent("Image")
  self:SetSprite_FrameColor(imgStar, mapItem.Rarity, AllEnum.FrameType_New.Text)
  if imgOutfit == self._mapNode.imgOutfit[2] then
    local sTitle = orderedFormat(ConfigTable.GetUIText("Gacha_Cover_UpItemTitle") or "", mapItem.Title)
    NovaAPI.SetTMPText(self._mapNode.TMPNpcName, sTitle)
    self:SetAtlasSprite(self._mapNode.iconProprety, "12_rare", AllEnum.Star_Element[mapDisc.EET].icon)
  end
end

function GachaCoverCtrl_DiscUp:EnableCover()
end

function GachaCoverCtrl_DiscUp:DisableCover()
end

function GachaCoverCtrl_DiscUp:OnBtnClick_ShowDiscUpMainDetail()
  if not self.nMainDiscId then
    return
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.DiscSample, self.nMainDiscId)
end

function GachaCoverCtrl_DiscUp:RefreshExchangeCount(nChangedId)
  if self.nExchangeCoinId and (not nChangedId or nChangedId == self.nExchangeCoinId) then
    local nCount = PlayerData.Item:GetItemCountByID(self.nExchangeCoinId)
    NovaAPI.SetTMPText(self.txtExchangeNum, "x" .. nCount)
  end
end

return GachaCoverCtrl_DiscUp

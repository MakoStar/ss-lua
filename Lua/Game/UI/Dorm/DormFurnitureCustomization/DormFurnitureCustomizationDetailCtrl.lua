local DormFurnitureCustomizationDetailCtrl = class("DormFurnitureCustomizationDetailCtrl", BaseCtrl)
DormFurnitureCustomizationDetailCtrl._mapNodeConfig = {
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Dorm_CustomizationTitle"
  },
  txtBtnConfirm = {
    sComponentName = "TMP_Text",
    sLanguageId = "DormCustomization_DetailConfirm"
  },
  imgHeadPic = {sComponentName = "Image"},
  imgIconMark = {},
  imgHeadBg = {},
  txtCoinCountDetail = {sComponentName = "TMP_Text"},
  imgCoinIconDetail = {sComponentName = "Image"},
  txt_tipsRewardNum = {sComponentName = "TMP_Text"},
  imgDetailIcon = {sComponentName = "Image"},
  txt_ItemTitle = {sComponentName = "TMP_Text"},
  txt_FurnitureCollect = {sComponentName = "TMP_Text"},
  txt_SubTitle = {sComponentName = "TMP_Text"},
  txt_ItemDetail = {sComponentName = "TMP_Text"},
  txt_ItemNum = {sComponentName = "TMP_Text"},
  txt_ItemDesc = {sComponentName = "TMP_Text"},
  tipsReward = {},
  goCoinDetailConfirm = {},
  txt_Composite = {sComponentName = "TMP_Text"},
  txt_CompositeNum = {sComponentName = "TMP_Text"},
  btnConfirm = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Confirm"
  },
  btnsnapshot = {
    sNodeName = "snapshot",
    sComponentName = "Button",
    callback = "OnBtnClick_Close"
  },
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  rtFurnitureDetail = {},
  snapshot = {},
  btnReduceCount = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Reduce"
  },
  btnAddCount = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Add"
  },
  btnReduceGray = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_ReduceGray"
  },
  btnAddGray = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_AddGray"
  },
  imgCountSlider = {
    sComponentName = "Slider",
    callback = "OnSliderValueChange"
  },
  goCoinTopDetail = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_CoinTop"
  },
  iconRootDetail = {
    sNodeName = "imgIconTopDetail",
    sComponentName = "Image"
  },
  txtCountTopDetail = {sComponentName = "TMP_Text"},
  txt_furnitureLimit = {
    sComponentName = "TMP_Text",
    sLanguageId = "DormCustomization_BreakKeepOne"
  }
}
DormFurnitureCustomizationDetailCtrl._mapEventConfig = {
  [EventId.CoinResChange] = "OnEvent_CoinResChange"
}
DormFurnitureCustomizationDetailCtrl._mapRedDotConfig = {}

function DormFurnitureCustomizationDetailCtrl:Awake()
  self.gameObject:SetActive(false)
  self.nCoinId = ConfigTable.GetConfigNumber("DormFurnitureBuildDisItemId")
  self.nMaxFurnitureCount = ConfigTable.GetConfigNumber("DormFurnitureHaveLimit")
  self.nCurCoinCount = PlayerData.Item:GetItemCountByID(self.nCoinId)
  self.nMaxCount = 0
  self.nCurSelectCount = 0
  self.nCraftingCount = 0
end

function DormFurnitureCustomizationDetailCtrl:FadeIn()
end

function DormFurnitureCustomizationDetailCtrl:FadeOut()
end

function DormFurnitureCustomizationDetailCtrl:OnEnable()
  self:SetSprite_Coin(self._mapNode.imgCoinIconDetail, self.nCoinId)
  local sLanguage = "ItemStype_" .. GameEnum.itemStype.DormFurniture
  NovaAPI.SetTMPText(self._mapNode.txt_SubTitle, ConfigTable.GetUIText(sLanguage) or "")
  self.animator = self._mapNode.rtFurnitureDetail.gameObject:GetComponent("Animator")
end

function DormFurnitureCustomizationDetailCtrl:OnDisable()
end

function DormFurnitureCustomizationDetailCtrl:OnDestroy()
end

function DormFurnitureCustomizationDetailCtrl:OnRelease()
end

function DormFurnitureCustomizationDetailCtrl:OpenPanel(nState, nFurnitureId, nCurCount, nFreeCount)
  self.nState = nState
  self.nFurnitrueId = nFurnitureId
  self.nCurCount = nCurCount
  self.nFreeCount = nFreeCount
  self.nCurCoinCount = PlayerData.Item:GetItemCountByID(self.nCoinId)
  self.mapFurnitureItemCfg = ConfigTable.GetData_Item(nFurnitureId)
  self.mapFurnitureCfg = ConfigTable.GetData("DormFurniture", nFurnitureId)
  local bLimit
  if nState == 1 then
    bLimit = nCurCount >= self.nMaxFurnitureCount
  else
    bLimit = math.min(nFreeCount, nCurCount - 1) <= 0
  end
  self._mapNode.tipsReward:SetActive(nState ~= 1 and not bLimit)
  self._mapNode.goCoinDetailConfirm:SetActive(nState == 1 and not bLimit)
  self._mapNode.txt_furnitureLimit.gameObject:SetActive(bLimit)
  self._mapNode.btnConfirm.gameObject:SetActive(not bLimit)
  local sConfirmLangId = nState == 1 and "DormCustomization_DetailConfirm" or "DormCustomization_DetailConfirm2"
  NovaAPI.SetTMPText(self._mapNode.txtBtnConfirm, ConfigTable.GetUIText(sConfirmLangId))
  self:SetSprite_Coin(self._mapNode.iconRootDetail, self.nCoinId)
  self:OnEvent_CoinResChange()
  self.gameObject:SetActive(true)
  
  local function wait()
    self._mapNode.rtFurnitureDetail:SetActive(false)
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    NovaAPI.UIEffectSnapShotCapture(self._mapNode.snapshot.gameObject)
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    self._mapNode.rtFurnitureDetail:SetActive(true)
    self:RefreshPanel()
    self.animator:Play("t_window_04_t_in")
  end
  
  cs_coroutine.start(wait)
end

function DormFurnitureCustomizationDetailCtrl:RefreshPanel()
  local sCount = orderedFormat(ConfigTable.GetUIText("DormCustomization_ItemCountTitle"), self.nCurCount)
  NovaAPI.SetTMPText(self._mapNode.txt_ItemDetail, sCount)
  NovaAPI.SetTMPText(self._mapNode.txt_ItemTitle, self.mapFurnitureItemCfg.Title)
  NovaAPI.SetTMPText(self._mapNode.txt_ItemDesc, self.mapFurnitureItemCfg.Literary)
  NovaAPI.SetTMPText(self._mapNode.txt_ItemNum, self.mapFurnitureItemCfg.Desc)
  NovaAPI.SetTMPText(self._mapNode.txt_FurnitureCollect, self.mapFurnitureCfg.CollectionValue)
  self:SetPngSprite(self._mapNode.imgDetailIcon, self.mapFurnitureItemCfg.Icon)
  if self.mapFurnitureCfg.ActorSD_Id > 0 then
    if self.mapFurnitureCfg.ActorSD_Id == 1 then
      local bIsMale = PlayerData.Base:GetPlayerSex() == true
      local nSkinId = bIsMale and PlayerData.PlayerDormData:GetDormCharSkin(9101) or PlayerData.PlayerDormData:GetDormCharSkin(9100)
      local mapCharSkin = ConfigTable.GetData("DormRoleSkin", nSkinId)
      if mapCharSkin ~= nil then
        self:SetPngSprite(self._mapNode.imgHeadPic, mapCharSkin.Icon .. AllEnum.CharHeadIconSurfix.S)
      end
    else
      local nCharSkinId = PlayerData.PlayerDormData:GetDormCharSkin(self.mapFurnitureCfg.ActorSD_Id)
      local mapCharSkin = ConfigTable.GetData("DormRoleSkin", nCharSkinId)
      if mapCharSkin ~= nil then
        self:SetPngSprite(self._mapNode.imgHeadPic, mapCharSkin.Icon .. AllEnum.CharHeadIconSurfix.S)
      end
    end
    self._mapNode.imgIconMark:SetActive(true)
    self._mapNode.imgHeadBg:SetActive(true)
  else
    self._mapNode.imgIconMark:SetActive(false)
    self._mapNode.imgHeadBg:SetActive(false)
  end
  local nMaxCount
  if self.nState == 1 then
    nMaxCount = self.nMaxFurnitureCount - self.nCurCount
    NovaAPI.SetTMPText(self._mapNode.txt_Composite, ConfigTable.GetUIText("Dorm_FurnitureCustomization_Title3"))
  else
    nMaxCount = math.min(self.nFreeCount, self.nCurCount - 1)
    NovaAPI.SetTMPText(self._mapNode.txt_Composite, ConfigTable.GetUIText("Dorm_FurnitureCustomization_Title2"))
  end
  nMaxCount = math.max(nMaxCount, 0)
  if nMaxCount <= 1 then
    NovaAPI.SetSliderMinValue(self._mapNode.imgCountSlider, 0)
    NovaAPI.SetSliderMaxValue(self._mapNode.imgCountSlider, 1)
  else
    NovaAPI.SetSliderMinValue(self._mapNode.imgCountSlider, 1)
    NovaAPI.SetSliderMaxValue(self._mapNode.imgCountSlider, nMaxCount)
  end
  self.nMaxCount = nMaxCount
  self.nMinCount = 1
  self.nCraftingCount = math.max(0, math.min(self.nMinCount, self.nMaxCount))
  NovaAPI.SetSliderValue(self._mapNode.imgCountSlider, self.nCraftingCount)
  self:RefreshCraftingCount()
end

function DormFurnitureCustomizationDetailCtrl:RefreshCraftingCount()
  NovaAPI.SetTMPText(self._mapNode.txt_CompositeNum, math.max(self.nCraftingCount, 1))
  if self.nState == 1 then
    local nCurCount = PlayerData.Item:GetItemCountByID(self.nCoinId)
    local nTotalCount = self.nCraftingCount * self.mapFurnitureCfg.BuildPrice
    local sStr
    if nCurCount < nTotalCount then
      sStr = orderedFormat("<color=#fa4e6c>{0}</color>", nTotalCount)
    else
      sStr = tostring(nTotalCount)
    end
    NovaAPI.SetTMPText(self._mapNode.txtCoinCountDetail, sStr)
  else
    local sStr = orderedFormat(ConfigTable.GetUIText("Dorm_FurnitureCustomization_Title1"), self.nCoinId, self.nCraftingCount * self.mapFurnitureCfg.DisPrice)
    NovaAPI.SetTMPText(self._mapNode.txt_tipsRewardNum, sStr)
  end
  self:RefreshCountBtnState()
end

function DormFurnitureCustomizationDetailCtrl:RefreshCountBtnState()
  local bReachMax = self.nCraftingCount >= self.nMaxCount
  local bReachMin = self.nCraftingCount <= (self.nMinCount or 0)
  self._mapNode.btnAddCount.gameObject:SetActive(not bReachMax)
  self._mapNode.btnAddGray.gameObject:SetActive(bReachMax)
  self._mapNode.btnReduceCount.gameObject:SetActive(not bReachMin)
  self._mapNode.btnReduceGray.gameObject:SetActive(bReachMin)
end

function DormFurnitureCustomizationDetailCtrl:OnBtnClick_Confirm()
  if self.nCraftingCount <= 0 then
    return
  end
  
  local function confirmCallback()
    EventManager.Hit("DormFurnitureCustomizationDetailConfirm", self.nState, self.nFurnitrueId, self.nCraftingCount)
  end
  
  if self.nState ~= 1 then
    local nCount = self.nCraftingCount
    local sName = self.mapFurnitureItemCfg.Title
    local nCoin = self.nCraftingCount * self.mapFurnitureCfg.DisPrice
    local sContent = orderedFormat(ConfigTable.GetUIText("DormCustomization_DisHint"), nCoin, self.nCoinId)
    local msg = {
      nType = AllEnum.MessageBox.Item,
      sContent = sContent,
      tbItem = {
        [1] = {
          nTid = self.nFurnitrueId,
          nCount = self.nCraftingCount
        }
      },
      callbackConfirm = confirmCallback
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
  else
    confirmCallback()
  end
end

function DormFurnitureCustomizationDetailCtrl:OnBtnClick_Close()
  self.animator:Play("t_window_04_t_out")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.16)
  self:AddTimer(1, 0.16, function()
    self.gameObject:SetActive(false)
  end, true, true, true, nil)
end

function DormFurnitureCustomizationDetailCtrl:OnBtnClick_Reduce(btn)
  local nMinCount = self.nMinCount or 0
  if nMinCount >= self.nCraftingCount then
    return
  end
  if btn.Operate_Type == 0 then
    self.nCraftingCount = self.nCraftingCount - 1
  elseif btn.Operate_Type == 3 then
    local nAdd = 2 ^ btn.CurrentGear
    self.nCraftingCount = math.floor(self.nCraftingCount - nAdd)
  end
  if nMinCount > self.nCraftingCount then
    self.nCraftingCount = nMinCount
  end
  self:RefreshCraftingCount()
  NovaAPI.SetSliderValue(self._mapNode.imgCountSlider, self.nCraftingCount)
end

function DormFurnitureCustomizationDetailCtrl:OnBtnClick_Add(btn)
  if self.nCraftingCount >= self.nMaxCount then
    return
  end
  if btn.Operate_Type == 0 then
    self.nCraftingCount = self.nCraftingCount + 1
  elseif btn.Operate_Type == 3 then
    local nAdd = 2 ^ btn.CurrentGear
    self.nCraftingCount = math.floor(self.nCraftingCount + nAdd)
  end
  self.nCraftingCount = self.nCraftingCount > self.nMaxCount and self.nMaxCount or self.nCraftingCount
  self:RefreshCraftingCount()
  NovaAPI.SetSliderValue(self._mapNode.imgCountSlider, self.nCraftingCount)
end

function DormFurnitureCustomizationDetailCtrl:OnBtnClick_ReduceGray()
  EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Crafting_Count_Min"))
end

function DormFurnitureCustomizationDetailCtrl:OnBtnClick_AddGray()
  EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Crafting_Count_Max"))
end

function DormFurnitureCustomizationDetailCtrl:OnSliderValueChange(_, value)
  local nCount = math.ceil(value)
  local nLow = math.min(self.nMinCount or 0, self.nMaxCount)
  local nClamp = math.max(nLow, math.min(nCount, self.nMaxCount))
  self.nCraftingCount = nClamp
  self:RefreshCraftingCount()
  if nClamp ~= nCount then
    NovaAPI.SetSliderValue(self._mapNode.imgCountSlider, nClamp)
  end
end

function DormFurnitureCustomizationDetailCtrl:OnBtnClick_CoinTop(btn)
  UTILS.ClickItemGridWithTips(self.nCoinId, btn.transform, true, true)
end

function DormFurnitureCustomizationDetailCtrl:OnEvent_CoinResChange()
  local nCount = PlayerData.Item:GetItemCountByID(self.nCoinId)
  local nMaxCount = 999999
  if nCount then
    if nCount > nMaxCount then
      NovaAPI.SetTMPText(self._mapNode.txtCountTopDetail, self:ThousandsNumber(nMaxCount) .. "+")
    else
      NovaAPI.SetTMPText(self._mapNode.txtCountTopDetail, self:ThousandsNumber(nCount))
    end
  end
  if self.nState == 1 and self.mapFurnitureCfg ~= nil and self.gameObject.activeSelf then
    self:RefreshCraftingCount()
  end
end

return DormFurnitureCustomizationDetailCtrl

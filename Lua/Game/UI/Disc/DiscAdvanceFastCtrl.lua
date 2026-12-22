local DiscAdvanceFastCtrl = class("DiscAdvanceFastCtrl", BaseCtrl)
DiscAdvanceFastCtrl._mapNodeConfig = {
  blur = {
    sNodeName = "t_fullscreen_blur_blue"
  },
  aniBlur = {
    sNodeName = "t_fullscreen_blur_blue",
    sComponentName = "Animator"
  },
  btnBlur = {
    sNodeName = "snapshot",
    sComponentName = "Button",
    callback = "OnBtnClick_Close"
  },
  aniFast = {sNodeName = "--Fast--", sComponentName = "Animator"},
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "FastAdvance_WindowTitle"
  },
  Fast = {sNodeName = "--Fast--"},
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  txtTitleRank = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Disc_Level"
  },
  txtPhaseTitle = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "FastAdvance_Phase"
  },
  txtLvBefore = {sComponentName = "TMP_Text"},
  txtLvAfter = {sComponentName = "TMP_Text"},
  txtPhaseBefore = {sComponentName = "TMP_Text"},
  txtPhaseAfter = {sComponentName = "TMP_Text"},
  txtPropertyTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "FastAdvance_AddProperty"
  },
  svProperty = {sComponentName = "Transform"},
  goPropertyLong = {},
  goPropertyLongNote = {},
  goBuff = {},
  svMat = {
    sComponentName = "LoopScrollView"
  },
  txtMatTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "FastAdvance_NeedMaterials"
  },
  btnFast = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Fast"
  },
  txtBtnFast = {
    sComponentName = "TMP_Text",
    sLanguageId = "FastAdvance_Btn_Confirm"
  },
  imgCostIcon = {sComponentName = "Image"},
  txtCostCount = {sComponentName = "TMP_Text"},
  btnAutoFill = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_AutoFill"
  },
  txtBtnAutoFill = {
    sComponentName = "TMP_Text",
    sLanguageId = "AutoDevelopment_Btn_Fill"
  }
}
DiscAdvanceFastCtrl._mapEventConfig = {
  AutoFillSuccess = "OnEvent_ItemChanged",
  CraftingSuccess = "OnEvent_ItemChanged",
  ConsumableUsed = "OnEvent_ItemChanged"
}

function DiscAdvanceFastCtrl:Refresh()
  self.mapPreview = PlayerData.Disc:GetGrowthPreview(self.nId)
  if self.mapPreview == nil then
    return
  end
  self:RefreshLevel()
  self:RefreshProperty()
  self:RefreshMat()
  self:RefreshBtn()
end

function DiscAdvanceFastCtrl:RefreshLevel()
  local mapPreview = self.mapPreview
  NovaAPI.SetTMPText(self._mapNode.txtLvBefore, mapPreview.nCurLevel)
  NovaAPI.SetTMPText(self._mapNode.txtLvAfter, mapPreview.nTargetLevel)
  NovaAPI.SetTMPText(self._mapNode.txtPhaseBefore, mapPreview.nCurPhase)
  NovaAPI.SetTMPText(self._mapNode.txtPhaseAfter, mapPreview.nTargetPhase)
end

function DiscAdvanceFastCtrl:ClearProperty()
  for _, objCtrl in ipairs(self.tbPropertyCtrl) do
    self:UnbindCtrlByNode(objCtrl)
  end
  self.tbPropertyCtrl = {}
  delChildren(self.trPropertyContent)
end

function DiscAdvanceFastCtrl:RefreshProperty()
  self:ClearProperty()
  local mapPreview = self.mapPreview
  local mapBefore, mapAfter = mapPreview.mapAttrBefore or {}, mapPreview.mapAttrAfter or {}
  for _, mapAttachAttr in ipairs(AllEnum.AttachAttr) do
    local mapAttr = mapBefore[mapAttachAttr.sKey]
    if mapAttr and mapAttr.Value > 0 then
      local goItemObj = instantiate(self._mapNode.goPropertyLong, self.trPropertyContent)
      goItemObj:SetActive(true)
      local ctrlItem = self:BindCtrlByNode(goItemObj, "Game.UI.TemplateEx.TemplatePropertyCtrl")
      table.insert(self.tbPropertyCtrl, ctrlItem)
      local mapAttrAfter = mapAfter[mapAttachAttr.sKey]
      if mapAttrAfter and mapAttrAfter.Value ~= mapAttr.Value then
        ctrlItem:SetItemProperty(mapAttr.Key, mapAttr.Value, mapAttrAfter.Value, true)
      else
        ctrlItem:SetItemProperty(mapAttr.Key, mapAttr.Value, nil, true)
      end
    end
  end
  local mapDisc = PlayerData.Disc:GetDiscById(self.nId)
  if mapDisc then
    local nEftBefore = mapDisc:GetCompositeEffectByLevel(mapPreview.nCurPhase, mapPreview.nCurLevel)
    local nEftAfter = mapDisc:GetCompositeEffectByLevel(mapPreview.nTargetPhase, mapPreview.nTargetLevel)
    if 0 < nEftBefore or 0 < nEftAfter then
      local goItemObj = instantiate(self._mapNode.goPropertyLong, self.trPropertyContent)
      goItemObj:SetActive(true)
      local ctrlItem = self:BindCtrlByNode(goItemObj, "Game.UI.TemplateEx.TemplatePropertyCtrl")
      table.insert(self.tbPropertyCtrl, ctrlItem)
      if nEftBefore ~= nEftAfter then
        ctrlItem:SetEffectProperty(nEftBefore, nEftAfter)
      else
        ctrlItem:SetEffectProperty(nEftBefore)
      end
    end
  end
  for _, v in ipairs(mapPreview.tbUpgradeNote or {}) do
    local goItemObj = instantiate(self._mapNode.goPropertyLongNote, self.trPropertyContent)
    goItemObj:SetActive(true)
    local ctrlItem = self:BindCtrlByNode(goItemObj, "Game.UI.TemplateEx.TemplatePropertyCtrl")
    table.insert(self.tbPropertyCtrl, ctrlItem)
    ctrlItem:SetNote(v[1], v[2], v[3])
  end
  for _, mapDesc in ipairs(mapPreview.tbDesc or {}) do
    local goGrid = instantiate(self._mapNode.goBuff, self.trPropertyContent)
    goGrid:SetActive(true)
    local trGrid = goGrid.transform
    NovaAPI.SetTMPText(trGrid:Find("txtBuff"):GetComponent("TMP_Text"), mapDesc.sFront)
    NovaAPI.SetTMPText(trGrid:Find("txtBuffContent"):GetComponent("TMP_Text"), mapDesc.sAfter)
  end
end

function DiscAdvanceFastCtrl:RefreshMat()
  local tbMat = {}
  self.tbUpgradeMat = {}
  for _, v in ipairs(self.mapPreview.tbUpgradeMat or {}) do
    table.insert(tbMat, {
      nItemId = v.nId,
      nNeed = v.nNeed,
      nGroup = 1
    })
    table.insert(self.tbUpgradeMat, {
      nItemId = v.nId,
      nCost = v.nNeed
    })
  end
  for _, v in ipairs(self.mapPreview.tbAdvanceMat or {}) do
    table.insert(tbMat, {
      nItemId = v.nId,
      nNeed = v.nNeed,
      nGroup = 2
    })
  end
  for _, v in ipairs(tbMat) do
    local mapItemCfg = ConfigTable.GetData_Item(v.nItemId)
    v.nRarity = mapItemCfg and mapItemCfg.Rarity or 999
  end
  table.sort(tbMat, function(a, b)
    if a.nGroup ~= b.nGroup then
      return a.nGroup < b.nGroup
    end
    if a.nRarity ~= b.nRarity then
      return a.nRarity < b.nRarity
    end
    return a.nItemId < b.nItemId
  end)
  self.tbMat = tbMat
  for nInstanceId, objCtrl in pairs(self.tbMatCtrl) do
    self:UnbindCtrlByNode(objCtrl)
    self.tbMatCtrl[nInstanceId] = nil
  end
  self._mapNode.svMat:Init(#tbMat, self, self.OnGridRefresh_Mat, self.OnGridBtnClick_Mat)
end

function DiscAdvanceFastCtrl:OnGridRefresh_Mat(goGrid, gridIndex)
  local mapMat = self.tbMat[gridIndex + 1]
  local nInstanceID = goGrid:GetInstanceID()
  if not self.tbMatCtrl[nInstanceID] then
    local goMat = goGrid.transform:Find("btnGrid/AnimRoot/aniGrid/goMat").gameObject
    self.tbMatCtrl[nInstanceID] = self:BindCtrlByNode(goMat, "Game.UI.TemplateEx.TemplateMatCtrl")
  end
  self.tbMatCtrl[nInstanceID]:SetMat(mapMat.nItemId, mapMat.nNeed)
end

function DiscAdvanceFastCtrl:OnGridBtnClick_Mat(goGrid, gridIndex)
  local mapMat = self.tbMat[gridIndex + 1]
  if mapMat == nil then
    return
  end
  local mapData = {
    nTid = mapMat.nItemId,
    nNeedCount = mapMat.nNeed,
    bShowDepot = true,
    bShowJumpto = true
  }
  EventManager.Hit(EventId.OpenPanel, PanelId.ItemTips, goGrid.transform:Find("btnGrid"), mapData)
end

function DiscAdvanceFastCtrl:RefreshBtn()
  local mapPreview = self.mapPreview
  self:SetSprite_Coin(self._mapNode.imgCostIcon, AllEnum.CoinItemId.Gold)
  NovaAPI.SetTMPText(self._mapNode.txtCostCount, mapPreview.nNeedGold)
  NovaAPI.SetTMPColor(self._mapNode.txtCostCount, mapPreview.nLackGold > 0 and Red_Unable or Blue_Normal)
  local bNeedFill = false
  for _, v in ipairs(mapPreview.tbAdvanceMat or {}) do
    if v.nHas < v.nNeed then
      bNeedFill = true
      break
    end
  end
  local bAbleAutoFill = bNeedFill and next(mapPreview.tbFillUseItem or {}) ~= nil
  self._mapNode.btnAutoFill.gameObject:SetActive(bAbleAutoFill)
  self._mapNode.btnFast.gameObject:SetActive(not bAbleAutoFill)
end

function DiscAdvanceFastCtrl:PlayInAni()
  self._mapNode.blur:SetActive(true)
  self._mapNode.Fast:SetActive(true)
  self._mapNode.aniFast:Play("t_window_04_t_in")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.3)
end

function DiscAdvanceFastCtrl:PlayOutAni()
  if self.bClosing then
    return
  end
  self.bClosing = true
  self._mapNode.aniFast:Play("t_window_04_t_out")
  self._mapNode.aniBlur:SetTrigger("tOut")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.2)
  self:AddTimer(1, 0.2, function()
    self._mapNode.Fast:SetActive(false)
    EventManager.Hit(EventId.ClosePanel, PanelId.DiscAdvanceFast)
  end, true, true, true)
end

function DiscAdvanceFastCtrl:Awake()
  self.tbMatCtrl = {}
  self.tbPropertyCtrl = {}
  self.trPropertyContent = self._mapNode.svProperty:Find("Viewport/Content")
  self._mapNode.Fast:SetActive(false)
end

function DiscAdvanceFastCtrl:OnEnable()
  self.bClosing = false
  local tbParam = self:GetPanelParam()
  self.nId = type(tbParam) == "table" and tbParam[1] or nil
  if self.nId == nil or PlayerData.Disc:GetDiscById(self.nId) == nil then
    EventManager.Hit(EventId.ClosePanel, PanelId.DiscAdvanceFast)
    return
  end
  self:PlayInAni()
  self:Refresh()
end

function DiscAdvanceFastCtrl:OnDisable()
  for nInstanceId, objCtrl in pairs(self.tbMatCtrl) do
    self:UnbindCtrlByNode(objCtrl)
    self.tbMatCtrl[nInstanceId] = nil
  end
  self:ClearProperty()
end

function DiscAdvanceFastCtrl:OnDestroy()
end

function DiscAdvanceFastCtrl:OnBtnClick_Close()
  self:PlayOutAni()
end

function DiscAdvanceFastCtrl:OnEvent_ItemChanged()
  if self.nId ~= nil and not self.bClosing then
    self:Refresh()
  end
end

function DiscAdvanceFastCtrl:OnBtnClick_AutoFill()
  local mapPreview = self.mapPreview
  if mapPreview == nil then
    return
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.FillMaterial, mapPreview.tbFillStep, mapPreview.tbFillUseItem, mapPreview.tbShowNeedItem)
end

function DiscAdvanceFastCtrl:OnBtnClick_Fast()
  local mapPreview = self.mapPreview
  if mapPreview == nil then
    return
  end
  if mapPreview.nTargetPhase <= mapPreview.nCurPhase then
    if mapPreview.nNextWorldClass ~= nil then
      EventManager.Hit(EventId.OpenMessageBox, orderedFormat(ConfigTable.GetUIText("Disc_Advance_WorldClass_Limit"), mapPreview.nNextWorldClass))
    end
    return
  end
  if mapPreview.nUpgradeLackExp > 0 then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("FastAdvance_NoneMat"))
    return
  end
  for _, v in ipairs(mapPreview.tbAdvanceMat) do
    if v.nHas < v.nNeed then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("FastAdvance_NoneMat"))
      return
    end
  end
  if 0 < mapPreview.nLackGold then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("FastAdvance_CoinNotEnough"))
    return
  end
  local nId = self.nId
  
  local function callback()
    EventManager.Hit(EventId.ClosePanel, PanelId.DiscAdvanceFast)
    local mapDisc = PlayerData.Disc:GetDiscById(nId)
    local mapData = {
      nLevel = mapDisc.nLevel,
      nLevelMax = mapDisc.nMaxLv,
      mapAttrBefore = mapPreview.mapAttrBefore,
      mapAttrAfter = mapPreview.mapAttrAfter,
      nCompositeEftBefore = mapDisc:GetCompositeEffectByLevel(mapPreview.nCurPhase, mapPreview.nCurLevel),
      nCompositeEftAfter = mapDisc:GetCompositeEffectByLevel(mapPreview.nTargetPhase, mapPreview.nTargetLevel),
      tbDesc = mapPreview.tbDesc,
      nPhase = mapDisc.nPhase,
      nMaxPhase = mapDisc.nMaxPhase,
      tbUpgradeNote = mapPreview.tbUpgradeNote
    }
    EventManager.Hit(EventId.OpenPanel, PanelId.DiscSucBar, mapData, AllEnum.DiscSucBar.Advance)
    EventManager.Hit("DiscRefresh")
  end
  
  PlayerData.Disc:SendDiscPromoteAutoReq(nId, self.tbUpgradeMat, callback)
end

return DiscAdvanceFastCtrl

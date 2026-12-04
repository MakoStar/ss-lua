local CharAdvanceFastCtrl = class("CharAdvanceFastCtrl", BaseCtrl)
CharAdvanceFastCtrl._mapNodeConfig = {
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
    sLanguageId = "Template_CharRank"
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
  goProperty = {
    nCount = 2,
    sCtrlName = "Game.UI.TemplateEx.TemplatePropertyCtrl"
  },
  Line = {nCount = 4},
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
CharAdvanceFastCtrl._mapEventConfig = {
  AutoFillSuccess = "OnEvent_ItemChanged",
  CraftingSuccess = "OnEvent_ItemChanged",
  ConsumableUsed = "OnEvent_ItemChanged"
}

function CharAdvanceFastCtrl:Refresh()
  self.mapPreview = PlayerData.Char:GetGrowthPreview(self.nCharId)
  if self.mapPreview == nil then
    return
  end
  self:RefreshLevel()
  self:RefreshAttr()
  self:RefreshPreviewLine()
  self:RefreshMat()
  self:RefreshBtn()
end

function CharAdvanceFastCtrl:RefreshLevel()
  local mapPreview = self.mapPreview
  NovaAPI.SetTMPText(self._mapNode.txtLvBefore, mapPreview.nCurLevel)
  NovaAPI.SetTMPText(self._mapNode.txtLvAfter, mapPreview.nTargetLevel)
  NovaAPI.SetTMPText(self._mapNode.txtPhaseBefore, mapPreview.nCurAdvance)
  NovaAPI.SetTMPText(self._mapNode.txtPhaseAfter, mapPreview.nTargetAdvance)
end

function CharAdvanceFastCtrl:RefreshAttr()
  local mapBefore, mapAfter = self.mapPreview.mapAttrBefore or {}, self.mapPreview.mapAttrAfter or {}
  local nIndex = 0
  for _, mapAttachAttr in ipairs(AllEnum.AttachAttr) do
    local mapAttr = mapBefore[mapAttachAttr.sKey]
    local ctrlItem = self._mapNode.goProperty[nIndex + 1]
    if mapAttr and 0 < mapAttr.Value and ctrlItem ~= nil then
      nIndex = nIndex + 1
      ctrlItem.gameObject:SetActive(true)
      local mapAttrAfter = mapAfter[mapAttachAttr.sKey]
      if mapAttrAfter and mapAttrAfter.Value ~= mapAttr.Value then
        ctrlItem:SetItemProperty(mapAttr.Key, mapAttr.Value, mapAttrAfter.Value)
      else
        ctrlItem:SetItemProperty(mapAttr.Key, mapAttr.Value)
      end
    end
  end
  for i = nIndex + 1, #self._mapNode.goProperty do
    self._mapNode.goProperty[i].gameObject:SetActive(false)
  end
end

function CharAdvanceFastCtrl:RefreshPreviewLine()
  local tbDesc = {}
  for _, v in ipairs(self.mapPreview.tbAllPreview or {}) do
    if v.nType == AllEnum.CharAdvancePreview.LevelMax then
      table.insert(tbDesc, {
        sFront = ConfigTable.GetUIText("CharAdvance_Preview_LevelMax"),
        sAfter = orderedFormat(ConfigTable.GetUIText("CharAdvance_Preview_Level"), v.nMaxLevel)
      })
    elseif v.nType == AllEnum.CharAdvancePreview.SkillLevelMax then
      table.insert(tbDesc, {
        sFront = ConfigTable.GetUIText("CharAdvance_Preview_Skill_LevelMax"),
        sAfter = orderedFormat(ConfigTable.GetUIText("CharAdvance_Preview_Level"), v.nMaxSkillLevel)
      })
    elseif v.nType == AllEnum.CharAdvancePreview.SkinUnlock then
      table.insert(tbDesc, {
        sFront = ConfigTable.GetUIText("CharAdvance_Preview_SkinUnlock_1"),
        sAfter = ConfigTable.GetUIText("CharAdvance_Preview_SkinUnlock_2")
      })
    end
  end
  self.tbPreviewDesc = tbDesc
  for i = 1, 4 do
    local goLine = self._mapNode.Line[i]
    local mapDesc = tbDesc[i]
    goLine:SetActive(mapDesc ~= nil)
    if mapDesc ~= nil then
      local trLine = goLine.transform
      NovaAPI.SetTMPText(trLine:Find("txtBuff"):GetComponent("TMP_Text"), mapDesc.sFront)
      NovaAPI.SetTMPText(trLine:Find("txtBuffContent"):GetComponent("TMP_Text"), mapDesc.sAfter)
      trLine:Find("Image").gameObject:SetActive(1 < i)
      trLine:Find("goIconlock").gameObject:SetActive(true)
      trLine:Find("goIconOpen").gameObject:SetActive(false)
    end
  end
end

function CharAdvanceFastCtrl:RefreshMat()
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

function CharAdvanceFastCtrl:OnGridRefresh_Mat(goGrid, gridIndex)
  local mapMat = self.tbMat[gridIndex + 1]
  local nInstanceID = goGrid:GetInstanceID()
  if not self.tbMatCtrl[nInstanceID] then
    local goMat = goGrid.transform:Find("btnGrid/AnimRoot/aniGrid/goMat").gameObject
    self.tbMatCtrl[nInstanceID] = self:BindCtrlByNode(goMat, "Game.UI.TemplateEx.TemplateMatCtrl")
  end
  self.tbMatCtrl[nInstanceID]:SetMat(mapMat.nItemId, mapMat.nNeed)
end

function CharAdvanceFastCtrl:OnGridBtnClick_Mat(goGrid, gridIndex)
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

function CharAdvanceFastCtrl:RefreshBtn()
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

function CharAdvanceFastCtrl:PlayInAni()
  self._mapNode.blur:SetActive(true)
  self._mapNode.Fast:SetActive(true)
  self._mapNode.aniFast:Play("t_window_04_t_in")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.3)
end

function CharAdvanceFastCtrl:PlayOutAni()
  if self.bClosing then
    return
  end
  self.bClosing = true
  self._mapNode.aniFast:Play("t_window_04_t_out")
  self._mapNode.aniBlur:SetTrigger("tOut")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.2)
  self:AddTimer(1, 0.2, function()
    self._mapNode.Fast:SetActive(false)
    EventManager.Hit(EventId.ClosePanel, PanelId.CharAdvanceFast)
  end, true, true, true)
end

function CharAdvanceFastCtrl:Awake()
  self.tbMatCtrl = {}
  self._mapNode.Fast:SetActive(false)
end

function CharAdvanceFastCtrl:OnEnable()
  self.bClosing = false
  local tbParam = self:GetPanelParam()
  self.nCharId = type(tbParam) == "table" and tbParam[1] or nil
  if self.nCharId == nil then
    EventManager.Hit(EventId.ClosePanel, PanelId.CharAdvanceFast)
    return
  end
  self:PlayInAni()
  self:Refresh()
end

function CharAdvanceFastCtrl:OnDisable()
  for nInstanceId, objCtrl in pairs(self.tbMatCtrl) do
    self:UnbindCtrlByNode(objCtrl)
    self.tbMatCtrl[nInstanceId] = nil
  end
end

function CharAdvanceFastCtrl:OnDestroy()
end

function CharAdvanceFastCtrl:OnBtnClick_Close()
  self:PlayOutAni()
end

function CharAdvanceFastCtrl:OnEvent_ItemChanged()
  if self.nCharId ~= nil and not self.bClosing then
    self:Refresh()
  end
end

function CharAdvanceFastCtrl:OnBtnClick_AutoFill()
  local mapPreview = self.mapPreview
  if mapPreview == nil then
    return
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.FillMaterial, mapPreview.tbFillStep, mapPreview.tbFillUseItem, mapPreview.tbShowNeedItem)
end

function CharAdvanceFastCtrl:OnBtnClick_Fast()
  local mapPreview = self.mapPreview
  if mapPreview == nil then
    return
  end
  if mapPreview.nTargetAdvance <= mapPreview.nCurAdvance then
    if mapPreview.nNextWorldClass ~= nil then
      EventManager.Hit(EventId.OpenMessageBox, orderedFormat(ConfigTable.GetUIText("Char_Advance_WorldClass_Limit"), mapPreview.nNextWorldClass))
    end
    return
  end
  local bMatLack = mapPreview.nUpgradeLackExp > 0
  for _, v in ipairs(mapPreview.tbAdvanceMat) do
    if v.nHas < v.nNeed then
      bMatLack = true
      break
    end
  end
  if bMatLack then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("FastAdvance_NoneMat"))
    return
  end
  if 0 < mapPreview.nLackGold then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("FastAdvance_CoinNotEnough"))
    return
  end
  local nCharId = self.nCharId
  local tbDesc = self.tbPreviewDesc
  local mapAttrBefore, mapAttrAfter = mapPreview.mapAttrBefore, mapPreview.mapAttrAfter
  local tbAdvanceLevel = PlayerData.Char:GetAdvanceLevelTable()[ConfigTable.GetData_Character(nCharId).Grade] or {}
  local nMaxAdvance = #tbAdvanceLevel - 1
  
  local function callback(nLevel, nExp, nAdvance)
    EventManager.Hit(EventId.ClosePanel, PanelId.CharAdvanceFast)
    local mapData = {
      nLevel = nLevel,
      nLevelMax = tbAdvanceLevel[nAdvance + 1] or nLevel,
      mapAttrBefore = mapAttrBefore,
      mapAttrAfter = mapAttrAfter,
      tbDesc = tbDesc,
      nAdvance = nAdvance,
      nMaxAdvance = nMaxAdvance
    }
    EventManager.Hit(EventId.OpenPanel, PanelId.CharSucBar, mapData, false)
    EventManager.Hit("CharDevelopmentRefresh")
    if not PlayerData.CharSkin:CheckNewSkin() then
      PlayerData.Voice:PlayCharVoice("exCharUp", nCharId)
    end
  end
  
  PlayerData.Char:CharAdvanceAuto(nCharId, self.tbUpgradeMat, callback)
end

return CharAdvanceFastCtrl

local BuildGeneratorCharCtrl = class("BuildGeneratorCharCtrl", BaseCtrl)
local LayoutRebuilder = CS.UnityEngine.UI.LayoutRebuilder
BuildGeneratorCharCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  txtTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Member"
  },
  imgEmptyChar = {nCount = 3},
  imgCharBg = {nCount = 3},
  imgCharIcon = {nCount = 3, sComponentName = "Image"},
  imgCharFrame = {nCount = 3, sComponentName = "Image"},
  imgCharElement = {nCount = 3, sComponentName = "Image"},
  txtLeaderCn = {
    sComponentName = "TMP_Text",
    sLanguageId = "Build_Leader"
  },
  txtSubCn = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Build_Sub"
  },
  txtCharName = {nCount = 3, sComponentName = "TMP_Text"},
  txtPotentialCount = {nCount = 3, sComponentName = "TMP_Text"},
  btnSelectChar = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_CharList"
  },
  btn_Preference = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Preference"
  },
  txtLike = {
    sComponentName = "TMP_Text",
    sLanguageId = "StarTower_Build_Like"
  },
  btn_PreferenceIcon = {sComponentName = "Button"},
  goEmpty = {
    sNodeName = "---empty---"
  },
  txt_Empty = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Select_Char"
  },
  btnPreviewRoot = {},
  btnUse = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Use"
  },
  txtBtnUse = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Use"
  },
  btnCancel = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Cancel"
  },
  txtBtnCancel = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Cancel"
  },
  btnEdit = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Edit"
  },
  txtBtnEdit = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Edit"
  },
  btnShare = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Share"
  },
  txtBtnShare = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Share"
  },
  btnDelete = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Delete"
  },
  txtBtnDelete = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Delete"
  },
  btnEditRoot = {},
  btnSave = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Save"
  },
  txtBtnSave = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Edit_Save"
  },
  btnSave2 = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Save"
  },
  txtBtnSave2 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Edit_Save"
  },
  btnAbandon = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Abandon"
  },
  txtBtnAbandon = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Edit_Abandon"
  },
  btnRepair = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Repair"
  },
  txtBtnRepair = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_BtnRepair"
  },
  btnRecycle = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Recycle"
  },
  txtBtnRecycle = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_ClearBtnTitle"
  },
  goPotential = {
    sNodeName = "---potential---"
  },
  potentialCardRoot = {},
  animPotentialCard = {
    sNodeName = "potentialCardRoot",
    sComponentName = "Animator"
  },
  PotentialCard = {
    sCtrlName = "Game.UI.StarTower.Potential.PotentialCardItemCtrl"
  },
  CharList = {},
  PotentialList = {
    nCount = 3,
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorCharEditor.CharPotentialListCtrl"
  },
  PotentialDepotItem = {},
  rtPotentialContent = {
    sNodeName = "PotentialContent",
    sComponentName = "RectTransform"
  },
  switch_des = {},
  switch_img_bg = {
    sComponentName = "RectTransform"
  },
  switch_name = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Change_Desc"
  },
  btnSwitch_on = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_SetDes"
  },
  btnSwitch_off = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_SetSimpleDes"
  },
  goQuantitySelector = {
    sNodeName = "tc_quantity_selector",
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorCharEditor.TemplateQuantitySelectorCtrl"
  },
  potentialEmpty = {},
  txt_EmptyPotential = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Potential_Empty"
  },
  goCharList = {
    sNodeName = "---charList---",
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorCharEditor.PotentialPreselectionCharListCtrl"
  },
  animCharList = {
    sNodeName = "---charList---",
    sComponentName = "Animator"
  },
  btnCharListMask = {},
  txtPotentialPoint = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_CharPotentialTotalTitle"
  },
  txtPotentialPointNum = {sComponentName = "TMP_Text"},
  txt_PotentialCardTips = {sComponentName = "TMP_Text"},
  rtListFullTips = {},
  TMPRaidUnlockHint = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_PotentialNeedRepairHint"
  }
}
BuildGeneratorCharCtrl._mapEventConfig = {
  SelectPreselectionChar = "OnEvent_SelectPreselectionChar",
  ClosePreselectionCharList = "OnEvent_CloseCharList",
  SelectDepotPotential = "OnEvent_SelectPotential",
  [EventId.UIBackConfirm] = "OnEvent_Back",
  [EventId.UIHomeConfirm] = "OnEvent_BackHome"
}
BuildGeneratorCharCtrl._mapRedDotConfig = {}
local COLOR_PREFER = Color(0.14901960784313725, 0.25882352941176473, 0.47058823529411764)
local COLOR_NO_PREFER = Color(0.5803921568627451, 0.6666666666666666, 0.7529411764705882)

function BuildGeneratorCharCtrl:IsPreviewMode()
  return self._panel.nPanelType == AllEnum.PreselectionPanelType.Preview or self._panel.nPanelType == AllEnum.PreselectionPanelType.SystemPreview
end

function BuildGeneratorCharCtrl:IsSystemPreviewMode()
  return self._panel.nPanelType == AllEnum.PreselectionPanelType.SystemPreview
end

function BuildGeneratorCharCtrl:InitSelectList()
  self.tbSelectCharList = {}
  if self.initPreselectData ~= nil and next(self.initPreselectData) ~= nil then
    local tbChar = self.initPreselectData.tbCharPotential
    for i = 1, 3 do
      if tbChar[i] ~= nil then
        self.tbSelectCharList[i] = {}
        self.tbSelectCharList[i].nCharId = tbChar[i].nCharId
        self.tbSelectCharList[i].nTotalCount = tbChar[i].nPotentialCount
        self.tbSelectCharList[i].tbPotential = self:GetAllPotentialList(tbChar[i].nCharId, i, tbChar[i].tbPotential)
      elseif self.tbSelectCharList[i] == nil then
        self.tbSelectCharList[i] = {}
        self.tbSelectCharList[i].nCharId = 0
        self.tbSelectCharList[i].nTotalCount = 0
        self.tbSelectCharList[i].tbPotential = {}
      end
    end
  end
end

function BuildGeneratorCharCtrl:CheckPotentialSpecialCount()
  if self.nSelectLevel == 0 and self.bSelectSpecial and self.nSelectSpecialCount >= 2 then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Sepcail_Max"))
    return false
  end
  return true
end

function BuildGeneratorCharCtrl:CheckPotentialTypeCount()
  if self.nSelectLevel == 0 then
    local nCharTypeLimit = self.nSelectCharIdx == 1 and self._panel.nTypeLimitMain or self._panel.nTypeLimitSub
    local mapData = self.tbSelectCharList[self.nSelectCharIdx]
    local nCurType = 0
    for nType, tb in ipairs(mapData.tbPotential) do
      for _, data in ipairs(tb) do
        if 0 < data.nLevel then
          nCurType = nCurType + 1
        end
      end
    end
    if nCharTypeLimit <= nCurType then
      local nCharId = mapData.nCharId
      local mapCharCfg = ConfigTable.GetData_Character(nCharId)
      local sName = mapCharCfg ~= nil and mapCharCfg.Name or ""
      EventManager.Hit(EventId.OpenMessageBox, orderedFormat(ConfigTable.GetUIText("BuildGenerator_CharPotentialTypeLimit"), sName))
      return false
    else
      return true
    end
  end
  return true
end

function BuildGeneratorCharCtrl:CheckPotentialLevelLimit()
  if self.nSelectLevel >= self._panel.nPotentialMaxLevel and self._panel.nPotentialNextNodeId ~= nil then
    local mapNodeCfgData = ConfigTable.GetData("StarTowerGrowthNode", self._panel.nPotentialNextNodeId)
    local sNodeName
    local nLevel = 0
    if mapNodeCfgData ~= nil then
      sNodeName = mapNodeCfgData.Name
      local tbParams = decodeJson(mapNodeCfgData.ClientParams)
      nLevel = tbParams and tbParams[1] or 0
    else
      sNodeName = ""
    end
    local sHint = orderedFormat(ConfigTable.GetUIText("BuildGenerator_CharPotentialLevelLimit"), sNodeName, nLevel)
    EventManager.Hit(EventId.OpenMessageBox, sHint)
    return false
  end
  return true
end

function BuildGeneratorCharCtrl:CheckTotalCount()
  local nMax = self.bSelectSpecial and 1 or self._panel.nPotentialMaxLevel
  if nMax > self.nSelectLevel and self.nSelectLevel >= self._mapNode.goQuantitySelector.nMax then
    local sHint = orderedFormat(ConfigTable.GetUIText("BuildGenerator_MaxPotentialLevel"))
    EventManager.Hit(EventId.OpenMessageBox, sHint)
    return false
  end
  return true
end

function BuildGeneratorCharCtrl:ChangePanel()
  if self.nTeamIndex == nil or self.curPreselectData == nil then
    return
  end
  local bPreviewMode = self:IsPreviewMode()
  local bSystemPreview = self:IsSystemPreviewMode()
  local bSystemPreviewWithTeam = bSystemPreview and self.nTeamIndex > 0
  self._mapNode.btnPreviewRoot.gameObject:SetActive(bPreviewMode)
  self._mapNode.btnEditRoot.gameObject:SetActive((not bPreviewMode or bSystemPreview) and not bSystemPreviewWithTeam)
  self._mapNode.btn_Preference.gameObject:SetActive(self._panel.nPanelType == AllEnum.PreselectionPanelType.Preview)
  self._mapNode.btnEdit.gameObject:SetActive(not bSystemPreview)
  self._mapNode.btnShare.gameObject:SetActive(not bSystemPreview)
  self._mapNode.btnDelete.gameObject:SetActive(not bSystemPreview)
  self._mapNode.btnAbandon.gameObject:SetActive(false)
  self._mapNode.btnSave.gameObject:SetActive((bSystemPreview or not bPreviewMode) and not bSystemPreviewWithTeam)
  if self.nTeamIndex > 0 and self._panel.nPanelType == AllEnum.PreselectionPanelType.Preview then
    local nPreselectionId = PlayerData.Team:GetTeamPreselectionId(self.nTeamIndex)
    self._mapNode.btnUse.gameObject:SetActive(nPreselectionId ~= self.curPreselectData.nId)
    self._mapNode.btnCancel.gameObject:SetActive(nPreselectionId == self.curPreselectData.nId)
  elseif self.nTeamIndex > 0 and bSystemPreview then
    self._mapNode.btnUse.gameObject:SetActive(true)
    self._mapNode.btnCancel.gameObject:SetActive(false)
  else
    self._mapNode.btnUse.gameObject:SetActive(false)
    self._mapNode.btnCancel.gameObject:SetActive(false)
  end
end

function BuildGeneratorCharCtrl:RefreshContent()
  self:ChangePanel()
  self.bEmpty = false
  local bHasLock = false
  for _, v in ipairs(self.tbSelectCharList) do
    local mapCharData = PlayerData.Char:GetCharDataByTid(v.nCharId)
    if mapCharData == nil then
      self.bEmpty = true
      break
    end
    if v.nCharId == 0 then
      self.bEmpty = true
      break
    end
  end
  self._mapNode.goEmpty.gameObject:SetActive(self.bEmpty)
  self._mapNode.goPotential.gameObject:SetActive(not self.bEmpty)
  self._mapNode.btn_PreferenceIcon.interactable = self.curPreselectData.bPreference
  NovaAPI.SetTMPColor(self._mapNode.txtLike, self.curPreselectData.bPreference and COLOR_PREFER or COLOR_NO_PREFER)
  if self.bEmpty then
    self:SetEmpty()
  end
  self:RefreshCharList()
  self:RefreshPotentialList()
  if not self:IsPreviewMode() and self.bShowCharList then
    local tbSelect = {}
    for _, v in ipairs(self.tbSelectCharList) do
      table.insert(tbSelect, v.nCharId)
    end
    self._mapNode.goCharList:ShowList(tbSelect)
    self._mapNode.btnCharListMask.gameObject:SetActive(true)
  end
end

function BuildGeneratorCharCtrl:RefreshCharList()
  for i = 1, 3 do
    local bEmpty = self.tbSelectCharList[i].nCharId == 0
    self._mapNode.imgEmptyChar[i].gameObject:SetActive(bEmpty)
    self._mapNode.imgCharBg[i].gameObject:SetActive(not bEmpty)
    self._mapNode.txtPotentialCount[i].gameObject:SetActive(not bEmpty)
    if bEmpty then
      NovaAPI.SetTMPText(self._mapNode.txtCharName[i], ConfigTable.GetUIText("Potential_Preselection_Char_Empty"))
    else
      local nCharId = self.tbSelectCharList[i].nCharId
      local mapCharCfg = ConfigTable.GetData_Character(nCharId)
      if mapCharCfg ~= nil then
        local nSkinId = PlayerData.Char:GetCharSkinId(nCharId)
        local mapCharSkin = ConfigTable.GetData_CharacterSkin(nSkinId)
        local sFrame = AllEnum.FrameType_New.BoardFrame .. AllEnum.BoardFrameColor[mapCharCfg.Grade]
        self:SetPngSprite(self._mapNode.imgCharIcon[i], mapCharSkin.Icon .. AllEnum.CharHeadIconSurfix.XXL)
        self:SetAtlasSprite(self._mapNode.imgCharFrame[i], "12_rare", sFrame)
        self:SetAtlasSprite(self._mapNode.imgCharElement[i], "12_rare", AllEnum.Char_Element[mapCharCfg.EET].icon)
        NovaAPI.SetTMPText(self._mapNode.txtCharName[i], mapCharCfg.Name)
        NovaAPI.SetTMPText(self._mapNode.txtPotentialCount[i], 0)
      end
    end
  end
end

function BuildGeneratorCharCtrl:RefreshPotentialList()
  local bEmpty = true
  self.nSelectId = nil
  self.nSelectCharIdx = 0
  local nPotentialCount = 0
  for k, v in ipairs(self.tbSelectCharList) do
    local nAllCount = 0
    local nSelectId = 0
    if 0 < v.nCharId then
      bEmpty = false
      if v.tbPotential == nil then
        v.tbPotential = self:GetAllPotentialList(v.nCharId, k)
      end
      for style, tb in ipairs(v.tbPotential) do
        for _, data in ipairs(tb) do
          nAllCount = nAllCount + data.nLevel
          if 0 < data.nLevel and nSelectId == 0 then
            nSelectId = data.nId
          end
        end
      end
      nPotentialCount = nPotentialCount + nAllCount
      if self.nSelectId == nil then
        if self:IsPreviewMode() then
          if nSelectId ~= 0 then
            self.nSelectId = nSelectId
          end
        elseif v.tbPotential[1] and v.tbPotential[1][1] then
          self.nSelectId = v.tbPotential[1][1].nId
        end
        self.nSelectCharIdx = k
      end
      self._mapNode.PotentialList[k]:RefreshPotential(v.nCharId, v.tbPotential, self._mapNode.PotentialDepotItem, k == 1, self._panel.nPanelType)
      self._mapNode.PotentialList[k]:ShowAllCount(false)
    end
    local sCount
    local nCharTotalCountLimit = k == 1 and self._panel.nPotentialCountLimintMain or self._panel.nPotentialCountLimintSub
    if nAllCount > nCharTotalCountLimit then
      sCount = orderedFormat("<color=#ed4d6b>{0}</color>/{1}", nAllCount, nCharTotalCountLimit)
    elseif nAllCount < nCharTotalCountLimit then
      sCount = orderedFormat("<color=#ec6d21>{0}</color>/{1}", nAllCount, nCharTotalCountLimit)
    else
      sCount = orderedFormat("{0}/{1}", nAllCount, nCharTotalCountLimit)
    end
    NovaAPI.SetTMPText(self._mapNode.txtPotentialCount[k], sCount)
  end
  self._mapNode.goEmpty.gameObject:SetActive(bEmpty)
  self._mapNode.goPotential.gameObject:SetActive(not bEmpty)
  if not bEmpty then
    if self.nSelectId ~= nil and self.nSelectId ~= 0 then
      self._mapNode.potentialCardRoot.gameObject:SetActive(true)
      EventManager.Hit("SelectDepotPotential", self.nSelectId)
    else
      self._mapNode.potentialCardRoot.gameObject:SetActive(false)
    end
    self._mapNode.potentialEmpty.gameObject:SetActive(self:IsPreviewMode() and nPotentialCount == 0)
    
    local function wait()
      coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
      LayoutRebuilder.ForceRebuildLayoutImmediate(self._mapNode.rtPotentialContent)
    end
    
    cs_coroutine.start(wait)
    self:InitSwitch()
  end
end

function BuildGeneratorCharCtrl:RefreshSelectPotential(bPlayAnim)
  self._mapNode.PotentialCard.gameObject:SetActive(true)
  local potentialCfg = ConfigTable.GetData("Potential", self.nSelectId)
  if nil ~= potentialCfg then
    self.nSelectCharIdx = 0
    for k, v in ipairs(self.tbSelectCharList) do
      if v.nCharId == potentialCfg.CharId then
        self.nSelectCharIdx = k
        break
      end
    end
    local nLevel = 0
    local nMaxLevel = 0
    local nCurType = 0
    local nTotalSub = 0
    local nCharTotalCountLimit = self.nSelectCharIdx == 1 and self._panel.nPotentialCountLimintMain or self._panel.nPotentialCountLimintSub
    local nCharTypeLimit = self.nSelectCharIdx == 1 and self._panel.nTypeLimitMain or self._panel.nTypeLimitSub
    self.nSelectSpecialCount = 0
    self.bSelectSpecial = false
    local mapData = self.tbSelectCharList[self.nSelectCharIdx]
    if mapData ~= nil then
      for nType, tb in ipairs(mapData.tbPotential) do
        for _, data in ipairs(tb) do
          if data.nId == self.nSelectId then
            nLevel = data.nLevel
            nMaxLevel = data.nMaxLevel
            self.bSelectSpecial = data.nSpecial == 1
          end
          if data.nSpecial == 1 then
            self.nSelectSpecialCount = self.nSelectSpecialCount + data.nLevel
          end
          if 0 < data.nLevel then
            nCurType = nCurType + 1
          end
        end
      end
      nTotalSub = nCharTotalCountLimit - mapData.nTotalCount
    end
    self.nSelectLevel = nLevel
    self.nLastSelectLevel = nLevel
    nLevel = math.max(nLevel, 1)
    local nTotalmax = self.nSelectLevel + nTotalSub
    nMaxLevel = math.min(nTotalmax, nMaxLevel)
    nMaxLevel = math.min(self._panel.nPotentialMaxLevel, nMaxLevel)
    if nMaxLevel < 0 then
      nMaxLevel = 0
    end
    if nCharTypeLimit <= nCurType and self.nSelectLevel == 0 then
      nMaxLevel = 0
    end
    local bSimple = PlayerData.StarTower:GetPotentialDescSimple()
    if bPlayAnim then
      self._mapNode.animPotentialCard:Play("potentialCardRoot_in", 0, 0)
    end
    local mapAdd = PlayerData.Equipment:GetEnhancedPotential(potentialCfg.CharId)
    local nAdd = mapAdd[self.nSelectId] or 0
    NovaAPI.SetTMPText(self._mapNode.txt_PotentialCardTips, orderedFormat(ConfigTable.GetUIText("BuildModifier_PotentialPopupTitle2"), nAdd))
    self._mapNode.txt_PotentialCardTips.gameObject:SetActive(0 < nAdd and 0 < self.nSelectLevel)
    self._mapNode.PotentialCard:SetPotentialItem(self.nSelectId, self.nSelectLevel == 0 and 1 or nAdd + nLevel, nil, bSimple, nil, 0, AllEnum.PotentialCardType.CharInfo)
    self._mapNode.PotentialCard:ChangeWordRaycast(true)
    self._mapNode.goQuantitySelector.gameObject:SetActive(not self:IsPreviewMode())
    if not self:IsPreviewMode() then
      local function callback(nCount)
        self.nSelectLevel = nCount
        
        self:RefreshPotentialCount()
      end
      
      local function addCallback()
        return self:CheckPotentialSpecialCount() and self:CheckPotentialTypeCount() and self:CheckPotentialLevelLimit() and self:CheckTotalCount()
      end
      
      self._mapNode.goQuantitySelector:Init(callback, self.nSelectLevel, nMaxLevel, false, true, addCallback)
    end
  end
end

function BuildGeneratorCharCtrl:RefreshPotentialCount()
  if self.nSelectCharIdx ~= 0 then
    local bSimple = PlayerData.StarTower:GetPotentialDescSimple()
    local nLevel = math.max(self.nSelectLevel, 1)
    local nAdd = 0
    local potentialCfg = ConfigTable.GetData("Potential", self.nSelectId)
    if potentialCfg ~= nil then
      local mapAdd = PlayerData.Equipment:GetEnhancedPotential(potentialCfg.CharId)
      nAdd = mapAdd[self.nSelectId] or 0
    end
    NovaAPI.SetTMPText(self._mapNode.txt_PotentialCardTips, orderedFormat(ConfigTable.GetUIText("BuildModifier_PotentialPopupTitle2"), nAdd))
    self._mapNode.txt_PotentialCardTips.gameObject:SetActive(0 < nAdd and 0 < self.nSelectLevel)
    self._mapNode.PotentialCard:SetPotentialItem(self.nSelectId, self.nSelectLevel == 0 and 1 or nAdd + nLevel, nil, bSimple, nil, 0, AllEnum.PotentialCardType.CharInfo)
    self._mapNode.PotentialCard:ChangeWordRaycast(true)
    if self._mapNode.PotentialList[self.nSelectCharIdx] ~= nil then
      self._mapNode.PotentialList[self.nSelectCharIdx]:RefreshPotentialLevel(self.nSelectId, self.nSelectLevel, self.nLastSelectLevel)
    end
    self.nLastSelectLevel = self.nSelectLevel
    self.nSelectSpecialCount = 0
    local mapData = self.tbSelectCharList[self.nSelectCharIdx]
    if mapData ~= nil then
      local nAllCount = 0
      for nType, tb in ipairs(mapData.tbPotential) do
        for _, data in ipairs(tb) do
          if data.nId == self.nSelectId then
            data.nLevel = self.nSelectLevel
          end
          nAllCount = nAllCount + data.nLevel
          if data.nSpecial == 1 then
            self.nSelectSpecialCount = self.nSelectSpecialCount + data.nLevel
          end
        end
      end
      mapData.nTotalCount = nAllCount
      local nCharTotalCountLimit = self.nSelectCharIdx == 1 and self._panel.nPotentialCountLimintMain or self._panel.nPotentialCountLimintSub
      local sCount
      if nAllCount > nCharTotalCountLimit then
        sCount = orderedFormat("<color=#ed4d6b>{0}</color>/{1}", nAllCount, nCharTotalCountLimit)
      elseif nAllCount < nCharTotalCountLimit then
        sCount = orderedFormat("<color=#ec6d21>{0}</color>/{1}", nAllCount, nCharTotalCountLimit)
      else
        sCount = orderedFormat("{0}/{1}", nAllCount, nCharTotalCountLimit)
      end
      NovaAPI.SetTMPText(self._mapNode.txtPotentialCount[self.nSelectCharIdx], sCount)
    end
  end
  self:SetTotalCount()
  self:SetNeedRepair()
end

function BuildGeneratorCharCtrl:InitSwitch()
  local bSimple = PlayerData.StarTower:GetPotentialDescSimple()
  self._mapNode.btnSwitch_on.gameObject:SetActive(bSimple)
  self._mapNode.btnSwitch_off.gameObject:SetActive(not bSimple)
end

function BuildGeneratorCharCtrl:GetAllPotentialList(nCharId, nIndex, tbPotential)
  local tbAllPotential = {}
  local charPotentialCfg = PlayerData.Char:GetCharPotentialList(nCharId)
  if charPotentialCfg ~= nil then
    if nIndex == 1 then
      tbAllPotential = charPotentialCfg.master
    else
      tbAllPotential = charPotentialCfg.assist
    end
  end
  local tbSortList = {}
  for style, tb in ipairs(tbAllPotential) do
    tbSortList[style] = {}
    for _, data in ipairs(tb) do
      local itemCfg = ConfigTable.GetData_Item(data.nId)
      if itemCfg ~= nil then
        local nLevel = 0
        if tbPotential ~= nil and 0 < #tbPotential then
          for _, v in ipairs(tbPotential) do
            if v.nId == data.nId then
              nLevel = v.nLevel
              break
            end
          end
        end
        data.nLevel = nLevel
        local nSpecial = itemCfg.Stype == GameEnum.itemStype.SpecificPotential and 1 or 0
        local nMaxLevel = nSpecial == 1 and 1 or ConfigTable.GetConfigNumber("PotentialPreselectionMaxLevel")
        table.insert(tbSortList[style], {
          nId = data.nId,
          nLevel = data.nLevel,
          nMaxLevel = nMaxLevel,
          nSpecial = nSpecial,
          nRarity = itemCfg.Rarity
        })
      end
    end
    table.sort(tbSortList[style], function(a, b)
      if a.nSpecial == b.nSpecial then
        if a.nRarity == b.nRarity then
          if a.nLevel == b.nLevel then
            return a.nId < b.nId
          end
          return a.nLevel > b.nLevel
        end
        return a.nRarity < b.nRarity
      end
      return a.nSpecial > b.nSpecial
    end)
  end
  return tbSortList
end

function BuildGeneratorCharCtrl:SetEmpty()
  if not self:IsPreviewMode() then
    local tbSelect = {}
    for _, v in ipairs(self.tbSelectCharList) do
      table.insert(tbSelect, v.nCharId)
    end
    self._mapNode.goCharList:ShowList(tbSelect)
    self._mapNode.btnCharListMask.gameObject:SetActive(true)
    self.bShowCharList = true
  end
end

function BuildGeneratorCharCtrl:CheckChange()
  local bChange = false
  local tbChangeChar = {}
  if self.initPreselectData ~= nil and next(self.initPreselectData) ~= nil then
    local tbCharPotential = self.initPreselectData.tbCharPotential
    for k, v in ipairs(self.tbSelectCharList) do
      if tbCharPotential[k].nCharId ~= v.nCharId then
        bChange = true
        table.insert(tbChangeChar, tbCharPotential[k].nCharId)
      end
      if v.tbPotential ~= nil and tbCharPotential[k].tbPotential == nil then
        bChange = true
        break
      end
      local tbTemp = {}
      for _, data in ipairs(tbCharPotential[k].tbPotential) do
        tbTemp[data.nId] = data.nLevel
      end
      if v.tbPotential ~= nil and tbCharPotential[k].tbPotential ~= nil then
        for nType, tb in ipairs(v.tbPotential) do
          for _, potential in ipairs(tb) do
            local nInitLevel = tbTemp[potential.nId] or 0
            if nInitLevel ~= potential.nLevel then
              bChange = true
              break
            end
          end
        end
      end
    end
  else
    for k, v in ipairs(self.tbSelectCharList) do
      if v.nCharId ~= 0 then
        bChange = true
        break
      end
    end
  end
  return bChange, tbChangeChar
end

function BuildGeneratorCharCtrl:ClosePanel(bCloseList)
  PlayerData.Filter:Reset(self.tbOption)
  self.gameObject:SetActive(false)
end

function BuildGeneratorCharCtrl:Awake()
  if self.tbSelectCharList == nil then
    self.nTeamIndex = 0
    self.sPresetName = ""
    self.bShowCharList = false
    self.initPreselectData = {}
  end
  self._panel.nPanelType = AllEnum.PreselectionPanelType.Create
end

function BuildGeneratorCharCtrl:OnEnable()
  self.gameObject:SetActive(false)
end

function BuildGeneratorCharCtrl:OnDisable()
  PlayerData.Filter:Reset(self.tbOption)
end

function BuildGeneratorCharCtrl:OnDestroy()
end

function BuildGeneratorCharCtrl:OpenPanel()
  self.gameObject:SetActive(true)
  self.initPreselectData = {
    nId = 0,
    sName = "",
    bPreference = false,
    tbCharPotential = {},
    nTimestamp = 0
  }
  for i = 1, 3 do
    local mapCharInfo = self._panel.mapCharInfo[i]
    if mapCharInfo ~= nil then
      local nCharId = mapCharInfo.nTid
      local nCharTotal = 0
      local tbPotential = {}
      for _, data in ipairs(mapCharInfo.tbPotentials) do
        table.insert(tbPotential, {
          nId = data.nId,
          nLevel = data.nLevel
        })
        nCharTotal = nCharTotal + data.nLevel
      end
      table.insert(self.initPreselectData.tbCharPotential, {
        nCharId = nCharId,
        tbPotential = tbPotential,
        nPotentialCount = nCharTotal
      })
    else
      table.insert(self.initPreselectData.tbCharPotential, {
        nCharId = 0,
        tbPotential = {},
        nPotentialCount = 0
      })
    end
  end
  self.tbOption = {
    AllEnum.ChooseOption.Char_Element,
    AllEnum.ChooseOption.Char_Rarity,
    AllEnum.ChooseOption.Char_PowerStyle,
    AllEnum.ChooseOption.Char_TacticalStyle,
    AllEnum.ChooseOption.Char_AffiliatedForces
  }
  self._mapNode.goCharList.gameObject:SetActive(self.bShowCharList)
  self._mapNode.btnCharListMask.gameObject:SetActive(self.bShowCharList)
  self._mapNode.PotentialDepotItem.gameObject:SetActive(false)
  self._mapNode.btnUse.gameObject:SetActive(self.tbBuildChar ~= nil)
  self.nSelectId = nil
  self.nSelectCharIdx = 0
  self.nSelectLevel = 0
  self.nLastSelectLevel = 0
  self.curPreselectData = clone(self.initPreselectData)
  self:InitSelectList()
  self:RefreshContent()
  self:SetTotalCount()
  self:SetNeedRepair()
  self:ResetListScrollPos()
end

function BuildGeneratorCharCtrl:ResetListScrollPos()
  if self.bShowCharList then
    self._mapNode.goCharList:ResetScrollPos()
  end
  local scrPotential = self._mapNode.rtPotentialContent:GetComponentInParent(typeof(CS.UnityEngine.UI.ScrollRect))
  
  local function reset()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    if scrPotential ~= nil then
      scrPotential.verticalNormalizedPosition = 1
    end
  end
  
  cs_coroutine.start(reset)
end

function BuildGeneratorCharCtrl:RestorePanel()
  if self.tbSelectCharList == nil or self.curPreselectData == nil then
    return
  end
  local goCharList = self._mapNode.goCharList
  local tbListChar
  if self.bShowCharList and goCharList.curChar ~= nil then
    tbListChar = clone(goCharList.curChar)
  end
  self.gameObject:SetActive(true)
  goCharList.gameObject:SetActive(self.bShowCharList)
  self._mapNode.btnCharListMask.gameObject:SetActive(self.bShowCharList)
  self._mapNode.PotentialDepotItem.gameObject:SetActive(false)
  self._mapNode.btnUse.gameObject:SetActive(self.tbBuildChar ~= nil)
  self.nSelectId = nil
  self.nSelectCharIdx = 0
  self.nSelectLevel = 0
  self.nLastSelectLevel = 0
  self:RefreshContent()
  self:SetTotalCount()
  self:SetNeedRepair()
  if tbListChar ~= nil then
    goCharList:ShowList(tbListChar)
  end
end

function BuildGeneratorCharCtrl:CheckCharNeedAdjust()
  for i = 1, 3 do
    local mapData = self.tbSelectCharList[i]
    local nCharId = self.tbSelectCharList[i].nCharId
    local mapCharData = PlayerData.Char:GetCharDataByTid(nCharId)
    if mapCharData == nil and nCharId ~= 0 then
      return true, 1
    end
    if mapData ~= nil then
      local nTotalType = 0
      local nTotalCount = 0
      local nCharTotalCountLimit = i == 1 and self._panel.nPotentialCountLimintMain or self._panel.nPotentialCountLimintSub
      local nCharTypeLimit = i == 1 and self._panel.nTypeLimitMain or self._panel.nTypeLimitSub
      if mapData.tbPotential ~= nil then
        for nType, tb in ipairs(mapData.tbPotential) do
          for _, data in ipairs(tb) do
            if data.nLevel > self._panel.nPotentialMaxLevel then
              return true, 2
            end
            if 0 < data.nLevel then
              nTotalType = nTotalType + 1
              nTotalCount = nTotalCount + data.nLevel
            end
          end
        end
        if nCharTypeLimit < nTotalType then
          return true, 3
        end
        if nCharTotalCountLimit < nTotalCount then
          return true, 4
        end
      end
    end
  end
  return false
end

function BuildGeneratorCharCtrl:SetNeedRepair()
  local bNeedRepair = self:CheckCharNeedAdjust()
  self._mapNode.rtListFullTips:SetActive(bNeedRepair)
  self._mapNode.btnRepair.gameObject:SetActive(bNeedRepair)
  self._mapNode.btnSave2.gameObject:SetActive(not bNeedRepair)
  self._mapNode.btnSave.gameObject:SetActive(bNeedRepair)
end

function BuildGeneratorCharCtrl:OnBtnClick_Repair()
  for i = 1, 3 do
    local mapData = self.tbSelectCharList[i]
    if mapData ~= nil and mapData.tbPotential ~= nil then
      local nTypeLimit = i == 1 and self._panel.nTypeLimitMain or self._panel.nTypeLimitSub
      local nCountLimit = i == 1 and self._panel.nPotentialCountLimintMain or self._panel.nPotentialCountLimintSub
      local tbAll = {}
      local tbStyle = {}
      for nStyle, tb in ipairs(mapData.tbPotential) do
        for _, data in ipairs(tb) do
          table.insert(tbAll, data)
          tbStyle[data] = nStyle
        end
      end
      local tbSpecial = {}
      for _, data in ipairs(tbAll) do
        if data.nSpecial == 1 and data.nLevel > 0 then
          table.insert(tbSpecial, data)
        end
      end
      table.sort(tbSpecial, function(a, b)
        return a.nId > b.nId
      end)
      for idx, data in ipairs(tbSpecial) do
        if idx <= 2 then
          data.nLevel = 1
        else
          data.nLevel = 0
        end
      end
      local tbCoreStyle = {}
      for _, data in ipairs(tbSpecial) do
        if data.nLevel > 0 then
          tbCoreStyle[tbStyle[data]] = true
        end
      end
      while true do
        local nType = 0
        local target
        local bTargetDiff = false
        for _, data in ipairs(tbAll) do
          if data.nLevel > 0 then
            nType = nType + 1
            if data.nSpecial ~= 1 then
              local bDiff = not tbCoreStyle[tbStyle[data]]
              local bBetter = false
              if target == nil then
                bBetter = true
              elseif bDiff ~= bTargetDiff then
                bBetter = bDiff
              elseif data.nLevel ~= target.nLevel then
                bBetter = data.nLevel < target.nLevel
              else
                bBetter = data.nId > target.nId
              end
              if bBetter then
                target = data
                bTargetDiff = bDiff
              end
            end
          end
        end
        if nTypeLimit >= nType or target == nil then
          break
        end
        target.nLevel = 0
      end
      local nPanelMaxLevel = self._panel.nPotentialMaxLevel
      if nPanelMaxLevel ~= nil then
        for _, data in ipairs(tbAll) do
          if nPanelMaxLevel < data.nLevel then
            data.nLevel = nPanelMaxLevel
          end
        end
      end
      for _, data in ipairs(tbAll) do
        if data.nLevel > data.nMaxLevel then
          data.nLevel = data.nMaxLevel
        end
      end
      while true do
        local nTotal = 0
        local target
        for _, data in ipairs(tbAll) do
          nTotal = nTotal + data.nLevel
          if 1 < data.nLevel and (target == nil or data.nLevel > target.nLevel or data.nLevel == target.nLevel and data.nId > target.nId) then
            target = data
          end
        end
        if nCountLimit >= nTotal or target == nil then
          break
        end
        target.nLevel = target.nLevel - 1
      end
      local nAllCount = 0
      for _, data in ipairs(tbAll) do
        nAllCount = nAllCount + data.nLevel
      end
      mapData.nTotalCount = nAllCount
    end
  end
  self:RefreshPotentialList()
  self:SetTotalCount()
  self:SetNeedRepair()
end

function BuildGeneratorCharCtrl:OnBtnClick_EditName()
  local function callback(sName)
    self.curPreselectData = PlayerData.PotentialPreselection:GetPreselectionById(self.curPreselectData.nId)
  end
  
  EventManager.Hit(EventId.OpenPanel, PanelId.PreselectionRename, self.curPreselectData, callback, self._panel.nPanelType ~= AllEnum.PreselectionPanelType.Preview)
end

function BuildGeneratorCharCtrl:OnBtnClick_CharList()
  if self._mapNode.goCharList.gameObject.activeSelf or self:IsPreviewMode() then
    return
  end
  self.bShowCharList = true
  local tbSelect = {}
  for _, v in ipairs(self.tbSelectCharList) do
    table.insert(tbSelect, v.nCharId)
  end
  self._mapNode.goCharList:ShowList(tbSelect)
  self._mapNode.btnCharListMask.gameObject:SetActive(true)
end

function BuildGeneratorCharCtrl:OnBtnClick_Preference()
  if self._panel.nPanelType == AllEnum.PreselectionPanelType.Preview then
    local tbCheckIn = {}
    local tbCheckOut = {}
    if self.curPreselectData.bPreference then
      table.insert(tbCheckOut, self.curPreselectData.nId)
    else
      table.insert(tbCheckIn, self.curPreselectData.nId)
    end
    
    local function callback()
      self.curPreselectData = PlayerData.PotentialPreselection:GetPreselectionById(self.curPreselectData.nId)
      self._mapNode.btn_PreferenceIcon.interactable = self.curPreselectData.bPreference
      NovaAPI.SetTMPColor(self._mapNode.txtLike, self.curPreselectData.bPreference and COLOR_PREFER or COLOR_NO_PREFER)
    end
    
    PlayerData.PotentialPreselection:SendPreselectionPreference(tbCheckIn, tbCheckOut, callback)
  end
end

function BuildGeneratorCharCtrl:OnBtnClick_Recycle()
  if self:IsPreviewMode() then
    return
  end
  
  local function ConfirmCallback()
    for i = 1, 3 do
      local mapData = self.tbSelectCharList[i]
      for _, tb in ipairs(mapData.tbPotential or {}) do
        for _, data in ipairs(tb) do
          data.nLevel = 0
        end
      end
      mapData.nTotalCount = 0
    end
    self.nSelectLevel = 0
    self.nLastSelectLevel = 0
    self:RefreshContent()
    self:SetTotalCount()
    self:SetNeedRepair()
  end
  
  local msg = {
    nType = AllEnum.MessageBox.Confirm,
    sContent = ConfigTable.GetUIText("BuildGenerator_ClearPotentialTips"),
    callbackConfirm = ConfirmCallback
  }
  EventManager.Hit(EventId.OpenMessageBox, msg)
end

function BuildGeneratorCharCtrl:GetSaveCharPotential()
  local tbCharPotential = {}
  for _, mapData in ipairs(self.tbSelectCharList) do
    local tbPotential = {}
    local nCharId = mapData.nCharId
    for _, tb in ipairs(mapData.tbPotential or {}) do
      for _, data in ipairs(tb) do
        if data.nLevel > 0 then
          local mapPotentialCfg = ConfigTable.GetData("Potential", data.nId)
          if mapPotentialCfg ~= nil then
            table.insert(tbPotential, {
              Id = data.nId,
              Level = data.nLevel
            })
          end
        end
      end
    end
    table.insert(tbCharPotential, {CharId = nCharId, Potentials = tbPotential})
  end
  return tbCharPotential
end

function BuildGeneratorCharCtrl:CheckSavePreselectionLimit()
  local tbAllPreselectionList = PlayerData.PotentialPreselection:GetPreselectionList()
  local nAllCount = ConfigTable.GetConfigNumber("PotentialPreselectionMaxCount")
  if nAllCount <= #tbAllPreselectionList then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Build_Max"))
    return false
  end
  return true
end

function BuildGeneratorCharCtrl:GetSystemPreviewSaveName()
  local sName = ConfigTable.GetUIText("Potential_Preselection_Name_Init")
  if self.sPresetName ~= nil and self.sPresetName ~= "" then
    sName = self.sPresetName
  end
  return sName
end

function BuildGeneratorCharCtrl:NormalizeShareCode(sShareCode)
  if sShareCode == nil or sShareCode == "" then
    return nil
  end
  sShareCode = sShareCode:gsub("-", "+")
  sShareCode = sShareCode:gsub("_", "/")
  local nMod = #sShareCode % 4
  if nMod ~= 0 then
    sShareCode = sShareCode .. string.rep("=", 4 - nMod)
  end
  return sShareCode
end

function BuildGeneratorCharCtrl:GetSavedSystemPreviewPreselection()
  local sSystemShareCode = self.curPreselectData and self.curPreselectData.sShareCode ~= nil and self:NormalizeShareCode(PlayerData.PotentialPreselection:PackShareCode(self.curPreselectData)) or nil
  if sSystemShareCode == nil then
    return nil
  end
  local tbAllPreselectionList = PlayerData.PotentialPreselection:GetPreselectionList()
  for _, mapPreselection in ipairs(tbAllPreselectionList) do
    local sShareCode = self:NormalizeShareCode(PlayerData.PotentialPreselection:PackShareCode(mapPreselection))
    if sShareCode == sSystemShareCode then
      return mapPreselection
    end
  end
  return nil
end

function BuildGeneratorCharCtrl:SaveAndApplySystemPreview(bUsePresetTeam)
end

function BuildGeneratorCharCtrl:SetTotalCount()
  local nTotalCount = 0
  for i = 1, 3 do
    nTotalCount = nTotalCount + self.tbSelectCharList[i].nTotalCount
  end
  local nTotalLimit = self._panel.nPotentialCountLimintSub * 2 + self._panel.nPotentialCountLimintMain
  local sCount
  if nTotalCount > nTotalLimit then
    sCount = orderedFormat("<color=#ed4d6b>{0}</color>/{1}", nTotalCount, nTotalLimit)
  elseif nTotalCount < nTotalLimit then
    sCount = orderedFormat("<color=#ec6d21>{0}</color>/{1}", nTotalCount, nTotalLimit)
  else
    sCount = orderedFormat("{0}/{1}", nTotalCount, nTotalLimit)
  end
  NovaAPI.SetTMPText(self._mapNode.txtPotentialPointNum, sCount)
end

function BuildGeneratorCharCtrl:OnBtnClick_UseSystemPreview(bCharDiff, bCharLock)
end

function BuildGeneratorCharCtrl:OnBtnClick_Use()
end

function BuildGeneratorCharCtrl:OnBtnClick_Cancel()
end

function BuildGeneratorCharCtrl:OnBtnClick_Edit()
  self._panel.nPanelType = AllEnum.PreselectionPanelType.Edit
  self:ChangePanel()
  self:RefreshContent()
end

function BuildGeneratorCharCtrl:OnBtnClick_Share()
  if self.initPreselectData ~= nil and next(self.initPreselectData) ~= nil then
    local sCode = PlayerData.PotentialPreselection:PackShareCode(self.initPreselectData)
    if sCode ~= nil then
      CS.UnityEngine.GUIUtility.systemCopyBuffer = sCode
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Share_Suc"))
    else
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Share_Fail"))
    end
  end
end

function BuildGeneratorCharCtrl:OnBtnClick_Delete()
end

function BuildGeneratorCharCtrl:OnBtnClick_Save()
  local bNeedAd, nReason = self:CheckCharNeedAdjust()
  if bNeedAd then
    local sReason = ConfigTable.GetUIText("BuildGenerator_CharSaveErr_" .. nReason)
    EventManager.Hit(EventId.OpenMessageBox, sReason)
    return
  end
  self._panel.mapCharInfo = {}
  for i = 1, 3 do
    if self.tbSelectCharList[i] ~= nil then
      self._panel.mapCharInfo[i] = {}
      self._panel.mapCharInfo[i].nTid = self.tbSelectCharList[i].nCharId
      local nTotalCount = 0
      local tbPotential = {}
      local nTypeCount = 0
      for _, tb in ipairs(self.tbSelectCharList[i].tbPotential) do
        for _, data in ipairs(tb) do
          if 0 < data.nLevel then
            table.insert(tbPotential, {
              nId = data.nId,
              nLevel = data.nLevel
            })
            nTotalCount = nTotalCount + data.nLevel
            nTypeCount = nTypeCount + 1
          end
        end
      end
      self._panel.mapCharInfo[i].nPotentialCount = nTotalCount
      self._panel.mapCharInfo[i].tbPotentials = tbPotential
      self._panel.mapCharInfo[i].nTypeCount = nTypeCount
    else
      self._panel.mapCharInfo[i] = {}
      self._panel.mapCharInfo[i].nTid = 0
      self._panel.mapCharInfo[i].tbPotentials = {}
      self._panel.mapCharInfo[i].nPotentialCount = 0
      self._panel.mapCharInfo[i].nTypeCount = 0
    end
  end
  self.gameObject:SetActive(false)
  self._panel:ConfirmEditChar()
end

function BuildGeneratorCharCtrl:OnBtnClick_Abandon()
  local msg = {
    nType = AllEnum.MessageBox.Confirm,
    sContent = ConfigTable.GetUIText("BuildGenerator_AbandonCharPotentialHint"),
    callbackConfirm = function()
      self:OpenPanel()
    end
  }
  EventManager.Hit(EventId.OpenMessageBox, msg)
end

function BuildGeneratorCharCtrl:OnBtnClick_SetDes()
  PlayerData.StarTower:SetPotentialDescSimple(false)
  EventManager.Hit("SelectDepotPotential", self.nSelectId)
  self._mapNode.btnSwitch_on.gameObject:SetActive(false)
  self._mapNode.btnSwitch_off.gameObject:SetActive(true)
end

function BuildGeneratorCharCtrl:OnBtnClick_SetSimpleDes()
  PlayerData.StarTower:SetPotentialDescSimple(true)
  EventManager.Hit("SelectDepotPotential", self.nSelectId)
  self._mapNode.btnSwitch_on.gameObject:SetActive(true)
  self._mapNode.btnSwitch_off.gameObject:SetActive(false)
end

function BuildGeneratorCharCtrl:OnEvent_SelectPreselectionChar(tbChar)
  for i = 1, 3 do
    if tbChar[i] == nil then
      self.tbSelectCharList[i].nCharId = 0
      self.tbSelectCharList[i].tbPotential = nil
      self.tbSelectCharList[i].nTotalCount = 0
    elseif self.tbSelectCharList[i].nCharId == 0 or self.tbSelectCharList[i].nCharId ~= tbChar[i] then
      self.tbSelectCharList[i].nCharId = tbChar[i]
      self.tbSelectCharList[i].tbPotential = nil
      self.tbSelectCharList[i].nTotalCount = 0
    end
  end
  self:RefreshCharList()
end

function BuildGeneratorCharCtrl:OnEvent_CloseCharList(tbChar)
  local function confirmCallback()
    for i = 1, 3 do
      if tbChar[i] == nil then
        self.tbSelectCharList[i].nCharId = 0
        
        self.tbSelectCharList[i].tbPotential = nil
        self.tbSelectCharList[i].nTotalCount = 0
      elseif self.tbSelectCharList[i].nCharId == 0 or self.tbSelectCharList[i].nCharId ~= tbChar[i] then
        self.tbSelectCharList[i].nCharId = tbChar[i]
        self.tbSelectCharList[i].tbPotential = nil
        self.tbSelectCharList[i].nTotalCount = 0
      end
    end
    self._mapNode.btnCharListMask.gameObject:SetActive(false)
    local nAnimLen = NovaAPI.GetAnimClipLength(self._mapNode.animCharList, {
      "charList_out"
    })
    if nAnimLen == 0 or nAnimLen == nil then
      nAnimLen = 0.05
    end
    self._mapNode.animCharList:Play("charList_out")
    EventManager.Hit(EventId.TemporaryBlockInput, 0.26)
    self:AddTimer(1, 0.26, function()
      self._mapNode.goCharList:CloseList()
      self.bShowCharList = false
      self:RefreshContent()
      self:SetTotalCount()
      self:SetNeedRepair()
    end, true, true, true)
  end
  
  local tbChangeChar = {}
  for k, v in ipairs(self.tbSelectCharList) do
    local nCharId = v.nCharId
    if tbChar[k] ~= nCharId and v.nCharId ~= 0 then
      local mapCharData = PlayerData.Char:GetCharDataByTid(v.nCharId)
      if mapCharData ~= nil then
        table.insert(tbChangeChar, nCharId)
      end
    end
  end
  if 0 < #tbChangeChar then
    local sContentSub = ""
    for k, v in ipairs(tbChangeChar) do
      local mapCharCfg = ConfigTable.GetData_Character(v)
      if mapCharCfg ~= nil then
        sContentSub = sContentSub .. mapCharCfg.Name
        if k ~= #tbChangeChar then
          sContentSub = sContentSub .. ", "
        end
      end
    end
    local msg = {
      nType = AllEnum.MessageBox.Confirm,
      sContent = ConfigTable.GetUIText("Potential_Preselection_Char_Change"),
      sContentSub = sContentSub,
      callbackConfirm = confirmCallback
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
  else
    confirmCallback()
  end
end

function BuildGeneratorCharCtrl:OnEvent_SelectPotential(nPotentialId, nLevel, nPotentialAdd, btn)
  if self._panel == nil then
    return
  end
  if self._panel.nPanelState ~= 2 then
    return
  end
  local bPlayAnim = self.nSelectId ~= nPotentialId
  self.nSelectId = nPotentialId
  self:RefreshSelectPotential(bPlayAnim)
end

function BuildGeneratorCharCtrl:OnEvent_Back(nPanelId)
  if self._panel == nil then
    return
  end
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if self._panel.nPanelState ~= 2 then
    return
  end
  if not self:IsPreviewMode() then
    if self.bShowCharList then
      local bCloseCharList = true
      if self._panel.nPanelType == AllEnum.PreselectionPanelType.Create then
        for _, v in ipairs(self.tbSelectCharList) do
          if v.nCharId == 0 then
            bCloseCharList = false
            break
          end
        end
      end
      if bCloseCharList then
        for _, v in ipairs(self.tbSelectCharList) do
          if v.nCharId ~= nil and v.nCharId ~= 0 and PlayerData.Char:GetCharDataByTid(v.nCharId) == nil then
            bCloseCharList = false
            break
          end
        end
      end
      if bCloseCharList then
        self._mapNode.btnCharListMask.gameObject:SetActive(false)
        local nAnimLen = NovaAPI.GetAnimClipLength(self._mapNode.animCharList, {
          "charList_out"
        })
        self._mapNode.animCharList:Play("charList_out")
        EventManager.Hit(EventId.TemporaryBlockInput, 0.26)
        self:AddTimer(1, 0.26, function()
          self._mapNode.goCharList:CloseList()
          self.bShowCharList = false
        end, true, true, true)
        return
      end
    end
    local bChange, tbChangeChar = self:CheckChange()
    if bChange then
      local msg = {
        nType = AllEnum.MessageBox.Confirm,
        sContent = ConfigTable.GetUIText("BuildGenerator_CharPotentialUnSaveHint"),
        callbackConfirm = function()
          self._panel:CloseCharEditor()
        end
      }
      EventManager.Hit(EventId.OpenMessageBox, msg)
      return
    end
  end
  self._panel:CloseCharEditor()
end

function BuildGeneratorCharCtrl:OnEvent_BackHome(nPanelId)
  if self._panel == nil then
    return
  end
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if self._panel.nPanelState ~= 2 then
    return
  end
  if not self:IsPreviewMode() then
    local bChange, tbChangeChar = self:CheckChange()
    if bChange then
      local msg = {
        nType = AllEnum.MessageBox.Confirm,
        sContent = ConfigTable.GetUIText("BuildGenerator_CharPotentialUnSaveHint"),
        callbackConfirm = function()
          PanelManager.Home()
        end
      }
      EventManager.Hit(EventId.OpenMessageBox, msg)
      return
    end
  end
  PanelManager.Home()
end

return BuildGeneratorCharCtrl

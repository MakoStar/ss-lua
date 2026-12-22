local PotentialPreselectionEditCtrl = class("PotentialPreselectionEditCtrl", BaseCtrl)
local LayoutRebuilder = CS.UnityEngine.UI.LayoutRebuilder
PotentialPreselectionEditCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  txtPreselectionName = {sComponentName = "TMP_Text"},
  btnEditName = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_EditName"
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
  btnAbandon = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Abandon"
  },
  txtBtnAbandon = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Edit_Abandon"
  },
  btnSelectPotential = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_SelectPotential"
  },
  btnSelectDisc = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_SelectDisc"
  },
  imgOff = {nCount = 2},
  imgOn = {nCount = 2},
  txtSelectPotential = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_SelectSwitch_Potential"
  },
  txtSelectDisc = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_SelectSwitch_Disc"
  },
  goCharFormationList = {},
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
  goCharNone = {nCount = 3},
  txtCharNone = {
    nCount = 3,
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_NotOwned"
  },
  goDiscFormationList = {},
  txtSelectMainDisc = {
    sComponentName = "TMP_Text",
    sLanguageId = "DiscFormation_MainTitle"
  },
  txtSelectSubDisc = {
    sComponentName = "TMP_Text",
    sLanguageId = "DiscFormation_SubTitle"
  },
  goMainDisc = {
    nCount = 3,
    sCtrlName = "Game.UI.PotentialPreselection.DiscItemCtrl"
  },
  btnSelectMainDisc = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_MainDiscList"
  },
  goSubDisc = {
    nCount = 3,
    sCtrlName = "Game.UI.PotentialPreselection.DiscItemCtrl"
  },
  btnSelectSubDisc = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_SubDiscList"
  },
  imgMainDiscBg = {sComponentName = "Image"},
  imgSubDiscBg = {sComponentName = "Image"},
  goEmpty = {
    sNodeName = "---empty---"
  },
  txt_Empty = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Select_Char"
  },
  txtDiscSaveTips = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_NoneDiscSaveable"
  },
  goPotential = {
    sNodeName = "---potential---"
  },
  aniPotential = {
    sNodeName = "---potential---",
    sComponentName = "Animator"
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
    sCtrlName = "Game.UI.PotentialPreselection.CharPotentialListCtrl"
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
  goPotentialCardQuantitySelector = {
    sCtrlName = "Game.UI.TemplateEx.TemplateQuantitySelectorCtrl"
  },
  btnPreferPotential = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_PreferPotential"
  },
  imgPreferPotentialOn = {},
  imgPreferPotentialOff = {},
  potentialEmpty = {},
  txt_EmptyPotential = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Potential_Empty"
  },
  goDiscSkill = {
    sNodeName = "---discSkill---"
  },
  aniDiscSkill = {
    sNodeName = "---discSkill---",
    sComponentName = "Animator"
  },
  animDiscSkill = {
    sNodeName = "discSkillItemRoot",
    sComponentName = "Animator"
  },
  goDiscSkillItem = {
    sCtrlName = "Game.UI.TemplateEx.TemplateDiscSkillCardCtrl"
  },
  goDiscSkillQuantitySelector = {
    sCtrlName = "Game.UI.TemplateEx.TemplateQuantitySelectorCtrl"
  },
  HarmonySkillItem = {},
  txtMainSkillTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Disc_MainSkill_Title"
  },
  txtMainSubSkillTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Disc_MainSkill_TitleTip"
  },
  txtMainSkillEmpty = {
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_Disc_MainSkillNone"
  },
  txtHarmonySkillTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Disc_SubSkill_Title"
  },
  txtHarmonySkillSubTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Disc_SubSkill_TitleTip"
  },
  txtNoteEmpty = {
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_Disc_NoteNone"
  },
  DiscSkillDepotItem = {
    nCount = 3,
    sCtrlName = "Game.UI.StarTower.Depot.DepotDiscMainSkillItemCtrl"
  },
  goDiscSkillNone = {nCount = 3},
  txtDiscSkillNone = {
    nCount = 3,
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_NotOwned"
  },
  rtHarmony = {sComponentName = "Transform"},
  txtNeedNote = {
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_Disc_NoteNeed"
  },
  imgNeedNote = {nCount = 13, sComponentName = "Image"},
  txtNoteCount = {nCount = 13, sComponentName = "TMP_Text"},
  svNoteListBg = {},
  goCharList = {
    sNodeName = "---charList---",
    sCtrlName = "Game.UI.PotentialPreselection.PotentialPreselectionCharListCtrl"
  },
  animCharList = {
    sNodeName = "---charList---",
    sComponentName = "Animator"
  },
  btnListMask = {},
  goDiscList = {
    sNodeName = "---discList---",
    sCtrlName = "Game.UI.PotentialPreselection.DiscListCtrl"
  },
  animDiscList = {
    sNodeName = "---discList---",
    sComponentName = "Animator"
  }
}
PotentialPreselectionEditCtrl._mapEventConfig = {
  SelectPreselectionChar = "OnEvent_SelectPreselectionChar",
  ClosePreselectionCharList = "OnEvent_CloseCharList",
  SelectDepotPotential = "OnEvent_SelectPotential",
  ClosePreselectionDiscList = "OnEvent_CloseDiscList",
  SelectDepotDiscSkill = "OnEvent_SelectDiscSkill",
  [EventId.UIBackConfirm] = "OnEvent_Back",
  [EventId.UIHomeConfirm] = "OnEvent_BackHome"
}
PotentialPreselectionEditCtrl._mapRedDotConfig = {}
local COLOR_PREFER = Color(0.14901960784313725, 0.25882352941176473, 0.47058823529411764)
local COLOR_NO_PREFER = Color(0.5803921568627451, 0.6666666666666666, 0.7529411764705882)
local _, COLOR_DISC_BG_EMPTY = ColorUtility.TryParseHtmlString("#264278CC")
local _, COLOR_DISC_BG_FILLED = ColorUtility.TryParseHtmlString("#4c74d6")
local TAB_POTENTIAL = 1
local TAB_DISC = 2
local HARMONY_ITEM_CTRL = "Game.UI.PotentialPreselection.DiscHarmonySkillItemCtrl"
local HARMONY_MIN_COUNT = 6

function PotentialPreselectionEditCtrl:IsPreviewMode()
  return self._panel.nPanelType == AllEnum.PreselectionPanelType.Preview or self._panel.nPanelType == AllEnum.PreselectionPanelType.SystemPreview
end

function PotentialPreselectionEditCtrl:IsSystemPreviewMode()
  return self._panel.nPanelType == AllEnum.PreselectionPanelType.SystemPreview
end

function PotentialPreselectionEditCtrl:InitSelectList()
  self.tbSelectCharList = {}
  if self.initPreselectData ~= nil and next(self.initPreselectData) ~= nil then
    local tbChar = self.initPreselectData.tbCharPotential
    for k, v in ipairs(tbChar) do
      self.tbSelectCharList[k] = {}
      self.tbSelectCharList[k].nCharId = v.nCharId
      self.tbSelectCharList[k].tbPotential = self:GetAllPotentialList(v.nCharId, k, v.tbPotential)
    end
  else
    for i = 1, 3 do
      if self.tbSelectCharList[i] == nil then
        self.tbSelectCharList[i] = {}
        self.tbSelectCharList[i].nCharId = 0
      end
    end
  end
end

function PotentialPreselectionEditCtrl:CheckPotentialSpecialCount()
  if self.bSelectSpecial and self.nSelectSpecialCount >= 2 then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Sepcail_Max"))
    return false
  end
  return true
end

function PotentialPreselectionEditCtrl:ChangePanel()
  if self.nTeamIndex == nil or self.curPreselectData == nil then
    return
  end
  local bPreviewMode = self:IsPreviewMode()
  local bSystemPreview = self:IsSystemPreviewMode()
  local bSystemPreviewWithTeam = bSystemPreview and self.nTeamIndex > 0
  self._mapNode.btnPreviewRoot.gameObject:SetActive(bPreviewMode)
  self._mapNode.btnEditRoot.gameObject:SetActive((not bPreviewMode or bSystemPreview) and not bSystemPreviewWithTeam)
  self._mapNode.btn_Preference.gameObject:SetActive(self._panel.nPanelType == AllEnum.PreselectionPanelType.Preview)
  self._mapNode.btnEditName.gameObject:SetActive(self._panel.nPanelType == AllEnum.PreselectionPanelType.Preview)
  self._mapNode.btnEdit.gameObject:SetActive(not bSystemPreview)
  self._mapNode.btnShare.gameObject:SetActive(not bSystemPreview)
  self._mapNode.btnDelete.gameObject:SetActive(not bSystemPreview)
  self._mapNode.btnAbandon.gameObject:SetActive(not bSystemPreview)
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

function PotentialPreselectionEditCtrl:RefreshContent()
  self:ChangePanel()
  NovaAPI.SetTMPText(self._mapNode.txtPreselectionName, self.curPreselectData.sName)
  self._mapNode.btn_PreferenceIcon.interactable = self.curPreselectData.bPreference
  NovaAPI.SetTMPColor(self._mapNode.txtLike, self.curPreselectData.bPreference and COLOR_PREFER or COLOR_NO_PREFER)
  self.bPotentialDirty = true
  self.bDiscDirty = true
  self:RefreshCurTab()
end

function PotentialPreselectionEditCtrl:RefreshCurTab(bTabChanged)
  self:RefreshTab()
  if self.nCurTab == TAB_DISC then
    if self.bDiscDirty then
      self:RefreshDiscContent(bTabChanged)
    else
      self:ShowDiscContent()
      if bTabChanged and self._mapNode.animDiscSkill.isActiveAndEnabled then
        self:RefreshSelectDiscSkill(true)
      end
    end
  elseif self.bPotentialDirty then
    self:RefreshPotentialContent(bTabChanged)
  else
    self:ShowPotentialContent()
    if bTabChanged and self._mapNode.animPotentialCard.isActiveAndEnabled then
      self:RefreshSelectPotential(true)
    end
  end
end

function PotentialPreselectionEditCtrl:RefreshTab()
  local bPotential = self.nCurTab == TAB_POTENTIAL
  for i = 1, 2 do
    self._mapNode.imgOn[i].gameObject:SetActive(self.nCurTab == i)
    self._mapNode.imgOff[i].gameObject:SetActive(self.nCurTab ~= i)
  end
  self._mapNode.goCharFormationList.gameObject:SetActive(bPotential)
  self._mapNode.goDiscFormationList.gameObject:SetActive(not bPotential)
  local goInactiveContent = bPotential and self._mapNode.goDiscSkill or self._mapNode.goPotential
  goInactiveContent.gameObject:SetActive(false)
  NovaAPI.SetTMPText(self._mapNode.txt_Empty, ConfigTable.GetUIText(bPotential and "Potential_Preselection_Select_Char" or "BDPreset_Select_Disc"))
  local bShowDiscSaveTips = not bPotential and not self:IsPreviewMode()
  for i = 1, 2 do
    self._mapNode.txtDiscSaveTips[i].gameObject:SetActive(bShowDiscSaveTips)
  end
end

function PotentialPreselectionEditCtrl:PlayCurTabEnterAnimation()
  local bDisc = self.nCurTab == TAB_DISC
  local animator = bDisc and self._mapNode.aniDiscSkill or self._mapNode.aniPotential
  if animator.isActiveAndEnabled then
    animator:Play(bDisc and "rtDiscSkill_in" or "rtPotential_in", 0, 0)
  end
end

function PotentialPreselectionEditCtrl:SwitchTab(nTab)
  if self.nCurTab == nTab then
    return
  end
  if self.bShowCharList or self.bShowDiscList then
    return
  end
  self.nCurTab = nTab
  self:RefreshCurTab(true)
  self:PlayCurTabEnterAnimation()
end

function PotentialPreselectionEditCtrl:OnBtnClick_SelectPotential()
  self:SwitchTab(TAB_POTENTIAL)
end

function PotentialPreselectionEditCtrl:OnBtnClick_SelectDisc()
  self:SwitchTab(TAB_DISC)
end

function PotentialPreselectionEditCtrl:InitSelectDisc()
  self.tbSelectMainDisc = {
    0,
    0,
    0
  }
  self.tbSelectSubDisc = {
    0,
    0,
    0
  }
  self.mapDiscSkillLevel = {}
  self.mapSelectDiscSkill = nil
  local mapInit = self.initPreselectData
  if mapInit ~= nil and next(mapInit) ~= nil then
    local tbDisc = mapInit.tbDisc or {}
    for i = 1, 3 do
      self.tbSelectMainDisc[i] = tbDisc[i] or 0
      self.tbSelectSubDisc[i] = tbDisc[i + 3] or 0
    end
    local mapNote = {}
    for _, v in ipairs(mapInit.tbNote or {}) do
      mapNote[v.nId] = v.nCount
    end
    for _, mapSkill in ipairs(PlayerData.PotentialPreselection:CalcHarmonySkillLevel(mapInit.tbDisc, mapNote)) do
      self:SetHarmonySkillLevel(mapSkill.nDiscId, mapSkill.nGroupId, mapSkill.nLevel)
    end
  end
  self.tbInitNeedNote = self:CalcNeedNote()
end

function PotentialPreselectionEditCtrl:GetSaveDiscData()
  local tbDisc = {}
  for i = 1, 3 do
    tbDisc[i] = self.tbSelectMainDisc[i]
    tbDisc[i + 3] = self.tbSelectSubDisc[i]
  end
  return {
    tbDisc = tbDisc,
    tbNote = self:CalcNeedNote()
  }
end

function PotentialPreselectionEditCtrl:IsDiscFormationEmpty()
  for i = 1, 3 do
    if self.tbSelectMainDisc[i] > 0 or 0 < self.tbSelectSubDisc[i] then
      return false
    end
  end
  return true
end

function PotentialPreselectionEditCtrl:RefreshDiscFormation()
  local bMainEmpty, bSubEmpty = true, true
  local bEditMode = not self:IsPreviewMode()
  for i = 1, 3 do
    self._mapNode.goMainDisc[i]:SetDisc(self.tbSelectMainDisc[i], bEditMode)
    self._mapNode.goSubDisc[i]:SetDisc(self.tbSelectSubDisc[i], bEditMode)
    if (self.tbSelectMainDisc[i] or 0) ~= 0 then
      bMainEmpty = false
    end
    if (self.tbSelectSubDisc[i] or 0) ~= 0 then
      bSubEmpty = false
    end
  end
  NovaAPI.SetImageColor(self._mapNode.imgMainDiscBg, bMainEmpty and COLOR_DISC_BG_EMPTY or COLOR_DISC_BG_FILLED)
  NovaAPI.SetImageColor(self._mapNode.imgSubDiscBg, bSubEmpty and COLOR_DISC_BG_EMPTY or COLOR_DISC_BG_FILLED)
end

function PotentialPreselectionEditCtrl:OpenDiscList(nType)
  if self:IsPreviewMode() or self.bShowDiscList or self.bShowCharList then
    return
  end
  self.bShowDiscList = true
  self._mapNode.goDiscList:ShowList(nType, self.tbSelectMainDisc, self.tbSelectSubDisc)
  self._mapNode.btnListMask.gameObject:SetActive(true)
end

function PotentialPreselectionEditCtrl:ResumeDiscList()
  local mapState = self.mapDiscListState
  self.mapDiscListState = nil
  if mapState ~= nil then
    self._mapNode.goDiscList:ShowList(mapState.nListType, mapState.tbMainDisc, mapState.tbSubDisc)
  else
    self._mapNode.goDiscList:ShowList(1, self.tbSelectMainDisc, self.tbSelectSubDisc)
  end
  self._mapNode.btnListMask.gameObject:SetActive(true)
end

function PotentialPreselectionEditCtrl:CloseDiscList(callback)
  self._mapNode.btnListMask.gameObject:SetActive(false)
  local nAnimLen = NovaAPI.GetAnimClipLength(self._mapNode.animDiscList, {
    "charList_out"
  })
  self._mapNode.animDiscList:Play("charList_out")
  EventManager.Hit(EventId.TemporaryBlockInput, nAnimLen)
  self:AddTimer(1, nAnimLen, function()
    self._mapNode.goDiscList:CloseList()
    self.bShowDiscList = false
    if callback ~= nil then
      callback()
    end
  end, true, true, true)
end

function PotentialPreselectionEditCtrl:OnEvent_CloseDiscList(tbMainDisc, tbSubDisc)
  local function confirmCallback()
    self.tbSelectMainDisc = tbMainDisc
    
    self.tbSelectSubDisc = tbSubDisc
    self:PruneDiscSkillLevel()
    self:CloseDiscList(function()
      self:RefreshDiscContent()
    end)
  end
  
  local tbChangeName = {}
  for _, nDiscId in ipairs(self.tbSelectMainDisc) do
    if 0 < nDiscId and self.mapDiscSkillLevel[nDiscId] ~= nil and 0 >= table.indexof(tbMainDisc, nDiscId) then
      local mapItemCfg = ConfigTable.GetData_Item(nDiscId)
      if mapItemCfg ~= nil then
        table.insert(tbChangeName, mapItemCfg.Title)
      end
    end
  end
  if 0 < #tbChangeName then
    local msg = {
      nType = AllEnum.MessageBox.Confirm,
      sContent = ConfigTable.GetUIText("BDPreset_Disc_MainDiscChange"),
      sContentSub = table.concat(tbChangeName, ", "),
      callbackConfirm = confirmCallback
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
  else
    confirmCallback()
  end
end

function PotentialPreselectionEditCtrl:RefreshDiscContent(bTabChanged)
  self.bDiscDirty = false
  self:RefreshDiscFormation()
  self:ShowDiscContent()
  if not self:IsDiscFormationEmpty() then
    self:RefreshDiscSkill(bTabChanged)
  end
end

function PotentialPreselectionEditCtrl:GetDiscData(nDiscId)
  if nDiscId == nil or nDiscId <= 0 then
    return nil
  end
  local mapDisc = PlayerData.Disc:GetDiscById(nDiscId)
  if mapDisc ~= nil then
    return mapDisc
  end
  if self.mapLocalDiscData[nDiscId] == nil then
    self.mapLocalDiscData[nDiscId] = PlayerData.Disc:GenerateLocalDiscData(nDiscId)
  end
  return self.mapLocalDiscData[nDiscId]
end

function PotentialPreselectionEditCtrl:GetHarmonySkillCfg(nGroupId, nLevel)
  local tbGroup = CacheTable.GetData("_SecondarySkill", nGroupId)
  return tbGroup and tbGroup[math.max(nLevel, 1)] or nil
end

function PotentialPreselectionEditCtrl:GetHarmonySkillMaxLevel(nGroupId)
  local tbGroup = CacheTable.GetData("_SecondarySkill", nGroupId)
  return tbGroup and #tbGroup or 0
end

function PotentialPreselectionEditCtrl:GetHarmonySkillLevel(nDiscId, nGroupId)
  local mapLevel = self.mapDiscSkillLevel[nDiscId]
  return mapLevel and mapLevel[nGroupId] or 0
end

function PotentialPreselectionEditCtrl:SetHarmonySkillLevel(nDiscId, nGroupId, nLevel)
  if 0 < nLevel then
    self.mapDiscSkillLevel[nDiscId] = self.mapDiscSkillLevel[nDiscId] or {}
    self.mapDiscSkillLevel[nDiscId][nGroupId] = nLevel
  elseif self.mapDiscSkillLevel[nDiscId] ~= nil then
    self.mapDiscSkillLevel[nDiscId][nGroupId] = nil
    if next(self.mapDiscSkillLevel[nDiscId]) == nil then
      self.mapDiscSkillLevel[nDiscId] = nil
    end
  end
end

function PotentialPreselectionEditCtrl:PruneDiscSkillLevel()
  for nDiscId, _ in pairs(self.mapDiscSkillLevel) do
    if table.indexof(self.tbSelectMainDisc, nDiscId) <= 0 then
      self.mapDiscSkillLevel[nDiscId] = nil
    end
  end
end

function PotentialPreselectionEditCtrl:GetHarmonySkillList()
  local tbSkill = {}
  for _, nDiscId in ipairs(self.tbSelectMainDisc) do
    local mapDisc = self:GetDiscData(nDiscId)
    if mapDisc ~= nil then
      for _, nGroupId in ipairs(mapDisc.tbSubSkillGroupId or {}) do
        if self:GetHarmonySkillMaxLevel(nGroupId) > 0 then
          table.insert(tbSkill, {nDiscId = nDiscId, nGroupId = nGroupId})
        end
      end
    end
  end
  return tbSkill
end

function PotentialPreselectionEditCtrl:CalcNeedNote()
  local tbSkillLevel = {}
  for _, mapSkill in ipairs(self:GetHarmonySkillList()) do
    local nLevel = self:GetHarmonySkillLevel(mapSkill.nDiscId, mapSkill.nGroupId)
    table.insert(tbSkillLevel, {
      nGroupId = mapSkill.nGroupId,
      nLevel = nLevel
    })
  end
  return PlayerData.PotentialPreselection:CalcNeedNote(tbSkillLevel)
end

function PotentialPreselectionEditCtrl:RefreshDiscSkill(bTabChanged)
  self:RefreshMainSkill()
  self:RefreshHarmonySkill()
  self:RefreshNeedNote()
  local mapSelect = self:GetValidSelectDiscSkill()
  if mapSelect ~= nil then
    self:SelectDiscSkill(mapSelect, bTabChanged)
  else
    self.mapSelectDiscSkill = nil
    self._mapNode.animDiscSkill.gameObject:SetActive(false)
  end
end

function PotentialPreselectionEditCtrl:RefreshMainSkill()
  local nIdx = 0
  for _, nDiscId in ipairs(self.tbSelectMainDisc) do
    local mapDisc = self:GetDiscData(nDiscId)
    if mapDisc ~= nil and mapDisc.nMainSkillId ~= nil and nIdx < #self._mapNode.DiscSkillDepotItem then
      nIdx = nIdx + 1
      local itemCtrl = self._mapNode.DiscSkillDepotItem[nIdx]
      itemCtrl.gameObject:SetActive(true)
      itemCtrl:Refresh(mapDisc.nMainSkillId, mapDisc.nRarity, nDiscId, mapDisc.nStar)
      self._mapNode.goDiscSkillNone[nIdx]:SetActive(PlayerData.Disc:GetDiscById(nDiscId) == nil)
    end
  end
  for i = nIdx + 1, #self._mapNode.DiscSkillDepotItem do
    self._mapNode.DiscSkillDepotItem[i].gameObject:SetActive(false)
  end
  self._mapNode.txtMainSkillEmpty.gameObject:SetActive(nIdx == 0)
end

function PotentialPreselectionEditCtrl:RefreshHarmonySkill()
  local tbSkill = self:GetHarmonySkillList()
  local nShowCount = math.max(#tbSkill, HARMONY_MIN_COUNT)
  self.mapHarmonyItemCtrl = {}
  for i = 1, nShowCount do
    if self.tbHarmonyItemCtrl[i] == nil then
      local itemObj = instantiate(self._mapNode.HarmonySkillItem, self._mapNode.rtHarmony)
      itemObj.gameObject:SetActive(true)
      self.tbHarmonyItemCtrl[i] = self:BindCtrlByNode(itemObj, HARMONY_ITEM_CTRL)
    end
    local itemCtrl = self.tbHarmonyItemCtrl[i]
    itemCtrl.gameObject:SetActive(true)
    local mapSkill = tbSkill[i]
    if mapSkill ~= nil then
      local nLevel = self:GetHarmonySkillLevel(mapSkill.nDiscId, mapSkill.nGroupId)
      itemCtrl:SetPresetItem(mapSkill.nDiscId, mapSkill.nGroupId, nLevel)
      self.mapHarmonyItemCtrl[mapSkill.nDiscId .. "_" .. mapSkill.nGroupId] = itemCtrl
    else
      itemCtrl:SetPresetItem(nil)
    end
  end
  for i = nShowCount + 1, #self.tbHarmonyItemCtrl do
    self.tbHarmonyItemCtrl[i].gameObject:SetActive(false)
  end
end

function PotentialPreselectionEditCtrl:ClearHarmonySkillItem()
  for _, itemCtrl in ipairs(self.tbHarmonyItemCtrl) do
    local obj = itemCtrl.gameObject
    self:UnbindCtrlByNode(itemCtrl)
    destroy(obj)
  end
  self.tbHarmonyItemCtrl = {}
  self.mapHarmonyItemCtrl = {}
end

function PotentialPreselectionEditCtrl:RefreshNeedNote()
  local tbNote = self:CalcNeedNote()
  for i = 1, #self._mapNode.imgNeedNote do
    local mapNote = tbNote[i]
    local noteCfg = mapNote and ConfigTable.GetData("SubNoteSkill", mapNote.nId) or nil
    self._mapNode.imgNeedNote[i].gameObject:SetActive(noteCfg ~= nil)
    if noteCfg ~= nil then
      self:SetPngSprite(self._mapNode.imgNeedNote[i], noteCfg.Icon .. AllEnum.DiscSkillIconSurfix.Small)
      NovaAPI.SetTMPText(self._mapNode.txtNoteCount[i], mapNote.nCount)
    end
  end
  local bHasNote = 0 < #tbNote
  self._mapNode.txtNoteEmpty.gameObject:SetActive(not bHasNote)
  self._mapNode.txtNeedNote.gameObject:SetActive(bHasNote)
  self._mapNode.svNoteListBg:SetActive(bHasNote)
end

function PotentialPreselectionEditCtrl:GetValidSelectDiscSkill()
  local mapSelect = self.mapSelectDiscSkill
  if mapSelect ~= nil and table.indexof(self.tbSelectMainDisc, mapSelect.nDiscId) > 0 then
    if mapSelect.nGroupId == nil then
      return mapSelect
    end
    for _, mapSkill in ipairs(self:GetHarmonySkillList()) do
      if mapSkill.nDiscId == mapSelect.nDiscId and mapSkill.nGroupId == mapSelect.nGroupId then
        return mapSelect
      end
    end
  end
  for _, nDiscId in ipairs(self.tbSelectMainDisc) do
    if self:GetDiscData(nDiscId) ~= nil then
      return {nDiscId = nDiscId}
    end
  end
  return nil
end

function PotentialPreselectionEditCtrl:SelectDiscSkill(mapSelect, bTabChanged)
  local mapDisc = self:GetDiscData(mapSelect.nDiscId)
  if mapDisc == nil then
    return
  end
  if mapSelect.nGroupId == nil then
    EventManager.Hit("SelectDepotDiscSkill", mapSelect.nDiscId, mapDisc.nMainSkillId, nil, bTabChanged)
  else
    local nLevel = self:GetHarmonySkillLevel(mapSelect.nDiscId, mapSelect.nGroupId)
    local mapCfg = self:GetHarmonySkillCfg(mapSelect.nGroupId, nLevel)
    if mapCfg ~= nil then
      EventManager.Hit("SelectDepotDiscSkill", mapSelect.nDiscId, nil, mapCfg.Id, bTabChanged)
    end
  end
end

function PotentialPreselectionEditCtrl:OnEvent_SelectDiscSkill(nDiscId, nMainSkillId, nSubSkillId, bTabChanged)
  if self.nCurTab ~= TAB_DISC then
    return
  end
  local nGroupId
  if nSubSkillId ~= nil then
    local mapCfg = ConfigTable.GetData("SecondarySkill", nSubSkillId)
    nGroupId = mapCfg and mapCfg.GroupId or nil
  end
  local mapLast = self.mapSelectDiscSkill
  local bChange = mapLast == nil or mapLast.nDiscId ~= nDiscId or mapLast.nGroupId ~= nGroupId
  self.mapSelectDiscSkill = {nDiscId = nDiscId, nGroupId = nGroupId}
  self:RefreshSelectDiscSkill(bChange or bTabChanged)
end

function PotentialPreselectionEditCtrl:RefreshSelectDiscSkill(bPlayAnim)
  local mapSelect = self.mapSelectDiscSkill
  local mapDisc = mapSelect and self:GetDiscData(mapSelect.nDiscId) or nil
  self._mapNode.animDiscSkill.gameObject:SetActive(mapDisc ~= nil)
  if mapDisc == nil then
    return
  end
  if bPlayAnim then
    self._mapNode.animDiscSkill:Play("discSkillCardRoot_in", 0, 0)
  end
  local bEditLevel = false
  if mapSelect.nGroupId == nil then
    self._mapNode.goDiscSkillItem:Refresh(mapSelect.nDiscId, mapDisc.nMainSkillId, nil, mapDisc.nStar)
  else
    local nLevel = self:GetHarmonySkillLevel(mapSelect.nDiscId, mapSelect.nGroupId)
    local mapCfg = self:GetHarmonySkillCfg(mapSelect.nGroupId, nLevel)
    if mapCfg ~= nil then
      self._mapNode.goDiscSkillItem:Refresh(mapSelect.nDiscId, nil, mapCfg.Id, mapDisc.nStar)
    end
    bEditLevel = not self:IsPreviewMode()
    if bEditLevel then
      local function callback(nCount)
        self:OnDiscSkillLevelChange(nCount)
      end
      
      self._mapNode.goDiscSkillQuantitySelector:Init(callback, nLevel, self:GetHarmonySkillMaxLevel(mapSelect.nGroupId), false, true)
    end
  end
  self._mapNode.goDiscSkillItem:ChangeWordRaycast(true)
  self._mapNode.goDiscSkillQuantitySelector.gameObject:SetActive(bEditLevel)
end

function PotentialPreselectionEditCtrl:OnDiscSkillLevelChange(nLevel)
  local mapSelect = self.mapSelectDiscSkill
  if mapSelect == nil or mapSelect.nGroupId == nil then
    return
  end
  local mapDisc = self:GetDiscData(mapSelect.nDiscId)
  self:SetHarmonySkillLevel(mapSelect.nDiscId, mapSelect.nGroupId, nLevel)
  local mapCfg = self:GetHarmonySkillCfg(mapSelect.nGroupId, nLevel)
  if mapCfg ~= nil and mapDisc ~= nil then
    self._mapNode.goDiscSkillItem:Refresh(mapSelect.nDiscId, nil, mapCfg.Id, mapDisc.nStar)
    self._mapNode.goDiscSkillItem:ChangeWordRaycast(true)
  end
  local itemCtrl = self.mapHarmonyItemCtrl[mapSelect.nDiscId .. "_" .. mapSelect.nGroupId]
  if itemCtrl ~= nil then
    itemCtrl:SetPresetItem(mapSelect.nDiscId, mapSelect.nGroupId, nLevel)
    itemCtrl:OnEvent_SelectDepotDiscSkill(mapSelect.nDiscId, nil, itemCtrl.nSkillId)
  end
  self:RefreshNeedNote()
end

function PotentialPreselectionEditCtrl:ShowDiscContent()
  local bEmpty = self:IsDiscFormationEmpty()
  self._mapNode.goEmpty.gameObject:SetActive(bEmpty)
  self._mapNode.goDiscSkill.gameObject:SetActive(not bEmpty)
end

function PotentialPreselectionEditCtrl:OnBtnClick_MainDiscList()
  self:OpenDiscList(1)
end

function PotentialPreselectionEditCtrl:OnBtnClick_SubDiscList()
  self:OpenDiscList(2)
end

function PotentialPreselectionEditCtrl:ShowPotentialContent()
  self._mapNode.goEmpty.gameObject:SetActive(self.bEmpty)
  self._mapNode.goPotential.gameObject:SetActive(not self.bEmpty)
end

function PotentialPreselectionEditCtrl:RefreshPotentialContent(bTabChanged)
  self.bPotentialDirty = false
  self.bEmpty = false
  for _, v in ipairs(self.tbSelectCharList) do
    if v.nCharId == 0 then
      self.bEmpty = true
      break
    end
  end
  self._mapNode.goEmpty.gameObject:SetActive(self.bEmpty)
  self._mapNode.goPotential.gameObject:SetActive(not self.bEmpty)
  if self.bEmpty then
    self:SetEmpty()
    return
  end
  self:RefreshCharList()
  self:RefreshPotentialList(bTabChanged)
  if not self:IsPreviewMode() and self.bShowCharList then
    local tbSelect = {}
    for _, v in ipairs(self.tbSelectCharList) do
      table.insert(tbSelect, v.nCharId)
    end
    self._mapNode.goCharList:ShowList(tbSelect)
    self._mapNode.btnListMask.gameObject:SetActive(true)
  end
end

function PotentialPreselectionEditCtrl:RefreshCharList()
  for i = 1, 3 do
    local bEmpty = self.tbSelectCharList[i].nCharId == 0
    self._mapNode.imgEmptyChar[i].gameObject:SetActive(bEmpty)
    self._mapNode.imgCharBg[i].gameObject:SetActive(not bEmpty)
    self._mapNode.txtPotentialCount[i].gameObject:SetActive(not bEmpty)
    self._mapNode.goCharNone[i]:SetActive(false)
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

function PotentialPreselectionEditCtrl:RefreshPotentialList(bTabChanged)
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
    NovaAPI.SetTMPText(self._mapNode.txtPotentialCount[k], nAllCount)
  end
  self._mapNode.goEmpty.gameObject:SetActive(bEmpty)
  self._mapNode.goPotential.gameObject:SetActive(not bEmpty)
  if not bEmpty then
    if self.nSelectId ~= nil and self.nSelectId ~= 0 then
      self._mapNode.potentialCardRoot.gameObject:SetActive(true)
      EventManager.Hit("SelectDepotPotential", self.nSelectId, nil, nil, nil, bTabChanged)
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

function PotentialPreselectionEditCtrl:RefreshSelectPotential(bPlayAnim)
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
        end
      end
    end
    self.nSelectLevel = nLevel
    self.nLastSelectLevel = nLevel
    nLevel = math.max(nLevel, 1)
    local bSimple = PlayerData.StarTower:GetPotentialDescSimple()
    if bPlayAnim then
      self._mapNode.animPotentialCard:Play("potentialCardRoot_in", 0, 0)
    end
    self._mapNode.PotentialCard:SetPotentialItem(self.nSelectId, nLevel, nil, bSimple, nil, 0, AllEnum.PotentialCardType.CharInfo)
    self._mapNode.PotentialCard:ChangeWordRaycast(true)
    self._mapNode.goPotentialCardQuantitySelector.gameObject:SetActive(not self:IsPreviewMode())
    if not self:IsPreviewMode() then
      local function callback(nCount)
        self.nSelectLevel = nCount
        
        self:RefreshPotentialCount()
      end
      
      local function addCallback()
        return self:CheckPotentialSpecialCount()
      end
      
      self._mapNode.goPotentialCardQuantitySelector:Init(callback, self.nSelectLevel, nMaxLevel, false, true, addCallback)
    end
    self:RefreshPreferPotential()
  end
end

function PotentialPreselectionEditCtrl:GetSelectPotentialData()
  local mapData = self.tbSelectCharList[self.nSelectCharIdx]
  if mapData == nil or mapData.tbPotential == nil then
    return nil
  end
  for _, tb in ipairs(mapData.tbPotential) do
    for _, data in ipairs(tb) do
      if data.nId == self.nSelectId then
        return data
      end
    end
  end
  return nil
end

function PotentialPreselectionEditCtrl:RefreshPreferPotential()
  local data = self:GetSelectPotentialData()
  local bShow = data ~= nil and data.nSpecial ~= 1
  self._mapNode.btnPreferPotential.gameObject:SetActive(bShow)
  if bShow then
    local bPrefer = data.bPrefer == true and data.nLevel > 0
    self._mapNode.imgPreferPotentialOn.gameObject:SetActive(bPrefer)
    self._mapNode.imgPreferPotentialOff.gameObject:SetActive(not bPrefer)
  end
  if data ~= nil and self._mapNode.PotentialList[self.nSelectCharIdx] ~= nil then
    self._mapNode.PotentialList[self.nSelectCharIdx]:RefreshPotentialPrefer(data.nId, data.bPrefer == true and data.nLevel > 0 and data.nSpecial ~= 1)
  end
end

function PotentialPreselectionEditCtrl:RefreshPotentialCount()
  if self.nSelectCharIdx ~= 0 then
    local bSimple = PlayerData.StarTower:GetPotentialDescSimple()
    local nLevel = math.max(self.nSelectLevel, 1)
    self._mapNode.PotentialCard:SetPotentialItem(self.nSelectId, nLevel, nil, bSimple, nil, 0, AllEnum.PotentialCardType.CharInfo)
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
            if 0 >= data.nLevel then
              data.bPrefer = false
            end
          end
          nAllCount = nAllCount + data.nLevel
          if data.nSpecial == 1 then
            self.nSelectSpecialCount = self.nSelectSpecialCount + data.nLevel
          end
        end
      end
      NovaAPI.SetTMPText(self._mapNode.txtPotentialCount[self.nSelectCharIdx], nAllCount)
    end
    self:RefreshPreferPotential()
  end
end

function PotentialPreselectionEditCtrl:InitSwitch()
  local bSimple = PlayerData.StarTower:GetPotentialDescSimple()
  self._mapNode.btnSwitch_on.gameObject:SetActive(bSimple)
  self._mapNode.btnSwitch_off.gameObject:SetActive(not bSimple)
end

function PotentialPreselectionEditCtrl:GetAllPotentialList(nCharId, nIndex, tbPotential)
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
        local bPrefer = false
        if tbPotential ~= nil and 0 < #tbPotential then
          for _, v in ipairs(tbPotential) do
            if v.nId == data.nId then
              nLevel = v.nLevel
              bPrefer = v.bPrefer == true
              break
            end
          end
        end
        data.nLevel = nLevel
        local nSpecial = itemCfg.Stype == GameEnum.itemStype.SpecificPotential and 1 or 0
        local nMaxLevel = nSpecial == 1 and 1 or ConfigTable.GetConfigNumber("PotentialPreselectionMaxLevel")
        bPrefer = bPrefer and nSpecial == 0 and 0 < nLevel
        table.insert(tbSortList[style], {
          nId = data.nId,
          nLevel = data.nLevel,
          nMaxLevel = nMaxLevel,
          nSpecial = nSpecial,
          nRarity = itemCfg.Rarity,
          bPrefer = bPrefer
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

function PotentialPreselectionEditCtrl:SetEmpty()
  for i = 1, 3 do
    self._mapNode.imgEmptyChar[i].gameObject:SetActive(true)
    self._mapNode.imgCharBg[i].gameObject:SetActive(false)
    self._mapNode.txtPotentialCount[i].gameObject:SetActive(false)
    self._mapNode.goCharNone[i]:SetActive(false)
    NovaAPI.SetTMPText(self._mapNode.txtCharName[i], ConfigTable.GetUIText("Potential_Preselection_Char_Empty"))
  end
  if not self:IsPreviewMode() then
    local tbSelect = {}
    for _, v in ipairs(self.tbSelectCharList) do
      table.insert(tbSelect, v.nCharId)
    end
    self._mapNode.goCharList:ShowList(tbSelect)
    self._mapNode.btnListMask.gameObject:SetActive(true)
    self.bShowCharList = true
  end
end

function PotentialPreselectionEditCtrl:CheckChange()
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
      local tbTempPrefer = {}
      for _, data in ipairs(tbCharPotential[k].tbPotential) do
        tbTemp[data.nId] = data.nLevel
        tbTempPrefer[data.nId] = data.bPrefer == true and data.nLevel > 0
      end
      if v.tbPotential ~= nil and tbCharPotential[k].tbPotential ~= nil then
        for nType, tb in ipairs(v.tbPotential) do
          for _, potential in ipairs(tb) do
            local nInitLevel = tbTemp[potential.nId] or 0
            local bInitPrefer = tbTempPrefer[potential.nId] == true
            local bCurPrefer = potential.bPrefer == true and potential.nLevel > 0
            if nInitLevel ~= potential.nLevel or bInitPrefer ~= bCurPrefer then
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
  bChange = bChange or self:CheckDiscChange()
  return bChange, tbChangeChar
end

function PotentialPreselectionEditCtrl:CheckDiscChange()
  local tbInitDisc = self.initPreselectData and self.initPreselectData.tbDisc or {}
  for i = 1, 3 do
    if self.tbSelectMainDisc[i] ~= (tbInitDisc[i] or 0) or self.tbSelectSubDisc[i] ~= (tbInitDisc[i + 3] or 0) then
      return true
    end
  end
  local tbCurNote = self:CalcNeedNote()
  local tbInitNote = self.tbInitNeedNote or {}
  if #tbCurNote ~= #tbInitNote then
    return true
  end
  for i, mapNote in ipairs(tbCurNote) do
    if mapNote.nId ~= tbInitNote[i].nId or mapNote.nCount ~= tbInitNote[i].nCount then
      return true
    end
  end
  return false
end

function PotentialPreselectionEditCtrl:ClosePanel(bCloseList)
  EventManager.Hit(EventId.ClosePanel, PanelId.PotentialPreselectionEdit)
  if bCloseList then
    EventManager.Hit(EventId.ClosePanel, PanelId.PotentialPreselectionList)
  end
end

function PotentialPreselectionEditCtrl:Awake()
  self.tbHarmonyItemCtrl = {}
  self.mapHarmonyItemCtrl = {}
  self.mapLocalDiscData = {}
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" and self._panel.nPanelType == 0 then
    self._panel.nPanelType = tbParam[1]
    self.initPreselectData = tbParam[2]
    self.tbBuildChar = tbParam[3]
    self.nTeamIndex = tbParam[4] or 0
    self.sPresetName = tbParam[5] or ""
    self.bShowCharList = false
    self.bShowDiscList = false
    self.nCurTab = TAB_POTENTIAL
    self.curPreselectData = nil
  end
end

function PotentialPreselectionEditCtrl:OnEnable()
  self._mapNode.goCharList.gameObject:SetActive(self.bShowCharList)
  self._mapNode.goDiscList.gameObject:SetActive(self.bShowDiscList)
  self._mapNode.btnListMask.gameObject:SetActive(self.bShowCharList or self.bShowDiscList)
  self._mapNode.PotentialDepotItem.gameObject:SetActive(false)
  self._mapNode.btnUse.gameObject:SetActive(self.tbBuildChar ~= nil)
  self.nSelectId = nil
  self.nSelectCharIdx = 0
  self.nSelectLevel = 0
  self.nLastSelectLevel = 0
  if self.curPreselectData == nil then
    self.curPreselectData = {}
    if self._panel.nPanelType == AllEnum.PreselectionPanelType.Create then
      self.curPreselectData.sName = ConfigTable.GetUIText("Potential_Preselection_Name_Init")
      self.curPreselectData.bPreference = false
      self.curPreselectData.tbCharPotential = {}
    else
      self.curPreselectData = clone(self.initPreselectData)
    end
    self:InitSelectList()
    self:InitSelectDisc()
  end
  self:RefreshContent()
  if self.bShowDiscList then
    self:ResumeDiscList()
  end
end

function PotentialPreselectionEditCtrl:FadeIn(bPlayFadeIn)
  if bPlayFadeIn then
    self:PlayCurTabEnterAnimation()
  end
end

function PotentialPreselectionEditCtrl:OnDisable()
  if self.bShowDiscList then
    self.mapDiscListState = self._mapNode.goDiscList:GetListState()
  end
  self:ClearHarmonySkillItem()
end

function PotentialPreselectionEditCtrl:OnDestroy()
end

function PotentialPreselectionEditCtrl:OnBtnClick_EditName()
  local function callback(sName)
    self.curPreselectData = PlayerData.PotentialPreselection:GetPreselectionById(self.curPreselectData.nId)
    
    NovaAPI.SetTMPText(self._mapNode.txtPreselectionName, self.curPreselectData.sName)
  end
  
  EventManager.Hit(EventId.OpenPanel, PanelId.PreselectionRename, self.curPreselectData, callback, self._panel.nPanelType ~= AllEnum.PreselectionPanelType.Preview)
end

function PotentialPreselectionEditCtrl:OnBtnClick_CharList()
  if self._mapNode.goCharList.gameObject.activeSelf or self:IsPreviewMode() then
    return
  end
  self.bShowCharList = true
  local tbSelect = {}
  for _, v in ipairs(self.tbSelectCharList) do
    table.insert(tbSelect, v.nCharId)
  end
  self._mapNode.goCharList:ShowList(tbSelect)
  self._mapNode.btnListMask.gameObject:SetActive(true)
end

function PotentialPreselectionEditCtrl:OnBtnClick_Preference()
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

function PotentialPreselectionEditCtrl:GetSaveCharPotential()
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
              Level = data.nLevel,
              bPrefer = data.bPrefer == true and data.nSpecial ~= 1
            })
          end
        end
      end
    end
    table.insert(tbCharPotential, {CharId = nCharId, Potentials = tbPotential})
  end
  return tbCharPotential
end

function PotentialPreselectionEditCtrl:CheckSavePreselectionLimit()
  local tbAllPreselectionList = PlayerData.PotentialPreselection:GetPreselectionList()
  local nAllCount = ConfigTable.GetConfigNumber("PotentialPreselectionMaxCount")
  if nAllCount <= #tbAllPreselectionList then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Build_Max"))
    return false
  end
  return true
end

function PotentialPreselectionEditCtrl:GetSystemPreviewSaveName()
  local sName = ConfigTable.GetUIText("Potential_Preselection_Name_Init")
  if self.sPresetName ~= nil and self.sPresetName ~= "" then
    sName = self.sPresetName
  end
  return sName
end

function PotentialPreselectionEditCtrl:NormalizeShareCode(sShareCode)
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

function PotentialPreselectionEditCtrl:GetSavedSystemPreviewPreselection()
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

function PotentialPreselectionEditCtrl:SaveSystemPreviewPreselection(callback)
  if not self:CheckSavePreselectionLimit() then
    return
  end
  PlayerData.PotentialPreselection:SavePreselectionFromRank(self:GetSystemPreviewSaveName(), false, self:GetSaveCharPotential(), callback, self:GetSaveDiscData())
end

local function GetSortedDiscIds(tbDisc, nFrom, nTo)
  local tbIds = {}
  for i = nFrom, nTo do
    local nDiscId = tbDisc and tbDisc[i] or 0
    if nDiscId ~= nil and nDiscId ~= 0 then
      table.insert(tbIds, nDiscId)
    end
  end
  table.sort(tbIds)
  return tbIds
end

local function IsSameIds(tbA, tbB)
  if #tbA ~= #tbB then
    return false
  end
  for i = 1, #tbA do
    if tbA[i] ~= tbB[i] then
      return false
    end
  end
  return true
end

function PotentialPreselectionEditCtrl:GetApplyDiscData(tbTeamDisc)
  local tbPresetMain = {}
  local tbPresetSub = {}
  for i = 1, 3 do
    tbPresetMain[i] = self.tbSelectMainDisc[i] or 0
    tbPresetSub[i] = self.tbSelectSubDisc[i] or 0
  end
  local tbPresetMainIds = GetSortedDiscIds(tbPresetMain, 1, 3)
  if #tbPresetMainIds == 0 and #GetSortedDiscIds(tbPresetSub, 1, 3) == 0 then
    return nil, false
  end
  local nSubSlot = PlayerData.StarTower:GetDiscFormationSubSlot()
  local tbSubPlaced = {
    0,
    0,
    0
  }
  local tbOverflow = {}
  for i = 1, 3 do
    if i <= nSubSlot then
      tbSubPlaced[i] = tbPresetSub[i]
    elseif tbPresetSub[i] ~= 0 then
      table.insert(tbOverflow, tbPresetSub[i])
    end
  end
  for i = 1, nSubSlot do
    if tbSubPlaced[i] == 0 and 0 < #tbOverflow then
      tbSubPlaced[i] = table.remove(tbOverflow, 1)
    end
  end
  
  local function getOwnedDisc(nDiscId)
    if nDiscId ~= nil and nDiscId ~= 0 and PlayerData.Disc:GetDiscById(nDiscId) ~= nil then
      return nDiscId
    end
    return 0
  end
  
  local tbApplyDisc = {}
  local tbPresetSubKept = {}
  for i = 1, 3 do
    tbApplyDisc[i] = getOwnedDisc(tbPresetMain[i])
    tbApplyDisc[i + 3] = getOwnedDisc(tbSubPlaced[i])
    if tbSubPlaced[i] ~= 0 then
      table.insert(tbPresetSubKept, tbSubPlaced[i])
    end
  end
  table.sort(tbPresetSubKept)
  local bMainSame = IsSameIds(tbPresetMainIds, GetSortedDiscIds(tbTeamDisc, 1, 3))
  local bSubSame = IsSameIds(tbPresetSubKept, GetSortedDiscIds(tbTeamDisc, 4, 3 + nSubSlot))
  return tbApplyDisc, not bMainSame or not bSubSame
end

function PotentialPreselectionEditCtrl:ApplyPreselectionToTeam(nPreselectionId, bUsePresetTeam, bUsePresetDisc)
  local function callback()
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Select_Suc"))
    
    self:ClosePanel(true)
  end
  
  local tbTeamDisc = PlayerData.Team:GetTeamDiscData(self.nTeamIndex)
  local tbApplyDisc = bUsePresetDisc and self:GetApplyDiscData(tbTeamDisc) or nil
  local tmpDisc = tbApplyDisc or tbTeamDisc
  local tbTeamMemberId
  if bUsePresetTeam then
    tbTeamMemberId = {}
    for _, v in ipairs(self.tbSelectCharList) do
      table.insert(tbTeamMemberId, v.nCharId)
    end
  else
    _, tbTeamMemberId = PlayerData.Team:GetTeamData(self.nTeamIndex)
  end
  PlayerData.Team:UpdateFormationInfo(self.nTeamIndex, tbTeamMemberId, tmpDisc, nPreselectionId, callback)
end

function PotentialPreselectionEditCtrl:SaveAndApplySystemPreview(bUsePresetTeam, bUsePresetDisc)
  self:SaveSystemPreviewPreselection(function(mapBuildData)
    if mapBuildData ~= nil then
      self:ApplyPreselectionToTeam(mapBuildData.nId, bUsePresetTeam, bUsePresetDisc)
    end
  end)
end

function PotentialPreselectionEditCtrl:ApplySystemPreview(bUsePresetTeam, bUsePresetDisc)
  local mapSavedPreselection = self:GetSavedSystemPreviewPreselection()
  if mapSavedPreselection ~= nil then
    self:ApplyPreselectionToTeam(mapSavedPreselection.nId, bUsePresetTeam, bUsePresetDisc)
    return
  end
  local msg = {
    nType = AllEnum.MessageBox.Confirm,
    sContent = ConfigTable.GetUIText("Potential_Preselection_SystemRcmd_Same"),
    callbackConfirm = function()
      self:SaveAndApplySystemPreview(bUsePresetTeam, bUsePresetDisc)
    end
  }
  EventManager.Hit(EventId.OpenMessageBox, msg)
end

function PotentialPreselectionEditCtrl:OnBtnClick_Use()
  local bCharDiff = false
  local bCharLock = false
  for k, v in ipairs(self.tbSelectCharList) do
    if k == 1 then
      if v.nCharId ~= self.tbBuildChar[k] then
        bCharDiff = true
      end
    elseif table.indexof(self.tbBuildChar, v.nCharId) == 0 then
      bCharDiff = true
    end
    if not PlayerData.Char:CheckCharUnlock(v.nCharId) then
      bCharLock = true
    end
  end
  local _, bDiscDiff = self:GetApplyDiscData(PlayerData.Team:GetTeamDiscData(self.nTeamIndex))
  local bTeamDiff = bCharDiff and not bCharLock
  
  local function apply(bUsePresetTeam, bUsePresetDisc)
    if self:IsSystemPreviewMode() then
      self:ApplySystemPreview(bUsePresetTeam, bUsePresetDisc)
    else
      self:ApplyPreselectionToTeam(self.curPreselectData.nId, bUsePresetTeam, bUsePresetDisc)
    end
  end
  
  local function confirmBuildAuto()
    if not bTeamDiff and not bDiscDiff then
      apply(false, true)
      return
    end
    local msg = {
      nType = AllEnum.MessageBox.Confirm,
      sContent = ConfigTable.GetUIText("Potential_Preselection_Build_Auto"),
      callbackConfirm = function()
        if self.nTeamIndex > 0 then
          apply(bTeamDiff, true)
        end
      end,
      callbackCancel = function()
        apply(false, not bDiscDiff)
      end
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
  end
  
  if bCharLock then
    local msg = {
      nType = AllEnum.MessageBox.Confirm,
      sContent = ConfigTable.GetUIText("Potential_Preselection_Char_Lock_Tip"),
      callbackConfirm = function()
        confirmBuildAuto()
      end,
      callbackCancel = function()
        self:ClosePanel()
      end
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
  else
    confirmBuildAuto()
  end
end

function PotentialPreselectionEditCtrl:OnBtnClick_Cancel()
  local function callback()
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Cancel_Suc"))
    
    if PanelManager.CheckPanelOpen(PanelId.PotentialPreselectionList) then
      self:ClosePanel()
      EventManager.Hit("RefreshPreselectionList")
    else
      EventManager.Hit(EventId.OpenPanel, PanelId.PotentialPreselectionList, self.tbBuildChar or {}, self.nTeamIndex)
      
      local function wait()
        coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
        self:ClosePanel()
      end
      
      cs_coroutine.start(wait)
    end
  end
  
  local tmpDisc = PlayerData.Team:GetTeamDiscData(self.nTeamIndex)
  local _, tbTeamMemberId = PlayerData.Team:GetTeamData(self.nTeamIndex)
  PlayerData.Team:UpdateFormationInfo(self.nTeamIndex, tbTeamMemberId, tmpDisc, 0, callback)
end

function PotentialPreselectionEditCtrl:OnBtnClick_Edit()
  self._panel.nPanelType = AllEnum.PreselectionPanelType.Edit
  self:ChangePanel()
  self:RefreshContent()
end

function PotentialPreselectionEditCtrl:OnBtnClick_Share()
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

function PotentialPreselectionEditCtrl:OnBtnClick_Delete()
  local function sucCallback()
    EventManager.Hit(EventId.ClosePanel, PanelId.PotentialPreselectionEdit)
  end
  
  local msg = {
    nType = AllEnum.MessageBox.Confirm,
    sContent = ConfigTable.GetUIText("Potential_Preselection_Delete_Tip"),
    callbackConfirm = function()
      local tbIds = {
        self.curPreselectData.nId
      }
      PlayerData.PotentialPreselection:SendDeletePreselection(tbIds, sucCallback)
    end
  }
  EventManager.Hit(EventId.OpenMessageBox, msg)
end

function PotentialPreselectionEditCtrl:OnBtnClick_Save()
  local tbCharPotential = self:GetSaveCharPotential()
  local mapDiscData = self:GetSaveDiscData()
  local bSystemPreview = self:IsSystemPreviewMode()
  
  local function callback(mapBuildData)
    if bSystemPreview then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Save_Form_Rank"))
      EventManager.Hit("RefreshPreselectionList")
      return
    end
    self.initPreselectData = mapBuildData
    self.curPreselectData = clone(self.initPreselectData)
    self._panel.nPanelType = AllEnum.PreselectionPanelType.Preview
    self:InitSelectDisc()
    self:RefreshContent()
  end
  
  if self._panel.nPanelType == AllEnum.PreselectionPanelType.Create then
    local sName = self.curPreselectData.sName
    local bPreference = self.curPreselectData.bPreference
    PlayerData.PotentialPreselection:SavePreselection(sName, bPreference, tbCharPotential, callback, mapDiscData)
  elseif self:IsSystemPreviewMode() then
    self:SaveSystemPreviewPreselection(callback)
  else
    PlayerData.PotentialPreselection:SendUpdatePotential(self.curPreselectData.nId, tbCharPotential, callback, mapDiscData)
  end
end

function PotentialPreselectionEditCtrl:OnBtnClick_Abandon()
  local msg = {
    nType = AllEnum.MessageBox.Confirm,
    sContent = ConfigTable.GetUIText("Potential_Preselection_Abandon_Edit"),
    callbackConfirm = function()
      if self._panel.nPanelType == AllEnum.PreselectionPanelType.Create then
        EventManager.Hit(EventId.ClosePanel, PanelId.PotentialPreselectionEdit)
      else
        self._panel.nPanelType = AllEnum.PreselectionPanelType.Preview
        self:InitSelectList()
        self:InitSelectDisc()
        self:RefreshContent()
      end
    end
  }
  EventManager.Hit(EventId.OpenMessageBox, msg)
end

function PotentialPreselectionEditCtrl:OnBtnClick_PreferPotential()
  if self:IsPreviewMode() then
    return
  end
  local data = self:GetSelectPotentialData()
  if data == nil or data.nSpecial == 1 then
    return
  end
  if data.nLevel <= 0 then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BDPreset_Potential_PreferDisable"))
    return
  end
  data.bPrefer = not data.bPrefer
  self:RefreshPreferPotential()
end

function PotentialPreselectionEditCtrl:OnBtnClick_SetDes()
  PlayerData.StarTower:SetPotentialDescSimple(false)
  EventManager.Hit("SelectDepotPotential", self.nSelectId)
  self._mapNode.btnSwitch_on.gameObject:SetActive(false)
  self._mapNode.btnSwitch_off.gameObject:SetActive(true)
end

function PotentialPreselectionEditCtrl:OnBtnClick_SetSimpleDes()
  PlayerData.StarTower:SetPotentialDescSimple(true)
  EventManager.Hit("SelectDepotPotential", self.nSelectId)
  self._mapNode.btnSwitch_on.gameObject:SetActive(true)
  self._mapNode.btnSwitch_off.gameObject:SetActive(false)
end

function PotentialPreselectionEditCtrl:OnEvent_SelectPreselectionChar(tbChar)
  for i = 1, 3 do
    if tbChar[i] == nil then
      self.tbSelectCharList[i].nCharId = 0
      self.tbSelectCharList[i].tbPotential = nil
    elseif self.tbSelectCharList[i].nCharId == 0 or self.tbSelectCharList[i].nCharId ~= tbChar[i] then
      self.tbSelectCharList[i].nCharId = tbChar[i]
      self.tbSelectCharList[i].tbPotential = nil
    end
  end
  self:RefreshCharList()
end

function PotentialPreselectionEditCtrl:OnEvent_CloseCharList(tbChar)
  local function confirmCallback()
    for i = 1, 3 do
      if tbChar[i] == nil then
        self.tbSelectCharList[i].nCharId = 0
        
        self.tbSelectCharList[i].tbPotential = nil
      elseif self.tbSelectCharList[i].nCharId == 0 or self.tbSelectCharList[i].nCharId ~= tbChar[i] then
        self.tbSelectCharList[i].nCharId = tbChar[i]
        self.tbSelectCharList[i].tbPotential = nil
      end
    end
    self._mapNode.btnListMask.gameObject:SetActive(false)
    local nAnimLen = NovaAPI.GetAnimClipLength(self._mapNode.animCharList, {
      "charList_out"
    })
    self._mapNode.animCharList:Play("charList_out")
    EventManager.Hit(EventId.TemporaryBlockInput, nAnimLen)
    self:AddTimer(1, nAnimLen, function()
      self._mapNode.goCharList:CloseList()
      self.bShowCharList = false
      self:RefreshContent()
    end, true, true, true)
  end
  
  local tbChangeChar = {}
  for k, v in ipairs(self.tbSelectCharList) do
    local nCharId = v.nCharId
    if tbChar[k] ~= nCharId and v.nCharId ~= 0 then
      table.insert(tbChangeChar, nCharId)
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

function PotentialPreselectionEditCtrl:OnEvent_SelectPotential(nPotentialId, nLevel, nPotentialAdd, btn, bTabChanged)
  local bPlayAnim = self.nSelectId ~= nPotentialId or bTabChanged
  self.nSelectId = nPotentialId
  self:RefreshSelectPotential(bPlayAnim)
end

function PotentialPreselectionEditCtrl:OnEvent_Back(nPanelId)
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if not self:IsPreviewMode() then
    if self.bShowDiscList then
      self:CloseDiscList()
      return
    end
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
        self._mapNode.btnListMask.gameObject:SetActive(false)
        local nAnimLen = NovaAPI.GetAnimClipLength(self._mapNode.animCharList, {
          "charList_out"
        })
        self._mapNode.animCharList:Play("charList_out")
        EventManager.Hit(EventId.TemporaryBlockInput, nAnimLen)
        self:AddTimer(1, nAnimLen, function()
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
        sContent = ConfigTable.GetUIText("Potential_Preselection_UnSave_Tip"),
        callbackConfirm = function()
          self:ClosePanel()
        end
      }
      EventManager.Hit(EventId.OpenMessageBox, msg)
      return
    end
  end
  self:ClosePanel()
end

function PotentialPreselectionEditCtrl:OnEvent_BackHome(nPanelId)
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if not self:IsPreviewMode() then
    local bChange, tbChangeChar = self:CheckChange()
    if bChange then
      local msg = {
        nType = AllEnum.MessageBox.Confirm,
        sContent = ConfigTable.GetUIText("Potential_Preselection_UnSave_Tip"),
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

return PotentialPreselectionEditCtrl

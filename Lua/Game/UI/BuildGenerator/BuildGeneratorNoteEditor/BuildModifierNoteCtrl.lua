local BuildModifierNoteCtrl = class("BuildModifierNoteCtrl", BaseCtrl)
BuildModifierNoteCtrl._mapNodeConfig = {
  TopBarPanel = {
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  txtPotentialPoint = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_NoteSelectCountTitle"
  },
  txtPotentialPointNum = {sComponentName = "TMP_Text"},
  MusicalLSV = {
    sComponentName = "LoopScrollView"
  },
  goSkillList = {
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorNoteEditor.BuildModifierNoteSkillListCtrl"
  },
  btnSave2 = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Apply"
  },
  txtBtnSave2 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Edit_Save"
  },
  btnRepair = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Repair"
  },
  txtBtnRepair = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_BtnRepair"
  },
  btnNoteDetail = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_NoteDetail"
  },
  btnRecycle = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Recycle"
  },
  txtBtnRecycle = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_ClearBtnTitle"
  },
  TMPRaidUnlockHint = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_NoteNeedAdujstHint"
  },
  rtListFullTips = {},
  rtMusicalTips = {},
  TMPMusicalHint = {sComponentName = "TMP_Text"}
}
BuildModifierNoteCtrl._mapEventConfig = {
  BuildModifier_NoteCountChange = "OnEvent_NoteCountChange",
  [EventId.UIBackConfirm] = "OnEvent_Back",
  [EventId.UIHomeConfirm] = "OnEvent_BackHome"
}
BuildModifierNoteCtrl._mapRedDotConfig = {}

function BuildModifierNoteCtrl:Awake()
  self.mapNoteCtrl = {}
  self.nTotalCount = self.nTotalCount or 0
  self.mapNoteCur = self.mapNoteCur or {}
  self.mapNoteSub = self.mapNoteSub or {}
  self.mapNoteShow = self.mapNoteShow or {}
end

function BuildModifierNoteCtrl:FadeIn()
end

function BuildModifierNoteCtrl:FadeOut()
end

function BuildModifierNoteCtrl:OnEnable()
  self.gameObject:SetActive(false)
  if self._panel.nNextSTHard == 0 then
    self._mapNode.rtMusicalTips:SetActive(false)
  else
    local sTips = orderedFormat(ConfigTable.GetUIText("BuildGenerator_NoteCountHint"), self._panel.nNextSTHard, self._panel.nNextNoteLimit)
    NovaAPI.SetTMPText(self._mapNode.TMPMusicalHint, sTips)
  end
end

function BuildModifierNoteCtrl:OnDisable()
  for _, mapCtrl in pairs(self.mapNoteCtrl) do
    self:UnbindCtrlByNode(mapCtrl)
  end
  self.mapNoteCtrl = {}
end

function BuildModifierNoteCtrl:OnDestroy()
end

function BuildModifierNoteCtrl:OnRelease()
end

function BuildModifierNoteCtrl:SetApplyButton()
end

function BuildModifierNoteCtrl:GetShowNoteIds()
  local tbNote = {}
  local tbNoteTop = {}
  
  local function foreachNote(mapData)
    table.insert(tbNote, mapData)
    table.insert(tbNoteTop, mapData)
  end
  
  ForEachTableLine(DataTable.SubNoteSkill, foreachNote)
  
  local function sortTop(a, b)
    return a.Id < b.Id
  end
  
  table.sort(tbNoteTop, sortTop)
  local tbChar = self._panel.mapCharInfo
  local tbElement = {}
  for i = 1, 3 do
    if tbChar[i] ~= nil then
      local mapCharCfg = ConfigTable.GetData_Character(tbChar[i].nTid)
      if mapCharCfg ~= nil and 1 > table.indexof(tbElement, mapCharCfg.EET) then
        table.insert(tbElement, mapCharCfg.EET)
      end
    end
  end
  
  local function sortNote(a, b)
    local eiA = table.indexof(tbElement, a.ElemType)
    local eiB = table.indexof(tbElement, b.ElemType)
    if eiA ~= eiB then
      if eiA * eiB == 0 then
        return eiA ~= 0
      else
        return eiA < eiB
      end
    end
    return a.Id < b.Id
  end
  
  table.sort(tbNote, sortNote)
  return tbNote, tbNoteTop
end

function BuildModifierNoteCtrl:RefreshMusicSkillList()
  self.tbShowNoteId, self.tbShowNoteIdTop = self:GetShowNoteIds()
  self:RefreshTop()
  self._mapNode.MusicalLSV:Init(#self.tbShowNoteId, self, self.OnGridRefreshNote)
end

function BuildModifierNoteCtrl:RefreshSubDiscNote()
  self.mapNoteSub = {}
  for i = 4, 6 do
    local nDiscId = self._panel.mapDisc[i]
    if nDiscId ~= nil and nDiscId ~= 0 then
      local mapDiscData = PlayerData.Disc:GetDiscById(nDiscId)
      if mapDiscData ~= nil and mapDiscData.tbSubNoteSkills ~= nil then
        for _, mapNeed in ipairs(mapDiscData.tbSubNoteSkills) do
          self.mapNoteSub[mapNeed.nId] = (self.mapNoteSub[mapNeed.nId] or 0) + mapNeed.nCount
        end
      end
    end
  end
  self:RefreshNoteShow()
end

function BuildModifierNoteCtrl:RefreshNoteShow()
  if self.mapNoteShow == nil then
    self.mapNoteShow = {}
  end
  for nNoteId in pairs(self.mapNoteShow) do
    self.mapNoteShow[nNoteId] = 0
  end
  for nNoteId, nCount in pairs(self.mapNoteCur) do
    self.mapNoteShow[nNoteId] = nCount
  end
  for nNoteId, nCount in pairs(self.mapNoteSub) do
    self.mapNoteShow[nNoteId] = (self.mapNoteShow[nNoteId] or 0) + nCount
  end
end

function BuildModifierNoteCtrl:OnGridRefreshNote(goGrid, nIdx)
  local nInstanceId = goGrid:GetInstanceID()
  local objCtrl = self.mapNoteCtrl[nInstanceId]
  if objCtrl == nil then
    objCtrl = self:BindCtrlByNode(goGrid, "Game.UI.BuildGenerator.BuildGeneratorNoteEditor.BuildModifierNoteListGridCtrl")
    self.mapNoteCtrl[nInstanceId] = objCtrl
  end
  nIdx = nIdx + 1
  local nNoteId = self.tbShowNoteId[nIdx].Id
  local nCurCount = self.mapNoteCur[nNoteId] or 0
  local nOriginCount = self._panel.mapNote[nNoteId] or 0
  local nSubCount = self.mapNoteSub[nNoteId] or 0
  objCtrl:Refresh(nNoteId, nOriginCount + nSubCount, nCurCount + nSubCount, nSubCount)
  local nTotalCount = 0
  for _, nCount in pairs(self.mapNoteCur) do
    nTotalCount = nTotalCount + nCount
  end
  objCtrl:OnEvent_GridRangeChange(nTotalCount)
end

function BuildModifierNoteCtrl:RefreshNoteCountShow()
  local nTotalCount = 0
  for _, nCount in pairs(self.mapNoteCur) do
    nTotalCount = nTotalCount + nCount
  end
  local sCount
  if nTotalCount > self._panel.nNoteTotalLimit then
    sCount = orderedFormat("<color=#ed4d6b>{0}</color>/{1}", nTotalCount, self._panel.nNoteTotalLimit)
  elseif nTotalCount < self._panel.nNoteTotalLimit then
    sCount = orderedFormat("<color=#ec6d21>{0}</color>/{1}", nTotalCount, self._panel.nNoteTotalLimit)
  else
    sCount = orderedFormat("{0}/{1}", nTotalCount, self._panel.nNoteTotalLimit)
  end
  NovaAPI.SetTMPText(self._mapNode.txtPotentialPointNum, sCount)
end

function BuildModifierNoteCtrl:RefreshTop()
end

function BuildModifierNoteCtrl:SetNoteHint()
end

function BuildModifierNoteCtrl:OnEvent_NoteCountChange(nNoteId, nCount)
  local nSubCount = self.mapNoteSub[nNoteId] or 0
  self.mapNoteCur[nNoteId] = math.max(0, nCount - nSubCount)
  self:RefreshNoteShow()
  local nTotalCount = 0
  for _, nCount in pairs(self.mapNoteCur) do
    nTotalCount = nTotalCount + nCount
  end
  EventManager.Hit("BuildModifier_GridRangeChange", nTotalCount)
  self:SetNoteHint()
  self._mapNode.goSkillList:OnNoteChange()
  self:SetApplyButton()
  self:RefreshNoteCountShow()
  self:SetBtnRepair()
end

function BuildModifierNoteCtrl:RestorePanel()
  self:OpenPanel(true)
end

function BuildModifierNoteCtrl:OpenPanel(bKeepData)
  self.gameObject:SetActive(true)
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    if not bKeepData then
      self.mapNoteCur = clone(self._panel.mapNote)
    end
    self.mapNoteShow = nil
    self:RefreshSubDiscNote()
    self._mapNode.goSkillList:Refresh(self._panel.mapDisc, self.mapNoteShow)
    self:SetApplyButton()
    self:RefreshMusicSkillList()
    self:SetNoteHint()
    self:SetBtnRepair()
    self:RefreshNoteCountShow()
  end
  
  cs_coroutine.start(wait)
end

function BuildModifierNoteCtrl:ClosePanel()
  for _, mapCtrl in pairs(self.mapNoteCtrl) do
    self:UnbindCtrlByNode(mapCtrl)
  end
  self.mapNoteCtrl = {}
  self.gameObject:SetActive(false)
end

function BuildModifierNoteCtrl:SetBtnRepair()
  local nTotalCount = 0
  for _, nCount in pairs(self.mapNoteCur) do
    nTotalCount = nTotalCount + nCount
  end
  if nTotalCount > self._panel.nNoteTotalLimit then
    self._mapNode.btnRepair.gameObject:SetActive(true)
    self._mapNode.rtListFullTips:SetActive(true)
  else
    self._mapNode.btnRepair.gameObject:SetActive(false)
    self._mapNode.rtListFullTips:SetActive(false)
  end
end

function BuildModifierNoteCtrl:CheckChange()
  for nId, nCount in pairs(self.mapNoteCur) do
    if self._panel.mapNote[nId] ~= nCount then
      return true
    end
  end
  for nId, nCount in pairs(self._panel.mapNote) do
    if self.mapNoteCur[nId] ~= nCount then
      return true
    end
  end
end

function BuildModifierNoteCtrl:OnBtnClick_Apply()
  local nTotalCount = 0
  for _, nCount in pairs(self.mapNoteCur) do
    nTotalCount = nTotalCount + nCount
  end
  if nTotalCount > self._panel.nNoteTotalLimit then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildGenerator_NoteLimitHint"))
    return
  end
  self._panel.mapNote = clone(self.mapNoteCur)
  self._panel:ConfirmNoteDisc()
end

function BuildModifierNoteCtrl:OnBtnClick_NoApply()
end

function BuildModifierNoteCtrl:OnEvent_Back(nPanelId)
  if self._panel == nil then
    return
  end
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if self._panel.nPanelState ~= 4 then
    return
  end
  local bChange = self:CheckChange()
  if bChange then
    local msg = {
      nType = AllEnum.MessageBox.Confirm,
      sContent = ConfigTable.GetUIText("BuildGenerator_NotePotentialUnSaveHint"),
      callbackConfirm = function()
        self._panel:CloseNoteEditor()
      end
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
    return
  else
    self._panel:CloseNoteEditor()
  end
end

function BuildModifierNoteCtrl:OnEvent_BackHome(nPanelId)
  if self._panel == nil then
    return
  end
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if self._panel.nPanelState ~= 4 then
    return
  end
  local bChange = self:CheckChange()
  if bChange then
    local msg = {
      nType = AllEnum.MessageBox.Confirm,
      sContent = ConfigTable.GetUIText("BuildGenerator_NotePotentialUnSaveHint"),
      callbackConfirm = function()
        PanelManager.Home()
      end
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
    return
  else
    PanelManager.Home()
  end
end

function BuildModifierNoteCtrl:OnBtnClick_NoteDetail()
  local mapNote = {}
  local tbNote = {}
  
  local function foreachNote(mapData)
    table.insert(tbNote, mapData.Id)
  end
  
  ForEachTableLine(DataTable.SubNoteSkill, foreachNote)
  for _, nNoteId in ipairs(tbNote) do
    local nCount = (self.mapNoteCur[nNoteId] or 0) + (self.mapNoteSub[nNoteId] or 0)
    mapNote[nNoteId] = nCount
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.NoteSkillInfo, mapNote)
end

function BuildModifierNoteCtrl:OnBtnClick_Repair()
  local nLimit = self._panel.nNoteTotalLimit
  local nTotalCount = 0
  for _, nCount in pairs(self.mapNoteCur) do
    nTotalCount = nTotalCount + nCount
  end
  local nOver = nTotalCount - nLimit
  if nOver <= 0 then
    return
  end
  local mapRelated = {}
  for i = 1, 3 do
    local nDiscId = self._panel.mapDisc[i]
    if nDiscId ~= nil and nDiscId ~= 0 then
      local mapDiscData = PlayerData.Disc:GetDiscById(nDiscId)
      if mapDiscData ~= nil and mapDiscData.tbSkillNeedNote ~= nil then
        for _, mapNeed in ipairs(mapDiscData.tbSkillNeedNote) do
          mapRelated[mapNeed.nId] = true
        end
      end
    end
  end
  
  local function isBetter(a, b)
    if b == nil then
      return true
    end
    local bA = mapRelated[a] == true
    local bB = mapRelated[b] == true
    if bA ~= bB then
      return not bA
    end
    local nA = self.mapNoteCur[a]
    local nB = self.mapNoteCur[b]
    if nA ~= nB then
      return nA > nB
    end
    return b < a
  end
  
  while 0 < nOver do
    local nPick
    for nNoteId, nCount in pairs(self.mapNoteCur) do
      if 0 < nCount and isBetter(nNoteId, nPick) then
        nPick = nNoteId
      end
    end
    if nPick == nil then
      break
    end
    self.mapNoteCur[nPick] = self.mapNoteCur[nPick] - 1
    nOver = nOver - 1
  end
  nTotalCount = 0
  for _, nCount in pairs(self.mapNoteCur) do
    nTotalCount = nTotalCount + nCount
  end
  EventManager.Hit("BuildModifier_GridRangeChange", nTotalCount)
  self:RefreshNoteShow()
  self._mapNode.goSkillList:Refresh(self._panel.mapDisc, self.mapNoteShow)
  self:SetApplyButton()
  self:RefreshMusicSkillList()
  self:SetNoteHint()
  self:RefreshNoteCountShow()
  self:SetBtnRepair()
end

function BuildModifierNoteCtrl:OnBtnClick_Recycle()
  local function ConfirmCallback()
    for key, _ in pairs(self.mapNoteCur) do
      self.mapNoteCur[key] = 0
    end
    self:RefreshNoteShow()
    EventManager.Hit("BuildModifier_GridRangeChange", 0)
    self._mapNode.goSkillList:OnNoteChange()
    self:SetApplyButton()
    self:RefreshMusicSkillList()
    self:SetNoteHint()
    self:RefreshNoteCountShow()
    self:SetBtnRepair()
  end
  
  local function cancelCallback()
  end
  
  local msg = {
    nType = AllEnum.MessageBox.Confirm,
    sContent = ConfigTable.GetUIText("BuildGenerator_NoteClearHint"),
    callbackConfirm = ConfirmCallback,
    callbackCancel = cancelCallback
  }
  EventManager.Hit(EventId.OpenMessageBox, msg)
end

return BuildModifierNoteCtrl

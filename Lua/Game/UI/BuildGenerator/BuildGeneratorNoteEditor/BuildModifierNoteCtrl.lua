local BuildModifierNoteCtrl = class("BuildModifierNoteCtrl", BaseCtrl)
BuildModifierNoteCtrl._mapNodeConfig = {
  TopBarPanel = {
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  txtPotentialPoint = {sComponentName = "TMP_Text", sLanguageId = ""},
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
  txtBtnSave2 = {sComponentName = "TMP_Text", sLanguageId = ""},
  btnRepair = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Repair"
  },
  txtBtnRepair = {sComponentName = "TMP_Text", sLanguageId = ""},
  btnNoteDetail = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_NoteDetail"
  }
}
BuildModifierNoteCtrl._mapEventConfig = {
  BuildModifier_NoteCountChange = "OnEvent_NoteCountChange",
  [EventId.UIBackConfirm] = "OnEvent_Back",
  [EventId.UIHomeConfirm] = "OnEvent_BackHome"
}
BuildModifierNoteCtrl._mapRedDotConfig = {}

function BuildModifierNoteCtrl:Awake()
  self.mapNoteCtrl = {}
  self.nTotalCount = 0
  self.mapNoteCur = {}
end

function BuildModifierNoteCtrl:FadeIn()
end

function BuildModifierNoteCtrl:FadeOut()
end

function BuildModifierNoteCtrl:OnEnable()
  self.gameObject:SetActive(false)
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
  objCtrl:Refresh(nNoteId, nOriginCount, nCurCount)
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
  self.mapNoteCur[nNoteId] = nCount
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

function BuildModifierNoteCtrl:OpenPanel()
  self.gameObject:SetActive(true)
  
  local function wait()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    self.mapNoteCur = clone(self._panel.mapNote)
    self._mapNode.goSkillList:Refresh(self._panel.mapDisc, self.mapNoteCur)
    self:SetApplyButton()
    self:RefreshMusicSkillList()
    self:SetNoteHint()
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
  else
    self._mapNode.btnRepair.gameObject:SetActive(false)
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
  self._panel:CloseNoteEditor()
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
  PanelManager.Home()
end

function BuildModifierNoteCtrl:OnBtnClick_NoteDetail()
  local mapNote = {}
  local tbNote = {}
  
  local function foreachNote(mapData)
    table.insert(tbNote, mapData.Id)
  end
  
  ForEachTableLine(DataTable.SubNoteSkill, foreachNote)
  for _, nNoteId in ipairs(tbNote) do
    local nCount = self.mapNoteCur[nNoteId] or 0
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
  self._mapNode.goSkillList:Refresh(self._panel.mapDisc, self.mapNoteCur)
  self:SetApplyButton()
  self:RefreshMusicSkillList()
  self:SetNoteHint()
  self:RefreshNoteCountShow()
  self:SetBtnRepair()
end

return BuildModifierNoteCtrl

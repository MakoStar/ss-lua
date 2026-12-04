local DiscEditorCtrl = class("DiscEditorCtrl", BaseCtrl)
DiscEditorCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  rtMainDisc = {
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorDiscEditor.FormationMainDiscCtrl"
  },
  rtSubDiscSelect = {
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorDiscEditor.FormationSubDiscCtrl"
  },
  rtSubDisc = {
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorDiscEditor.FormationSubDiscCtrl"
  },
  discListRoot = {
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorDiscEditor.FormationDisc_ListCtrl"
  },
  btnOpenList = {
    nCount = 2,
    sComponentName = "UIButton",
    callback = "OnBtnClick_OpenList"
  },
  rtCur = {},
  rtBack = {},
  imgMaskSub = {},
  imgMaskMain = {},
  btnPreviewEffectSub = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Preview"
  },
  texPreviewEffectSub = {
    sComponentName = "TMP_Text",
    sLanguageId = "MainlineFormationDisc_PreviewEffect"
  },
  btnFastSwitchSub = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_SwitchSub"
  },
  btnFastSwitchMain = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_SwitchMain"
  },
  bottomBtnList = {sComponentName = "GameObject"},
  btnFastFormation = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_FastFormation"
  },
  txtBtnFastFormation = {
    sComponentName = "TMP_Text",
    sLanguageId = "Auto_Formation"
  },
  btnStartBattle = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Start"
  },
  btnSave2 = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Start"
  },
  txtStartBattle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Raid_Btn_Raid"
  },
  btnPreviewEffect = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Preview"
  },
  texPreviewEffect = {
    sComponentName = "TMP_Text",
    sLanguageId = "MainlineFormationDisc_PreviewEffect"
  },
  animator = {
    sComponentName = "Animator",
    sNodeName = "----SafeAreaRoot----"
  }
}
DiscEditorCtrl._mapEventConfig = {
  [EventId.UIBackConfirm] = "OnEvent_Back",
  [EventId.UIHomeConfirm] = "OnEvent_BackHome",
  DiscFormation_GridClick = "OnEvent_DiscFormationGridClick",
  ConfirmDiscFormationChoose = "OnEvent_ConfirmDiscFormationChoose",
  DiscFormationSwitchCur = "OnEvent_DiscFormationSwitchCur",
  DiscFormation_OpenList = "OnEvent_OpenList",
  DiscFormation_Detail = "OnEvent_Detail",
  Guide_RefreshDiscFormation = "OnEvent_Guide_RefreshDiscFormation",
  UploadDiscFormation = "OnEvent_UploadFormation",
  [EventId.OpenMessageBox] = "OnEvent_OpenMessageBox"
}
DiscEditorCtrl._mapRedDotConfig = {}

function DiscEditorCtrl:Awake()
  self._panel._panelType = 1
end

function DiscEditorCtrl:FadeIn()
end

function DiscEditorCtrl:FadeOut()
end

function DiscEditorCtrl:OnEnable()
  self.gameObject:SetActive(false)
  self.bStartClick = false
end

function DiscEditorCtrl:OnDisable()
end

function DiscEditorCtrl:OnDestroy()
end

function DiscEditorCtrl:OnRelease()
end

function DiscEditorCtrl:OnBtnClick_OpenList(btn, nIdx)
  if self._panel._panelType == 2 then
    return
  end
  self:OpenList(nIdx)
end

function DiscEditorCtrl:OnBtnClick_FastFormation()
  local isTips = false
  for i = 1, 3 do
    if self.tbMainDisc[i] ~= 0 or self.tbSubDisc[i] ~= 0 then
      isTips = true
    end
  end
  self.tbSortCfg = {
    nSortType = AllEnum.SortType.Level,
    bOrder = true
  }
  
  local function auto()
    local tbTeamMemberId = {}
    for i = 1, 3 do
      if self._panel.mapCharInfo[i] ~= nil then
        tbTeamMemberId[i] = self._panel.mapCharInfo[i].nTid
      else
        tbTeamMemberId[i] = 0
      end
    end
    local nCharId = tbTeamMemberId[1]
    if nCharId == nil or nCharId == 0 then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText(""))
      return
    end
    local charCfgData = DataTable.Character[nCharId]
    local eet = charCfgData.EET
    local tbSortedDisc = {}
    for _, data in pairs(self._mapNode.discListRoot.tbAllDisc) do
      local mapCfg = ConfigTable.GetData("Disc", data.nId)
      if mapCfg.Available then
        data.isEtt = mapCfg.EET == eet
        if PlayerData.Disc:GetDiscById(data.nId) ~= nil then
          table.insert(tbSortedDisc, data)
        end
      end
    end
    table.sort(tbSortedDisc, function(a, b)
      return a.isEtt and not b.isEtt or a.isEtt == b.isEtt and a.nRarity < b.nRarity or a.isEtt == b.isEtt and a.nRarity == b.nRarity and a.nLevel > b.nLevel or a.isEtt == b.isEtt and a.nRarity == b.nRarity and a.nLevel == b.nLevel and a.nId < b.nId
    end)
    for i = 1, 6 do
      if i < 4 then
        if tbSortedDisc[i] ~= nil then
          self.tbMainDisc[i] = tbSortedDisc[i].nId
        end
      elseif tbSortedDisc[i] ~= nil and i - 3 <= self.nSubCount then
        self.tbSubDisc[i - 3] = tbSortedDisc[i].nId
      end
    end
    EventManager.Hit(EventId.OpenMessageBox, {
      nType = AllEnum.MessageBox.Tips,
      bPositive = true,
      sContent = ConfigTable.GetUIText("Auto_FormationTips")
    })
    self.mapNoteNeed = {}
    for _, nMainDiscId in ipairs(self.tbMainDisc) do
      local mapDiscData = PlayerData.Disc:GetDiscById(nMainDiscId)
      if mapDiscData ~= nil then
        local tbNeedNote = mapDiscData.tbSkillNeedNote
        for _, mapNeedNote in ipairs(tbNeedNote) do
          if self.mapNoteNeed[mapNeedNote.nId] == nil then
            self.mapNoteNeed[mapNeedNote.nId] = 0
          end
          self.mapNoteNeed[mapNeedNote.nId] = self.mapNoteNeed[mapNeedNote.nId] + mapNeedNote.nCount
        end
      end
    end
    self.mapNoteSub = {}
    for _, nSubDiscId in ipairs(self.tbSubDisc) do
      local mapDiscData = PlayerData.Disc:GetDiscById(nSubDiscId)
      if mapDiscData ~= nil then
        local tbNeedNote = mapDiscData.tbSubNoteSkills
        for _, mapNeedNote in ipairs(tbNeedNote) do
          if self.mapNoteSub[mapNeedNote.nId] == nil then
            self.mapNoteSub[mapNeedNote.nId] = 0
          end
          self.mapNoteSub[mapNeedNote.nId] = self.mapNoteSub[mapNeedNote.nId] + mapNeedNote.nCount
        end
      end
    end
    self._mapNode.rtMainDisc:Refresh(self.tbMainDisc, self.mapNoteSub)
    self._mapNode.rtSubDisc:Refresh(self.tbSubDisc, self.mapNoteNeed, self.nSubCount)
  end
  
  if PlayerData.Guide:CheckInGuideGroup(27) then
    isTips = false
  end
  if not isTips then
    auto()
    self:UploadFormation(self.tbMainDisc, self.tbSubDisc)
  else
    local function confirmCallback()
      auto()
      
      self:UploadFormation(self.tbMainDisc, self.tbSubDisc)
    end
    
    local function cancelCallback()
    end
    
    local msg = {
      nType = AllEnum.MessageBox.Confirm,
      sContent = ConfigTable.GetUIText("MainlineFormationDisc_Auto_FormationNotice"),
      callbackConfirm = confirmCallback,
      callbackCancel = cancelCallback
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
  end
end

function DiscEditorCtrl:OnBtnClick_Preview()
  local tbMain = self.tbTmpMain == nil and self.tbMainDisc or self.tbTmpMain
  local tbSub = self.tbTmpSub == nil and self.tbSubDisc or self.tbTmpSub
  local nCurId = 0
  local tbDisc = {}
  for i = 1, 3 do
    local nDiscId = 0
    if tbMain[i] ~= nil and 0 < tbMain[i] and PlayerData.Disc:GetDiscById(tbMain[i]) ~= nil then
      nDiscId = tbMain[i]
      nCurId = nCurId == 0 and tbMain[i] or nCurId
    end
    table.insert(tbDisc, nDiscId)
  end
  for i = 1, 3 do
    local nDiscId = 0
    if tbSub[i] ~= nil and 0 < tbSub[i] and PlayerData.Disc:GetDiscById(tbSub[i]) ~= nil then
      nDiscId = tbSub[i]
      nCurId = nCurId == 0 and tbSub[i] or nCurId
    end
    table.insert(tbDisc, nDiscId)
  end
  local mapDiscData = {}
  for _, nDiscId in pairs(tbDisc) do
    mapDiscData[nDiscId] = PlayerData.Disc:GetDiscById(nDiscId)
  end
  if nil == next(mapDiscData) then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("MainlineFormationDisc_None"))
  else
    EventManager.Hit(EventId.OpenPanel, PanelId.DiscSkill, tbDisc, self.mapNoteNeed, mapDiscData, nCurId)
  end
end

function DiscEditorCtrl:OnBtnClick_Start()
  for i = 1, 3 do
    if self.tbMainDisc[i] and self.tbMainDisc[i] == 0 then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("MainlineFormationDisc_NotEnough"))
      return
    end
    local mapDiscMain = PlayerData.Disc:GetDiscById(self.tbMainDisc[i])
    if mapDiscMain == nil then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("DiscFormation_UngetDiscInFormation"))
      return
    end
    if self.tbSubDisc[i] and self.tbSubDisc[i] ~= 0 then
      local mapDiscSub = PlayerData.Disc:GetDiscById(self.tbSubDisc[i])
      if mapDiscSub == nil then
        EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("DiscFormation_UngetDiscInFormation"))
        return
      end
    end
  end
  for i = 1, 3 do
    self._panel.mapDisc[i] = self.tbMainDisc[i] == nil and 0 or self.tbMainDisc[i]
  end
  for i = 1, 3 do
    self._panel.mapDisc[i + 3] = self.tbSubDisc[i] == nil and 0 or self.tbSubDisc[i]
  end
  self._panel:ConfirmEditDisc()
  self._mapNode.discListRoot:ClosePanel()
  self.gameObject:SetActive(false)
end

function DiscEditorCtrl:Refresh()
  self.nSubCount = PlayerData.StarTower:GetDiscFormationSubSlot()
  local tmpDisc = self._panel.mapDisc
  self.tbMainDisc = {
    tmpDisc[1] == nil and 0 or tmpDisc[1],
    tmpDisc[2] == nil and 0 or tmpDisc[2],
    tmpDisc[3] == nil and 0 or tmpDisc[3]
  }
  self.tbSubDisc = {
    tmpDisc[4] == nil and 0 or tmpDisc[4],
    tmpDisc[5] == nil and 0 or tmpDisc[5],
    tmpDisc[6] == nil and 0 or tmpDisc[6]
  }
  self.mapNoteNeed = {}
  for _, nMainDiscId in ipairs(self.tbMainDisc) do
    local mapDiscData = PlayerData.Disc:GetDiscById(nMainDiscId)
    if mapDiscData ~= nil then
      local tbNeedNote = mapDiscData.tbSkillNeedNote
      for _, mapNeedNote in ipairs(tbNeedNote) do
        if self.mapNoteNeed[mapNeedNote.nId] == nil then
          self.mapNoteNeed[mapNeedNote.nId] = 0
        end
        self.mapNoteNeed[mapNeedNote.nId] = self.mapNoteNeed[mapNeedNote.nId] + mapNeedNote.nCount
      end
    end
  end
  self.mapNoteSub = {}
  for _, nSubDiscId in ipairs(self.tbSubDisc) do
    local mapDiscData = PlayerData.Disc:GetDiscById(nSubDiscId)
    if mapDiscData ~= nil then
      local tbNeedNote = mapDiscData.tbSubNoteSkills
      for _, mapNeedNote in ipairs(tbNeedNote) do
        if self.mapNoteSub[mapNeedNote.nId] == nil then
          self.mapNoteSub[mapNeedNote.nId] = 0
        end
        self.mapNoteSub[mapNeedNote.nId] = self.mapNoteSub[mapNeedNote.nId] + mapNeedNote.nCount
      end
    end
  end
  self._mapNode.rtMainDisc:Refresh(self.tbMainDisc, self.mapNoteSub)
  self._mapNode.rtSubDisc:Refresh(self.tbSubDisc, self.mapNoteNeed, self.nSubCount)
  self._mapNode.rtMainDisc:SetTitle(false)
  self._mapNode.rtSubDisc:SetTitle(false)
  self._mapNode.rtSubDiscSelect.gameObject:SetActive(false)
  self._mapNode.btnFastSwitchMain.gameObject:SetActive(false)
  self._mapNode.btnFastSwitchSub.gameObject:SetActive(false)
  self._mapNode.imgMaskMain:SetActive(false)
  self._mapNode.imgMaskSub:SetActive(true)
  self._mapNode.rtMainDisc.gameObject.transform:SetParent(self._mapNode.rtCur.transform)
  self._mapNode.rtSubDiscSelect.gameObject.transform:SetParent(self._mapNode.rtBack.transform)
end

function DiscEditorCtrl:OpenList(nType)
  self._mapNode.rtSubDiscSelect.gameObject:SetActive(true)
  self._mapNode.discListRoot:OpenList(nType, self.tbMainDisc, self.tbSubDisc, self.nSubCount)
  self._mapNode.rtSubDiscSelect:Refresh(self.tbSubDisc, self.mapNoteNeed, self.nSubCount)
  if nType == 1 then
    self._mapNode.imgMaskMain:SetActive(false)
    self._mapNode.imgMaskSub:SetActive(true)
    self._mapNode.rtMainDisc.gameObject.transform:SetParent(self._mapNode.rtCur.transform)
    self._mapNode.rtSubDiscSelect.gameObject.transform:SetParent(self._mapNode.rtBack.transform)
    self._mapNode.rtMainDisc:SetTitle(true)
    self._mapNode.rtSubDiscSelect:SetTitle(false)
    self._mapNode.btnFastSwitchMain.gameObject:SetActive(false)
    self._mapNode.btnFastSwitchSub.gameObject:SetActive(true)
  else
    self._mapNode.imgMaskMain:SetActive(true)
    self._mapNode.imgMaskSub:SetActive(false)
    self._mapNode.rtSubDiscSelect.gameObject.transform:SetParent(self._mapNode.rtCur.transform)
    self._mapNode.rtMainDisc.gameObject.transform:SetParent(self._mapNode.rtBack.transform)
    self._mapNode.rtMainDisc:SetTitle(false)
    self._mapNode.rtSubDiscSelect:SetTitle(true)
    self._mapNode.btnFastSwitchMain.gameObject:SetActive(true)
    self._mapNode.btnFastSwitchSub.gameObject:SetActive(false)
  end
  self._panel._panelType = 2
  self._mapNode.animator:Play("distItem_in")
  self._mapNode.rtMainDisc:PlayAnim(true)
  self._mapNode.rtMainDisc:SetDiscBtnEnable(false)
  self._mapNode.rtSubDiscSelect:PlayAnim(true)
end

function DiscEditorCtrl:CloseList()
  self.mapNoteNeed = {}
  for _, nMainDiscId in ipairs(self.tbMainDisc) do
    local mapDiscData = PlayerData.Disc:GetDiscById(nMainDiscId)
    if mapDiscData ~= nil then
      local tbNeedNote = mapDiscData.tbSkillNeedNote
      for _, mapNeedNote in ipairs(tbNeedNote) do
        if self.mapNoteNeed[mapNeedNote.nId] == nil then
          self.mapNoteNeed[mapNeedNote.nId] = 0
        end
        self.mapNoteNeed[mapNeedNote.nId] = self.mapNoteNeed[mapNeedNote.nId] + mapNeedNote.nCount
      end
    end
  end
  self.mapNoteSub = {}
  for _, nSubDiscId in ipairs(self.tbSubDisc) do
    local mapDiscData = PlayerData.Disc:GetDiscById(nSubDiscId)
    if mapDiscData ~= nil then
      local tbNeedNote = mapDiscData.tbSubNoteSkills
      for _, mapNeedNote in ipairs(tbNeedNote) do
        if self.mapNoteSub[mapNeedNote.nId] == nil then
          self.mapNoteSub[mapNeedNote.nId] = 0
        end
        self.mapNoteSub[mapNeedNote.nId] = self.mapNoteSub[mapNeedNote.nId] + mapNeedNote.nCount
      end
    end
  end
  self._mapNode.rtMainDisc:Refresh(self.tbMainDisc, self.mapNoteSub)
  self._mapNode.rtSubDisc:Refresh(self.tbSubDisc, self.mapNoteNeed, self.nSubCount)
  self._mapNode.rtMainDisc:SetTitle(false)
  self._mapNode.rtSubDisc:SetTitle(false)
  self._mapNode.imgMaskMain:SetActive(false)
  self._mapNode.imgMaskSub:SetActive(true)
  self._mapNode.rtMainDisc.gameObject.transform:SetParent(self._mapNode.rtCur.transform)
  self._mapNode.rtSubDiscSelect.gameObject.transform:SetParent(self._mapNode.rtBack.transform)
  self._panel._panelType = 1
  self._mapNode.animator:Play("distItem_out")
  self._mapNode.rtMainDisc:PlayAnim(false)
  self._mapNode.rtSubDiscSelect:PlayAnim(false)
  self._mapNode.rtMainDisc:SetDiscBtnEnable(true)
  self._mapNode.btnFastSwitchMain.gameObject:SetActive(false)
  self._mapNode.btnFastSwitchSub.gameObject:SetActive(false)
  self.tbTmpMain = nil
  self.tbTmpSub = nil
end

function DiscEditorCtrl:UploadFormation(tbMainDisc, tbSubDisc, callback)
end

function DiscEditorCtrl:OnBtnClick_SwitchMain()
  self._mapNode.discListRoot:OnBtnClick_Switch1()
  self._mapNode.btnFastSwitchMain.gameObject:SetActive(false)
  self._mapNode.btnFastSwitchSub.gameObject:SetActive(true)
end

function DiscEditorCtrl:OnBtnClick_SwitchSub()
  self._mapNode.discListRoot:OnBtnClick_Switch2()
  self._mapNode.btnFastSwitchMain.gameObject:SetActive(true)
  self._mapNode.btnFastSwitchSub.gameObject:SetActive(false)
end

function DiscEditorCtrl:OnEvent_Back(nPanelId)
  if self._panel == nil then
    return
  end
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if self._panel.nPanelState ~= 3 then
    return
  end
  if self._panel._panelType == 1 then
    self._panel:CloseDiscEditor()
  elseif self._panel._panelType == 2 then
    self._mapNode.discListRoot:CloseList()
  end
end

function DiscEditorCtrl:OnEvent_BackHome(nPanelId)
  if self._panel == nil then
    return
  end
  if self._panel.nPanelState ~= 3 then
    return
  end
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  PanelManager.Home()
end

function DiscEditorCtrl:OnEvent_DiscFormationGridClick(tbMainDisc, tbSubDisc)
  local mapNoteNeed = {}
  for _, nMainDiscId in ipairs(tbMainDisc) do
    local mapDiscData = PlayerData.Disc:GetDiscById(nMainDiscId)
    if mapDiscData ~= nil then
      local tbNeedNote = mapDiscData.tbSkillNeedNote
      for _, mapNeedNote in ipairs(tbNeedNote) do
        if mapNoteNeed[mapNeedNote.nId] == nil then
          mapNoteNeed[mapNeedNote.nId] = 0
        end
        mapNoteNeed[mapNeedNote.nId] = mapNoteNeed[mapNeedNote.nId] + mapNeedNote.nCount
      end
    end
  end
  local mapNoteSub = {}
  for _, nSubDiscId in ipairs(tbSubDisc) do
    local mapDiscData = PlayerData.Disc:GetDiscById(nSubDiscId)
    if mapDiscData ~= nil then
      local tbNeedNote = mapDiscData.tbSubNoteSkills
      for _, mapNeedNote in ipairs(tbNeedNote) do
        if mapNoteSub[mapNeedNote.nId] == nil then
          mapNoteSub[mapNeedNote.nId] = 0
        end
        mapNoteSub[mapNeedNote.nId] = mapNoteSub[mapNeedNote.nId] + mapNeedNote.nCount
      end
    end
  end
  self.tbTmpMain = tbMainDisc
  self.tbTmpSub = tbSubDisc
  self._mapNode.rtMainDisc:Refresh(tbMainDisc, mapNoteSub)
  self._mapNode.rtSubDiscSelect:Refresh(tbSubDisc, mapNoteNeed, self.nSubCount)
end

function DiscEditorCtrl:OnEvent_ConfirmDiscFormationChoose(bChange, tbMainDisc, tbSubDisc)
  if bChange then
    self.tbMainDisc = tbMainDisc
    self.tbSubDisc = tbSubDisc
    self:CloseList()
  else
    self:CloseList()
  end
end

function DiscEditorCtrl:OpenPanel()
  self.gameObject:SetActive(true)
  self:Refresh()
  self._mapNode.discListRoot:OpenPanel()
  if self._panel._panelType == 2 then
    self:OpenList(self._panel.nListType)
  else
    self._panel.nListType = 1
    self._mapNode.rtMainDisc:SetDiscBtnEnable(true)
  end
end

function DiscEditorCtrl:ClosePanel()
  self._mapNode.discListRoot:ClosePanel()
  self.gameObject:SetActive(false)
end

function DiscEditorCtrl:OnEvent_DiscFormationSwitchCur(nType)
  if nType == 1 then
    self._mapNode.imgMaskMain:SetActive(false)
    self._mapNode.imgMaskSub:SetActive(true)
    self._mapNode.rtMainDisc.gameObject.transform:SetParent(self._mapNode.rtCur.transform)
    self._mapNode.rtSubDiscSelect.gameObject.transform:SetParent(self._mapNode.rtBack.transform)
    self._mapNode.rtMainDisc:SetTitle(true)
    self._mapNode.rtSubDiscSelect:SetTitle(false)
    self._mapNode.btnFastSwitchMain.gameObject:SetActive(false)
    self._mapNode.btnFastSwitchSub.gameObject:SetActive(true)
  else
    self._mapNode.imgMaskMain:SetActive(true)
    self._mapNode.imgMaskSub:SetActive(false)
    self._mapNode.rtSubDiscSelect.gameObject.transform:SetParent(self._mapNode.rtCur.transform)
    self._mapNode.rtMainDisc.gameObject.transform:SetParent(self._mapNode.rtBack.transform)
    self._mapNode.rtMainDisc:SetTitle(false)
    self._mapNode.rtSubDiscSelect:SetTitle(true)
    self._mapNode.btnFastSwitchMain.gameObject:SetActive(true)
    self._mapNode.btnFastSwitchSub.gameObject:SetActive(false)
  end
end

function DiscEditorCtrl:OnEvent_OpenList(nType)
  if self._panel._panelType == 2 then
    return
  end
  self:OpenList(nType)
end

function DiscEditorCtrl:OnEvent_Detail(nSelectId)
  local tbAllDisc = {}
  for _, nId in ipairs(self.tbMainDisc) do
    if 0 < nId then
      table.insert(tbAllDisc, nId)
    end
  end
  for _, nId in ipairs(self.tbSubDisc) do
    if 0 < nId then
      table.insert(tbAllDisc, nId)
    end
  end
  if table.indexof(tbAllDisc, nSelectId) < 1 then
    table.insert(tbAllDisc, nSelectId)
  end
  EventManager.Hit(EventId.OpenPanel, PanelId.Disc, nSelectId, tbAllDisc)
end

function DiscEditorCtrl:OnEvent_Guide_RefreshDiscFormation()
  self:Refresh()
end

function DiscEditorCtrl:OnEvent_UploadFormation(tbMainDisc, tbSubDisc)
end

function DiscEditorCtrl:OnEvent_OpenMessageBox()
  self.bStartClick = false
end

return DiscEditorCtrl

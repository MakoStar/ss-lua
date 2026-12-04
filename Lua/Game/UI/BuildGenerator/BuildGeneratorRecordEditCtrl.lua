local BuildGeneratorRecordEditCtrl = class("BuildGeneratorRecordEditCtrl", BaseCtrl)
local Actor2DManager = require("Game.Actor2D.Actor2DManager")
local LocalSettingData = require("GameCore.Data.LocalSettingData")
BuildGeneratorRecordEditCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  tmpPotentialDesc = {sComponentName = "TMP_Text"},
  tmpPotential = {sComponentName = "TMP_Text"},
  tmpPotentialNum = {sComponentName = "TMP_Text"},
  imgCharIcon = {nCount = 3, sComponentName = "Image"},
  imgCharFrame = {nCount = 3, sComponentName = "Image"},
  txtLeaderCn = {
    sComponentName = "TMP_Text",
    sLanguageId = "StarTower_Build_Leader"
  },
  txtSubCn = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "StarTower_Build_Sub"
  },
  TMPDisableChar = {nCount = 3, sComponentName = "TMP_Text"},
  charTeamEmpty = {nCount = 3},
  txtPotentialCount = {nCount = 3, sComponentName = "TMP_Text"},
  imgCharElement = {nCount = 3, sComponentName = "Image"},
  imgLockChar = {nCount = 3},
  rtOpenChar = {nCount = 3},
  btnEditChar = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_EditChar"
  },
  txtEditChar = {sComponentName = "TMP_Text"},
  imgAdjustmentChar = {},
  txtAdjustmentChar = {sComponentName = "TMP_Text"},
  tmpDiscDesc = {sComponentName = "TMP_Text"},
  TMPDisableDisc = {nCount = 3, sComponentName = "TMP_Text"},
  imgLockDisc = {nCount = 3},
  tmpDiscTag1 = {sComponentName = "TMP_Text"},
  tmpDiscNum1 = {sComponentName = "TMP_Text"},
  tmpDiscTag2 = {sComponentName = "TMP_Text"},
  tmpDiscNum2 = {sComponentName = "TMP_Text"},
  btnDIsc = {
    nCount = 3,
    sComponentName = "UIButton",
    callback = ""
  },
  imgDiscElement = {nCount = 3, sComponentName = "Image"},
  DiscTeamEmpty = {nCount = 3},
  imgDiscFrame = {nCount = 3, sComponentName = "Image"},
  imgIconDisc = {nCount = 3, sComponentName = "Image"},
  rtOpenDisc = {nCount = 3},
  btnEditDisc = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_EditDisc"
  },
  txtEditDisc = {sComponentName = "TMP_Text"},
  imgAdjustmentDisc = {},
  txtAdjustmentDisc = {sComponentName = "TMP_Text"},
  tmpMusicDesc = {sComponentName = "TMP_Text"},
  tmpDiscEmpty = {sComponentName = "TMP_Text"},
  tmpMusic = {sComponentName = "TMP_Text"},
  tmpNoteNum = {sComponentName = "TMP_Text"},
  svNoteList = {
    sComponentName = "LoopScrollView"
  },
  rtEmptyNoteList = {},
  btnEditNote = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_EditNote"
  },
  txtEditNote = {sComponentName = "TMP_Text"},
  imgAdjustmentNote = {},
  txtAdjustmentNote = {sComponentName = "TMP_Text"},
  btnImport = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Import"
  },
  txtImport = {sComponentName = "TMP_Text"},
  btnRecycle = {sComponentName = "UIButton", callback = ""},
  btnGenerate = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Preview"
  },
  txtGenerate = {sComponentName = "TMP_Text"},
  btnUnGenerate = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Preview"
  },
  txtUnGenerate = {sComponentName = "TMP_Text"},
  btnRecord = {sComponentName = "UIButton", callback = ""},
  txtRecord = {sComponentName = "TMP_Text"},
  imgBgLevelSelect = {
    sNodeName = "----Actor2D----",
    sComponentName = "RawImage"
  },
  trActor2D_PNG = {
    sNodeName = "----Actor2D_PNG----",
    sComponentName = "Transform"
  }
}
BuildGeneratorRecordEditCtrl._mapEventConfig = {
  [EventId.UIBackConfirm] = "OnEvent_Back",
  [EventId.UIHomeConfirm] = "OnEvent_BackHome"
}
BuildGeneratorRecordEditCtrl._mapRedDotConfig = {}

function BuildGeneratorRecordEditCtrl:Awake()
end

function BuildGeneratorRecordEditCtrl:FadeIn()
end

function BuildGeneratorRecordEditCtrl:FadeOut()
end

function BuildGeneratorRecordEditCtrl:OnEnable()
  local bUseL2D = LocalSettingData.mapData.UseLive2D
  self._mapNode.imgBgLevelSelect.transform.localScale = bUseL2D == true and Vector3.one or Vector3.zero
  self._mapNode.trActor2D_PNG.localScale = bUseL2D == true and Vector3.zero or Vector3.one
  if bUseL2D == true then
    Actor2DManager.SetBoardNPC2D(self:GetPanelId(), self._mapNode.imgBgLevelSelect, 910202)
  else
    Actor2DManager.SetBoardNPC2D_PNG(self._mapNode.trActor2D_PNG, self:GetPanelId(), 910202)
  end
  self:RefreshChar()
  self:RefreshDisc()
  self:RefreshNote()
  self:SetPreviewBtn()
end

function BuildGeneratorRecordEditCtrl:OnDisable()
end

function BuildGeneratorRecordEditCtrl:OnDestroy()
end

function BuildGeneratorRecordEditCtrl:OnRelease()
end

function BuildGeneratorRecordEditCtrl:RefreshChar()
  local nTotalCount = 0
  for i = 1, 3 do
    if self._panel.mapCharInfo[i] == nil then
      self._mapNode.rtOpenChar[i]:SetActive(false)
      self._mapNode.charTeamEmpty[i]:SetActive(true)
    else
      self._mapNode.rtOpenChar[i]:SetActive(true)
      self._mapNode.charTeamEmpty[i]:SetActive(false)
      local nCharTid = self._panel.mapCharInfo[i].nTid
      local nPotentialCount = self._panel.mapCharInfo[i].nPotentialCount == nil and 0 or self._panel.mapCharInfo[i].nPotentialCount
      nTotalCount = nTotalCount + nPotentialCount
      local nCharSkinId = PlayerData.Char:GetCharSkinId(nCharTid)
      local mapCharSkin = ConfigTable.GetData_CharacterSkin(nCharSkinId)
      local mapCharCfg = ConfigTable.GetData_Character(nCharTid)
      if mapCharCfg == nil or mapCharSkin == nil then
        self._mapNode.rtOpenChar[i]:SetActive(false)
        self._mapNode.charTeamEmpty[i]:SetActive(true)
      else
        local sFrame = AllEnum.FrameType_New.BoardFrame .. AllEnum.BoardFrameColor[mapCharCfg.Grade]
        self:SetPngSprite(self._mapNode.imgCharIcon[i], mapCharSkin.Icon .. AllEnum.CharHeadIconSurfix.XXL)
        self:SetAtlasSprite(self._mapNode.imgCharFrame[i], "12_rare", sFrame)
        NovaAPI.SetTMPText(self._mapNode.txtPotentialCount[i], nPotentialCount)
        self:SetAtlasSprite(self._mapNode.imgCharElement[i], "12_rare", AllEnum.Char_Element[mapCharCfg.EET].icon)
      end
      local mapCharData = PlayerData.Char:GetCharDataByTid(nCharTid)
      if mapCharData == nil then
        bNeedAdChar = true
        self._mapNode.imgLockChar[i]:SetActive(true)
        self._mapNode.txtPotentialCount[i].gameObject:SetActive(false)
      else
        self._mapNode.imgLockChar[i]:SetActive(false)
        self._mapNode.txtPotentialCount[i].gameObject:SetActive(true)
      end
    end
  end
  local nTotalLimit = self._panel.nPotentialCountLimintSub * 2 + self._panel.nPotentialCountLimintMain
  local sCount
  if nTotalCount > nTotalLimit then
    sCount = orderedFormat("<color=#ed4d6b>{0}</color>/{1}", nTotalCount, nTotalLimit)
  else
    sCount = orderedFormat("{0}/{1}", nTotalCount, nTotalLimit)
  end
  NovaAPI.SetTMPText(self._mapNode.tmpPotentialNum, sCount)
  local bNeedAdChar = self._panel:CheckCharNeedAdjust()
  self._mapNode.imgAdjustmentChar:SetActive(bNeedAdChar)
end

function BuildGeneratorRecordEditCtrl:RefreshDisc()
  local nMainCount = 0
  local nSubCount = 0
  for i = 1, 3 do
    local nDiscId = self._panel.mapDisc[i]
    if nDiscId ~= nil and nDiscId ~= 0 then
      nMainCount = nMainCount + 1
    end
  end
  for i = 4, 6 do
    local nDiscId = self._panel.mapDisc[i]
    if nDiscId ~= nil and nDiscId ~= 0 then
      nSubCount = nSubCount + 1
    end
  end
  for i = 1, 3 do
    local nDiscId = self._panel.mapDisc[i]
    if nDiscId == nil or nDiscId == 0 then
      self._mapNode.rtOpenDisc[i]:SetActive(false)
      self._mapNode.DiscTeamEmpty[i]:SetActive(true)
    else
      self._mapNode.rtOpenDisc[i]:SetActive(true)
      self._mapNode.DiscTeamEmpty[i]:SetActive(false)
      local mapCfg = ConfigTable.GetData("Disc", nDiscId)
      local mapItemCfg = ConfigTable.GetData_Item(nDiscId)
      if mapCfg == nil or mapItemCfg == nil then
        self._mapNode.rtOpenDisc[i]:SetActive(false)
        self._mapNode.DiscTeamEmpty[i]:SetActive(true)
      else
        self:SetPngSprite(self._mapNode.imgIconDisc[i], mapItemCfg.Icon .. AllEnum.OutfitIconSurfix.ListGrid)
        local sFrame = AllEnum.FrameType_New.BoardFrame .. AllEnum.BoardFrameColor[mapItemCfg.Rarity]
        self:SetAtlasSprite(self._mapNode.imgDiscFrame[i], "12_rare", sFrame, true)
        self:SetAtlasSprite(self._mapNode.imgDiscElement[i], "12_rare", AllEnum.Star_Element[mapCfg.EET].icon)
      end
      local mapDiscInfo = PlayerData.Disc:GetDiscById(nDiscId)
      if mapDiscInfo == nil then
        self._mapNode.imgLockDisc[i]:SetActive(true)
      else
        self._mapNode.imgLockDisc[i]:SetActive(false)
      end
    end
  end
  local sMain
  if nMainCount ~= 3 then
    sMain = orderedFormat("<color=#ed4d6b>{0}</color>/{1}", nMainCount, 3)
  else
    sMain = orderedFormat("{0}/{1}", nMainCount, 3)
  end
  local sSub
  if nSubCount ~= self._panel.nSubDiscCount then
    sSub = orderedFormat("<color=#ed4d6b>{0}</color>/{1}", nSubCount, self._panel.nSubDiscCount)
  else
    sSub = orderedFormat("{0}/{1}", nSubCount, self._panel.nSubDiscCount)
  end
  NovaAPI.SetTMPText(self._mapNode.tmpDiscNum1, sMain)
  NovaAPI.SetTMPText(self._mapNode.tmpDiscNum2, sSub)
  local bNeedAdDisc = self._panel:CheckDiscNeedAdjust()
  self._mapNode.imgAdjustmentDisc:SetActive(bNeedAdDisc)
end

function BuildGeneratorRecordEditCtrl:RefreshNote()
  self.tbShowSkill = {}
  local tbDisc = {}
  local tbDiscSub = {}
  for i = 1, 3 do
    local nDiscId = self._panel.mapDisc[i]
    if nDiscId ~= nil and nDiscId ~= 0 then
      table.insert(tbDisc, nDiscId)
    end
  end
  for i = 4, 6 do
    local nDiscId = self._panel.mapDisc[i]
    if nDiscId ~= nil and nDiscId ~= 0 then
      table.insert(tbDiscSub, nDiscId)
    end
  end
  local mapExNoteCount = {}
  for _, nSubDiscId in ipairs(tbDiscSub) do
    local mapDiscData = PlayerData.Disc:GetDiscById(nSubDiscId)
    if mapDiscData ~= nil then
      local tbNeedNote = mapDiscData.tbSubNoteSkills
      for _, mapNeedNote in ipairs(tbNeedNote) do
        if mapExNoteCount[mapNeedNote.nId] == nil then
          mapExNoteCount[mapNeedNote.nId] = 0
        end
        mapExNoteCount[mapNeedNote.nId] = mapExNoteCount[mapNeedNote.nId] + mapNeedNote.nCount
      end
    end
  end
  local nTotalNoteCount = 0
  local tbAllNoteCount = {}
  for nNoteId, nCount in pairs(self._panel.mapNote) do
    if tbAllNoteCount[nNoteId] == nil then
      tbAllNoteCount[nNoteId] = 0
    end
    tbAllNoteCount[nNoteId] = tbAllNoteCount[nNoteId] + nCount
    nTotalNoteCount = nTotalNoteCount + nCount
  end
  for nNoteId, nCount in pairs(mapExNoteCount) do
    if tbAllNoteCount[nNoteId] == nil then
      tbAllNoteCount[nNoteId] = 0
    end
    tbAllNoteCount[nNoteId] = tbAllNoteCount[nNoteId] + nCount
  end
  local mapOriginSkillInfo = PlayerData.Disc:GetDiscSkill(tbDisc, tbAllNoteCount)
  for nGroupId, mapData in pairs(mapOriginSkillInfo) do
    if 0 < mapData.nCurLevel then
      table.insert(self.tbShowSkill, mapData)
    end
  end
  
  local function sort(a, b)
    if a.nCurLevel ~= b.nCurLevel then
      return a.nCurLevel > b.nCurLevel
    else
      return a.nId > b.nId
    end
  end
  
  table.sort(self.tbShowSkill, sort)
  if #self.tbShowSkill == 0 then
    self._mapNode.svNoteList.gameObject:SetActive(false)
    self._mapNode.rtEmptyNoteList.gameObject:SetActive(true)
  else
    self._mapNode.svNoteList.gameObject:SetActive(true)
    self._mapNode.rtEmptyNoteList.gameObject:SetActive(false)
    self._mapNode.svNoteList:Init(#self.tbShowSkill, self, self.OnNoteGridRefresh)
  end
  local bNeedAdNote = self._panel:CheckNoteNeedAdjust()
  self._mapNode.imgAdjustmentNote:SetActive(bNeedAdNote)
  local sNote
  if nTotalNoteCount ~= self._panel.nNoteTotalLimit then
    sNote = orderedFormat("<color=#ed4d6b>{0}</color>/{1}", nTotalNoteCount, self._panel.nNoteTotalLimit)
  else
    sNote = orderedFormat("{0}/{1}", nTotalNoteCount, self._panel.nNoteTotalLimit)
  end
  NovaAPI.SetTMPText(self._mapNode.tmpNoteNum, sNote)
end

function BuildGeneratorRecordEditCtrl:OnNoteGridRefresh(goGrid, nIdx)
  local img_rarity = goGrid.transform:Find("btnSkill/AnimRoot/img_rarity"):GetComponent("Image")
  local img_icon = goGrid.transform:Find("btnSkill/AnimRoot/img_icon"):GetComponent("Image")
  local txtSkillLv = goGrid.transform:Find("btnSkill/AnimRoot/txtSkillLv"):GetComponent("TMP_Text")
  nIdx = nIdx + 1
  local mapData = self.tbShowSkill[nIdx]
  local mapSkillCfg = ConfigTable.GetData("SecondarySkill", mapData.nId)
  if mapSkillCfg == nil then
    self.gameObject:SetActive(false)
    return
  else
    self.gameObject:SetActive(true)
  end
  NovaAPI.SetTMPText(txtSkillLv, orderedFormat(ConfigTable.GetUIText("CommonTips_LevelFormat"), mapData.nCurLevel))
  self:SetPngSprite(img_icon, mapSkillCfg.Icon .. AllEnum.DiscSkillIconSurfix.Small)
  self:SetPngSprite(img_rarity, mapSkillCfg.IconBg .. AllEnum.DiscSkillIconSurfix.Small)
end

function BuildGeneratorRecordEditCtrl:BuildGeneratorCharConfirm()
  self:RefreshChar()
  self:SetPreviewBtn()
end

function BuildGeneratorRecordEditCtrl:BuildGeneratorDiscConfirm()
  self:RefreshDisc()
  self:RefreshNote()
  self:SetPreviewBtn()
end

function BuildGeneratorRecordEditCtrl:BuildGeneratorNoteConfirm()
  self:RefreshNote()
  self:SetPreviewBtn()
end

function BuildGeneratorRecordEditCtrl:SetPreviewBtn()
  local bNeedAdChar = self._panel:CheckCharNeedAdjust()
  local bNeedAdDisc = self._panel:CheckDiscNeedAdjust()
  local bNeedAdNote = self._panel:CheckNoteNeedAdjust()
  if bNeedAdNote or bNeedAdDisc or bNeedAdNote then
    self._mapNode.btnUnGenerate.gameObject:SetActive(true)
    self._mapNode.btnGenerate.gameObject:SetActive(false)
  else
    self._mapNode.btnUnGenerate.gameObject:SetActive(false)
    self._mapNode.btnGenerate.gameObject:SetActive(true)
  end
end

function BuildGeneratorRecordEditCtrl:OnBtnClick_EditChar()
  self._panel:OpenCharEditor()
end

function BuildGeneratorRecordEditCtrl:OnBtnClick_EditDisc()
  self._panel:OpenDiscEditor()
end

function BuildGeneratorRecordEditCtrl:OnBtnClick_EditNote()
  self._panel:OpenNoteEditor()
end

function BuildGeneratorRecordEditCtrl:OnBtnClick_Preview()
  self._panel:OpenBuildPreview()
end

function BuildGeneratorRecordEditCtrl:OnBtnClick_Import()
  self._panel:OpenImportPreselection()
end

function BuildGeneratorRecordEditCtrl:OnEvent_Back(nPanelId)
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if self._panel.nPanelState ~= 1 then
    return
  end
  EventManager.Hit(EventId.ClosePanel, PanelId.BuildGeneratorPanel)
end

function BuildGeneratorRecordEditCtrl:OnEvent_BackHome(nPanelId)
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if self._panel.nPanelState ~= 1 then
    return
  end
  PanelManager.Home()
end

return BuildGeneratorRecordEditCtrl

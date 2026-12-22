local BuildGeneratorRecordEditCtrl = class("BuildGeneratorRecordEditCtrl", BaseCtrl)
local Actor2DManager = require("Game.Actor2D.Actor2DManager")
local LocalSettingData = require("GameCore.Data.LocalSettingData")
local PlayerVoiceData = PlayerData.Voice
local WwiseAudioMgr = CS.WwiseAudioManager.Instance
local BubbleVoiceManager = require("Game.Actor2D.BubbleVoiceManager")
BuildGeneratorRecordEditCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  tmpPotentialDesc = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_CharPotentialTitle"
  },
  tmpPotential = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_CharPotentialTotal"
  },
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
  TMPDisableChar = {
    nCount = 3,
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_UngetChar"
  },
  charTeamEmpty = {nCount = 3},
  txtPotentialCount = {nCount = 3, sComponentName = "TMP_Text"},
  imgCharElement = {nCount = 3, sComponentName = "Image"},
  imgLockChar = {nCount = 3},
  rtOpenChar = {nCount = 3},
  btnEditChar = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_EditChar"
  },
  txtEditChar = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_BtnEditor"
  },
  imgAdjustmentChar = {},
  txtAdjustmentChar = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_NeedAdjust"
  },
  tmpDiscDesc = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_DiscSelect"
  },
  TMPDisableDisc = {
    nCount = 3,
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_UngetDisc"
  },
  imgLockDisc = {nCount = 3},
  tmpDiscTag1 = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_MainDiscTitle"
  },
  tmpDiscNum1 = {sComponentName = "TMP_Text"},
  tmpDiscTag2 = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_SubDiscTitle"
  },
  tmpDiscNum2 = {sComponentName = "TMP_Text"},
  imgDiscElement = {nCount = 3, sComponentName = "Image"},
  DiscTeamEmpty = {nCount = 3},
  imgDiscFrame = {nCount = 3, sComponentName = "Image"},
  imgIconDisc = {nCount = 3, sComponentName = "Image"},
  rtOpenDisc = {nCount = 3},
  btnEditDisc = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_EditDisc"
  },
  txtEditDisc = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_BtnEditor"
  },
  imgAdjustmentDisc = {},
  txtAdjustmentDisc = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_NeedAdjust"
  },
  tmpMusicDesc = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_NoteSelectTitle"
  },
  tmpDiscEmpty = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_NoDiscSubSkill"
  },
  tmpMusic = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_NoteSelectCountTitle"
  },
  tmpNoteNum = {sComponentName = "TMP_Text"},
  svNoteList = {
    sComponentName = "LoopScrollView"
  },
  rtEmptyNoteList = {},
  btnEditNote = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_EditNote"
  },
  txtEditNote = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_BtnEditor"
  },
  imgAdjustmentNote = {},
  txtAdjustmentNote = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_NeedAdjust"
  },
  btnImport = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Import"
  },
  txtImport = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_ImportBuild"
  },
  btnRecycle = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Recycle"
  },
  txtRecycle = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_ClearBtnTitle"
  },
  btnGenerate = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Preview"
  },
  txtGenerate = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_BtnBuildPreview"
  },
  btnUnGenerate = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Preview"
  },
  txtUnGenerate = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_BtnBuildPreview"
  },
  btnRecord = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Record"
  },
  imgBgbtnRecord = {
    sComponentName = "RectTransform"
  },
  txtRecord = {
    sComponentName = "TMP_Text",
    sLanguageId = "MainView_Build"
  },
  imgBgLevelSelect = {
    sNodeName = "----Actor2D----",
    sComponentName = "RawImage"
  },
  trActor2D_PNG = {
    sNodeName = "----Actor2D_PNG----",
    sComponentName = "Transform"
  },
  btnActor2D = {
    sComponentName = "Button",
    callback = "OnBtnClick_Actor2D"
  },
  goBubbleRoot = {
    sNodeName = "----fixed_bubble----"
  },
  AnimRootbtnRecord = {sComponentName = "Animator"}
}
BuildGeneratorRecordEditCtrl._mapEventConfig = {
  [EventId.UIBackConfirm] = "OnEvent_Back",
  [EventId.UIHomeConfirm] = "OnEvent_BackHome",
  [EventId.ShowBubbleVoiceText] = "OnEvent_ShowBubbleVoiceText"
}
BuildGeneratorRecordEditCtrl._mapRedDotConfig = {}

function BuildGeneratorRecordEditCtrl:Awake()
  local bIsMale = PlayerData.Base:GetPlayerSex()
  self.nNpcId = bIsMale and 910101 or 910001
end

function BuildGeneratorRecordEditCtrl:FadeIn()
end

function BuildGeneratorRecordEditCtrl:FadeOut()
end

function BuildGeneratorRecordEditCtrl:OnEnable()
  EventManager.Hit(EventId.SetTransition)
  local tbNeedCoin = ConfigTable.GetConfigArray("BuildGeneratorConsumeItem")
  if tbNeedCoin == nil then
    tbNeedCoin = {30, 2}
  end
  local nItemId = tonumber(tbNeedCoin[1])
  self._mapNode.TopBar:CreateCoin({nItemId})
  local bUseL2D = false
  self._mapNode.imgBgLevelSelect.transform.localScale = bUseL2D == true and Vector3.one or Vector3.zero
  self._mapNode.trActor2D_PNG.localScale = bUseL2D == true and Vector3.zero or Vector3.one
  if bUseL2D == true then
    Actor2DManager.SetBoardNPC2D(self:GetPanelId(), self._mapNode.imgBgLevelSelect, self.nNpcId)
  else
    Actor2DManager.SetBoardNPC2D_PNG(self._mapNode.trActor2D_PNG, self:GetPanelId(), self.nNpcId)
  end
  self:RefreshChar()
  self:RefreshDisc()
  self:RefreshNote()
  self:SetPreviewBtn()
end

function BuildGeneratorRecordEditCtrl:OnDisable()
  self:InterruptRecordAnim()
end

function BuildGeneratorRecordEditCtrl:OnDestroy()
end

local RECORD_EXTEND_DURATION = 0.58
local RECORD_RESTORE_DURATION = 0.5
local RECORD_HOLD_DURATION = 0.91
local RECORD_EASE_X1, RECORD_EASE_Y1, RECORD_EASE_X2, RECORD_EASE_Y2 = 0.4, -0.6, 0.2, 1

local function CubicBezierEase(x1, y1, x2, y2)
  local function Bezier(t, p1, p2)
    local u = 1 - t
    
    return 3 * u * u * t * p1 + 3 * u * t * t * p2 + t * t * t
  end
  
  return function(x)
    if x <= 0 then
      return 0
    elseif 1 <= x then
      return 1
    end
    local nLow, nHigh = 0, 1
    local t = x
    for _ = 1, 24 do
      t = (nLow + nHigh) * 0.5
      if x > Bezier(t, x1, x2) then
        nLow = t
      else
        nHigh = t
      end
    end
    return Bezier(t, y1, y2)
  end
end

local RecordEase = CubicBezierEase(RECORD_EASE_X1, RECORD_EASE_Y1, RECORD_EASE_X2, RECORD_EASE_Y2)

local function GetWorldEdgesX(rt)
  local nScale = rt.lossyScale.x
  local nWidth = rt.rect.width
  local nLeft = rt.position.x - nWidth * rt.pivot.x * nScale
  return nLeft, nLeft + nWidth * nScale, nScale
end

function BuildGeneratorRecordEditCtrl:SetRecordBgLR(nLeft, nRight)
  local rtBg = self._mapNode.imgBgbtnRecord
  if rtBg == nil then
    return
  end
  local vMin, vMax = rtBg.offsetMin, rtBg.offsetMax
  rtBg.offsetMin = Vector2(nLeft, vMin.y)
  rtBg.offsetMax = Vector2(-nRight, vMax.y)
end

function BuildGeneratorRecordEditCtrl:ChangeRecordText(sLanguageKey)
  NovaAPI.SetTMPText(self._mapNode.txtRecord, ConfigTable.GetUIText(sLanguageKey))
  self._mapNode.txtRecord:ForceMeshUpdate()
  local rtBg = self._mapNode.imgBgbtnRecord
  if rtBg == nil then
    return
  end
  local trParent = rtBg.parent
  local trLayoutRoot = trParent.parent
  local rtRebuild = (trLayoutRoot ~= nil and trLayoutRoot or trParent):GetComponent("RectTransform")
  CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(rtRebuild)
end

function BuildGeneratorRecordEditCtrl:ChangeRecordTextKeepBg(sLanguageKey)
  local rtBg = self._mapNode.imgBgbtnRecord
  if rtBg == nil then
    self:ChangeRecordText(sLanguageKey)
    return 0, 0
  end
  local nBgLeftX, nBgRightX = GetWorldEdgesX(rtBg)
  self:ChangeRecordText(sLanguageKey)
  local nParentLeftX, nParentRightX, nScale = GetWorldEdgesX(rtBg.parent:GetComponent("RectTransform"))
  if nScale == 0 then
    nScale = 1
  end
  local nLeft = (nBgLeftX - nParentLeftX) / nScale
  local nRight = (nParentRightX - nBgRightX) / nScale
  self:SetRecordBgLR(nLeft, nRight)
  return nLeft, nRight
end

function BuildGeneratorRecordEditCtrl:InterruptRecordAnim()
  if self.seqRecord ~= nil then
    self.seqRecord:Kill()
    self.seqRecord = nil
    self:ChangeRecordText("MainView_Build")
    self:SetRecordBgLR(0, 0)
    self:PlayRecordAnimator("Empty")
  end
end

function BuildGeneratorRecordEditCtrl:PlayRecordAnimator(sStateName)
  local animator = self._mapNode.AnimRootbtnRecord
  if animator ~= nil then
    animator:Play(sStateName)
  end
end

function BuildGeneratorRecordEditCtrl:PlayRecordGenSucAnim()
  self:InterruptRecordAnim()
  local nLeft, nRight = 0, 0
  
  local function TweenToZero(nDuration)
    return CS.DG.Tweening.DOVirtual.Float(0, 1, nDuration, function(v)
      local y = RecordEase(v)
      self:SetRecordBgLR(nLeft * (1 - y), nRight * (1 - y))
    end):SetEase(CS.DG.Tweening.Ease.Linear)
  end
  
  self:PlayRecordAnimator("btnRecord_in")
  WwiseAudioMgr:PostEvent("ui_build_new")
  local seq = DOTween.Sequence()
  seq:AppendCallback(function()
    nLeft, nRight = self:ChangeRecordTextKeepBg("BuildGenerator_NewRecordGenSuc")
  end)
  seq:Append(TweenToZero(RECORD_EXTEND_DURATION))
  seq:AppendInterval(RECORD_HOLD_DURATION)
  seq:AppendCallback(function()
    nLeft, nRight = self:ChangeRecordTextKeepBg("MainView_Build")
  end)
  seq:Append(TweenToZero(RECORD_RESTORE_DURATION))
  seq:SetUpdate(true)
  seq:OnComplete(function()
    self.seqRecord = nil
    self:SetRecordBgLR(0, 0)
  end)
  self.seqRecord = seq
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
  elseif nTotalCount < nTotalLimit then
    sCount = orderedFormat("<color=#ec6d21>{0}</color>/{1}", nTotalCount, nTotalLimit)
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
  if 3 < nMainCount then
    sMain = orderedFormat("<color=#ed4d6b>{0}</color>/{1}", nMainCount, 3)
  elseif nMainCount < 3 then
    sMain = orderedFormat("<color=#ec6d21>{0}</color>/{1}", nMainCount, 3)
  else
    sMain = orderedFormat("{0}/{1}", nMainCount, 3)
  end
  local sSub
  if nSubCount > self._panel.nSubDiscCount then
    sSub = orderedFormat("<color=#ed4d6b>{0}</color>/{1}", nSubCount, self._panel.nSubDiscCount)
  elseif nSubCount < self._panel.nSubDiscCount then
    sSub = orderedFormat("<color=#ec6d21>{0}</color>/{1}", nSubCount, self._panel.nSubDiscCount)
  else
    sSub = orderedFormat("{0}/{1}", nSubCount, self._panel.nSubDiscCount)
  end
  NovaAPI.SetTMPText(self._mapNode.tmpDiscNum1, sMain)
  NovaAPI.SetTMPText(self._mapNode.tmpDiscNum2, sSub)
  local bNeedAdDisc = self._panel:CheckDiscNeedAdjust()
  self._mapNode.imgAdjustmentDisc:SetActive(bNeedAdDisc)
end

function BuildGeneratorRecordEditCtrl:RefreshNote()
  self._panel:ClampNoteBySubDisc()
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
  if nTotalNoteCount > self._panel.nNoteTotalLimit then
    sNote = orderedFormat("<color=#ed4d6b>{0}</color>/{1}", nTotalNoteCount, self._panel.nNoteTotalLimit)
  elseif nTotalNoteCount < self._panel.nNoteTotalLimit then
    sNote = orderedFormat("<color=#ec6d21>{0}</color>/{1}", nTotalNoteCount, self._panel.nNoteTotalLimit)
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
    goGrid:SetActive(false)
    return
  else
    goGrid:SetActive(true)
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
  if bNeedAdChar or bNeedAdDisc or bNeedAdNote then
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

function BuildGeneratorRecordEditCtrl:OnBtnClick_Record()
  self:InterruptRecordAnim()
  
  local function func()
    EventManager.Hit(EventId.OpenPanel, PanelId.StarTowerBuildBriefList)
  end
  
  EventManager.Hit(EventId.SetTransition, 2, func)
end

function BuildGeneratorRecordEditCtrl:OnBtnClick_Recycle()
  local function ConfirmCallback()
    self._panel.mapCharInfo = {}
    
    self._panel.mapDisc = {}
    self._panel.mapNote = {}
    self._panel.sName = ""
    self:RefreshChar()
    self:RefreshDisc()
    self:RefreshNote()
    self:SetPreviewBtn()
  end
  
  local function cancelCallback()
  end
  
  local msg = {
    nType = AllEnum.MessageBox.Confirm,
    sContent = ConfigTable.GetUIText("BuildGenerator_ClearCacheTips"),
    callbackConfirm = ConfirmCallback,
    callbackCancel = cancelCallback
  }
  EventManager.Hit(EventId.OpenMessageBox, msg)
end

function BuildGeneratorRecordEditCtrl:OnBtnClick_Actor2D()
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

function BuildGeneratorRecordEditCtrl:OnEvent_ShowBubbleVoiceText(nNpcId, nId)
  if nNpcId ~= self.nNpcId then
    return
  end
  local mapVoDirectoryData = ConfigTable.GetData("VoDirectory", nId)
  if mapVoDirectoryData == nil then
    printError("VoDirectory未找到数据id:" .. nId)
    return
  end
end

return BuildGeneratorRecordEditCtrl

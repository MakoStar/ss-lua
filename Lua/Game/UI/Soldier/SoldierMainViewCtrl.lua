local SoldierMainViewCtrl = class("SoldierMainViewCtrl", BaseCtrl)
local RedDotManager = require("GameCore.RedDot.RedDotManager")
local ClientManager = CS.ClientManager
local TimerManager = require("GameCore.Timer.TimerManager")
local LocalData = require("GameCore.Data.LocalData")
local VERSION_OPEN_TYPE = {LevelExpand = 1, ChallengeExpand = 2}
local VERSION_OPEN_STEP_TIME = 2
SoldierMainViewCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  btn_Handbook = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Handbook"
  },
  txt_Handbook = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook"
  },
  txt_HandbookNum = {sComponentName = "TMP_Text"},
  redDot_Handbook = {},
  redDot_Handbook_New = {},
  btn_Recommend = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Recommend"
  },
  txt_Recommend = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Recommend"
  },
  btn_Level = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Level"
  },
  txt_Level = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Level"
  },
  txt_Lv = {sComponentName = "TMP_Text", sLanguageId = "Soldier_Lv"},
  txt_LevelNum = {sComponentName = "TMP_Text"},
  rtItemReward = {
    sCtrlName = "Game.UI.TemplateEx.TemplateItemCtrl"
  },
  txt_NextReward = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_NextReward"
  },
  imgNextReward = {},
  imgItemEmpty = {},
  txt_Empty = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_NoNextReward"
  },
  redDot_Level = {},
  redDot_Level_New = {},
  btn_Tech = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Tech"
  },
  txt_Tech = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Tech"
  },
  txt_TechNum = {sComponentName = "TMP_Text"},
  redDot_TechNum = {},
  redDot_TechNum_New = {},
  btn_Notice = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Notice"
  },
  txt_Notice = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Notice"
  },
  redDot_Recommend = {},
  redDot_Recommend_New = {},
  btn_Go = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Go"
  },
  txt_Go = {sComponentName = "TMP_Text", sLanguageId = "Soldier_Go"},
  txtGoGrade = {sComponentName = "TMP_Text"},
  imgGoGrade = {sComponentName = "Image"},
  redDot_Go = {},
  redDot_Go_New = {},
  goBattleHint = {},
  TMPBattleLeave = {sComponentName = "TMP_Text"},
  grpDate = {},
  txtActivityDate = {sComponentName = "TMP_Text"},
  txtActivityTime = {sComponentName = "TMP_Text"},
  imgVersionUpdateMask = {},
  rtVersionUpdate = {},
  goLevelUpdate = {},
  txtLevelUpdate = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_LevelUpdate"
  },
  goChallengeUpdate = {},
  imgChallengeUpdate = {sComponentName = "Image"},
  txtChallengeUpdate = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_ChallengeUpdate"
  },
  rtNoticePopUp = {},
  PackMain = {},
  sv_Notice = {
    sComponentName = "LoopScrollView"
  },
  goEffectScroll = {sComponentName = "ScrollRect"},
  btnClose = {
    sComponentName = "UIButton",
    callback = "CloseNoticePopUp"
  },
  btnCloseBig = {
    sComponentName = "UIButton",
    callback = "CloseNoticePopUp"
  },
  txtNoticePreviewWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_NoticeWindowTitle"
  },
  rtTipsPopUp = {
    sCtrlName = "Game.UI.Soldier.SoldierContinueTipsCtrl"
  }
}
SoldierMainViewCtrl._mapEventConfig = {
  [EventId.ClosePanel] = "OnEvent_ClosePanel",
  StoryDialog_DialogEnd = "OnEvent_StoryDialog_DialogEnd"
}
SoldierMainViewCtrl._mapRedDotConfig = {
  [RedDotDefine.Soldier_TotalReward] = {
    sNodeName = "redDot_Level"
  },
  [RedDotDefine.Soldier_TechNum] = {
    sNodeName = "redDot_TechNum"
  }
}

function SoldierMainViewCtrl:FadeIn()
end

function SoldierMainViewCtrl:Awake()
  self._mapNode.redDot_Handbook:SetActive(false)
  self._mapNode.redDot_Handbook_New:SetActive(false)
  self._mapNode.btn_Notice.gameObject:SetActive(true)
  self._mapNode.grpDate.gameObject:SetActive(false)
  self._mapNode.redDot_Recommend:SetActive(false)
  self._mapNode.redDot_Recommend_New:SetActive(false)
  self._mapNode.redDot_Go:SetActive(false)
  self._mapNode.redDot_Go_New:SetActive(false)
  self._mapNode.btn_Recommend.gameObject:SetActive(false)
  self._mapNode.btn_Level.gameObject:SetActive(false)
  self._mapNode.btn_Tech.gameObject:SetActive(false)
  self._mapNode.btn_Go.gameObject:SetActive(false)
  self._mapNode.btn_Handbook.gameObject:SetActive(false)
  EventManager.Hit(EventId.SetTransition)
end

function SoldierMainViewCtrl:OnEnable()
  self:CloseNoticePopUp()
  self._mapNode.PackMain:SetActive(false)
  self._mapNode.imgVersionUpdateMask:SetActive(false)
  self.animRoot = self.gameObject:GetComponent("Animator")
  PlayerData.SoldierData:RequestSoldierSeasonInfo(function()
    if self._mapNode ~= nil and self._mapNode.btn_Recommend ~= nil then
      self._mapNode.btn_Recommend.gameObject:SetActive(true)
      self._mapNode.btn_Level.gameObject:SetActive(true)
      self._mapNode.btn_Tech.gameObject:SetActive(true)
      self._mapNode.btn_Go.gameObject:SetActive(true)
      self._mapNode.btn_Handbook.gameObject:SetActive(true)
      self:OnRefreshSoldierSeasonInfo()
    end
  end)
end

function SoldierMainViewCtrl:OnDisable()
  self:CloseNoticePopUp()
  if self.remainTimer ~= nil then
    TimerManager.Remove(self.remainTimer)
    self.remainTimer = nil
  end
end

function SoldierMainViewCtrl:OnRefreshSoldierSeasonInfo()
  self:RefreshTechnology()
  self:RefreshNoticeGroups()
  self._mapNode.btn_Notice.gameObject:SetActive(#self._tbNoticeGroups > 0)
  self.nCurChallengeId = PlayerData.SoldierData:GetHighestChallengeId()
  local mapChallengeData = ConfigTable.GetData("SoldierGradeChallenge", self.nCurChallengeId)
  if mapChallengeData ~= nil then
    NovaAPI.SetTMPText(self._mapNode.txtGoGrade, mapChallengeData.Name)
    self:SetPngSprite(self._mapNode.imgGoGrade, mapChallengeData.Icon)
  end
  local nTotalRewardLevel, nRewardExp, nNextLevelExp, mapNextLevelTotalReward = PlayerData.SoldierData:GetTotalRewardLevel()
  NovaAPI.SetTMPText(self._mapNode.txt_LevelNum, nTotalRewardLevel)
  if mapNextLevelTotalReward ~= nil then
    self._mapNode.rtItemReward.gameObject:SetActive(true)
    self._mapNode.imgItemEmpty.gameObject:SetActive(false)
    self._mapNode.rtItemReward:SetItem(mapNextLevelTotalReward.Tid, nil, mapNextLevelTotalReward.Qty)
  else
    self._mapNode.rtItemReward.gameObject:SetActive(false)
    self._mapNode.imgItemEmpty.gameObject:SetActive(true)
  end
  local curGradeChallengeId = PlayerData.SoldierData:GetCurGradeChallengeId()
  if curGradeChallengeId == 0 then
    self._mapNode.goBattleHint:SetActive(false)
  else
    self._mapNode.goBattleHint:SetActive(true)
    local nStage, nNodeIndex = PlayerData.SoldierData:GetCurChallengeState()
    local mapChallengeCfg = ConfigTable.GetData("SoldierGradeChallenge", curGradeChallengeId)
    local sDifficulty
    if mapChallengeCfg ~= nil then
      sDifficulty = mapChallengeCfg.Name
    end
    local sText = orderedFormat(ConfigTable.GetUIText("Soldier_MainView_OnGoingInfo"), sDifficulty, nStage, nNodeIndex)
    NovaAPI.SetTMPText(self._mapNode.TMPBattleLeave, sText)
  end
  local curGradeChallengeId = PlayerData.SoldierData:GetCurGradeChallengeId()
  if curGradeChallengeId == 0 then
    NovaAPI.SetTMPText(self._mapNode.txt_Go, ConfigTable.GetUIText("Soldier_Go"))
  else
    NovaAPI.SetTMPText(self._mapNode.txt_Go, ConfigTable.GetUIText("Soldier_Continue_Btn"))
  end
  local tbAnim = self:GetSoldierVersionOpenAnim()
  if 0 < #tbAnim then
    self._mapNode.imgVersionUpdateMask:SetActive(true)
    local nAnimLen = 0
    if self.animRoot ~= nil then
      nAnimLen = NovaAPI.GetAnimClipLength(self.animRoot, {
        "SoldierMainViewPanel_in"
      })
    end
    if 0 < nAnimLen then
      self:AddTimer(1, nAnimLen, "ShowSoldierVersionOpen", true, true, true)
    else
      self:ShowSoldierVersionOpen()
    end
  end
  if PlayerData.Guide:CheckGuideFinishById(501) then
    EventManager.Hit("Guide_PassiveCheck_Msg", "Guide_Solider_502")
  end
  if not PlayerData.Guide:CheckGuideFinishById(501) then
    EventManager.Hit("Guide_PassiveCheck_Msg", "Guide_Solider_501")
  end
end

function SoldierMainViewCtrl:RefreshDate()
  local actData = PlayerData.Activity:GetActivityDataByType(GameEnum.activityType.Soldier)
  if actData == nil then
    return
  end
  local actCfg = ConfigTable.GetData("Activity", actData.nActId)
  local nOpenTime = CS.ClientManager.Instance:ISO8601StrToTimeStamp(actCfg.StartTime)
  local nEndTime = CS.ClientManager.Instance:ISO8601StrToTimeStamp(actCfg.EndTime)
  local nOpenYear = tonumber(os.date("%Y", nOpenTime))
  local nOpenMonth = tonumber(os.date("%m", nOpenTime))
  local nOpenDay = tonumber(os.date("%d", nOpenTime))
  local nEndYear = tonumber(os.date("%Y", nEndTime))
  local nEndMonth = tonumber(os.date("%m", nEndTime))
  local nEndDay = tonumber(os.date("%d", nEndTime))
  local strOpenDay = string.format("%d", nOpenDay)
  local strEndDay = string.format("%d", nEndDay)
  local dateStr = string.format("%s/%s/%s ~ %s/%s/%s", nOpenYear, nOpenMonth, strOpenDay, nEndYear, nEndMonth, strEndDay)
  NovaAPI.SetTMPText(self._mapNode.txtActivityDate, dateStr)
end

function SoldierMainViewCtrl:RefreshTimeout()
  local actData = PlayerData.Activity:GetActivityDataByType(GameEnum.activityType.Soldier)
  if actData == nil then
    return
  end
  local endTime = actData:GetActEndTime()
  local curTime = ClientManager.Instance.serverTimeStamp
  local remainTime = endTime - curTime
  if remainTime < 0 then
    TimerManager.Remove(self.remainTimer)
    self.remainTimer = nil
    EventManager.Hit(EventId.OpenMessageBox, {
      nType = AllEnum.MessageBox.Alert,
      sContent = ConfigTable.GetUIText("Activity_Invalid_Tip_1"),
      callbackConfirm = function()
        EventManager.Hit(EventId.ClosePanel, PanelId.ActivityList)
      end
    })
    return
  end
  local sTimeStr = ""
  if remainTime <= 60 then
    local sec = math.floor(remainTime)
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Sec") or "", sec)
  elseif 60 < remainTime and remainTime <= 3600 then
    local min = math.floor(remainTime / 60)
    local sec = math.floor(remainTime - min * 60)
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Min") or "", min, sec)
  elseif 3600 < remainTime and remainTime <= 86400 then
    local hour = math.floor(remainTime / 3600)
    local min = math.floor((remainTime - hour * 3600) / 60)
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Hour") or "", hour, min)
  elseif 86400 < remainTime then
    local day = math.floor(remainTime / 86400)
    local hour = math.floor((remainTime - day * 86400) / 3600)
    sTimeStr = orderedFormat(ConfigTable.GetUIText("Activity_Remain_Time_Day") or "", day, hour)
  end
  NovaAPI.SetTMPText(self._mapNode.txtActivityTime, sTimeStr)
end

function SoldierMainViewCtrl:RefreshTechnology()
  local nTotal, nActive = PlayerData.SoldierData:GetTechActiveNodeCount()
  NovaAPI.SetTMPText(self._mapNode.txt_TechNum, string.format("%d/%d", nActive, nTotal))
end

function SoldierMainViewCtrl:GetSoldierVersionOpenAnim()
  local tbAnim = {}
  local nVersionOpen = 0
  local nCurSeasonId = PlayerData.SoldierData:GetCurSelectSeasonId()
  if 0 < nCurSeasonId then
    local mapCfg = ConfigTable.GetData("SoldierSeason", nCurSeasonId)
    if mapCfg ~= nil then
      nVersionOpen = mapCfg.VersionOpen
      if nVersionOpen == nil or nVersionOpen == 0 then
        return tbAnim, nVersionOpen
      end
      local localOpenTag = LocalData.GetPlayerLocalData("SoldierVersionOpen_" .. nVersionOpen)
      localOpenTag = tonumber(localOpenTag == nil and "0" or localOpenTag)
      if localOpenTag == 1 then
        return tbAnim, nVersionOpen
      end
      local mapVersionOpenCfg = ConfigTable.GetData("SoldierVersionOpen", nVersionOpen)
      if mapVersionOpenCfg ~= nil then
        local tbParam = decodeJson(mapVersionOpenCfg.SoldierVersionOpen)
        if tbParam["1"] ~= nil and tonumber(tbParam["1"]) ~= 0 then
          table.insert(tbAnim, {
            nType = VERSION_OPEN_TYPE.LevelExpand
          })
        end
        if tbParam["2"] ~= nil and tonumber(tbParam["2"]) ~= 0 then
          table.insert(tbAnim, {
            nType = VERSION_OPEN_TYPE.ChallengeExpand,
            nId = tonumber(tbParam["2"])
          })
        end
      end
    end
  end
  return tbAnim, nVersionOpen
end

function SoldierMainViewCtrl:ShowSoldierVersionOpen()
  local tbAnim, nVersionOpen = self:GetSoldierVersionOpenAnim()
  if 0 < #tbAnim then
    LocalData.SetPlayerLocalData("SoldierVersionOpen_" .. nVersionOpen, "1")
    local nTotalTime = #tbAnim * VERSION_OPEN_STEP_TIME
    EventManager.Hit(EventId.TemporaryBlockInput, nTotalTime)
    self._mapNode.goLevelUpdate:SetActive(false)
    self._mapNode.goChallengeUpdate:SetActive(false)
    self._mapNode.rtVersionUpdate.gameObject:SetActive(true)
    local nIndex = 1
    
    local function playNext()
      local tbCur = tbAnim[nIndex]
      if tbCur == nil then
        self._mapNode.rtVersionUpdate.gameObject:SetActive(false)
        self._mapNode.imgVersionUpdateMask:SetActive(false)
        return
      end
      if tbCur.nType == VERSION_OPEN_TYPE.LevelExpand then
        self._mapNode.goLevelUpdate:SetActive(true)
      elseif tbCur.nType == VERSION_OPEN_TYPE.ChallengeExpand then
        local mapChallengeCfg = ConfigTable.GetData("SoldierGradeChallenge", tbCur.nId)
        if mapChallengeCfg ~= nil then
          self:SetPngSprite(self._mapNode.imgChallengeUpdate, mapChallengeCfg.Icon .. "_L")
        end
        self._mapNode.goChallengeUpdate:SetActive(true)
      end
      self:AddTimer(1, VERSION_OPEN_STEP_TIME, function()
        if tbCur.nType == VERSION_OPEN_TYPE.LevelExpand then
          self._mapNode.goLevelUpdate:SetActive(false)
        elseif tbCur.nType == VERSION_OPEN_TYPE.ChallengeExpand then
          self._mapNode.goChallengeUpdate:SetActive(false)
        end
        nIndex = nIndex + 1
        playNext()
      end, true, true, false)
    end
    
    playNext()
  end
end

function SoldierMainViewCtrl:OnBtnClick_Handbook()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierHandbookSelectPanel)
end

function SoldierMainViewCtrl:OnBtnClick_Recommend()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierRecommendPanel)
end

function SoldierMainViewCtrl:OnBtnClick_Go()
  local curGradeChallengeId = PlayerData.SoldierData:GetCurGradeChallengeId()
  if curGradeChallengeId == 0 then
    EventManager.Hit(EventId.OpenPanel, PanelId.SoldierLevelSelectPanel)
  else
    self._mapNode.rtTipsPopUp:Show()
  end
end

function SoldierMainViewCtrl:OnBtnClick_Tech()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierTechPanel)
end

function SoldierMainViewCtrl:OnBtnClick_Notice()
  self:RefreshNoticeGroups()
  self._mapNode.rtNoticePopUp:SetActive(true)
  self:RefreshNoticeContent(self._tbNoticeGroups[1] and self._tbNoticeGroups[1].Id)
end

local function HasNoticeText(sText)
  return type(sText) == "string" and string.find(sText, "%S") ~= nil
end

local function SetNoticeText(trText, sText)
  local bVisible = HasNoticeText(sText)
  NovaAPI.SetTMPText(trText:GetComponent("TMP_Text"), bVisible and sText or "")
  trText.gameObject:SetActive(bVisible)
  return bVisible
end

function SoldierMainViewCtrl:ClearNoticeContent()
  for _, goMain in ipairs(self._tbNoticeMainInstances or {}) do
    if not goMain:IsNull() then
      goMain:SetActive(false)
      destroy(goMain)
    end
  end
  self._tbNoticeMainInstances = {}
  self._nNoticeGroupId = nil
end

function SoldierMainViewCtrl:CloseNoticePopUp()
  self:ClearNoticeContent()
  self._tbNoticeGroups = {}
  if self._mapNode and self._mapNode.rtNoticePopUp then
    self._mapNode.rtNoticePopUp:SetActive(false)
  end
end

function SoldierMainViewCtrl:OnDestroy()
  self:ClearNoticeContent()
end

function SoldierMainViewCtrl:GetNoticeVersion()
  return "1.1"
end

function SoldierMainViewCtrl:RefreshNoticeGroups()
  self._tbNoticeGroups = {}
  local tbGroups = ConfigTable.Get("SoldierNoticeGroup", true)
  local sVersion = tbGroups ~= nil and self:GetNoticeVersion() or nil
  if tbGroups ~= nil and HasNoticeText(sVersion) and ConfigTable.Get("SoldierNoticeMain", true) ~= nil and ConfigTable.Get("SoldierNotice", true) ~= nil then
    ForEachTableLine(tbGroups, function(mapGroup)
      if mapGroup.SoldierVersion == sVersion then
        table.insert(self._tbNoticeGroups, mapGroup)
      end
    end)
  end
  table.sort(self._tbNoticeGroups, function(a, b)
    return a.Id < b.Id
  end)
  local bHasGroup = #self._tbNoticeGroups > 0
  self._mapNode.sv_Notice.gameObject:SetActive(bHasGroup)
  self._mapNode.sv_Notice:Init(#self._tbNoticeGroups, self, self.OnNoticeGroupRefresh, self.OnNoticeGroupClick)
end

function SoldierMainViewCtrl:OnNoticeGroupRefresh(goGrid, nGridIndex)
  local mapGroup = self._tbNoticeGroups[nGridIndex + 1]
  if mapGroup == nil then
    return
  end
  local trSelected = goGrid.transform:Find("AnimRoot/imgSelect")
  local trNormal = goGrid.transform:Find("AnimRoot/imgUnSelect")
  SetNoticeText(trSelected:Find("txt_Select"), mapGroup.Title)
  SetNoticeText(trNormal:Find("txt_UnSelect"), mapGroup.Title)
  trSelected.gameObject:SetActive(mapGroup.Id == self._nNoticeGroupId)
  trNormal.gameObject:SetActive(mapGroup.Id ~= self._nNoticeGroupId)
end

function SoldierMainViewCtrl:OnNoticeGroupClick(goGrid, nGridIndex)
  local mapGroup = self._tbNoticeGroups[nGridIndex + 1]
  if mapGroup ~= nil and mapGroup.Id ~= self._nNoticeGroupId then
    self:RefreshNoticeContent(mapGroup.Id)
  end
end

function SoldierMainViewCtrl:RefreshNoticeImage(trImage, sIcon)
  local bVisible = HasNoticeText(sIcon)
  local img = trImage:GetComponent("Image")
  if bVisible then
    local sPath = string.find(sIcon, "Icon/", 1, true) == 1 and sIcon or "Icon/SoldierNotice/" .. sIcon
    bVisible = self:SetPngSprite(img, sPath) == true
  else
    NovaAPI.SetImageSpriteAsset(img, nil)
  end
  trImage.gameObject:SetActive(bVisible)
  return bVisible
end

function SoldierMainViewCtrl:CreateNoticeDetail(trMain, sTitle, sImage, sDesc)
  if not HasNoticeText(sTitle) and not HasNoticeText(sImage) and not HasNoticeText(sDesc) then
    return false
  end
  local trTemplate = self._mapNode.PackMain.transform
  local goDetail = instantiate(trTemplate:Find("rtDescTitle").gameObject, trMain)
  local trDetail = goDetail.transform
  local sTitleText = sTitle ~= nil and "<sprite name=zs_soldier_common_star>" .. sTitle or nil
  local bTitle = SetNoticeText(trDetail:Find("txtDescTitle"), sTitleText)
  local bDesc = SetNoticeText(trDetail:Find("txtDesc"), sDesc)
  local bImage = false
  if HasNoticeText(sImage) then
    local goImage = instantiate(trTemplate:Find("img_NoticePic").gameObject, trDetail)
    goImage.transform:SetSiblingIndex(1)
    bImage = self:RefreshNoticeImage(goImage.transform, sImage)
  end
  local bVisible = bTitle or bDesc or bImage
  goDetail:SetActive(bVisible)
  if bVisible then
    CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(trDetail:GetComponent("RectTransform"))
  end
  return bVisible
end

function SoldierMainViewCtrl:CreateNoticeMain(mapMain)
  local goMain = instantiate(self._mapNode.PackMain, self._mapNode.goEffectScroll.content)
  table.insert(self._tbNoticeMainInstances, goMain)
  local trMain = goMain.transform
  local trTitle = trMain:Find("imgTitleSkill")
  local bVisible = SetNoticeText(trTitle:Find("txt_buildTitle"), mapMain.Title)
  trTitle.gameObject:SetActive(bVisible)
  local bImage = self:RefreshNoticeImage(trMain:Find("img_NoticePic"), mapMain.image)
  bVisible = bVisible or bImage
  trMain:Find("rtDescTitle").gameObject:SetActive(false)
  local bDesc = self:CreateNoticeDetail(trMain, nil, nil, mapMain.Desc)
  bVisible = bVisible or bDesc
  for _, nNoticeId in ipairs(mapMain.NoticeIds or {}) do
    local mapNotice = ConfigTable.GetData("SoldierNotice", nNoticeId, true)
    if mapNotice ~= nil then
      local bDetail = self:CreateNoticeDetail(trMain, mapNotice.Subtitle1, mapNotice.image, mapNotice.Desc)
      bVisible = bVisible or bDetail
    end
  end
  goMain:SetActive(bVisible)
  if bVisible then
    CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(trMain:GetComponent("RectTransform"))
  end
end

function SoldierMainViewCtrl:RefreshNoticeContent(nGroupId)
  self:ClearNoticeContent()
  self._nNoticeGroupId = nGroupId
  if #self._tbNoticeGroups > 0 then
    self._mapNode.sv_Notice:ForceRefresh()
  end
  local mapGroup = nGroupId and ConfigTable.GetData("SoldierNoticeGroup", nGroupId, true)
  if mapGroup ~= nil then
    for _, nMainId in ipairs(mapGroup.NoticeMainIds or {}) do
      local mapMain = ConfigTable.GetData("SoldierNoticeMain", nMainId, true)
      if mapMain ~= nil then
        self:CreateNoticeMain(mapMain)
      end
    end
  end
  local scroll = self._mapNode.goEffectScroll
  CS.UnityEngine.Canvas.ForceUpdateCanvases()
  CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(scroll.content)
  scroll:StopMovement()
  scroll.verticalNormalizedPosition = 1
end

function SoldierMainViewCtrl:OnBtnClick_Level()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierLevelRewardPanel)
end

function SoldierMainViewCtrl:OnEvent_StoryDialog_DialogEnd()
  if not PlayerData.Guide:CheckGuideFinishById(502) then
    EventManager.Hit("Guide_PassiveCheck_Msg", "Guide_Solider_502")
  end
end

return SoldierMainViewCtrl

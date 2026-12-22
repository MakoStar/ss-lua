local ActivityStoryReviewClueCtrl = class("ActivityStoryReviewClueCtrl", BaseCtrl)
ActivityStoryReviewClueCtrl._mapNodeConfig = {
  goBlur = {
    sNodeName = "t_fullscreen_blur_black"
  },
  goClueBg = {sNodeName = "BgRoot"},
  goClueCommon = {
    sNodeName = "---Common---"
  },
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnClickClose"
  },
  btnBlur = {
    sNodeName = "snapshot",
    sComponentName = "Button",
    callback = "OnClickClose"
  },
  srClueList = {
    sComponentName = "LoopScrollView"
  },
  tmpClueTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Story_Clue_Title"
  },
  txtTips = {sComponentName = "TMP_Text"},
  goCluecontent = {},
  tmpClue = {sComponentName = "TMP_Text"},
  tmpClueDetails = {sComponentName = "TMP_Text"},
  imgClueIcon = {
    sNodeName = "ImageClueIcon",
    sComponentName = "Image"
  }
}

local function IsClueVisible(mapClue)
  return mapClue.visible == true or mapClue.visible == 1
end

function ActivityStoryReviewClueCtrl:RefreshPanelByEvidenceId(nEvidenceId, objStoryData)
  if type(nEvidenceId) ~= "number" or nEvidenceId <= 0 then
    return false
  end
  local mapClue = ConfigTable.GetData("ActivityStoryEvidence", nEvidenceId, true)
  if mapClue == nil or not IsClueVisible(mapClue) then
    return false
  end
  self:RefreshPanel(mapClue.ActivityId, objStoryData, nEvidenceId)
  return true
end

function ActivityStoryReviewClueCtrl:Show(onClose)
  if self._nActivityId == nil then
    return false
  end
  self:RefreshPanel(self._nActivityId, self.objStoryData, nil, onClose or self._onClose)
  return true
end

function ActivityStoryReviewClueCtrl:RefreshPanel(nActivityId, objStoryData, nEvidenceId, onClose)
  self._nActivityId = nActivityId
  self:CancelPendingShow()
  self._onClose = onClose
  self.objStoryData = objStoryData or PlayerData.StoryReview
  local mapChapter = self.objStoryData:GetChapterIdByActivityId(nActivityId)
  local mapChapterActivities = {
    [nActivityId] = true
  }
  if mapChapter and mapChapter.ChapterId then
    ForEachTableLine(ConfigTable.Get("ActivityStoryChapter"), function(mapActivity)
      if mapActivity.ChapterId == mapChapter.ChapterId then
        mapChapterActivities[mapActivity.Id] = true
      end
    end)
  end
  local tbClues = {}
  local bHasUnobtainedClue = false
  ForEachTableLine(DataTable.ActivityStoryEvidence, function(mapClue)
    if mapChapterActivities[mapClue.ActivityId] and IsClueVisible(mapClue) then
      if not self.objStoryData:IsEvidenceUnlock(mapClue.EvId) then
        bHasUnobtainedClue = true
      elseif mapClue.ActivityId == nActivityId then
        table.insert(tbClues, mapClue)
      end
    end
  end)
  table.sort(tbClues, function(mapLeft, mapRight)
    return mapLeft.Id < mapRight.Id
  end)
  self.tbClues = tbClues
  local bHasClues = 0 < #tbClues
  local nSelectedClueIndex = bHasClues and 1 or nil
  if nEvidenceId ~= nil then
    for nClueIndex, mapClue in ipairs(tbClues) do
      if mapClue.Id == nEvidenceId then
        nSelectedClueIndex = nClueIndex
        break
      end
    end
  end
  self.nSelectedClueIndex = nSelectedClueIndex
  local mapNode = self._mapNode
  mapNode.goClueBg:SetActive(false)
  mapNode.goClueCommon:SetActive(false)
  mapNode.goBlur:SetActive(false)
  self.gameObject:SetActive(true)
  mapNode.goBlur:SetActive(true)
  self._coShowClue = cs_coroutine.start(function()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    self._coShowClue = nil
    if self.gameObject == nil or self.gameObject:IsNull() or not self.gameObject.activeInHierarchy then
      return
    end
    mapNode.goClueBg:SetActive(true)
    mapNode.txtTips.gameObject:SetActive(true)
    if bHasUnobtainedClue then
      NovaAPI.SetTMPText(mapNode.txtTips, ConfigTable.GetUIText("Story_Clue_Unobtained_Tips"))
    else
      NovaAPI.SetTMPText(mapNode.txtTips, ConfigTable.GetUIText("Story_Clue_Obtained_Tips"))
    end
    mapNode.goClueCommon:SetActive(true)
    local srClueList = mapNode.srClueList
    srClueList.gameObject:SetActive(bHasClues)
    self:RefreshClueDetails(nSelectedClueIndex and tbClues[nSelectedClueIndex], true)
    if bHasClues then
      srClueList:Init(#tbClues, self, self.OnRefreshClueGrid, self.OnClickClueGrid)
      if 1 < nSelectedClueIndex then
        srClueList:SetScrollGridPos(nSelectedClueIndex - 1, 0, 1)
      end
    end
  end)
end

function ActivityStoryReviewClueCtrl:OnRefreshClueGrid(goGrid, nGridIndex)
  local nClueIndex = nGridIndex + 1
  local mapClue = self.tbClues[nClueIndex]
  if mapClue == nil then
    return
  end
  local trGrid = goGrid.transform
  local trDot = trGrid:Find("AnimRoot/RedDot")
  if trDot then
    RedDotManager.RegisterNode(RedDotDefine.AvgClue_Item, {
      mapClue.Id
    }, trDot.gameObject)
  end
  trGrid:Find("AnimRoot/ImageSel").gameObject:SetActive(nClueIndex == self.nSelectedClueIndex)
  self:SetClueIcon(trGrid:Find("AnimRoot/ImageIcon"):GetComponent("Image"), mapClue.Icon)
end

function ActivityStoryReviewClueCtrl:OnClickClueGrid(_, nGridIndex)
  local nClueIndex = nGridIndex + 1
  local mapClue = self.tbClues[nClueIndex]
  if mapClue == nil then
    return
  end
  RedDotManager.SetValid(RedDotDefine.AvgClue_Item, {
    mapClue.Id
  }, false)
  local bSelectionChanged = nClueIndex ~= self.nSelectedClueIndex
  self.nSelectedClueIndex = nClueIndex
  self:RefreshClueDetails(mapClue, bSelectionChanged)
  if bSelectionChanged then
    local audioManager = CS.WwiseAudioManager.Instance
    audioManager:PostEvent("mode_20105_story_inter_clue_write")
    audioManager:PostEvent("ui_common_select")
    self._mapNode.srClueList:ForceRefresh()
    local animator = self.gameObject:GetComponent("Animator")
    if animator ~= nil then
      animator:Play("Clue_switch", 0, 0)
    end
  end
end

function ActivityStoryReviewClueCtrl:RefreshClueDetails(mapClue, bResetScroll)
  local mapNode = self._mapNode
  mapNode.goCluecontent:SetActive(mapClue ~= nil)
  if mapClue == nil then
    return
  end
  local sDesc = mapClue.Desc
  local nUnlockStoryId = mapClue.UnlockStoryId
  if nUnlockStoryId and 0 < nUnlockStoryId and self.objStoryData:IsStoryReaded(nUnlockStoryId) then
    sDesc = mapClue.UnlockDesc
  end
  NovaAPI.SetTMPText(mapNode.tmpClue, mapClue.Name or "")
  NovaAPI.SetTMPText(mapNode.tmpClueDetails, sDesc or "")
  if bResetScroll then
    local trDesc = mapNode.goCluecontent.transform:Find("descList/sv_desc")
    local scroll = trDesc and trDesc:GetComponent("ScrollRect")
    if scroll then
      CS.UnityEngine.UI.LayoutRebuilder.ForceRebuildLayoutImmediate(scroll.content)
      scroll:StopMovement()
      scroll.verticalNormalizedPosition = 1
    end
  end
  self:SetClueIcon(mapNode.imgClueIcon, mapClue.Icon)
end

function ActivityStoryReviewClueCtrl:SetClueIcon(imgClueIcon, sIcon)
  local bHasIcon = sIcon ~= nil and sIcon ~= ""
  imgClueIcon.gameObject:SetActive(bHasIcon)
  if bHasIcon then
    if not string.find(sIcon, "/", 1, true) then
      sIcon = "Icon/AvgChoice/" .. sIcon
    end
    self:SetPngSprite(imgClueIcon, Avg_ProcRes_M_F(sIcon))
  end
end

function ActivityStoryReviewClueCtrl:OnClickClose()
  self:CancelPendingShow()
  for _, mapClue in ipairs(self.tbClues or {}) do
    RedDotManager.SetValid(RedDotDefine.AvgClue_Item, {
      mapClue.Id
    }, false)
  end
  self.tbClues = {}
  local onClose = self._onClose
  self._onClose = nil
  self.gameObject:SetActive(false)
  if onClose then
    onClose()
  end
end

function ActivityStoryReviewClueCtrl:CancelPendingShow()
  if self._coShowClue ~= nil then
    cs_coroutine.stop(self._coShowClue)
    self._coShowClue = nil
  end
end

function ActivityStoryReviewClueCtrl:OnPreExit()
  self:CancelPendingShow()
end

function ActivityStoryReviewClueCtrl:OnDestroy()
  self:CancelPendingShow()
end

return ActivityStoryReviewClueCtrl

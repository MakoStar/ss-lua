local BaseCtrl = require("GameCore.UI.BaseCtrl")
local AvgClueCtrl = class("AvgClueCtrl", BaseCtrl)
AvgClueCtrl._mapNodeConfig = {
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
  tmpClueTitle = {sComponentName = "TMP_Text", sLanguageId = "Story_Clue"},
  txtTips = {
    sComponentName = "TMP_Text",
    sLanguageId = "Story_Clue_Unobtained_Tips"
  },
  goCluecontent = {},
  tmpClue = {sComponentName = "TMP_Text"},
  tmpClueDetails = {sComponentName = "TMP_Text"},
  imgClueIcon = {
    sNodeName = "ImageClueIcon",
    sComponentName = "Image"
  }
}

function AvgClueCtrl:Show(onClose)
  self._onClose = onClose
  local objAvgData = PlayerData.Avg
  self:CancelPendingShow()
  local tbClues = {}
  local tbStrEvIds = {}
  local bHasUnobtainedClue = false
  ForEachTableLine(DataTable.StoryEvidence, function(mapClue)
    if mapClue.visible == true or mapClue.visible == 1 then
      if objAvgData:IsEvidenceUnlock(mapClue.EvId) or table.indexof(objAvgData.tbTempEvIds, mapClue.EvId) > 0 then
        table.insert(tbClues, mapClue)
        table.insert(tbStrEvIds, mapClue.EvId)
      else
        bHasUnobtainedClue = true
      end
    end
  end)
  if AVG_EDITOR_PLAYING == true then
    if self.tb_ActivityStoryEvidenceIdMap == nil then
      self.tb_ActivityStoryEvidenceIdMap = {}
      
      local function forEachLine_ActivityStoryEvidence(mapLineData)
        self.tb_ActivityStoryEvidenceIdMap[mapLineData.EvId] = mapLineData.Id
      end
      
      ForEachTableLine(DataTable.ActivityStoryEvidence, forEachLine_ActivityStoryEvidence)
    end
    for _, sId in ipairs(objAvgData.tbTempEvIds) do
      if table.indexof(tbStrEvIds, sId) <= 0 then
        local nId = self.tb_ActivityStoryEvidenceIdMap[sId]
        if type(nId) == "number" then
          local mapClue = ConfigTable.GetData("ActivityStoryEvidence", nId)
          if mapClue ~= nil then
            table.insert(tbClues, mapClue)
          end
        end
      end
    end
  end
  tbStrEvIds = nil
  table.sort(tbClues, function(mapLeft, mapRight)
    return mapLeft.Id < mapRight.Id
  end)
  self.tbClues = tbClues
  local bHasClues = 0 < #tbClues
  local nSelectedClueIndex = bHasClues and 1 or nil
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
    mapNode.txtTips.gameObject:SetActive(bHasUnobtainedClue)
    mapNode.goClueCommon:SetActive(true)
    local srClueList = mapNode.srClueList
    srClueList.gameObject:SetActive(bHasClues)
    self:RefreshClueDetails(nSelectedClueIndex and tbClues[nSelectedClueIndex])
    if bHasClues then
      srClueList:Init(#tbClues, self, self.OnRefreshClueGrid, self.OnClickClueGrid)
    end
  end)
end

function AvgClueCtrl:OnRefreshClueGrid(goGrid, nGridIndex)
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

function AvgClueCtrl:OnClickClueGrid(_, nGridIndex)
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
  self:RefreshClueDetails(mapClue)
  if bSelectionChanged then
    self._mapNode.srClueList:ForceRefresh()
    local animator = self.gameObject:GetComponent("Animator")
    if animator ~= nil then
      animator:Play("Clue_switch", 0, 0)
    end
  end
end

function AvgClueCtrl:RefreshClueDetails(mapClue)
  local mapNode = self._mapNode
  mapNode.goCluecontent:SetActive(mapClue ~= nil)
  if mapClue == nil then
    return
  end
  local sDesc = mapClue.Desc
  local nUnlockStoryId = mapClue.UnlockStoryId
  if nUnlockStoryId and 0 < nUnlockStoryId and PlayerData.Avg:IsStoryReaded(nUnlockStoryId) then
    sDesc = mapClue.UnlockDesc
  end
  NovaAPI.SetTMPText(mapNode.tmpClue, mapClue.Name or "")
  NovaAPI.SetTMPText(mapNode.tmpClueDetails, sDesc or "")
  self:SetClueIcon(mapNode.imgClueIcon, mapClue.Icon)
end

function AvgClueCtrl:SetClueIcon(imgClueIcon, sIcon)
  local bHasIcon = sIcon ~= nil and sIcon ~= ""
  imgClueIcon.gameObject:SetActive(bHasIcon)
  if bHasIcon then
    if not string.find(sIcon, "/", 1, true) then
      sIcon = "Icon/AvgChoice/" .. sIcon
    end
    self:SetPngSprite(imgClueIcon, Avg_ProcRes_M_F(sIcon))
  end
end

function AvgClueCtrl:OnClickClose()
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

function AvgClueCtrl:CancelPendingShow()
  if self._coShowClue ~= nil then
    cs_coroutine.stop(self._coShowClue)
    self._coShowClue = nil
  end
end

function AvgClueCtrl:OnPreExit()
  self:CancelPendingShow()
end

function AvgClueCtrl:OnDestroy()
  self:CancelPendingShow()
end

return AvgClueCtrl

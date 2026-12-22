local DormSceneChangeCtrl = class("DormSceneChangeCtrl", BaseCtrl)
DormSceneChangeCtrl._mapNodeConfig = {
  snapshot = {},
  snapshotBtn = {
    sNodeName = "snapshot",
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btnCloseQuest = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  txt_ThemeTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Dorm_SceneChange_Title"
  },
  svTog = {
    sComponentName = "LoopScrollView"
  },
  guideThemeLSV = {
    sComponentName = "LoopScrollView"
  },
  rtTheme = {sComponentName = "Animator"},
  Content = {
    sNodeName = "----AdaptedArea ----"
  }
}
DormSceneChangeCtrl._mapEventConfig = {
  DormSwitchSceneSuccess = "OnEvent_SceneSelectSuccess"
}
DormSceneChangeCtrl._mapRedDotConfig = {}

function DormSceneChangeCtrl:Awake()
  self.tbRoom = {}
  self.tbShowScene = {}
  self.nCurScene = 0
  self.nCurTog = 1
  
  local function ForEachDormRoom(mapData)
    local bUnlock = PlayerData.PlayerDormData:GetRoomUnlock(mapData.Id)
    if bUnlock then
      table.insert(self.tbRoom, mapData)
    end
  end
  
  ForEachTableLine(DataTable.DormRoom, ForEachDormRoom)
  
  local function sort(a, b)
    return a.Id < b.Id
  end
  
  table.sort(self.tbRoom, sort)
  self.mapTogCtrl = {}
  self.mapGridCtrl = {}
end

function DormSceneChangeCtrl:FadeIn()
end

function DormSceneChangeCtrl:FadeOut()
end

function DormSceneChangeCtrl:OnEnable()
  local param = self:GetPanelParam()
  local initRoom = 0
  if type(param) == "table" then
    initRoom = param[1]
  end
  if initRoom ~= nil and 0 < initRoom then
    for nIdx, value in ipairs(self.tbRoom) do
      if value.Id == initRoom then
        self.nCurTog = nIdx
        break
      end
    end
  end
  self._mapNode.rtTheme:Play("rtTheme_in")
  
  local function wait()
    self._mapNode.Content.gameObject:SetActive(false)
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    NovaAPI.UIEffectSnapShotCapture(self._mapNode.snapshot.gameObject)
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    self._mapNode.Content.gameObject:SetActive(true)
    self._mapNode.svTog:Init(#self.tbRoom, self, self.OnGridTogRefresh, self.OnGridTogClick)
    self._mapNode.rtTheme:Play("rtTheme_in")
    self:RefreshSceneList(true)
  end
  
  cs_coroutine.start(wait)
end

function DormSceneChangeCtrl:OnDisable()
end

function DormSceneChangeCtrl:OnDestroy()
end

function DormSceneChangeCtrl:OnRelease()
end

function DormSceneChangeCtrl:RefreshSceneList(bNeedAnim)
  local nCurRoomCfg = self.tbRoom[self.nCurTog]
  if nCurRoomCfg == nil then
    return
  end
  self.nCurScene = PlayerData.PlayerDormData:GetRoomScene(nCurRoomCfg.Id)
  if self.nCurScene == 0 then
    self.nCurScene = nCurRoomCfg.SceneRes
  end
  self.tbShowScene = {}
  
  local function forEachDormScene(mapData)
    local bUnLock = PlayerData.PlayerDormData:GetSceneUnlock(mapData.Id)
    bUnLock = bUnLock or nCurRoomCfg.SceneRes == mapData.Id
    if mapData.ApplyRoomType == nCurRoomCfg.RoomType then
      table.insert(self.tbShowScene, {
        nSceneId = mapData.Id,
        bLock = not bUnLock
      })
    end
  end
  
  ForEachTableLine(DataTable.DormRoomScene, forEachDormScene)
  
  local function sort(a, b)
    return a.nSceneId > b.nSceneId
  end
  
  table.sort(self.tbShowScene, sort)
  if bNeedAnim then
    self._mapNode.guideThemeLSV:SetAnim(0.06)
  end
  self._mapNode.guideThemeLSV:Init(#self.tbShowScene, self, self.OnGridSceneRefresh, nil, true)
end

function DormSceneChangeCtrl:OnGridTogRefresh(goGrid, gridIndex)
  gridIndex = gridIndex + 1
  if self.mapTogCtrl[goGrid] == nil then
    local objCtrl = self:BindCtrlByNode(goGrid, "Game.UI.TemplateEx.TemplateToggleCtrl")
    self.mapTogCtrl[goGrid] = objCtrl
  end
  local mapRoomCfg = self.tbRoom[gridIndex]
  local sRoomName = mapRoomCfg.DefaultName
  self.mapTogCtrl[goGrid]:SetText(sRoomName)
  self.mapTogCtrl[goGrid]:SetDefault(self.nCurTog == gridIndex)
  self.mapTogCtrl[goGrid].nIdx = gridIndex
end

function DormSceneChangeCtrl:OnGridTogClick(goGrid, gridIndex)
  gridIndex = gridIndex + 1
  if self.nCurTog == gridIndex then
    return
  end
  self.nCurTog = gridIndex
  self:RefreshSceneList(true)
  for _, mapTogCtrl in pairs(self.mapTogCtrl) do
    mapTogCtrl:SetDefault(mapTogCtrl.nIdx == gridIndex)
  end
end

function DormSceneChangeCtrl:OnGridSceneRefresh(goGrid, gridIndex)
  gridIndex = gridIndex + 1
  if self.mapGridCtrl[goGrid] == nil then
    local objCtrl = self:BindCtrlByNode(goGrid, "Game.UI.Dorm.DormSceneChange.DormSceneChangeGridCtrl")
    self.mapGridCtrl[goGrid] = objCtrl
  end
  local mapSceneInfo = self.tbShowScene[gridIndex]
  if mapSceneInfo ~= nil then
    local bCur = self.nCurScene == mapSceneInfo.nSceneId
    self.mapGridCtrl[goGrid]:Refresh(mapSceneInfo.nSceneId, bCur, mapSceneInfo.bLock, self.tbRoom[self.nCurTog].Id)
  end
end

function DormSceneChangeCtrl:OnBtnClick_Close()
  self._mapNode.rtTheme:Play("rtTheme_out")
  self:AddTimer(1, 0.25, function()
    EventManager.Hit(EventId.ClosePanel, PanelId.DormSceneChangePanel)
  end, true, true, true)
end

function DormSceneChangeCtrl:OnEvent_SceneSelectSuccess()
  self:RefreshSceneList(false)
end

return DormSceneChangeCtrl

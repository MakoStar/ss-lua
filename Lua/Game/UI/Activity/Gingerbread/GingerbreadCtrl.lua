local GingerbreadCtrl = class("GingerbreadCtrl", BaseCtrl)
local assetPath = "UI_Activity/_{0}/SpriteAtlas/"
local tbBgPosX = {
  [1] = 1402,
  [2] = 0,
  [3] = -1402
}
GingerbreadCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  BG = {
    sComponentName = "RectTransform"
  },
  btnPrev = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Prev"
  },
  btnNext = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Next"
  },
  TMPScore1 = {sComponentName = "TMP_Text"},
  TMPScore2 = {sComponentName = "TMP_Text"},
  txt_TitleName = {sComponentName = "TMP_Text"},
  CookieGridItem = {nCount = 9},
  btn_Item = {
    nCount = 9,
    sComponentName = "UIButton",
    callback = "OnBtnClick_Item"
  },
  btnRestock = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Restock"
  },
  HaveItem = {},
  TMPItemNum = {sComponentName = "TMP_Text"},
  ItemNone = {},
  TMPBtnRestock = {
    sComponentName = "TMP_Text",
    sLanguageId = "Gingerbread_BtnRestock"
  },
  btnIllustratedGuide = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_IllustratedGuide"
  },
  TMPBtnGuide = {
    sComponentName = "TMP_Text",
    sLanguageId = "Gingerbread_BtnGuide"
  },
  btnItemTask = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_OpenTask"
  },
  TMPBtnTask = {
    sComponentName = "TMP_Text",
    sLanguageId = "Gingerbread_BtnTask"
  },
  goRedDotTask = {}
}
GingerbreadCtrl._mapEventConfig = {
  Gingerbread_UseItemSuccess = "OnEvent_UseItemSuccess",
  Gingerbread_GetCookieSuccess = "OnEvent_GetCookieSuccess",
  GingerbreadUpdateScore = "OnEvent_UpdateScore"
}
GingerbreadCtrl._mapRedDotConfig = {}

function GingerbreadCtrl:Awake()
  local param = self:GetPanelParam()
  if type(param) == "table" then
    self.nActId = param[1]
  end
  self.tbTimer = {}
end

function GingerbreadCtrl:OnEnable()
  self.actData = PlayerData.Activity:GetActivityDataById(self.nActId)
  if not self.actData:CheckActivityOpen() then
    NovaAPI.InputDisable()
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Gingerbread_End"))
    
    local function wait()
      coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
      EventManager.Hit(EventId.ClosePanel, self._panel.nPanelId)
      NovaAPI.InputEnable()
    end
    
    cs_coroutine.start(wait)
    return
  end
  self.cfg = ConfigTable.GetData("GingerbreadControl", self.nActId)
  self:InitEffectRoot()
  self:InitData()
  self:UpdateState(true)
  self:UpdateSwitchBtnState()
  self:UpdateRestockState()
  self:UpdateScore()
  if self.actData:GetIsFirstIn() then
    local function cb()
      local DicConfig = ConfigTable.GetData("TopBar", string.format("GingerbreadPanel_%s", self.nActId))
      
      if DicConfig ~= nil then
        local dicId = DicConfig.EntryId
        if dicId ~= 0 then
          EventManager.Hit(EventId.OpenPanel, PanelId.DictionaryEntry, dicId, true)
        end
      end
      self.actData:SetIsFirstIn()
    end
    
    self:AddTimer(1, 0.9, cb, true, true, true)
    EventManager.Hit(EventId.TemporaryBlockInput, 1.1)
  end
  local bInActGroup, nActGroupId = PlayerData.Activity:IsActivityInActivityGroup(self.nActId)
  if bInActGroup then
    local mapActivityData = ConfigTable.GetData("Activity", self.nActId)
    local actGroupId = mapActivityData.MidGroupId
    local actGroupData = PlayerData.Activity:GetActivityGroupDataById(actGroupId)
    local taskActId = actGroupData:GetActivityDataByIndex(AllEnum.ActivityThemeFuncIndex.Task).ActivityId
    local taskActData = PlayerData.Activity:GetActivityDataById(taskActId)
    if taskActData ~= nil and taskActData:CheckActivityOpen() then
      RedDotManager.RegisterNode(RedDotDefine.Activity_Group_Task_Group, {
        nActGroupId,
        taskActId,
        mapActivityData.MiniGameRedDot
      }, self._mapNode.goRedDotTask)
    end
  end
end

function GingerbreadCtrl:OnDisable()
end

function GingerbreadCtrl:OnDestroy()
end

function GingerbreadCtrl:InitEffectRoot()
  self.tbConnectedEffectRoot = {}
  for i = 1, 9 do
    local cell = self._mapNode.CookieGridItem[i]
    local ConnectedEffect = {
      cornerLeftUp = cell.transform:Find("ImgCookieSelLine/ImageSel_cornerLeftUp").gameObject,
      cornerLeftDown = cell.transform:Find("ImgCookieSelLine/ImageSel_cornerLeftDown").gameObject,
      cornerRightUp = cell.transform:Find("ImgCookieSelLine/ImageSel_cornerRightUp").gameObject,
      cornerRightDown = cell.transform:Find("ImgCookieSelLine/ImageSel_cornerRightDown").gameObject,
      lineLeft = cell.transform:Find("ImgCookieSelLine/ImageSel_lineLeft").gameObject,
      lineRight = cell.transform:Find("ImgCookieSelLine/ImageSel_lineRight").gameObject,
      lineUp = cell.transform:Find("ImgCookieSelLine/ImageSel_lineUp").gameObject,
      lineDown = cell.transform:Find("ImgCookieSelLine/ImageSel_lineDown").gameObject,
      cornerLeftUp2 = cell.transform:Find("ImgCookieSelLine/ImageSel_cornerLeftUp2").gameObject,
      cornerLeftDown2 = cell.transform:Find("ImgCookieSelLine/ImageSel_cornerLeftDown2").gameObject,
      cornerRightUp2 = cell.transform:Find("ImgCookieSelLine/ImageSel_cornerRightUp2").gameObject,
      cornerRightDown2 = cell.transform:Find("ImgCookieSelLine/ImageSel_cornerRightDown2").gameObject,
      exLineLeft_up = cell.transform:Find("ImgCookieSelLine/ImageSel_exLineLeft_up").gameObject,
      exLineLeft_down = cell.transform:Find("ImgCookieSelLine/ImageSel_exLineLeft_down").gameObject,
      exLineRight_up = cell.transform:Find("ImgCookieSelLine/ImageSel_exLineRight_up").gameObject,
      exLineRight_down = cell.transform:Find("ImgCookieSelLine/ImageSel_exLineRight_down").gameObject,
      exLineUp_right = cell.transform:Find("ImgCookieSelLine/ImageSel_exLineUp_right").gameObject,
      exLineUp_left = cell.transform:Find("ImgCookieSelLine/ImageSel_exLineUp_left").gameObject,
      exLineDown_right = cell.transform:Find("ImgCookieSelLine/ImageSel_exLineDown_right").gameObject,
      exLineDown_left = cell.transform:Find("ImgCookieSelLine/ImageSel_exLineDown_left").gameObject
    }
    table.insert(self.tbConnectedEffectRoot, ConnectedEffect)
  end
end

function GingerbreadCtrl:InitData()
  self.tbCookieData = {}
  local tbCookieData = self.actData:GetGingerbreadData()
  if tbCookieData == nil then
    return
  end
  for k, v in ipairs(tbCookieData) do
    local data = {
      nState = v.nState,
      nCookieId = v.nCookieId,
      funcTimer = nil,
      funcUpdateTimer = nil
    }
    self.tbCookieData[k] = data
  end
end

function GingerbreadCtrl:UpdateState(bForce)
  for _, v in ipairs(self.tbTimer) do
    if v.timer ~= nil then
      v.timer:Cancel(false)
      v.callback()
    end
  end
  self.tbTimer = {}
  if bForce then
    self._mapNode.BG.anchoredPosition = Vector2(tbBgPosX[self._panel.nIndex], 0)
  else
    EventManager.Hit(EventId.TemporaryBlockInput, 0.5)
    self._mapNode.BG:DOLocalMoveX(tbBgPosX[self._panel.nIndex], 0.5)
  end
  for i = 1, 9 do
    local nIndex = (self._panel.nIndex - 1) * 9 + i
    local data = self.tbCookieData[nIndex]
    if data ~= nil then
      local cell = self._mapNode.CookieGridItem[i]
      self:UpdateCookieGridItem(cell, data)
      self:ResetConnectedDisplay(i)
    end
  end
  self:UpdateConnectedDisplay()
end

function GingerbreadCtrl:UpdateCookieGridItem(cell, data)
  local imgCookieAdd = cell.transform:Find("imgCookieAdd")
  imgCookieAdd.gameObject:SetActive(data.nState == AllEnum.GingerbreadState.Empty)
  local BakingCookiesIcon = cell.transform:Find("BakingCookiesIcon")
  local imgCookieIcon = cell.transform:Find("BakingCookiesIcon/AnimRoot/ImageIcon")
  if data.nState == AllEnum.GingerbreadState.Cooked then
    local cfg = ConfigTable.GetData("GingerbreadType", data.nCookieId)
    local sPath = orderedFormat(assetPath, self.nActId)
    self:SetPngSprite(imgCookieIcon:GetComponent("Image"), sPath .. cfg.Icon)
  end
  BakingCookiesIcon.gameObject:SetActive(data.nState == AllEnum.GingerbreadState.Cooked)
  local imgPlate = cell.transform:Find("imgPlate")
  imgPlate.gameObject:SetActive(data.nState == AllEnum.GingerbreadState.Cooking)
  local TMPNum = cell.transform:Find("TMPNum")
  local TMPNum2 = cell.transform:Find("TMPNum/TMPNum2")
  TMPNum.gameObject:SetActive(false)
  TMPNum2.gameObject:SetActive(false)
  local imgCookieDuang = cell.transform:Find("BakingCookiesIcon/AnimRoot/imgCookieDuang")
  imgCookieDuang.gameObject:SetActive(false)
end

function GingerbreadCtrl:UpdateSwitchBtnState()
  if self._panel.nIndex == 1 then
    self._mapNode.btnPrev.gameObject:SetActive(false)
  else
    self._mapNode.btnPrev.gameObject:SetActive(true)
  end
  if self._panel.nIndex == self.cfg.TrayCount then
    self._mapNode.btnNext.gameObject:SetActive(false)
  else
    self._mapNode.btnNext.gameObject:SetActive(true)
  end
  NovaAPI.SetTMPText(self._mapNode.txt_TitleName, orderedFormat(ConfigTable.GetUIText("Gingerbread_Title"), self._panel.nIndex, self.cfg.TrayCount))
end

function GingerbreadCtrl:UpdateRestockState()
  local nItemCount = self.actData:GetItemCount()
  self._mapNode.HaveItem.gameObject:SetActive(0 < nItemCount)
  self._mapNode.ItemNone.gameObject:SetActive(nItemCount <= 0)
  NovaAPI.SetTMPText(self._mapNode.TMPItemNum, "X" .. tostring(nItemCount))
end

function GingerbreadCtrl:UpdateScore()
  local nScore = self.actData:GetScore()
  NovaAPI.SetTMPText(self._mapNode.TMPScore1, nScore)
  local nTargetScore = self.actData:GetTargetScore()
  self._mapNode.TMPScore2.gameObject:SetActive(0 < nTargetScore)
  NovaAPI.SetTMPText(self._mapNode.TMPScore2, orderedFormat(ConfigTable.GetUIText("Gingerbread_Score"), nTargetScore))
end

function GingerbreadCtrl:GetConnectedCookieData(nDataIndex)
  local tbList = {}
  local tbVisited = {}
  local nCurIndex = (nDataIndex - 1) // 9 + 1
  local nIndexMax = nCurIndex * 9
  local nIndexMin = (nCurIndex - 1) * 9 + 1
  local rootCookieId = self.tbCookieData[nDataIndex].nCookieId
  
  local function dfs(nIndex)
    if nIndex < nIndexMin or nIndex > nIndexMax then
      return
    end
    if table.indexof(tbVisited, nIndex) > 0 then
      return
    end
    table.insert(tbVisited, nIndex)
    local data = self.tbCookieData[nIndex]
    if data ~= nil and data.nState == AllEnum.GingerbreadState.Cooked and data.nCookieId == rootCookieId then
      table.insert(tbList, nIndex)
      if nIndex % 3 ~= 0 then
        dfs(nIndex + 1)
      end
      if (nIndex - 1) % 3 ~= 0 then
        dfs(nIndex - 1)
      end
      dfs(nIndex + 3)
      dfs(nIndex - 3)
    end
  end
  
  dfs(nDataIndex)
  return tbList
end

function GingerbreadCtrl:UpdateConnectedDisplay()
  local tbConnected = {}
  for i = 1, 9 do
    local nIndex = (self._panel.nIndex - 1) * 9 + i
    if not (table.indexof(tbConnected, nIndex) > 0) then
      local data = self.tbCookieData[nIndex]
      if data ~= nil and data.nState == AllEnum.GingerbreadState.Cooked then
        local tbList = self:GetConnectedCookieData(nIndex)
        for _, v in ipairs(tbList) do
          table.insert(tbConnected, v)
          local tbConnectedState = {
            bUp = false,
            bDown = false,
            bLeft = false,
            bRight = false
          }
          if (v - 1) % 3 ~= 0 and table.indexof(tbList, v - 1) > 0 then
            tbConnectedState.bLeft = true
          end
          if v % 3 ~= 0 and table.indexof(tbList, v + 1) > 0 then
            tbConnectedState.bRight = true
          end
          if 0 < table.indexof(tbList, v - 3) then
            tbConnectedState.bUp = true
          end
          if 0 < table.indexof(tbList, v + 3) then
            tbConnectedState.bDown = true
          end
          tbConnectedState.bLeftUp = tbConnectedState.bLeft and tbConnectedState.bUp and 0 < table.indexof(tbList, v - 4)
          tbConnectedState.bLeftDown = tbConnectedState.bLeft and tbConnectedState.bDown and 0 < table.indexof(tbList, v + 2)
          tbConnectedState.bRightUp = tbConnectedState.bRight and tbConnectedState.bUp and 0 < table.indexof(tbList, v - 2)
          tbConnectedState.bRightDown = tbConnectedState.bRight and tbConnectedState.bDown and 0 < table.indexof(tbList, v + 4)
          self:RefreshCellConnectedDisplayState((v - 1) % 9 + 1, tbConnectedState)
        end
      end
    end
  end
end

function GingerbreadCtrl:RefreshCellConnectedDisplayState(nCellIndex, tbConnectedState)
  local effectRoot = self.tbConnectedEffectRoot[nCellIndex]
  effectRoot.cornerLeftUp:SetActive(not tbConnectedState.bLeft and not tbConnectedState.bUp)
  effectRoot.cornerLeftDown:SetActive(not tbConnectedState.bLeft and not tbConnectedState.bDown)
  effectRoot.cornerRightUp:SetActive(not tbConnectedState.bRight and not tbConnectedState.bUp)
  effectRoot.cornerRightDown:SetActive(not tbConnectedState.bRight and not tbConnectedState.bDown)
  effectRoot.lineLeft:SetActive(not tbConnectedState.bLeft)
  effectRoot.lineRight:SetActive(not tbConnectedState.bRight)
  effectRoot.lineUp:SetActive(not tbConnectedState.bUp)
  effectRoot.lineDown:SetActive(not tbConnectedState.bDown)
  effectRoot.cornerLeftUp2:SetActive(tbConnectedState.bLeft and tbConnectedState.bUp and not tbConnectedState.bLeftUp)
  effectRoot.cornerLeftDown2:SetActive(tbConnectedState.bLeft and tbConnectedState.bDown and not tbConnectedState.bLeftDown)
  effectRoot.cornerRightUp2:SetActive(tbConnectedState.bRight and tbConnectedState.bUp and not tbConnectedState.bRightUp)
  effectRoot.cornerRightDown2:SetActive(tbConnectedState.bRight and tbConnectedState.bDown and not tbConnectedState.bRightDown)
  effectRoot.exLineLeft_up:SetActive(tbConnectedState.bLeft and not tbConnectedState.bUp)
  effectRoot.exLineLeft_down:SetActive(tbConnectedState.bLeft and not tbConnectedState.bDown)
  effectRoot.exLineRight_up:SetActive(tbConnectedState.bRight and not tbConnectedState.bUp)
  effectRoot.exLineRight_down:SetActive(tbConnectedState.bRight and not tbConnectedState.bDown)
  effectRoot.exLineUp_right:SetActive(tbConnectedState.bUp and not tbConnectedState.bRight)
  effectRoot.exLineUp_left:SetActive(tbConnectedState.bUp and not tbConnectedState.bLeft)
  effectRoot.exLineDown_right:SetActive(tbConnectedState.bDown and not tbConnectedState.bRight)
  effectRoot.exLineDown_left:SetActive(tbConnectedState.bDown and not tbConnectedState.bLeft)
end

function GingerbreadCtrl:ResetConnectedDisplay(nCellIndex)
  local effectRoot = self.tbConnectedEffectRoot[nCellIndex]
  effectRoot.cornerLeftUp:SetActive(false)
  effectRoot.cornerLeftDown:SetActive(false)
  effectRoot.cornerRightUp:SetActive(false)
  effectRoot.cornerRightDown:SetActive(false)
  effectRoot.lineLeft:SetActive(false)
  effectRoot.lineRight:SetActive(false)
  effectRoot.lineUp:SetActive(false)
  effectRoot.lineDown:SetActive(false)
  effectRoot.cornerLeftUp2:SetActive(false)
  effectRoot.cornerLeftDown2:SetActive(false)
  effectRoot.cornerRightUp2:SetActive(false)
  effectRoot.cornerRightDown2:SetActive(false)
  effectRoot.exLineLeft_up:SetActive(false)
  effectRoot.exLineLeft_down:SetActive(false)
  effectRoot.exLineRight_up:SetActive(false)
  effectRoot.exLineRight_down:SetActive(false)
  effectRoot.exLineUp_right:SetActive(false)
  effectRoot.exLineUp_left:SetActive(false)
  effectRoot.exLineDown_right:SetActive(false)
  effectRoot.exLineDown_left:SetActive(false)
end

function GingerbreadCtrl:OnBtnClick_Prev()
  local nPrevIndex = math.max(1, self._panel.nIndex - 1)
  if nPrevIndex == self._panel.nIndex then
    return
  end
  self._panel.nIndex = nPrevIndex
  self:UpdateState()
  self:UpdateSwitchBtnState()
end

function GingerbreadCtrl:OnBtnClick_Next()
  local nNextIndex = math.min(self.cfg.TrayCount, self._panel.nIndex + 1)
  if nNextIndex == self._panel.nIndex then
    return
  end
  self._panel.nIndex = nNextIndex
  self:UpdateState()
  self:UpdateSwitchBtnState()
end

function GingerbreadCtrl:OnBtnClick_Restock()
  EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Gingerbread_Tips"))
end

function GingerbreadCtrl:OnBtnClick_IllustratedGuide()
  EventManager.Hit(EventId.OpenPanel, PanelId.GingerbreadHandbookPanel_400021, self.nActId)
end

function GingerbreadCtrl:OnBtnClick_OpenTask()
  if PlayerData.Activity:IsActivityInActivityGroup(self.nActId) then
    local mapActivityData = ConfigTable.GetData("Activity", self.nActId)
    local actGroupId = mapActivityData.MidGroupId
    local actGroupData = PlayerData.Activity:GetActivityGroupDataById(actGroupId)
    local taskActId = actGroupData:GetActivityDataByIndex(AllEnum.ActivityThemeFuncIndex.Task).ActivityId
    local taskActData = PlayerData.Activity:GetActivityDataById(taskActId)
    if taskActData ~= nil and taskActData:CheckActivityOpen() then
      EventManager.Hit(EventId.OpenPanel, PanelId.Task_11100, taskActId, GameEnum.ActivityTaskTabType.Tab4)
      return
    end
    RedDotManager.UnRegisterNode(RedDotDefine.Activity_Group_Task_Group, {
      actGroupId,
      taskActId,
      mapActivityData.MiniGameRedDot
    }, self._mapNode.goRedDotTask)
    self._mapNode.goRedDotTask:SetActive(false)
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Activity_End_Notice"))
  end
end

function GingerbreadCtrl:OnBtnClick_Item(btn, index)
  local nIndex = (self._panel.nIndex - 1) * 9 + index
  local data = self.tbCookieData[nIndex]
  if data ~= nil then
    if data.nState == AllEnum.GingerbreadState.Empty then
      self.actData:RequestUseItem(nIndex)
    elseif data.nState == AllEnum.GingerbreadState.Cooked then
      local tbList = self:GetConnectedCookieData(nIndex)
      self.actData:RequestGetCookie(nIndex, tbList)
      self:UpdateConnectedDisplay()
    end
  end
end

function GingerbreadCtrl:OnEvent_UseItemSuccess(nDataIndex, nCookieId)
  self:UpdateRestockState()
  local data = self.tbCookieData[nDataIndex]
  if data ~= nil then
    data.nState = AllEnum.GingerbreadState.Cooking
    data.nCookieId = nCookieId
    if (nDataIndex - 1) // 9 + 1 == self._panel.nIndex then
      local nBakeTime = self.cfg.BakeTime
      data.funcTimer = self:AddTimer(1, nBakeTime, function()
        data.nState = AllEnum.GingerbreadState.Cooked
        if data.funcUpdateTimer ~= nil then
          data.funcUpdateTimer:Cancel(false)
          data.funcUpdateTimer = nil
        end
        if (nDataIndex - 1) // 9 + 1 == self._panel.nIndex then
          local nCellIndex = (nDataIndex - 1) % 9 + 1
          local cell = self._mapNode.CookieGridItem[nCellIndex]
          self:UpdateCookieGridItem(cell, data)
          self:ResetConnectedDisplay(nCellIndex)
          self:UpdateConnectedDisplay()
        end
      end, true, true, true)
      local nProgress = 0
      data.funcUpdateTimer = self:AddTimer(0, 0.02, function()
        nProgress = nProgress + 0.02
        if nProgress >= nBakeTime then
          nProgress = nBakeTime
        end
        if (nDataIndex - 1) // 9 + 1 == self._panel.nIndex then
          local nCellIndex = (nDataIndex - 1) % 9 + 1
          local cell = self._mapNode.CookieGridItem[nCellIndex]
          local imgPlate = cell.transform:Find("imgPlate")
          if imgPlate.gameObject.activeSelf == false then
            imgPlate.gameObject:SetActive(true)
          end
          local imgProgress = cell.transform:Find("imgPlate/imgProgress"):GetComponent("Image")
          imgProgress.fillAmount = nProgress / nBakeTime
        end
      end, true, true, true)
    end
  end
end

function GingerbreadCtrl:OnEvent_GetCookieSuccess(nSigleScore, sFac, tbList)
  for i, v in ipairs(tbList) do
    local data = self.tbCookieData[v]
    if data ~= nil then
      if data.funcTimer ~= nil then
        data.funcTimer:Cancel(false)
        data.funcTimer = nil
      end
      if data.funcUpdateTimer ~= nil then
        data.funcUpdateTimer:Cancel(false)
        data.funcUpdateTimer = nil
      end
      if (v - 1) // 9 + 1 == self._panel.nIndex then
        local nCellIndex = (v - 1) % 9 + 1
        local cell = self._mapNode.CookieGridItem[nCellIndex]
        local imgPlate = cell.transform:Find("imgPlate")
        imgPlate.gameObject:SetActive(false)
        local BakingCookiesIcon = cell.transform:Find("BakingCookiesIcon")
        BakingCookiesIcon.gameObject:SetActive(false)
        local TMPNum = cell.transform:Find("TMPNum")
        local TMPNum2 = cell.transform:Find("TMPNum/TMPNum2")
        NovaAPI.SetTMPText(TMPNum:GetComponent("TMP_Text"), nSigleScore)
        NovaAPI.SetTMPText(TMPNum2:GetComponent("TMP_Text"), "X" .. sFac)
        TMPNum.gameObject:SetActive(true)
        TMPNum2.gameObject:SetActive(true)
        data.nState = AllEnum.GingerbreadState.AnimPlaying
        local timer = self:AddTimer(1, 0.5, function(_, finishedTimer)
          for nIndex = #self.tbTimer, 1, -1 do
            if self.tbTimer[nIndex].timer == finishedTimer then
              table.remove(self.tbTimer, nIndex)
              break
            end
          end
          data.nState = AllEnum.GingerbreadState.Empty
          data.nCookieId = 0
          self:UpdateCookieGridItem(cell, data)
          self:ResetConnectedDisplay(nCellIndex)
          self:UpdateConnectedDisplay()
        end, true, true, true)
        table.insert(self.tbTimer, {
          timer = timer,
          callback = function()
            data.nState = AllEnum.GingerbreadState.Empty
            data.nCookieId = 0
          end
        })
      else
        data.nState = AllEnum.GingerbreadState.Empty
        data.nCookieId = 0
      end
    end
  end
end

function GingerbreadCtrl:OnEvent_UpdateScore(nScore)
  self:UpdateScore()
end

return GingerbreadCtrl

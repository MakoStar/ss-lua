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
  goScore_Anim = {sNodeName = "goScore", sComponentName = "Animator"},
  Score_Anim = {sNodeName = "TMPScore1", sComponentName = "Animator"},
  TMPScore1 = {sComponentName = "TMP_Text"},
  TMPScore2 = {sComponentName = "TMP_Text"},
  board_Anim = {sNodeName = "goCurBoard", sComponentName = "Animator"},
  txt_TitleName = {sComponentName = "TMP_Text"},
  imgboardTitle = {sComponentName = "Image"},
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
  TMPComplete = {
    sComponentName = "TMP_Text",
    sLanguageId = "Gingerbread_Complete"
  },
  ItemNum_Anim = {sNodeName = "TMPItemNum", sComponentName = "Animator"},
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
  NovaAPI.SetTMPText(self._mapNode.txt_TitleName, orderedFormat(ConfigTable.GetUIText("Gingerbread_Title"), self._panel.nIndex, self.cfg.TrayCount))
  self:SetPngSprite(self._mapNode.imgboardTitle, orderedFormat(assetPath, self.nActId) .. "db_bakingcookies_main_title_" .. self._panel.nIndex)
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
  end
  EventManager.Hit(EventId.TemporaryBlockInput, 1.1)
  RedDotManager.RegisterNode(RedDotDefine.Activity_Gingerbread, {
    self.nActId
  }, self._mapNode.goRedDotTask)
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
    self._mapNode.BG:DOLocalMoveX(tbBgPosX[self._panel.nIndex], 0.4):SetEase(CS.DG.Tweening.Ease.InOutSine)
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

function GingerbreadCtrl:UpdateCookieGridItem(cell, data, bPlayAnim)
  bPlayAnim = bPlayAnim or false
  local imgCookieAdd = cell.transform:Find("imgCookieAdd")
  imgCookieAdd.gameObject:SetActive(data.nState == AllEnum.GingerbreadState.Empty)
  if bPlayAnim then
    imgCookieAdd.gameObject:GetComponent("Animator"):Play("imgCookieAdd_in", 0, 0)
  end
  local BakingCookiesIcon = cell.transform:Find("BakingCookiesIcon")
  local imgCookieIcon = cell.transform:Find("BakingCookiesIcon/AnimRoot/ImageIcon")
  if data.nState == AllEnum.GingerbreadState.Cooked then
    local cfg = ConfigTable.GetData("GingerbreadType", data.nCookieId)
    local sPath = orderedFormat(assetPath, self.nActId)
    self:SetPngSprite(imgCookieIcon:GetComponent("Image"), sPath .. cfg.Icon)
  end
  BakingCookiesIcon.gameObject:SetActive(data.nState == AllEnum.GingerbreadState.Cooked)
  if data.nState == AllEnum.GingerbreadState.Cooked and bPlayAnim then
    BakingCookiesIcon:Find("AnimRoot"):GetComponent("Animator"):Play("BakingCookiesIcon_in", 0, 0)
  end
  local imgPlate = cell.transform:Find("imgPlate")
  imgPlate.gameObject:SetActive(data.nState == AllEnum.GingerbreadState.Cooking)
  local TMPNumRoot = cell.transform:Find("TMPNumRoot")
  TMPNumRoot.gameObject:SetActive(false)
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
end

function GingerbreadCtrl:UpdateRestockState()
  local nItemCount = self.actData:GetItemCount()
  self._mapNode.HaveItem.gameObject:SetActive(0 < nItemCount)
  self._mapNode.ItemNone.gameObject:SetActive(nItemCount <= 0)
  self._mapNode.TMPComplete.gameObject:SetActive(0 < nItemCount)
  NovaAPI.SetTMPText(self._mapNode.TMPItemNum, "X" .. tostring(nItemCount))
end

function GingerbreadCtrl:UpdateScore()
  self._mapNode.Score_Anim:Play("TMPScore1_in", 0, 0)
  local nScore = self.actData:GetScore()
  NovaAPI.SetTMPText(self._mapNode.TMPScore1, nScore)
  local nTargetScore = self.actData:GetTargetScore()
  if 0 < nTargetScore then
    NovaAPI.SetTMPText(self._mapNode.TMPScore2, orderedFormat(ConfigTable.GetUIText("Gingerbread_Score"), nTargetScore))
  else
    NovaAPI.SetTMPText(self._mapNode.TMPScore2, ConfigTable.GetUIText("Gingerbread_Finished"))
  end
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
        if 1 < #tbList then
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
  EventManager.Hit(EventId.BlockInput, true)
  self._mapNode.board_Anim:Play("goCurBoard_out")
  self._mapNode.goScore_Anim:Play("goScore_switchL", 0, 0)
  self._mapNode.btnPrev.gameObject:SetActive(false)
  self._mapNode.btnNext.gameObject:SetActive(false)
  self:AddTimer(1, 0.33, function()
    self:UpdateState()
    NovaAPI.SetTMPText(self._mapNode.txt_TitleName, orderedFormat(ConfigTable.GetUIText("Gingerbread_Title"), self._panel.nIndex, self.cfg.TrayCount))
    self:SetPngSprite(self._mapNode.imgboardTitle, orderedFormat(assetPath, self.nActId) .. "db_bakingcookies_main_title_" .. self._panel.nIndex)
  end, true, true, true)
  self:AddTimer(1, 0.8, function()
    self:UpdateSwitchBtnState()
    EventManager.Hit(EventId.BlockInput, false)
  end, true, true, true)
end

function GingerbreadCtrl:OnBtnClick_Next()
  local nNextIndex = math.min(self.cfg.TrayCount, self._panel.nIndex + 1)
  if nNextIndex == self._panel.nIndex then
    return
  end
  self._panel.nIndex = nNextIndex
  EventManager.Hit(EventId.BlockInput, true)
  self._mapNode.board_Anim:Play("goCurBoard_out")
  self._mapNode.goScore_Anim:Play("goScore_switchR", 0, 0)
  self._mapNode.btnPrev.gameObject:SetActive(false)
  self._mapNode.btnNext.gameObject:SetActive(false)
  self:AddTimer(1, 0.33, function()
    self:UpdateState()
    NovaAPI.SetTMPText(self._mapNode.txt_TitleName, orderedFormat(ConfigTable.GetUIText("Gingerbread_Title"), self._panel.nIndex, self.cfg.TrayCount))
    self:SetPngSprite(self._mapNode.imgboardTitle, orderedFormat(assetPath, self.nActId) .. "db_bakingcookies_main_title_" .. self._panel.nIndex)
  end, true, true, true)
  self:AddTimer(1, 0.8, function()
    self:UpdateSwitchBtnState()
    EventManager.Hit(EventId.BlockInput, false)
  end, true, true, true)
end

function GingerbreadCtrl:ShowRestockTips()
  local groupData = PlayerData.Activity:GetActivityGroupDataByActivityId(self.nActId)
  local sTipsKey = "Gingerbread_Tips"
  if groupData and groupData:GetActGroupRemainTime() <= 0 then
    sTipsKey = "Gingerbread_End"
  end
  EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText(sTipsKey))
end

function GingerbreadCtrl:OnBtnClick_Restock()
  self:ShowRestockTips()
end

function GingerbreadCtrl:OnBtnClick_IllustratedGuide()
  EventManager.Hit(EventId.OpenPanel, PanelId.GingerbreadHandbookPanel_400021, self.nActId)
end

function GingerbreadCtrl:OnBtnClick_OpenTask()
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
  EventManager.Hit(EventId.OpenPanel, PanelId.GingerbreadQuestPanel_400021, self.nActId)
end

function GingerbreadCtrl:OnBtnClick_Item(btn, index)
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
  local nIndex = (self._panel.nIndex - 1) * 9 + index
  local data = self.tbCookieData[nIndex]
  if data ~= nil then
    if data.nState == AllEnum.GingerbreadState.Empty then
      if self.actData:GetItemCount() <= 0 then
        self:ShowRestockTips()
        return
      end
      self.actData:RequestUseItem(nIndex)
      self._mapNode.ItemNum_Anim:Play("TMPItemNum_in", 0, 0)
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
          self:UpdateCookieGridItem(cell, data, true)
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
        self:ResetConnectedDisplay(nCellIndex)
        local imgPlate = cell.transform:Find("imgPlate")
        imgPlate.gameObject:SetActive(false)
        local BakingCookiesIcon = cell.transform:Find("BakingCookiesIcon")
        BakingCookiesIcon.gameObject:SetActive(false)
        local TMPNumRoot = cell.transform:Find("TMPNumRoot")
        local TMPNum = cell.transform:Find("TMPNumRoot/TMPNumRoot1/TMPNum")
        local TMPNum2 = cell.transform:Find("TMPNumRoot/TMPNumRoot1/TMPNum2")
        NovaAPI.SetTMPText(TMPNum:GetComponent("TMP_Text"), nSigleScore)
        NovaAPI.SetTMPText(TMPNum2:GetComponent("TMP_Text"), "X" .. sFac)
        TMPNumRoot.gameObject:SetActive(true)
        TMPNum2.gameObject:SetActive(1 < #tbList)
        data.nState = AllEnum.GingerbreadState.AnimPlaying
        local timer = self:AddTimer(1, 1, function(_, finishedTimer)
          for nIndex = #self.tbTimer, 1, -1 do
            if self.tbTimer[nIndex].timer == finishedTimer then
              table.remove(self.tbTimer, nIndex)
              break
            end
          end
          data.nState = AllEnum.GingerbreadState.Empty
          data.nCookieId = 0
          self:UpdateCookieGridItem(cell, data, true)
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
  local WwiseAudioMgr = CS.WwiseAudioManager.Instance
  if #tbList == 1 then
    WwiseAudioMgr:PostEvent("mode_bakeCookie_point_1")
  elseif 1 < #tbList then
    WwiseAudioMgr:PostEvent("mode_bakeCookie_point_3more")
  end
end

function GingerbreadCtrl:OnEvent_UpdateScore(nScore)
  self:UpdateScore()
end

return GingerbreadCtrl

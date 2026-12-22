local FriendHeadCtrl = class("FriendHeadCtrl", BaseCtrl)
local TabType = {Head = 1, Frame = 2}
FriendHeadCtrl._mapNodeConfig = {
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Friend_SelectHead"
  },
  imgReviewHead = {sComponentName = "Image"},
  imgReviewFrame = {sComponentName = "Image"},
  btnLeft = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Head"
  },
  btnRight = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Frame"
  },
  imgOff = {nCount = 2},
  imgOn = {nCount = 2},
  txtLeft = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Friend_Head_SelectHead"
  },
  txtRight = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Friend_Head_SelectFrame"
  },
  srHeadList = {
    sComponentName = "LoopScrollView"
  },
  txtReview = {
    sComponentName = "TMP_Text",
    sLanguageId = "Friend_HeadReview"
  },
  btnDetail = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Detail"
  },
  txtSource = {
    sComponentName = "TMP_Text",
    sLanguageId = "ItemTips_GetWay"
  },
  imgSourceTip = {},
  txtSourceCn = {
    sComponentName = "TMP_Text",
    sLanguageId = "ItemTips_GetWay"
  },
  txtSourceTip = {sComponentName = "TMP_Text"},
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Cancel"
  },
  btnCancel = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Cancel"
  },
  btnConfirm1 = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Confirm"
  },
  txtBtnConfirm = {
    sComponentName = "TMP_Text",
    sLanguageId = "Friend_Btn_Confirm"
  },
  txtBtnCancel = {
    sComponentName = "TMP_Text",
    sLanguageId = "Friend_Btn_Cancel"
  },
  redDotHead = {},
  redDotFrame = {}
}
FriendHeadCtrl._mapEventConfig = {}
FriendHeadCtrl._mapRedDotConfig = {
  [RedDotDefine.Friend_Info_Head] = {sNodeName = "redDotHead"},
  [RedDotDefine.Friend_Info_Frame] = {
    sNodeName = "redDotFrame"
  }
}

function FriendHeadCtrl:Open()
  self:Refresh()
  self:PlayInAni()
end

function FriendHeadCtrl:Refresh()
  self.nCurHead = PlayerData.Base:GetPlayerHeadId()
  self.nCurFrame = PlayerData.Base:GetPlayerHeadFrameId() or 0
  self.tbHead = PlayerData.HeadData:GetPlayerHeadList()
  self.tbFrame = PlayerData.HeadData:GetAvatarFrameList(self.nCurFrame)
  self.nSelectHead = self.nCurHead
  self.nSelectFrame = self.nCurFrame
  self:RefreshReviewHead()
  self:RefreshReviewFrame()
  self:SwitchTab(TabType.Head)
end

function FriendHeadCtrl:SwitchTab(nTab)
  self.nTab = nTab
  for i = 1, 2 do
    self._mapNode.imgOn[i]:SetActive(i == nTab)
    self._mapNode.imgOff[i]:SetActive(i ~= nTab)
  end
  self.bTipsOpen = false
  self._mapNode.imgSourceTip:SetActive(self.bTipsOpen)
  self:RefreshSource()
  self._mapNode.srHeadList:Init(#self:GetCurList(), self, self.OnGridRefresh, self.OnGridBtnClick)
end

function FriendHeadCtrl:GetCurList()
  return self.nTab == TabType.Frame and self.tbFrame or self.tbHead
end

function FriendHeadCtrl:GetCurSelectId()
  return self.nTab == TabType.Frame and self.nSelectFrame or self.nSelectHead
end

function FriendHeadCtrl:GetCurEquipId()
  return self.nTab == TabType.Frame and self.nCurFrame or self.nCurHead
end

function FriendHeadCtrl:GetIndexById(tbList, nId)
  for i, v in ipairs(tbList) do
    if v.nId == nId then
      return i
    end
  end
  return nil
end

function FriendHeadCtrl:GetDataById(tbList, nId)
  local nIndex = self:GetIndexById(tbList, nId)
  return nIndex ~= nil and tbList[nIndex] or nil
end

function FriendHeadCtrl:RefreshReviewHead()
  local mapData = self:GetDataById(self.tbHead, self.nSelectHead)
  if mapData ~= nil then
    self:SetPngSprite(self._mapNode.imgReviewHead, mapData.mapCfg.Icon)
  end
end

function FriendHeadCtrl:RefreshReviewFrame()
  local mapData = self:GetDataById(self.tbFrame, self.nSelectFrame)
  if mapData ~= nil then
    self:SetPngSprite(self._mapNode.imgReviewFrame, mapData.mapCfg.Icon)
  end
end

function FriendHeadCtrl:RefreshSource()
  local mapData = self:GetDataById(self:GetCurList(), self:GetCurSelectId())
  local sDesc = mapData ~= nil and mapData.mapCfg.Desc or ""
  self._mapNode.btnDetail.gameObject:SetActive(sDesc ~= "")
  NovaAPI.SetTMPText(self._mapNode.txtSourceTip, sDesc)
end

function FriendHeadCtrl:OnGridRefresh(goGrid, gridIndex)
  local nIndex = gridIndex + 1
  local mapData = self:GetCurList()[nIndex]
  local imgHeadIcon = goGrid.transform:Find("btnGrid/AnimRoot/t_player_head/imgCharIcon"):GetComponent("Image")
  local imgFrame = goGrid.transform:Find("btnGrid/AnimRoot/t_player_head/imgFrame"):GetComponent("Image")
  local imgCur1 = goGrid.transform:Find("btnGrid/AnimRoot/imgCur1").gameObject
  local imgCur2 = goGrid.transform:Find("btnGrid/AnimRoot/imgCur2").gameObject
  local txtCur = goGrid.transform:Find("btnGrid/AnimRoot/imgCur2/txtCur"):GetComponent("TMP_Text")
  local imgSelect = goGrid.transform:Find("btnGrid/AnimRoot/imgSelect").gameObject
  local imgLockMask = goGrid.transform:Find("btnGrid/AnimRoot/t_player_head/imgLockMask").gameObject
  local imgLockFrameMask = goGrid.transform:Find("btnGrid/AnimRoot/imgLockFrameMask"):GetComponent("Image")
  local redDot = goGrid.transform:Find("btnGrid/AnimRoot/redDot").gameObject
  local nEquipId = self:GetCurEquipId()
  local mapHead, mapFrame
  if self.nTab == TabType.Frame then
    mapHead = self:GetDataById(self.tbHead, self.nSelectHead)
    mapFrame = mapData
  else
    mapHead = mapData
    mapFrame = self:GetDataById(self.tbFrame, self.nSelectFrame)
  end
  if mapHead ~= nil then
    self:SetPngSprite(imgHeadIcon, mapHead.mapCfg.Icon)
  end
  imgFrame.gameObject:SetActive(mapFrame ~= nil)
  if mapFrame ~= nil then
    self:SetPngSprite(imgFrame, mapFrame.mapCfg.Icon)
  end
  NovaAPI.SetTMPText(txtCur, ConfigTable.GetUIText("Friend_CurSelect"))
  imgSelect:SetActive(mapData.nId == self:GetCurSelectId())
  imgCur1:SetActive(mapData.nId == nEquipId)
  imgCur2:SetActive(mapData.nId == nEquipId)
  local bLock = mapData.nUnlock == 0
  imgLockMask:SetActive(self.nTab == TabType.Head and bLock)
  local bLockFrame = self.nTab == TabType.Frame and bLock
  imgLockFrameMask.gameObject:SetActive(bLockFrame)
  if bLockFrame then
    self:SetPngSprite(imgLockFrameMask, mapData.mapCfg.Icon)
  end
  local sRedDotKey = self.nTab == TabType.Frame and RedDotDefine.Friend_Frame_Item or RedDotDefine.Friend_Head_Item
  RedDotManager.RegisterNode(sRedDotKey, mapData.nId, redDot, nil, nil, true)
end

function FriendHeadCtrl:OnGridBtnClick(goGrid, gridIndex)
  self.bTipsOpen = false
  self._mapNode.imgSourceTip:SetActive(self.bTipsOpen)
  local nIndex = gridIndex + 1
  local tbList = self:GetCurList()
  local mapData = tbList[nIndex]
  local nOldIndex = self:GetIndexById(tbList, self:GetCurSelectId())
  if nOldIndex == nIndex then
    return
  end
  local imgSelected = goGrid.transform:Find("btnGrid/AnimRoot/imgSelect").gameObject
  imgSelected:SetActive(true)
  if nOldIndex ~= nil then
    local sPath = "Viewport/Content/" .. tostring(nOldIndex - 1) .. "/btnGrid/AnimRoot/imgSelect"
    local goSelectOld = self._mapNode.srHeadList.transform:Find(sPath)
    if goSelectOld then
      goSelectOld.gameObject:SetActive(false)
    end
  end
  if self.nTab == TabType.Frame then
    self.nSelectFrame = mapData.nId
    self:RefreshReviewFrame()
    RedDotManager.SetValid(RedDotDefine.Friend_Frame_Item, mapData.nId, false)
  else
    self.nSelectHead = mapData.nId
    self:RefreshReviewHead()
    RedDotManager.SetValid(RedDotDefine.Friend_Head_Item, mapData.nId, false)
  end
  self:RefreshSource()
end

function FriendHeadCtrl:PlayInAni()
  self.gameObject:SetActive(true)
  self.ani:Play("t_window_04_t_in")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.3)
end

function FriendHeadCtrl:PlayOutAni()
  self.ani:Play("t_window_04_t_out")
  self:AddTimer(1, 0.2, "Close", true, true, true)
end

function FriendHeadCtrl:Close()
  for _, v in ipairs(self.tbHead) do
    RedDotManager.SetValid(RedDotDefine.Friend_Head_Item, v.nId, false)
  end
  for _, v in ipairs(self.tbFrame) do
    RedDotManager.SetValid(RedDotDefine.Friend_Frame_Item, v.nId, false)
  end
  self.gameObject:SetActive(false)
end

function FriendHeadCtrl:Awake()
  self.ani = self.gameObject.transform:GetComponent("Animator")
  self.nTab = TabType.Head
  self.tbHead = {}
  self.tbFrame = {}
end

function FriendHeadCtrl:OnEnable()
end

function FriendHeadCtrl:OnDisable()
end

function FriendHeadCtrl:OnDestroy()
end

function FriendHeadCtrl:OnBtnClick_Head(btn)
  if self.nTab == TabType.Head then
    return
  end
  self:SwitchTab(TabType.Head)
end

function FriendHeadCtrl:OnBtnClick_Frame(btn)
  if self.nTab == TabType.Frame then
    return
  end
  self:SwitchTab(TabType.Frame)
end

function FriendHeadCtrl:OnBtnClick_Cancel(btn)
  EventManager.Hit("FriendClosePop")
end

function FriendHeadCtrl:OnBtnClick_Confirm(btn)
  if self.nSelectHead == self.nCurHead and self.nSelectFrame == self.nCurFrame then
    EventManager.Hit("FriendClosePop")
    return
  end
  local mapHead = self:GetDataById(self.tbHead, self.nSelectHead)
  if mapHead ~= nil and mapHead.nUnlock == 0 then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("PlayerHead_Lock_Tip"))
    return
  end
  local mapFrame = self:GetDataById(self.tbFrame, self.nSelectFrame)
  if mapFrame ~= nil and mapFrame.nUnlock == 0 then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("PlayerHeadFrame_Lock_Tip"))
    return
  end
  
  local function callback()
    EventManager.Hit("FriendClosePop")
    EventManager.Hit("FriendRefreshHead")
  end
  
  PlayerData.HeadData:SendPlayerHeadIconSetReq(self.nSelectHead, self.nSelectFrame, callback)
end

function FriendHeadCtrl:OnBtnClick_Detail()
  self.bTipsOpen = not self.bTipsOpen
  self._mapNode.imgSourceTip.gameObject:SetActive(self.bTipsOpen)
end

return FriendHeadCtrl

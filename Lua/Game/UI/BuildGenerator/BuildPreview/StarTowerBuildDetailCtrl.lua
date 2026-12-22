local StarTowerBuildDetailCtrl = class("StarTowerBuildDetailCtrl", BaseCtrl)
StarTowerBuildDetailCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  TMPBuildSaveTime = {sComponentName = "TMP_Text"},
  btnRename = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Rename"
  },
  btnStartBattle = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Generate"
  },
  txtStartBattle = {
    sComponentName = "TMP_Text",
    sLanguageId = "BuildGenerator_GenerateBtnTitle"
  },
  ani_root = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "Animator"
  },
  BuildDetail = {
    sCtrlName = "Game.UI.StarTower.Build.StarTowerBuildDetailItemCtrl"
  },
  ContentList = {
    sCtrlName = "Game.UI.BuildGenerator.BuildPreview.StarTowerBuildContentCtrl"
  },
  imgTickets = {sComponentName = "Image"},
  txtTicketsCountRaidUnlock = {sComponentName = "TMP_Text"}
}
StarTowerBuildDetailCtrl._mapEventConfig = {
  StarTowerBuildContent_ChangeTab = "OnEvent_ContentChangeTab",
  [EventId.UIBackConfirm] = "OnEvent_Back",
  [EventId.UIHomeConfirm] = "OnEvent_BackHome"
}

function StarTowerBuildDetailCtrl:InitPanel()
  if not self.mapBuild.bDetail then
    print("build数据错误 无详细数据")
    return
  end
  local bEditable = PlayerData.Build:IsBuildEditable(self.mapBuild.nBuildId)
  self._mapNode.TMPBuildSaveTime.gameObject:SetActive(bEditable)
  self._mapNode.btnRename.gameObject:SetActive(bEditable)
  if self.mapBuild.bPreference ~= nil then
  end
  self:SetDisLikeBtn()
  if self.mapBuild.bLock ~= nil then
  end
  if bEditable then
    NovaAPI.SetTMPText(self._mapNode.TMPBuildSaveTime, string.format("<color=#5e89b4></color>%s", os.date("%Y/%m/%d %H:%M", math.floor(self.mapBuild.nBuildId / 1.0E9))))
  end
  self._panel.nCachedIdx = (self._panel.nCachedIdx == nil or self._panel.nCachedIdx == 0) and 1 or self._panel.nCachedIdx
  self:OnEvent_ContentChangeTab(self._panel.nCachedIdx)
  self._mapNode.BuildDetail:Refresh(self.mapBuild)
  self._mapNode.ContentList:Refresh(self.mapBuild, self._panel.nCachedIdx)
end

function StarTowerBuildDetailCtrl:SetDisLikeBtn()
end

function StarTowerBuildDetailCtrl:OpenConfirmHint()
  local nCoin = math.floor(math.min(math.max(self.mapBuild.nScore / tonumber(self.tbCoinRate[1]), tonumber(self.tbCoinRate[2])), tonumber(self.tbCoinRate[3])))
  
  local function CheckCallback()
    local sTip = ""
    if self.mapBuild.mapRank.Rarity == GameEnum.itemRarity.SSR then
      sTip = ConfigTable.GetUIText("BUILD_07")
    else
      sTip = ConfigTable.GetUIText("BUILD_10")
    end
    local msg = {
      nType = AllEnum.MessageBox.Item,
      sContent = sTip,
      tbItem = {
        [1] = {
          nTid = AllEnum.CoinItemId.FRRewardCurrency,
          nCount = nCoin
        }
      },
      callbackConfirm = function()
        local hasDispatchingBuild = false
        local tbDelete = {}
        if not PlayerData.Dispatch.IsBuildDispatching(self.mapBuild.nBuildId) then
          table.insert(tbDelete, self.mapBuild.nBuildId)
        else
          hasDispatchingBuild = true
        end
        
        local function callback()
          EventManager.Hit(EventId.CloesCurPanel)
        end
        
        if 0 < #tbDelete and not hasDispatchingBuild then
          PlayerData.Build:DeleteBuild(tbDelete, nil, callback)
        else
          EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Agent_Build_Cant_Delete"))
        end
      end
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
  end
  
  PlayerData.Build:CheckCoinMax(nCoin, CheckCallback)
end

function StarTowerBuildDetailCtrl:Awake()
end

function StarTowerBuildDetailCtrl:OnEnable()
  self.gameObject:SetActive(false)
  local tbNeedCoin = ConfigTable.GetConfigArray("BuildGeneratorConsumeItem")
  if tbNeedCoin == nil then
    tbNeedCoin = {30, 2}
  end
  self.nItemId = tonumber(tbNeedCoin[1])
  self.nItemCount = tonumber(tbNeedCoin[2])
  self._mapNode.TopBar:CreateCoin({
    self.nItemId
  })
  self:SetSprite_Coin(self._mapNode.imgTickets, self.nItemId)
end

function StarTowerBuildDetailCtrl:OnDisable()
end

function StarTowerBuildDetailCtrl:OnDestroy()
end

function StarTowerBuildDetailCtrl:OnRelease()
end

function StarTowerBuildDetailCtrl:OpenPanel(mapBuild)
  self.tbCoinRate = ConfigTable.GetConfigArray("StarTowerBuildTransformParas")
  self.mapBuild = mapBuild
  self:InitPanel()
  self.gameObject:SetActive(true)
  local nCurCoinCount = PlayerData.Item:GetItemCountByID(self.nItemId)
  local sCount = ""
  if nCurCoinCount >= self.nItemCount then
    sCount = tostring(self.nItemCount)
  else
    sCount = string.format("<color=#fa4e6c>%d</color>", self.nItemCount)
  end
  NovaAPI.SetTMPText(self._mapNode.txtTicketsCountRaidUnlock, sCount)
end

function StarTowerBuildDetailCtrl:RestorePanel()
  if self.mapBuild ~= nil then
    self:OpenPanel(self.mapBuild)
  end
end

function StarTowerBuildDetailCtrl:ClosePanel()
  self.gameObject:SetActive(false)
end

function StarTowerBuildDetailCtrl:CheckHint()
  local ret = {}
  for i = 1, 3 do
    local nCharTid = self._panel.mapCharInfo[i].nTid
    local nPotentialCount = self._panel.mapCharInfo[i].nPotentialCount == nil and 0 or self._panel.mapCharInfo[i].nPotentialCount
    local nTypeCount = self._panel.mapCharInfo[i].nTypeCount
    local nTypeLimit = i == 1 and self._panel.nTypeLimitMain or self._panel.nTypeLimitSub
    local nTotalLimit = i == 1 and self._panel.nPotentialCountLimintMain or self._panel.nPotentialCountLimintSub
    if nPotentialCount ~= nTotalLimit then
      table.insert(ret, 1)
      break
    end
  end
  local nSubDiscCount = 0
  for i = 4, 6 do
    local nDiscId = self._panel.mapDisc[i]
    if nDiscId ~= nil and nDiscId ~= 0 then
      nSubDiscCount = nSubDiscCount + 1
    end
  end
  if nSubDiscCount < self._panel.nSubDiscCount then
    table.insert(ret, 2)
  end
  local nNoteTotalCount = 0
  for nNoteId, nCount in pairs(self._panel.mapNote) do
    nNoteTotalCount = nNoteTotalCount + nCount
  end
  if nNoteTotalCount ~= self._panel.nNoteTotalLimit then
    table.insert(ret, 3)
  end
  return ret
end

function StarTowerBuildDetailCtrl:OnBtnClick_Preference(btn)
  if not PlayerData.Build:IsBuildEditable(self.mapBuild.nBuildId) then
    return
  end
  local tbPreferenceCheckIn = {}
  local tbPreferenceCheckOut = {}
  
  local function callback()
    self:SetDisLikeBtn()
  end
  
  if self.mapBuild.bPreference then
    table.insert(tbPreferenceCheckOut, self.mapBuild.nBuildId)
  else
    table.insert(tbPreferenceCheckIn, self.mapBuild.nBuildId)
  end
  PlayerData.Build:SetBuildPreference(tbPreferenceCheckIn, tbPreferenceCheckOut, callback)
end

function StarTowerBuildDetailCtrl:OnBtnClick_Dislike(btn)
  if not PlayerData.Build:IsBuildEditable(self.mapBuild.nBuildId) then
    return
  end
  if self.mapBuild.bPreference or self.mapBuild.bLock then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Build_UnableDislike"))
    return
  end
  
  local function callback()
    self:SetDisLikeBtn()
  end
  
  local bDislike = not self.mapBuild.bDislike
  PlayerData.Build:SetBuildDislike(self.mapBuild.nBuildId, bDislike, callback)
end

function StarTowerBuildDetailCtrl:OnBtnClick_Lock(btn)
  if not PlayerData.Build:IsBuildEditable(self.mapBuild.nBuildId) then
    return
  end
  
  local function callback()
    self:SetDisLikeBtn()
  end
  
  PlayerData.Build:ChangeBuildLock(self.mapBuild.nBuildId, not self.mapBuild.bLock, callback)
end

function StarTowerBuildDetailCtrl:OnBtnClick_DeleteBuild(btn)
  if not PlayerData.Build:IsBuildEditable(self.mapBuild.nBuildId) then
    return
  end
  if self.mapBuild.bLock then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BUILD_01"))
    return
  end
  self:OpenConfirmHint()
end

function StarTowerBuildDetailCtrl:OnBtnClick_Rename(btn)
  local function callback(sName)
    self._panel.sName = sName
    
    self.mapBuild.sName = sName
    self:InitPanel()
  end
  
  EventManager.Hit(EventId.OpenPanel, PanelId.BuildRename, self.mapBuild, callback, true)
end

function StarTowerBuildDetailCtrl:OnBtnClick_CharInfo(btn, nIndex)
  local nCharTid = self.mapBuild.tbChar[nIndex].nTid
  local tbChar = {
    self.mapBuild.tbChar[1].nTid,
    self.mapBuild.tbChar[2].nTid,
    self.mapBuild.tbChar[3].nTid
  }
  EventManager.Hit(EventId.OpenPanel, PanelId.CharBgPanel, PanelId.CharInfo, nCharTid, tbChar)
end

function StarTowerBuildDetailCtrl:OnBtnClick_EditBuild()
  if PlayerData.Build:IsLimitedTrialBuild(self.mapBuild.nBuildId) then
    return
  end
  
  local function callback()
    if self.mapBuild.bLock then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildModifier_ValidTips5"))
      return
    end
    local nScoreFixedable = ConfigTable.GetConfigNumber("BuildModifierScoreMin")
    if nScoreFixedable > self.mapBuild.nScore then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildModifier_ValidTips2"))
      return
    end
    local nIdx = self._mapNode.ContentList.nCurTab
    if nIdx == 1 then
      local nModifierState = self.mapBuild and self.mapBuild.nModifierState
      local bPotentialModifiable = nModifierState == AllEnum.BuildModifierState.NotModified or nModifierState == AllEnum.BuildModifierState.NoteModified
      local nModifiyCount = bPotentialModifiable and 1 or 0
      if nModifiyCount < 1 then
        EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildModifier_ValidTips3"))
        return
      end
      EventManager.Hit(EventId.OpenPanel, PanelId.BuildModifierPotentialPanel, self.mapBuild.nBuildId)
    else
      local nModifierState = self.mapBuild and self.mapBuild.nModifierState
      local bNoteModifiable = nModifierState == AllEnum.BuildModifierState.NotModified or nModifierState == AllEnum.BuildModifierState.PotentialModified
      local nModifiyCount = bNoteModifiable and 1 or 0
      if nModifiyCount < 1 then
        EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildModifier_ValidTips4"))
        return
      end
      EventManager.Hit(EventId.OpenPanel, PanelId.BuildModifierMusicPanel, self.mapBuild.nBuildId)
    end
  end
  
  local function confirmCallback()
    PlayerData.Build:SetBuildDislike(self.mapBuild.nBuildId, false, callback)
  end
  
  local sHint = orderedFormat(ConfigTable.GetUIText("BuildModifier_DislikeHint") or "")
  local msg = {
    nType = AllEnum.MessageBox.Confirm,
    sContent = sHint,
    callbackConfirm = confirmCallback,
    bDisableSnap = false
  }
  if self.mapBuild.bDislike then
    EventManager.Hit(EventId.OpenMessageBox, msg)
  else
    callback()
  end
end

function StarTowerBuildDetailCtrl:OnBtnClick_Generate()
  local nCurCoinCount = PlayerData.Item:GetItemCountByID(self.nItemId)
  if nCurCoinCount < self.nItemCount then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildGenerator_NotEnoughRes"))
    return
  end
  local tbHintNumber = self:CheckHint()
  if 0 < #tbHintNumber and PlayerData.Build:GetGenerateWarning() then
    local sMessage = ""
    for _, nHint in ipairs(tbHintNumber) do
      sMessage = sMessage .. ConfigTable.GetUIText("BuildGenerator_GeneratorTips_" .. nHint) .. " "
    end
    local sContent = orderedFormat(ConfigTable.GetUIText("BuildGenerator_GeneratorTips"), "")
    local sContentSub = sMessage
    local isSelectAgain = false
    local msg = {
      nType = AllEnum.MessageBox.Confirm,
      sContent = sContent,
      sContentSub = sContentSub,
      callbackConfirm = function()
        PlayerData.Build:SetGenerateWarning(not isSelectAgain)
        self._panel:GenerateBuild()
      end,
      callbackAgain = function(isSelect)
        isSelectAgain = isSelect
      end,
      sAgain = ConfigTable.GetUIText("MessageBox_LoginWarning")
    }
    EventManager.Hit(EventId.OpenMessageBox, msg)
    return
  else
    self._panel:GenerateBuild()
  end
end

function StarTowerBuildDetailCtrl:OnEvent_ContentChangeTab(nIdx)
  self._panel.nCachedIdx = nIdx
  local sEdit = ""
  local nScoreFixedable = ConfigTable.GetConfigNumber("BuildModifierScoreMin")
  if nScoreFixedable > self.mapBuild.nScore then
    sEdit = ConfigTable.GetUIText("BuildModifier_ValidTips1")
    return
  end
  if nIdx == 1 then
    local nModifierState = self.mapBuild and self.mapBuild.nModifierState
    local bPotentialModifiable = nModifierState == AllEnum.BuildModifierState.NotModified or nModifierState == AllEnum.BuildModifierState.NoteModified
    local nModifiyCount = bPotentialModifiable and 1 or 0
    sEdit = orderedFormat(ConfigTable.GetUIText("BuildDetail_PotentialModifiyTitle"), nModifiyCount)
  else
    local nModifierState = self.mapBuild and self.mapBuild.nModifierState
    local bNoteModifiable = nModifierState == AllEnum.BuildModifierState.NotModified or nModifierState == AllEnum.BuildModifierState.PotentialModified
    local nModifiyCount = bNoteModifiable and 1 or 0
    sEdit = orderedFormat(ConfigTable.GetUIText("BuildDetail_NoteModifiyTitle"), nModifiyCount)
  end
end

function StarTowerBuildDetailCtrl:OnEvent_Back(nPanelId)
  if self._panel == nil then
    return
  end
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if self._panel.nPanelState ~= 5 then
    return
  end
  self._panel:CloseBuildPreview()
end

function StarTowerBuildDetailCtrl:OnEvent_BackHome(nPanelId)
  if self._panel == nil then
    return
  end
  if self._panel._nPanelId ~= nPanelId then
    return
  end
  if self._panel.nPanelState ~= 5 then
    return
  end
  PanelManager.Home()
end

return StarTowerBuildDetailCtrl

local MainViewDiscCtrl = class("MainViewDiscCtrl", BaseCtrl)
local WwiseAudioMgr = CS.WwiseAudioManager.Instance
local LoopType = CS.DG.Tweening.LoopType
MainViewDiscCtrl._mapNodeConfig = {
  TopBarPanel = {
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  tbBtnTab = {
    nCount = 4,
    sNodeName = "btn_",
    sComponentName = "UIButton",
    callback = "OnBtn_Tab"
  },
  tbImgTabOn = {
    nCount = 4,
    sNodeName = "imgTabOn_",
    sComponentName = "Transform"
  },
  tbImgTabOff = {
    nCount = 4,
    sNodeName = "imgTabOff_",
    sComponentName = "Transform"
  },
  tbTxtTabOn = {
    nCount = 4,
    sNodeName = "txtTabOn_",
    sComponentName = "TMP_Text"
  },
  tbTxtTabOff = {
    nCount = 4,
    sNodeName = "txtTabOff_",
    sComponentName = "TMP_Text"
  },
  animLeft = {sNodeName = "--Left--", sComponentName = "Animator"},
  txtUseMusic = {
    sComponentName = "TMP_Text",
    sLanguageId = "BoardBGM_ApplyToAll"
  },
  imgMusicIcon = {sComponentName = "Image"},
  trMusicIcon = {
    sNodeName = "imgMusicIcon",
    sComponentName = "Transform"
  },
  sliderA = {sComponentName = "Slider"},
  txtMusicValue1 = {sComponentName = "TMP_Text"},
  txtMusicValue2 = {sComponentName = "TMP_Text"},
  btnSwitch1 = {
    sComponentName = "UIButton",
    callback = "OnBtn_ApplyToAll_Off"
  },
  btnSwitch2 = {
    sComponentName = "UIButton",
    callback = "OnBtn_ApplyToAll_On"
  },
  btnRepeatMusic = {
    sComponentName = "UIButton",
    callback = "OnBtn_Order"
  },
  btnRandomMusic = {
    sComponentName = "UIButton",
    callback = "OnBtn_Random"
  },
  btnSideAPause = {
    sComponentName = "UIButton",
    callback = "OnBtn_Pause"
  },
  btnSideAPlay = {sComponentName = "UIButton", callback = "OnBtn_Play"},
  txt_Title = {sComponentName = "TMP_Text"},
  goImgZs2 = {sNodeName = "imgZs2"},
  goImgMusicNum = {
    sNodeName = "imgMusicNum"
  },
  txtMusicNum = {sComponentName = "TMP_Text"},
  btnFilter = {
    sComponentName = "UIButton",
    callback = "OnBtn_Filter"
  },
  imgFilterOn = {},
  imgFilterOff = {},
  btnDeleting = {
    sComponentName = "UIButton",
    callback = "OnBtn_Deleting"
  },
  imgDeletingOn = {},
  imgDeletingOff = {},
  goEmpty = {sNodeName = "imgEmpty", sComponentName = "GameObject"},
  txtEmpty = {
    sComponentName = "TMP_Text",
    sLanguageId = "BoardBGM_List_Empty"
  },
  txtTips = {
    sComponentName = "TMP_Text",
    sLanguageId = "BoardBGM_List_Tips"
  },
  sv = {
    sNodeName = "sv_DiscList",
    sComponentName = "LoopScrollView"
  },
  trContent = {sComponentName = "Transform"},
  cgContent = {
    sNodeName = "trContent",
    sComponentName = "CanvasGroup"
  }
}
MainViewDiscCtrl._mapEventConfig = {
  [EventId.FilterConfirm] = "OnEvent_FilterConfirm"
}
MainViewDiscCtrl._mapRedDotConfig = {}

function MainViewDiscCtrl:OnEnable()
  local tbLanguageId = {
    "BoardBGM_Tab_My",
    "BoardBGM_Tab_Disc",
    "BoardBGM_Tab_Avg",
    "BoardBGM_Tab_Sys"
  }
  for i, v in ipairs(tbLanguageId) do
    NovaAPI.SetTMPText(self._mapNode.tbTxtTabOn[i], ConfigTable.GetUIText(v))
    NovaAPI.SetTMPText(self._mapNode.tbTxtTabOff[i], ConfigTable.GetUIText(v))
  end
  local bApply = PlayerData.Board:Get_BGMApplyToAll()
  self._mapNode.btnSwitch1.gameObject:SetActive(bApply == false)
  self._mapNode.btnSwitch2.gameObject:SetActive(bApply == true)
  local bRandom = PlayerData.Board:Get_BGMRandom()
  self._mapNode.btnRepeatMusic.gameObject:SetActive(bRandom == false)
  self._mapNode.btnRandomMusic.gameObject:SetActive(bRandom == true)
  self.nMaxCount = ConfigTable.GetConfigNumber("MaxPlayerMusicCount")
  self.nDefaultBGMId = ConfigTable.GetConfigNumber("DefaultBGMId")
  self.nCurTabIdx = 1
  self.bPlayGridAnim = true
  self:ParseData()
  PlayerData.Board:SetBGMTimerCallback(self, self.TimerCallback_Update, self.TimerCallback_Done)
  self:InitCurBGMInfo()
  self:SwitchTab()
  self:SwitchList()
  self.gameObject:GetComponent("Animator"):Play("MainViewBGMPanel_in")
end

function MainViewDiscCtrl:OnDisable()
  PlayerData.Board:SetBGMTimerCallback(nil, nil, nil)
  self:OnBtn_Play()
  local nPlaying = PlayerData.Board:GetPlaying()
  if table.indexof(self.mapAllBGM[0], nPlaying) <= 0 then
    PlayerData.Board:OnBGMTimer_Done()
  end
  if self.tweener ~= nil then
    self.tweener:Kill()
    self.tweener = nil
  end
  local tbKey = {}
  for uidrag, callback in pairs(self.mapDragEvent) do
    table.insert(tbKey, uidrag)
  end
  for i, uidrag in ipairs(tbKey) do
    self:_UIDrag_RemoveListener(uidrag)
  end
end

function MainViewDiscCtrl:InitCurBGMInfo()
  local nBGMId = 0
  for _, _nBGMId in ipairs(self.mapAllBGM[0]) do
    if PlayerData.Board:IsPlaying(_nBGMId) == true then
      nBGMId = _nBGMId
      break
    end
  end
  if nBGMId == nil or nBGMId == 0 then
    nBGMId = ConfigTable.GetConfigNumber("DefaultBGMId")
  end
  local cfg = ConfigTable.GetData("MainScreenBGM", nBGMId)
  local _tb = self.mapAllBGM[cfg.BGMType]
  local data
  for __, tbData in ipairs(_tb) do
    if tbData.nId == nBGMId then
      data = tbData
      break
    end
  end
  self:Switch_BGM_Info(data)
end

function MainViewDiscCtrl:ParseData()
  self.mapAllBGM = {
    [0] = {},
    [GameEnum.BGMType.Disc] = {},
    [GameEnum.BGMType.Avg] = {},
    [GameEnum.BGMType.Sys] = {}
  }
  local _nCount = 0
  for i, nBGMId in ipairs(PlayerData.Board.tbMyBGMList) do
    if 0 >= table.indexof(self.mapAllBGM[0], nBGMId) and _nCount <= self.nMaxCount then
      table.insert(self.mapAllBGM[0], nBGMId)
      _nCount = _nCount + 1
    end
  end
  if _nCount == 0 then
    table.insert(self.mapAllBGM[0], self.nDefaultBGMId)
  end
  local mapHandbookData = PlayerData.Handbook:GetBGM()
  
  local function foreach_MainScreenBGM(cfg)
    if cfg.BGMType ~= 0 then
      local _b = false
      local _r = GameEnum.itemRarity.N
      local _e = GameEnum.elementType.NONE
      local _n = cfg.BGMName
      local _i = cfg.BGMIcon
      local _f = cfg.BGMVoFile
      local _vb = cfg.VoBegin
      local _vl = cfg.VoLoop
      if cfg.HandbookId == 0 then
        _b = true
      else
        local _data = mapHandbookData[cfg.HandbookId]
        if type(_data) == "table" then
          _b = _data:CheckUnlock()
        end
      end
      if cfg.BGMType == GameEnum.BGMType.Disc then
        local _item = ConfigTable.GetData("Item", cfg.Id)
        if type(_item) == "table" then
          _r = _item.Rarity
          _n = _item.Title
          _i = _item.Icon
        end
        local _disc = ConfigTable.GetData("Disc", cfg.Id)
        if type(_disc) == "table" then
          _e = _disc.EET
        end
        local _discIp = ConfigTable.GetData("DiscIP", cfg.Id)
        if type(_discIp) == "table" then
          _f = _discIp.VoFile
          _vb = _discIp.VoBegin1
          _vl = _discIp.VoLoop1
        end
      end
      local _tb = {
        nId = cfg.Id,
        bIsUnlock = _b,
        nRarity = _r,
        nEET = _e,
        sName = _n,
        sIcon = _i,
        sVoFile = _f,
        nVoBegin = _vb,
        nVoLoop = _vl
      }
      table.insert(self.mapAllBGM[cfg.BGMType], _tb)
    end
  end
  
  ForEachTableLine(DataTable.MainScreenBGM, foreach_MainScreenBGM)
  for k, tb in pairs(self.mapAllBGM) do
    if k ~= 0 then
      table.sort(tb, function(a, b)
        if a.bIsUnlock == b.bIsUnlock and a.bIsUnlock == true then
          return a.nId < b.nId
        elseif a.bIsUnlock == true then
          return true
        else
          return false
        end
      end)
    end
  end
  self.bDeleting = false
  self.bFiltered = PlayerData.Filter:IsDirty(AllEnum.OptionType.BGM)
  self.tbSVPos = {
    1,
    1,
    1,
    1
  }
  self.mapDragEvent = {}
end

function MainViewDiscCtrl:SwitchTab()
  for i = 1, 4 do
    local v3On = i == self.nCurTabIdx and Vector3.one or Vector3.zero
    local v3Off = i == self.nCurTabIdx and Vector3.zero or Vector3.one
    self._mapNode.tbImgTabOn[i].localScale = v3On
    self._mapNode.tbImgTabOff[i].localScale = v3Off
    self._mapNode.tbTxtTabOn[i].transform.localScale = v3On
    self._mapNode.tbTxtTabOff[i].transform.localScale = v3Off
  end
end

function MainViewDiscCtrl:SwitchList()
  NovaAPI.SetVelocity(self._mapNode.sv, Vector2.zero)
  local tbLanguageId = {
    "BoardBGM_List_My",
    "BoardBGM_List_Disc",
    "BoardBGM_List_Avg",
    "BoardBGM_List_Sys"
  }
  NovaAPI.SetTMPText(self._mapNode.txt_Title, ConfigTable.GetUIText(tbLanguageId[self.nCurTabIdx]))
  local tbBGMType = {
    0,
    GameEnum.BGMType.Disc,
    GameEnum.BGMType.Avg,
    GameEnum.BGMType.Sys
  }
  local nBGMType = tbBGMType[self.nCurTabIdx]
  self._mapNode.goImgZs2:SetActive(nBGMType ~= 0)
  self._mapNode.goImgMusicNum:SetActive(nBGMType == 0)
  self.LSV_DATA = {}
  local tbData = self.mapAllBGM[nBGMType]
  if nBGMType == 0 then
    for _, nBGMId in ipairs(tbData) do
      local cfg = ConfigTable.GetData("MainScreenBGM", nBGMId)
      if type(cfg) == "table" then
        local data = self.mapAllBGM[cfg.BGMType]
        if type(data) == "table" then
          for __, _tb in ipairs(data) do
            if _tb.nId == nBGMId then
              table.insert(self.LSV_DATA, _tb)
              break
            end
          end
        end
      end
    end
    NovaAPI.SetTMPText(self._mapNode.txtMusicNum, tostring(#self.LSV_DATA) .. "/" .. tostring(self.nMaxCount))
  elseif nBGMType == GameEnum.BGMType.Disc then
    self.LSV_POOL = {}
    for _, _tb in ipairs(tbData) do
      table.insert(self.LSV_POOL, _tb)
    end
    self:DoFilter()
  elseif nBGMType == GameEnum.BGMType.Avg or nBGMType == GameEnum.BGMType.Sys then
    for _, _tb in ipairs(tbData) do
      table.insert(self.LSV_DATA, _tb)
    end
  end
  local nCount = #self.LSV_DATA
  self._mapNode.goEmpty:SetActive(nCount <= 0)
  self._mapNode.txtTips.gameObject:SetActive(nBGMType == 0 and self.bDeleting == false)
  self._mapNode.btnDeleting.gameObject:SetActive(nBGMType == 0)
  self._mapNode.imgDeletingOn:SetActive(self.bDeleting == true)
  self._mapNode.imgDeletingOff:SetActive(self.bDeleting ~= true)
  self._mapNode.btnFilter.gameObject:SetActive(nBGMType == GameEnum.BGMType.Disc)
  self._mapNode.imgFilterOn:SetActive(self.bFiltered == true)
  self._mapNode.imgFilterOff:SetActive(self.bFiltered ~= true)
  NovaAPI.SetCanvasGroupAlpha(self._mapNode.cgContent, 0 < nCount and 1 or 0)
  if 0 < nCount then
    if self.bPlayGridAnim == true then
      local function timer_block()
        self.bPlayGridAnim = false
      end
      
      self:AddTimer(1, 0.5, timer_block, true, true, false)
      EventManager.Hit(EventId.TemporaryBlockInput, 0.5)
    end
    self._mapNode.sv:Init(#self.LSV_DATA, self, self.OnGrid_Refresh, self.OnGrid_Btn)
    self._mapNode.sv:SetScrollPos(self.tbSVPos[self.nCurTabIdx], 0)
    self._mapNode.sv:ForceRefresh()
  end
end

function MainViewDiscCtrl:IsInMyList(nBGMId)
  local tb = self.mapAllBGM[0]
  if type(tb) == "table" then
    for _, nId in ipairs(tb) do
      if nId == nBGMId then
        return true
      end
    end
  end
  return false
end

function MainViewDiscCtrl:SecondsToClock(seconds)
  seconds = math.floor(seconds)
  local minutes = math.floor(seconds / 60)
  local remainingSeconds = seconds % 60
  return string.format("%d:%02d", minutes, remainingSeconds)
end

function MainViewDiscCtrl:DoFilter()
  for _, _tb in ipairs(self.LSV_POOL) do
    if PlayerData.Filter:CheckFilterByBGM(_tb.nEET, _tb.nRarity) == true then
      table.insert(self.LSV_DATA, _tb)
    end
  end
end

function MainViewDiscCtrl:TempChangeMyBGMList(nId, bAdd)
  local tb = {}
  for i, v in ipairs(self.mapAllBGM[0]) do
    if bAdd ~= true and v == nId then
    else
      table.insert(tb, v)
    end
  end
  if bAdd == true then
    table.insert(tb, nId)
  end
  return tb
end

function MainViewDiscCtrl:_UIDrag_AddListener(UIDrag)
  if self.mapDragEvent[UIDrag] == nil then
    local function _callback(...)
      local ui_func = ui_handler(self, self.OnDrag, UIDrag)
      
      ui_func(...)
    end
    
    UIDrag.onDragEvent:AddListener(_callback)
    self.mapDragEvent[UIDrag] = _callback
  end
end

function MainViewDiscCtrl:_UIDrag_RemoveListener(UIDrag)
  local _callback = self.mapDragEvent[UIDrag]
  if type(_callback) == "function" then
    UIDrag.onDragEvent:RemoveListener(_callback)
  end
  self.mapDragEvent[UIDrag] = nil
end

function MainViewDiscCtrl:OnGrid_Refresh(goGrid)
  if goGrid == nil then
    return
  end
  local nIdx = tonumber(goGrid.name)
  if type(nIdx) ~= "number" then
    return
  end
  local data = self.LSV_DATA[nIdx + 1]
  local b = self.nCurTabIdx == 1
  local _b = self.nCurTabIdx ~= 1
  local bPlaying = PlayerData.Board:IsPlaying(data.nId)
  local tr = goGrid.transform:Find("AnimRoot")
  local anim = tr:GetComponent("Animator")
  if self.bPlayGridAnim == true then
    anim:Play("MusicGrid_in2")
    self._mapNode.sv:PlayAnim(anim, "MusicGrid_in", nIdx * 0.1)
  end
  tr:Find("--BG--/imgBg_1").gameObject:SetActive(b)
  tr:Find("--BG--/imgBg_2").gameObject:SetActive(_b)
  tr:Find("--ICON--/imgDiscBg_1").gameObject:SetActive(b)
  tr:Find("--ICON--/imgDiscBg_2").gameObject:SetActive(_b)
  self:SetPngSprite(tr:Find("--ICON--/imgDiscBg_1/imgDiscMask/img_MyDisc"):GetComponent("Image"), data.sIcon)
  self:SetPngSprite(tr:Find("--ICON--/imgDiscBg_2/img_Disc"):GetComponent("Image"), data.sIcon)
  tr:Find("goMusicOff").gameObject:SetActive(bPlaying == false)
  tr:Find("goMusicOn").gameObject:SetActive(bPlaying == true)
  NovaAPI.SetTMPText(tr:Find("goMusicOff/txtMusicOffTitle1"):GetComponent("TMP_Text"), data.sName)
  NovaAPI.SetTMPText(tr:Find("goMusicOn/txtMusicOnTitle1"):GetComponent("TMP_Text"), data.sName)
  NovaAPI.SetTMPText(tr:Find("txtMusicTime"):GetComponent("TMP_Text"), self:SecondsToClock(data.nVoBegin + data.nVoLoop))
  local bInMyList = self:IsInMyList(data.nId)
  tr:Find("btnAdd").gameObject:SetActive(data.bIsUnlock == true and _b and bInMyList == false)
  tr:Find("btnRemove").gameObject:SetActive(data.bIsUnlock == true and _b and bInMyList == true)
  tr:Find("btnDelete").gameObject:SetActive(data.bIsUnlock == true and b and self.bDeleting == true)
  tr:Find("btnDrag").gameObject:SetActive(data.bIsUnlock == true and b and self.bDeleting == false)
  self:_UIDrag_AddListener(tr:Find("btnDrag"):GetComponent("UIDrag"))
  tr:Find("--SLC--").gameObject:SetActive(bPlaying == true)
  tr:Find("--SLC--/imgSlc_1").gameObject:SetActive(b)
  tr:Find("--SLC--/imgSlc_2").gameObject:SetActive(_b)
  tr:Find("--LOCK--").gameObject:SetActive(data.bIsUnlock == false)
  tr:Find("--LOCK--/rtLock_1").gameObject:SetActive(b)
  tr:Find("--LOCK--/rtLock_2").gameObject:SetActive(_b)
end

function MainViewDiscCtrl:OnGrid_Btn(goBtn)
  if goBtn == nil then
    return
  end
  local tr = goBtn.transform
  if tr == nil then
    return
  end
  tr = tr.parent
  if tr == nil then
    return
  end
  tr = tr.parent
  if tr == nil then
    return
  end
  local nIndex = tonumber(tr.name)
  if type(nIndex) ~= "number" then
    return
  end
  nIndex = nIndex + 1
  if nIndex <= 0 then
    return
  end
  local sBtnName = goBtn.name
  if sBtnName == "btnClick" then
    self:OnGrid_Click(goBtn, nIndex)
  elseif sBtnName == "btnAdd" then
    self:OnGrid_Add(goBtn, nIndex)
  elseif sBtnName == "btnRemove" then
    self:OnGrid_Remove(goBtn, nIndex)
  elseif sBtnName == "btnDelete" then
    self:OnGrid_Delete(goBtn, nIndex)
  end
end

function MainViewDiscCtrl:OnGrid_Click(goBtn, nIndex)
  local data = self.LSV_DATA[nIndex]
  if data.bIsUnlock ~= true then
    return
  end
  if PlayerData.Board:IsPlaying(data.nId) == true then
    return
  end
  PlayerData.Board:InsertMusic(data.nId)
end

function MainViewDiscCtrl:OnGrid_Add(goBtn, nIndex)
  if #self.mapAllBGM[0] >= self.nMaxCount then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BGMListCountLimited"))
    return
  end
  local data = self.LSV_DATA[nIndex]
  local tbNew = self:TempChangeMyBGMList(data.nId, true)
  
  local function cb()
    local n = #self.mapAllBGM[0]
    for i = n, 1, -1 do
      self.mapAllBGM[0][i] = nil
    end
    for i, v in ipairs(tbNew) do
      table.insert(self.mapAllBGM[0], v)
    end
    goBtn.transform.parent:Find("btnRemove").gameObject:SetActive(true)
    goBtn:SetActive(false)
  end
  
  PlayerData.Board:ChangeMyBGMList(tbNew, cb)
end

function MainViewDiscCtrl:OnGrid_Remove(goBtn, nIndex)
  if #self.mapAllBGM[0] == 1 then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BGMListCountNotZero"))
    return
  end
  local data = self.LSV_DATA[nIndex]
  local tbNew = self:TempChangeMyBGMList(data.nId, false)
  
  local function cb()
    local n = #self.mapAllBGM[0]
    for i = n, 1, -1 do
      self.mapAllBGM[0][i] = nil
    end
    for i, v in ipairs(tbNew) do
      table.insert(self.mapAllBGM[0], v)
    end
    goBtn.transform.parent:Find("btnAdd").gameObject:SetActive(true)
    goBtn:SetActive(false)
  end
  
  PlayerData.Board:ChangeMyBGMList(tbNew, cb)
end

function MainViewDiscCtrl:OnGrid_Delete(goBtn, nIndex)
  if #self.mapAllBGM[0] == 1 then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BGMListCountNotZero"))
    return
  end
  local data = self.LSV_DATA[nIndex]
  local tbNew = self:TempChangeMyBGMList(data.nId, false)
  
  local function cb()
    local n = #self.mapAllBGM[0]
    for i = n, 1, -1 do
      self.mapAllBGM[0][i] = nil
    end
    for i, v in ipairs(tbNew) do
      table.insert(self.mapAllBGM[0], v)
    end
    self.tbSVPos[self.nCurTabIdx] = self._mapNode.sv:GetScrollPos()
    self:SwitchList()
  end
  
  PlayerData.Board:ChangeMyBGMList(tbNew, cb)
end

function MainViewDiscCtrl:OnDrag(UIDrag)
  if UIDrag.DragEventType == AllEnum.UIDragType.DragStart then
    EventManager.Hit(EventId.BlockInput, true)
    NovaAPI.SetVelocity(self._mapNode.sv, Vector2.zero)
    local trRoot = self._mapNode.trContent
    self.tbGridIdx = {}
    self.tbGridPos_Y = {}
    local nCount = trRoot.childCount - 1
    for i = 0, nCount do
      local trChild = trRoot:GetChild(i)
      if trChild.gameObject.activeSelf == true then
        local nIndex = tonumber(trChild.name)
        if type(nIndex) == "number" then
          table.insert(self.tbGridIdx, nIndex)
          table.insert(self.tbGridPos_Y, trChild.localPosition.y)
        end
      end
    end
    table.sort(self.tbGridIdx, function(a, b)
      return a < b
    end)
    table.sort(self.tbGridPos_Y, function(a, b)
      return b < a
    end)
    self.tbHead = {}
    self.tbTail = {}
    local nFrom = self.tbGridIdx[1] + 1
    local nTo = self.tbGridIdx[#self.tbGridIdx] + 1
    local tbBGMIds = self.mapAllBGM[0]
    for i = 1, nFrom - 1 do
      table.insert(self.tbHead, tbBGMIds[i])
    end
    for i = nTo + 1, #tbBGMIds do
      table.insert(self.tbTail, tbBGMIds[i])
    end
    local trDragGrid = UIDrag.transform.parent.parent
    self.nDragGridIdx = tonumber(trDragGrid.name)
    self.tbReorderIdx = {}
    self.tbReorderPos = {}
    for i, v in ipairs(self.tbGridIdx) do
      if v ~= self.nDragGridIdx then
        table.insert(self.tbReorderIdx, v)
        table.insert(self.tbReorderPos, self.tbGridPos_Y[i])
      end
    end
    self.nOriGrid_X = trDragGrid.localPosition.x
    self.nOriGrid_Y = trDragGrid.localPosition.y
    self.nDragStart_Y = UIDrag.EventData.position.y
    local goCopy = instantiate(trDragGrid, trRoot)
    self.trCopy = goCopy.transform
    self.trCopy:SetAsLastSibling()
    UIDrag.transform.parent.localScale = Vector3.zero
  elseif UIDrag.DragEventType == AllEnum.UIDragType.Drag then
    local _nCurGrid_Y = self.nOriGrid_Y + (UIDrag.EventData.position.y - self.nDragStart_Y)
    self.trCopy.localPosition = Vector3(self.nOriGrid_X, _nCurGrid_Y, 0)
    local nIdx = BinarySearch(self.tbReorderPos, _nCurGrid_Y, true)
    local _n = table.indexof(self.tbReorderIdx, self.nDragGridIdx)
    if 0 < _n then
      table.remove(self.tbReorderIdx, _n)
    end
    table.insert(self.tbReorderIdx, nIdx, self.nDragGridIdx)
    local trRoot = self._mapNode.trContent
    for i, nGridIndex in ipairs(self.tbReorderIdx) do
      local sGridName = tostring(nGridIndex)
      local nGridPosY = self.tbGridPos_Y[i]
      trRoot:Find(sGridName):DOLocalMoveY(nGridPosY, 0.2)
    end
  elseif UIDrag.DragEventType == AllEnum.UIDragType.DragEnd then
    UIDrag.transform.parent.localScale = Vector3.one
    destroy(self.trCopy.gameObject)
    self.trCopy = nil
    
    local function change_my_list()
      if #self.tbReorderIdx == #self.tbGridIdx then
        local nC = #self.tbGridIdx
        local bIsSame = true
        for i = 1, nC do
          if self.tbGridIdx[i] ~= self.tbReorderIdx[i] then
            bIsSame = false
            break
          end
        end
        if bIsSame == false then
          local tbNew = {}
          for i, v in ipairs(self.tbHead) do
            table.insert(tbNew, v)
          end
          local tbBGMIds = self.mapAllBGM[0]
          for i, v in ipairs(self.tbReorderIdx) do
            table.insert(tbNew, tbBGMIds[v + 1])
          end
          for i, v in ipairs(self.tbTail) do
            table.insert(tbNew, v)
          end
          
          local function cb()
            local n = #self.mapAllBGM[0]
            for i = n, 1, -1 do
              self.mapAllBGM[0][i] = nil
            end
            for i, v in ipairs(tbNew) do
              table.insert(self.mapAllBGM[0], v)
            end
            self.tbSVPos[self.nCurTabIdx] = self._mapNode.sv:GetScrollPos()
            self:SwitchList()
          end
          
          PlayerData.Board:ChangeMyBGMList(tbNew, cb)
        end
      end
      self.tbGridIdx = nil
      self.tbGridPos_Y = nil
      self.tbHead = nil
      self.tbTail = nil
      self.tbReorderIdx = nil
      self.tbReorderPos = nil
      self.nDragGridIdx = 0
      self.nOriGrid_X = 0
      self.nOriGrid_Y = 0
      self.nDragStart_Y = 0
      EventManager.Hit(EventId.BlockInput, false)
    end
    
    self:AddTimer(1, 0.3, change_my_list, true, true, false)
  end
end

function MainViewDiscCtrl:Switch_BGM_Info(data)
  self:PlayPauseMusicAnim(true)
  self:SetPngSprite(self._mapNode.imgMusicIcon, data.sIcon)
  NovaAPI.SetTMPText(self._mapNode.txtMusicValue2, self:SecondsToClock(data.nVoBegin + data.nVoLoop))
  NovaAPI.SetSliderMaxValue(self._mapNode.sliderA, (data.nVoBegin + data.nVoLoop) * 10)
end

function MainViewDiscCtrl:PlayPauseMusicAnim(bPlay)
  self._mapNode.btnSideAPause.gameObject:SetActive(bPlay == true)
  self._mapNode.btnSideAPlay.gameObject:SetActive(bPlay == false)
  if bPlay == true then
    self._mapNode.animLeft:Play("Music_in")
    if self.tweener == nil then
      self.tweener = self._mapNode.trMusicIcon:DORotate(Vector3(0, 0, -360), 25, RotateMode.FastBeyond360)
      self.tweener:SetEase(Ease.Linear):SetLoops(-1, LoopType.Incremental):SetUpdate(true)
    else
      self.tweener:Play()
    end
  else
    self._mapNode.animLeft:Play("Music_out")
    if self.tweener ~= nil then
      self.tweener:Pause()
    end
  end
end

function MainViewDiscCtrl:OnEvent_FilterConfirm()
  self.bFiltered = PlayerData.Filter:IsDirty(AllEnum.OptionType.BGM)
  local bNeedFresh = false
  local tbTemp = {}
  for _, _tb in ipairs(self.LSV_POOL) do
    if PlayerData.Filter:CheckFilterByBGM(_tb.nEET, _tb.nRarity) == true then
      table.insert(tbTemp, _tb)
    end
  end
  if #tbTemp ~= #self.LSV_DATA then
    bNeedFresh = true
  else
    for i, v in ipairs(tbTemp) do
      if v.nId ~= self.LSV_DATA[i].nId then
        bNeedFresh = true
        break
      end
    end
  end
  if bNeedFresh == true then
    self.tbSVPos[self.nCurTabIdx] = 1
    self:SwitchList()
  end
end

function MainViewDiscCtrl:OnBtn_Tab(goBtn, nIndex)
  if self.nCurTabIdx == nIndex then
    return
  end
  self.tbSVPos[self.nCurTabIdx] = self._mapNode.sv:GetScrollPos()
  self.nCurTabIdx = nIndex
  self.bDeleting = false
  self:SwitchTab()
  self:SwitchList()
end

function MainViewDiscCtrl:OnBtn_ApplyToAll_Off()
  self._mapNode.btnSwitch1.gameObject:SetActive(false)
  self._mapNode.btnSwitch2.gameObject:SetActive(true)
  PlayerData.Board:Set_BGMApplyToAll(true)
end

function MainViewDiscCtrl:OnBtn_ApplyToAll_On()
  self._mapNode.btnSwitch1.gameObject:SetActive(true)
  self._mapNode.btnSwitch2.gameObject:SetActive(false)
  PlayerData.Board:Set_BGMApplyToAll(false)
end

function MainViewDiscCtrl:OnBtn_Order()
  self._mapNode.btnRepeatMusic.gameObject:SetActive(false)
  self._mapNode.btnRandomMusic.gameObject:SetActive(true)
  PlayerData.Board:Set_BGMRandom(true)
end

function MainViewDiscCtrl:OnBtn_Random()
  self._mapNode.btnRepeatMusic.gameObject:SetActive(true)
  self._mapNode.btnRandomMusic.gameObject:SetActive(false)
  PlayerData.Board:Set_BGMRandom(false)
end

function MainViewDiscCtrl:OnBtn_Pause()
  self:PlayPauseMusicAnim(false)
  PlayerData.Board:PauseMyList()
end

function MainViewDiscCtrl:OnBtn_Play()
  self:PlayPauseMusicAnim(true)
  PlayerData.Board:ResumeMyList()
end

function MainViewDiscCtrl:OnBtn_Filter()
  local tbOption = {
    AllEnum.ChooseOption.Star_Rarity,
    AllEnum.ChooseOption.Star_Element
  }
  EventManager.Hit(EventId.OpenPanel, PanelId.FilterPopupPanel, tbOption)
end

function MainViewDiscCtrl:OnBtn_Deleting()
  self.bDeleting = not self.bDeleting
  self.tbSVPos[self.nCurTabIdx] = self._mapNode.sv:GetScrollPos()
  self:SwitchList()
end

function MainViewDiscCtrl:OnSld_BGMTimeTrack(sld)
end

function MainViewDiscCtrl:TimerCallback_Update(nTxt, nSldV)
  if type(nSldV) == "number" then
    NovaAPI.SetSliderValue(self._mapNode.sliderA, nSldV)
  end
  NovaAPI.SetTMPText(self._mapNode.txtMusicValue1, self:SecondsToClock(nTxt))
end

function MainViewDiscCtrl:TimerCallback_Done(nBGMId)
  local cfg = ConfigTable.GetData("MainScreenBGM", nBGMId)
  local _tb = self.mapAllBGM[cfg.BGMType]
  local data
  for __, tbData in ipairs(_tb) do
    if tbData.nId == nBGMId then
      data = tbData
      break
    end
  end
  self:Switch_BGM_Info(data)
  self._mapNode.sv:ForceRefresh()
end

return MainViewDiscCtrl

local Actor2DManager = require("Game.Actor2D.Actor2DManager")
local PlayerBoardData = class("PlayerBoardData")
local PlayerHandbookData = PlayerData.Handbook
local LocalData = require("GameCore.Data.LocalData")
local RapidJson = require("rapidjson")
local TimerManager = require("GameCore.Timer.TimerManager")
local WwiseAudioMgr = CS.WwiseAudioManager.Instance
local max_select_count = 10

function PlayerBoardData:Init()
  self.tbSelectBoardList = {}
  self.tbTmpSelectBoardList = {}
  self.tbTmpSelectSkinList = {}
  self.nBoardPanelShowId = 0
  self.nBoardPanelCGType = 0
  self.nCurBoardIdx = 1
  self.bRandomBoard = false
  self.bRandomSwitched = false
  self:InitData_BoardBGM()
end

function PlayerBoardData:CacheBoardData(mapMagData)
  local nLocalIdx = LocalData.GetPlayerLocalData("MainBoardIndex")
  if nil == nLocalIdx then
    LocalData.SetPlayerLocalData("MainBoardIndex", "1")
  end
  self.nCurBoardIdx = tonumber(LocalData.GetPlayerLocalData("MainBoardIndex"))
  self.bRandomBoard = LocalData.GetPlayerLocalData("MainBoardRandom") == "1"
  self.tbSelectBoardList = mapMagData
  self:ResetBoardList()
  self:TryRandomBoardIndex()
end

function PlayerBoardData:GetSelectBoardData()
  return self.tbSelectBoardList
end

function PlayerBoardData:CheckSelectBoardChar()
  for _, nId in ipairs(self.tbSelectBoardList) do
    local handbookData = PlayerHandbookData:GetHandbookDataById(nId)
    if handbookData ~= nil and handbookData:GetType() == GameEnum.handbookType.SKIN then
      return true
    end
  end
  return false
end

function PlayerBoardData:GetCurBoardData()
  if #self.tbSelectBoardList < self.nCurBoardIdx then
    self:ResetBoardIndex()
  end
  if self.tbSelectBoardList[self.nCurBoardIdx] ~= nil then
    local nId = self.tbSelectBoardList[self.nCurBoardIdx]
    if nil ~= nId then
      local handbookData = PlayerHandbookData:GetHandbookDataById(nId)
      return handbookData
    end
  end
end

function PlayerBoardData:GetCurBoardCharID()
  local curBoardData = self:GetCurBoardData()
  if nil ~= curBoardData and curBoardData:GetType() == GameEnum.handbookType.SKIN then
    return curBoardData:GetCharId()
  end
end

function PlayerBoardData:GetTempBoardData()
  if self.tbSelectBoardList[self.nCurBoardIdx] ~= nil then
    local nId = self.tbSelectBoardList[self.nCurBoardIdx]
    if nil ~= nId then
      return PlayerHandbookData:GetTempHandbookDataById(nId)
    end
  end
end

function PlayerBoardData:ChangeNextBoard()
  if #self.tbSelectBoardList <= 1 then
    return false
  end
  self.nCurBoardIdx = self.nCurBoardIdx + 1
  if self.nCurBoardIdx > #self.tbSelectBoardList then
    self.nCurBoardIdx = 1
  end
  LocalData.SetPlayerLocalData("MainBoardIndex", tostring(self.nCurBoardIdx))
  return true
end

function PlayerBoardData:ChangeLastBoard()
  if #self.tbSelectBoardList <= 1 then
    return false
  end
  self.nCurBoardIdx = self.nCurBoardIdx - 1
  if self.nCurBoardIdx <= 0 then
    self.nCurBoardIdx = #self.tbSelectBoardList
  end
  LocalData.SetPlayerLocalData("MainBoardIndex", tostring(self.nCurBoardIdx))
  return true
end

function PlayerBoardData:ResetBoardIndex()
  self.nCurBoardIdx = 1
  LocalData.SetPlayerLocalData("MainBoardIndex", tostring(self.nCurBoardIdx))
end

function PlayerBoardData:GetRandomBoard()
  return self.bRandomBoard
end

function PlayerBoardData:SetRandomBoard(bRandom)
  self.bRandomBoard = bRandom == true
  LocalData.SetPlayerLocalData("MainBoardRandom", self.bRandomBoard and "1" or "0")
  self.bRandomSwitched = true
end

function PlayerBoardData:TryRandomBoardIndex()
  if not self.bRandomBoard then
    return
  end
  local nCount = #self.tbSelectBoardList
  if nCount <= 1 then
    return
  end
  local nCurIdx = self.nCurBoardIdx
  if nCurIdx == nil or nCurIdx < 1 or nCount < nCurIdx then
    nCurIdx = 1
  end
  local nNewIdx = math.random(1, nCount - 1)
  if nCurIdx <= nNewIdx then
    nNewIdx = nNewIdx + 1
  end
  self.nCurBoardIdx = nNewIdx
  LocalData.SetPlayerLocalData("MainBoardIndex", tostring(self.nCurBoardIdx))
end

function PlayerBoardData:GetMaxSelectCount()
  return max_select_count
end

function PlayerBoardData:GetBoardDragThreshold()
  return ConfigTable.GetConfigNumber("MainViewDragThreshold")
end

function PlayerBoardData:ResetBoardList()
  self.tbTmpSelectBoardList = clone(self.tbSelectBoardList)
end

function PlayerBoardData:SetTmpBoardList(tbList)
  self.tbTmpSelectBoardList = tbList
end

function PlayerBoardData:CheckInTmpBoardList(nHandbookId)
  for _, v in pairs(self.tbTmpSelectBoardList) do
    if v == nHandbookId then
      return true
    end
  end
  return false
end

function PlayerBoardData:GetTmpBoardIndexById(nHandbookId)
  for k, v in pairs(self.tbTmpSelectBoardList) do
    if v == nHandbookId then
      return k
    end
  end
  return 0
end

function PlayerBoardData:InsertTmpBoard(nHandbookId)
  if #self.tbTmpSelectBoardList >= max_select_count then
    return false
  end
  table.insert(self.tbTmpSelectBoardList, nHandbookId)
  return true
end

function PlayerBoardData:RemoveTmpBoard(nHandbookId)
  local removeIdx = 0
  for k, v in pairs(self.tbTmpSelectBoardList) do
    if v == nHandbookId then
      removeIdx = k
      break
    end
  end
  if 0 ~= removeIdx then
    table.remove(self.tbTmpSelectBoardList, removeIdx)
  end
end

function PlayerBoardData:ChangeTmpCharSkin(nCharId, nHandbookId)
  self:SetTmpSkinSelect(nCharId, nHandbookId)
  for k, v in pairs(self.tbTmpSelectBoardList) do
    local handbookData = PlayerHandbookData:GetHandbookDataById(v)
    if nil ~= handbookData and handbookData:GetType() == GameEnum.handbookType.SKIN and handbookData:GetCharId() == nCharId then
      self.tbTmpSelectBoardList[k] = nHandbookId
      break
    end
  end
end

function PlayerBoardData:GetTmpBoardList()
  return self.tbTmpSelectBoardList
end

function PlayerBoardData:SetTmpSkinSelect(nCharId, handbookId)
  self.tbTmpSelectSkinList[nCharId] = handbookId
end

function PlayerBoardData:ResetTmpSkinSelect()
  self.tbTmpSelectSkinList = {}
end

function PlayerBoardData:GetTmpSkinSelect()
  return self.tbTmpSelectSkinList
end

function PlayerBoardData:SetBoardPanelSelectId(nId)
  self.nBoardPanelShowId = nId
end

function PlayerBoardData:GetBoardPanelSelectId()
  return self.nBoardPanelShowId
end

function PlayerBoardData:SetBoardPanelL2DType(nType)
  self.nBoardPanelCGType = nType
end

function PlayerBoardData:GetBoardPanelL2DType()
  return self.nBoardPanelCGType
end

function PlayerBoardData:SendBoardSet(callback)
  if nil ~= self.tbTmpSelectBoardList and nil ~= next(self.tbTmpSelectBoardList) then
    local sendBoardList = {}
    for _, v in pairs(self.tbTmpSelectBoardList) do
      if nil ~= v then
        table.insert(sendBoardList, v)
      end
    end
    local bChange = false
    if #sendBoardList ~= #self.tbSelectBoardList then
      bChange = true
    else
      for k, v in ipairs(sendBoardList) do
        if nil == self.tbSelectBoardList[k] or self.tbSelectBoardList[k] ~= v then
          bChange = true
          break
        end
      end
    end
    
    local function callbackFunc()
      local nSelectId = self:GetBoardPanelSelectId()
      for k, v in ipairs(self.tbSelectBoardList) do
        if v == nSelectId then
          self.nCurBoardIdx = k
          break
        end
      end
      if self.bRandomSwitched then
        self.bRandomSwitched = false
        self:TryRandomBoardIndex()
      end
      if nil ~= callback then
        callback()
      end
    end
    
    if bChange then
      local msgData = {Ids = sendBoardList}
      HttpNetHandler.SendMsg(NetMsgId.Id.player_board_set_req, msgData, nil, callbackFunc)
    else
      callbackFunc()
    end
  end
end

function PlayerBoardData:SetBoardSuccess()
  self.tbSelectBoardList = {}
  for _, v in pairs(self.tbTmpSelectBoardList) do
    if nil ~= v then
      table.insert(self.tbSelectBoardList, v)
    end
  end
  self:ResetBoardList()
  self:ResetBoardIndex()
end

function PlayerBoardData:SetBoardFail()
  self:ResetBoardList()
end

function PlayerBoardData:GetUsableBoardCharId()
  local curBoardData = self:GetCurBoardData()
  if curBoardData:GetType() == GameEnum.handbookType.SKIN then
    return curBoardData:GetCharId(), curBoardData:GetSkinId()
  end
  local tbBoardChar = {}
  for _, nId in ipairs(self.tbSelectBoardList) do
    local handbookData = PlayerHandbookData:GetHandbookDataById(nId)
    if handbookData:GetType() == GameEnum.handbookType.SKIN then
      table.insert(tbBoardChar, handbookData)
    end
  end
  if 0 < #tbBoardChar then
    local nRandomIndex = math.random(1, #tbBoardChar)
    local boardData = tbBoardChar[nRandomIndex]
    if boardData ~= nil then
      return boardData:GetCharId(), boardData:GetSkinId()
    end
  else
    local ownedChar = PlayerData.Char:GetDataForCharList()
    local tbAllChar = {}
    for _, v in pairs(ownedChar) do
      local mapCfg = ConfigTable.GetData_Character(v.nId)
      if mapCfg ~= nil and mapCfg.Visible then
        table.insert(tbAllChar, v)
      end
    end
    local nRandomIndex = math.random(1, #tbAllChar)
    local charData = tbAllChar[nRandomIndex]
    if charData ~= nil then
      return charData.nId, PlayerData.Char:GetCharUsedSkinId(charData.nId)
    end
  end
end

function PlayerBoardData:GetNPCDefaultSkinId(nNPCId)
  local tbNPCCfg = ConfigTable.GetData("BoardNPC", nNPCId)
  if nil == tbNPCCfg then
    printError("读取BoardNPC表格失败！！！NPCId = " .. nNPCId)
    return
  end
  return tbNPCCfg.DefaultSkinId
end

function PlayerBoardData:GetNPCUsingSkinId(nNPCId)
  return self:GetNPCDefaultSkinId(nNPCId)
end

function PlayerBoardData:ChooseBoardList()
  local tbHandBook = PlayerData.Handbook:GetAllHandbookData()
  local tbAllCharHandBook = {}
  for _, v in pairs(tbHandBook) do
    if v:GetType() == GameEnum.handbookType.SKIN and v:CheckUnlock() then
      table.insert(tbAllCharHandBook, v)
    end
  end
  local remaining = #tbAllCharHandBook
  local tbResult = {}
  for i = 1, math.min(remaining, max_select_count) do
    local index = math.random(1, remaining)
    table.insert(tbResult, tbAllCharHandBook[index]:GetId())
    tbAllCharHandBook[index] = tbAllCharHandBook[remaining]
    remaining = remaining - 1
  end
  local msgData = {Ids = tbResult}
  self.tbTmpSelectBoardList = tbResult
  
  local function callbackFunc()
    local nSelectId = self:GetBoardPanelSelectId()
    for k, v in ipairs(self.tbSelectBoardList) do
      if v == nSelectId then
        self.nCurBoardIdx = k
        break
      end
    end
  end
  
  HttpNetHandler.SendMsg(NetMsgId.Id.player_board_set_req, msgData, nil, callbackFunc)
end

function PlayerBoardData:InitData_BoardBGM()
  self.tbBGMLocalData = {Apply = false, Random = false}
  self.tbMyBGMList = {}
  self.tbBGMPlayOrder = {}
  self.nCurPlayBGMIdx = 0
  self.mapBGMData = {
    nId = 0,
    nBGMType = 0,
    sVoFile = "",
    nVoBegin = 0,
    nVoLoop = 0,
    nRemain = 0
  }
end

function PlayerBoardData:CacheBoardBGMData(MusicList, MusicInfo)
  self:LoadLocalData_BGMData()
  if type(MusicList) == "table" then
    for i, nBGM_Id in ipairs(MusicList) do
      if table.indexof(self.tbMyBGMList, nBGM_Id) <= 0 then
        table.insert(self.tbMyBGMList, nBGM_Id)
      end
    end
  end
  self:ArrangeBGMOrder()
  self:TempCacheMusicInfo(MusicInfo)
end

function PlayerBoardData:TempCacheMusicInfo(MusicInfo)
  if type(MusicInfo) ~= "number" then
    MusicInfo = 0
  end
  local nBGMId = self.tbMyBGMList[1]
  if type(nBGMId) ~= "number" then
    nBGMId = MusicInfo
    self.tbMyBGMList[1] = nBGMId
  end
  if nBGMId == 0 then
    WwiseAudioMgr.DiscUIBgm = ""
  else
    local mapCfg = ConfigTable.GetData("DiscIP", nBGMId)
    if mapCfg ~= nil then
      WwiseAudioMgr.DiscUIBgm = mapCfg.VoFile
    else
      WwiseAudioMgr.DiscUIBgm = ""
    end
  end
end

function PlayerBoardData:GetBGMDisc()
  return self.tbMyBGMList[1] or 0
end

function PlayerBoardData:Send_PlayerMusicSetReq(nBGMId, callback)
  local function success_Callback(_, mapMainData)
    self.tbMyBGMList[1] = nBGMId
    
    if nBGMId == 0 then
      WwiseAudioMgr.DiscUIBgm = ""
    else
      local mapCfg = ConfigTable.GetData("DiscIP", nBGMId)
      if mapCfg ~= nil then
        WwiseAudioMgr.DiscUIBgm = mapCfg.VoFile
      else
        WwiseAudioMgr.DiscUIBgm = ""
      end
    end
    callback()
  end
  
  HttpNetHandler.SendMsg(NetMsgId.Id.player_music_set_req, {
    MusicList = {nBGMId}
  }, nil, success_Callback)
end

function PlayerBoardData:LoadLocalData_BGMData()
  local sJson = LocalData.GetPlayerLocalData("BGMData")
  local tb = decodeJson(sJson)
  if type(tb) ~= "table" then
    return
  end
  local _bApply = tb.Apply
  if type(_bApply) == "boolean" then
    self.tbBGMLocalData.Apply = _bApply
  end
  local _bRandom = tb.Random
  if type(_bRandom) == "boolean" then
    self.tbBGMLocalData.Random = _bRandom
  end
end

function PlayerBoardData:SaveLocalData_BGMData()
  local sJson = RapidJson.encode(self.tbBGMLocalData)
  LocalData.SetPlayerLocalData("BGMData", sJson)
end

function PlayerBoardData:Get_BGMApplyToAll()
  return self.tbBGMLocalData.Apply == true
end

function PlayerBoardData:Set_BGMApplyToAll(bApply)
  if type(bApply) == "boolean" then
    self.tbBGMLocalData.Apply = bApply
    self:SaveLocalData_BGMData()
  end
end

function PlayerBoardData:Get_BGMRandom()
  return self.tbBGMLocalData.Random == true
end

function PlayerBoardData:Set_BGMRandom(bRandom)
  if type(bRandom) == "boolean" then
    self.tbBGMLocalData.Random = bRandom
    self:SaveLocalData_BGMData()
    self:ArrangeBGMOrder()
  end
end

function PlayerBoardData:ChangeMyBGMList(tbNew, callback)
  if type(tbNew) ~= "table" then
    return
  end
  if #tbNew <= 0 then
    return
  end
  
  local function successCallback()
    local n = #self.tbMyBGMList
    for i = n, 1, -1 do
      self.tbMyBGMList[i] = nil
    end
    for i, v in ipairs(tbNew) do
      table.insert(self.tbMyBGMList, v)
    end
    self:ArrangeBGMOrder()
    if type(callback) == "function" then
      callback()
    end
  end
  
  HttpNetHandler.SendMsg(NetMsgId.Id.player_music_set_req, {MusicList = tbNew}, nil, successCallback)
end

function PlayerBoardData:GetPlaying()
  return self.mapBGMData.nId
end

function PlayerBoardData:IsPlaying(nBGMId)
  return self.mapBGMData.nId == nBGMId
end

function PlayerBoardData:ArrangeBGMOrder()
  self.tbBGMPlayOrder = {}
  for i, nBGMId in ipairs(self.tbMyBGMList) do
    table.insert(self.tbBGMPlayOrder, nBGMId)
  end
  if self.tbBGMLocalData.Random == true then
    math.randomseed(os.time())
    shuffleTable(self.tbBGMPlayOrder)
  end
  local nIdx = table.indexof(self.tbBGMPlayOrder, self.mapBGMData.nId)
  if 0 < nIdx then
    self.nCurPlayBGMIdx = nIdx
  end
end

function PlayerBoardData:PlayMyList(nPanelId)
  do return end
  local tbPlayMyListPanelIds = {
    PanelId.MainView,
    PanelId.ChooseHomePageRolePanel,
    PanelId.MainViewDiscPanel
  }
  if table.indexof(tbPlayMyListPanelIds, nPanelId) > 0 then
    if self.BGM_Timer_Update == nil then
      self:OnBGMTimer_Done()
    end
  else
    self:StopMyList()
  end
end

function PlayerBoardData:SetBGMTimerCallback(objCtrl, func_update, func_done)
  self._BGM_Timer_CtrlObj = objCtrl
  self._BGM_Timer_Callback_Update = func_update
  self._BGM_Timer_Callback_Done = func_done
end

function PlayerBoardData:SetBGMTimer()
  if self.BGM_Timer_Update ~= nil then
    self.BGM_Timer_Update:Cancel()
    self.BGM_Timer_Update = nil
  end
  self.BGM_Timer_Update = TimerManager.Add(0, 0.034, self, self.OnBGMTimer_Update, true, true, false)
  if self.BGM_Timer_Done ~= nil then
    self.BGM_Timer_Done:Cancel()
    self.BGM_Timer_Done = nil
  end
  self.BGM_Timer_Done = TimerManager.Add(1, self.mapBGMData.nVoBegin + self.mapBGMData.nVoLoop, self, self.OnBGMTimer_Done, true, true, false)
end

function PlayerBoardData:OnBGMTimer_Update()
  local nSldV
  self.mapBGMData.nRemain = self.mapBGMData.nRemain - 0.034
  if self.mapBGMData.nRemain >= 0 then
    nSldV = (self.mapBGMData.nVoBegin + self.mapBGMData.nVoLoop - self.mapBGMData.nRemain) * 10
  else
    local nSum = math.abs(self.mapBGMData.nRemain)
    self.mapBGMData.nRemain = self.mapBGMData.nVoLoop - nSum
  end
  local nTxt = self.mapBGMData.nVoBegin + self.mapBGMData.nVoLoop - self.mapBGMData.nRemain
  if self._BGM_Timer_CtrlObj ~= nil and self._BGM_Timer_Callback_Update ~= nil then
    self._BGM_Timer_Callback_Update(self._BGM_Timer_CtrlObj, nTxt, nSldV)
  end
end

function PlayerBoardData:OnBGMTimer_Done()
  self.nCurPlayBGMIdx = self.nCurPlayBGMIdx + 1
  if self.nCurPlayBGMIdx > #self.tbBGMPlayOrder then
    self:ArrangeBGMOrder()
    self.nCurPlayBGMIdx = 1
  end
  local nBGMId = self.tbBGMPlayOrder[self.nCurPlayBGMIdx]
  if nBGMId == nil or nBGMId == 0 then
    nBGMId = ConfigTable.GetConfigNumber("DefaultBGMId")
  end
  local tbData = self:ParseData(nBGMId)
  if type(tbData) == "table" then
    self:SwitchMusic(tbData)
    self:SetBGMTimer()
    if self._BGM_Timer_CtrlObj ~= nil and self._BGM_Timer_Callback_Done ~= nil then
      self._BGM_Timer_Callback_Done(self._BGM_Timer_CtrlObj, nBGMId)
    end
    printLog(string.format("歌单(自选):id %d, type %d, sVoFile %s, time %f", self.mapBGMData.nId, self.mapBGMData.nBGMType, self.mapBGMData.sVoFile, self.mapBGMData.nRemain))
  else
    self:StopMyList()
  end
end

function PlayerBoardData:ParseData(nBGMId)
  local cfg = ConfigTable.GetData("MainScreenBGM", nBGMId)
  if cfg == nil then
    return nil
  end
  local tbData = {
    nId = nBGMId,
    nBGMType = cfg.BGMType,
    sVoFile = cfg.BGMVoFile,
    nVoBegin = cfg.VoBegin,
    nVoLoop = cfg.VoLoop,
    nRemain = 0
  }
  if cfg.BGMType == GameEnum.BGMType.Disc then
    cfg = ConfigTable.GetData("DiscIP", nBGMId)
    tbData.sVoFile = cfg.VoFile
    tbData.nVoBegin = cfg.VoBegin1
    tbData.nVoLoop = cfg.VoLoop1
  end
  tbData.nRemain = tbData.nVoBegin + tbData.nVoLoop
  return tbData
end

function PlayerBoardData:SwitchMusic(tbData)
  self:StopMusic()
  self.mapBGMData.nId = tbData.nId
  self.mapBGMData.nBGMType = tbData.nBGMType
  self.mapBGMData.sVoFile = tbData.sVoFile
  self.mapBGMData.nVoBegin = tbData.nVoBegin
  self.mapBGMData.nVoLoop = tbData.nVoLoop
  self.mapBGMData.nRemain = tbData.nRemain
  self:PlayMusic()
end

function PlayerBoardData:InsertMusic(nBGMId)
  if self.mapBGMData.nId == nBGMId then
    return
  end
  local tbData = self:ParseData(nBGMId)
  if type(tbData) == "table" then
    local nIndex = table.indexof(self.tbBGMPlayOrder, nBGMId)
    if 0 < nIndex then
      self.nCurPlayBGMIdx = nIndex
    end
    self:SwitchMusic(tbData)
    self:SetBGMTimer()
    if self._BGM_Timer_CtrlObj ~= nil and self._BGM_Timer_Callback_Done ~= nil then
      self._BGM_Timer_Callback_Done(self._BGM_Timer_CtrlObj, nBGMId)
    end
    printLog(string.format("歌单(插播):id %d, type %d, sVoFile %s, time %f", self.mapBGMData.nId, self.mapBGMData.nBGMType, self.mapBGMData.sVoFile, self.mapBGMData.nRemain))
  end
end

function PlayerBoardData:StopMyList()
  if self.BGM_Timer_Update ~= nil then
    self.BGM_Timer_Update:Cancel()
    self.BGM_Timer_Update = nil
    self:StopMusic()
    printLog("歌单(停止)")
  end
  if self.BGM_Timer_Done ~= nil then
    self.BGM_Timer_Done:Cancel()
    self.BGM_Timer_Done = nil
  end
end

function PlayerBoardData:PauseMyList()
  if self.BGM_Timer_Update ~= nil then
    self.BGM_Timer_Update:Pause(true)
    self:PauseMusic()
  end
  if self.BGM_Timer_Done ~= nil then
    self.BGM_Timer_Done:Pause(true)
  end
end

function PlayerBoardData:ResumeMyList()
  if self.BGM_Timer_Update ~= nil then
    self.BGM_Timer_Update:Pause(false)
    self:ResumeMusic()
  end
  if self.BGM_Timer_Done ~= nil then
    self.BGM_Timer_Done:Pause(false)
  end
end

function PlayerBoardData:PlayMusic()
  if self.mapBGMData.nBGMType == 0 then
    return
  end
  local sGroupName = "system"
  if self.mapBGMData.nBGMType == GameEnum.BGMType.Disc then
    sGroupName = "outfit"
    WwiseAudioMgr.DiscUIBgm = self.mapBGMData.sVoFile
  else
    WwiseAudioMgr.DiscUIBgm = ""
  end
  WwiseAudioMgr:SetState_Custom(sGroupName, self.mapBGMData.sVoFile)
end

function PlayerBoardData:StopMusic()
  self.mapBGMData.nId = 0
  self.mapBGMData.nBGMType = 0
end

function PlayerBoardData:PauseMusic()
  if self.mapBGMData.nBGMType == 0 then
    return
  end
  if self.mapBGMData.nBGMType == GameEnum.BGMType.Disc then
    WwiseAudioMgr:PostEvent("music_outfit_pause")
  else
    WwiseAudioMgr:PostEvent("music_pause")
  end
end

function PlayerBoardData:ResumeMusic()
  if self.mapBGMData.nBGMType == 0 then
    return
  end
  if self.mapBGMData.nBGMType == GameEnum.BGMType.Disc then
    WwiseAudioMgr:PostEvent("music_outfit_resume")
  else
    WwiseAudioMgr:PostEvent("music_resume")
  end
end

return PlayerBoardData

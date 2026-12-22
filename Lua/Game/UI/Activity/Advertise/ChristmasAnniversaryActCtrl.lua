local ChristmasAnniversaryActCtrl = class("ChristmasAnniversaryActCtrl", BaseCtrl)
local ClientManager = CS.ClientManager.Instance
ChristmasAnniversaryActCtrl._mapNodeConfig = {
  btnJump = {
    nCount = 4,
    sComponentName = "UIButton",
    callback = "OnBtnClick_Jump"
  },
  btnName = {
    nCount = 2,
    sComponentName = "UIButton",
    callback = "OnBtnClick_Name"
  },
  txtBtnSkin1 = {
    sComponentName = "TMP_Text",
    sLanguageId = "ChristmasAnniversary_SkinName_1"
  },
  txtBtnSkin2 = {
    sComponentName = "TMP_Text",
    sLanguageId = "ChristmasAnniversary_SkinName_2"
  },
  txtBtnChar = {nCount = 2, sComponentName = "TMP_Text"},
  txtBtnJump1 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Advertise_Skin_201018"
  },
  txtBtnJump2 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Advertise_Package_201018"
  },
  txtBtnJump3 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Advertise_Bonus_201018"
  },
  txtBtnJump4 = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Advertise_ChargeReset_201018"
  },
  txtDiscount = {
    sComponentName = "TMP_Text",
    sLanguageId = "Activity_Advertise_PackageDiscount_201018"
  },
  reddotMall = {}
}
ChristmasAnniversaryActCtrl._mapRedDotConfig = {
  [RedDotDefine.Mall_Page] = {
    sNodeName = "reddotMall",
    param = {
      AllEnum.MallToggle.Activity
    }
  }
}

function ChristmasAnniversaryActCtrl:InitActData(actData)
  self.actData = actData
  self.nActId = actData:GetActId()
  self.AdConfig = ConfigTable.GetData("AdControl", self.nActId)
  self:RefreshAct()
end

local tbCharId = {133}
local tbSkinId = {13304}

function ChristmasAnniversaryActCtrl:RefreshAct()
  local tbTxtChar = self._mapNode.txtBtnChar
  for i = 1, #tbCharId do
    local mapCharCfg = ConfigTable.GetData_Character(tbCharId[i])
    if mapCharCfg == nil then
      printError(string.format("Character表里找不到角色id：%d", tbCharId[i]))
    end
    NovaAPI.SetTMPText(tbTxtChar[i], mapCharCfg ~= nil and mapCharCfg.Name or "")
  end
end

function ChristmasAnniversaryActCtrl:OnBtnClick_Name(btn, nIndex)
  local function callback()
    EventManager.Hit(EventId.OpenPanel, PanelId.Mall, AllEnum.MallToggle.Skin)
  end
  
  EventManager.Hit(EventId.SetTransition, 5, callback)
end

function ChristmasAnniversaryActCtrl:OnBtnClick_Jump(btn, nIndex)
  local nEndTime = self.actData:GetActEndTime()
  local nCurTime = ClientManager.serverTimeStamp
  if nEndTime < nCurTime then
    return
  end
  local bPlayCond = self.actData:CheckActJumpCond(true)
  if not bPlayCond then
    return
  end
  
  local function callback()
    if nIndex == 1 then
      EventManager.Hit(EventId.OpenPanel, PanelId.Mall, AllEnum.MallToggle.Skin)
    elseif nIndex == 2 then
      EventManager.Hit(EventId.OpenPanel, PanelId.Mall, AllEnum.MallToggle.Package)
    elseif nIndex == 3 then
      EventManager.Hit(EventId.OpenPanel, PanelId.Mall, AllEnum.MallToggle.Activity)
    elseif nIndex == 4 then
      EventManager.Hit(EventId.OpenPanel, PanelId.Mall, AllEnum.MallToggle.Gem)
    end
  end
  
  EventManager.Hit(EventId.SetTransition, 5, callback)
end

return ChristmasAnniversaryActCtrl

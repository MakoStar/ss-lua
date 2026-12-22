local BasePanel = require("GameCore.UI.BasePanel")
local XmasSuspectStoryPanel = class("XmasSuspectStoryPanel", BasePanel)
local tbStory = {
  sPrefabPath = "ActivityStoryReview/20105/XmasSuspectStoryPanel.prefab",
  sCtrlName = "Game.UI.ActivityTheme.20105.Story.XmasSuspectStoryCtrl"
}
local tbReviewReward = {
  sPrefabPath = "ActivityStoryReview/ActivityStoryReceivePanel.prefab",
  sCtrlName = "Game.UI.ActivityStoryReview.ActivityStoryReceiveCtrl"
}

function XmasSuspectStoryPanel:Awake()
  self._tbDefine = self._tbParam[2] == true and {tbStory, tbReviewReward} or {tbStory}
end

return XmasSuspectStoryPanel

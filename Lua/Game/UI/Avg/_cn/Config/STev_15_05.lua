return {
  {
    cmd = "SetIntro",
    param = {
      "ep_mainline_001",
      "第五话",
      "罪证显现",
      "通过串联现场收集到的几处关键线索，你与小禾很快还原出了青叶与凶手的行动轨迹，却依旧无法锁定的凶手的身份。就在这时，你的无心之举，让一枚关键的脚印成功显现了出来……",
      0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "Linear",
      false,
      false,
      0.0,
      false,
      "default"
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      0.95,
      nil,
      0.0,
      nil,
      "none",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      1.0,
      nil,
      "none",
      "InOutQuint",
      3.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "rule_39",
      "InOutQuart",
      false,
      false,
      3.0,
      false,
      "default"
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_167",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_168",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_529",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {1.5}
  },
  {
    cmd = "SetBGM",
    param = {
      0,
      "music_avg_volume100_0s",
      0,
      "m174",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg3_100",
      "a",
      "003",
      "none",
      nil,
      nil,
      -0.4,
      1.8,
      nil,
      1.0,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_100",
      "a",
      nil,
      "none",
      nil,
      nil,
      -0.05,
      1.1,
      nil,
      0.0,
      1.0,
      "manbu2",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.5,
      true
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_100",
      "a",
      "029",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_077",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg3_100",
      "时间紧迫，搜证环节就到此为止吧。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -50.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_100",
      "a",
      nil,
      "none",
      nil,
      0.3,
      -0.1,
      1.2,
      nil,
      1.0,
      0.0,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      true,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "003",
      "none",
      nil,
      0.8,
      -0.1,
      1.2,
      nil,
      1.0,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      0.0,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "close",
      nil,
      0.5,
      -0.05,
      1.1,
      nil,
      0.0,
      1.0,
      "daintou",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutBack",
      0,
      0.0,
      false,
      0.8,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_236",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "嗯，应该也差不多了。线索已经收集了不少。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "018",
      "avg_emoji_star",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "而且，其中有一个线索反复出现了好几次——",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetChoiceBegin",
    param = {
      "STev_15_15_01",
      0,
      {
        0,
        0,
        0,
        0
      },
      {
        "是那个银色的亮粉吧",
        "夏洛克？",
        "答案是“会飞的留影机”",
        ""
      },
      1,
      0,
      "a",
      "002",
      "",
      "",
      {
        "",
        "",
        "",
        ""
      },
      "",
      {
        "",
        "",
        "",
        ""
      },
      {
        "",
        "",
        "",
        ""
      }
    }
  },
  {
    cmd = "SetChoiceJumpTo",
    param = {
      "STev_15_15_01",
      "1"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_flower",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou2",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "<size=80>没错没错！就是这个！</size>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      0.95,
      1.0,
      "stop",
      "OutQuint",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "none",
      nil,
      0.5,
      -0.3,
      1.55,
      nil,
      nil,
      nil,
      "stop",
      "none",
      "OutQuint",
      0,
      10.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "不愧是名侦探的助手！==W==魔<r=BOSS></r>王还真是可靠呢～。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutSine",
      0,
      12.0,
      false,
      0.3,
      true,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "avg_emoji_love",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutBack",
      0,
      -3.0,
      false,
      0.6,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetChoiceRollover",
    param = {
      "STev_15_15_01"
    }
  },
  {
    cmd = "SetChoiceJumpTo",
    param = {
      "STev_15_15_01",
      "2"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "嗯嗯~==W==到处都是可爱的夏洛克呢——==W==<size=80>才怪！</size>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "mood_1",
      "31",
      "OutCubic",
      1.0,
      false,
      "fade",
      0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_029",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Tiao",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "mood_2",
      "32",
      "OutQuint",
      1.0,
      false,
      "fade",
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "017",
      "none",
      nil,
      nil,
      -0.3,
      1.55,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutExpo",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      6,
      "none",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      0.95,
      1.0,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "024",
      "avg_emoji_resentful",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.7,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "真是的，我还以为魔<r=BOSS></r>王会和我想到一块去呢。==W==我想说的是那个银色的亮粉啦。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "015",
      "avg_emoji_sigh",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetChoiceRollover",
    param = {
      "STev_15_15_01"
    }
  },
  {
    cmd = "SetChoiceJumpTo",
    param = {
      "STev_15_15_01",
      "3"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "008",
      "avg_emoji_speechless",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "确实到处都有啦……==W==但那只是在拍摄我们的一举一动吧。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "013",
      "avg_emoji_sweaty",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "015",
      "none",
      nil,
      nil,
      -0.3,
      1.55,
      nil,
      nil,
      nil,
      "manbu2",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      0.95,
      1.0,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.5,
      true
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "我想说的是那个银色的亮粉。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetChoiceRollover",
    param = {
      "STev_15_15_01"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetChoiceEnd",
    param = {
      "STev_15_15_01"
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_006",
      0.35,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "none",
      nil,
      0.7,
      nil,
      nil,
      nil,
      nil,
      nil,
      "still",
      "none",
      "OutQuint",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "准确来说，是沾着亮粉的脚印——==W==其中有青叶留下的脚印，只要顺着继续追踪，就能还原她的行动路线。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_006",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "SetFilm",
    param = {
      0,
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      50.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "015",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.5,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1000.0,
      2.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1000.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_109",
      "a",
      "002",
      "none",
      nil,
      0.7,
      0.5,
      2.0,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      nil,
      0.5,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_reminiscence_loop",
      0,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      0.85,
      0.2,
      2.5,
      nil,
      1.0,
      0.0,
      "manbu_loop",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_094",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "029",
      "avg_emoji_speechless",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "从各个现场的痕迹来看，青叶醒来后，先是离开了这间休息室。==W==然后和我们一样，朝舞台的方向走去……==W==",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetChar",
    param = {
      1,
      0,
      "none",
      "avg1_109",
      "a",
      "002",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_fantasystage_auditorium_nobody",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1100.0,
      2.0,
      nil,
      nil,
      nil,
      0.3,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_109",
      "a",
      "002",
      "none",
      nil,
      0.35,
      0.3,
      2.5,
      nil,
      1.0,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_608",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      0.2,
      0.5,
      2.0,
      nil,
      0.0,
      1.0,
      "manbu2",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      0.7,
      false,
      0.0
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      0.05,
      0.6,
      1.7,
      nil,
      1.0,
      0.0,
      "manbu2",
      "none",
      "OutQuart",
      0,
      nil,
      true,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_072",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      0,
      "qstory_event_15_006",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "嗯，她径直去了舞台的西北角呢。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      0,
      "qstory_event_15_006",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "SetFilm",
    param = {
      1,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_reminiscence_loop",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.5,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.35,
      nil,
      nil,
      0.95,
      1.0,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      0.73,
      -0.48,
      1.8,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "009",
      "avg_emoji_speechless",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "难道说，是看到了什么东西吗……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "avg_emoji_attention",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "就是我们刚才调查过的——",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetChoiceBegin",
    param = {
      "STev_15_15_02",
      0,
      {
        0,
        0,
        0,
        0
      },
      {
        "架子鼓",
        "夏洛克玩偶",
        "",
        ""
      },
      1,
      0,
      "a",
      "002",
      "",
      "",
      {
        "",
        "",
        "",
        ""
      },
      "",
      {
        "",
        "",
        "",
        ""
      },
      {
        "",
        "",
        "",
        ""
      }
    }
  },
  {
    cmd = "SetChoiceJumpTo",
    param = {
      "STev_15_15_02",
      "1"
    }
  },
  {
    cmd = "SetStage",
    param = {
      2,
      0,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      3,
      "flavio_fantasystage",
      "0",
      "OutCubic",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      3,
      nil,
      nil,
      1700.0,
      200.0,
      2.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetBg",
    param = {
      3,
      "circle_light",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      3,
      nil,
      nil,
      nil,
      0.0,
      1.7,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "020",
      "avg_emoji_idea",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "她是偶像。打算在节目开始前检查音乐设备也不奇怪。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "021",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "这么说倒也没错……==W==可是舞台上也有其他乐器，她为什么偏偏要选架子鼓？",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "005",
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      3.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "024",
      "avg_emoji_speechless",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "架子鼓……或许存在某种特殊之处……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetStage",
    param = {
      2,
      1,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_010",
      0.275,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "023",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "029",
      "avg_emoji_exclamation",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "难道是夏洛克玩偶吗？",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_star",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "对，就是它了！==W==乐器旁边有个玩偶本来就很奇怪，而且这个夏洛克还会发声……==W==我猜，青叶应该是被它发出的声音给吸引过去了吧？",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "015",
      "avg_emoji_speechless",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "avg_emoji_symbol",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetChoiceRollover",
    param = {
      "STev_15_15_02"
    }
  },
  {
    cmd = "SetChoiceJumpTo",
    param = {
      "STev_15_15_02",
      "2"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_010",
      0.275,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "023",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "003",
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "按照小禾的思路继续倒推时间线的话——青叶醒来时，那个玩偶很可能就在发出声音了。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "002",
      "avg_emoji_attention",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "刚恢复意识、一头雾水的青叶，听到可疑声响后便起身前去确认。这样确实说得通。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetChoiceRollover",
    param = {
      "STev_15_15_02"
    }
  },
  {
    cmd = "SetChoiceEnd",
    param = {
      "STev_15_15_02"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "stop",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "真不愧是我的助手。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_077",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      0.0,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "那个玩偶是凶手设下的陷阱。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFilm",
    param = {
      0,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_fantasystage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      20.0,
      nil,
      1.1,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      2.0,
      false,
      0
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_010",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_reminiscence_loop",
      0,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "009",
      "avg_emoji_attention",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "舞台上非常开阔。==W==如果凶手打算从远处发动袭击的话，的确要比在休息室动手方便。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_133",
      "b",
      "002",
      "none",
      nil,
      0.87,
      -0.43,
      1.6,
      nil,
      1.0,
      0.0,
      0.0,
      false,
      0.7
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      0.83,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_moster_roared",
      0,
      0,
      7.0,
      nil,
      0.8,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_387",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_160",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "所以，埋伏在观众席的凶手先按响了玩偶，将青叶吸引出来，==W==然后又将发声玩偶丢向架子鼓——",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.2}
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_moster_roared",
      0,
      0,
      7.0,
      nil,
      0.8,
      0.5,
      true,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Tiao",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_099",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_dust_light",
      0,
      0,
      -12.0,
      -2.0,
      0.5,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_096",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      300.0,
      nil,
      1.2,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      0.9,
      -0.554,
      1.8,
      nil,
      nil,
      0.0,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_109",
      "a",
      "004",
      "none",
      nil,
      0.05,
      0.065,
      0.85,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "close",
      nil,
      0.15,
      0.08,
      0.8,
      nil,
      nil,
      1.0,
      "manbu2",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_608",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "003",
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "青叶被声音引到架子鼓旁边，发现玩偶，正要捡起来的时候……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      1.1,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -10.0,
      nil,
      1.09,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      0.83,
      -0.73,
      2.05,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      0.75,
      -0.7,
      2.0,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      0.5
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "circle_light",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      4.0,
      nil,
      0.0,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "Wait",
    param = {1.3}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_592",
      0.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_line_cen_lp_w",
      0,
      0,
      -7.0,
      nil,
      0.7,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -150.0,
      nil,
      1.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutQuint",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -600.0,
      nil,
      2.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutQuint",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      900.0,
      -50.0,
      1.8,
      nil,
      nil,
      nil,
      "none",
      "OutQuint",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "Wait",
    param = {0.2}
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_wind_magic",
      0,
      1,
      -7.0,
      nil,
      nil,
      0.0,
      false,
      false,
      90.0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "OutQuint",
      false,
      false,
      0.5,
      false,
      "default"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "就在这时，埋伏在观众席东南角的凶手，趁机发动了魔法！==W==这和我们在观众席发现的魔力残余就对上了。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_328",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      true,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      true,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "BG_Black",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "0",
      "Linear",
      false,
      false,
      0.0,
      false,
      "default"
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_reminiscence_loop",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_line_cen_lp_w",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      1.05,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "SetFilm",
    param = {
      1,
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.95,
      1.0,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "close",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_attention",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "zuochupeng",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_019",
      0.3,
      nil,
      1.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_077",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "003",
      "close",
      "diantou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "而且，发现魔力残余的地方，也没有发现任何沾着亮粉的脚印。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "029",
      "avg_emoji_idea",
      "diantou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "这又恰恰印证了我们之前的猜测——凶手是在“杀害”了青叶之后才返回休息室的。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_019",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "021",
      "avg_emoji_speechless",
      nil,
      0.5,
      -0.2,
      1.4,
      nil,
      nil,
      nil,
      "manbu2",
      "none",
      "OutCubic",
      0,
      7.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_608",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "不过啊……==W==光是这样的话，还有说不通的地方。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {cmd = "SetGoOn"},
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "close",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "006",
      "close",
      nil,
      0.85,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      3.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg3_1343",
      "a",
      "002",
      "none",
      2,
      0.0,
      -2.13,
      2.0,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_1343",
      "a",
      nil,
      "none",
      nil,
      nil,
      -1.93,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg4_107",
      "a",
      "002",
      "none",
      3,
      0.0,
      2.31,
      2.0,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg4_107",
      "a",
      nil,
      "none",
      nil,
      nil,
      2.11,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "story_event_15_002",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      50.0,
      nil,
      1.05,
      0.3,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      20.0,
      false,
      0
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "如果凶手是从青叶背后发射魔法，青叶应该会面朝下倒下才对吧？==W==可是青叶是仰面倒下的。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.7,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_006",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "024",
      "avg_emoji_vexation",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "而且，青叶的脚印里也有转身的痕迹。这里似乎有点奇怪啊。嗯……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_006",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_1343",
      "a",
      nil,
      "none",
      nil,
      nil,
      -2.13,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg4_107",
      "a",
      nil,
      "none",
      nil,
      nil,
      2.31,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      1.1,
      nil,
      nil,
      0.95,
      0.3,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      0.5,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      1,
      "020",
      "avg_emoji_think",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "确实很奇怪。青叶当时已经发现凶手了吗？==W==这样想是最自然的，可她为什么会发现？是凶手主动暴露的，还是说——",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      1,
      "009",
      "avg_emoji_question",
      "diantou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_idea",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "啊！我知道了！是那个“镜子”！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "012",
      "avg_emoji_question",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "镜子？",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "018",
      "close",
      nil,
      0.7,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_008",
      0.3,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "就是魔<r=BOSS></r>王说的，像手机屏幕一样的神器。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "avg_emoji_star",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "青叶一定是透过“镜子”看到了凶手的身影。但是等她转过身来已经为时已晚，对方的魔法直接正面击中了她。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_008",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "none",
      nil,
      0.5,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "025",
      "avg_emoji_shock",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "……原来如此。==W==很精彩的推理，小禾！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      0,
      "013",
      "avg_emoji_happy",
      "daintou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "GetEvidence",
    param = {"Ee1524", false}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "哼哼，这样一来青叶和凶手的行动路线，就都被我们推出来了。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "009",
      "avg_emoji_speechless",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "不过，现在高兴还太早……==W==现场除了微弱的魔力残余之外，凶手没有留下其他任何痕迹。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      0,
      "021",
      "avg_emoji_sigh",
      "diantou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "013",
      "avg_emoji_awkward",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "唔……确实，光知道行动路线，还没法确定谁是凶手。==W==要是凶手多少留下点脚印就好了……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "024",
      "avg_emoji_resentful",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "tiao2",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetBGM",
    param = {
      1,
      "music_avg_volume100_0s",
      0,
      "",
      "2000ms",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_148",
      0.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "AvgStageEffect_fade_right",
      "OutCubic",
      true,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "SetCameraAperture",
    param = {true}
  },
  {
    cmd = "Wait",
    param = {0.001}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      1.1,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "tower_common_xmas",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_109",
      "a",
      "002",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      nil,
      0.3,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "AvgStageEffect_fade_left",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "SetBGM",
    param = {
      0,
      "music_avg_volume100_0s",
      0,
      "m99",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "005",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_109",
      "哎呀呀，我们的小侦探似乎陷入了僵局呢。==W==不过老实说，她急得唔唔叫的样子，真是又可怜又可爱呀~",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "007",
      "avg_emoji_love",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      -3.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "002",
      "none",
      nil,
      nil,
      -0.12,
      1.15,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_109",
      "屏幕前的大家，如果有思路的话，也欢迎在直播间留言，==W==一起帮帮——",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "009",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "010",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_109",
      "帮——",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetBGM",
    param = {
      2,
      "music_avg_volume100_0s",
      0,
      "",
      "4000ms",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      nil,
      -0.18,
      1.25,
      nil,
      nil,
      nil,
      "none",
      "none",
      "InOutCubic",
      0,
      nil,
      false,
      5.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      0.8,
      1.0,
      "none",
      "InOutCubic",
      5.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      3.0,
      nil,
      1.0,
      nil,
      nil,
      "none",
      "InOutCubic",
      5.0,
      false,
      1
    }
  },
  {
    cmd = "Wait",
    param = {1.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "JingTouYaoHuang",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_noise",
      0,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_525",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.5====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#00><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#08><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#10><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#18><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#20><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#28><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#30><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#38><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#08><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#40><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#10><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#48><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#18><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#50><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#20><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#58><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#28><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#60><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#30><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#68><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#38><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#08><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#70><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#40><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#10><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#78><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#48><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#18><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#80><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#50><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#20><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#88><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#58><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#28><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#90><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#60><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#30><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#98><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#68><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#38><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#08><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#A0><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#70><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#40><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#10><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#A8><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#78><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#48><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#18><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#B0><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#80><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#50><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#20><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#B8><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#88><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#58><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#28><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#C0><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#90><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#60><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#30><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#C8><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#98><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#68><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#38><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#08><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#D0><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#A0><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#70><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#40><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#10><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#D8><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#A8><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#78><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#48><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#18><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#E0><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#B0><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#80><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#50><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#20><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#E8><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#B8><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#88><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#58><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#28><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#F0><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#C0><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#90><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#60><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#30><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#F8><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#C8><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#98><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#68><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#38><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#D0><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#A0><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#70><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#40><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#D8><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#A8><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#78><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#48><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#E0><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#B0><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#80><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#50><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#E8><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#B8><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#88><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#58><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#F0><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#C0><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#90><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#60><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#F8><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#C8><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#98><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#68><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#D0><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#A0><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#70><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#D8><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#A8><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#78><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#E0><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#B0><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#80><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#E8><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#B8><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#88><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#F0><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#C0><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#90><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#F8><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#C8><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#98><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#F0><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#D0><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#A0><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#F8><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#D8><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#A8><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#E0><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#B0><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#E8><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#B8><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#F0><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#C0><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#F8><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#C8><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#D0><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#D8><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#E0><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#E8><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#F0><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#F8><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "_NOT_IN_LOG_==A0.5====Off==<margin-left=9em><align=left><size=100>帮——</size>                                             <size=20>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>帮——</size>                                  帮——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>帮——</size>                                      <size=40>帮——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>帮——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>帮——</size></align></margin>==RT==<alpha=#FF><margin-right=4em><align=right><size=30>帮——</size>                                          <size=120>帮——</size></align></margin>",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      -400.0,
      2.0,
      nil,
      nil,
      nil,
      "zhenjing",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "27",
      "OutCubic",
      false,
      false,
      0.7,
      false,
      "default"
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_282",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_525_stop",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {1.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      1.0,
      0.0,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      1.1,
      nil,
      nil,
      nil,
      "stop",
      "OutCubic",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "006",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_387",
      0.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_noise",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetBGM",
    param = {
      3,
      "music_avg_volume100_0s",
      0,
      "",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "27",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "005",
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_109",
      "咦？抱歉抱歉。==W==演播厅这边的信号传输似乎出了点问题~",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "007",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      -3.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutQuart",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      0.65,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg3_240",
      "a",
      "005",
      "none",
      2,
      0.2,
      nil,
      nil,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_240",
      "a",
      nil,
      "none",
      nil,
      0.3,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_240",
      "a",
      nil,
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg3_240",
      "那么，我们还是把画面切回现场吧。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_148",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBGM",
    param = {
      1,
      "music_avg_volume100_0s",
      0,
      "",
      "2000ms",
      0.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "AvgStageEffect_fade_left",
      "OutCubic",
      true,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "SetCameraAperture",
    param = {false}
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg3_1311",
      "c",
      "009",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "AvgStageEffect_fade_right",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "SetBGM",
    param = {
      0,
      "music_avg_volume100_0s",
      0,
      "m42",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_1311",
      "c",
      "029",
      "avg_emoji_attention",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg3_100",
      "现在最有可能留下凶手痕迹的地方，就是脚下的短绒地毯了。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_1311",
      "c",
      nil,
      "none",
      nil,
      nil,
      -0.4,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "InBack",
      0,
      nil,
      false,
      0.75,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_061",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.4}
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "28_down",
      "OutQuint",
      true,
      false,
      0.7,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1100.0,
      2.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "28_up",
      "OutCubic",
      false,
      false,
      0.7,
      false,
      "default"
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1150.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutBack",
      0.7,
      false,
      0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_110",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      7,
      0,
      "010",
      "avg_emoji_sigh",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "眼下也没有别的线索，就只能更仔细地找一遍了——",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_powder_lp",
      0,
      0,
      nil,
      nil,
      2.0,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.5,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "025",
      "avg_emoji_shock",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "糟糕，扬起的亮粉飘进鼻子里了……好痒……",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetBGM",
    param = {
      4,
      "music_avg_volume35_3s",
      0,
      "",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_251",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "loopHeng",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "016",
      "close",
      "lengzhan2",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "啊——啊——",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      0,
      nil,
      nil,
      nil,
      "avg1_166",
      "b",
      "023",
      "avg_emoji_question",
      4,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      true,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "魔、魔<r=BOSS></r>王？",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "SetBGM",
    param = {
      1,
      "music_avg_volume100_0s",
      0,
      "",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Zhong",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "010",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetCharHead",
    param = {
      1,
      0,
      nil,
      nil,
      nil,
      "avg1_166",
      "a",
      "002",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_powder_lp",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_powder_blow",
      0,
      0,
      nil,
      nil,
      2.0,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      0,
      "Zhong",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "007",
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "阿嚏！！！！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      1,
      nil,
      nil,
      nil,
      "avg1_166",
      "b",
      "010",
      "avg_emoji_flurry",
      3,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      true,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "哇啊？！好响亮的喷嚏，吓我一大跳。==W==你没事吧……？",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "011",
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_112",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "021",
      "close",
      "niunie",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "嗯，没事。只是扬起来的亮粉进了鼻子。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "020",
      "avg_emoji_think",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "不过这一喷嚏下去，更多亮粉被吹飞了……",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      1,
      1,
      nil,
      nil,
      nil,
      "avg1_166",
      "a",
      "002",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.2,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.95,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_bling",
      0,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_605",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "012",
      "avg_emoji_attention",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "嗯？地板上的亮粉都被我的喷嚏吹飞了，剩下的是——",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      0,
      nil,
      nil,
      nil,
      "avg1_166",
      "b",
      "022",
      "avg_emoji_symbol",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      true,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "close",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetBGM",
    param = {
      0,
      "music_avg_volume100_0s",
      0,
      "m74",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "这是……脚印！！==W==地毯上，浮现出了亮晶晶的脚印！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_112",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "huanxin",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "009",
      "avg_emoji_speechless",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "短绒地毯即使被踩到，绒毛也会很快恢复原状，所以不会留下脚印……",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "004",
      "avg_emoji_exclamation",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "但是，撒在上面的亮粉不一样。被踩过的亮粉会陷进绒毛深处，留下痕迹。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "012",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "也就是说，只要把表面的亮粉吹走，脚印就会显现出来！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "013",
      "avg_emoji_star",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "没错。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      1,
      0,
      nil,
      nil,
      nil,
      "avg1_166",
      "a",
      "002",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      true,
      nil
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_bling",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1050.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      100.0,
      1.1,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "002",
      "none",
      nil,
      nil,
      -0.07,
      nil,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "018",
      "avg_emoji_idea",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "嘿嘿，我想到了一个办法~==W==只要我们多扇扇风，说不定就能找到凶手的脚印了！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      5.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "013",
      "avg_emoji_happy",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "好主意。先用手扇扇看吧。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "none",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      50.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      -1000.0,
      1.8,
      nil,
      nil,
      nil,
      1.0,
      "stop",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.001,
      "none",
      "OutCubic",
      2.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -50.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      20.0,
      false,
      0
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_372",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "021",
      "avg_emoji_speechless",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg3_100",
      "……不行。完全没效果。风力太弱了。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "none",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_047",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "那我用外套扇扇看！交给我吧～。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_pollen_2",
      0,
      0,
      nil,
      -5.0,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_235",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_372",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      7,
      0,
      "025",
      "avg_emoji_shock",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "停停停——这下风力又太大了，连陷进去的亮粉都被扬起来了。==W==咳咳咳……==W==那里刚刚本来还有一枚脚印来着的。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_146",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      0,
      "016",
      "none",
      "lengzhan2",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.7}
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_059",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "唔……那还是魔<r=BOSS></r>王来扇吧，风力既不能太大也不能太小。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      1000.0,
      450.0,
      1.7,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.001,
      "none",
      "OutCubic",
      2.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      950.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      20.0,
      false,
      0
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_077",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "003",
      "close",
      "diantou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "嗯，小禾在旁边帮我盯着地上的脚印就好。==W==要开始咯——我扇……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      0,
      "026",
      "avg_emoji_exclamation",
      "jushou0",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_372",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_055",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "太弱太弱，再用点力……==W==啊，等一下！这次又太用力了！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_372",
      0.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_pollen_2",
      0,
      0,
      13.0,
      -3.0,
      0.8,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      6,
      "Xiao",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      100.0,
      1.1,
      nil,
      nil,
      0.95,
      0.3,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "021",
      "none",
      nil,
      0.5,
      -0.1,
      nil,
      nil,
      nil,
      0.0,
      "none",
      "none",
      "Linear",
      0,
      0.0,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      7,
      0,
      "010",
      "avg_emoji_sigh",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "可恶……又把脚印弄没了……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_idea",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "jushou0",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_236",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.08,
      nil,
      nil,
      0.95,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "none",
      nil,
      nil,
      -0.17,
      1.3,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "看来必须要像刚才那个喷嚏一样，风力刚刚好才行。==W==也就是说，魔<r=BOSS></r>王，再打一次喷嚏！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      5.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "011",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "021",
      "avg_emoji_vexation",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "抱歉，大概是鼻子已经适应了，现在一个都打不出来了……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "009",
      "avg_emoji_love",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "诶，真麻烦~==W==那就交给小禾吧——",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.9,
      1.0,
      "none",
      "OutCubic",
      0.7,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_happy",
      nil,
      0.4,
      -0.6,
      2.0,
      nil,
      0.1,
      nil,
      "daintou",
      "none",
      "OutCubic",
      0,
      7.0,
      false,
      1.0,
      false,
      0.1
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      1.0,
      0.01,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "none",
      nil,
      0.45,
      -1.35,
      2.5,
      nil,
      0.7,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      5.0,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_020",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "lengzhanLP",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "loopHeng",
      "Linear",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "我挠~",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_146",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      7,
      "Xiao",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "010",
      "close",
      "lengzhanLP",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "小、小禾，住手，==W==呜、唔～～啊～～～～……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_112",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "007",
      "none",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "009",
      "avg_emoji_music",
      nil,
      0.65,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      -5.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "我挠，我挠，我挠挠~~~<size=60>♪</size>",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      5.0,
      nil,
      1.0,
      nil,
      1.0,
      "none",
      "OutCubic",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Zhong",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      7,
      "Xiao",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "007",
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "<size=50>阿嚏！阿嚏！</size>==W==<size=45>阿嚏！</size>==W==阿嚏！阿嚏！阿嚏！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      7,
      "Xiao",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Zhong",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "OutQuint",
      false,
      false,
      0.3,
      false,
      "default"
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      7,
      "Zhong",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "0",
      "OutQuart",
      false,
      false,
      1.0,
      false,
      "default"
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      nil,
      0.0,
      "none",
      "OutCubic",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      0.3,
      "stop",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_happy",
      nil,
      0.5,
      -0.14,
      1.2,
      nil,
      0.0,
      nil,
      "daintou",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      0.001
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_020_stop",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "哦哦，第三次喷嚏的强度刚刚好！！==W==好——记住这个感觉！接下来就用那个强度扇风！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_star",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_148",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "AvgStageEffect_fade_right",
      "OutCubic",
      true,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "Wait",
    param = {0.01}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      1.05,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_fantasystage_auditorium_nobody",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "AvgStageEffect_fade_left",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Zhong",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      0,
      nil,
      nil,
      nil,
      "avg1_168",
      "a",
      "006",
      "avg_emoji_sweaty",
      4,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_168",
      "休息室里的喷嚏声此起彼伏啊……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      2,
      nil,
      nil,
      nil,
      "avg1_125",
      "d",
      "003",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      nil,
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_125",
      "魔<r=BOSS></r>王和小禾，似乎玩得很开心呢。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "010",
      "avg_emoji_symbol",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "jushou0",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_168",
      "咦？==SEX1==们在玩游戏吗？！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      1,
      nil,
      nil,
      nil,
      "avg1_133",
      "f",
      "028",
      "avg_emoji_shy",
      2,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_133",
      "真是的，==SEX1==们两个到底在干嘛啊。==W==剩下的时间明明已经不多了……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "029",
      "avg_emoji_sigh",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_148",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "AvgStageEffect_fade_left",
      "OutCubic",
      true,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "Wait",
    param = {0.01}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "005",
      "none",
      nil,
      nil,
      -0.05,
      1.1,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "AvgStageEffect_fade_right",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetBGM",
    param = {
      1,
      "music_avg_volume100_0s",
      0,
      "",
      "4000ms",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "魔<r=BOSS></r>王，快过来！可疑的脚印浮现出来了！！",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.15,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.075,
      nil,
      nil,
      0.95,
      0.3,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "024",
      "none",
      nil,
      0.65,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "GetEvidence",
    param = {"Ee1516", false}
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_021",
      0.33,
      nil,
      0.3,
      true
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_speechless",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "门口发现的这几枚脚印都是冲着休息室外的……==W==但只有这一枚，方向是反的。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "close",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "009",
      "avg_emoji_idea",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "应该是凶手留下的脚印。==W==可惜看不清鞋底的花纹，没法确定具体是哪双鞋留下的……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_100",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      0,
      "012",
      "none",
      "niunie",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "不过轮廓和尺寸很清楚，只要和大家的鞋对比，应该就能缩小嫌疑人的范围！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_021",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      0.5,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "017",
      "avg_emoji_star",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "是啊，马上把大家叫来吧。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_076",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.08,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "rule_39",
      "InOutCubic",
      true,
      false,
      1.5,
      true,
      "default"
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_166",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.1,
      nil,
      0.97,
      0.7,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      0.97,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_168",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_529",
      0.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "rule_39",
      "InOutCubic",
      false,
      false,
      1.5,
      true,
      "default"
    }
  },
  {
    cmd = "SetBGM",
    param = {
      0,
      "music_avg_volume100_0s",
      0,
      "m184",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_133",
      "f",
      "016",
      "none",
      nil,
      0.15,
      -0.5,
      1.8,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      0.3,
      -0.4,
      1.6,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "avg_emoji_question",
      1,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_133",
      "小禾，有找到什么有力的线索吗？",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.01,
      "none",
      "Linear",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_168",
      "a",
      "004",
      "none",
      3,
      0.78,
      -0.25,
      1.3,
      nil,
      1.0,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      0.68,
      -0.15,
      1.1,
      nil,
      0.0,
      1.0,
      "manbu2",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      1,
      nil,
      nil,
      nil,
      nil,
      0.2,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_608",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "010",
      "avg_emoji_symbol",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_168",
      "咦？这间休息室……怎么突然变得闪闪发亮了？",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      50.0,
      1.15,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      -25.0,
      1.05,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "002",
      "none",
      nil,
      0.1,
      -0.6,
      2.0,
      nil,
      0.7,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      0.73,
      -0.17,
      1.15,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "013",
      "none",
      3,
      0.65,
      -0.15,
      1.1,
      nil,
      nil,
      0.0,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      0.58,
      -0.15,
      1.1,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutQuint",
      0,
      15.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "010",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "stop",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "jushou0",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "啊、啊哈哈哈～==W==是错觉，错觉啦，嗯。==W==爱歌的错觉～",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "006",
      "none",
      nil,
      0.6,
      -0.2,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      13.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "008",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_077",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "008",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.7,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "015",
      "avg_emoji_think",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "小禾那家伙，正在偷偷确认爱歌的鞋码……==W==不过看她的表情，似乎不对。爱歌的嫌疑应该已经可以排除了。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "024",
      "avg_emoji_sigh",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      1.05,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      1.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      0.65,
      -0.1,
      1.0,
      nil,
      1.0,
      0.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      0.55,
      -0.1,
      0.95,
      nil,
      1.0,
      0.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      0.35,
      -0.15,
      1.2,
      nil,
      0.0,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_125",
      "d",
      "002",
      "none",
      nil,
      0.9,
      -0.6,
      2.0,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      nil,
      "none",
      nil,
      0.7,
      -0.12,
      1.15,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "012",
      "avg_emoji_attention",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "然后是，夏花和苍兰……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      50.0,
      nil,
      nil,
      0.3,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetStage",
    param = {
      4,
      0,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      5,
      "mood_1",
      "0",
      "OutCubic",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      5,
      "none",
      "avg1_1994",
      "f",
      "002",
      "none",
      nil,
      0.3,
      1.15,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      5,
      "none",
      "avg1_1212",
      "d",
      "002",
      "none",
      nil,
      0.65,
      1.15,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "025",
      "avg_emoji_shock",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "糟了，她们两个的鞋码几乎一样！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetStage",
    param = {
      4,
      1,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      1.0,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.95,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "009",
      "avg_emoji_attention",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_133",
      "好像感觉到了魔<r=BOSS></r>王的视线……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      "014",
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_125",
      "有什么在意的事吗？",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_1994",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      true,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_1212",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      true,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "013",
      "avg_emoji_flurry",
      "niunie",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "没、没有，没什么……",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      1,
      "010",
      "avg_emoji_sigh",
      "JuGong",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "好险好险。差点就露馅了……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_202",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_387",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_188",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "004",
      "none",
      nil,
      nil,
      -0.15,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      "017",
      "none",
      nil,
      nil,
      -0.12,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      -100.0,
      1.05,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -50.0,
      50.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      0.6,
      -0.2,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      nil,
      "none",
      nil,
      0.8,
      -0.2,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      3,
      -100.0,
      100.0,
      nil,
      "avg1_109",
      "a",
      "007",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "close",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_277",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_109",
      "叮咚嗙砰~==W== 各位请注意~搜证时间只剩最后三分钟了哦！==W==请抓紧时间，请抓紧时间！",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "005",
      "avg_emoji_flower",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      1,
      3,
      nil,
      nil,
      nil,
      "avg1_109",
      "a",
      "002",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_387",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_188_stop",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      0.35,
      -0.15,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      nil,
      "none",
      nil,
      0.7,
      -0.12,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "003",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      "006",
      "avg_emoji_vexation",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_125",
      "时间到了。得先找个地方藏身才行……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.15,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      0.95,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "004",
      "none",
      nil,
      0.1,
      -0.6,
      2.0,
      nil,
      0.5,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      "014",
      "none",
      nil,
      0.95,
      -0.6,
      1.95,
      nil,
      0.5,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "Wait",
    param = {0.2}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "008",
      "none",
      4,
      0.6,
      0.05,
      0.8,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "016",
      "none",
      3,
      0.47,
      0.0,
      1.0,
      nil,
      0.0,
      nil,
      "none",
      "none",
      "Linear",
      0,
      0.0,
      false,
      0.0,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      0.63,
      0.02,
      0.9,
      nil,
      0.5,
      1.0,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_exclamation",
      nil,
      0.45,
      -0.07,
      1.1,
      nil,
      0.0,
      1.0,
      "Tiao",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "等一下！",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.7,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "circle_light",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      3.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "008",
      "avg_emoji_speechless",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "怎、怎么办。现在如果不下结论，又有人会……",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "SetMajorChoice",
    param = {
      1,
      "",
      0,
      "",
      "展开一场测试",
      "",
      "Ee1532",
      1,
      "",
      2,
      "",
      "隐藏调查结果",
      "",
      "Ee1533",
      0,
      "",
      0,
      "",
      "",
      "",
      "",
      0,
      "b",
      "021",
      "none",
      "",
      "",
      "",
      0,
      "",
      "",
      "",
      "",
      0,
      "avg1_166",
      1
    }
  },
  {
    cmd = "SetMajorChoiceJumpTo",
    param = {1, 1}
  },
  {
    cmd = "Clear",
    param = {
      true,
      0.0,
      false,
      true
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "Linear",
      false,
      false,
      0.0,
      false,
      "default"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "Wait",
    param = {0.001}
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "circle_light",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      3.0,
      nil,
      1.0,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      0.7,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "021",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "0",
      "Linear",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "哼，就算分辨不出来脚印尺寸，也难不倒名侦探小禾！",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "mood_2",
      "30",
      "OutCubic",
      1.0,
      false,
      "fade",
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "017",
      "none",
      nil,
      nil,
      -0.1,
      1.2,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "而且，这枚脚印透露出的信息，可不只是尺寸而已。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMajorChoiceRollover",
    param = {1}
  },
  {
    cmd = "SetMajorChoiceJumpTo",
    param = {1, 2}
  },
  {
    cmd = "Clear",
    param = {
      true,
      0.0,
      false,
      true
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "Linear",
      false,
      false,
      0.0,
      false,
      "default"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "Wait",
    param = {0.001}
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "circle_light",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      3.0,
      nil,
      1.0,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      0.7,
      0.001,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "021",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "0",
      "Linear",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "008",
      "avg_emoji_vexation",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "如果没有确凿的把握，还是别随便打草惊蛇了。",
      1,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.075,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "OutCubic",
      1.5,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_133",
      "f",
      "004",
      "none",
      nil,
      0.15,
      -0.575,
      1.95,
      nil,
      0.5,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      0.1,
      -0.6,
      2.0,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_125",
      "d",
      "002",
      "none",
      nil,
      0.9,
      -0.575,
      1.9,
      nil,
      0.5,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      nil,
      "none",
      nil,
      0.95,
      -0.6,
      1.95,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_168",
      "a",
      "004",
      "none",
      5,
      0.62,
      0.01,
      0.925,
      nil,
      0.5,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      0.63,
      0.02,
      0.9,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "avg_emoji_sigh",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "还是再观察一个回合吧。",
      0,
      "",
      false,
      "",
      "",
      ""
    }
  },
  {
    cmd = "SetMajorChoiceRollover",
    param = {1}
  },
  {
    cmd = "SetMajorChoiceEnd",
    param = {1}
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetBGM",
    param = {
      1,
      "music_avg_volume100_0s",
      1,
      "",
      "4000ms",
      2.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "Linear",
      false,
      false,
      2.0,
      true,
      "default"
    }
  },
  {
    cmd = "Wait",
    param = {2.0}
  },
  {cmd = "End"}
}

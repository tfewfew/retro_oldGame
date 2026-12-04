"use strict";

const catalog = [
  {
    label: "仙剑奇侠传",
    games: [
      {
        id: "pal1", title: "仙剑奇侠传", track: "云谷鹤峰", anchor: "61% 42%",
        image: { kind: "游戏片头", source: "本地 fbp.mkf 0x26 · 片头山水画面" },
        audio: { source: "本地 midi.mkf 第 5 段 · MIDI 转录" },
      },
      {
        id: "pal2", title: "仙剑奇侠传二", track: "余情幽梦（水晶版）", anchor: "65% 50%",
        image: { kind: "发行方游戏截图", source: "Steam 官方商店截图", url: "https://store.steampowered.com/app/1538460/" },
        audio: { source: "本地游戏库 Music/Xian024.mp3" },
      },
      {
        id: "pal3", title: "仙剑奇侠传三", track: "御剑江湖（官方主题曲试听）", anchor: "60% 40%",
        image: { kind: "发行方游戏截图", source: "Steam 官方商店截图", url: "https://store.steampowered.com/app/1536070/" },
        audio: { source: "大宇《仙剑·梦圆集》主题曲版本试听", url: "https://music.apple.com/us/album/1743237536?i=1743237539" },
      },
      {
        id: "new_pal", title: "新仙剑奇侠传", track: "云谷鹤峰（重制版）", anchor: "67% 43%",
        image: { kind: "游戏过场", source: "本机 Winlator 运行截图" },
        audio: { source: "本地游戏库 Music/M001_1.mp3" },
      },
    ],
  },
  {
    label: "轩辕剑",
    games: [
      {
        id: "swd1", title: "轩辕剑壹", track: "轩辕传奇（官方原声试听）", anchor: "60% 48%",
        image: { kind: "游戏片头", source: "本机 DOSBox 运行截图" },
        audio: { source: "大宇《轩辕剑壹、贰合辑》原声试听", url: "https://music.apple.com/us/album/1499316167?i=1499316168" },
      },
      {
        id: "swd2", title: "轩辕剑贰", track: "剑的传说（官方原声试听）", anchor: "58% 42%",
        image: { kind: "游戏标题画面", source: "本机 DOSBox 黄金纪念版截图" },
        audio: { source: "大宇《轩辕剑壹、贰合辑》原声试听", url: "https://music.apple.com/us/album/1499316167?i=1499316398" },
      },
      {
        id: "swd3", title: "轩辕剑叁 云和山的彼端", track: "水都威尼斯", anchor: "63% 46%",
        image: { kind: "发行方游戏截图", source: "Steam 官方商店截图", url: "https://store.steampowered.com/app/1638230/" },
        audio: { source: "本地游戏库 Music/Map_Eu02.mp3" },
      },
      {
        id: "tianzhihen", title: "轩辕剑叁外传 天之痕", track: "三个人的时光", anchor: "60% 36%",
        image: { kind: "游戏标题画面", source: "本机 ARM64 运行器截图" },
        audio: { source: "本地游戏库 OBB 内 Music/scar21.mp3" },
      },
    ],
  },
  {
    label: "新绝代双骄",
    games: [
      {
        id: "twin_heroes", title: "新绝代双骄 一代", track: "游戏原声 · Tth01", anchor: "60% 42%",
        image: { kind: "游戏标题画面", source: "本机 Winlator 运行截图" },
        audio: { source: "本地游戏库 Music/Tth01.mp3" },
      },
      {
        id: "twin_heroes_2", title: "新绝代双骄贰", track: "游戏原声 · TTH2-01", anchor: "62% 43%",
        image: { kind: "游戏标题画面", source: "本机 Winlator 运行截图" },
        audio: { source: "本地游戏库 Music/TTH2-01.wav" },
      },
      {
        id: "twin_heroes_3", title: "新绝代双骄叁", track: "游戏原声 · 01music", anchor: "67% 44%",
        image: { kind: "实机剧情画面", source: "本机 Winlator 本篇剧情截图" },
        audio: { source: "本地游戏库 Music/01music.wav" },
      },
      {
        id: "twin_heroes_3_moon", title: "新绝代双骄叁 明月孤星", track: "游戏原声 · 54music", anchor: "63% 46%",
        image: { kind: "游戏标题画面", source: "本机 Winlator 明月孤星截图" },
        audio: { source: "本地共用游戏数据 Music/54music.wav" },
      },
      {
        id: "twin_heroes_prequel", title: "新绝代双骄前传", track: "游戏原声 · 001music", anchor: "69% 45%",
        image: { kind: "实机剧情画面", source: "本机 Winlator 运行截图" },
        audio: { source: "本地游戏库 Music/001music.mp3" },
      },
    ],
  },
  {
    label: "其他游戏",
    games: [
      {
        id: "jinyong", title: "金庸群侠传", series: "其他游戏", track: "大地图", anchor: "63% 42%",
        image: { kind: "游戏标题画面", source: "本机 DOSBox 运行截图" },
        audio: { source: "本地 GAME01.XMI · DOSBox OPL2 音色转录" },
      },
      {
        id: "handkerchief", title: "手绢2000", series: "其他游戏", track: "主菜单配乐", anchor: "69% 38%",
        image: { kind: "实机关卡画面", source: "本机 Winlator 运行截图" },
        audio: { source: "本地游戏库 WAV/Y_MENU.wav" },
      },
    ],
  },
];

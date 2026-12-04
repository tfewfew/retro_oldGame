"use strict";

const series = {
  all: "全部游戏",
  pal: "仙剑奇侠传",
  swd: "轩辕剑",
  twin: "新绝代双骄",
  other: "其他游戏",
};
const seriesKeys = Object.keys(series);
const modes = {
  scroll: "江湖画卷适合宽屏｜选中游戏时，大图、标题和启动入口随焦点更新。",
  wall: "封面展柜适合快速扫览｜方向键按行列移动，右侧保留所选游戏的详情。",
  index: "轻量索引适合小屏｜完整标题和文件状态始终在列表中。",
};

const games = [
  { id: "pal1", group: "pal", title: "仙剑奇侠传", engine: "SDLPAL 2.0", art: "jade" },
  { id: "tianzhihen", group: "swd", title: "轩辕剑叁外传 天之痕", engine: "ARM64 静态转译", art: "moon" },
  { id: "swd2", group: "swd", title: "轩辕剑贰", engine: "WhereQ-DOSBox · 黄金纪念版", art: "dust" },
  { id: "jinyong", group: "other", title: "金庸群侠传", engine: "WhereQ-DOSBox", art: "rain" },
  { id: "pal3", group: "pal", title: "仙剑奇侠传三", engine: "Pal3.Unity 0.78", art: "moon" },
  { id: "twin_heroes", group: "twin", title: "新绝代双骄 一代", engine: "Winlator 11.2", art: "dust" },
  { id: "swd1", group: "swd", title: "轩辕剑壹", engine: "WhereQ-DOSBox", art: "jade" },
  { id: "swd3", group: "swd", title: "轩辕剑叁 云和山的彼端", engine: "Winlator 11.2", art: "dust" },
  { id: "pal2", group: "pal", title: "仙剑奇侠传二", engine: "Winlator 11.2", art: "rain" },
  { id: "new_pal", group: "pal", title: "新仙剑奇侠传", engine: "Winlator 11.2", art: "jade" },
  { id: "twin_heroes_2", group: "twin", title: "新绝代双骄贰", engine: "Winlator 11.2", art: "jade" },
  { id: "twin_heroes_3", group: "twin", title: "新绝代双骄叁", engine: "Winlator 11.2", art: "rain" },
  { id: "twin_heroes_3_moon", group: "twin", title: "新绝代双骄叁 明月孤星", engine: "Winlator 11.2 · 需要本篇结局档", art: "moon" },
  { id: "twin_heroes_prequel", group: "twin", title: "新绝代双骄前传", engine: "Winlator 11.2", art: "dust" },
  { id: "handkerchief", group: "other", title: "手绢2000", engine: "Winlator 11.2", art: "rain" },
];

const missingGames = new Set(["swd3", "pal2", "pal3"]);
const device = document.getElementById("device");
const categories = document.getElementById("categories");
const tiles = document.getElementById("tiles");
const feature = document.getElementById("feature");
const launch = document.getElementById("launch");
const dialog = document.getElementById("dialog");
const dialogActions = document.getElementById("dialog-actions");
const dialogClose = dialog.querySelector('button[type="submit"]');
const launchMark = document.createElement("span");
launchMark.className = "launch-mark";
launchMark.setAttribute("aria-hidden", "true");
launch.append(launchMark, document.createTextNode(""));

let activeSeries = "all";
let visibleGames = games;
let selected = 0;
let tileButtons = [];
const categoryButtons = new Map();
const arrowKeys = ["ArrowUp", "ArrowDown", "ArrowLeft", "ArrowRight"];

function createButton(text, onClick) {
  const button = document.createElement("button");
  button.type = "button";
  button.textContent = text;
  button.addEventListener("click", onClick);
  return button;
}

function currentGame() {
  return visibleGames[selected];
}

function scrollToShow(pane, item) {
  const viewport = pane.getBoundingClientRect();
  const box = item.getBoundingClientRect();
  const inset = 5;
  const dx = Math.min(0, box.left - viewport.left - inset)
    || Math.max(0, box.right - viewport.right + inset);
  const dy = Math.min(0, box.top - viewport.top - inset)
    || Math.max(0, box.bottom - viewport.bottom + inset);
  pane.scrollBy(dx, dy);
}

function selectGame(index, focus = false) {
  selected = index;
  const game = currentGame();
  const missing = missingGames.has(game.id);
  feature.dataset.art = game.art;
  document.getElementById("game-series").textContent = series[game.group] + (game.group === "other" ? "" : "系列");
  document.getElementById("game-title").textContent = game.title;
  document.getElementById("game-detail").textContent = game.engine;
  document.getElementById("position").textContent = (selected + 1) + " / " + visibleGames.length;
  const availability = document.getElementById("availability");
  availability.textContent = missing ? "缺少游戏文件" : "本地文件已就绪";
  availability.classList.toggle("is-missing", missing);
  launchMark.textContent = missing ? "＋" : "▶";
  launch.lastChild.data = missing ? "查看导入方式" : "启动游戏";

  tileButtons.forEach((button, position) => {
    const current = position === selected;
    button.classList.toggle("is-current", current);
    button.setAttribute("aria-current", String(current));
    button.tabIndex = current ? 0 : -1;
  });
  const activeTile = tileButtons[selected];
  if (focus) activeTile.focus({ preventScroll: true });
  scrollToShow(tiles, activeTile);
}

function createTile(game, index) {
  const button = createButton("", () => {
    selectGame(index);
  });
  button.className = "tile";
  button.dataset.art = game.art;
  const missing = missingGames.has(game.id);
  button.classList.toggle("is-missing", missing);
  const artwork = document.createElement("span");
  artwork.className = "tile-art";
  artwork.setAttribute("aria-hidden", "true");
  const landscape = document.createElement("span");
  landscape.className = "art";
  artwork.append(landscape);

  const copy = document.createElement("span");
  copy.className = "tile-copy";
  const title = document.createElement("span");
  title.className = "tile-title";
  title.textContent = game.title;
  const status = document.createElement("span");
  status.className = "tile-state";
  status.textContent = missing ? "缺少文件" : "已就绪";
  copy.append(title, status);
  button.append(artwork, copy);
  return button;
}

function changeSeries(group, focus = false) {
  const previouslySelected = currentGame();
  activeSeries = group;
  visibleGames = group === "all" ? games : games.filter((game) => game.group === group);
  tileButtons = visibleGames.map(createTile);
  tiles.replaceChildren(...tileButtons);
  tiles.scrollTo(0, 0);
  for (const [key, button] of categoryButtons) {
    button.setAttribute("aria-pressed", String(key === group));
  }
  scrollToShow(categories, categoryButtons.get(group));
  document.getElementById("collection-title").textContent = series[group];
  selectGame(Math.max(visibleGames.indexOf(previouslySelected), 0), focus);
}

function cycleSeries(direction) {
  const index = (seriesKeys.indexOf(activeSeries) + direction + seriesKeys.length) % seriesKeys.length;
  changeSeries(seriesKeys[index], true);
}

function moveSelection(key) {
  let step;
  const mode = device.dataset.mode;
  if (mode === "scroll") {
    if (key === "ArrowUp" || key === "ArrowDown") return;
    step = key === "ArrowLeft" ? -1 : 1;
  } else if (mode === "wall") {
    const columns = getComputedStyle(tiles).gridTemplateColumns.split(" ").length;
    const steps = { ArrowUp: -columns, ArrowDown: columns, ArrowLeft: -1, ArrowRight: 1 };
    step = steps[key];
    const column = selected % columns;
    if ((key === "ArrowLeft" && column === 0) || (key === "ArrowRight" && column === columns - 1)) return;
    if (selected + step < 0 || selected + step >= visibleGames.length) return;
  } else {
    if (key === "ArrowLeft" || key === "ArrowRight") return;
    step = key === "ArrowUp" ? -1 : 1;
  }
  selectGame(Math.max(0, Math.min(selected + step, visibleGames.length - 1)), true);
}

function showDialog(title, message, actions = []) {
  document.getElementById("dialog-title").textContent = title;
  document.getElementById("dialog-message").textContent = message;
  dialogActions.replaceChildren(...actions);
  if (!dialog.open) dialog.showModal();
  (actions[0] || dialogClose).focus();
}

function showImport() {
  showDialog("导入游戏库", "正式版会打开 Android 文件选择器。选中包含所需游戏数据的游戏库 ZIP，即可补齐缺少的文件。");
}

function showSettings() {
  showDialog("设置", "为单个游戏配置操作，或导入新的游戏库 ZIP。", [
    createButton("操作设置", () => showDialog(
      "操作设置",
      "当前游戏为「" + currentGame().title + "」。正式版可为每款游戏分别保存手柄和键盘绑定。",
    )),
    createButton("导入游戏库", showImport),
  ]);
}

function activateGame() {
  const game = currentGame();
  if (missingGames.has(game.id)) {
    showDialog("缺少游戏文件", "「" + game.title + "」需要导入相应游戏数据。", [
      createButton("导入游戏库", showImport),
    ]);
  } else {
    showDialog("模拟启动", "已选择「" + game.title + "」。正式版会启动 " + game.engine + "。");
  }
}

for (const [key, label] of Object.entries(series)) {
  const button = createButton(label, () => changeSeries(key));
  categoryButtons.set(key, button);
  categories.append(button);
}
for (const button of document.querySelectorAll("[data-mode][aria-pressed]")) {
  button.addEventListener("click", () => {
    device.dataset.mode = button.dataset.mode;
    for (const option of button.parentElement.querySelectorAll("button")) {
      option.setAttribute("aria-pressed", String(option === button));
    }
    document.getElementById("mode-note").textContent = modes[device.dataset.mode];
    selectGame(selected);
  });
}
for (const button of document.querySelectorAll("[data-size][aria-pressed]")) {
  button.addEventListener("click", () => {
    device.dataset.size = button.dataset.size;
    for (const option of button.parentElement.querySelectorAll("button")) {
      option.setAttribute("aria-pressed", String(option === button));
    }
    selectGame(selected);
  });
}
document.getElementById("settings").addEventListener("click", showSettings);
launch.addEventListener("click", activateGame);
document.getElementById("mode-note").textContent = modes[device.dataset.mode];
changeSeries("all");

document.addEventListener("keydown", (event) => {
  if (dialog.open || event.altKey || event.ctrlKey || event.metaKey || event.shiftKey) return;
  const target = event.target;
  const fromGame = target === document.body || tiles.contains(target);
  if (!fromGame && !device.contains(target) && !document.querySelector(".preview-bar").contains(target)) return;

  if (arrowKeys.includes(event.key)) {
    const supported = {
      scroll: event.key === "ArrowLeft" || event.key === "ArrowRight",
      wall: true,
      index: event.key === "ArrowUp" || event.key === "ArrowDown",
    };
    if (!supported[device.dataset.mode]) return;
    event.preventDefault();
    moveSelection(event.key);
  } else if (event.key.toLowerCase() === "q" || event.key.toLowerCase() === "e") {
    event.preventDefault();
    if (!event.repeat) cycleSeries(event.key.toLowerCase() === "q" ? -1 : 1);
  } else if (fromGame && (event.key === "Enter" || event.key === " ")) {
    event.preventDefault();
    if (!event.repeat) activateGame();
  }
});

// Standard browser mapping for Xbox-style controllers.
const padActions = new Map([
  [12, () => moveSelection("ArrowUp")],
  [13, () => moveSelection("ArrowDown")],
  [14, () => moveSelection("ArrowLeft")],
  [15, () => moveSelection("ArrowRight")],
  [4, () => cycleSeries(-1)],
  [5, () => cycleSeries(1)],
  [0, () => dialog.open ? document.activeElement.click() : activateGame()],
  [1, () => { if (dialog.open) dialog.close(); }],
]);
let pollingPad = false;
const heldButtons = new Map();

function readPad(now) {
  const pad = Array.from(navigator.getGamepads()).find((item) => item?.mapping === "standard");
  if (!pad) {
    heldButtons.clear();
    pollingPad = false;
    return;
  }
  for (const [index, action] of padActions) {
    if (!pad.buttons[index]?.pressed) {
      heldButtons.delete(index);
    } else if (!heldButtons.has(index) || (index >= 12 && now >= heldButtons.get(index))) {
      const wasHeld = heldButtons.has(index);
      heldButtons.set(index, now + (wasHeld ? 125 : 340));
      if (!dialog.open || index === 0 || index === 1) action();
    }
  }
  requestAnimationFrame(readPad);
}

window.addEventListener("gamepadconnected", () => {
  if (pollingPad || !navigator.getGamepads) return;
  pollingPad = true;
  requestAnimationFrame(readPad);
});

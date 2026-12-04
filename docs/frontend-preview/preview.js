"use strict";

const get = (id) => document.getElementById(id);
const device = get("device");
const categoryList = get("categories");
const games = get("games");
const dialog = get("dialog");
const musicButton = get("music");
const scenes = get("scenes");
const sceneCredit = get("scene-credit");
const featureCopy = get("feature-copy");
const reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)");
const sceneCache = new Map();
const selectedByCategory = new Map();
let categoryIndex = 0;
let gameIndex = 0;
let gameButtons = [];
let sceneRevision = 0;
let visibleScene = null;
let sceneAnimation = null;
let labelAnimation = null;

const messages = {
  off: "BGM 关闭",
  loading: "正在切换 BGM",
  playing: "BGM 播放中",
  blocked: "点击「开启 BGM」播放",
  unavailable: "本地 BGM 不可用",
};
const music = new PreviewMusic((status) => {
  musicButton.setAttribute("aria-pressed", String(music.enabled));
  get("music-label").textContent = music.enabled ? "关闭 BGM" : "开启 BGM";
  get("music-state").textContent = messages[status];
});

function currentCategory() {
  return catalog[categoryIndex];
}

function currentGame() {
  return currentCategory().games[gameIndex];
}

function sceneUrl(game) {
  return "media/" + game.id + ".webp";
}

function musicUrl(game) {
  return "media/" + game.id + ".mp3";
}

function loadScene(game) {
  if (!sceneCache.has(game.id)) {
    const image = new Image();
    const result = new Promise((resolve) => {
      image.onload = () => resolve(true);
      image.onerror = () => resolve(false);
      image.src = sceneUrl(game);
    });
    sceneCache.set(game.id, result);
  }
  return sceneCache.get(game.id);
}

function decorateScene(target, game) {
  target.style.backgroundImage = 'url("' + sceneUrl(game) + '")';
  if (game.anchor) target.style.setProperty("--scene-anchor", game.anchor);
}

async function showScene(game, axis, direction) {
  const revision = ++sceneRevision;
  const available = await loadScene(game);
  if (revision !== sceneRevision) return;
  const frame = document.createElement("div");
  frame.className = "scene";
  frame.dataset.game = game.id;
  frame.classList.toggle("is-missing", !available);
  if (available) decorateScene(frame, game);
  sceneCredit.textContent = available ? game.image.kind : "缺少本地画面素材";

  const previous = visibleScene;
  visibleScene = frame;
  sceneAnimation?.cancel();
  if (!previous || !direction || reducedMotion.matches) {
    scenes.replaceChildren(frame);
    return;
  }
  scenes.replaceChildren(previous, frame);
  const offset = (axis === "x" ? "translateX(" : "translateY(") + direction * 3.5 + "%)";
  sceneAnimation = frame.animate(
    [{ opacity: 0, transform: offset + " scale(1.035)" }, { opacity: 1, transform: "none" }],
    { duration: 440, easing: "cubic-bezier(.22,.66,.25,1)" },
  );
  sceneAnimation.onfinish = () => {
    if (visibleScene === frame) scenes.replaceChildren(frame);
  };
}

function renderGames() {
  gameButtons = currentCategory().games.map((game, index) => {
    const button = document.createElement("button");
    button.type = "button";
    button.className = "game";
    const art = document.createElement("span");
    art.className = "game-art";
    art.setAttribute("aria-hidden", "true");
    loadScene(game).then((available) => {
      if (available) decorateScene(art, game);
    });
    const title = document.createElement("span");
    title.className = "game-title";
    title.textContent = game.title;
    button.append(art, title);
    button.addEventListener("click", () => {
      if (index !== gameIndex) selectGame(index, "x", Math.sign(index - gameIndex));
    });
    return button;
  });
  games.replaceChildren(...gameButtons);
  games.scrollLeft = 0;
}

function revealGame(button, smooth) {
  const viewport = games.getBoundingClientRect();
  const box = button.getBoundingClientRect();
  const left = box.left - viewport.left - 5;
  const right = box.right - viewport.right + 5;
  const offset = Math.min(0, left) || Math.max(0, right);
  if (offset) games.scrollBy({ left: offset, behavior: smooth ? "smooth" : "instant" });
}

function selectGame(index, axis = "x", direction = 0, focus = false) {
  gameIndex = index;
  const category = currentCategory();
  const game = currentGame();
  selectedByCategory.set(category.label, index);
  get("series").textContent = game.series ?? category.label + "系列";
  const title = get("game-title");
  title.replaceChildren();
  for (const [part, text] of game.title.split(" ").entries()) {
    const segment = document.createElement("span");
    segment.textContent = text;
    if (part) title.append(" ");
    title.append(segment);
  }
  get("track").textContent = game.track;
  get("position").textContent = (index + 1) + " / " + category.games.length;
  get("selection").textContent = game.title + "，" + category.label + "，" + (index + 1) + " / " + category.games.length;
  for (const [position, button] of gameButtons.entries()) {
    const selected = position === index;
    button.setAttribute("aria-current", String(selected));
    button.tabIndex = selected ? 0 : -1;
  }
  const selectedButton = gameButtons[index];
  if (focus) selectedButton.focus({ preventScroll: true });
  revealGame(selectedButton, Boolean(direction) && !reducedMotion.matches);

  labelAnimation?.cancel();
  if (direction && !reducedMotion.matches) {
    const offset = (axis === "x" ? "translateX(" : "translateY(") + direction * 13 + "px)";
    labelAnimation = featureCopy.animate(
      [{ opacity: .35, transform: offset }, { opacity: 1, transform: "none" }],
      { duration: 265, easing: "ease-out" },
    );
  }
  showScene(game, axis, direction);
  music.select(musicUrl(game));
}

function selectCategory(index, direction = 0, focus = false) {
  if (index === categoryIndex && direction) return;
  categoryIndex = index;
  const category = currentCategory();
  get("shelf-title").textContent = category.label;
  for (const [position, button] of categoryButtons.entries()) {
    button.setAttribute("aria-current", String(position === index));
  }
  renderGames();
  selectGame(selectedByCategory.get(category.label) ?? 0, "y", direction, focus);
}

function moveGame(step) {
  const length = currentCategory().games.length;
  selectGame((gameIndex + step + length) % length, "x", step, true);
}

function moveCategory(step) {
  selectCategory((categoryIndex + step + catalog.length) % catalog.length, step, true);
}

function launchGame() {
  const game = currentGame();
  get("dialog-message").textContent = "已选择「" + game.title + "」。";
  if (!dialog.open) dialog.showModal();
}

const categoryButtons = catalog.map((category, index) => {
  const button = document.createElement("button");
  button.type = "button";
  button.className = "category";
  const label = document.createElement("span");
  label.textContent = category.label;
  const count = document.createElement("span");
  count.className = "category-count";
  count.textContent = category.games.length;
  count.setAttribute("aria-hidden", "true");
  button.append(label, count);
  button.addEventListener("click", () => {
    if (index !== categoryIndex) selectCategory(index, Math.sign(index - categoryIndex));
  });
  return button;
});
categoryList.append(...categoryButtons);

for (const game of catalog.flatMap((category) => category.games)) {
  const row = get("sources").insertRow();
  const title = document.createElement("th");
  title.scope = "row";
  title.textContent = game.title;
  row.append(title);
  for (const source of [game.image, game.audio]) {
    const cell = row.insertCell();
    if (source.url) {
      const link = document.createElement("a");
      link.href = source.url;
      link.textContent = source.source;
      cell.append(link);
    } else {
      cell.textContent = source.source;
    }
  }
}

for (const button of document.querySelectorAll(".sizes button")) {
  button.addEventListener("click", () => {
    device.dataset.size = button.dataset.size;
    for (const option of button.parentElement.querySelectorAll("button")) {
      option.setAttribute("aria-pressed", String(option === button));
    }
    revealGame(gameButtons[gameIndex], false);
  });
}
get("previous").addEventListener("click", () => moveGame(-1));
get("next").addEventListener("click", () => moveGame(1));
get("launch").addEventListener("click", launchGame);
musicButton.addEventListener("click", () => music.toggle(musicUrl(currentGame())));
window.addEventListener("pagehide", () => {
  music.enabled = false;
  music.silence("off");
});
selectCategory(0);
window.addEventListener("resize", () => revealGame(gameButtons[gameIndex], false));

const directionKeys = {
  ArrowLeft: () => moveGame(-1),
  ArrowRight: () => moveGame(1),
  ArrowUp: () => moveCategory(-1),
  ArrowDown: () => moveCategory(1),
};
document.addEventListener("keydown", (event) => {
  if (dialog.open || event.altKey || event.ctrlKey || event.metaKey || event.shiftKey) return;
  const { target, key } = event;
  if (target !== document.body && !device.contains(target) && !target.matches(".sizes button")) return;

  if (Object.hasOwn(directionKeys, key)) {
    event.preventDefault();
    directionKeys[key]();
  } else if (key === "Enter" && (target === document.body || games.contains(target))) {
    event.preventDefault();
    if (!event.repeat) launchGame();
  }
});

const gamepadActions = new Map([
  [12, directionKeys.ArrowUp],
  [13, directionKeys.ArrowDown],
  [14, directionKeys.ArrowLeft],
  [15, directionKeys.ArrowRight],
  [0, () => dialog.open ? dialog.close() : launchGame()],
  [1, () => { if (dialog.open) dialog.close(); }],
]);
const held = new Map();
let polling = false;

function pollGamepad(now) {
  const pad = Array.from(navigator.getGamepads()).find((entry) => entry?.mapping === "standard");
  if (!pad) {
    held.clear();
    polling = false;
    return;
  }
  for (const [index, action] of gamepadActions) {
    if (!pad.buttons[index]?.pressed) {
      held.delete(index);
    } else if (!held.has(index) || (index >= 12 && now >= held.get(index))) {
      held.set(index, now + (held.has(index) ? 145 : 360));
      if (!dialog.open || index === 0 || index === 1) action();
    }
  }
  requestAnimationFrame(pollGamepad);
}

window.addEventListener("gamepadconnected", () => {
  if (!polling && navigator.getGamepads) {
    polling = true;
    requestAnimationFrame(pollGamepad);
  }
});

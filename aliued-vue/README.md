# aliued-vue

该目录是对 `https://aliued.com/` 的 **Vue 工程化仿站**：页面外观与交互由原站的公开资源（`home.css / home.js` 及其依赖）渲染，Vue 负责项目结构与加载管理。

## 运行

确保已安装 Node.js（建议 18+），然后在本目录执行：

```bash
npm install
npm run dev
```

浏览器打开终端提示的本地地址即可。

## 说明

- 资源加载顺序参考 `../aliued.raw.html`（对应原站加载方式）。
- 如果你希望“完全由 Vue 组件实现 DOM（不依赖 React/lowcode 脚本）”，我也可以继续把页面结构拆成 Vue 组件再逐段还原；但需要你确认要模仿的具体页面路径/模块（首页/导航下某个栏目），以及允许我以截图/DOM 导出为准来对齐细节。

# Vue 3 + Vite

This template should help get you started developing with Vue 3 in Vite. The template uses Vue 3 `<script setup>` SFCs, check out the [script setup docs](https://v3.vuejs.org/api/sfc-script-setup.html#sfc-script-setup) to learn more.

Learn more about IDE Support for Vue in the [Vue Docs Scaling up Guide](https://vuejs.org/guide/scaling-up/tooling.html#ide-support).

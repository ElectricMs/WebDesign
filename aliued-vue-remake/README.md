# aliued-vue-remake

在 `aliued-vue` 的基础上，**不依赖 home.js/React 低代码渲染**，而是用 Vue 组件 + 本地 CSS/本地 SVG 资源来尽可能模仿 `aliued.com` 的首页风格与布局。

## 运行

在本目录执行：

```bash
npm install
npm run dev
```

## 资源说明

- `src/styles/tokens.css`：来自项目根目录 `web_css.css`（设计 token/变量）
- `src/styles/aliued-home.css`：来自 `aliued-vue/public/vendor/home.css`（提取的关键样式片段）
- `public/assets/*`：本地 SVG 资源（从 `product-intro/assets` 复用）



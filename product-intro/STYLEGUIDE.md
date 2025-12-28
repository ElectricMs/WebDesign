# AliUED 项目风格指南（Style Guide）

> 目标：把本项目的 UI 体系（颜色/字体/间距/阴影/圆角/组件状态等）从代码里“提炼出来”，作为统一规范与复用基线。
>
> 参考站点：`https://www.aliued.com/`

---

## Overview

本项目的样式体系属于**设计令牌（Design Tokens）驱动**：

- **全局令牌**集中在 `web_css.css` 的 `:root`（并在 `aliued.html` 内联后同样存在）。
- 令牌命名遵循强约束前缀：
  - `--color-*`：颜色（文本、背景、边框、状态色、渐变）
  - `--font-*`：字体家族、字号、行高、字重
  - `--s-*` / `--size-base`：间距/尺寸刻度（以 4px 为基准）
  - `--shadow-*`：阴影/海拔（elevation）
  - `--corner-*`：圆角
  - `--line-*`：描边宽度与线型
  - `--icon-*`：图标字体与 glyph 映射
  - 以及大量 `--btn-*` / `--menu-*` / `--table-*` / `--dialog-*`…：**组件级令牌**

核心价值：

- **主题一致性**：改一处 token 即影响全局组件视觉（尤其是 brand 色、文本灰阶、边框灰阶、阴影档位）。
- **可组合性**：同一组件在 hover/active/disabled 等状态下的颜色与尺寸来自 token，避免硬编码分散在各处。

---

## Color Palette

### 颜色分层（推荐理解方式）

- **基础色**：`--color-black`, `--color-white`, `--color-transparent`
- **文本灰阶**：`--color-text1-*`
- **背景/填充灰阶**：`--color-fill1-*`
- **分割线/描边灰阶**：`--color-line1-*`
- **品牌色（Brand）**：`--color-brand1-*`（其中 `--color-brand1-6` 是主品牌色/主按钮色）
- **语义状态色**：
  - Notice/Info：`--color-notice-*`
  - Success：`--color-success-*`
  - Warning：`--color-warning-*`
  - Error：`--color-error-*`
  - Help：`--color-help-*`
- **数据色（Charts / Tags）**：`--color-data1-*` + `--color-other-*`
- **渐变**：`--color-gradient-*`

### 核心颜色令牌（节选，按常用性排序）

> 说明：项目里 token 很多，下面列出“最常用/最能代表体系”的一组。其余可在 `web_css.css` 的 `:root` 中查到。

#### Brand（品牌色）

- `--color-brand1-6`: `#1047f5`（主色/链接主色/Primary）
- `--color-brand1-7`: `#0c38c4`（Primary Hover）
- `--color-brand1-8`: `#022aa7`（Primary Active）
- `--color-brand1-9`: `#1f1f49`（深色背景/深色导航底）
- `--color-brand1-1`: `#eef3ff`（淡底/选中底）
- `--color-brand1-2`: `#dfe8ff`（Active/Pressed 的淡底）

#### Text（文本灰阶）

- `--color-text1-5`: `#000`（强标题/正文强调）
- `--color-text1-4`: `#333`（正文主色）
- `--color-text1-3`: `#666`（次级文本/说明）
- `--color-text1-2`: `#acacac`（弱化/placeholder/禁用）
- `--color-text1-1`: `#ccc`（更弱/辅助）
- `--color-text1-6`: `#fff`（反白文本）

#### Fill（背景/填充）

- `--color-fill1-1`: `#f8f8f8`（页面底色/浅灰底）
- `--color-fill1-2`: `#f3f3f3`（hover/浅底块）
- `--color-fill1-3`: `#e1e1e1`（disabled/更深灰底）
- `--color-fill1-4`: `#d8d8d8`（更深灰）

#### Line（边框/分割线）

- `--color-line1-1`: `#e1e1e1`（最常用分割线）
- `--color-line1-2`: `#c8c8c8`（输入框/按钮边框常用）
- `--color-line1-3`: `#a2a3a5`（强调边线）
- `--color-line1-4`: `#eee`（更淡分割线）

#### Semantic（语义色）

- Notice：`--color-notice-1 #1047f5`, `--color-notice-2 #0c38c4`, `--color-notice-3 #eef3ff`
- Success：`--color-success-1 #04c3b3`, `--color-success-2 #01a79a`, `--color-success-3 #eefaf5`
- Warning：`--color-warning-1 #ff6a00`, `--color-warning-2 #c95400`, `--color-warning-3 #fff5ed`
- Error：`--color-error-1 #f33200`, `--color-error-2 #cc1f16`, `--color-error-3 #fff5f5`, `--color-error-4 #ffe3e2`, `--color-error-5 #c20b02`
- Help：`--color-help-1 #04c3b3`, `--color-help-3 #eefaf5`, `--color-help-4 #d4f7e8`

#### Gradients（渐变）

- `--color-gradient-1`: `linear-gradient(270deg,#79e8c7,#10cbbb)`
- `--color-gradient-2`: `linear-gradient(270deg,#7dd2ff,#007ffc)`
- `--color-gradient-3`: `linear-gradient(270deg,#ffed75,#f5cb22)`
- `--color-gradient-4`: `linear-gradient(270deg,#ffa3a6,#ff5752)`

---

## Typography

### 字体家族（Font Family）

- `--font-family-base`：
  - `OpenSans,"PingFang SC","Microsoft YaHei","Helvetica Neue",Helvetica,Arial,Tahoma`
  - 含义：**拉丁优先 OpenSans**，中文用苹方/微软雅黑兜底；再降级到通用无衬线。

### 字重体系（Font Weight）

- `--font-weight-ultra-bold`: `900`
- `--font-weight-extra-bold`: `800`
- `--font-weight-semi-bold`: `600`
- `--font-weight-medium`: `500`
- `--font-weight-2`: `normal`
- `--font-weight-light`: `300`
- `--font-weight-thin`: `200`
- `--font-weight-1`: `lighter`
- `--font-weight-3`: `bold`（注意：这是关键字，不是数值）

> 实践建议：UI 里建议以 **500/600** 做标题层级，以 **400(normal)** 做正文，以 **300** 做弱提示；避免同时混用 `bold` 与数值造成渲染差异。

### 字号体系（Font Size）

- `--font-size-caption`: `12px`（说明/标注/辅助信息）
- `--font-size-body-1`: `14px`（正文主字号）
- `--font-size-body-2`: `14px`（同为 14px，常用于兼容）
- `--font-size-subhead`: `16px`（小标题/分组标题）
- `--font-size-title`: `18px`（卡片标题/模块标题）
- `--font-size-headline`: `24px`（大标题）
- `--font-size-display-1`: `28px`
- `--font-size-display-2`: `36px`
- `--font-size-display-3`: `40px`

### 行高（Line Height）

- `--font-lineheight-1`: `1.3`（标题更紧凑）
- `--font-lineheight-2`: `1.5`（正文标准）
- `--font-lineheight-3`: `2`（大段落更松）

---

## Spacing System

### 基准单位

- `--size-base: 4px`
- `--s-1: 4px`, `--s-2: 8px` … `--s-50: 200px`

> 这是一套标准的 **4px 基线栅格**，几乎所有 padding/margin/高度都从 `--s-*` 派生。

### 全量刻度表（0–50）

> 规则：`s(n) = 4n px`，并提供 `--s-zero: 0px`（别名：`--s-0`）

| Token | px | Token | px | Token | px |
|------|----|------|----|------|----|
| `--s-0/--s-zero` | 0 | `--s-17` | 68 | `--s-34` | 136 |
| `--s-1` | 4 | `--s-18` | 72 | `--s-35` | 140 |
| `--s-2` | 8 | `--s-19` | 76 | `--s-36` | 144 |
| `--s-3` | 12 | `--s-20` | 80 | `--s-37` | 148 |
| `--s-4` | 16 | `--s-21` | 84 | `--s-38` | 152 |
| `--s-5` | 20 | `--s-22` | 88 | `--s-39` | 156 |
| `--s-6` | 24 | `--s-23` | 92 | `--s-40` | 160 |
| `--s-7` | 28 | `--s-24` | 96 | `--s-41` | 164 |
| `--s-8` | 32 | `--s-25` | 100 | `--s-42` | 168 |
| `--s-9` | 36 | `--s-26` | 104 | `--s-43` | 172 |
| `--s-10` | 40 | `--s-27` | 108 | `--s-44` | 176 |
| `--s-11` | 44 | `--s-28` | 112 | `--s-45` | 180 |
| `--s-12` | 48 | `--s-29` | 116 | `--s-46` | 184 |
| `--s-13` | 52 | `--s-30` | 120 | `--s-47` | 188 |
| `--s-14` | 56 | `--s-31` | 124 | `--s-48` | 192 |
| `--s-15` | 60 | `--s-32` | 128 | `--s-49` | 196 |
| `--s-16` | 64 | `--s-33` | 132 | `--s-50` | 200 |

---

## Border Radius

- `--corner-1: 2px`（轻微圆角，适合输入框/小控件）
- `--corner-2: 4px`（默认圆角，组件主流）
- `--corner-3: 8px`（卡片/弹层更柔和）
- `--corner-circle: 50%`（圆形头像/圆形按钮）
- `--corner-semicircle: 500px`（胶囊按钮/Chip）
- `--corner-zero: 0`（直角；别名 `--corner-right-angle`）

---

## Shadows & Elevation

### 阴影档位（核心）

阴影体系是 3 档透明度（sd1/sd2/sd3）+ 统一的距离/模糊：

- `--shadow-1*`: `rgba(0,0,0,0.14)`（更“高”的浮层：菜单/弹层）
- `--shadow-2*`: `rgba(0,0,0,0.08)`（中等：卡片 hover、toast）
- `--shadow-3*`: `rgba(0,0,0,0.04)`（轻微：卡片默认）

常用组合：

- `--shadow-1-down: 0px 4px 8px 0px rgba(0,0,0,0.14)`
- `--shadow-2-down: 0px 4px 8px 0px rgba(0,0,0,0.08)`
- `--shadow-3-down: 0px 4px 8px 0px rgba(0,0,0,0.04)`
- `--shadow-zero: none`（无阴影）

### Popup / Menu 的默认阴影

- `--popup-global-shadow: var(--shadow-2-down,0px 4px 8px 0px rgba(0,0,0,0.08))`
- `--popup-local-shadow: var(--shadow-1-down,0px 4px 8px 0px rgba(0,0,0,0.14))`
- `--menu-shadow: var(--shadow-1-down,0px 4px 8px 0px rgba(0,0,0,0.14))`

---

## Opacity & Transparency

- `--color-transparent: transparent`
- `--mask-opacity: 0.5`（遮罩层透明度，常用于 Dialog/Drawer 背景遮罩）

按钮相关透明度（典型）：

- `--btn-ghost-dark-bg-opacity: 0`（ghost 默认透明）
- `--btn-ghost-dark-bg-hover-opacity: 0.2`
- `--btn-ghost-light-bg-opacity: 0`
- `--btn-ghost-light-bg-hover-opacity: 0.04`
- `--btn-ghost-light-color-disabled-opacity: 0.3`
- `--btn-ghost-light-border-color-disabled-opacity: 0.2`
- `--btn-ghost-dark-color-disabled-opacity: .4`
- `--btn-ghost-dark-border-color-disabled-opacity: .4`

---

## Component Styles

> 说明：本项目大量组件风格通过 `--{component}-*` 令牌定义（而不是散落在 class 里）。因此这里按组件总结“尺寸/状态/颜色/排版/圆角/阴影”等关键规则。

### Buttons（按钮）

#### 尺寸与圆角

- 高度：
  - `--btn-size-s-height: 28px`（`--s-7`）
  - `--btn-size-m-height: 32px`（`--s-8`）
  - `--btn-size-l-height: 36px`（`--s-9`）
- padding：
  - `--btn-size-s-padding: 12px`（`--s-3`）
  - `--btn-size-m-padding: 20px`（`--s-5`）
  - `--btn-size-l-padding: 24px`（`--s-6`）
- 形态：
  - `--btn-size-*-corner: var(--corner-semicircle,500px)`：默认是**胶囊按钮**
- 边框：
  - `--btn-size-*-border-width: 1px`
  - `--btn-*-border-style: solid`

#### 颜色与状态（核心）

- Primary（纯色主按钮）：
  - `--btn-pure-primary-bg: var(--color-brand1-6,#1047f5)`
  - hover：`--btn-pure-primary-bg-hover: var(--color-brand1-7,#0c38c4)`
  - active：`--btn-pure-primary-bg-active: var(--color-brand1-8,#022aa7)`
  - 文本：`--btn-pure-primary-color: #fff`
  - disabled：`--btn-pure-primary-bg-disabled: var(--color-fill1-3,#e1e1e1)` + `--btn-pure-primary-color-disabled: var(--color-text1-3,#666)`
- Normal（白底/灰边按钮）：
  - 背景：`--btn-pure-normal-bg: #fff`
  - 边框：`--btn-pure-normal-border-color: var(--color-line1-2,#c8c8c8)`
  - hover 背景：`--btn-pure-normal-bg-hover: var(--color-brand1-1,#eef3ff)`
  - active 背景：`--btn-pure-normal-bg-active: var(--color-brand1-2,#dfe8ff)`
- Warning / Danger（警告/危险按钮）：
  - 主色：`--btn-warning-primary-bg: var(--color-error-1,#f33200)`
  - hover：`--btn-warning-primary-bg-hover: var(--color-error-2,#cc1f16)`
  - active：`--btn-warning-primary-bg-active: var(--color-error-5,#c20b02)`
  - 普通态 hover 背景：`--btn-warning-normal-bg-hover: var(--color-error-3,#fff5f5)`

#### 阴影

- `--btn-shadow: none`、`--btn-shadow-hover: none`：按钮视觉主要靠颜色/边框，而不是阴影。

### Inputs（输入框）

输入框 token（示例）：

- 边框：`--input-border-width: 1px`、`--input-border-color: var(--color-line1-2,#c8c8c8)`
- hover 边框：`--input-hover-border-color: var(--color-notice-1,#1047f5)`
- focus 边框：`--input-focus-border-color: var(--color-notice-1,#1047f5)`
- 背景：`--input-bg-color: #fff`、hover/focus 仍为白底
- 文本/placeholder：
  - `--input-text-color: #000`
  - `--input-placeholder-color: var(--color-text1-2,#acacac)`
- disabled：
  - `--input-disabled-bg-color: var(--color-fill1-2,#f3f3f3)`
  - `--input-disabled-border-color: var(--color-line1-1,#e1e1e1)`
- 圆角（多选/Tag 输入）：`--input-multiple-corner: var(--corner-2,4px)`

### Menu（菜单）

核心规则：

- 背景：`--menu-background: #fff`
- hover 背景：`--menu-background-hover: var(--color-fill1-1,#f8f8f8)`
- 选中颜色：`--menu-color-selected: var(--color-link-1,#1047f5)`
- 文本颜色：`--menu-color: var(--color-text1-4,#333)`，禁用：`--menu-color-disabled: var(--color-text1-2,#acacac)`
- 阴影：`--menu-shadow: var(--shadow-1-down,...)`
- 行高：`--menu-line-height: 36px`（`--s-9`）

### Table（表格）

核心规则：

- 边框：`--table-normal-border-color: var(--color-line1-1,#e1e1e1)`，宽度 1px
- 表头：
  - 字号：`--table-th-font-size: 14px`
  - 字重：`--table-th-font-weight: 500`
  - 字色：`--table-th-color: var(--color-text1-3,#666)`
- 行：
  - 默认背景：`--table-row-bg: #fff`
  - hover 背景：`--table-row-hover-bg: var(--color-fill1-1,#f8f8f8)`
  - 选中背景：`--table-row-selected-bg: var(--color-brand1-1,#eef3ff)`
- 空状态：`--table-empty-color: var(--color-text1-2,#acacac)` + padding `32px`

### Message / Toast（消息提示）

这套组件把“语义色”拆得很细（inline/addon/toast）：

- Success：
  - 背景：`--message-success-color-bg-toast: #fff`（toast 白底）
  - 图标：`--message-success-color-icon-toast: var(--color-success-1,#04c3b3)`
- Error：
  - 背景：`--message-error-color-bg-inline: var(--color-error-3,#fff5f5)`
  - 图标：`--message-error-color-icon-inline: var(--color-error-1,#f33200)`
- 通用：
  - 阴影（toast）：`--message-shadow-toast: var(--shadow-2-down,...)`
  - 圆角：`--message-size-m-border-radius: 4px`

### Dialog / Drawer（弹窗/抽屉）

常见特征：

- 背景：白底 `--dialog-bg: #fff` / `--drawer-bg: #fff`
- 阴影：`--dialog-shadow: var(--shadow-1,...)`、`--drawer-shadow: var(--shadow-2-down,...)`
- 标题字号：`--dialog-title-font-size: 18px`、`--drawer-title-font-size: 18px`
- padding 多用 `--s-5/--s-6`（20/24px）作为水平内边距基线

### Card / Tag / Pagination（卡片/标签/分页）

- Card：
  - `--card-corner: 8px`
  - `--card-shadow: var(--shadow-3-down,...)`（默认轻阴影）
  - padding：`--card-padding-lr: 24px`
- Tag：
  - 高度：S/M/L = 24/28/32px
  - 圆角：`--tag-corner-radius: 4px`
  - 选中底色常用 `--color-brand1-*`
- Pagination：
  - 选中：`--pagination-item-current-color: var(--color-brand1-6,#1047f5)`
  - hover：`--pagination-item-hover-bg: var(--color-fill1-2,#f3f3f3)`

---

## Icons（图标系统）

项目使用**图标字体（iconfont）**：

- 字体名：`--icon-font-name: "icon"`
- 字体资源：`--icon-font-path: "//at.alicdn.com/t/font_2906333_q3dkif2pj8"`
- glyph 映射：大量 `--icon-content-xxx: "\exxx"`

> 实践建议：如果要做离线/私有化部署，建议把 iconfont 资源本地化（避免运行时依赖 CDN）。

---

## Animations & Transitions

在当前 CSS 文件中没有扫描到明确的 `transition:` 或 `@keyframes` 规则（更像是“静态 token + 组件库默认交互”模式）。

因此建议把动效当成**可补充规范**（即使不在 CSS 里也应该写清楚），推荐基线如下：

- **hover/focus**：150–200ms
- **active/press**：80–120ms
- **enter/exit（弹层）**：180–260ms
- **easing**：`cubic-bezier(0.2, 0, 0, 1)`（更贴近产品化的收敛感）
- **优先动效属性**：`opacity`, `transform`（避免触发布局）

如果后续你希望“完全复刻官网交互手感”，可以把 `home.js` 内部的动效（React/组件库层）再反查出来补充到该章节。

---

## Common Tailwind CSS Usage in Project

### 现状说明

项目当前**不使用 Tailwind**（未发现 `@tailwind` / `tailwind` 相关配置或指令）。  
但你可以把现有 Design Tokens **无损映射**到 Tailwind 的 `theme.extend`，做到：

- 继续用 `--color-* / --s-* / --corner-*` 做底层事实来源
- 在业务侧用 Tailwind utilities 快速组合 UI

### 推荐映射方式（示例）

1) 保留 `:root` 变量（现状已有）
2) Tailwind 里把颜色/圆角/阴影指向 CSS 变量

示例（概念代码）：

```js
// tailwind.config.js（示例，不代表项目已集成）
module.exports = {
  theme: {
    extend: {
      colors: {
        brand: {
          600: 'var(--color-brand1-6)',
          700: 'var(--color-brand1-7)',
          800: 'var(--color-brand1-8)',
        },
        text: {
          900: 'var(--color-text1-5)',
          800: 'var(--color-text1-4)',
          600: 'var(--color-text1-3)',
          400: 'var(--color-text1-2)',
        },
        line: {
          100: 'var(--color-line1-1)',
          200: 'var(--color-line1-2)',
        },
        fill: {
          50: 'var(--color-fill1-1)',
          100: 'var(--color-fill1-2)',
        },
      },
      borderRadius: {
        sm: 'var(--corner-1)',
        md: 'var(--corner-2)',
        lg: 'var(--corner-3)',
        full: 'var(--corner-semicircle)',
      },
      boxShadow: {
        1: 'var(--shadow-1-down)',
        2: 'var(--shadow-2-down)',
        3: 'var(--shadow-3-down)',
      },
      spacing: {
        1: 'var(--s-1)',
        2: 'var(--s-2)',
        3: 'var(--s-3)',
        4: 'var(--s-4)',
        5: 'var(--s-5)',
        6: 'var(--s-6)',
        7: 'var(--s-7)',
        8: 'var(--s-8)',
        9: 'var(--s-9)',
        10: 'var(--s-10)',
        12: 'var(--s-12)',
        14: 'var(--s-14)',
        15: 'var(--s-15)',
      },
      fontFamily: {
        base: 'var(--font-family-base)',
      }
    }
  }
}
```

### 常用组合（示例）

- Primary Button：
  - `bg-brand-600 hover:bg-brand-700 active:bg-brand-800 text-white rounded-full h-9 px-6`
- Card：
  - `bg-white rounded-lg shadow-3 p-6`
- Secondary Text：
  - `text-text-600 text-sm leading-[var(--font-lineheight-2)]`

---

## Example component reference design code

下面给出一组“按本项目 token 组装”的参考组件（用于你后续手写静态页面/复刻模块）。

> 这是参考设计代码（不是项目现有 class），核心目的是：**把 token 组合成可复用的组件外观**。

```html
<!-- Card -->
<section style="
  background: var(--color-white);
  border-radius: var(--corner-3);
  box-shadow: var(--shadow-3-down);
  padding: var(--s-6);
  color: var(--color-text1-4);
  font-family: var(--font-family-base);
">
  <h2 style="
    margin: 0 0 var(--s-3) 0;
    font-size: var(--font-size-title);
    font-weight: var(--font-weight-semi-bold);
    line-height: var(--font-lineheight-1);
    color: var(--color-text1-5);
  ">模块标题</h2>

  <p style="
    margin: 0 0 var(--s-5) 0;
    font-size: var(--font-size-body-1);
    line-height: var(--font-lineheight-2);
    color: var(--color-text1-3);
  ">这里是说明文案，使用次级文本灰阶与标准行高。</p>

  <div style="display:flex; gap: var(--s-3);">
    <!-- Primary Button -->
    <a href=\"#\" style=\"
      display:inline-flex;
      align-items:center;
      justify-content:center;
      height: var(--btn-size-l-height);
      padding: 0 var(--btn-size-l-padding);
      border-radius: var(--btn-size-l-corner);
      background: var(--btn-pure-primary-bg);
      color: var(--btn-pure-primary-color);
      border: 1px solid var(--btn-pure-primary-border-color);
      text-decoration:none;
      font-size: var(--btn-size-l-font);
      font-weight: var(--font-weight-medium);
    \">主按钮</a>

    <!-- Normal Button -->
    <a href=\"#\" style=\"
      display:inline-flex;
      align-items:center;
      justify-content:center;
      height: var(--btn-size-l-height);
      padding: 0 var(--btn-size-l-padding);
      border-radius: var(--btn-size-l-corner);
      background: var(--btn-pure-normal-bg);
      color: var(--btn-pure-normal-color);
      border: 1px solid var(--btn-pure-normal-border-color);
      text-decoration:none;
      font-size: var(--btn-size-l-font);
      font-weight: var(--font-weight-medium);
    \">次按钮</a>
  </div>
</section>
```

---

## 进一步补充建议（And so on…）

如果你要把这份指南“产品化”，建议再补充：

- **布局系统**：栅格/断点（xs/sm/md/lg/xl）与容器宽度
- **可访问性**：对比度、focus ring 规范、键盘可用性
- **状态矩阵**：每个组件的 Default/Hover/Active/Focus/Disabled/Loading 的视觉表
- **图标离线策略**：把 `--icon-font-path` 指向本地资源并提供版本管理



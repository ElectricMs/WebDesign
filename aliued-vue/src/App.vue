<template>
  <div class="page">
    <div v-if="status !== 'ready'" class="loading">
      <div class="title">AliUED (Vue 仿站)</div>
      <div class="desc">
        正在加载原站资源（home.css / home.js 及依赖），首次加载可能需要几秒钟…
      </div>
      <div v-if="status === 'error'" class="error">
        <div>加载失败：</div>
        <pre class="error-detail">{{ errorMessage }}</pre>
      </div>
    </div>

    <!-- 原站脚本会 ReactDOM.render 到这个节点 -->
    <div id="root"></div>
  </div>
</template>

<script setup>
import { onMounted, ref } from "vue";
import { loadCss, loadScript } from "./utils/loadExternal";

const status = ref("loading"); // loading | ready | error
const errorMessage = ref("");

onMounted(async () => {
  try {
    // 资源顺序参考：aliued.raw.html（对应 https://aliued.com/ 的加载方式）
    // 本项目已将依赖资源本地化到 /public/vendor 下（即运行时从 /vendor/* 加载）
    // 1) polyfill
    await loadScript("/vendor/polyfill.min.js");

    // 2) external libs (moment + react + react-dom)
    await loadScript("/vendor/moment.min.js");
    await loadScript("/vendor/react.production.min.js");
    await loadScript("/vendor/react-dom.production.min.js");

    // 3) alifd next
    await loadScript("/vendor/next.min.js");

    // 4) css
    await loadCss("/vendor/crated-seller.css");
    await loadCss("/vendor/home.css");

    // 5) app
    await loadScript("/vendor/home.js");

    status.value = "ready";
  } catch (e) {
    status.value = "error";
    errorMessage.value = e instanceof Error ? e.message : String(e);
  }
});
</script>

<style scoped>
.page {
  min-height: 100vh;
}

.loading {
  position: sticky;
  top: 0;
  z-index: 999999;
  padding: 12px 16px;
  background: rgba(0, 0, 0, 0.82);
  color: #fff;
  backdrop-filter: blur(8px);
}

.title {
  font-weight: 600;
  font-size: 14px;
  line-height: 20px;
}

.desc {
  margin-top: 4px;
  opacity: 0.85;
  font-size: 12px;
  line-height: 18px;
}

.error {
  margin-top: 8px;
  color: #ffd1d1;
}

.error-detail {
  margin: 6px 0 0;
  white-space: pre-wrap;
  word-break: break-word;
  font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    "Courier New", monospace;
  font-size: 12px;
}
</style>

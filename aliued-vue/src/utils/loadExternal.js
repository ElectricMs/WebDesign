const loaded = new Map();

export function loadCss(href) {
  if (!href) return Promise.reject(new Error("loadCss: href 不能为空"));
  if (loaded.has(href)) return loaded.get(href);

  const p = new Promise((resolve, reject) => {
    const link = document.createElement("link");
    link.rel = "stylesheet";
    link.href = href;
    link.onload = () => resolve();
    link.onerror = () => reject(new Error(`CSS 加载失败: ${href}`));
    document.head.appendChild(link);
  });

  loaded.set(href, p);
  return p;
}

export function loadScript(src) {
  if (!src) return Promise.reject(new Error("loadScript: src 不能为空"));
  if (loaded.has(src)) return loaded.get(src);

  const p = new Promise((resolve, reject) => {
    const script = document.createElement("script");
    script.src = src;
    script.async = false; // 保证依赖顺序
    script.onload = () => resolve();
    script.onerror = () => reject(new Error(`脚本加载失败: ${src}`));
    document.head.appendChild(script);
  });

  loaded.set(src, p);
  return p;
}



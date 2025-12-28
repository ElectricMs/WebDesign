<template>
  <section class="hero">
    <div class="banner-content">
      <img class="banner-img" src="/assets/scene.svg" alt="" />
      <img class="banner-img-open" src="/assets/hero.svg" alt="" />

      <div class="banner-center-block">
        <img class="banner-center-text-img" src="/assets/hero.svg" alt="Alibaba.com Design" />
        <div class="banner-center-text">我们讲述品牌故事，传递价值理念。</div>
        <button class="banner-center-btn" type="button" @click="scrollToContent">
          Explore Design
        </button>
      </div>
    </div>
  </section>
</template>

<script setup>
function scrollToContent() {
  const el = document.getElementById("content");
  if (el) el.scrollIntoView({ behavior: "smooth", block: "start" });
}
</script>

<style scoped>
.hero {
  background: #000;
  padding-bottom: 24px;
}

/* banner-content 的关键尺寸/配色由 aliued-home.css 提供，这里补一些更像“首屏”的细节 */
.banner-img,
.banner-img-open {
  object-fit: cover;
  opacity: 0.12;
}

.banner-img-open {
  opacity: 0.18;
}

.banner-center-text-img {
  filter: drop-shadow(0 8px 24px rgba(0, 0, 0, 0.35));
}

.banner-center-btn {
  cursor: pointer;
  border-radius: 2px;
}
</style>



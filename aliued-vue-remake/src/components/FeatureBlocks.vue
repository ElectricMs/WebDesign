<template>
  <section class="blocks" id="content">
    <div class="container">
      <div class="grid">
        <a v-for="b in blocks" :key="b.title" class="card block-3-item-container" href="#" @click.prevent>
          <img class="item-img-1 card-img" :src="b.img1" alt="" />
          <img class="item-img-2 card-img" :src="b.img2" alt="" />

          <div class="item-text-2">
            <div class="title">{{ b.title }}</div>
            <div class="desc">{{ b.desc }}</div>
          </div>
        </a>
      </div>
    </div>
  </section>
</template>

<script setup>
const blocks = [
  {
    title: "Guidelines",
    desc: "品牌视觉与体验原则",
    img1: "/assets/gallery-1.svg",
    img2: "/assets/gallery-2.svg"
  },
  {
    title: "Components",
    desc: "组件规范与使用示例",
    img1: "/assets/gallery-2.svg",
    img2: "/assets/gallery-3.svg"
  },
  {
    title: "Patterns",
    desc: "交互模式与最佳实践",
    img1: "/assets/gallery-3.svg",
    img2: "/assets/gallery-1.svg"
  }
];
</script>

<style scoped>
.blocks {
  padding: 28px 0 60px;
  background: #fff;
}

.grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 16px;
}

.card {
  position: relative;
  height: 240px;
  border-radius: 8px;
  overflow: hidden;
  background: #111;
  box-shadow: var(--shadow-2-down, 0px 4px 8px 0px rgba(0, 0, 0, 0.08));
}

.card-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  opacity: 0.55;
  transform: scale(1.02);
}

.item-text-2 .title {
  font-size: 18px;
  font-weight: 600;
  letter-spacing: 0.2px;
}

.item-text-2 .desc {
  margin-top: 6px;
  font-size: 12px;
  color: rgba(255, 255, 255, 0.72);
}
</style>



<template>
  <footer class="footer">
    <div class="container inner">
      <div class="brand">
        <div class="name">Alibaba.com Design</div>
        <div class="sub">AliUED · Vue 本地仿制页面</div>
      </div>
      <div class="links">
        <a href="#" @click.prevent>Privacy</a>
        <a href="#" @click.prevent>Terms</a>
        <a href="#" @click.prevent>Contact</a>
      </div>
    </div>
  </footer>
</template>

<style scoped>
.footer {
  background: #000;
  color: #fff;
  padding: 24px 0;
}

.inner {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.name {
  font-size: 14px;
  font-weight: 600;
}

.sub {
  margin-top: 6px;
  font-size: 12px;
  color: rgba(255, 255, 255, 0.65);
}

.links {
  display: flex;
  gap: 14px;
  font-size: 12px;
  color: #979797;
}

.links a:hover {
  color: #fff;
}
</style>



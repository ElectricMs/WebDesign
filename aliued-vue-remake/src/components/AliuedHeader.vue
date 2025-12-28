<template>
  <header class="aliued-header">
    <div class="design-nav">
      <a class="action-area-logo" href="#" @click.prevent>
        <img class="item-img-1" src="/assets/hero.svg" alt="AliUED" />
        <img class="item-img-2" src="/assets/scene.svg" alt="AliUED" />
      </a>

      <nav class="nav">
        <ul class="next-menu-content">
          <li v-for="item in items" :key="item" class="next-nav-item">
            <a class="next-menu-item-text link" href="#" @click.prevent>{{ item }}</a>
          </li>
        </ul>
      </nav>
    </div>
  </header>
</template>

<script setup>
const items = ["Guidelines", "Components", "Patterns", "Resources", "About"];
</script>

<style scoped>
.aliued-header {
  background: #000;
  padding: 18px 0;
}

/* 复刻 Next Menu 的类名结构，复用 home.css 对 .design-nav/.next-nav-item 的样式 */
.nav {
  display: flex;
  align-items: center;
}

.next-menu-content {
  display: flex;
  align-items: center;
  list-style: none;
  padding: 0;
  margin: 0;
}

.next-nav-item {
  display: flex;
  align-items: center;
  padding: 6px 10px;
  border-radius: 0;
}

.link {
  display: inline-flex;
  align-items: center;
  line-height: 20px;
}
</style>



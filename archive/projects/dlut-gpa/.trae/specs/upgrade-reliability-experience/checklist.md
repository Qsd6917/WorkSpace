# Checklist

- [ ] `npm run test` 能够成功运行并显示绿色通过状态。
- [ ] `gpaService.ts` 的测试覆盖率达到 90% 以上。
- [ ] 构建产物 (`dist/`) 中包含 `sw.js` (Service Worker) 和 `manifest.webmanifest`。
- [ ] 在浏览器开发者工具的 "Application" 面板中能看到 Service Worker 激活。
- [ ] 离线模式下（Network: Offline）刷新页面，应用仍能正常加载。
- [ ] 暗黑模式切换正常，且刷新页面后状态保持。

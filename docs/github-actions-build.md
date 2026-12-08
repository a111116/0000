# GitHub Actions 构建准备

工作流：`.github/workflows/doubao-plugin-roundtrip.yml`

当前阶段只做 **DEX 反汇编/重组往返验证**，导出插件 Hook 的 Smali 源码，并生成带有测试签名的测试 APK。它不会改变插件功能，也不是拟静补丁成品。

## 输入 APK

工作流从本仓库的 GitHub Release 下载输入插件 APK，避免把第三方 APK 直接提交到仓库 Git 历史。默认参数：

- Release tag：`input-plugin-2.10.12`
- 资产文件名：`doubao-beautification-2.10.12.apk`

只上传「豆包美化 2.10.12」LSP 插件 APK，不要上传豆包输入法原版 APK。

## 运行方式

在 GitHub 的 Actions 页面选择 **Doubao plugin DEX round-trip validation**，点击 Run workflow，选择 `doubao-style-work` 分支并使用上述参数。

工作流也已加入 `release: published` 触发器；但 GitHub 只会从默认分支加载 Release 事件工作流，因此若要靠发布 Release 自动触发，需先将该工作流合并到默认分支。当前隔离分支仍可通过手动 Run workflow 执行。

## 隐私与公开范围

仓库目前是公开仓库。将插件 APK 作为 Release 资产上传，会让任何人都能下载它。上传前请确认公开范围符合预期。若不希望公开 APK，需要改用私有仓库或私有制品存储。

## 输出

成功后，Actions 会提供名为 `doubao-plugin-hook-inspection-and-roundtrip` 的短期构建产物，其中包含：

- `plugin-smali-source.zip`：完整插件 Smali 导出
- `hook-smali/`：重点 Hook 类源码
- `SMALI_INSPECTION_STATUS.txt`：导出说明
- `doubao-plugin-roundtrip-TEST-ONLY.apk`：DEX 往返测试包
- `BUILD_STATUS.txt`：构建状态

测试 APK 使用临时测试密钥重新签名，不能覆盖安装原插件，也不代表拟静效果已经实现。它只用于确认 DEX 工具链和 APK 重打包流程可运行。

## 下一阶段

拿到 Smali 后，先审查 `InputTweaksHook` 的两个 `drawText` 重载注册方式及回调字节码，再增加独立的 10 参数文字颜色 Hook。颜色修改应只作用于按键矩形内部的普通字符，并排除工具栏图标/特殊字形；不能把颜色参数错误地套用到 9 参数重载。审查通过后再放入 `patches/smali/`，由工作流构建测试模块。

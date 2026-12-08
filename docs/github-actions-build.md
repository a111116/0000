# GitHub Actions 构建准备

工作流：`.github/workflows/doubao-plugin-roundtrip.yml`

当前阶段只做 **DEX 反汇编/重组往返验证**，并生成带有测试签名的测试 APK。它不会改变插件功能，也不是拟静补丁成品。

## 为什么需要 Release 资产

工作流从本仓库的 GitHub Release 下载输入插件 APK，避免把第三方 APK 直接提交到仓库 Git 历史。默认参数：

- Release tag：`input-plugin-2.10.12`
- 资产文件名：`doubao-beautification-2.10.12.apk`

上传后，在 GitHub 的 Actions 页面选择 **Doubao plugin DEX round-trip validation**，点击 Run workflow，选择 `doubao-style-work` 分支并使用上述参数。

## 上传前的隐私确认

仓库目前是公开仓库。将插件 APK 作为 Release 资产上传，会让任何人都能下载它。不要在没有确认的情况下公开上传。

如果不希望公开插件 APK，需要先把构建输入放到私有仓库/私有制品存储，再调整工作流的下载来源。

## 输出

成功后，Actions 会提供名为 `doubao-plugin-dex-roundtrip-test-only` 的短期构建产物，其中包含：

- `doubao-plugin-roundtrip-TEST-ONLY.apk`
- `BUILD_STATUS.txt`

这个 APK 使用临时测试密钥重新签名，不能覆盖安装原插件，也不代表拟静效果已经实现。它只用于确认 DEX 工具链和 APK 重打包流程可运行。

## 下一阶段

DEX 往返验证成功后，再把经过审查的 Smali 修改放入 `patches/smali/`，由工作流覆盖反汇编目录中的对应类并重新构建。只有加入实际补丁并通过静态检查后，才会生成正式的拟静测试包。

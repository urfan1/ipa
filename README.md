# 生成公开可下载的未签名 IPA（无需证书）

此仓库工作流只做 iOS Release 编译与 IPA 容器打包：
- 不导入证书
- 不配置 provisioning profile
- 不执行代码签名
- 产物为 `PaymentDetailDemo-unsigned.ipa`

## 执行方式
1. 打开仓库 Actions。
2. 选择 `Build Unsigned IPA`。
3. 点击 `Run workflow`。
4. 等待 macOS runner 完成构建。
5. 在运行记录的 Artifacts 或仓库 Releases 中下载 `PaymentDetailDemo-unsigned.ipa`。

## 重要限制
未签名 IPA 不能直接安装到普通 iPhone。你需要自行使用适合你的签名方式签名后再安装。
本工作流会在 GitHub-hosted macOS runner 上执行；当前对话环境不能直接启动 GitHub Actions 或代替你访问 GitHub，因此需要你把工程上传到自己的仓库并点击 Run workflow。

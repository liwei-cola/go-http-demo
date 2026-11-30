# go-http-demo

最小 Go HTTP Hello World 服务，无第三方 Go 依赖。

- 监听端口：8080
- GET / 返回：Hello, World!
- Docker 运行用户：非 root

## 本地运行

```sh
go test ./...
go run .
curl http://localhost:8080/
```

## 构建并发布版本镜像

在 GitHub 的 Actions 中打开 **Build and publish Docker image**，点击 **Run workflow**，填写 `version`（例如 `v0.0.1`）。

工作流会校验版本格式、运行 Go 单元测试、构建 Docker 镜像、启动容器进行 HTTP 冒烟测试，再推送镜像到 GHCR。

版本支持 `vMAJOR.MINOR.PATCH`，例如 `v0.0.1`。这里的版本作为 **Docker 镜像 tag**，不会自动创建 Git tag。

镜像：`ghcr.io/liwei-cola/go-http-demo:v0.0.1`。

```sh
docker pull ghcr.io/liwei-cola/go-http-demo:v0.0.1
docker run --rm -p 8080:8080 ghcr.io/liwei-cola/go-http-demo:v0.0.1
curl http://localhost:8080/
```

默认构建 linux/amd64。ARM 机器可使用 `--platform linux/amd64` 运行。

工作流只使用 GitHub 自带的 `GITHUB_TOKEN`，不需要新增仓库密钥。私有 GHCR 镜像在本地拉取前，需要使用拥有 `read:packages` 权限的凭据登录 `ghcr.io`。

## Demo 分支

此分支用于演示代码提交与分支协作，不改变服务运行行为。

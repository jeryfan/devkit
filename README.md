# 容器服务管理

在本目录直接运行 `./service.sh <操作> <Compose服务名>`，需要 Docker 和 Docker Compose。无需安装命令、创建符号链接或修改环境变量。

```sh
./service.sh list             # 列出 Compose 服务名
./service.sh start proxy      # 创建并后台启动
./service.sh stop proxy       # 停止，保留容器和数据
./service.sh down proxy       # 停止并删除指定服务的容器
./service.sh restart moltis   # 重启已有容器
./service.sh status 1panel    # 查看状态
./service.sh logs anylisten   # 跟踪日志，Ctrl+C 退出
./service.sh --help
```

只接受“操作在前，服务名在后”。服务名直接交给 Compose 处理，不提供别名或特殊的 `all` 名称；启停等操作必须指定一个服务。

`start` 使用 `up -d`，`restart` 只重启已有容器。`down` 不传 `-v`，默认不删除数据卷，外部网络也不会被删除。脚本不修改 Compose 配置，也不自动准备外部网络或挂载文件。

测试使用模拟 Docker，不启停真实容器：

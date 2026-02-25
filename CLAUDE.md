# DevKit - 个人开发工具集

个人本地服务和开发工具的 Docker 编排集合，用于开发、测试和娱乐。

## 目录结构

```
devkit/
├── docker-compose.yaml    # 服务编排配置
├── CLAUDE.md             # 本文档
└── volumes/              # 各服务数据目录
    ├── jenkins/          # Jenkins 数据
    ├── anylisten/        # AnyListen 音乐服务
    └── ...               # 新增服务
```

## 快速开始

```bash
# 启动所有服务
docker compose up -d

# 查看运行状态
docker compose ps

# 查看日志
docker compose logs -f [服务名]

# 停止服务
docker compose down
```

## 服务列表

| 服务 | 端口 | 说明 |
|------|------|------|
| jenkins | 8080/50000 | CI/CD 自动化服务器 |
| anylisten | 9500 | Web 版音乐播放器 |

## 数据持久化

所有服务数据统一映射到 `data/` 目录下，按服务名分文件夹存储，便于管理和备份。

## 环境要求

- Docker Engine 20.10+
- Docker Compose 2.0+

## 维护

- 定期检查各服务镜像更新
- 重要数据及时备份
- 不需要的服务及时清理以释放资源

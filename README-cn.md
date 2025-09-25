# Discourse 禁用关于话题

一个 Discourse 插件，用于禁用在创建新分类时自动创建"关于"话题的功能。

## 功能特性

- 阻止为新分类自动创建关于话题
- 通过管理设置简单开关控制
- 不影响现有分类及其关于话题

## 安装

1. 在 `app.yml` 中添加插件：
```yaml
hooks:
  after_code:
    - exec:
        cd: $home/plugins
        cmd:
          - git clone https://github.com/ChinaLHR/discourse-disable-about-topic.git
```

2. 重建容器：
```bash
./launcher rebuild app
```

## 配置

1. 在 管理员 → 插件 中启用插件
2. 进入 管理员 → 设置 → 禁用关于话题
3. 启用"禁用创建新分类时自动创建关于话题"

## 工作原理

启用后，此插件会阻止 Discourse 在创建新分类时自动创建关于话题。现有的关于话题不受影响。

## 许可证

MIT

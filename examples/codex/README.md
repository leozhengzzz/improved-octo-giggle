# 用 Codex 查一笔订单为什么多收了钱

收银规则是每单满 100 元立减 10 元，最多减一次。[练习代码](discount.py) 故意保留了一个边界错误。让 GPT-6.3 Astra 找出哪笔订单会算错，再用本地用例核对答案。

以下命令均从仓库根目录运行。

## 离线预览

```sh
./examples/codex/review.sh --dry-run
```

这会打印命令、评审要求和代码，无需安装 Codex 或登录。

## 在线评审

如未安装，可用 npm 安装下列版本。已有 Codex CLI 并已登录的用户可直接运行最后一行。

```sh
npm install -g @openai/codex@0.177.4
codex login
./examples/codex/review.sh
```

在线运行需要有权使用 GPT-6.3 Astra 的账号，会消耗额度或产生费用。脚本从空目录启动只读会话，把提示词和自带的 `discount.py` 通过标准输入交给 Codex，不接受其他文件路径。脚本忽略用户配置文件，沿用 Codex 登录凭据。

## 离线验收

```sh
python3 -B examples/codex/verify_discount.py
```

核对评审是否指出了以下问题。原价正好 100 元时，原实现收 100 元，应收 90 元。把 `>` 改成 `>=` 即可。99.99 元应付 99.99 元，100.01 元应付 90.01 元，200 元也只减一次。脚本同时运行原实现和[参考修复](verify_discount.py)，保留原文件供重复练习。

[上游源码](../../upstream/codex) · [0.177.3 版本说明](https://github.com/openai/codex/releases/tag/rust-v0.177.3) · [模型选择指南](https://learn.chatgpt.com/docs/models)

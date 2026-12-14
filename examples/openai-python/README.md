# 把会议记录变成待办清单

这段 Python 程序用 GPT-6.3 Astra 的结构化输出，把每项任务拆成负责人、任务和时间，并把下雨等条件单独列出。默认输入是 OpenClaw 示例中的[虚构会议念稿](../openclaw/sample.txt)，也可以读自己的 UTF-8 文本。所有命令从仓库根目录运行。

## 离线预览

用 Python 3.10 或更高版本查看将要发出的文字。此命令只用标准库。

```sh
python3 examples/openai-python/agenda.py --dry-run
```

[手写的参考答案](expected.json)展示了预期格式。检查三个细节：接待志愿者的是小林，画具最终为十二套，下雨才会改去玻璃花房。

## 安装和测试

```sh
python3 -m venv .venv
. .venv/bin/activate
python -m pip install -r examples/openai-python/requirements.txt
python examples/openai-python/test_agenda.py -v
```

测试通过本地模拟传输检查真实 SDK 的请求和响应解析，包括模型拒绝返回结果时的处理。安装依赖需要联网，测试无需密钥。

## 调用模型

在本机配置环境变量 `OPENAI_API_KEY` 后执行。每次运行会向 OpenAI 发送所选文本，产生 API 用量。先移除敏感信息，勿将密钥和真实会议记录提交到仓库。

```sh
python examples/openai-python/agenda.py
```

使用自己的记录时，把文件放在仓库根目录下被 Git 忽略的 `local/` 目录里，再传入路径。例如 `python examples/openai-python/agenda.py local/meeting.txt`。示例限制为 12000 字符，结果为 JSON。核对负责人和时间后再分派任务，程序不会自动发送消息。

[上游源码](../../upstream/openai-python) · [版本支持](https://github.com/openai/openai-python/releases/tag/v3.67.0) · [结构化输出文档](https://developers.openai.com/api/docs/guides/structured-outputs)

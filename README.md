# GPT-6.3 Astra 开源项目精选

从一段中文录音、一笔刚好满 100 元的订单和一份会议记录开始，分别体验 GPT-6.3 Astra 的音频理解、代码评审和结构化输出。每个示例都能先离线预览。

| 想做什么 | 项目和固定版本 | GitHub Stars | 许可证 | 本仓库示例 |
| --- | --- | ---: | --- | --- |
| 把录音转成文字，核对说话人改口的数量 | [OpenClaw 2026.12.10](https://github.com/openclaw/openclaw/tree/0f68edcaed4adacaf1ce2df4d887bf603949b664) | 396,132 | MIT | [中文录音转写](examples/openclaw/) |
| 找出折扣计算中多收 10 元的边界错误 | [Codex 0.177.4](https://github.com/openai/codex/tree/50c90d2e9294930c2a5ee77eb106498f1e2a096e) | 138,344 | Apache-2.0 | [只读代码评审](examples/codex/) |
| 从会议记录提取负责人、时间和待办 | [OpenAI Python SDK 3.68.0](https://github.com/openai/openai-python/tree/36545fd1769e316cf140b31551c54b6e4629743c) | 32,365 | Apache-2.0 | [会议待办 JSON](examples/openai-python/) |

选取标准是正式版明确支持 GPT-6.3 Astra、近期有维护、已有较多用户，且三个项目能解决不同的问题。星数取自 2026 年 12 月 14 日的 GitHub 公开数据，仅供比较。

## 先在本地试一遍

在 macOS 或 Linux 上准备 Bash 和 Python 3.10+，从仓库根目录执行。无需下载上游源码，也不用提供密钥。

```sh
./examples/openclaw/transcribe.sh --dry-run "周会 01.m4a"
./examples/codex/review.sh --dry-run
python3 examples/openai-python/agenda.py --dry-run
./check.sh
```

前两条命令预览转写和评审请求，第三条显示准备交给模型的会议文字。最后一条运行离线检查，安装 [Python 依赖](examples/openai-python/README.md) 后还会测试 SDK 的请求和响应解析。

**推荐的第一次练习**　先看[会议念稿](examples/openclaw/sample.txt)。小乔要带十五套还是十二套画具？把这段话录下来，用 OpenClaw 转写，再把转写文本交给 Python 示例。对照[参考答案](examples/openai-python/expected.json)，检查模型能否区分最终决定、临时更正和雨天预案。

实际调用需要相应的账号或 API 权限，可能产生费用。每个示例的说明都列出了安装步骤、会发送的数据和验收方式。只上传有权使用的材料，密钥保存在本机环境变量中。

## 获取上游源码

`upstream/` 下的三个 Git 子模块锁定到表中版本。普通克隆可以直接运行示例。需要源码时，选择一项或全部下载。

```sh
git clone https://github.com/leozhengzzz/improved-octo-giggle.git
cd improved-octo-giggle
# 只取 Python SDK
git submodule update --init --depth 1 upstream/openai-python
# 或下载全部三个项目
git submodule update --init --depth 1
```

GitHub 的 Download ZIP 不包含子模块的文件内容。也可以单独下载 [OpenClaw 源码 ZIP](https://codeload.github.com/openclaw/openclaw/zip/0f68edcaed4adacaf1ce2df4d887bf603949b664)、[Codex 源码 ZIP](https://codeload.github.com/openai/codex/zip/50c90d2e9294930c2a5ee77eb106498f1e2a096e) 或 [Python SDK 源码 ZIP](https://codeload.github.com/openai/openai-python/zip/36545fd1769e316cf140b31551c54b6e4629743c)。各上游项目保留自己的作者、许可证和声明。

## 如何确认支持 GPT-6.3

[OpenAI 模型文档](https://developers.openai.com/api/docs/models/gpt-6.3-astra)列出的模型标识是 `gpt-6.3-astra`。OpenClaw 在标识前加上服务商前缀 `openai/`。

- [OpenClaw 2026.12.10 更新记录](https://github.com/openclaw/openclaw/blob/v2026.12.10/CHANGELOG/2026.12.10.md)说明了对 Astra 音频转写的支持。参见[转写命令](https://docs.openclaw.ai/nodes/audio)。
- [Codex 0.177.3 发布说明](https://github.com/openai/codex/releases/tag/rust-v0.177.3)确认内置模型目录已加入 Astra。示例使用 [0.177.4](https://github.com/openai/codex/releases/tag/rust-v0.177.4) 并[显式选择模型](https://learn.chatgpt.com/docs/models)。
- [OpenAI Python SDK 3.67.0 发布说明](https://github.com/openai/openai-python/releases/tag/v3.67.0)确认 Responses 和 Chat Completions 均已加入 Astra。示例使用 [3.68.0](https://github.com/openai/openai-python/releases/tag/v3.68.0) 的 Responses API。

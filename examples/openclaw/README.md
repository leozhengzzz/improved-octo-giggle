# 用 OpenClaw 转写一段中文录音

在本目录运行命令。先预览，文件可以暂时不存在。此步骤无需 OpenClaw 或 API 密钥。

```bash
./transcribe.sh --dry-run "周会 01.m4a"
./check.sh
```

`check.sh` 用本地替身核对文件名和模型参数，全程离线。

## 转写自己的录音

1. 用手机朗读[虚构会议念稿](sample.txt)，把录音保存为 `周会 01.m4a`，也可以换成自己的文件路径。仅使用有权上传的音频。
2. 准备 Node.js（`>=24.16.0 <25` 或 `>=26.1.0`）。如未安装 OpenClaw，运行 `npm install -g openclaw@2026.12.10`。
3. 在本地环境中配置 `OPENAI_API_KEY`，或使用 OpenClaw 已配置的 OpenAI Platform API 密钥。ChatGPT 订阅无法单独完成这项转写。以下命令会把录音发送给 OpenAI，按 GPT-6.3 Astra 推理计费。

```bash
./transcribe.sh "周会 01.m4a"
```

核对转写结果中的时间、数量和负责人，尤其注意“十五套”更正为“十二套”的细节。支持 WAV、MP3、M4A、OGG 和音频 WebM，最长 20 分钟，编码后的数据 URL 不得超过 50 MiB。OpenClaw 本地配置可能有更低的上限。

[上游源码](../../upstream/openclaw) · [正式版说明](https://docs.openclaw.ai/releases/2026.12.10) · [Astra 音频转写](https://docs.openclaw.ai/nodes/audio) · [命令参数](https://docs.openclaw.ai/cli/infer)

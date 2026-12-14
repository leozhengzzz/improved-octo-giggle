"""拦截 SDK 的 HTTP 请求，用手写的示例回复测试真实的序列化和解析过程。"""
import json
from pathlib import Path
import unittest

import httpx2
from openai import OpenAI

from agenda import SAMPLE, extract

EXAMPLE = json.loads(Path(__file__).with_name("expected.json").read_text(encoding="utf-8"))


class AgendaTest(unittest.TestCase):
    def run_example(self, content):
        text = SAMPLE.read_text(encoding="utf-8").strip()

        def respond(request):
            self.assertEqual(request.url.path, "/v1/responses")
            body = json.loads(request.content)
            self.assertEqual(body["model"], "gpt-6.3-astra")
            self.assertEqual(body["input"], text)
            self.assertIs(body["store"], False)
            self.assertEqual(body["text"]["format"]["type"], "json_schema")
            return httpx2.Response(200, json={
                "id": "resp_test", "object": "response", "status": "completed",
                "created_at": 1, "model": body["model"], "parallel_tool_calls": False,
                "tool_choice": "auto", "tools": [],
                "output": [{"type": "message", "id": "msg_test", "role": "assistant",
                            "status": "completed", "content": [content]}],
            })

        with OpenAI(api_key="offline-only", base_url="https://example.invalid/v1",
                    http_client=httpx2.Client(transport=httpx2.MockTransport(respond), trust_env=False),
                    max_retries=0) as client:
            return extract(client, text)

    def test_structured_response(self):
        result = self.run_example({"type": "output_text", "annotations": [],
                                   "text": json.dumps(EXAMPLE, ensure_ascii=False)})
        self.assertEqual(result, EXAMPLE)

    def test_refusal_is_not_an_empty_agenda(self):
        with self.assertRaisesRegex(ValueError, "结构化结果"):
            self.run_example({"type": "refusal", "refusal": "模拟拒绝"})


if __name__ == "__main__":
    unittest.main()

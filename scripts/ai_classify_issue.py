#!/usr/bin/env python3
"""
Phân loại issue tự động cho hệ thống RM (Bài 3 — mục 5.8, Chương 5).
- Nếu có biến môi trường ANTHROPIC_API_KEY: gọi Anthropic Messages API.
- Nếu có OPENAI_API_KEY: gọi OpenAI Chat Completions API.
- Nếu không có API key: chạy chế độ mô phỏng cục bộ (rule + lịch sử issue) để demo offline.
"""

import argparse
import json
import os
import re
import urllib.request
from collections import Counter
from typing import Any, Dict, List, Optional


VALID_TYPES = {"feature", "use-case", "bug", "non-functional"}
VALID_PRIORITIES = {"P0-Critical", "P1-High", "P2-Medium", "P3-Low"}


def build_prompt(title: str, body: str, history: List[Dict[str, Any]]) -> str:
    compact_history = [
        {
            "number": item.get("number"),
            "title": item.get("title"),
            "labels": [l.get("name") for l in item.get("labels", [])],
            "assignees": [a.get("login") for a in item.get("assignees", [])],
        }
        for item in history[:20]
    ]
    return (
        "Bạn là trợ lý RE (Requirements Engineering). Hãy phân tích issue sau và trả về DUY NHẤT một JSON object "
        "với các trường:\n"
        '- "type": một trong ["feature", "use-case", "bug", "non-functional"]\n'
        '- "priority": một trong ["P0-Critical", "P1-High", "P2-Medium", "P3-Low"]\n'
        '- "suggested_assignee": username phù hợp nhất từ lịch sử (hoặc null)\n'
        '- "reason": giải thích ngắn gọn 1 câu bằng tiếng Việt\n\n'
        f"Title: {title}\n"
        f"Body: {body}\n"
        f"History: {json.dumps(compact_history, ensure_ascii=False)}"
    )


def call_anthropic(prompt: str, api_key: str) -> Dict[str, Any]:
    payload = json.dumps(
        {
            "model": "claude-sonnet-4-20250514",
            "max_tokens": 250,
            "messages": [{"role": "user", "content": prompt}],
        }
    ).encode("utf-8")
    req = urllib.request.Request(
        "https://api.anthropic.com/v1/messages",
        data=payload,
        headers={
            "x-api-key": api_key,
            "anthropic-version": "2023-06-01",
            "content-type": "application/json",
        },
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=20) as resp:
        data = json.loads(resp.read().decode("utf-8"))
    text = data["content"][0]["text"]
    match = re.search(r"\{.*\}", text, flags=re.DOTALL)
    return json.loads(match.group(0) if match else text)


def call_openai(prompt: str, api_key: str) -> Dict[str, Any]:
    payload = json.dumps(
        {
            "model": "gpt-4o-mini",
            "temperature": 0,
            "response_format": {"type": "json_object"},
            "messages": [{"role": "user", "content": prompt}],
        }
    ).encode("utf-8")
    req = urllib.request.Request(
        "https://api.openai.com/v1/chat/completions",
        data=payload,
        headers={
            "Authorization": f"Bearer {api_key}",
            "content-type": "application/json",
        },
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=20) as resp:
        data = json.loads(resp.read().decode("utf-8"))
    return json.loads(data["choices"][0]["message"]["content"])


def simulate_classification(title: str, body: str, history: List[Dict[str, Any]]) -> Dict[str, Any]:
    text = f"{title} {body}".lower()

    if any(k in text for k in ["[bug]", "lỗi", "crash", "error", "fail", "không thanh toán được", "500"]):
        issue_type = "bug"
    elif any(k in text for k in ["[supl]", "hiệu năng", "bảo mật", "giây", "ccu", "uptime", "sẵn sàng", "wcag"]):
        issue_type = "non-functional"
    elif any(k in text for k in ["[feat]", "tính năng", "module", "epic"]):
        issue_type = "feature"
    else:
        issue_type = "use-case"

    if any(k in text for k in ["khẩn", "crash", "thanh toán", "bảo mật", "blocker", "không đăng nhập được"]):
        priority = "P0-Critical"
    elif any(k in text for k in ["phản hồi", "đặt hàng", "giao hàng", "chậm", "bắt buộc", "must-have"]):
        priority = "P1-High"
    elif any(k in text for k in ["đánh giá", "voucher", "khuyến mãi", "thông báo"]):
        priority = "P2-Medium"
    else:
        priority = "P3-Low"

    assignee_counts: Counter[str] = Counter()
    for item in history:
        labels = {l.get("name", "") for l in item.get("labels", [])}
        if issue_type in labels:
            for a in item.get("assignees", []):
                login = a.get("login")
                if login:
                    assignee_counts[login] += 1

    suggested_assignee: Optional[str] = assignee_counts.most_common(1)[0][0] if assignee_counts else None
    reason = (
        f"[Simulation] Phát hiện từ khóa phù hợp loại '{issue_type}', mức ưu tiên '{priority}'"
        + (f"; gợi ý '{suggested_assignee}' vì có nhiều issue '{issue_type}' nhất trong lịch sử." if suggested_assignee else ".")
    )
    return {
        "type": issue_type,
        "priority": priority,
        "suggested_assignee": suggested_assignee,
        "reason": reason,
    }


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--title", required=True)
    parser.add_argument("--body", default="")
    parser.add_argument("--history", default="")
    parser.add_argument("--output", default="")
    args = parser.parse_args()

    history: List[Dict[str, Any]] = []
    if args.history and os.path.exists(args.history):
        with open(args.history, "r", encoding="utf-8") as f:
            history = json.load(f)

    prompt = build_prompt(args.title, args.body, history)
    anthropic_key = os.getenv("ANTHROPIC_API_KEY", "").strip()
    openai_key = os.getenv("OPENAI_API_KEY", "").strip()

    try:
        if anthropic_key:
            result = call_anthropic(prompt, anthropic_key)
        elif openai_key:
            result = call_openai(prompt, openai_key)
        else:
            result = simulate_classification(args.title, args.body, history)
    except Exception as exc:
        result = simulate_classification(args.title, args.body, history)
        result["reason"] += f" (Fallback do lỗi API: {exc})"

    if result.get("type") not in VALID_TYPES:
        result["type"] = "use-case"
    if result.get("priority") not in VALID_PRIORITIES:
        result["priority"] = "P2-Medium"

    output_text = json.dumps(result, ensure_ascii=False, indent=2)
    if args.output:
        with open(args.output, "w", encoding="utf-8") as f:
            f.write(output_text + "\n")
    print(output_text)


if __name__ == "__main__":
    main()

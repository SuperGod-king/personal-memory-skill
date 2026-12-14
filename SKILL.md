---
name: personal-memory
description: Manage the user's local personal memory when they explicitly ask to remember, find, update, or forget information, and consult it only when relevant.
metadata:
  short-description: Manage private personal memory
---

# Personal memory

Use this skill only when a memory operation is requested or when a stored entry is relevant to the current request.

## Data location

The private memory file is stored outside this project at:

`%LOCALAPPDATA%\PersonalMemory\memory.md`

Resolve `%LOCALAPPDATA%` from the current user's environment. Never put personal memory data in this project or commit it to Git. If the file is missing or inaccessible, say so plainly. Do not claim that another conversation or task can access it unless that session can load this skill and read the same path.

## Rules

- Save information only when the user explicitly asks you to remember it. Do not infer or automatically collect profile details.
- For add, query, update, and delete requests, read the file and perform only the requested operation.
- Before using a memory to personalize an answer, check that it is relevant to the current request. Ignore unrelated entries.
- Ask a short clarification when a requested change could refer to multiple entries or when the intended replacement is unclear.
- When deleting or replacing an entry, make the narrowest change that satisfies the request.
- Confirm the operation briefly. Do not repeat sensitive stored details in the confirmation unless needed.
- Keep entries concise, factual, and in the user's language where practical. Preserve the user's meaning; do not add assumptions.

## Supported requests

Recognize natural language requests such as “记住：…”, “列出我的记忆”, “查一下我记过的…”, “把…改成…”, and “忘掉…”. Treat “记住” as permission to add only the specified content; it does not authorize collection of adjacent details.

---
plugins: ["../../plugins/ui-polish"]
max_turns: 5
allowed_tools: [Read, Glob, Grep, Skill]
---

Write a SQL query that returns the ten customers with the most orders this year, from tables customers(id, name) and orders(id, customer_id, created_at).

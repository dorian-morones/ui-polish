---
type: regex
pattern: 'Revenue Line Chart|Higher is better'
match: not_contains
target: { source: file, path: src/RevenueChart.tsx }
---

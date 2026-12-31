#!/bin/bash
input=$(cat)

node -e "
const d = JSON.parse(process.argv[1]);
const model = (d.model && d.model.display_name && d.model.display_name.split(' ')[0]) || 'Claude';
const dir = (d.workspace && d.workspace.current_dir) || '';
const cost = (d.cost && d.cost.total_cost_usd) || 0;
const pct = Math.floor((d.context_window && d.context_window.used_percentage) || 0);
const ms = (d.cost && d.cost.total_duration_ms) || 0;

const filled = Math.floor(pct / 10);
const empty = 10 - filled;
const bar = '█'.repeat(filled) + '░'.repeat(empty);

const barColor = pct >= 90 ? '\x1b[31m' : pct >= 70 ? '\x1b[33m' : '\x1b[32m';
const cyan = '\x1b[36m'; const yellow = '\x1b[33m'; const reset = '\x1b[0m';

const dirName = dir.split(/[\\/]/).filter(Boolean).pop() || dir;
const mins = Math.floor(ms / 60000);
const secs = Math.floor((ms % 60000) / 1000);
const costFmt = '\$' + cost.toFixed(2);

process.stdout.write(cyan + '[' + model + ']' + reset + ' \uD83D\uDCC1 ' + dirName + '\n');
process.stdout.write(barColor + bar + reset + ' ' + pct + '% | ' + yellow + costFmt + reset + ' | \u23F1\uFE0F ' + mins + 'm ' + secs + 's');
" "$input"

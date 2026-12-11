# lua-lings

An interactive, hands-on learning course for the Lua programming language, inspired by [Ziglings](https://github.com/ziglings/exercises) and [Rustlings](https://github.com/rust-lang/rustlings).

## Learning Philosophy

lua-lings teaches Lua through small, focused exercises that explore the language itself — not generic algorithmic problems. Each exercise demonstrates a specific Lua concept, from basic values to advanced metatables and coroutines.

**The goal**: understand how Lua works, not just how to solve puzzles.

## Target Audience

- Programmers new to Lua who want to learn by doing
- Developers migrating from other languages who need to understand Lua's idiosyncrasies
- Anyone who wants to deepen their understanding of Lua's semantics

## Prerequisites

- Basic programming experience (any language)
- A terminal/command line
- **Lua 5.5** installed

## Required Lua Version

**Lua 5.5** (specifically 5.5.0 or later)

This course targets Lua 5.5 and uses features introduced in 5.3–5.5 including:
- Integer/float distinction (`math.type`)
- Bitwise operators (`&`, `|`, `~`, `<<`, `>>`)
- Floor division (`//`)
- Compound assignment patterns (`x = x + n`)
- `<close>` variables (to-be-closed)
- `global` declaration mode
- UTF-8 library
- `warn()` function

### Installing Lua 5.5

```bash
# From source / 从源码安装
curl -L -R -O https://www.lua.org/ftp/lua-5.5.1.tar.gz
tar zxf lua-5.5.1.tar.gz
cd lua-5.5.1
make linux && make install

# Verify / 验证
lua -v
# Should show: Lua 5.5.x / 应显示：Lua 5.5.x
```

## Quick Start

```bash
# Clone the repository / 克隆仓库
git clone https://github.com/yourusername/lua-lings.git
cd lua-lings

# Run the first exercise / 运行第一个练习
lua run.lua
```

That's it! You should see the first exercise with a `TODO` marker.

## Normal Workflow

1. **Run** the course: `lua run.lua`
2. **See** the next incomplete exercise
3. **Open** the exercise file in your editor
4. **Fill in** the `TODO` values
5. **Run again**: `lua run.lua`
6. **Progress** to the next exercise

## Command Reference

| Command | Description |
|---------|-------------|
| `lua run.lua` | Run the next incomplete exercise |
| `lua run.lua 07` | Run a specific exercise by number |
| `lua run.lua list` | List all exercises and completion status |
| `lua run.lua hint 07` | Show all hints for exercise 07 |
| `lua run.lua hint 07 2` | Show hints 1–2 for exercise 07 |
| `lua run.lua explain 07` | Show explanation for exercise 07 |
| `lua run.lua reset` | Reset all progress |

## Hints

Each exercise has multiple hints that progress from subtle to explicit:

```bash
# Show all hints / 显示所有提示
lua run.lua hint 07

# Show only the first 2 hints / 只显示前 2 条提示
lua run.lua hint 07 2
```

## Explanations

After completing (or giving up on) an exercise, read the explanation:

```bash
lua run.lua explain 07
```

## Progress Tracking

Progress is stored in `.lua-lings-progress` in the repository root. Each completed exercise number is recorded on its own line.

```bash
# Check progress / 查看进度
lua run.lua list

# Reset everything / 重置全部进度
lua run.lua reset
```

## Course Structure

```
lua-lings/
├── run.lua                  # Main entry point / 主入口
├── lessons/                 # Exercise files (01–100) / 练习文件（01–100）
│   ├── 01_values_and_types.lua
│   ├── 02_nil.lua
│   └── ...
├── hints/                   # Hint files / 提示文件
├── explanations/            # Explanation files / 讲解文件
├── lib/
│   ├── runner.lua           # Exercise runner logic / 练习运行器逻辑
│   ├── progress.lua         # Progress tracking / 进度跟踪
│   └── assertions.lua       # Test helpers / 测试辅助函数
├── tests/
│   └── test_infrastructure.lua
├── README.md
└── LICENSE
```

### Exercise Categories

| Range | Topic |
|-------|-------|
| 01–10 | Fundamentals: values, types, nil, booleans, numbers, strings |
| 11–18 | Variables and scope: local/global, lexical scoping, closures |
| 19–25 | Tables: construction, references, nil entries, length, pairs/ipairs |
| 26–35 | Control flow: if/while/for, break, goto, short-circuit, patterns |
| 36–42 | Metatables: __index, __newindex, __call, __tostring, arithmetic |
| 43–50 | OOP and errors: prototypes, require, pcall, xpcall, tracebacks |
| 51–58 | Coroutines: basics, values, wrap, generators, iterators |
| 59–68 | Dynamic Lua: load, environments, standard libraries, GC |
| 69–80 | Advanced: finalization, weak tables, bitwise, UTF-8, debug |
| 81–100 | Lua 5.5 features and integration |

## Troubleshooting

### "command not found: lua"
Ensure Lua 5.5 is installed and in your PATH. Run `lua -v` to verify.

### "syntax error" on an exercise
Check that you're using Lua 5.5. Some features (like bitwise operators and `<close>` variables) require 5.3+.

### Exercises seem to have no output
The runner only shows output when something goes wrong or when you complete an exercise. A successful run shows a completion message.

## Contributing

Contributions are welcome! Please:

1. Ensure exercises work with Lua 5.5
2. Follow the existing exercise format (assert with TODO)
3. Keep exercises focused on Lua concepts, not algorithms
4. Include hints and explanations for new exercises

## License

MIT License. See [LICENSE](LICENSE) for details.

## Acknowledgments

- [Ziglings](https://github.com/ziglings/exercises) for the inspiration
- [Rustlings](https://github.com/rust-lang/rustlings) for the format
- The Lua team for creating an amazing language

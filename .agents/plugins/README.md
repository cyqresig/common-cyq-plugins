# 插件安装说明

先进入目标工作区目录。下面的 marketplace 路径可按实际位置替换为绝对路径。

```bash
codex plugin marketplace add /Users/chenyiqin/work/ai/claude-code-tools/plugins/common-cyq-plugins

mkdir -p ./codex-plugins-bash/common-cyq-plugins
cp /Users/chenyiqin/work/ai/claude-code-tools/plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-plugin-config.sh ./codex-plugins-bash/common-cyq-plugins/
cp /Users/chenyiqin/work/ai/claude-code-tools/plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-plugin-launcher.sh ./codex-plugins-bash/common-cyq-plugins/
cp /Users/chenyiqin/work/ai/claude-code-tools/plugins/common-cyq-plugins/.agents/plugins/scripts/disable-codex-plugins.sh ./codex-plugins-bash/common-cyq-plugins/
cp /Users/chenyiqin/work/ai/claude-code-tools/plugins/common-cyq-plugins/.agents/plugins/scripts/sync-codex-rules.sh ./codex-plugins-bash/common-cyq-plugins/
chmod +x ./codex-plugins-bash/common-cyq-plugins/*.sh
```

启动 Codex 后执行 `/plugin`，选择对应 marketplace 和插件，按 Enter 手动安装需要的插件。

安装后在工作区执行：

```bash
./codex-plugins-bash/common-cyq-plugins/disable-codex-plugins.sh
./codex-plugins-bash/common-cyq-plugins/sync-codex-plugin-config.sh "$(pwd)" common-cyq-plugins "/Users/chenyiqin/work/ai/claude-code-tools/plugins/common-cyq-plugins"
./codex-plugins-bash/common-cyq-plugins/sync-codex-plugin-launcher.sh "$(pwd)" common-cyq-plugins "/Users/chenyiqin/work/ai/claude-code-tools/plugins/common-cyq-plugins"
./codex-plugins-bash/common-cyq-plugins/sync-codex-rules.sh "$(pwd)" common-cyq-plugins "/Users/chenyiqin/work/ai/claude-code-tools/plugins/common-cyq-plugins"
```

如果启用 Exa、Firecrawl、Filesystem 等需要本地环境变量的插件，编辑工作区本地文件：

```bash
.codex/config.toml.plugin.env
```

示例：

```bash
EXA_API_KEY="..."
FIRECRAWL_API_KEY="..."
CYQ_FILESYSTEM_ROOT="/path/to/workspace"
```

该文件只用于本机，不要提交到版本库。执行 `sync-codex-plugin-launcher.sh` 时会自动在已有 `.gitignore` 里追加 `.codex/config.toml.plugin.env`。

以后从工作区启动 Codex 时使用：

```bash
./.codex/config.toml.plugin.sh
```

也可以透传 Codex 参数：

```bash
./.codex/config.toml.plugin.sh exec "your prompt"
```

说明：

- 插件启用状态不写入工作区 `.codex/config.toml`，由 `.codex/config.toml.plugin.sh` 通过 `codex -c` 在本次启动中强制启用。
- MCP 不再展开写入工作区 `.codex/config.toml`；MCP 插件随插件启用加载。
- 动态 secret 使用 Codex MCP 的 `env_vars` 从 launcher 环境转发。
- 动态命令参数使用 shell 包装层处理，例如 filesystem 通过 `CYQ_FILESYSTEM_ROOT` 启动。
- rules 插件仍由 `sync-codex-rules.sh` 同步到工作区 `AGENTS.md` 的受管区块。

# Registry 使用指南

## 适用场景

- 需要从官方 shadcn 源安装组件
- 需要接入第三方或公司内 registry
- 需要把业务组件打包成 registry item 供后续平台复用

## `components.json` 多 registry 配置示例

下面示例使用合法 JSON，可直接作为参考。具体 registry 地址以实际源为准。

```json
{
  "$schema": "https://ui.shadcn.com/schema.json",
  "style": "new-york",
  "rsc": false,
  "tsx": true,
  "tailwind": {
    "config": "",
    "css": "src/styles/globals.css",
    "baseColor": "zinc",
    "cssVariables": true
  },
  "aliases": {
    "components": "@/components",
    "utils": "@/lib/utils",
    "ui": "@/components/ui",
    "hooks": "@/hooks"
  },
  "registries": {
    "@acme": "https://registry.acme.dev/r/{name}.json",
    "@internal": "https://design.example.com/shadcn/{name}.json"
  }
}
```

> 注意：`style` 的 `default` 取值已被官方弃用（用 `new-york`）；`baseColor` 当前允许值为 `neutral | stone | zinc | mauve | olive | mist | taupe`，以 `shadcn init` 实际生成为准。官方组件走 CLI 内置的 `@shadcn` 命名空间（`npx shadcn@latest add button` 或 `@shadcn/button`），**无需也不应在 `registries` 中手工配置官方源**。

## 安装命令

### 官方源

```bash
npx shadcn@latest add button dialog table
```

### URL 源

```bash
npx shadcn@latest add https://design.example.com/shadcn/campaign-filter.json
```

### 命名空间源

```bash
npx shadcn@latest add @internal/campaign-filter
```

若命令行为与本文不同，以 `npx shadcn --help` 实测输出为准。

## Registry Item JSON 示例

registry item schema 当前版本以 `https://ui.shadcn.com/schema/registry-item.json` 为准。至少保证 `name`、`type`、`files` 三个字段存在。

```json
{
  "$schema": "https://ui.shadcn.com/schema/registry-item.json",
  "name": "campaign-filter",
  "type": "registry:component",
  "title": "Campaign Filter",
  "description": "活动筛选工具栏组件。",
  "dependencies": [
    "lucide-react"
  ],
  "registryDependencies": [
    "button",
    "input",
    "select"
  ],
  "files": [
    {
      "path": "components/business/campaign-filter.tsx",
      "type": "registry:component"
    }
  ]
}
```

## 发布与验收要点

- `components.json` 必须能被 CLI 正常读取。
- registry item JSON 必须通过 schema 校验，且 `files[].path` 指向真实可分发文件。
- 组件被 `npx shadcn add <url|@namespace/name>` 拉取后，`pnpm typecheck` 必须通过。
- 对私有组件源，至少验证一次带鉴权的拉取流程。

## 降级路径

### 网络失败

症状：DNS 失败、超时、公司代理阻断、源站 5xx。

处理：

1. 先确认 URL 可直连，必要时切公网网络或代理。
2. 使用浏览器或 `curl` 单独访问 registry item JSON，确认不是 CLI 参数问题。
3. 若短时间无法恢复，改走手动复制源码：把 registry item 对应的组件文件、依赖列表、样式变量说明直接落到项目内，并在交付说明中标记为“手动降级接入”。

### 鉴权失败（私有源 401/token 缺失）

症状：registry URL 可访问但返回 `401`、`403` 或提示缺少 token。

处理：

1. 优先走官方支持的鉴权配置：`registries` 用对象形式声明 `url + headers`，token 放环境变量插值，例如：

   ```json
   "@internal": {
     "url": "https://design.example.com/shadcn/{name}.json",
     "headers": { "Authorization": "Bearer ${REGISTRY_TOKEN}" }
   }
   ```

2. 确认环境变量已注入后重试；仍失败再改用已登录浏览器下载 JSON，按手动复制源码方案接入（最终降级）。
3. 在项目文档中补一段私有源接入说明，写清 token 获取方式与过期策略。

## 公司 `.npmrc` 私有源覆盖提示

若公司全局 `.npmrc` 指向私有源，可能拿不到 shadcn 相关公共依赖。优先在项目根目录放置项目级 `.npmrc` 覆盖，而不是改全局配置。例如：

```ini
registry=https://registry.npmjs.org/
@company:registry=https://npm.company.example/
```

这样可以保证公共包走公网，私有 scope 仍走公司源。

## 图标扩展

图标默认锁定 `lucide-react` 单一来源（见 design-tokens.md 图标约定）。确需 lucide 覆盖不到的图标集时，可通过 Iconify API（`https://iconify.design`）按需引入单个图标，不改变默认约定，禁止整包引入第二套图标库。

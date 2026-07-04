# 场景到组件映射

## 总则

- 优先组合 shadcn 组件源码，不先找大而全平台框架。
- 颜色、描边、焦点环全部复用 `references/design-tokens.md` 中的变量：`--background`、`--foreground`、`--primary`、`--secondary`、`--muted`、`--muted-foreground`、`--accent`、`--border`、`--input`、`--ring`。
- 默认数据层为 `TanStack Query + fetch + MSW`。不要在新平台起步阶段引入额外全局状态库。

## 场景映射表

| 场景 | 推荐组合 | `shadcn add` 命令 | 说明 |
| --- | --- | --- | --- |
| 表格列表 | `@tanstack/react-table` + shadcn `table` + `dropdown-menu` + `button` + `input` + `select` + `pagination` 自组装 | `npx shadcn@latest add table dropdown-menu button input select skeleton` | TanStack Table 负责状态与列模型，shadcn Table 负责结构与样式 |
| 表单录入 | `react-hook-form` + `zod` + shadcn `form` + `input` + `textarea` + `select` + `checkbox` + `radio-group` + `switch` | `npx shadcn@latest add form input textarea select checkbox radio-group switch button` | schema 先行，字段校验与错误提示统一收口 |
| 弹窗流程 | shadcn `dialog` + `sheet` + `alert-dialog` + `sonner` | `npx shadcn@latest add dialog sheet alert-dialog sonner button` | 操作结果的轻量反馈用 `sonner`（toast）；需要用户决策的确认一律用 `alert-dialog` |
| 数据看板 | `recharts` + shadcn `card` + `select` + `tabs` + `tooltip` | `npx shadcn@latest add card select tabs tooltip skeleton` | 图表选 `Recharts`，避免再引入 ECharts |
| 分栏工作台 | `react-resizable-panels` + shadcn `separator` + `scroll-area` | `npx shadcn@latest add separator scroll-area` | 左右栏、上下栏都使用同一分栏体系 |
| 详情页 | shadcn `card` + `badge` + `separator` + `tabs` + `accordion` | `npx shadcn@latest add card badge separator tabs accordion skeleton` | 详情信息块用卡片和分隔线 |
| 筛选工具栏 | shadcn `input` + `select` + `popover` + `calendar` + `command` | `npx shadcn@latest add input select popover calendar command button` | 复杂筛选面板优先 `popover` |
| AI 对话，可选 | `@ai-sdk/react` 或等效接入 + Vercel AI Elements + shadcn `textarea` + `scroll-area` + `button` | `npx shadcn@latest add textarea scroll-area button` | 仅在页面明确需要 AI 会话时接入，不默认铺开 |

## 安装顺序

1. 先装基础通用件：`button`、`input`、`card`、`dialog`、`dropdown-menu`、`skeleton`、`sonner`。
2. 再按页面类型补装列表、表单、图表、分栏相关组件。
3. 最后再引入可选 AI 对话模块与第三方 registry 项。

## 数据层约定

- 服务端状态：`@tanstack/react-query`
- 请求层：原生 `fetch` 封装
- mock：`msw`
- 页面验证必须能切到成功、空、错误三态

### fetch 封装范式

```ts
export async function request<T>(input: RequestInfo | URL, init?: RequestInit): Promise<T> {
  const response = await fetch(input, init)

  if (!response.ok) {
    throw new Error(`Request failed: ${response.status}`)
  }

  return response.json() as Promise<T>
}
```

### Query 范式

```ts
import { useQuery } from "@tanstack/react-query"

type Campaign = {
  id: string
  name: string
  status: "draft" | "active" | "offline"
}

export function useCampaignList() {
  return useQuery({
    queryKey: ["campaign-list"],
    queryFn: () => request<{ items: Campaign[] }>("/api/campaigns"),
  })
}
```

### MSW 三态 handler 范式

```ts
import { http, HttpResponse } from "msw"

const successData = {
  items: [
    { id: "cmp-001", name: "夏日拉新", status: "active" },
    { id: "cmp-002", name: "老客召回", status: "draft" },
  ],
}

export const successHandlers = [
  http.get("/api/campaigns", async () => {
    return HttpResponse.json(successData, { status: 200 })
  }),
]

export const emptyHandlers = [
  http.get("/api/campaigns", async () => {
    return HttpResponse.json({ items: [] }, { status: 200 })
  }),
]

export const errorHandlers = [
  http.get("/api/campaigns", async () => {
    return HttpResponse.json(
      { message: "Mocked upstream failure" },
      { status: 500 },
    )
  }),
]
```

### 三态 UI 约束

- 加载态：用 `skeleton`，颜色遵循 `bg-muted`。
- 空态：文案与插图可选，但主体文本必须使用 `text-muted-foreground`。
- 错误态：说明文本或边框使用 `text-destructive` / `border-destructive`，重试按钮仍优先使用 primary 变体。

## 页面装配范式

### 列表页

1. 筛选区
2. 表格区
3. 分页区
4. 行操作区

### 表单页

1. `zod` schema
2. `react-hook-form`
3. shadcn `Form`
4. 提交反馈 `sonner`

### 详情页

1. 概览卡片
2. 关键字段块
3. 关联记录或时间线

### 看板页

1. 指标卡片
2. 主图表
3. 细分维度 Tabs

## 按需 import 范式

避免入口文件全量导入图表、图标或表格逻辑。按页面维度拆分。

```ts
import { Button } from "@/components/ui/button"
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card"
import { Skeleton } from "@/components/ui/skeleton"
import { Download, Search } from "lucide-react"
```

```ts
const chartModules = await import("recharts")
```

```ts
import {
  createColumnHelper,
  getCoreRowModel,
  useReactTable,
} from "@tanstack/react-table"
```

## 样式引用范式

生效前提：design-tokens.md 的 `@theme inline` 映射已就位。统一使用语义 utility 写法（与 shadcn 生成组件一致），不要用 `bg-[var(--background)]` 任意值写法。

```tsx
<section className="bg-background text-foreground">
  <div className="rounded-lg border border-border bg-card">
    <h2 className="text-foreground">活动列表</h2>
    <p className="text-muted-foreground">支持搜索、筛选、批量操作。</p>
  </div>
</section>
```

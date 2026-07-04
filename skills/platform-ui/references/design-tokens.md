# 设计 Token 约定

## 使用目的

本文件定义 `shadcn-platform-dev` 的设计变量真源。页面、组件、图表卡片、表单提示态都优先引用这里的 token，不直接写死十六进制颜色，避免后续主题扩展失控。

## Radix Colors 12 阶语义映射

推荐主色使用 `Blue`，中性色使用 `Slate`。若用户提供品牌色，则保留同一套语义槽位，只替换对应色阶。

| 语义 | 推荐 Radix 阶 | shadcn 变量 |
| --- | --- | --- |
| 页面底色 | Slate 1 | `--background` |
| 主文本 | Slate 12 | `--foreground` |
| 卡片底色 | Slate 1 | `--card` |
| 卡片文本 | Slate 12 | `--card-foreground` |
| 浮层底色 | Slate 1 | `--popover` |
| 浮层文本 | Slate 12 | `--popover-foreground` |
| 主按钮底色 | Blue 9 | `--primary` |
| 主按钮文字 | 白色（亮色）/ 单独指定（暗色） | `--primary-foreground` |
| 次级块底色 | Slate 3 | `--secondary` |
| 次级块文字 | Slate 11 | `--secondary-foreground` |
| 弱化块底色 | Slate 2 | `--muted` |
| 弱化文本 | Slate 11 | `--muted-foreground` |
| 悬浮强调底色 | Blue 4 | `--accent` |
| 悬浮强调文本 | Blue 11 | `--accent-foreground` |
| 描边 | Slate 6 | `--border` |
| 输入框描边 | Slate 7 | `--input` |
| 焦点环 | Blue 8 | `--ring` |
| 破坏性动作 | Red 9 | `--destructive` |
| 破坏性文字 | 白色（亮色）/ 单独指定（暗色） | `--destructive-foreground` |

> 前景色注意：Radix step 9 实底上官方建议白色前景；step 1 在暗色模式下语义翻转为深色，**不能跨亮暗套用同一阶**。暗色模式的 `*-foreground` 需单独指定，并保证与底色对比度 ≥ 4.5:1（下方暗色示例即按此处理）。

## 亮色示例

```css
:root {
  --background: oklch(99.1% 0.002 255.5);
  --foreground: oklch(17.8% 0.01 255.8);
  --card: oklch(100% 0 0);
  --card-foreground: oklch(17.8% 0.01 255.8);
  --popover: oklch(100% 0 0);
  --popover-foreground: oklch(17.8% 0.01 255.8);
  --primary: oklch(56.2% 0.201 255.6);
  --primary-foreground: oklch(99.1% 0.002 255.5);
  --secondary: oklch(95.6% 0.006 255.3);
  --secondary-foreground: oklch(33.4% 0.014 255.4);
  --muted: oklch(97.7% 0.004 255.2);
  --muted-foreground: oklch(42.3% 0.015 255.5);
  --accent: oklch(91.8% 0.031 255.2);
  --accent-foreground: oklch(43.6% 0.12 255.7);
  --destructive: oklch(57.7% 0.245 27.3);
  --destructive-foreground: oklch(98.1% 0.01 27.1);
  --border: oklch(86.4% 0.01 255.2);
  --input: oklch(80.7% 0.013 255.3);
  --ring: oklch(63.1% 0.174 255.6);
  --radius: 0.875rem;
}
```

## 暗色示例

```css
.dark {
  --background: oklch(17.8% 0.01 255.8);
  --foreground: oklch(97.7% 0.004 255.2);
  --card: oklch(21.6% 0.011 255.7);
  --card-foreground: oklch(97.7% 0.004 255.2);
  --popover: oklch(21.6% 0.011 255.7);
  --popover-foreground: oklch(97.7% 0.004 255.2);
  --primary: oklch(68.5% 0.169 255.5);
  --primary-foreground: oklch(20.4% 0.016 255.6);
  --secondary: oklch(27.6% 0.012 255.6);
  --secondary-foreground: oklch(92.9% 0.006 255.2);
  --muted: oklch(24.3% 0.01 255.7);
  --muted-foreground: oklch(70.4% 0.013 255.4);
  --accent: oklch(31.9% 0.067 255.7);
  --accent-foreground: oklch(92.9% 0.006 255.2);
  --destructive: oklch(63.7% 0.237 27.4);
  --destructive-foreground: oklch(98.1% 0.01 27.1);
  --border: oklch(31.4% 0.012 255.6);
  --input: oklch(36.1% 0.013 255.5);
  --ring: oklch(72.3% 0.152 255.4);
}
```

## Tailwind v4 接入建议

token 变量若独立放在 `src/styles/tokens.css`，必须在 `src/styles/globals.css`（即 components.json 中 `tailwind.css` 指向的文件）顶部 `@import "./tokens.css";` 才会生效；或直接将 token 块并入 globals.css。

```css
@theme inline {
  --color-background: var(--background);
  --color-foreground: var(--foreground);
  --color-card: var(--card);
  --color-card-foreground: var(--card-foreground);
  --color-popover: var(--popover);
  --color-popover-foreground: var(--popover-foreground);
  --color-primary: var(--primary);
  --color-primary-foreground: var(--primary-foreground);
  --color-secondary: var(--secondary);
  --color-secondary-foreground: var(--secondary-foreground);
  --color-muted: var(--muted);
  --color-muted-foreground: var(--muted-foreground);
  --color-accent: var(--accent);
  --color-accent-foreground: var(--accent-foreground);
  --color-destructive: var(--destructive);
  --color-destructive-foreground: var(--destructive-foreground);
  --color-border: var(--border);
  --color-input: var(--input);
  --color-ring: var(--ring);
}
```

## 字体栈

### UI 中文优先

| 字体 | 用途 | 许可证 | 下载源 |
| --- | --- | --- | --- |
| MiSans | 中文正文、标题、导航 | 小米字体许可，免费商用但需遵守官方条款 | `https://hyperos.mi.com/font` |
| 阿里巴巴普惠体 3.0 | 中文备选正文、表格密集信息 | 阿里巴巴普惠体许可，免费商用但需遵守官方条款 | `https://www.alibabafonts.com` |
| JetBrains Mono | 代码、命令、数字对齐 | OFL-1.1 | `https://www.jetbrains.com/lp/mono/` |
| Geist Mono | 等宽备选，气质更现代冷淡 | OFL-1.1 | `https://vercel.com/font` |

### 推荐 CSS 栈

```css
:root {
  --font-sans: "MiSans", "Alibaba PuHuiTi 3.0", "PingFang SC", "Hiragino Sans GB",
    "Microsoft YaHei", sans-serif;
  --font-mono: "JetBrains Mono", "Geist Mono", "SFMono-Regular", "Cascadia Code", monospace;
}
```

若运行环境没有 MiSans，可降级到阿里巴巴普惠体；若两者都不可用，再退回系统中文字体。代码区只用 `--font-mono`。

## 间距约定

- 基础步长使用 `4px`。
- 常用空间层级：`4 / 8 / 12 / 16 / 20 / 24 / 32 / 40 / 48`。
- 页面主容器默认 `24px` 内边距；桌面大屏工作台允许升到 `32px`。
- 表单区块间距默认 `24px`；字段纵向间距默认 `16px`。
- 紧凑表格行高优先通过 `py-2` 和 `text-sm` 控制，不要单独引入新的 spacing token。

## 圆角约定

- 全局 `--radius` 默认 `0.875rem`。
- 大卡片与对话面板：`rounded-[calc(var(--radius)+4px)]`。
- 标准表单、按钮、下拉：`rounded-[var(--radius)]`。
- 标签、微型状态块：`rounded-[calc(var(--radius)-4px)]`。

## 图标约定

- 默认只使用 `lucide-react`，避免多图标体系混用。
- 图标颜色继承文本色或状态色，例如 `text-muted-foreground`、`text-primary`（`@theme inline` 映射就位后的语义写法）。
- 单色图标禁用自定义渐变填充，避免与 token 体系脱节。

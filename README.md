# Learning Skills

按需安装的 Codex 学习工具。每个 Skill 有独立目录和 ZIP 下载包。

| Skill | 用途 | Release 附件 |
| --- | --- | --- |
| [算法题思路引导](skills/algorithmic-guided-coach/) | 从题目链接开始，逐步推导解法、分析复杂度并检查代码 | [下载 ZIP](https://github.com/zhLei02/learning-skills/releases/latest/download/algorithmic-guided-coach.zip) |

## 安装一个 Skill

**通过 Codex 安装**　在 Codex 中发送以下请求即可安装算法题思路引导。

```text
使用 $skill-installer 安装 https://github.com/zhLei02/learning-skills/tree/main/skills/algorithmic-guided-coach
```

**通过 ZIP 安装**　点击上表中的「下载 ZIP」，将压缩包里的整个 Skill 文件夹放到个人目录 `~/.agents/skills/`，或放到目标项目的 `.agents/skills/`。Windows 的个人目录是 `%USERPROFILE%\.agents\skills\`。

确认解压后只有一层同名目录。

```text
.agents/skills/algorithmic-guided-coach/
├── SKILL.md
└── agents/
    └── openai.yaml
```

## 开始练习

在 Codex 中发送题目链接，也可以附上你已经想到的做法。

```text
$algorithmic-guided-coach https://leetcode.cn/problems/two-sum/
我想先枚举所有数对，帮我判断这个思路。
```

教练每轮只处理一个问题。你可以随时调整提示的深度。

| 你说 | 教练会怎么做 |
| --- | --- |
| “刚才那句话是什么意思？” | 停在原问题，用白话或小例子解释，等你尝试 |
| “我听懂了，再提示一点。” | 增加一条线索，把关键判断留给你 |
| “直接告诉我这一步的答案。” | 解释这一步，保留后面的推导 |

如果题目页面无法访问，可以直接粘贴题意、示例和数据范围。

## 维护和发布

每个 Skill 放在 `skills/<skill-name>/` 下，目录中包含 `SKILL.md` 及运行所需的全部资源。新增 Skill 时同步更新上表。发布包包含该目录中已提交的文件，请把私人的练习记录放在目录外。

将仓库推送到 GitHub 并启用 Actions 后，在要发布的提交上创建并推送以 `v` 开头的版本标签。首次发布可以使用以下命令。

```bash
git push -u origin main
git tag v1.0.0
git push origin v1.0.0
```

[发布工作流](.github/workflows/release.yml) 会为每个 Skill 生成独立的 ZIP，并上传到同一版本的 GitHub Release。后续发布使用新的版本号。可在仓库根目录用 Bash 运行 `bash scripts/package-skills.sh`，预览当前提交生成的 `dist/` 文件。

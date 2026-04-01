# 复利沉淀规范

## 目标

每次维护结束后，都要把这次新增的判断变成可检索资产。不要让结论只停留在聊天记录、PR 评论或脑内经验里。

## 写到哪里

按下面顺序选落点：

1. 仓库已经有维护知识库、FAQ、`docs/solutions` 或 maintainer notes，就写到现有位置。
2. 如果这次结论应该公开给用户，优先写回 README、FAQ、docs 或 release note。
3. 如果仓库没有现成位置，默认使用 `.agents/knowledge/open-source-maintenance/` 保存内部复利记录。

## 什么时候必须写

出现下面任一情况，就必须留下沉淀：

- 这次结论依赖了非显而易见的判断。
- 这个问题已经不是第一次出现。
- 这次任务暴露了模板、标签、文档、发布流程或 review 清单的缺口。
- 这次任务形成了“下次可以自动发现”的规则。
- 这次任务带来发布例外、兼容性风险或对外口径变化。

## 推荐类型

根据内容选择一个主类型：

- `faq`：重复性问题、常见用法、重复 issue。
- `case`：有完整背景、判断过程和动作的案例。
- `rule`：标签规则、review 规则、发布规则、文档同步规则。
- `release-exception`：带风险接受或回滚说明的发布例外。
- `profile-update`：仓库画像的事实更新。

## 必填字段

每条沉淀至少要有这些字段：

- 标题
- 类型
- 日期
- 任务来源
- 触发信号
- 判断依据
- 采取动作
- 是否需要回写公开文档
- 是否需要新增检查
- 下次如何更早自动发现

## 建议模板

```markdown
---
title: <简短标题>
type: faq | case | rule | release-exception | profile-update
date: YYYY-MM-DD
source: issue | pr | release | docs-drift | other
related_refs:
  - <issue/pr/doc path>
needs_public_writeback: yes | no
needs_new_check: yes | no
---

## 触发信号

这次是因为什么被发现的。

## 判断依据

用了哪些事实、文档、测试、历史案例做判断。

## 采取动作

最终做了什么，哪些动作已经完成，哪些还要跟进。

## 下次如何更早发现

下次应该靠 FAQ、模板、标签规则、自动检查还是仓库画像避免重复劳动。
```

## 升级规则

- 同类 FAQ 出现两次以上，考虑升级 issue 模板、文档或标签规则。
- 同类 PR 风险出现两次以上，考虑升级 review 清单或自动检查。
- 同类 release 例外出现两次以上，考虑升级发布流程。
- 同类 docs drift 出现两次以上，考虑写出文档同步矩阵。

## 不要这样做

- 不要把流水账原样复制进知识库。
- 不要只写“已处理”，却没有判断依据。
- 不要每次都新建一份几乎相同的记录，能合并就合并。

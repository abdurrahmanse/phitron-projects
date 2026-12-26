# Branch Workflow

`main` holds finished work. Every research topic and every task gets its own branch.

| Branch | Use for |
| --- | --- |
| `research/<name>` | one research topic |
| `project/<name>` | one course project or assignment |
| `docs/<name>` | documentation changes |
| `fix/<name>` | corrections |

Names are lowercase words joined by hyphens, for example `research/assignment-1`.

## Steps

```bash
scripts/work.sh start research my-topic   # new branch from the latest main
git add <files>
git commit -m "docs(research): describe the change"
git push
scripts/work.sh finish                    # merge into main and push
```

To return to a branch that already exists, update it with `main` first:

```bash
git switch research/my-topic
git merge main
```

# Trajectory and Liouville fiber continuation at an eigenvalue collision in the Korteweg–de Vries reduction

## Original statement

Establish or refute the following local description of Problem 9. Consider every common level $(E,J)$ and every nontrivial maximal interval $I$ of $\{a\in\mathbb R:P(a)\ge 0\}$. The triangular region consists of the ordered pairs $\lambda_1>\lambda_2$ with both eigenvalues in $I$. Describe how its Hamiltonian trajectories and its portions of the common level attach along the diagonal, including when the separation polynomial has a multiple root there.

Use $x=-w/2$, $y=w^2/4-z$, $s=p_w-xp_z$ and $v=p_z$. Thus the diagonal is $y=0$, the distinct real region is $y>0$, and the nonreal region is $y<0$. Put
$$G(x,y)=c'(x)+\frac{c^{(3)}(x)}6y+\frac{c^{(5)}(x)}{120}y^2,\qquad C(x,y)=c(x)+\frac{c''(x)}2y+\frac{c^{(4)}(x)}{24}y^2.$$
The proposed model for the whole common level, with its topology from phase space, is
$$sv=E-G(x,y),\qquad s^2+yv^2=2\bigl(xE-J-C(x,y)\bigr).$$
Show that the chart identifies the original flow with $\dot x=-v/2$, $\dot y=-s$, $\dot s=G_x/2$, $\dot v=G_y$. At $y=0$, the model should consist of the points with $s\ne 0$, $s^2=2P(x)$ and $sv=E-c'(x)$, together with the points with $s=0$, $P(x)=0$ and $E=c'(x)$, where any $v$ is allowed in the latter case.

Prove the proposed attachment criteria in the full phase space. The closure of the triangular portion of the level meets $y=0$ in exactly the diagonal points of the model with $x\in I$. Among these points, a point also belongs to the closure of the nonreal portion of the same level precisely when at least one of the following holds.

- $s\ne 0$.
- $c''(x)<0$ and $v^2=-c''(x)$.
- $c''(x)=0$ and at least one of $c^{(3)}(x)\ne 0$, $c^{(4)}(x)=0$, or $v=0$ holds.

For any trajectory in this triangular portion that approaches $(\lambda_1,\lambda_2)=(a,a)$ at a finite original Hamiltonian time, show that it has a finite phase-space limit and a unique local continuation on the same level, in either direction of time. Give the contact behavior for every diagonal phase point. With $t=0$ at the collision and $t$ measured in forward Hamiltonian time, the leading term of $y(t)$ should be as follows, with all conditions evaluated at the collision point.

- For $s\ne 0$ it is $-st$.
- For $s=0$ and $c''(x)\ne 0$ it is $-c''(x)t^2/4$.
- For $s=c''(x)=0$ and $c^{(3)}(x)\ne 0$ it is $c^{(3)}(x)vt^3/24$ if $v\ne 0$, and $(c^{(3)}(x))^2t^4/576$ if $v=0$.
- For $s=c''(x)=c^{(3)}(x)=0$ and $v\ne 0$ it is $-c^{(4)}(x)v^2t^4/192$ if $c^{(4)}(x)\ne 0$, and $c^{(5)}(x)v^3t^5/1920$ if $c^{(4)}(x)=0$.
- For $s=v=c''(x)=c^{(3)}(x)=0$ the trajectory is locally stationary.

Here a leading term $kt^n$ means $y(t)/t^n\to k$ as $t\to 0$ through nonzero times. The sign and order distinguish crossing from tangency and determine the sides of the diagonal on which the continued germ lies.

## Source or original work

Alexey V. Bolsinov, Andrey Yu. Konyaev and Vladimir S. Matveev, Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry, first preprint version, 2026, section Four point Two, Problem Nine, printed page Thirty.

## Definitions and assumptions

Use the two-degree-of-freedom Benenti system of the paper's Korteweg–de Vries case with $m(\lambda)=1$. The potential polynomial $c\in\mathbb R[\lambda]$ is monic of degree five and has five distinct real roots. In the original canonical coordinates $(w,z,p_w,p_z)$ of $T^*\mathbb R^2$, put
$$M=\begin{pmatrix}-w&1\\-z&0\end{pmatrix},\qquad c(M)=g_1M+g_2\operatorname{Id}.$$
The commuting integrals are
$$H=\frac{2p_wp_z+wp_z^2}{2}+g_1,\qquad F=\frac{-p_w^2-2wp_wp_z+(z-w^2)p_z^2}{2}-g_2.$$
The trajectory is an integral curve of $X_H$ in the original time, and the Liouville foliation is described by the connected components of the common levels of $(H,F)$, including singular fibers. At $H=E$ and $F=J$ use $P(a)=aE-J-c(a)$. For $w^2-4z>0$ the ordered real eigenvalues are $\lambda_{1,2}=(-w\pm\sqrt{w^2-4z})/2$ and the squared separated momenta are $2P(\lambda_i)$. No simplicity assumption is imposed on the roots of $P$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Use this template to host one mathematical proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

Each Lean4Human topic repository holds one frozen proposition node in Lean4Human’s kernel-verified mathematical knowledge graph. Its permanent problem ID leads back to the exact source and location. Whole-paper inventories map relationships across statements, including reuse of existing results and derivation from other statements in the paper. An open node is settled when an offline Lean kernel run issues a receipt verifying a proof of the frozen proposition or its negation.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Read how Lean4Human verifies proofs and assigns credit. Explore whole-paper inventories and their links to propositions. The Honors Hall recognizes first verified solutions on Lean4Human and contributions to paper mapping. [Story](https://lean4human.org/en/story) · [Charted Papers & Works](https://lean4human.org/en/papers) · [Honors Hall](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account Honors & Verified Solutions](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

这个模板为每个下游项目接收一个命题 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

每个 Lean4Human 题仓保存一个已冻结的命题，是 Lean4Human 内核验证数学知识图谱中的一个节点。通过永久题号可回查命题的确切来源及原文定位。整篇论文的清单记录命题之间的关系，包括对已有结果的复用和从同篇其他条目得到的推导。离线 Lean 内核运行生成回执，核实冻结命题的证明或否证，开放节点由此定真。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，并查阅整篇论文的清单及其关联命题。荣耀殿堂表彰本站首解和文献测绘贡献。[故事](https://lean4human.org/zh/story) · [文献测绘成果](https://lean4human.org/zh/papers) · [荣耀殿堂](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[个人荣誉与已验证解答](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

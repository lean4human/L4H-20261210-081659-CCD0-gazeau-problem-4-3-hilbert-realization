# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gazeau’s Problem 4.3 on Hilbert-space realizations of the oscillator block operator

## Original statement

    Let $V=L^2(\mathbb R;\mathbb C)\oplus L^2(\mathbb R;\mathbb C)$, using Lebesgue measure and almost-everywhere equivalence classes. On the full complex Schwartz core $\mathcal S(\mathbb R;\mathbb C)\oplus\mathcal S(\mathbb R;\mathbb C)$, take the ordinary block action of Gazeau’s $D=\begin{pmatrix}Q&-P\\ P&Q\end{pmatrix}$, where $Qf=xf$ and $Pf=-if'$. Its action is
    $$
    D_0(f,h)=(xf+ih',\,-if'+xh).
    $$
    Does there exist a positive-definite complex Hilbert space structure on the whole vector space $V$ and a closed densely defined complex-linear operator $T$ extending this entire action such that $T$ is self-adjoint, skew-adjoint, or normal?
    
    Problem 4.3 asks about essential self-adjointness, skew-adjointness, or normality for a natural Hilbert space structure. The target asks for the closed extension described above. A self-adjoint graph closure of $D_0$ would be such an extension.

## Source or original work

    Jean-Pierre Gazeau, Bi-Oriented Interlaced Matrix Multiplication and an Operator Factorisation of the Quantum Harmonic Oscillator, arXiv:2609.28511v1 (2026). §4, printed and PDF p. 5, Problem 4.3. The definitions of Q, P and D and the core convention appear on the same page, with the closed-operator question introduced in Remark 4.2.

## Definitions and assumptions

    A candidate Hilbert structure is represented by a complete complex Hilbert space $H$ and an arbitrary algebraic complex-linear isomorphism $e:V\to H$. If $\iota$ sends a pair of Schwartz functions to its two $L^2$ classes, the graph of $T$ contains $(e(\iota c),e(\iota D_0c))$ for every Schwartz pair $c$. Density and closedness use the topology of $H$.
    
    The adjoint is the Hilbert-space adjoint. The self-adjoint and skew-adjoint identities $T^*=T$ and $T^*=-T$ include equality of domains. Normality means $T^*T=TT^*$ as operators on their respective maximal composition domains, so equality includes both the domains and the actions.

## Source attribution

Authors: Jean-Pierre Gazeau

Location: arXiv:2609.28511v1, §4, printed and PDF p. 5, Problem 4.3. The definitions of Q, P and D and the core convention appear on the same page, with the closed-operator question introduced in Remark 4.2.

Jean-Pierre Gazeau posed Problem 4.3. The cited fixed TrureTuring theorem rules out a closed extension of the full Schwartz action with any of the three adjoint properties, for every positive-definite complete complex Hilbert space structure on the fixed vector space.

Previous manuscript commit: `312fa996dae3038cabea015e0b1d9a69fe6921df`

## 中文题面

设 $V=L^2(\mathbb R;\mathbb C)\oplus L^2(\mathbb R;\mathbb C)$，其中 $L^2$ 按勒贝格测度定义，元素是几乎处处相等的等价类。在整个复 Schwartz 核心 $\mathcal S(\mathbb R;\mathbb C)\oplus\mathcal S(\mathbb R;\mathbb C)$ 上，取 Gazeau 的分块算符 $D=\begin{pmatrix}Q&-P\\ P&Q\end{pmatrix}$ 的通常作用，其中 $Qf=xf$、$Pf=-if'$。
$$
D_0(f,h)=(xf+ih',\,-if'+xh).
$$
能否在整个向量空间 $V$ 上赋予一个正定的复希尔伯特空间结构，使这一作用有一个稠密定义的闭复线性扩张 $T$，且 $T$ 是自伴、斜自伴或正规算符？

原文问题 4.3 询问在自然的希尔伯特空间结构下，算符是否本质自伴、斜自伴或正规。这里将目标表述为上述闭扩张的存在性。若 $D_0$ 的图闭包给出自伴算符，它便是这样的闭扩张。

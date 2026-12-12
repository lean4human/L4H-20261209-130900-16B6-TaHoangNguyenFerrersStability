# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ta–Hoang–Nguyen Question 4.1 on stability of Ferrers graph independence polynomials

## Original statement

    What necessary and sufficient condition on $\lambda$ determines whether the independence polynomial of $G_\lambda$ is stable?
    
    For each partition as above, set
    $$
    e_i=(n-i)+(m-\lambda_i),\qquad
    P_\lambda(X)=(1+X)^m+X\sum_{i=1}^n(1+X)^{e_i},\qquad
    d=\max\{m,1+\max_{1\le i\le n}e_i\}.
    $$
    Form the integer polynomial $R_\lambda(T)=\operatorname{Res}_Y(P_\lambda(Y),P_\lambda(T-Y))$, using Sylvester degrees $d,d$ in $Y$. Prove that $I(G_\lambda;x)$ is stable if and only if $[T^j]R_\lambda(T)\ge0$ for every integer $0\le j\le d^2$.

## Source or original work

    Ta Quang Anh, Do Trong Hoang, and Nguyen Minh Nhat, Stability of Independence Polynomials of Well-Covered Ferrers Graphs, arXiv:2611.26962v1 (20 November 2026). §4, Question 4.1, p. 11. See §1, Definitions 1.1–1.2, pp. 1–2, and §3, Lemma 3.2, p. 5.

## Definitions and assumptions

    Let $n\ge 1$ and let $\lambda=(\lambda_1,\ldots,\lambda_n)$ be any integer partition with $m=\lambda_1\ge\cdots\ge\lambda_n\ge1$. The finite simple Ferrers graph $G_\lambda$ has disjoint vertex classes $\{x_1,\ldots,x_n\}$ and $\{y_1,\ldots,y_m\}$, with edges $x_i y_j$ exactly when $j\le\lambda_i$.
    
    The independence polynomial is $I(G;x)=\sum_{S}x^{|S|}$, where $S$ runs over all independent subsets of $V(G)$, including the empty set. Stability means that every complex zero $z$ satisfies $\operatorname{Re}z\le0$.

## Source attribution

Authors: Ta Quang Anh, Do Trong Hoang, Nguyen Minh Nhat

Location: §4, Question 4.1, p. 11. See §1, Definitions 1.1–1.2, pp. 1–2, and §3, Lemma 3.2, p. 5.

Ta, Hoang, and Nguyen pose the full classification in Question 4.1 of arXiv:2611.26962v1. Their Lemma 3.2 gives the partition formula. Theorem 3.5 and Remark 3.6 give strict stability for well-covered Ferrers graphs, and Theorem 3.8 gives stable examples after adding one or two full columns. Example 3.9 exhibits instability via a numerical root. TrureTuring records D5.S3.StatisticalMechanics.HardCore.FerrersResultant.result at commit 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5 as a solution of §4, Question 4.1. It proves the equivalence between closed stability and the finite coefficient test for the entire partition family.

Previous manuscript commit: `5f678c3ea0bf448db0588352dce8c2477d6c7d1f`

## 中文题面

分拆 $\lambda$ 满足什么充要条件时，Ferrers 图 $G_\lambda$ 的独立多项式稳定？

对每个上述分拆，令
$$
e_i=(n-i)+(m-\lambda_i),\qquad
P_\lambda(X)=(1+X)^m+X\sum_{i=1}^n(1+X)^{e_i},\qquad
d=\max\{m,1+\max_{1\le i\le n}e_i\}.
$$
以 $Y$ 为消元变量，按次数 $d,d$ 计算 Sylvester 结式，得到整数系数多项式 $R_\lambda(T)=\operatorname{Res}_Y(P_\lambda(Y),P_\lambda(T-Y))$。证明 $I(G_\lambda;x)$ 稳定当且仅当对每个整数 $0\le j\le d^2$ 都有 $[T^j]R_\lambda(T)\ge0$。

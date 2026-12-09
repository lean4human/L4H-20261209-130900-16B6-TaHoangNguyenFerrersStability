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

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s nested-sum conjecture for unsigned Stirling numbers of the first kind

## Original statement

    Let $T(a,b)$ be the unsigned Stirling number of the first kind, counting permutations of $a$ elements with exactly $b$ cycles. Write $(x)_r=\prod_{k=0}^{r-1}(x-k)$ for the falling factorial, with $(x)_0=1$. Mikhail Kurkov conjectured that for every integer $n\ge 0$ and $m\ge 1$ the following identity holds in $\mathbb{Q}$.
    
    $$
    \begin{aligned}
    T(n+m+1,m+1)
    ={}&(n+m)!\left(\prod_{i=1}^{m}(n+i)^i\right)\\
    &\cdot\sum_{n\ge j_1\ge\cdots\ge j_m\ge 0}(-1)^{nm+j_1+\cdots+j_m}\\
    &\cdot\prod_{1\le q<p\le m}(j_q-j_p+p-q)^2\\
    &\cdot\prod_{t=1}^{m}\frac{(n+t-1)_{j_t}}{(n-j_t+t)^{m+1}(j_t+m-t)!}.
    \end{aligned}
    $$

## Source or original work

    Mikhail Kurkov, OEIS A132393, Triangle of unsigned Stirling numbers of the first kind, FORMULA, conjecture dated 24 May 2026. https://oeis.org/A132393

## Definitions and assumptions

    The parameters $n,m$ are natural numbers with $m\ge1$. The sum ranges over all integer tuples $n\ge j_1\ge\cdots\ge j_m\ge0$. All products over empty index sets equal $1$.

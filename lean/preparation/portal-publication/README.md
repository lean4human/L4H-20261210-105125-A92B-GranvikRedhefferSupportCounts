# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Granvik’s conjectured Redheffer support counts for OEIS A145110

## Original statement

    For each integer $n\ge 2$, let $B_n$ be the $n\times n$ matrix with rows and columns indexed by $\{1,\ldots,n\}$. Define
    $$
    B_n(i,j)=\begin{cases}
    1 & \text{if } (j=1 \text{ or } i\mid j)\text{ and }(i,j)\ne(n,n),\\
    0 & \text{otherwise}.
    \end{cases}
    $$
    Call a position $(i,j)$ contributing if there is a permutation $\sigma$ of $\{1,\ldots,n\}$ with $\sigma(i)=j$ and $B_n(k,\sigma(k))=1$ for every $k\in\{1,\ldots,n\}$. Let $a(n)$ be the number of distinct contributing positions.
    
    Is Granvik's conjecture that the following twenty equalities hold simultaneously true?
    $$
    \begin{aligned}
    (a(11),\ldots,a(20))&=(11,23,13,18,19,25,17,29,19,30),\\
    (a(21),\ldots,a(30))&=(26,26,23,45,27,30,32,39,29,48).
    \end{aligned}
    $$

## Source or original work

    Mats Granvik, OEIS A145110, “Number of elements in the Redheffer matrix that contribute to the Moebius function,” COMMENTS, 21 December 2008.

## Definitions and assumptions

    The count is the cardinality of the union of positions used by nonzero determinant permutation terms, counting each position once. This is the Möbius-function variant with the last diagonal entry set to zero. The original EXAMPLE for $n=8$ displays the transpose of this convention, which has the same count $13$. The conjecture concerns only $11\le n\le 30$.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum size of a pairwise strongly complementary family of permutation matrices

## Original statement

    For a positive integer $n$, let $k(n)$ be the maximum cardinality of a set of pairwise strongly complementary $n\times n$ permutation matrices. By Definitions 4.1 and 4.3, two permutation matrices $P,Q$ are strongly complementary if both conditions hold.
    
    - For all $i,j,h,k\in\{1,\ldots,n\}$, the equalities $P_{ij}=P_{hk}=Q_{ik}=1$ imply $Q_{hj}=1$.
    - For all $i,j\in\{1,\ldots,n\}$, the equality $P_{ij}=1$ implies $Q_{ij}=0$.
    
    Determine $k(n)$ for every $n\ge 1$. The formal target is the identity
    $$
    k(n)=2^{v_2(n)},
    $$
    where $v_2(n)$ is the exponent of $2$ in $n$.

## Source or original work

    Grzegorz Rajchel, Adam Gąsiorowski and Karol Życzkowski, “Robust Hadamard matrices, unistochastic rays in Birkhoff polytope and equi-entangled bases in composite spaces,” Mathematics in Computer Science 12 (2018), 473–490. DOI 10.1007/s11786-018-0384-y. arXiv:1804.10715v2. arXiv:1804.10715v2, §4, p. 9, first full paragraph, the clause “how the maximal number k of such matrices depends on the dimension n”. The family is introduced at the end of p. 8. Definitions 4.1 and 4.3 are on p. 8. In unisto9.tex the question is on lines 686–690 and the definitions on lines 606–612 and 623–627.

## Definitions and assumptions

    The order $n$ is a positive integer. An $n\times n$ permutation matrix has entries in $\{0,1\}$, with one $1$ in each row and each column. The pairwise condition ranges over all ordered pairs of distinct members of the set.

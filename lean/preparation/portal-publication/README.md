# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is Cloitre’s V-toothpick sequence two-regular?

## Original statement

    Let $a(n)$ be the total number of pieces after $n$ rounds of the V-toothpick growth described below, with $a(0)=0$. Is the integer sequence $a$ two-regular in the sense of Allouche and Shallit?
    
    More explicitly, does there exist a finite family of integer sequences such that every binary subsequence of $a$ is an integer linear combination of that same family?
    $$
    \begin{gathered}
    \exists m\in\mathbb{N},\quad \exists g_1,\ldots,g_m:\mathbb{N}\to\mathbb{Z},\\
    \forall e,r\in\mathbb{N}\text{ with }r<2^e,\quad
    \exists (c_1,\ldots,c_m)\in\mathbb{Z}^m,\quad
    \forall n\in\mathbb{N},\\
    a(2^e n+r)=\sum_{i=1}^m c_i g_i(n).
    \end{gathered}
    $$
    The family is chosen once. The coefficients may depend on $e$ and $r$ and must work for every $n$ in the subsequence.

## Source or original work

    Benoît Cloitre, On the V-toothpick sequence, first arXiv version. Section Nine, page thirty, the question beginning “Another question is whether all subsequences”.

## Definitions and assumptions

    Use $\mathbb{N}=\{0,1,2,\ldots\}$. The whole honeycomb graph has vertices $A(x,y)$ and $B(x,y)$ for $x,y\in\mathbb{Z}$. The neighbors of $A(x,y)$ are $B(x,y)$, $B(x-1,y)$, and $B(x,y-1)$. The neighbors of $B(x,y)$ are $A(x,y)$, $A(x+1,y)$, and $A(x,y+1)$.
    
    At time zero only the seed $A(0,0)$ is born. The seed sends proposals only to $B(0,0)$ and $B(-1,0)$. At each later step, vertices just born send proposals to all their neighbors simultaneously. A previously untouched vertex is born on its first receipt of exactly one proposal and is blocked on its first receipt of two or more. Once born or blocked it ignores all later proposals, and blocked vertices never send proposals. Round $t+1$ counts the vertices born at time $t$. Thus $a(n)$ is the sum of the birth counts at times $0$ through $n-1$, with the empty sum at $n=0$.

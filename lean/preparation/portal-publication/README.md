# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Meddaugh–Stephens Question 5.1 on the neighborhood-shadowing hierarchy

## Original statement

    For which positive integers $N$ does a compact metric dynamical system have neighborhood $(N+1)$-shadowing and fail to have neighborhood $N$-shadowing? Establish the classification that every $N\ge 1$ occurs. For each such $N$, exhibit a compact metric space $X$ and a continuous self-map $f:X\to X$ with these two properties.

## Source or original work

    Jonathan Meddaugh and Elyssa Stephens, Shadowing with small diameter sets of bounded cardinality, arXiv:2509.04312v1 (2025), §5, Question 5.1. Section 2 and Definition 2.1 give the system, time and neighborhood-shadowing conventions.

## Definitions and assumptions

    A dynamical system here is a compact metric space $X$ with a continuous self-map $f$. Time runs over the nonnegative integers $i=0,1,\ldots$. For $\delta>0$, a $\delta$-pseudo-orbit is a sequence $(x_i)_{i\ge 0}$ in $X$ with $d(f(x_i),x_{i+1})<\delta$ for all $i$.
    
    For a positive integer $M$, neighborhood $M$-shadowing means that for every $\varepsilon>0$ there is $\delta>0$ such that each $\delta$-pseudo-orbit has a nonempty finite set $A\subseteq X$ satisfying $|A|\le M$, $\operatorname{diam}(A)<\varepsilon$ and $d(x_i,f^i(A))<\varepsilon$ for every $i\ge 0$. Here $d(x_i,f^i(A))=\min_{a\in A}d(x_i,f^i(a))$. One set $A$ serves the whole pseudo-orbit. The point attaining the distance may vary with time. The diameter bound applies to the starting set $A$.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Two-word menus for four agents and six goods (Anholcer et al., Problem 7.4)

## Original statement

    Can two picking words of length six be fixed in advance so that, for every positive Borda profile of four agents over six goods, sincere picking along at least one of the two words gives an allocation that is EFX on the complete comparison graph $K_4$? The word used for the whole draft may be chosen after seeing the profile.

## Source or original work

    Marcin Anholcer, Maciej Bartkowiak, Bartłomiej Bosek, and Jarosław Grytczuk, First in, last out: fair drafts along a line and in the long run, arXiv:2612.02800v1, 1 December 2026. Problem 7.4 (Menus), first question, printed and PDF p. 14. The model is in §2.1, pp. 3–4. The timing of menu selection is in §6.4, p. 13. Proposition 6.7 on p. 14 fixes the four-agent, six-good setting.

## Definitions and assumptions

    Let $A$ be a set of four agents and $M$ a set of six indivisible goods. In a positive Borda profile $v=(v_i)_{i\in A}$, each $v_i$ can be any bijection from $M$ to $\{1,2,3,4,5,6\}$, independently of the other agents. For a bundle $B\subseteq M$ write $v_i(B)=\sum_{g\in B}v_i(g)$.
    
    A picking word is a sequence of six labels from $A$. It can repeat labels or omit agents. On each turn the named agent takes her highest-scoring remaining good. Write $X_i$ for the bundle assigned to agent $i$ in the resulting allocation.
    
    The comparison graph is the complete graph $K_4$. The allocation is envy-free up to any good (EFX) if, for every ordered pair of distinct agents $i,j$ and every $g\in X_j$,
    $$
    v_i(X_i)\ge v_i(X_j\setminus\{g\}).
    $$
    When $X_j$ is empty, the comparison imposes no condition.

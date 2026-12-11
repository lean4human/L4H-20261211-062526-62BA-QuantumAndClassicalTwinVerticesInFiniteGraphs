# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can quantum twins occur in a finite classical graph without ordinary twins?

## Original statement

    Can a finite classical simple graph $G=(V,E)$ have quantum twin vertices when it has no ordinary twin vertices? In full, does there exist such a graph, a compact quantum group $H$, and two distinct actions $\rho_1,\rho_2\colon\mathbb C^V\to\mathbb C^V\otimes_{\min}\mathrm{C}(H)$ of that same $H$ on $G$ such that
    $$\forall f\in\mathbb C^V,\quad \rho_1(A_G f)=\rho_2(A_G f)?$$
    The authors' twin-transposition construction gives the implication from ordinary twins to quantum twins. The question therefore asks whether the two notions always coincide.

## Source or original work

    Bochniak, Chełstowski, Kasprzak and Sołtan pose the comparison in the opening paragraph of Section Three, subsection two, on page eleven of the second version of Quantum Mycielskians: symmetries, twin vertices and distinguishing labelings.

## Definitions and assumptions

    $G$ is finite, undirected and simple, with arbitrary vertex count. Write $N_G(x)=\{z\in V:\{x,z\}\in E\}$ for the open neighborhood of $x$. Having no ordinary twins means that $N_G(x)=N_G(y)$ implies $x=y$ for every $x,y\in V$. The adjacency operator is given by $(A_G f)(x)=\sum_{z\in N_G(x)}f(z)$. Each action is a compact quantum group coaction preserving the uniform state and satisfying $\rho_i\circ A_G=(A_G\otimes\mathrm{id})\circ\rho_i$ for $i=1,2$.

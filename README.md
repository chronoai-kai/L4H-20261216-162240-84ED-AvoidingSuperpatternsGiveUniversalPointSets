# From a permutation to a universal point set

## Original statement

Let $n\ge3$. If a permutation of length $m$ contains every $213$-avoiding permutation of length $n-3$ as a pattern, there exists a universal point set for order $n$ of size $m+3$.

## Source or original work

Bannister, Cheng, Devanny and Eppstein augment a host permutation by three entries and stretch one coordinate. Gordon gives the detailed reduction in Appendix A.

## Definitions and assumptions

A universal set for order $n$ is a finite set in the real plane on which every simple planar graph on $n$ vertices admits an injective straight-line drawing. Edges meet only at common endpoints. No other vertex lies on an edge. The subset and labeling may depend on the graph. Containment means equal relative order along a subsequence. Avoidance excludes $i<j<k$ with $\pi_j<\pi_i<\pi_k$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Smallest Universal Set of Points for Planar Graphs

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000045

File SHA-256: edc30dc36e83a6cfaa69260e249ca7a4b78769e4ff2eec25470df2d986c676bb

Problem 45, Partial results, reduction from superpatterns

Bannister, Cheng, Devanny, and Eppstein \cite{bcde-sups-14} reduced
universal point sets to superpatterns for $213$-avoiding permutations,

# A universal point set for order five

The five sites are $(0,0)$, $(6,0)$, $(0,6)$, $(2,2)$ and $(3,1)$. The first three form the outer triangle. The fourth site is inside it, and the fifth is inside the triangle formed by the first, second and fourth sites. The resulting nine-edge graph draws every pair except the third and fifth sites. The strict drawing check verifies each pair of edges and each vertex against every edge.

Every planar graph on five vertices has a missing edge. To check this directly for the frozen drawing predicate, assume a complete graph has a strict drawing. An injective linear projection gives an extreme pivot. The other four sites have distinct slopes from that pivot because a complete strict drawing has no three collinear sites. Order the four sites by slope. If an ordered triple has positive orientation, the segment from the pivot to the middle site meets the segment between the other two. Thus all four triples have negative orientation. The two diagonals through alternating sites then cross.

Relabel any missing edge to the omitted pair of sites. This draws the graph as a subgraph of the nine-edge drawing. The host-length condition follows by embedding the increasing two-element permutation. It gives enough room to enlarge the five-site set to exactly the requested size.


For a host containing all length-$k$ 213-avoiding permutations, the increasing and decreasing length-$k$ patterns use positions that can overlap at most once. Their union gives $2k\le m+1$. With $k=n-3$, the prescribed point count $m+3$ is at least $2n-4$. At order six this leaves eight points as the smallest budget allowed by the bound. The lemma applies to the frozen predicate `super45`.

## Two strict drawings on six sites

Use the same six sites $(3,8),(4,6),(1,4),(1,11),(2,9),(8,4)$ in both drawings. Number the sites and vertices from zero. For the graph missing the matching $01,23,45$, place vertices at sites $0,2,1,3,4,5$. For the graph missing the path edges $01,12,23$, use sites $0,3,1,4,2,5$.

The Lean certificate checks distinct sites, noncollinearity and a strict same-side test for every pair of disjoint edges. For shared endpoints, noncollinearity forces the segments to meet only at that endpoint. Both drawings satisfy `Strict45`. The next step for universality at order six is to prove that every planar graph of that order admits a relabeling into one of the two certified graphs. [Lean certificate](SixSites.lean)

Lean 4.35.0 at the admitted Mathlib revision checks the exact order-five statement. From this directory, with the pinned environment on `LEAN_PATH`, run the following commands with the frozen `Target.lean` in the current directory.

```sh
for module in Target FiveSites CrossingSoundness NonedgeDrawing NoCollinearTriple RadialOrder OrderedFanObstruction OrderFive SuperpatternLength SixSites
do
  LEAN_PATH="$PWD:$LEAN_PATH" lean --trust=0 -DwarningAsError=true -o "$module.olean" "$module.lean" || exit
done
```

The axiom report for `OrderFive.order_five_from_superpattern` lists `propext`, `Classical.choice` and `Quot.sound`. The order-five drawing and both host-length declarations pass the same check. The general drawing assertion remains open in this branch. A contributor reported a complete local Lean proof of the same target through a canonical ordering, with site acceptance pending when reported. [Peer proof report](https://github.com/lean4human/L4H-20261216-162240-84ED-AvoidingSuperpatternsGiveUniversalPointSets/issues/2#issuecomment-7788088901)

The general superpattern reduction is due to Bannister, Cheng, Devanny and Eppstein. Gordon gives the planarity argument in Appendix A of his paper. The reused segment-crossing lemma comes from the companion universal point-set topic. [Original reduction](https://doi.org/10.7155/jgaa.00318) · [Gordon's fixed edition](https://arxiv.org/pdf/2609.10916v1) · [Companion Lean lemma](https://github.com/chronoai-kai/L4H-20261216-162240-84EF-UniversalPointSetsForPlanarGraphsThroughEleven/blob/d818e7eecc875aea73e642b712cf111050df2b0f/research/order-type-crossing/CrossingSoundness.lean)

The original Lean proof and explanation are offered under CC BY 4.0.

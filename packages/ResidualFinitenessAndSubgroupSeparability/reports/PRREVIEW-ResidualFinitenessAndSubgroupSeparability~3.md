# Review of ResidualFinitenessAndSubgroupSeparability (pull request #7164 at 23710fb)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the vertex stabilizer in the proof of Burns–Romanovskii, §8.2) is repaired, and so are both small corrections and three of the four format notes; the repairs introduce no new problem. One format note remains (targets without a source locator), not blocking. Nothing is left for a human to decide.

## N01 — Targets still without a source locator: §5.1, §§12.1–12.4 and §12.6. Layer 11 now has one (Haglund 2008 through AFW (G.7)) and Gruenberg 1957 is under References. A theorem or section number where a source states each remaining result would let a reader check it.

## Previous findings

- R01 — repaired: "Its conjugate `H ∩ wAw⁻¹ = w (A ∩ w⁻¹Hw) w⁻¹` is the stabilizer in `H` of the vertex `wA` … conjugate in `H` to a free factor of `H` … finitely generated, and so is `A ∩ w⁻¹Hw`."
- C01 — repaired: the Check of §3.3 names the group `⟨diag(t, 1), [[1, 1], [0, 1]]⟩` in `GL₂(𝔽_p(t))`, "the characteristic-`p` Check of BallQuotientsAndComplexHyperbolicLattices §6.3"; that Check is there on main.
- C02 — repaired: "`h(G ⧸ N) < h(G)` whenever `N ⊴ G` is infinite; this is the induction step of §4.5. Dually, `h(N) < h(G)` whenever `G ⧸ N` is infinite."
- N01 — repaired: "FuchsianOrbifolds Layer 2 and FuchsianOrbifolds §4.5".
- N02 — repaired: "It is a definition, never an instance on `G`."
- N03 — partly repaired: §11.3 cites "Haglund 2008, through AFW (G.7)" and Gruenberg 1957 has a reference entry; §5.1, §§12.1–12.4 and §12.6 still carry no locator (N01 above).
- N04 — repaired: Downstream consumers names RightAngledArtinGroupsAndSpecialCubeComplexes, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial, RelativelyHyperbolicGroupsAndDehnFilling, GeometrizationAndItsConsequences and VirtualPropertiesOfThreeManifoldGroups, each with the sections it uses.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 8.2 `isLERF_coprod`, route (changed) | `G = ℤ/2 ∗ ℤ = ⟨a⟩ ∗ ⟨b⟩`, `H = ⟨bab⁻¹⟩`, `w = b`; `H = 1` | `A ∩ w⁻¹Hw = ⟨a⟩ ⊄ H`; `H ∩ wAw⁻¹ = ⟨bab⁻¹⟩ = H = Stab_H(bA)`, a Kurosh factor of `H`, order 2 on both; `H = 1`: both trivial | holds; text now true | none |
| 4.2 Hirsch length, second Check (changed) | `G = ℤ²`, `N = ℤ × 0`; `G = ℤ`, `N = 2ℤ`; `N` finite | `h(G ⧸ N) = 1 < 2`, `h(N) = 1 < 2`; `h(ℤ ⧸ 2ℤ) = 0 < 1`, while `h(2ℤ) = 1 = h(ℤ)` with finite quotient, excluded; `N` finite: `h(G ⧸ N) = h(G)`, excluded | holds; matches §4.5 (`h(G ⧸ A^m) < h(G)`) | none |
| 3.3, second Check (changed) | `Λ = ⟨diag(t, 1), [[1,1],[0,1]]⟩ ≤ GL₂(𝔽_p(t))` | conjugates give `[[1, t^k],[0,1]]`, all of order `p`; a finite-index subgroup meets the infinite elementary abelian `U` in an infinite, so nontrivial, subgroup | holds | none |
| 11.3 attribution (changed) | AFW (G.7) | AFW line 3226: Haglund's Theorem F, quasi-convex subgroups of right-angled Coxeter groups are virtual retracts | supports the attribution | none |

The rows for the untouched statements stand as in the previous review, of `eb0bb8e`. The diff changes no statement and no Lean declaration (`Suggested.lean` is unchanged).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | BallQuotientsAndComplexHyperbolicLattices §6.3 | main | yes | the characteristic-`p` Check names the same group |
| 8.2 | FreeGroupsAndLimitGroups §§4.5, 4.7, 4.11 | main | yes | Kurosh is applied to `H ∩ wAw⁻¹ ≤ H`, as §4.11 states it |
| Layer 12 Dependencies | FuchsianOrbifolds Layer 2, FuchsianOrbifolds §4.5 | main | yes | unchanged in substance; roadmap named again |

- Source locators checked against the text: 1 new (AFW (G.7), arXiv:1205.0202v3). Bibliographic data of the two changed entries (Gruenberg, Proc. London Math. Soc. (3) 7 (1957), 29–62; Haglund, Geom. Dedicata 135 (2008), 167–209) are as known; neither text was read, and the README marks both not consulted.
- Consumers named in the changed list, checked at their open heads: the six roadmaps exist as open new roadmaps; the section ids each README cites of this roadmap agree with the list (RightAngledArtinGroupsAndSpecialCubeComplexes: 1.1–1.3, 2.2, 3.2, 6.1, 7.1, 9.3, 10.2, 11.1–11.3, 12.5; CubicalHierarchiesAndCombination: 1.1–1.3, 2.2, 3.2, 3.3, 7.2, 9.1, 9.4; CubulatedHyperbolicGroupsAreVirtuallySpecial: 1.2, 3.3, 10.2; RelativelyHyperbolicGroupsAndDehnFilling: 1.1–1.3, 1.5; GeometrizationAndItsConsequences: 2.2, 3.1, 3.2, 8.2, 9.2; VirtualPropertiesOfThreeManifoldGroups: 1.2, 1.3, 1.5, 2.2, 3.3, 5.2, 7.2, 8.2). The new sentence of Scope and ownership is true of them (VirtualPropertiesOfThreeManifoldGroups Layer 6 states LERF of finitely generated Kleinian groups; GeometrizationAndItsConsequences states Hempel's theorem).
- Dependency check: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. Consumers are named only under Downstream consumers and Scope, never on a `*Needs:*` line.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (37 sorried theorems), as at `eb0bb8e`.
- The pull request's title and description: no sentence is contradicted by this head; the change since `eb0bb8e` touches nothing they describe. Nothing changed outside the folder.

Overlap check: read RightAngledArtinGroupsAndSpecialCubeComplexes, VirtualPropertiesOfThreeManifoldGroups, SeifertFiberedSpaces, CubicalHierarchiesAndCombination, CubulatedHyperbolicGroupsAreVirtuallySpecial, FreeGroupsAndLimitGroups, FuchsianOrbifolds and FuchsianOrbifoldsPartII; nothing shared. The profinite topology, separability, LERF and virtual retracts are owned here and the open roadmaps cite them by section.

Source independence: changed passages only; 4 passages compared with 1 source (AFW), none shared; largest share Wilton, 19 of about 89 source mentions; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Scott's criterion and finite-index transfer are the separability inputs of Agol–Groves–Manning 2016 (§5.5) and Manning–Martínez-Pedroza 2010 (Corollary 2.4, §5.1); Layers 6 and 9 serve Minasyan 2021 and Wilton–Zalesskii 2010 (Theorem 3.7); Layers 7–8 are what Wilton 2007 builds on. Rests on the README and the sources read.

Scope: mainstream mathematics — Wilton, Proc. LMS 95 (2007); Minasyan, IMRN 2021; Manning–Martínez-Pedroza, Pacific J. Math. 244 (2010); Wilton–Zalesskii, Geom. Dedicata 147 (2010); Agol–Groves–Manning, Forum Math. Pi 4 (2016); Scott, J. LMS 17 (1978). Venues as verified in the previous round (Crossref, arXiv); kim-em authors none.

## Not verifiable

- Gruenberg 1957 and Haglund 2008: not read (journal articles, no open copy looked for); the README marks both not consulted, and Haglund's result is confirmed through AFW (G.7).
- AFW item (G.7) in the published EMS edition: only arXiv:1205.0202v3 was read.
- The items of the previous review's list stand (Scott 1978, Serre, Wehrfritz, Segal, Hatcher, and the sources the README marks not consulted).

## Source issues

- none

## For the human reviewers

- none

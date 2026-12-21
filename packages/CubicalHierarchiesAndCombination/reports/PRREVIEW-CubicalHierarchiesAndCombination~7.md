# Review of CubicalHierarchiesAndCombination (pull request #7241 at 393608a)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. Section 0.1 now states that a hyperbolic group that is not virtually cyclic contains a quasiconvex free subgroup of rank two, with a route from inputs the roadmap already has, and the largeness route of 0.9 cites it. No finding, no small correction and no format note; one question for the author on a locator that could not be read. The earlier source-access and ownership questions remain for the human reviewers.

## Questions for the author

- Does BH III.Γ.3.20 state that the free subgroup is quasiconvex, or only that it exists? The item in 0.1 (README line 196) puts the locator before the whole statement. The book could not be read here. If it gives existence only, a clause saying that quasiconvexity comes from the route would make the attribution exact; the statement itself is supported by the route either way.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: 0.1, lines 196–201, states the quasiconvex rank-two free subgroup with BH III.Γ.3.20 and a route through 0.2; 0.9, line 487, takes it "supplied by 0.1"; the needs line and Layer 0 Dependencies list 0.2.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 free subgroups (new) | `F(a,b)`, `g=a`, `h=b` | `E(a)=⟨a⟩`, `b∉E(a)`; `a^N`, `b a^N b⁻¹` free of rank 2 for `N=1`; reduced words geodesic up to the conjugator, constants `(3,2)`. | holds | new item |
| 0.1 free subgroups, hypothesis | trivial group; `ℤ`; `D∞=C₂∗C₂`; `C₂∗C₃` | Trivial, `ℤ`, `D∞`: virtually cyclic, excluded, and contain no `F₂`. `C₂∗C₃`: not virtually cyclic; kernel to `C₆` is free of rank `1−6(1/2+1/3−1)=2`, index 6, quasiconvex. | hypothesis exact on these | none |
| 0.1 route, existence of `g`, `h` | infinite hyperbolic `G` not virtually cyclic | Torsion item: `G` infinite, so not torsion, giving `g`. `E(g)` virtually cyclic and `G` not, giving `h∉E(g)`; infinite-order item: `E(g)∩hE(g)h⁻¹` finite, so the two axes share no fixed point. | inputs are earlier items of 0.1 | none |
| 0.1 route, freeness and undistortion | word of length `n` in `g^N`, `hg^Nh⁻¹`, an `(L',C')`-quasi-geodesic | Path length at least `nN`; endpoint distance at least `nN/L' − C'`, positive for `n≥1` once `N > L'C'`; linear lower bound in `n` gives undistortion. | freeness and quasiconvexity follow | none |
| 0.9 largeness route | `F₂`; index-two subgroup of `F₂` | Supplied subgroup is `F₂` itself, retraction the identity, quotient rank 2; index-two subgroup has rank `1+2·1=3 ≥ 2`. | route complete with 0.1 | R01 repaired |
| needs of 0.1 against 0.2 | section graph of Layer 0 | 0.1 → 0.2 added; 0.2 needs only CoarseGeometryOfGroupsDictionary §§1.3, 3.1, 3.3; 0.9 already lists 0.1. | no cycle | needs line and Dependencies agree |

Rows for untouched statements stand as in the previous review, of `dafc864`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | CoarseGeometryOfGroupsDictionary §§1.4, 2.2, 4.1, 4.2 | yes, main | yes | unchanged citations; the new item uses 0.2 and the earlier items of 0.1 only |
| 0.1 (ownership sentence) | GromovHyperbolicGroups Layer 6 | yes, open pull request | yes | its §6.4 has independent loxodromics generating a quasiconvex free subgroup and their existence in non-elementary groups |
| 0.9 route | RightAngledArtinGroupsAndSpecialCubeComplexes §6.4 | yes, open pull request | route stated there | its §0.7 free-subgroups item is the counterpart of the new item of 0.1 |

- Source locators: none of the changed passages could be read at its locator (BH III.Γ.3.20 is cited by locator only); the new statement was checked through its route and the instances above. The seeded sample does not fall in the changed passages; 0.2, which the new route cites, is untouched.
- Library declarations opened: none new; no Lean statement changed (the diff touches `README.md` only).
- Cross-roadmap citations resolved: three rows above.
- Automatic checks: every worker check passed, including the supplier-gap check and the targeted build; none set aside.
- Rerun dependency check: `depcheck: 64 roadmaps, 230 edges, 0 problem(s)`.
- Rerun section check: `sections: 0 finding(s) against 328cbd6e9868 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Direct elaboration of `TauCetiRoadmap/CubicalHierarchiesAndCombination/Suggested.lean`: passes, 21 `sorry` warnings and nothing else. No change outside the roadmap folder.
- Pull request text: the description already names the quasiconvex free subgroups of rank two in Layer 0 and their use in the largeness proof; title and description agree with this head.

Overlap check: read CubulatedHyperbolicGroupsAreVirtuallySpecial, CATZeroCubeComplexes, RelativelyHyperbolicGroupsAndDehnFilling, RightAngledArtinGroupsAndSpecialCubeComplexes, VirtualPropertiesOfThreeManifoldGroups, GromovHyperbolicGroups, GraphsOfSpaces, CoarseGeometryOfGroupsDictionary and FreeGroupsAndLimitGroups, as in the previous review; the one object the change adds, quasiconvex free subgroups of hyperbolic groups, is owned by GromovHyperbolicGroups (Layer 6), as the new item says. Special-group largeness stays with RightAngledArtinGroupsAndSpecialCubeComplexes; hierarchies and their combination remain here.

Source independence: changed passages only — two passages (the free-subgroups item of 0.1 and the largeness route of 0.9) compared with the two open roadmaps that state the same route, no shared wording; BH99 could not be read. Largest share remains AGM16, approximately 70 of 223 locators as counted previously. No layer was added, removed or reordered, so the previous arrangement comparison stands, with the earlier Haglund–Wise 2012 and Hsu–Wise 2015 limitations.

Research link: Layers 4 to 9 supply the malnormal special combination and malnormal quasiconvex hierarchy theorems that Agol–Groves–Manning (2016) use to reprove Wise's malnormal special quotient theorem, and that Agol (2013) uses for the virtual Haken theorem; README summary and AGM16 §§2, 6.

Scope: mainstream mathematics — Agol–Groves–Manning, Forum Math. Pi 4 (2016); Haglund–Wise, Ann. of Math. 176 (2012); Hsu–Wise, Invent. Math. 199 (2015); Bigdely–Wise, Michigan Math. J. 62 (2013). The Annals and Springer records verified by resolving their DOIs, the others as their arXiv texts give them; no cited author is the pull request's author.

## Not verifiable

- BH III.Γ.3.20, the locator of the new free-subgroups item of 0.1: the book is cited by locator only and no legal copy was read; whether its statement includes quasiconvexity is the question above.
- Earlier source-access limits remain for Haglund–Wise 2008 and 2012, Hsu–Wise 2015, Wise's October 2012 manuscript, BH99, DK18, GdlH90, Coornaert–Delzant–Papadopoulos, Ol'shanskii, Kapovich, Bestvina–Feighn, GMRS, Sageev, Ser80, Weh73 and Hag08; no new source request was made.

## Source issues

- none

## For the human reviewers

- Layer 0 (README lines 151–550) restates parts of eight roadmaps that are open pull requests, each section naming its owner. Once those merge, its ten sections duplicate roadmaps on main.
- Not tested: sections 8.1–8.8 cite Hsu–Wise 2015, §§2–8, and Layer 7 cites Haglund–Wise 2012, §§3–9. Neither text could be read, so wording and arrangement were not compared with them.
- Licence: Wise's manuscript of October 2012 is cited by its own numbering; the README gives its publication as Annals of Mathematics Studies 209 (2021). The manuscript was not read.

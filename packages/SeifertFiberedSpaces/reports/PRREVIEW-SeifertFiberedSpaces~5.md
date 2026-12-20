# Review of SeifertFiberedSpaces (pull request #7165 at ec96c0d)
**Verdict:** needs changes

**Summary.** Needs changes, on one point that is not about the 16 changed lines: eight supplier citations, of ResidualFinitenessAndSubgroupSeparability and of GeometricTopologyPartII, name roadmaps that are not on main, so the needs of §§1.7, 5.2 and 7.3 cannot be scheduled. The changed passages themselves are correct: the new sentence on the Hantzsche–Wendt manifold was recomputed, and the rewritten consumer entry agrees with the consumer at its head. There are two small corrections (the consumer list and the description, both about consumers) and no format note; three points are left to the human reviewers, one of them whether this finding should be met by waiting for the two suppliers.

## R01 (P2) — Eight supplier citations name roadmaps that are not on main, so the needs of §§1.7, 5.2 and 7.3 do not resolve

An implementer who schedules from the `*Needs:*` lines finds no section behind eight of them, and the repository's check of section needs, which reads each cited roadmap in the tree of main, reports each as naming no roadmap: `ResidualFinitenessAndSubgroupSeparability §3.3` in the `*Needs:*` line of §1.7 (line 335), `GeometricTopologyPartII §8.3` in that of §5.2 (line 809), and `ResidualFinitenessAndSubgroupSeparability §§1.2, 2.2, 4.5, 6.1, 7.2, 12.5` in that of §7.3 (line 1186). I ran the check at this head: it prints these eight lines and no other. The previous review did not see them (the check reported nothing at `7d9dc00`), and none of the three lines changed since; the finding is raised because an unresolved need blocks whatever its age.

Both roadmaps exist only as open pull requests of the same author, which the description names as dependencies. At those heads every cited section is there and states what is used: ResidualFinitenessAndSubgroupSeparability has §§1.2, 2.2, 3.3, 4.5, 6.1, 7.2 and 12.5 under those numbers, and GeometricTopologyPartII §8.3 states Waldhausen's isotopy theorem for closed orientable Haken manifolds and `π₀ Diff(T³) ≅ GL₃(ℤ)`. I searched main for another owner: no roadmap on main states Waldhausen's isotopy theorem or the mapping classes of `T³`; Selberg's lemma is named only in RealSemisimpleLieGroups and BallQuotientsAndComplexHyperbolicLattices; no roadmap on main develops LERF.

The smallest change is one of two. Either the two suppliers reach main first, after which the eight citations resolve as they stand and nothing in this folder changes. Or the statements used are stated here, in sections of this roadmap's own, each with a sentence saying in which roadmap and layer it belongs, and the three `*Needs:*` lines, the Dependencies paragraph of Layer 7 (line 1192) and the two `### From` contracts are repointed to them: Selberg's lemma for finitely generated linear groups in characteristic zero (for §1.7); Waldhausen's isotopy theorem for closed Haken manifolds and the mapping classes of `T³` (for §§2.4 and 5.2); and, for §7.3, separability across finite index, virtually polycyclic groups are LERF, virtual retracts are separable, free groups are LERF, and surface groups and cocompact Fuchsian groups are LERF.

## C01 — Two entries of the consumer list do not match the consumers at their heads

The change corrects the list under "Downstream consumers", but the entry for VirtualPropertiesOfThreeManifoldGroups (line 1202) still says it "consumes §7.2 (finite covers with `b₁ > 0`, virtually Haken) in its Seifert case, and §7.3". At its head that roadmap proves the Seifert case in a section of its own, with the sentence "This section belongs to SeifertFiberedSpaces, Layer 7", cites no section of this roadmap on any `*Needs:*` line, and has no contract from it. The entry would be right as: "VirtualPropertiesOfThreeManifoldGroups … states the Seifert case of §7.2 in a section of its own and names Layer 7 as its home; it takes no section of this roadmap."

The entry for PositivityOfUniversalPairings lists §1.2 and §§3.1–3.4 from Layers 1 and 3; that roadmap's §8.3 also needs §§1.1 and 1.3 (the bounded orbifolds with `χ° ≥ 0`, the additivity of `χ°`). Adding "the signatures (§1.1) and additivity under cutting (§1.3)" completes it.

## C02 — The description still names CharacteristicSubmanifoldsOfThreeManifolds and VirtualPropertiesOfThreeManifoldGroups as consumers

The description says "Its consumers are the open roadmaps PositivityOfUniversalPairings, VirtualPropertiesOfThreeManifoldGroups, GeometrizationAndItsConsequences, CharacteristicSubmanifoldsOfThreeManifolds and SuturedManifoldsAndTautFoliations". This head removes the entry for CharacteristicSubmanifoldsOfThreeManifolds from the consumer list, rightly: at its head that roadmap cites no section of this one and only records that this roadmap names it as the owner of the `I`-bundle theorem. VirtualPropertiesOfThreeManifoldGroups takes no section either (C01). The sentence would be right as: "Its consumers are the open roadmaps PositivityOfUniversalPairings, GeometrizationAndItsConsequences and SuturedManifoldsAndTautFoliations; CharacteristicSubmanifoldsOfThreeManifolds owns the `I`-bundle theorem, which the scope cites, and VirtualPropertiesOfThreeManifoldGroups states the Seifert case of §7.2 itself."

## Questions for the author

- Scott's 1978 paper has a published correction (J. London Math. Soc. (2) 32 (1985), 217–220). Does the "§3" locator of §7.3 rely on the corrected part? Both texts are behind the publisher's paywall, so I could not check.

## Previous findings

- The previous report, of `7d9dc00`, had no finding, no small correction and no format note; its one question for the author is carried above.

## Verified sound

| statement | instances tried | values computed (README / computed) | result | change |
|---|---|---|---|---|
| 5.2 Check: two copies of `K̃`, fibre over `D²(2,2)` glued to fibre over the Möbius band, give a space over `P²(2,2)` | bases; boundary slopes `f₁ = b²`, `f₂ = a` in `⟨a, b²⟩` | `D²(2,2) ∪ Mb = P²(2,2)`, `χ° = 0 + 0`; slopes at distance 1 (§3.4), so matching fibres is possible | holds | none |
| 5.2 Check: with Euler number `0` the gluing is the Hantzsche–Wendt manifold | `φ(f₁) = ±f₂`, `φ(f₂) = ±f₁ + k f₂`; `k = 0`, `k ≠ 0` | `e` integral over `P²(2,2)` with invariants `1/2, ±1/2`; `e = 0` is `M(−1,0;1/2,−1/2)`; `k = 0`: `H₁ = (ℤ/4)²`, the Hantzsche–Wendt value; `k ≠ 0` gives `e ≠ 0` | holds | none |
| 5.2 Check: "among the closed gluings that their exception list is meant to cover" | CFW's paragraph after Theorem 4.17 | closed factors from gluing `A`, `B` along a torus with matching fibres; they leave `T² × I`, `T³`, `S¹ ×~ S¹ ×~ S¹` (CFW lines 1076–1089); `A = B = K̃` is such a gluing | holds | none |
| 5.2 statement, excluded closed manifolds agree with the Check | the three excluded manifolds | `T³`, `M(−2,0; )`, Hantzsche–Wendt in statement, Checks and §5.5's list (line 974) | agrees | none |
| Consumer entry for GeometrizationAndItsConsequences | its contract at its head | README: §1.6, Layer 2, §3.4, §6.2, §7.1, §7.3 / contract: Layer 2, §§1.6, 2.1, 2.2, 3.4, 6.2, 7.1, 7.3; no §3.3 | agrees | none |
| Removal of the CharacteristicSubmanifoldsOfThreeManifolds entry | its head | no `SeifertFiberedSpaces §` citation; no `### From` contract for it | right | C02 for the description |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `7d9dc00`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | GeometricTopologyPartII §8.3 | at its open head only; not on main | yes | Waldhausen's isotopy theorem for closed orientable Haken manifolds; mapping classes of `T³`; see R01 |
| 5.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §4.4 | yes, main | yes | "Classification of torus bundles" |
| 5.2 (Check, not a need) | PositivityOfUniversalPairings §8.3 | at its open head | yes | its Check takes `A = B = K̃`, `f₁` to `f₂`, Euler number `0`, and cites §5.2's Checks; a consumer, no supply edge |

- Source locators checked against the text this round: Calegari–Freedman–Walker, Theorems 4.13 and 4.17, Conventions 4.14–4.16 and the paragraph after Theorem 4.17 (CFW lines 1002–1095).
- Library declarations: no Lean statement changed; none opened again.
- Cross-roadmap citations resolved: the 3 rows above; the 7 section numbers of ResidualFinitenessAndSubgroupSeparability at its open head; the citations of this roadmap in its five named consumers at their heads.
- Automatic checks: the check of section needs printed `sections: 8 finding(s)`, the eight lines of R01; the dependency check printed `depcheck: 54 roadmaps, 185 edges, 0 problem(s)`, with no UPWARD or CYCLE line; the other checks passed.
- Elaboration: `Suggested.lean`, unchanged since `b98f5c0`, gave 8 `sorry` warnings and no errors.
- Nothing changed outside the folder.

Overlap check: read CharacteristicSubmanifoldsOfThreeManifolds, GeometrizationAndItsConsequences, PositivityOfUniversalPairings, VirtualPropertiesOfThreeManifoldGroups and SuturedManifoldsAndTautFoliations (open) for what they take from this roadmap; GraphManifolds, TeichmullerGeometry and SurfaceBundlesAndMappingClassGroupsOfSpheres (main) as in the previous review; the change adds no object, and nothing has two owners. VirtualPropertiesOfThreeManifoldGroups restates the Seifert case of §7.2 and names this roadmap's Layer 7 as its owner.

Source independence: changed passages only; 1 passage (the gluing sentence of §5.2's Check) compared with 1 source (Calegari–Freedman–Walker, §4.2 after Theorem 4.17), none shared. No layer was added, removed or reordered, so the arrangement was not compared again. Sco83's text was not read.

Research link: Layer 5 supplies the Seifert-piece facts that Calegari–Freedman–Walker (2010) use for positivity of the universal pairing; Layer 7 is the Seifert case of Agol's virtual Haken theorem (2013, Theorem 9.1) and Scott's LERF theorem (1978); Layer 6 is Waldhausen's (1967) Seifert fibre space theorem. Rests on the README and the CFW and Agol texts.

Scope: mainstream mathematics — geometric topology, stated in Scott, Bull. London Math. Soc. 15 (1983); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Scott, J. London Math. Soc. (2) 17 (1978); Waldhausen, Topology 6 (1967); venues from DOIs and earlier rounds' publisher records; no cited author is the pull request's author.

## Not verifiable

- Sco83, Sco78 §3, Wal67b, Rat §3.5, Hem Theorem 10.5 and Jac Chapter VI: as in the previous review; none is cited by a changed passage.

## Source issues

- **Error** in CFW at Theorem 4.17, arXiv v3 p. 23: the source says every automorphism of a sufficiently large Seifert space off Theorem 4.13's list, other than `T² × I` and `T³`, is isotopic to a fibre-permuting one; it should also exclude the Hantzsche–Wendt manifold `M(−1, 0; 1/2, −1/2)`; affects a stated result.

## For the human reviewers

- R01 concerns two suppliers that are open pull requests of this author, declared as dependencies in the description; every cited section exists at their heads. Whether to wait for them to merge or to state the material here is yours to decide.
- Not tested: Sco83, tied with Hatcher for the largest share of the locators (17 of 53 in the layers), could not be read legally, so wording and arrangement were not checked against it.
- Licence: the only copy of Sco83 found in an earlier round was one taken from a third party's course page, which is not a legal place to read it; no review used it for any locator.
- §§5.2 and 5.5 state corrected forms of Calegari–Freedman–Walker's Theorem 4.17 and gluing number that no refereed source states in this form; the Hantzsche–Wendt gluing added at this head was recomputed (`H₁ = (ℤ/4)²`).

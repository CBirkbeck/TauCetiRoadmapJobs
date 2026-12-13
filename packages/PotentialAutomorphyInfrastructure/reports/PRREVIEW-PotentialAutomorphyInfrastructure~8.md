# Review of PotentialAutomorphyInfrastructure (pull request #4629 at 233ef48)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. I checked the one changed row of the supplier contracts against the section it now cites (AutomorphicGaloisRepresentationsPartII AG2.6.35) and against ACC Lemmas 7.1.9–7.1.10 at their printed pages. I also checked the passages that rely on that row, the description, the dependency direction and the elaboration. There is one finding. The row used to cite the whole layer AG2.6 and now cites only AG2.6.35, which says nothing about the oddness of the weight-zero `GL₂` system that the row's last sentence takes from it. There are also two small corrections in the same row (wrong pages, and a hypothesis of Lemma 7.1.9 left out) and two format notes carried over from untouched text. None of these blocks. One question is left for the author and one licence point for the human reviewers.

## R01 (P2) — After the narrowing, the row cites a section for the oddness of the weight-zero `GL₂` system, but that section does not state it

The changed row of the supplier contracts (line 2265) now gives `AutomorphicGaloisRepresentationsPartII:AG2.6.35` as the owner of three exports. The third is "The weight-zero automorphic `GL₂` system must be odd". §2.23's interface (line 988) relies on this export: "is odd by the automorphic-system supplier". A reader who follows the contract to find who supplies that oddness gets to a section that does not supply it.

AG2.6.35 (AutomorphicGaloisRepresentationsPartII, line 3347 on main, unchanged by this pull request) states that weak compatibility of the constructed `R_π` implies very weak compatibility, and that this gives the conclusions of ACC Lemmas 7.1.9–7.1.10. It mentions no real place, no complex conjugation and no determinant sign. Its source, ACC Lemma 7.1.10 (p. 1094), is stated over a CM field. A CM field has no real places, so oddness is empty there: §2.23 itself says the condition "is vacuous" without real places. Oddness has content only in BCGP's totally real setting. Example: for weight zero with Hodge–Tate weights `{0,1}`, `det r_λ = ε_l⁻¹ψ` with `ψ(c_v)=+1`, so `det r_λ(c_v) = −1`. In the supplier, the parity statement is AG2.6.34: the polarized system has `μ_λ(c_v)=(−1)^{n−1+w}χ_v(−1)`, which at `n=2, w=0, χ_v(−1)=+1` gives `−1`. Neither AG2.6.34 nor any other section of the layer is cited any more. On main the row cited the layer `AG2.6`, which includes AG2.6.34.

The smallest repair is to cite, next to AG2.6.35, the AG2 section the oddness sentence rests on (AG2.6.34, with the parity convention of AG2.0.3). Alternatively, keep the layer citation `AG2.6` for this row, as on main. That also matches the description's own rule that a citation naming more than one section's object stays a layer citation.

## C01 — ACC Lemmas 7.1.9–7.1.10 are on pp. 1093–1094, not pp. 1091–1093

The same row (line 2265) cites "ACC Lemmas 7.1.9–7.1.10, pp. 1091–1093". In the published Annals text, Lemma 7.1.9 begins on p. 1093 and Lemma 7.1.10 and its proof are on p. 1094. Page 1091 carries Lemma 7.1.7, which §2.1 (line 682) cites correctly. AG2.6.35 already gives pp. 1093–1094. These pages were already on main, but the row is the line this change edits, so "pp. 1093–1094" can go in with R01's repair.

## C02 — The row gives Lemma 7.1.9's hypothesis as decomposed genericity alone

The row reads "decomposed genericity yields very weak compatibility". Lemma 7.1.9 assumes hypothesis (DGI): for a set of primes `l` of Dirichlet density one, every residual member is decomposed generic *and absolutely irreducible*. Decomposed genericity alone is weaker. Take `r̄ = 1 ⊕ χ̄` with `χ̄` of order 3 over `F`, coefficients in `𝔽₇`, and a split prime `p ≡ 3 mod 7` with `χ̄(Frob_p)=2`. The eigenvalue ratios are `2` and `4`, and neither is `3`, so `p` is decomposed generic, but `r̄` is reducible. No stated result depends on this: AG2.6.35 gives very weak compatibility from weak compatibility, with no residual hypothesis at all. Writing "residual decomposed genericity and absolute irreducibility on a density-one set of primes" would make the row match the lemma.

## N01 — Untouched text: the README does not say that its code-font target names are proposed names

This is carried over from the previous review. In `TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, Conventions, about 140 target names in code font (for example `siegel_coefficient_retract`) are declared nowhere, and `Suggested.lean` declares nothing. One sentence in Conventions would tell a reader that these are proposed names.

## N02 — Untouched text: Koshikawa and Caraiani–Newton are named but have no entry in References

This is carried over from the previous review. §1.0 (line 428) names the Caraiani–Newton middle-degree export, and the IgusaVarietiesAndTorsionConcentration supplier row (line 2251) names Koshikawa's global vanishing. Neither work is in References. Either add them, or say once that they are cited as in IgusaVarietiesAndTorsionConcentration IG.7.14–IG.7.15.

## Questions for the author

- Where does the row's middle clause, that the `GL₂` system is residually irreducible and decomposed generic on a density-one set of primes (the (DGI) conclusion of Lemma 7.1.10), come from? AG2.6.35's target proves only weak ⇒ very weak and claims Lemma 7.1.10's conclusions by reference. It also calls that lemma's rank-two argument "an arithmetic consumer in PA.1". This roadmap's Layer 2 owns Lemmas 7.1.1, 7.1.2, 7.1.3 and 7.1.6(3) (§§2.8, 2.9, 2.12, 2.14), but not Lemma 7.1.5 or 7.1.6(5), which the proof of Lemma 7.1.10 also uses. What stopped me: "PA.1" is defined nowhere in AutomorphicGaloisRepresentationsPartII, so I could not tell which roadmap it assigns that argument to. This question already applied to the layer citation on main.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Changed row, clause 1 (very weak compatibility) vs AG2.6.35 | `n=1` Hecke character; `n=2` | `n=1`: no pairs `i≠j`, (DGI) automatic; AG2.6.35: weak ⇒ very weak with no residual hypothesis | supplied, more strongly |
| Changed row, clause 1 vs ACC Lemma 7.1.9 hypothesis | `r̄=1⊕χ̄`, `χ̄` order 3, `𝔽₇`, `p≡3 mod 7` | ratios `2`, `4` ≠ `3`: decomposed generic; reducible, so (DGI) fails | row omits irreducibility (C02) |
| Changed row, clause 2 (`GL₂` irreducibility, genericity) vs ACC 7.1.10, AG2.6.35 | induced case, `l>3` unramified in `Ẽ` | `ε_l` image on `Gal(L(λ)/Ẽ)` has order ≤ 2 < `l−1`, so `ζ_l∉L(λ)`; AG2.6.35 claims it only by reference | question |
| Changed row, clause 3 (oddness) vs AG2.6.35 | CM `F`; totally real `F`, HT `{0,1}` | CM: no real places, condition empty; totally real: `ε_l⁻¹(c_v)=−1`, `ψ(c_v)=+1`, det `−1`; AG2.6.35: no sign stated | not supplied (R01) |
| AG2.6.34 parity (layer the row cited on main) | `n=2, w=0` | required `χ_v(−1)=(−1)^{2}=+1`; `μ(c_v)=(−1)^{1}·(+1)=−1` | states total oddness |
| Locator of the row | ACC printed pages | 7.1.7 p. 1091; 7.1.9 p. 1093; 7.1.10 p. 1094 (proof ends there) | row's pp. 1091–1093 wrong (C01) |
| §2.23 `RankTwoOdd` (relies on the row) | `diag(1,−1)`; `I₂`; no real places | det `−1` odd; det `+1` not odd; empty family true | Checks hold; *Needs:* cites the layer AG2.6, so unaffected |
| §2.19 `pure_weak_automorphy_upgrade` (uses very weak compatibility from AG2.6) | `n=1` | the principal series is the character; irreducibility criterion has no pairs | holds; *Needs:* the layer, unaffected |
| §5.22 headline, `n=1` | `p=2`, `p=3` | weight bound `0<p−2` needs `p≥3`; `ad⁰=0`, so enormous holds vacuously; `p>n²=1` | consistent, unchanged |
| §5.23 headline, `n=1` | ordinary character | one diagonal character `∏τ(Art⁻¹)^{−λ_{τ,1}}`; `p>1` | consistent, unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts row, line 2265, clause 1 | AutomorphicGaloisRepresentationsPartII AG2.6.35 | yes, main line 3347 | yes | weak ⇒ very weak, stronger than Lemma 7.1.9 |
| same row, clause 2 | AutomorphicGaloisRepresentationsPartII AG2.6.35 | yes | by reference only | question for the author |
| same row, clause 3 (oddness) | AutomorphicGaloisRepresentationsPartII AG2.6.35 | yes | no | R01; AG2.6.34 states the parity |
| §2.23 (oddness bullet) | AutomorphicGaloisRepresentationsPartII Layer AG2.6 | yes | yes, at layer level | not changed |

- Changed passage: the one row (line 2265). Affected passages: §2.23's oddness bullet, and §§2.17, 2.19 and 2.23, which cite AG2.6 for very weak compatibility. Every other AG2.6 citation in the README (lines 168, 595, 670, 712, 1026, 1632, 1694, 1759, 2254, 2262) is still a layer citation and is unaffected.
- Source locators checked against the text: ACC Lemmas 7.1.7, 7.1.9, 7.1.10 and Definition 6.2.29 (`acc`, author-hosted published PDF, lines 7880–8037 and 5962–5971).
- Cross-roadmap citations resolved on main: AutomorphicGaloisRepresentationsPartII AG2.0.3, AG2.6.29, AG2.6.34–AG2.6.37 (that README is identical at the merge base, at this head and on main). IgusaVarietiesAndTorsionConcentration is on main now. The three code-font names flagged as found nowhere are in ArithmeticGaloisRepresentations and ArithmeticLocallySymmetricSpaces.
- Seeded sample: none of the fifteen sampled targets lies in the changed or affected text. They stand as verified in earlier reviews.
- Headline theorems: unchanged (§§5.22, 5.23 and the layer headlines). None is statable at the pins, and the module docstring names the missing carriers by layer. `Suggested.lean` declares nothing, so no one-tactic probe or signature comparison applies.
- Automatic checks: all passed at this head. `lake env lean` on `TauCetiRoadmap/PotentialAutomorphyInfrastructure/Suggested.lean`: exit 0, no output. Dependency check, verbatim: `depcheck: 35 roadmaps, 171 edges, 0 problem(s)`.
- Record: no heading, layer, item or declaration removed or retitled; 6 layers at the merge base and at this head. The other open pull request on this folder (`meta: mark the core roadmaps`) merges cleanly with this one. No id this README cites is dropped by an open pull request.
- Description against the head: the change to this folder is covered by its sentence on citations that name a single section. The count of 87 READMEs matches (86 outside this folder plus this one). The description contradicts nothing in this folder.
- Downstream use (one statement the change affects): §2.23's oddness of the weight-zero `GL₂` system, 3 clauses: rank-two system over a totally real field → CS Layer 1, AG2.6.29; weight zero → §2.22 `RankTwoWeightZero`; `det r_λ(c_v)=−1` → AG2.6 layer (AG2.6.34), not AG2.6.35 (R01).

Overlap check: read CrystallineLocalGlobalCompatibilityCM, PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensions, PotentialModularityAndCompatibleSystems, AutomorphicGaloisRepresentationsPartII (scope sections). Very weak compatibility of `R_π` is owned by AutomorphicGaloisRepresentationsPartII AG2.6.35, as the row says. ModularityAndLanglandsExtensions cites only the paragraph after Lemma 7.1.10, for L-functions. Nothing else shared; the change adds, removes and moves no object.

Source independence: changed passages only. 1 changed passage compared with 1 source (ACC Lemmas 7.1.9–7.1.10, pp. 1093–1094) and with AG2.6.35; no wording shared beyond the terms "very weakly compatible" and "decomposed generic". Largest share `acc`, about 182 of 215 parenthesised locators. Contents not compared again, since the change adds, removes and reorders no layer (previous result: independent).

Research link: Layers 1, 3 and 5 are the local–global compatibility and automorphy lifting theorems of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, Annals §§4–6). Layer 2's rank-two lemmas are those of ACC §7.1 used for potential automorphy over CM fields, and those of BCGNT §6.1 and BCGP §9.1. Rests on the README's Summary and References and on `acc` §7.1.

## Not verifiable

- BCGP §9.1 was not opened. The claim that oddness of the weight-zero `GL₂` system is the setting of BCGP Lemma 9.1.10 is taken from §§2.22–2.23, not from the source.
- Whether AG2.6.35 can deliver Lemma 7.1.10's (DGI) conclusion is a question about that supplier's own route and was not settled (see the question for the author).

## Source issues

- **Misprint** in acc at Lemma 7.1.9, proof, p. 1093: the source repeats the word "after" in the sentence on the solvable Galois base change; it should have it once; affects nothing.
- **Misprint** in acc at Lemma 7.1.9, proof, p. 1094: the source repeats "be" where it says the totally real cyclic extension can be chosen disjoint; it should have it once; affects nothing.

## For the human reviewers

- Licence: References link Geraghty's 2010 manuscript and Larsen's "Maximality of Galois actions for compatible systems" through web.archive.org snapshots of the authors' former pages (`TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, References, lines 2339 and 2345), not a live author page or the publisher.

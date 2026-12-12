# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5337 at 7c3a59e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed since `7659f44`: the comparison paragraph and `*Needs:*` line of §2.6, and one sentence of §4.7. The one finding of the previous review is repaired: §2.6 no longer takes KatoEulerSystems §2.3 as a supplier and compares the integral coefficient map with the descent edge map that CompletedCohomologyPartII owns, and no chain of `*Needs:*` lines leads from this roadmap's suppliers back to it. Accepted; one small correction (a sentence of the KatoEulerSystems README that the repair leaves out of date), no format note, and nothing left for a human to decide.

## C01 — KatoEulerSystems still lists §2.6 of this roadmap as a user of its §2.3, which §2.6 no longer is

The list of downstream users in the KatoEulerSystems README says "`CompletedCohomologyAndLocalGlobalCompatibility` §2.6 compares its source coefficient descent with the integral moment of §2.3" (line 3097). At this head §2.6 compares the integral coefficient map with the edge map of CompletedCohomologyPartII §6.3 on the relative model of its §4.2, cites KatoEulerSystems nowhere in its `*Needs:*` line, and says only that "KatoEulerSystems §2.3 uses this same trace description". A reader of the KatoEulerSystems list would look in §2.6 for a use of the moment of §2.3 and find none. The sentence would be right if it said that §2.6 here and §2.3 there describe the same map through the edge map of CompletedCohomologyPartII §6.3, or if it were dropped from that list.

## Previous findings

- R01 — repaired: the `*Needs:*` line of §2.6 now ends "CompletedCohomologyPartII §§4.2 and 6.3 (relative chain model and homological hyper-Tor descent); ModularCurvesPartII §14.11 …; §14.1", and the paragraph says "KatoEulerSystems §2.3 uses this same trace description".
- C01 (previous) — repaired: §4.7 now reads "Applying κ* on all GL₂ factors gives the canonical statements above. AutomorphicCongruences uses this source comparison."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.6, rewritten paragraph: integral coefficient map equals the degree-one edge map of CompletedCohomologyPartII §6.3 on the relative model, then duality | `W₀ = O` and `U = K_p`; `W₀ = Sym¹`, exponent 1, level `K_1`; point tower with `W₀ = O²` | trivial: both are pushforward `H̃^BM_1 → H_1(X,C;O)` then duality to `H¹(Y)(1)`. `Sym¹`: `W₀/p` trivial on `K_1`, both give `v ⊗ x ↦ tr(v·x)`. Point: rank 2 both sides, not 4 | holds; agrees with NAK lines 1190–1193 and 1669–1671 | none |
| §2.6: the edge map exists in the direction used | homological first-quadrant sequence `E²_{i,j} ⇒ H_{i+j}` of §6.3, `n = 1` | `E²_{0,1}` = coinvariants of `H̃_1 ⊗ W₀`, which surjects to `E^∞_{0,1} ⊂ H_1(Y_U,W₀)`; source and target as §2.6 (b) has them | consistent | none |
| §2.6 `*Needs:*` line: supply in one direction | chain of `*Needs:*` lines from KatoEulerSystems and from PadicFamilies at this head | KatoEulerSystems cites AdelicImagesAndModularCurves 0 times; no path of prerequisite lines from either back to this roadmap (255 roadmaps reached) | no cycle | none |
| §4.7, changed sentence | citations of §4.7 by AutomorphicCongruences | its §3 imports the exports (1_Em)–(2_Em) of §4.7 and lists §§4.1, 4.4, 4.5, 4.7 in its `*Needs:*` (lines 1214–1226) | true | none |

The rows of the previous review for untouched statements stand as in that review, of `7659f44`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6 | CompletedCohomologyPartII §3.3 | yes, on main | yes: completed homology and its Borel–Moore variant | unchanged citation |
| §2.6 | CompletedCohomologyPartII §3.7 | yes, on main | yes: integral duality of completed homology and cohomology | unchanged citation |
| §2.6 | CompletedCohomologyPartII §4.2 | yes, on main | yes: the relative completed chain model `𝒫^{BM}` beside the absolute one, with their support sequence | new citation |
| §2.6 | CompletedCohomologyPartII §6.3 | yes, on main | yes: descent with the diagonal action of a finite free `W₀`; written for `𝒫(O)`, applied to the relative model of §4.2, which §2.6 names | its route (a bounded finite projective model, `W₀` flat) is the same for `𝒫^{BM}` |
| §2.6 | ModularCurvesPartII §14.11 | yes, on main | yes: evaluation and trace pairing of `H¹_c` with `H¹`, coefficients `Sym^r` | unchanged citation |
| §2.6 | ModularCurvesPartII §14.1 | yes, on main | yes: weight coefficient systems with lattices and duals | unchanged citation |
| §4.7 | CompletedCohomologyPartII §§3.8, 3.9 | yes, on main | yes: completed modules at varying tame level; tame-level Borel–Moore duality | unchanged citation |
| §4.7 | SmoothRepresentationsOfLocalGroups §§SR.5.1–SR.5.3 | yes, on main | yes: derivatives, co-Whittaker families, coefficient change | unchanged citation |

- Source locators checked against the text: 2 (Nakamura Lemma 2.10 and its proof, p. 29; the map of §3.1.4, p. 38), arXiv v2.
- Library declarations opened: none; the change names none, and `Suggested.lean` is unchanged (it states no theorem, its docstring says why).
- Cross-roadmap citations resolved: the 8 rows above, the AutomorphicCongruences lines, and the `*Needs:*` lines of KatoEulerSystems and PadicFamilies at this head.
- Record against the merge base: 7 layers at the base and at the head, no heading or item removed; against `main` the folder changes by 12 lines.
- Dependency check: `depcheck: 35 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; `lake env lean` on `Suggested.lean` ends with no error and no warning.
- Seeded sample: none of the fifteen sampled targets lies in a changed or affected passage; the README flags no locator as unverified.
- Pull request text: its "Supplier order" paragraph ("The integral comparison … uses the same relative Borel–Moore descent map") describes this folder's change as the head has it. The other open pull requests that touch this pull request conflict in other folders only, and the description names them.

Overlap check: read GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp, HilbertModularVarietiesAndShimuraCurvesPartII; nothing shared with the changed passages. The edge map is owned by CompletedCohomologyPartII §6.3, the trace moment by KatoEulerSystems §2.3, the coefficient comparison by this roadmap.

Source independence: changed passages only; 2 passages compared with 1 source (Nakamura, arXiv:2006.13647v2, at Lemma 2.10 and §3.1.4), none shared; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 4 states Emerton's local–global compatibility (Emerton 2011) and its dual form for completed homology, which Nakamura (2023) uses for zeta morphisms over universal deformation rings; Layers 5–6 feed Pan's and Kisin's Fontaine–Mazur results. Rests on the README's sources and Nakamura §§2–3 as read.

## Not verifiable

- Nothing in the changed passages; the fifteen sampled targets were not opened, since none lies in changed or affected text.

## Source issues

- none

## For the human reviewers

- none

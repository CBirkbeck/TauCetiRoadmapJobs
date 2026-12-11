# Review of AnabelianGeometryAndNonabelianChabauty (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 140 lines changed since `7633b39`. All of them reached the branch by the merge of main: the pull request's own change to this folder is still §2.0a, its two references and the four repaired sentences (35 insertions, 6 deletions against the merge base), as accepted before. The merged text is §2.14 (unipotent étale categories of normal varieties), the citations of PadicPeriodRings under its new section numbers, one module name and two generated files; §2.14 was checked in full and every changed citation resolved. Accepted: no finding, no small correction, one format note carried over in untouched text; the points left to the human reviewers are those of the previous report.

## N01 — Untouched text: code spans in §4.6 and the supplier contracts take in prose words

Line 6724 of `README.md` has the code spans "`subgroup H¹_g(G_F,V)`" and "`H¹_g at`", and line 9056 has "`subgroup H¹_g`". Moving "subgroup" and "at" outside the backticks fixes them.

## Previous findings

The previous report (of `7633b39`) had no findings and no small corrections.

- Earlier N01 (code spans) — not repaired: the two lines are unchanged (now lines 6724 and 9056). N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.14 (b): `H^i(U_x,V)→H^i_et(X,L)` iso for `i≤1`, injective for `i=2` | `𝔸¹` in char p; `𝔾_m`; elliptic curve; genus 2 curve; `ℙ²` | `𝔸¹`: 0=0, 0=0. `𝔾_m`: `H¹` 1=1, `H²` 0→0. E: `H²(u)=Λ²` dim 1 → 1. Genus 2: one relation, 1 → 1. `ℙ²`: 0 → 1 | Holds; `ℙ²` shows not surjective, as its Check says |
| §2.14 (b) route: `ε²` injective from `R¹ρ_*=0` | Leray `E₂^{p,q}=H^p(X_fet,R^qρ_*)` | Differentials into `E^{2,0}` start at `E₂^{0,1}=H⁰(R¹ρ_*)=0`; so `E₂^{2,0}=E_∞^{2,0}⊆H²`. `lim¹` of finite `H¹` is 0; lim is left exact | Follows from §1.3 as that section states it |
| §2.14 (c): lift of `U_x→U_x⟨n⟩` to E | `n=0` (`E=V`); `𝔾_m` with `n=1` and E an extension of `𝔾_a` by a vector group | `n=0`: class 0, lifts `Hom(U_x,V)`, V-conjugation trivial, torsor under `H¹(U_x,V)=Hom`. `𝔾_m`: `H²(𝔾_a,V)=0`, every extension lifts | Consistent |
| §2.14 (d): `U_x⟨n⟩=U_x/Γ_(n+1)`, `U_x⟨1⟩=H¹_et∨` | `n=0,1`; `𝔾_m`; E | `n=0`: trivial group. `n=1`: abelianization, dim = dim `H¹`: 1 for `𝔾_m`, 2 for E, 0 for `𝔸¹` | Agrees with the Checks |
| §2.14 (a): the fifth Check (finite monodromy excluded) | a character of order 2 of `π₁(𝔾_m)`, char ≠ 2 | Rank one, invariants 0, so no nonzero constant subsheaf: unipotent length undefined | Check true and excludes "all lisse sheaves" |
| Renumbered PadicPeriodRings citations (lines 4408, 4468, 5144–5206, 5413, 5948–8394, 9068) | old numbering at `7633b39` against the head's headings | old 1.4 → 1.7–1.9 (Tate cohomology); old 1.5 → 3.1–3.3 (de Rham rings); old 4.1 → 3.1–3.3, 5.1–5.6; old 4.2–4.3 → 6.1–6.3, 7.1–7.4 | Every new range exists with the cited subject; no old number is left |

The rows for untouched statements stand as in the previous review, of `7633b39`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.14 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes, line 325 | yes | local systems on connected normal schemes and their monodromy |
| §2.14 | EtaleCohomologyFoundations §§F.0.2, F.3, F.4.5 | yes, lines 264, 1049, 1617 | yes | fundamental groupoid; finiteness; lisse `ℚ_ℓ`-sheaves, lattices and finite-dimensional cohomology |
| §2.14 | CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 | yes, lines 204, 585 | yes | colimit over Hopf subalgebras with a comodule of a finite stage; Hochschild's isomorphism for unipotent groups of finite type in characteristic zero |
| §2.0 | PadicPeriodRings §§1.7–1.9, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, lines 227–261, 421–460, 511–649, 683–707, 720–825 | yes | lines 4408 and 4468, the two lines of §2.0 the change touches: Tate cohomology, the de Rham and crystalline rings, period functors, regularity |
| §2.0 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1, R07.3.0–R07.3.3 | yes, lines 1149, 4155, 4194, 4267, 4317 | yes | period functors with coefficients (`D_HT`, its grading); comparison of period rings, filtered `(φ, N)`-modules, weak admissibility, the semistable equivalence |
| §2.0 | CrystallineCohomology §§CR.2.3, CR.3.2–CR.3.4, CR.3:duality.1, CR.5.4, Layers CR.5–CR.6 | yes, lines 2451, 2729, 2871, 3085, 7195, 9061, 7598, 10023 | yes | smooth lifts, base change, Frobenius, duality; the logarithmic Poincaré lemma; logarithmic structures and Hyodo–Kato complexes |
| §2.0 | EtaleCohomologyFoundations §§F.0–F.6 | yes, lines 125–264, 779, 850, 1049, 1284, 1895, 1977 | yes | finite covers and the fundamental groupoid, base change, finiteness, adic limits and lattices, duality, purity |
| §2.0 | EtaleCohomologyFoundations §§G.1–G.3 | yes, lines 37, 62, 107 of the compactification sections | partly | they state Nagata compactifications and their common refinements; the citing line's gloss "normal-crossings compactifications" is not their subject. Untouched text, passed by the previous review; no remark |
| §2.0 | SchemeAndStackFoundations Layer SF.2, SF.3 | yes: Layer 2 (line 4344), Layer 3 (line 6418) | partly | Layer 2 states sites and scheme cohomology, as used; Layer 3 states curves, divisors and Picard objects, while the gloss "spreading out" is that roadmap's §§0.8–0.9. Untouched text, passed by the previous review; no remark |
| §2.0 | ComplexComparisonPartII §§C6.2–C6.3, C5.1, C5.5, C5.7 | yes, lines 4711, 4754, 2257, 3880, 4330 | yes | Riemann existence and the finite-level Artin comparison; the de Rham comparison, logarithmic structures, the proper logarithmic comparison for curves |
| §2.0 | AbelianSchemesAndArithmeticModuli §A4.4 | yes, line 1702 | yes | part (2): `H¹_et(A, ℤ/ℓ^r) ≅ Hom(A[ℓ^r](k), ℤ/ℓ^r)` and the limit over r, the case of empty boundary |
| §2.0 | DerivedModuleAlgebra §§1.2–1.6 | yes, lines 1979, 2019, 2097, 2115, 2203 | yes | derived completeness and completion, the Koszul tower, when quotient towers compute completion |
| Layers 2–6, 21 Use lines, and the supplier contract (line 9068) | PadicPeriodRings §§3.1–3.3, 5.1–5.6 and §§6.1–6.3, 7.1–7.4 | yes | yes | same ranges, same subjects as before the renumbering |

- Changed passages: §2.14 (new, lines 5369–5393), its consumer line (8982) and supplier contract (9082), 26 renumbered citations of PadicPeriodRings, one module name (line 9014), and the generated `STATUS.md` and `PROGRESS.md`. All are main's text at the merge base `d2ef351`; the pull request's own diff against it is unchanged since the previous review. `Suggested.lean` has no diff.
- Seeded sample: of the fifteen targets only §2.14 lies in the changed passages. It cites no published statement (its route says so) and derives (b)–(d) from §1.3, §§2.1–2.3 and the three suppliers above; the derivation was followed step by step (rows 1–4). The other fourteen stand as previously reviewed.
- Library declarations opened: `TauCeti.NumberTheory.LocalField.WildInertia.Basic` exists at the pin (`TauCeti/NumberTheory/LocalField/WildInertia/Basic.lean`, with `TauCeti.wildInertiaSubgroup`); `Tame/Quotient.lean` and `Tame/Presentation.lean` exist.
- Cross-roadmap citations resolved: 13 rows above (the nine of §2.0 at the head of each supplier, in the worktree); EllAdicHomotopyTypesAndWeights (on main) cites §§2.1–2.3 and 2.14 in its lines 870, 883 and 1093, as the consumer line says. The citation of AlgebraicVectorBundles "Layers 0A and 0B" resolves through that roadmap's table of labels, as before; `GaloisRep.deRhamSupplierEquiv` is a name of FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.P7.1.
- Merge base against head: 35 insertions, 6 deletions, all in `README.md`; all 8 layers present with their titles; nothing removed or renumbered.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 28 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. CohomologyOfGroupSchemesAndCurrentAlgebras, the one supplier new to the README, is on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning (61:8). The three elaborated types are those of the previous review: no binder lost, nothing changed.
- Pull request text: its one statement about this roadmap (BaseChangeAndGaloisRepresentationsForUnitaryGroups gains it as a supplier through §2.0a) is true of the head; §2.14 and the renumbered citations are main's and need no mention. No other open pull request changes this folder; no id it cites is dropped by one. The description was read as quoted; its counts over the whole pull request were not recounted.

Overlap check: read InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology, EffectiveDiophantineMethods (main, closest by vocabulary; the open list names only the first, at five heads); the list by results is empty. §2.14's object, the unipotent étale category of a normal variety, is owned here and consumed by EllAdicHomotopyTypesAndWeights §8, which cites it; nothing else shared.

Source independence: changed passages only: §2.14 and 26 renumbered citations; none carries a source locator and §2.14 cites no published statement, so 0 passages stood beside a source; its route was compared with §1.3 of this roadmap. Largest share of locators in the whole README is kim2005 (136 of 522, as counted in the last full review). §2.14 is appended to Layer 2; no layer is added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2 and 4–6 develop the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999); §2.0a is Radford's 1979 theorem as stated by Hoffman (2000). Rests on the README and the sources read.

## Not verifiable

- Radford 1979 (Journal of Algebra 58): paywalled; the theorem was read in Hoffman's statement of it (Theorem 2.2) only, in an earlier review.
- The part of the pull request's description after the cut of the quoted text: not read.

## Source issues

- none

## For the human reviewers

- §2.0a (Lyndon words, Radford's theorem) is used by no other section of this roadmap; it is the general statement that BaseChangeAndGaloisRepresentationsForUnitaryGroups 13.0a cites. The open roadmap CombinatoricsOfWords (Layer 2.1) also defines Lyndon words.
- Radford's 1979 paper, the primary source of §2.0a, is paywalled and was not read; the statement was checked against Hoffman, arXiv:math/9907173v1, Theorem 2.2.
- The decision that the family's published theorems live in the general roadmaps was applied: BaseChangeAndGaloisRepresentationsForUnitaryGroups 13.0a names §2.0a, and §2.0a states the theorem in full.
- The 140 lines changed since the previous review are main's text, brought in by the merge; §2.14 (`README.md` lines 5369–5393) proves its comparison (b) from §1.3 and cites no published statement for it.

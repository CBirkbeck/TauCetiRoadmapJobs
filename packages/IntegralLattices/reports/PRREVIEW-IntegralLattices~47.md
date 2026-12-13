# Review of IntegralLattices (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 68 changed lines since `66d1f26`. The new headings B1–B8 keep main's ids and titles, the reflowed lines change no word, and every section id and Tau Ceti name in the six new *Needs:* paragraphs resolves. The section graph they give (B3 → B6 → B4 → B2 → B1) has no cycle, and no stated result changes, so there is no finding. There are three small corrections and no format notes. Two of the corrections concern the new paragraphs: B3 and B8 now carry two *Needs:* lists that differ, and B4's new list disagrees with the layer's Dependencies table. The third is about untouched text and repeats an open point about two successor roadmaps that exist nowhere. For the human reviewers there is only what was already recorded on this folder.

`README.md` means `TauCetiRoadmap/IntegralLattices/README.md`.

## C01 — B3 and B8 now have two *Needs:* paragraphs each, and the closing one, which the description presents as the section's inputs, is the shorter

A worker who reads a section's closing *Needs:* paragraph as its list of inputs, which is what the description says each section now provides, misses most of what B3 uses. B3 keeps its inline list (line 1249: 3C, 3F and B4; Mathlib `jacobiSym.quadratic_reciprocity` and `Nat.forall_exists_prime_gt_and_eq_mod`; the step-3 inputs `exists_eq_smul_reflected_iff_picClass_sq_eq_one`, `infinite_specialOrthogonalGroup_of_binaryDiscriminant_pos_of_not_isSquare`, `isCyclic_subgroup_units` and `Subgroup.dense_or_isCyclic`; and the fundamental-discriminant declarations). The new closing paragraph (line 1368) names none of these library inputs. In B8, the new "*Needs:* §B1." (line 1633) repeats the "L B1" of the inline list just above it. It also stands between the mass statement and its worked example ("For `A₂` this gives …"), so B8 does not close on it.

The smallest repair for B3 would be one of two: add the inline list's Mathlib and Tau Ceti names to the closing paragraph and drop the inline *Needs:*, or keep the inline list and drop the closing paragraph. For B8, line 1633 could be deleted, or the inline list could move to its place after the worked example. B2 and B5 also carry two lists each, but in those sections the closing list, read with §B2, covers what the inline one names.

## C02 — B4's new *Needs:* paragraph cites §B1 and §B2, while the layer's Dependencies table still says B4 has no prerequisites here

A reader of the table row (line 1654: "native (…); no prerequisites here") and of the new line 1431 ("*Needs:* §B1, §B2; …") gets two answers for one milestone. The new line is the accurate one. B4's statement `[O(L) : SO(L)] = 2 ⟺ … ⟺ [𝔞_f]² = 1` uses B2's ideal `𝔞_f` and B2's classes in `Pic 𝒪_Δ` and `NarrowPic 𝒪_Δ`, and it uses B1's order `𝒪(L)`. The row would read "native (…); L B1, B2 for the statement", matching how the rows of B2, B3, B5 and B8 already list their L inputs.

## C03 — Untouched text: the README assigns results to `IntegralLatticesPartII` and `IndefiniteThetaAndSiegelWeil`, which exist nowhere

This text is not part of the change. The affected passages are in Layers 5, 6 and 8, in §*Ordering and parallelism*, in §*Downstream consumers*, in §*Scope and ownership* (including its ownership table) and in the references. Lines 2113, 2325, 2730, 3447, 3480, 3488, 3556, 3585 and 3891 name `IntegralLatticesPartII`, and lines 3105, 3571, 3594 and 3615 name `IndefiniteThetaAndSiegelWeil`. They state the ownership in the present tense ("is `IntegralLatticesPartII`'s"), but neither roadmap is on `main`, in an open roadmap pull request, in a board package or in the merge order. The overview already puts it correctly (lines 45–47: "planned for a Part II that would build on both"). A separate pull request would say the same at each of these places and keep what each planned roadmap would consume (line 3488 already lists it).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| B1, new *Needs:* (line 1033) | table row B1; B1's text | 7 Tau Ceti names, the same 7 as the row; all declared at the pin; B1 uses no section of this roadmap | pass | none |
| B2, new *Needs:* (line 1126) | table row B2; sign-transport Check at `Δ = −4` | §B1 and 6 names, as in the row; `−x²−y² ↦ x²+y²`: det 1, `Δ = 0−4 = −4`, content 1, `\|O\| = 8` on both sides | pass | none |
| B3, new *Needs:* (line 1368) | sections cited in B3's text; cycle test | text cites 3C, 3F, B2, B4, B6, and so does the line; B6→3A, B4; B4→B1, B2; B2→B1: acyclic | pass for sections | C01 (library inputs only inline) |
| B3 genus theorem, `Δ = −20` | reduced forms; assigned characters | `(1,0,5)`, `(2,2,3)`, so `h = 2`; `N = −5 ≡ 3 (mod 4)` gives δ; `μ = 2`, 2 genera; `(2,2,3)` represents 3 ↦ `(−,−)` | pass | none |
| B3 step-1 Check, `Δ = −36` | primitive reduced forms | `(1,0,9)`, `(2,2,5)` (`(3,0,3)` has content 3); `(5\|3) = −1`, `δ(5) = +1`: `(−,+)`; Kronecker `(−36\|·) = δ` | pass | none |
| B3 split branch, `m = 5, 8` | `(ℤ/mℤ)ˣ` and its squares | `m=5`: squares `{1,4}`, 2 genera, quotient by `{±1}` of order 2; `m=8`: all `t² = 1`, trivial; `{±1}` would give 2 | pass | none |
| B4, new *Needs:* (line 1431) | B4's statement against table row B4 | statement uses `𝔞_f` and `[𝔞_f]²` in B2's groups, and B1's `𝒪(L)`; the row says "no prerequisites here" | line right, row stale | C02 |
| B4 witness `!![4,1;1,6]` | minimal vectors; isometries fixing `e₁` | `4(x+y/4)² + 23y²/4 ≥ 23/4 > 4` for `y ≠ 0`; `e₂ ↦ (a, 1−4a)`: `92a² − 46a = 0`, so `a ∈ {0, ½}`; `O = {±I}`, 2 against 4 | pass | none |
| B5, new *Needs:* (line 1495); cycle at `Δ = 12` | `ρ(1,2,−2)` | `r ≡ 2 (mod 4)` in `(−0.54, 3.46)`: `r = 2`, `c′ = (4−12)/(−8) = 1`, giving `(−2,2,1)`; transport name stated in §B2 | pass | none |
| B8, new *Needs:* (line 1633); the mass | `A₂`; `!![4,1;1,6]` | `A₂`: `Δ=−3`, `w=6`, `h⁺=1`, `m=1/12`; other: `Δ=−23`, `h⁺=3`, `a=1`, `h=2`, `m=1/4+1/2=3/4`; `h/(2w)=1/2` | pass | C01 (placement) |
| The record against the merge base | 11 layers; B1–B8 | no layer removed or retitled; ids and titles kept; word diff shows only heading markers and the six new paragraphs | pass | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| B1 | Global Number Fields, its order API | Completed/GlobalNumberFields, Layer 11 "orders and Picard groups" | yes: orders, conductors, `Pic`, `NarrowPic`, realised by Tau Ceti's `NumberFieldOrder` | untouched sentence |
| B7 | "the successor's 7H" (OrthogonalTamagawaAndLatticeMass) | on main; its README (line 573) maps this label to its §§2.3/3.1 | yes | untouched sentence |
| B8 | the successor's 7H, rank-2 normalization | as above; OTM §1.3's Check gives mass `3/4` for `!![4,1;1,6]` and `1/12` for `A₂` | yes, the same values as B8 | untouched sentence |
| new *Needs:* of B1–B5, B8 | no other roadmap | — | — | only §-ids of this README and Tau Ceti names |

- Source locators checked against the text: none, because the change adds no locator and no sampled target falls in the changed text (see Not verifiable).
- Library declarations: the 27 distinct Tau Ceti names of the six new *Needs:* paragraphs were located at the pin. They are in `IntegralLattice/Binary/` (`NormForm`, `Order`, `Orientation`, `NormOne`, `Isometry`, `Ambiguous`), in `BinaryQuadraticForm/` (`Ideal/PicEquivalence`, `Ideal/Narrow/Equivalence`, `Ideal/Composition`, `Ideal/Narrow/Composition`, `Ideal/RingClassField`, `Ideal/ClassNumber`, `Split/Composition`, `Split/Classes`, `PrimitiveReduced`, `LagrangeReduction`, `FiniteClasses`), and in `RingClass/Field`, `Orders/RayClass` and `Orders/NarrowPic/RayClass`. `scale` is `IntegralLattice.scale`, in `LinearAlgebra/IntegralLattice/Scaling.lean`. The ids §3C and §3F are bold labels of Layer 3.
- Cross-roadmap citations: the citations of B1–B8 by id from OrthogonalTamagawaAndLatticeMass, ComplexMultiplicationAndExplicitReciprocity, MultiquadraticPartII, AnalyticNumberTheoryPartI, GrossZagierAndArithmeticHeights, FuchsianOrbifoldsPartII and MetaplecticAutomorphicForms on main all resolve to the new headings. The one anchor link into this README (MultiquadraticPartII, to the Layer B heading) is unchanged. No open pull request drops a cited id, and none is defined only by an open revision. #5417 also changes this README, and the description states that whichever of the two merges second rebases.
- Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. No file outside the pull request's own folders changes.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 15 warnings, all "declaration uses `sorry`". The file is unchanged since the merge base, and its 36 elaborated signatures show no lost binder. The eight README names that the citation resolver found nowhere in the pinned libraries (`Archimedean.oCoordinates` and others, `RootfulNiemeierType.eq_of_nonempty_isometry_lattice` and `…isEmpty_isometry_lattice_leechLattice`) are declared in `Suggested.lean`.
- Previous review (of another pull request on this folder, with no finding): its C03 is repaired on main (the overview now reads "planned for a Part II that would build on both"). Its C04 stands in untouched text and is C03 here. Its C01, C02 and C05 concerned that pull request's description and order.
- Downstream use: B8's proper mass `m⁺(gen L) = h⁺/w` has 4 clauses: positive definite rank-2 `L` → Tau Ceti `IntegralLattice`, `IsPosDef`; finitely many proper classes in `gen L` → `IsPosDef.finite_genusClasses`; `|SO(M)| = w` → `card_specialOrthogonalGroup_of_binaryDiscriminant_neg`; `m⁺` → `properMass`. It is consumed by OrthogonalTamagawaAndLatticeMass §1.3–1.4.

Overlap check: read OrthogonalTamagawaAndLatticeMass (main and its open head), ThetaSeries and OrthogonalSpinGroups. The change adds no object. OrthogonalTamagawaAndLatticeMass consumes B1/B2, B3/B4, B7 and B8 by id and owns none of them; ThetaSeries takes only 6D from here; OrthogonalSpinGroups names this roadmap as its consumer. Nothing is shared.

Source independence: changed passages only: 14 added passages compared (8 headings whose titles are main's labels, and 6 *Needs:* lists of ids and Tau Ceti names) with the 4 sources Layer B cites; none carries source prose. Largest share Nikulin 1979, 57 mentions (`omeara1963` 51), whose text is not in the cache. Contents were not compared, since the change adds, removes and reorders no layer.

Research link: Layer B is the Gauss–Dirichlet theory of binary forms through quadratic orders (Cox 1989, Theorems 3.15 and 7.7; `cohen1993` §5.6), whose rank-2 mass B8 OrthogonalTamagawaAndLatticeMass §1.3–1.4 consumes. The headline targets are Nikulin's (1979) existence and embedding theorems and the Conway–Sloane (1988) mass inputs. This rests on the README's References and scope.

## Not verifiable

- Cox, *Primes of the form x² + ny²*, Theorems 2.8, 2.13, 3.9, 3.15 and 7.7 (B2–B5, B7): no manifest entry and no legal copy in the sources cache; the passages citing them are untouched.
- `cohen1993` §5.2 and §5.6 (B2, B5, B7): uncertified; the B5 reduction step was recomputed (table).
- Cassels, *Rational Quadratic Forms*, Chapter 13 (B6): not in the cache; untouched.
- `conway-sloane-mass1988` equation (1) and §6 (B8): waived; B8's values were recomputed (table).

Automatic checks set aside as false positives: the form check that wants target headings numbered with digits only flagged the headings B1–B8, which this change adds, and N0 and N1 of Layer 4, which it does not touch. These are the README's own lettered ids. The rules on the roadmap as a record keep them, and seven roadmaps on main cite them, so they cannot be renumbered to digits only.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of the README's locators is Nikulin 1979 (57 mentions), followed by `omeara1963` (51). Neither text could be read, so the README's wording and arrangement were not compared against them. The change itself adds no prose taken from any source.
- **Scope.** B3's count of ambiguous classes (step 3) for non-maximal orders of positive discriminant is proved in the README with no refereed locator (Cox covers negative discriminants only). This text is on main; the change adds only B3's heading and a *Needs:* paragraph.

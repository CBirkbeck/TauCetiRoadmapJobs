# Review of IntegralLattices (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 68 changed lines since `66d1f26`. The change turns the bold labels B1–B8 of Layer B into headings with the same ids and titles and adds six closing *Needs:* paragraphs; every section id and every Tau Ceti name in them resolves, the section graph they give (B3 → B6 → B4 → B2 → B1) has no cycle, and no stated result changes, so there is no finding. The folder is unchanged since the previous review, so its three small corrections stand: B3 and B8 carry two *Needs:* lists that differ, B4's new list disagrees with the layer's Dependencies table, and (in untouched text) two successor roadmaps are named as owners though they exist nowhere. There are no format notes, and for the human reviewers there is only what was already recorded on this folder.

`README.md` means `TauCetiRoadmap/IntegralLattices/README.md`.

## C01 — B3 and B8 each have two *Needs:* paragraphs, and the closing one, which the description presents as the section's needs, is the shorter

A worker who reads a section's closing *Needs:* paragraph as its list of inputs misses most of what B3 uses. B3 keeps its inline list (line 1249: 3C, 3F and B4; Mathlib `jacobiSym.quadratic_reciprocity` and `Nat.forall_exists_prime_gt_and_eq_mod`; for step 3 `exists_eq_smul_reflected_iff_picClass_sq_eq_one`, `card_specialOrthogonalGroup_of_binaryDiscriminant_neg`, `infinite_specialOrthogonalGroup_of_binaryDiscriminant_pos_of_not_isSquare` and others), and the Dependencies row of B3 lists them too, with the fundamental-discriminant declarations. The new closing paragraph (line 1368) names none of these. In B8 the new "*Needs:* §B1." (line 1633) repeats the "L B1" of the inline list three lines above it, stands between the mass statement and its worked example, and omits B4, which B8's text cites twice (for `|SO(M)| = w` and for `|O(M)| = 2w` on an ambiguous class); the description's "B8 needs B1 only" has the same omission. Adding §B4 creates no cycle, since B4 needs only B1 and B2.

The smallest repair for B3 would be either to add the inline list's Mathlib and Tau Ceti names to the closing paragraph and drop the inline *Needs:*, or to keep the inline list and drop the closing paragraph. For B8, line 1633 could read "*Needs:* §B1, §B4." and move after the worked example, or be deleted in favour of the inline list. B2 and B5 also carry two lists each, but there the closing list covers what the inline one names.

## C02 — B4's new *Needs:* paragraph cites §B1 and §B2, while the layer's Dependencies table still says B4 has no prerequisites here

A reader of the table row for B4 (line 1654: "native (…); no prerequisites here") and of the new line 1431 ("*Needs:* §B1, §B2; …") gets two answers for one milestone. The new line is the accurate one: B4's statement `[O(L) : SO(L)] = 2 ⟺ … ⟺ [𝔞_f]² = 1` (line 1389) uses B2's ideal `𝔞_f` and its classes in `Pic 𝒪_Δ` and `NarrowPic 𝒪_Δ`, and B1's order `𝒪(L)`. The row would read "native (…); L B1, B2 for the statement", as the rows of B2, B3, B5 and B8 already list their L inputs.

## C03 — Untouched text: the README assigns results to `IntegralLatticesPartII` and `IndefiniteThetaAndSiegelWeil`, which exist nowhere

This text is not part of the change. Lines 2113, 2325, 2730, 3447, 3480, 3488, 3556, 3585 and 3891 name `IntegralLatticesPartII`, and lines 3105, 3491, 3571, 3594 and 3615 name `IndefiniteThetaAndSiegelWeil` (Layers 5, 6 and 8, §*Ordering and parallelism*, §*Downstream consumers*, §*Scope and ownership* and the references). Several state ownership or consumption in the present tense (line 3488: "`IntegralLatticesPartII` consumes Layers 1, 3, 4 and 5 here"), but neither roadmap is on `main`, in an open roadmap pull request, in a board package or in the merge order. The overview already says it correctly (lines 45–46: "planned for a Part II that would build on both"). A separate pull request would say the same at each of these places and keep what each planned roadmap would consume.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| B1, new *Needs:* (line 1033) | Dependencies row B1; B1's text | 7 Tau Ceti names, the same 7 as the row; all declared at the pin; B1's text names no B2–B8 and no other layer label | pass | none |
| B2, new *Needs:* (line 1126) | row B2; inline list line 1045 | §B1 and 6 names, as in the row; inline `scale`, `binaryProperClass`, `posDefProperClassEquivPic` are among them; B2 names no B3–B8 | pass | none |
| B3, new *Needs:* (line 1368) | sections B3's text cites; cycle test | text cites 3C, 3F, B2, B4, B6 (lines 1249, 1299), as the line does; B6→3A, B4; B4→B1, B2; B2→B1: acyclic | pass for sections | C01 (library inputs only inline) |
| B4, new *Needs:* (line 1431) | B4's statement against row B4 | statement uses `𝔞_f`, `Pic 𝒪_Δ`, `NarrowPic 𝒪_Δ` of B2 and `𝒪(L)` of B1; the row says "no prerequisites here" | line right, row stale | C02 |
| B4 witness `!![4,1;1,6]` and `!![2,1;1,12]` | norm-6 and norm-12 vectors | `4x²+2xy+6y²=6`: only `±e₂`, pairing 1 with `e₁` fixes the sign, `\|O\|=2`; `2x²+2xy+12y²=12`: `±e₂`, `±(−1,1)`, `\|O\|=4=2w` | pass | none |
| B5, new *Needs:* (line 1495) | row B5; inline list line 1474 | §B2 and 7 names; `properClassEquivNarrowPic` of the inline list is in §B2's list; B3 is cited only for a comparison | pass | none |
| B8, new *Needs:* (line 1633) | B8's text; row B8 | text cites B1 (order), B4 twice, 0D, 7A; line says §B1 only; row says L B1 | incomplete | C01 |
| B8 mass `m = h⁺/(2w)` | `A₂`; genus of `!![4,1;1,6]` | `A₂`: `x²+xy+y²`, `Δ=−3`, `w=6`, `h⁺=1`, `m=1/12`, `\|O\|=12`; other: `Δ=1−24=−23`, `w=2`, `h⁺=3`, `m=1/4+1/2=3/4=3/(2·2)`; `h/(2w)=2/4=1/2` | pass | none |
| The record against the merge base | headings of Layer B; diff | B1–B8 keep ids and titles; 52 insertions and 16 deletions are heading markers, reflowed first lines and the six paragraphs; no layer removed or retitled | pass | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| B1 | Global Number Fields, its order API | Completed/GlobalNumberFields, orders and Picard groups, realised by Tau Ceti `NumberFieldOrder` | yes | untouched sentence |
| B7, B8 | "the successor's 7H" (OrthogonalTamagawaAndLatticeMass) | on main; its README (line 573) maps the label 7H to its §§2.3/3.1 | yes | untouched sentence |
| new *Needs:* of B1–B5, B8 | no other roadmap | — | — | only §-ids of this README and Tau Ceti names |

- Source locators checked against the text: none. The change adds no locator, and no target of the seeded sample falls in the changed text (see Not verifiable).
- Library declarations: the 27 distinct Tau Ceti names of the six new paragraphs were located at the pin (Tau Ceti `f98bd9c`): in `NumberTheory/IntegralLattice/Binary/` (`NormForm`, `Order`, `Orientation`, `NormOne`, `Isometry`, `Ambiguous`), `NumberTheory/BinaryQuadraticForm/` (`Ideal/PicEquivalence`, `Ideal/Narrow/Equivalence`, `Ideal/Composition`, `Ideal/Narrow/Composition`, `Ideal/RingClassField`, `Ideal/ClassNumber`, `Split/Composition`, `Split/Classes`, `PrimitiveReduced`, `LagrangeReduction`, `FiniteClasses`), `NumberTheory/ClassFieldTheory/ClassFields/RingClass/Field`, `NumberTheory/NumberField/Global/Orders/RayClass` and `…/Orders/NarrowPic/RayClass`; `scale` is `IntegralLattice.scale` in `LinearAlgebra/IntegralLattice/Scaling.lean`. §3C and §3F are bold labels of Layer 3.
- Cross-roadmap citations: nine roadmaps on main cite B1–B8 of this roadmap by id (OrthogonalTamagawaAndLatticeMass, ComplexMultiplicationAndExplicitReciprocity, MultiquadraticPartII, AnalyticNumberTheoryPartI, GrossZagierAndArithmeticHeights, FuchsianOrbifoldsPartII, MetaplecticAutomorphicForms, EffectiveClassNumbers, GeometryOfNumbersAndQuadraticArithmetic); the ids are unchanged. The one anchor link into this README (to the Layer B heading) is unchanged. No open pull request drops a cited id. #5417 changes only this folder's `metadata.toml`; the two heads merge without conflict.
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. Nothing outside the pull request's own roadmap folders changes.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 15 warnings, all "declaration uses `sorry`". The file is unchanged since the merge base (no `set_option`), and its 36 elaborated signatures show no lost binder. The eight README names found nowhere in the pinned libraries (`Archimedean.oCoordinates` and five others, and two `RootfulNiemeierType` theorems) are declared in `Suggested.lean`.
- Previous review (at `233ef48`, accepted, no finding): the folder is unchanged since that head; its C01, C02 and C03 are not repaired and are C01, C02 and C03 here (C03 now also lists line 3491).
- Downstream use: B8's proper mass `m⁺(gen L) = h⁺/w`, 4 clauses: positive definite rank-2 `L` → Tau Ceti `IntegralLattice`, `IsPosDef`; finitely many proper classes in `gen L` → `IsPosDef.finite_genusClasses`; `|SO(M)| = w` → `card_specialOrthogonalGroup_of_binaryDiscriminant_neg`; `m⁺` → `properMass`. Consumed by OrthogonalTamagawaAndLatticeMass.

Overlap check: read OrthogonalTamagawaAndLatticeMass, ThetaSeries and OrthogonalSpinGroups. The change adds no object. OrthogonalTamagawaAndLatticeMass owns the statements this roadmap labels 7H, 7I and 4D and consumes Layer B by id; ThetaSeries takes only 6D from here; nothing is shared.

Source independence: changed passages only: 14 added passages compared (8 headings whose titles are main's labels, and 6 *Needs:* lists of ids and Tau Ceti names) with the 3 sources Layer B cites (Cox, `cohen1993`, Cassels); none carries source prose. Largest share Nikulin 1979, 57 mentions (O'Meara 51), whose text is not in the cache. Contents not compared, since the change adds, removes and reorders no layer.

Research link: Layer B is the Gauss–Dirichlet theory of binary forms through quadratic orders (Cox 1989; `cohen1993` §5), whose rank-2 mass in the Conway–Sloane (1988) normalization OrthogonalTamagawaAndLatticeMass consumes; the headline targets are the classification of indefinite unimodular lattices and Nikulin's (1979) discriminant-form theory. Rests on the README's overview and References.

## Not verifiable

- Cox, *Primes of the form x² + ny²* (cited in B2–B5 and B7): no manifest entry and no legal copy in the sources cache; the passages citing it are untouched.
- `cohen1993` §5.2 (B2) and its other locators in B5 and B7: uncertified; untouched.
- Cassels, *Rational Quadratic Forms* (B6): not in the cache; untouched.
- `conway-sloane-mass1988` equation (1) and §6 (B8): waived; B8's values were recomputed (table).

Automatic checks set aside as false positives: the form check that wants target headings numbered with digits only flagged the headings B1–B8, which this change adds, and N0 and N1 of Layer 4, which it does not touch. These are the README's own lettered ids; the rules on the roadmap as a record keep them, and nine roadmaps on main cite B1–B8, so they cannot be renumbered.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of the README's locators is Nikulin 1979 (57 mentions), then O'Meara (`omeara1963`, 51). Neither text could be read, so wording and arrangement were not compared against them. The change adds no prose from any source.

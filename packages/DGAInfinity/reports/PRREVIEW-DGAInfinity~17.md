# Review of DGAInfinity (pull request #6567 at 19fc396)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 43 changed lines since `db723a3`. The change adds one supplier section, §5.6 (the compact objects of a pretriangulated category with small coproducts form a thick subcategory), at the end of Layer 5, an entry in Downstream consumers and an entry in References. The statement, its route and its three Checks were recomputed, the Neeman 1992 locator was read in the source, the two added list lines were checked against the consumer roadmap and the source, and placement, numbering and ownership were checked against Mathlib, Tau Ceti and the other roadmaps: no finding, so the folder is accepted. There are three small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The new Downstream consumers entry conflicts with the entry #5319 appends at the same place, and no order between the two is stated

Whoever merges second meets a conflict in `TauCetiRoadmap/DGAInfinity/README.md` and has no sentence telling them how it resolves. A trial merge of this head with the head of #5319 (`6addf30`) gives exactly one conflict: both append a list item after the McKaySkewGroup entry of Downstream consumers (this head the TensorTriangularGeometryDictionary entry, lines 1885–1887; #5319 a ProfiniteCohomologyPartII entry). Everything else merges: §5.6 against #5319's §8.5, and the two References entries. The description lists #5319 under "Also changed by" and says no order is fixed.

One sentence in the description would do: the conflict with #5319 is the two consumer entries appended at the same line, and the second to merge keeps both, in either order.

## C02 — The From Mathlib list still lacks three declarations that §5.6's *Needs:* line names

The previous review's C01 asked for three list lines; this head adds the References entry and the Downstream consumers entry, and leaves the third. The From Mathlib list (lines 1969–1989) names `CategoryTheory.Pretriangulated` and `CategoryTheory.ObjectProperty.IsTriangulated`, but not `CategoryTheory.Limits.HasCoproducts`, `CategoryTheory.preadditiveCoyoneda` or `CategoryTheory.ObjectProperty.IsStableUnderRetracts` (§5.6, lines 1187–1189), so the list a reader takes as the roadmap's whole use of Mathlib is short by three names. A new bullet at the end of that list naming the three, "(§5.6)", repairs it.

## C03 — Untouched text: §0.2 (README line 294) names `TauCeti.ReducedTensorWords.coalgHomEquivTaylor`, which the pinned Tau Ceti does not declare

A search for that name at the pin finds nothing. The correspondence between coalgebra maps into the tensor coalgebra and their Taylor components is `LinearMap.IsConilpotent.coalgHomEquiv` (`TauCeti/LinearAlgebra/TensorCoalgebra/Cofree.lean`), with `TauCeti.ReducedTensorWords.coalgHom`, `isCoalgHom_coalgHom` and `IsCoalgHom.eq_coalgHom` (`TauCeti/LinearAlgebra/TensorCoalgebra/CoalgHom.lean`) for the reduced tensor words. #5319 already replaces the name on this line; this pull request leaves the line alone.

## N01 — The *Needs:* line of §5.6 omits the two library facts its route uses

The route uses the exactness of `Hom(−, W)` along distinguished triangles (the instance that `CategoryTheory.preadditiveYoneda.obj W` is homological, `Mathlib/CategoryTheory/Triangulated/Yoneda.lean`) and the five lemma for abelian groups (`Mathlib/Algebra/FiveLemma.lean`). Naming them would point an implementer straight at them. Unchanged since the previous review's N01.

## Verified sound

Previous review (at `0e3e05b`, accepted, no findings): C01 partly repaired (References entry at lines 2333–2337 and Downstream consumers entry at lines 1885–1887 added; the From Mathlib names not, now C02); C02 untouched text, not repaired, now C03; N01 not repaired, kept as N01.

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §5.6, thickness | `T = 0`; empty family; one-member family | `T = 0`: all Homs 0, all compact. Empty family: `Hom(X, 0) = 0` = empty sum. One member: identity map | holds | none |
| §5.6, shift step | `X = k`, `n = 1` in `D(k)` | `Hom(k[1], ⨁Y_i) = H⁻¹(⨁Y_i) = ⨁H⁻¹(Y_i) = ⨁Hom(k[1], Y_i)` | holds | none |
| §5.6, five-term sequence | `Hom(−, W)` on `X → Y → Z → X[1]` | contravariant: `Hom(Y[1],W)→Hom(X[1],W)→Hom(Z,W)→Hom(Y,W)→Hom(X,W)`; outer four are `Y[1], X[1], Y, X`, compact by the shift step | order and exactness correct; five lemma applies | none |
| §5.6, extension step | `Cone(0 : k → k)` in `D(k)` | five lemma: compact; directly `k ⊕ k[1]`, total dimension 2 | agree | none |
| §5.6, retract step | `k` a summand of `k ⊕ k[1]` | canonical map for `k` = `p ∘ (canonical for k ⊕ k[1]) ∘ i` on both sides; injective and surjective | bijective | none |
| §5.6, generality | pretriangulated vs Neeman's triangulated | route uses rotation, shift, Hom-exactness, five lemma; no octahedron | pretriangulated suffices | none |
| §5.6, wrong variant "localizing" | `⨁_ℕ k` in `D(k)` | identity of `⨁_ℕ k` not in `⨁_m Hom(⨁_n k, k)` (finite support fails) | not compact; Check 1 excludes closure under infinite sums | none |
| Check 2 (`D(ℤ)`) | `ℤ/p` via `ℤ →p ℤ` | `Hom(ℤ, Y) = H⁰Y` commutes with sums; `Hom(ℤ/p, ⨁_ℕ ℤ/p)` = `p`-torsion = `⨁_ℕ ℤ/p` = `⨁Hom(ℤ/p, ℤ/p)` | true | none |
| Check 3 (sets) | empty family | coproduct `0`; `Hom(X, 0)` one point vs `∅`; in abelian groups `0 = 0` | true; separates the variant | none |
| §5.6 in Lean (probe) | `preadditiveCoyoneda.obj (op X)` preserving `Discrete J` colimits, `J : Type v` | `IsTriangulated` and `IsStableUnderRetracts` statements elaborate with `Pretriangulated`, `HasCoproducts.{v}` only | writable at the pin | none |
| Neeman1992 Def 0.2, p. 548 | text at the locator | Neeman1992 lines 52, 86–89: printed page 548; Def 0.1 compact, Def 0.2 names the compact objects and asserts thickness without proof | supports the statement | none |
| References entry (lines 2333–2337) | journal data on the source's title page | Neeman1992 lines 9, 22: 4e série, tome 25, no 5 (1992), p. 547–566; DOI resolves to this text on Numdam | true | none |
| Downstream consumers entry (lines 1885–1887) | the consumer at this head | its 5.1 cites §§5.5–5.6 (lines 751, 761, 764); its contract says §5.6 used in 5.3 and 6.1 (line 1546); 5.1 states generation "as in DGAInfinity §6.4" (line 754); §6.4 here states right-orthogonal vanishing | true; names only the user and the sections used | none |
| Headline: `A∞` Whitehead (unchanged) | over ℤ: `(ℤ →2 ℤ) → ℤ/2` | quasi-isomorphism; `Hom(ℤ/2, ℤ) = 0`, no homotopy inverse; field hypothesis present in the Lean | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.6 | DGAInfinity §5.5 | yes, line 1150 | yes: compact objects of a triangulated category with coproducts | own section |
| §5.6 | Mathlib `CategoryTheory.Pretriangulated` | `Mathlib/CategoryTheory/Triangulated/Pretriangulated.lean` | yes | |
| §5.6 | Mathlib `CategoryTheory.Limits.HasCoproducts` | `Mathlib/CategoryTheory/Limits/Shapes/Products.lean` | yes | |
| §5.6 | Mathlib `CategoryTheory.preadditiveCoyoneda` | `Mathlib/CategoryTheory/Preadditive/Yoneda/Basic.lean` | yes: to `AddCommGrpCat` | |
| §5.6 | Mathlib `ObjectProperty.IsTriangulated` | `Mathlib/CategoryTheory/Triangulated/Subcategory.lean` | yes | |
| §5.6 | Mathlib `ObjectProperty.IsStableUnderRetracts` | `Mathlib/CategoryTheory/ObjectProperty/Retract.lean` | yes | |
| TensorTriangularGeometryDictionary 5.1 | DGAInfinity §§5.5, 5.6, 6.4 | yes | yes | consumer's side |

Downstream use: TensorTriangularGeometryDictionary 5.1(i), 4 clauses: triangulated `T` with small coproducts → Mathlib `Pretriangulated`, `HasCoproducts` (§5.6 hypothesis); compactness in abelian groups over `Type v` families → §§5.5, 5.6 with `preadditiveCoyoneda`; triangulated subcategory → `ObjectProperty.IsTriangulated` (§5.6); closed under summands → `ObjectProperty.IsStableUnderRetracts` (§5.6).

- Source locators checked against the text: 2 (Neeman1992 Def 0.1 and Def 0.2, printed p. 548), plus the journal data of the References entry. The seeded sample lies wholly in untouched sections the change does not affect; none was re-read.
- Library declarations opened at the pin: 7 Mathlib (the five of the *Needs:* line, the homological instances of `Triangulated/Yoneda.lean`, `Algebra/FiveLemma.lean`); Tau Ceti searched for a compact object of a triangulated category (none) and for C03 (`Cofree.lean`, `CoalgHom.lean`).
- Cross-roadmap citations resolved: 3 on the consumer's side (its lines 751–764, 1405–1407, 1544–1547); §5.6 itself cites no other roadmap.
- Duplication: roadmaps on main and at the open heads searched by object; the only other statements of closure of compact objects are ∞-categorical (κ-compact objects under colimits), a different object. No other pull request or board package adds a §5.6 here.
- Record: 43 insertions, 0 deletions; 12 layers kept with their titles; §§5.1–5.5 untouched; 5.6 is the next free id (the README's older "§5.6" mentions are all GrothendieckEulerForms's). Added text: no gap wording, HTML comment, record line, hidden text, statement or instruction in a list line. Nothing outside the pull request's two folders changes.
- Pull request text: the description's sentences on DGAInfinity (§5.6 added, the consumer entry, the Neeman entry, nothing else) agree with the head.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 145 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` (unchanged) elaborates with three `sorry` warnings only; the §5.6 probe elaborates.

Overlap check: read LocalizationOfDGCategories, HochschildHomologyAndHKR, ZigzagPreprojective, RationalHomotopyModels, GrothendieckEulerForms; the only shared object of the change is compact objects of `D(C)`, owner DGAInfinity §5.5 (LocalizationOfDGCategories cites DGAInfinity's compact-generator theorem); the thickness of §5.6 has no other owner.

Source independence: changed passages only; 9 passages (definition, statement, three route steps, three Checks, the References entry) compared with 1 source (Neeman1992 Defs 0.1–0.2), none shared beyond the standard phrase naming the property; Neeman gives no proof, so the route is the roadmap's own; no layer added, removed or reordered, contents not compared.

Research link: §5.6 is the thickness of compact objects that Neeman (1992) uses for the Thomason–Trobaugh–Yao localization theorem and that TensorTriangularGeometryDictionary builds compactly generated localization on; the roadmap's headlines are Kadeishvili's theorem, Keller's derived Morita theory (1994) and Koszul duality. Rests on the README and Neeman1992.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

# Review of DGAInfinity (pull request #6567 at 0e3e05b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `db723a3`. The change adds one supplier section, §5.6 (the compact objects of a pretriangulated category with small coproducts form a thick subcategory), at the end of Layer 5. Its statement, proof route and three Checks were recomputed, its Neeman 1992 locator was read in the source, and its placement, numbering and ownership were checked against Mathlib, Tau Ceti and the other roadmaps; none of this gives a finding, so the folder is accepted. There are two small corrections, neither blocking: the README's References, Downstream consumers and From Mathlib lists do not yet record what §5.6 brings, and an untouched line of §0.2 names a Tau Ceti declaration that does not exist at the pin. There is also one format note, and nothing is left for a human to decide.

## C01 — §5.6 brings a source, a consumer and three Mathlib declarations that the README's own lists do not record

As things stand, a reader of the References cannot find Neeman 1992, and a reader of Downstream consumers does not learn that TensorTriangularGeometryDictionary 5.1 rests on §5.6. A later revision of §5.6 would therefore not know whom it affects. The References (from line 2230) have no Neeman entry. Downstream consumers (from line 1862) does not name TensorTriangularGeometryDictionary. The From Mathlib bullet (lines 1982–1986) names `CategoryTheory.Pretriangulated` and `CategoryTheory.ObjectProperty.IsTriangulated`, but not three declarations that §5.6's *Needs:* line (lines 1187–1189) names: `CategoryTheory.Limits.HasCoproducts`, `CategoryTheory.preadditiveCoyoneda` and `CategoryTheory.ObjectProperty.IsStableUnderRetracts`.

Three added list lines would fix this:
- a References entry: A. Neeman, "The connection between the K-theory localization theorem of Thomason, Trobaugh and Yao and the smashing subcategories of Bousfield and Ravenel", *Ann. Sci. Éc. Norm. Supér.* 25 (1992), 547–566: Definition 0.2 (§5.6);
- a Downstream consumers entry: TensorTriangularGeometryDictionary 5.1 uses the compact objects of §5.5 and their thickness, §5.6;
- the three names appended to the From Mathlib bullet.

## C02 — Untouched text: §0.2 (README line 294) names `TauCeti.ReducedTensorWords.coalgHomEquivTaylor`, which the pinned Tau Ceti does not declare

An implementer who searches for the correspondence between coalgebra maps and Taylor components finds nothing under that name. No declaration of it exists anywhere in Tau Ceti at the pin. `TauCeti/LinearAlgebra/TensorCoalgebra/CoalgHom.lean` realises the correspondence with three declarations:
- `TauCeti.ReducedTensorWords.coalgHom`: the map with given Taylor components;
- `TauCeti.ReducedTensorWords.isCoalgHom_coalgHom`: that map is a coalgebra map;
- `TauCeti.ReducedTensorWords.IsCoalgHom.eq_coalgHom`: every coalgebra map is the expansion of its own Taylor components.

A separate pull request could name these three in place of the missing one. This pull request leaves the line alone.

## N01 — The *Needs:* line of §5.6 omits the two library facts its route uses

The route uses two library facts that its *Needs:* line does not name:
- the exactness of `Hom(−, W)` along distinguished triangles: Mathlib's instance that `CategoryTheory.preadditiveYoneda.obj W` is homological, in `Mathlib/CategoryTheory/Triangulated/Yoneda.lean`;
- the five lemma for abelian groups: `AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective`, in `Mathlib/Algebra/FiveLemma.lean`.

Naming them would point an implementer straight at them.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §5.6, thickness of compact objects | `T = 0`; empty family; one-member family | `T = 0`: every Hom is 0 and every object compact. Empty family: `Hom(X, 0) = 0` = empty sum, bijective for all `X` | holds | none |
| §5.6 in `D(k)` | compact = finite total cohomology | long exact sequence: `dim H(Z) ≤ dim H(X) + dim H(Y)`; summands lower dimension; `⨁_ℕ k` infinite | holds; excludes the "localizing" variant | none |
| §5.6, shift step | `X = k`, `n = 1` in `D(k)` | `Hom(k[1], ⨁Y_i) = H⁻¹(⨁Y_i) = ⨁H⁻¹(Y_i) = ⨁Hom(k[1], Y_i)` | holds | none |
| §5.6, five-term sequence | `Hom(−, W)` on `X → Y → Z → X[1]` | `Hom(Y[1],W)→Hom(X[1],W)→Hom(Z,W)→Hom(Y,W)→Hom(X,W)` exact; canonical maps natural in first variable | direction and exactness correct | none |
| §5.6, extension step | `k →0→ k → k ⊕ k[1]` in `D(k)` | outer terms `k, k, k[1], k[1]` compact, five lemma gives the cone; directly, total dimension 2 | the two sides agree | none |
| §5.6, retract step | `k` a summand of `k ⊕ k[1]` | canonical map for `k` is a retract of that for `k ⊕ k[1]` through inclusion and projection | bijective | none |
| §5.6, generality | pretriangulated (roadmap) vs triangulated (Neeman) | route uses rotation, shifts, Hom-exactness, five lemma; never the octahedral axiom | pretriangulated suffices | none |
| §5.6, Lean form (probe statement) | `preadditiveCoyoneda.obj (op X)` preserving `Discrete J` colimits, `J : Type v` | `IsTriangulated` and `IsStableUnderRetracts` statements elaborate; binders only `Pretriangulated`, `HasCoproducts.{v}` | writable at the pin, no hidden hypothesis | none |
| Neeman1992 Def 0.2, p. 548 | text at the locator | printed p. 548: Def 0.2 names `T^c`, asserts it épaisse; Def 0.1: compact means `Hom(t, −)` respects coproducts | supports the statement as written | none |
| Check 1 (`D(k)`) | `Cone(0 : k → k)`; `⨁_ℕ k` | cone `= k ⊕ k[1]`, total dimension 2, compact; identity of `⨁_ℕ k` is not in the image of `⨁_m Hom(⨁_n k, k)` | true | none |
| Check 2 (`D(ℤ)`) | `ℤ/p` via `ℤ →p ℤ` | `Hom(ℤ, Y) = H⁰Y` commutes with sums; `Hom_ℤ(ℤ/p, ⨁ℤ/p)` = `p`-torsion = `⨁ℤ/p` = `⨁Hom(ℤ/p, ℤ/p)` | true | none |
| Check 3 (reading in sets) | empty family | `∐∅ = 0`; `Hom(X, 0)` one point vs `∅` in sets, never bijective (also `X = 0`); in abelian groups `0 → 0` | true; separates the wrong variant | none |
| Consumer use (TensorTriangularGeometryDictionary 5.1(i)) | triangulated `T`, families indexed in `Type v` | §5.6's pretriangulated hypothesis covers triangulated; same universe; conclusion is zero, shifts, 2-of-3, retracts | covers the use | none |
| Headline: Kadeishvili's `m₃` witness | `Λ(a,b,c)`, degrees 1, `dc = ab` | `H¹ = ⟨a,b⟩`, `H² = ⟨[ac],[bc]⟩`; `⟨a,a,b⟩ = ±[ac]`, indeterminacy `aH¹ + H¹b = 0` | `m₃ ≠ 0`, sign by convention | none |
| Headline: `A∞` Whitehead | over ℤ: `(ℤ →2 ℤ) → ℤ/2` | a quasi-isomorphism; `Hom(ℤ/2, ℤ) = 0`, so no homotopy inverse; the field hypothesis is needed | consistent with the README | none |
| Headline: derived Morita | `C = k`, `G = k` | `RHom(k,k) = k`; `D(k) ≃ D(k)`; compact = perfect = finite total dimension | holds | none |
| Headline: Koszul duality | `S = k`, `V = k`, `R = 0` | `A = k[x]`, `A! = k[ε]/ε²`; `Ext_{k[x]}(k,k) = k ⊕ kξ`, `ξ² = 0` | `A! ≅ Ext`, both Koszul | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.6 | DGAInfinity §5.5 | yes, README §5.5 | yes: compact objects of a triangulated category with coproducts | this roadmap's own; §5.6 uses only the definition |
| §5.6 | Mathlib `CategoryTheory.Pretriangulated` | `Mathlib/CategoryTheory/Triangulated/Pretriangulated.lean` | yes | |
| §5.6 | Mathlib `CategoryTheory.Limits.HasCoproducts` | `Mathlib/CategoryTheory/Limits/Shapes/Products.lean` | yes | |
| §5.6 | Mathlib `CategoryTheory.preadditiveCoyoneda` | `Mathlib/CategoryTheory/Preadditive/Yoneda/Basic.lean` | yes: `Hom(X, −)` to `AddCommGrpCat` | |
| §5.6 | Mathlib `ObjectProperty.IsTriangulated` | `Mathlib/CategoryTheory/Triangulated/Subcategory.lean` | yes: zero, shift-stable, 2-of-3 | |
| §5.6 | Mathlib `ObjectProperty.IsStableUnderRetracts` | `Mathlib/CategoryTheory/ObjectProperty/Retract.lean` | yes | |
| TensorTriangularGeometryDictionary 5.1(i) | DGAInfinity §5.6 | yes | yes | consumer's citation, its contract line and its list of neighbouring forms agree |

Downstream use: TensorTriangularGeometryDictionary 5.1(i), thickness of the compact objects, 4 clauses: triangulated `T` with small coproducts → Mathlib `CategoryTheory.Pretriangulated`, `CategoryTheory.Limits.HasCoproducts` (§5.6 hypothesis); compactness in abelian groups for `Type v` families → DGAInfinity §5.5, §5.6 with `CategoryTheory.preadditiveCoyoneda`; triangulated subcategory → `CategoryTheory.ObjectProperty.IsTriangulated` (§5.6); closed under summands → `CategoryTheory.ObjectProperty.IsStableUnderRetracts` (§5.6).

- Source locators checked against the text: Neeman1992 Def 0.1, Def 0.2 (printed p. 548) and Def 1.1 (printed p. 551). For wording only: Krause2010 §5.3 and KellerDeriving1994 §4.2.
- Library declarations opened at the pin: 7 Mathlib (the five above, the homological instances of `Mathlib/CategoryTheory/Triangulated/Yoneda.lean`, the five lemma of `Mathlib/Algebra/FiveLemma.lean`). In Tau Ceti: no notion of a compact object of a triangulated category (`TauCeti/CategoryTheory/Triangulated` searched). The dévissage of `MapBijective.lean` is a different statement. `CoalgHom.lean` was opened for C02.
- Duplication: the roadmaps on main and at the open heads, searched by object, state the general thickness nowhere else. No other open pull request adds a §5.6 to DGAInfinity (#3364, #5319, #5417 and #6552 checked at their heads). The one board package adding to DGAInfinity adds §2.5.
- Record: merge base against head gives 35 insertions and 0 deletions. All 12 layers are kept with their titles, and §§5.1–5.5 are untouched. 5.6 is the next free id: the old mentions of "§5.6" (merge-base lines 1672, 1676, 1737, 1894, 2191) are GrothendieckEulerForms's.
- Added text: no gap wording, HTML comment, record line, statement in a list, or change to an old line. Nothing outside the two folders of the pull request changes.
- Automatic checks: all passed. Dependency check output: `depcheck: 36 roadmaps, 145 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` (unchanged by the change) elaborates with three `sorry` warnings and nothing else. A probe statement of §5.6 elaborates against the named Mathlib carriers.

Overlap check: read LocalizationOfDGCategories, HochschildHomologyAndHKR, ZigzagPreprojective, RationalHomotopyModels and GrothendieckEulerForms. The only object of the change that any of them touches is compact objects of `D(C)`, owned by DGAInfinity §5.5; LocalizationOfDGCategories §3.3 cites it. The general thickness of §5.6 has no other owner.

Source independence: changed passages only. Eight passages (the definition, the statement, three route steps, three Checks) were compared with 3 sources: Neeman1992 Defs 0.1, 0.2, 1.1; Krause2010 §5.3; KellerDeriving1994 §4.2. The longest shared run is five words, in the standard phrase that two compact vertices of a triangle force the third, which the statement forces. Neeman gives no proof, so the route is the roadmap's own. No layer was added, removed or reordered, so the contents were not compared.

Research link: §5.6 is the thickness of compact objects that Neeman (1992) uses for the Thomason–Trobaugh–Yao localization theorem, and on which TensorTriangularGeometryDictionary builds compactly generated localization. The roadmap's headlines are Kadeishvili's theorem, Keller's derived Morita theorem (1994) and Beilinson–Ginzburg–Soergel Koszul duality (1996). This rests on the README and Neeman1992.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

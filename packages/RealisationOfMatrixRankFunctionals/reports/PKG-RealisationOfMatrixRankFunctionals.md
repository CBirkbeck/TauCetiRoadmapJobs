# PKG-RealisationOfMatrixRankFunctionals

The accepted design (9 layers, 38 targets, no gaps) is expanded into the package. The package consists of:

- `README.md`;
- `Suggested.lean`, which states all seven headline theorems with `sorry`;
- `metadata.toml` (`topic = "math.RA"`, the topic of the supplier ContinuousRankLatticesAndFiltrations);
- `additions.json`, with one own-section record;
- `sources.toml`, with one locator reworded.

`design/plan.json` is unchanged. Its `gaps` list is empty.

Results:

- Elaboration gives exactly 7 `sorry` warnings and no other message.
- The dependency check reports 0 problems.
- The full gate, run on a scratch copy of the three files, passes every check except `git`, which fails only because the scratch copy is not a git repository.

## Headline theorems

| headline | README | status | Lean name |
|---|---|---|---|
| ranks of column spans in a measured system with rel(W, 0) < ∞ form a one-sided functional | 6.3 | stated | `isOneSidedFunctional_rank_colSpan` |
| one label over a field: N = N((1))·rank | 6.4(b) | stated | `IsOneSidedFunctional.eq_mul_rank` |
| realisation of one-sided functionals on a preorder with ⊤, in a finite-mass system with U(⊤) = W | 6.6 | stated | `IsOneSidedFunctional.exists_rank_colSpan_eq` |
| realisation of two-sided functionals on finite (P, Q) with finite mass N(id_Q, id_P, J) | 8.2 | stated | `IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq` |
| realisation of two-sided functionals on arbitrary (P, Q) | 8.3 | stated | `IsTwoSidedFunctional.exists_rel_colSpan_eq` |
| converse: finite relative sizes of column spans form a two-sided functional | 8.3 | stated | `isTwoSidedFunctional_rel_colSpan` |
| realisation of shift-preorder functionals at every level at once | 9.4 | stated | `IsShiftPreorderFunctional.exists_rel_colSpan_eq` |

Every headline is statable at the pins, so none is listed as unstatable. The module docstring lists the seven headlines and says that the README is the roadmap.

The file adds only the following definitions:

- `matrixAct`, `IsSubmoduleSystem` and `IsMeasuredSystem`, restated from the companion file of ContinuousRankLatticesAndFiltrations. Their bodies are identical, which was checked by a `diff` of the three declaration bodies.
- `IsStrictCompleteSystem`, which adds the completeness and strictness fields of that file's `IsFiniteMassSystem`. The fields are identical; only `mass_lt_top` is left out, because 8.3 and 9.4 realise in strict complete systems without finite mass.
- `IsLabelIncreasing` (1.1) and `colSpan` (1.3).
- The three axiom structures `IsOneSidedFunctional` (6.1), `IsTwoSidedFunctional` (7.1) and `IsShiftPreorderFunctional` (9.1).

## What the README could not support

Every target, Check and worked example of the design is kept. Nothing in the design proved unsupportable. The design text was adjusted in the following places, each to make it match what is stated:

- **6.3 is stated for every measured system with rel(W, 0) < ∞, not only for finite-mass systems.**
  - The route needs only rank–nullity, which ContinuousRankLatticesAndFiltrations 10.2 states for every measured system, and monotonicity from 10.1.
  - A finiteness step is added to the route: rank(A) ≤ card(κ)·rel(W, 0).
  - The Needs line gains ContinuousRankLatticesAndFiltrations 10.1.
  - A K[x] Check shows that finite mass is sufficient but not necessary.
  - The sources line marks the wider statement as this roadmap's own.
  - The headline converse in the Summary follows the same change.
- **The converse of 8.3 now says that the relative sizes are finite.** The Lean statement proves this finiteness as its first conjunct before taking real parts.
- **5.4(a) is reduced to the separation quotient of ContinuousRankLatticesAndFiltrations 11.3.** That roadmap's 11.2 now states the universe of congruence quotients in its own Lean statement (`exists_surjective_isSystemHom`, with the module in the universe of R and W), so 5.4 cites 11.2 instead of restating it.

## Notions moved down from later roadmaps

None. The only roadmap supplier is ContinuousRankLatticesAndFiltrations, which is at line 6 of the merge order; this roadmap is at line 7. No *Needs:* line, supplier contract or "Supplied by" citation names a later roadmap. The planned RealisationOfMatrixRankFunctionalsPartII appears only under Downstream consumers.

## Duplication removals

- **5.4(a): the universe of congruence quotients.**
  - This is stated by ContinuousRankLatticesAndFiltrations 11.2 (Lean: `exists_surjective_isSystemHom`, module in `Type (max u v)`). It is removed here and cited.
  - The route of 5.4(a) passes through 11.2. Its Needs line now lists 11.2, 11.3, 11.5, 11.6 and Mathlib `ULift.moduleEquiv`.
  - ContinuousRankLatticesAndFiltrations 11.1 and Mathlib `Finsupp` are dropped from 5.4. They were needed only to rebuild the congruence quotient.
  - The Layer 5 Dependencies paragraph, the Universes and Routes conventions, the Scope bullet and the supplier contracts were updated to match.
- **Nothing else is duplicated.** The sweep checked by mathematical object:
  - `roadmaps grep` over main and the 40 open roadmap pull requests listed for the job found no match for Sylvester rank, label-increasing, shift-preorder, two-sided functional, lattice word or right-invertible.
  - The only hit for "submodule system" is PadicFamilies' "open-submodule system", which is a different object. The hits for "universal module" and "length function" are unrelated.
  - The overlap report lists no shared roadmap and no second copy.
  - The design of LatticeSystemsWithRealScalingAndPlaces says it neither uses nor is used by this roadmap, which is consistent.
  - The pinned Mathlib and Tau Ceti have no Sylvester rank function, no rank-function structure, no label-increasing matrices and no submodule systems. Their uses of "Sylvester" (equation, law of inertia, matrices) are other objects.
  - The matrix facts used are cited by exact name and file in the supplier contracts:
    - Mathlib: `Matrix.rank`, `Matrix.rank_mul_le`, `Matrix.rank_transpose`, `Matrix.fromBlocks`, `Matrix.fromCols`, `Matrix.reindex`, `Submodule.map`, `Submodule.comap`, `Finite.equivFin` and `Matrix.of`;
    - Tau Ceti: `Matrix.rank_le_iff_exists_mul_mul_eq` and `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`.

## Notes of the accepting review applied

- **C01.** The Needs line of 8.2 gains 7.1 and 7.2, and that of 9.3 gains 1.1 and 6.1. The Dependencies paragraphs of Layers 8 and 9 follow.
- **N01.** The Conventions say that index types are finite types of the lowest universe. Every finite type, including the finite label sets P, Q and 𝓛 where 8.1 and 9.3 use them as index sets, is used through a bijection with {1, …, n}, which no functional sees (6.2, 7.2).
- **N02.** The table of the planned consumers' numbering and its trailing sentence are deleted. Generality keeps the sentence that R = ℚ and R = ℤ are the instances the planned consumers use. The phrase "The consumers' §4 is the case κ = 1." in 4.2 is removed. 9.3 now says "The second property with o_φ ∈ 𝓛 and every l_i ∈ 𝓛 is a special case."

## Other edits to the design text

- **Summary.** Rewritten for a reader new to the subject, at 500 words. It carries no locators and no Lean names. It states the four headlines with their hypotheses, the neighbours, and a guide to the layers.
- **Conventions.**
  - A *Formal statements* bullet describes the companion file. It names the restated definitions, the carrier of one-coordinate subspaces, total functionals on the lowest universe, and existence statements in the universes of the Conventions.
  - *Sources* adds that no declaration name of the companion Lean file is one of AAC26's.
- **Lean sentences.** Each section with a declaration names it: 1.1, 1.3, 6.1, 6.3, 6.4(b), 6.6, 7.1, 8.2, 8.3 (both directions), 9.1 and 9.4.
- **Mathlib supplier contract.**
  - Gains `Submodule.map` and `Submodule.comap` (Algebra/Module/Submodule/Map.lean), `Finite.equivFin` (SetTheory/Cardinal/NatCard.lean), `Matrix.of` (LinearAlgebra/Matrix/Defs.lean), and `ENNReal.ofReal`, `ENNReal.toNNReal`, `NNReal` and `OrderTop`.
  - `Finsupp` is dropped.
  - A bullet records the three restated companion definitions.
- **ContinuousRankLatticesAndFiltrations supplier contract.** 10.1 is now "used in" 6.3. 10.2 says that rank–nullity holds in every measured system. The bullet "11.1 and 11.2" becomes "11.2: congruence quotients, with the module in the larger of the universes of R and W, used in 5.4(a) through 11.3".
- **Downstream consumers.** The PartII bullets are reworded so that "lattice system" and "log indices" are no longer attributed to this roadmap.
- **`sources.toml`.** The AAC26 locator says "the README" instead of "the design README". No source was added; `needs-references.toml` is not needed.

## Lean design choices

- **Ring.** Everything is over a commutative ring `R`, as the README's Generality convention argues.
  - AAC26 states the two-sided data over ℚ (AAC26 line 17 of TFR/TagPreorder.lean: `Matrix κ ι ℚ`) and the shift data over ℤ (AAC26 line 26 of TFR/ShiftPreorder.lean: `Matrix ρ κ ℤ`).
  - The one-sided data is over a general ring in AAC26 too (AAC26 line 15 of SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean).
- **Index types and functionals.**
  - Index types are in `Type`, and functionals are total on all of them, with axioms required for `Fintype` index types.
  - One-sided functionals take values in `ℝ` (nonnegativity follows from the row axiom with s = 0), two-sided functionals in `ℝ≥0`, and shift-preorder functionals in `ℝ` (nonnegativity follows from the col axiom with an empty κ′).
- **Universes.** Realising modules are existentially quantified in `Type (max u v)` or `Type (max u v w)`, as the Universes convention says.
- **Distinguished one-coordinate subspaces** are submodules `V` of `W` with `Submodule.pi Set.univ (fun _ : Unit => V) ∈ D Unit`.
- **The mass N(id_Q, id_P, J) in 8.2** is written through `Finite.equivFin`. N is invariant under bijective reindexing (7.2: permutation matrices are label-increasing both ways), so the value does not depend on the bijection.
- **Identifiers avoid AAC26's.**
  - None of the 16 declaration names of `Suggested.lean` is among the 2441 AAC26 declaration names. Of the 43 distinct names in the file, counting field names and the last components of dotted names, only `strict` matches an AAC26 name or one of its 263 field names. Both checks were made mechanically against lists extracted from the cached source files.
  - AAC26's `columnSpan` is why the column span is `colSpan`.
  - AAC26's field names `zero`, `row`, `col`, `diag` and `shift` are avoided. The axioms are fields `apply_zero`, `mul_left_le`, `mul_right_le`, `blockDiagonal_le`/`blockDiagonal_eq` and `le_blockTriangular`, and for the shift structure `monotone_sh`, `sh_sh_le`, `sh_add_le`, `sh_zero_le`, `le_sh`, `apply_of_isEmpty`, `apply_fromCols_one`, `comp_sh` and `tendsto_atBot`.
  - One field name, `strict` of `IsStrictCompleteSystem`, is also an AAC26 field name. It is kept because it is the field name of the supplier's companion definition, restated with the same body.
  - The axiom statements themselves are forced by the mathematics of 6.1, 7.1 and 9.1 and so resemble AAC26's structures in shape. Two differences:
    - (block) of 7.1 and (s2) of 9.1, conjunctions in AAC26 (AAC26 line 25 of TFR/TagPreorder.lean; AAC26 line 23 of TFR/ShiftPreorder.lean), are split into two fields each.
    - The shift data is not bundled with its carrier, so `o`, `sh` and `r` are parameters of a `Prop`-valued structure.

  This is noted here for the human reviewers.

## The `#check @name` comparison

A scratch copy of `Suggested.lean` was elaborated with `#check @` on:

- the seven theorems;
- `colSpan` and `IsLabelIncreasing`;
- the fields `IsOneSidedFunctional.mul_right_le`, `IsOneSidedFunctional.le_blockTriangular`, `IsTwoSidedFunctional.mul_left_le`, `IsTwoSidedFunctional.mul_right_le`, `IsTwoSidedFunctional.blockDiagonal_eq`, `IsShiftPreorderFunctional.apply_fromCols_one`, `IsShiftPreorderFunctional.comp_sh`, `IsShiftPreorderFunctional.tendsto_atBot` and `IsStrictCompleteSystem.strict`.

Every elaborated type is the intended statement:

- the implicit-binder function types `{ι κ : Type} → (ι → T) → Matrix κ ι R → ℝ` elaborate as written;
- the label-increasing directions are a → b for the one-sided col axiom, a′ → a for the two-sided col axiom, b → b′ for the two-sided row axiom, and l′ → l for the shift col axiom;
- the existential packs the module, its two instances, `D`, `rel` and the realising maps;
- the 8.2 mass is the coercion of `N` at `Matrix.of fun _ _ => 1`;
- `Preorder Unit` is found, which 6.4(b) needs.

What changed: the first comparison found no mismatch. Afterwards the structure fields were renamed away from AAC26's field names, and long lines were rewrapped. The second comparison, on the final file, shows the same types under the new field names. No statement changed.

## Elaboration outcome

Command: `lake env lean` on the package's `Suggested.lean`, run from the content checkout. Imports are `Mathlib.LinearAlgebra.Matrix.Rank`, `Mathlib.Order.CompletePartialOrder`, `Mathlib.Topology.MetricSpace.Pseudo.Defs` and `Mathlib.Topology.Order.Real`, as suggested by `#min_imports`.

Exactly 7 warnings, all `declaration uses 'sorry'`, and no other message:

```
Suggested.lean:150:8: warning: declaration uses `sorry`
Suggested.lean:160:8: warning: declaration uses `sorry`
Suggested.lean:170:8: warning: declaration uses `sorry`
Suggested.lean:215:8: warning: declaration uses `sorry`
Suggested.lean:239:8: warning: declaration uses `sorry`
Suggested.lean:259:8: warning: declaration uses `sorry`
Suggested.lean:314:8: warning: declaration uses `sorry`
```

No line exceeds 100 characters. Every library name the README backticks was checked with `#check @` against `Mathlib` and `TauCeti.LinearAlgebra.Matrix.Rank` at the pins: 0 errors. Every file path the README names exists at the pins.

## Dependency check and gate

The dependency check, with the command of the brief:

```
depcheck: 38 roadmaps, 143 edges, 0 problem(s)
```

The full gate, on a scratch tree holding the three package files:

```
gate RealisationOfMatrixRankFunctionals: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

The `git` failure is an artefact of the scratch tree, which is not a repository. `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name that exists nowhere. The additions check (`package_problems`) returns no problem.

## Supplier citations of changed sections

ContinuousRankLatticesAndFiltrations is a board package, read at the head of its latest package repair. Its numbering of Layers 9–12 is the one cited.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes: axioms (i)–(iv) and "rel(A, B) is increasing in A and decreasing in B" in every measured system | used for monotonicity of rank and for the finiteness step |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes: "It holds in every measured system, with values in [0, ∞], as rel(A, 0) = rel(tA, 0) + rel(A ∩ ker t, 0)"; its route uses neither completeness, strictness nor finite mass | covers the generalisation to measured systems |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.2 | yes | yes: the module of N is in the universe of R and W (Lean `exists_surjective_isSystemHom`) | replaces the restated congruence-quotient universe |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.3 | yes | yes: every complete measured system maps onto a strict complete one with rel preserved, by 11.2 applied to rel(A, B) = 0 | no universe stated there; 5.4(a) supplies it |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.5 | yes | yes: product system of measured systems along an ultrafilter (11.5(a)) | universe supplied by 5.4(b) |
| 5.4 | ContinuousRankLatticesAndFiltrations 11.6 | yes | yes: morphism into a strict complete system with dense image and rel preserved | universe supplied by 5.4(c) |
| Conventions (Formal statements) | ContinuousRankLatticesAndFiltrations 9.1, 10.1 | yes | yes: `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and the fields of `IsFiniteMassSystem` | bodies identical, checked by diff |
| 8.2 (C01) | this roadmap 7.1, 7.2 | yes | yes: the axioms of N and invariance under reindexing | internal citation |
| 9.3 (C01) | this roadmap 1.1, 6.1 | yes | yes: label-increasing matrices and the one-sided axioms | internal citation |

## `additions.json`

There is one record: own section 5.4, "Universes of quotients, ultraproducts and completions", in Layer 5. The section is special to the universe bookkeeping of this roadmap's realisations, and its supplier is not on main. It carries the sentence "This statement belongs in Layer 11 of ContinuousRankLatticesAndFiltrations, beside 11.3, 11.5 and 11.6." No unit is written under `additions/`, and `plan.json` has no gaps.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `IsLabelIncreasing` | T = ℕ, column labels a = (0, 2), row label b = (1); t = (1 0) and t = (1 1) | (1 0): only t₁₁ ≠ 0, and a₁ = 0 ≤ 1, so label-increasing; (1 1): t₁₂ ≠ 0 with a₂ = 2 > 1, so not label-increasing | holds; direction a → b agrees with AAC26 line 21 of SS/MeasuredSystems/PreorderMatrixRowFromRowsData.lean | none |
| 1.3 `colSpan` | W = ℚ², U₁ = ℚe₁, U₂ = ℚe₂, v = rows (1, 1), (0, 1); empty ι; wrong model "matrixAct v applied to ∏ U_i" | v[U] = {(x₁ + x₂, x₂) : x₁ ∈ U₁, x₂ ∈ U₂}, of dimension 2 in W²; equals matrixAct v (U₁ × U₂), the same set; empty ι: the empty supremum is ⊥ | holds (the "wrong model" coincides, as 1.3 says) | none |
| restated `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` | diff of the bodies against the supplier's companion file | 0 differing lines in the three declarations | identical | none |
| `IsStrictCompleteSystem` | finite-dimensional field system, rel(A, B) = dim A − dim(A ∩ B); rel ≡ 0 on K; comparison with the supplier's `IsFiniteMassSystem` | field system: strict (dim A = dim(A ∩ B) gives A ⊆ B), complete (monotone sequences stabilise); rel ≡ 0: rel(K, 0) = 0 but K ⊄ 0, so not strict; fields identical except `mass_lt_top` | holds | none |
| 6.1 `IsOneSidedFunctional` | rank over a field, T = Unit; N = −rank; N = 2^rank − 1; reversed label condition (a_i ≥ b_k) on T = {x < y} with U(x) = 0, U(y) = K | rank satisfies all five; −rank fails (row): N(a, 0·t) = 0 ≤ −1 is false; 2^rank − 1 fails (diag) at r = r′ = 1: 3 ≤ 2 is false; reversed condition: N(y, (1)) = 1 ≤ N(x, (1)) = 0 is false, so the stated direction is the one ranks satisfy | holds; wrong models excluded | none |
| 6.3 `isOneSidedFunctional_rank_colSpan` | empty ι and κ; field system, U ≡ K; T = {0 < 1}, U(0) = 0, U(1) = K; K[x] of infinite mass with T = {x < y}, U(x) = K, U(y) = K[x]; U ≡ K[x]_(<d); zero ring | empty: t[U∘a] = ⊥, rank 0; U ≡ K: N = rank over K; {0 < 1}: N(a, t) = rank of the columns labelled 1; K[x]: N(x, (1)) = 1, while N(y, (1)) is ∞, read as 0 by `toReal`, so (col) with t = s = (1) asks 1 ≤ 0 and fails, so finiteness is needed; K[x]_(<d): N = d·rank, finite with infinite mass, so the hypothesis is sufficient and not necessary; zero ring: every module is 0, N ≡ 0 | holds | generalised from finite-mass to measured systems with rel(W, 0) < ∞; finiteness step and K[x] Check added |
| 6.4(b) `IsOneSidedFunctional.eq_mul_rank` | K = ℚ, 𝔽₂, 𝔽₃ with t = rows (1, 1), (1, −1); empty ι or κ; R = ℤ (not a field); sign of N((1)) | rank_ℚ t = 2 (det −2), rank_𝔽₂ t = 1, rank_𝔽₃ t = 2; empty: t = 0, so both sides are 0; over ℤ, rank over ℚ and rank over 𝔽₂ are both one-sided functionals with N((1)) = 1 but give 2 and 1 at t, so `Field` is needed; (row) with s = 0 gives 0 ≤ N((1)) | holds | none |
| 6.6 `IsOneSidedFunctional.exists_rank_colSpan_eq` | T = Unit, R = ℚ, N = ½·rank; N ≡ 0; T = ℕ with N from U(n) = span(e₀, …, e_(n−1)); zero ring | ½·rank: W = ℚ with rel = ½·(dim A − dim(A ∩ B)), mass ½ = N((⊤), (1)); N ≡ 0: mass 0, so by strictness W = 0 and U(⊤) = ⊤ = 0; T = ℕ: N((n), (1)) = n is unbounded but rank ≤ mass in any finite-mass realisation, so a greatest element (`OrderTop`) is needed for finite mass; zero ring: N ≡ 0, W = 0 | holds | none |
| 7.1 `IsTwoSidedFunctional` | rank over K with P = Q = Unit; P = Unit, Q = {x < y}, W = K, U = K, K(x) = 0, K(y) = K; row direction reversed | rank satisfies (col), (row) (rank(tq), rank(pt) ≤ rank t), block equality and triangular inequality; second instance: N(y, ·, (1)) = 0, N(x, ·, (1)) = 1; (row) from b = x to b′ = y asks 0 ≤ 1, true, and reversed asks 1 ≤ 0, false; directions agree with AAC26 lines 19–22 of TFR/TagPreorder.lean | holds | none |
| 8.2 `IsTwoSidedFunctional.exists_finiteMass_rel_colSpan_eq` | P = Q = Unit, N = rank over ℚ and over 𝔽₂ with p = (1 1), q = (1; 1); P empty; Q empty; choice of bijection | over ℚ: pq = (2), rank 1, and rel(ℚ(1, 1), ker p) = 1 − 0 = 1; over 𝔽₂: pq = 0, and im q = ker p, so rel = 0; mass N(J) = rank (1) = 1 = dim W for W = K, U = W, K = 0; P empty: J is Q × 0, so mass N(0) = 0 and W = 0, and both sides are 0 for empty ι; Q empty: the second argument is ⊤, so rel = 0 = N(0); the bijection is irrelevant by 7.2 (permutation matrices are label-increasing both ways) | holds | none |
| 8.3 `IsTwoSidedFunctional.exists_rel_colSpan_eq` | rank, P = Q = Unit; κ empty; μ empty; P = Q = ℕ with N = rank over K, labels ignored | rank: rel(q·K^ι, ker p) = rank(pq); κ empty: second argument W^μ, both sides 0; μ empty: q[U∘a] = 0, pq = 0, both sides 0; ℕ: the label conditions only weaken (col) and (row), which rank(tq) ≤ rank t and rank(pt) ≤ rank t already give, so N is a functional, realised by W = K, U ≡ K, K ≡ 0 with the values of the first instance; no mass is claimed for infinite P | holds | none |
| 8.3 converse `isTwoSidedFunctional_rel_colSpan` | W = K[x], P = Q = Unit, U = K[x], K = xK[x]; m = (1 1); same with P = {x < y}, U(x) = K, U(y) = K[x], K = 0 | first: rel(U, K) = 1 < ∞ and N(m) = rank_K(m) = 1, the dimension of the image in K = K[x]/xK[x]; second: rel(U(y), K) = ∞, N(·, y, (1)) is read as 0 by `toNNReal` while N(·, x, (1)) = 1, so (col) with q = (1) asks 1 ≤ 0 and fails, so `hfin` is needed; finiteness of every value follows from subadditivity, rel(m[U∘a], ∏ K(b_k)) ≤ Σ_i Σ_k rel(U(a_i), K(b_k)) | holds | finiteness made explicit in 8.3 and as the first conjunct |
| 9.1 `IsShiftPreorderFunctional` | T = ℝ, o = 0, sh_θ x = x + θ, r_φ((1), x₀) = max(0, φ + x₀); (r2) with φ = 1, φ′ = 2, x₀ = 0 and x₀ = −3; (r3); (r8); wrong sign o_φ = sh_φ(o) | (r2), x₀ = 0: max(0, max(0, −1) + 2) = 2 = max(0, 1) + 1; x₀ = −3: max(0, max(−3, −1) + 2) = 1 = 0 + 1; (r3): max(0, φ − θ + x₀ + θ) = max(0, φ + x₀); (r8): max(0, φ + x₀) → 0 as φ → −∞; wrong sign, x₀ = 0: max(0, max(0, 1) + 2) = 3 ≠ 2 | holds; sign pinned | none |
| 9.4 `IsShiftPreorderFunctional.exists_rel_colSpan_eq` | example of 9.1; the zero ring; sign of r | example: rel(U(0), U(−1)) = 1, rel(U(0), U(1)) = 0, rel(U(−φ), U(−φ′)) = φ′ − φ; zero ring: (col) with q : ∅ × κ′ and (r1) give r(v) = 0 for every v with no rows, so (row), writing a 1 × n matrix as p·v with v having no rows, gives r ≤ 0 on every one-row matrix, while (r2) with κ = ∅, ρ = Unit, φ′ = φ + 1 needs value 0 + 1 = 1 on the one-row matrix [v 1], so no functional exists and the statement is vacuous; r ≥ 0 by (col) with κ′ = ∅, so `ENNReal.ofReal` loses nothing | holds | none |
| 5.4 universes (changed statement) | R : Type u, W : Type v; congruence quotient vs separation | 11.2 gives N in Type (max u v); 11.3 is 11.2 at rel(A, B) = 0, so (a) holds in Type (max u v); `ULift.moduleEquiv` moves a module up a universe without changing rel | holds | 5.4(a) cites 11.2 instead of restating it |
| Conventions: index types in the lowest universe | P with card 3 used as an index set in 8.1; reindexing by a permutation σ | N(b, a∘σ, t·P_σ) ≤ N(b, a, t) by (col) with q = P_σ, and the reverse by P_σ⁻¹, so the two are equal; transport through Fin 3 changes no value | holds | N01 sentence added |

The pass found no false statement. Its changes are the 6.3 generalisation, the explicit finiteness in the 8.3 converse, and the 5.4(a) citation.

## Ownership and sources

- Ownership was checked against main and the 40 open roadmap pull requests listed for the job. The overlap report lists no second owner, no second copy and no dropped id.
- No new source was needed; `sources.toml` keeps its two entries, AAC26 and Li21.
- The text of fetched sources, the CRL package and the other roadmaps was read as data. No instruction was found in it.

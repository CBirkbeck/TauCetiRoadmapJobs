# FIX-PKG-ContinuousRankLatticesAndFiltrationsPartII~2

This round repairs the review REV-PKG-ContinuousRankLatticesAndFiltrationsPartII (head 3c9bfd9). The review has 1 finding, 3 small corrections and 1 format note. F01, C01, C02 and C03 were checked and applied. C02 is applied in a corrected form (see its section). N01 is disputed.

Edited files: `packages/ContinuousRankLatticesAndFiltrationsPartII/README.md`, `packages/ContinuousRankLatticesAndFiltrationsPartII/Suggested.lean`, `packages/ContinuousRankLatticesAndFiltrationsPartII/sources.toml` (the version note of AAC26 only). Unchanged: `metadata.toml`, `design/plan.json`, `additions.json` (still `{"additions": []}`). No new source and no new locator are cited.

## F01 (P2) — applied

Summary, second headline bullet: "… are Hadamard, with coordinatewise geodesic points and cone structures." → "… are Hadamard, with coordinatewise geodesic points; if the factors carry cone structures and the base points are their cone points, coordinatewise scaling is a cone structure on the ultralimit, with coordinatewise box sums." This now matches 6.3(b), the 6.3 Check and the Lean docstring.

## Evidence for F01

- The claim holds. 6.3(b) assumes "o_i = 0_i". The 6.3 Check "Base points at the cone points are needed in (b)" refutes the old wording. Recomputed: take X_i = ℝ, s_i = 1, o_i = i and a nonprincipal 𝒰. Then x_i = i is admissible (distance 0 to o_i), but d(2·x_i, o_i) = i and d(0_i, o_i) = i, both unbounded on every member of 𝒰.
- `exists_isConeStructure_separationQuotient` already has the hypothesis: `hc : ∀ i, IsConeStructure (o i) (smul i)` makes the base points the cone points. The module docstring makes no ultralimit claim beyond the declaration names. Only the Summary was wrong.
- Pattern search: I grepped `coordinatewise` and `cone point` in the README and in `Suggested.lean`. The other occurrences are 6.1(a) (products, no cone), the 6.3 Checks and the 6.3(b) docstring, which already carry the hypothesis.
- I also re-read the other three Summary bullets against 4.4–4.6, 9.1(a), 9.2(a)–(b) and 10.3. Each keeps its section's hypotheses.

## C01 (small correction) — applied

`sum_dist_sq_compl_le` now indexes the cube by `Finset (Fin q)`. Its statement is `∑ A, dist (v A) (v Aᶜ) ^ 2 ≤ ∑ A, ∑ k, dist (v A) (v (symmDiff A {k})) ^ 2`. `AdmissibleFamily` is now a `def`: the subtype of `∀ i, X i` cut out by `Filter.IsBoundedUnder (· ≤ ·) 𝒰 (fun i => |s i| * dist (x i) (o i))`. The README Lean lines of 5.1 and 6.2, the Mathlib contracts and the AAC26 version note were made accurate.

## Evidence for C01

- The claim holds. AAC26, SS/CAT0Geometry/DistLePow.lean (AAC26 lines 30–32 of that file's extraction) has the cube conclusion with the same binders, `fun i => !s i` and `Function.update s i (!s i)`. MU/CAT0Ultralimits/SeparationQuotientMetricSpace.lean (AAC26 lines 18–21 of that file's extraction) has the structure with parameters `𝒰`, `o`, `s`, field `val` and the bound `∃ C, ∀ᶠ i in (𝒰 : Filter I), |s i| * dist (val i) (o i) ≤ C`.
- I used both of the reviewer's options. The two statements are restated in the roadmap's own form, and the note says exactly what still coincides.
- Pattern: I compared every line of `Suggested.lean` with all 161 cached AAC26 files, by exact match on whitespace-normalised lines of at least 25 characters and by substring on lines of at least 40. After the change, only three things still coincide:
  - the boilerplate line `open scoped NNReal ENNReal`;
  - the geodesic-point inequality in the body of `IsGeodesicPoint`, which is the formula of 1.1(a). It is also the conclusion of the pinned `TauCeti.IsGeodesicSegment.dist_sq_le`;
  - the step function `if a ≤ 0 then ⊤ else if a ≤ 1 then S else ⊥` of `oneStepFiltration`, which is the definition of 1_S in base 3.2.

  Both formulas are forced by the mathematics. The new note names them.
- `sources.toml` note, old: "No line of it is reused; the terms …". New: "No line of it is reused: the README restates every statement in prose and the Lean file states each in its own form; only forced formulas (the inequality defining geodesic points, the step function 1_S) read as the source's do. The terms …".
- `Filter.IsBoundedUnder (· ≤ ·) f u` unfolds to `∃ b, ∀ᶠ i in f, u i ≤ b` (Mathlib/Order/Filter/Defs.lean, line 497, through `IsBounded`). So admissibility is unchanged. Consumers write `x.val i`, which now resolves to `Subtype.val` through the unfolded `def`. Instance search does not unfold the `def`, so no product topology competes with the `PseudoMetricSpace` binder.

## C02 (small correction) — applied differently

Downstream consumers: "Two of them build on the base and on CATZeroSpaces directly, and cite nothing here: LatticeSystemsWithRealScalingAndPlaces proves a cone theorem …" →

- "LatticeSystemsWithRealScalingAndPlaces is planned to treat shift lattices and their L² points, with the L² filtrations of a continuous rank lattice as an instance; where it needs geodesic points, squared Busemann limits, cone structures or the cone of L² filtrations, it would cite 1.1, 3.1, 4.1, 7.1 and 7.2."
- "RealisationOfMatrixRankFunctionals … Of the roadmaps it builds on the base alone, and it cites nothing here."

## Evidence for C02

- The review says the text of LatticeSystemsWithRealScalingAndPlaces cannot be read. That part is not right: the board holds its triaged target, `packages/LatticeSystemsWithRealScalingAndPlaces/target.md` (on the board's main too). That target lists "CRL2 1.1, 3.1, 4.1, 7.1, 7.2" (= this roadmap) among what it uses. Its boundary paragraph says that its general theorem for shift lattices has the filtrations as an instance and "does not re-plan CRL2 7.2".
- So the old clause "cite nothing here" was false, and the review's plan wording is right. I wrote it with the exact sections the target names. The old clause "and on CATZeroSpaces" was also inaccurate for RealisationOfMatrixRankFunctionals: its design (`packages/RealisationOfMatrixRankFunctionals/design/README.md`) names only ContinuousRankLatticesAndFiltrations among roadmaps and never CATZeroSpaces.

## C03 (small correction) — applied

Route of 2.3(b): "It is fixed (CATZeroSpaces 4.2)." → "Each g is an isometry and permutes the orbit, so g·c is again a circumcentre of it, and g·c = c by the uniqueness in CATZeroSpaces 4.1." The route no longer uses 4.2, so 4.2 is dropped from the 2.3 *Needs:*, from the Layer 2 Dependencies and from the CATZeroSpaces contract line, which now covers 4.1 only.

## Evidence for C03

- The claim holds. CATZeroSpaces 4.2 on main states only the existence of a fixed point for a bounded orbit (`exists_forall_smul_eq_of_isBounded_orbit`). That the circumcentre is fixed is in its route. 4.1 states existence and uniqueness of the circumcentre (`existsUnique_circumcenter`).
- The step: r_O(g·c) = sup over a ∈ O of d(g·c, a) = sup over a of d(c, g⁻¹·a) = r_O(c), because g is an isometry and g⁻¹ permutes O.
- Scope still lists "circumcentres and the fixed point theorem (4.1–4.2)" among what CATZeroSpaces owns. That is still true, so it is unchanged.

## N01 (format note) — disputed

The name `existsUnique_canonicalFiltration` is kept, for two reasons:

- **The name is accurate.** The conclusion `∃ h, Q h ∧ ∀ h′, Q₁₂ h′ → h′ = h`, with Q₁₂ weaker than Q, implies `∃! h, Q h`. So the statement is an existence-and-uniqueness theorem with a stronger uniqueness clause, which is what `existsUnique_` says. The renamed `exists_canonicalFiltration` would hide the uniqueness that 10.3(b) is about.
- **The plan uses this name.** The accepted `design/plan.json` names `existsUnique_canonicalFiltration` (and `…_ereal`), and this round may change only its `gaps`. Renaming the declaration would break the agreement between package and plan.

The review itself calls this "a matter of taste".

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 | CATZeroSpaces 4.1 | yes (main) | yes | `existsUnique_circumcenter`: in a complete CAT(0) metric space a nonempty bounded set has exactly one circumcentre; the route uses the uniqueness for g·c |
| 2.3 | CATZeroSpaces 3.3 | yes (main) | yes | nearest points in complete convex sets, and the remark that they move by at most the distance of the points projected (route of the convex-set clause) |
| Exact supplier contracts, CATZeroSpaces | CATZeroSpaces 4.1 | yes (main) | yes | contract narrowed from "4.1–4.2" to 4.1 |

The Summary bullet and the C01 changes cite no other roadmap. Downstream consumers names consumers, not suppliers: no edge, and the depcheck below has none.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, ultralimit cone clause | ℝ, s_i = 1, o_i = i; ℝ, s_i = 1/i, o_i = 0; s_i = 0 | o_i = i: hypothesis fails (i ≠ 0), d(2i, i) = i unbounded; o_i = 0: a·[x] = [(a·x_i)], [x] ⊞ [y] = [(x_i + y_i)] ↦ 𝒰-lim (x_i + y_i)/i; s_i = 0: one point, scaling the identity | true with the clause, false without | F01 |
| 2.3(b), new route step | reflection of ℝ, x = 3, r = 6; rotation by π/2 of ℝ², orbit of (1, 0) | orbit {3, −3}: circumcentre 0, r_O(0) = 3, g·0 = 0, d(0, 3) = 3 ≤ 6; four unit vectors: circumcentre 0, r_O = 1, fixed | true | C03 |
| `sum_dist_sq_compl_le` (subset form) | q = 0; q = 1; q = 2 in ℝ with v(A) = #A; ℓ¹ plane with v(A) = indicator of A | q = 0: 0 ≤ 0 (∅ᶜ = ∅ in `Finset (Fin 0)`, no edges); q = 1: 2d² = 2d²; q = 2: left 4 + 4 + 0 + 0 = 8, right 8 edges of length 1 = 8; ℓ¹ plane: left 4·2² = 16 > right 8 (hypothesis fails, as in the 5.1 Check) | true; matches the README's {0, 1}^q form through vertex ↦ set of coordinates equal to 1 | C01 |
| `AdmissibleFamily` (subtype form) | X_i = ℝ, o_i = 0, s_i = 1/i, nonprincipal 𝒰; x_i = i, x_i = i²; s = 0 | x_i = i: abs(s_i)·d = 1, bounded, admissible; x_i = i²: value i, unbounded on every member of 𝒰, not admissible; s = 0: every family admissible (value 0) | same set as the old structure and as 6.2 | C01 |
| Downstream consumers sentence | target.md of LatticeSystemsWithRealScalingAndPlaces; design README of RealisationOfMatrixRankFunctionals | target uses CRL2 1.1, 3.1, 4.1, 7.1, 7.2; the Realisation design names only the base among roadmaps (no CATZeroSpaces) | the new sentence matches both texts | C02 |

## Checks run

- **Elaboration.** `lake env lean packages/ContinuousRankLatticesAndFiltrationsPartII/Suggested.lean` from the content checkout: exit 0, 19 warnings, all "declaration uses `sorry`", no error. The Tau Ceti object file `TauCeti.Topology.MetricSpace.CATZero` was already built.
- **`#check @name`.** I appended a `#check @…` for each of the 42 declarations to a scratch copy and elaborated it once. Every elaborated type matches its README statement. The file has no `variable` block, so no binder can be lost. The two changed signatures are:
  - `sum_dist_sq_compl_le : ∀ {X} [PseudoMetricSpace X], (quadrilateral inequality) → ∀ (q : ℕ) (v : Finset (Fin q) → X), ∑ A, dist (v A) (v Aᶜ) ^ 2 ≤ ∑ A, ∑ k, dist (v A) (v (symmDiff A {k})) ^ 2`;
  - `AdmissibleFamily : {I} → {X : I → Type} → [∀ i, PseudoMetricSpace (X i)] → Ultrafilter I → (∀ i, X i) → (I → ℝ) → Type (max u_1 u_2)`.

  The three 6.2/6.3 theorems elaborate unchanged, with `↑x i` for `x.val i`. The declaration count drops from 44 to 42 because the two structure fields `val` and `isBounded` are gone. Neither name occurs in the README.
- **Dependency check** (the brief's command, with `--movable` and the content checkout):

  ```
  depcheck: 38 roadmaps, 145 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or moved line.
- **Package gate on a scratch copy.** README.md, Suggested.lean and metadata.toml were copied into a scratch repository under `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartII/`, then `gate . ContinuousRankLatticesAndFiltrationsPartII --base HEAD~1` was run. Result: all counters 0, `OK`.
- **Citation resolver** on the edited README: no cross-roadmap citation and no Lean name found nowhere. The four leads of the worker's run were this roadmap's own `IsConeStructure.*` names, which `Suggested.lean` declares.
- `sources.toml` parses as TOML (Python `tomllib`).
- **Gate failure: AAC26 `version_note` was 1085 characters (the limit is 1000).** The note is now tightened to 921 characters. Two clauses were cut: "as locators" and the sentence "Per-target file names are in the README." The reuse clause was shortened. No fact it records was lost, and no other field or file changed. The worker's manifest-text check now returns no problem for `sources.toml`.
- Ownership against open pull requests: the changed text adds no owned object. The two new library names in the contracts, `symmDiff` and `Filter.IsBoundedUnder`, were checked at the pin (Mathlib/Order/SymmDiff.lean line 68; Mathlib/Order/Filter/Defs.lean line 497).

## For the maintainer

- No name that another roadmap cites changed. `existsUnique_canonicalFiltration` is kept. `sum_dist_sq_compl_le` and `AdmissibleFamily` keep their names. Only the vertex encoding of the first and the kind of the second (structure → subtype `def`) changed, and no other package or roadmap names either.
- This roadmap no longer cites CATZeroSpaces 4.2. It still names 4.1–4.2 in Scope as CATZeroSpaces' ownership.
- LatticeSystemsWithRealScalingAndPlaces's triaged target names this roadmap's 1.1, 3.1, 4.1, 7.1 and 7.2. Its design should cite them by these numbers.
- The review's two "For the human reviewers" items were not acted on, per the brief:
  - the licence class of AAC26;
  - whether to compare the ultralimit of the 𝔉(L_i) with 𝔉 of the base's ultraproduct lattice.

  After C01, the Lean file no longer coincides with AAC26 beyond the forced formulas named in the note.

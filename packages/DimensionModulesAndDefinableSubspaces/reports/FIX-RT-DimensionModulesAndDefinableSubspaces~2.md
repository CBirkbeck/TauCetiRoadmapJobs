# Repair round FIX-RT-DimensionModulesAndDefinableSubspaces~2

Both red-team passes of round 2 (RT-DimensionModulesAndDefinableSubspaces~2a and ~2b) accept the roadmap. Neither raises a finding (P1 or P2). Pass a raises one small correction (C01) and two format notes (N01, N02). Pass b raises two small corrections (C01, C02). The two passes share no item. Each item was checked against the README, `Suggested.lean`, the pins and the cited sections, and each holds. All five are applied: four as written and one (~2b/C02) in other words, because the Summary carries no section numbers. Each has its own section below.

The scope, licence and venue questions in both reviews' "For the human reviewers" sections are for the maintainers. Nothing was changed because of them.

## RT-DimensionModulesAndDefinableSubspaces~2a/C01 (small correction) — applied

Old → new, fourth Check of 7.3: "Reduction modulo π (7.2, Checks) is not exact." → "Read the field calculi of K and of k … as strict calculi over O … Reduction modulo π then keeps differences of values but is not exact: for A = K, t = (π) and B = 0 it sends A ∩ t⁻¹B = 0 to 0, while rA ∩ t⁻¹rB = k ∩ k = k."

Verified. 7.3 defines exact maps only between strict calculi over the same ring, with matrices over that ring. Reduction modulo π goes from a calculus over K to one over k, so the old Check spoke of a map that the definition does not cover. Read over O, each calculus keeps its objects and values and takes hom(A, B) = {t over O : t maps A into B}, with t acting through O → K or O → k. Each axiom (P0)–(P6) and strictness, for a matrix over O, is the original axiom for its image, because a ring map respects sums, products and identity matrices. So both calculi are strict calculi over O.

The witness: A = K in arity one, t = (π), B = 0. In M, A ∩ t⁻¹B = {x ∈ K : πx = 0} = 0, and r(0) = 0. In N, rA = O/πO = k, and t acts as σ(π) = 0, so t⁻¹(rB) = t⁻¹(0) = k and rA ∩ t⁻¹rB = k. Since 0 ≠ k, r is not exact. It does keep differences of values, by the Check of 7.2: dim_k r(A) = dim_K A.

The witness agrees with the Check of 7.2, which gives the distance 1 for the same data, and with 7.3(a): r is lax along the identity of O (the Check of 7.1), so it is a reduction that is not exact.

Pattern. No other Check or statement applies "exact" to a map between calculi over different rings. The other Checks of 7.3 (doubling over K, scaling over O, A ↦ A × K^ι over K) stay over one ring. 7.4 and its Checks handle reduction modulo π as a reduction along σ, which 7.2 allows. In 8.4, M and N are both over R.

## RT-DimensionModulesAndDefinableSubspaces~2a/N01 (format note) — applied

Old → new, Conventions, "Rings and arities": "the largest of the universe of R, that universe and the universe above the arities" → "the largest of the universe of R, the universe of the objects and the universe above the arities".

The new wording matches `W : Type (max u w 1)` in `CalculusData.IsStrict.exists_isRepresentation` and `CalculusData.IsDimensionModule.exists_isFiniteMassSystem`. There u is the universe of R, w that of the objects, and 1 the universe above the arities.

## RT-DimensionModulesAndDefinableSubspaces~2a/N02 (format note) — applied

Old → new, `Suggested.lean`: each definition now stands under the heading of its own layer. This is a pure reordering: whole declarations moved with their docstrings, and two `## Layer k` section comments added with the README's layer titles.

- A new `/-! ## Layer 3: Subspaces and the rules of calculation -/` holds `CalculusData.IsBox` (3.2), `CalculusData.IsLeastObject` and `CalculusData.IsGreatestObject` (3.4). These were under Layers 8 and 6.
- A new `/-! ## Layer 5: Strict calculi with least and greatest subspaces as measured systems -/` holds the restated `IsSubmoduleSystem`, `IsMeasuredSystem` and `IsFiniteMassSystem` (used by 5.1–5.3) and `systemCalculus` (5.3). These were under Layer 6.
- `CalculusData.IsDimensionModule` stays under Layer 6, in a reopened `namespace CalculusData`.

No declaration text, name or type changed. The `#check @` output for all 24 declarations is byte-identical before and after (see Checks below).

## RT-DimensionModulesAndDefinableSubspaces~2b/C01 (small correction) — applied

Old → new, route of 2.3(c): "The converse direction is (P2) at each σ. Suppose t ∉ hom(A, B), …" → "The direct implication is (P2) at each σ. For the converse, suppose t ∉ hom(A, B), …".

Verified. 2.3(c) states: t ∈ hom(A, B) if and only if tx lies in B for every x lying in A. The left-to-right implication is (P2): t ∈ hom(A, B) and x(σ) ∈ hom(Y_σ, A) give t·x(σ) ∈ hom(Y_σ, B). The compatible-choice argument proves the converse by contraposition.

Pattern. A scan found every route that names a direction ("converse", "conversely", "direction", "⊇ holds", "For ⊆"):

- 2.1(a): "conversely p ∈ hom(S, X)" is the other implication, and is correct.
- 2.1, Check "Covers in the model": correct.
- 2.4(e): ⊇ by (b) and 1.1(a), ⊆ by compatible choice. Both are correct.
- 3.2, the hom criterion: the sum formula gives ⇐, and "conversely … by (P2)" gives ⇒. Both are correct.
- 5.2(b), 7.1(c), 7.4(c) and 8.3(b): correct.

Only 2.3(c) was mislabelled.

## RT-DimensionModulesAndDefinableSubspaces~2b/C02 (small correction) — applied differently

Old → new, Summary, third headline: "…is a dimension module, and it is isomorphic, by a rank-preserving isomorphism, to the system of points of the strict calculus it defines." → "…is a dimension module. Every finite-mass system is isomorphic, by a rank-preserving isomorphism, to the system of points of the strict calculus it defines with the value rank."

Verified. 6.2(c) takes M to be the calculus of 5.3 with val = rank. If the value were rank/m, the rank of the system of points would be val₀(⊤₁) = 1. For all subspaces of the powers of K² (m = 2), rank(W) = 2, so that map is not rank-preserving.

Applied differently: the suggested wording "of its strict calculus of 5.3 (with val = rank)" puts a section number in the Summary, which carries no locators. The new sentence names the value instead. It also no longer ties the isomorphism to positive mass, since 6.2(c) holds for every finite-mass system. With mass 0, strictness forces W = 0. Every D(ι) is then {0}, the calculus has one object per arity and hom is all matrices, so the module of points is 0 and the isomorphism holds trivially.

Pattern. The module docstring of `Suggested.lean` described 6.2(c) as passing "through the module of points of its own calculus". It now reads "of its calculus of README 5.3 with the value rank". 6.2(c) itself and the Scope line ("up to a rank-preserving isomorphism") were already exact.

## The adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 7.3, fourth Check: the calculi read over O are strict calculi | (P3) for s, t over O via σ : O → k; (P1); strictness | σ(s)σ(t) = σ(st); σ(1) = 1; 1 ∈ hom_O(A, A′) iff A ⊆ A′, as over k | the axioms hold | stated |
| 7.3, fourth Check: r keeps differences of values | A = K, B = 0 in arity one; A = K·(1, 0) in arity two | dim_k r(K) = 1 = dim_K K; dim_k r(K·(1, 0)) = 1 = dim_K | holds | none |
| 7.3, fourth Check: r is not exact | A = K, t = (π), B = 0 | r(A ∩ t⁻¹B) = r(0) = 0; rA ∩ t⁻¹rB = k ∩ 0⁻¹(0) = k | 0 ≠ k, not exact | stated |
| 7.3, fourth Check, against 7.3(a), (b) | r lax along id_O (7.1, Checks); injectivity in arity two | r is a reduction; r(K·(1, 0)) = r(K·(1, π)) = k·(1, 0) | consistent: r is a reduction, not injective, so not exact | none |
| Conventions, the universe of the module of points | R : Type 0 with objects in Type 0; R : Type 2 with objects in Type 0; R : Type 0 with objects in Type 3 | max(0, 0, 1) = 1, max(2, 0, 1) = 2, max(0, 3, 1) = 3; Lean `max u w 1` the same | agrees | worded |
| 2.3(c), direction labels | ⇒ with x lying in A; ⇐ by contraposition | t·x(σ) ∈ hom(Y_σ, B) by (P2); t ∉ hom gives x with tx not lying in B | labels now match | relabelled |
| Summary, the bridge converse with value rank/m | V = K², all subspaces of V^ι, m = 2 | dimension module: dim ⊥ = 0, dim ⊤ = 2·#ι/2 = #ι | holds | none |
| Summary, the isomorphism with value rank | V = K², m = 2; mass 0 (W = 0) | rank of the points of ⊤₁ is 2 = rank(W) (with value rank/2 it would be 1); for W = 0, W′ = 0 and both systems are {0} in every arity | holds for every finite-mass system | stated |
| Summary, "dimension modules are exactly the finite-mass systems of mass one" | m = 1 | value rank/1 = rank: the two calculi coincide | holds | none |
| Lean reordering | `#check @` on all 24 declarations, before and after | 143 lines of output each, byte-identical | unchanged | none |

## Checks

- **Elaboration.** Ran `lake env lean packages/DimensionModulesAndDefinableSubspaces/Suggested.lean` from the content checkout. No errors. There are five warnings "declaration uses `sorry`", at lines 173, 212, 309, 323 and 390: the five headline theorems. No `TauCeti.*` import, so there was nothing to build.
- **Binders.** I made two scratch files, each a copy of `Suggested.lean` followed by `#check @name` for all 24 declarations: one from the file before this round, one after. I elaborated both. With the location prefixes stripped, the outputs are byte-identical (143 lines, no error). Every declaration keeps its own binders (the file has no `variable` block), and each elaborated type agrees with its README statement as before. Nothing changed.
- **Dependency check**, as run:

      depcheck: 56 roadmaps, 194 edges, 0 problem(s)

- **Section check**, as run:

      sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Citations.** `roadmaps resolve` on the README after the edits found no cross-roadmap citation and no Lean name that resolves nowhere. The worker's list had 15 leads; all are this roadmap's own declarations, and each is confirmed by `#check @`.
- **Full gate** on a scratch copy of the three package files: every check gave 0 except `git=1`. That one is an artefact of the scratch copy, which is not a git repository.
- **Gate failures listed in the brief:** none.

## For the maintainer

- No Lean name changed, no section id changed, and no statement of a target changed. Nothing that other roadmaps cite is affected. DimensionModulesAndDefinableSubspacesPartII copies base definitions from `Suggested.lean`, and their text is unchanged; only their order in the file moved.
- There is no supplier addition: `additions.json` stays `{"additions": []}`. `plan.json`, `metadata.toml` and `sources.toml` are unchanged, and no new source is cited.
- Ownership: no new construction was added this round, so there was no ownership question to settle. Restriction of scalars of a calculus along O → K appears only inside a Check, as a reading of two test calculi, and not as a target.
- Both passes raise scope and licence questions for the humans: LSABC26 is the only source of the headlines, and the Lean structures follow its structures under other names. Nothing here changes because of them.

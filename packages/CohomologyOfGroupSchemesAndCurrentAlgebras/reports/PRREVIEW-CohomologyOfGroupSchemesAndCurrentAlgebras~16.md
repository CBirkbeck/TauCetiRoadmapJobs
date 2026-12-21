# Review of CohomologyOfGroupSchemesAndCurrentAlgebras (pull request #7144 at 7d53af8)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 69 lines changed since `e430a79`. The change states 5.2's comparison for `G = SL₂` with trivial coefficients in `Suggested.lean` (`Hⁿ(J_N SL₂, k) ≅ Hⁿ(𝔰𝔩₂[t]/t^N, 𝔰𝔩₂; k)`), which answers the previous review's question; the statement agrees with 5.2, elaborates, and holds in the cases `N = 0, 1, 2` computed. The previous small correction (loop rotation in the 5.5 docstring bullet) is repaired, and its new wording agrees with the pinned Tau Ceti. Three small corrections, none blocking: the module docstring and the pull request's description still say the 5.2 comparison is not stated, and the new statement is an additive isomorphism only. Nothing is left for a human to decide.

## C01 — The module docstring still says the jet-group comparison of 5.2 is not stated

In `TauCetiRoadmap/CohomologyOfGroupSchemesAndCurrentAlgebras/Suggested.lean`, the third bullet of "Not stated here" (lines 58–62) lists "Hochschild's theorem for connected groups (3.4) and the jet-group comparison (5.2)" as absent for want of Levi complements, and the "Stated below" paragraph (line 35) names for 5.2 only the nonvanishing. The file now states the comparison for `G = SL₂` as `nonempty_rationalCohomology_jetSL₂_addEquiv_relativeCohomology` (line 252), so a reader of the docstring is told that a declaration of the file does not exist.

The reason given is still right for what remains: the general form needs `𝔩 = Lie L` for a Levi complement of an arbitrary smooth connected group. Saying that in the bullet ("… and the jet-group comparison (5.2) for a general `G`; the case `G = SL₂`, where `𝔩 = 𝔤`, is stated below") and adding the comparison to "Stated below" makes both true.

## C02 — The pull request's description says the jet-group comparison is not stated

The description's third paragraph says "Hochschild's theorem for connected groups (3.4) and the jet-group comparison (5.2) are not stated, since neither pinned library has Levi complements of smooth connected affine groups". At this head the file states the comparison for `SL₂` with trivial coefficients, and 5.2 of the README names it. Text that would be right: "Hochschild's theorem for connected groups (3.4) and the general jet-group comparison (5.2) are not stated, since …; the reductive case `G = SL₂` of 5.2, where `𝔩 = 𝔤`, is stated as `nonempty_rationalCohomology_jetSL₂_addEquiv_relativeCohomology`."

## C03 — The new statement gives an additive isomorphism, which over a field such as `ℝ` does not determine the dimension that 5.2 computes

5.2 asserts an isomorphism of `k`-vector spaces and uses it to get `H^d(J_N G, k) ≅ k` in the top degree. The Lean statement concludes `Nonempty (… ≃+ …)`. Over `k = ℝ` the groups `ℝ` and `ℝ²` are additively isomorphic, so the statement separates zero from nonzero cohomology but not dimension one from dimension two; over `ℚ` nothing is lost. The statement is true, and it follows the form of the file's statement of 3.3, which is why this does not block.

Both sides carry a `k`-module structure at the pins: the right side is a `ModuleCat k`, and the left side has Mathlib's module structure on `Ext` in a linear category (`Mathlib/Algebra/Homology/DerivedCategory/Ext/Linear`), `TauCeti.ComoduleCat R C` being `R`-linear (`TauCeti.ComoduleCat.linear`, in `Algebra/Coalgebra/Comodule/Preadditive`). If the linear form is wanted, giving `rationalCohomology` that `Module k` instance beside its `AddCommGroup` instance and concluding `≃ₗ[k]` would state it; I did not elaborate that variant.

## Previous findings

- C01 — repaired: "loop rotation, which at the pins is likewise an action on points only: the homothety `t ↦ ut` … acts on `G(R⟦t⟧)` by substituting `u⁻¹t` …, with no coaction of `O(𝔾_m)` on `O(L⁺G)`".

The previous report's question for the author (whether the reductive case of 5.2 is wanted in the file) is answered by the new statement.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| `nonempty_rationalCohomology_jetSL₂_addEquiv_relativeCohomology` (new) against 5.2 | `N = 1` | group side `Hⁿ(SL₂, k) = 0`, `n > 0`; Lie side `Hom_𝔤(Λⁿ(𝔤/𝔤), k) = 0`, `n > 0`; both `k` at `n = 0` | true |
| same | `N = 2` | both sides `(Λⁿ 𝔰𝔩₂^*)^{𝔰𝔩₂}`: `k, 0, 0, k` for `n = 0..3`, `0` beyond; agrees with 5.2's Check `k ⊕ k[−3]` | true |
| same, degenerate | `N = 0` | `k[t]/(1) = 0`: jet group trivial, `H⁰ = k`, else `0`; Lie algebra `0`, range `0`, `C⁰ = k`, `Cⁿ = 0` | true |
| same, wrong model excluded | absolute `Hⁿ(𝔰𝔩₂[t]/t^N, k)`, `N = 1`, `n = 3` | absolute `H³(𝔰𝔩₂, k) = k`; group side `0`; the subalgebra argument is needed | relative form is the right one |
| same, the subalgebra | `ExtendScalars.map (Algebra.ofId k _) LieHom.id` opened | `k ⊗ 𝔰𝔩₂ → (k[t]/t^N) ⊗ 𝔰𝔩₂`, `a ⊗ x ↦ a·1 ⊗ x`; range `1 ⊗ 𝔰𝔩₂`, the constant jets | as 5.2's `𝔩 = 𝔤` |
| same, relative cochains | `relativeCochains` opened | cochains vanishing on an argument in `H` and killed by Lie derivatives along `H`: `Hom_H(Λⁿ(L/H), M)` | the standard relative complex |
| same, elaborated signature | `#check` output read | `[Field k] [CharZero k] (N) [HasExt …] (n)`; no binder lost; characteristic zero as in Layer 5 | agrees with 5.2 |
| same, one-tactic probe | `infer_instance`, `simp`, `exact ⟨AddEquiv.refl _⟩`, `constructor; rfl` | all four fail | not padding |
| same, additive only | `k = ℝ` | `ℝ ≃+ ℝ²`; dimension not determined | C03 |
| docstring 5.5 bullet (changed) | `homothety`, `smul_def` opened | `homothety u = u • X`; `φ • g` is substitution of `φ⁻¹`; file's own example `1 + X ↦ 1 + a⁻¹X` | sound |
| README 5.2 sentence (changed) | both names searched in the file | declared at lines 252 and 266 | sound |

The rows for untouched statements stand as in the previous review, of `e430a79`.

No changed section adds or alters a citation of another roadmap; the table of supplier citations of the previous review stands.

- Source locators checked against the text: none; the change alters no locator. Of the seeded sample only 5.2 is touched, by one sentence naming two Lean statements.
- Library declarations opened at the pin: `LieAlgebra.ExtendScalars.map` and `instBaseLieAlgebra` (`Mathlib/Algebra/Lie/BaseChange`), `TauCeti.LieModule.Cohomology.relativeCochains`, `relativeCohomology` (`Algebra/Lie/Cohomology/Relative/Basic`), `TauCeti.FormalCoordinate.homothety` (`RingTheory/PowerSeries/Coordinate/Basic`), `instMulDistribMulActionWithConv` and `smul_def` (`Algebra/AlgebraicGroup/LoopGroup/CoordinateAction/Basic`), the module structure on `Ext` and `TauCeti.ComoduleCat.linear`.
- Dependency check: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: seven warnings, all `sorry`; no error. The worker's automatic checks all passed.
- Nothing outside the three roadmap folders and the fingerprint record is changed against the base; `metadata.toml` has `core = true`, as on main. No layer or item of the README at the merge base is removed, retitled or renumbered.
- Fingerprint record: 5.2 is recorded editorial, and the change to it only names two Lean statements; 4.4 and 4.4.5 are recorded strengthened, as before. Nothing unclassified.
- Duplication: the jet-group comparison is in no other roadmap's `Suggested.lean` and not in the pinned libraries, which have the carriers only.
- The pull request's text against this head: one sentence contradicted (C02); the conflict with the pin-bump pull request is in the merge-order paragraph.

Overlap check: read KacMoody, ReductiveGroups, AffineLieAlgebras; the positive loop group's carrier is Tau Ceti's and FormalConnectionsOpers §F3.1's, its rational cohomology is owned here (5.3–5.5); nothing else shared.

Source independence: changed passages only; 3 passages compared (the sentence of 5.2, the new theorem's docstring, the rewritten 5.5 bullet) with no source text, none of them restating a source; Kac's book, Gabber–Kac 1981, Kostant 1961 and Kumar could not be read, as before. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4 is Garland and Lepowsky's theorem (1976, Theorems 8.5–8.6) by Kostant's Laplacian in Kumar's form (1984, 2002), resting on the Gabber–Kac theorem (1981); its finite-type case, Kostant 1961, is consumed by ArithmeticLocallySymmetricSpaces ALS.4.5 for boundary cohomology. Rests on the README's References and that roadmap.

Scope: mainstream mathematics — the change adds no target; its new source is Gabber–Kac, Bull. Amer. Math. Soc. (N.S.) 5 (1981), verified from its Crossref record; Kostant, Ann. of Math. 74 (1961) and Garland–Lepowsky, Invent. Math. 34 (1976) as the previous review verified them. The pull request's author matches no cited author.

## Not verifiable

- Kac, *Infinite-dimensional Lie algebras*; Gabber–Kac 1981; Kostant 1961; Kumar 1984, 2002; Jantzen I.4.27: not read (no legal copy), as in the previous reviews.
- The variant of the new statement with `≃ₗ[k]` (C03): not elaborated.

## Source issues

- none

## For the human reviewers

- none

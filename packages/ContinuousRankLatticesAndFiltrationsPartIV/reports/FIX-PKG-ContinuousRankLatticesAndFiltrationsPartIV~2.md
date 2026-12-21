# Repair report: ContinuousRankLatticesAndFiltrationsPartIV, round 2

Review settled: `REV-PKG-ContinuousRankLatticesAndFiltrationsPartIV` (two findings, F01 and F02, both P2; no small corrections, no format notes). Both findings are correct and were repaired in `packages/ContinuousRankLatticesAndFiltrationsPartIV/README.md`. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## F01 (P2) — applied

The §5.2 Check "Agreement at ⊤ is needed in (b)" failed on the one-point lattice (⊤ = ⊥ forces deg′ = deg = 0, so both integrals are 0, not 0 and −1). Old: "Let deg = 0 and deg′ = 1 on L ∖ {⊥} … ID_(deg′)(x) = −1." New: "Let val(⊤) > 0, so that ⊤ ≠ ⊥. …", with deg(⊤) = 0 ≠ 1 = deg′(⊤), the integral −1 over (−1, 0] made explicit, and the degenerate case ⊤ = ⊥ (both sides 0) stated.

Pattern repaired at one further place: the §1.4 Check "Constants, and the orientation" said the wrongly oriented gap "is v on the unbounded region … and is not integrable", which is false for v = 0 (the function is then 0). Old "with val(⊤) = v" → new "with val(⊤) = v > 0". The other Checks that use a nontrivial lattice already say so (§1.2 "Two elements", v > 0; §1.3 "Markov is sharp", L = {⊥ < ⊤}; §3.3 and §4.3, "For val(⊤) > 0") or are stated on a named nontrivial lattice.

## F02 (P2) — applied

The §4.3 Check "Joins must be preserved in (d)" said "the hypotheses of (d) hold", while its own first sentence shows f(ℓ₂ ⊔ ℓ₃) = K² ≠ ℓ₁ = f(ℓ₂) ⊔ f(ℓ₃). Old: "the hypotheses of (d) hold, but" → new: "all the hypotheses of (d) other than the preservation of joins hold, with f(x_a) = u_a and f(y_a) = v_a for every a; but". Theorem 4.3(d) is unchanged. A search of the README for other negative controls that claim all hypotheses of a statement found none.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.2 Check, comparison needs deg(⊤) = deg′(⊤) | two-element lattice {⊥ < ⊤}, val(⊤) = v > 0; subspaces of K² with dimension; one-point lattice | x = const_(−1) is ⊤ on a ≤ −1, ⊥ on a > −1. ID_deg(x) = 0. ID_(deg′)(x) = ∫_(a>0) deg′(⊥) + ∫_(−1<a≤0) (deg′(⊥) − deg′(⊤)) = 0 + (−1)·1 = −1; agrees with 5.1(a), ID(const_c) = c·deg′(⊤) = −1. Same −1 on K² (deg′(K²) = 1). One-point lattice: deg′(⊤) = deg′(⊥) = 0, both integrals 0 | Correct exactly when ⊤ ≠ ⊥, which is val(⊤) > 0 as val is strictly increasing with val(⊥) = 0 | hypothesis val(⊤) > 0 added; degenerate case stated |
| §1.4 Check, the wrongly oriented gap | v = val(⊤) > 0 and v = 0 | rel(x_a, y_b) = v iff a ≤ 1 and b > 0; on {a < b} that region has infinite area (for b > 1, a runs over (−∞, 1]), so the integral is v·∞ = ∞ for v > 0 and 0 for v = 0. Triangle part: 2·v·(1/2) = v = d(const_1, const_0)² for every v ≥ 0 | "Not integrable" needs v > 0 | "v > 0" added |
| §4.3 Check, join map | subspaces of K², f sending every line to ℓ₁, x = 1_(ℓ₂), y = 1_(ℓ₃), u = v = 1_(ℓ₁) | f(x_a) = K², ℓ₁, 0 = u_a for a ≤ 0, 0 < a ≤ 1, a > 1, and likewise f(y_a) = v_a; x ∗ y = const_1 (4.2, Checks), so f((x ∗ y)_1) = f(K²) = K², rank 1; (u ∗ v)_1 = (2·1_(ℓ₁))_1 = (1_(ℓ₁))_(1/2) = ℓ₁, rank 1/2; f(ℓ₂ ⊔ ℓ₃) = K² ≠ ℓ₁ = f(ℓ₂) ⊔ f(ℓ₃) | Counterexample to (d) without join preservation, with every other hypothesis met | wording corrected |

## Checks run

- `lake env lean packages/ContinuousRankLatticesAndFiltrationsPartIV/Suggested.lean`, from the content checkout: exit code 0; the only diagnostics are the twelve `declaration uses 'sorry'` warnings, at lines 165, 177, 186, 198, 211, 223, 238, 252, 260, 269, 281 and 290. No Tau Ceti module had to be built. `Suggested.lean` was not changed, and no README statement with a Lean counterpart changed (only three Checks did), so the `#check @name` comparison of the elaborated signatures was not redone; the elaborated signatures recorded for this round show no lost section binder.
- Dependency check (`gate --depcheck … --movable`):

  ```text
  depcheck: 55 roadmaps, 189 edges, 0 problem(s)
  ```

  No UPWARD and no CYCLE line.
- Section check (`gate --sections`):

  ```text
  sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

## For the maintainer

- The repairs are sentence-level edits of three README Checks (§1.4, §4.3, §5.2). No target, section number, `*Needs:*` line, supplier citation or Lean name changed, so no other roadmap is affected.
- No construction was added, so no new ownership question arises; ownership against the open pull requests was not re-examined for this round.
- The two backticked names flagged by the citation resolver, `IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le` and `IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone`, are this roadmap's own declarations in `Suggested.lean` (lines 165 and 211), as the review also notes. Both are false positives.
- No source was fetched or needed; `needs-references.toml` was not written.
- The review's section for the human reviewers (the package author's identity) needs no edit.

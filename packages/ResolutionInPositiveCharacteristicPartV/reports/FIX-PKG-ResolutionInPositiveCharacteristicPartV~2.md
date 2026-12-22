# FIX-PKG-ResolutionInPositiveCharacteristicPartV~2

Repair of the package review REV-PKG-ResolutionInPositiveCharacteristicPartV (one finding, no small corrections, no format notes). Its section for the human reviewers (the Apache-2.0 attribution question) lists no finding and changed nothing.

## F01 (P2) — applied

Old: §3.2 and §3.3 stated only the uniform forms (t, respectively Y_F and the monomials, chosen before Γ). New: each section gains a target **The form with Γ fixed.** that states the filed quantifier order (Γ fixed, then t, respectively Y_F and, for each N, the monomials), with the filed hypotheses, bounds and OAI26lib locator, follows from the uniform form, and carries the filed status T2.

Verification. The finding is right on the fidelity rule: filed §2(a′) ends "Γ … fixed before t in the Lean's statement", and §2(a) "(Γ as in (a′), fixed before Y_F)". A more general statement is an added target, and the filed statement stays a target beside it. The source bears out the filed order: in S/CartierFrame/Adaptation.lean, Γ is a section variable (OAI26lib line 28 of that file's extraction, `variable (Γ : Type*) …`) and `exists_adapted_spanning_set` (extraction lines 98–102) chooses t after it; in S/CartierFrame/Expansion.lean Γ is a section variable (extraction lines 28 and 78) and `exists_monomial_expansion` (extraction lines 93–100) chooses s and t after it. The uniform forms stay as stated; their proofs choose the pool without Γ (Adaptation.lean, extraction lines 119–130, through `exists_spanning_set_of_semilinear`).

The implication from the uniform to the fixed-Γ form is the step from "there is t such that for all Γ" to "for all Γ there is t". I checked it in Lean for §3.3: a scratch copy of `Suggested.lean` with an `example` stating the fixed-Γ form for an arbitrary `Γ₀ : Type w₁` and proving it from `CartierFrame.exists_monomial_expansion` in two lines (`obtain`, then `Exists.imp` with the instance at `Γ₀`) elaborated with no error and no `sorry`. Because it follows in a couple of tactics, the fixed-Γ form is a README target only, and `Suggested.lean` gains no declaration. The docstring of `CartierFrame.exists_monomial_expansion` gains one clause pointing to that README form.

Pattern search. I searched the README, `Suggested.lean` and both addition units for other statements chosen "before" a parameter, or "uniform" or "depending only" on one (`chosen before`, `before any`, `uniform`, `independent of`, `depending only`, `fixed before`). Only §§3.2 and 3.3 replace a filed ∀∃ order by an ∃∀ order. The other generalisations named in the package's filed-text table (frames of §4.1 over any points and any ordered ℚ-vector space of values, the frame theory of Layer 4) widen a carrier and leave the quantifier order alone, and the filed text itself announces them ("any ordered ℚ-vector space in the Lean", filed §3). The filed definitions are their instances at 𝕍 and at the centred valuations, so nothing there is lost.

## Checks run

- **Elaboration.** `lake env lean packages/ResolutionInPositiveCharacteristicPartV/Suggested.lean`, run from the content checkout, exits 0 with exactly eight `declaration uses 'sorry'` warnings (the eight headline theorems) and no other diagnostic.
- **Signatures.** I elaborated a scratch copy of the file once with `#check @name` for all 62 declarations, plus the fixed-Γ `example` above. It exits 0: eight `sorry` warnings and no error. The only edit to `Suggested.lean` is a docstring clause, so no elaborated type changed. `CartierFrame.exists_monomial_expansion` still carries `[Fact p.Prime] [CharP k p] [PerfectField k] [IsFractionRing A K]` and the generating-space hypothesis, as README 3.3 states. No binder correction was needed.
- **Dependency check** (`gate --depcheck … --movable`):

  ```text
  depcheck: 70 roadmaps, 259 edges, 0 problem(s)
  ```

  There is no UPWARD and no CYCLE line.
- **Section check** (`gate --sections`):

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at dfe5efa)
  sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

No gate failures were listed for this round. The `*Needs:*` lines of §§3.2 and 3.3 are unchanged, and the new targets need nothing beyond the statements of their own sections. No source was fetched. No new source, key or reference request was added, and `needs-references.toml` was not written.

## Adversarial pass on the added statements

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.2, form with Γ fixed | Line: A = k[t], frame (t), U = span{1, t}, t = {1, t}; Γ = ℤ and Γ = ℤ² lex | For orthogonal h and f = a + bt: h(f) = max(h(a), h(bt)). If a ≠ 0, then h(1) = 0 ≤ h(f); if b ≠ 0, then h(t) = h(bt) ≤ h(f). So f lies in the span of the members of value ≤ h(f), whatever Γ is | holds; the uniform t serves each Γ | none |
| 3.2, form with Γ fixed | Γ the trivial group | Every nonzero f has h(f) = 0, the frame is orthogonal, and every y ∈ t has h(y) ≤ h(f) for f ≠ 0. So the claim reduces to t spanning U; f = 0 lies in every span | holds, not vacuous | none |
| 3.2, Check "orthogonality is needed" against the fixed form | Γ = ℤ fixed, h_c = −ord_(t−c), k infinite | The members of U of h_c-value ≤ −1 are the multiples of t − c, so a set serving every h_c is infinite, and h_c(t − c) = −1 < 0 = max(h_c(t), h_c(c)) | the Check also refutes the fixed-Γ form without orthogonality, since one Γ = ℤ carries all the h_c | none |
| 3.3, form with Γ fixed | Line, Y_F = {1}; p = 2 with N = 0, 1, 2; p = 3 with N = 0, 1, 2 | q = 2, 2, 4 ≤ p(N + 1) = 2, 4, 6; q = 3, 3, 3 ≤ 3, 6, 9; t^m = 1^q·t^m with m ≤ N < q; h(Σ a_m t^m) = max h(a_m t^m) | holds for each Γ; the uniform choice serves it | none |
| 3.3, form with Γ fixed | N = 0 | V⁰ = k, q = p, monomial 1 = 1^p, f = c ≠ 0, h(f) = 0 = h(1) | holds | none |
| 3.3, form with Γ fixed, implication from the uniform form | Lean: arbitrary `Γ₀ : Type w₁` with `LinearOrderedCommGroupWithZero` | `obtain ⟨Y, hY, H⟩ := CartierFrame.exists_monomial_expansion p F hV`, then `⟨Y, hY, fun N ↦ (H N).imp fun _ hm ↦ ⟨hm.1, hm.2 Γ₀⟩⟩` elaborates | ∃∀ implies ∀∃, confirmed mechanically | none |
| Status lines 3.2, 3.3 | filed §2 "Status: (a′), (a) T2" | T2 attached to the fixed-Γ forms; the uniform forms are said to imply them | matches the filed status | wording only |

I recomputed the Checks that use these objects (3.2 *The line*, 3.2 *Orthogonality is needed*, 3.3 *The line*, 3.3 *The exponent bound at small N*). Each holds for the fixed-Γ form and for the uniform form, and none needed a change.

## Ownership and overlaps

No construction was added. The two new targets restate the filed forms of this roadmap's own §§3.2 and 3.3, so there is no new owner to search for. The supplier citations of the two sections (PurityForFlatCohomology §5.11, the package's own addition) are unchanged.

## For the maintainer

- No Lean name changed, was added or was removed. The README gains two unnumbered bold-labelled targets inside §§3.2 and 3.3, with no new section id, so no other roadmap's citation is affected.
- The additions (`additions.json`, `additions/`), `metadata.toml`, `sources.toml` and `design/plan.json` are unchanged.

## Beyond the filed text

Nothing new this round. The two added targets are the filed forms themselves. The uniform forms they follow from were already listed as beyond the filed text in the package report.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where in the roadmap | Disposition |
|---|---|---|
| §2(a′) | 3.2, **The form with Γ fixed.**, beside the uniform statement it follows from | same (reworded): Γ is fixed before t as filed, with status T2 and the locator S/CartierFrame/Adaptation.lean: exists_adapted_spanning_set |
| §2(a) | 3.3, **The form with Γ fixed.**, beside the uniform statement it follows from; the filtration of its route in 3.1(c) | same (reworded): Γ is fixed before Y_F as filed, with status T2 and the locator S/CartierFrame/Expansion.lean: exists_monomial_expansion |

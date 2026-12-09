# Review of EllipticCurves (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of one changed line since `efa4dca`: the merge of `main` brings the folder's `Suggested.lean` to `main`'s header (the bare `import Mathlib` is gone) and moves the library pins. The file elaborates under the four Tau Ceti imports alone, the declarations the pull request's units cite exist at the new pins, and the README is unchanged. No finding: accepted, with one small correction (a declaration name in untouched text that the pinned Tau Ceti does not have) and two carried format notes, none blocking. The humans have the three questions carried from earlier rounds.

## C01 — Scope and ownership names a Néron–Ogg–Shafarevich declaration that the pinned Tau Ceti does not declare

In "Already in Tau Ceti", Layer 4 (`README.md`, line 2343), the good-reduction criterion is cited as `WeierstrassCurve.hasGoodReduction_iff_tateModuleGaloisRepresentation_eq_one`. A reader who searches for it at the pin of this head finds nothing: `TateModule/GoodReduction.lean` declares the criterion as `WeierstrassCurve.hasGoodReduction_iff_forall_mem_inertiaSubgroup_tateModuleGaloisRepresentation_eq_one` (good reduction of a minimal equation over a nonarchimedean local field exactly when every element of the inertia subgroup acts trivially on the `ℓ`-adic Tate module, `ℓ` prime to the residue characteristic), with the one direction beside it as `hasGoodReduction_of_forall_mem_inertiaSubgroup_…`. The statement the README attributes to the library is the one the library has; only the name is off. Write the name as the file has it. The text is `main`'s and untouched by this pull request, so this may equally go in a separate change. The other 118 backticked names of Scope and ownership and of the supplier contracts resolve at the pins.

## N01 — Untouched text: `README.md`, Layer 1, line 441

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, against Layer 3's rule that the trace is `a_q` and `a₃` is a Weierstrass coefficient. `a_3` would remove the ambiguity. Carried from the previous review; for a separate pull request.

## N02 — Untouched text: `README.md`, "Exact supplier contracts" has no subsection for ProfiniteCohomology

Layer 7 consumes ProfiniteCohomology Layers 2, 3, 4 and 10, but the contracts have subsections only for Mathlib, Tau Ceti and AlgebraicCurves. Carried from the previous review; for a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

The previous review read `efa4dca` and had no finding of its own.

- R01 (of the review before it) — not repaired: deferred (D01)
- N01 — not repaired: "`y² = x³ − x` over `𝔽₃` has `a₃ = 0`" (line 441); untouched text, carried as N01.
- N02 — not repaired: the supplier contracts still have subsections for Mathlib, Tau Ceti and AlgebraicCurves only; untouched text, carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `Suggested.lean` header without `import Mathlib` (the changed line) | elaboration at this head; comparison with `main` | four `sorry` warnings (lines 43, 65, 84, 97), no error; file identical to `origin/main`'s; the four imported Tau Ceti modules exist at the pin | elaborates | none |
| `tateUniformization_bijective_and_map_mul` (stated under the changed header) | `K = ℚ_p`, `q = p`, p odd; 2-torsion on both sides | `ℚ_pˣ/p^ℤ`: `u² ∈ p^ℤ` forces `u² = 1`, classes of ±1, order 2; `E_q[2]` is the classes of −1, ±√q, only −1 rational: order 2 | consistent | none |
| Layer 4 unit's torsion-freeness citation, at the new pin | A = ℤ, u = (p), p odd; p = 2 | theorem still in `FormalGroup/Point/Torsion/Free.lean`; `p ∉ (p)^(p−1)` since p − 1 ≥ 2; fails at p = 2, where the unit says "odd" | applies | none |
| "Already in Tau Ceti", Layer 4: Néron–Ogg–Shafarevich | names searched at the pin | README name absent; the file has `…_iff_forall_mem_inertiaSubgroup_…` with hypothesis `(ℓ : 𝓀[K]) ≠ 0`; the potential-good-reduction name is present | name stale | C01 |

The rows of the previous review, of `efa4dca`, stand for the untouched statements: the README did not change.

- Source locators checked against the text: none new; the change touches no locator. The seeded sample (No schemes, Out of scope, Complex uniformisation, Already in Tau Ceti, Pinned sources) was read at lines 2265–2312 and 2558–2578; it carries no source locator, and its library names were resolved at the pins (below).
- Library declarations opened at the new pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 119 backticked names of Scope and ownership and the supplier contracts searched, 118 found, one absent (C01); `hasGoodReduction_iff_forall_mem_inertiaSubgroup_tateModuleGaloisRepresentation_eq_one` read in `TateModule/GoodReduction.lean`; `quadraticTwistOf`, `quadraticTwistPointEquiv`, `IsSupersingular`, `frobeniusTrace`, the torsion-freeness theorem and Mathlib's `legendreSym` found again.
- Cross-roadmap citations: none found nowhere; no id this README cites is dropped by an open pull request, and this pull request drops none.
- The record: against the merge base `29845f9` the folder changes in `README.md` only (224 insertions, 4 deletions), no heading removed or added, 12 layers on both sides; `Suggested.lean` equals `main`'s.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`.
- Automatic checks at this head: all passed. Every file the pull request changes against `main` lies in one of its own roadmap folders.
- The pull request's text against this head: its sentences on EllipticCurves (five units in Layers 2 to 5, the Layer 1 formal-group addition, the Dependencies paragraphs, "No other Lean changes", the conflicts with #4396, #4628 and #4629) agree with the head.
- The downstream-use check and the one-tactic probe belong to a full review.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves and EffectiveDiophantineMethods; nothing shared with the changed passage. ModularCurvesPartII §12.1 shares the mass identity (D01).

Source independence: changed passages only: 1 passage (an import line) compared with 0 sources, nothing to share; largest share AEC, 49 of about 60 locators, text not read; no layer added, removed or reordered, so the contents were not compared.

Research link: the Layer 3 and 5 units are the supersingular counts of Burungale–Kobayashi–Ota (2021, Lemmas 5.1–5.2), read; the Layer 2, 4 and 5 units are the local dictionary of a rational p-isogeny that RankZeroOneBSDPartII takes for rank 0 and 1 at Eisenstein primes (Castella–Grossi–Lee–Skinner 2022, per that roadmap's README).

## Not verifiable

- AEC and ATAEC (Silverman): not in the sources cache; nothing in this round's change rests on them.
- "Pinned sources": the revisions of the external repositories it names (AINTLIB, FLT, the Mordell–Weil repository) were not opened; the passage is untouched.
- The merge conflicts with #4396, #4628 and #4629 that the description states were not re-run; the overlap listing reports conflicts in this README with those three and with #4172, #4186, #4189, #4349 and #4355, for which the description's general sentence gives the order.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (49 of about 60) and could not be read; the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7, and two section comments of `Suggested.lean`, carry AEC chapter numbers (untouched by this change).
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision or stated licence (untouched by this change).

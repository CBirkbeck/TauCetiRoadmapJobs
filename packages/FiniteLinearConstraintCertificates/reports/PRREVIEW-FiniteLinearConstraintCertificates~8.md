# Review of FiniteLinearConstraintCertificates (pull request #4976 at 09eefd2)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 132 lines changed since `36ed7ec`; the previous report had no finding, and its three small corrections and two format notes are all applied without introducing a new problem. No Lean statement changed (three declarations moved and two docstrings were rewritten), and the instances recomputed on the touched statements agree with them. There is one format note, not blocking. The three scope questions of the previous report remain for the human reviewers.

## N01 — The *Needs:* line of §4.8 narrates a state.

"remains a conditional composition target with a `sorry` proof; actual-object providers remain open" (lines 600–601) reads as a status report. "is a conditional composition target; the actual-object providers are hypotheses" says the same timelessly.

## Previous findings

- The previous report (of `36ed7ec`) had no finding (no R item). Its other remarks, for the record:
- C01 — repaired: §4.2 now says "`actual_relative_affine_outer` is the integer-key affine-row declaration of §§4.1–4.2: it specializes §3.4 part 1"; the Lean section comment is Layer 4; the Summary and §§3.3, 4.6, 4.9 agree.
- C02 — repaired (by the docstring option): §4.8 and the docstring say "C and R are arbitrary finite sets and the key action is an arbitrary MulAction: this target does not test the finite-box construction".
- C03 — repaired: §4.5 reads "Realizing every representative of an actual key requires a separate action on X", and adds that an empty admissible family can coexist with nonempty R.
- N01 — repaired: the Lean section comments run Layer 1, 2, 3, 4; the repeated paragraph of §3.4 part 1 is gone and §3.3 keeps the one copy, where `c_j` is introduced.
- N02 — repaired: §4.7 reads "need not preserve its filtered quotient".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §§4.1–4.2 / `actual_relative_affine_outer` (moved, docstring changed) | one row, one coordinate, q=−1, v=4, e=1/4, δ=0; keys 3, 5, 6; key −1 with δ=1 | k=3: ell=1, z=1/4, row 9/4≤4; k=5: ell=−1, z=0, 1≤5/4, row 15/4≤4; k=6: no z (needs \|z+2\|≤3/2, Re z≥0), row 9/2>4; k=−1: row −3/4≤5 | sound; signs of δ, e, key not needed | none |
| §3.3 sentence on the three sign binders | Lean signature read | no hypothesis on signs of `delta`, `e`, `key`; only `hreal`, `herr` | true | none |
| §3.4 part 3 / `recession_ray_unbounded` (moved) | p≥0, x₀=0, d=1; s=max(0,M)+1 | A d=−1≤0; x₀+s·d=s≥0 feasible; coordinate s>M | sound | none |
| §4.5 changed paragraph | Adm empty, P∋0, C=R={0}; F actual with key F=g·r | cover holds, no r realized; key(g⁻¹·F)=g⁻¹·g·r=r | sound | none |
| §4.7 changed sentence | filtered set empty | every subgroup preserves ∅, so "need not" is the right modality | sound | none |
| §4.8 / `target_iff_orbit_of_verified_lift` (docstring changed) | G trivial, X=Bool, Target=(·=true), key≡0, C=R={0}, lift=true; unrealizable c∈C; R⊆C | Target x ↔ x=true both sides; c=g•r=key(g•lift r), so realized; r=key(lift r)∈C by no-loss | sound | none |
| §4.8 *Needs:* (§§4.4–4.6 no longer dependencies) | Lean signature read | mentions neither `checkedCandidates`, `CompleteBounds` nor `permute` | true | N01 |
| §4.9 first sentence | against §§3.4 part 1, 4.2 | real key Fin d→ℝ in §3.4; integer key cast and reflected to ℚ in Lean | consistent | none |

The rows for the untouched statements stand as in the previous review, of `36ed7ec`.

No changed section cites another roadmap, so there is no supplier-citation table in this round.

- Source locators checked against the text: 0 in this round; the changed passages and the sampled sections falling in them (3.3, 3.4, 4.2, 4.5–4.8) carry no source locator. They were checked by the computations above.
- Library declarations opened at the pin: none new; the changed text cites no library declaration that the previous review did not open.
- Cross-roadmap citations resolved: the change adds none; a search of main and the open heads finds none of the README's citations or Lean names missing.
- Elaborated types: the 21 declarations are those of `36ed7ec` in a new order; the diff changes no signature line.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (12 declarations).
- Automatic checks: all passed. No change outside the roadmap folder.
- Pull request text: read against this head; it states the §4.8 conditional composition and the §4.5 restriction to representatives of actual keys, and the head contradicts no sentence of it.

Overlap check: read CertifiedModularFunctionComputation, IntegerHullsAndChvatalGomoryCuts, ParetoEfficiencyAndScalarization, ExactPenalties, FiniteAffineBoundTightening, ConvexLifting, InteriorPointMethods (scopes as in the previous review; the change adds no object); Farkas witnesses are shared with TensorProductCombinatorics §1.3 and ConvexAnalysisAndDuality §1.4, owner the pinned Tau Ceti file, cited here; nothing else shared.

Source independence: changed passages only; 6 changed passages (Summary, §§3.3, 4.2, 4.5, 4.8, two docstrings) compared with 1 source (Kaibel2010, Theorem 1), none shared; largest share Kaibel2010, 1 of 1 locators; arrangement not compared again, since the diff adds, removes or reorders no layer.

Research link: none found. The README rests on Farkas' lemma (Kaibel 2010, Theorem 1) and names as intended use the enumeration of integer keys in sibling roadmaps on vector-valued modular functions; no published result is named as using these statements (README only).

## Not verifiable

- Boyd–Vandenberghe, *Convex Optimization*: cited as background with no locator; nothing to verify against it.

## Source issues

- none

## For the human reviewers

- Scope: every one of the 12 statements of `Suggested.lean` was proved on a scratch copy in at most 15 lines (previous review; statements unchanged); no refereed source states them; the only locator is Kaibel2010 Theorem 1 (README, References).
- Scope: the text is framed as validators and supplied certificates (README §§1.1–2.2, 4.8); whether this is mathematics rather than a checker specification is yours to decide. Research link: none found.
- Scope: the pull request description credits drafting and source review to named AI tools (description, last paragraph).

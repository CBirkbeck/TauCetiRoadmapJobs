# Review of ReductiveGroups (pull request #2450 at 917b9c0)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines in this folder since `92bb039`; this round reads the pull request's title and description against the folder's change from `main` (335 lines) and against this head. Every sentence of the description about ReductiveGroups agrees with the diff and the head, and no change of the folder is left unstated: the new §3A.8, the reworded account of the pinned orbit theorems, the citations of §3A.8 from Layer 7, the Kostant comparison and the removal of one restated theorem from `Suggested.lean` are all named. No finding: accepted, with one format note carried over, not blocking. Nothing is left for a human to decide.

## N01 — The third input of §3A.8's reduction does not repeat that `k′/k` is finite and purely inseparable

The bullet (lines 2397–2398) reads alone as a statement about any `k′`; Milne's Lemma 7.21 assumes a finite purely inseparable extension, and the bullet relies on the `k′` of the first bullet. "for `k′/k` finite and purely inseparable" would make it readable alone.

## Previous findings

The previous report had no finding (R) and no small correction; its format note is accounted for here.

- N01 — not repaired: the third bullet of the reduction in §3A.8 is unchanged ("an fppf sheaf on `k`-algebras whose restriction to `k′`-algebras is represented …"). Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: §3A.8 gives `G/H` quasi-projective with an equivariant immersion and linearized ample `O(1)`, for `G` affine of finite type over any field, smooth or not | `GL₂`, line of `e₁`; `μ_p ⊂ 𝔾_m` in characteristic `p`, `𝔾_m` on `k²` by `(x, tᵖy)`, `m = (1,1)` | Stabilizer of `[e₁]` is `g₂₁ = 0`, orbit `ℙ¹`. Stabilizer of `[1:1]` is `tᵖ = 1`; orbit `ℙ¹` minus two points `≅ 𝔾_m`, projection `t ↦ tᵖ` | head's §3A.8 states exactly this; "immersion", not closed | none |
| Description: §3A.2 names the pinned local closedness over every field, so `orbit_locallyClosed` leaves `Suggested.lean` | pinned `LocallyClosed.lean`; `μ₃` on the line over `ℝ` at `1` | `isLocallyClosed_orbit` and `isOpen_orbitClosure_preimage_orbit` sit under `[Field k]` only; orbit `{(t − 1), (t² + t + 1)}` closed | agrees; the name occurs nowhere in the folder now | none |
| Description: which orbit theorems need `k` algebraically closed | variable blocks of the pinned file | Closed-point description under `[Field k] [IsAlgClosed k]`; local closedness under `[Field k]` | agrees with README Scope, contracts, Layer 3A hypotheses | none |
| Description: Layer 7 cites §3A.8 in §7.1 *Needs*, §7.3 sentence and *Needs*, and the Dependencies | the four hunks of the diff; `GL₂/B` | Each hunk present; `GL₂/B = ℙ¹`, quasi-projective hence separated | agrees | none |

The rows of the previous review for untouched statements stand as in that review, of `92bb039`.

- Description against the diff: 14 claims about this folder checked hunk by hunk (the 15 hunks of the README and 4 of `Suggested.lean`): §3A.8 at the end of Layer 3A; the supplier-contract additions (projective orbits, Chevalley's theorem, quotient recognition, ampleness, quasi-affine schemes); the rewording in the contracts, Scope and ownership and Layer 3A's standing hypotheses; §3A.6 over every field; §3A.2's `*In Tau Ceti:*` line; the removed declaration and the docstring; the Kostant comparison in the contracts and §9B.0; How to read the build; Layer 3A's target list; Dependencies of Layers 3A and 7; §§7.1 and 7.3; the Downstream consumers sentence. None contradicted, none missing. "Outside the three folders the diff has 0 paths": confirmed, the diff has six files in three folders.
- The title names the new roadmap only; the description states that two roadmaps on main are revised and what changes in each, and that no heading is removed or renumbered here (the diff removes none).
- Shared-folder paragraph: the six other open pull requests that change this folder are each named with an order or the rebase rule.
- Change outside the folder since `92bb039`: four lines of SchemeAndStackFoundations §1.29 (a source locator); this README cites neither §1.28 nor §1.29, so nothing here depends on it. The pins are unchanged since `92bb039`.
- Cross-roadmap citation resolved: QuasicoherentSheavesOnPrestacks §8.4, Dependencies and supplier contract at this head, name §3A.8 with the statement it makes.
- Seeded sample: no sampled target lies in a passage changed since `92bb039`; §§7.1 and 7.3 were checked against the description (row four).
- Dependency check: `depcheck: 39 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration with `lake env lean` on `Suggested.lean`: 12 `sorry` warnings and nothing else; no `set_option`.

Overlap check: read GroupSchemesOverABase, FlagVarieties, ChevalleyGroups; shared object: representability of `G/H`, owned here for affine groups of finite type over a field (§3.3 and §3A.8); GroupSchemesOverABase §4.1 extends it, FlagVarieties consumes the pinned closed-field case, ChevalleyGroups states nothing on it.

Source independence: changed passages only; the folder has no changed passage since `92bb039`, so nothing new was compared (previous round: 10 passages with 1 source, none shared); largest share milne; contents not compared, since no layer is added, removed or reordered.

Research link: §3A.8 is Chevalley's theorem on homogeneous spaces as in Milne 2017, Theorem 7.18 and Proposition 7.20; QuasicoherentSheavesOnPrestacks §8.4 uses it for Ben-Zvi–Francis–Nadler's perfectness of `[X/G]` in characteristic zero (2010). Resting on the README's downstream-consumer sentence and that roadmap's supplier contract.

Scope: mainstream mathematics — the one added target, §3A.8, is stated in J. S. Milne, *Algebraic Groups*, Cambridge Studies in Advanced Mathematics 170, Cambridge University Press 2017 (Theorem 7.18, Proposition 7.20), the venue read from the copy's own front matter; no cited work is the pull request author's.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

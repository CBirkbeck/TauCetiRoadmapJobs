# Review of ClassicalErgodicTheory (pull request #10412 at 788d2e9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `48c660c`. All of them are in item 2 of §3.5 (point realization): the proof route is replaced, a counterexample to the former route is added, and uniqueness is restated as equivalence by a measurable map that fixes almost every point, with a second counterexample. Both counterexamples were recomputed and hold, the new uniqueness statement was proved independently, and the fingerprint record (`strengthened` for §3.5 and §3.5 item 2) is right. Accepted with no finding and no small correction; four format notes, two of them on untouched text, none blocking; nothing is left for a human to decide.

## N01 — The first Check of §3.5 still says "its realization", which the new uniqueness statement no longer allows

The Check (README line 1361) says that the family `T t x = x + t` for `x ≠ 0`, `T t 0 = 0` has "its realization … translation on all of `ℝ`". Item 2 now says, correctly, that realizations are unique only up to an equivalence fixing almost every point (the swap of `0` and `1` gives another one). "A realization is translation" would agree with it.

## N02 — The uniqueness statement of item 2 carries no locator

The existence statement is attributed to Mackey; the new uniqueness statement names no source. It is true (the derivation is in the table below), so nothing depends on this; a locator in Mackey's paper or in Ramsay's or Zimmer's treatment of point realizations, if the author has one to hand, would let an implementer compare forms.

## N03 — Untouched text: README §0.11 (line 597), "compact extension of `ℝ` or of `ℤ`" has a second meaning

Carried from the previous review of this folder: the scope section hands "compact extensions" to ExtensionsAndCocyclesOfMeasurePreservingSystems, while §0.11 uses the words for a Lie group with compact normal subgroup. A clause separating the two would do. For a separate pull request.

## N04 — Untouched text: README `## Scope and ownership` (line 2816) does not name the sections HostKraSeminormsAndCubeMeasures uses

Carried from the previous review of this folder: that roadmap uses §§0.1, 0.8, 2.4 and 2.5. For a separate pull request.

## Previous findings

- The previous review of this folder (of another pull request) had no finding and no small correction.
- N01 of that review (§0.11's "compact extension") — not repaired; untouched, unaffected text; N03 above.
- N02 of that review (sections used by HostKraSeminormsAndCubeMeasures) — not repaired; untouched, unaffected text; N04 above.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| Changed, §3.5 item 2: the former route fails on `X = ℝ \ {0}`, `T t x = x + t` except `T (-x) x = 1` | Hypotheses; the a.e.-constant value; group law at `(1, -x)` | `T` differs from addition only on the line `t = -x` (measurable, each `T t` changed at one point); `T 0 = id` on `X`. For `u ≠ -x`: `T (t-u)(x+u) = x+t` if `t ≠ -x`, `= 1` if `t = -x`; both equal `T t x`. `T 1 (T (-x) x) = T 1 1 = 2`; `T (1-x) x = 1` | true as written |
| Changed: the theorem still holds on that instance | Conjugate translation of `ℝ` by `h : ℝ → ℝ \ {0}`, `h n = n + 1` for `n ∈ ℕ`, identity elsewhere | `h (h⁻¹ x + t) = x + t` unless `x ∈ ℕ₊` or `x + t ∈ ℕ`: countably many `x` per `t`; a flow on all of `X` | consistent with `exists_conullFlow_realization` |
| Changed: new route (curve `t ↦ T t x` mod a.e. equality; equivariant a.e., injective on a conull set) | Equivariance; injectivity | Curve of `T s x` is `t ↦ T t (T s x) = T (t+s) x` for a.e. `(x, t)` (Fubini). On `A = {x : T (-t)(T t x) = x for a.e. t}` (conull by Fubini), equal curves give `x = T (-t) T t x = T (-t) T t y = y` | both claims hold |
| Changed: uniqueness up to a measurable equivalence fixing almost every point | Flows `Φ`, `Ψ` with `Φ t = Ψ t` a.e. for each `t`; `μ = 0`; `Φ = Ψ` | `A = {x : Φ t x = Ψ t x for a.e. t}` conull; `Φ`-saturation of `A` is `{y : Φ s y ∈ A for a.e. s}`, measurable; `h (Φ s x) = Ψ s x` is well defined (apply `Ψ (-t)` at a common good `t`), injective by symmetry, equivariant, and `h = id` on `A` | true |
| Changed: "exchanging `0` and `1` in the translation flow changes it at some time at every point" | `Ψ t = σ ∘ (· + t) ∘ σ`; `x ∉ {0, 1}`, `x = 0`, `x = 1` | Fixed `t`: differs from `x + t` only at `x ∈ {0, 1, -t, 1-t}`. `x ∉ {0,1}`, `t = -x`: `1 ≠ 0`. `x = 0`: `σ (1+t) = 1+t ≠ t`. `x = 1`: `σ t = t ≠ 1+t` (generic `t`) | true; no nonempty set of agreement for all times |
| Affected, untouched: Checks of §3.5 against the new item 2 | Check 1 (`T t 0 = 0`); Check 3 (irrationals) | Translation is one realization of Check 1; others exist (row above), hence N01. Check 3's "`ℝ` is the only nonempty invariant set" agrees with the second row | consistent, wording note N01 |
| Affected, untouched: `exists_conullFlow_realization` (Lean) against item 2 | Statement read clause by clause; instance of the first row | Lean asks `X₀` measurable conull, `Φ` jointly measurable, invariance, `Φ 0 = id` and group law on `X₀`, `Φ t =ᵐ T t`: the existence half of item 2, unchanged; holds on the instance with `X₀ = X` | agrees with README |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.5 | MathematicalBilliards §§8.2–8.3 | yes, on `main`: `### 8.2 The flow`, `### 8.3 Liouville measure and reversibility` | yes: an `ℝ`-action with `MeasurableVAdd₂` fixing the singular set, and invariance of the Liouville measure | used by item 1 only; unchanged by this pull request |

- **Change.** 13 lines added, 5 removed, all in item 2 of §3.5; no heading, layer, item, needs line or Lean declaration changes; all 9 layers present with their titles. Outside the folder the pull request changes only its own fingerprint record.
- **Fingerprints.** §3.5 and §3.5 item 2 are both recorded `strengthened`; read at the base and at the head: the base asks for "uniqueness of `Φ` up to null sets", the head for an intertwining measurable equivalence between invariant conull sets, a statement that requires more. The kind is right.
- **Source locators checked: 0.** The change adds no locator, and none of the sampled sections (0.4, 0.8, 0.11, 1.0, 3.2, 3.3, 3.4a, 3.6, 4.3, 4.5, 5.5, 7.3, 8.4, 8.6, 8.9) lies in changed or affected text.
- **Library.** The pinned Tau Ceti was searched for a conull-flow or point-realization declaration: none, so no `*In Tau Ceti:*` line is owed for item 2. Needs line of §3.5 (`StandardBorelSpace`, Fubini, §0.1) covers the new route.
- **Elaboration.** `lake env lean` on `TauCetiRoadmap/ClassicalErgodicTheory/Suggested.lean`: 39 `sorry` warnings, no other message.
- **Automatic checks.** All passed; the one note, the bare `import Mathlib`, is never a finding. Dependency check: `depcheck: 158 roadmaps, 1094 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`.
- **Pull request text.** Title and description read against the head: two corrections in §3.5 item 2, the two instances as the README has them, the theorem unchanged; all agree. No section, declaration or supplier is removed, so nothing is left unstated.
- Overlap check: read HyperbolicDynamicsAndThermodynamicFormalism, MathematicalBilliards, ExtensionsAndCocyclesOfMeasurePreservingSystems; nothing shared with the change (none states a point realization or conull flows; MathematicalBilliards consumes §3.5). One other open pull request touches this folder and merges cleanly with this one; no id is dropped or added twice.
- Filed text: none found.
- Source independence: changed passages only. 1 passage (the new route and uniqueness sentences) compared with 0 sources: Mackey's paper is not among the texts available, and both instances are the pull request's own computations; largest share Sarig2023. No layer added, removed or reordered, so the contents were not compared.
- Research link: §3.5 item 2 is Mackey's point realization theorem (Mackey 1962, as the README cites it), which lets billiard and hard-sphere flows defined almost everywhere be treated as flows; Layers 7–8 carry the variational principle and Bowen's uniqueness of equilibrium states (Bowen 1972; Walters 1982). Rests on the README.
- Scope: mainstream mathematics — the change is a correction and adds no section, target or source. Headline targets rest on Bowen, Trans. Amer. Math. Soc. 164 (1972), and Misiurewicz, Astérisque 40 (1976), verified on their first pages in the previous review, and Walters, Springer GTM 79 (1982), not opened.

## Filed text

Filed text: none found.

## Not verifiable

- Mackey, Illinois J. Math. 6 (1962): not among the texts available to this review, so the attribution of item 2 was not read at the source; the changed statements were verified by computation and proof instead.
- The description's sentence that the new route and uniqueness statement are those Tau Ceti proves: the pinned Tau Ceti has no such declaration, and the linked library pull request was not read.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none

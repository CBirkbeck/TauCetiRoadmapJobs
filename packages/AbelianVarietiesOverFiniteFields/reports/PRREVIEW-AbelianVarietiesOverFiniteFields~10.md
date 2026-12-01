# Review of AbelianVarietiesOverFiniteFields (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. The one change in this folder is the GlobalNumberFields link in the supplier contracts (README line 2439): the old target did not exist, the new one is the archived roadmap, whose Layer 11 (orders and Picard groups) is the layer the bullet cites. No statement, locator, layer or Lean declaration changes, and there is no finding. Two small corrections and no format note, none blocking; nothing is left for a human to decide.

## C01 — The description's line count does not match the head

A reader sizing the pull request from its description gets the wrong figure. The description says "a human should read the diff (64 insertions, 40 deletions) before approving"; the diff from the merge base `e4921d5` to this head is 18 files, 60 insertions, 37 deletions. The text that would be right: "(60 insertions, 37 deletions)". The rest of what the description says about this folder holds at the head: one link to an archived roadmap, no anchor, no target added, removed or restated, `Suggested.lean` unchanged.

## C02 — Untouched text: README, supplier contracts, lines 2440–2441: the trace-dual criterion is credited to a layer that does not state it

The bullet reads "`O.IsGorenstein` with the trace-dual criterion" under GlobalNumberFields Layer 11. A reader who follows the (now working) link finds a Layer 11 that speaks of Gorenstein orders (line 588 of the archived README, "State that equivalence only for a Gorenstein order") but nowhere mentions a trace dual. The definition by invertibility of the trace dual is in the pinned Tau Ceti, `TauCeti/NumberTheory/NumberField/Global/Orders/Gorenstein.lean` (`traceDual` line 123, `IsGorenstein` line 371, `isGorenstein_iff_forall_isUnit` line 393), which this README's own "From Tau Ceti" contract already names at lines 2326–2327. No stated result depends on the attribution. For a separate pull request: say "and the Gorenstein orders of that layer, defined in Tau Ceti by invertibility of the trace dual (the file named above)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed supplier link, README line 2439 | Path from the roadmap folder, at `e4921d5` and at head | Old `TauCetiRoadmap/GlobalNumberFields/README.md`: absent at both. New `Completed/GlobalNumberFields/README.md`: present, "Layer 11: orders and Picard groups" at its line 571 | resolves to the cited layer | none |
| Cited content, lines 2440–2441: orders library and `O.IsGorenstein` | Archived Layer 11 (lines 571–627); pinned Tau Ceti; open GlobalNumberFields revision | Layer 11 defines `NumberFieldOrder`, `conductor`, `Pic`, `NarrowPic`, `IdealClassMonoid`, `Hom`, `mapPic`; "Gorenstein" at 588, no "trace dual". Tau Ceti `IsGorenstein` l.371. Revision defines it by trace dual (its l.872–884) | object supplied; attribution imprecise | C02 |
| 8.4 `isGorenstein_iff_forall_invertible` (Suggested l.115), fed by the citation; maximal order | `E = ℚ(i)`, `Λ = ℤ[i]` | `Tr(1)=2, Tr(i)=0, Tr(i²)=−2`; Gram `diag(2,−2)`; `Λ^∨ = ½ℤ[i]`, principal, invertible. PID: every ideal with multiplier ring `Λ` invertible. Both sides true | agrees | none |
| 8.4, non-maximal quadratic order | `Λ = ℤ[2i]`, basis `1, 2i` | Gram `diag(2,−8)`; `Λ^∨ = ½ℤ + (i/4)ℤ = (i/4)·ℤ[2i]`, principal, invertible; LHS true. RHS true by the pinned quadratic lemma (`isProperFractionalIdeal_iff_isUnit_of_finrank_eq_two`) | agrees | none |
| 8.4, Layer 11's regression order | `K = ℚ(∛2)`, `O = ℤ+2ℤα+2ℤα²`, `A = 8ℤ+2ℤα+2ℤα²` | `2α·2α = 4α² ∈ A`, `2α·2α² = 8 ∈ A`, `2α²·2α² = 8α ∈ A`, so `O·A ⊆ A`; `α·2α² = 4 ∉ A`, so `α ∉ (A:A)`. `A` proper, stated non-invertible: RHS false, so `O` non-Gorenstein | consistent with "non-Gorenstein cubic order" | none |

- Source locators checked against the text: none; the change adds or alters no locator and no sampled section lies in changed or affected text.
- Library declarations opened at the pin: Tau Ceti `NumberTheory/NumberField/Global/Orders/Gorenstein.lean` lines 118–126 and 365–396.
- Cross-roadmap citations resolved: the changed link, on main (`Completed/GlobalNumberFields`, Layer 11 at line 571) and at the open GlobalNumberFields revision, which keeps the folder under `Completed/` and Layer 11 at its line 860. All nine distinct relative links of the README resolve at this head.
- Record: `##` headings identical at `e4921d5` and at head; 11 layers, none removed or retitled; `Suggested.lean` unchanged.
- Overlap check: read CurvesOverFiniteFields, QuaternionArithmetic, AbelianSchemesAndArithmeticModuliPartII (main) and GlobalNumberFields (open revision); orders of number fields and their `IsGorenstein`: owner GlobalNumberFields Layer 11 (realised in Tau Ceti), cited here; Gorenstein orders in étale algebras: owner this roadmap 8.4, which QuaternionArithmetic cites (its lines 147, 2749) for the commutative case; CurvesOverFiniteFields and Part II own none of it. The overlap tool lists no open pull request changing this roadmap and no dropped id.
- Dependency check on this head: `depcheck: 42 roadmaps, 356 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: every check passed in the worker's run, including the targeted build. Elaboration with `lake env lean`: four `declaration uses sorry` warnings (lines 38, 89, 115, 148) and nothing else. The file is unchanged since the merge base, so no `#check` comparison or one-tactic probe was repeated.
- Previous review: no finding, so nothing to carry over.

Source independence: changed passages only; 1 passage compared (a link to a supplier roadmap, no source wording and no locator), none shared; arrangement not compared (no layer added, removed or reordered); largest share of locators by the References list: `hnr2009` and the two Marseglia papers.

Research link: The headlines are Waterhouse's elliptic trace list (Waterhouse 1969) and the classification of isomorphism classes in an isogeny class by ideals of orders, via Deligne (1969), Centeleghe–Stix (2015) and Marseglia (2020, 2021), the invariants of the LMFDB section `av.fq`; rests on the README's Summary and References.

## Not verifiable

- No source text was re-read: the change touches no locator and no sampled section.
- Non-invertibility of `A` in the cubic regression order was taken from the archived Layer 11 text, not recomputed; only the multiplier-ring half was computed.

## Source issues

- none

## For the human reviewers

- none

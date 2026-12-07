# Review of RiemannHypothesisStatementsAndConsequences (pull request #4172 at 1218a13)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/RiemannHypothesisStatementsAndConsequences/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `f141f54`. The change prefixes "LFunctions" to the four layer citations (3, 4, 5 and 8) in the *Needs:* paragraph of 11.1. On `main` these could be read as this roadmap's own Layers 3 and 8, and 8.4a needs 11.1, so that reading made a cycle. Every name the four citations carry is in the LFunctions layer now named, both on `main` and at this head (where this pull request also revises LFunctions). Each name is also consistent with 11.1's Dependencies and with this README's supplier contracts, and the Tau Ceti declarations on the changed lines say what 11.1 uses them for. There is no finding. One small correction concerns untouched text, and one format note concerns the changed line; neither blocks, and nothing is left for a human to decide.

## C01 — Untouched text (README, 8.4b *Needs:* line 365, Layer 8 Dependencies line 499, supplier contracts "From TauCetiRoadmap.LFunctions" line 1642): `dedekindZeta_logDeriv_eq` is cited as an LFunctions Layer 8 item, but that name is declared nowhere

A reader who looks for the identity `−ζ_K′/ζ_K = ∑ Λ_K(𝔞) N𝔞^(−s)` under this name finds nothing. The name does not occur in the LFunctions README, on `main` or at this head, nor at the pinned Tau Ceti or Mathlib. LFunctions records the identity in its scope paragraph for Layer 8 through Tau Ceti's `TauCeti.hasSum_idealTerm_vonMangoldt` and `TauCeti.LSeries_primeVonMangoldtCoeff_univ_eq_deriv_dedekindZeta_div` (both in `NumberTheory/ArithmeticDirichletSeries/Prime/DedekindZeta.lean`, on `Re s > 1`). The old name survives only in a ZerosOfLFunctions supplier note. The fix would be to name those two declarations in the three places. This belongs in a separate pull request; this change does not touch those lines.

## N01 — The changed citation "LFunctions Layer 3 `eventuallyEq_of_meromorphic_of_eqOn_halfPlane`" (line 1412) gives a Tau Ceti declaration without its namespace

LFunctions §3.5 cites it as Tau Ceti's `TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane` (`Analysis/Meromorphic/Continuation.lean`), and so does this README's "From Tau Ceti". "LFunctions Layer 3, with Tau Ceti `TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane`" would match the form the same paragraph uses for `ofSeries` and `dirichletData`.

## Previous findings

- The previous review read another revision of this roadmap (the one that moves published theory to the general roadmaps), not this pull request. It had no finding. Its two remarks, on that revision's description and on a [FormalProof] citation in a method line of 8.8a, concern passages that revision adds. Neither passage is in this head, which is `main`'s text plus the four citation labels, so neither remark applies here.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 11.1 L-functions bullet via LFunctions Layer 3 (Tau Ceti `eventuallyEq_of_meromorphic_of_eqOn_halfPlane`) | `ψ = 1`, `s = 1`; `ψ = χ₋₄` | Pin: `Meromorphic f`, `Meromorphic g`, `EqOn` on `σ < Re s` ⇒ punctured germs agree at every `z`. At `ψ = 1`, `s = 1`: normal form `0`, `riemannZeta 1 = −0.9769` | holds; values differ only at `1`, as "agree off `s = 1`" says |
| 11.1 cards, `ψ = 1`, via LFunctions Layer 4 `dirichletData_modOne` | `N = 1` | Pin: `dirichletData χ hχ = riemannZetaData`. `completedRiemannZeta 1 = (0.5772 − 2.5310)/2 = −0.9769`; normal form `0` | `EqOffZero` with `dirichletData` fails; holds with the normalized card |
| 11.1 cards via Tau Ceti `ofSeries_eq_normalized` (LFunctions Layer 0) | `dirichletData χ₄` | Pin hypotheses: three predicates, `polarOrder = 0` on `Re s > 1`, `completed 2 ≠ 0`. `completed 2 = 4 · (2π)⁻¹ · 0.91597 = 0.5831` | matches the README's hypotheses; `hne` satisfied |
| LFunctions Layer 8 comparison card, odd character mod `4∞` | `heckeData` (LFunctions §5.4), `dirichletData χ₄` | conductor `1·4 = 4` vs `χ.conductor = 4`; shift `1` vs `{1}` (`χ₄(−1) = −1`); `W = τ/(i√4) = 2i/2i = 1` vs `1` | agree |
| 11.1 Check, even quadratic mod `5` | `χ₅` | `χ₅(2) = −1`, `χ₅(−1) = χ₅(4) = 1` even; conductor `(5)` with no real place, shift `0`; `τ = √5`, `W = 1` | holds |
| 11.1 Check, quartic mod `5`, `χ(2) = i` | `χ`, `χ⁻¹` | `χ(3) = i³ = −i`, `χ(−1) = χ(4) = −1` (odd); value at `(2)`: `i`, through the inverse: `−i` | holds |
| 11.1 compatibility via LFunctions Layer 5 `of_induced` | `χ` mod `12` from odd `χ*` mod `3` | `χ(5) = χ*(2) = −1`, `χ(7) = 1`, `χ(11) = −1` (odd), `χ(2) = 0`; pin `of (χ.induced h) = of χ`, `(3)·∞ ∣ (12)·∞` | conductor `ratModulus 3`, not `12`: holds |

- **Changed citations resolved:** LFunctions Layer 3 (§3.5: the germ uniqueness through `TauCeti.eventuallyEq_of_meromorphic_of_eqOn_halfPlane`), Layer 4 (opening: Tau Ceti's `dirichletData`), Layer 5 (opening: `PrimitiveRayClassCharacter`, `.of`, `heckeLFunctionC`; §5.4 `heckeData`), Layer 8 (§8.1 comparison cards, Dirichlet against ray-class over `ℚ`). These are 4 of 4 citations, read on `main` (`33176e0`) and at this head. The pull request's own LFunctions revision keeps each in its layer: its §5.5 split stays in Layer 5. This README's 11.1 Dependencies ("LFunctions Layers 0, 3, 4, 5 and 8") and its supplier contracts (Layers 3, 4, 5, 8 lines) agree with the change.
- **Library declarations opened at the pin:** 11 at the Tau Ceti pin. `eventuallyEq_of_meromorphic_of_eqOn_halfPlane` is in `Analysis/Meromorphic/Continuation.lean`. `dirichletData`, `dirichletData_modOne`, `dirichletData_hasDirichletAgreement`, `_hasMeromorphicContinuation` and `_hasFunctionalEquation` are in `NumberTheory/LFunctions/Dirichlet/Basic.lean`, `ofSeries` and `ofSeries_eq_normalized` in `Data/Series.lean`, `ofSeries_riemannZetaData` in `Data/RiemannZeta.lean`, and `PrimitiveRayClassCharacter` and `of_induced` in `Hecke/Primitive.lean`. One more is in Mathlib: `completedRiemannZeta_one` (`NumberTheory/Harmonic/ZetaAsymp.lean`). For C01: `hasSum_idealTerm_vonMangoldt` and `LSeries_primeVonMangoldtCoeff_univ_eq_deriv_dedekindZeta_div` (`ArithmeticDirichletSeries/Prime/DedekindZeta.lean`).
- **Record:** no heading, layer, item or Lean declaration removed, renumbered or retitled (5 layers at the merge base, the same 5 here); `Suggested.lean` unchanged; the family index unchanged.
- **Cycle:** 8.4a's *Needs:* (line 296) cites 11.1, so the merge-base reading of "Layer 8" as this roadmap's own closed 8.4a → 11.1 → Layer 8. LFunctions cites nothing of this roadmap.
- **Dependency check:** `depcheck: 51 roadmaps, 251 edges, 0 problem(s)`. Automatic checks at this head: all passed. Nothing changed outside the folders the pull request lists.
- **Elaboration:** `lake env lean` on `Suggested.lean`: 13 warnings, every one `declaration uses sorry`; nothing else.
- **Overlap check:** read LFunctions (Layer 8 and scope), ZerosOfLFunctions (supplier note on the von Mangoldt identity) and GeneralizedRiemannHypothesisFromWindowBounds (consumer of 11.1's equivalence). The one shared object is the comparison card of primitive Dirichlet and primitive ray-class characters, owned by LFunctions §8.1. 11.1 cites it and adds only the equivalence and the normalized comparison at conductor one, as this README's scope section says. The other open revision of this roadmap leaves the 11.1 *Needs:* paragraph as on `main`, so the two merge here in either order. No open pull request drops an id this roadmap cites.
- **Downstream use:** not run, this being a review of the change, which alters no statement.
- **Source independence:** changed passages only: 4 changed lines, all citation labels of roadmap layers, with no source text and no locator. Nothing to compare (0 passages, 0 sources). Arrangement not compared, as no layer is added, removed or reordered. The largest share of locators is [FormalProof], as in the previous reviews.
- **Research link:** 9.2–9.5 state the predicates in which Alpöge's announced formal proof (20 November 2026) of the Riemann hypothesis for Dirichlet L-functions is stated; 9.7–9.9 are the classical conditional consequences (Littlewood 1928; Titchmarsh–Heath-Brown, Ch. XIV; Davenport §§18, 20). 11.1 supplies the Dirichlet/ray-class identification they read. Rests on the README's Summary and References.

## Not verifiable

- The seeded sample's source locators (3.2a, 8.4a, 8.4b, 8.8, 8.8a, 9.2–9.9, 10.2, 10.3) are outside the changed passages and were not re-read. 11.1, the one sampled target the change touches, cites roadmaps and libraries only, and those were checked above.

## Source issues

- none

## For the human reviewers

- none

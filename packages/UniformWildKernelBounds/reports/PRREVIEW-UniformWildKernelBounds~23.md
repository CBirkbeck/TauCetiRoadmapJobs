# Review of UniformWildKernelBounds (pull request #3292 at 8c8e887)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/UniformWildKernelBounds/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `56d1dec`. The one finding of the previous review is repaired: the Route of 3.15 now says that, for a group unramified at `v₀`, (GWᶜˡ) "can fail" when `L_0` omits the unramified classes, which the example beside it shows (sides `81` and `27`, recomputed) and which the instance with equality `27 = 27` no longer contradicts. No finding and no small correction; one format note on untouched text, not blocking. The scope and the licence of the formal proof stay with the human reviewers.

## N01 — Untouched text: 0.2 and 0.3 state results that [FormalProof] proves but carry no method label

Carried over from the previous reviews; for a separate pull request.

## Previous findings

- R01 — repaired: "for a group unramified at `v₀`, (GWᶜˡ) can fail at `w = 0` when `L_0` does not contain the unramified classes" (Route of 3.15, line 1260); the example and the rest of the paragraph are unchanged.
- N01 — not repaired (untouched text): carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| "(GWᶜˡ) can fail at `w = 0` when `L_0` omits the unramified classes" (changed) | `ℓ = 3`, `G_{ℚ,{3,∞}}`, `D_0 = G_{ℚ_17}`, `M = 𝔽_3`, `L_3 = H¹` (order 9), `L_0 = 0` | `#H¹_L = 3` (17 ≡ −1 mod 9 splits in the cubic field); left `3·(3·3)·3 = 81`; right `3·1·(9·1) = 27` | fails: "can fail" true |
| Same sentence, the instance that refuted "as soon as" | same model, `L_3 = H¹_{ur}` (order 3), `L_0 = 0` | left `1·9·3 = 27`; right `3·3·(3·1) = 27` | holds; consistent with "can fail" |
| "for `G_{ℚ,{3,17,∞}}` both are `81`" (same parenthesis) | `H¹(μ_3) = ⟨3, 17⟩`; 17 a cube in `ℚ_3`, 3 not; `17 ≢ 1 mod 3` | `#H¹_L = 3`, left `81`; `#H¹_{L*} = 3`, right `3·3·9 = 81` | equality, as stated |
| (GWᶜˡ) as stated in (c₀ᶜˡ), which the sentence cites | its Check, `Γ_N = G_{ℚ,{3,∞}}`, `W = {3}`, `M = 𝔽_3`, `L_3 = H¹` | left `3·3·3 = 27`; right `3·1·9 = 27` | equality, as the Check says (`ℓ³`) |

The rows of the previous review for untouched statements stand as in that review, of `56d1dec`.

- Source locators checked against the text: none; the change cites no source, and none of the fifteen sampled sections is changed or cites the changed sentence.
- Cross-roadmap citations resolved on `main`: ArithmeticGaloisDuality R02.5.1 (README line 6380) and R02.4.4 (line 3087), both cited in the changed paragraph.
- Library declarations opened: none needed; `Suggested.lean` is unchanged and declares nothing.
- Automatic checks: all passed when run again on this head. Dependency check: `depcheck: 45 roadmaps, 416 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, no messages; no declaration to `#check` or to probe.
- Record: no heading removed, added or retitled; the 8 layers of the README at the merge base keep their ids. Against the base, the pull request changes this README only.
- Pull request text: title and description agree with the head; the description states the failure for the example only (`ℓ = 3`, sides `81` and `27`), which the change leaves true.

Overlap check: read HeckeIdealsAndTaylorWilesRelations, ReducibilityIdealsAndUltrafilterPatching, BernoulliBoundsForClassGroupEigenspaces, and the supplier ArithmeticGaloisDuality; nothing shared. The change adds no object; the Taylor–Wiles datum is owned by HeckeIdealsAndTaylorWilesRelations §4.2a and the formula by ArithmeticGaloisDuality R02.5.1.

Source independence: changed passages only; 1 passage compared with 1 source ([FormalProof], Lean declarations with no prose), none shared. Largest share of the locators: [FormalProof]; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: the window theorem (7.4–7.6) bounds étale wild kernels of abelian fields uniformly, within the family's route to the Riemann hypothesis for Dirichlet L-functions ([FormalProof], Alpöge); 3.15 uses the Greenberg–Wiles formula (Darmon–Diamond–Taylor, Theorem 2.18, as ArithmeticGaloisDuality R02.5.1 cites it) in Taylor–Wiles patching. Rests on the README's Summary and References.

## Not verifiable

- Another open pull request (#3027) is reported to touch this roadmap; its head was not available, so whether it changes 3.15 and which of the two is rebased on the other was not checked. Ownership against that pull request was not checked.

## Source issues

- none

## For the human reviewers

- Scope: the main source is [FormalProof], an announced, unrefereed Lean formalisation by one author; the clauses of 3.15 cite it for the Selmer conditions and the ramification set (README, References).
- Licence: the licence of the [FormalProof] repository was not determined; the roadmap cites file paths and declaration names only, no text.

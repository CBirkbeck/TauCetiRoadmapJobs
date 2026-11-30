# Review of SecondKindIntegralEquations (pull request #3257 at 2b3a778)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no findings, and its two small corrections (the finite-rank operator in the route of §2.1, the closing clause of the first Check of §3.2) and two format notes are all repaired; the rewritten route of §2.1 was recomputed and is correct. There are no new findings, small corrections or format notes. The locators into the four books remain unchecked, because no legal copy is readable; that and the author's prior formalization are left to the human reviewers.

## Previous findings

The previous report (of `34d7074`) had no findings (R); its small corrections and format notes are accounted for here.

- C01 — repaired: "compose with a continuous projection Q of X onto the finite-dimensional N(I − A). If m < n, the operator TQφ = Σ_(i≤m) P(Qφ, aᵢ) bᵢ is bounded of finite rank, so A − TQ is compact".
- C02 — repaired: "Outside that range it can be strictly larger: at a = 0, s = −1/2 one gets q = 1/4, the bound 2 and the exact value 2/3."
- N01 — repaired: "a₁, …, aₘ in Y, not necessarily in N(I − B), with P(φᵢ, aₖ) = δᵢₖ".
- N02 — repaired: "The hypothesis of infinite dimension is needed in both statements".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 route: I − A + TQ injective (m < n) | general; φ with φ − Aφ + TQφ = 0, paired with ψₖ, k ≤ m | P((I − A)φ, ψₖ) = P(φ, (I − B)ψₖ) = 0; P(TQφ, ψₖ) = Σᵢ P(Qφ, aᵢ)δᵢₖ = P(Qφ, aₖ); so TQφ = 0, φ = Qφ = Σ cᵢφᵢ, cₖ = P(φ, aₖ) = 0 | true | none |
| 2.1 route: contradiction with surjectivity | right side b_(m+1), paired with ψ_(m+1) | left: 0 + Σ_(i≤m) P(Qφ, aᵢ)δ_(i,m+1) = 0; right: P(b_(m+1), ψ_(m+1)) = 1 | 0 = 1, true | none |
| 2.1 route: boundedness of TQ | ℓ², P(x, y) = ⟨Jx, y⟩, J discontinuous off e₁, A = B = projection on e₁, a₁ = e₁ + v | φ ↦ P(φ, a₁) unbounded; φ ↦ P(Qφ, a₁) = φ₁·P(e₁, a₁) = φ₁, bounded; Q exists by Hahn–Banach | true | none |
| 2.1 route: "the case m > n is symmetric" | S Q′ψ = Σ_(i≤n) P(bᵢ, Q′ψ) aᵢ on Y, Q′ onto N(I − B) | pairing with φₖ: P(bₖ, Q′ψ) = 0 for k ≤ n; right side a_(n+1) paired with φ_(n+1): 0 = 1; needs B compact, Y complete: both in `finrank_ker_one_sub_eq` (`hB`, `[CompleteSpace Y]`) | true | none |
| 2.1 Check on 𝕜² (cited by the route) | I − A rows (0,1),(0,0), m = n = 1 | N(I − A) = span e₁, N(I − B) = span e₂; a₁ = e₁, b₁ = e₂: P(e₁, e₁) = 1, P(e₂, e₂) = 1; a₁ ∉ N(I − B) | agrees with "not necessarily in N(I − B)" | none |
| 3.2 Check, closing clause | (a, s) = (0, −1/2), (2, 0) | q = 1/4, bound (1 + 1/2)/(1 − 1/4) = 2, exact 1/(1 + 1/2) = 2/3; at (2, 0): bound 1 = exact 1, consistent with "can be" | true | none |
| 1.1 second Check, "both statements" | identity on 𝕜² | compact; ‖x‖ ≤ 1·‖Ax‖; spectrum {1}, 0 not in it | true | none |

The rows for the statements the change does not touch stand as in the previous review, of `34d7074`.

- Source locators checked against the text: 0; the change adds no locator, and Kress Lemma 4.14, p. 52, cited in the changed passage, is unreadable like the rest.
- Library declarations in the changed passage checked at the pin by `#check` output of the elaboration: `TauCeti.isFredholm_one_sub` and `ContinuousLinearMap.index_one_sub_eq_zero` (compact K on a complete normed space over an RCLike field: index of 1 − K is 0), as the route uses them for A − TQ.
- Cross-roadmap citations in changed passages: none added or changed; the citation resolver reports none missing.
- Automatic checks on this head: all pass. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: no error, 26 `sorry` warnings and the `#check` output only; no `set_option`. The change touches no Lean file, so the `#check @name` comparison and the one-tactic probe stand as in the earlier reviews.
- No file outside the folder is changed; no layer is added, removed or reordered.
- Pull request title and description read against this head: nothing contradicted (suppliers, 26 + 2 statements, pins), nothing a reader must know left out; the change is to a proof route and two Checks.

Overlap check: read RungeKuttaOrderTheoryAndBSeries, ParabolicAndSpectralGalerkinMethods, RegularizationOfLinearIllPosedProblems, GalerkinMethodsAndLagrangeFiniteElements, FastAndNonequispacedFourierTransforms, QuadratureRulesAndPeanoKernels (as in the previous reviews; the change adds no object); nothing shared beyond what is cited. The Pólya–Steklov criterion: owner QuadratureRulesAndPeanoKernels §4.1, cited. Zero in the spectrum of a compact operator: owner BanachAlgebras §8.1, cited. Volterra existence under a separable bound: owner AsymptoticExpansions §10.1, named in the Scope. The overlap listing now also names the open roadmaps BoundaryIntegralEquationsAndBoundaryElements and GaussQuadratureErrorsAndExtrapolation as close in vocabulary; their scope was not read in this incremental re-review, since the change adds no object and they are later, open work.

Source independence: changed passages only; 0 passages compared with 0 sources, because none of the four books could be read (the rewritten route of §2.1 cites Kress Lemma 4.14 and Theorem 4.15 and could not be set beside them); largest share Kress, 30 of 56 locators; the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 3–5 are the collectively compact and projection theory that Kress (2014) and Atkinson (1997) apply to boundary integral equations, named in the README as the downstream consumer; Layer 7 is the Volterra collocation theory of Brunner (2004). Rests on the README's Summary, Downstream consumers and References; the sources were not read.

## Not verifiable

- Kress Lemma 4.14, p. 52, and Theorem 4.15, p. 53, cited in the changed route of §2.1: Kress (2014) is behind the publisher's paywall and is cited by locator alone.
- Every other locator into Kress (2014), Atkinson (1997), Brunner (2004) and Atkinson–Han (2009), including the fifteen sampled targets: as in the previous reviews, no legal copy is readable.
- Whether Kress's own proof of Theorem 4.15 composes the finite-rank operator with a projection, as the route attributed to "Kress's proofs" now does: the mathematics was checked directly, the book was not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kress (2014) has the largest share of the locators (30 of 56); neither its text nor its table of contents could be read, so wording and section-level arrangement were not compared with it, nor with the other three books.
- **Licence.** The README's "Prior formalization" section says the author's own repository lean-NASC (Apache-2.0, `NASC/IntegralEquations.lean`, commit 92a6dba) states these targets; it was not opened to compare names and statements with `Suggested.lean`.

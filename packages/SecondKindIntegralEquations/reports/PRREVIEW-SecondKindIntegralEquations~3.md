# Review of SecondKindIntegralEquations (pull request #3257 at 34d7074)

**Verdict:** accepted

**Summary.** Accepted: the four findings of the previous review (the biorthogonal bases in the route of §2.1, the Check of §3.2, the ownership of the spectral facts in §1.1, the sentence on norm convergence in the Summary) are repaired, and the repairs introduce no false statement. There are two small corrections (the finite-rank operator in the route of §2.1 is not bounded as written when the pairing is discontinuous; one clause of the new Check in §3.2 overstates) and two format notes, none blocking. The locators into the four books remain unchecked, because no legal copy is readable; that and the author's prior formalization are left to the human reviewers.

## C01 — The finite-rank operator of the route in §2.1 need not be bounded, since the pairing is not assumed continuous

The route (README lines 184–186) says that "adding the finite-rank operator built from the aᵢ and bᵢ to A would give a compact operator", and two sentences later that "The pairing need not be continuous". The operator one builds from the aᵢ and bᵢ is Tφ = ∑ P(φ, aᵢ) bᵢ, and φ ↦ P(φ, aᵢ) is then a linear functional with no reason to be continuous: on X = Y = ℓ² with P(x, y) = ⟨Jx, y⟩, J the identity on e₁ and a discontinuous linear bijection J′ of e₁^⊥, and A = B the projection onto e₁, the choice a₁ = e₁ + v gives P(x, a₁) = x₁ + ⟨J′x′, v⟩, unbounded for suitable v. The Lean statements take a bare bilinear map `P : X →ₗ[𝕜] Y →ₗ[𝕜] 𝕜`, so an implementer meets this.

The repair is one clause: use TQ, with Q a continuous projection of X onto the finite-dimensional N(I − A) (or the Riesz projection onto the generalized nullspace). T is bounded on a finite-dimensional space, so TQ is compact, and the argument is unchanged: if φ − Aφ + TQφ = 0, pairing with ψₖ gives P(Qφ, aₖ) = 0 for k ≤ m, so TQφ = 0, φ ∈ N(I − A), Qφ = φ and φ = 0. The three statements of §2.1 are unaffected.

## C02 — "Outside that range it is only an upper bound" is not true at s = 0

In the first Check of §3.2 (line 280) the bound equals the exact value also at some points outside the range a < 1, max(a, 0) ≤ s < 1: for s = 0 and any a ≠ 1 (for example a = 2) one has q = 0, the bound (|1 − a| + 0)/|1 − a| = 1 and the exact value 1/(1 − 0) = 1. "Outside that range it can be strictly larger: at a = 0, s = −1/2 …" says what the instance shows. The instance itself is right (q = 1/4, bound 2, exact value 2/3).

## N01 — In the route of §2.1, "a₁, …, aₘ in Y (not in N(I − B))" can be read as a claim that the aᵢ lie outside the nullspace

For A = I on 𝕜ⁿ every element of Y is in N(I − B). "in Y, not necessarily in N(I − B)" is unambiguous.

## N02 — The second Check of §1.1 still says "both headlines"

The second statement is now a proved Check and no headline (line 112); "in both statements" would agree with the text above it.

## Previous findings

- R01 — repaired: "By nondegeneracy there are a₁, …, aₘ in Y (not in N(I − B)) with P(φᵢ, aₖ) = δᵢₖ and b₁, …, bₙ in X with P(bᵢ, ψₖ) = δᵢₖ"; a Check gives the Jordan-block instance. See C01, N01.
- R02 — repaired: "When a < 1 and max(a, 0) ≤ s < 1 it equals (1 − a + s)/((1 − s)(1 + s − a)) = 1/(1 − s)"; recomputed, true. The added closing clause overstates (C02).
- R03 — repaired: "BanachAlgebras §8.1 owns the rest of the spectral picture on a complete normed space over an RCLike field"; the Scope lists it under "Not owned"; the spectral statement is "a proved Check … not owned here".
- R04 — repaired: "for a measure without atoms and a nonzero operator its operators do not converge in norm".
- C01 — repaired: the sentences on a Tau Ceti module for strong convergence and on a module for Volterra transforms are gone; no "module on" remains.
- C02 — repaired: "on Banach spaces" in §1.1 and the Mathlib contract; "for compact K on a Banach space over an RCLike field" for `TauCeti.isFredholm_one_sub`.
- C03 — repaired: the description lists QuadratureRulesAndPeanoKernels under "Suppliers, on main", ConditioningAndPerturbation without a number, BanachAlgebras §8.1 and AsymptoticExpansions §10.1 as boundaries, "Suppliers, open PRs: none".
- C04 — repaired: the Scope names AsymptoticExpansions §10.1 with the equation h(x) = ∫ₓᵇ K(x, v)(J(v) + ψ(v)h(v)) dv and says how Layer 6 differs.
- N01 — repaired: "Throughout, a < b. With a = b and no cell the predicate below holds for every operator."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 route: dual elements | 𝕜², I − A rows (0,1),(0,0), B = Aᵀ | N(I−A) = span e₁, N(I−B) = span e₂; P(e₁, a₁ = e₁) = 1, P(b₁ = e₂, e₂) = 1; a₁ ∉ span e₂ | Check true | none |
| 2.1 route: finite-rank modification | ℓ², P(x,y) = ⟨Jx,y⟩, J discontinuous off e₁, A = B = projection on e₁, a₁ = e₁ + v | JA = AJ so adjoint; P(x, a₁) = x₁ + ⟨J′x′, v⟩ unbounded; with TQ: P(Qφ, aₖ) = 0 ⇒ φ = 0 | route incomplete; statements true | C01 |
| 3.2 Check, scalar bound | (a, s) = (1/2, 3/5), (0, −1/2), (2, 0), (−1/2, −1/2) | q = 0.12, 2.5 = 1/(1−s); q = 1/4, 2 vs 2/3; q = 0, 1 vs 1; q = 0, 4/3 vs 2/3 | identity true on stated range; equality also at s = 0 | C02 |
| 3.2 Check, algebra | a < 1, max(a,0) ≤ s < 1 | denominator 1 − a − (s − a)s = (1 − s)(1 + s − a); numerator 1 + s − a; 1 + s − a ≥ 1 | true | none |
| 1.1 zero in the spectrum (docstring changed) | 𝕜² identity; ℓ² diag 1/(n+1); field of BanachAlgebras §8.1 | σ = {1}; σ = {1/(n+1)} ∪ {0}; both statements over RCLike, so they differ in completeness only | true, proved in file | N02 |
| Summary sentence on the Nyström operators (5.1) | Dirac mass with one-point rule; A = 0 | Dirac: Aₙ = A, excluded by "without atoms"; A = 0: excluded by "nonzero"; else ‖A − Aₙ‖ ≥ ‖A‖ > 0 | true | none |
| 4.3 standing a < b | a = b, N = 0; a < b, N = 0 | `Fin 0` empty: predicate holds for every P; theorems carry `a < b` and `t 0 = a`, `t (last) = b` | sentence true | none |

The rows for the statements the change does not touch stand as in the previous review, of `6b7e81c`.

- Source locators checked against the text: 0; the one locator the change adds (Kress Lemma 4.14, p. 52) is unreadable like the rest.
- Library and roadmap passages opened: BanachAlgebras §8.1 on main (README lines 1856–1884: RCLike, complete normed space, finitely many eigenvalues of modulus ≥ ε, countable nonzero spectrum, 0 in the spectrum in infinite dimension); AsymptoticExpansions §10.1 (lines 1031–1045: the equation, the separable bound, Picard iteration); ConditioningAndPerturbation §1.1 and QuadratureRulesAndPeanoKernels §4.1 headings exist.
- Cross-roadmap citations in changed passages resolved: 4 of 4 (BanachAlgebras §8.1, AsymptoticExpansions §10.1, ConditioningAndPerturbation §1.1, QuadratureRulesAndPeanoKernels §4.1), all on main.
- Automatic checks rerun on this head: all pass. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: no error, 26 `sorry` warnings and the `#check` output only. The change to the file is one docstring; no signature changed, so the `#check @name` comparison and the one-tactic probe stand as in the previous review.
- No file outside the folder is changed; no layer is added, removed or reordered.
- Pull request text read against this head: nothing contradicted, nothing a reader must know left out.

Overlap check: read RungeKuttaOrderTheoryAndBSeries, ParabolicAndSpectralGalerkinMethods, RegularizationOfLinearIllPosedProblems, GalerkinMethodsAndLagrangeFiniteElements, FastAndNonequispacedFourierTransforms, QuadratureRulesAndPeanoKernels (as in the previous review; the third list is empty); nothing shared beyond what is cited. The Pólya–Steklov criterion: owner QuadratureRulesAndPeanoKernels §4.1, cited. Zero in the spectrum of a compact operator: owner BanachAlgebras §8.1, now cited, kept here only as a proved Check without completeness. Volterra existence under a separable bound: owner AsymptoticExpansions §10.1, now named in the Scope.

Source independence: changed passages only; 0 passages compared with 0 sources, because none of the four books could be read (the rewritten route of §2.1 cites Kress Lemma 4.14 and could not be set beside it); largest share Kress, 30 of 56 locators; the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 3–5 are the collectively compact and projection theory that Kress (2014) and Atkinson (1997) apply to boundary integral equations, named in the README as the downstream consumer; Layer 7 is the Volterra collocation theory of Brunner (2004). Rests on the README's Summary, Downstream consumers and References; the sources were not read.

## Not verifiable

- Kress Lemma 4.14, p. 52 (existence of dual elements in a dual system), the locator the change adds in §2.1: Kress (2014) is behind the publisher's paywall and is cited by locator alone.
- Every other locator into Kress (2014), Atkinson (1997), Brunner (2004) and Atkinson–Han (2009), including the fifteen sampled targets: as in the previous review, no legal copy is readable.
- Whether Kress's own proof of Theorem 4.15 composes the finite-rank operator with a projection (C01): the mathematics was checked directly, the book was not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kress (2014) has the largest share of the locators (30 of 56); neither its text nor its table of contents could be read, so wording and section-level arrangement were not compared with it, nor with the other three books.
- **Licence.** The README's "Prior formalization" section says the author's own repository lean-NASC (Apache-2.0, `NASC/IntegralEquations.lean`, commit 92a6dba) states these targets; it was not opened to compare names and statements with `Suggested.lean`.

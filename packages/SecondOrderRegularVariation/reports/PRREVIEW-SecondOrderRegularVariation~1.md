# Review of SecondOrderRegularVariation (pull request #9551 at c8e26a5)
**Verdict:** accepted

**Summary.** Accepted: no blocking mathematical, ownership, dependency or signature defect was found. There are no small corrections and one format note. The two external Lean comparisons remain unverified because the source service could not retrieve those files; human final approval remains required. Two errors found in neighboring, unused results of the cited preprint are recorded below and do not affect these targets.

## N01 — The mathematical notation uses LaTeX delimiters throughout.

In `TauCetiRoadmap/SecondOrderRegularVariation/README.md`, beginning at line 3, replace dollar delimiters and TeX commands with the repository's Unicode or code-span notation, preserving the formulas.

## Verified sound

The headline targets are §1.1's recovery and characterization, §2.1's compact uniformity, §2.2's limiting-constant equivalence, §2.3's normalized two-sided bound, §3.1's weighted integration equivalences and inherited laws, §3.2's representation, and §4.1's generalized inversion. All are stated in `TauCetiRoadmap/SecondOrderRegularVariation/Suggested.lean`; none requires a missing carrier. Unless specified otherwise, the computations below use positive arguments, F(t)=t+1, α=1, ρ=−1, A(t)=−1/(t+1), and Q(t,x)=(F(tx)/F(t)−x^α)/A(t). Limits in the value columns are as t tends to infinity.

| Statement | Instances tried | Computed left side | Computed right side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| First-order predicate | F=t+1; zero function | F(2t)/F(t)→2; zero fails eventual positivity | 2^1=2 | Agrees; zero excluded | None |
| §1.1 rate | ρ=−1,0; x=1,2 | K₋₁(1)=0; K₋₁(2)=1/2; K₀(2)=log 2 | Integrals: 0, 1/2, log 2 | Agrees | None |
| §1.1 cocycle and continuity | ρ=−1; x=2,y=3 | K₋₁(6)=5/6 | 1/2+(1/2)(2/3)=5/6; continuous rational function on x>0 | Agrees | None |
| §1.1 SignedNull | A=−1/(t+1), A=0, A=1 | Limits 0,0,1; eventual signs negative, neither, positive | Only the first meets nullity and strict-sign requirements | Negative controls excluded | None |
| §1.1 Second | Default model; exact power F=t | Q(t,2)=1; exact-power quotient=0 | 2K₋₁(2)=1 | Model agrees; exact power excluded | None |
| §1.1 indices | Default model | F(2t)/F(t)→2; abs(A(2t)/A(t))→1/2 | 2^1=2; 2^(−1)=1/2; −1≤0 | Agrees | None |
| §1.1 SignedNull.index_nonpos | A=1/t; attempted A=t | Indices −1,+1; limits 0,+∞ | Nullity accepts −1 and excludes +1 | Agrees | None |
| §1.1 characterize | F=t+1; input auxiliary 2A | h(x)=(x−1)/2 | c=1/2, ρ=−1; c xK₋₁(x)=(x−1)/2; c(2A)=A | Rescaling agrees | None |
| §1.1 functional identity | Default model; x=2,y=3 | S_t(6)=5/6 | S_t(2)+(LA)(2t)/(LA)(t)·S₂ₜ(3)=1/2+(1/2)(2/3) | Agrees | None |
| §1.2 unique | B=−1/t; wrong B=2A | B/A→1; quotient for 2A at x=2 is 1/2 | Required quotient=1 | Equivalent auxiliary accepted; double scale rejected | None |
| §1.2 changeAux | B=−1/t | B/A=(t+1)/t→1; Q_B(t,2)=t/(t+1)→1 | 2K₋₁(2)=1 | Agrees | None |
| §1.2 tilt | p=2; x=2 | New normalized quotient=4 | 2³K₋₁(2)=4 | Agrees | None |
| §1.2 Second.rpow | p=−1; x=2 | New auxiliary=1/(t+1); quotient=(t+1)/(2(2t+1))→1/4 | 2⁻¹K₋₁(2)=1/4 | Reciprocal sign agrees | None |
| §1.2 Second.of_rel_error | G=F(1+t⁻²); wrong perturbation F(1+t⁻¹) | Relative errors divided by A tend to 0 and −1; Q_G(t,2) tends to 1 and 2 | Required error=0; required quotient=1 | Negligible perturbation works; larger one excluded | None |
| §1.2 witnesses | α=0; ρ=−1 and 0 | F=1+1/t gives Q(t,2)=1/2; F=log t gives Q(t,2)=log 2 | K₋₁(2)=1/2; K₀(2)=log 2 | Both regimes nonempty | None |
| §1.2 exact witness formulas | General α; L=1+t^ρ or log t | S_t(x)=(x^ρ−1)/ρ or log x | Kρ(x) in each regime | Exact, including tx<1 | None |
| §2.1 compact | Default model; [1/2,2], {1}, empty [2,1] | Error identically 0; singleton error 0; no points in empty interval | Uniform error bound 0 | Agrees | None |
| §2.1 Egorov route | a=b=1 | Excluded lengths ≤1/4+1/4=1/2 | Available interval [1,2] has length 1 | A comparison point remains | None |
| §2.2 expansion, both directions | Default model, c=1; reconstructed F=t(1+1/t) | (F/t−1)/A=−(t+1)/t→−1; reconstructed Q(t,2)=1 | 1/ρ=−1; 2K₋₁(2)=1 | Agrees | None |
| §2.2 excluded endpoint | F=log t, α=ρ=0 | F(t)→∞, so no finite positive limiting constant | Hypothesis ρ<0 fails | Exclusion necessary | None |
| §2.3 drees | Default model; c=1 | B=−1/(t+1)=A; error=0 for every admissible x | ε·max(x^δ,x^(−δ))>0 | One B works for all tolerances | None |
| §2.3 original-auxiliary Check | F=t+1; A=−1/t; δ=1/2, x→∞ | Error=abs(x−1)/(t+1); divided by ε√x tends to ∞ at fixed t | Claimed normalized bound uses B=−1/(t+1), giving error 0 | Normalization is necessary | None |
| §2.3 zero second index | F=log t, A=1/log t, α=ρ=0 | Q(t,x)=log x exactly | K₀(x)=log x; B=A | Agrees at both multiplier ends | None |
| §3.1 weight | θ=1 and θ=−2 | w(s)=s+1 and s⁻²+s⁻³ | s^(θ−1)F(s) gives those functions | Agrees | None |
| §3.1 prim | θ=1,a=0; t=a | P(t)=t²/2+t; P(a)=0 | Integrals of s+1; integral over empty (a,a] is 0 | Agrees | None |
| §3.1 tail | θ=−2 | J(t)=1/t+1/(2t²) | Integral of s⁻²+s⁻³ over (t,∞) | Agrees | None |
| §3.1 primitive_iff, both directions | θ=1,a=0,b=2 | Ratio error=2(t+1)/(t+2)→2; P determines F=P′ | d=2/(2−1)=2; recovered F=t+1 | Agrees | None |
| §3.1 Second.primitive | Same primitive; x=2 | With auxiliary 2A, Q_P(t,2)=2(t+1)/(t+2)→2 | 2²K₋₁(2)=2 | Agrees | None |
| §3.1 tail_iff, both directions | θ=−2,b=−1 | Ratio error=−(t+1)/(2t+1)→−1/2; −t³J′=t+1 | −d=−1/2; recovered F=t+1 | Integrability and converse agree | None |
| §3.1 Second.tail_law | Same tail; x=2 | With auxiliary A/2, Q_J(t,2)=(t+1)/(2(2t+1))→1/4 | 2⁻¹K₋₁(2)=1/4 | Agrees | None |
| §3.1 zero-index integration | F=log t, α=ρ=0; θ=1 or −1 | P=t log t−t; J=(log t+1)/t; ratio errors→1,−1 | d=1; primitive coefficient +1, tail coefficient −1 | Both signs agree | None |
| §3.1 kernel integrals | ρ=−1, b=2 or −1; ρ=0, b=1 or −1 | Integrals: −1/2, +1/2, −1, +1 | −1/[b(b+ρ)] or +1/[b(b+ρ)] gives same four values | Endpoint majorants agree | None |
| §3.1 endpoint Check | F=t+1, A=−1/t, θ=0,a=1 | P=t−1+log t; normalized error=t(log t−2)/(t−1+log t)→+∞ | Finite-coefficient premise requires b+ρ>0; here it is 0 | Exclusion necessary | None |
| §3.1 nonintegrable junk | F=1, θ=1, α=0 | Tail integral totalizes to 0; b=1 | Tail theorem requires b<0 and, in converse, actual integrability | No default-zero loophole | None |
| §3.2 representation, both directions | F=t+1, A=−1/t, T=1 | B=−1/(2t+1); B/A→1/2; c=3/2; exponential=(2t+1)/(3t) | c t(1−B)exp=t+1; 1/(1−ρ)=1/2 | Exact reconstruction | None |
| §3.2 representation at ρ=0 | F=log t, α=0, A=1/log t; T>1 | B=1/(log t+1); c=log T+1; exponential=(log t+1)/c | c(1−B)exp=log t; B/A→1 | Exact reconstruction | None |
| §4.1 upperInv | F=t+1, a=0; y>1 and y=0 | G(y)=y−1 for y>1; G(0)=0 | Infimum of t>y−1, t≥0 | Strict inverse agrees | None |
| §4.1 lowerInv | Same inputs | G(y)=y−1 for y>1; G(0)=0 | Infimum of t≥y−1, t≥0 | Weak inverse agrees | None |
| §4.1 inverse | Default model; y>1 | F(G(y))/y=1; auxiliary=1/y; Q_G(y,x)=(x−1)y/(y−1)→x−1 | xK₋₁(x)=x−1; G(y)→∞ | Overshoot and sign agree | None |
| §4.1 α² normalization | F=t²+t, α=2,ρ=−1,A=−1/t; x=4 | G(y)=(√(1+4y)−1)/2; Q_G(y,4)→2 with auxiliary 1/(4G(y)) | 4^(1/2)K₋₁/₂(4)=2 | Square in denominator is necessary | None |
| §4.1 jumps and flats | F(t)=floor(t+√t), A=−1/(2√t), t≥1; y=n | Lower overshoot=0; upper overshoot=1/n; divided by A(G) is O(n⁻¹/₂)→0 | Both required limits=0; inverse indices 1,−1/2 | Both inverse conventions pass | None |
| §4.1 ρ=0 | F=t log t, A=1/log t; y=t log t, x=2 | G(2y)/G(y)=2−2 log 2/log t+o(1/log t) | Dividing by −A(G(y)) gives 2 log 2 | Zero-index inverse agrees | None |
| §4.1 reciprocal-tail application | D=1/(t+1), input auxiliary +1/(t+1), α=1 | G=y−1; yD(G)=1; inverse auxiliary=1/y | A(G)/α²=1/y; inverse quotient→x−1 | Downstream sign agrees | None |
| Source-only HX Theorem 3.3 | F=t+1, α=1,ρ=−1,θ=1,t₀=0 | I↑=t(t+1)−(t²/2+t)=t²/2 | Proposed auxiliary factor (α+ρ)(α+θ)/[α(α+θ+ρ)]=0 | Finite-index conclusion fails | Source erratum only |
| Source-only HX after (3.11) | F=1/(1+t), θ=0 | I↓=1/(1+t) | Integral of dF from t to ∞ is −1/(1+t) | Missing minus sign | Source erratum only |

- Sources: all 8 sampled sections read; 5 distinct HX locators checked against v3: Definition 2.2 and Proposition 2.3, p. 4; Proposition 3.1, pp. 5–6; Theorem 3.2, pp. 6–7; Corollary 3.4, pp. 9–10. No locator is flagged unverified by the README.
- Libraries: 7 input declarations opened at the pins: `Mathlib/MeasureTheory/Function/Egorov.lean:240`; `Mathlib/MeasureTheory/Integral/Prod.lean:65`; `Mathlib/MeasureTheory/Integral/IntervalIntegral/AbsolutelyContinuousFun.lean:228`; `Mathlib/MeasureTheory/Function/AbsolutelyContinuous.lean:330` and `:452`; `Mathlib/MeasureTheory/Integral/IntervalIntegral/LebesgueDifferentiationThm.lean:67`; `Mathlib/Analysis/SpecialFunctions/Log/Deriv.lean:114`. Object searches found no second-order variation API in either pin.
- Suppliers: 8 section-level supplier citations resolved below, plus RenewalTheoryInInfiniteMean §1.2 as a consumer; first-order definitions and signatures read at `TauCetiRoadmap/InfinitelyDivisibleLawsAndTriangularArrays/Suggested.lean:444`, `:452`, `:459`, and Potter at `TauCetiRoadmap/StableLocalLimitTheorems/Suggested.lean:97`.
- Automatic checks: the worker reported only two kinds of TeX-format failure, covered by N01; the targeted build, dependency check, section check and supplier-gap check had no reported failures. Independent dependency and section runs also passed, with output below.
- Lean: original module elaborated with exactly 18 `sorry` warnings; scratch `#check @name` covered all 27 declarations, with no missing hypotheses; none of 18 targets closed using `simp`, `rfl` or `infer_instance`; no matching one-lemma library proof was found. The reciprocal-tail composition probe elaborated after explicitly rewriting `Real.rpow_neg_one`.
- Change and coverage: new folder, 3 files, no change outside it; `core = true` matches analysis; no changed pre-existing fingerprint unit; title and description match the new folder and all 18 targets. Historical verification claims in the description were not re-run at their older commits.
- Filed text: none found.

The source sample supports §1.1's definition and §1.2's tilt literally at their locators. HX assumes positivity and local boundedness globally in its standing hypothesis (H), p. 5; the roadmap's explicit local-integrability conditions and eventual statements replace those assumptions in §§2.2 and 3.1–3.2. The stated direct proofs support that localization. Sections 2.1, 2.3 and 4.1 have direct arguments rather than an HX theorem locator; these were checked mathematically, not certified as quotations of an HX theorem.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | Yes, README line 630 | Yes | Ratio characterization has measurability, eventual positivity and every positive multiplier. |
| 2.1 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | Yes, README line 630 | Yes | Uniformity for measurable L and abs(A); signs are supplied locally by SignedNull. |
| 2.3 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | Yes, README line 630 | Yes | Compact first-order uniformity applies to abs(L−c). |
| 2.3 | StableLocalLimitTheorems §1.4 | Yes, README line 248 | Yes | Bound allows arbitrary positive slack and both sufficiently large arguments. |
| 3.1 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | Yes, README line 630 | Yes | Uniformity for the auxiliary; first-order products follow by multiplying ratios. |
| 3.1 | StableLocalLimitTheorems §1.4 | Yes, README line 248 | Yes | Integrable endpoint majorants and positive-index growth. |
| 3.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | Yes, README line 630 | Yes | Compact uniformity of an auxiliary equivalent to A. |
| 4.1 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | Yes, README line 630 | Yes | Compact uniformity of abs(A) at the moving inverse multiplier. |

Independent check output:

```text
depcheck: 180 roadmaps, 1073 edges, 0 problem(s)
sections: 0 finding(s) against 3fe6229f85dd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: uniform bounds for weighted integration (Summary and §3.1), 5 clauses: measurable eventually positive F and signed null A → §1.1; single equivalent B → §2.3; both t and tx sufficiently large → §2.3; integrable powers at either endpoint → §3.1 exponent conditions; rescaled auxiliary dA → §3.1, `primitive_iff`, `Second.primitive`, `tail_iff`, `Second.tail_law`.

Downstream use: exact eventual representation (Summary and §3.2), 5 clauses: measurable F and null regularly varying A → §1.1 and InfinitelyDivisibleLawsAndTriangularArrays §6.1; tail integral J → §3.1; B/A→1/(1−ρ) → §3.1 with θ=−1−α; local integrability and logarithmic fundamental theorem → the Mathlib declarations listed above; positive c and exact identity beyond T → §3.2 and `representation_iff`.

Downstream use: reciprocal-tail norming (Summary, §4.1 and RenewalTheoryInInfiniteMean §1.2), 6 clauses: positive nonincreasing tail with second-order law → §4.1's explicit application hypothesis; reciprocal law → §1.2 `Second.rpow`; monotone reciprocal and generalized inverse → §4.1; divergence → `inverse`; vanishing relative overshoot → `inverse` and reciprocal algebra; auxiliary A∘G/α² → §4.1. The following probe compiled against the proposed signatures and pinned native carriers; it adds no assumption beyond that application.

```lean
example {α ρ a : ℝ} {D A : ℝ → ℝ} (h : Second (-α) ρ D A)
    (ha : 0 < α) (hd : ∀ t ∈ Ici a, 0 < D t) (hm : AntitoneOn D (Ici a)) :
    Second (1/α) (ρ/α) (lowerInv a (fun t ↦ (D t)⁻¹))
      (fun y ↦ A (lowerInv a (fun t ↦ (D t)⁻¹) y) / α^2) := by
  have hp : Second α ρ (fun t ↦ (D t)⁻¹) (fun t ↦ - A t) := by
    simpa [Real.rpow_neg_one] using h.rpow (p := (-1 : ℝ)) (by norm_num)
  have hi : MonotoneOn (fun t ↦ (D t)⁻¹) (Ici a) := by
    intro s hs t ht hst
    exact inv_anti₀ (hd t ht) (hm hs ht hst)
  simpa using (inverse hp ha hi (Or.inr rfl)).2.2
```

Overlap check: read DeHaanTheory (#9548), AdvancedTauberianTheory (#9553), StrongRenewalTheoremBelowOneHalf, RenewalTheoryInInfiniteMean and RandomRecursiveTreesAndPreferentialAttachment (the latter three on main and identical at #6810). General additive Π/Γ theory belongs to DeHaanTheory; Mercerian/exponential transform equivalences to AdvancedTauberianTheory; renewal normings and renewal limits to RenewalTheoryInInfiniteMean and StrongRenewalTheoremBelowOneHalf; tree-growth limits to RandomRecursiveTreesAndPreferentialAttachment. Their common first-order ratio theory belongs to InfinitelyDivisibleLawsAndTriangularArrays §6.1 and Potter bounds to StableLocalLimitTheorems §1.4. Finite second-index normalized ratio errors, their weighted calculus and second-order inverse errors have no competing owner in those scopes or the object search. No shared fully qualified declaration name was found.

Source independence: 10 passages compared with 1 source, HX, including 5 additional passages in the overview, conventions, characterization route, integration route and representation route; no copied expressive passage found. HX has all 5 distinct theorem/definition locators in the body. Its section outline on printed p. 3 and actual §§2–5 were compared: independent arrangement. The roadmap separates uniform estimates and inversion, omits HX's Tauberian and Hawkes-process layers, and places the limiting-constant result before integration; §2.3 needs §2.2, §3.1 needs §2.3, and §4.1 needs §2.1. External Lean wording/reuse comparisons could not be completed.

Research link: Horst–Xu (2025), introduction and §§3–5, use second-order Karamata theory for renewal asymptotics and mean/variance expansions of Hawkes processes. The README's inverse-tail application connects conditionally to the quantile normings of RenewalTheoryInInfiniteMean §1.2; it does not assert second-order assumptions for every renewal tail.

Scope: mainstream mathematics — analysis; Horst–Xu, Journal of Mathematical Analysis and Applications 550(2), 2025, supplies the central notion and integration/representation targets. De Haan–Stadtmüller, Journal of the Australian Mathematical Society 61(3), 1996, covers limit characterization and monotone inversion. Both venues verified on publisher pages.

Scope evidence: the headline objects are real-function asymptotics, not physical or financial models. The [Horst–Xu publisher page](https://www.sciencedirect.com/science/article/pii/S0022247X25003270) verifies the journal, authors and applications; the [de Haan–Stadtmüller publisher page](https://www.cambridge.org/core/journals/journal-of-the-australian-mathematical-society/article/generalized-regular-variation-of-second-order/ABFE29AFC4EF2DE1EAD87C07FCCD582D) verifies its venue and inversion subject. Horst, Xu, de Haan and Stadtmüller are not Igor Kortchemski; the cited comparison repositories are owned by lambdaclass and google-deepmind, not igor-kortchemski. No headline rests on a manuscript by the contributor. The lowest layer uses native real powers, limits and measurable functions plus first-order ratio characterization already specified on main; it does not presume an unavailable mathematical carrier. The maintainers' special scope decision is not needed.

## Not verifiable

- External Lean comparisons in README lines 316–325: the source service could not classify the cited GitHub URLs for lean-extremevaluetheory at 9718823 or PaperLib at a83cc06; their exact theorem hypotheses and possible code reuse were not verified.
- Supplementary de Haan–Ferreira, *Extreme Value Theory* (Springer, 2006), Appendix B: DOI 10.1007/0-387-34471-3 was classified as paywalled; no text was retrieved and no alternative copy was sought.
- Supplementary de Haan–Stadtmüller inversion proof: publisher metadata and abstract were verified, but the source service rejected the Cambridge PDF host as unclassified; its theorem text was not retrieved through the required service.

## Source issues

- **Error** in HX at Theorem 3.3, printed p. 8: the source allows α+ρ=0 and assigns a finite second index with zero auxiliary; it should be restricted away from α+ρ=0, with that resonance treated separately; affects nothing.
- **Misprint** in HX at the integration-by-parts identity after (3.11), printed p. 8: the source identifies the tail expression with the positive Stieltjes integral of s^θ against dF; it should be the negative of that integral; affects nothing.

## For the human reviewers

- The external formalization comparisons and reuse status in README lines 316–325 remain unverified: the required source service did not retrieve either cited repository file. Please verify those comparisons and any relevant reuse licence before final approval.

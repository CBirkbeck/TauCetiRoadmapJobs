# Review of QSeriesPartitionsAndMockModularForms (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `6efc72c`. The cited MetaplecticAutomorphicForms §2.8a, added in the same pull request, was checked against every place that now cites it (5.2, 6.1, 6.3, 8.1, the Layer 5, 6 and 8 dependency lists, the scope paragraph and the supplier contract). It states every property of the cover that those sections use: the pair model and its product, Mp₂(ℤ), the lifts T̃ and S̃, Z=(−I,i), the principal-root cocycle and the positive T convention. Its values agree with the roadmap's conventions and Checks: S̃²=Z, σ(−I,−I)=−1, ω(Z)=−i·(f↦f(−x)), and ν_eta's lifted character law. No finding. There is one small correction, about untouched text, and no format notes. Nothing is left for a human to decide.

## C01 — Untouched text: the README's source locators carry line numbers of a text extraction that readers do not have

Throughout the README (for example 1.2, line 38: "Gasper1995, (2.1.3), p. 8, line 437; Gasper1995 line 437", and 5.1, line 707: "Proposition 1.3, p. 8, lines 336–360; Zwegers2002 line 336"), about eighty locators end with "line N" or "lines N–M". These count lines of a plain-text extraction, not lines of the printed page, so a reader holding the published or arXiv text cannot use them. For example, (2.1.3) sits on line 437 of the extraction of Gasper1995. The theorem, equation and page numbers that come before them are already enough. A separate pull request could delete the "line N" and "lines N–M" parts and keep the rest of each locator. This pull request did not write that text, and nothing here depends on the change.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / other side | Result |
|---|---|---|---|---|
| 5.2 lifted character on Mp₂(ℤ), via MetaplecticAutomorphicForms §2.8a pair product | (γ₁,φ₁)(γ₂,φ₂)=(γ₁γ₂,(φ₁∘γ₂)φ₂); Z=(−I,i) | χ(γ,φ)=η(γτ)/(φ(τ)η(τ)) is a character | χ(x₁x₂)=χ(x₁)χ(x₂) by telescoping η(γ₂τ); χ(Z)=1/i=−i, χ(Z)⁴=1 | holds |
| §2.8a S̃²=Z as used by Conventions (Z=(−I,i)) | τ=re^{iθ} | S̃=(S,√τ), Z=(−I,i) | √(−1/τ)·√τ=e^{iπ/2}=i for every τ∈ℍ | agrees |
| §2.8a (S̃T̃)³=Z | τ=i | Z=(−I,i) | √(−1/i)·√((1+i)/2)·√(1+i)=e^{iπ/4}·e^{iπ/8}·e^{iπ/8}=i | agrees |
| 5.2 cocycle Check vs §2.8a σ | γ₁=γ₂=−I; γ₁=γ₂=S | 5.2: root ratio −1 at (−I,−I) | §2.8a: σ(−I,−I)=i·i/1=−1, σ(S,S)=1, σ(T,g)=1 | same values |
| §2.8a Gaussian law at S̃ | G_τ(x)=e(τx²/2) | ω(S̃)=e^{−πi/4}F_S | F_S G_τ=(−iτ)^{−1/2}G_{−1/τ}, (−iτ)^{−1/2}=e^{iπ/4}τ^{−1/2}, so ω(S̃)G_τ=φ(τ)⁻¹G_{Sτ} | holds |
| §2.8a: F_S lies over S in the convention w↦wg⁻¹ of its 2.4b | Heisenberg formula of its 0.15 | F_S over S; n(b), m(a) operators | F ρ(x,y,t) F⁻¹=ρ(−y,x,t): row matrix S⁻¹, so g=S; n(b): (x,y)↦(x,y−bx); m(a): (x/a,ay) | consistent |
| Conventions ρ_L(Z) vs §2.8a ω_ψ(Z) | signature 1 | ρ_L(Z)e_h=exp(−πi/2)e_(−h)=−i e_(−h) | ω_ψ(Z)=e^{−πi/2}F_S²=−i·(f↦f(−x)) | agrees |
| 5.2 positive-c Check | γ=[[1,0],[1,1]] | ν_eta(γ)=exp(−πi/12) | η(γτ)=e^{πi/6}√(−i(τ+1))η(τ), √(−i(τ+1))=e^{−πi/4}√(τ+1): e^{−πi/12}; Dedekind (a+d)/12c=1/6, s(1,1)=0 | holds |
| Headline `zwegersMuHat_modular` (uses 5.2) | γ=S, τ=i; γ=−I | w²(η(τ)/η(τ′))³ | S: i²·1=−1 vs ν(S)⁻³√i=e^{3πi/4}e^{πi/4}=−1; −I: 1 vs (−i)⁻³·i=1 | agrees |
| 6.1 ∂barτ C (sample) | termwise, any real a | −i g(a,−b;−τ̄)/√(2y) | β′(t)=−t^{−1/2}e^{−πt}, ∂̄y=i/2 give −iν(2y)^{−1/2}e^{πiν²(−τ̄)−2πiνb} | holds for all a |
| 6.1 ξ_{1/2}C and dilation (sample) | C(a,b;dτ), d>0 | −√2 g(a,b); −√(2d)g(a,b;dτ) | 2i y^{1/2}·conj(−i g(a,−b;−τ̄)/√(2y))=−√2 g(a,b;τ); chain rule gives √d factor | holds |
| 6.1 laws and locator (sample) | Zwegers2002 Def 1.14, Prop 1.15(1)–(5), Prop 4.2(2),(4) | shift, T, S laws; period for 0<a<1 | identical formulas, Zwegers2002 line 818–831, 3542–3552; g(1/6,0) leads (1/6)q^{1/72} | holds |
| 5.1 locator (sample) | Zwegers2002 Prop 1.3, printed p. 8 | zeros, shifts, T, S, ϑ′(0)=−2πη³ | Prop 1.3 (1),(2),(4)–(7),(10) at Zwegers2002 lines 336–360; printed p. 8 | holds |
| 8.1 character-entry Check | N=5, χ(2)=i, γ=[[3,1],[5,2]] | χ(d_γ)=i; upper-left gives −i | det=6−5=1; 2·3≡1 mod 5 so χ(3)=χ(2)⁻¹=−i; φ^{2k}=j^k for integral k | holds |
| 6.3 torsion even-order Check | u=1/2, v=τ/2 | pole-free for all τ | 1/2∉ℤτ+ℤ and τ/2∉ℤτ+ℤ | holds |

- Downstream use: the lifted eta character on Mp₂(ℤ) (5.2, consumed by HalfIntegralWeightModularForms on main), 4 clauses: Mp₂(ℤ) and its product → MetaplecticAutomorphicForms §2.8a; ν_eta constant → ModularForms §0.2; η≠0 → Mathlib `ModularForm.eta_ne_zero`; character law → 5.2.
- Source locators checked against the text: 5 (Zwegers2002 Prop 1.3, Thm 1.11(2), Def 1.14 with Prop 1.15, Def 4.1 with Prop 4.2; Gasper1995 (2.1.3) for C01).
- Library declarations opened at the pin: `ModularForm.eta_ne_zero` (NumberTheory/ModularForms/DedekindEta.lean), `ModularForm.eta_comp_eq_csqrt_I_inv` and `ModularForm.discriminant_T_invariant` (NumberTheory/ModularForms/Discriminant.lean).
- Cross-roadmap citations resolved: MetaplecticAutomorphicForms §2.8a at this head, with its inputs 0.15, 1.3, 2.4b, 2.4c and 2.5 read; MetaplecticAutomorphicForms has no `*Needs:*` on this roadmap; HalfIntegralWeightModularForms' citations of 5.2 and 6.1 still hold.
- All seven sites of the closed gap (5.2, 6.1, 6.3 and 8.1, which are the gap's own list of users, plus the Layer 5, 6 and 8 dependency lists) now cite §2.8a. No `gap:classical-metaplectic-model` token remains.
- Dependency check: `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`; merge order lists MetaplecticAutomorphicForms (line 163) before this roadmap (line 262).
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) gives 19 `sorry` warnings and nothing else; the worker's automatic checks all passed.
- The open pull request #4811 rewrites the same scope sentence differently; the description names the order (whichever merges second merges `main` and re-reads it).
- Overlap check: read HalfIntegralWeightModularForms (main and its open heads: consumes 5.2, 6.1, 9.1; leaves Mp₂ to MetaplecticAutomorphicForms), PartitionFunctionAsymptotics (consumes 2.4, 3.5, 4.3), SpecialFunctionsTheta (θ₁ laws as neighbouring statements, consumes none); the square-root pair model has one owner, MetaplecticAutomorphicForms §2.8a; nothing shared.

Source independence: changed passages only. Three passages were compared (the scope sentence, the §2.8a contract and the replaced dependency entries). They cite no source and share no wording beyond the defining product formula; the 5.1, 5.2 and 6.1 locators match Zwegers2002 in formulas only. Largest share: Zwegers2002, 26 of 83 parenthesised locators. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: Layers 5–6 and 10–11 state Zwegers' completion of Appell–Lerch sums (Zwegers 2002, Theorem 1.11) and its use by Bringmann–Ono (2006) to make rank generating functions harmonic Maass forms; Layer 4 states the Atkin (1967) and Watson (1938) congruences and the Andrews–Garvan (1988) crank. This rests on the README summary and on Zwegers2002 §§1.4–1.5.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

# Review of QSeriesPartitionsAndMockModularForms (pull request #4856 at dcd4f41)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `6efc72c`. The change replaces the declared contract for the classical square-root model of the metaplectic cover by citations of MetaplecticAutomorphicForms §2.8a, which the same pull request adds; that section was read against each place that now cites it (5.2, 6.1, 6.3, 8.1, the dependency lists of Layers 5, 6 and 8, the scope paragraph and the supplier contract), and its lifts, central element, cocycle and Weil convention were recomputed against this roadmap's conventions and Checks. The previous review had no finding to repair, and this folder and the cited section are unchanged since the head it read. No finding; one small correction, about untouched text, and no format note. Nothing is left for a human to decide.

## C01 — Untouched text: the README's source locators carry line numbers of a text extraction that a reader does not have

Throughout the README the parenthesised locators end with "line N" or "lines N–M", for example in 5.2 (line 726): "Zwegers2002, Theorem 1.11(2), pp. 15–17, lines 734–805; Zwegers2002 line 734", and in 6.3 (line 924). These numbers count lines of a plain-text extraction of the source, not of its printed pages, so a reader who holds the thesis or the arXiv text cannot use them; Theorem 1.11 does begin at line 734 of that extraction, on printed page 15. The theorem, equation and page numbers that precede them are sufficient. A separate pull request could delete the "line N" and "lines N–M" parts and keep the rest of each locator. This pull request did not write that text and nothing in its change depends on it.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / other side | Result |
|---|---|---|---|---|
| 5.2 (sample) ν_eta at generators, with √(cτ+d) principal | τ=0.37+0.81i and −1.3+0.4i, η by its product | T: exp(πi/12); S: exp(−πi/4); −I: −i | 0.96593+0.25882i; 0.70711−0.70711i; −i, the same at both τ | holds |
| 5.2 positive-c value | γ=[[1,0],[1,1]] | constant of modulus one, ModularForms §0.2 | 0.96593−0.25882i=exp(−πi/12) at both τ | holds |
| 5.2 multiplier-system cocycle | (S,γ), (γ,S), (S,S), (−I,γ) | ν(γ₁γ₂)√j₃=ν(γ₁)ν(γ₂)√j₁(γ₂τ)√j₂ | difference ≤ 9·10⁻¹⁶ in all four | holds |
| 5.2 lifted character vs §2.8a relations S̃²=(S̃T̃)³=Z | χ(γ,φ)=η(γτ)/(φ(τ)η(τ)) | χ(Z)=1/i=−i for Z=(−I,i) | χ(S̃)²=exp(−πi/2)=−i; (χ(S̃)χ(T̃))³=exp(−πi/6)³=−i | consistent |
| §2.8a S̃²=Z, (S̃T̃)³=Z in the pair product | τ=0.37+0.81i | second component i | √(Sτ)·√τ=i; product of three roots for (ST)³=−I gives i | agrees |
| §2.8a cocycle σ vs 5.2 Check "root ratio ±1, constant" | (−I,−I), (S,S), (T,γ), (S,T), (γ,γ), (S,−I) at two τ | ±1, τ-independent; σ(−I,−I)=−1, σ(S,S)=1, σ(T,g)=1 | −1, 1, 1, 1, 1, −1, equal at both τ | agrees |
| Conventions ρ_L(Z) vs §2.8a ω_ψ(Z) | signature 1 (8.4 Check, L=⟨2⟩) | ρ_L(Z)e_h=exp(−πi/2)e_(−h)=−i·e_(−h) | ω_ψ(Z)f(x)=−i·f(−x); (e^{−πi/4})²=−i and F_S²f(x)=f(−x) | agrees |
| Conventions ρ_L(T) vs §2.8a positive T | T̃=(T,1) | ρ_L(T)e_h=e(Q(h))e_h | ω_ψ(T̃)=multiplication by e(x²/2), the same sign of the exponent | agrees |
| §2.8a Gaussian law at S̃ | τ=i | ω_ψ(S̃)G_i=φ(i)⁻¹G_i | e^{−πi/4}·(self-dual Gaussian)=(√i)⁻¹G_i, √i=e^{πi/4} | holds |
| 8.1 carrier Γ≤Mp₂(ℤ), slash factor φ_γ^(2k), width lift (T^w,1) of 8.4a | k integral; k=1/2 at Z | F(γτ)=φ^(2k)ρ(γ)F | φ²=cτ+d gives φ^(2k)=j^k; at Z: i^(2k)ρ(Z), so rank zero, k=1/2 forces F=0 (8.4 Check) | consistent |
| Scope sentence "The two general upstream extensions" | count of gap tokens at head | two contracts | `gap:analytic-elliptic-regularity` (8.3, contract under PDE), `gap:vector-bundle-dolbeault` (8.6, contract under ModularForms); no other | agrees |
| Headline `zwegersMuHat_modular` (rests on 5.2) | γ=−I, any τ; factor at γ=S, τ=i | ν(γ)⁻³√(cτ+d)·exp(−πic(u−v)²/(cτ+d)) | −I: (−i)⁻³·√(−1)=(−i)·i=1, matching Zwegers2002 Thm 1.11(3) μHat(−u,−v)=μHat(u,v); S: e^{3πi/4}·e^{πi/4}=−1 at u=v | agrees at −I |

- Downstream use: the lifted eta character on Mp₂(ℤ) (5.2; HalfIntegralWeightModularForms on main cites §5 for it), 4 clauses: Mp₂(ℤ), its product and generators → MetaplecticAutomorphicForms §2.8a; the constant ν_eta → ModularForms §0.2; η≠0 → Mathlib `ModularForm.eta_ne_zero`; the character law → 5.2.
- Source locators checked against the text: 1 in the sample that falls in changed text (5.2: Zwegers2002 Theorem 1.11(2), Zwegers2002 line 734–746, printed pp. 15–16; it defines the multiplier as η(γτ)/((cτ+d)^{1/2}η(τ)), as 5.2 says). The other fourteen sampled targets lie in text the change neither alters nor affects.
- Cross-roadmap citations resolved: MetaplecticAutomorphicForms §2.8a at this head (statement, integral lifts, conventions, Checks and its Needs 0.15, 1.3, 2.4b, 2.4c); that README cites no section of this roadmap; the nine places of the change all cite §2.8a and no `gap:classical-metaplectic-model` token remains. The citations of this roadmap from HalfIntegralWeightModularForms, PartitionFunctionAsymptotics and SpecialFunctionsTheta on main name sections the change leaves in place.
- Record: 11 layers at the merge base, 11 at the head; no heading or Lean declaration removed, added or restated.
- Dependency check: `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`; the merge order lists MetaplecticAutomorphicForms before this roadmap, and it is on main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QSeriesPartitionsAndMockModularForms/Suggested.lean` (not changed by the pull request): 19 `sorry` warnings, no error, nothing else. The worker's automatic checks all passed. The 41 elaborated signatures are those of main; none was re-compared since no declaration changed.
- The pull request's text: its statements about this folder hold at the head (README only; gap closed by the new §2.8a; the conflict with the open revision that closes the analytic number theory gaps is named, with the order "whichever merges second merges `main`").
- Overlap check: read HalfIntegralWeightModularForms (consumes 5.2, 6.1, 9.1 and leaves Mp₂ to MetaplecticAutomorphicForms), PartitionFunctionAsymptotics (consumes Layers 2–4), SpecialFunctionsTheta (cites §5 as a neighbour); the square-root pair model has the single owner MetaplecticAutomorphicForms §2.8a; nothing shared.

Source independence: changed passages only; 3 passages compared (the scope sentence, the §2.8a contract, the replaced Needs entries) with 1 source (Zwegers2002 Theorem 1.11), none shared beyond the defining formulas; largest share Zwegers2002, 26 of 83 locators; arrangement not compared, as no layer is added, removed or reordered.

Research link: Layers 5–6 and 10–11 state Zwegers' completion of Appell–Lerch sums (Zwegers 2002, Theorem 1.11) and its use by Bringmann–Ono (2006) for rank generating functions as harmonic Maass forms; Layer 4 states the Watson (1938) and Atkin (1967) congruences and the Andrews–Garvan (1988) crank. Rests on the README summary and Zwegers2002 §1.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

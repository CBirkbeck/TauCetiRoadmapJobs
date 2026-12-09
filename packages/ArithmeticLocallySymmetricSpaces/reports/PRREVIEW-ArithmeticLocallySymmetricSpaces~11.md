# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at dcd4f41)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 144 changed lines since `6efc72c`. The three new units (Kostant's theorem for split reductive groups, ALS.4.14; the Bianchi boundary comparison at levels with stabilizers, ALS.4.15; vanishing of localized degrees zero and one for `PGL₃/ℚ` and `PGL₂` over CM quartic fields, ALS.6.5) were recomputed on small cases, read against CG18 (§5.1, §5.2, Definition 5.5, Lemma 5.9 with its proof, Remark 9.3) and HR15 (4.5), and resolved against KTheoryLowDegrees §11.6 and AdelicAlgebraicGroups §4.2 on `main`; all three hold as stated, and no layer or item of the README on `main` is removed or retitled. The folder is unchanged since the previous review, which had no finding; its three small corrections and one format note still apply and are repeated below. Accepted with three small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The build order and the ownership list do not include the three new targets

The build order in *How to read the build* says it is the order in which every target's *Needs* precede it, but it still ends "ALS.4.11–4.13; … ALS.6.1–6.4" (line 73), and the *Owned here* paragraph of *Scope and ownership* (lines 4690–4715) still lists only "Kostant's theorem over a splitting field", "the `GL_n` and `U(n,n)` boundary theorems" and "descent of the lowest localized degree". A reader planning the build, or looking up what this roadmap owns, does not find ALS.4.14, ALS.4.15 or ALS.6.5.

The smallest repair is "ALS.4.11–4.15" and "ALS.6.1–6.5" in the build order (every need of the new units is earlier in that order: ALS.4.14 needs ALS.4.5, ALS.F.5, ALS.F.7; ALS.4.15 needs ALS.4.12 and earlier; ALS.6.5 needs ALS.5a.4 and ALS.6.2), and three clauses in *Owned here*: Kostant's theorem for split reductive groups; the localized boundary comparison for `PGL₂` over imaginary quadratic fields at levels with stabilizers; the vanishing of localized degrees zero and one for `PGL₃` over ℚ and `PGL₂` over CM quartic fields.

## C02 — The supplier bookkeeping does not record AdelicAlgebraicGroups §4.2 or Layer ALS.5a

ALS.6.5 takes strong approximation for `SL_n` from AdelicAlgebraicGroups §4.2, and Layer ALS.6's *Dependencies* now names that section; but the AdelicAlgebraicGroups entry under *Exact supplier contracts* (lines 4914–4932) lists §§1.3–3.7, 4.3–4.5 and 5.1–5.3 without §4.2, and the *Used from Tau Ceti roadmaps* paragraph (line 4717) names neither §4.2 nor KTheoryLowDegrees. Layer ALS.6's *Dependencies* (line 4675) says "Layers ALS.1–ALS.4" although ALS.6.5 needs ALS.0.7 and ALS.5a.4; Layer ALS.4's (line 3743) names ALS.F.2 and ALS.F.5 but not ALS.F.7, which ALS.4.14 needs. A supplier reading these lists to see what this roadmap relies on misses §4.2.

The repair: add "§4.2 (strong approximation for simply connected groups, applied to `SL_n` in ALS.6.5)" to the AdelicAlgebraicGroups contract and the two suppliers to the scope paragraph; let Layer ALS.6's line read "Layers ALS.0–ALS.4 and ALS.5a.4" and Layer ALS.4's add ALS.F.7.

## C03 — ALS.4.14 and ALS.6.5 state results found in the literature but give no locator

ALS.6.5 is the small-rank verification that CG18 records in Remark 9.3 (arXiv v2, §9.1, p. 87; CG18 line 3981): `GL(3)/ℚ` and `GL(2)` over CM quartic fields, with the congruence subgroup property as the key point. The consumer AutomorphyLiftingBeyondTaylorWiles already cites that remark. Adding "([CG18, §9.1, Remark 9.3, p. 87])" after "The statement assumes: …" (line 4645) lets a reader find the result.

ALS.4.14 is Kostant's theorem; HR15 (4.5), cited by ALS.4.5, states it for restrictions of scalars of `GL_n` only (HR15 line 1127–1135), so it is not a source for an arbitrary split `H`. Would you cite [Kos61], as ALS.4.5 does, for the complex case the descent reduces to?

## N01 — The KTheoryLowDegrees contract should say "additive group"

The new contract (line 5000) speaks of homomorphisms "to a finite field of characteristic `p`"; KTheoryLowDegrees §11.6 concerns homomorphisms into `(k, +)`, and its hypothesis `p ∤ |C|` would not suffice for the multiplicative group. Write "to the additive group of a finite field of characteristic `p`".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| ALS.4.14 isomorphism | `GL₃`, `P = P_(2,1)`, `λ = 0` | `W^P = {1, s₂, s₂s₁}` (`s₁`, `s₁s₂` fail `w⁻¹α₁ > 0`); weights `0, −α₂, −(α₁+2α₂)` vs `∧^q 𝔫^*` highest weights `0, −α₂, −(α₁+2α₂)` | agrees |
| ALS.4.14 well posed | any `w`, `λ ∈ X^*(T)` | `w·λ = wλ + (wρ − ρ)`, `wρ − ρ = −Σ{β>0 : w⁻¹β<0}`, a sum of roots, so in `X^*(T)` although `ρ` need not be | well posed |
| ALS.4.14 route | `E` not embeddable in ℂ | `H, T, B, P` descend to `E₀` finitely generated over ℚ; `E₀ ↪ ℂ`; multiplicities of absolutely irreducible `V^M_μ` invariant | sound |
| ALS.4.14 Checks | `SL₂` `λ=0`; `GL₂` `(k,0)`; `SO(3)/ℝ`; `P=H` | `s·0 = −2ρ = −α` vs `𝔫^*` weight `−α`; `s(k+½,−½)−ρ = (−1,k+1)`; anisotropic, no Borel; `W^P={1}` | all true |
| ALS.4.15 cusp torsion | `ℚ(i)`, `ℚ(√−3)`, others; `p ≥ 3` | torsion of `Γ∩B(F)` injects into `O_F^×` via `a/d`; orders 4, 6, 2; 6 only where 3 ramifies | prime to `p` |
| ALS.4.15 Satake | `K diag(ϖ,1) K` in `PGL₂` | `Nλ` cosets with torus part `diag(ϖ,1)`, one with `diag(1,ϖ) = [ϖ]⁻¹`: `Nλ[ϖ] + [ϖ]⁻¹` | agrees |
| ALS.4.15 lattice action | `Γ_N = ℤ²`, shear `x ↦ xy^{p^b}`, `M` a `k[Γ/p^aΓ]`-module | Fox correction term `Σ_{i<p^b} y^i = p^{b−a}·N = 0` for `b > a`; `M = k[(ℤ/p)²]`, `b=a=1`: correction `(0, N_xN_y)` is a boundary | identity, given the high power of `p` in `𝔣` |
| ALS.4.15 eigenvalue | `λ = (π)`, `π ≡ 1 mod 𝔣`, `p ∣ 𝔣` | `Nλ = ππ̄ ≡ 1 mod p`, `T_λ = Nλ + 1 ≡ 2`; ray class field mod `𝔣` ⊇ `F(ζ_p)` | Eisenstein per CG18 Def. 5.5 |
| ALS.4.15 vs CG18 | §5.1 p. 53, §5.2 pp. 55–56, Def. 5.5 p. 57, Lemma 5.9(3) p. 59 | `p ≥ 3` unramified; orbifold convention; `T_λ − 2 ∈ 𝔪`; boundary vanishing ⇒ `H_i ≅ H_i^{BM}` | supported |
| ALS.4.15 Checks | `ℚ(i)`; `ℚ(√−3)`, `p=3`; trivial coefficients | order `∣ 4`; `diag(ζ₃,1)` of order 3; sum of cusp classes has `T_λ = Nλ+1 ≡ 2` | all true |
| ALS.6.5 components | `PGL₃(ℝ) = SL₃(ℝ)`, `PGL₂(ℂ)²` | connected; `PGL_n(F_v)/im SL_n(F_v) = F_v^×/F_v^{×n}`; `SL_n(F⊗ℝ)` noncompact ⇒ components `= F^×\𝔸_f^×/(𝔸_f^×)^n det K` | true |
| ALS.6.5 item 1 | `n=2`, `q=5`; `n=3`, `q=2`, `c = χ(ϖ)` of order 3 | `X²−6X+5 = (X−1)(X−5)`; `T¹=7c, T²=7c², T³=1`: `X³−7cX²+14c²X−8 = ∏(X−2^j c)` | agrees with ALS.4.10's polynomial |
| ALS.6.5 item 2 | five-term sequence, `K′ ⊂ K` with zero restriction | `H¹(X_K,k) ≅ H¹(K/K′, H⁰(X_{K′},k))`, support ⊂ support of `H⁰(X_{K′},k)`; contraction of `𝔪` keeps `ρ̄_𝔪` irreducible | vanishing holds |
| ALS.6.5 `p ∤ #μ(F)` | `F = ℚ`; CM quartic | `#μ = 2`; odd `p ∣ #μ(F)` ⇒ `ℚ(ζ_p) ⊂ F` ⇒ `p` ramified; `PGL/SL` quotient of exponent `∣ n < p` | hypothesis of §11.6 met |
| ALS.6.5 Checks | `n=2`, `n=3`, trivial character | `1+q`, `(X−1)(X−q)`; coefficients `1+q+q²`, `q(1+q+q²)`, `q³`; constants give `H⁰_𝔪 ≠ 0` | all true |
| KTheoryLowDegrees contract | §11.6 on `main` | characters `Γ → (k,+)`, `p ∤ |C|`, `n=3/ℚ`, `n=2` CM quartic, `p > n` unramified; congruence neighbourhood in the kernel | matches (N01) |
| Neat-component group cohomology (sample; ALS.1.5 is used by ALS.4.15 and ALS.6.5) | ClassifyingSpaces on `main`; CG18 §5.2 | "Stage 4, group homology and cohomology, items 16–19" kept in its record; orbifold convention at pp. 55–56 | resolves |

- Source locators checked against the text: 8 (CG18 §5.1 p. 53, §5.2 pp. 55–56, Definition 5.5 p. 57, §5.3.1 p. 58, Lemma 5.9 and proof pp. 59–60, Remark 9.3 p. 87; HR15 §4.2.3 and (4.5)).
- Libraries at the pins: Tau Ceti and Mathlib searched for Kostant's nilradical-cohomology theorem and for congruence kernels; neither is there (Tau Ceti's Kostant declarations are the ℤ-form and toral-closure ones).
- Cross-roadmap citations resolved: KTheoryLowDegrees §11.6 and AdelicAlgebraicGroups §4.2 (*strong-approximation-sufficiency*) on `main`; consumers GL2ModularityLiftingPartII (ALS.4.15), AutomorphyLiftingBeyondTaylorWiles (ALS.6.5) and LocallyAnalyticRepresentationsOfLocalGroups (ALS.4.14) in this pull request state the units with their hypotheses.
- Record kept: 9 layers at the merge base and at the head, none removed or retitled; three headings added; the one deleted line is the tail of Layer ALS.6's *Dependencies*, extended. All 37 files the pull request changes are READMEs of its listed folders.
- Dependency check: `depcheck: 48 roadmaps, 185 edges, 0 problem(s)`. The automatic checks all passed.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, two warnings, both `declaration uses 'sorry'`; its docstring already names the Kostant, boundary (ALS.4) and descent (ALS.6) headlines as not statable.
- Seeded sample: six of the seven targets (arbitrary stalks, the Cartan comparison, cellular freeness, smooth triangulation, the fixed-level integral comparison, the residual-unitary contract) lie in untouched text the change does not affect and were not re-checked. The pull request's description was read against the head: its entries for this roadmap (three new units; KTheoryLowDegrees cited for the first time) are right.
- Overlap check: read PotentialAutomorphyInfrastructure, AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups; Kostant's nilradical cohomology is owned here (ALS.4.5, ALS.4.14), character factorization by KTheoryLowDegrees §11.6 and strong approximation by AdelicAlgebraicGroups §4.2, both cited; the Bianchi boundary comparison and the low-degree vanishing are owned only here. The eight broad open revisions conflict with this pull request only in other folders.

Source independence: changed passages only; 6 passages compared with 2 sources (ALS.4.15 statement, route and Checks beside CG18 Definition 5.5 and Lemma 5.9 with its proof; ALS.6.5 statement and route beside CG18 Remark 9.3; ALS.4.14 beside HR15 (4.5)), none shared beyond forced formulae; largest share ACC+23, 71 of 253 bracketed locators; no layer added, removed or reordered, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961) as used for boundary cohomology by Harder–Raghuram (2015). Rests on the README's sources and on CG18 and HR15, read.

## Not verifiable

- [Kos61] (Annals of Mathematics, 1961) was not opened; C03 only offers to cite it as ALS.4.5 does, with no theorem number.

## Source issues

- **Misprint** in CG18 at Definition 5.5, p. 57: the source says "all but finitely primes"; it should be "all but finitely many primes"; affects nothing.
- **Gap** in CG18 at Lemma 5.9(3), proof, p. 59: the source treats every cusp cross-section as a torus with torsion-free homology; at levels with stabilizers these are quotients of tori by finite groups of order dividing `#O_F^×`, prime to `p` only because `p ≥ 3` is unramified; affects the proof.

## For the human reviewers

- none

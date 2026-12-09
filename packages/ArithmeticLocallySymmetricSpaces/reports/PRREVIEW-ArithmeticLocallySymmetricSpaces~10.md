# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 144 changed lines since `6efc72c`. The three new units (Kostant's theorem for split reductive groups, ALS.4.14; the Bianchi boundary comparison at levels with stabilizers, ALS.4.15; vanishing of localized degrees zero and one for `PGL₃/ℚ` and `PGL₂` over CM quartic fields, ALS.6.5) were recomputed on small cases. They were also read against CG18 §5.1, Definition 5.5, Lemma 5.9 with its proof and Remark 9.3, against HR15 (4.5), and against their suppliers KTheoryLowDegrees §11.6 and AdelicAlgebraicGroups §4.2 on `main`; all three are true as stated, and no layer or item of the README on `main` is removed or retitled. Accepted with three small corrections (the build-order and ownership lists omit the new units, the supplier bookkeeping omits AdelicAlgebraicGroups §4.2 and Layer ALS.5a, and two new units carry no source locator) and one format note, none blocking; nothing is left for a human to decide.

## C01 — The build order and the ownership list do not include the three new targets

The build order in *How to read the build* (the block ending at line 76) says it lists the order in which every target's *Needs* precede it. It still ends with "ALS.4.11–4.13; … ALS.6.1–6.4". The *Owned here* paragraph of *Scope and ownership* (lines 4681–4715) still lists only "Kostant's theorem over a splitting field", "the `GL_n` and `U(n,n)` boundary theorems" and "descent of the lowest localized degree". A reader who plans the build or looks up what this roadmap owns will not find ALS.4.14, ALS.4.15 or ALS.6.5.

The smallest repair is "ALS.4.11–4.15" and "ALS.6.1–6.5" in the build order. Every need of the new units is earlier in it: ALS.4.14 needs ALS.4.5, ALS.F.5 and ALS.F.7; ALS.4.15 needs ALS.4.12; ALS.6.5 needs ALS.5a.4 and ALS.6.2. In *Owned here*, add three clauses: Kostant's theorem for split reductive groups; the localized boundary comparison for `PGL₂` over imaginary quadratic fields at levels with stabilizers; and the vanishing of localized degrees zero and one for `PGL₃` over ℚ and `PGL₂` over CM quartic fields. The introductions of Layers ALS.4 and ALS.6 could say the same in a clause each.

## C02 — The supplier bookkeeping does not record AdelicAlgebraicGroups §4.2 or Layer ALS.5a

ALS.6.5 takes strong approximation for `SL_n` from AdelicAlgebraicGroups §4.2, and Layer ALS.6's *Dependencies* now names that section. But the AdelicAlgebraicGroups entry under *Exact supplier contracts* (line 4914) lists §§1.3–3.7, 4.3–4.5 and 5.1–5.3 without §4.2. The *Used from Tau Ceti roadmaps* paragraph of the scope (line 4717) names neither §4.2 nor KTheoryLowDegrees. Layer ALS.6's *Dependencies* (line 4675) names "Layers ALS.1–ALS.4" but not Layer ALS.5a, whose ALS.5a.4 is on ALS.6.5's *Needs* line. Layer ALS.4's *Dependencies* (line 3741) names ALS.F.2 and ALS.F.5 but not ALS.F.7, which ALS.4.14 needs (as ALS.4.5 already did). A supplier that reads these lists to see what this roadmap relies on misses §4.2.

The repair is to add "§4.2 (strong approximation for `SL_n`, used by ALS.6.5)" to the AdelicAlgebraicGroups contract and the two suppliers to the scope paragraph. Layer ALS.6's line would read "Layers ALS.0–ALS.4 and ALS.5a.4", and Layer ALS.4's would add ALS.F.7.

## C03 — ALS.4.14 and ALS.6.5 state results found in the sources but give no locator

ALS.6.5 is the small-rank verification that CG18 records in Remark 9.3 (arXiv v2, §9.1, p. 87, in the numbering the README's CG18 entry fixes; CG18 line 3981). That remark names `GL(3)/ℚ` and `GL(2)` over CM quartic fields, with `(q₀, ℓ₀) = (2, 1)` and `(2, 2)`, and the congruence subgroup property as the key point. The consumer, AutomorphyLiftingBeyondTaylorWiles §2.8, already cites it. Adding "([CG18, §9.1, Remark 9.3, p. 87])" after the sentence "The statement assumes: …" at line 4645 lets a reader find the result in the literature.

ALS.4.14 is Kostant's theorem. HR15 (4.5), which ALS.4.5 cites, states it only for restrictions of scalars of `GL_n` (HR15 line 1137), so it is not the source for an arbitrary split `H`. Would you cite [Kos61], as ALS.4.5 does, for the complex case that the descent reduces to?

## N01 — The KTheoryLowDegrees contract should say "additive group"

The new contract at line 5000 speaks of homomorphisms "to a finite field of characteristic `p`". KTheoryLowDegrees §11.6 concerns homomorphisms into `(k, +)`. For the multiplicative group, its hypothesis `p ∤ |C|` would not suffice. Write "to the additive group of a finite field of characteristic `p`".

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| ALS.4.14 isomorphism | `GL₃`, `P = P_(2,1)`, `λ = 0` | `W^P = {1, s₂, s₂s₁}`, Kostant dims 1, 2, 1; `𝔫` abelian of dim 2, `∧^q 𝔫^*` dims 1, 2, 1 | agrees |
| ALS.4.14 integrality | `PGL₂`, `λ = 0` | `ρ = α/2 ∉ X^*(T)`; `s·0 = −α ∈ X^*(T)` | statement well posed |
| ALS.4.14 degenerate | `H = T` torus | `N = 1`, `W^P = {1}`, `H⁰ = V_λ` one-dimensional | agrees |
| ALS.4.14 route | `E` with no complex embedding | Chevalley ℚ-form gives `H ≅ H₀ ⊗ E`; descent to `E₀ = ℚ` works | route sound |
| ALS.4.14 Checks | `SL₂` `λ=0`; `GL₂` `(k,0)`; `SO(3)/ℝ`; `P=H` | `s·0=−2ρ=−α` vs `𝔫^*` weight `−α`; `s·λ=(−1,k+1)` vs `𝔫^*⊗` lowest weight; anisotropic, no Borel; `W^P={1}` | all true |
| ALS.4.15 cusp torsion | `ℚ(i)`, `ℚ(√−3)`, `ℚ(√−2)`; `p = 2, 3, 5` | `#O_F^× = 4, 6, 2`; `3` ramifies in `ℚ(√−3)`; `p ≥ 3` unramified ⇒ `p ∤ #O_F^×` | true |
| ALS.4.15 eigenvalue mod p | `F=ℚ(i)`, `p=3`, `π=−2+3i ≡ 1 mod 3` | `Nλ+1 = 14 ≡ 2`; `π+π̄ = −4 ≡ 2 mod 3` | true |
| ALS.4.15 Satake | ALS.4.2's `p[diag(p,1)]+[diag(1,p)]` mod centre | `Nλ[ϖ]+[ϖ]⁻¹` in `PGL₂` | agrees |
| ALS.4.15 vs CG18 | §5.1 p. 53, Def. 5.5 p. 57, Lemma 5.9(3) p. 59 | `p ≥ 3` unramified; `T_λ − 2 ∈ 𝔪` for split `λ`; boundary vanishing, orbifold convention | supported |
| ALS.4.15 Checks | `ℚ(i)`; `ℚ(√−3)`, `p=3`; trivial coefficients | order `\| 4`; `diag(ζ₃,1)` order 3 in `Γ₀`; sum of cusps `T_λ=1+Nλ ≡ 2` for `λ` split in `F(ζ_p)` | all true |
| ALS.6.5 item 1, `n=2` | `q = 5`, trivial `χ` | `[2,1]₅ = 6`; `X²−6X+5 = (X−1)(X−5)` | agrees |
| ALS.6.5 item 1, `n=3` | `q=2`, `χ(ϖ)=ζ` of order 3 | `T¹=7ζ, T²=7ζ², T³=1`; `X³−7ζX²+14ζ²X−8 = ∏(X−2^jζ)` | agrees |
| ALS.6.5 components | `PGL₃(ℝ)`, `PGL₂(ℂ)²`; `f ↦ Σ f(xg_i)` (ALS.3.3) | connected; exponent `\| n`; eigenvalue `[n,i]χ(ϖ)^i`, not `χ(ϖ)^{−i}` | true |
| ALS.6.5 item 2 | CM quartic `μ(F)`; PGL/SL quotient | `#μ ∈ {2,4,6,8,10,12}`; odd `p \| #μ` ⇒ `ζ_p ∈ F` ⇒ ramified; quotient exponent `\| n < p`; five-term kernel `H¹(K/K′, H⁰)` | true |
| ALS.6.5 Checks | `n=2`, `n=3`, Eisenstein ideal | `1+q`, `(X−1)(X−q)`; `e₁,e₂,e₃ = 1+q+q², q+q²+q³, q³`; constants give `H⁰_𝔪 ≠ 0` | all true |
| KTheoryLowDegrees contract | §11.6 on `main` | `Γ → (k,+)`, `p ∤ \|C\|`, `n=3/ℚ`, `n=2` CM quartic, `p > n` unramified | matches (N01) |
| Neat-component group cohomology (sample; ALS.1.5 is used by ALS.4.15, ALS.6.5) | ClassifyingSpaces Stage 4 on `main` | items 16–18 present; item 17 has the local-coefficient clause | resolves |

- Source locators checked against the text: 7. CG18 §5.1 (p. 53), §5.2 orbifold convention (p. 56), Definition 5.5 (p. 57), §5.3.1 (p. 58), Lemma 5.9 and its proof (pp. 59–60) and Remark 9.3 (§9.1, p. 87); HR15 §4.2.3, (4.5) (p. 27).
- Libraries at the pins: Tau Ceti and Mathlib searched for Kostant's nilradical-cohomology theorem and congruence kernels; neither is stated there. The only nearby hit is `kostantPartition_def` in Tau Ceti's Verma module file, which is unrelated.
- Cross-roadmap citations resolved: KTheoryLowDegrees §11.6 and AdelicAlgebraicGroups §4.2 on `main`; IntegralHeckeAndGaloisDeterminants Layers 3a and 3b on `main` (through ALS.4.10). Consumers: GL2ModularityLiftingPartII (ALS.4.15), AutomorphyLiftingBeyondTaylorWiles §2.8 and its contract (ALS.6.5), LocallyAnalyticRepresentationsOfLocalGroups (ALS.4.14); each contract matches the unit's hypotheses.
- Record kept: the merge base and the head have the same 9 layers. No layer, item or id is removed or retitled; the one deleted line is the tail of Layer ALS.6's *Dependencies*, now extended. The README has no section tags. Nothing changes outside the pull request's listed folders.
- Dependency check: `depcheck: 48 roadmaps, 185 edges, 0 problem(s)`. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses 'sorry'`. The Lean file is unchanged; its docstring already names the Kostant (absent cochain complex), boundary (ALS.4) and descent (ALS.6) headlines as not statable.
- Seeded sample: six of the seven targets (ALS.F.3 arbitrary stalks, ALS.0.1 comparison, cellular freeness, smooth triangulation, the fixed-level integral comparison, `ResidualUnitaryGaloisInput`) lie in untouched text that the change does not affect, and were not re-checked.
- Overlap check: read PotentialAutomorphyInfrastructure, AdelicAlgebraicGroups and AutomorphicFormsOnReductiveGroups, and also ShimuraData and CohomologyOfGroupSchemesAndCurrentAlgebras. Kostant's nilradical cohomology is owned here (ALS.4.5, ALS.4.14) and cited by ShimuraData §3.10, CohomologyOfGroupSchemesAndCurrentAlgebras 4.4 and AutomorphicFormsOnReductiveGroups. Character factorization is owned by KTheoryLowDegrees §11.6 and strong approximation by AdelicAlgebraicGroups §4.2, both cited here. The Bianchi boundary comparison and the low-degree vanishing are owned only here. The eight broad open revisions touching this README conflict only in other folders.

Source independence: changed passages only; 6 passages compared with 2 sources. The ALS.4.15 statement, route and Checks were set beside CG18 Definition 5.5, Lemma 5.9 and its proof; the ALS.6.5 statement and route beside CG18 Remark 9.3; ALS.4.14 beside HR15 (4.5). Nothing is shared beyond forced formulae and four-word phrases such as "a finitely generated O[Δ]-module". The largest share is ACC+23, 74 of 248 bracketed locators. No layer is added, removed or reordered, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) on which Calegari–Geraghty (2018) build modularity lifting beyond Taylor–Wiles. ALS.4.14 is Kostant's theorem (1961), used for boundary cohomology in Harder–Raghuram (2015). This rests on the README's sources and on CG18 and HR15, read.

## Not verifiable

- [Kos61] (Annals of Mathematics, 1961) was not opened; C03 only offers to cite it as ALS.4.5 does, with no theorem number.

## Source issues

- **Misprint** in CG18 at Definition 5.5, p. 57: the source says "all but finitely primes"; it should be "all but finitely many primes"; affects nothing.
- **Gap** in CG18 at Lemma 5.9(3), proof, p. 59: the source treats every cusp cross-section as a torus with torsion-free cohomology; at levels with stabilizers these are quotients of tori by finite groups of order dividing `#O_F^×`, prime to `p` only under `p ≥ 3` unramified; affects the proof.

## For the human reviewers

- none

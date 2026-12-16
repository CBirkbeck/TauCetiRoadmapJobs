# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4856 at e1073a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 146 lines changed since `86a2d65`: accepted, with no finding. The one finding of the previous review is repaired: §10.4 now states the four inputs of its base-change route as (a)–(d), each with hypotheses, a source and cited providers, and the Clozel–Labesse and Badulescu locators agree with the texts; the parity argument (c) and the non-vanishing step were recomputed and hold. Three small corrections and no format note remain, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — The description does not say that this roadmap gains two suppliers

The description's paragraph on this folder names the new references of §10.4 but not its new suppliers. At this head the *Needs:* line of §10.4, the Layer 10 dependencies and the supplier contracts cite EtaleCohomologyFoundations §§F.2.1, F.2.3 and DeligneWeightsAndPurity §7.15, neither of which the README on `main` names (both are on `main` and earlier in the merge order). A sentence that would be right: "EtaleCohomologyFoundations (§§F.2.1, F.2.3) and DeligneWeightsAndPurity (§7.15) are new suppliers of that roadmap, and EtaleDualityAndPerverseSheaves is now cited also for §6.5."

## C02 — §10.4(d) uses `|LJ|_v` without a definition or a citation

Statement (d) characterises `JL` at the places where `D` does not split by "`|LJ|_v(JL(σ)_v) = σ_v` … for Badulescu's local correspondence `|LJ|_v`" (line 442). Nothing in this README defines `|LJ|_v`, and the *Needs:* line of §10.4 cites no section for it, so the uniqueness clause cannot be read from the roadmap alone. The three bullets of §10.4 claim nothing at those places, so no stated result depends on it. Either cite the section that owns the extended local correspondence (EndoscopicTransferAndUnitaryTraceComparison states Badulescu's extension in its Layer 10; [Bad08] §2.7 defines `|LJ|`), or say in (d) that only the split places are used and state uniqueness through strong multiplicity one there.

## C03 — The *Needs:* line of §10.4 omits the section that makes the discrete `Π⁰` isobaric

The route obtains conjugate self-duality of `Π⁰ = JL(σ)` "by strong multiplicity one (AutomorphicLFunctionsAndLocalFactors AL.3.7.2)" (line 446). AL.3.7.2 is stated for isobaric sums; for other automorphic representations it gives only equality of cuspidal support. That a discrete representation of `GL_n(𝔸_F)` is the isobaric representation `ρ ⊠ b` is EndoscopicTransferAndUnitaryTraceComparison §5.1, which §9.3 cites for the same step and §10.4 does not. Add §5.1 to the route and to the *Needs:* line.

## Questions for the author

- In §10.4(b), is `Λ(π_p)` meant with `r_μ` or with its contragredient, for a geometric Frobenius `Φ_𝔭`? [Kot92a] is cited by its statement number without the text, so I could not compare the convention with Theorem 1 there. The route of (c) uses only that `Λ(π_p)` depends on `π_p` alone, so it does not depend on the answer; the formula of (b) does.

## Previous findings

- R01 — repaired: §10.4 states "(a) *Trace comparison*", "(b) *Frobenius traces*", "(c) *Parity*", "(d) *Global Jacquet–Langlands correspondence*" with sources [CL99], [Kot92a], [Bad08], and its *Needs:* line cites a provider for each route input.
- C01 — repaired: the description now reads "#4629 also states §§9.7, 11.10 and 11.11 under the same numbers, and §10.4's division-algebra case as a §10.7; the second to merge keeps the first's sections and drops its own."
- C02 — repaired: the description now reads "drops the predicates `IsStrongGenericAt` and `IsCompletelySplitStrongGenericPrime` … and declares nothing."
- C03 — repaired: the *Needs:* line of §11.11 opens "this roadmap §§9.3, 9.7, 11.10".
- C04 — repaired: §11.10 defines the endoscopic data without similitude factor and "`ζ̃_{n₁,n₂,*}(Π₁ ⊗ Π₂)` is the normalized induction of `Π₁ · (ϖ ∘ det)^{ε(N−n₁)} ⊗ Π₂ · (ϖ ∘ det)^{ε(N−n₂)}`".
- N01 — repaired: no line number of a text extraction remains; each locator keeps its statement number or printed page.
- N02 — repaired: the *Needs:* line of §11.4 writes "AlgebraicModularFormsAndSerreWeights R15.5, §5.10", as the other three places do.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §10.4(a), `tr(R_𝒢(φ) ∘ I_θ) = c · tr R_G(f)` | essential place for the cocentre `D_n`; `nd` odd and even (`d = [F⁺:ℚ]`); condition at one place of CL99 | `Z(Ĝ_n)^Γ = ℂ^× × {z = ±1 : z^{nd} = 1}`, `π_0` of order 1 or 2; `z = −1` stays nontrivial in `π_0` of the invariants of complex conjugation; proper data vanish by §10.1's index argument | sound; CL99 A.3.1 has `c = 1` for `ker ν` |
| §10.4(b), `tr(Φ_𝔭^j) = a(π_f)(dim r_μ)⁻¹ Σ λ^j` | `j = 0` formally; `n = 2`, signature `(1,1)` at one place, `π_f` trivial | `j = 0`: both sides `a(π_f)`, as §10.3. Curve: `a = 2`, `dim r_μ = 2`, `Λ = p^{1/2}{p^{1/2}, p^{−1/2}} = {p, 1}`; both sides `1 + p^j` | sound; dual convention not checked (question) |
| §10.4(c), one parity for `π`, `π′` with `π_p ≅ π′_p` | `a(π_f) = 0`; `π′_f ≠ π_f` away from `p`; Shimura curve | `a = 0` would force every `H^i[π_f] = 0`, contradiction; degrees of `π_f` = weights of `Λ(π_p)` = degrees of `π′_f`; curve: weights `0, 2`, both even, `ep(1) = 2 > 0` | sound; stronger than CL99 A.4.2, by its proof |
| §10.4(d), global `JL` for `D` of degree `n` over `L` | `B` over `F` totally imaginary; `n = 1` | Bad08 assumes no infinite place ramified: holds since `F_v = ℂ`; `n = 1`: `D = L`, `JL` the identity | sound; as Bad08 Theorem 5.1(a) |
| §10.4, coefficient `Σ_ρ m(ρ) ep(ρ_∞) dim ρ_T^{K_T} ≠ 0` | terms with `ep = 0`; `ρ_p` against `π_p` at split `p` | `ep = 0` terms drop; `BC` at split `p` is `π_p ↦ π_p ⊗ π_p^θ`, injective, so `ρ_p ≅ π_p` and (c) gives one sign; `π` contributes `> 0` in absolute value | sound |
| §10.4, `Π⁰` conjugate self-dual | `θ(λ, g) = (λ^c, λ^c g^♯)` on `ψ ⊗ Π⁰` | `θ`-stability gives `Π⁰ ≅ Π⁰ ∘ ♯ = (Π⁰ ∘ c)^∨` and `ψ = ψ^c ω_{Π⁰}^c|_{𝔸_𝒦}`; no twist on `Π⁰` | sound; provider C03 |
| §11.10, `ζ̃_{n₁,n₂,*}` without similitude | `n⃗ = (N)`; `N = 2`, `(1,1)`; `N = 3`, `(2,1)` | `(N)`: identity. `(1,1)`: `ε(1) = 1` on both blocks, `χ₁ϖ ⊞ χ₂ϖ`. `(2,1)`: `ε(1) = 1` on the first, `ε(2) = 0` on the second | sound; agrees with supplier §§6.6, 6.8(c) |
| Description, paragraph on this folder | declarations removed; gaps at head; suppliers added | four declarations named; 0 gap tokens at head; two supplier headings added and not named | C01 |

The rows for statements the change does not touch stand as in the previous review, of `86a2d65`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.4 | AutomorphicGaloisRepresentationsPartII AG2.3 «Arbitrary regular conjugate-self-dual existence», AG2.5 | yes | yes, for the second step | unchanged citation |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §4.9 | yes | yes: (a)–(b) unit and spherical base-change fundamental lemma at unramified places | |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.6, 6.8, 6.9 | yes | yes: §6.6(d) the automorphism `θ`; §6.8 unramified `BC*`; §6.9(a) transfer, surjectivity and injective base change at places split in `𝒦` | stated for `G_n⃗`; used where `G(ℚ_v) ≅ G_n(ℚ_v)` |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.10, 6.18 | yes | yes: §6.10(a) Euler–Poincaré and `θ`-Lefschetz functions, BC-matching, arbitrary signature; §6.18 Kottwitz's stabilization of elliptic terms | |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §§8.3, 8.10, 8.14 | yes | yes: Tate and Honda; `B`-linear isogeny classes over `𝔽̄_p` for `p`-adically split `B`; polarized realizations and `ker¹(ℚ, H_z)` | `p ∉ S` split completely gives split `B_p` |
| §10.4 | AutomorphicSpectralTheory §6.17 | yes | yes: trace formula for compact quotients, both sides | the twisted form is derived in the route |
| §10.4 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes | for isobaric sums | C03 |
| §10.4 | DeligneWeightsAndPurity §7.15 | yes | yes: (ii) Frobenius eigenvalues on `H^i` of a proper smooth variety are Weil numbers of weight `i` | |
| §10.4 | EtaleCohomologyFoundations §§F.2.1, F.2.3 | yes | yes: proper base change; local acyclicity of smooth morphisms with cospecialization | |
| §10.4 | EtaleDualityAndPerverseSheaves §6.5 | yes | yes: the Fujiwara–Varshavsky trace formula, a finite sum of naive local terms for a high Frobenius twist | |
| §10.4 | Tau Ceti `NumberField.Chebotarev.infinite_frobeniusPrimeSet` | yes, `TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean` | yes: infinitely many primes with a given Frobenius class | |
| §10.4 | this roadmap §§8.1, 8.2, 8.4, 10.1, 10.2, 10.3 | yes | yes | |
| §11.10 | EndoscopicTransferAndUnitaryTraceComparison §§7.1–7.11, 8.1–8.21 | yes, all headings | yes: Igusa varieties and their cohomology; counting and stabilization assembled by §8.21 | stated as rerun for a non-simple algebra, not as supplied |
| §11.10 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.25, 6.30 | yes | yes: the character `ϖ`, the stable–twisted identity, `ϖ` with minimal ramification; as in the previous review | unchanged citation |
| §11.10 | PELModuli §§M0.2, M0.6–M0.8, M4.8, M4.9 | yes | yes: type A data, similitude group, CM moduli and torus-invariant cohomology; as in the previous review | unchanged citation |
| §11.10 | IgusaVarietiesAndTorsionConcentration §§1.3–1.8 | yes | yes: Mantovan's Igusa varieties to the alternating class; as in the previous review | unchanged citation |
| §11.11 | this roadmap §§9.3, 9.7, 11.10 | yes | yes | added by the repair |
| §11.4 | AlgebraicModularFormsAndSerreWeights R15.5, §5.10 | yes | yes | only the form of the citation changed |
| §8.1 | PELModuli §§M0.2, M0.6, M0.7, M0.9, M0.12, M0.13, M0.16, M0.17, M1.9, M2.10, M3.1, M3.4, M4.3, M5.5 | yes | yes: the 14 headings resolved carry the subjects used | unchanged citation |
| §8.2 | PELModuli §§M1.13, M2.8, M2.10, M2.11, M6.1 | yes | yes: the 5 headings resolved carry the subjects used | unchanged citation |
| §8.2 | ShimuraCompactifications §§1.4, 7.3, 7.5, 7.18 | yes | yes: the 4 headings resolved carry the subjects used | unchanged citation |
| §8.3 | PELModuli §M0.27 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §8.3 | IgusaVarietiesAndTorsionConcentration §0.11 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §8.3 | BunGAndNewtonStrata §§1.13, 1.23, 1.25, 1.26, 1.30 | yes | yes: the 5 headings resolved carry the subjects used | unchanged citation |
| §8.4 | SmoothRepresentationsOfLocalGroups SR.1.2, SR.4.1, SR.4.3 | yes | yes: the 3 headings resolved carry the subjects used | unchanged citation |
| §8.4 | IntegralHeckeAndGaloisDeterminants §3b.1 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §8.4 | AutomorphicGaloisRepresentationsPartII AG2.0 «Automorphic specialization of the integral Hecke polynomial» | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §8.4 | PELModuli §M1.13 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §8.5 | IgusaVarietiesAndTorsionConcentration §5.1 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §8.5 | AutomorphicGaloisRepresentationsPartII AG2.0, AG2.7 «Dual and character-twist Hecke comparison», «Strong local decomposed genericity» | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §8.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §8.6 | EtaleDualityAndPerverseSheaves §0.5 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §8.6 | ArithmeticLocallySymmetricSpaces ALS.4.9, ALS.5a.2, ALS.5a.4 | yes | yes: the 3 headings resolved carry the subjects used | unchanged citation |
| §8.6 | IgusaVarietiesAndTorsionConcentration §§1.3, 1.7, 5.2 | yes | yes: the 3 headings resolved carry the subjects used | unchanged citation |
| §8.7 | AutomorphicGaloisRepresentationsPartII AG2.7 «Strong local decomposed genericity» | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §8.8 | AutomorphicGaloisRepresentationsPartII AG2.7 «Infinitely many decomposed generic primes» | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §8.9 | PELModuli §§M3.3, M3.4 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §8.9 | IgusaVarietiesAndTorsionConcentration §§0.12, 0.24, 1.1, 1.2, 1.3, 1.4, 1.4a, 1.6 | yes | yes: the 8 headings resolved carry the subjects used | unchanged citation |
| §8.9 | BunGAndNewtonStrata §§1.25, 1.26 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §8.9 | IntegralHeckeAndGaloisDeterminants §§2.1–2.2 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §8.9 | ArithmeticLocallySymmetricSpaces ALS.4.9 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §9.1 | EndoscopicTransferAndUnitaryTraceComparison §§1.8, 4.9, 4.10a, 6.6–6.10, 6.15, 6.21, 6.25, 7.10, 8.1, 8.20, 8.21 | yes | yes: the 12 headings resolved carry the subjects used | unchanged citation |
| §9.1 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.30 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §9.1 | SmoothRepresentationsOfLocalGroups SR.4.1 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §9.1 | IgusaVarietiesAndTorsionConcentration §1.8 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §9.2 | EndoscopicTransferAndUnitaryTraceComparison §§6.8, 7.5, 10.32, 14.2, 14.3 | yes | yes: the 5 headings resolved carry the subjects used | unchanged citation |
| §9.2 | SmoothRepresentationsOfLocalGroups SR.2.2 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §9.3 | EndoscopicTransferAndUnitaryTraceComparison §§4.9, 4.10a, 5.1, 6.1, 6.8, 6.9, 6.10, 6.22, 8.11, 14.2, 14.3 | yes | yes: the 11 headings resolved carry the subjects used | unchanged citation |
| §9.3 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 «Strong multiplicity one for isobaric sums» | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §9.3 | IgusaVarietiesAndTorsionConcentration §1.8 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §9.4 | AutomorphicGaloisRepresentationsPartII AG2.3 «The Caraiani–Scholze discrete normalization» | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §9.4 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §9.4 | IgusaVarietiesAndTorsionConcentration §1.8 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §9.5 | BunGAndNewtonStrata §§1.13, 1.25, 1.26, 1.30, 1.32 | yes | yes: the 5 headings resolved carry the subjects used | unchanged citation |
| §9.6 | EndoscopicTransferAndUnitaryTraceComparison §§10.20, 10.21, 10.26, 10.30 | yes | yes: the 4 headings resolved carry the subjects used | unchanged citation |
| §9.6 | SmoothRepresentationsOfLocalGroups SR.3.1 «Cuspidal support», SR.5.2 «Modular generic segments» | yes | yes: the 3 headings resolved carry the subjects used | unchanged citation |
| §9.7 | AutomorphicGaloisRepresentationsPartII AG2.3 «The Caraiani–Scholze discrete normalization», AG2.5 «Caraiani’s full away-prime compatibility» | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §9.7 | EndoscopicTransferAndUnitaryTraceComparison §§10.26, 10.30 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §10.1 | EndoscopicTransferAndUnitaryTraceComparison §§1.8, 1.16, 6.7, 7.10, 8.1, 8.21 | yes | yes: the 6 headings resolved carry the subjects used | unchanged citation |
| §10.1 | IgusaVarietiesAndTorsionConcentration §1.8 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §10.2 | ComplexComparisonPartII §§C6.3–C6.4 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §10.2 | ArithmeticLocallySymmetricSpaces ALS.0.4, ALS.5b.4 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §10.2 | AutomorphicSpectralTheory §§5.10, 5.12, 5.14, 6.17, 6.19, 6.20 | yes | yes: the 6 headings resolved carry the subjects used | unchanged citation |
| §10.2 | EndoscopicTransferAndUnitaryTraceComparison §§1.16, 6.10, 6.18, 8.11, 14.2, 14.3 | yes | yes: the 6 headings resolved carry the subjects used | unchanged citation |
| §10.3 | ArithmeticLocallySymmetricSpaces ALS.0.4, ALS.5b.4 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §10.3 | AutomorphicSpectralTheory §§4.7, 5.10, 5.12, 5.14, 6.19 | yes | yes: the 5 headings resolved carry the subjects used | unchanged citation |
| §10.3 | ComplexComparisonPartII §§C6.3–C6.4 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §10.3 | PELModuli §M3.4 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §10.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §10.6 | EndoscopicTransferAndUnitaryTraceComparison §§10.20, 10.21, 10.26, 10.30 | yes | yes: the 4 headings resolved carry the subjects used | unchanged citation |
| §10.6 | SmoothRepresentationsOfLocalGroups SR.3.1 «Cuspidal support», SR.5.2 «Modular generic segments» | yes | yes: the 3 headings resolved carry the subjects used | unchanged citation |
| §11.2 | PerfectoidShimuraVarieties §2.2 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.2 | PELModuli §§M0.12, M6.1 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.2 | DiamondEtaleCohomology C0.18 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.2 | ClassicalAdicEtaleCohomology §§1.3, 8.2 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.2 | SchemeAndStackFoundations §2.15 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.3 | PerfectoidShimuraVarieties §3.5 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.3 | PELModuli §M0.12 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.3 | IgusaVarietiesAndTorsionConcentration §§1.7, 3.14, 3.17 | yes | yes: the 3 headings resolved carry the subjects used | unchanged citation |
| §11.3 | SchemeAndStackFoundations §2.2 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.3 | DiamondEtaleCohomology C0.1 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.3 | ClassicalAdicEtaleCohomology §1.4 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.4 | IgusaVarietiesAndTorsionConcentration §§1.4, 1.6, 1.7, 1.8, 4.5 | yes | yes: the 5 headings resolved carry the subjects used | unchanged citation |
| §11.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.30 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.4 | IntegralHeckeAndGaloisDeterminants §§2.1–2.2 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.4 | ArithmeticLocallySymmetricSpaces ALS.4.9 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.5 | AutomorphicGaloisRepresentationsPartII AG2.3 «The Caraiani–Scholze discrete normalization», AG2.7 «Residual representation of `π`» | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.5 | IntegralHeckeAndGaloisDeterminants §1.2 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.5 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.30 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.6 | IgusaVarietiesAndTorsionConcentration §§4.5, 5.5 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.6 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.6 | BunGAndNewtonStrata §§1.25, 1.26 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.7 | PELModuli §M3.4 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.8 | SchemeAndStackFoundations §2.15 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.8 | EtaleDualityAndPerverseSheaves §0.5 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.8 | IntegralHeckeAndGaloisDeterminants §§2.1–2.2 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.8 | ArithmeticLocallySymmetricSpaces ALS.4.9 | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.9 | IgusaVarietiesAndTorsionConcentration §§1.3–1.8, 3.14, 3.17, 4.4, 4.5, 5.1, 5.5, 7.2 | yes | yes: the 9 headings resolved carry the subjects used | unchanged citation |
| §11.9 | EndoscopicTransferAndUnitaryTraceComparison §§6.30, 13.1 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.9 | AutomorphicGaloisRepresentationsPartII AG2.7 «Genericity transfer and projective qualification» | yes | yes: the 1 heading resolved carries the subject used | unchanged citation |
| §11.9 | PELModuli §§M0.2, M0.6–M0.8, M2.8, M4.8, M4.9 | yes | yes: the 6 headings resolved carry the subjects used | unchanged citation |
| §11.9 | PerfectoidShimuraVarieties §§2.2, 3.5 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.9 | BunGAndNewtonStrata §§1.30, 1.32 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.9 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.11 | AutomorphicGaloisRepresentationsPartII AG2.3 «Arbitrary regular conjugate-self-dual existence», AG2.5 «Caraiani’s full away-prime compatibility» | yes | yes: the 2 headings resolved carry the subjects used | unchanged citation |
| §11.11 | EndoscopicTransferAndUnitaryTraceComparison §§1.8, 6.6, 6.30, 10.26, 10.30 | yes | yes: the 5 headings resolved carry the subjects used | unchanged citation |

The rows marked "unchanged citation" are the citations of sections the change touches only by removing line numbers of a text extraction from their locators: each cited id was resolved to its heading in the supplier at this head (range endpoints and every member of §§6.6–6.10, 7.1–7.11, 8.1–8.21 of EndoscopicTransferAndUnitaryTraceComparison included), and the heading's subject was set beside the use; their statements were read in the earlier reviews and are not changed by this pull request's diff of this folder. R15.5 is the identifier AlgebraicModularFormsAndSerreWeights gives its Layer 5.

- Change read: the README lines the diff touches (locators at about 70 places, §§10.4, 11.10, 11.11, the Layer 10 and 11 dependencies, Scope and ownership, the supplier contracts, the references); `Suggested.lean` unchanged; no heading or layer removed, renamed or reordered.
- Source locators checked against the text: CL99 Corollaire A.1.2 (p. 123), Lemme A.2.1 (pp. 124–125), Théorème A.3.1 and proof (pp. 126–127, CL99 lines 309–337), Théorème A.4.2 (p. 128, line 377), proof of Proposition A.4.3 (pp. 129–130, lines 389–429), Lemme A.5.1 (pp. 130–131), Théorème A.5.2 and proof (pp. 131–132, lines 466–507); Bad08 §4 (p. 23, lines 1036–1045) and Theorem 5.1(a) (p. 27, lines 1218–1221); CS17 §5.5 (p. 747, line 3976) and §5.6 (p. 749, lines 4058–4093). Of the seeded sample, §§8.1, 9.x, 10.2, 10.3, 10.5, 10.6, 11.6, 11.7 changed only by the removal of extraction line numbers; §11.10 is in the table.
- Library declarations opened: 1 (`NumberField.Chebotarev.infinite_frobeniusPrimeSet`).
- Cross-roadmap citations resolved: every row above (the citations of every *Needs:* line of §§8.1–11.11), against the suppliers at this head; none missing.
- Dependency check: `depcheck: 37 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `Suggested.lean` gives no message; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Record: no layer or item of the README at the merge base is removed or retitled; headlines unchanged, none statable at the pins, as the module docstring says.
- Description against the head: the paragraph on this folder and the sentence on #4629 agree with the head; C01 is what it leaves out.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; one object shared, as in the previous review: the Remark 5.5.6 comparison, whose general form this roadmap owns (§9.7). The four statements §10.4(a)–(d) have no other owner: EndoscopicTransferAndUnitaryTraceComparison §§6.23 and 10.13 treat the Harris–Taylor datum, GL2AutomorphicRepresentationsAndTransfer R17.3 the global Jacquet–Langlands correspondence in rank two, and no roadmap on `main` states it for degree `n`. No open pull request drops an id this README cites. #4629 changes this README, conflicts with it, and adds §§9.7, 11.10, 11.11 with the same subjects; the description states the order. AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 is added by this pull request and by #3027 and is not cited by this README: the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 6 passages compared with 3 sources (§10.4(a) and its route with CL99 A.3.1 and proof; (c) with CL99 A.4.2–A.5.1; the base-change step with the proof of CL99 A.5.2; (d) with Bad08 Theorem 5.1(a); the locator sentence of §10.4 with CS17 §5.6; the new paragraph of §11.10 with CS17 pp. 745–746), none shared beyond standard names; largest share of locators CS17, as in the previous reviews; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §11.9 is the genericity input of Liu–Tian–Xiao–Zhang–Zhu 2022 for Rankin–Selberg motives. Rests on the README's references and on CS17 as read.

## Not verifiable

- [Kot92a] Theorem 1, the source of §10.4(b): cited by its statement number without the text; checked only through its use in CL99 (proof of Proposition A.4.3) and the two computed instances in the table.
- Labesse's Théorème 4.3.4 and §3.1.7 of the main article of Astérisque 257, on which CL99 A.3.1 and the existence of `φ_T` rest: not among the texts held; not opened.
- The head of #4629 was not opened this round; what it adds to this README rests on the computed overlap list and the previous review.
- The description's counts over the whole pull request concern other folders and were not checked here.

## Source issues

- none

## For the human reviewers

- none

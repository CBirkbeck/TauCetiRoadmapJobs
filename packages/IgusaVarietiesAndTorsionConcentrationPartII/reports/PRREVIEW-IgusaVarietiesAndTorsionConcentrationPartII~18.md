# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4629 at 70f8b4d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 129 changed lines since `05dde72`. The change replaces the four supplier gaps the roadmap had on `main` by five sections of its own (§§8.10, 9.7, 10.7, 11.10, 11.11) and retargets layer citations to sections; all five were read against their sources and suppliers. Needs changes, with one finding: §10.7 now states base change for unitary groups of central division algebras as a result proved here, but the inputs of its route have no provider and no cited source proves it. §§8.10, 9.7, 11.10 and 11.11 are sound. Five small corrections and two format notes do not block; nothing is left for a human to decide beyond the final approval.

## R01 (P2) — §10.7 states base change for unitary groups of central division algebras, but the inputs of its route have no provider and no cited source proves the statement

An implementer of §10.7 cannot tell what its proof may use. On `main` the statement was a contract on a supplier; at this head it is a target of this roadmap ("Prove the following", line 477), used by §10.4, §§10.5–10.6 and the Case 1 parts of Layer 11. For its route §10.7 says "The route is described in §10.4" (line 482), and §10.4 gives one sentence (line 443): base change "through the point-counting formula for the proper `S_K`, its stabilization against the twisted trace formula of `Res_{𝒦/ℚ} G_𝒦`, and purity to rule out cancellation", and for a division algebra "the transfer to `GL_n(𝔸_F)` also needs the global Jacquet–Langlands correspondence". The *Needs:* line of §10.7 (line 484) lists §8.1, EndoscopicTransferAndUnitaryTraceComparison §§6.6, 6.8, 6.9 and AutomorphicGaloisRepresentationsPartII AG2.0 and §AG2.3.1: none of the four inputs the route names. The locators do not cover the case, as the section itself says: [CS17] §5.6, p. 749, refers to Shin's appendix (CS17 lines 4091–4093), and [Shin-BCU] Theorem 1.1 is for a hermitian form on an `n`-dimensional `F`-space, that is B = F (Shin-BCU lines 13–16).

Providers looked for. EndoscopicTransferAndUnitaryTraceComparison §6.18 (stabilization of the elliptic terms) and §§6.19–6.22 (the twisted trace formula) exist and are not cited. Its §§6.23 and 6.27 treat the division-algebra comparison only for the datum of signature `(1, n−1)` at one place with `[F⁺:ℚ]` even, which §10.4 rightly calls a special case; its §6.25 needs `G(𝔸_f) ≅ G_n(𝔸_f)`; its §10.13 is the point count for that same auxiliary datum; its §§4.7a and 4.8 are the local Jacquet–Langlands correspondence. No roadmap on `main` states the global Jacquet–Langlands correspondence between `B^×` and `GL_n` over `F` for general `n` (QuaternionArithmetic and GL2AutomorphicRepresentationsAndTransfer have rank two), and none states the Frobenius–Hecke trace formula for `S_K` of a Case 1 datum of arbitrary signature.

The smallest change: give each of the four inputs a provider in the route and on the *Needs:* line of §10.7. Cite the sections that exist (the stabilization and the twisted trace formula of EndoscopicTransferAndUnitaryTraceComparison, a purity statement for the smooth proper `S_K`), and state the two that nobody owns, the global Jacquet–Langlands transfer for `B^×` and the Frobenius trace formula for `S_K`, as statements with hypotheses and a source. The other open pull request that changes this README, #4856, does this in its §10.4, with the appendix of Clozel and Labesse to Labesse's Astérisque volume (Théorèmes A.3.1, A.4.2, A.5.2), Badulescu's global correspondence and Kottwitz's Theorem 1 as sources; the same four statements and locators would settle it here.

## C01 — The description names one of the results that #4856 also states in this README; there are five

The description says "#4856, which also changes this README, states that character as EndoscopicTransferAndUnitaryTraceComparison §6.30; the second to merge is rebased on the other." At its head #4856 also adds to this README a §9.7, a §11.10 and a §11.11 with the same subjects as the three added here, under other titles and wordings, and proves the division-algebra base change inside §10.4 where this head adds §10.7. A rebase that only renumbers would leave two statements of each result in one roadmap. A sentence that would be right: "#4856 also states the results of §§9.7, 10.7, 11.10 and 11.11 in this README (its §§9.7, 10.4, 11.10, 11.11) and the character of §8.10 as EndoscopicTransferAndUnitaryTraceComparison §6.30; the second to merge keeps the first's sections and drops its own."

## C02 — The *Needs:* lines of §§9.7 and 11.11 omit the sections their routes use for the local correspondence, and Layer 10's Dependencies omit §6.6

The route of §9.7 ends "The local Langlands correspondence carries the local components of the discrete blocks and of their isobaric sums, and twists by characters, to the corresponding sums and twists of parameters" (line 374); its *Needs:* line (line 376) lists only §§9.3, 9.4 and AutomorphicGaloisRepresentationsPartII §§AG2.3.14, AG2.5.3. EndoscopicTransferAndUnitaryTraceComparison §§10.26 and 10.30 state exactly this (the parameter of `L(δ₁, …, δ_t)` is the sum over its blocks, and it is the classical correspondence); §9.6 cites them. §11.11 uses the same step for `rec(Π_{w̃}|det|^{(1−N)/2})` and its line (line 658) omits them too. Add §§10.26, 10.30 to both. The *Needs:* line of §10.7 cites EndoscopicTransferAndUnitaryTraceComparison §6.6, which the Dependencies of Layer 10 (line 496) do not list.

## C03 — §§11.10 and 11.11 use `ζ̃_n⃗` and endoscopic data "without the similitude factor", which nothing defines in that setting

§11.11 puts `Π = ζ̃_{n⃗,*}(Π^n⃗)` "with `ζ̃_n⃗` normalized by `ϖ`" (line 654) and §11.10(b) takes the endoscopic data "represented as in [CS17] §5.2 without the similitude factor, with transfers normalized by `ϖ`" (line 645). The sections that define `ζ̃` (EndoscopicTransferAndUnitaryTraceComparison §§1.8, 6.6) do so for `F = F⁺F₀` with `F₀` imaginary quadratic, with the similitude coordinate and with `ϖ` a character of `F₀`; here `F` need not contain such a field and `ϖ` is a character of `F`. One sentence in §11.10 would fix the object, for instance that `ζ̃_{n⃗,*}(Π₁ ⊗ Π₂)` is the normalized induction of `Π₁·(ϖ∘det)^{ε(N−n₁)} ⊗ Π₂·(ϖ∘det)^{ε(N−n₂)}`, with `ε(m) ≡ m mod 2`.

## C04 — §11.10 cites "the proof of [Shin-BCU] Proposition 1.4" for a claim that stands in the proof of Theorem 1.1

Line 648 says every transfer is associated with a function on the base-change group "as in the proof of [Shin-BCU] Proposition 1.4 ([LTXZZ] pp. 366–367)". In Shin's appendix Proposition 1.4 is the trace identity (Shin-BCU line 118); the association statement is the Claim after equation (1.9), inside the proof of Theorem 1.1 (Shin-BCU lines 184–195). [LTXZZ] p. 367 has the same slip, which the README took over. Write "the Claim after (1.9) in the proof of [Shin-BCU] Theorem 1.1".

## C05 — Untouched text: §8.8 and `Suggested.lean` restate two theorems that the pinned Tau Ceti proves

`Suggested.lean` states `infinite_setOf_isCompletelySplitStrongGenericPrime` and `infinite_setOf_isStrongGenericAt_degree_one` with `sorry`, on two predicates of its own. The pinned Tau Ceti proves both: `MonoidHom.IsCompletelySplitStronglyGenericPrime.infinite_setOf_isCompletelySplitStronglyGenericPrime` (`TauCeti/NumberTheory/GaloisRepresentation/Genericity/DecomposedGeneric.lean`) and `MonoidHom.IsStronglyGenericPrime.infinite_setOf_isStronglyGenericPrime_degree_one` (`…/Genericity/StrongGenericPrimes.lean`), on predicates with the same clauses (unramified, `ℓ ∉ v`, eigenvalue ratios not in `{1, q_v}`; `[F:ℚ]` primes above `p`). In a separate pull request §8.8 would name them on an *In Tau Ceti:* line and the Lean file would drop the restatements; the statements of §8.8 stay. The change does not touch either file's lines on this.

## N01 — Three citations of a single section's object keep the layer id

"the same replacement of AG2.3 in its step 3" (§11.9, line 629) means §AG2.3.14; "AG2.7's weaker predicate" (Check of §11.9, line 636) is that of §AG2.7.5; "implies AG2.7's predicate" (Scope, line 701) is that of §AG2.7.9. All true; the citations beside them now name the sections.

## N02 — Untouched text: locators carry line numbers of a text extraction

48 lines of the README cite sources with line numbers a reader of the published papers cannot resolve ("CS17 lines 4091–4093" in §10.4). The five new sections have none. Each has its theorem, section or printed page beside it, so the line numbers can be dropped in a separate pull request.

## Questions for the author

- In §11.10(c) the identity is stated for components at the primes of `Σ` that are characteristic functions of any compact open subgroups, as [LTXZZ] p. 367 has it. Shin's Claim obtains the association only for `K_S` sufficiently small, by Morel's Lemma 8.4.1(i). Is "sufficiently small" meant? I could not read Morel's lemma, so I cannot say whether the statement fails for a large subgroup; without the similitude factor every stable class of a unitary group is a norm, which may be why [LTXZZ] drops the condition.
- For §11.10(b), does the route rerun the point count of EndoscopicTransferAndUnitaryTraceComparison Layers 7–8 for the datum over `F × F`, or deduce the formula from §8.21 for the two simple factors? The *Needs:* line (§§8.1, 8.20, 8.21) does not say which sections must hold for a non-simple algebra.

## Previous findings

The previous review of this pull request (at `279a23c`) had no finding. Its remarks at this head:

- C01 (four inherited supplier gaps) — repaired, with a new problem: no `gap:` token and no "must provide" contract remains; §§8.10, 9.7, 10.7, 11.10 and 11.11 state the four contracts in this roadmap, each saying in which supplier layer it belongs. The division-algebra contract became §10.7, whose route has no providers (R01).
- N01 (layer ids for single sections) — partly repaired: the contract line now reads "§AG2.3.14 «The Caraiani–Scholze discrete normalization»"; lines 629, 636 and 701 keep the layer ids; written again as N01.
- N02 (extraction line numbers) — not repaired, untouched text: 48 lines, down from 52 because the removed contracts carried four; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.10, `ϖ` of `𝒦` with `ϖ|_{𝔸_ℚ^×} = ω`, `Ram_ℚ(ϖ) = R` | `𝒦 = ℚ(i)`; `𝒦 = ℚ(√−3)`; `m` even; `F⁺ = ℚ(√5)` | `ℚ(i)`: `v(i−1)=1`, `v(−2)=2`, `ω₂` trivial on `1+4ℤ₂`: `k = 3` works. `ℚ(√−3)`: `v(ζ₃−1)=1`, `k = 2`. `m` even: `a = (−1)_∞` gives `ω(a) = −1 ≠ 1`. `ℚ(i)·ℚ(√5)`: `2 ∉ Spl`, hypothesis fails | sound; agrees with the non-example of §8.1 and Shin11 Lemma 7.1, p. 1722 |
| §8.10, `χ` trivial on `𝒦^× ∩ 𝔸_ℚ^×U` | `x = au` | `x/x̄ = u/ū` unit of norm 1, in `1+𝔭_w^k` at `w | R ≠ ∅`, so `= 1`; `χ(x) = ω(x) = 1` | sound; `R ≠ ∅` since `ℚ` has no unramified extension |
| §9.7, `WD(r_{Π^{S′},ℓ}|_w)^{F-ss} ≅ ι_ℓ⁻¹rec(Π⁰_w|det|^{(1−n)/2})` | twist bookkeeping against §AG2.3.14; wrong model `|det|^{(1−n_i)/2}` | `r_i ↔ Π_i|det|^{(1−n_i)/2}`, `ε_i ↔ |det|^{(n_i−n)/2}ϖ^{ε(n−n_i)}`: product `Π_i ϖ^{ε(n−n_i)}|det|^{(1−n)/2}`, the `i`-th block of `Π⁰|det|^{(1−n)/2}`; without `ε_i` the exponent is off by `(n_i−n)/2` | sound; CS17 Theorem 5.5.4 holds at any place of `F`, Remark 5.5.6 on p. 746 |
| §10.7, base change and `r_{π,ℓ}` for a division algebra `B` | `n = 1`; `B = F`; signature `(1,n−1)` datum; general Case 1 | `n = 1`: `B = F`. `B = F`: Shin-BCU Theorem 1.1. `(1,n−1)`, `[F⁺:ℚ]` even: supplier §§6.23, 6.27. General: no source, four route inputs uncited | R01 |
| §10.7, Frobenius polynomial `∏(X − q_v^{(n−1)/2}x_j)` | §AG2.0.7 | `P_v(π_v; X) = ∏_j (X − q_v^{(n−1)/2}α_j)` there, geometric Frobenius | agrees |
| §11.10(a), `ϖ` of `F` with `ϖ|_{𝔸_{F⁺}^×} = η`, unramified off `Σ⁺` | argument of §8.10 for `F/F⁺`; `Σ⁺` at a split place | `η_v` trivial on units for `v ∉ Σ⁺ ⊇ Σ⁺_bad`; at real `v`, `η_v = sgn = (a/|a|)^{m_τ}`, `m_τ` odd; `x/x^c` of absolute value 1 at every complex place, a root of unity (Kronecker), `= 1` | sound; LTXZZ p. 366 fixes such a `ϖ` |
| §11.10, `Σ⁺_bad` | LTXZZ notation | README: places above the rational primes ramified in `F`; LTXZZ: union of `Σ⁺_p` over `p` ramified in `F` | agrees |
| §11.10(b), trace `= Σ_H ι(G, H) ST^H_e(φ^H)` | factor `|ker¹(ℚ, G)|` of supplier §8.21 | supplier: factor present; here `G = Res_{F⁺/ℚ}U(V)`, Hasse principle for hermitian forms gives 1; LTXZZ p. 367 prints none | sound; see the second question |
| §11.11, polynomial `∏(X − q_v^{(N−1)/2}x_j)` and `WD` at `w̃` | `N = 1`; `n⃗ = (1,1)` | `N = 1`: `X − x`. `(1,1)`: blocks `χ_iϖ|·|^{−1/2}`, Frobenius `q^{1/2}x_j`, both sides | sound; `ζ̃` undefined in this setting (C03) |
| Description, sentence on this folder | sections added; gaps at head; #4856's head | 5 headings added (§§8.10, 9.7, 10.7, 11.10, 11.11), 0 `gap:` tokens: as described. #4856 adds §§9.7, 11.10, 11.11 too | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.1 | PELModuli §§M0.2, M0.6, M0.7, M0.9, M0.12, M0.13, M0.16, M0.17, M1.9, M2.10, M3.1, M3.4, M4.3, M5.5 | yes, all 14 | yes: type A data, similitude group and its `ker¹`, Shimura datum, signatures, reflex field, `M_K^ad`, Kodaira–Spencer, complex points, canonical models, `unitaryRationalDatum` | citation untouched; by heading and opening statement |
| §8.4 | SmoothRepresentationsOfLocalGroups SR.1.2, SR.4.1, SR.4.3 | yes | yes: double-coset ring; Satake transform; `S([K diag(ϖ,…,1) K]) = q^{r(n−r)/2}e_r` | citation untouched |
| §8.4 | IntegralHeckeAndGaloisDeterminants §3b.1 | yes | yes: maximal ideals of Galois type for `(m, n, Frob, P)` | citation untouched |
| §8.4 | AutomorphicGaloisRepresentationsPartII §AG2.0.7 | yes | yes: `P_v(π_v; X) = ∏(X − q_v^{(n−1)/2}α_j)` | retargeted from AG2.0 |
| §8.4 | PELModuli §M1.13 | yes | yes: level change and `heckeTranslate g` | citation untouched |
| §8.5 | IgusaVarietiesAndTorsionConcentration §5.1 | yes | yes: `ι[KgK] = [Kg⁻¹K]`, `𝔪^∨ = ι(𝔪)`, same residue field | citation untouched |
| §8.5 | AutomorphicGaloisRepresentationsPartII AG2.0, §AG2.7.4, §AG2.7.8 | yes | yes: `r_{m^∨} ≅ r_m^∨ ⊗ ε̄^{1−n}`, eigenvalues `q_v^{n−1}/α_i`, character twists; the strong local predicate | retargeted |
| §8.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: Brauer–Nesbitt for semisimple representations; density of `Σ_C` from Haar measure | citation untouched |
| §8.7 | AutomorphicGaloisRepresentationsPartII §AG2.7.8 | yes | yes: the strong local predicate `α_i/α_j ∉ {1, q}` | retargeted |
| §8.8 | AutomorphicGaloisRepresentationsPartII §AG2.7.9 | yes | yes: infinitely many decomposed generic primes avoiding a finite set | retargeted |
| §8.10 | EndoscopicTransferAndUnitaryTraceComparison §6.3 | yes | yes: unitary `ϖ` of `C_{F₀}` restricting to `ω`, `ϖ_∞(z) = (z/|z|)^m` with `m` odd, `Ram_ℚ(ϖ)` | §8.10's `χ` has this archimedean type |
| §9.1 | EndoscopicTransferAndUnitaryTraceComparison §§1.8, 4.9, 4.10a, 6.3, 6.6–6.10, 6.15, 6.21, 6.25, 7.10, 8.1, 8.20, 8.21 | yes, all 16 | yes: endoscopic data of `G_{n⃗}`; base-change transfer; `ϖ`; `ST^H_e`, `ι(G,H)`; no cuspidal subsets for `[F⁺:ℚ] ≥ 2`; stable–twisted identity; Igusa trace formula | gap token on §6.3 removed; the rest untouched |
| §9.1 | SmoothRepresentationsOfLocalGroups SR.4.1 | yes | yes: Satake transform for an unramified group and hyperspecial `K` | citation untouched |
| §9.1 | IgusaVarietiesAndTorsionConcentration §1.8 | yes | yes: the alternating class and its `S`-unramified part | citation untouched |
| §9.4 | AutomorphicGaloisRepresentationsPartII §AG2.3.14 | yes | yes: `r_{Π^S,ℓ} = ⊕ r_i ⊗ ε_i`, unramified off `S ∪ {ℓ}`, Hecke polynomial at split `v`; it leaves the Remark 5.5.6 comparison apart | |
| §9.4 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: Brauer–Nesbitt; Haar-measure Chebotarev | citation untouched |
| §9.4 | IgusaVarietiesAndTorsionConcentration §1.8 | yes | yes: the alternating class and its `S`-unramified part | citation untouched |
| §9.6 | EndoscopicTransferAndUnitaryTraceComparison §§10.20, 10.21, 10.26, 10.30 | yes | yes: functoriality of `σ_ss`; supercuspidal bijection; `LLC_WD` on segments; `LLC_WD = C_geo` | citation untouched |
| §9.6 | SmoothRepresentationsOfLocalGroups SR.3.1, SR.5.2 | yes | yes: cuspidal support; the unit «Modular generic segments» stands inside SR.5.2 | citation untouched |
| §9.7 | AutomorphicGaloisRepresentationsPartII §§AG2.3.14, AG2.5.3 | yes | yes: the discrete normalization as above; `WD(r|_{G_{L_v}})^{F-ss} ≅ ι⁻¹rec(π_v|det|^{(1−n)/2})` with `N`, every `v ∤ ℓ`, any CM field | new section |
| §10.4 | AutomorphicGaloisRepresentationsPartII §§AG2.3.1, AG2.5.3 | yes | yes: any CM field, every rank, regular algebraic conjugate self-dual cuspidal; full away-prime compatibility | |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.8, 6.9 | yes | yes: unramified transfer identities; transfer at places split in `F₀`, injective there | |
| §10.7 | EndoscopicTransferAndUnitaryTraceComparison §§6.6, 6.8, 6.9 | yes | yes: base-change groups and `L`-morphisms; unramified and split-place transfer | new section |
| §10.7 | AutomorphicGaloisRepresentationsPartII AG2.0, §AG2.3.1 | yes | yes for the second step: attachment conventions, §AG2.0.7's polynomial, existence for any CM field | the first step of §10.7 has no citation (R01) |
| §11.4 | IgusaVarietiesAndTorsionConcentration §§1.4, 1.6, 1.7, 1.8, 4.5 | yes | yes: perfection of Mantovan's tower; actions and scalar kernel; cohomology complexes; alternating class; minimal-stratum concentration | citation untouched |
| §11.4 | AlgebraicModularFormsAndSerreWeights Layer 5, §5.10 | yes | yes: an eigenvector of commuting operators in `M/ϖM`, `M` finite free over a DVR, lifts after a finite extension | citation untouched |
| §11.4 | EndoscopicTransferAndUnitaryTraceComparison §6.3 | yes | yes, as in §8.10 | gap token removed; §8.10 added beside it |
| §11.4 | IntegralHeckeAndGaloisDeterminants §§2.1–2.2 | yes | yes: finiteness of Hecke images in the derived category; nilpotence of ghosts | citation untouched |
| §11.4 | ArithmeticLocallySymmetricSpaces ALS.4.9 | yes | yes: localization of a perfect Hecke complex at a maximal ideal by the idempotent `e_𝔪` | citation untouched |
| §11.5 | AutomorphicGaloisRepresentationsPartII §§AG2.3.14, AG2.7.2 | yes | yes: the discrete normalization; semisimplified reduction, unramified with the reduced polynomials at good `v` | retargeted |
| §11.5 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: Brauer–Nesbitt; Haar-measure Chebotarev | citation untouched |
| §11.5 | IntegralHeckeAndGaloisDeterminants §1.2 | yes | yes: determinants over a field and reconstruction of the semisimple representation | citation untouched; by heading and opening statement |
| §11.5 | EndoscopicTransferAndUnitaryTraceComparison §6.3 | yes | yes, as in §8.10 | gap token removed |
| §11.6 | IgusaVarietiesAndTorsionConcentration §§4.5, 5.5 | yes | yes: minimal-stratum concentration; `ρ ≅ ⊕χ_i` when `ρ̄` is decomposed generic | citation untouched |
| §11.6 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: Brauer–Nesbitt; Haar-measure Chebotarev | citation untouched |
| §11.6 | BunGAndNewtonStrata §§1.25, 1.26 | yes | yes: unique maximum of `B(G,{μ})`; μ-ordinary class, existing for quasi-split `G` | citation untouched |
| §11.9 | IgusaVarietiesAndTorsionConcentration §§1.3–1.8, 3.14, 3.17, 4.4, 4.5, 5.1, 5.5, 7.2 | yes, all 13 | yes: Igusa towers and cohomology; fibres of `π_HT`; perversity and concentration; dual ideals; cohomologically generic `φ` | citation untouched |
| §11.9 | EndoscopicTransferAndUnitaryTraceComparison §13.1 | yes | yes: standard hermitian spaces over a CM extension, weak base change | citation untouched |
| §11.9 | AutomorphicGaloisRepresentationsPartII §AG2.7.10 | yes | yes: the nonratio predicate is invariant under permutation, scaling, inversion, field extension | retargeted |
| §11.9 | PELModuli §§M0.2, M0.6–M0.8, M2.8, M4.8, M4.9 | yes | yes: type A data and similitude groups; representability and smoothness; M4.9's torus-invariant cohomology for the group of M4.8 | citation untouched |
| §11.9 | PerfectoidShimuraVarieties §§2.2, 3.5 | yes | yes: the open Hodge-type tower is perfectoid; adic `π_HT` to the flag variety | citation untouched |
| §11.9 | BunGAndNewtonStrata §§1.30, 1.32 | yes | yes: `B` of products and unramified restrictions of scalars; the one class with quasi-split `J_b` is ordinary | citation untouched |
| §11.9 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: Brauer–Nesbitt; Haar-measure Chebotarev | citation untouched |
| §11.10 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.25, 8.1, 8.20, 8.21, 13.1 | yes | §§6.3, 6.25, 8.21 are for an imaginary quadratic subfield, similitude groups and simple PEL algebras, and §11.10 states their forms for its datum; §§8.1, 8.20, 13.1 yes | stated as extensions, not as supplied |
| §11.10 | PELModuli §§M0.2, M0.6–M0.8, M4.8, M4.9 | yes | yes: type A data and similitude groups; M4.9 defines the torus-invariant cohomology for the finite group of M4.8 | M0.2, M0.6–M0.8 by heading |
| §11.10 | IgusaVarietiesAndTorsionConcentration §1.8 | yes | yes: the alternating class and its `S`-unramified part | |
| §11.11 | AutomorphicGaloisRepresentationsPartII §§AG2.3.1, AG2.5.3 | yes | yes: existence for any CM field and rank; full away-prime compatibility | new section |
| §§9.6, 10.4, 11.4–11.6, 11.9 | this roadmap §§8.10, 9.7, 10.7, 11.10, 11.11 | yes | yes, each states what the removed contract stated | §10.7: R01 |

- Change read: all 43 hunks of the README against the merge base (five sections added, 0 headings removed or renamed, no layer added, removed or reordered, no tag moved); `Suggested.lean` is unchanged. The folder is the same at the pull request's live head `a94bdfb`.
- Source locators checked against the text: Shin11 Lemma 7.1 (printed p. 1722, Shin11 lines 3469–3482); CS17 Theorem 5.5.4 (lines 3851–3859), Remark 5.5.6 (p. 746, lines 3950–3966), §5.6 (lines 4091–4093); Shin-BCU setting and Theorem 1.1 (lines 13–17, 41), Proposition 1.4 and the Claim (lines 118–125, 184–195); LTXZZ notation `Σ⁺_bad` (line 529), Proposition D.1.3 and its proof (pp. 365–367, lines 10579–10680). Of the seeded sample, §§8.10, 11.10 and 11.11 are new and are covered by these; §§8.3, 8.5, 9.4, 9.6, 11.4 and 11.9 are touched only by a retargeted citation, checked in the table; the other targets are untouched.
- Library declarations opened at the pin: `MonoidHom.IsStronglyGenericPrime`, `IsStronglyGenericPrime.infinite_setOf_isStronglyGenericPrime_degree_one` (`Genericity/StrongGenericPrimes.lean`); `MonoidHom.IsCompletelySplitStronglyGenericPrime` and its infinitude theorem (`Genericity/DecomposedGeneric.lean`).
- Cross-roadmap citations resolved: 47 rows, one per section and roadmap (every `*Needs:*` citation of the 18 sections the change touches; the untouched items by heading and opening statement); AutomorphicGaloisRepresentationsPartII and EndoscopicTransferAndUnitaryTraceComparison are identical to `main` at this head.
- Dependency check: `depcheck: 38 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head (one note on the bare `import Mathlib`, not a remark). Elaboration of `Suggested.lean`: two `sorry` warnings (lines 89, 104), nothing else; the file is unchanged, so its four signatures stand as compared before.
- Record: the README at the merge base has 4 layers; the head keeps all four ids and titles and every item; the removed lines are the `gap:` contracts, whose statements are now §§8.10, 9.7, 10.7, 11.10, 11.11.
- Downstream use: CS17 Theorem 1.1 (§11.7), 5 clauses: compact unitary datum → §8.1; `𝔪` with decomposed generic `ρ_𝔪` → §§8.7, 11.5; auxiliary prime → §8.8; Case 2 concentration → §§9.6, 9.7, 8.10, 11.6; Case 1 concentration → §§10.4–10.6, resting on §10.7, whose first step has no provider (R01).

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; nothing shared with a roadmap on `main`. The five new sections lie in the subjects of the last two, and neither states them at this head: §6.3 gives only finiteness of `Ram_ℚ(ϖ)`; §AG2.7.15 exports the Remark 5.5.6 comparison only for a supercuspidal summand with the parameter supplied; §AG2.2.4 assembles rank `2n` with B = F; §§6.25 and 8.21 are for similitude groups and simple algebras. Owner of each: this roadmap. #4856 changes this README, conflicts with it, and adds §§9.7, 11.10, 11.11 with the same subjects (C01): the second to merge renumbers or drops its additions and their citations. ReductiveGroups §3A.8 is added by this pull request and by #2450 and is not cited by this README. #5417 merges cleanly. No open pull request drops an id this README cites.

Source independence: changed passages only; 5 passages compared with 4 sources (§8.10 with the proof of Shin11 Lemma 7.1; §9.7 with CS17 Remark 5.5.6; §10.7 with CS17 §5.6 and Shin-BCU Theorem 1.1; §11.10 with LTXZZ pp. 366–367; §11.11 with CS17 Theorem 5.5.4), none shared: §8.10's construction is not Shin's, which corrects a given character by a second one; largest share of locators CS17; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §§11.9–11.11 are Proposition D.1.3 of Liu–Tian–Xiao–Zhang–Zhu 2022, used for Rankin–Selberg motives. Rests on the README's references and on CS17 and LTXZZ as read.

## Not verifiable

- Morel's Lemma 8.4.1(i), on which Shin's Claim rests, and the Clozel–Labesse appendix: not opened this round; the first question depends on the former.
- The head of #5417 was not opened; that it merges cleanly rests on the computed list of open pull requests.
- The description's counts for its section checker concern the whole repository and were not recomputed.
- `LocallySymmetric.FrankeInput` (contract for ArithmeticLocallySymmetricSpaces, untouched): a name of that roadmap's hypothesis, not a library declaration; not pursued.

## Source issues

- **Gap** in CS17 at §5.6, p. 749: the source says stable base change for the division-algebra unitary group is established in Shin's appendix; it should cite a result covering division algebras, since that appendix treats hermitian forms on `F`-spaces; affects the proof.
- **Misprint** in LTXZZ at the proof of Proposition D.1.3, p. 367: the source says the association claim is in the proof of Proposition 1.4 of Shin's appendix; it should be the Claim in the proof of Theorem 1.1 there; affects nothing.
- **Gap** in LTXZZ at the proof of Proposition D.1.3, p. 367: the source says the characteristic function of some open compact subgroup at the bad primes has associated functions; it should say why no smallness is needed, or require it as Shin's Claim does; affects the proof.

## For the human reviewers

- none

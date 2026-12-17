# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4629 at ce091b0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 58 lines changed since `70f8b4d`. Accepted: the one finding of the previous review is repaired, since §10.7 now states the four inputs of its route (trace comparison, Frobenius traces, parity, global Jacquet–Langlands) with hypotheses, sources and a provider for each step, and the repair was read against Clozel–Labesse, Badulescu and the cited supplier sections without finding a new problem. One small correction and one format note remain, both about untouched text and neither blocking; one question for the author about a convention in §10.7(b). Nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: §8.8 and `Suggested.lean` restate two theorems that the pinned Tau Ceti proves

`Suggested.lean` states `infinite_setOf_isCompletelySplitStrongGenericPrime` and `infinite_setOf_isStrongGenericAt_degree_one` with `sorry`, on two predicates of its own. The pinned Tau Ceti proves both: `MonoidHom.IsCompletelySplitStronglyGenericPrime.infinite_setOf_isCompletelySplitStronglyGenericPrime` (`TauCeti/NumberTheory/GaloisRepresentation/Genericity/DecomposedGeneric.lean`) and `MonoidHom.IsStronglyGenericPrime.infinite_setOf_isStronglyGenericPrime_degree_one` (`TauCeti/NumberTheory/GaloisRepresentation/Genericity/StrongGenericPrimes.lean`), on predicates with the same clauses. In a separate pull request §8.8 would name them on an *In Tau Ceti:* line and the Lean file would drop the restatements; the statements of §8.8 stay. This change does not touch either file's lines on this.

## N01 — Untouched text: locators carry line numbers of a text extraction

48 lines of the README cite sources with line numbers a reader of the published papers cannot resolve ("CS17 lines 4091–4093" in §10.4, "LTXZZ lines 10667–10680" in §11.9). The passages added by this change have none. Each has its theorem, section or printed page beside it, so the line numbers can be dropped in a separate pull request.

## Questions for the author

- In §10.7(b), `r_μ` is "the representation of `Ĝ` attached to `μ`" and `Φ_𝔭` is a geometric Frobenius. Is the highest weight `μ` or `−μ` (Kottwitz writes `r_{−μ}`, as I recall)? The two give `Λ(π_p)` and its inverse-twisted multiset, which differ for `n ≥ 2` unless `π_p` is self-dual; the parity argument of (c) is the same for both, so nothing downstream depends on it. I could not read [Kot92a] (it is behind a paywall), so I cannot say which the README intends; a two-term witness (a compact Shimura curve and one unramified `π_p`) would pin it.

## Previous findings

- R01 — repaired: §10.7 "uses four statements, which this section also proves for every Case 1 datum", (a)–(d), each with a source; its route cites a provider for every step, and its *Needs:* line lists them.
- C01 (description names one of five results shared with #4856) — repaired: the description now reads "#4856 also states the results of §§9.7, 10.7, 11.10 and 11.11 in this README … the second to merge keeps the first's sections and drops its own".
- C02 (*Needs:* of §§9.7, 11.11 and Layer 10's Dependencies) — repaired: both lines end "EndoscopicTransferAndUnitaryTraceComparison §§10.26, 10.30"; Layer 10's Dependencies list §6.6.
- C03 (`ζ̃` undefined without similitude factor) — repaired: §11.10 defines the endoscopic data and "`ζ̃_{n₁,n₂,*}(Π₁ ⊗ Π₂)` is the normalized induction of `Π₁ · (ϖ ∘ det)^{ε(N−n₁)} ⊗ Π₂ · (ϖ ∘ det)^{ε(N−n₂)}`".
- C04 (wrong place in Shin's appendix) — repaired: "the Claim after (1.9) in the proof of [Shin-BCU] Theorem 1.1, p. 4, which takes the compact open subgroups sufficiently small".
- C05 (restated Tau Ceti theorems) — not repaired, untouched text: written again as C01.
- N01 (layer ids for single sections) — repaired: §11.9 says "replacement of §AG2.3.14" and "the weaker predicate of §AG2.7.5"; Scope says "the predicate of §AG2.7.9".
- N02 (extraction line numbers) — not repaired, untouched text: 48 lines; written again as N01.
- Question on "sufficiently small" in §11.10(c) — answered: (c) and §11.9 now say "sufficiently small compact open subgroups", and §11.9 descends to the level `K` by the Hochschild–Serre argument of §11.2(c).
- Question on the route of §11.10(b) — answered: "proved as §8.21 there is, by rerunning the Igusa geometry and the point count of Layers 7 and 8 there for this datum"; the *Needs:* line lists §§7.1–7.11, 8.1–8.21.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §10.7(a), archimedean place essential for `G_n` | cocentre `D_n = {(x, ν) : x·x^c = νⁿ}`; `n` even; `n` odd | `n` even: `D_n ≅ Res U(1) × 𝔾_m`, `H¹(ℚ, X^*) = H¹(F⁺, ℤ(η)) = ℤ/2`. `n` odd: `0 → ℤ → X^* → Ind ℤ(η) → 0`, so `H¹ ↪ ℤ/2`. Generator restricts to `(1,…,1)` at the real places | sound; "order at most 2" is exact; matches CL99 Lemme A.2.1 for `U(1)` |
| §10.7(a), condition at one place dropped | CL99 Théorème A.3.1 conditions (a), (b) | Source uses its condition only on the side of the unitary group (Corollaire A.2.4); README replaces it by `lcm_v d_v = n` of §10.1 | sound; source says the same of its condition |
| §10.7(b), `tr(Φ^j) = a(π_f)(dim r_μ)⁻¹ Σ λ^j` | `n = 1`; compact Shimura curve, `π_f` trivial; weight-two `π_∞` | `n = 1`: `d = 0`, one `λ`, `|λ| = 1`, trace `a·λ^j`. Curve, trivial: `ep(1) = 2`, `Λ = {p, 1}`, trace `p^j + 1 = H⁰ + H²`. Weight two: `ep = −2`, trace `−m(λ₁^j + λ₂^j) = −tr H¹` | sound as to dimensions and weights; the sign of `μ` is the question above |
| §10.7(c), one parity | derivation from (b) and purity; curve with trivial and weight-two `π_∞` | `(−1)^i[H^i[π_f]] = a·(dim r_μ)⁻¹[Λ_i]`; `H^i ≠ 0` forces `a ≠ 0` and sign `(−1)^i = sgn a`. Trivial: weights `{0, 2}`; weight two: `{1}`; their `π_p` differ | sound; agrees with CL99 Lemme A.5.1 (only `π_p ≅ π′_p` used) |
| §10.7(d), global Jacquet–Langlands | Bad08 Theorem 5.1(a) with its `n = 1`; `B` over CM `F` | Source: unique injective map, `|LJ|_v(π_v) = π′_v` on `V`, equal off `V`; standing assumption `V` has no infinite place. `F` totally imaginary: `B` splits at `∞` | sound; hypothesis "split at every archimedean place" present |
| §10.7, base change from (a)–(d) | coefficient of the character of `π`; `v ∈ T` | `Σ_ρ m(ρ) ep(ρ_∞) dim ρ_T^{K_T}`: all `ep` of one sign by (c) at `p` split completely, `ρ_p ≅ π_p` by injectivity at split `p`; nonzero. Claim at `v ∈ T` only where `B` splits and `v` splits in `𝒦` | sound; same shape as CL99 proof of A.5.2 |
| §10.7, `𝒢 ≅ Res_{𝒦/ℚ}𝔾_m × Res_{F/ℚ}B^×` | `F ⊗_ℚ 𝒦` | `F ⊗ 𝒦 = F × F`, `B ⊗ 𝒦 = B × B^op`, `{(g₁, g₂, ν) : g₁g₂^* = ν} ≅ B^× × 𝔾_m` | sound |
| §11.10, `ζ̃_{n₁,n₂,*}` | `n⃗ = (N)`; `(1, 1)`; CS17 proof of Corollary 5.5.5 | `(N)`: `ε(0) = 0`, identity. `(1,1)`: twists `ϖ^{ε(1)} = ϖ` on both blocks. CS17: `ϖ(N_{F/𝒦} ∘ det)^{ε(n−n_i)}` with similitude coordinate | sound; agrees with §11.11's `N = 2` case of the previous review |
| §11.9, descent from a smaller level | Hochschild–Serre for normal `K′ ⊂ K` | `E₂^{a,b} = H^a(K/K′, H^b(Sh_{K′})_𝔪) ⇒ H^{a+b}(Sh_K)_𝔪`: zero for `b < N−1` gives zero for `a+b < N−1`; above by duality | sound; §11.2(c) states this implication |
| Description, sentence on this folder | sections, suppliers, references at head | 5 sections added; (a)–(d) in §10.7; CL99, Kot92a, Bad08 in References; DeligneWeightsAndPurity and EtaleCohomologyFoundations new in the contracts; sentence on #4856 present | agrees with the head |

Statements the change does not touch stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.7 | EndoscopicTransferAndUnitaryTraceComparison §§10.26, 10.30 | yes | yes: the trace-defined Weil–Deligne parameter on segments; its identification with the classical correspondence | added to the line |
| §9.7 | AutomorphicGaloisRepresentationsPartII §§AG2.3.14, AG2.5.3 | yes | yes, as in the previous review | untouched |
| §10.4 | AutomorphicGaloisRepresentationsPartII §§AG2.3.1, AG2.5.3 | yes | yes, as in the previous review | route now points to §10.7(a)–(d) |
| §10.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.8, 6.9 | yes | yes: unramified identities; split-place transfer, injective | untouched |
| §10.7 | EndoscopicTransferAndUnitaryTraceComparison §§4.9, 6.6, 6.8, 6.9, 6.10, 6.18 | yes | yes: cyclic base-change fundamental lemma and transfer; `θ` of §6.6(d); split-place and inverse transfer; Euler–Poincaré and `θ`-Lefschetz functions for arbitrary signature; Kottwitz's stabilization with its central-character convention | |
| §10.7 | EndoscopicTransferAndUnitaryTraceComparison §§8.3, 8.10, 8.14 | yes | yes: Tate and Honda–Tate; `B`-linear isogeny classes; polarized realizations and `ker¹` fibres | used by (b) |
| §10.7 | AutomorphicSpectralTheory §6.17 | yes | yes: trace formula for compact quotients, discrete spectrum with finite multiplicities | its twisted form is derived in the route |
| §10.7 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes | yes: isobaric representations with equal unramified components almost everywhere are isomorphic | a discrete `Π⁰` is an isobaric sum of twists |
| §10.7 | DeligneWeightsAndPurity §7.15 | yes | yes: (ii), Frobenius eigenvalues on `H^i` of a proper smooth variety are Weil numbers of weight `i` | |
| §10.7 | EtaleCohomologyFoundations §§F.2.1, F.2.3 | yes | yes: proper base change; smooth morphisms are universally locally acyclic | |
| §10.7 | EtaleDualityAndPerverseSheaves §6.5 | yes | yes: the Fujiwara–Varshavsky trace formula, `U = X` being Deligne's conjecture | stated inside §6.5 «Contraction and Frobenius twisting» |
| §10.7 | AutomorphicGaloisRepresentationsPartII AG2.0, §AG2.3.1 | yes | yes, as in the previous review | untouched |
| §11.10 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.25, 7.1–7.11, 8.1–8.21, 13.1 | yes | yes: §§7.1–7.11 and 8.1–8.21 are the Igusa geometry and point count that (b) reruns; §§6.3, 6.25, 8.21 stated as extended, not as supplied | range endpoints and §8.21 opened |
| §11.10 | PELModuli §§M0.2, M0.6–M0.8, M4.8, M4.9; IgusaVarietiesAndTorsionConcentration §1.8 | yes | yes, as in the previous review | untouched |
| §11.11 | EndoscopicTransferAndUnitaryTraceComparison §§10.26, 10.30 | yes | yes, as for §9.7 | added to the line |
| §11.11 | AutomorphicGaloisRepresentationsPartII §§AG2.3.1, AG2.5.3 | yes | yes, as in the previous review | untouched |
| §11.9 | AutomorphicGaloisRepresentationsPartII §§AG2.3.14, AG2.7.5 | yes | yes: the discrete normalization; the weaker local predicate | layer ids replaced by sections |
| §11.9 | IgusaVarietiesAndTorsionConcentration §§1.3–1.8, 3.14, 3.17, 4.4, 4.5, 5.1, 5.5, 7.2 | yes | yes: Igusa varieties and their alternating cohomology; rank-one points; compact PEL fibres (type (A), hyperspecial, proper); compact perversity and minimal-stratum concentration; dual ideals with eigenvalues `q^{2n−1}α⁻¹`; splitting of decomposed generic lifts, `ℓ ≠ p`; the predicate «cohomologically generic» with `Σ⁺′`, `V`, `K` as (2) uses them | untouched line; the pull request's edits to that folder touch none of these sections |
| §11.9 | EndoscopicTransferAndUnitaryTraceComparison §13.1 | yes | yes: standard definite and one-place-indefinite hermitian spaces, signature and local conditions | untouched |
| §11.9 | PELModuli §§M0.2, M0.6–M0.8, M2.8, M4.8, M4.9 | yes | yes: type (A); PEL data and the similitude group; `M_H` smooth over `O_{F₀,(□)}` for good `□`, an algebraic space at neat level; the finite étale CM moduli and torus-invariant cohomology for the factor `T` | untouched |
| §11.9 | PerfectoidShimuraVarieties §§2.2, 3.5 | yes | yes: the perfectoid Hodge-type tower at small `K^p`; the adic Hodge–Tate period map, Hecke equivariant | untouched; `G̃` is of Hodge type |
| §11.9 | BunGAndNewtonStrata §§1.30, 1.32 | yes | yes: `B` and `J_b` of products and unramified restrictions of scalars; for `GL_n` minuscule only the ordinary class has quasi-split `J_b`, one noncentral embedding | untouched; the pull request's edits to that folder lie outside §§1.30, 1.32 |
| §11.9 | ArithmeticGaloisRepresentations §§1.8, 5.9 | yes | yes: Brauer–Nesbitt; Chebotarev density | untouched |

- Change read: all 15 hunks of the README since `70f8b4d` (58 lines); `Suggested.lean` unchanged; no heading removed or renamed, no layer added, removed or reordered. The folder is identical at the pull request's live head `0398181`.
- Source locators checked against the text: CL99 Corollaire A.1.2, Lemme A.2.1 (CL99 lines 184, 239–264), Théorème A.3.1 and proof, pp. 126–127 (lines 309–338), Théorème A.4.2, p. 128 (line 377), proof of Proposition A.4.3, pp. 129–130 (lines 389–429), Lemme A.5.1 (line 450), Théorème A.5.2 and proof, pp. 131–132 (lines 466–507); Bad08 §4, p. 23 (lines 1036–1045), Theorem 5.1(a), p. 27 (lines 1218–1221); CS17 proof of Corollary 5.5.5, pp. 745–746 (lines 3899–3949); Shin-BCU Claim after (1.9), p. 4 (lines 184–195). Of the seeded sample, §§9.7, 10.4, 11.9, 11.10 and 11.11 fall in the change and are covered here; the other targets are untouched.
- Library declarations opened at the pin: `NumberField.Chebotarev.infinite_frobeniusPrimeSet` (`TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean`).
- Cross-roadmap citations resolved: 23 rows above; every cited supplier is on `main`; EndoscopicTransferAndUnitaryTraceComparison, AutomorphicSpectralTheory, DeligneWeightsAndPurity, EtaleCohomologyFoundations and AutomorphicGaloisRepresentationsPartII are identical to `main` at this head, and the pull request's one-line change to EtaleDualityAndPerverseSheaves does not touch §6.5.
- Dependency check: `depcheck: 38 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head (one note on the bare `import Mathlib`, not a remark). Elaboration of `Suggested.lean`: two `sorry` warnings (lines 89, 104), nothing else; the file is unchanged, so its four signatures stand as compared before.
- Record: the head keeps the four layer ids and titles and every item of the README at the merge base; nothing outside `TauCetiRoadmap/` is changed by the pull request.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; nothing shared with a roadmap on `main`. §10.7(a)–(d) lie in the subjects of the last two and of AutomorphicSpectralTheory, and none states them: the supplier's division-algebra comparison is for the signature `(1, n−1)` datum only, and no roadmap on `main` has the global Jacquet–Langlands correspondence beyond rank two; owner: this roadmap. #4856 changes this README, conflicts with it, and adds §§9.7, 11.10, 11.11 with the same subjects: the second to merge renumbers or drops its additions and their citations, as the description now says. ReductiveGroups §3A.8 is added by this pull request and by #2450 and is not cited by this README. No open pull request drops an id this README cites.

Source independence: changed passages only; 6 passages compared with 4 sources (§10.7(a) with the proof of CL99 Théorème A.3.1; §10.7(c) with the proof of CL99 Proposition A.4.3; the base-change paragraph with the proof of CL99 Théorème A.5.2; §10.7(d) with Bad08 Theorem 5.1; the definition of `ζ̃` in §11.10 with the proof of CS17 Corollary 5.5.5; §11.10's association step with Shin-BCU's Claim), none shared: the README's arguments are for similitude groups, replace the source's local condition and add the Jacquet–Langlands and self-duality steps; largest share of locators CS17; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §§11.9–11.11 are Proposition D.1.3 of Liu–Tian–Xiao–Zhang–Zhu 2022, used for Rankin–Selberg motives. Rests on the README's references and on CS17 and LTXZZ as read.

## Not verifiable

- [Kot92a] Theorem 1, cited for §10.7(b): behind a paywall and recorded as cited by locator only; (b) was checked for dimensions and weights on three instances and against its use in CL99, not against Kottwitz's text.
- Labesse's results 3.1.7, 4.3.3 and 4.3.4, on which CL99's proofs rest, and Morel's Lemma 8.4.1(i): not opened.
- `LocallySymmetric.FrankeInput` (contract for AutomorphicSpectralTheory, untouched): a name of another roadmap's hypothesis, not a library declaration; not pursued.

## Source issues

- **Gap** in CS17 at §5.6, p. 749: the source says stable base change for the division-algebra unitary group is established in Shin's appendix; it should cite a result covering division algebras, since that appendix treats hermitian forms on `F`-spaces; affects the proof.
- **Misprint** in LTXZZ at the proof of Proposition D.1.3, p. 367: the source says the association claim is in the proof of Proposition 1.4 of Shin's appendix; it should be the Claim in the proof of Theorem 1.1 there; affects nothing.
- **Gap** in LTXZZ at the proof of Proposition D.1.3, p. 367: the source says the characteristic function of some open compact subgroup at the bad primes has associated functions; it should say why no smallness is needed, or require it as Shin's Claim does; affects the proof.

## For the human reviewers

- none

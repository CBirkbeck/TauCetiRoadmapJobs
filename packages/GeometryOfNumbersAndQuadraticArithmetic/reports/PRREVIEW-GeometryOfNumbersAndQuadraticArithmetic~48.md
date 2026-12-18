# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #7217 at e13ed23)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 112 changed lines since `f50dae0`. Checked were the new compact-return paragraph of 4.2, the restated targets 4.2.4–4.2.6 with their Lean forms, every supplier citation the change adds, the new locators into Shah's thesis and Morris's lectures, and the description. Changes are needed: Ratner's orbit-closure and equidistribution theorems are narrowed to lattices with compact return, which no roadmap now supplies for every lattice (R01); `of_surjective` carries a hypothesis that its use in `of_commensurable` violates (R02); and the new property-D step uses a pointwise ergodic theorem for infinite invariant measures of flows that neither the pinned libraries nor any supplier provide (R03). There are four small corrections (one in untouched text) and two format notes, and one fact about R01 is set out for the human reviewers.

## R01 (P2) — Ratner's orbit-closure and equidistribution theorems (4.2.4, 4.2.6) are narrowed to lattices with compact return, below what their source proves, and no roadmap now plans compact return for every lattice

After this change the roadmap no longer plans Ratner's theorems for every lattice, although the cited source (Morris2015v6, Theorem 20.1.3) states them for every lattice. Take the Hecke triangle group of signature (2,5,∞) in `PSL₂(ℝ)`. It is a non-uniform lattice and it is not arithmetic (only q = 3, 4, 6 give arithmetic Hecke groups). Its semisimple quotient `PSL₂(ℝ)` is simple, so it is not "of cocompact-arithmetic type", and no target supplies `HasUnipotentCompactReturn` for it. The overview is affected too: line 5 still says the roadmap proves "Ratner's orbit-closure theorem for unipotent flows on the quotient of a connected linear semisimple real Lie group by a lattice".

The general case is a known theorem whose inputs can be named. Shah1994, proof of Theorem 1.14 (printed p.10), reduces it in three steps:
- to the semisimple quotient;
- to irreducible lattices;
- by Margulis's arithmeticity theorem in real rank at least two, to the arithmetic case and to real rank one, which uses the Garland–Raghunathan cusp structure (Shah1994, Proposition 1.21, p.15).

The new scope paragraph (line 3014) places compact return for every lattice outside this roadmap. LatticesInLieGroups, which this pull request adds, lists "superrigidity and arithmeticity" and "the structure of cusps in real rank one" as not part of it. So the general theorem is bypassed, not supplied. The project's rule forbids that, however much more work the general statement costs.

The smallest change keeps `HasUnipotentCompactReturn`, its API and `generalUnipotentNoEscape` as intermediate results and restores 4.2.4 and 4.2.6 for every lattice. It then adds a target "every lattice in a connected Lie group has compact return", proved along Shah's reduction through LatticesInLieGroups §§4.3 and 5.4. Its two missing inputs become sections, either in LatticesInLieGroups or here:
- arithmeticity of irreducible lattices in semisimple groups of real rank at least two without compact factors;
- compact return in real rank one from the Garland–Raghunathan cusp structure. BallQuotientsAndComplexHyperbolicLattices §6.1 states that structure only for `PU(n,1)`.

If the narrowed form is kept instead, line 5 must say "by a lattice with compact return of unipotent trajectories, for instance a uniform or an arithmetic lattice".

## R02 (P2) — `HasUnipotentCompactReturn.of_surjective` requires φ(Γ₁)=Γ₂, which fails for the identity map that `of_commensurable` applies it to

As written, `of_commensurable` (line 1267) is unsupported. To pass from compact return for Γ∩Γ′ to compact return for Γ′, it applies `of_surjective` (line 1266) to the identity of G, with Γ₁ = Γ∩Γ′ and Γ₂ = Γ′. The bullet requires φ(Γ₁)=Γ₂, that is Γ∩Γ′ = Γ′, which holds only when Γ′ ⊆ Γ. Take Γ′ = SL₂(ℤ) and Γ = Γ₀(2). Deducing compact return for SL₂(ℤ) from Γ₀(2) needs φ(Γ₀(2)) = SL₂(ℤ), but Γ₀(2) has index 3 in SL₂(ℤ).

The proof of `of_surjective` uses only that φ̄ is defined, proper and surjective. Replace "φ(Γ₁)=Γ₂" by "φ(Γ₁)⊆Γ₂" in that bullet. Surjectivity of φ̄ follows from surjectivity of φ.

## R03 (P2) — The new one-parameter step of `unipotentPropertyD` relies on a pointwise ergodic theorem for infinite invariant measures of real flows, and nothing supplies it

As written, the route has an input that no target, supplier section or pinned declaration provides. The added sentence (line 1299) bounds the measure of the saturation of C by "compact return and the pointwise ergodic theorem". Here σ is only locally finite, so it may be infinite, and the time is continuous. The pinned libraries do not cover that case:
- Tau Ceti's `TauCeti/Probability/Ergodic/PointwiseErgodic.lean` treats one measure-preserving map of a finite measure space.
- Mathlib's `Mathlib/Dynamics/BirkhoffSum/Maximal.lean` is discrete-time.
- ClassicalErgodicTheory cannot supply it, because it consumes this section.

No ergodic theorem is needed. Let `A_T = {u_t c : |t| ≤ T, c ∈ C}`, a compact set. Compact return on [−T,T] with ε = 1/2 puts every x ∈ A_T in K for time at least T. Tonelli and invariance then give `T·σ(A_T) ≤ ∫_{−T}^{T} σ(u_{−t}K) dt = 2T·σ(K)`, so σ(u·C) = sup_T σ(A_T) ≤ 2σ(K). Replace the ergodic-theorem clause by this argument, or cite a provider.

## C01 — The Lean predicate takes unipotence through ρ and the README through Ad, so they agree only under the Ratner section's hypotheses

The fourth Check of the compact-return paragraph distinguishes the two predicates. Take A the positive diagonal subgroup, Γ trivial and ρ the inclusion. The README says (A,1) has no compact return. In `Suggested.lean` (line 204) the only one-parameter subgroup u of A with `ρ(u t) − 1` nilpotent is the trivial one, so K = C serves and `HasUnipotentCompactReturn ρ ⊥` holds.

Every theorem that uses the predicate also assumes a semisimple Lie algebra and a closed embedding ρ. Under those hypotheses `ad X` is nilpotent exactly when `dρ(X)` is: one direction is Jacobson–Morozov, the other is restriction of `ad` on `gl_d`. So no stated result changes. One sentence in the docstring and in the README definition, saying that the Lean form measures unipotence through a faithful representation and agrees with Ad-unipotence for semisimple 𝔤, would remove the mismatch.

## C02 — Oppenheim (4.3.1) now needs compact return for SL₃(ℤ), and its *Needs* line does not name the target that provides it

The route of `indefinite_quadratic_surjective` (line 1543) applies 4.2.4 to the orbit of the standard lattice in `SL₃(ℝ)/SL₃(ℤ)`, and 4.3.1's *Needs* (line 1549) lists 4.2.4. Since 4.2.4 now carries `HasUnipotentCompactReturn` as a hypothesis, both places would name `hasUnipotentCompactReturn_specialLinear_int`, which discharges it.

## C03 — Three phrases of the description do not match the head

- "cite `LatticesInLieGroups` for the closed-orbit theorem and the compactness criterion": the head cites §§1.1, 1.2, 5.1 and 5.4, that is closed orbits, the smallest closed-orbit subgroup and the semisimple quotient. It does not cite the compactness criterion.
- "proves it for arithmetic lattices from the reduction theory of `AdelicAlgebraicGroups` §3.4": the head embeds the lattice in `SL_d(ℤ)` and uses quantitative nondivergence with Mahler's criterion. It uses §3.4 only for arithmetic lattices and their lattice property.
- "surjections with compact kernel": `of_surjective` asks for a proper induced map and for Ad-unipotent subgroups to lift, not for a compact kernel.

## C04 — Untouched text: README lines 64, 2641, 3170 and 3205 still consume the `𝔽₂` Arf algebra under `gap:finite-quadratic-arf`

This supplier gap is inherited from `main`. GeometricTopology §4.3.1 exists on `main` (*Quadratic refinements and proper links*). Citing that section and dropping the gap token and the contract wording would close the gap, in a separate pull request.

## N01 — Seven backticked names in the new paragraph are declared nowhere

These are the permanence statements (`hasUnipotentCompactReturn_of_compactSpace`, the four `HasUnipotentCompactReturn.of_*`/`.prod` names, `hasUnipotentCompactReturn_specialLinear_int`), `hasUnipotentCompactReturn_of_isArithmeticLattice` and `IsCocompactArithmeticType`. Prose names, or declarations in `Suggested.lean`, would let a reader tell proposals from declarations.

## N02 — The two new reference entries break the list's form

They read `**Kleinbock–Shah–Starkov**:` and `**Morris2005**:` (lines 3268–3269); the rest of the list writes `**Name Year** — `.

## Questions for the author

- Does property D for the multi-parameter unipotent group WN, which the route of `finiteVolumeOrbitEnvelope` needs, follow from compact return for one-parameter subgroups alone? Shah1994, Proposition 2.6 (p.18), quotes Dani 1984, Theorem 4.3, for every unipotent subgroup. Shah's own multi-parameter estimate (proof of Theorem 1.12, p.9) needs the bound for polynomial curves, not only one-parameter subgroups. Dani 1984 (Ergodic Theory Dynam. Systems 4) and Kleinbock–Shah–Starkov, Corollary 3.1.4, could not be read, so the clause "which rests on compact return" (line 1299) is unchecked.

## Verified sound

| statement | instances tried | README value | computed value | result | change |
|---|---|---|---|---|---|
| `HasUnipotentCompactReturn` (README, Lean line 204) | SL₂(ℤ); Γ trivial in SL₂(ℝ); C={x}, a=0 | interval alternative; all-T bound for C={x} | Γ=1: unipotent orbits leave every compact, proportion→0, so it discriminates; forward plus backward from t₀ gives the interval form from Shah 1.12 | holds | none |
| `of_compactSpace` | compact G/Γ, K=G/Γ | proportion ≥1−ε | measure of [a,b] is b−a ≥ (1−ε)(b−a) | holds | none |
| `of_isProperMap` and its Check on A | A ⊂ SL₂(ℝ), Γ₁=1, Γ₂=SL₂(ℤ) | hypothesis on φ∘u needed | (A,1), C={1}, u_t=diag(eᵗ,e⁻ᵗ): time in K bounded, proportion→0; φ∘u not unipotent; LILG §1.2 Check: A-orbit proper | holds | none |
| `of_surjective` | id: (SL₂(ℝ),Γ₀(2))→(SL₂(ℝ),SL₂(ℤ)) | applies to the identity | φ(Γ₁)=Γ₀(2), index 3 in Γ₂; proof uses only ⊆ | hypothesis too strong | R02 |
| `of_commensurable` | Γ=Γ₀(2), Γ′=SL₂(ℤ) | equivalence via id | direction Γ∩Γ′ ⇒ Γ′ needs φ(Γ₁)=Γ₂, fails | route invalid as written | R02 |
| `prod` | C ⊆ C₁×C₂, ε/2 each | K₁×K₂ serves ε | lost time ≤ 2·(ε/2)(b−a); Ad on 𝔤₁⊕𝔤₂ block diagonal | holds | none |
| `specialLinear_int` | d=1; d=2; ρ≤1/d | KM bound dC_d(3N₁)^d(ε′/ρ)^{1/d²} ≤ ε | d=1: quotient a point; minors of exp(tN) degree ≤ k(d−1) ≤ d²; sup over B ≥ value at t₀ ≥ ρ | holds | none |
| `of_isArithmeticLattice` | 𝐇=SL₂, p: SL₂(ℝ)→PSL₂(ℝ); X=0 | lifts, proper maps | Tau Ceti `exists_isSl2Triple_of_isNilpotent_ad` needs `IsKilling`, e≠0; 𝔥=ker dp⊕𝔥′, ad X̃ = 0⊕ad X | holds | none |
| cocompact-arithmetic type, four properties | SL₂(ℤ)×Δ; SL₂(ℝ)⋉ℝ²; arithmetic G | closed under commensurability, products | Aut(𝔰⊕𝔰′)⁰ = product; arithmetic G has finite centre so ker q is compact; fibres ℝ²/gℤ² | holds | none |
| `generalUnipotentNoEscape` | Hecke (2,5,∞) in PSL₂(ℝ) | lattices of cocompact-arithmetic type | q surjective ⇒ q∘u Ad-unipotent; Hecke lattice non-uniform, non-arithmetic, Ḡ simple: not covered | holds, narrowed | R01 |
| `unipotentPropertyD`, one-parameter step | σ infinite locally finite; ε=1/2 | σ(u·C) ≤ 2σ(K) | Tonelli on A_T: T·σ(A_T) ≤ 2Tσ(K); pinned ergodic theorems are finite-measure, discrete-time | true; input unowned | R03 |
| 4.2.4 `ratner_orbit_closure` | Hecke (2,5,∞); SL₂(ℤ) | needs hret | SL₂(ℤ): hret from `specialLinear_int`; Hecke: no provider, while Morris 20.1.3 covers it | narrowed | R01 |
| 4.2.5 `ratner_measure_classification` (discrete Γ) | Γ=1, U unipotent; SL₂(ℤ)×1 in SL₂(ℝ)² | homogeneous, support Lx | Γ=1: Γ a lattice in L forces L compact, so U is trivial: vacuous; second: δ_h×Haar or horocycle circles; Λ⁰-orbits open, countably many | holds | none |
| 4.2.6 `ratner_equidistribution` | periodic horocycle, SL₂(ℤ) | averages → orbit measure | hret available for SL₂(ℤ); same narrowing as 4.2.4 | narrowed | R01 |
| Lean ρ-predicate against README Ad-predicate | (A,1,inclusion) | README: no compact return | Lean: only trivial u is ρ-unipotent, K=C serves, predicate true | differ off the section's hypotheses | C01 |
| 4.3.1 `oppenheim_values` (affected) | SL₃(ℝ)/SL₃(ℤ), H=SO(q)⁰ | *Needs* 4.2.4 | 4.2.4 now needs hret for SL₃(ℤ), provider not listed | dependency missing | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 (compact-return paragraph) | LatticesInLieGroups §1.1 | yes, this pull request | yes | compact kernels: lattice image, proper quotient map |
| 4.2 (compact-return paragraph) | LatticesInLieGroups §1.2 | yes | yes | closed-orbit theorem with proper injective H/(H⊓Γ)→G/Γ, Γ only discrete |
| 4.2 (compact-return paragraph) | LatticesInLieGroups §5.1 | yes | yes | Ḡ connected semisimple, centre-free, no compact factors |
| 4.2 (compact-return paragraph) | LatticesInLieGroups §5.4 | yes | yes | q(Γ) lattice; G/Γ→Ḡ/q(Γ) proper, compact fibres; uniform iff |
| 4.2 (compact-return paragraph) | AdelicAlgebraicGroups §3.4 | yes, main | yes | §3.4 bullet *Arithmetic lattices in a real Lie group*: model independence, arithmetic lattices |
| 4.2 (compact-return paragraph) | ProbabilisticAndMetricNumberTheory §4.9b | yes, main | yes | `mahler_relativelyCompact_iff`, max norm, every n |
| 4.2 (compact-return paragraph) | LieGroups Layer 9 (RepresentationTheory/LieGroups) | yes, main | yes | Cartan, Iwasawa, KAK carriers (§§9.1–9.5), as before the change |
| 4.2 (`finiteVolumeOrbitEnvelope`) | LatticesInLieGroups §1.2 | yes | yes | `exists_smallest_closed_orbit_subgroup`, `isClosed_orbit_inf` (Shah Lemma 2.2) |
| 4.2 (`unipotentPropertyD`) | ProbabilisticAndMetricNumberTheory §4.9a | yes, main | partly | Howe–Moore and Mautner yes; no pointwise ergodic theorem (R03) |
| supplier contracts | LatticesInLieGroups §§1.1, 1.2, 5.1, 5.4; AdelicAlgebraicGroups §3.4 | yes | yes | descriptions match the sections |

- Source locators checked against the text: 6. Shah1994: Theorem 1.12 (statement p.9), proof of Theorem 1.14 (p.10), Proposition 1.21 (p.15), Lemmas 2.1–2.2 (p.17), Definition 2.5 and Proposition 2.6 (p.18). Morris2005: Remark 1.3.10(1) (p.22). Margulis–Tomanov venue checked against Crossref: Invent. Math. 116, 347–392.
- Library declarations opened at the pins: Tau Ceti `TauCeti.exists_isSl2Triple_of_isNilpotent_ad` (`TauCeti/Algebra/Lie/Sl2/JacobsonMorozov.lean`); Tau Ceti `ae_tendsto_birkhoffAverage_condExp` (`TauCeti/Probability/Ergodic/PointwiseErgodic.lean`, finite measure); Mathlib `Mathlib/Dynamics/BirkhoffSum/Maximal.lean`; Mathlib `MeasureTheory.Measure.support` (`Mathlib/MeasureTheory/Measure/Support.lean`, topological support).
- Cross-roadmap citations resolved: 10 (table above). Consumers of 4.2.5 (HomogeneousDynamicsOnHyperbolicManifolds, QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups) use it for lattices, which the discrete-Γ form covers. No other roadmap cites 4.2.4, 4.2.6 or `generalUnipotentNoEscape`.
- Record kept: no heading or layer removed or retitled against `f50dae0`; no Lean declaration removed. 4.2.4–4.2.6 keep their ids and subjects.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and no error. In the elaborated types, `hρ`, `hμ` and `hU` appear as unnamed hypotheses of the three Ratner theorems. μ and `hμ` are omitted only from measure classification, as the README intends; the definition needs only the topology and group structure.
- Automatic checks: only notes about form. The six undeclared names are N01; the bare `import Mathlib` is not raised. The inherited gap is C04. Dependency check: `depcheck: 45 roadmaps, 162 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Seeded sample (1.2, 2.4, 2.10, 3.1, 4.1, 4.4, 4.5, 5.1, 6.1, 6.1b, 6.2, 6.4, 6.6, 6.8, 6.8a): none falls in the changed or affected text. The README flags no locator as unverified.
- Previous report (of another pull request's head) had no finding. Its format note on lines 344 and 354 (`2.2 IntegralQuadraticLattice.localize`) concerns untouched text and is unchanged here.

Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory and HermitianFormsAndLattices (the three closest lists); none touches 4.2. LatticesInLieGroups (this pull request) owns closed orbits and the semisimple quotient, and this roadmap cites them. Its §4.1 states Borel density for closed subgroups of finite covolume and leaves the algebraic unipotent-generated form to this roadmap's 4.2 (untouched), a stated split. Open pull requests #3027, #4629 and #5417 leave 4.2 as on `main`; #2772 rewords the old *Needs* line of `generalUnipotentNoEscape` that this change replaces, and the description's merge-order paragraph states how such pull requests are rebased.

Source independence: changed passages only. 7 passages compared with 2 sources (Shah1994: Theorem 1.12, proof of Theorem 1.14, Lemma 2.2, Definition 2.5; Morris2005: Remark 1.3.10). An 8-word overlap scan of the 81 added lines against both texts matched only reference titles. Largest share among the change's new locators: Shah1994, 3 of 9 (Kleinbock–Shah–Starkov 3, unreadable). No layer added, removed or reordered, so the arrangement was not compared.

Research link: 4.2 builds Ratner's measure-classification, orbit-closure and equidistribution theorems (Ratner 1991; Margulis–Tomanov 1994; Morris 2005), with Dani–Margulis and Shah's compact return and linearization (1993–94); 4.3.1 uses them for Margulis's Oppenheim theorem. This rests on the README's 4.2–4.3 and on Shah1994, Chapters 1–2.

Scope: mainstream mathematics — the change corrects existing 4.2 targets and adds compact return. Sources: Dani–Margulis, Adv. Soviet Math. 16 (1993); Shah's TIFR thesis (1994); Ratner's theorems as in Morris, University of Chicago Press 2005 (arXiv title page read) and Margulis–Tomanov, Invent. Math. 116 (1994, checked against Crossref).

## Not verifiable

- Kleinbock–Shah–Starkov, Theorem 3.1.2, the paragraph after it, and Corollary 3.1.4: the sources service refused the Brandeis URL (it could not match the author's name in the URL) and found no other legal copy.
- Dani 1984, Theorem 4.3 (Ergodic Theory Dynam. Systems 4), for the clause "which rests on compact return": publisher's site only, not fetched.
- Margulis–Tomanov, Theorem 1, for discrete Γ: Springer paywall; venue checked only.

## Source issues

- none

## For the human reviewers

- R01 asks for compact return for every lattice. Its key input, Margulis's arithmeticity theorem, is planned by no roadmap on `main` or open: LatticesInLieGroups and LocalRigidityOfRepresentations both list it as outside their scope.

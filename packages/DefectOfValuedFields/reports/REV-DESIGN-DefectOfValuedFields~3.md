<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26562#issuecomment-7479012713 -->
Review (claude) of adebe7c

Verdict: needs_changes

**Source independence:** 22 passages compared with 11 sources, none shared beyond what the mathematics forces; largest share K10a, 76 of about 270 locators; contents compared with K10a: independent.

**Research link:** Layers 8–9 are the stability theorem and henselian rationality that Knaf–Kuhlmann (2005, 2009) use for local uniformization; Layers 5–7 the defect classification of Kuhlmann (2010) and Kuhlmann–Rzepka (2023); Layer 10 is Cutkosky–Novacoski (2021) and Datta (2023). Rests on the README's consumers and on K10b §1, K19 §1, CKR §1.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In §6.3 "`K` is a separably tame field exactly when `Kᵗ = Kˢ`" needs `K` henselian, and is false without it

   The sentence of §6.3 that begins "For nontrivially valued `K` of characteristic `p`" (`packages/DefectOfValuedFields/design/README.md`, lines 1030–1035) lists four conditions as each equivalent to "`K` is a separably tame field". The paragraph's earlier hypothesis "For henselian `K`" belongs to the list of K16 Theorem 3.2 and is replaced here by a new one, and the sentence closes with "the last equivalence holds for every nontrivially valued `K`", so a reader takes the four equivalences for all nontrivially valued fields of characteristic `p`. The first of them is then false, and it contradicts §6.1, where "`Kˢ = Kᵗ`" is `IsSeparablyTameField V` (LocalFieldsRamificationPartII §2.7, no henselian hypothesis) and is equivalent to "`Kʰ` is a separably tame field", not to "`K` is one". An implementer who states the first equivalence as written states a false theorem; the second and third conditions also speak of purely wild extensions, which §6.1 defines over a henselian field only.

   An instance. Let `M = 𝔽_p(t)ˢ`, let `w` be a prolongation to `M` of the `(t − 1)`-adic valuation and `v` a prolongation of the `t`-adic valuation, and let `K` be the decomposition field of `w` in `M`, that is `𝔽_p(t)ʰ` for `w`, with the valuation `v|_K`. The fixed field of `D_v ∩ D_w` is henselian for the restrictions of both `v` and `w`, which are independent (height one, different on `𝔽_p(t)`), so by F. K. Schmidt's theorem it is separably closed and `D_v ∩ D_w = 1`. Hence the decomposition group of `v` in `Gal(M/K) = D_w` is trivial: `Kʰ = M = Kˢ` for `v`, so `Kᵗ = Kˢ`. But `(K, v|_K)` is not henselian (otherwise `K`, henselian for two independent valuations, would be separably closed, and it has residue field `𝔽_p` for `w`), so it is not a separably tame field. It is nontrivially valued of characteristic `p`. On this instance the conditions come out as: separably tame, no; `Kᵗ = Kˢ`, yes; separable-algebraically maximal with `p`-divisible value group and perfect residue field, no (`M/K` is immediate). So only the first equivalence breaks; the last one (KK09 Proposition 2.14) is correct as stated, because a separable-algebraically maximal field is henselian (§2.4).

   The source has the same slip: K16 Theorem 3.10 is stated for a nontrivially valued field of characteristic `p`, and its proof takes the equivalence of 1) and 2) from K16 Lemma 2.17(a), which assumes a henselian field (K16 lines 444–445, 722–730).

   Smallest change: begin the sentence "For nontrivially valued henselian `K` of characteristic `p`", and keep the closing clause for the last characterization, which needs neither the henselian hypothesis nor characteristic `p`. In the plan's target 6.3 the statement already lists only that last characterization; its hypothesis line "`K` henselian (resp. nontrivially valued)" is then right once the README says the same. On the instance the hypothesis fails, as it should; for the separably closed `M` itself (henselian) all five conditions hold.

**Summary.** The finding of the second round and its four small corrections and two format notes are all repaired, and the repaired passages hold on every instance I tried. One statement still lacks a hypothesis: in §6.3 the characterization of separably tame fields of characteristic `p` by `Kᵗ = Kˢ` is stated for every nontrivially valued field, and it fails for a non-henselian field whose henselization is separably closed. Apart from that the design is sound on the fifteen sampled targets, which I checked against eleven source texts; there is one small correction and one format note, neither blocking.

## C01 — The locator "KN Lemma 2.7, (20), (21) for the general case" in §1.2 points at equations about the completion defect

§1.2 (line 258) cites, for multiplicativity of the defect when the prolongation is not unique, KN Lemma 2.7 and equations (20), (21). KN Lemma 2.7 assumes a unique prolongation (KN line 263); (20) is `d = d_c·d_q` and (21) is the tower law for `d_c` and `d_q` (KN lines 630–638). Multiplying them does give the tower law for `d` of h-finite extensions, so the statement is supported, but a reader who opens (20) finds another formula. The direct support is the definition of the defect of an h-finite extension in KN §2.3 (`d(L|K) = d(Lʰ|Kʰ)`, KN lines 361–372) with Lemma 2.7 applied to `Mʰ/Lʰ/Kʰ`, which is also the route the README gives. Citing "KN §2.3 with Lemma 2.7" would say that.

## N01 — The heading of §2.6 ("Comparisons with defectless hypotheses on main") and the last bullet of "Downstream consumers" ("Roadmaps on main that use …") describe the state of the project at one date; "in other roadmaps" says the same without it.

## Questions for the author

- none

## Verified sound

**Repairs of the second round, finding by finding.**

- F01 (§3.3, prime degree), repaired. The second bullet now reads "Let `K(z)/K` be unibranched of prime degree. If `v(z − K)` has no largest element, then `K(z)/K` is immediate, hence a defect extension; and if `K(y)/K` is immediate and `y ∼_K z` …, then `K(z)/K` is immediate", with the route for the second assertion and the instance `z = ϑ + t^{1/ℓ}` as a negative-control Check. I recomputed the Check: the `pℓ` elements `ϑ + i + ζʲt^{1/ℓ}` are distinct (equality would put `t^{1/ℓ}` in `k`), so `[K(z) : K] = pℓ` and `1/ℓ ∈ Γ_{K(z)} ∖ ℤ[1/p]`. The plan's target 3.3 carries the hypothesis for both clauses.
- C01 (§9.3 route), repaired: "pass to `Kᵃ`, a tame field over which `F·Kᵃ` is an immediate function field … some finite `L` has `x ∈ F·L` and the finitely many generators of `F` in `L(x)ʰ`" (K19 §6 and Proposition 5.8, K19 lines 917, 1012–1014).
- C02 (§5.4 Check), repaired: the Check now uses the perfect hull of `k(t)ʰ` for the third bullet and K10a Example 4.20 for the fourth, and says that Example 4.17 itself addresses Lemma 4.15.
- C03 (§6.1), repaired differently and correctly: K10a §2.1 does define purely wild by the value group and residue field (K10a lines 395–397), and the sentence now attributes each definition to its source and cites K16 Lemma 2.19 for their agreement.
- C04 (separable, regular), repaired: the Conventions bullet agrees with Mathlib at the pin (`Algebra.IsSeparablyGenerated`, `Algebra.IsTranscendentalSeparable`, `Algebra.isSeparable_iff_isTranscendentalSeparable_and_isAlgebraic` in `Mathlib/FieldTheory/TranscendentalSeparable.lean`; the second is "every finitely generated subextension is separably generated", as the bullet says).
- N01, repaired ("No other roadmap defines …"). N02, repaired: the route of §5.7 defines `U` and `D`; for an Artin–Schreier generator `b_γ = a_γ(ϑ − c_γ)` the minimal polynomial has derivative `−a_γ^{p−1}`, so `D = U^{p−1}`, as stated.

The repaired pattern (a statement taken from a source lemma whose standing hypothesis was dropped) is what R01 is: I looked for it in every statement of Layers 5 and 6 that cites a result stated "for henselian `K`" in its source, and §6.3 is the only place where the hypothesis is lost.

**Dependency check.** Output for the design README:

    candidate: DefectOfValuedFields is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 253 edges, 0 problem(s)

No UPWARD or CYCLE line. The plan declares no supplier gap, and I found no dependency that should have been one. Every `*Needs:*` line names roadmaps on main, Mathlib or Tau Ceti only.

**Library declarations opened at the pins.** Mathlib: `Ideal.ramificationIdx` (`Mathlib/RingTheory/RamificationInertia/Ramification.lean`; defined as the length of `S_q/pS_q` with junk value `0` for a non-prime `q`, which is what §0.2 and the supplier contract say, and what makes `ε`, not `e`, the right comparison: for `Γ_K = ℤ[1/2]` the length is `1 = ε`); `Ideal.sum_ramification_inertia_eq_finrank` (`Mathlib/RingTheory/RamificationInertia/Basic.lean`; hypotheses `IsDomain`, `Module.Finite`, `Module.Flat`, as §§2.3 and 10.1 use it); `Valuation.HasExtension`, `Valuation.HasExtension.mapValueGroup₀` (`Mathlib/RingTheory/Valuation/Extension.lean`); `ValuationSubring.ValueGroup`; `IsIntegralClosure.finite`, `IsIntegralClosure.isDedekindDomain` (`Mathlib/RingTheory/DedekindDomain/IntegralClosure.lean`); `Algebra.IsIntegral.finite`; `Module.Flat.flat_iff_torsion_eq_bot_of_isBezout`; `Module.free_of_flat_of_isLocalRing`; `Algebra.H1Cotangent.exact_δ_mapBaseChange`; `Valued.extensionValuation`, `Valued.completable`; `isCyclic_tfae`; `Algebra.EssFiniteType`; `Algebra.trdeg`; `IsIntegrallyClosedIn`; the three separability declarations above. Tau Ceti: `TauCeti.ramificationIndex`, `TauCeti.Place.ramificationIdx`, `TauCeti.ArtinSchreier.isGalois`, `.finrank_eq`, `.aut_apply_eq_add_translationHom`, `TauCeti.Henselization.directLimitEquiv`, `TauCeti.Henselization.algebra`, `TauCeti.Ring.IsJapanese` (finite integral closure in every finite extension of the fraction field, inseparable ones included, as §10.3 needs), `TauCeti.ConvexSubgroup`, and the two declarations of `TauCeti/FieldTheory/Minpoly/IsIntegrallyClosedIn.lean`. All exist under the names cited.

**Suppliers resolved on main.** LocalFieldsRamificationPartII §2.7 (`IsSeparablyTameField V` exactly when `Kˢ = Kᵗ`, "No henselian hypothesis is part of either definition": the witness of R01) and its declarations `IsTameField`, `IsSeparablyTameField`, `isKrasner_of_henselianLocalRing`, `algebraicIndependent_of_valuation_independent`; the other citations were resolved in the second round and no cited id is dropped or defined only by an open revision.

**Sample verified against the texts (15 targets, 11 sources).** §0.1: K10a (1.2) (line 63), CN §1 (line 113). §1.2: K10a (2.1), Lemmas 2.1, 2.3 (lines 293–316), KN Lemma 2.7, Example 2.14 (lines 263, 355), K11 Example 3.4 (line 357); C01. §1.3: K10a (2.2), Lemma 2.7, Proposition 2.8 (lines 408–436), K11 Lemma 4.17 (line 965), KR23 Proposition 2.6, Lemma 2.14, Corollary 2.15 (lines 531, 626, 634). §1.6: KN Lemma 2.11 (line 316), KR23 Lemma 2.4 (line 518). §3.1: K10a Lemmas 2.13, 2.14, Example 2.15 (lines 615–690). §3.3: K10a Theorem 2.19, Corollary 2.20, Lemmas 2.21–2.24 (lines 747–860), KR23 Theorem 2.7, Lemmas 2.8, 2.9 (lines 536–549), K11b Theorem 1.2 (line 60). §4.1: KN Lemmas 2.3, 2.4 (lines 230, 241). §5.1: K10a Lemmas 2.26–2.28, Corollary 2.30, Lemma 2.31, Lemma 4.1 (lines 873–962, 1141), KR23 Corollary 3.6 (line 997). §5.3: K10a Propositions 4.4, 4.5, Theorem 4.6, Corollary 4.7 and the opening of §4.3 (lines 1189–1398), KR23 Proposition 1.14 (line 399). §5.6: KR23 Theorems 3.4, 3.5, Propositions 3.7, 3.8 (lines 914–1059). §5.7: CKR Theorems 1.1–1.4 (lines 59–184). §6.3: K16 Lemma 3.1, Theorem 3.2, Corollary 3.4, Theorem 3.10 (lines 559–740), RS Proposition 2.5 (line 201), KK09 Proposition 2.14 (line 412); R01. §6.6: KK09 definition and existence of hulls, Lemma 2.8, Corollary 2.15 (lines 106–112, 389, 431, 472–485). §8.1: K10b Lemma 2.5, Corollary 2.6, Lemma 2.8 (lines 221–280). §9.3: K19 Theorems 1.2, 1.3, 1.6, Proposition 1.5, §5.6 (lines 94–146, 963), KK09 Theorem 3.8 (line 742). Outside the sample: K10b Theorems 1.1, 1.3, Corollaries 1.2, 1.4 and RS Theorems 1.1, 1.2, 4.14 support §§8.2, 8.4 and 6.5 as written. The author flagged no locator as unverified.

**Adversarial table.**

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §6.3, separably tame ⇔ `Kᵗ = Kˢ` | `K = 𝔽_p(t)ʰ` for `w`, valued by `v`; `M = 𝔽_p(t)ˢ` | `D_v ∩ D_w = 1`, `Kʰ = Kᵗ = Kˢ = M`; `K` not henselian; for `M` all conditions hold | **fails without henselian: R01** |
| §6.3, last equivalence | same `K`; trivially valued `𝔽_p(t)` | `M/K` immediate, so not separable-algebraically maximal: both sides false; separably tame with imperfect residue field | holds; nontriviality needed |
| §6.3, tame fields | `ℂ_p`; `ℚ_p`; `p = 1` | tame; `Γ = ℤ` not `p`-divisible; every condition true for henselian `K` | holds |
| §0.1 | `ℚ_p(√p)`; unramified quadratic; trivial valuation | `(e, f) = (2, 1)`; `(1, 2)`; `(1, [L : K])` | holds |
| §0.2 with Mathlib's index | `ℤ ⊂ ½ℤ`; `ℤ ×ₗ ℤ ⊂ ½ℤ ×ₗ ℤ`; `ℤ[1/2] ⊂ ℤ[1/2] + ⅓ℤ`; `Γ_K = 0` | `ε = 2 = e`; `ε = 1 < 2`, `𝔪_V W = 𝔪_W`, length `1`; `ε = 1 < 3`, length `1`; `ε = 1` | `ε` is the length; `e` is not |
| §1.2 | `𝔽_p(t, sᵖ)`, `𝔽_p(t + s, sᵖ)` over `𝔽_p(tᵖ, sᵖ)`, `v(s) > 1` | both `e = p = n`; compositum over `𝔽_p(t + s, sᵖ)`: `n = p`, `e = f = 1`, `d = p` | defect created by lifting; towers only |
| §1.3 | `ℚ_p`, `p` odd; trivially valued `𝔽_p(t)`; `p = 1` | `[ℚ_p(ζ_p) : ℚ_p] = p − 1` prime to `p`; `Kᵗ = Kˢ`, `Γ = 0`; `ζ_1 = 1`, `Kᵗ = Kᵃ` | holds |
| §1.6 | `ℚ(√2)/ℚ` at `7`, `F = ℚ_7`; `ℚ(√p)`, `F = ℚ_p` | `e·f = 1 < 2`, `[F·L : F] = 1`; `2 = 2`, `[F·L : F] = 2`, `F·L/L` immediate | hypothesis needed; holds |
| §3.1 | `ℚ`: `0⁻ + 0⁺`; `ℤ ×ₗ ℚ`, `H = 0 × ℚ`; `n = 3`; empty and full segment | `{< 0}` left, `{> 0}` right; `H⁻ + H⁻ = {m ≤ −2} ≠ H⁻`; `3Λ = Λ ⇒ 2Λ = Λ` in both sign cases; `G⁻`, `G⁺` idempotent | holds |
| §3.3, second bullet | `y = ϑ`, `z = ϑ + t^{1/ℓ}`; `z = ϑ + c`; `y ∈ K` | degree `pℓ`, not immediate; `K(z) = K(ϑ)`; forces `z = y`, degree `1` | repaired statement holds |
| §4.1 | `ℚ((t))` composite, `a ≡ 1 mod p` nonsquare (`a = 4` excluded for `p = 3`) | residue polynomial `X² − 1`, no root in `K`; two prolongations to `K(√a)`, one over each `Wᵢ` | holds |
| §5.1 | `v(a) > 0`; `v(a) = 0`; `v(a) < 0`; `X³ − X − 3` over `ℚ` | one root of value `v(a)`, `p − 1` of value `0`; `v(ϑ) = 0`; `v(ϑ) = v(a)/p`; no rational root, discriminant `−239`, residue roots `0, 1, 2` | holds; arXiv wording of Lemma 2.27 fails |
| §5.3 | `v(η/b) ≤ 0`; `v(η/b) > 0` | `v(ϑ − η/b) = v(ϑ)/p`, condition `⇔ (p − 1)v(b) + v(η) > pε`; no root works and the inequality fails | equivalence holds in both cases |
| §5.3, degree `p²` | `η^p ∈ K̂`, `η ∉ K̂` | some `ξ ∈ K^{1/p} ∖ K̂` with `v(ξ − K) = v(η − K)`, immediate by §3.3 | "every immediate purely inseparable extension" reduces to degree `p` |
| §5.6 | perfect hull of `k(t)`, `cₙ = Σ t^{−1/pⁱ}`; Kummer generator of value `0`; discrete height one | `℘(ϑ − cₙ) = t^{−1/pⁿ}`, `v = −1/p^{n+1}`, distance `0⁻`; `v(ση − η) = v(p)/(p − 1)`; no Galois defect extension exists | holds |
| §5.7 | height one independent; `H = Γ_K`; Artin–Schreier `b_γ` | `𝔪_Wᵖ = 𝔪_W`; `𝔪_{W_H} = 0 ≠ I_E`; `h′ = −a_γ^{p−1}` | consistent |
| §6.6 | `p = 1`; trivial `V`; `ℚ` at `p` | `Kʰ`; `K`, residue field imperfect; `ℤ[1/p]`, `𝔽_p` | holds |
| §8.1 | `𝔽_p(t, s)/𝔽_p`; Gauss on `K(x)` | `2 > 1 + 0`; `1 = 0 + 1` | holds |
| §9.3, third bullet | `ℚ(t)`, `F = K(√t, x)`; trivially valued `K` | `F·Kᵃ = Kᵃ(x)`, `L = K(√t)`; hypotheses force `trdeg = 0` | holds; vacuous |
| Headline, §1.4 | `q = 3`, `p = 2`; `𝔽_p(t, s)/𝔽_p(t, sᵖ)` | `d = 1`; `p = p·1·1` | holds |
| Headline, §5.4 and its Check | `𝔽_p(t)`; `M = (k(t)ʰ)^{perf}` | inseparably defectless, not henselian; `e = pⁿ` on finite steps, `d = p` for `Xᵖ − X − 1/t` | both hypotheses and finiteness needed |
| Headline, §8.2, §8.4 | `𝔽_p(t, sᵖ)/𝔽_p`; `ℚ(t)(√t)`; `𝔽_p(t)(t^{1/p}, y)` | transcendence defect `1`, not defectless; `e = 2`; residue extension inseparable | hypotheses needed |
| Headline, §10.1, §10.3 | `ℚ_p((t))`, `K(√t)`; `𝔽_p(t, sᵖ)`; divisible `Γ_K` | `Σ εf = 1 < 2`; `d = p`, closure not finite; `e = ε = 1` | holds |

**Duplication audit.** Searched the roadmaps on main and the open roadmap pull requests at their heads for "defectless field", "defect extension", "deeply ramified", "initial index", "henselian rational", "transcendence defect", "valuation basis", "separably tame hull", "Artin–Schreier defect" and Ostrowski's lemma. Outside this design they occur as hypotheses, Checks, references or other notions only: LocalFieldsRamificationPartII (defect extensions in Checks and examples), AxKochenErshov (a reference), PadicDifferentialEquationsAndRigidCohomology (transcendence defect of a valuation, in a proof route), PerfectoidSpaces (a reference to deeply ramified fields), AdicCoefficientsAndComparisonsPartII §5.2a (compared in §§2.6, 7.3). No package on the board plans the subject. No open pull request changes this roadmap, none drops an id it cites, and it is not a second copy of anything on main.

Overlap check: read LocalFieldsRamificationPartII, AxKochenErshov, PadicallyClosedFields; nothing shared (the first owns prolongations, henselization, the tower, the extension classes and `IsTameField`/`IsSeparablyTameField`; the second pseudo-Cauchy sequences and maximal fields; the third the initial index of `p`-valued fields, compared in §0.2).

**Completeness and organisation.** All 47 targets of the plan have a locator; every layer has its dependencies; the Checks I evaluated are true and each separates a wrong variant. The layers are the roadmap's own. This is a design: there is no `Suggested.lean`, and nothing was elaborated (this lane does not elaborate). No machine path, `set_option` or sorry'd data occurs.

**Headline theorems** (Summary): Ostrowski's formula (§1.4); the henselization criterion and "henselian defectless ⇒ algebraically maximal" (§§2.2, 2.4); the characterization in characteristic `p` (§5.4); tame fields (§6.3, the henselian statement, which is correct); independence by distance and deeply ramified fields (§§5.2, 5.6, 7.3); stability and inertial generation (§§8.2, 8.4); finiteness of the integral closure (§10.1). Each is a target with the hypotheses of the Summary.

Downstream use: generalized stability theorem (§8.2; the planned roadmap on local uniformization), 5 clauses: valued function field → Conventions with Mathlib `ValuationSubring`; without transcendence defect → §8.1 with `Algebra.trdeg` and LocalFieldsRamificationPartII §5.3; `K` defectless → §2.1; `F` defectless → §2.1; `Γ_K` cofinal in `Γ_F` for the separable variant → §0.1.

Downstream use: inertial generation (§8.4; same consumer), 7 clauses: `K` defectless → §2.1; without transcendence defect → §8.1; `κ_F/κ_K` separable → Conventions, `Algebra.IsSeparablyGenerated`; `Γ_F/Γ_K` torsion-free → §0.1; standard valuation transcendence basis → §8.1; separating transcendence basis of the residue extension → the same Mathlib class; `F ⊆ K(T)ᵘ` → LocalFieldsRamificationPartII §§2.2–2.3.

Downstream use: henselian and defectless ⇔ separable-algebraically maximal and inseparably defectless (§5.4; Summary), 5 clauses: `char K = p` → Mathlib; henselian → `HenselianLocalRing V`; defectless, inseparably defectless → §2.1; separable-algebraically maximal → §2.4.

**Copyright.** The wording of the sampled statements and of seven further passages (the routes of §§5.2, 5.7, 9.3, the Conventions bullet on separability, the definitions of §§6.5 and 6.6, the Check of §5.4) was set beside the sources at their locators. No sentence is reproduced; the longest shared runs are standard names and hypothesis lists (the three clauses of K10b Theorem 1.1 in §8.2 and the five conditions of K16 Theorem 3.2 in §6.3 are lists the mathematics fixes, and the README's wording is its own). The layers do not follow K10a's contents: its §3 is §2.5 here, its §2.3 is Layer 3, its §6 is §3.4, its §§2.4, 4, 5 are Layer 5; inside Layer 5 the order is forced (§5.3 needs §5.2, §§5.4–5.5 need §5.3). No table, figure or list is taken over.

Source independence: 22 passages compared with 11 sources, none shared beyond what the mathematics forces; largest share K10a, 76 of about 270 locators; contents compared with K10a: independent.

Research link: Layers 8–9 are the stability theorem and henselian rationality that Knaf–Kuhlmann (2005, 2009) use for local uniformization; Layers 5–7 the defect classification of Kuhlmann (2010) and Kuhlmann–Rzepka (2023); Layer 10 is Cutkosky–Novacoski (2021) and Datta (2023). Rests on the README's consumers and on K10b §1, K19 §1, CKR §1.

## Not verifiable

- KV14, Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89 and Delon81 are recorded as uncertified: their locators were read only through the certified papers that quote them.
- The author's corrected version of K10a (24 February 2020), the stated basis of the wording of Lemma 2.27 and of the route for Lemma 2.31 in §5.1, is not among the texts I had; I checked the statements themselves by computation (table, §5.1) and the route for plausibility only.
- In the extraction of K10b the notation for residue fields is partly lost (Theorem 1.3 and Corollary 2.6 read "`F|K`" where the residue extension is meant); I read them with the residue extension, as the design does.
- Outside the sample I did not reopen BCK, D23, GR03, G68, T13, K19c or Kbook this round; for them the second round's reading stands.
- Nothing was elaborated: a design has no Lean file.

## Source issues

- **Error** in K16 at Theorem 3.10: the source says that for every nontrivially valued field of characteristic `p`, separably tame is equivalent to the ramification field being separably closed; it should assume the field henselian, as its Lemma 2.17(a) does; affects a stated result.
- **Error** in KN at Lemma 2.3: the source says the valuation of the completion extends uniquely to its compositum with a finite extension; it should be unique among extensions inducing the given valuation on that extension; affects a stated result.
- **Error** in RS at Theorem 4.14: the source states the equivalence with "all algebraic extensions defectless" for every henselian field; it should assume a nontrivial valuation, trivially valued imperfect fields being counterexamples; affects a stated result.
- **Error** in K10a at Lemma 2.27 (arXiv v1): the source gives every root the value of `a` when that value is nonnegative; it should say one root has that value and the others value zero when it is positive; affects the proof.
- **Misprint** in K10a at Lemma 2.25: the source's scaling rule has the distance of `cz` on both sides; it should have the distance of `z` on the right; affects nothing.

## For the human reviewers

- Scope/licence: Kbook is an unpublished book draft (chapter 11, 2011), held locally; two bullets of §2.1 of `packages/DefectOfValuedFields/design/README.md` cite it alone.
- Licence: the author's corrected version of K10a (24 February 2020), neither the published nor the arXiv text, is the stated basis of Lemmas 2.27 and 2.31 in §5.1.
- Not tested: KV14 is behind a paywall; the three inputs of §9.2 taken from it were read only through K19.
- Scope: the roadmaps on local uniformization, deeply ramified fields and additive polynomials named as consumers or owners are planned only; none is on main, in an open pull request or a package.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "adebe7c8b2fe21bab5a7654b7dfd3f0683c82c32", "job": "REV-DESIGN-DefectOfValuedFields~3", "model": "fable", "worker": "chris-x26"} -->

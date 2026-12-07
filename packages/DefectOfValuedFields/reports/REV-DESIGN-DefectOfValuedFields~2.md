<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26562#issuecomment-7477760388 -->
Review (claude) of ac3adc6

Verdict: needs_changes

**Source independence:** 28 passages compared with 13 sources, none shared beyond what the mathematics forces; largest share K10a, 67 of about 250 locators; contents compared with K10a: independent.

**Research link:** Layers 8–9 are the stability theorem and henselian rationality that Knaf–Kuhlmann (2005, 2009) use for local uniformization; Layers 5–7 the defect classification of Kuhlmann (2010) and Kuhlmann–Rzepka (2023); Layer 10 is Cutkosky–Novacoski (2021) and Datta (2023). Rests on the README's consumers and on K10b §1, K19 §1, CKR §1.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In §3.3 the assertion "if `K(y)/K` is immediate and `y ∼_K z`, then `K(z)/K` is immediate" needs `K(z)/K` unibranched of prime degree, and is false without it

   The second bullet of §3.3 (`packages/DefectOfValuedFields/design/README.md`, lines 591–593) has two conditionals separated by a semicolon. The first carries the hypothesis "`K(z)/K` is unibranched of prime degree"; the second, "if `K(y)/K` is immediate and `y ∼_K z` in a common valued extension of `K(y)` and `K(z)`, then `K(z)/K` is immediate", carries none, and the plan's target 3.3 has the same wording ("and `y ∼_K z` with `K(y)/K` immediate gives `K(z)/K` immediate"). An implementer who states the second conditional as written states a false theorem. In the source both parts stand under one preamble: degree `p` and unique prolongation (K10a Lemma 2.21, K10a lines 778–784), and part 2 is proved by reduction to part 1 (K10a lines 815–820).

   An instance, built from the design's own example in §5.6. Let `k` be algebraically closed of characteristic `p`, `K` the perfect hull of `k(t)` with the `t`-adic valuation, `y = ϑ` with `ϑᵖ − ϑ = 1/t`, so `K(y)/K` is immediate with `dist(y, K) = 0⁻` and `Γ_K = ℤ[1/p]`. Take a prime `ℓ ≠ p`, `u = t^{1/ℓ}` and `z = ϑ + u`. Then `v(y − z) = 1/ℓ > 0⁻`, so `y ∼_K z`. The extension `K(ϑ, u)/K` is Galois of degree `pℓ` (Artin–Schreier of degree `p`, Kummer of degree `ℓ` since `1/ℓ ∉ ℤ[1/p]` and `ζ_ℓ ∈ k`), and the `pℓ` conjugates `ϑ + i + ζ_ℓʲu` of `z` are distinct, so `K(z) = K(ϑ, u)` contains `u` of value `1/ℓ ∉ Γ_K`: `K(z)/K` is not immediate. Here `[K(z) : K] = pℓ` is not prime.

   Smallest change: begin the second conditional with the same hypothesis, for example "if moreover `K(y)/K` is immediate and `y ∼_K z` …, then the unibranched extension `K(z)/K` of prime degree is immediate", and make the plan's statement of target 3.3 say the same. On the instance the hypothesis fails, as it should; with `z = ϑ + c`, `c ∈ K`, it holds and `K(z) = K(ϑ)` is immediate.

**Summary.** Both findings of the first round are repaired, and the repaired passages hold on every instance I tried. One statement still needs a hypothesis: the second assertion of the second bullet of §3.3 (an element equivalent to a generator of an immediate extension generates an immediate extension) is stated without "unibranched of prime degree", and fails without it. Apart from that the design is sound on the fifteen sampled targets, which I checked against thirteen source texts; there are four small corrections and two format notes, none blocking.

## C01 — The route of §9.3 derives K19 Theorem 1.6 "by passing to a separably tame hull", which does not give an immediate function field; the source passes to the algebraic closure and descends

The last clause of the route of §9.3 (line 1397) reads "Theorem 1.6 by passing to a separably tame hull (§6.6)". Over a separably tame hull `K′` of `K` the extension `F·K′/K′` need not be immediate, so neither of the first two bullets applies. Instance in residue characteristic `0`: `K = ℚ(t)` with the `t`-adic valuation, `F = K(√t, x)` with `x ∈ ℚ((√t))` transcendental; `Γ_F/Γ_K = ℤ/2` and `κ_F = κ_K`, so the hypotheses of the third bullet hold; the only hull is `Kʰ` (§6.6, `p = 1`), with value group `ℤ`, and `F·Kʰ` contains `√t` of value `½`. (If the hull of `F` is meant, with the relative algebraic closure of `K` in it, the extension becomes immediate but the separably tame bullet then needs `F·K′/K′` separable, which the third bullet does not assume.) K19 §6 (K19 lines 1005–1014) instead takes `Kᵃ`, which is a tame field over which `F·Kᵃ` is an immediate function field, applies the tame bullet, and descends to a finite `L` because `Kᵃ(x)ʰ` is the union of the `L(x)ʰ` (K19 Proposition 5.8, K19 lines 917–931); on the instance this gives `L = K(√t)`, `F·L = L(x)`. Say that, and add to the *Needs* line what the descent uses: LocalFieldsRamificationPartII §2.5 with `TauCeti.Henselization.directLimitEquiv`. The statement of the third bullet is correct as it stands.

## C02 — The second Check of §5.4 attributes to K10a Example 4.17 a statement about Proposition 4.14 that the example makes about Lemma 4.15

"K10a Examples 4.17 and 4.20 show that the finiteness hypotheses of Lemma 4.16 and Proposition 4.14 cannot be dropped" (lines 854–855). Example 4.20 does say this of Lemma 4.16 (K10a lines 1767–1770), but Example 4.17 says it of Lemma 4.15 (K10a lines 1668–1673), over the base `k(t)`, which is not separable-algebraically maximal, so it is no instance of Proposition 4.14 as printed. Cite Lemma 4.15; or, if Proposition 4.14 is meant, replace `k(t)` by `k(t)ʰ` (henselian and defectless, hence separable-algebraically maximal), whose perfect hull is an infinite extension with an independent Artin–Schreier defect extension.

## C03 — §6.1 gives as the literature's definition of "purely wild" what the literature proves as a characterization, and the locator for it is K16 Lemma 2.19

§6.1 (lines 938–940) says an extension "is purely wild when `Γ_L/Γ_K` is a `p`-group and `κ_L/κ_K` is purely inseparable" and cites K16 §2.3, Lemma 2.17. The cited texts define purely wild as linearly disjoint from every tame extension (K16 line 431; K10a line 403), which is also the definition of LocalFieldsRamificationPartII §2.6; the description by value group and residue field is K16 Lemma 2.19 (K16 lines 464–465), for henselian fields of residue characteristic `p > 0`. The dictionary proved in the first bullet is unaffected. Either define by linear disjointness and quote Lemma 2.19 for the description, or keep the sentence and cite Lemma 2.19 for it.

## C04 — "Separable" and "regular" are used for extensions that are not algebraic, without a definition or a library carrier

§2.4 ("every immediate extension … is separable", "is regular"), §2.5, §5.5 ("`K̂/K` is separable"), §8.4 ("`κ_F/κ_K` separable"), §9.1 and §9.3 ("`F/K` separable", "separating transcendence basis") use separability of extensions that are transcendental, and the Conventions do not say what is meant or which declaration carries it. The literature's meaning is linear disjointness from `K^{1/p}`; for finitely generated extensions this is Mathlib's `Algebra.IsSeparablyGenerated` (`Mathlib/FieldTheory/TranscendentalSeparable.lean`), but for the others it is not: for the perfect hull `K` of `𝔽_p(t)`, `K̂/K` is separable (as §5.5 needs, `d = d_c` there) and has no separating transcendence basis, since `K̂` is perfect. Add a Conventions line with the definition, the two cases, and the carriers (`Algebra.IsSeparablyGenerated`; for the general case linear disjointness from the perfect closure or Mathlib's `Algebra.IsGeometricallyReduced`), and say that regular means separable with `K` relatively algebraically closed.

## N01 — The Scope section says "No roadmap on main or in an open pull request defines …" (line 1540): a statement about the state of the project at one date; "No other roadmap defines …" says the same without it.

## N02 — In the route of §5.7 the presentation `U/U·V′` uses two ideals that are not introduced, and `V′` is the coarsening of `V` in §1.5; name them (the ideal of the `d_γ` and the ideal of the derivatives of the minimal polynomials at the `b_γ`, CKR Theorem 1.1).

## Questions for the author

- none

## Verified sound

**Repairs of the first round.** F01, repaired: §4.1 now reads "the compositum `L·K̂` formed in the completion of `(L, W)` is that completion, and its valuation is the only prolongation of the valuation of `K̂` to `L·K̂` whose restriction to `L` is `W`", with the height-two instance as a Check and the plan's target 4.1 to match. F02, repaired: §8.3 now asserts defectlessness of `L·F/L(T)` "for every algebraic `L ⊇ K′`" and the quotient formula "for every such `L` with `L/K` h-finite (in particular finite)", with the plan's target 8.3 to match. C01–C07 and N01–N03 are applied: the prime-degree statement is in §1.4; §0.2 cites CN Proposition 3.3; §6.4 has the linear-disjointness bullet; the route of §3.4 starts from K10a Proposition 6.4; the Layer 9 example is the elliptic function field over `𝔽_p(t)ʰ`; the planned roadmaps are called planned; the remark on KN Lemma 2.10 points at its proof. I looked for the two repaired patterns elsewhere (an unrestricted uniqueness of prolongations; a defect of an extension that is not h-finite): §1.6 has uniqueness under `[L : K] = e·f`, which forces it; §§8.2 and 8.4 take no defect of an infinite extension.

**Dependency check.** Output for the design README:

    candidate: DefectOfValuedFields is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 253 edges, 0 problem(s)

No UPWARD or CYCLE line. The plan declares no supplier gap, and I found no dependency that should have been one.

**Suppliers resolved on main.** LocalFieldsRamificationPartII §§1.3, 2.4, 2.5, 2.6, 2.7, 2.8, 3.5, 5.2 (these are bold run-in headings there, the others `###` headings): §2.4 has the degree formula for finite tame extensions of henselian fields; §2.6 the description of purely wild extensions over a henselian field; §2.7 `IsTameField` and `IsSeparablyTameField` with `Kᵃ = Kᵗ`, `Kˢ = Kᵗ` and the Check on the trivially valued `𝔽_p(t)`; §2.8 `Lʰ = L·Kʰ`, `Lᵗ = L·Kᵗ`. AxKochenErshov Layer 1, §§2.1–2.3, §3.5 Checks (the immediate extension of the perfect hull of `k(t)` by `Xᵖ − X − 1/t`), §5.6. RigidAnalyticGeometry §8.2 step (iii); ClassicalAdicEtaleCohomology §5.3 (tame quotients and the Gauss valuation over any valuation ring); PadicallyClosedFields §§0.1–0.3 (core field in §0.2); PerfectoidSpaces §§P0.3, P0.10, P0.11, P0.12, P0.19, P0.20; DerivedModuleAlgebra §0.4; PadicDifferentialEquationsAndRigidCohomology §RD.0.47; AdicCoefficientsAndComparisonsPartII §5.2a (stability as "every finite extension defectless", the Check `(e, f, degree) = (2, 1, 2)`, and the condition `k° = p k° + (k°)ᵖ`); EtaleCohomologyFoundations §F.0.A1; K2SymbolsBrauer §10.27 (`Σ e_w f_w = [E : F]`); AbhyankarLemma §0.1.

**Library declarations opened at the pins.** New since the first round: `TauCeti.IntermediateField.finrank_adjoin_simple_eq_finrank_adjoin_simple_of_isIntegrallyClosedIn` (hypotheses `IsIntegrallyClosedIn k F` and `IsIntegral k x`; conclusion `finrank F F⟮x⟯ = finrank k k⟮x⟯`) and `TauCeti.linearDisjoint_fieldRange_of_isIntegrallyClosedIn` (`IsIntegrallyClosedIn k F`, `Algebra.IsSeparable k k'`), both in `TauCeti/FieldTheory/Minpoly/IsIntegrallyClosedIn.lean`, as §6.4 describes them. Also opened: `Algebra.IsSeparablyGenerated` (`Mathlib/FieldTheory/TranscendentalSeparable.lean`) and `IsGeometricallyReduced` (`Mathlib/RingTheory/Nilpotent/GeometricallyReduced.lean`) for C04. The declarations listed in the first round were not reopened.

**Sample verified against the texts (15 targets, 13 sources).** §0.3: BCK Proposition 3.1 (BCK lines 718–722). §1.4: K11 (2.1), K10a Lemma 2.9 as used at K10a lines 1580–1581. §1.6: KN Lemma 2.11 (KN lines 316–328), K10a Lemma 2.5 (lines 370–382), KR23 Lemma 2.4 (line 518). §2.6: the three roadmap sections above. §3.2: K10a Lemma 2.25 (lines 864–868), KR23 Lemmas 2.2–2.3. §3.3: K10a Theorem 2.19, Corollary 2.20, Lemmas 2.21–2.24 (lines 747–860), KR23 Theorem 2.7, Lemmas 2.8, 2.9; R01. §3.4: K10a Propositions 6.3, 6.4 (lines 2010, 2031). §5.2: K10a §4.1, Proposition 4.2, Corollary 4.3 and the remark after it (lines 1127–1188), Examples 4.17–4.20 (lines 1633–1766), K11 Theorem 6.1 (line 1477), KR23 Proposition 3.7 (line 1005). §5.3: K10a Propositions 4.4, 4.5, Corollary 4.7, the opening of §4.2, Theorem 1.11 (lines 1189–1440). §5.7: CKR Theorems 1.1–1.4 (lines 59–184). §6.1: K16 §2.3, Lemmas 2.17, 2.19; K19 §1 (lines 55–89); C03. §6.5: RS Theorems 1.1, 1.2, Example 4.1, Propositions 4.2, 4.5, Lemma 4.3, Corollary 4.6, Theorem 4.14 (lines 48–59, 403–491, 746–766). §6.6: KK09 Lemma 2.8, Proposition 2.14, Corollary 2.15 and the definition and existence of hulls (lines 389, 412–438, 472–485). §8.1: K10b Lemma 2.5, Corollary 2.6, Lemma 2.8. §9.3: K19 Theorems 1.2, 1.3, 1.6, Propositions 1.5, 5.8, §§5.6–5.7, §6; KK09 Theorem 3.8; C01. The author flagged no locator as unverified. Outside the sample I also read GR03 Theorem 6.3.28 (line 8232), K19c Lemmas 2.1 and 3.1, K10b Theorem 1.3 and Corollary 1.4, D23 Theorem 1.2 and K11b Theorems 1.1–1.2; each supports the statement cited to it. The design's restriction of RS Theorems 1.2 and 4.14 to nontrivially valued fields is right (table, §6.5).

**Adversarial table.**

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.1, repaired uniqueness | `ℚ((t))` composite, `L = K(√a)`; `ℚ(√2)/ℚ` at `7` | `K̂ = K`, two prolongations to `L`, one over each `Wᵢ`; `L·K̂ = ℚ_7`, one | holds; the unrestricted form fails on the first |
| §8.3, repaired formula | `F = K(T)`, `L/K` finite; `K = ℚ_p`, `L = Kᵃ` | `d(F/K) = 1 = d(L/K)/d(L/K)`; `[Lʰ : Kʰ] = ∞`, only defectlessness asserted | holds |
| §0.3 | `ℚ_p(√p)`: `1, √p` and `1, 1 + √p` | values `0, ½` in distinct cosets; `v(1 − (1 + √p)) = ½ > 0` | first is a valuation basis, second not |
| §1.4 | `q = 3`, `p = 2`; `𝔽_p(t, s)/𝔽_p(t, sᵖ)`; `p = 1` | `d` a power of `2` dividing `3`: `1`; `p = p·1·1`; `d = 1` | holds |
| §1.6 | `ℚ(√p)/ℚ` (`p` odd), `F = ℚ_p`; `ℚ(√2)/ℚ` at `7`, `F = ℚ_7` | `e = 2 = [L : K]`, `[F·L : F] = 2`, `F·L/L` has `e = f = 1`; `e·f = 1 < 2`, `[F·L : F] = 1` | holds; hypothesis needed |
| §2.6 | `𝔽₂((t^{1/2}))/𝔽₂((t))` | `(e, f, n) = (2, 1, 2)`, `d = 1` | agrees with the cited Check |
| §3.2 | `ℚ` at `p`, `z = √p`, `y = 0` | `v(z − c) = min(½, v(c))`, `Λ(z) = {n ≤ 0}`, `v(z − y) = ½`; `Λ(y) = ℤ` | `z ∼ y`, not `y ∼ z`: the design's hypothesis is needed |
| §3.3, first and third bullets | `z = √2 ∈ ℚʰ` at `7`; `ℚ_p(√p)/ℚ_p`, `a = √p` | `v(z − ℚ) = ℤ`, no maximum; `v(a − c) ≤ ½`, maximum `½` at `c = 0` | hold |
| §3.3, second bullet, second clause | perfect hull of `k(t)`, `y = ϑ`, `z = ϑ + t^{1/ℓ}` | `v(y − z) = 1/ℓ > 0⁻ = dist(y, K)`; `[K(z) : K] = pℓ`, `1/ℓ ∈ Γ_{K(z)} ∖ ℤ[1/p]` | **fails without prime degree: R01** |
| §3.4 | `X² − 2` over `ℚ` at `7`; trivial valuation | values unbounded, never `∞`; values in `{0, ∞}` | not extremal; extremal |
| §5.2 | K10a Example 4.17; Example 4.20 | `δ = 0⁻`, `pδ = 0⁻`; `δ = (−1)⁻`, `pδ = (−p)⁻ < δ` | independent; dependent, as the source says |
| §5.2, `δ = H⁻` | `Γ_K/H` with least positive class `π + H` | no element of `Γ_K` in `(−π/2 + H, H)`, so `Λ⁺ ≠ H⁻` in `Γ̃_K` | `H⁻` is read in `Γ̃_K`; consistent with §5.6 |
| §5.3 | Example 4.20: `ηᵖ = 1/t`, `ε = 0⁻`, `b = t`; `b = 1` | `(p − 1)·1 − 1/p > 0⁻`, `dist(ϑ, K) = 0⁻ − 1 = (−1)⁻`; `−1/p` not above `0⁻` | condition holds; fails |
| §5.3, converse | `η ∈ K̂ ∖ K` | `dist(η, K)` above `Γ̃_K`, `η ∼ ϑ` forces `ϑ = η` | holds |
| §5.7 | height one, independent; Example 4.20 | `I_E = 𝔪_W = 𝔪_Wᵖ`; `Σ_E = {α > 1}`, `I_Eᵖ = {v > p} ≠ I_E`, `Ω ≠ 0` | consistent with §5.2 |
| §5.7, improper `H` | `H = Γ_K` | `𝔪_{W_H} = 0 ≠ I_E` | "proper" is implied |
| §6.1 | trivially valued `𝔽_p(t)`; `ℚ` at `p`; `p = 1` | `Kᵗ = Kˢ ≠ Kᵃ`; `ℚʰ(p^{1/p})` wild; both notions of purely wild give only `K` | dictionary holds |
| §6.5 | trivially valued imperfect `K`; RS Example 4.1; `𝔽_p((t))`; `p = 1` | all algebraic extensions defectless, core field `K` not tame; core field tame, `Γ_F = ℤ ×ₗ Γ_K` not `p`-divisible; `(Kᵗ)^{perf}` has divisible group, closed residue field, `≠ Kᵃ`, every finite extension has `e = f = 1`; both sides true | nontriviality needed; statements hold |
| §6.6 | `ℚ` at `p`; trivially valued `𝔽_p(t)`; `ℚ(t)`, `t`-adic | `ℤ[1/p]`, `𝔽_p`; `K′ = K`; `K′ = Kʰ`, `Γ = ℤ` | holds |
| §8.1 | `𝔽_p(t, s)/𝔽_p`; Gauss valuation on `K(x)` | `2 > 1 + 0`; `1 = 0 + 1` | first has transcendence defect |
| §9.3, third bullet and its route | `K = ℚ(t)`, `F = K(√t, x)` | hull `Kʰ`: `½ ∈ Γ_{F·Kʰ} ∖ ℤ`; `L = K(√t)`: `F·L = L(x)` | statement holds; route does not (C01) |
| §6.4, new bullet | `𝔽_p(t) ⊂ 𝔽_p(t^{1/p})`, `b = t^{1/p}`; `ℚ ⊂ ℚ(√2)`, `b = √2` | `1 < p`; `1 < 2` | both hypotheses needed |
| Layer 9 example | `p ≥ 5`, `u² = s³ + 1` | discriminant `−27 ≠ 0`, genus `1`; residue roots `±1` simple | not rational, `F ⊆ K(s)ʰ` |
| Headline, §5.4 | `𝔽_p(t)`, `t`-adic; `𝔽_p((t))` | not henselian, not separable-algebraically maximal; maximal and `p = [ℤ : pℤ]·1` | both sides agree |
| Headline, §6.3 | `ℂ_p`; `ℚ_p` | tame; `Γ = ℤ` not `p`-divisible | holds |
| Headline, §7.3 | trivially valued field; perfect hull of `k(t)` | no defect extension; `dist = 0⁻`, independent | consistent |
| Headline, §8.2 | `𝔽_p(t, sᵖ)/𝔽_p` | transcendence defect `1`, not defectless | hypothesis needed |
| Headline, §10.1 | `ℚ_p((t))`, `K(√t)` | `e = 2`, `ε = 1`, Mathlib sum `1 < 2` | integral closure not finite |

**Duplication audit.** Searched by object across the roadmaps on main and the heads of the open roadmap pull requests ("defectless field", "defect extension", "independent defect", "deeply ramified", "transcendence defect", "henselian rational", "separably tame hull", "initial index"): outside this design they occur only as hypotheses, in Checks or in special settings that the design compares with (LocalFieldsRamificationPartII §§2.4, 2.9; AxKochenErshov §3.5; PadicallyClosedFields §0.3; AdicCoefficientsAndComparisonsPartII §5.2a; PerfectoidSpaces mentions deeply ramified fields in a reference only). No package on the board lists the subject. No id cited here is dropped by an open pull request, none is defined only by an open revision, and no open pull request changes this roadmap.

Overlap check: read LocalFieldsRamificationPartII, AxKochenErshov, PadicallyClosedFields; nothing shared (the first owns prolongations, henselization, the tower, the extension classes and tame fields; the second pseudo-Cauchy sequences and maximal fields; the third the initial index of `p`-valued fields, with which §0.2 compares).

**Completeness and organisation.** Every target has hypotheses and a locator, every layer its dependencies; the Checks I evaluated are true and separate a wrong variant, except the attribution in C02. This is a design: there is no `Suggested.lean`, and nothing was elaborated (this lane does not elaborate).

**Headline theorems** (Summary): Ostrowski's formula (§1.4); the henselization criterion and "henselian defectless ⇒ algebraically maximal" (§§2.2, 2.4); the characterization in characteristic `p` (§5.4); tame fields (§6.3); independence by distance and the theorem on deeply ramified fields (§§5.2, 5.6, 7.3); stability and inertial generation (§§8.2, 8.4); finiteness of the integral closure (§10.1). Each is a target with the hypotheses of the Summary.

Downstream use: generalized stability theorem (§8.2; consumer: the planned roadmap on local uniformization), 5 clauses: valued function field → Conventions with Mathlib `ValuationSubring`; without transcendence defect → §8.1 with `Algebra.trdeg` and LocalFieldsRamificationPartII §5.3; `K` a defectless field → §2.1; `F` a defectless field → §2.1; `Γ_K` cofinal in `Γ_F` for the separable variant → §0.1.

Downstream use: inertial generation (§8.4; same consumer), 7 clauses: `K` defectless → §2.1; function field without transcendence defect → §8.1; `κ_F/κ_K` separable → Mathlib `Algebra.IsSeparablyGenerated` (not named in the README: C04); `Γ_F/Γ_K` torsion-free → §0.1; standard valuation transcendence basis → §8.1; separating transcendence basis of the residue extension → the same Mathlib class; `F ⊆ K(T)ᵘ` → LocalFieldsRamificationPartII §§2.2–2.3.

Downstream use: henselian and defectless ⇔ separable-algebraically maximal and inseparably defectless (§5.4; Summary), 5 clauses: `char K = p` → Mathlib; henselian → `HenselianLocalRing V`; defectless and inseparably defectless → §2.1; separable-algebraically maximal → §2.4.

**Copyright.** The wording of the sampled statements and of six further passages (the routes of §§6.5, 6.6, 7.3 and 9.3, the definition of §6.6, the Check of §5.2) was set beside the sources at their locators: no sentence is reproduced; the longest shared runs are standard names and hypothesis lists (the statement of K19 Theorem 1.3 in §9.3 follows the source's clauses, which the mathematics forces). The layers do not follow K10a's contents: its §3 is §2.5 here, its §2.3 is Layer 3, its §6 is §3.4, its §§2.4, 4, 5 are Layer 5, and the order inside Layer 5 is forced by §5.3 needing §5.2 and §§5.4–5.5 needing §5.3. No table, figure or list is taken over.

Source independence: 28 passages compared with 13 sources, none shared beyond what the mathematics forces; largest share K10a, 67 of about 250 locators; contents compared with K10a: independent.

Research link: Layers 8–9 are the stability theorem and henselian rationality that Knaf–Kuhlmann (2005, 2009) use for local uniformization; Layers 5–7 the defect classification of Kuhlmann (2010) and Kuhlmann–Rzepka (2023); Layer 10 is Cutkosky–Novacoski (2021) and Datta (2023). Rests on the README's consumers and on K10b §1, K19 §1, CKR §1.

## Not verifiable

- KV14, Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89 and Delon81 are recorded as uncertified: their locators were read only through the certified papers that quote them.
- The author's corrected version of K10a (24 February 2020), the stated basis of Lemmas 2.27 and 2.31 in §5.1, is not among the texts I had.
- In the extraction of K10b the notation for residue fields is partly lost (Theorem 1.3 and Corollary 2.6 read "`F|K`" where the residue extension is meant); I read those statements with the residue extension, as KK05 Theorem 3.4 and the design do.
- Outside the sample and the texts named above I did not reopen T13, G68, CN or the body of GR03 beyond Theorem 6.3.28.
- Nothing was elaborated: a design has no Lean file.

## Source issues

- **Error** in KN at Lemma 2.3: the source says the valuation of the completion extends uniquely to its compositum with a finite extension; it should be unique among extensions inducing the given valuation on that extension; affects a stated result.
- **Error** in RS at Theorem 4.14 and Theorem 1.2: the source says the equivalence with "all algebraic extensions defectless" holds for every henselian field; it should assume a nontrivial valuation, since trivially valued imperfect fields are counterexamples; affects a stated result.
- **Error** in K10a at Lemma 2.27 (arXiv v1), as used in the proof of Proposition 4.4: the source gives every root the value of `a` when that value is positive; it should say one root has that value and the others value zero; affects the proof.
- **Misprint** in K10a at Lemma 2.25: the source's scaling rule has the distance of `cz` on both sides; it should have the distance of `z` on the right; affects nothing.
- **Misprint** in K11b at §1, definition of weakly distinguished: the source writes the set of values of differences with `L` in place of `K`; it should be the differences with elements of `K`; affects nothing.

## For the human reviewers

- Scope/licence: Kbook is an unpublished book draft (chapter 11, version of 14 July 2011), held locally; two bullets of §2.1 of `packages/DefectOfValuedFields/design/README.md` cite it alone.
- Licence: the author's corrected version of K10a (24 February 2020), neither the published nor the arXiv text, is the stated basis of Lemmas 2.27 and 2.31 in §5.1.
- Not tested: KV14 is behind a paywall; the three inputs of §9.2 taken from it were read only through K19.
- Scope: the roadmaps on local uniformization, deeply ramified fields and additive polynomials named as consumers or owners are planned only; none is on main, in an open pull request or a package.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ac3adc6af365b3b8ae78d988c94d138068514ab1", "job": "REV-DESIGN-DefectOfValuedFields~2", "model": "fable", "worker": "chris-x29"} -->

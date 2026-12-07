<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26562#issuecomment-7475979586 -->
Review (claude) of 8289fd8

Verdict: needs_changes

**Research link:** Layers 8–9 are the stability theorem and henselian rationality that Knaf–Kuhlmann (2005, 2009) use for local uniformization; Layers 5–7 are the defect classification of Kuhlmann (2010) and Kuhlmann–Rzepka (2023) for deeply ramified fields; Layer 6 underlies Kuhlmann's model theory of tame fields (2016); Layer 10 is Cutkosky–Novacoski (2021) and Datta (2023). Rests on the README's consumers and on K10b §1.2, K19 §1, CN §1.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) In §4.1 the valuation of `K̂` does not have a unique prolongation to `L·K̂`; the section's own Check is a counterexample

   The second bullet of §4.1 (line 675) says that for a finite `L/K` and any prolongation, "the prolongation from `K̂` to `L·K̂` is unique". An implementer would try to prove that `V̂` has exactly one prolongation to the field `L·K̂`, which is false in height greater than one, and the same clause is in the plan's target 4.1 ("with unique prolongation").

   The first Check of the same section gives the instance. Take `K = ℚ((t))` with the composite of the `t`-adic valuation and the `p`-adic valuation of `ℚ` (`p` odd). As that Check says, `K` is complete, so `K̂ = K`. Take an integer `a ≡ 1 mod p` that is not a rational square and `L = K(√a) = ℚ(√a)((t))`. Then `L·K̂ = L`. Since `p` splits in `ℚ(√a)`, there are two primes `𝔭₁ ≠ 𝔭₂` over `p`, and `{f ∈ ℚ(√a)[[t]] : f(0) ∈ O_{𝔭ᵢ}}` for `i = 1, 2` are two distinct valuation rings of `L` lying over `V`. So the number of prolongations from `K̂` to `L·K̂` is `2`, not `1`. (This is the same failure of Hensel's lemma for `X² − a` that the Check records.) The clause is taken from KN Lemma 2.3, which has the same slip (KN line 230; see Source issues).

   Smallest change: replace the clause by what is true and what §5.5 uses, namely "`L·K̂` is the completion of `(L, W)`, and the valuation of that completion is the only prolongation of `V̂` to `L·K̂` that restricts to `W` on `L`"; or add "if `K̂` is henselian" (then uniqueness is the definition). On the instance above the first form gives one prolongation for each `Wᵢ`, as it should; the second form excludes the instance. Make the same change in the plan's target 4.1.

2. **F02** (P2) The formula `d(F/K) = d(L/K)/d(L·F/F)` of §8.3 is stated for every algebraic `L ⊇ K′`, but `d(L/K)` is defined only for h-finite `L/K`

   §8.3 (lines 1222–1224) asserts, for every algebraic `L ⊇ K′`, both that `L·F/L(T)` is defectless and that `d(F/K) = d(L/K)/d(L·F/F)`. The defect of §1.1 is defined only when `[Lʰ : Kʰ]` is finite. For `K = ℚ_p` and `L = Kᵃ ⊇ K′` the degree `[Lʰ : Kʰ]` is infinite, `d(L/K)` has no value, and a Lean statement built on `Module.finrank` would read `0` there and make the formula false. The plan's target 8.3 has the same quantifier.

   The source proves less than its headline says: KN Lemma 2.22 has two items, the first (defectlessness of `L·F/L(T)`) for every algebraic `L ⊇ K_T`, the second (the equality of defects) "if `L/K` is h-finite" (KN lines 570–577), and the proof of KN Theorem 1.5 derives the quotient formula "for any finite extension `L` of `K`" containing `K_{T₁}` (KN lines 609–620).

   Smallest change: keep "for every algebraic `L ⊇ K′` and every standard `T`, `L·F/L(T)` is defectless", and state the formula "for every such `L` with `L/K` h-finite (in particular finite)". Then for `L = Kᵃ` over `ℚ_p` only the first clause is asserted, and for finite `L` both sides are defined (`(L·F)ʰ = Lʰ·Fʰ` is finite over `Fʰ`).

**Summary.** The design is careful and well sourced: 15 sampled targets were checked against eleven source texts and every locator but one resolves, all seven supplier roadmaps are on main with the cited sections, and the dependency check is clean. Two statements must change before acceptance: the uniqueness clause of §4.1 is false, and the design's own Check in the same section is a counterexample; and the quotient formula of §8.3 is quantified over all algebraic extensions `L`, for most of which `d(L/K)` is not defined. Both are one-clause repairs. There are also 7 small corrections and 3 format notes, none blocking.

## C01 — The bullet of §1.1 on unibranched extensions of prime degree needs §1.4, which §1.1 does not list and which itself needs §1.1

"A unibranched extension of prime degree is a defect extension exactly when it is immediate" (line 229). For degree `q = 3` the values `e = 2`, `f = 1`, `d = 3/2` satisfy the fundamental inequality and `d·e·f = q`, and are excluded only because `d` is an integer (Ostrowski, §1.4). The direction "defect extension ⇒ immediate" therefore uses §1.4, while the *Needs* line of §1.1 lists only §0.1 and suppliers, and §1.4 needs §1.1. Move the bullet to §1.4 (the plan's `prime_degree` item with it), or mark that direction as using §1.4.

## C02 — The first bullet of §0.2 cites CN §1 for facts that CN proves in §3

`ε ≤ e` and the criterion for `ε = e` (line 137) are CN Proposition 3.3 (CN line 286; the proposition is in Section 3, "The initial index"); CN §1 only defines `ε`. The criterion by coset representatives is the design's own reformulation of 3.3(ii) and is correct (the `ε` elements below `Γ_K^{>0}` lie in distinct cosets). Cite "CN Proposition 3.3".

## C03 — §6.4 lists a lemma of the literature, K19c Lemma 2.1, as a need

The *Needs* line of §6.4 (line 1000) and the Dependencies of Layer 6 name "K19c Lemma 2.1 (linear disjointness from relatively separable-algebraically closed subfields)". A citation is not a supplier: no target, supplier section or pinned declaration states it, so an implementer has nothing to import. State it as a bullet of §6.4 with its hypotheses (K19c Lemma 2.1(1), K19c line 76: if `K` is relatively separable-algebraically closed in `F` and `b` is separable algebraic over `K`, then `F` and `K(b)` are linearly disjoint over `K`; likewise with "algebraically closed" and `b` algebraic), and let the *Needs* line point to that bullet.

## C04 — The route of §3.4 omits the step that extremality implies henselianity

The route (lines 616–620) passes from a proper immediate algebraic extension to a sequence "along which `v(f(a))` increases without maximum". K10a Lemma 2.11 gives "without maximum" only when the prolongation to `K(a)` is unique (K10a lines 515–517), and K10a Proposition 6.3 accordingly characterizes "algebraically maximal" as "henselian and extremal" (K10a line 2010); Theorem 1.4 then needs the further proposition that follows it there (K10a Proposition 6.4, line 2031). The statement of §3.4 is K10a Theorems 1.4, 1.6, 1.8 and is correct; add the missing step and its locator to the route so that the case of a non-henselian `K` is covered.

## C05 — The first example of Layer 9 applies the completion statement of §9.1 to a field that is not henselian

"`𝔽_p(t, s)/𝔽_p(t)` inside `𝔽_p((t))`: henselian rational by the completion (§9.1)" (line 1369). The completion statement of §9.1 assumes `K` henselian (K19 Theorem 2.3, K19 line 250), and `𝔽_p(t)` is not; the extension is henselian rational for the trivial reason that `F = K(s)`. Use `K = 𝔽_p(t)ʰ` and a function field `F ⊆ 𝔽_p((t))` separable over it that is not visibly rational, or relabel the example.

## C06 — Two roadmaps named as owners exist only as targets

"Local uniformization: LocalUniformization" and "Additive polynomials: AdditivePolynomialsAndWoundUnipotentGroups" (lines 1526–1528), and the Summary's "It supplies LocalUniformization", name roadmaps that are neither on main, nor in an open pull request, nor packages on the board. Say that these subjects are outside this roadmap and planned, as the text already does for the roadmap on deeply ramified fields.

## C07 — The remark on KN Lemma 2.10 in §1.5 points at the wrong formula

§1.5 (lines 321–322) says KN Lemma 2.10's "displayed formula has `d(L|K, w)` in place of the second `d(L|K, v)`". The statement of the lemma is correct as printed (KN lines 303–305: `d(L|K, v) = d(L|K, w)·d(Lw|Kw, w̄)`); the slip is in the last line of its proof, which has `d(L|K, v)` where `d(L|K, w)` is meant (KN line 313). Reword, or drop the remark.

## N01 — The plan has a target `1.1b` (the defect) that the README does not have as a section: the defect is defined inside §1.1. Use one id.

## N02 — Two labels refer to a source's numbering that the README does not reproduce: "(d) ⇒ (a)" in the route of §2.5 (line 494) and "condition 1" in the Check of §8.3 (line 1233). Name the statements instead.

## N03 — In §§6.2–6.3 `W` is a maximal purely wild extension field, while everywhere else `W` is the valuation ring of `L`; another letter would avoid the clash.

## Questions for the author

- §9.2 rests on three results of KV14 that are not targets and whose text nobody has read: Theorem 9.1 with Corollary 7.7 (behind K19 Lemma 4.7), Theorem 11.1 (the generator is moved from `Fʰ` into `F`, inside K19 Proposition 5.2) and Theorem 14.5 (the descent, K19 Theorem 1.4). The first and third are stated here as targets through K19's wording, which I verified. Theorem 11.1 is used only inside the route of Proposition 5.2. Can it be stated as a bullet of §9.2 with its exact hypotheses? I could not check them: KV14 is recorded as uncertified.
- §5.5 restricts `d_c(L/K) = d(L̂/K̂)` to finite `L/K` "since for an infinite h-finite extension `L̂/K̂` need not be finite". Is the obstruction not rather that `L̂/K̂` need not be algebraic, so that the defect of §1.1 does not apply? The restriction itself is sound.

## Verified sound

**Dependency check.** Output of the gate on the design README:

    candidate: DefectOfValuedFields is not in the merge order yet; checked as if placed after SkeinLasagnaModules (the intake inserts it when its design is accepted)
    depcheck: 51 roadmaps, 253 edges, 0 problem(s)

No UPWARD or CYCLE line. No supplier gap is declared (the plan's `gaps` is empty), and I found no dependency that should have been one.

**Suppliers resolved (all on main).** LocalFieldsRamificationPartII: §§1.1, 1.2, 1.3, 1.4, 1.5, 2.1–2.8, 3.2, 3.5, 4.1, 5.1–5.3 exist under those numbers; §2.7 defines `IsTameField` and `IsSeparablyTameField` without a henselian hypothesis and has the Check on the trivially valued `𝔽_p(t)`; §2.8 has `Lʰ = L·Kʰ`, `Lᵗ = L·Kᵗ`; §4.1 has continuity of roots over any valued field and the Check `x = √2`, `y = 3`; `isKrasner_of_henselianLocalRing` and `algebraicIndependent_of_valuation_independent` are named there. AxKochenErshov: Conventions (finitely ramified), Layer 1 (`[k_L : k_K]·[Γ_L : Γ_K] ≤ [L : K]`, value group of `Kᵃ`), §§2.1–2.3 (maximal, algebraically maximal, existence of maximal immediate extensions, algebraically maximal ⇒ henselian, Hahn fields), §3.5 Checks (the Artin–Schreier extension of the perfect hull of `k(t)`), §5.6. RigidAnalyticGeometry §8.2 step (iii); ClassicalAdicEtaleCohomology §5.3 (tame quotients and the Gauss valuation for an arbitrary value group); PadicallyClosedFields §§0.1–0.3 (the initial index as the index of the parts inside `Δ`); PerfectoidSpaces §§P0.3, P0.10, P0.19–P0.20; DerivedModuleAlgebra §0.4. Comparisons: PadicDifferentialEquationsAndRigidCohomology §RD.0.47, AdicCoefficientsAndComparisonsPartII §5.2a (stability, and the Check `(e, f, degree) = (2, 1, 2)` for `𝔽₂((t^{1/2}))`), EtaleCohomologyFoundations §F.0.A1, K2SymbolsBrauer §10.27, AbhyankarLemma §0.1, FunctionFieldArithmetic §3.1, EtaleDualityAndPerverseSheavesPartII §1.3.

**Library declarations opened at the pins.** Mathlib: `Ideal.ramificationIdx` (`Mathlib/RingTheory/RamificationInertia/Ramification.lean`) is defined at the pin as the length of `S_q/pS_q`, with value `0` when `q` is not prime; it is not the supremum definition, so the design's reading in §0.2 and §10.1 is the right one, and it does not include finiteness of the length (the `toNat` of an infinite length is `0`). `Ideal.sum_ramification_inertia_eq_finrank` (`.../RamificationInertia/Basic.lean`) assumes a domain `R`, `Module.Finite R S`, `Module.Flat R S` and a `Fintype` of the primes over `p`, as §2.3 and §10.1 use it. Also found under the cited names: `IsIntegralClosure.finite`, `IsIntegralClosure.isDedekindDomain`, `Algebra.IsIntegral.finite`, `Module.Flat.flat_iff_torsion_eq_bot_of_isBezout`, `Module.free_of_flat_of_isLocalRing`, `Algebra.H1Cotangent.exact_δ_mapBaseChange`, `Valued.extensionValuation`, `Valued.completable`, `Valuation.HasExtension`, `ValuationSubring.ValueGroup`, `isCyclic_tfae`, `Algebra.EssFiniteType`, `Algebra.trdeg`, `Module.Basis`, `Module.length`, `Module.FaithfullyFlat`. Tau Ceti: `TauCeti.ArtinSchreier.isGalois`, `finrank_eq`, `aut_apply_eq_add_translationHom`; `TauCeti.Henselization.algebra`, `TauCeti.Henselization.directLimitEquiv`; `TauCeti.ConvexSubgroup`; `Valuation.coarsenByUnits`; `TauCeti.ramificationIndex`; `TauCeti.Place.ramificationIdx`; `TauCeti.Ring.IsJapanese`. None missing.

**Sample verified against the texts (15 targets, 11 sources).** §0.2: CN §1 (definition, CN line 113), D23 (line 428). §0.3: K10a §1 (line 202), BCK Definition 1.1 and Proposition 3.1. §1.3: K10a (2.2), Proposition 2.8; KR23 Lemma 2.14, Corollary 2.15, Proposition 2.6; K11 Lemma 4.17. §1.4: K11 (2.1); KN (10); Kbook Lemma 11.17, Corollary 11.18; K10a Lemma 2.9. §2.3: K10b §1.1 (trivial valuations), Corollary 2.12, Lemma 2.17; Kbook Theorems 11.23, 11.27, 11.33, Corollary 11.29; K11 Theorem 3.3; RS Lemma 2.10; K16 Theorem 2.22. §2.5: K10a Lemma 3.1, Theorem 3.5, Lemma 3.7. §3.2: K10a Lemmas 2.16, 2.17, 2.18, 2.25; KR23 Lemmas 2.2, 2.3. §3.4: K10a Theorems 1.4, 1.6, 1.8, Lemma 2.11, Corollary 2.12, Lemma 6.1, Proposition 6.3. §5.5: K10a Theorems 5.1, 5.2; KN Lemma 2.9, Propositions 1.1, 1.2, Theorems 1.3, 1.4. §8.1: K10b §1.2, Lemma 2.5, Corollary 2.6, Lemma 2.8. §8.2: K10b Theorem 1.1, Corollary 1.2, Proposition 3.1, Propositions 4.5, 4.6, 4.12, 4.13, Lemmas 5.1–5.5; KK05 Theorem 3.1; K11 after Remark 3.2. §8.3: KN Theorem 1.5, Lemmas 2.15, 2.16, 2.22 (R02). §9.1: K19 Lemma 2.1, Theorems 2.2, 2.3; Kbook Theorem 11.34. §9.2: K19 Lemmas 4.1, 4.6, 4.7, Propositions 4.8, 4.9, 5.2, 5.3, Theorem 1.4, §5.2. §10.1: CN Theorem 2.1. Every locator resolves to the statement cited, except C02. The author flagged no locator as unverified. Two corrections the design makes to its sources are right: the symmetry and equality of distances in K10a Lemma 2.17(1) and KR23 Lemma 2.2(1) fail without `v(z − K) ⊆ Γ_K` (recomputed below), and the arXiv wording of K10a Lemma 2.27 fails for the roots of nonzero residue.

**Adversarial table.**

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §0.2 `ε` and Mathlib's index | `ℤ ⊂ ½ℤ`; `ℤ×ₗℤ ⊂ ½ℤ×ₗℤ`; `ℤ[1/2] ⊂ ℤ[1/2]+⅓ℤ`; trivial `Γ` | `ε = 2 = e`; `ε = 1 < e = 2`, `𝔪_V W = 𝔪_W`, length `1`; `ε = 1 < 3`, length of `W/𝔪_V W` is `1`; `ε = 1`, `W/0·W = L` of length `1` | holds; length definition agrees in each case |
| §0.2 no least positive element ⇒ `ε = 1` | halving in `Γ_K` | `0 < β ∈ Γ_K` gives `α` with `2α ≤ β`, so `2ᵏα ≤ β`, `nα ≤ nγ` for `2ᵏ ≥ n` | holds |
| §0.2 comparison with `p`-valuations | `Δ_K = ℤπ_K`, `Δ_L = ℤπ_L`, `π_K = mπ_L` | elements of `Γ_L` in `[0, π_K)`: `0, π_L, …, (m−1)π_L`; `ε = m = [Δ_L : Δ_K]` | holds |
| §0.3 Check | `ℚ_p(√p)`, bases `1, √p` and `1, 1+√p` | `v(1 − (1+√p)) = ½ > 0 = min` | first is a valuation basis, second is not |
| §1.1 prime degree bullet | `q = 3`, `e = 2`, `f = 1` | `d = 3/2`, excluded only by §1.4 | C01 |
| §1.2 Check | `𝔽_p(t, s)` over `𝔽_p(t+s, sᵖ)` | degree `p`, value group `ℤ ∋ v(t+s) = 1`, residue field `𝔽_p`: `e = f = 1`, `d = p` | holds |
| §1.4 formula | `p = 1`; Schmidt's extension | `Σ eᵢfᵢ = [L : K]`; `p = 1·1·1·p` | holds |
| §1.5 | composite with trivial `V̄`; `ℚ_p((t))`, `K(√t)` | `d = d·1`; `d = 1 = 1·1`, `e′ = 2`, `ē = 1` | holds |
| §1.6 Check | `ℚ(√2)` at `7`, `F = ℚ_7` | `[F·L : F] = 1 < 2` | hypothesis needed |
| §2.5 | `𝔽_p(t)`; `𝔽_p(t, s)` | `p = p·1`; `p² > p·1` | first inseparably defectless, second not |
| §3.2 corrected symmetry | `ℚ` at `p`, `z = √p`, `y = 0` | `v(z − c) = min(½, v(c))`, `Λ(z) = {n ≤ 0}`, `dist = 0`; `v(z − y) = ½ > 0`; `Λ(y) = ℤ` | `z ∼ y`, `y ≁ z`: source statements fail, the design's hypothesis repairs them |
| §3.1 Check | `ℤ ×ₗ ℚ`, `H = 0 × ℚ` | `H⁻` initial segment `m ≤ −1`; sum `m ≤ −2` | not idempotent; divisibility needed |
| §3.4 | `X² − 2` over `ℚ` at `7`; trivial valuation | values unbounded, never `∞`; values in `{0, ∞}` | not extremal; extremal |
| §4.1 uniqueness | `ℚ((t))` composite, `L = K(√a)` | `K̂ = K`, `L·K̂ = L`, prolongations `2` | **false: R01** |
| §5.1 Check | `X³ − X − 3` over `ℚ` at `3` | values at `±1, ±3`: `−3, −3, 21, −27`; discriminant `4 − 243 = −239`; residue roots `0, 1, 2` | irreducible, not Galois, `3` prolongations |
| §5.1 values of roots | `v(a) > 0`, `= 0`, `< 0` | one root of value `v(a)` and `p − 1` of value `0`; `0`; `v(a)/p` | holds in all characteristics |
| §5.5 Check | `𝔽_p(t, s)/𝔽_p(t, sᵖ)` | `d = p`, both completions `𝔽_p((t))`, `d_c = 1`, quotient `p = p/1` | holds |
| §5.6 Check | perfect hull of `k(t)`, `cₙ = Σ t^{−1/pⁱ}` | `(ϑ − cₙ)ᵖ − (ϑ − cₙ) = t^{−1/pⁿ}`, `v = −1/p^{n+1}` | `dist = 0⁻`, independent |
| §5.6 `dist E = H⁻` and the definition | `Γ_K/H` with least positive `π + H` | no element of `Γ_K` in `(−π/2 + H, H)`, so `(−Σ_E)⁺ ≠ H⁻` | the two forms of the definition agree |
| §7.2 Check | `𝔽_p(t^{1/p})/𝔽_p(t)`, trivial valuations | `d(Xᵖ − t) = 0`, kernel `I/I² ≅ E ≠ 0` | separability needed |
| §7.3 consequence | `V → W → Vˢ` | `H₁(Vˢ/W) = 0`, `Ω_{Vˢ/V} = 0` give `Vˢ ⊗ Ω_{W/V} = 0`; `Vˢ/W` faithfully flat | `Ω_{W/V} = 0` |
| §8.2 Check | `𝔽_p(t, sᵖ)/𝔽_p` | `trdeg 2`, `rr 1`, residue `trdeg 0` | transcendence defect; not defectless |
| §8.3 formula | `K = ℚ_p`, `L = Kᵃ`; `F = K(T)` | `[Lʰ : Kʰ] = ∞`, `d(L/K)` undefined; `d(F/K) = 1` | **R02**; Check holds |
| §8.4 Checks | `ℚ(t)(t^{1/2})`; `𝔽_p(t)(t^{1/p}, y)` trivially valued | `e = 2`; `t^{1/p} ∉ K(y′)`, `F/K(y′)` inseparable | both hypotheses needed |
| §9.1 Check | `𝔽_p(t)ʰ(s₁)`, basis `{s₁ᵖ}` | `s₁` purely inseparable over `K(s₁ᵖ)`, `K(s₁ᵖ)ʰ` separable over it | not contained; separating basis needed |
| §10.1 | trivial valuation; `Γ_K` divisible; `ℚ_p((t))`, `K(√t)` | `D = L`, `ε = e = 1`; `e = ε = 1`; `ε = 1 < 2`, Mathlib sum `1 < 2` | consistent with CN Theorem 2.1 |
| §10.3 | discrete valuation ring | `ε = e`; Japanese ⇔ defectless field | holds |

**Duplication audit.** The pinned Mathlib and Tau Ceti have no declaration for the defect, defectless or immediate extensions, the initial index or valuation bases of Krull-valued extensions (searched by object and by name); Mathlib's Krasner lemma is for normed fields and is left to LocalFieldsRamificationPartII §4.1, as the design says. Across the roadmaps on main and the open pull requests, "defectless field" occurs as a defined notion nowhere; "transcendence defect", "deeply ramified", "initial index" occur only as hypotheses or in special settings that the design compares with (§§0.2, 2.6, 7.3, 8.1). No id this roadmap cites is dropped by an open pull request, and no open pull request changes this roadmap. Ownership against the open pull requests was checked with the search over their heads.

Overlap check: read LocalFieldsRamificationPartII, AxKochenErshov, PadicallyClosedFields; nothing shared (the first owns prolongations, henselization, the tower and tame fields and mentions defect extensions only in Checks; the second owns maximal and algebraically maximal fields; the third owns the initial index of `p`-valued fields only, which §0.2 compares with).

**Completeness and organisation.** Every target has hypotheses and at least one locator; every layer ends with dependencies; every Check I evaluated is true and separates a wrong variant. The layers are the roadmap's own: K10a, the most cited source, is spread over Layers 1, 2, 3 and 5 out of its own order (its §2.3 is Layer 3, its §3 is §2.5, its §6 is §3.4, its §§4–5 are Layer 5). This is a design: there is no `Suggested.lean`, and nothing was elaborated (this lane does not elaborate).

**Headline theorems** (from the Summary): Ostrowski's formula (§1.4); the henselization criterion and "henselian defectless ⇒ algebraically maximal" (§§2.2, 2.4); Kuhlmann's characterization in characteristic `p` (§5.4); the characterization of tame fields (§6.3); the classification by distance and the theorem on deeply ramified fields (§§5.2, 5.6, 7.3); the generalized stability theorem and inertial generation (§§8.2, 8.4); finiteness of the integral closure (§10.1). Each is a target with the hypotheses of the Summary.

Downstream use: generalized stability theorem (§8.2; the plan's consumer LocalUniformization), 5 clauses: finitely generated extension of valued fields → Conventions with Mathlib `ValuationSubring` and `comap`; without transcendence defect → §8.1 with `Algebra.trdeg` and the rational rank of LocalFieldsRamificationPartII §5.3; `K` a defectless field → §2.1; `F` a defectless field → §2.1 at the given `W`; separably defectless variant with `Γ_K` cofinal in `Γ_F` → §0.1 (the map of value groups).

Downstream use: Ostrowski's defect formula (§1.4; Summary), 5 clauses: finite `L/K` → Mathlib; the prolongations `W₁, …, W_g` as a finite set → LocalFieldsRamificationPartII §1.4; `eᵢ`, `fᵢ` → §0.1; `dᵢ` → §1.1 with `Lʰ = L·Kʰ` from LocalFieldsRamificationPartII §2.8; `p` → `ringExpChar` of the residue field.

Downstream use: henselian and defectless ⇔ separable-algebraically maximal and inseparably defectless (§5.4; Summary), 5 clauses: `char K = p` → Mathlib; henselian → `HenselianLocalRing V`; defectless → §2.1; separable-algebraically maximal → §2.4; inseparably defectless → §2.1.

**Copyright.** Source independence: 52 passages compared with 11 sources (the locators of the sample and 7 further passages: the routes of §1.3 and §3.4, the Check of §1.2, the statements of §5.5, §8.3 and §9.3, the definition of extremality), none shared beyond what the mathematics forces; largest share K10a, 71 of about 265 locators; contents compared with K10a: independent. No table, figure, list of exercises or data is taken over.

Research link: Layers 8–9 are the stability theorem and henselian rationality that Knaf–Kuhlmann (2005, 2009) use for local uniformization; Layers 5–7 are the defect classification of Kuhlmann (2010) and Kuhlmann–Rzepka (2023) for deeply ramified fields; Layer 6 underlies Kuhlmann's model theory of tame fields (2016); Layer 10 is Cutkosky–Novacoski (2021) and Datta (2023). Rests on the README's consumers and on K10b §1.2, K19 §1, CN §1.

## Not verifiable

- KV14 (Kuhlmann–Vlahu) is recorded as uncertified: its Lemma 10.1, Theorems 9.1, 11.1, 14.5 and Corollary 7.7 were checked only as K19 quotes them.
- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 are uncertified: their locators (Endler72 §18, (17.5), Theorems 18.2, 18.6; Warner89 Theorems 31.21, 32.19, 32.20; and the others) were checked only through the certified papers that quote them (CN for Endler72 Theorem 18.6, K10a and KN for Warner89).
- Outside the sample I did not open CKR, T13, G68, KK09, D23 Theorem 1.2 or the body of GR03 beyond confirming that Theorem 6.3.28, Proposition 6.3.6, Theorem 6.3.20, Definition 6.6.1 and Proposition 6.6.2 exist under those numbers.
- The author's corrected version of K10a (24 February 2020), used for Lemmas 2.27 and 2.31, is not among the texts I was given; I checked the corrected statement of Lemma 2.27 by computation and did not check the corrected proof of Lemma 2.31.
- Nothing was elaborated: a design has no Lean file.

## Source issues

- **Error** in KN at Lemma 2.3: the source says the valuation of the completion of `K` extends uniquely to its compositum with a finite extension `L`; it should be unique only among extensions inducing the given valuation on `L`; affects a stated result.
- **Gap** in KN at Theorem 1.5, item 2: the source says the quotient formula holds for every algebraic extension `L` containing `K′`; it should be for those `L` that are h-finite over `K`, as in its Lemma 2.22; affects a stated result.
- **Error** in K10a at Lemma 2.17(1): the source says `z ∼ y` gives equal left cut sets and equal distances of `z` and `y`; it should assume all values `v(z − c)` lie in the value group of `K`; affects a stated result.
- **Error** in KR23 at Lemma 2.2(1): the source says `z ∼ y` gives `v(z − K) = v(y − K)`, equal distances and `y ∼ z`; it should assume `v(z − K)` lies in the value group of `K`; affects a stated result.
- **Error** in K10a at Lemma 2.27 (arXiv v1): the source says a root has the value of `a` whenever that value is nonnegative; it should say this only for the root of positive value, the others having value zero; affects a stated result.
- **Misprint** in K10a at Lemma 2.25: the source's scaling rule has the distance of `cz` on both sides; it should have the distance of `z` on the right; affects nothing.
- **Misprint** in KN at Lemma 2.10, last line of the proof: the source writes the defect for `v` as first factor of the product; it should be the defect for the coarsening `w`; affects nothing.

## For the human reviewers

- Scope/licence: Kbook is an unpublished book draft (chapter 11, version of 14 July 2011), held locally; §2.1's two bullets on perfect and on normal extensions cite it alone (README lines 373, 375).
- Licence: the author's corrected version of K10a (24 February 2020), not the published or arXiv text, is the stated basis of §5.1's Lemmas 2.27 and 2.31 (README lines 723, 740, 1624).
- Not tested: KV14 is behind a paywall; §9.2's three inputs from it (README lines 1307–1325) were read only through K19.
- Scope: LocalUniformization and AdditivePolynomialsAndWoundUnipotentGroups, named as consumer and owner, are targets on the board only, not roadmaps or packages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8289fd834a5dce2ac5342b529b014f9920e23fa1", "job": "REV-DESIGN-DefectOfValuedFields", "model": "fable", "worker": "chris-x26"} -->

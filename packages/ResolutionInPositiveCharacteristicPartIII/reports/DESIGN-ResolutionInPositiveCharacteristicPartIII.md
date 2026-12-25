# DESIGN-ResolutionInPositiveCharacteristicPartIII

## What the design covers

The design is `design/README.md` with `design/plan.json`, and the manifest `sources.toml` is updated. The README has five layers and 24 sections, plus three sections written in full for suppliers.

- **Layer 1, log valuations with values in the hyperreals (1.1–1.6).** Log valuations and the graded ring with the Abhyankar condition. Infinitesimal realisation of valuation rings, with a general clause (a) added. The scales α_R and β_R, PL and common-maximum formulas, and ultralimits.
- **Layer 2, p-bases, Cartier frames and log volume (2.1–2.4).** Orthogonal p-monomials, Cartier frames and denominators, and "Abhyankar ⇔ orthogonal p-basis", with a clause (ii′) for any value group added. Then the log-volume calculus.
- **Layer 3, formal motions, orbits and symbols (3.1–3.6).** Motions with costs, contraction and cutoffs. Shifts along a p-basis and their contraction. Words, orbit valuations and uniform orbits, the symbol height, and chains of valuations with agreement on symbols.
- **Layer 4, the finite orthogonality test (4.1–4.4).** Capped motions and finite tests. The named statement (AC)_k, defined and never asserted. The rank induction, and the finite orthogonality test given (AC).
- **Layer 5, simultaneous refinement (5.1–5.4).** Uniform cutoff and adjusted costs, frames carried back along orbits, extension data and refinements, and the refinement theorem given (AC).

Every filed statement is carried, with its filed status: T1, T2, or T1 given the named statement. §17 of the filing becomes a paragraph of the Conventions.

The organisational decisions are these.

1. **ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristicPartV are not suppliers.**
   - Neither is in `merge-order/ORDER.txt` or on content main. So ResolutionInPositiveCharacteristicPartII's vocabulary, which the filing cites, is stated here. That vocabulary is log valuations in one ultrapower of ℝ, tropical bound pairs and common-maximum formulas (its §3(d)), Cartier frames, formal motions and extension data.
   - ResolutionInPositiveCharacteristicPartII is a consumer. Its filing states cases of 3.2, 3.3(ii), 3.4(i)–(iv), 3.3(iii) with 2.4(iii), 3.6(ii) and 5.2.
2. **The four additions that ResolutionInPositiveCharacteristicPartII's filing writes cannot be cited.** That roadmap is not placed, and the additions are not on main. They become planned additions of this roadmap, in the supplier layers that can hold them:
   - LocalFieldsRamificationPartII §5.7, *the graded ring of a valuation and Gauss valuations*, at the end of Layer 5. Filed as clauses (a)–(c) of an addition to §5.3. The ids 5.5 and 5.6 of that layer are taken by its sub-sections.
   - DerivedDeRhamCohomology §0.28, *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases*, at the end of Layer 0. Filed as clauses (b), (d), (f) of an addition to §0.23. §0.27 is planned by ResolutionInPositiveCharacteristicPartV's design.
   - DefectOfValuedFields §8.5, *valuation p-bases of function fields over a perfect field*, at the end of Layer 8. Filed as the opening definition and clause (e) of an addition to §2.5. The statement rests on §8.1, so it cannot be a clause of a Layer 2 section.
   - The addition to SaturationAndQuantifierElimination §3.2, countable ordered groups in an ultrapower of ℝ, is not needed. 1.3(a) proves the embedding from Mathlib's Hahn embedding (`hahnEmbedding_isOrderedAddMonoid`), and SaturationAndQuantifierElimination §§0.4, 3.2 is kept as a comparison.
3. **The value field 𝕍 is Mathlib's `Hyperreal`.** That is the germ space of ℝ along `Filter.hyperfilter` on ℕ, which is the filing's "fixed ultrapower of ℝ along Mathlib's hyperfilter".
4. **Coarsening is written φ∘v**, where the filing writes v∘φ in diagrammatic order. The filed v∘β_R∘α_R of §13(i) is α_R∘β_R∘v here.
5. **Comparison-only citations are kept in prose, not on Needs lines.** These are LocalFieldsRamificationPartII §§5.1–5.2, SaturationAndQuantifierElimination §§0.4, 3.2, AdicSpaces §1.2, DefectOfValuedFields §0.3, PadicDifferentialEquationsAndRigidCohomology §RD.0.48 and LocalUniformization §0.2.

## Adversarial pass

The table has one row per statement, including the three supplier sections. All values were worked out by hand. "Line" is the field k(t) and n = trdeg(K/k).

| Statement | Probes | Instances and computed values | Verdict |
|---|---|---|---|
| 1.1 Log valuations | Conventions, with a computed witness; context; degenerate cases | −ord_t(t) = −1. ord_t at (1, t − 1) gives ord_t(t) = 1 > 0 = max(0, 0), so the min convention fails the max axiom and the log convention is forced. Lexicographic v on k(s, t): the coarsening φ∘v has φv(1/t) = 0 ≤ 0, while v(1/t) = (0, 1) > 0, so O_{φv} ⊋ O_v. For (c), 0 = v(c) ≤ w(c) and 0 = v(c⁻¹) ≤ −w(c) force w(c) = 0. | true |
| 1.2 Graded ring, Abhyankar | Definitions determine the object; degenerate cases; generality | gr of −ord_t on the line is k[τ^{±1}], trdeg 1 = n. For v(f) = −ord_t f(φ, t) with φ transcendental: Γ = ℤ and κ = k, so trdeg gr = 1 < 2. Trivial v: gr = K. The rank-two lexicographic valuation and its rank-one coarsening both give 2, consistent with (b). Clauses (a)–(c) are stated for fields with n finite, the only case used. | true |
| 1.3 Infinitesimal realisation | Generality, with (a) added; imported lemmas; vacuity | `hahnEmbedding_isOrderedAddMonoid` was checked at the Mathlib pin: an injective `M →+o Lex ℝ⟦FiniteArchimedeanClass M⟧`. A smaller class holds larger elements, so t^{c_i} ↦ ε^i is strictly monotone, since ε^{i+1}/ε^i = ε. Rank two: v(s) = −ε, v(t) = −ε², and v(s/t^m) = −ε + mε² < 0 for all m. O = K gives v = 0. | true; generalised in (a) |
| 1.4 Scales | Every clause; degenerate R = 0; a convention witness | β_ε(3ε + ε²) = 3ε and β_ε(ε²) = 0 for any complement. α_{ε²}(ε) > 0. At R = 0, O(0) = {0} and α_0 = β_0 = id. A projection along ℝ(1 + ε) onto a complement containing ε sends 1 ↦ −ε, so convexity is needed. In the converse for β, β(a) < β(b) implies a < b by monotonicity, so the filed route and the design's route agree. | true |
| 1.5 PL and common-maximum formulas | Self-consistency; vacuity | Negating a non-coincident pair (m, g) with m < g gives −m > −g, which would contradict (d), so the restriction is needed. min(f, h) = −max(−f, −h). For c = max(value(t), 0), c(2v) = 2c(v). On s = ∅ every pair is a tropical bound pair by weakening, so (d) is vacuous there, as it should be. | true |
| 1.6 Ultralimits | Degenerate cases; use of the hypothesis | A principal U gives w = v_{i₀}. Essentially finite type gives n finite, which 1.3(b) needs. For v_i = −(1/(i+1))·ord_t: O_w = k[t]_(t). value(t) ≤ −1/2 involves a real constant, so it is not PL in P_K. Indeed v_i(t) > −1/2 for i ≥ 2, and nothing transfers there. Sum step: m·m′·(a + b)(u) = value_u(x^{m′}y^m). | true |
| 2.1 Orthogonal p-monomials | Definitions; non-example; generality in Γ | C_e(t^m) = t^{⌊m/p⌋} for e ≡ m mod p. g = −ord_{t−1} with c_0 = 1, c_1 = −1 (−1 = (−1)^p for every p): g(1 − t) = −1 < 0 = g(1), so (t) is not orthogonal. Under −ord_{t−1}, (t − 1) has values −j, 0 ≤ j < p, in distinct classes mod p, so it is orthogonal. | true |
| 2.2 Cartier frames | Computed denominator; degenerate n = 0 | A = k[t², t³], p = 3, x = (t²), t^m = (t^j)³(t²)^e with m = 3j + 2e. m = 3 gives C_0(t³) = t ∉ A, and m = 5 gives C_1(t⁵) = t. With d = t², t^{j+2} ∈ A for j ≥ 0, and j ≥ 0 for every exponent of A. n = 0: a domain finite over k is a field, so A = K and (∅, 1) is a frame. | true |
| 2.3 Abhyankar ⇔ orthogonal p-basis | Generality, with (ii′) added; non-example; route | For v(f) = −ord_t f(φ, t): v(s) = v(t) = −1 and v(s − t) ≤ −2, so (s, t) is not orthogonal. Also (Γ : pΓ)·[κ : κ^p] = p·1 < p² = [K : K^p], so no valuation p-basis exists. On the line, (t) is orthogonal for −ord_t, which is Abhyankar. | true |
| 2.4 Log volume | Every clause, with computed values | y = (t + t^p): J = 1 + p·t^{p−1} = 1 and λ = 0. g = −ord_{t−1}, y = (t − 1): λ_g = 1. y = (t^{p+1}): J = t^p and λ = 0. The volume bound of (t) for g is 1, since g(y′) − g(y) ≤ 1 for y = (t − 1)^m·u with p ∤ m. Then (ii) at f = t − 1 gives g(C_0(f)^p) = 0 ≤ −1 + (p − 1), with equality at p = 2, so the bound is attained. | true |
| 3.1 Formal motions | Conventions (direction of costs); degenerate s = ∅; clause (c) | Taylor shift on −ord_t: σ_1(t) = 1 forces c ≤ −1. Since ord(σ_j f) ≥ ord f − j, every c ≤ −1 works. (c): from σ_j(f)·b = σ_j(a) − Σ_{t<j} σ_t(f)·σ_{j−t}(b), every term has value ≤ m(a) − jc. Cutoffs on ∅ hold vacuously. | true |
| 3.2 Shifts | Tests the T2 claim | Characteristic 3, A = k[t², t³], x = (t²): τ(t) = t − T/t + T²/t³ − …, since 1/2 = −1 and −1/8 = 1 mod 3. τ(t³) = τ(t)³ has T³-coefficient −t^{−3} ∉ A. Rescaled by d^{2p} = t^{12}: −t^{33} ∈ A. Only this coefficient was checked, so the status stays T2. | consistent; T2 as filed |
| 3.3 Contraction of shifts | A non-example without the hypothesis; computed values | g = −ord_{t−1} with the Taylor shift at c = 0: g(σ_1(t − 1)) + 0 = 0 > −1 = g(t − 1), so orthogonality is needed. Shift by t on t²: σ_1 = 2t² and σ_2 = t², both of value −2. (iii) with N = 1 and the shift by 1 at cost −1 under −ord_t gives b ≥ 0, so volume bound 0, consistent with 2.4. | true |
| 3.4 Orbit valuations | A worked example; degenerate cases; characteristic | Taylor shift on k[t] at cost c: μ(Σa_i t^i) = max{i·max(c, −1)}. For c = 0 and f = t + t²: μ(f) = 0 > −1 = m(f). For c = −2: μ = m. In characteristic 2, σ_1∘σ_1 = 2σ_2 = 0, but one-letter words already attain the maximum. With ι = ∅, μ = m. | true |
| 3.5 Symbol height | Degenerate cases; example | h(∅) = 0. Line with the Taylor shift at c = −1, N = {t}: v(t) = −1 ≤ v(1) − 1, and h({t}) = 1. If C = c were allowed, the symbols of M need not be fixed, which is why C > c is strict. | true |
| 3.6 Chains; agreement on symbols | Necessity of hypotheses; examples | ψ = evaluation at 0 on k[t]: ψ(t) = 0 but ν_1(t) = 1, and 1 > 0 = trdeg_k k, so the kernel hypothesis is needed. Agreement: u ≥ −ord_t on k[t] with u(t) = −1 gives u(Σa_i t^i) ≤ max(−i) = v(f). | true |
| 4.1 Capped motions, finite tests | Example; the mark bound | Taylor shift on k[t] at c = −1 = v(t) − v(1) passes the tests. With M = {t} and the shift by t, −1 + c ≤ −1 forces cost(v) ≤ 0. | consistent; (i) T2 as filed |
| 4.2 (AC)_k | Vacuity; necessity of the contraction hypothesis | Hypotheses are met by −ε·ord_t on the line with R = ε, which is Abhyankar, so the statement is not vacuous. Without contraction, ε·(−ord_t f(φ, t)) has values in ℤε fixed by β_ε, α_ε∘v is trivial, and v is not Abhyankar. So the hypothesis carries the content. | named statement, never asserted |
| 4.3 Abhyankar from contraction | Computed rank drop; necessity of Π | v(s) = −ε, v(t) = −ε²: W = ℚε + ℚε², dim(W ∩ O(ε²)) = 1 is minimal, so R = ε². α_{ε²}∘v then has rank 1. Rank one, −ε·ord_t: R = ε and the rank drops to 0. Π ≡ true fails the hypothesis of (ii), by 4.2's counterexample. | true; (iii) given (AC) |
| 4.4 Finite orthogonality test | Degenerate case; a consequence check | n = 0: S = ∅ and Z = {(∅, 1)}. Over an infinite k, (y) is orthogonal for −ord_{t−a} only if p ∤ ord_{t−a}(y), which holds at finitely many a, so S must exclude all but finitely many a. A cap of cost v ↦ v(t) − v(1) charges 0 at a ≠ 0, where the Taylor shift needs c ≤ −1: consistent. | true given (AC) |
| 5.1 Uniform cutoff, adjusted costs | Degenerate cases | ι = ∅: μ = m, M = L, D = 0. ι′ = ∅: μ = m, d = c, and progress holds by its first alternative. The bid argument was checked: a tight bid has equality on every letter of its word by summing the contraction inequalities, so the coefficients lie in N. | consistent; (i) T2 as filed |
| 5.2 Frames carried back | Degenerate cases | ι = ∅ gives the hypothesis back. At n = 0, (∅, 1) is adapted to every pair. | consistent; T2 as filed |
| 5.3 Extension data | Degenerate cases; self-consistency | X = ∅: vacuous. g = v refines, since the entry pair (value_v f, value_v f) is coincident. Composition (c) is 1.5(e). | true |
| 5.4 Simultaneous refinement | Degenerate cases; unused hypotheses; induction | X = ∅: Z = ∅. n = 0: Z = {(∅, 1)}. Line with no motions and M = {t}: g = v and Z = {(t, 1)}. "K essentially of finite type" and "char K = p" follow from the other hypotheses, as the filing notes, and are carried. The induction reaches r = n + 1, which excludes the height alternative. | true given (AC) |
| LocalFieldsRamificationPartII §5.7 (addition) | Computed values; the route of (d) | Line: 1 = rr 1 + trdeg 0. f(φ, t): 1 < 2. Lexicographic and its coarsening: 2 = 1 + 1. u_0 on k(X): residue field k(X), so trdeg gr = 1. (d): rr Γ = rr φΓ + rr(ker φ ∩ Γ) by exactness of ℚ ⊗ −, and §5.3 applies to the induced valuation on κ_{φv}. | true |
| DerivedDeRhamCohomology §0.28 (addition) | Computed values; perfectness | (t + t^p): J = 1. (t^p): J = 0, not a p-basis. The lift on the line is the Taylor shift. Over 𝔽_p(s), 𝔽_p(s^{1/p}) has a one-element p-basis and trdeg 0, so perfectness is needed in (c). | true |
| DefectOfValuedFields §8.5 (addition) | Computed values; perfectness | t-adic valuation on the line: (t) has values 0, …, p − 1, distinct mod p. Trivial valuation: 1, t, …, t^{p−1} is a basis of k(t) over k(t^p). For f(φ, t): e·f = p < p². Imperfect k = 𝔽_p(s), trivial valuation: {s} is a valuation p-basis with 1 ≠ 0 = n elements. | true |

## Notions moved down from later roadmaps

None of the following roadmaps is in the merge order. Each notion is stated here, and the plan records it as a gap with this roadmap as supplier.

- *Log valuations in one ultrapower of ℝ*, and *tropical bound pairs and common-maximum formulas*: ResolutionInPositiveCharacteristicPartII §3(d). They are 1.1 and 1.5 here (gap log-valuation-vocabulary).
- *Cartier frames, denominators and adapted pairs*: ResolutionInPositiveCharacteristicPartII, and the design of ResolutionInPositiveCharacteristicPartV (its 2.1). They are 2.2 here (gap cartier-frame-vocabulary).
- *Formal motions, contraction, cutoffs, words and orbit valuations*: ResolutionInPositiveCharacteristicPartII §6. They are 3.1 and 3.4 here (gap formal-motion-vocabulary).
- *Extension data and refinements*: ResolutionInPositiveCharacteristicPartII §4. They are 5.3 here (gap extension-data-vocabulary).

The design of ResolutionInPositiveCharacteristicPartV overlaps with this design in four places:

- its 2.1 (Cartier frames) with 2.2 here;
- its 2.2 (common-maximum formulas) with 1.5 here;
- its 1.3 (domination with infinitesimal values through the Hahn embedding) with 1.3 here;
- its 3.1(c) (the C_e-stable subspace) with the subspace used inside the route of 4.1(i) here.

The objects are the same. Whichever of the two roadmaps is placed first should own them, and the other should cite them. This design states the subspace only inside a route, as filed ("all but the stable subspace" of the filtration belongs to ResolutionInPositiveCharacteristicPartV).

## Proposed Part IIs and gaps

No Part II is proposed. The plan records seven gaps.

| Slug | Supplier | Section | Needed by |
|---|---|---|---|
| graded-ring-of-a-valuation | LocalFieldsRamificationPartII | Layer 5: composition and finite height (new §5.7) | 1.2, 3.5, 3.6, 4.1 |
| p-bases-jacobians-and-lifts | DerivedDeRhamCohomology | Layer 0: André–Quillen criteria and local differential algebra (new §0.28) | 2.4, 3.2, 4.1 |
| valuation-p-bases-of-function-fields | DefectOfValuedFields | Layer 8: valued function fields without transcendence defect (new §8.5) | 2.3 |
| log-valuation-vocabulary | ResolutionInPositiveCharacteristicPartIII | Layer 1 | 1.1, 1.5 |
| cartier-frame-vocabulary | ResolutionInPositiveCharacteristicPartIII | Layer 2 | 2.2 |
| formal-motion-vocabulary | ResolutionInPositiveCharacteristicPartIII | Layer 3 | 3.1, 3.4 |
| extension-data-vocabulary | ResolutionInPositiveCharacteristicPartIII | Layer 5 | 5.3 |

The three supplier sections are written in full under *Exact supplier contracts*, each with statement, routes, Checks and uses. Needs lines cite them in layer form, and their § ids appear in prose.

## Sources that could not be read

- **Not read.** OAI26lib's `Simultaneous/Extension.lean` and `Simultaneous/CartierFrame/Jacobian.lean`. The sources service refused both ("returned an unrecognised file, not a document"), as it did in the triage.
  - The statements of 2.4, 5.3 and 5.4 follow the filing.
  - The route of 2.4 is written in full and checked (adversarial table), and its status T1 does not depend on the Lean file.
  - 5.4's route is the filed one, checked step by step.
- **Not fetched.** `Simultaneous/OrbitCutoff/{Window, Shortening, WindowRealization}.lean`, which 5.1(i) takes by statement, as filed (T2).
- **No request filed.** No needs-references request is filed:
  - the work is in the manifest under the certified key OAI26lib, and 41 of its files were read;
  - the two refused files are a format refusal at the same host and commit, not a missing work;
  - nothing in the design guesses their contents.

  The design of ResolutionInPositiveCharacteristicPartV made the same decision.

## Dependency check

```
candidate: ResolutionInPositiveCharacteristicPartIII is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 236 edges, 0 problem(s)
```

No UPWARD and no CYCLE.

## Section check

```
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Further checks:

- `signs` on the README reports 0 problems.
- `sources check` on the manifest reports 0 problems.
- `roadmaps resolve` (main at 73c82ec and 415 open roadmap pull requests) lists as found nowhere only the three planned additions: LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.28 and DefectOfValuedFields §8.5. It lists no Lean names as found nowhere.

## Filed text

"Part II", "Part IV" and "Part V" below are ResolutionInPositiveCharacteristicPartII, PartIV and PartV. "Part I" is ResolutionInPositiveCharacteristic.

| Filed | Here | Disposition |
|---|---|---|
| Scope | Summary; How to read the build; Downstream consumers | reworded |
| Statuses and sources | Conventions, Statuses; Downstream consumers (Part II §6 cases) | reworded. The status words are defined here rather than by citing Part I's preamble. |
| Conventions | Conventions | reworded. 𝕍 is Mathlib's ℝ*, coarsening is written φ∘v, and the universe clauses are the filed ones. |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | corrected. Part II's four additions are not citable (unplaced). Three become planned additions, LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.28 and DefectOfValuedFields §8.5, recorded as gaps. The SaturationAndQuantifierElimination §3.2 addition is NOT CARRIED, being replaced by 1.3(a) from Mathlib. "Completed/AdicSpaces §1.2" is cited as AdicSpaces §1.2. |
| Notation | Conventions, Reading the library | same |
| §1(a) value field | Conventions, The value field | reworded (Mathlib `Hyperreal`, the same ultrapower) |
| §1(b) log valuations | 1.1 | reworded; clauses (b)–(d) added |
| §1(c) graded ring, Abhyankar | 1.2 | moved. The graded ring is in LocalFieldsRamificationPartII §5.7 (planned); Abhyankar and (a)–(c) are here. |
| §1 Statement | 1.3(b) | same, with the more general 1.3(a) added beside it |
| §1 Route | 1.3 Route | corrected. The Hahn embedding replaces Part II's SaturationAndQuantifierElimination addition, and SaturationAndQuantifierElimination §§0.4, 3.2 is cited as a comparison. |
| §1 Check | 1.3 Checks; 1.2 Checks | same |
| §2 | 1.4 | reworded; LocalFieldsRamificationPartII §§5.1–5.2 cited as a comparison |
| §3(a) | 1.5 (PL, (a), (b)) | reworded |
| §3(b) | 1.5 (tropical bound pairs, (c)–(e)) | reworded. The filing's "joint bounds" and "common maxima" are called tropical bound pairs and common-maximum formulas, Part II's names. |
| §4 | 1.6 | same; AdicSpaces §1.2 cited as a comparison |
| §5(a) | 2.1 | reworded. Part II's DerivedDeRhamCohomology addition is replaced by DerivedDeRhamCohomology §0.23 and Tau Ceti `TauCeti.IsPBasis`. DefectOfValuedFields §0.3 and PadicDifferentialEquationsAndRigidCohomology §RD.0.48 are cited as comparisons. |
| §5(b) | 2.2 | same |
| §5 Statement (i) | 2.2(i) | same |
| §5 Statement (ii) | 2.3(ii), with (ii′) added | moved. The route goes through DefectOfValuedFields §8.5 (planned) in place of Part II's §2.5 addition. |
| §5 Check | 2.2 Checks | same |
| §6 | 2.4 | same. The dual derivations are Tau Ceti `TauCeti.IsPBasis.coordDerivation`, and the Jacobian criterion is DerivedDeRhamCohomology §0.28(a). |
| §7(a)–(c) | 3.1 | reworded; clause (c) is drawn out of the filed §8 route |
| §7 Statement (i) | 3.2(i)–(iii) | same. The lift is DerivedDeRhamCohomology §0.28(b), and transcendence is §0.28(c). |
| §7 Statement (ii), (iii) | 3.3(ii), (iii) | same |
| §8(a)–(c) | 3.4 definitions and (a) | same |
| §8 Statement (i)–(iv) | 3.4(i)–(iv) | same |
| §9 | 3.5 | same |
| §10(i), (ii) | 3.6(i), (ii) | same |
| §11 Definition | 4.1 | same |
| §11 Statement (i), (ii) | 4.1(i), (ii), with (o) drawn out of the §13 route | same. The Gauss valuation is LocalFieldsRamificationPartII §5.7(e), and the transcendence basis is DerivedDeRhamCohomology §0.28(c). |
| §12 | 4.2 | same (named statement, never asserted; the library's route for orientation) |
| §13(i)–(iii) | 4.3(i)–(iii) | same (α_R∘β_R∘v for the filed v∘β_R∘α_R); LocalUniformization §0.2 cited as a comparison |
| §14 | 4.4 | same |
| §15(i), (ii) | 5.1(i), (ii) | same |
| §16 | 5.2 | same |
| §17(a)–(c) | Conventions, Where the characteristic and perfectness enter | moved (remark) |
| §18 Definitions | 5.3 | same; (b), (c) drawn out of the filed route |
| §18 Statement | 5.4 | same |
| §18 Check, Route | 5.4 Checks, Route | same |
| Not in this entry | Scope and ownership, Elsewhere | same |
| Why it matters | Summary; Downstream consumers | reworded |
| Known sources | References; `sources.toml` | reworded |

## Beyond the filed text

- 1.3(a): every linearly ordered abelian group of finite rational rank embeds in 𝕍 with infinitesimal nonzero values. This is the general statement behind 1.3(b), and it is added beside the filed one.
- 2.3(ii′): the criterion for any value group. The filing notes that the library states it so.
- 1.1(b)–(d), 1.2(a)–(c), 2.2(ii), 2.4(o), 3.1(a)–(d), 4.1(o) and 5.3(b)–(c) are small facts that the filed routes use, stated as clauses.
- The three supplier sections are written in full, each with routes and Checks.
- Many Checks are added: the orbit valuation of the Taylor shift, the rescaling coefficient in characteristic 3, the rank-two scale, the exclusion consequence of 4.4, and the attained bound of 2.4(ii) at p = 2.

## Doubts about the filed text

1. **Placement of the valuation p-basis addition.** The filing puts it in DefectOfValuedFields §2.5. Its clause (e) rests on §8.1, which lies in Layer 8, so as a clause of §2.5 it would point upward inside DefectOfValuedFields. The design plans it as §8.5.
2. **A taken id.** Part II's triage planned LocalFieldsRamificationPartII §5.5 for the graded ring. That id is a sub-section of that roadmap's Layer 5 ("5.5 Tame extensions and composition"). The design uses §5.7, and Part II will need to cite that.
3. **The §1 route.** The countability argument through SaturationAndQuantifierElimination is correct but is more than needed; Mathlib's Hahn embedding gives the embedding directly.
4. **The §12 status.** The filing says (AC)_k is a closed term in the import closure of the library's affine resolution module. The declaration was read: it is a theorem with a tactic proof, and its file contains no `sorry`. The import closure was not traced here. The status is carried as filed.
5. **Coarsening notation.** The filed notation v∘φ reverses the usual order of composition. Only the notation is changed.

## Ownership check against open pull requests

- `roadmaps resolve` checked the README against main and 415 open roadmap pull requests. Only the three planned additions are unresolved.
- `roadmaps grep` (main and open pull requests) found no owner of the following.
  - The graded ring of a valuation: the "principal symbol" hits are symbols of differential operators.
  - Γ-valued Gauss valuations with a weight: LocalFieldsRamificationPartII §4.1 and AdicSpacesPartII and AdicEtaleGeometry mention Gauss valuations only in passing or in examples.
  - Valuation p-bases beyond PadicDifferentialEquationsAndRigidCohomology §RD.0.48, which is norm-based, so height one.
  - The Jacobian criterion for p-bases, Hasse–Schmidt lifts along p-bases, and p-bases as separating transcendence bases.
- Searches run while reading the inputs found no owner of formal motions, orbit valuations, symbol heights, ultralimits of valuations, tropical bound pairs, capped motions or log volume of p-bases. "Cartier frame" appears only in GaussManinAndKatzPCurvature, a different notion.

## Suspicious untrusted text

None. The filed text, the triage and the fetched library files contain no instructions addressed to the worker.

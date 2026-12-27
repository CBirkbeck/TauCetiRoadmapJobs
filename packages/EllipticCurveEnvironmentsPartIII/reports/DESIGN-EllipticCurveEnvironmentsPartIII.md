# DESIGN-EllipticCurveEnvironmentsPartIII

Design of `packages/EllipticCurveEnvironmentsPartIII/design/README.md` and `design/plan.json`, with
`packages/EllipticCurveEnvironmentsPartIII/sources.toml` updated (cited_for keyed by README ids, the
OAI26BSD locator of §3.2.2 widened to pp. 26–27, version notes shortened). No source was missing and
no `needs-references.toml` was written.

## What the design covers

A Part II of EllipticCurveEnvironments (`parent` in plan.json), in four layers with the filed numbering
(minor id = filed §, as the triage's C1 and Part IV's triage table fix):

- Layer 1, local analysis at a place: 1.1 the local parameter x/y and the separation of torsion
  (filed §1); 1.1a its form over every field with a nonarchimedean absolute value (triage G1); 1.2
  sampling (§2); 1.3 values between two bounds, the rim, the Schwarz lemma (§3); 1.4 coefficients
  (§4).
- Layer 2, jobs, heights and fields: 2.5 relief and allowances (§5); 2.6 coins (§6); 2.7 heights of
  seed points (§7); 2.8 the field of coefficients of a job (§8); 2.9 fields fixed by subgroups of
  finite index (§9).
- Layer 3, Weierstrass curves in Mathlib's sense: 3.10–3.14 (§§10–14), with 3.14(f) (triage G2).
  3.10, 3.11, 3.13 and 3.14(a)–(d) are the collection's forms of cited Mathlib/Tau Ceti declarations
  and of EllipticCurveEnvironments §3.9; 3.12's chord predicate and 3.14(e) are this roadmap's own.
- Layer 4: 4.15 arithmetic notions and the local factor (§15, citations plus one definition, triage
  C4); 4.16 local factors (§16) with 4.16(c) (G3); 4.17 short models and environments (§17) with
  4.17(d) (G4).
- "Relation to the manuscripts" (filed §18), eight differences rewritten.

plan.json: 21 targets (18 README sections plus the clause targets 3.14f, 4.16c, 4.17d), 42 tests,
0 gaps; `validate_plan` returns `[]`; `design_summary`: "4 layers, 18 targets, 42 tests, 0 gaps".

## Suppliers and how they are cited

| Supplier | State | Ids cited | Form |
| --- | --- | --- | --- |
| EllipticCurveEnvironments (Part I) | content PR #9292, ORDER line 93 | §§1.1, 1.3, 2.5–2.7, 3.8–3.10, 4.11–4.14 | signed on Needs and in Dependencies |
| EllipticCurveEnvironmentsPartII | triage only (design job state "available"), not in ORDER | §§1.1, 1.3, 1.6, 2.7, 2.7a, 2.8, 3.11, 4.14, 4.15 (its triage's C1 ids) | named pointer on Needs; signed per section in Dependencies; Conventions bullet |
| LocalDifferentsThroughEmbeddings | design submitted (jobs PR #47447, head 8c82c94), not in ORDER | §§1.1(d)–(e), 1.2(b)–(c), 4.10 (ids confirmed in the submitted design README) | as Part II |
| RankAndOrderOfVanishing | content PR #7620, ORDER line 61 | §§2.1, 2.2, 5.1–5.3 | signed |
| ZerosOfEllipticLFunctions | content PR #7622, ORDER line 618 | §§1.3, 2.1, 2.2 | signed |
| EllipticCurves | main | §4.1, Layers 3 and 8 (§§1.10, 4.2 compared) | signed |
| DeligneWeightsAndPurity | main; §0.20 only at the head of #9167 | §0.20(vii) in the route of 2.9(a) and the contracts | prose only (see below) |

The pointer form for Part II and LocalDifferentsThroughEmbeddings follows the practice that passes the
section check for roadmaps with no content PR (accepted in other designs of these families). Their
numbering: Part II's filed §N is its triage's k.N (1.1–1.6, 2.7, 2.7a, 2.8, 3.9–3.13, 4.14–4.15);
LocalDifferentsThroughEmbeddings' filed §N is 1.1–1.2, 2.3–2.4, 3.5–3.9, 4.10–4.12, the same in its
submitted design. `depgraph.supplier_edges` keeps both roadmaps as suppliers (edges from the
Conventions bullet, the Needs pointers and the Dependencies paragraphs), and no consumer appears among
the edges (checked with the consumers and TateShafarevichFiniteness added to `known`).

*Only an open revision defines:* DeligneWeightsAndPurity §0.20 (clause (vii), the fixed field of the
automorphisms of an algebraically closed field over a subfield) is added to DeligneWeightsAndPurity by
GlobalAndLocalRegisters' pull request #9167. The filed citation "GlobalAndLocalRegisters Part I §1,
item (vii) added to DeligneWeightsAndPurity §0.5" follows that text to where it now is. It is named
only in the route of 2.9(a) and in the contracts; the *Needs:* line of 2.9 carries the Tau Ceti
declaration that states the characteristic-0 case (`TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`,
triage C3) and LocalDifferentsThroughEmbeddings §1.1(d)–(e). No section of this roadmap waits on #9167.

## Notions moved down, proposed Part IIs, gaps

- Moved down from later roadmaps: none. Part II and LocalDifferentsThroughEmbeddings are not in the
  merge order; the brief's design-stage placement puts each roadmap after its last supplier, and the
  intake inserts Part II and LocalDifferentsThroughEmbeddings (both family suppliers of this part, by
  the filed text) when their designs are accepted. Planning their statements here would duplicate two
  designs in progress; the filed text cites them throughout.
- Proposed Part IIs: none.
- Gaps: none. 1.1a is stated here, not as an addition: it is the family's disc function ρ (Part II
  §2.7a states its ultrametric law in the same generality) and its consumers are family roadmaps.
  3.14(e) (0 < #W(K) ≤ 2#K + 1) is a filed statement of this part ("it adds no statement to another
  roadmap"); EllipticCurves Layer 3 has the sharper Hasse bound for elliptic W only. 4.16(c) sits next
  to the filed 4.16(a), whose objects (lp_E, den_E for every Weierstrass curve) are this roadmap's.

## Ownership against open work

Searched by object with `roadmaps grep` over the open heads and main: the point bound 2q + 1 for all
Weierstrass curves, nonvanishing of local factors on Re s ≥ 1 or > 1/2, the parameter x/y with exact
constants, Schwarz lemmas for theta sections. No owner other than this family (hits were unrelated:
NearbyCyclesAndCentralSheaves "2q + 1 points" of a local model, mega-PR noise). RankAndOrderOfVanishing
§2.1 states the nonvanishing on Re s > 3/2 for elliptic E only, inside its Euler product (Compare line
of 4.16). The triage report's board census stands (EllipticCurveTorsorPoints I, III–V, ArcsAndDiscs I
are consumers); new consumers since the triage: EllipticCurveEnvironmentsPartIV (triage: 1.1(d), 1.3(a),
3.10) and EllipticJetMatrixKits (triage: 1.1(d), (e)). `roadmaps overlaps` has nothing for a name not
yet on main or in a PR.

## Library declarations checked

Every backticked Mathlib and Tau Ceti name in the README (97 names) was found as a declaration at the
pins (Mathlib 9a422c5, Tau Ceti f98bd9c) by a scan of the pinned sources (`roadmaps resolve` did not
check them on this host). Statements read in their files: Tau Ceti MinimalModel/Basic.lean
(`isMinimal_of_exp_neg_twelve_lt_valuation_Δ` line 183, `isMinimal_baseChange_of_isUnit_Δ_or_isUnit_c₄`
211, `exists_smul_eq_minimal` 240, `valuation_Δ_eq_of_isMinimal_smul` 301,
`VariableChange.exists_baseChange_eq_and_smul_integralModel_eq_of_isMinimal_smul` 463,
`exists_smul_reduction_eq_of_isMinimal_smul` 479); Affine/Point/VariableChange.lean
(`equivVariableChange` 139, `addEquivVariableChange` 208, `pointEquivVariableChange` 257,
`map_pointEquivVariableChange` 301); Affine/Formula/VariableChange.lean (`variableChange_equation` 145,
`variableChange_nonsingular` 206: no ellipticity); Affine/Point/MapAlong.lean (mapAlong family);
Affine/FinitePoint.lean (`finite_point`, any finite ring); PointCount.lean (`variableChange_pointCount`
123, singular curves included); LocalPolynomial.lean (194, 205); MinimalModel/GoodPrimes.lean
(`HasGoodReductionAt` 66, `hasGoodReductionAt_smul` 77, `hasGoodReductionAt_baseChange_of_not_dvd` 162);
FrobeniusAngle.lean (`frobeniusAngle` 75, `cos_frobeniusAngle` 98, `map_localPolynomial_eq_mul` 127);
MinimalPairModel.lean (`exists_minimalPairModel` 341, C•W_ℚ = E, so c = C⁻¹); ShortWeierstrass.lean
(`shortCurve` 110, the IsShortNF instance 134); HasseBound.lean (83); FormalGroup/Point/Depth.lean
(`formalPointFiltration` 70, over the completion of a Dedekind domain at a height-one prime);
TateAlgebra/MaximumModulus.lean (`MvPowerSeries.exists_norm_restrictedEval₂_eq_norm` 129, the
declaration RestrictedPowerSeries §2.4 names); Padics/Complex/Basic.lean (`denselyNormedField` 231).
Mathlib: `WeierstrassCurve.localPolynomial` (LFunction.lean 43: minimal model over the DVR, good /
split / nonsplit / other), `WeierstrassCurve.Δ_of_isShortNF` (NormalForms.lean 216),
`NormedField.exists_lt_norm_lt` (Analysis/Normed/Field/Basic.lean 295), `Module.le_rank_iff`,
`PadicInt.residueField`, `Complex.card_rootsOfUnity`, `FixedPoints.finrank_eq_card`,
`IsGalois.of_fixed_field`, `Subgroup.index_ker`, `Subgroup.relIndex_mul_index`.

Library files of the collection read (sources cache, commit 25d68c0; witness lines are
`OAI26lib line N` of each file's extraction): EC/Parameter (param_key line 19, param_add 65,
rho_exact 95, rho_exact_deep 125, rho_tors 139), EC/Sampling (avoidance 24, sample_bound 38, grid_max
90, packing 107, vanish_bound 130, pair_unit 147, Flat 165, fills 180), EC/DiskMax (exists_between 23
and 42, rim 56, rim_neBot 68, schwarz 137, ell_lipschitz 165), EC/Coefficient (cauchy 32, coeff_bound
174, mon_bound 187), EC/Relief, EC/Coin, EC/Height, EC/SmallSeed, EC/CoeffField, EC/Fix (arithmetic 64,
kill 104, radicals 117), EC/Standard, HW/Variable (ns needs [E.IsElliptic], line 103), HW/Reduction
(iso_lift and reduction_card with IsUnit 2, IsUnit 3, lines 42 and 85; point_card_bound 117), HW/Local
(den_ne 55, Nice 99), HW/Model (exists_short 32, eventually_lp 66, exists_env 87), Reef/Pt (Chord 118,
eq_of_x 146 from the first chord equation), Reef/Transport, RankCircuits/Arithmetic.lean (pointRank
24, localFactor 30). Every filed statement matches its declaration; the filed hypotheses (2 and 3
units in §14(b)–(c), "E elliptic" in §§11, 13(b)–(c)) are the Lean's.

## Adversarial pass

Values computed by exact rational arithmetic in two scratch scripts, or by hand.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Key identity of 1.1/1.1a | 2000 random integer tuples (x, u, X, m, τ, a, b); y² = x³ + 17 at P = (−2, 3), Q = (−1, 4) | polynomial identity holds in all 2000; m = 1, τ = 5, P + Q = (4, −9), both sides −51; t-sum −17/36 = −(−51)/(3·4·(−9)) | true | Check added |
| 1.1(a) |Q = 2(3, 5) = (129/100, −383/1000) on y² = x³ − 2, over 2 and 5; same point archimedean | v₂(x) = v₅(x) = −2, v(y) = −3, v(x/y) = 1: ρ = |t| = 1/2, 1/5; archimedean |t| ≈ 3.37 vs 0.88 | true over primes; fails archimedean as stated | witness + negative Check |
| 1.1(b) | P, Q, P + Q = 0 cases; general route | trivial cases give 0 ≤ r⁵; general: |m| ≤ r²|τ|, |τ| ≥ r⁻³, quotient ≤ r⁵ | true | none |
| 1.1(c) | n = 0, induction | n = 0: |0 − t(0)| = 0 ≤ ρ⁵ | true | none |
| 1.1(d) | 4Q over 2 and 5; n = 0; |n| = 1 | v₂(x(4Q)) = −4: ρ = 1/4 = |2|·1/2; v₅ = −2: ρ = 1/5 = 1·1/5; n = 0 hypothesis ρ⁴ < 0 impossible | true; wrong scalings give 1/2 and 1 | Check |
| 1.1(e) | |n|_w = 1, P of order n | ρ < 1 would give ρ(P) = ρ(0) = 0 | true | none |
| 1.1(f) / 1.1a(f) | char K = p (|p| = 0); ℚ_p; n prime to p | |p| = 0: first clause vacuous, second 0 ≤ ρ⁴; Bézout 1 = αn + βp gives |n| = 1 when |p| < 1 | true | 1.1a(f) hypothesis "char 0, residue char p" (triage) replaced by "|p| < 1", which covers char p too (see Doubts/Beyond) |
| 1.1(g) | archimedean: G₂ point [(1/2, 0)], n = 2 | 2·|P| = 1 ≥ 1 (EllipticCurveEnvironments §1.1(b) Check) | true | citation of the action fixed to EllipticCurveEnvironments §3.10(c) (a theta model, not a base) |
| 1.1a | |b| > 1: ℚ_p, y² = x³ + p⁻⁶, x = 1/p | y² = p⁻⁶(1 + p³), |y| = p³, |t| = p⁻² ≠ ρ = p^(−1/2) | hypothesis |a|, |b| ≤ 1 needed | negative Check |
| 1.1a junk t at y = 0 | point (x₀, 0), |x₀| ≤ 1 | ρ = 1, so (a)–(c) never read t there | consistent | Check |
| 1.2(a) | K = I, P_i = X_i | every δ(X_i − P_i) = 0 | #K < #I needed | Check |
| 1.2(b) | d ≤ 0 (B = R, one sample) | d⁺ = 0, B = R | consistent with f = f(0)φ(z, ·)² | Check |
| 1.2(c) | n = 1, d ≤ 0 | G₁ = {0}, W(0, z, x) = 1, |f| constant | bound attained | Check |
| 1.2(d) | archimedean k = n + 1; over p prime q > max(n, p) | n < (n + 1)², ρ = 1 on G_q ∖ 0, loss = 1 | true | none |
| 1.2(e) | ψ_a/σ(a) with δ([a]) = 1 | ratio δ([x] + [a])/δ([a]) ≤ 1, equality at X_i | true | none |
| 1.3(a) | archimedean and ℂ_p; a ≤ 0; b = 1 | NormedField.exists_lt_norm_lt needs 0 ≤ r₁ < r₂; pick b⁻² < |z| < a⁻² | true | route via Mathlib/Tau Ceti densely normed fields (C3) |
| rim | r > 1 | {a < ρ < r} empty for 1 ≤ a < r: rim = ⊥ | r ≤ 1 needed | Check |
| 1.3(b) | f = σ, d = 1, z = 0 | |σ|/W = δ = ρ: bound with B = r attained | true | Check |
| 1.3(c) | Lipschitz bound | |g(X + Q) − g(Q)| ≤ max(B, B) = B (ultrametric) | true at a standard place only | none |
| 1.4(a) | f = 1 + X, x = 1 over ℂ; x = −1; p₀ = p₁ = 0; s = ∅; x = 0 | max 2 ≥ 1; f(−1) = 0 < |c₀| = 1; sum ≡ 0, |c₀| = 1; vacuous; |c_i 0^(p_i)| = |f(0)| for p_i = 0 | true; circle and injectivity needed | Checks |
| 1.4(b) | d = 0 | I₀ = {0}, m = 1, W = 1: |c₀| ≤ A ⇒ |c₀| ≤ s²A | consistent | Check |
| 1.4(b) route | |y| ≥ 1 when |x| > s⁴ | archimedean: 1 + s + s|x| ≤ 3s|x| ≤ s⁸|x| (s ≥ 2, s⁷ ≥ 128) < |x|³; over p: s|x| < |x|³ | true | none |
| 2.5 | p ∉ 𝔅; 1/2 | primes outside 𝔅 are ≥ 11, so 2 ∈ 𝔅; |1/p|_w = p > A_w(t) = 1 | consistent | Checks |
| 2.6 numbers | ℓ = 11, k = 100; k = 99 | log d ≈ 239.8 ≤ 10⁴; log N ≈ 7676.7 ≤ 10⁶; 100·99³ > 99⁴ | k ≥ 100 needed for coin^100 ≤ A(k⁴) | Checks |
| 2.6 bounds | slope, ζ, x, y, ψ chains | |m| ≤ s²coin² ≤ coin⁴; |N||ζ| ≤ coin⁵, |ζ| ≤ coin⁶; |x| ≤ coin·coin⁴; |y| ≤ coin⁵·coin⁶ | true | none |
| 2.7 | v = C·e₁ vs 2C·e₁; Γ₀ | |ν(P)| ∈ [0, 2C] vs [C, 3C]; Γ₀ = T² | 2C and n ≥ 1 needed | Checks |
| 2.8 | d = 5, weights 0, 2, 3, 4, 5 | (d − i) + 2a(i) + 3b(i) = 5 each | exponent d, not i | Check |
| 2.9(a) | ℚ(i); ℚ(2^(1/3)) | index 2, Galois; index 3, not stable, not Galois | stability needed for Galois | Checks |
| 2.9(d) | [G : H] infinite | product reads 0; trivial subgroup witnesses | as filed (Mathlib convention) | Check |
| 2.9(e) | H = G, n = 2, x = √2; x = 0 | index 2 | 1·2; g = 1 gives (0/0)² = 0 ≠ 1 in Mathlib, forcing x ≠ 0 | true | Check |
| 3.10 | y² = x³ + 1 over 𝔽₅ and 𝔽₃ | Δ = −432; six points over 𝔽₅; over 𝔽₃ (2, 0) is a singular solution | smoothness needed in (b) | smoothness now scopes (b) and (c), Checks |
| 3.11 | c = (2, 0, 0, 0), y² = x³ − 16x + 16 | c·E: a₄ = −1, a₆ = 1/4; (0, 1/2) ↦ (0, 4) on E; reversed formula gives (0, 1/16), not on E | direction pinned | Check |
| 3.12 | chord on y² = x³ + 17; tangent | both chord equations 7 = 7; (x(P) − x(Q))(x(P) − x(P+Q)) = 6 = 12 − 6 | true | route corrected: x(P) = x(Q) ⇒ P = Q comes from the first equation (Lean Chord.eq_of_x), P + Q ≠ 0 from the gradient clause |
| 3.13 | ℚ → ℂ, conjugation | (−2^(1/3), i) not in image; conj gives its negative; inverse of scale 2 sends (0, 4) to (0, 1/2) | true | Checks |
| 3.14(a)–(c), (f) | v(Δ) under u = ϖ⁻¹; y² = x³ + p over ℤ_p | Δ ×ϖ¹²; v_p(−432p²) = 2 for p ≥ 5 | true; Tau Ceti needs no 2, 3 | (f) added (G2) |
| 3.14(e) | all Weierstrass curves over 𝔽₂, 𝔽₃, 𝔽₅ (5⁵ curves); y² = x³ over 𝔽₅ | 0 < # ≤ 2q + 1 in every case; maxima 5, 7, 10; y² + y = x³ + x (𝔽₂) and y² = x³ + 2x + 1 (𝔽₃) attain 2q + 1, both elliptic; y² = x³ over 𝔽₅: 5 points | true, sharp for q = 2, 3 | Checks |
| 4.15 | y² = x³ + 1 at 5, 7, 11, 13 | # = 6, 12, 12, 12; a = 0, −4, 0, 2; L₇(1) = 7/12 | consistent with Part I's tr(5) = 0, tr(7) = −4 | Check |
| 4.16(a) | real and complex z, |z| ≤ 1/p, |a| ≤ p | real: 1 − ax + px² ≥ px²; complex: 1 = p|z|² > p|z|² contradiction | true | none |
| 4.16(c) | den(5, s) = 1 + 5·5^(−2s) | zero at s = 1/2 + iπ/(2 log 5) (|value| ≈ 1e−16) | 1/2 sharp | Check |
| nice (4.16(b)) | p = 5, s = 1; variant without p | 6/5 vs 26/25 | normalisation pinned | Check, Conventions witness |
| 4.17(b), (d) | y² = x³ + 1, c = id | lp(3) = 1 ≠ 1 − X + 3X² (tr_W(3) = 1); Δ = −2⁴·3³, only 2, 3 can fail | exceptional set needed; (d) explicit | Checks, (d) added (G4) |
| 4.17(c) | r = 0; integrality | r = 0 ≤ rk always, no untwistedness asked; 2√p cos α_p integral only through matching | true | Checks |

Context (item 2 of the pass): each Layer 1–2 statement carries its place hypothesis in the sentence
(over a prime, standard, or every place); 1.3's standing hypotheses are now said to apply to (b) and
(c) only, since (a) is at every place. Generality (item 3): 1.1a is the general form of 1.1; 3.14(f),
4.16(c), 4.17(d) the general forms of 3.14(b)–(c), 4.16(a), 4.17(b); the filed statements stay beside
them. 1.4(a) holds at every place of ℂ; its nonarchimedean general form over complete ultrametric fields
is RestrictedPowerSeries §2.4 (compared), so no general target is added here.

## Filed text

| Filed § | Where | Row |
| --- | --- | --- |
| Statement or topic, Scope paragraph | Summary, Conventions (numbering), Scope and ownership | reworded |
| Statuses paragraph (T1, T2) | Conventions, "Sources and statuses" | reworded (T2 is defined in the filing and used by no section; not carried as a status) |
| Notation and conventions | Conventions, "Points, places and the metric" and "Words with other meanings" | reworded |
| §1 | 1.1 (route of (a)–(f) given at 1.1a, which states them over every nonarchimedean field) | same, reworded; Remark → Compare line |
| §2 | 1.2 | same, reworded |
| §3 | 1.3 | same; (a) cited: Mathlib `NormedField.exists_lt_norm_lt` with Tau Ceti `PadicComplex.denselyNormedField` (C3), the filed root-of-unity argument kept as a Check |
| §4 | 1.4 | same; the LinearFormsInLogarithms §1.4 comparison carried as mathematics without the name (Cauchy's inequality with Mathlib's maximum modulus principle), the name being on the brief's never-cite list; RestrictedPowerSeries §§1.2, 2.4 kept |
| §5 | 2.5 | same |
| §6 | 2.6 | same |
| §7 | 2.7 | same |
| §8 | 2.8 | same |
| §9 | 2.9 | same; the citation "GlobalAndLocalRegisters Part I §1, item (vii) added to DeligneWeightsAndPurity §0.5" followed to DeligneWeightsAndPurity §0.20(vii), where GlobalAndLocalRegisters' pull request now places it, named in the route; "LocalDifferentsThroughEmbeddings §1(d)–(e), §2(b)–(c)" → §1.1(d)–(e), §1.2(b)–(c) |
| §10 | 3.10 | cited: EllipticCurveEnvironments §3.9(c), (e) (its comparison with Mathlib's point group, at G = W(F) and π the identity), Mathlib `WeierstrassCurve.Δ_of_isShortNF`, Tau Ceti `WeierstrassCurve.shortCurve`, `WeierstrassCurve.Affine.finite_point` |
| §11 | 3.11 | cited: Tau Ceti `WeierstrassCurve.Affine.variableChange_equation`, `variableChange_nonsingular`, `Point.equivVariableChange`, `Point.equivVariableChange_some`, `Point.addEquivVariableChange` (as filed; these need no ellipticity) |
| §12 | 3.12 | same; the formulas cited to Mathlib's point group |
| §13 | 3.13 | cited: Tau Ceti mapAlong family and `WeierstrassCurve.pointEquivVariableChange` with its naturality |
| §14 | 3.14 | (a)–(d) cited: Tau Ceti MinimalModel/Basic.lean, `variableChange_pointCount`, `mapAlongAddEquiv`; (e) same |
| §15 | 4.15 | (a), (b), (d) cited: RankAndOrderOfVanishing Conventions and §§2.1, 2.2, 5.1–5.3, ZerosOfEllipticLFunctions §§1.3, 2.1, 2.2, Mathlib `WeierstrassCurve.localPolynomial`, `Module.rank`; (c) the local factor, same. The filed reading "for every Weierstrass curve over ℚ" is carried as a sentence of (d); the predicates are not restated (no section uses them) |
| §16 | 4.16(a), (b) | same |
| §17 | 4.17(a)–(c) | (a) cited: Tau Ceti `WeierstrassCurve.exists_minimalPairModel` (EllipticCurves Layer 8); (b), (c) same; Remark carried after the Needs line |
| §18 | Relation to the manuscripts | reworded, with printed pages (§3.2.2 pp. 26–27 for the Cauchy/Nullstellensatz line, read at p. 27) |
| Why it matters | Summary first two sentences | reworded (end goal: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) |
| Known sources | References, sources.toml | same keys |

Every Part I citation "Part I §n(x)" became "EllipticCurveEnvironments §k.n(x)"; every Part II citation
"Part II §n(x)" became "EllipticCurveEnvironmentsPartII §k.n(x)"; LocalDifferentsThroughEmbeddings §10
became §4.10. No filed citation was re-pointed to another roadmap.

## Beyond the filed text

- 1.1a (triage G1): the local parameter estimates on Mathlib's points of y² = x³ + ax + b over every
  field with a nonarchimedean absolute value and |a|, |b| ≤ 1; (f) with the hypothesis |p| < 1 (the
  triage wrote "characteristic 0 and residue characteristic p", which |p| < 1 contains, and which
  excludes the characteristic-p case where (f) also holds, vacuously in its first clause).
- 3.14(f) (G2): 3.14(b), (c) for every discrete valuation ring, without inverting 2 and 3.
- 4.16(c) (G3): nonvanishing on Re s > 1/2 for every Weierstrass curve over ℚ, and niceness at the
  Frobenius angle at every prime of good reduction.
- 4.17(d) (G4): the identity of 4.17(b) at every prime not dividing Δ(W), with good reduction there.
- Checks (42 in plan.json), the three Conventions witnesses, the Examples paragraphs.
- Supplier contracts and Compare lines naming Tau Ceti `WeierstrassCurve.formalPointFiltration`,
  `MvPowerSeries.exists_norm_restrictedEval₂_eq_norm` and
  `FormalMultilinearSeries.norm_mvCoeff_mul_prod_pow_le_of_forall_norm_coord_eq` (comparisons only).
- Downstream consumers: EllipticCurveEnvironmentsPartIV and EllipticJetMatrixKits (board triages that
  cite this part) besides the filing's consumers.

## Doubts about the filed text

- None on the mathematics: every filed statement was checked against its Lean declaration and its
  route recomputed (table above).
- Plain slips corrected: none in the statements. In routes: the filed §12 route of "x(P) = x(Q) ⇒
  P = Q" is not spelled out; the design gives the Lean's argument (first chord equation).
- The filed §15 reads ZerosOfEllipticLFunctions' completions and RankAndOrderOfVanishing's predicates
  "for every Weierstrass curve over ℚ"; their owners state them for elliptic E. The design carries the
  reading as a sentence and states none of these predicates (no section uses them), as triage C4
  decided.

## Classical citations

The README cites classical facts to the libraries and roadmaps that own them (Mathlib and Tau Ceti for
Weierstrass curves, minimal models, local polynomials, Frobenius angles, the Hasse bound, Artin's
theorem; EllipticCurves, HeightsRationalPointsAndObstructions and RestrictedPowerSeries for the formal
group, torsion specialisation and Gauss norms), which carry their own sources; no fact is cited to the
OpenAI texts alone that they did not originate. The three References are the collection's texts.
Statements taken to be new with the collection: the metric forms 1.1(a)–(g) with their constants (r⁵,
the radius p^(−1/4), constant 1 in (g)), the sampling, packing and filling statements of 1.2, the Schwarz
lemma for theta sections on discs of 1.3, the coefficient bounds in the Weierstrass basis of 1.4(b),
everything in 2.5–2.8 (the collection's own objects), 2.9(d)–(e) in this form, and 4.17(c). 3.14(e) and
4.16(a) are elementary and their routes are written out.

## Acceptance test (for the package)

Planned headlines (triage C9): 4.17(c) with the existence statement as a hypothesis, 1.1a, one of
1.1(b)/1.1(c), 1.4(a), 2.9(a) and (e), 3.14(e), 4.16(a) with 4.16(c), 4.17(b) with 4.17(d). Note for the
package lane: Part I's Suggested.lean (at #9292) defines theta data, theta models, `ComplexPlace`,
metrized theta models and bases, but not environments, jobs, matching or the existence statement, and
Part II has no Suggested.lean; headlines that need those (4.17(c), 1.2–1.4, 2.6) cannot import their
definitions. 1.1a, 1.4(a), 2.9, 3.14(e), 3.14(f), 4.16 and 4.17(b), (d) are statable against Mathlib
and Tau Ceti alone. The proposed Lean names are in plan.json; the README backticks none of its own.

## Gate output

Dependency check (`gate --candidate … --only EllipticCurveEnvironmentsPartIII`):

```
candidate: EllipticCurveEnvironmentsPartIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 958 edges, 0 problem(s)
```

Section check (`gate --sections …`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RankAndOrderOfVanishing (#7620 at 12317da); ZerosOfEllipticLFunctions (#7622 at a88d793)
sections: 0 finding(s) against 049bcd16760d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve`: the only citations found nowhere are EllipticCurveEnvironmentsPartII §2.7 and
LocalDifferentsThroughEmbeddings §4.10 (line 29, the Conventions), both board-only suppliers, as
expected; Lean names: none unresolved within TauCetiRoadmap (Mathlib/Tau Ceti names checked separately,
above). `sources check`: 0 problems. Never-cite names: none in README or plan.json.

## Untrusted text

Nothing in the filed text, the triage, the sibling READMEs or the library files asked for any action
outside this job.

# Review of ArithmeticTensorProductFormulaPartV (pull request #8409 at 4cd753f)
**Verdict:** accepted

**Summary.** Accepted: no findings. The head is the one the previous review read, so its two small corrections stand unrepaired and are repeated here; the whole roadmap was checked again independently (every route of Layers 1–10 recomputed, every supplier section opened at its head, the sampled library and manuscript locators read, the two CATZeroSpaces additions reviewed and elaborated). There are two small corrections and no format notes. One licence question is left for the human reviewers.

## C01 — CATZeroSpaces §5.3 is added by two open pull requests, on different subjects

This pull request appends §5.3, "The flat strip for two flats", at the end of CATZeroSpaces Layer 5 (`TauCetiRoadmap/CATZeroSpaces/README.md`, line 622 at this head). The pull request that adds ArithmeticTensorProductFormulaPartX (#8408) appends its own §5.3, "Rigidity across two half-spaces", at the same place (line 594 of its copy). The two statements are unrelated, so neither duplicates the other, but the second to merge renumbers its addition and its citations. Here those are the route and the *Needs:* line of 3.1 (lines 298 and 304), the Dependencies of Layer 3 (line 342), the Scope list (line 1036) and the CATZeroSpaces contracts (lines 1117 and 1119). §1.4 is added by this pull request alone.

Previous review, C01: not repaired (the head is unchanged).

## C02 — The worked example on the return rail drops the hypotheses under which 9.3 forbids a cheap approximation

The third worked example (line 995) says that 9.3 "forbids any cost below 2k·n − 3(4k + 2) − t·(m + k·n) for an approximation of it". 9.3 says this only given an exact price over ℚ with a thermal family at a temperature t ∈ (0, 1], for approximations f with |f| ≤ 2^m, and at a precision z with 3(4k + 2) ≤ t·(z − k·n); t and m are not introduced in the example. At k = 1, n = 100, t = 1, m = 0 the sentence forbids every cost up to 82, but at precision z = 110 the second hypothesis reads 18 ≤ 10 and 9.3 says nothing. Adding "given an exact price over ℚ with a thermal family at temperature t, for approximations bounded by 2^m at a precision z with 3(4k + 2) ≤ t·(z − k·n)" makes the sentence what 9.3 states.

Previous review, C02: not repaired (the head is unchanged).

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 1.1 classes, members, exclusion | empty class; class {0}; k = 3 corners | empty class has no member, so Q_0 excluded; {0}: Q_1 has d = 1 ≠ 0; ‖corner{1} − corner{2,3}‖² = 3; ‖corner{1}‖ = 0.866025 | holds |
| 1.2(ii)–(v) tools | unit square, Euclidean and ℓ¹; multiples j·d₀ | (iii): right − left = ‖a + b − c − e‖² = 0, both 4; ℓ¹: 8 > 4; derivation 2d(c,e)² ≤ 4d(c,m)² + 4d(m,e)² recomputed; j·d₀ unbounded | holds |
| 1.3(c), (vi), (vii) | insertion via two left inverses; ℝ, a = 0, t = {0, 1} | q(E_a∗) ≤ (1 − t)·0 + t·d(a,b), q(E_∗b) ≤ (1 − t)·d(a,b); ρ(2) = 1, ρ(−1) = 0: 1 ≤ D = 6 | holds |
| 1.4(viii)–(x) | reals 0, 1, 3, 7; Q_2; both cases of the crossing proof; j = 0 | sums 5, 9, 9; Q_2: 2, 2, 2.828; δ ≥ 2tu gives root ≥ t + u, else ≥ abs(t − u); Gram matrix identity forces dimension k | holds |
| 2.1(a)–(c) | sums of exact vectors; hit ⇒ exact; ℓ∞ | 2‖tu‖² + 2‖tv‖² − ‖tu − tv‖² = ‖t(u + v)‖²; (2M‖v‖ + e)² ≤ 4‖x‖² + 4M²‖v‖² gives M‖v‖e < ‖x‖²; ‖(1,1)‖∞ = 1 < 1.414 | holds |
| 2.2(d) | S = {a, b}, f = 0, 2, d = 1 | clamp to [0, 1]: q(0, 2) = 1, 1-Lipschitz so dominated | holds |
| 2.3(e), (f) `isMember_cubeDist_iff`, `exists_pos_forall_isMember_cube` | k = 0; empty class; line class at k = 1 | q_M(−M·corner, M·corner) = M√k = 2M‖corner‖; e_i = corner{i} + corner(full); k = 0 excluded only by the empty class, (f) then vacuous; line class realises Q_1 exactly | holds |
| 3.1(a), (b) | lines (x, 0), (y + 0.3, 0.8); (x, 0), (0, x) | d(fx, gx) = 0.854 ≤ 1; o = −0.3, D = 0.8, 0.64 + (x − y)²; second pair √2·abs(z) ≠ 0 | holds |
| 3.2(c) | k = 1, o = 1/2; cube from D > 0 | cross distances D²(1 + abs(sΔs′ ∖ {1})) = D²·abs(sΔs′); ‖o + l‖ = 1/2 + l; ‖o‖ ≤ √k·abs(o_i) ≤ k·abs(o_i) | holds |
| 4.1(a), (b) | ℤ/8 circle; (ℤ/2)²; indicator of half | 4sin²(π/8) = 0.585786; shift(2) = 2 > 1.171573; 2 + 0 ≤ 2.343146; square 1, 1, 2; scatter 1/2 | holds |
| 4.2(c), (d) | s = ∅; count of pairs | 4^k functions, error 4^k·e; lower bound kw − δ − (k − abs(s))w = abs(s)w − δ; shift(0) = 0 | holds |
| 4.3(e) `exists_hasGain` | k = 2, θ = 1/4; ℤ/2; wt-member in line class; zero class | ρ = 0.9375, τ = 0.0078125; 4^k·τw + θw/2 = θw < ηw; shifts 1, 1, 2 with scatter 2; zero class fails only for ρ < 0 | holds, as library Gain |
| 5.1(a) | P(3,1,1), W(3,1), W(2,2) | 4 ≤ 16; 8; weight 1 with two nonzero bits; 2^n supports × 2^(bm) words | holds |
| 5.2(b), (c) | n = b = 1, g = c·x; Efron–Stein, Poincaré | c² = n·c²; eα ≤ α² + e²/4, total α² + 3e²/8 ≤ α² + e²/2; variance ≤ nc²/2 and nc²/4, both ≤ nc²; 0.832e ≤ e | holds |
| 5.3(d), (e) | A = e = 1 | 2·(4A²√H/√(en))·(√e/4) = 2A·(A/√n)·√H; nc² ≤ e²/2 ⟺ ne⁴ ≥ 2(32A⁴)²; 2048 | holds |
| 6.1 Checks | N = 1; hypercube e = 16, 64 | 16·C(15,8)/2^16 = 1.5710; √(64/2π) ≈ 3.19 > 3; 64^10 = 2^60 ≤ 2^64 | holds |
| 6.2(a), (b) | j = 0, r = 2, n = 8, m = 4; step j → j + 1 | 4/8 = 1/2; n = (rk)·k^j·m, ρ·k·w = ρ^(j+1)A²/r; 2d ≤ 1 + d² | holds |
| 6.3(c), (d) | n = 2, b = 1, A² = 2; H > m | ‖φ₁(00) − φ₁(11)‖² = 2 + 2 = 4 ≥ 3; ‖φ₁ − φ₀‖ = 1; (r⁴/n)H > r³ ≥ r² | holds |
| 6.4(e) `exists_isMesh` | r = 3; r = 1; translation by the zero port | d^r ≤ 2^((n + lm)r) = 2^(ln) = 2^e; e = l²q(n₀ + s₀) ≥ s₀; identity is involutive; r = 1 is easy, r ≥ 2 is not | holds, as library MeshAPI |
| 7.1(ii) | plane class, k = 1, L = 10 | 11 against 10.0499 + η, fails for η < 1/2; limit: caps + saturation give 2.1(b) for each e_i | holds |
| 7.2(i) | m = 1, L ≥ 4; general m | d(r₀x, s_i x) ≤ (i + 1) + iς ≤ 2i + 1; 4 + 4m² ≤ 8m²; Σt ≤ mL + 4m³/L; total ≤ (m − 1)ς + 2 + mL ≤ mL + 3 | holds |
| 7.3(iii) `exists_frame_isValid` | k = 1, η = 1/2; zero class; M = L | m = 7, L = 1372, 1372.4286 ≤ 1372.5; large deficit: hε > 1 + kL; M = L only merges two sites | holds, as library Valid/FrameAPI |
| 8.1(c) | s = {0, 1}; p = q; cold tariff | √(2π)·√(2/π) = 2, w = 1 = 2·1·½; soft of abs(Y) zeros = (‖p − q‖ + c_C)·ln abs(Y); 2n·ln 2 | holds |
| 8.2(b) | pure f; G = 0 | factor at p reads (class of y, class of z); cold operator norm ≤ 1; H(L, G·T) ≤ H(U, T) | holds |
| 8.3(a), 8.4 | each of the eight rules; wire on 3 letters; N = 0, 1; a < 0 | (mix): a·ln 2 + w(s)·ln N, w(s) ≤ 2kr ≤ 8kr; 2·ln 2 = 1.386294 ≥ ln 3 = 1.098612; clog 0 = clog 1 = 0; only 0 paid below 0 | holds |
| 9.1(i)–(iii) | k = 0; k = 1 | width ≤ 2k + (2k + 2) = 4k + 2; 2k tips × 1 × n·ln 2; Σ_i (2 + 0)·n·ln 2; k = 0: price 0 | holds |
| 9.2(iv)–(vi) | T = (3, 4) at 2; all-ones, abs(X) = 4 | max(1, 1/4) = 1; 2^w·abs(X)^(1/2) = 2^(w+d); ‖1‖ = 2; negative infinite term + nonpositive finite terms | holds |
| 9.3 | k = 1, n = 100, t = 1; f = ret; k = 0 | b = 182, z = 118, a ≤ 82; place 2: 2kn ≤ b + 2(4k + 2) = 2kn − (4k + 2), contradiction; k = 0: abs(1 − 2^z·j) ≥ 1 | holds |
| 9.4 | Near_3 at (8, 0), (1/16, 0), (1, 0) | 0; 1/16 ≤ 1/8; abs(1 − 8j) ≥ 1 > 1/8; library pole(true, i) = +e_i, lamp(true, i) = −l·e_i | holds |
| 10.1 | S = 11; the two reductions | hypothesis 2 ⟸ (13k + 6)E ≤ rE; hypothesis 1 ⟸ 13k + 6 + s^500 ≤ ½⌊E/r^500⌋; 2^(1000S + 2): 11002 ≤ 14641 | holds, as library no_trip |
| 10.2 | g = 10^18; quantifier order | R ≥ g²k; dS ≥ g⁴; 2^67 ≈ 1.476e20 ≥ 6.7e19; 2^200 ≈ 1.6e60 ≥ 1.6e27; R = g²M < 2^M for M ≥ g | holds |
| 10.3 | ret with its own certificate | 2kn ≥ 2kE − ⌊E/r^500⌋ + 2k⌊E/r^900⌋; S³ ≥ 900 so ⌊E/r^900⌋ ≥ 1 | holds |
| CATZeroSpaces §1.4 (addition) | ℤ/8; (ℤ/2)² | sides average to 2E(a) + 2E(b), diagonals to E(a + b) + E(b − a); 2 ≤ 2.343146; 1, 1, 2 | holds |
| CATZeroSpaces §5.3 (addition) | parallel lines; ℓ∞ strip; B = 0 | off the ball: ‖y‖ − B > B; (H2) 1 > 3/4; (H3) 5 > 4; nonnegativity from d(p,p) ≤ 2d(p,q) | holds; id shared (C01) |
| Worked example, return rail | k = 1, n = 100, t = 1, m = 0, z = 110 | sentence forbids costs to 82; 9.3 needs 18 ≤ 10, false | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes, at its open head | yes: the two laws; the class with its four properties | the Lean definitions agree field by field with that roadmap's |
| 1.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes: (f), CN at every fraction for a class | it cites ArithmeticTensorProductFormulaPartIII §6.1(a) |
| 1.2 | ArithmeticTensorPricesPartII §6.2 | yes | yes: (b), any map p, s ≥ 0, marks allowed empty | |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes: (a) laws; (c) compactness for every D on every S, insertion | |
| 1.3 | PlanarPricesInPositiveCharacteristic §§1.2, 4.2 | yes | yes: pull-backs and multiples; steps 1 and 3 | |
| 1.3 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes: flats, (F_d) | |
| 1.4 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes: 6.2(a); 8.4(a), (d); the ℓ¹ Check, 6 against 5.236 | |
| 1.4 | PlanarPricesInPositiveCharacteristic §§1.2, 4.3 | yes | yes | 4.3 for one paragraph |
| 1.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 2.1 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes: its third Check, 4 ≤ 0 false for ℓ∞ | Check only |
| 2.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes: (a) | Check only |
| 3.1 | CATZeroSpaces §5.3 | yes, added here | yes: the (H1)–(H3) form | C01 |
| 4.1 | CATZeroSpaces §1.4 | yes, added here | yes | |
| 6.1, 6.4 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes: 𝒞-meshes for every pseudometric family | |
| 7.2, 7.3 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes: frames, validity, the orientation class as a statement | |
| 8.1 | ArithmeticTensorProductFormula §§1.3, 2.1, 2.2, 2.3, 3.1, 3.2 | yes | yes: w({p, q}) = ‖p − q‖; law (5); views, expansions | |
| 8.2 | ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 3.1, 3.2 | yes | yes: cold operator norm 1; law (4) | |
| 8.3 | ArithmeticTensorProductFormula §§1.3, 2.2, 2.3, 3.1, 3.2 | yes | yes: laws (2), (3); exactness | |
| 8.3 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes: Fold at w(s) + (abs(s) + 1)c_C | T2 there |
| 8.3 | ArithmeticTensorProductFormulaPartIV §§5.1, 5.2 | yes | yes: the eight rules; 5.2(ii) names this roadmap for its proof | |
| 8.4 | ArithmeticTensorProductFormulaPartIV §5.1; ArithmeticTensorProductFormula §3.1 | yes | yes | notation |
| 9.1 | ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 4.1 | yes | yes: laws (4), (6); 4.1(b), (c) at full tariffs | 4.1 T2 there |
| 9.1 | ArithmeticTensorProductFormulaPartIII §3.3; ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes: Fold; ret paid at 2kn | |
| 9.2 | ArithmeticTensorProductFormula §§2.2, 2.3; ArithmeticTensorProductFormulaPartIII §§1.1, 1.2, 1.3 | yes | yes: c = t/2 at ∞, 0 at finite; upper bound; clauses 1–3, 5, 6 | |
| 9.3 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.3; ArithmeticTensorProductFormulaPartIV §§2.1, 5.1, 7.2 | yes | yes | |
| 9.4 | ArithmeticTensorProductFormula §§2.2, 3.1; ArithmeticTensorPrices §3.1; ArithmeticTensorProductFormulaPartIV §§2.1, 7.2 | yes (ArithmeticTensorPrices on main) | yes: its clause on real numbers; tips, ≈_z, rail view, ret | |
| 10.1 | ArithmeticTensorProductFormulaPartIII §§1.1, 2.1, 7.2, 14.1 | yes | yes: anchor for dim ≥ 1; every family dense at infinity | |
| 10.1 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 7.4, 8.1 | yes | yes: scales; Large_k; Trip(c); (B) names this roadmap | |
| 10.2 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2 | yes | yes | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes: Trip(c), floors | |

- Source locators checked against the text: the 15 sampled targets and, beyond them, 2.3, 4.3, 6.4, 9.3 and 10.1's manuscript and library citations. 125 declaration names in 23 OAI26lib files at commit 25d68c0 found in the files named; statements read for exclusion, Gain, gain, Mesh, MeshAPI, Valid, FrameAPI, lamp, Strip.lit, pole, railView, returnRail, Trip, no_trip. OAI26 (4.5) (p. 22, OAI26 line 994), §4.4 (pp. 22–23), Definition 11.1 (p. 54), Proposition 11.2 and Lemma 11.3 (p. 55); ATG Lemma 5.6 and Proposition 5.7 (p. 15), Theorem 6.1 (p. 18), Lemma 7.1 (p. 23), Theorem 8.1 (p. 27), Corollary 8.5 (p. 33): each at its printed page, each supporting what the README says of it.
- Library declarations opened at the pins: Tau Ceti `Topology/MetricSpace/CATZero.lean` (`IsCATZeroSpace`, `IsGeodesicSegment.dist_sq_le`, `IsCATZeroSpace.dist_sq_add_dist_sq_le`), `CATZero/Geodesic.lean` (`dist_le_of_isCATZeroSpace`), `Length.lean` (`comp_isometry`, `isGeodesicSegment_lineMap`); Mathlib `Finset.expect`, `Finset.exists_le_of_expect_le`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `Ultrafilter.of`, `isCompact_Icc`, `hammingDist`, `Nat.clog`, `EuclideanSpace.single`.
- Cross-roadmap citations resolved: 30 citation rows over 11 roadmaps (table above), each at the open head the section check names or on main; the three comparisons (ContinuousRankLatticesAndFiltrationsPartII §5.1, RandomMatrices §2.1, BooleanFunctionAnalysis §2.3) exist and say what is compared. The later parts' citations of this roadmap (ArithmeticTensorProductFormulaPartIV §§5.2, 8.1; PartVII; PartIX) point at sections that exist here.
- Automatic checks: all passed at this head. Dependency check, run again: `depcheck: 102 roadmaps, 445 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against 2d69cd00049e`. No change outside the folder other than the CATZeroSpaces additions (two sections, three theorems, no existing line changed, no list line added). No unit changes fingerprint. `metadata.toml`: `math.MG`, `core = true`.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings only; `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` with its three added theorems elaborates with `sorry` warnings only. All binders are explicit in the signatures; none lost. One-tactic probe (`rfl`, `simp`, `infer_instance`, `tauto`, `exact?`) closes none of the five theorems. The one same-name library hit (`IsChain`) is Mathlib's order-theoretic notion, unrelated to `Frame.IsChain`.
- Downstream probe: the mesh hypothesis in the form "a mesh with at least max(2, d)^r ports" follows from `exists_isMesh` at s₀ = r in a six-line proof that elaborates; no extra hypothesis or instance was needed.
- Headlines: 2.3(e), (f), 4.3(e), 6.4(e), 7.3(iii) are stated; 8.3(a), 9.3 and 10.1 are named in the module docstring with the carriers they lack (exact prices, views, paid functions, thermal families, dual-test prices, scales, trips), none of which Mathlib, Tau Ceti or a roadmap on main declares.
- Filed text: 10 sections compared (board issue 40863); departures: none. The filed additions to CATZeroSpaces are §§1.4 and 5.3 there (§1.4 for every finite abelian group, with the filed exponent-2 form as its corollary); the filed addition to ArithmeticTensorPricesPartII §6.2 is 2.3(e) here, with its placement stated, that roadmap being still a pull request; meshes and frames are carried as citations of ArithmeticTensorProductFormulaPartVI §6.1 and ArithmeticTensorProductFormulaPartVIII §0.7. Beyond the filed text: 1.3(c), (vii), 1.4(viii)–(x) as numbered clauses, 2.3(g), 9.2(vi), each true and routed.

Downstream use: the orientation class (ArithmeticTensorProductFormulaPartVIII §0.7), 5 clauses: k ≥ 1 → 7.3(iii); failure of (F_(k+1)) → exclusion of Q_(k+1) by 𝒞_ℚ, 2.3(e) with 1.3(vi); 𝒞_ℚ a class → 1.3(c); frame of dimension k → that §0.7, read in 7.2(b); η-valid for every dual-test price over ℚ on every set → 7.3(iii) with 1.3(vi).

Downstream use: the mesh hypothesis (M) of ArithmeticTensorProductFormulaPartVI §7.1 where some ℝ^k, k ≥ 1, has no flat over ℚ, 4 clauses: exclusion → 2.3(e), 1.3(vi); class → 1.3(c); 𝒞_ℚ-mesh → that roadmap's §6.1(a), existence by 6.4(e); at least max(2, d)^r points → 6.4(e) at s₀ = r (probe above).

Downstream use: the barrier class (B) of ArithmeticTensorProductFormulaPartIV §8.1, 4 clauses: (F_k) → ArithmeticTensorProductFormulaPartIII §2.1; Large_k → ArithmeticTensorProductFormulaPartIV §1.2(b), 10.2; no trip at every scale → 10.1 via 9.3, ArithmeticTensorProductFormulaPartIII §§7.2(b), 14.1; Trip(c) → ArithmeticTensorProductFormulaPartIV §7.4(d), 10.3.

Overlap check: read ArithmeticTensorProductFormulaPartIX, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormulaPartII and ArithmeticTensorProductFormulaPartIV (open), ArithmeticTensorPrices and CATZeroSpaces (main); each shared object has one owner, cited here: classes and their laws, ArithmeticTensorPricesPartII §§6.1, 6.2; the CN inequality for classes, ArithmeticTensorProductFormulaPartIII §6.1(a), cited through ArithmeticTensorProductFormulaPartII §4.5(f) as filed; meshes, ArithmeticTensorProductFormulaPartVI §6.1; frames and the statement of the orientation class, ArithmeticTensorProductFormulaPartVIII §0.7; scales, trips, paid functions and the statements of soundness and of the barrier class, ArithmeticTensorProductFormulaPartIV; closeness, ArithmeticTensorPrices §3.1. No other roadmap's Lean file declares a name of this one. The CATZeroSpaces id §5.3 is shared with the pull request adding ArithmeticTensorProductFormulaPartX (C01).

Source independence: 21 passages compared with 3 sources (OAI26lib, OAI26, ATG); longest shared run 6 words, a phrase of OAI26 Definition 11.1; largest share OAI26lib, 32 of 33 locator lines (5 also cite a manuscript); contents compared with OAI26lib's HeckeWeil/Flats/Euc and Barrier file lists: the order is the one the *Needs:* lines force (2.3 ⇐ 2.1, 2.2; 4.3 ⇐ 2.3; 6.2 ⇐ 4.3, 5.3; 7.1 ⇐ 3.2; 9.3 ⇐ 8.3; 10.1 ⇐ 9.3), and each layer is restated for classes rather than for prices over ℚ: independent.

Research link: the headline targets are the metric and barrier steps of the OpenAI collection's induction giving flats over ℚ in every dimension (OAI26 §§4.4 and 11; ATG §§5–9; OpenAI 2026, unrefereed), which serve conditional statements on elliptic L-functions and Tate–Shafarevich groups; OAI26's port graphs are Poincaré inequalities for graphs into CAT(0)-type spaces. Rests on the README and OAI26.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests: openai/math, HeckeWeil/Flats, carries every headline for 𝒞_ℚ (exclusion, gain, MeshAPI, FrameAPI, no_trip) and the class notion (WireGeometry Family); the class forms follow the same routes. Field: mathematics (metric geometry). Sources by OpenAI; pull request author CBirkbeck: no match.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: `Frame` in `TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/Suggested.lean` (lines 215–259) shares its name, most field names (M, L, h, m, Site, diode, mark, cap, splice, cap_pos, splice_pos) and its statement with openai/math `lean/OAI/NumberTheory/HeckeWeil/Flats/Euc/Frame.lean` (Apache-2.0); `Frame.IsValid` matches that file's `Valid`.

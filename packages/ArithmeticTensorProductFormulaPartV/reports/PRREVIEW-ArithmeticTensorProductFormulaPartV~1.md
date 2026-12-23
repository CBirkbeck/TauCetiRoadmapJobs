# Review of ArithmeticTensorProductFormulaPartV (pull request #8409 at 4cd753f)
**Verdict:** accepted

**Summary.** Accepted. There are no findings. All ten layers check out against the supplier sections they cite, the sampled library locators and recomputed Checks. The five Lean statements elaborate, say what the README says, and none closes with one tactic. There are two small corrections: CATZeroSpaces §5.3 is also added, on another subject, by a second open pull request, and one worked example drops the hypotheses of 9.3. There are no format notes. One licence question is left for the human reviewers.

## C01 — CATZeroSpaces §5.3 is added by two open pull requests, on different subjects

The pull request that adds ArithmeticTensorProductFormulaPartX (#8408) appends its own §5.3, "Rigidity across two half-spaces", at the end of CATZeroSpaces Layer 5. That is the same place where this pull request appends §5.3, "The flat strip for two flats" (`TauCetiRoadmap/CATZeroSpaces/README.md`, line 622 at this head). Whichever of the two merges second renumbers its addition and its citations. Here those citations are the route and *Needs:* line of 3.1 (lines 298 and 304), the Dependencies of Layer 3 (line 342), the Scope list (line 1036) and the CATZeroSpaces contracts (line 1119). Note that the generated merge-order paragraph puts #8408 first.

## C02 — The worked example on the return rail leaves out the hypotheses under which 9.3 forbids a cheap approximation

The third bullet of the worked examples (line 995) says that 9.3 "forbids any cost below 2k·n − 3(4k + 2) − t·(m + k·n) for an approximation of it". 9.3 forbids this only under two conditions. First, there must be an exact price over ℚ with a thermal family at temperature t ∈ (0, 1], which the family obtains only from a flat (10.1). Second, the precision must satisfy 3(4k + 2) ≤ t·(z − k·n). For example, take k = 1, n = 100, t = 1 and m = 0. The sentence forbids every cost below 82. But at precision z = 110 the second hypothesis reads 18 ≤ 10, so 9.3 says nothing there. A repair would add "given an exact price over ℚ with a thermal family at temperature t, and a precision z with 3(4k + 2) ≤ t·(z − k·n)" to that sentence.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 1.3(vi), (vii) 𝒞_K on every set | ℝ with d = abs(x − y), a = 0, t = {0, 1}; constant pull-back | ρ_t(2) = 1, ρ_t(−1) = 0: d = 1 ≤ D = 2 + 3 + 1 = 6; constant pull-back gives d_p = 0 | holds |
| 1.4(viii)–(x) instances | reals 0, 1, 3, 7; Q_2; crossing cases | sums 5, 9, 9 (top two equal); Q_2: 2, 2, 2.828 (top once); abs(δ) ≥ 2tu gives root ≥ t + u, else ≥ abs(t − u) | holds |
| 2.3(e) `isMember_cubeDist_iff` | k = 0; empty class; corners | k = 0: both sides are the zero function on a point; empty class: both false; corner({i}) + corner(full) = e_i | holds |
| 2.3(f) `exists_pos_forall_isMember_cube` | k = 0; line class at k = 1 | Q_0 excluded only by the empty class, η = 1 vacuous; line class realises d² = abs(s Δ t) exactly, so exclusion is needed | holds |
| 3.2(c) | k = 1, o = 1/2, axis (−1, 1); D > 0 | ‖o + l‖ = 1/2 + l = d(f0, g0) + l (equality); cross distances D²(1 + abs(sΔs′ ∖ {1})) = D²·abs(sΔs′) | holds |
| 4.1(a) | ℤ/8 circle; (ℤ/2)² square | shift(2) = 2 > 1.171573; averaged 2 ≤ 2.343146; square: 1, 1, 2 = 1 + 1 | holds |
| 4.2(c), (d) | count of pairs; s = ∅ | 2^k·2^k = 4^k = library's card(pairs); Σ_t − Σ_s = Σ_(sΔt) at exponent 2; shift(0) = 0 | holds |
| 4.3(e) `exists_hasGain` | k = 2, η = 1/2, θ = 1/4; line wt-member; zero class | ρ = 0.9375, τ = 0.0078125; shifts 1, 1, 2 = kw but scatter 2 > τ; zero class fails for ρ < 0 | holds, as library Gain |
| 5.1(a) | P(3,1,1), W(3,1), W(2,2) | 4 ≤ 16; 8 = 2³; ((1,1),(0,0)) has weight 1 and two nonzero bits | holds |
| 5.2(b), (c) | n = b = 1, g = c·x; constants | 𝔼(g(x) − g(x+1))² = c² = nc²; e²/4 + e²/8 ≤ e²/2; variance route 0.832e ≤ e | holds |
| 5.3(d), (e) | AM–GM step; A = e = 1 | K = 16A²/e gives (16A⁴/(en))H + e/16; nc² ≤ e²/2 ⟺ ne⁴ ≥ 2(32A⁴)²; threshold 2048 | holds, as library calm |
| 6.1 Checks | N = 1, d = 0; hypercube, line member | members vanish on a point: mean 0 ≤ 3; minima recomputed 1.5710, 2.2392, 3.1791, 4.5047; above 3 from e = 57 | holds |
| 6.3(c), (d) | n = 2, b = 1, A² = 2; H > m | ‖φ₁(00) − φ₁(11)‖² = 2 + 2 = 4 ≥ 3; H > n/r gives (r⁴/n)H > r³ ≥ r² | holds |
| 6.4(e) `exists_isMesh` | r = 3; s₀ = 0 | d^r ≤ 2^((n + lm)r) = 2^(ln) = 2^e; e = l²q(n₀ + s₀) ≥ s₀; small s₀ admits N = 1 only as one case | holds |
| 7.1(ii) | class containing ℝ², k = 1, L = 10 | 1 + kL = 11 against √101 + η ≈ 10.0499 + η: fails for η < 1/2, so exclusion is needed | holds |
| 7.2(i) | m = 1, L ≥ 4; general m | probe ≤ 1 + L ≤ L + 3; 4 + 4m² ≤ 8m²; Σt ≤ mL + 4m³/L ≤ mL + 1; total ≤ mς + 2 + mL | holds |
| 7.3(iii) `exists_frame_isValid` | k = 1, η = 1/2; zero class | m = 7, L = 1372: 1372.4286 ≤ 1372.5; zero class: 0 ≤ 4khM − kL + η as M ≥ L | holds, as library Valid |
| 8.1(c) | s = {0, 1}, R = 1/2; flag on; cold tariff | w = 1 = 2·1·½; (λ/2)·ln abs(Y) = λ·ln‖1‖₂; 2n·ln 2; √(2π)·√(2/π) = 2 | holds |
| 8.3(a) | wire on 3 letters; negative costs; (mix) | 2·ln 2 = 1.386294 ≥ ln 3 = 1.098612; only 0 paid below 0; w(s) ≤ 2kr ≤ 8kr | holds |
| 9.1, 9.2 | k = 0; T = (3, 4) at 2; all-ones, abs(X) = 4 | ret = 1 of price 0; ‖T‖₂ = max(1, 1/4) = 1; correction t·ln 2 against ‖1‖ = 2 | holds |
| 9.3 | k = 1, n = 100, t = 1; f = ret; k = 0 | b = 182, z = 118, a ≤ 82; 2kn + tkn > b; k = 0: a ≤ −6, z ≥ 6, abs(1 − 2^z·j) ≥ 1 | holds |
| 9.4 | Near_3 at (8, 0), (1/16, 0), (1, 0); library pole | j = 1 gives 0; j = 0 gives 1/16 ≤ 1/8; abs(1 − 8j) ≥ 1 > 1/8; pole(true, i) = +e_i | holds |
| 10.1 | S = 11; floors | 11002 ≤ 14641; ⌊E/r^500⌋ ≥ r^400·⌊E/r^900⌋ ≥ 4k·⌊E/r^900⌋; library save and acc state the same two inequalities | holds |
| 10.2, 10.3 | g = 10^18; quantifier order; trip against ret | dS ≥ g⁴; 2^67 ≈ 1.48e20 ≥ 6.7e19; R = g²M < 2^M; a trip is ≥ 2 bits below 2kn | holds |
| CATZeroSpaces §5.3 (for 3.1) | parallel lines; ℓ∞ example | o = −0.3, D = 0.8; (H2) 1 > 3/4; (H3) 5 > 4; (H1)–(H3) follow from 1.2(i)–(iii) | holds; shared id (C01) |
| CATZeroSpaces §1.4 (for 4.1) | ℤ/8 | E(2) + E(0) = 2 ≤ 4E(1) = 2.343146; E(2) = 2 > 2E(1) = 1.171573 | holds |
| Worked example, return rail | k = 1, n = 100, t = 1, m = 0, z = 110 | sentence forbids costs below 82; 9.3 needs 18 ≤ t(z − kn) = 10, false | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes, at its open head | yes: the two laws; class with four properties | Lean restates them verbatim |
| 1.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes: (f), CN at every fraction for a class | cites PartIII §6.1(a), T2 there |
| 1.2 | ArithmeticTensorPricesPartII §6.2 | yes | yes: (b) with no marks, s = 1 | |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes: (a) laws; (c) compactness for every D and S, insertion | |
| 1.3 | PlanarPricesInPositiveCharacteristic §§1.2, 4.2 | yes | yes: pull-backs and multiples; steps 1 and 3 | |
| 1.3 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes: flats, (F_d) | |
| 1.4 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes: 6.2(a); 8.4(a), (d) | |
| 1.4 | PlanarPricesInPositiveCharacteristic §§1.2, 4.3 | yes | yes: pull-back of a flat; plane in characteristic p | 4.3 for one paragraph only |
| 1.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | |
| 2.1 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes: its third Check excludes ℓ∞ | Check only |
| 2.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes: (a) | Check only |
| 3.1 | CATZeroSpaces §5.3 | yes, added here | yes: the (H1)–(H3) form, finite-dimensional E | id shared, C01 |
| 4.1 | CATZeroSpaces §1.4 | yes, added here | yes: averaged inequality and exponent-2 form | |
| 6.1, 6.4 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes: 𝒞-meshes for every pseudometric family | |
| 7.2, 7.3 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes: frames, validity, orientation class | matches library Frame.lean |
| 8.1 | ArithmeticTensorProductFormula §§1.3, 2.1, 2.2, 2.3, 3.1, 3.2 | yes | yes: w({p, q}) = ‖p − q‖; law (5); views | |
| 8.2 | ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 3.1, 3.2 | yes | yes: cold-tariff norms; law (4) | |
| 8.3 | ArithmeticTensorProductFormula §§1.3, 2.2, 2.3, 3.1, 3.2 | yes | yes: laws (2), (3); exactness | |
| 8.3 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes: Fold at w(s) + (abs(s) + 1)c_C | T2 there |
| 8.3 | ArithmeticTensorProductFormulaPartIV §§5.1, 5.2 | yes | yes: eight rules; 5.2(ii) names this proof | |
| 8.4 | ArithmeticTensorProductFormulaPartIV §5.1; ArithmeticTensorProductFormula §3.1 | yes | yes | notation |
| 9.1 | ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 4.1 | yes | yes: laws (4), (6); 4.1(b), (c) | 4.1 T2 there |
| 9.1 | ArithmeticTensorProductFormulaPartIII §3.3; ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes: Fold; ret paid at 2kn | |
| 9.2 | ArithmeticTensorProductFormula §§2.2, 2.3; ArithmeticTensorProductFormulaPartIII §§1.1, 1.2, 1.3 | yes | yes: c_C = t/2 at ∞; upper bound; clauses 1–3, 5, 6 | |
| 9.3 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.3; ArithmeticTensorProductFormulaPartIV §§2.1, 5.1, 7.2 | yes | yes | |
| 9.4 | ArithmeticTensorProductFormula §§2.2, 3.1; ArithmeticTensorPrices §3.1; ArithmeticTensorProductFormulaPartIV §§2.1, 7.2 | yes (ArithmeticTensorPrices on main) | yes: tips, ≈_z, rail view, ret | |
| 10.1 | ArithmeticTensorProductFormulaPartIII §§1.1, 2.1, 7.2, 14.1 | yes | yes: anchor for dim ≥ 1; dense family | |
| 10.1 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2, 7.4, 8.1 | yes | yes: scale bounds; Large_k; Trip(c); (B) | |
| 10.2 | ArithmeticTensorProductFormulaPartIV §§1.1, 1.2 | yes | yes: 1 ≤ k ≤ M, R0 ≥ gM, R ≥ gR0, dS ≥ gR | |
| 10.3 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes: Trip(c) with floors | |

- Source locators checked against the text: the 15 sampled targets. About 120 declaration names in 22 OAI26lib files at commit 25d68c0 were found, with statements compared for Gain, Parallel, Word, Scatter, Polish, Mesh, Beacon, Frame, Cycle, TripSpec, Near, Rail, Goal and Barrier. Also checked: OAI26 (4.5) (p. 22), §4.4 (pp. 22–23), Definition 11.1 (p. 54), Proposition 11.2 and Lemma 11.3 (p. 55); ATG Lemma 5.6 and Proposition 5.7 (p. 15), Theorem 6.1 (p. 18), Lemma 7.1 (p. 23), Theorem 8.1 (p. 27), Corollary 8.5 (p. 33).
- Library declarations opened at the pins: Tau Ceti `Topology/MetricSpace/CATZero.lean` 70, 101, 134; `CATZero/Geodesic.lean` 62; `Length.lean` 325, 436. Mathlib `Algebra/Order/BigOperators/Expect.lean` 168; `MeasureTheory/Measure/Support.lean` 59, 177; `Topology/Compactness/Compact.lean` 314; `Order/Filter/Ultrafilter/Defs.lean` 305.
- Cross-roadmap citations resolved: 30 citation clauses over 11 roadmaps, at the open heads the section check names or on main. All exist and state what is used. The later parts' citations of this roadmap (PartIV §§5.2 and 8.1, PartVII, PartIX §2.2) point at sections that exist here.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 101 roadmaps, 441 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2d69cd00049e`. No unit changes fingerprint.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings only, and so does `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` with its two added theorems. The elaborated signatures were compared with the README and no binder was lost. A one-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `tauto`) closes none of the five theorems.
- Downstream probe: PartVI's (M_𝒞), "for every r ≥ 1 a mesh with at least max(2, d)^r ports", follows from `exists_isMesh` in a six-line probe proof, so the interface fits.
- Filed text: 10 sections compared (board issue 40863); departures: none. Additions to the filed text: 1.3(c), (vii), 1.4(viii)–(x), 2.3(g) and 9.2(vi), each true and routed. The filed addition to ArithmeticTensorPricesPartII §6.2 is 2.3(e) here, with its placement stated, since that supplier is still a pull request.

Downstream use: the orientation class (PartVIII §0.7, used by PartIX §2.2(c)), 5 clauses: k ≥ 1 → 7.3(iii); failure of (F_(k+1)) → exclusion of Q_(k+1) by 𝒞_ℚ, via 2.3(e) and 1.3(vi); 𝒞_ℚ a class → 1.3(c); frame of dimension k → PartVIII §0.7 and 7.2(b); η-valid for every dual-test price on every set → 7.3(iii) with 1.3(vi).

Downstream use: the mesh hypothesis (M) of PartVI §7.1 where some ℝ^k, k ≥ 1, has no flat, 4 clauses: exclusion → 2.3(e) and 1.3(vi); class → 1.3(c); mesh (PartVI §6.1(a)) → 6.4(e); at least max(2, d)^r ports → 6.4(e) at s₀ = r (Lean probe above).

Downstream use: the barrier class (B) of PartIV §8.1, 4 clauses: (F_k) → PartIII §2.1; Large_k → PartIV §1.2(b) and 10.2; no trip at every scale → 10.1 via 9.3, PartIII §7.2(b) and §14.1; Trip(c) → PartIV §7.4(d) and 10.3.

Overlap check: read ArithmeticTensorProductFormulaPartIX, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormulaPartII and ArithmeticTensorProductFormulaPartIV (open), and ArithmeticTensorPrices and CATZeroSpaces (main). Each shared object has one owner, which this roadmap cites. Classes and their laws belong to ArithmeticTensorPricesPartII §§6.1, 6.2, and the CN inequality for classes to ArithmeticTensorProductFormulaPartIII §6.1(a), cited through ArithmeticTensorProductFormulaPartII §4.5(f). Meshes belong to ArithmeticTensorProductFormulaPartVI §6.1, and frames with the statement of the orientation class to ArithmeticTensorProductFormulaPartVIII §0.7. Scales, trips, paid functions and the statements of soundness and of the barrier class belong to ArithmeticTensorProductFormulaPartIV, and closeness to ArithmeticTensorPrices §3.1. The CATZeroSpaces id §5.3 is shared with the open pull request adding ArithmeticTensorProductFormulaPartX (C01).

Source independence: 22 passages compared with 3 sources (OAI26lib, OAI26, ATG). The longest shared run is 5 words, a phrase of OAI26 Definition 11.1. The largest share of locators is OAI26lib, 51 of 62. Contents compared with OAI26lib's HeckeWeil/Flats/Euc and Barrier files: the layers follow the order the *Needs:* lines force (2.3 ⇐ 2.1, 2.2; 4.3 ⇐ 2.3; 6.2 ⇐ 4.3, 5.3; 7.1 ⇐ 3.2; 9.3 ⇐ 8.3; 10.1 ⇐ 9.3), and each layer is generalised from prices over ℚ to classes. Result: independent.

Research link: the headline targets are the metric-geometry and barrier steps of the OpenAI collection's induction, which gives flats over ℚ in every dimension (OAI26 §§4.4, 11; ATG §§5–9; 2026, unrefereed). That induction feeds conditional end goals on elliptic L-functions and Tate–Shafarevich groups. OAI26 p. 55 compares its port graphs with Mendel–Naor nonlinear spectral gaps. This rests on the README and OAI26.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests: openai/math HeckeWeil/Flats carries every headline for 𝒞_ℚ (gain, the MeshAPI and FrameAPI instances, no_trip) and the class notion (Family, in Cube/Geodesic.lean); the class form follows the same routes. Field: mathematics. Sources by OpenAI; pull request author CBirkbeck: no match.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: `Frame` in `TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/Suggested.lean` (lines 215–259) shares its name, most field names (M, L, h, m, Site, diode, mark, cap, splice, cap_pos, splice_pos) and its statement with openai/math `lean/OAI/NumberTheory/HeckeWeil/Flats/Euc/Frame.lean` (Apache-2.0). Its `Frame.IsValid` matches that file's `Valid`.

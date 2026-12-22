<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43142#issuecomment-7965244926 -->
Red team round 1 pass b (claude) of c2423ce

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources, none shared; largest share OAI26lib, 37 of 37 locator lines of Layers 1–7 (about 140 declaration names), against 14 printed locators into ATG and OAI26 in Layer 8; contents compared with OAI26lib (the file list of its folder Flats/Press and the import order of the cited files): independent.

**Research link:** The headline targets are the geometric half of the "press" of OpenAI's formal library (OAI26lib, 2026), the Lean counterpart of the compression lemma, Lemma 10.1 of OpenAI, *Arithmetic tensor geometry* (2026), which cites OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (2026), Sections 11–13. Rests on the README (Summary, Layer 8) and on ATG Section 10, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, Lean, unrefereed; the cited Press files import its TensorPrice modules), which carries all four headlines. Field: mathematics (finite metric geometry, Walsh analysis). No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and three format notes, none blocking. All 39 sections of the README, the 24 declarations of `Suggested.lean` and the unit added to RegretMinimizationAndEquilibria were read in full and recomputed (tables below). No statement, Check, route step, constant or supplier citation was found false or unsupported, and the filed text is carried without departure.

Source independence: 9 passages compared with 3 sources, none shared; largest share OAI26lib, 37 of 37 locator lines of Layers 1–7 (about 140 declaration names), against 14 printed locators into ATG and OAI26 in Layer 8; contents compared with OAI26lib (the file list of its folder Flats/Press and the import order of the cited files): independent.

Research link: The headline targets are the geometric half of the "press" of OpenAI's formal library (OAI26lib, 2026), the Lean counterpart of the compression lemma, Lemma 10.1 of OpenAI, *Arithmetic tensor geometry* (2026), which cites OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (2026), Sections 11–13. Rests on the README (Summary, Layer 8) and on ATG Section 10, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, Lean, unrefereed; the cited Press files import its TensorPrice modules), which carries all four headlines. Field: mathematics (finite metric geometry, Walsh analysis). No source author matches the pull request's author.

## Small corrections

## C01 — Four names of `Suggested.lean` are the library's own identifiers, although the Conventions say that none is

The first bullet of the Conventions (line 21) says of OAI26lib that "its identifiers appear only in locators, unbackticked; the names used here are this roadmap's own". A reader who relies on that sentence to tell the two apart is misled for four names: `LaneFabric.vol`, `LaneFabric.rate`, `LaneFabric.energy` and `LaneFabric.loss` (1.3, 1.4) end in the words the library uses for the same quantities (Press/Net.lean: `vol`, `rate`, `energy`, `loss`; OAI26lib Press/Net.lean lines 108, 117, 122, 133). No line of `Suggested.lean` coincides with a line of the cited files (124 normalised lines compared with every cached file under Flats), so nothing else is affected. Would add to the sentence "apart from the short names vol, rate, energy and loss, which are the evident ones".

## Format notes

## N01 — Two needs lines omit sections their text uses directly

2.7 defines scores with the heads and packets of 1.1 and states (v) for mixers (2.3) and a deck (2.5), and the route of 7.4 takes the series from 5.5(j) and 6.5(vii); the needs lines (lines 316 and 892) reach these only through 2.6 and 7.3. Would add §§1.1, 2.3, 2.5 to the first and §§5.5, 6.5 to the second, and the same to the two Dependencies paragraphs. No cycle arises: all are earlier sections.

## N02 — A second plan on the board adds the same id to RegretMinimizationAndEquilibria

The design of ArithmeticTensorProductFormulaPartIV (later in the merge order) also plans a §2.3 of RegretMinimizationAndEquilibria, multiplicative weights against best responses with balanced splits as a second part. The second to merge renumbers its addition and its citations.

## N03 — The supplier's list of consumers will be out of date once the unit is applied

RegretMinimizationAndEquilibria on main says under Downstream consumers that no roadmap on main consumes its targets. The package carries the unit alone; when it is ported, an entry naming this roadmap and §2.3 belongs in that list.

## Running tables

### Declarations of `Suggested.lean` (24; no section `variable`, every binder in its own signature)

| declaration | section | instance context | compared with | result |
|---|---|---|---|---|
| `dyadicHead`, `dyadicHeads`, `dyadicPacket` | Packets | none | 1.1; k = 2: H_1 = {00, 01}, P_1(01) = {01, 11} | agree |
| `PortFrame`, `LaneFabric` | Fabrics | none | 1.2 (ports as `D ⊕ D`) | agree |
| `LaneFabric.vol`, `rate`, `energy` | Fabrics | `Fintype D`, `Fintype X`, `Fintype B` as used | 1.3; loop on ℤ/2: vol(∗) = 2, rate(∗) = 2, energy = 8 | agree |
| `packetError`, `loss`, `IsMixed` | Fabrics | `Fintype D, B, Y` | 1.4; half-loaded pack: loss = (3/2)·2^k·(2^k − 1), 6048 ≤ 7168 at k = 6, 24384 > 16384 at k = 7 | agree |
| `repack` | Fabrics | `AddCommGroup X, X'` | 1.5; lane σ⁻¹(x′), width w(b, σx) | agree |
| `laneCharacter` | Mixers | none | 2.1; `TauCeti.walsh` is ∏_(i∈S) (−1)^(x_i) at the pin | agree |
| `LaneMixer`, `LaneMixer.penalty` | Mixers | none | 2.3; n = k = 1: L(μ, 1) = 1, L(μ, 0) = 3 | agree |
| `IsMixerDeck`, `exists_laneMixer_deck` | Mixers | none | 2.5(iii); k = 0: Σ_t L = N ≤ 4N; n + l = 0: N = 1, no w ≠ 0 | true as typed |
| `packScore`, `LaneMixer.bank` | Mixers | `Fintype D` | 2.7 | agree |
| `isMixed_repack_of_bank_le` | Mixers | `Fintype D`, `Fintype B` | 2.7(v); for n ≠ h + k the type `LaneMixer n h k l` is empty and N ≥ 1, so the statement is vacuous there, as the README says; k = 0: loss ≤ 2·energy ≤ 8·energy | true as typed |
| `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsPseudometricClass` | Waist | `Finite I`, `Nonempty I` in the fields | ArithmeticTensorPricesPartII `Suggested.lean` at its open head: bodies identical to `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsWireMetricClass` | agree |
| `dist_le_of_far_pair` | Waist | `Finite I`, `Nonempty I` | 5.2(e); 4d(m, c)² ≤ 0.001999, d(m, c) ≤ 0.0224; 4d(m, y)² ≤ 3.001999, d(m, y) ≤ 0.8663; sum ≤ 0.889 ≤ 0.99 | true given the CN inequality for classes |

Headlines (README Summary): certificates (4.2(i), 4.3(ii)), the waist (5.2(e)), strategies from meshes (7.4(iv)), mixers (2.5(iii), 2.7(v)). The waist and both mixer statements are stated; certificates and strategies are named in the module docstring as not statable (moves, patterns, validity, quotes and outcomes are absent from the pins), and so is the family's case for dual-test prices. No declaration is padding: every definition is used by one of the three theorems, and none of the three follows from one library lemma.

### Adversarial pass (one row per statement; values computed here)

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| 1.1(iii), API | k = 0; k = 2, u = 1 | H_0 = P_0(0) = {0}; H_1 = {00, 01}, P_1(0) = {0, e_0}; τ_v∘τ_u = τ_max | holds | none |
| 1.2 Checks | ℤ/3 with lanes 1, 2 and 1, 1 | x + 3 = x; x + 2 ≠ x | holds | none |
| 1.3(i), (ii), API | loop on ℤ/2; empty fabric | W = 2, Σ load = 4, n = 2, level = 3, V = 4, potential 6; n = 0: level 1 | holds | none |
| 1.4 API | variance ≤ second moment; Σ_(u≤k) 2^u ≤ 2^(k+1) | half-loaded pack as above | holds | none |
| 1.5(iv), Check | swap of 1, 2 on ℤ/4 | conjugate of x + 1 is 0→2, 1→3, 2→1, 3→0 | holds | none |
| 2.1(i), (ii) | f = (3, 1); s = {1} ⊂ ℤ/2; s = ∅; c(0) = 0 | f̂ = (4, 2): 20 = 2·10, 12 = 16 − 4; sums −1, 0, 0 | holds | none |
| 2.2(a)–(c) | H = 0, H = Γ, H = {00, 10} in 𝔽₂² | 16 = 2·(4 + 4); over H instead 8 | holds | none |
| 2.3 | n = k = 1; cardinalities 2^(h+l+k), 2^(n+l) | ℓ_0 = 1, ℓ_1 = 0; Σ_(u≤k) 2^u = 2^(k+1) − 1 ≤ (k + 1)2^k | holds | none |
| 2.4(ii) | shear x + x_j(e_j + b): (e_j + b)_j = 0, so it is an involution fixing P_j(0) and the low part; k = 2 | ℓ_(j+1)(μ′) = ℓ_j(μ)(1 + χ_w(μ b)); Σ_w L = 5 ≤ 9 | holds | none |
| 2.5(iii) | n = k = 10; k = 0; n + l = 0 | R/v = 2^k, ln #columns ≤ n + l, 2Nv + R·ln #columns ≤ 3Nv; N = 11264 against 9.08·10⁵ | holds | none |
| 2.6(i)–(iii) | f = (3, 1) on one pack bit | 52 = 3·16 + 1·4; 26 − 2 = 24 | holds | none |
| 2.7(v), Check | half-loaded pack at k = 7 after the coordinate swap | loss 128 + 64 = 192 ≤ 16384; Σ_ρ vol² ≤ 2·load² | holds | none |
| 3.1, 3.5–3.8 | one-way and two-way two-site markets; zero demand; empty family | not connected / connected; quotes x ≥ 1, x ≥ 1/2; all x ≥ 0; a fee fair exactly when φ = 0 | holds | none |
| 3.6, 3.8 monotonicity in 𝒞 | 𝒞′ ⊆ 𝒞 | more quotes for 𝒞′, so fair for 𝒞′ ⇒ fair for 𝒞, sound for 𝒞 ⇒ sound for 𝒞′ | directions as stated | none |
| 4.1, 4.2(i) | each step recomputed | N·Ξ ≤ 8(2W + n); NΣdrift² ≤ 72(k + 1)·n·energy/2^k; √2·8 ≤ 16, √2 ≤ 2; n′ ≤ #S·N; 100·8 = 800; 1 + 1600 = 1601 | holds | none |
| 4.3(ii), (iii) | r = 0, r = 1 | c_W = 0.999992a; c_W = 1601.999992a + 32bα; C′ ≥ a′·cost, c_n, a′·#R | holds | none |
| 5.1(d), Checks | #s = 16, μ = (3, 1); caps of o, (∗, e), (e, ∗) | 2 + 1 ≤ 4; 6w₁ + 2w₂ ≤ 8w₁ + 4w₂; four labels 1: 2 > 0 | holds | none |
| 5.2(e), Checks | Euclidean lens; ℓ∞ on four points | 0.8663; d(c, y) = 1 with d(a, c) = d(b, c) = 1/2 | holds | none |
| 5.3(f), (g) | both labels moved, one, none | coefficient of ϱ is −1, 0, 1; (#s/8)ϱ ≥ #s(1 − q₀) − (#s/8)w(d) | holds | none |
| 5.4(h), 5.5(j) | #D = 1, 6 | G = 16, 384; α = 8(…), 343(…); N·2^k = n; an edge of cap 1/2 emitted in at most one mode | holds | none |
| 6.1 Checks | 𝔽₂^e; path on 25 points | mean (M − 1)/M; 156/25 = 6.24 | holds | none |
| 6.2(i), (ii) | single base; k = 3 | P_j = 2s(1 − 2^(−(j+1))); cut(0) = cut(1) = 3, cut(3) = 1, cut(9) = 0; Σ#H_span ≤ 5·#live ≤ 8·#live | holds | none |
| 6.3(iii) | span(b) = 0; room | g; 8g² + M/4 ≤ 3M/4 | holds | none |
| 6.4(v), (vi), 6.5(vii) | #D = 6 | (16Ξ/M + drift)·3M = 48Ξ + 3M·drift; 16·169 = 2704, 2^11 < 2704 ≤ 2^12 | holds | none |
| 7.1 | zero class; path on 2^r points | all four class properties with every term 0; d = 2, 2^r ≤ M | holds | none |
| 7.2(i), (ii) | d = 1, 2 | 16·8 = 128 ≤ 2^10; 144 ≤ 1024; 104992 ≤ 144⁴ = 429981696 | holds | none |
| 7.3(iii), 7.4(iv) | shrink and refresh phases | 1.000001·0.999992 = 0.999992999992; 1634 ≤ 2500; last > 9.21·10⁶ | holds | none |
| Addition §2.3 | ε = 1, y = 1; ε = 2, y = 2; n = 1; one column | e ≤ 3; e² > 7; S ≤ (1 + ε)S; 1024·ln 1023 ≈ 7097 | holds | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 5.2, 7.1 | ArithmeticTensorPricesPartII §6.2 | yes (open head) | yes | the four properties of a class; the insertion clause with both fractions |
| Conventions | ArithmeticTensorPricesPartII §6.1 | yes (open head) | yes | Busemann convexity and the crossing inequality, the forms restated in Lean |
| Conventions, 3.5, 5.2, 6.1 | ArithmeticTensorPricesPartII §8.4 | yes (open head) | yes | dual-test prices, d_p, (a) laws, (c) compactness and extension with q ≤ (1 − t)p∘f + t·p∘g, which gives both fractions at the inserted point |
| Conventions, 3.5, 6.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes (open head) | yes | (a) d_p is a pseudometric; API on pull-backs and multiples |
| Conventions, 5.2 | PlanarPricesInPositiveCharacteristic §4.2, route step 1 | yes (open head) | yes | 𝒞_K is a class, for every field K |
| 5.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes (open head; earlier in the merge order) | yes | clause (f), with d(x, o) = t·d(x, y); cited there from ArithmeticTensorProductFormulaPartIII §6.1(a), status T2, which I opened |
| 5.2 (route, prose) | CATZeroSpaces §1.1 | yes (main) | yes | the CN inequality at a midpoint |
| 2.1, 2.2 | BooleanFunctionAnalysis §§1.1–1.4 | yes (main) | yes | walsh, walshCoeff as an average, expansion, Plancherel, normalised convolution |
| 2.2 | FourierDeligneTransform §0.2 | yes (main) | yes | API: the transform of the indicator of U is #U times that of U^⊥, for a nondegenerate character |
| 2.5 | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | Hedge with weights exp(η·S) and the additive bound |
| 2.5 | RegretMinimizationAndEquilibria Layer 2, the section on multiplicative weights against best responses (§2.3) | the unit this package adds; main has no 2.3 and mentions none | yes | used at ε = 1; the sign convention agrees with §1.2 there |

Pinned declarations: all 13 Mathlib names and 6 Tau Ceti names of the README were found at the pins with the stated content (`TauCeti.variance` is in Analysis/Fourier/BooleanCube/Plancherel.lean; `Real.abs_exp_sub_one_sub_id_le` and `Real.add_one_le_exp` of the addition are in Mathlib/Analysis/Complex/Exponential.lean).

The supplier addition: RegretMinimizationAndEquilibria is on main; its Layer 2 ends with `### 2.2`, so `### 2.3` in the same form is the next unit; the unit follows the layer's style (statement, route, Checks, needs line), cites no source and derives both bounds visibly from 1.2; its two declarations use `hedge`, `OnlineAlgorithm.play` and `simplex` of the supplier's file with fully qualified names. No roadmap on main or at an open head, and neither pinned library, states a multiplicative bound for Hedge or rows against best responses.

### Mechanical checks

Direction of supply:

```text
depcheck: 81 roadmaps, 302 edges, 0 problem(s)
```

Needs of the sections:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. I did not elaborate anything (no Lean was run in this pass); the elaborated types I compared are those recorded for the 24 declarations at this head.

## Filed text

| filed section (board issue 40867) | where it is | verdict |
|---|---|---|
| Scope, statuses, owned elsewhere, notation | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded |
| §1, the hypothesis (M) | 7.1 | same |
| §1, the statement and its route | Remark of 7.1, which states it in words and names its owner | cited: ArithmeticTensorProductFormulaPartVII (the filed status gives its route as that part; its design states it as 11.2) |
| §2 | 1.1–1.4 | same |
| §3 | 3.1–3.4 | same |
| §4 | 3.5–3.8 | same, stated for a pseudometric family with the filed form as the case 𝒞_ℚ |
| §5 | 4.1–4.3 | same |
| §6 | 5.1–5.5 | same; (e) added for every class, the filed (e) kept as (e′); the CN clause cited at ArithmeticTensorProductFormulaPartII §4.5, where that text now is |
| §7 | 6.1–6.5 | same; the mesh is defined here for every family (moved down: ArithmeticTensorProductFormulaPartV is not in the merge order) |
| §8 | 7.2–7.4 and the Remark of 7.4 | same |
| §9 | 2.1, 2.2 | same |
| §10 | 2.3–2.5 | same; the filed addition to RegretMinimizationAndEquilibria after §2.2 is its new §2.3 |
| §11 | 2.6, 1.5, 2.7 | same; "variance" is called centred dispersion |
| §12 | 8.1, 8.2 | reworded |

## Beyond the filed text

The forms for pseudometric families and classes (3.5–3.8, 5.2(e), 5.3(f), 5.4, 5.5, 6.1, 6.4, 6.5, 7.1, 7.3, 7.4), each recomputed above with only the triangle inequality, the centre property or the waist; the zero class as an instance of (M_𝒞); the Checks; `Suggested.lean`; the unit RegretMinimizationAndEquilibria §2.3.

## Verified sound

- Declarations read: 24 of 24, each against its README statement and its elaborated type; 3 theorems, none padding; no `set_option`, no sorry'd data, `theorem` throughout.
- Targets read: 39 sections of 8 layers and the Conventions, Summary, Scope and supplier contracts; every route step and every constant recomputed (table above).
- Checks tested: 46 of 46 in the README and 4 of 4 in the added unit recomputed; none false, none vacuous.
- Locators verified: 139 of the 141 names in the 37 `Locators:` lines are declarations of the named OAI26lib files (the other two, "sites" and "insertion", are descriptions, not names); the definitions of Bill, Mixed, level, Sound, Strategy, the strategy class, Mesh, Batch, Room, rise and the waist were read and agree with 4.1, 1.4, 1.3, 3.8, 6.1, 7.3 and 5.2, constants included. All 14 printed locators into ATG and OAI26 hold (ATG Section 10.1 p. 38, Lemma 10.1 p. 39, 10.3 p. 41, cube exclusion p. 42, 10.4 p. 44, Section 11 p. 50, Lemma 11.1 p. 51, 15.3 p. 71; OAI26 Definition 11.1 p. 54, Proposition 11.2 p. 55, Theorem 12.1 p. 59, Lemma 12.2 p. 61, Theorem 13.1 and Lemma 13.2 p. 63, Lemma 13.3 p. 68), and the items of 8.2 I looked up (Y² = nd·Σw², J = 31/16, the rate 4d₀, d₀ + 2J′_f, the random list with a union bound, Markov's inequality) are in ATG Sections 10.3–10.4.
- Sibling citations checked: 11 of 11 (table above); ownership searched by object for fabrics, mixers, quotes and multiplicative weights on main and at the open heads: no second owner.
- Policy: only the folder and the one supplier unit change; no pull-request number, process narrative, machine path or source line number in the README, the Lean file or the unit.
- Filed text: 13 sections compared (the scope and conventions paragraphs and §§1–12 of board issue 40867); departures: none.

## Not verifiable

- That `Suggested.lean` and the supplier's file with the unit appended elaborate: no Lean was run in this pass; the statements were judged by reading and against the recorded elaborated types.
- The CN inequality for classes (ArithmeticTensorProductFormulaPartIII §6.1(a), status T2 there): the waist rests on it, and its proof is an outline of a library proof I did not check line by line.
- The validity clauses 5.4(i) and 6.4(iv): the routes are consistent with the definitions of 3.3, but hosting was not re-derived cell by cell; they are closed terms of OAI26lib (ShrinkRoutes, RefreshRoutes), read as text only.

## Source issues

- none

## For the human reviewers

- Scope rests on maintainers' decision 1: OAI26lib, ATG and OAI26 are unrefereed and machine-written (README References). The forms for general classes and the hypothesis (M) in place of the failure of a flat are the roadmap's restatements (7.1, 7.4).
- The filed §1 statement (what the press proves) is not a target here: the Remark of 7.1 states it in words and leaves it to ArithmeticTensorProductFormulaPartVII, a board design later in the merge order.
- Licence: the openai/math repository is Apache-2.0 per `sources.toml`; the definitions of `Suggested.lean` mirror Press/Net.lean in shape (vol, rate, energy, loss), with no coinciding line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c2423ce69bc83c4b6ca37f17d2cdb049402cd1cc", "job": "RT-ArithmeticTensorProductFormulaPartVI~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

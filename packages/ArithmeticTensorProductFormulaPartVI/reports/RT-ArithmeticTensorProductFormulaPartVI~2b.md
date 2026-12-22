<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43142#issuecomment-7967342344 -->
Red team round 2 pass b (claude) of b6342ba

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources, none shared beyond formulas, declaration names and one forced list of five choices (7.4 against a comment of OAI26lib Press/Geo/Strategy.lean, longest shared run 4 words); largest share OAI26lib, 37 of 37 locator lines of Layers 1–7, against 14 printed locators into ATG and OAI26 in Layer 8; contents compared with OAI26lib (the file list of Flats/Press and the imports of the cited files): independent.

**Research link:** the headline targets are the geometric half of the "press" in OpenAI's formal library (OAI26lib, 2026), the Lean counterpart of the compression lemma, Lemma 10.1 of OpenAI, *Arithmetic tensor geometry* (2026), which cites OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (2026), Sections 11–13. Rests on the README (Summary, Layer 8) and on ATG Section 10 and the library files, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance and fit: all four headlines are carried by openai/math's Lean library (unrefereed; files read at commit 25d68c0). Field: mathematics (finite metric geometry, Walsh analysis). No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and three format notes, none blocking. Every finding and note of round 1 is repaired at this head or settled with a reason that holds, and no repair introduced an error. The full pass was run again on all 39 sections, the 24 declarations of `Suggested.lean` and the unit added to RegretMinimizationAndEquilibria: no statement, Check, route step, constant, locator or supplier citation was found false or unsupported, and the filed text is carried without departure.

Source independence: 12 passages compared with 3 sources, none shared beyond formulas, declaration names and one forced list of five choices (7.4 against a comment of OAI26lib Press/Geo/Strategy.lean, longest shared run 4 words); largest share OAI26lib, 37 of 37 locator lines of Layers 1–7, against 14 printed locators into ATG and OAI26 in Layer 8; contents compared with OAI26lib (the file list of Flats/Press and the imports of the cited files): independent.

Research link: the headline targets are the geometric half of the "press" in OpenAI's formal library (OAI26lib, 2026), the Lean counterpart of the compression lemma, Lemma 10.1 of OpenAI, *Arithmetic tensor geometry* (2026), which cites OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (2026), Sections 11–13. Rests on the README (Summary, Layer 8) and on ATG Section 10 and the library files, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance and fit: all four headlines are carried by openai/math's Lean library (unrefereed; files read at commit 25d68c0). Field: mathematics (finite metric geometry, Walsh analysis). No source author matches the pull request's author.

## Round 1, finding by finding

**Pass a, F01 (P2), the conditional statuses of 2.5 and 5.2: repaired.** The Status line of 2.5 (line 276) and of 5.2 (line 618) both read "*Status:* T1.", as the filed text has them (§§10 and 6 of board issue 40867), and the Conventions (lines 20–24) no longer hold the sentence on "T1 given X". The supplier's own status stays in the contract of ArithmeticTensorProductFormulaPartII §4.5 ("status T2 there", line 1036), which I confirmed at that roadmap's head (its §4.5 is "cited" from ArithmeticTensorProductFormulaPartIII §6.1(a), whose Status line is T2). Both routes are complete from cited sections: recomputed in the table below.

**Pass a, C01, the layer citation on the needs line of 2.5: settled (applied differently), and the reason holds.** Line 272 still reads "RegretMinimizationAndEquilibria Layer 2 (its section on multiplicative weights against best responses)". RegretMinimizationAndEquilibria on main ends its Layer 2 at 2.2 and has no 2.3 until this package's unit is applied, so the signed form cannot resolve before the port; the route (line 263), the Dependencies of Layer 2 (line 328), the Scope section (line 998) and the contract (line 1053) all carry §2.3. The substitution belongs to the port.

**Pass a, C02, cube exclusion without a definition or an owner: repaired.** The Remark of 7.4 (line 890) now says that ArithmeticTensorProductFormulaPartV "is to define when a class excludes the n-cube (the distance |s Δ t|^(1/2) on the subsets of {1, …, n} is not one of its members), to build 𝒞-meshes for every class that excludes a cube, and to show that 𝒞_ℚ excludes the n-cube exactly when there is no flat over ℚ in dimension n", and the Scope section (line 989) says the same of the notion. I read that part's filed text on the board: its cube Q_k is the set of subsets of {1, …, k} with that distance, and it files both the exclusion and the equivalence. No *Needs:* line names that part.

**Pass a, C03, the class 𝒞_K cited only from inside a route: repaired.** The Conventions (line 29) now give the four facts with their owners. Each was opened at the owner's head: closedness from the compactness of ArithmeticTensorPricesPartII §8.4(c); pull-backs and positive multiples from the API of PlanarPricesInPositiveCharacteristic §1.2; insertion from the extension of §8.4(c), whose bound gives d(a, ∗) ≤ t·d(a, b) and d(∗, b) ≤ (1 − t)·d(a, b), made equalities by the triangle inequality; the two laws from §8.4(a). Step 1 of the route of PlanarPricesInPositiveCharacteristic §4.2 and step 5 of the route of ArithmeticTensorPricesPartII §8.4 say what the bullet attributes to them.

**Pass b, C01, the library's identifiers among the Lean names: repaired.** Line 21 now names five declarations that "end in the word OAI26lib uses for the same quantity". I checked each: `vol`, `rate`, `energy`, `loss` are declared in Press/Net.lean and `bank` in Press/Score.lean; the other last components differ (top, heads, packet, err, Mixed, score, Mix, total, pack there).

**Pass b, N01, sections missing from needs lines: repaired for the five sections named** (2.7 line 316, 5.5 line 678, 6.3 line 754, 6.5 line 801, 7.4 line 892), with the Dependencies paragraphs following; one further case of the same kind is N01 below.

**Pass b, N02, a second plan of the same supplier id: unchanged, and still so** (N03 below).

**Pass b, N03, the supplier's list of consumers: settled as not actionable in the package, and the reason holds**: the package carries the unit alone, and the entry goes in with the unit.

No repair introduced an error: the repaired passages were recomputed or opened at their sources (rows marked "repair" in the table below), the section check and the dependency check still pass, and `Suggested.lean` and the unit are unchanged since round 1.

## C01 — The Conventions say that each section states the form for prices beside its general form, and seven statements do not

A reader who looks in 4.2 or 6.4 for the statement about dual-test prices over ℚ, as the third bullet on families and classes promises (line 30: "each section states them beside its general form"), does not find it. The form for 𝒞_ℚ is written out in 3.5, 5.2(e′), 5.3(f), 5.5(j), 6.1, 6.5(vii) and 7.4(iv′); fairness (3.6), soundness and strategies (3.8(d), (e)), bills and their two theorems (4.1–4.3), the quote of the shrink stencil (5.4(h)), the quote of the refresh pattern (6.4(vi)) and the sound phases (7.3(iii)) are stated for a family or a class only. Nothing is lost mathematically, since the first half of the same sentence makes the price form the case 𝒞 = 𝒞_ℚ. The sentence would be true as "the sections that the later parts cite for prices state that case beside the general form (3.5, 5.2, 5.3, 5.5, 6.1, 6.5, 7.4); elsewhere it is the case 𝒞 = 𝒞_ℚ".

## C02 — The Examples line of Layer 8 names an example that the layer does not contain

Line 948 lists "The two potentials of difference 1 on the loop of 1.3". The loop of 1.3 has this roadmap's potential computed (6 at the weight (1, 1), line 107), but the energy Y² = nd·Σ w² of ATG, the other potential of item 1 of 8.2, is evaluated on it nowhere, and "of difference 1" reads at first as two potentials that differ by 1. Would either give the second value where 8.2 states item 1, or reword the line as "the potential of 1.3 on its two-lane loop, against the energy of ATG (item 1 of 8.2)".

## N01 — Three needs lines reach a section they use only through another

The route of 6.4(v) takes the bound 2^span(b)·π(b, ∗) ≤ 2^k "by (ii)", which is 6.2(ii), and the pattern is built on span(b); the needs line (line 781) lists 6.3 but not 6.2. Likewise 3.5 and 3.6 use the supplies, caps and ε of the market of 3.1 (lines 415, 431). Would add §6.2 to the first and §3.1 to the other two, and to the Dependencies paragraphs; all are earlier sections, so no cycle arises.

## N02 — CATZeroSpaces §1.1 has a contract for 5.2 but is on no needs line

The contract (line 1040) gives 5.2 as its use, and the route of 5.2 names it only to identify the inequality of ArithmeticTensorProductFormulaPartII §4.5 (line 606); the filed needs of the waist list it. Would either add `CATZeroSpaces §1.1` to the needs line of 5.2 or say in the contract that it is a comparison, as the contract of RegretMinimizationAndEquilibria §1.2 does.

## N03 — A second plan on the board adds the same id to RegretMinimizationAndEquilibria

The design of ArithmeticTensorProductFormulaPartIV (later in the merge order) plans a §2.3 of RegretMinimizationAndEquilibria with parts (a) and (b) and cites "§2.3(a)" and "§2.3(b)"; this package's unit has two unlabelled bullets. The second to merge renumbers its addition and its citations.

## Running tables

### Declarations of `Suggested.lean` (24; no `variable` line, every binder in its own signature)

| declaration | section, instance context | README | values computed | result |
|---|---|---|---|---|
| `dyadicHead`, `dyadicHeads`, `dyadicPacket` | Packets; none | 1.1 | k = 2, u = 1: H_1 = {00, 01}, P_1(01) = {01, 11}; k = 0: one vector | agree |
| `PortFrame`, `LaneFabric` | Fabrics; none | 1.2 | port (d, out) = `Sum.inl d`; send adds the lane | agree |
| `LaneFabric.vol`, `rate`, `energy` | `Fintype D`, `X`, `B` as used | 1.3 | loop on ℤ/2: vol(∗) = 2, rate(∗) = 4/2 = 2, energy = 8 | agree |
| `packetError`, `loss`, `IsMixed` | `Fintype D`, `B`, `Y` | 1.4 | half-loaded pack: per level 2^(k+u) + 2·2^(k+u−2); 6048 ≤ 7168 (k = 6), 24384 > 16384 (k = 7) | agree |
| `repack` | `AddCommGroup X`, `X'` | 1.5 | send′ = σ⁻¹∘send∘σ: σ(σ⁻¹(x′) + x) = x′ + σ(x) | agree |
| `laneCharacter` | none | 2.1 | `TauCeti.walsh S x` = ∏_(i∈S) (−1)^(x_i) at the support of w | agree |
| `LaneMixer`, `LaneMixer.penalty` | none | 2.3 | n = k = 1: L(id, 1) = 1 + 0, L(id, 0) = 1 + 2 = 3 | agree |
| `IsMixerDeck`, `exists_laneMixer_deck` | none | 2.5(iii) | k = 0: Σ_t L = N ≤ 4N; n = h = k = l = 0: N = 1, one mixer, no w ≠ 0 | true as typed |
| `packScore`, `LaneMixer.bank` | `Fintype D` | 2.7 | score sums the roles (ports and `none`), levels 0..k, heads | agree |
| `isMixed_repack_of_bank_le` | `Fintype D`, `B` | 2.7(v) | a deck exists only for n = h + k; loss ≤ 4(k + 1)·2·energy; B = ∅ or D = ∅: 0 ≤ 0 | true as typed |
| `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsPseudometricClass` | `Finite I`, `Nonempty I` in each field | Conventions | bodies equal, field by field, to `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsWireMetricClass` of ArithmeticTensorPricesPartII at its head | agree |
| `dist_le_of_far_pair` | `Finite I`, `Nonempty I` | 5.2(e) | d(m, c)² ≤ 0.00049975, d(m, y)² ≤ 0.75049975; 0.0224 + 0.8663 ≤ 0.99 | true given the CN inequality for classes |

Headlines (Summary): certificates (4.2(i), 4.3(ii)), the waist (5.2(e)), strategies from meshes (7.4(iv)), mixers (2.5(iii), 2.7(v)). The waist and the two mixer statements are stated; certificates, strategies and the case of dual-test prices are named in the module docstring as not statable, with the missing carriers (moves, patterns, validity, quotes, outcomes; dual-test prices), none of which the pins have. No declaration is padding: each definition is used by one of the three theorems, and none of the three follows from one library lemma.

### Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(iii), API | k = 0; k = 2, u = 1; u ≥ k | 1·1 = 1; P_1(0) = {0, e_0} = P_0(0) ⊔ (e_0 + P_0(0)); τ_u = 0 | holds | none |
| 1.2 Checks | ℤ/3, lanes (1, 2) and (1, 1) | x + 3 = x; x + 2 ≠ x | hold | none |
| 1.3(i), (ii), API | loop on ℤ/2; empty fabric; live base | W = 2, Σ load = 4, level 3, V = 4, potential 6; level = 1 at n = 0; level·#live > Σ total/#X when a base is live | holds | none |
| 1.4 API, Checks | half-loaded pack | squared error ≤ 2^u·Σ(vol − rate)² ≤ 2^u·Σ vol²; loss = 1.5·2^k(2^k − 1) | holds | none |
| 1.5 Check | swap of 1, 2 on ℤ/4 | 0 → 2, 1 → 3, 2 → 1, 3 → 0 | holds | none |
| 2.1(i), (ii) | f = (3, 1); s = {1} ⊂ ℤ/2; c ≡ 0; s ⊂ ℤ | 20 = 2·10; 12 = 16 − 4; −1; 0; c(0) ∈ {0, 1} | holds | none |
| 2.2(a)–(c) | H = 0, Γ, {00, 10} | 4·4 = 16 = 2·(4 + 4); over H: 8 | holds | none |
| 2.3 | n ≠ h + k; w = 0 | 2^(h+l+k) ≠ 2^(n+l); L = 2^(k+1) − 1 ≤ (k + 1)2^k | holds | none |
| 2.4(ii) | shear at b with b_j = 1; k = 2 | (e_j + b)_j = 0, so an involution fixing P_j(0) and the low part; μ′(e_j + i) = μ(b + i); Σ_(b_j = 1) χ = −Σ_(b_j = 0) χ ≤ 0; Σ_w L = 3 + 2 = 5 ≤ 9 | holds | none |
| 2.5(iii) (repair: Status) | n = k = 10; k = 0; n + l = 0 | R·ln #cols ≤ (k + 1)2^k(n + l) ≤ v·N; 3vN ≤ 4N(k + 1); 1024²·6.9305/8 ≈ 9.08·10⁵ | holds from §2.3 of the supplier alone | none |
| 2.6(i)–(iii) | f = (3, 1), one pack bit | 26; 52 = 3·16 + 4; 26 − 2 = 24 | holds | none |
| 2.7(v), Check | k = 7 after the swap | 128 + 2·32 = 192 ≤ 16384; Σ_ρ vol² ≤ 2·load² | holds | none |
| 3.1, 3.5–3.7 Checks | two sites; zero demand; kept (3, 5) | one-way market not connected; quotes x ≥ 1, x ≥ 1/2; φ = 0; best mode 0 | hold | none |
| 3.5, 3.6, 3.8, 6.1 in 𝒞 | 𝒞′ ⊆ 𝒞; 𝒞(S) = ∅ | more quotes for 𝒞′; fair for 𝒞′ ⇒ fair for 𝒞; sound for 𝒞 ⇒ sound for 𝒞′; all x ≥ 0 quotes | directions right | none |
| 4.1, 4.2(i) | steps 1–7 | Σ drift² = energy + loss ≤ 9(k + 1)·energy; N·Σ drift² ≤ δ²V²; √128 ≤ 16, √2 ≤ 2; busy does not depend on y, so n′ ≤ #S·N; 100·8 = 800; q₀ + r + 1600r | rates as defined | none |
| 4.3(ii), (iii) | r = 0, 1 | C′ ≥ a′·cost, c_n, a′·#R gives C′(tax + 1)·#positions; c_V(0) = 3bα(1 − r) | holds | none |
| 5.1(d), Checks | #s = 16, μ = (3, 1) | 2 + 1 ≤ 4; 6w₁ + 2w₂ ≤ 8w₁ + 4w₂; 2 > 0; walks of o, (∗, e), (e, ∗) | holds | none |
| 5.2(e) (repair: Status) | Euclidean lens; ℓ∞ four points; zero class | 0.8663; CN at z = y reads 1 ≤ 0; hypothesis 0 ≥ 0.999 fails | holds given clause (f) | none |
| 5.3(f), (g) | far, near; 0, 1, 2 moved labels | 0.99 + 0.01 = 1; 0.999 ≤ 0.99992; weight of ϱ ≥ #s/2 ≥ #s/8 | holds | none |
| 5.4(h), 5.5(j) | #D = 1, 6 | G = 16, 384; 16, 2401 directions; α = 8(…), 343(…); N·2^k = n | holds | none |
| 6.1 Checks | 𝔽₂^e; path on 25 points | (M − 1)/M < 3; (M − 1)² > M for M ≥ 4; 156/25 = 6.24 | hold | none |
| 6.2(i), (ii) | single base; k = 3; span(b′) = 0 with no admissible t | P_(k+1) ≤ P_k + 1/2; cuts 3, 3, 1, 0; 2·P_k(b′) > 2^k still holds; count ≤ 5·#live | holds | none |
| 6.3(iii), 6.4(v), (vi), 6.5(vii) | room; span(b) = 0; #D = 6 | 8g² + M/4 ≤ 3M/4; g ≤ M; 48Ξ + 3M·drift; N·2^k ≤ 8n; 2704 ≤ 4096 | holds | none |
| 7.1 | zero class; r = 1 | path on 2 points, d = 2, M = 2 = max(2, 2)¹ | holds | none |
| 7.2(i), (ii) | d = 1, 2 | 16·8 = 128 ≤ 1024; 144; 104992 ≤ 144⁴ | holds | none |
| 7.3(iii), 7.4(iv) | constants | 0.999992999992 < 1; β_(i+1)·3α_i < β_i; 1633.999992 ≤ 2500; last > 9.21·10⁶ | holds | none |
| Conventions, 𝒞_K a class (repair) | t = 0, 1/2, 1; constant map | both fractions forced by the triangle inequality; constant pull-back is the zero pseudometric | holds | none |
| Remark of 7.4 (repair) | n = 1 | the 1-cube is two points at distance 1 | consistent with the filed text of the part named | none |
| Addition §2.3 | ε = 1, y = 1; ε = 2; n = 1; one column | e ≤ 3; e² > 7; y² ≤ εy on [0, ε] gives W_(t+1) ≤ W_t(1 + (1 + ε)η⟨p_t, u_t⟩); (R/ε)·log #κ ≤ εvN | holds | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 5.2, 7.1 | ArithmeticTensorPricesPartII §6.2 | yes (open head) | yes | the four properties; insertion with both fractions |
| Conventions | ArithmeticTensorPricesPartII §6.1 | yes (open head) | yes | Busemann convexity and the crossing inequality, as restated in Lean |
| Conventions, 3.5, 5.2, 6.1 | ArithmeticTensorPricesPartII §8.4 | yes (open head) | yes | dual-test prices and d_p; (a) laws; (c) compactness and the extension q ≤ (1 − t)·p∘f + t·p∘g; route step 5 for ℚ |
| Conventions, 3.5, 5.2, 6.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes (open head) | yes | (a) d_p is a pseudometric; API: x ↦ c·q(g_*x) with wire pseudometric c·d_q∘g |
| Conventions, 5.2 | PlanarPricesInPositiveCharacteristic §4.2, route step 1 | yes (open head) | yes | 𝒞_K is a class, for every field K |
| 5.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes (open head; earlier in the merge order) | yes | clause (f), with d(x, o) = t·d(x, y); "cited" from ArithmeticTensorProductFormulaPartIII §6.1(a), status T2 there |
| 5.2 (route, prose) | CATZeroSpaces §1.1 | yes (main) | yes | the CN inequality at a midpoint (N02) |
| 2.1, 2.2 | BooleanFunctionAnalysis §§1.1–1.4 | yes (main) | yes | `walsh`, `walshCoeff` as an average, expansion, Plancherel, normalised convolution |
| 2.2 | FourierDeligneTransform §0.2 | yes (main) | yes | the transform of the indicator of a subspace |
| 2.5 (prose) | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | Hedge and the additive bound Δ·(T·log n/2)^(1/2) |
| 2.5 | RegretMinimizationAndEquilibria Layer 2, the section on multiplicative weights against best responses (§2.3) | the unit this package adds; Layer 2 on main ends at 2.2 and mentions no 2.3 | yes | used at ε = 1 |
| §2.3 (addition) | RegretMinimizationAndEquilibria 1.1, 1.2 | yes (main) | yes | `simplex`, `OnlineAlgorithm.play`, `hedge` with weights exp(η·S) |

The supplier addition: `### 2.3` after `### 2.2`, the last unit of Layer 2 on main, in that unit's form; statement, derivation, Checks and a needs line in the layer's style; no source cited, both bounds derived from 1.2 with a linear bound in place of Hoeffding's lemma, which I redid; no gap, no record line. Its two declarations use `hedge`, `OnlineAlgorithm.play` and `simplex` of the supplier's file by full name. No roadmap on main or at an open head, and neither pinned library, states a multiplicative bound for Hedge or rows against best responses.

### Mechanical checks

```text
depcheck: 83 roadmaps, 328 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. No Lean was run in this pass; the elaborated types compared are those recorded for the 24 declarations at this head, and the file is unchanged since the round in which it was elaborated.

## Filed text

| filed section (board issue 40867) | where it is | verdict |
|---|---|---|
| Scope, statuses, owned elsewhere, notation | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded |
| §1, the hypothesis (M) | 7.1 | same |
| §1, the statement and its route | Remark of 7.1 | cited: ArithmeticTensorProductFormulaPartVII, the roadmap the filed status names as its route |
| §2 | 1.1–1.4 | same |
| §3 | 3.1–3.4 | same |
| §4 | 3.5–3.8 | same, for a pseudometric family, the filed form being the case 𝒞_ℚ |
| §5 | 4.1–4.3 | same |
| §6 | 5.1–5.5 | same; Status T1 as filed; (e) for every class with the filed (e) as (e′) |
| §7 | 6.1–6.5 | same; the mesh defined here for every family |
| §8 | 7.2–7.4, Remark of 7.4 | same |
| §9 | 2.1, 2.2 | same |
| §10 | 2.3–2.5 | same; Status T1 as filed; the filed addition is the new §2.3 of the supplier |
| §11 | 2.6, 1.5, 2.7 | same; "variance" is "centred dispersion" |
| §12 | 8.1, 8.2 | reworded |

## Beyond the filed text

The forms for pseudometric families and classes (3.5–3.8, 4.1–4.3, 5.2(e), 5.3(f), 5.4, 5.5, 6.1, 6.4, 6.5, 7.1, 7.3, 7.4); the zero class as an instance of (M_𝒞); the list of the class properties of 𝒞_K with their owners; the Checks; `Suggested.lean`; the unit RegretMinimizationAndEquilibria §2.3.

## Verified sound

- Declarations read: 24 of 24 (21 definitions and structures, 3 theorems) and the 2 of the addition, each against its README statement and its recorded elaborated type. No `set_option`, no sorry'd data, `theorem` throughout, a docstring on each.
- Targets read: 39 sections of 8 layers, with the Summary, Conventions, consumers table, Scope and contracts; every route step and constant recomputed (table above).
- Checks tested: 46 of 46 in the README and 4 of 4 in the unit; none false, none vacuous.
- Locators verified: all 14 printed locators into ATG and OAI26 (ATG Section 10.1 p. 38, Lemma 10.1 p. 39, Section 10.3 p. 41, cube exclusion p. 42, Section 10.4 p. 44, Section 11 p. 50, Lemma 11.1 p. 51, Section 15.3 p. 71; OAI26 Definition 11.1 p. 54, Proposition 11.2 p. 55, Theorem 12.1 p. 59, Lemma 12.2 p. 61, Theorem 13.1 and Lemma 13.2 p. 63, Lemma 13.3 p. 68). Of OAI26lib, 28 files opened at commit 25d68c0 (5 in full, the others at the declarations cited), among them those round 1 left unread: Press/Result.lean (the instance ignores 1 ≤ k), Tune.lean (armed takes the strategy from the strategy class at the rates of the stamp class; cut rates r^10000 and r^30000; M ≥ complexity⁸), Iteration.lean (501·S cycles; compressed), Compressed.lean (target E/r^4000), Finale.lean (feedback), Sale.lean (the fee's counter is lo + hi), Protocol.lean (the bank of each deck member), Euc/Mesh.lean and MeshProof.lean, T/Exact/Laws.lean and Flats/Proof.lean (Laws.hwAssembled). The definitions of Market, Shape, Layout, Routes, Plan, Pattern, Hosted, Valid, Quote, Fair, Sound, Strategy, the strategy class, Fee, kept, best, pile, Outcome, Bill, level, err, loss, Mixed, top, heads, packet, Mix, rounds, score, bank, diffuse, cut, span, schedule, Batch, Room, Mesh, rise, coeff and the waist agree with the README, constants included. In the 82 files of the folder Press that I could search, the flat hypothesis is named in five (FeedbackAPI, Technique, Geo/Strategy, Tune, Iteration), and Result.lean passes it on unnamed: the six places the Remark of 7.1 lists.
- Library names at the pins: the 13 Mathlib names and 6 Tau Ceti names of the README, and the 2 Mathlib names of the unit, are present with the statements used.
- Sibling citations checked: 12 of 12 (table above). Ownership searched by object (fabrics, mixers, packets, classes of pseudometrics in Lean, multiplicative weights) on main and at the open heads: no second owner, and no declaration of the file or of the unit shares a fully qualified name with another roadmap's.
- Policy: the pull request changes only this package's folder with its reports and the one supplier unit; no pull-request number, process narrative, machine path or source line number in the README, the Lean file or the unit.
- Filed text: 13 sections compared (the scope and conventions paragraphs and §§1–12 of board issue 40867); departures: none

## Not verifiable

- The CN inequality for classes (ArithmeticTensorProductFormulaPartIII §6.1(a), status T2 there), on which the waist and so `dist_le_of_far_pair` rest: I checked that hypotheses and conventions match across the three roadmaps and that the crossing inequality forces the parallelogram law for a norm, not the outline's proof.
- That `Suggested.lean` and the supplier's file with the unit appended elaborate: no Lean was run in this pass.
- The validity clauses 5.4(i) and 6.4(iv): consistent with 3.3, but hosting was not re-derived cell by cell; they are closed terms of OAI26lib (ShrinkRoutes, RefreshRoutes), which I did not open.
- "Proved in OAI26lib" was read, not built.

## Source issues

- none

## For the human reviewers

- Scope rests on maintainers' decision 1: OAI26lib, ATG and OAI26 are unrefereed and machine-written (README References). OAI26lib states the waist, quotes and strategies for dual-test prices over ℚ; the forms for arbitrary classes are this roadmap's restatements.
- The filed §1 statement (what the press proves) is not a target here: the Remark of 7.1 states it in words and leaves it to ArithmeticTensorProductFormulaPartVII, a board design later in the merge order.
- Licence: openai/math is Apache-2.0 per `sources.toml`, with an unfilled copyright placeholder per the filed text; the definitions of `Suggested.lean` follow Press/Net.lean, Score.lean and Lane.lean in shape, under other names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b6342ba30814b11a2e69e0c675e3a537ea088efd", "job": "RT-ArithmeticTensorProductFormulaPartVI~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

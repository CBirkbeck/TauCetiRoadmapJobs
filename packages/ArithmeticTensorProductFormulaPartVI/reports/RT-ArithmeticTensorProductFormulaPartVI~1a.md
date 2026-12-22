<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43142#issuecomment-7965291579 -->
Red team round 1 pass a (claude) of c2423ce

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources, none shared beyond formulas and declaration names; largest share OAI26lib, 37 of 37 locator lines (ATG and OAI26 are cited in Layer 8 only); contents compared with OAI26lib's files: independent (the mixer precedes the patterns, several files feed one section and one file several, and where sections follow files the needs lines force the order).

**Research link:** the roadmap restates the geometric half of the formal proof, in OAI26lib (OpenAI, 2026), of the compression step that ATG (OpenAI, 2026) states as Lemma 10.1 and uses in its Sections 11 and 15.3; this rests on the README's Layer 8 and on ATG, which I opened. No refereed text states these notions.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance: every headline (2.5, 2.7, 4.2, 4.3, 5.2, 7.4) is carried by openai/math's Lean library, unrefereed, files opened. Field: mathematics (combinatorics, metric geometry). The pull request's author is no author of a source.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The waist (5.2) and the short deck (2.5) are filed with status T1, and the README gives them a conditional status that its own convention makes weaker

   A reader who looks up the status of the waist finds "T1 given ArithmeticTensorProductFormulaPartII §4.5 (cited there from ArithmeticTensorProductFormulaPartIII §6.1(a), T2)" (the Status line of 5.2, line 618), and the Conventions (line 22) say that a status "T1 given X" inherits the status of X. Read together, the waist has the status of an outline (T2), and so, silently, does everything that rests on it: 5.3(f), 5.4(h), 5.5(j), 7.3(iii) and 7.4(iv), which all carry an unqualified T1. The filed text gives the whole of its §6, the waist (e) included, "Status: T1" (the filed text, §6, board issue 40867), and its definition of T1 is the one the README keeps: the route is complete from Mathlib, the cited roadmap sections and earlier sections. By that definition the route of 5.2 is T1 as it stands: insertion (ArithmeticTensorPricesPartII §6.2), the CN clause (ArithmeticTensorProductFormulaPartII §4.5), then 4d(m, c)² ≤ 1 − 0.998001 = 0.001999 ≤ 4·(1/20)², 4d(m, y)² ≤ 4 − 0.998001 = 3.001999 ≤ 4·(9/10)², and 1/20 + 9/10 = 0.95 ≤ 0.99. The same holds for 2.5 (line 276, "T1 given RegretMinimizationAndEquilibria §2.3"; the filed text, §10, has "Status: T1"), where "inherits the status of X" has no meaning at all, since the cited section carries no such status.

   The smallest repair: write "*Status:* T1." on both lines, as filed, and delete the sentence "A status "T1 given X" inherits the status of X" from the Conventions. What the supplier's own status is stays where the README already says it, in the contract of ArithmeticTensorProductFormulaPartII §4.5 ("status T2 there", line 1036). I grade this P2 and not P1 because the locator lines keep "proved in OAI26lib" for both statements; only the route status was made conditional.

**Summary.** One finding (P2), on a status that departs from the filed text; three small corrections; none on the mathematics. Every Check, route and constant I recomputed holds, the three Lean theorems say what the README says, every supplier citation resolves to a section that states what is used, and the supplier addition is sound.

## C01 — The *Needs:* line of 2.5 cites a whole layer of RegretMinimizationAndEquilibria where one section is used

Line 272 reads "RegretMinimizationAndEquilibria Layer 2 (its section on multiplicative weights against best responses)", while the route, the Status line, the Dependencies of Layer 2, the Scope section and the contract all cite §2.3. A reader of the *Needs:* line alone cannot tell which unit of that layer the deck rests on, and a tool that makes citations follow a renumbered addition finds no id on this line. When the roadmap is ported and the unit is in the supplier, the line would read `RegretMinimizationAndEquilibria §2.3`.

## C02 — "A class that excludes a cube" is used in the Remark of 7.4 and in the Scope section without a definition, and an equivalence about it is asserted with no owner

The Remark of 7.4 (line 890) says that for 𝒞_ℚ "excluding the n-cube amounts to having no flat over ℚ in dimension n", and the Scope section (line 989) names "classes that exclude a cube". Neither this roadmap nor any roadmap it cites defines that notion or proves that equivalence: the filed text attributes both to the family's part on such classes, which is not yet a roadmap one can open. The sentence would be true to its sources if it said so: "ArithmeticTensorProductFormulaPartV is to define when a class excludes a cube, to build 𝒞-meshes for such classes, and to show that for 𝒞_ℚ this means that no flat over ℚ exists in that dimension". No stated result uses it.

## C03 — That 𝒞_K is a class is used by four statements and is cited only from inside a route

5.2(e′), 5.3(f), 5.5(j) and 7.4(iv′) apply statements about classes to 𝒞_ℚ, and the Conventions (line 29) support this by "step 1 of the route of PlanarPricesInPositiveCharacteristic §4.2". I opened that step: it does prove, for every field K, closedness, pull-backs and multiples, insertion with both equalities, and the two laws, so the citation holds. But a step of a route is not a target of that roadmap and has no name an implementer can search for. The Conventions bullet would be safer with the three facts it rests on beside it (ArithmeticTensorPricesPartII §8.4(a) and (c), PlanarPricesInPositiveCharacteristic §1.2), which the README already cites elsewhere; ArithmeticTensorPricesPartII §8.4, step 5 of its route, says the same for ℚ.

## Supplier citations of the changed sections

Every section is new. Roadmaps not on main were read at the heads the section check names.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | BooleanFunctionAnalysis §§1.1–1.4 | yes (main) | yes | `walsh` multiplicative, expansion, Plancherel, normalised convolution with product coefficients; `walshCoeff` is an average, so f̂ = 2^(h+l)·coefficient |
| 2.2 | BooleanFunctionAnalysis §1.4 | yes (main) | yes | the convolution x ↦ 𝔼_y f(y)g(x − y); g = #Γ·(f ∗ 1_H) |
| 2.2 | FourierDeligneTransform §0.2 | yes (main) | yes | API: the transform of the indicator of U is #U times the indicator of U^⊥; nondegenerate means ψ(1) − 1 a unit, here −2 in ℝ |
| 2.5 | RegretMinimizationAndEquilibria Layer 2 (§2.3) | the unit this package adds; Layer 2 on main ends at 2.2 and nothing there mentions 2.3 | yes | rows against best responses at ε = 1 (C01 on the form of the line) |
| 2.5 (prose) | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | regret ≤ Δ·(T·log n/2)^(1/2), so the average is v + R·(ln #J/(2T))^(1/2) |
| 3.5, 6.1 | ArithmeticTensorPricesPartII §8.4 | yes (open head) | yes | dual-test prices and d_p; (a) laws; (c) compactness and insertion |
| 3.5, 6.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes (open head) | yes | (a) d_p is a pseudometric; API: pull-backs and multiples |
| 5.2, 7.1 | ArithmeticTensorPricesPartII §6.2 | yes (open head) | yes | the four hypotheses on a class; insertion at a fraction as the passage to I ⊔ {∗} |
| 5.2 | ArithmeticTensorPricesPartII §8.4 | yes (open head) | yes | (c): q ≤ (1 − t)·p∘f + t·p∘g gives d(a, ∗) ≤ t·d(a, b), d(∗, b) ≤ (1 − t)·d(a, b) |
| 5.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes (open head) | yes | clause (f): d(o, z)² ≤ (1 − t)d(x, z)² + t·d(y, z)² − t(1 − t)d(x, y)² for o at fraction t; status "cited" from ArithmeticTensorProductFormulaPartIII §6.1(a), which is there with status T2 |
| 5.2 | PlanarPricesInPositiveCharacteristic §4.2 | yes (open head) | yes, in step 1 of its route | for every field K (C03) |
| 5.2 (prose) | CATZeroSpaces §1.1 | yes (main) | yes | the CN inequality at a midpoint |
| §2.3 (addition) | RegretMinimizationAndEquilibria 1.1, 1.2 | yes (main) | yes | `simplex`, `OnlineAlgorithm.play`, `hedge` with weights exp(η·S) |

## The adversarial pass

24 declarations of `Suggested.lean` (21 definitions and structures, 3 theorems, no section variables: every binder is in its own signature) and the targets of the 39 sections of the README. I ran no Lean; elaborated types were read from the worker's signature listing and compared with the README by hand.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `dyadicHead`, `dyadicHeads`, `dyadicPacket`; 1.1(iii) | k = 2, u = 1; k = 0 | H_1 = {00, 01}; P_1(01) = {01, 11}; #P_1·#H_1 = 2·2 = 4; k = 0: 1·1 = 1 | holds | none |
| 1.2 goodness | ℤ/3, lanes 1 and 2; lanes 1 and 1 | x + 1 + 2 = x; x + 2 ≠ x | Checks true | none |
| 1.3(i), (ii), API | two-lane loop; empty fabric | load 2, W = 2, Σ load = 4; n = 2, level = ⌊4/2⌋ + 1 = 3, energy 8, V = 4, potential 6; n = 0 gives level 1; n·level ≤ 2W + n reads 6 ≤ 6 | holds | none |
| `vol`, `rate`, `energy` against 1.3 | ρ = ∗ | (Σ_x Σ_p w)/#X = Σ_p mean | agree | none |
| `packetError`, `loss`, `IsMixed`; 1.4 Checks | half-loaded pack, k = 6, 7 | per level 2^(k+u) + 2·2^(k+u−2); loss 1.5·2^k(2^k − 1) = 6048 ≤ 7168 and 24384 > 16384 | Checks true | none |
| `repack`; 1.5 | swap of 1, 2 on ℤ/4 | conjugate of x + 1: 0 ↦ 2, 1 ↦ 3, 2 ↦ 1, 3 ↦ 0, no translation | Check true; σ(σ⁻¹(x′) + x) = x′ + σ(x) | none |
| `laneCharacter`; 2.1(i) | h = 1, f = (3, 1) | f̂ = (4, 2); 16 + 4 = 2·10; 2·(3 + 3) = 12 = 16 − 4 | holds | none |
| 2.1(ii) | s = ∅; s = {1} ⊂ ℤ/2; c(0) = 0 | 0; −1 (not closed); c ≡ 0, sum 0 | holds | none |
| 2.2(a)–(c) | Γ = 𝔽₂², H = ⟨(1, 0)⟩, f = 1_H; H = 0; H = Γ | 4·(2² + 0²) = 16 = 2·(4 + 4); over H instead 8 | holds | none |
| `LaneMixer`, `penalty`; 2.3 | n = k = 1; n ≠ h + k; w = 0 | L(id, 1) = 1 + 0, L(id, 0) = 3; cardinalities 2^(h+l+k) ≠ 2^(n+l); Σ_u 2^u = 2^(k+1) − 1 | holds | none |
| 2.4(ii) | k = 2, h = l = 0; the shear | 6 mixers, Σ_w L = 3 + 2 = 5 ≤ 9; shear: pack coordinate j of e_j + b is 1 + 1 = 0, so it is an involution fixing P_j(0); ℓ_(j+1)(μ′) = ℓ_j(μ)(1 + χ_w(μ(b))) | holds | none |
| `IsMixerDeck`, `exists_laneMixer_deck`; 2.5(iii) | k = 0; n + l = 0; n = k = 10 | Σ_t L = N ≤ 4N; no column; R/v = 2^k, ln #J ≤ n + l, N = (n + l + 1)2^k ≥ (R/v)ln #J, bound 3Nv ≤ 4Nv; Hedge: 1024²·6.9305/8 ≈ 9.08·10⁵ | holds | none |
| 2.6(i)–(iii) | n = k = 1, f = (3, 1) | dispersion 9 + 1 + 16 = 26; 2·26 = 3·16 + 1·4; centred 2; 26 − 2 = 24 = 3·16/2 | holds | none |
| `packScore`, `bank`, `isMixed_repack_of_bank_le`; 2.7(v) | k = 7 repair; B = ∅; n ≠ h + k | loss 128 + 2·32 = 192 ≤ 16384; Σ_ρ vol² ≤ 2·load², so loss ≤ 4(k + 1)·2·energy; 0 ≤ 0; no mixer | holds | none |
| 3.1, 3.5, 3.6, 3.7 Checks | two sites | "equals t" passes vacuously; quote iff x ≥ 1, resp. ≥ 1/2; zero demand forces φ = 0; kept (3, 5) gives best mode 0 | Checks true | none |
| 3.5, 3.6, 3.8 monotonicity in 𝒞 | 𝒞′ ⊆ 𝒞 | quotes grow, fair fees shrink to those of 𝒞′ ⊆ those of 𝒞, soundness passes from 𝒞 to 𝒞′ | directions right | none |
| 4.1 Checks | k = 0, 10, 20 | δ = 8.485, 0.8795, 0.0380; α = 5·4·1 = 20 | true | none |
| 4.2(i) | steps 1–7 redone | N·Σdrift² ≤ (8n/2^k)·9(k + 1)·energy = δ²V²; r = 1: (128)^(1/2) ≤ 16, 2^(1/2) ≤ 2; r = 0: 8V² ≤ 9V²; sum gives c_W, c_V, c_n exactly as defined | holds | none |
| 4.3(ii), (iii) | r = 0, r = 1 | c_W = 0.999992a; 1601.999992a + 32bα; c_V(0) = 3bα(1 − r) | holds | none |
| 5.1(d) | #s = 16, μ = (3, 1) | 2 + 1 = 3 ≤ 4; 6w₁ + 2w₂ ≤ 8w₁ + 4w₂; four slots on 1: 2 > 0 | holds | none |
| `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsPseudometricClass` | field by field against ArithmeticTensorPricesPartII | the same seven fields, same binders, as its `IsWireMetricClass`; the two laws as its 6.1 | agree | none |
| `dist_le_of_far_pair`; 5.2(e) | Euclidean lens; ℓ∞ four points; zero class | 0.8663 ≤ 0.99; ℓ∞: c is a midpoint and CN at z = y reads 1 ≤ 0, so not a member; zero class: 0 ≥ 0.999 fails | holds given the CN clause | R01 on its status |
| 5.3(f), (g) | far and near labels | 0.99 + 0.01 = 1; 0.999 ≤ 0.99992; weight of ϱ ≥ #s/2 and (#s/8)ϱ ≥ #s(1 − q₀) − (#s/8)w(d) | holds | none |
| 5.4(h), 5.5(j) | #D = 1, 6 | G = 16, 384; 16 and 2401 directions; α = 8(1 + 2c), 343(1 + 2c); N·2^k = n | holds | none |
| 6.1 Checks | 𝔽₂^e; path on 25 points | (M − 1)/M < 3; (M − 1)² > M for M ≥ 4; 156/25 = 6.24 > 3 | true | none |
| 6.2(i), (ii) | one base; k = 3 | P_j = 2s(1 − 2^(−(j+1))); cuts 3, 3, 1, 0; count ≤ 1 + 2·2 = 5 ≤ 8 per live base | holds | none |
| 6.3(iii), 6.4(v), (vi), 6.5(vii) | room | 8g² + M/4 ≤ 3M/4; (16Ξ/M + drift)·3M = 48Ξ + 3M·drift ≤ quote; #D = 6: 2704 ≤ 4096, > 2048 | holds | none |
| 7.1 | zero class | path on 2^r points, d = 2, M = 2^r = max(2, 2)^r | holds | none |
| 7.2(i), (ii) | d = 2 | 144 ≤ 1024; 104992 ≤ 144⁴ = 429981696 | holds | none |
| 7.3(iii), 7.4(iv) | constants | 1.000001·0.999992 = 0.999992999992; 1633.999992 ≤ 2500; last > 9.21·10⁶ | holds | none |
| addition §2.3, both bounds | n = 1; ε = 1, y = 1; ε = 2; one column; N = 0 | S ≤ (1 + ε)S; e ≤ 3; e² > 7; log 1 = 0; with y² ≤ εy on [0, ε], W_(t+1) ≤ W_t(1 + (1 + ε)η⟨p_t, u_t⟩); (R/ε)log#κ ≤ εvN | holds | none |

## Verified sound

- Declarations read: 24 of `Suggested.lean` and 2 of the addition. Targets read: all 39 sections, every line. Checks tested: 46, all recomputed and true, none vacuous.
- Headline theorems: the short deck, the mixed repacking and the waist are stated; certificates (4.2(i), 4.3(ii)), strategies from meshes (7.4(iv)) and the case of dual-test prices are named in the module docstring as not statable, with the missing carriers. No padding: each of the 21 definitions is used by one of the three theorems.
- Library names at the pins: the 12 Mathlib lemmas and definitions that carry a statement (the addition's two included) and 5 of Tau Ceti, all present with the statements the README uses (`Submodule.sum_addChar_dotProduct` asks a domain and a primitive character; ℝ and the sign character of ZMod 2 qualify).
- Sibling citations checked: 13 (table above). No declaration name of this file or of the addition occurs in another roadmap's Lean file, on main or at an open head.
- Locators verified: 12 of ATG and OAI26 by printed page (ATG Section 10.1 p. 38 and Lemma 10.1 p. 39, Sections 10.3 p. 41, 10.4 p. 44, 11 p. 50, Lemma 11.1 p. 51, Section 15.3 p. 71, cube exclusion p. 42; OAI26 Definition 11.1 p. 54, Proposition 11.2 p. 55, Theorem 12.1 p. 59, Lemma 12.2 p. 61, Theorem 13.1 and Lemma 13.2 p. 63, Lemma 13.3 p. 68), and the constants of 8.2 (31/16, Y² = nd·Σw², ρ, d₀ + 2J′_f, log D₀, 4d₀, the union bound, Markov). Of OAI26lib I opened 22 files at commit 25d68c0 and compared the declarations named on the locator lines of 1.3, 1.4, 2.4, 2.5, 2.7, 3.5–3.8, 4.1, 4.3, 5.1–5.3, 6.1, 6.2, 7.2–7.4 and of the Remark of 7.1: definitions and constants agree (level, Mixed with 8(k + 1), rounds = (n + l + 1)2^k, the bound 4(k + 1), the nine fields of a bill, the three rates, the waist with 999/1000, 1/2 and 99/100, the mesh with centre bound 3, rise = 1000001/1000000, r = 20·4^i).
- The supplier addition: placed after 2.2 as `### 2.3`, an id the supplier uses nowhere; a heading like its last unit; needs line in its form; no gap, no record line, no source beyond its own derivation, which I redid; its two declarations use the supplier's `hedge`, `play` and `simplex`. A design of a later part of the family plans a unit with the same id; the second to merge renumbers.
- Dependency check: `depcheck: 81 roadmaps, 302 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormulaPartII read at their open heads.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request number, no machine path, no line-number locator; the pull request changes only this package's folder and its report.
- Filed text: 13 sections compared (the scope and conventions paragraphs and §§1–12 of board issue 40867); departures: R01. The statement of the filed §1 stands in the Remark of 7.1 under the roadmap the filed text itself gives as its route; the filed forms for prices are the case 𝒞 = 𝒞_ℚ of the forms stated for families and classes; the filed "variance" is "centred dispersion"; the mesh is defined here because the part the filed text cites for it cannot be cited.

Source independence: 9 passages compared with 3 sources, none shared beyond formulas and declaration names; largest share OAI26lib, 37 of 37 locator lines (ATG and OAI26 are cited in Layer 8 only); contents compared with OAI26lib's files: independent (the mixer precedes the patterns, several files feed one section and one file several, and where sections follow files the needs lines force the order).

Research link: the roadmap restates the geometric half of the formal proof, in OAI26lib (OpenAI, 2026), of the compression step that ATG (OpenAI, 2026) states as Lemma 10.1 and uses in its Sections 11 and 15.3; this rests on the README's Layer 8 and on ATG, which I opened. No refereed text states these notions.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance: every headline (2.5, 2.7, 4.2, 4.3, 5.2, 7.4) is carried by openai/math's Lean library, unrefereed, files opened. Field: mathematics (combinatorics, metric geometry). The pull request's author is no author of a source.

## Not verifiable

- The CN inequality for classes, on which the waist rests: it is ArithmeticTensorProductFormulaPartIII §6.1(a), an outline there; I checked that the hypotheses match, not the proof.
- The files of OAI26lib I did not open (among them Euc/MeshProof.lean, Pr/Tune.lean, Pr/Iteration.lean, Pr/Finale.lean, Pr/Protocol.lean and the routes files of Geo): the Remarks of 7.1 and 7.4 on where the failure of a flat occurs rest on them.
- That `Suggested.lean` and the addition elaborate: I ran no Lean, and rely on the package report's statement and on the signature listing.
- "Proved in OAI26lib" was read, not built.

## Questions for the author

- 3.6 says that fees abstract the widths and the price clause of wire templates of a part not yet written. Is that sentence needed before that part exists? I could not check it against anything.

## Source issues

- none

## For the human reviewers

- Licence: the definitions of `Suggested.lean` (loss, mixedness, score, bank, mixers) follow those of openai/math, lean/OAI/NumberTheory/HeckeWeil/Flats/Press (Net.lean, Score.lean, Lane.lean) under other names; that repository is Apache-2.0 with an unfilled copyright placeholder.
- Scope: OAI26lib states quotes, the waist and strategies for dual-test prices over ℚ only; the forms for an arbitrary class of pseudometrics are this roadmap's generalisation, resting on ArithmeticTensorProductFormulaPartIII §6.1(a).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c2423ce69bc83c4b6ca37f17d2cdb049402cd1cc", "job": "RT-ArithmeticTensorProductFormulaPartVI~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->

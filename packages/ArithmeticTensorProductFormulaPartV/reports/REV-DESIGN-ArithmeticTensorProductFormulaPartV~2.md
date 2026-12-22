<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42388#issuecomment-7957634121 -->
Review (claude) of eec8a79

Verdict: needs_changes

**Source independence:** 18 passages compared with 3 sources (14 docstrings and statements of the library, 4 passages of the two manuscripts), none shared beyond what the mathematics forces; largest share OAI26lib, 32 of 33 Locators lines; contents compared with OAI26lib's file list: independent. The four new sections draw on four specification files (Paid, Near, TripSpec, Scale) and stand where 8.3, 9.3 and 10.1 need them; the order of the layers is forced by the Needs (2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

**Research link:** Layers 2 and 4–6 are the class-level form of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 replace Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on OAI26 pp. 22 and 54–55, ATG pp. 18 and 27.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The induction in the Check "Negative costs" of 8.4 says that every rule concluding at a negative cost has a premise at a negative cost; the rule (mix) over an empty index set has no premise at all.

   An implementer who follows the Check's induction case by case finds one case it does not cover, and the sentence that claims to cover it is false as written. In 8.4, Checks, "Negative costs": "every other rule that concludes at a negative cost has a premise at a negative cost, since … (wires) and (mix) add costs at least 0". Take (mix) with I = ∅, any view V, r = 0, p = 0 and a = −5. The rule's hypothesis "f_i is paid at a on V for every i in a finite set I" is empty, so it has no premise; it concludes that the empty sum is paid at a + 8k·r·⌈log₂ 0⌉ = −5, the Conventions giving ⌈log₂ 0⌉ = 0. So a rule other than (zero) concludes at a negative cost with no premise at a negative cost. The library's rule allows this case too (OAI26lib HeckeWeil/Flats/Paid.lean, the constructor `mix`, which asks for a finite index type and not a nonempty one).

   What the Check claims, that only the zero function is paid at a negative cost, stays true, because the empty sum is the zero function; the Check of 8.3 and the case k = 0 of 9.3, which use it, are unaffected. The smallest change is one clause after "(place) multiplies one by r > 0": "or it is (mix) over an empty index set, which has no premise and concludes with the empty sum, the zero function". With it the induction covers the instance above: the conclusion at cost −5 is the zero function.

**Summary.** The four findings of the first round are repaired, and the four sections the repair added (paid certificates, the rail view and return rail, scales, trips) agree with the library's definitions field by field and with the suppliers at their present heads. One finding remains, and it is small: the induction written in the Check "Negative costs" of 8.4 asserts that every rule concluding at a negative cost has a premise at a negative cost, which fails for the rule (mix) over an empty index set (R01, P2; one clause repairs it, and the Check's conclusion is true). There are two small corrections and one format note, none blocking.

## The findings of round 1

- **F01 (P1), unowned definitions of Part IV: repaired.** 8.4 now opens "This definition belongs in ArithmeticTensorProductFormulaPartIV … It is stated here because the soundness statement 8.3(a) is about it", and 9.4, 10.2 and 10.3 likewise. The Needs read "§§8.1, 8.2, 8.4; …" (8.3), "§§8.1, 9.4; …" (9.1), "§§8.3, 8.4, 9.1, 9.2, 9.4; …" (9.3) and "§§9.3, 10.2, 10.3; …" (10.1); no Needs line names Part IV, and the section check reports nothing unresolved (output below). I compared each new definition with the library (table below): all four agree.
- **F02 (P2), the Summary's gain theorem: repaired.** The bullet now carries the hypothesis: "let d be a member on a finite group of exponent 2 that is concentrated at τ·w (for every a, the function x ↦ d(x, x + a)² has mean absolute deviation from its mean at most τ·w)". The added sentence "for the line class and k = 2, no ρ < 1 works without it" is true (recomputed below), and 4.3 has the Check "Concentration is needed".
- **F03 (P2), unsigned citations of Parts II and III: repaired.** Every citation now reads as "ArithmeticTensorProductFormulaPartIII §§1.1, 1.2 and 1.3" or "ArithmeticTensorProductFormulaPartII §4.5"; I searched the README for a roadmap name followed by a bare number and for a list after a single sign and found none. The section check reads both roadmaps at their open heads.
- **F04 (P2), the zero-class Check of 4.3: repaired.** It now reads "Gain holds for every ρ ≥ 0 and every τ. It fails for ρ < 0: at k = 1, G = ℤ/2, d = 0 and w = 1 the conclusion reads 0 ≤ ρ."
- **Small corrections and notes.** C01 (status sentence of 1.2), C02 (Needs of 2.2 and 1.4), C03 (the Check of 7.1), N01 and N02 are applied; I recomputed the new Check of 7.1 (table). C04 is applied for the text of the two units; the ids in the Needs wait for the units, which is C02 below.

The patterns of F02 and F04 (a headline sentence without a hypothesis of its section; a Check quantified over a parameter with no sign condition) do not recur: I set each Summary bullet beside its section (2.3(e), (f); 4.3(e); 6.4(e); 7.3(iii); 8.3(a); 9.3; 10.1) and reread every Check that says "for every".

## C01 — The four new sections and Scope and ownership place their definitions in "its Layer 5", "its Layer 1" and "its Layer 7" of ArithmeticTensorProductFormulaPartIV, layers that no text defines.

ArithmeticTensorProductFormulaPartIV has a filed text and a triage on the board and no design; its filed text numbers sections (§1 scales, §5 certificates, §7 trips), not layers, so a reader who looks for "Layer 5" of that roadmap finds nothing, and its design is free to number its layers otherwise. In 8.4, 9.4, 10.2, 10.3 and in "Sections owned here that belong beside a section of another roadmap", name the subject only ("with its certificates of an upper price", "with its scales", "with its trips"), which stays true whatever numbering that roadmap takes.

## C02 — The Needs of 3.1 and 4.1 still cite the two sections added to CATZeroSpaces by a description of a whole layer.

This is the open half of the first round's C04, and it is right that it waits: at the design stage the units do not exist. When they are written, the Needs and Dependencies of 3.1 and 4.1 cite `CATZeroSpaces §5.3` and `CATZeroSpaces §1.4`. I checked CATZeroSpaces on main again: Layer 1 ends with §1.3 and Layer 5 with §5.2, and the only "1.4" or "5.3" in its README is "Sturm, Def 1.4", which follows an author's name, so these are the ids the units take. Two things for the units themselves: CATZeroSpaces writes its units as headings with a `*Needs:*` line and its formulas in code spans, so each unit needs its own Needs line (§1.3 for the first; §§1.3, 2.1 and 5.2 with `TauCeti.IsGeodesicSegment.dist_sq_le` for the second) and that form; and the supplier contracts then list the two sections under "From TauCetiRoadmap.CATZeroSpaces" like the others, without the unit text.

## N01 — "Sections this roadmap adds to a roadmap on main" (Scope and ownership) uses the repository's word for a state of the tree; "Sections this roadmap adds to CATZeroSpaces" says the same and stays true.

## Supplier citations

Read at main for ArithmeticTensorPrices and CATZeroSpaces, and at the open heads the section check names for the others.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | (f): for the point o at fraction t, with the same convention d(x, o) = t·d(x, y); status "cited" from ArithmeticTensorProductFormulaPartIII §6.1(a), which is T2, as the status line of 1.2 says |
| 1.2 | ArithmeticTensorPricesPartII §6.2 | yes | yes | (b) with no marks, s = 1, C = "is a member": its conditions (1)–(4) are closedness, pull-back, membership, insertion |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a) laws; (c) compactness for every D on any S, insertion for finite S, T with two left inverses |
| 1.3 | PlanarPricesInPositiveCharacteristic §§1.2, 4.2 | yes | yes | API "Pull-backs and multiples" for maps of arbitrary sets of sites; route steps 1 and 3, the latter with the same bound D |
| 1.3 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats over a field on a metric space of sites; (F_d) |
| 1.4 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes | crossing inequality with t, u > 0 and abs δ < t² + u²; 6.2(a); 8.4(a), (d) |
| 1.4 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | pull-back of a flat |
| 1.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flat over K on ℝ^j; its Check gives (F_0), consistent with the case j = 0 of (x) |
| 3.1 | CATZeroSpaces Layer 5 | planned section | not yet | C02; §§2.1, 5.1, 5.2 exist on main |
| 4.1 | CATZeroSpaces Layer 1 | planned section | not yet | C02; §1.3 states the quadrilateral inequality for four points |
| 8.3 | ArithmeticTensorProductFormula §§1.3, 2.3, 3.1, 3.2 | yes | yes | laws (2)–(5); exact prices are at the cold tariff, so c_C = 0 |
| 8.3 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | (ii): Fold(s, W(s) + (card s + 1)·c_C), T2 |
| 8.4 | ArithmeticTensorProductFormula §3.1 | yes | yes | relations ~_a, support, join, products, push-forward, pull-back, atoms: every operation the eight rules use |
| 9.1 | ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 4.1 | yes | yes | 4.1(b), (c), T2; a tariff with the flag off is full |
| 9.1 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | as for 8.3 |
| 9.2 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.2, 1.3 | yes | yes | 1.1(a); 1.2(c) upper bound; 1.3(d) clauses 1–3, 5, 6 |
| 9.3 | ArithmeticTensorProductFormulaPartIII §§1.1, 1.3 | yes | yes | coefficient fields; thermal families |
| 9.4 | ArithmeticTensorProductFormula §§2.2, 3.1 | yes | yes | dense layouts and atoms; views |
| 9.4 | ArithmeticTensorPrices §3.1 | yes (main) | yes | x − y = 2^P·g + e with abs e ≤ 2^(−P); "for real x and y one may take g ∈ ℤ" |
| 10.1 | ArithmeticTensorProductFormulaPartIII §§1.1, 2.1, 7.2, 14.1 | yes | yes | 7.2(b): number field, dim E ≥ 1, status "T1 given 5.3 and 6.3"; 14.1: families dense at infinity, status "T1 given 11.3, 12.1 and 13.2"; the completions of ℚ are dense (its Check "Over ℚ") |

Comparisons, no Needs: ContinuousRankLatticesAndFiltrationsPartII §5.1 states the cube inequality for pseudometric spaces with the quadrilateral inequality; RandomMatrices §2.1 states the Efron–Stein inequality (with it, a function that is c-Lipschitz for H has variance at most n·c², as 5.2 says); BooleanFunctionAnalysis §2.3 is the Poincaré inequality. The "third object" of Conventions: the board's design of GaussianModelsFromPlanarPrices does call a flat a tensor valuation whose pair distance is the distance of E.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, gain; 4.3 Check "Concentration is needed" | line class, k = 2, (ℤ/2)², d = abs(wt x − wt y) | shifts at (1,0), (0,1): 1, 1; at (1,1): mean of 4, 0, 0, 4 = 2 = k·w; scatter of x ↦ d(x, x + (1,1))²: 2; τ of (e) < 2/32 | true with the hypothesis; false without | none |
| 4.3(e), constants; zero-class Check | k = 2, η = 1/2, θ = 1/4; zero class, ρ = −1, 0 | ρ = 0.9375, τ = 1/128; errors θw/2 + 4^k·τ·w = θw < ηw; 0 ≤ −1 false, 0 ≤ 0 true | holds | none |
| 1.2(iii), route | unit square; ℓ¹ square | 4 = 4; ℓ¹: 8 > 4; 2d(c,e)² ≤ 4d(c,m)² + 4d(m,e)² plus two CN bounds | holds | none |
| 1.2(ii), convention | t = 0 (z = a); ℝ², (0,0), (2,0), z = (1,0), y = (1,1) | d(a,y)² ≤ d(a,y)²; 1 ≤ 1 + 1 − 1 | agrees with ArithmeticTensorProductFormulaPartII §4.5(f) | none |
| 1.3(vii), ⊆ | S = ℝ, a = 0, t = {0, 1}, x = 2, y = −1 | ρ_t(2) = 1, ρ_t(−1) = 0; 1 ≤ D = 6; 𝒫_(t ∪ t′) ⊆ 𝒫_t ∩ 𝒫_t′ | holds | none |
| 1.4(viii) | member with d(a,b) > 0; Q_2; empty class | Q_2: 2.828 > 2; empty class: excludes Q_1, all members vanish (both vacuous) | both equivalences hold | none |
| 1.4(ix), crossing inequality | abs δ ≥ 2tu; abs δ < 2tu with t ≥ u; reals 0, 1, 3, 7 | root ≥ t + u gives t·d(x,y) + u·d(z,w); roots ≥ t − u give (t − u)·d(x,y) + u·(d(x,z) + d(y,w)) and the twin with (d(x,w) + d(y,z)); sums 5, 9, 9 | holds for every pseudometric with the four-point condition | none |
| 1.4(x) | j = 0; Gram matrix | class {0}, excludes Q_k iff k > 0; identity | holds | none |
| 2.3(e), (f), (g) | k = 0, 1, 3; empty class | corner({i}) + corner(all) = e_i; q_M(−M·corner, M·corner) = M√k = 2M·(√k/2); empty class: Q_0 no member, ℝ⁰ not in it | holds | none |
| 2.1(a), hit ⇒ exact | chain −(M+t)v, x, x+tv, (M+t)v | 2M‖v‖ + e ≤ ‖x+Mv‖ + ‖x−Mv‖; squares: 4M‖v‖e + e² ≤ 4‖x‖² against ‖x‖² < M‖v‖e | holds | none |
| 3.1(a), (b) | lines (x, 0), (y + 0.3, 0.8); crossing lines | width 0.8544 ≤ 1; o = −0.3, D = 0.8, 0.64 + (x − y)²; outside radius 2: ≥ ‖y‖ − 1 > 1; crossing: √2·abs z ≠ 0 | holds | none |
| 3.2(c) | o = 1/2, k = 1; every real l; o_i ≥ 0 and < 0 | abs(o_i + l) ≥ o_i + l; equality 1/2 + l for l ≥ −1/2; cube points at distances D·card(s Δ s′)^(1/2) | holds | none |
| 5.3(d), (e) | A = e = 1 | 2A·d ≤ 16A⁴H/(en) + e/16 with α² = 16A⁴H/(en), β² = e/16; n·c² ≤ e²/2 iff n ≥ 2048 | holds; equals the library's threshold (32A⁴/e)²/(e²/2) | none |
| 5.2(c) and its comparison | n·c² = e²/2 | e·abs(g(x) − g(z)) ≤ (g(x) − g(z))² + e²/4; total n·c² + e²/2 ≤ e²; variance route 0.7071e + 0.125e = 0.832e | holds | none |
| 6.1, Checks | N = 1; hypercube, e = 16, 64, 128 | mean deviation ≈ √(e/2π): 1.60, 3.19, 4.51 (README 1.5710, 3.1791, 4.5047); 64^10 = 2^60 ≤ 2^64 | holds | none |
| 6.2(a), (b) | j = 0, r = 2, n = 8, m = 4; step j → j + 1 | 4/8 = 1/2; n = (rk)·k^j·m, each shift ≤ w = ρ^j·A²/(rk), Gain gives ρ·k·w; ρ^j·A² < 1, 2d ≤ 1 + d² | holds | none |
| 6.3(c), (d) | n = 2, b = 1, A² = 2; H > m | ‖φ_1(00) − φ_1(11)‖² = 2 + 2 = 4 ≥ 3; d ≤ 1 + d′ + 1; r² ≤ r³ < (r⁴/n)·H | holds | none |
| 6.4(e) | r = 3; general r | l = 6, d ≤ 2^(n + 6m) = 2^(2n), d³ ≤ 2^(6n) = 2^e; e = l²·q·(n₀ + s₀) ≥ s₀; mean ≤ 1 + 2 | holds | none |
| 7.1 Check (reworded) | k = 1, L = 10, η = 0.4; L ≥ k | 11 against 10.0499 + 0.4; k·√(1 + L²) ≤ kL + k/(2L) ≤ kL + 1/2 < kL + 1 − η | fails for every axis, as the Check says | none |
| 7.2(i), 7.3(iii) | m = 1; k = 1, η = 1/2 | t_i² + V_i ≤ 4 + L² + 4m² + V_(i⁻); Σ t_i ≤ mL + 4m³/L; total ≤ (m − 1)ς + 2 + mL; m = 7, L = 1372, 1372 + 3/7 ≤ 1372.5 | holds | none |
| 8.1(c) | s = {0, 1}; p = q; card Y = 1 | √(2π)·𝔼 abs g = 2; w = 1 = 2·1·(1/2); c_C·ln card Y; 0 | holds | none |
| 8.2(b) | pure f | trace with Z a point, T = 1, cost 0; cold tariff: operator norm 0 or 1 | holds | none |
| 8.4, the eight rules | each rule against the library's constructor | mono, zero, here, mul, pull (V pulled back along s is coarser than W), wires (cost Σ dist·clog), mix (8·k·r·clog), place (r·a on the pushed view) | same rules | none |
| 8.4 Check "Negative costs" | (mix) with I = ∅, a = −5, r = 0 | no premise; conclusion: empty sum paid at −5 + 0 = −5 | sentence of the induction false; conclusion of the Check true | R01 |
| 8.4 Checks "A wire", "Moving" | card Y = 3, ‖p − q‖ = 1; card Y = 2, ±e_1/2 ↦ ±e_1 | Σ_z [y = z][z = y′] = [y = y′]; cost 2, 2·ln 2 = 1.386294 ≥ ln 3 = 1.098612; 1 ↦ 2 = 2·⌈log₂ 2⌉; divided rule 1/2 < 2 | holds | none |
| 8.3(a) | (mix) with N = 0; empty Y_i | sum 0, trace with T = 0; tensor 0 of price −∞ | holds | none |
| 9.3, route | k = 1, n = 100, t = 1; k = 0 | b = 182, z ≥ 118, a ≤ 82; infinite place: t·(kn − z) + 2kn ≤ b; place 2: t·z ≥ 2(4k + 2); end 2kn ≤ 2kn − (4k + 2); k = 0: a ≤ −6, z ≥ 6, abs(1 − 2^z·j) ≥ 1 | holds | none |
| 9.4, closeness | Near_3(8, 0), Near_3(1/16, 0), Near_3(1, 0) | 0 ≤ 1/8; 1/16 ≤ 1/8; abs(1 − 8j) ≥ 1 | equals the library's Near and ArithmeticTensorPrices §3.1 for rationals | none |
| 10.2, bounds and Checks | M ≥ max(k, g), R0 = gM, R = gR0, dS = gR; Q: R ≥ 2^M | dS = g³M ≥ g⁴; 2^67 = 1.476e20 ≥ 6.7e19; S ≥ g·M; 2^200 = 1.6e60 ≥ 1.6e27; R = g²M < 2^M for M ≥ 10^18 | scales exist; nested and uniform readings differ | none |
| 10.3 Check | general scale | ⌊E/r^500⌋ ≥ r^400·⌊E/r^900⌋ ≥ 4k·⌊E/r^900⌋; S³ = 1331 ≥ 900 | holds | none |
| 10.1, reductions | a = 2kE − F, G = ⌊E/r^900⌋, t = 1/E | need 2kG + 13k + 6 + s^500 ≤ F; F/2 ≥ 2kG and F/2 ≥ 13k + 7 + s^500 − 1/2; (13k + 6)·E ≤ r·E; 11002 ≤ 14641 | holds; same two inequalities as the library's `save` and `acc` | none |
| CATZeroSpaces §1.4 (planned) | ℤ/8, roots of unity | sides have displacements a, b, −a, −b and E(−a) = E(a); E(1) = 0.585786, E(2) = 2; 2 ≤ 2.343146 | holds | none |

## Questions for the author

None.

## Verified sound

- **Sampled targets** (1.2, 1.4, 2.3, 3.1, 3.2, 5.3, 6.1, 6.3, 6.4, 8.1, 8.2, 8.4, 9.3, 10.1, 10.2): every library declaration named in their locators exists in the file named at commit 25d68c0 and states what the README says. I read the declarations in HeckeWeil/Flats/Euc/Tools.lean (`d_cmp`, `d_quad`, `kirsz`, `ultralimit`), Cube.lean (`complete`, `corner`, `corner_neg`, `corner_sq`, `cube`), Gain.lean (`exclusion`, `Concentrated`, `Gain`, `gain` with ρ = 1 − t/2/k and τ = t/2/4^k), Parallel.lean (`Strip`, `drift_eq`, `closest`, `separation`, `cross`, `meet`, `displacement`, `lamp`, `Strip.lit`), Scatter.lean (`Smooth`, `diameter`, `modulus`, `calm`), Mesh.lean (`Mesh`, `MeshAPI`), Polish.lean (`loc`, `loc_sq`, `loc_one`, `polish`, `walk`, `prepay`), MeshProof.lean (`transport`, the instance), Barrier/Bit.lean (`wire`, `wire_le`, `width_ball`), Barrier/Sound.lean (`Trace` and its lemmas, `sound`, `bound`), Barrier/Rail.lean (`deck`, `view`, `pad`, `join`, `upper`, `rail`), Barrier/Obstruction.lean (`obstruction`, with the two hypotheses of 9.3 and t ≤ 1), Barrier.lean (`no_trip`, the instance of `BarrierAPI`), Goal.lean (`BarrierAPI`, with the unused 2 ≤ k), Paid.lean, TripSpec.lean, Scale.lean and Near.lean in full. 1.4 has no library locator, as it says. No locator was flagged by the author as unverified.
- **The four new definitions against the library.** 10.2: the 21 values and 27 conditions of `Scale`, and `Large` as four nested eventualities with the scale quantified inside; 10.3: `Scale.Trip` with `fullPrice` = 2kE and `tripSave` = ⌊E/r^500⌋; 9.4: `pole` (+e_i at true), `railView`, `returnRail`, `Near`, `deck`; 8.4: `joint`, the eight constructors of `Paid`, and `const`, `mul_left`, `weaker`, `prod`.
- **Manuscript locators** of the sampled targets: OAI26 (4.5) and Section 4.4 (OAI26 lines 994, 999, p. 22), Definition 11.1 (line 2480, p. 54), Proposition 11.2 and Lemma 11.3 (lines 2504, 2533, p. 55); ATG Lemma 5.6 and Proposition 5.7 (lines 736, 740, p. 15), Theorem 6.1 (line 887, p. 18), Lemma 7.1 (line 1096, p. 23), Theorem 8.1 (line 1312, p. 27), Corollary 8.5 (line 1669, p. 33). The descriptions in 4.3, 6.4 and 9.3 agree with the text.
- **Pinned libraries.** `TauCeti.IsCATZeroSpace` (a class on pseudometric spaces), `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (TauCeti/Topology/MetricSpace/CATZero.lean), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean); Mathlib `Ultrafilter.of`, `hammingDist`, `Nat.clog`, `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `MeasureTheory.Measure.support_mem_ae_of_regular`. All exist at the pins.
- **Duplication and ownership.** Paid certificates, scales, largeness, trips, the rail view and the return rail are stated in no roadmap on main or open; closeness is cited from its owner on main. The end-goal roadmaps the Summary names exist (ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as open roadmaps, TateShafarevichFiniteness on main). ArithmeticTensorProductFormulaPartIV exists on the board as a filed text and a triage only.

Overlap check: read ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPrices, CATZeroSpaces; shared objects: the CN inequality for classes (owner ArithmeticTensorProductFormulaPartIII §6.1(a), cited through ArithmeticTensorProductFormulaPartII §4.5(f)); the class 𝒞_K (a route step of PlanarPricesInPositiveCharacteristic §4.2, stated here as 1.3(c) and cited); P-closeness (owner ArithmeticTensorPrices §3.1, cited by 9.4). No open pull request changes this roadmap or drops an id it cites.

- **Dependency check:**

  ```text
  candidate: ArithmeticTensorProductFormulaPartV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
  depcheck: 80 roadmaps, 298 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line.
- **Section check:**

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (at 571f6d5); ArithmeticTensorProductFormulaPartII (at 06f62f9); ArithmeticTensorProductFormulaPartIII (at c84b58a); PlanarPricesInPositiveCharacteristic (at 36ed10d); ArithmeticTensorProductFormula (at d367250)
  sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  Parts II and III have new heads since the repair; I reread every cited section of both at these heads (table above).
- No `gap:` token, no "must provide" line, no machine path, no pull-request number in the README, the plan or the manifest. The manifest records the three cited works, one key each. No `Suggested.lean` exists at the design stage; nothing was elaborated (this lane does not elaborate).

Downstream use: meshes for 𝒞_ℚ (6.4(e), used by Parts VI, VII and IX), 5 clauses: class → 1.1 and ArithmeticTensorPricesPartII §6.2; "no flat over ℚ on ℝ^k" ⇔ exclusion → 1.3(vi), 2.3(e), ArithmeticTensorProductFormulaPartIII §2.1; mesh → 6.1; members of 𝒞_ℚ on the ports → 1.3(vi); d^r ≤ 2^e with e ≥ s₀ → 6.4.

Downstream use: valid frames for 𝒞_ℚ (7.3(iii), used by Parts VIII and IX), 4 clauses: frame, pair, chain, η-valid → 7.2; exclusion of the (k + 1)-cube → 1.1, 2.3(e); every set S → 1.1; dual-test prices over ℚ on S → 1.3(vi).

Downstream use: the barrier (10.1, used by Parts IV and IX), 4 clauses: flat over ℚ on ℝ^k → ArithmeticTensorProductFormulaPartIII §2.1; scale and its dimension → 10.2; trip → 10.3, with 8.4 and 9.4; "all large scales" → 10.2. Every clause now has a provider.

Filed text: 10 sections and the preliminary paragraphs compared; departures: none. The citations of Part IV in the filed "Owned elsewhere" and in the filed §§8, 9 and 10 (board issue 40863) are carried as the repair's rows `corrected: F01` say: the statements of §§8–10 are unchanged and the definitions are stated in 8.4, 9.4, 10.2 and 10.3; I checked each row against F01. 8.2 and 9.2(vi) state the filed §8 and §9 lemmas over a field K, respectively a number field, with the filed forms over ℚ kept beside them ("In particular this holds over K = ℚ"; "(iv) and (v) are its case K = ℚ").

Source independence: 18 passages compared with 3 sources (14 docstrings and statements of the library, 4 passages of the two manuscripts), none shared beyond what the mathematics forces; largest share OAI26lib, 32 of 33 Locators lines; contents compared with OAI26lib's file list: independent. The four new sections draw on four specification files (Paid, Near, TripSpec, Scale) and stand where 8.3, 9.3 and 10.1 need them; the order of the layers is forced by the Needs (2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

Research link: Layers 2 and 4–6 are the class-level form of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 replace Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on OAI26 pp. 22 and 54–55, ATG pp. 18 and 27.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

## Not verifiable

- The statuses of ArithmeticTensorProductFormulaPartIII §§5.3, 6.3, 9.2, 10.1, 11.3 and 13.2 named in the status line of 10.1: I read the status lines of those sections (T2; T2; (iii) T2; T2; T1 given 10.1 and 11.1; (i) T2), which agree with the line, not the sections beneath them.
- The library files of the targets outside the sample (Fill, Translation, Word, Iterate, Beacon, Frame, Cycle, Orientation, Adeled and the files of HeckeWeil/T and Transcendence) were not reopened this round; the first round read them at the same commit.
- Automatic checks set aside as false positives: the citation "CATZeroSpaces §5.3" reported as found nowhere. It is the section this roadmap adds (C02).

## Source issues

- none

## For the human reviewers

- The board's triage of ArithmeticTensorProductFormulaPartIV lists scales, paid certificates and trips as its own and asks for a place before Part V; this design now states them (8.4, 9.4, 10.2, 10.3). Part IV's design must cite Part V and follow it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "eec8a797be74fb22076192f9014b5ad44451f8ec", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

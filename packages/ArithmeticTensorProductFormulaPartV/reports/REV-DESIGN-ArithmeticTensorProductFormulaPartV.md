<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42388#issuecomment-7948169434 -->
Review (claude) of f44aa4b

Verdict: needs_changes

**Source independence:** 14 passages compared with 3 sources, none shared beyond theorem titles of at most five words; largest share OAI26lib, 28 of 34 locator lines; contents compared with OAI26lib's file list (sixteen files of Euc, five of Barrier): independent. Each layer gathers several files (Layer 1: Tools with three WireGeometry files and Geodesic; Layer 2: Fill, Cube and part of Gain; Layer 6: Mesh, Iterate, Polish, MeshProof; Layer 7: Beacon, Frame, Cycle, Orientation), and the order is forced by the Needs (2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

**Research link:** Layers 2 and 4–6 are the class-level form of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11, whose port graphs follow Mendel–Naor nonlinear spectral gaps; Layers 8–10 replace Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and OAI26 p. 55.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) Layers 8–10 take scales, largeness, trips, closeness and paid certificates from ArithmeticTensorProductFormulaPartIV, which is stated nowhere, so 8.3, 9.1, 9.3 and 10.1 have unowned prerequisites.

   An implementer of 10.1 cannot check its route, and cannot even read its statement: the scale, its fields `R`, `S`, `T`, `P`, `h`, `E`, `r`, `s`, largeness and the predicate "trip" are used (lines 882–895) and defined nowhere a reader can open. The step "E = T·P ≥ T = 2^(S^4), as P ≥ 1: h ≥ S^4 ≥ 4S gives 2^h·h ≥ s^4" (line 894) is an example: it reasons from a definition of P that this README does not give. ArithmeticTensorProductFormulaPartIV is not on main, not an open pull request and not in the merge order; on the board it has a triage and no design, so "Layer 5 (its section on certificates of an upper price)" and the seven other citations name sections that do not exist. The section check reports all eight:

   ```text
   UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:755: ArithmeticTensorProductFormulaPartIV Layer 5: no roadmap has that name
   UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:795: ArithmeticTensorProductFormulaPartIV Layer 7: no roadmap has that name
   UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:858: ArithmeticTensorProductFormulaPartIV Layer 2: no roadmap has that name
   UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:858: ArithmeticTensorProductFormulaPartIV Layer 5: no roadmap has that name
   UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:858: ArithmeticTensorProductFormulaPartIV Layer 7: no roadmap has that name
   UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:899: ArithmeticTensorProductFormulaPartIV Layer 1: no roadmap has that name
   UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:899: ArithmeticTensorProductFormulaPartIV Layer 7: no roadmap has that name
   UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/README.md:899: ArithmeticTensorProductFormulaPartIV Layer 8: no roadmap has that name
   sections: 8 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED block)
   ```

   Waiting for Part IV's design does not settle it, because the supply then runs both ways. This README says that Part IV names 8.3 and 10.1 as the routes of its soundness statement and of its barrier class (Downstream consumers, line 928; 8.3, line 743; 10.1, line 882), and the filed text of Part IV (board issue for ArithmeticTensorProductFormulaPartIV, §§5 and 8) indeed gives "Part V §8(b)" and "Part V §10" as those routes. So Part V needs Part IV for its definitions and Part IV needs Part V for its routes: whichever is merged first cites a later roadmap, and the soundness statement and the barrier have two owners.

   The citations are as filed (the filed text, "Owned elsewhere" and the Needs of §§8–10), so they are recorded as a supplier gap and repaired as one: since the supplier is not a roadmap on main, the definitions are stated here, each in a section of its own with the sentence saying that it belongs in ArithmeticTensorProductFormulaPartIV and in which layer. Most of the text exists already. The eight rules of paid certificates stand in the introduction of Layer 8, and the tips, the rail view, the return rail, `Near_z` and the deck in the introduction of Layer 9; they become numbered sections with their own Needs. What is missing is short: a scale with its parameters and bounds, largeness, and a trip (the library has them in HeckeWeil/Flats/Scale.lean and TripSpec.lean; the trip is three lines, OAI26lib TripSpec.lean, declaration `Trip`, which I compared with the route of 10.1 and found in agreement). The Needs of 8.3, 9.1, 9.3 and 10.1 then cite these sections, 8.3(a) and 10.1 are the single owners of soundness and of the barrier, and the sentences "This is the soundness statement of … Part IV Layer 5" and "this is the barrier class of … Part IV Layer 8" move to Scope and ownership as a statement of what Part IV will cite. I tested this on 10.1: with the scale and the trip stated here, every step of its route (recomputed in the table below) is checkable from this README and Part III alone.

2. **F02** (P2) The Summary's gain theorem omits the concentration hypothesis, and without it the statement is false.

   The Summary (line 9) says that if 𝒞 excludes the k-cube, "translation energies of members on finite groups of exponent 2 gain a fixed factor ρ < 1 over sums of k steps". A reader takes this as: `shift(a_1 + ⋯ + a_k) ≤ ρ·k·w` whenever every `shift(a_i) ≤ w`. That is false. Take the line class of 1.4(ix), which excludes the 2-cube, k = 2, G = (ℤ/2)² and the member `d(x, y) = |wt(x) − wt(y)|`. Then `shift_(d²)((1,0)) = shift_(d²)((0,1)) = 1`, and `shift_(d²)((1,1))` is the mean of 4, 4, 0, 0, which is 2 = k·w. So no ρ < 1 works. The theorem of 4.3(e) is not contradicted: this member is not concentrated, since `x ↦ d(x, x + (1,1))²` takes the values 4, 4, 0, 0 and has scatter 2.

   The smallest change is to carry the hypothesis of 4.3 into the sentence: "for some ρ < 1 and τ > 0, every member d on a finite group of exponent 2 that is concentrated at τ·w, and all a_1, …, a_k of translation energy at most w, have energy of a_1 + ⋯ + a_k at most ρ·k·w". On the instance above the hypothesis fails, as it should. The example is also worth a Check in 4.3 ("concentration is needed").

3. **F03** (P2) The citations of ArithmeticTensorProductFormulaPartII and PartIII on the Needs and Dependencies lines carry no section sign, and the section check does not read them as supplier citations.

   Seven Needs lines (1.2, 1.3, 8.3, 9.1, 9.2, 9.3, 10.1) and the matching Dependencies paragraphs write "ArithmeticTensorProductFormulaPartIII 2.1", "ArithmeticTensorProductFormulaPartII 4.5" and so on. The section check, run on the README as it stands, lists the roadmaps whose open heads it read for citations: ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula, and neither Part II nor Part III. So the edges to 1.1–1.3, 2.1, 3.3, 7.2 and 14.1 of Part III and to 4.5 of Part II are lost to the schedule, and ids such as 1.1, 1.2, 1.3, 2.1 and 7.2, which are also sections of this roadmap, are open to being read as its own (9.2 would then need this roadmap's 1.1–1.3, and 10.1 its 2.1 and 7.2).

   The reason for the bare form no longer holds: both roadmaps are open pull requests now. I rewrote every occurrence with the sign in a copy (thirty lines) (`ArithmeticTensorProductFormulaPartIII §2.1`, `ArithmeticTensorProductFormulaPartII §4.5`) and ran the section check on it: it then reads both roadmaps at their open heads and resolves every one of these citations, the eight lines of R01 being all that remains. I also opened each cited section at those heads (table below); all exist and state what is used. The change is the sign, in the Needs lines, the Dependencies paragraphs and the supplier contracts.

4. **F04** (P2) The Check "the zero class" in 4.3 says that Gain holds for every ρ and τ, which is false for ρ < 0.

   In 4.3, Checks (line 410): "Every shift is 0, so Gain holds for every ρ and τ." Take the zero class, k = 1, G = ℤ/2, d = 0, w = 1, τ = 0 and ρ = −1. The member is concentrated at τ·w = 0 and `shift(a_1) = 0 ≤ w`, but the conclusion reads 0 ≤ ρ·k·w = −1. The definition of Gain_𝒞(k, ρ, τ) puts no sign condition on ρ, so the sentence is false as written. Write "for every ρ ≥ 0 and every τ", which the same instance confirms (0 ≤ 0).

**Summary.** The mathematics of the ten layers is sound: every statement, route and Check I recomputed holds, except one Check and one headline sentence of the Summary. Changes are needed on four points: Layers 8–10 rest on definitions cited from ArithmeticTensorProductFormulaPartIV, which no roadmap states yet (R01); the Summary's gain theorem omits its concentration hypothesis and is false without it (R02); the citations of Parts II and III are written in a form the section check does not read (R03); and one Check of 4.3 is false for negative ρ (R04). There are four small corrections and two format notes, none blocking.

## C01 — The status sentence of 1.2 gives ArithmeticTensorProductFormulaPartII 4.5(f) the status T2, but that section's status is "cited"; the T2 statement is ArithmeticTensorProductFormulaPartIII §6.1(a).

Part II §4.5, at its open head, reads "*Status:* cited: the statement from ArithmeticTensorProductFormulaPartIII §6.1(a)", and Part III §6.1 reads "*Status:* T2". Line 98 would be exact as: "On the route of (ii), ArithmeticTensorProductFormulaPartII §4.5(f) cites ArithmeticTensorProductFormulaPartIII §6.1(a), which has status T2 there."

## C02 — Two Needs lines omit a section their statement uses.

2.2(d) asks for a "dominated member", a notion defined in 2.1, and its Needs line (234) lists §1.2 only. 1.4(x) assumes "a flat over K on ℝ^j", defined in ArithmeticTensorProductFormulaPartIII §2.1, which the supplier contracts list for 1.4 but its Needs line (164) does not. Add §2.1 to the first and ArithmeticTensorProductFormulaPartIII §2.1 to the second, and to the two Dependencies paragraphs.

## C03 — The Check of 7.1 speaks of "that class" for the Euclidean distance of ℝ^(k+1), but the roadmap provides such a class only given a flat on ℝ^(k+1), and the conclusion needs L large and η small.

By 1.4(x) the pull-backs of the Euclidean distance of ℝ^(k+1) form a class only when a flat over some field on ℝ^(k+1) is given, which the roadmap has for k + 1 ≤ 2. So for k ≥ 2 "that class" has no referent. Also, "no palette is an η-beacon" is true only in the range the previous sentence computes: at L = 0 the inequality `h ≤ k·h + η` holds. A wording that is true in every dimension: "for every class in which ℝ^(k+1) lies (for k = 1, the Euclidean class of the plane, 1.4(x)), no palette with L large is an η-beacon when η < 1/2". At k = 1, L = 10, h = 1: 11 against √101 + η ≈ 10.050 + η.

## C04 — The two sections planned for CATZeroSpaces are cited in the Needs lines by a description of a whole layer, and the text of the second refers back to this roadmap.

The Needs of 3.1 and 4.1 read "CATZeroSpaces Layer 5 (its section on the flat strip for two flats)" and "CATZeroSpaces Layer 1 (its section on the averaged quadrilateral inequality)", while Scope and ownership already names §5.3 and §1.4. I checked CATZeroSpaces on main: Layer 1 ends with §1.3 and Layer 5 with §5.2, no heading or sentence of its README uses 1.4 or 5.3 as a section id, and no open pull request changes that roadmap, so those are the ids the units take. When the units are written, cite `CATZeroSpaces §5.3` and `CATZeroSpaces §1.4` in the Needs. The unit for §5.3 must carry its own route: "The route of 3.1 above" (line 1037) cannot stand in the supplier's README. It should also open with the statement a text on CAT(0) spaces would make (two flats at bounded distance in a CAT(0) pseudometric space), with (H1)–(H3) as the remark on what the route uses; both statements are true as written (I rederived the route with the bound B and the ball of radius 2B).

## N01 — "Sections the package adds to CATZeroSpaces" (line 1030) is a process word; "Sections this roadmap adds" says the same and stays true after the merge.

## N02 — Parts VI–IX are named as owners in the Summary and in "Not here" (line 966); they exist on the board only. Say that these are outside this roadmap and planned.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes (open head) | yes | the four properties of a class and the two laws, as restated |
| 1.2 | ArithmeticTensorProductFormulaPartII 4.5 | yes (open head) | yes | (f), for every member with o at fraction t; unsigned form: R03; status: C01 |
| 1.2 | ArithmeticTensorPricesPartII §6.2 | yes | yes | (b) with A = ∅, s = 1, C = "is a member": its conditions (1)–(4) hold |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a) laws; (c) compactness for every S and D, insertion for finite S, T |
| 1.3 | PlanarPricesInPositiveCharacteristic §§1.2, 4.2 | yes | yes | API "Pull-backs and multiples" for maps of arbitrary sets of sites; route steps 1 and 3 |
| 1.3 | ArithmeticTensorProductFormulaPartIII 2.1 | yes (open head) | yes | flats over a field, (F_d); R03 |
| 1.4 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes | crossing inequality as stated there (t, u > 0, abs δ < t² + u²); 6.2(a); 8.4(a), (d) |
| 1.4 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | pull-back of a flat |
| 3.1 | CATZeroSpaces Layer 5 (planned §5.3) | planned addition | not yet | C04; §§2.1, 5.2 on main checked |
| 4.1 | CATZeroSpaces Layer 1 (planned §1.4) | planned addition | not yet | C04; §1.3 on main states the quadrilateral inequality |
| 8.1 | ArithmeticTensorProductFormula §§1.3, 2.3, 3.1, 3.2 | yes (open head) | yes | translation invariance of w; laws (2), (4), (5) |
| 8.2 | ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 3.1, 3.2 | yes | yes | cold tariff: operator norm 0 or 1 (2.1, Checks) |
| 8.3 | ArithmeticTensorProductFormulaPartIII 3.3 | yes | yes | (ii): Fold(s, W(s) + (card s + 1)·c_C), T2; R03 |
| 8.3 | ArithmeticTensorProductFormulaPartIV Layer 5 | no | — | R01 |
| 9.1 | ArithmeticTensorProductFormula §§2.1, 2.2, 2.3, 4.1 | yes | yes | 4.1(b), (c) at full tariffs, T2; a tariff with c_C = 0 is full |
| 9.1 | ArithmeticTensorProductFormulaPartIII 3.3 | yes | yes | R03 |
| 9.1 | ArithmeticTensorProductFormulaPartIV Layer 7 | no | — | R01 |
| 9.2 | ArithmeticTensorProductFormulaPartIII 1.1, 1.2, 1.3 | yes | yes | 1.2(c) upper bound; 1.3(d) clauses 1–3, 5, 6; R03 |
| 9.3 | ArithmeticTensorProductFormulaPartIII 1.1, 1.3 | yes | yes | R03 |
| 9.3 | ArithmeticTensorProductFormulaPartIV Layers 2, 5, 7 | no | — | R01 |
| 10.1 | ArithmeticTensorProductFormulaPartIII 1.1, 2.1, 7.2, 14.1 | yes | yes | 7.2(b): number field, dim E ≥ 1; 14.1: families dense at infinity; R03 |
| 10.1 | ArithmeticTensorProductFormulaPartIV Layers 1, 7, 8 | no | — | R01 |

Comparisons (no Needs): ContinuousRankLatticesAndFiltrationsPartII §5.1 (open head) states the cube inequality for pseudometric spaces with the quadrilateral inequality, as 4.1 says; RandomMatrices §2.1 and BooleanFunctionAnalysis §2.3 are on main and name the Efron–Stein and Poincaré inequalities.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, gain | line class, k = 2, (ℤ/2)², d = abs(wt x − wt y) | shifts 1, 1; shift((1,1)) = (4+4+0+0)/4 = 2 = k·w; scatter 2 | false without concentration | R02 |
| 1.2(iii) and its route | ℝ², unit square; ℓ¹ square | RHS − LHS = ‖a + b − c − e‖²; 4 = 4; ℓ¹: 8 > 4; route: 2d(c,e)² ≤ 4d(c,m)² + 4d(m,e)² and two CN bounds sum to (iii) | holds | none |
| 1.2(iv) | ArithmeticTensorPricesPartII §6.2(b) with no marks | conditions (1)–(4) are closedness, pull-back, membership, insertion | holds | none |
| 1.2(v) | j·d₀ | unbounded, excluded by the hypothesis | holds | none |
| 1.3(vii) | S = ℝ, a = 0, t = {0, 1}, x = 2, y = −1 | ρ(2) = 1, ρ(−1) = 0, 1 ≤ D = 2 + 3 + 1 = 6; sets 𝒫_t directed | holds | none |
| 1.4(viii) | Q_1 from a member with d(a,b) > 0; Q_2; empty class | Q_2 sums 2, 2, 2.828; empty class: both sides true | both equivalences hold | none |
| 1.4(ix), crossing inequality | case abs δ ≥ 2tu; case abs δ < 2tu, t ≥ u and u ≥ t | roots ≥ t + u, resp. ≥ abs(t − u); bounds ≥ (t − u)·d(x,y) + u·(d(x,z) + d(y,w)) and the twin; reals 0, 1, 3, 7: sums 5, 9, 9 | holds for every four-point pseudometric | none |
| 1.4(x) | j = 0; Gram matrix of the images of the singletons | class {0}, excludes Q_k iff k > 0; Gram = identity | holds | none |
| 2.1(a) | sums; hit ⇒ exact; ℓ∞ on ℝ² | 2‖tu‖² + 2‖tv‖² − ‖tu − tv‖² = ‖t(u+v)‖²; 4M‖v‖e + e² ≤ 4‖x‖² against ‖x‖² < M‖v‖e; ℓ∞: CN reads 1 ≤ 0 at a = (0,1), b = (0,−1), y = (1,0) | holds; ℓ∞ in no class | none |
| 2.1(b) | triangle along −Mv, −tv, tv, Mv | 2t‖v‖ ≤ q_j(−tv, tv) + 3ε_j | holds | none |
| 2.3(e), (f), (g) | k = 0, 1, 3; empty class | corner({i}) + corner(all) = e_i; q_M(−M·corner, M·corner) = M√k = 2M‖corner‖; empty class excludes Q_0 and ℝ⁰ does not lie in it | holds | none |
| 3.1(a), (b) | lines (x, 0), (y + 0.3, 0.8); crossing lines | width 0.8544 ≤ 1; o = −0.3, D = 0.8, d² = 0.64 + (x − y)²; crossing: √2·abs z ≠ 0 | holds | none |
| 3.2(c) | cube points; o = 1/2, k = 1; every real l | cross distances D²(1 + ‖w(s) − w(s′)‖²) = D²·card(s Δ s′); abs(o_i − σl) ≥ abs(o_i) + l in both sign cases; equality 1/2 + l | holds | none |
| 4.1(a) and the planned §1.4 | ℤ/8, roots of unity; square | E(1) = 0.585786, E(2) = 2 > 1.171573; E(2) + E(0) = 2 ≤ 2.343146; square: 2 = 1 + 1 | holds; exponent 2 needed | none |
| 4.3(e) | ℤ/2, d(0,1) = 1; k = 2, η = 1/2, θ = 1/4; zero class with ρ = −1, τ = 0 | needs 1 ≤ ρ; ρ = 0.9375, τ = 1/128; error θw/2 + θw/2 < ηw; zero class: 0 ≤ −1 false | theorem holds; Check false | R04 |
| 5.1(a) | P(3,1,1); W(2,2); k = 0 | 4 ≤ 16; weight 1; wt ≤ 0 gives the empty sum | holds | none |
| 5.3(d), (e) | A = e = 1 | 2A·d ≤ (16A⁴/(en))·H + e/16 with α = 4A²(H/(en))^(1/2), β = e^(1/2)/4; n ≥ 2048 | holds | none |
| 6.1 | N = 1; hypercube, d = abs(wt x − wt y) | min mean distance 1.5710 (e = 16), 2.2392 (32), 3.1791 (64), 4.5047 (128); 64^10 = 2^60 | holds | none |
| 6.4(e) | r = 3; general | d^r ≤ 2^((n + lm)r) = 2^(2rn) = 2^(ln); e = l²q(n₀ + s₀) ≥ s₀; p ≤ d′ + 2, mean ≤ 3 | holds | none |
| 7.2(i) | m = 1; general m | d(X_(i⁻), X_i) ≤ 2, d(Y_i, ref) ≤ 2i + 1; 2L(t_i − L) ≤ V_(i⁻) − V_i + 4 + 4m²; Σ t_i ≤ mL + 4m³/L; total ≤ (m − 1)ς + 1 + mL + 1 | holds | none |
| 7.3(iii) | k = 1, η = 1/2 | m = 7, L = 1372, 1372 + 3/7 ≤ 1372.5; large deficit: h·deficit > 1 + kL | holds | none |
| 8.1(c) | s = {0, 1}; p = q | √(2π)·𝔼 abs g = 2; w = 1 = 2·1·(1/2); soft of card Y zeros = (‖p − q‖ + c_C)·ln card Y | holds | none |
| 8.3(a) | the eight rules against the library's `Paid`; negative cost; N = 0 | wire: 2·ln 2 = 1.386294 ≥ ln 3 = 1.098612; only 0 paid below 0 (each rule adds a cost ≥ 0 or scales by r > 0); `Nat.clog 2 0 = 0` | holds | definitions: R01 |
| 9.1(i)–(iii) | k = 0; k = 1 | width 2k + (2k + 2)·c_C ≤ 4k + 2; atom at 0 then 2k moves of n·ln 2; ret reindexed to k wires of length 2: 2kn·ln 2 | holds | definitions: R01 |
| 9.3 | k = 1, n = 100, t = 1; f = ret; k = 0 | b = 182, z ≥ 118, a ≤ 82; place 2 needs tz ≥ 2(4k + 2), has 3(4k + 2); end: 2kn ≤ 2kn − (4k + 2) | holds | definitions: R01 |
| 10.1 | S = 11; the two reductions | 13k + 6 ≤ r; 2k⌊E/r^900⌋ ≤ (E/r^500)/2 from r^400 ≥ 4k; 11002 ≤ 14641 | reductions hold; scale facts not checkable here | R01 |

## Questions for the author

None.

## Verified sound

- Sample of 15 targets (1.2, 1.4, 2.1, 2.3, 3.1, 3.2, 4.3, 5.1, 5.3, 6.1, 6.4, 7.2, 8.3, 9.1, 9.3) and 10.1: every library declaration named in their locators exists in the file named, at commit 25d68c0, and states what the README says: `d_cmp`, `d_quad`, `kirsz`, `ultralimit` (Euc/Tools.lean); `Contract`, `Exact`, `AxisHit`, `Contract.add`, `Contract.exact`, `axis_limit`, `Contract.fill` (Fill.lean); `exclusion`, `Gain`, `gain` with ρ = 1 − t/2/k and τ = t/2/4^k (Gain.lean); `Strip`, `drift_eq`, `cross`, `meet`, `lamp` (true gives −l), `Strip.lit` (Parallel.lean); `cut`, `partition`, `degree` (Word.lean); `modulus`, `calm` (Scatter.lean); `Mesh`, `MeshAPI` (Mesh.lean); `Frame`, `Chain`, `Valid`, `FrameAPI`, `Costs`, `Chain.probes` (Frame.lean, Cycle.lean); `Paid` with its eight constructors (Paid.lean); `Trace`, `sound`, `bound` (Barrier/Sound.lean); `join`, `upper`, `rail` (Barrier/Rail.lean); `obstruction` (Barrier/Obstruction.lean); `pole`, `railView`, `returnRail`, `Trip` (TripSpec.lean); `no_trip` and the instance of `BarrierAPI` (Barrier.lean, OAI26lib lines 50 and 62). No author-flagged unverified locator exists.
- Manuscript locators, all 11: OAI26 (4.5) and Section 4.4 (lines 994, 999, p. 22), Definition 11.1 (line 2480, p. 54), Proposition 11.2 and Lemma 11.3 (lines 2504, 2533, p. 55); ATG Lemma 5.6 and Proposition 5.7 (lines 736, 740, p. 15), Theorem 6.1 (line 887, p. 18), Lemma 7.1 (line 1096, p. 23), Theorem 8.1 (line 1312, p. 27), Corollary 8.5 (line 1669, p. 33). The printed page numbers are in the running heads and equal the positions. The README's descriptions agree with the text.
- Pinned libraries: `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean), `Finset.exists_le_of_expect_le` (Mathlib/Algebra/Order/BigOperators/Expect.lean), `Ultrafilter.of`, `isCompact_Icc`, `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `hammingDist`, `Nat.clog`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`; `TauCeti.IsCATZeroSpace` (a class on pseudometric spaces), `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (TauCeti/Topology/MetricSpace/CATZero.lean), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`. All exist.
- Duplication by object: no roadmap on main or open states cube exclusion, the flat strip for two flats, the averaged quadrilateral inequality, meshes or frames (search of all READMEs for these phrases: only the cube inequality of ContinuousRankLatticesAndFiltrationsPartII §5.1, which 4.1 compares with). 𝒞_K as a class is step 1 of the route of PlanarPricesInPositiveCharacteristic §4.2 and is cited as such in 1.3(c).

Overlap check: read ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPrices, CATZeroSpaces; shared objects: the CN inequality for classes (owner ArithmeticTensorProductFormulaPartIII §6.1(a), cited through Part II §4.5(f)); the class 𝒞_K (a route step of PlanarPricesInPositiveCharacteristic §4.2, stated here as 1.3(c) and cited); the soundness statement and the barrier (this roadmap and the planned Part IV: R01).

- Dependency check: `candidate: ArithmeticTensorProductFormulaPartV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII`; `depcheck: 79 roadmaps, 287 edges, 0 problem(s)`. No UPWARD or CYCLE line. No `gap:` token and no "must provide" line in the README; the two planned additions are stated in full in the supplier contracts.

Downstream use: meshes for 𝒞_ℚ (6.4(e), used by Parts VI, VII, IX), 5 clauses: class → 1.1 and ArithmeticTensorPricesPartII §6.2; no flat on ℝ^k ⇔ exclusion → 1.3(vi), 2.3(e), ArithmeticTensorProductFormulaPartIII §2.1; mesh → 6.1; members of 𝒞_ℚ on the ports = wire pseudometrics → 1.3(vi); d^r ≤ 2^e, e ≥ s₀ → 6.4.

Downstream use: valid frames for 𝒞_ℚ (7.3(iii), used by Parts VIII, IX), 4 clauses: frame, pair, chain, η-valid → 7.2; exclusion of the (k + 1)-cube → 1.1, 2.3(e); every set S → 1.1 (members on any set); dual-test prices → 1.3(vi).

Downstream use: the barrier (10.1, used by Part IX), 4 clauses: flat over ℚ on ℝ^k → ArithmeticTensorProductFormulaPartIII §2.1; scale and its dimension → no provider (R01); trip → no provider (R01); "all large scales" → no provider (R01).

Filed text: 10 numbered sections and the 5 preliminary paragraphs compared; departures: none. Every filed clause, hypothesis and status is carried (the filed four layers are ten here, one per filed section; the three filed additions are 2.3(e) and the two planned CATZeroSpaces sections, each with the filed form as its stated case). The filed citations of Part IV are carried as filed and are the gap of R01.

Source independence: 14 passages compared with 3 sources, none shared beyond theorem titles of at most five words; largest share OAI26lib, 28 of 34 locator lines; contents compared with OAI26lib's file list (sixteen files of Euc, five of Barrier): independent. Each layer gathers several files (Layer 1: Tools with three WireGeometry files and Geodesic; Layer 2: Fill, Cube and part of Gain; Layer 6: Mesh, Iterate, Polish, MeshProof; Layer 7: Beacon, Frame, Cycle, Orientation), and the order is forced by the Needs (2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9).

Research link: Layers 2 and 4–6 are the class-level form of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11, whose port graphs follow Mendel–Naor nonlinear spectral gaps; Layers 8–10 replace Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and OAI26 p. 55.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

- No `Suggested.lean` at the design stage; nothing was elaborated (this lane does not elaborate).

## Not verifiable

- The sections of ArithmeticTensorProductFormulaPartIV: no text exists (R01). The Checks that cite its Layers 1 and 5 were checked against the library's `Paid`, `Trip` and the filed text of Part IV only.
- The statuses of ArithmeticTensorProductFormulaPartIII §§9.2, 10.1, 11.3 and 13.2 named in the status of 10.1: I read §§7.2 and 14.1 and their status lines, not the sections beneath them.
- Automatic checks set aside as false positives: the citation "CATZeroSpaces §5.3" reported as found nowhere; it is the planned addition (C04).

## Source issues

- none

## For the human reviewers

- Part IV has a triage and no design, and its filed text takes two routes from Part V while Part V takes its definitions from Part IV (R01). Whether Part IV's definitions are stated in Part V, or the two parts are re-cut, is a decision on the family.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f44aa4b33f966f3f995b7404944be1f8f469266b", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->

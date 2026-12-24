<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44439#issuecomment-8022511846 -->
Review (claude) of 0227d6a

Verdict: needs_changes

**Source independence:** 13 passages compared with 2 sources (7 with OAI26TSF, 6 docstrings of OAI26lib), none shared, the longest common run three words ("of ratio two", OAI26TSF line 11066); largest share OAI26lib, cited in all 18 sections (OAI26TSF in 9); contents compared with OAI26lib: it has no table of contents, its folders are grouped into four layers that are those of the filed text and that the needs lines order except Layers 2 and 3, which no source orders: independent.

**Research link:** the bank class, light with its beacons, and the radar are the three interfaces through which the formal library of the source collection (OpenAI, 2026) proves its activation inequality, the counterpart of Proposition 8.43 with Assumption 8.62 of the manuscript on finiteness of Tate–Shafarevich groups (OpenAI, 2026); README, Downstream consumers, and OAI26TSF pp. 203 and 222.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit, the sources being the unrefereed OpenAI manuscript and library (repository openai/math, 2026), whose declarations I read. Field: mathematics (p-adic analysis toward arithmetic). The every-prime and every-beat forms are generalisations with complete routes from the carried statements.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The validity clause of a prism in 3.9(d) reads as two independent implications, where the filed text and the library nest the second under the first

   Light is the hypothesis of the shine theorem and the notion that ActivationOfProjectedProductsPartV is to produce from certificates, so an implementer who reads the stronger condition defines a smaller class of prisms, and the planned passage from certificates to light may then fail. In 3.9(d) (line 349) the sentence runs: for p, p′ with p + p′ in the set of Z, "s_X(p) + s_Y(p′) ≤ s_Z(p + p′) forces equality, and t_X(p) + t_Y(p′) ≤ t_Z(p + p′) forces κ₁ = κ₂ = κ₃, i = i′, r = r′ and j = j′". As written these are two implications, the second with no hypothesis on s. The filed text, §9(d) (board issue 41538), puts the comparison of s among the hypotheses ("with p + p′ ∈ D(Z) and s_X(p) + s_Y(p′) ≤ s_Z(p + p′), equality holds, and t_X … forces …"), and the library does the same: in OAI26lib AX/Prism/API.lean, the field `select` of `Prism.Valid` asks, under `X.s p + Y.s q ≤ Z.s (p+q)`, for the equality together with the implication on t (lines 128–137 of that file's text).

   The two readings differ. Take one facet on a chunk with one column, one row and two lanes, all tags E-related, t ≡ 0 on every spot, s ≡ 1 on x(0, 0) and z(0, 0) and s ≡ 0 on x(0, 1), y(0, 0) and z(0, 1), with the spots placed so that the sums of x(0, 1) and y(0, 0) miss the set of z(0, 0). On the two matching triples both scores add exactly. At the off-match triple (x(0, 0), y(0, 0), z(0, 1)), s gives 1 + 0 > 0, so the nested clause asks nothing; t gives 0 + 0 ≤ 0, so the independent reading demands j = j′, which is false. The prism is valid as filed and invalid as the sentence reads. The route of 3.13 uses only the nested form ("a nonpositive first coordinate forces one bin, and then validity gives lex-positivity"), which is the lexicographic order of the two levels.

   The smallest change: "…for p in the set of X and p′ in that of Y with p + p′ in that of Z and s_X(p) + s_Y(p′) ≤ s_Z(p + p′), equality holds, and if moreover t_X(p) + t_Y(p′) ≤ t_Z(p + p′) then κ₁ = κ₂ = κ₃, i = i′, r = r′ and j = j′." On the instance above this asks nothing at the off-match triple, as the library does.

2. **F02** (P2) The route of 4.14(b) cites PressureLawsAndTaggedPackets §1.2 where the filed text cites ArithmeticTensorProductFormulaPartII §1(d), and 4.14 no longer needs that roadmap

   The filed text, §14 (board issue 41538), bounds the dominated convergence by "Λ(slab) < ∞ by ArithmeticTensorProductFormulaPartII §1(d)" and lists ArithmeticTensorProductFormulaPartII §1 among the needs of §14. In 4.14 the route of (b) (line 507) reads "Λ(slab(b)) = 1/a_b − 1/b_b < ∞ (PressureLawsAndTaggedPackets §1.2)", and neither the *Needs:* line (line 510) nor the Dependencies paragraph (line 643) names ArithmeticTensorProductFormulaPartII. The statement is true either way: PressureLawsAndTaggedPackets §1.2 does give mass(slab_F(b)) = μ_b, and ArithmeticTensorProductFormulaPartII §1.4(d) gives the finiteness of Λ away from 0; I read both at their open heads. But a filed citation is carried as filed, and the design's table of the filed text does not record the change.

   The smallest change: keep the exact value from PressureLawsAndTaggedPackets §1.2 and add the filed citation beside it, "(PressureLawsAndTaggedPackets §1.2; finiteness also by ArithmeticTensorProductFormulaPartII §1.4(d))", and add ArithmeticTensorProductFormulaPartII §1.4 to the *Needs:* line of 4.14 and to its sentence in the Dependencies paragraph of Layer 4. The section already exists and is already cited from 1.3 and 3.11, so no new supplier edge arises.

**Summary.** The design is sound mathematics and a faithful, carefully checked reading of the filed text and of the formal library, but two points need a fix round. The validity clause of a prism (3.9(d)) is reworded so that it can be read as a strictly stronger condition than the filed and the library's one, which changes what Light means; and one filed citation in the route of 4.14 was replaced by a citation of another roadmap. There are six small corrections and two format notes, none blocking.

## C01 — The citations of the three suppliers without a pull request are written without a section sign on the needs lines

On every *Needs:* line and in every Dependencies paragraph the sections of ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIII and PressureLawsAndTaggedPacketsPartV appear as "ActivationOfProjectedProductsPartII 4.14", "ActivationOfProjectedProductsPartIII 3.15" and "PressureLawsAndTaggedPacketsPartV 2.3", while the prose and the supplier contracts write §4.14, §3.15, §3.16 and §2.3(b). This roadmap has a section 4.14 of its own, so a reader of the needs line of 1.1 or of 4.14 itself can take the bare "4.14" for it. The design report explains the reason (the three roadmaps have no pull request yet). I resolved all three by hand: ActivationOfProjectedProductsPartII §4.14(a), (c), (d), (e) in its board design, which is under repair, so its ids may still move; ActivationOfProjectedProductsPartIII §§3.15 and 3.16 in its accepted board design; PressureLawsAndTaggedPacketsPartV §2.3(b) in its accepted board design. Each states what is used here. Write the sign on these lines once the suppliers can be read by name, and place this roadmap after ActivationOfProjectedProductsPartIII in the merge order: the dependency check places it after PressureLawsAndTaggedPacketsPartV only because it cannot see the two sibling parts.

## C02 — Three objects are located in a supplier's section that only uses them

The Conventions (lines 38 and 39), 3.10(b) and the supplier contracts say that the rows R(S, L) are "the set of ActivationOfProjectedProductsPartIII §3.15", and that boxes box(c, w) and the density dens(R) are those of ActivationOfProjectedProductsPartII §4.14(c) (in line 39, of §4.14(e)). In the sibling designs R(S, L) is defined in the Conventions of ActivationOfProjectedProductsPartIII ("The rows of the library") and used in its 3.15; box(c, w) and dens(R) are defined in the Conventions of ActivationOfProjectedProductsPartII ("Boxes", "Sectors") and used in its 4.14(c). A reader who opens the cited sections finds the objects used, not defined. Say "the Conventions of …, used in its §…", and in line 39 move "boxes box(c, w)" from the clause on §4.14(e) to the one on §4.14(c).

## C03 — The Summary's bank inequality omits that the two quotes are real

The first headline of the Summary (line 8) states the inequality for every hydro engine with E(c, empty tape) > −∞. Its statement in 2.7(f) (line 281) also assumes that q = endpoint(ts, Ask(J, L, f)) and p = endpoint(ts, Full(L, f)) are real, as does the library's `earn_literal` (OAI26lib AX/Bank/Earn.lean, the arguments `eq` and `ep` with real q and p). Both quotes are > −∞ once E(c, empty tape) is; what the Summary drops is that they are finite. Add "and both quotes finite" to the headline.

## C04 — "Only the radar assumes the world rules" leaves out 4.15, and "every statement holds for every scene" leaves out the hypothesis of 2.8(b)

The sentence closing the second paragraph of the Summary (line 5) says that every statement holds for every scene and number field and that only the radar assumes the world rules. Section 4.15 (reading a literal bit) is also stated under WAPI, 2.8(b) holds for scenes with modular prices, and 2.4–2.7 are over a normed field with no number field. The Conventions (line 22) have the accurate account. Would "the statements hold for every scene, except that 2.8(b) asks for modular prices; 4.15 and the radar assume the world rules, which 4.18 removes" serve?

## C05 — The Lean statements announced in the Conventions are not the headline theorems

The bullet "Formal statements" (line 44) plans a Lean file with the laws of chords 1.2(a)(i), (ii) and (iv), the numerical facts on bins, the lexicographic separation, and the halo cells and moment formula "with sectors and the angular measure defined there". None of the four headline theorems of the Summary is among them, and the bullet says rightly that they rest on carriers of other roadmaps. As planned, the file would hold auxiliary statements only: 1.2(a)(ii) is the splitting of a finite sum over a disjoint union, and defining sectors and the angular measure again in this roadmap's file would give a second definition of objects that PressureLawsAndTaggedPacketsPartIV §5.10 owns. The package stage decides the file; the bullet would be safer if it said that the headline theorems are not statable at the pins and which carriers are missing, and named at most the self-contained statements of substance (3.12(c), 3.11(a)–(b)).

## C06 — The Check of 4.16 on bits modulo p says "of norm 1" of every element of 2ℤ

In the Check "Bits must be read modulo p" (line 572), "would give chord(wire) − air − Σ echo ∈ 2ℤ, of norm 1 in ℂ_3" holds for the value 2 but not for 0 or 6. The conclusion (no valuation bound follows) is right. "which can have norm 1 in ℂ_3, as 2 does" says what is meant.

## N01 — Several letters carry three or more meanings

p is a prime, a momentum and an endpoint; q a tint's slack, an endpoint and the coordinate q₁; d a desk's threshold, the halo parameter and a slope; b a band, a beat, a log and a focus value; R rates, the rows R(S, L), a predicate of a trio and an arena; K a number field and a sector; l both the first entry of a chunk's shape and a lane index (line 39). Each use is locally clear; a sentence in the Conventions listing the reused letters would help a first reader.

## N02 — "The mass b_b − a_b" in the Check of 4.14

In the Check "First moments" (line 519) the integral of r against dr/r gives the length b_b − a_b of the band, not a mass.

## Verified sound

**Dependency check.**

```
candidate: ActivationOfProjectedProductsPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartV (the intake inserts it when its design is accepted)
depcheck: 109 roadmaps, 502 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Neither check reads the two sibling parts (C01); I checked by hand that neither sibling design names this roadmap on a needs line (both name it in prose and under Downstream consumers only), so the direction II → III → IV has no cycle. This lane does not elaborate Lean, and a design has no Lean file.

**Principles.** No route-specific shortcut (the design adds the general forms 2.8(c), 3.12(c)–(d), 3.13(c)–(d), 4.16(a), 4.17(f), 4.18 beside the filed ones); nothing re-planned (local worlds are handed to this roadmap by PressureLawsAndTaggedPacketsPartIII, Scope and ownership and Downstream consumers); one direction of supply; no copied passage; no algorithm; `"gaps": []` and no "must provide" line.

**Sources, the seeded sample.** All fifteen sampled targets were checked against the library's text at commit 25d68c0 (31 files fetched) and, where the README cites it, against the manuscript.

- OAI26TSF: Proposition 8.43 on p. 203 (line 10117); Definition 8.44 and Theorem 8.45 with the rules, the Jensen rule and the Wishart estimate, scalar form hM(1 − M/B), on p. 204 (lines 10134–10186); §8.6 from p. 205 with convexity under translation (line 10196) and "convex and bounded above on a half-line" (line 10456); §8.6.2 from p. 207 with s = log(p)/(2p²) (line 10308), copies at distance sp/a (line 10566), the integral against dr/r² on (a, pa) (line 10574), ending on p. 213; Definition 8.61 and Assumption 8.62 on p. 222 (lines 11061, 11094). Running heads agree with the page markers on these pages.
- OAI26lib, declarations read and compared with the README: `Fleet.kept`, `Stencil`, `Desk`, `Stencil.Scores`, `Stencil.Good`, `Stencil.Fits`, `credit`, `Desk.cap` (Weave/Stencil.lean); `song`, `full`, `ask`, `Full`, `Ask`, `full_valid`, `ask_valid` (Weave/Book.lean); `Bank` (Bank/API.lean, lines 24–31); `chord`, `chord_pull`, `chord_part` (Weave/Chord.lean); `mul_miss`, `mul_miss_above`, `mul_miss_window` (Weave/Miss.lean); `Glass` (Weave/Glass.lean); `Lens`, `Hits`, `Route`, `Focus`, `refine_score` (Weave/Lens.lean); `Theater`, `Keeps`, `Reach`, `Cmd`, `Cmd.iff`, `Trio`, `Reach.mid` (Chorus/Base.lean); `Guarded`, `Dial.trio`, `Reach.buy`, `Reach.drive` (Chorus/Dial.lean); `endpoint`, `Amplifies`, `amplify`, `lift` (Chorus/Lift.lean); `Rig` (Bank/Rig.lean); `coverFee`, `Ticket`, `call`, `bid`, `Ticket.mid`, `Ticket.swap`, `Ticket.redeem`, `opening`, `settle` (Bank/Ticket.lean); `earn_literal`, `pool_bank` (Bank/Earn.lean); `from_scene` (Bank/FromScene.lean); `Tint`, `Tint.Good`, `Spot`, `Spot.Good`, `Spot.Offers`, `GoodX`, `GoodY`, `GoodZ`, `Facet.Good`, `fuel`, `Prism.Valid`, `Light` (Prism/API.lean); `Cell.cut`, `Cell.away`, `Cell.iInter`, `Cell.ribbon`, `Cell.inside` (Prism/Cuts.lean); `Spot.rect_good`, `Spot.rect_money` (Prism/Rect.lean); `step`, `n`, `c`, `count`, `left`, `right`, `gap`, `in_x`, `in_y`, `rigid` (Prism/Bins.lean); `Up`, `boost`, `shift`, `tunes` (Prism/Height.lean); `Beacon`, `Beacon.Good`, `beat`, `minima`, `parses` (Prism/Beacon.lean); `Light.shine` (Prism/Shine.lean); `tip`, `halo`, `dab`, `halo_iff`, `halo_settles` (Mist/Halo.lean); `Coast`, `joins`, `Good.Ready` (Mist/Routing.lean); `depth`, `band`, `area`, `moment_limit`, `desk`, `fits` (Mist/Station.lean); `lit`, `Lit`, `Beam`, `beam`, `lamp`, `copy` (Hoist/Bool.lean); `Cabin`, `air`, `In`, `Out` (Radar/Surface.lean); `toll`, `Radar` (Radar/API.lean); `radar` (Radar/Rate.lean); `A` as a `SeparationQuotient` with no completion (RankCircuits/Virtual/Evaluation.lean, line 47, which bears out the Check "The completion is not taken"); `selector`, `pick`, `leaf_eq`, `value_leaf` (Virtual/Value.lean); `Aux`, `Row`, `key`, `name`, `name_inj`, `not_rows` (Virtual/Names.lean). The only disagreement with the README is R01.

**Adversarial table.** Values computed by me.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Check, scalar chunk | chunk (1, 1, 1), q = 1/100, R(x) = 1, R(y) = 25 and 24; matrix case | scalar: 1 ≤ 4·0.01·25 = 1 holds, 1 ≤ 0.96 fails; matrix case needs n = 1 ≤ q²·l = 10⁻⁴, fails; payoff 0.8·1, credit at h = 2 is 1.6 | true | none |
| 1.1(d) bank, empty fleet | F with no chunk | credit = 0, Ask = ∅; reads cost(c, ts + Full) ≤ cost(c, ts) + Σ_i d·mass(U(i)), the charge of add_test with slack (d, 0) | consistent | none |
| 1.2(a)(i) | I = {1, 2}, φ constant, e full and e the equality | full: x₁² + 2x₁x₂ + x₂² = y_b²; equality at (1, 1): 2 against 4 | hypothesis needed, Check true | none |
| 1.2(a)(iv) | ℂ_2: x = 1, y = 3; x = 9/4, y = 1/4 | 1 − 9 = −8, norm 1/8 = e^(−3 log 2); second: norms 4 and 4, x − y = 2, x² − y² = 80/16 = 5, norm 1 | true, Check true | none |
| 1.2(b), first claim | U or V empty; f = 0 in the separation | empty: x or y is e_∅ = 0; f = 0 forces c > 0 and W = ∅; L′ = {q₁ > a_U + a_V} ∩ {f < c} is two admissible cuts (constant −(a_U + a_V) ≠ 0, then 0 ∉ the set) | true | none |
| 1.2(b), second claim | split at a/2 | upper × any: sums in {q₁ > a/2 − a/4 = a/4} ∌ 0; lower × lower: sums in {q₁ < a}, a cell (constant a ≠ 0), disjoint from W ⊆ {q₁ > a}; the cuts of G stay admissible on U since 0 ∉ the stage of G gives 0 ∉ its intersection with U | true | none |
| 1.3(b), (d) | empty window; d = 1, δ = 0.3, m = n = 1, B = 1 | empty family is a glass (0 ≤ 0, e_∅ = 0); a_σ = 1, b_ζ = 1, non-kept hit: 1 + 1 − 0.3 = 1.7 ≤ 2; kept: three errors δ/3 | true | none |
| 2.4(a), (c) | empty command; cost(b) = −∞ | Reach(b, β, true) ⟺ cost(b) ≤ β (forward by Keeps at w = 0); with cost(b) > −∞ both cost(b + p), cost(b + q) lie in [cost(b), β] and are real | true | none |
| 2.5(d) and its Check | α = {1, 2}, no record at core(x) | held maps are the constants (PressureLawsAndTaggedPacketsPartII §1.2, Checks); r ≡ 1 or r ≡ 2; f = (1, 0): f∘r ≡ 1 or ≡ 0 | true | none |
| 2.5, A_W(x) over 𝔽 = ℝ | ultrametric algebra over an archimedean field | ‖2y‖ = 2‖y‖ ≤ ‖y‖ gives y = 0, so A_W(x) = 0 and ‖1‖ = 0 ≤ 1 | statement stays true | none |
| 2.7(a)–(e) | d(L) = 1, h = 1, δ = 1/8, a = 1, b = 2, q + cap = 10, p = 2 | (kept, 6, 1, 2.375); d′ = 1; (kept, 2, 1, 1.875); midpoint (kept, 4, 1, 2.125) = (kept, 16/4, 1, 2 + 1/4 − 1/8); (d): p + payoff(1/8) ≤ 4, i.e. p + 4·payoff(h/4 − δ) ≤ q + cap after 4p + 4·payoff ≤ q + cap + 3p | true | none |
| 2.7(f), the limit | δ → 0⁺ | 4·payoff(R, q, h/4) = payoff(R, q, h) = credit, payoff linear in h | true | C03 (Summary) |
| 2.8(a) | constant engine +∞ | blank: ∞ = ∞; earn: ∞ + x ≤ ∞; not real at the empty tape, so in no pool (PressureLawsAndTaggedPacketsPartIII §1.3, Checks) | true | none |
| 3.9(d) | one facet, two lanes, s = (1, 0; 0; 1, 0), t ≡ 0 | off-match triple: s gives 1 > 0, t gives 0 ≤ 0; nested clause satisfied, independent clause violated | two readings differ | R01 |
| 3.10(a), (b) | ι = ∅, box [1, 2], R = 2; w_k ≤ 0 | Λ((1, 2)) = 1 − 1/2 = 1/2; dens(2) = 1/4; (1 − q)/4 < 1/2; with w_k ≤ 0 the interior is ∅, a cell | true | none |
| 3.11(a) | q = h = 10⁻⁶; symbolic | n = ⌊692800.6⌋ = 692800; n·h = 0.6928 ≥ 0.692731; c_(n−1) = 2·e^(−0.0002469) ≈ 1.999506 ≤ 1.999968; c₁ − c₀ ≈ 1.0001325·10⁻⁶ > 1.000052·10⁻⁶; (1 + 100q)(1 − 500q) = 1 − 400q − 50000q²; 2 ≤ (2 − 32q)(1 + 32q) ⟺ q ≤ 1/32; (1 + 32q)(1 − 2q) = 1 + 30q − 64q² > 1 + 10q; (2 − 32q)(1 + 2q) = 2 − 28q − 64q² < 2 − 10q | true | none |
| 3.11(b) | i ≠ k | identity c_i − c_k = c_kδ − c_j·y − c_i(x − 1) + c_k(z − 1 − δ) expands to c_i − c_k + (c_k·z − c_i·x − c_j·y); then (c_i + c_k)·20q·h < 2q·h, so c_i + c_k < 1/10 against c ≥ 1 | true | none |
| 3.11(d) | w = 0 and w > 0 | additivity: 2c_i·χ(p + p′) − c_i²(w + 1) on both sides; 2|z − c_j| ≤ c_j·h < c_j(1 + 20q)h < |c_j − c_k|; at w = 0 the X-term is linear in c_i and (b) gives i = k | true | none |
| 3.12(a), (c) | K = {(0, 0, 1), (1, −5, 0), (0, 1, −3)}; the non-closed K | f = 21x₁ + 4x₂ + x₃: 1, 21 − 20 = 1, 4 − 3 = 1; non-closed: β ≥ 1 and α/m − β ≥ 1 for all m give −β ≥ 1 | true | none |
| 3.13(b), (d) | one facet, q = h = 10⁻⁶, fuel φ | credit/b = 692800·(1 − 2·10⁻⁶)(1 − 2·10⁻⁵)·φ ≈ 692784.8·φ; c ≤ 0.999·693147.18·φ ≈ 692454.0·φ; ratio ≈ 1.000478; thresholds c_i(1 − 2q)b ≤ 2b and ≤ b·p_∗ since p_∗ ≥ c_i(1 − 2q) on z-zones | true at every b > 0 | none |
| 4.14(a), (b) | ι = ∅, d = 0.1; ι a point, K = [−1, 1] | halo = {p_∗ > −0.1}; dab at p_∗ = −0.05 is 0.346574 < 0.693147; mass(K) = ∫ (1/2)(1 + x²)^(−3/2) dx over [−1, 1] = 1/√2; moment = log 2/√2 ≈ 0.490129 | true | N02 |
| 4.14(d), capture | 0 < d < qδ, p_∗ + p′_∗ ∈ (1 + 10q, 2 − 10q) | s(1 − q) > 1 + 9q − 10q² ≥ 1 + q; s(1 + q) < 2 − 8q − 8q² + 2q³ ≤ 2; so p′_∗ ∈ ((1 + q)δ − d, 2δ − d) ⊂ (δ, 2δ) and p_∗ > 1 + 10q − 2δ ≥ 1 + 8q | true | R02 (citation only) |
| 4.16, Check | one entry joining (i, k), sea empty | air_j = wire_i·wire_k; In at core(log 2/4) and core(log 2/(4δ)) | true | C06 |
| 4.16(a) constraints | p = 2 filed; p = 3, b = log 3/18; the manuscript's s | p = 2: dep·minima = 2b, dep·2·minima = log 2/2 ≤ log 2; p = 3: 3b ≥ 2b, 9b = 0.549306 ≤ 1.098612, 2b = 0.122068; s: p·s ≥ 2s and p²·s = log p/2 | true | none |
| 4.17, the Theorem | loss and the chain | loss(d) = cap(desk d) + Σ(fee + d) with cap = Σ 2·beat·mass(area), fee = −2·beat·mass + depth·moment; H(c + In) ≤ R(c, Full) + Σ(fee + d) ≤ R(c, Ask) + loss − credit ≤ H(c + Out) − (credit − loss) | true | none |
| 4.17(f), each step at p | wall, the integer identity, 4.15(c), add_test | outer piece {dab_p(f) > log p}: bound e^(−log p) = 1/p; p·m has norm ≤ 1/p; h_k ≤ 2b ≤ dep·minima ≤ log p/p; on a cell of slab(band_p), β ≤ dep·q₁ < dep·p·minima ≤ log p, so the outer pieces meet the target; slack −2b + dep·q₁ ≥ 0 since dep·minima ≥ 2b; ell(band_p) = log p | true | none |
| 4.17 Check, toll | X-wire of colour mass m | depth = log 2/4 = 0.173287; (log 2)²/4 = 0.120113 | true | none |
| 4.18 | star scene, nonempty axes | WAPI by PressureLawsAndTaggedPacketsPartIII §4.9(d); modular prices by ArithmeticTensorProductFormulaPartX §4.2(a′) | both discharged | none |
| Conventions, valuations | ℂ_2 | ‖2‖ = 1/2 = e^(−0.693147); e^(−1) = 0.367879 < 1/2, so val(2) ≥ 1 fails | true | none |

**Duplication audit.** Mathlib has none of the roadmap's objects. The cited Mathlib declarations exist at the pin: `geometric_hahn_banach_open` (Analysis/LocallyConvex/Separation.lean), `lebesgue_number_lemma_of_metric` (Topology/MetricSpace/Pseudo/Lemmas.lean), `IsCompact.uniformContinuousOn_of_continuous` (Topology/UniformSpace/HeineCantor.lean), `MeasureTheory.tendsto_integral_of_dominated_convergence` (MeasureTheory/Integral/DominatedConvergence.lean, along sequences), `Convex.addHaar_frontier` (Analysis/Convex/Measure.lean), `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean), `IsCompact.exists_isMinOn` (Topology/Order/Compact.lean), `isCompact_iff_ultrafilter_le_nhds` (Topology/Compactness/Compact.lean), `InnerProductSpace.toDual` (Analysis/InnerProductSpace/Dual.lean), `Convex.add` (Analysis/Convex/Basic.lean), `IsOpen.add_left` (the additive form of `IsOpen.mul_left`, Topology/Algebra/Group/Pointwise.lean), `SeparationQuotient`, `IsUltrametricDist`, `PadicComplex` (NumberTheory/Padics/Complex.lean). The overlap facts list no pull request changing this roadmap, no dropped id and no second copy.

Supplier sections resolved at the open heads, each read and found to state what is used: PressureLawsAndTaggedPackets §§1.1 (cells, with ∅ a cell and the admissible cuts), 1.2 (Λ(t·U) = Λ(U)/t, masses and moments of slabs), 1.3 (the cut, intersection and products laws as the routes of 1.2 and 1.3 use them), 1.4, 1.5, 2.1 (rule (vi), WAPI); PressureLawsAndTaggedPacketsPartII §§1.1–1.5, 1.13(e), 2.6 (Checks), 2.7, 2.9, 3.10, 3.11(b); PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 (the clauses base, mono, model, wall, test, add_test, copy_bit in the forms 4.15 and 4.17 use), 1.3 (pools, quotes, the arena of a pool), 2.4(b)–(c), 4.9(d); PressureLawsAndTaggedPacketsPartIV §5.10(a), (c), (f); ArithmeticTensorProductFormulaPartII §1.4(c), (d); ArithmeticTensorProductFormulaPartX §§2.5, 3.3, 4.2(a′); and the three board designs of C01.

Overlap check: read PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPackets (the lists of roadmaps on main and by results are empty); one object in common, the local worlds and evaluation algebras behind the arena of a pool, which PressureLawsAndTaggedPacketsPartIII names by locator and leaves to this roadmap (its Scope and its Downstream consumers): owner ActivationOfProjectedProductsPartIV §2.5.

**Completeness.** Every section has its status, its locators and a *Needs:* line; the Checks I evaluated (all of them) are true, apart from the wording of C06, and each tells the object from a named wrong variant. The layers are those of the filed text; Layers 2 and 3 are independent of each other, Layer 4 needs 3.13, 1.1, 1.2 and (for 4.18) 2.8.

**Headline theorems.** The bank inequality at one engine (2.7(f)), banks from scenes (2.8(b)), the shine theorem (3.13(b), (d)) and the radar (4.17, 4.17(f), 4.18). None is statable at the pins: scenes, configurations, engines and arenas are carriers of other roadmaps (C05).

Downstream use: banks from scenes (2.8(b), with the bank class 1.1(d)), 7 clauses: scene with modular prices → PressureLawsAndTaggedPacketsPartII §1.13(e); number field and costs H over (S, K) → PressureLawsAndTaggedPacketsPartII §1.3; prime p and ring map K → ℂ_p → Mathlib `PadicComplex`; arena of H at v → PressureLawsAndTaggedPacketsPartIII §1.2(b); good stencil fitting a desk, credit, cap → 1.1(a)–(b) with fleets, Wet and payoff of ActivationOfProjectedProductsPartII §4.14(d); Full and Ask → 1.1(c); held symbols of size ≤ 1 and Valid → PressureLawsAndTaggedPacketsPartII §1.2, PressureLawsAndTaggedPacketsPartIII §1.2(a).

Downstream use: the shine theorem (3.13(d)), 5 clauses: activation problem and grouping → ActivationOfProjectedProductsPartII §4.14(a), (c); Light(A, c) → 3.9(e), whose validity clause is R01; chart → PressureLawsAndTaggedPacketsPartIV §5.10(f); good beacon at beat b → 3.13(a), (c); credit → 1.1(a).

Downstream use: the radar (4.17 and 4.18(a)), 8 clauses: WAPI → PressureLawsAndTaggedPackets §2.1, discharged by PressureLawsAndTaggedPacketsPartIII §4.9(d); good beacon → 3.13; coast with its slopes → 4.14(c); costs and H_fin(v) → PressureLawsAndTaggedPacketsPartII §1.3; bank arena → 1.1(d); cabin, In, Out, Shield, Back, toll → 4.16; valid configurations and records → PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2; here(a, ·) and dab → Conventions (PressureLawsAndTaggedPacketsPartIV §5.10(f), Mathlib `InnerProductSpace.toDual`) and 4.14.

**Copyright and scope.**

Source independence: 13 passages compared with 2 sources (7 with OAI26TSF, 6 docstrings of OAI26lib), none shared, the longest common run three words ("of ratio two", OAI26TSF line 11066); largest share OAI26lib, cited in all 18 sections (OAI26TSF in 9); contents compared with OAI26lib: it has no table of contents, its folders are grouped into four layers that are those of the filed text and that the needs lines order except Layers 2 and 3, which no source orders: independent.

Research link: the bank class, light with its beacons, and the radar are the three interfaces through which the formal library of the source collection (OpenAI, 2026) proves its activation inequality, the counterpart of Proposition 8.43 with Assumption 8.62 of the manuscript on finiteness of Tate–Shafarevich groups (OpenAI, 2026); README, Downstream consumers, and OAI26TSF pp. 203 and 222.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit, the sources being the unrefereed OpenAI manuscript and library (repository openai/math, 2026), whose declarations I read. Field: mathematics (p-adic analysis toward arithmetic). The every-prime and every-beat forms are generalisations with complete routes from the carried statements.

Filed text: 17 sections compared (with the Scope, the Notation and the Sources of board issue 41538); departures: R01, R02. Statuses are as filed in every section. The interior slopes carried by the coast (4.14(c)) make precise the filed "fix an interior slope" and cover the filed statement; the citations of the filed §§1(b), 5 and 12(a) of other roadmaps follow the text to where those roadmaps now have it.

## Not verifiable

- The T2 routes of 2.5(a)–(c) and 2.6(a)–(e) were checked at the level of the library's statements (Dial.lean, Lift.lean, Rig.lean), not step by step; the files Chorus/Build, Slots, Flash, Tests, Bank/Loud, Reel, Tune and RankCircuits/Virtual/Yard, Fence, Band, Project, Execute, Multiply, Probe, Quote, Pull, Block, Pool, Arena were not opened in this round, so the existence and uniqueness of the projections e_(F,U) of 2.5 rest on the filed text.
- The steps (a)–(e) of 4.17 were checked against Radar/Rate.lean and by hand, not against Receiver, Spray, Mixer, Response and Charge.
- The design of ActivationOfProjectedProductsPartII was read at the head its review was made on; it is under repair, and its ids may change.
- Elaboration: not available in this lane, and a design has no Lean file.

## Source issues

- none

## For the human reviewers

- Licence: both sources are files of the repository openai/math, Apache-2.0 with the copyright placeholder of the licence's appendix unfilled (filed text, licence field); the manifest records them as the authors' own pages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0227d6a364cc62641e05a29c59b9f15132241a52", "job": "REV-DESIGN-ActivationOfProjectedProductsPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->

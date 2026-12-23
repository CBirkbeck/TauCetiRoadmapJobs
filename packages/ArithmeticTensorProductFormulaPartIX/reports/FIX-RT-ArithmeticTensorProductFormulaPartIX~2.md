# FIX-RT-ArithmeticTensorProductFormulaPartIX~2

Repair of red-team round 2. Both passes, a and b, are of head d6ae68a, and both accepted the roadmap. Neither raises a finding (no R or F id). Pass a has three small corrections (C01–C03); pass b has two small corrections (C01–C02) and two format notes (N01–N02). Each has a section below, in the form the last repair used; the two that say the same thing are merged.

Only `packages/ArithmeticTensorProductFormulaPartIX/README.md` changed: Layer 1's opening paragraph, 1.3, 2.2 (its *Needs:* line and the Layer 2 Dependencies), 4.1(ii) and 5.1. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## RT-ArithmeticTensorProductFormulaPartIX~2a/C01, RT-ArithmeticTensorProductFormulaPartIX~2b/N02 (small correction, format note) — no change needed

No edit, as both passes say. This is the brief's rule on two adders of one id: the second to merge renumbers its addition and its citations. On main, Layer 8 of ArithmeticTensorPrices ends at 8.5, so the unit `holder-inequality-for-soft-maxima` must carry 8.6. The overlap report says the same: the open head of ArithmeticTensorProductFormula adds a §8.6 too.

## RT-ArithmeticTensorProductFormulaPartIX~2a/C02 (small correction) — applied

4.1(ii). Old: "for a ring R, a ring map ι : R → A …". New: "for a commutative ring R, a ring map ι : R → A …".

ArithmeticTensorPricesPartII §1.3 at its open head reads "Let R be a commutative ring". The Lean statement `IsLocalPrice.exists_nearLimit` already has `[CommRing R]`, and its docstring already says "a commutative ring", so the README now agrees with the Lean file.

Same pattern elsewhere: 4.3(ii) ("a commutative ring R") and `IsReductionAlong` and `exists_isReductionAlong` (`[CommRing R]`) were already right. No other "ring R" occurs in the README.

## RT-ArithmeticTensorProductFormulaPartIX~2a/C03 (small correction) — applied

5.1 gains one new paragraph after its list: "At u = {a}, where W(u) = 0, copies_u is atom_a(X), and the clause on copies is the atom formula of §4.1(b), P(atom_a(X), s; T) = charge‖T‖_(C,s): it too holds at every tariff, from the direct-sum law and single entries."

The first sentence of the route also changes. Old: "the lower bound of its atom formula §4.1(b), which none of these routes takes". New: "its route to the lower bound of the atom formula §4.1(b) through a covector that norms T, which none of these routes takes". The route sentence and the new paragraph no longer seem to disagree.

Verified at the open head of ArithmeticTensorProductFormula:
- **The two views are the same.** copies_u is the view in which every point of u sees everything (its §2.2 Checks), and atom_a(X) has equality at a and the full relation elsewhere. So copies_{a} = atom_a(X).
- **The width is 0.** A width function has W({a}) = 0 (its Conventions).
- **The formulas agree.** The scored norm of §3.3 gives charge‖T‖_(C,s) = (λ/2)·ln Σ_x e^(2s(x)/λ)·|T_x|² = soft_(λ/2)(λ·ln|T_x| + s(x))_x when the flag is on, and the maximum of the same terms when it is off. This is soft_(W({a})+c_C) of the third clause of §4.3(f).
- **What fullness does in Part I.** Its Conventions say that fullness enters through a covector A with |Σ A_x·T_x| = ‖A‖′·‖T‖_C. That is the step the new route sentence names.

The Conventions bullet "Full tariffs" speaks of Part I's routes and stays true as written.

## RT-ArithmeticTensorProductFormulaPartIX~2b/C01 (small correction) — applied

The opening of Layer 1. Old: "π_c is the partition the scale fixes (ArithmeticTensorProductFormulaPartIV §7.1)". New: "π_c is a partition of c (ArithmeticTensorProductFormulaPartIV §7.1), chosen once for each scale; Speed(c) holds at every partition (ArithmeticTensorProductFormulaPartIV §7.3), so any choice serves".

Verified at the open head of Part IV:
- §7.1 defines a partition as a bijection from the pages onto Tip_k × {0, …, P/q/T − 1} and proves that one exists. It singles none out.
- §7.3(c) states Speed(c) "for every partition π".

The later uses of π_c read correctly with a chosen partition: 1.2's opening ("under π_c"), 1.2(iii) and 1.5 step 1 ("at the partition π_c"). None of them needed a change.

## RT-ArithmeticTensorProductFormulaPartIX~2b/C02 (small correction) — applied

1.3, the definition of lane derivations over an additive group G. Old: "…for an available signal u and a fixed δ ∈ G; the bits of the code of the lane l are available at no cost, and a slide of an available code costs its width." New: "…for an available signal u and a fixed δ ∈ G, and a slide of an available code costs its width. When G is the group of lanes of a scale, the vectors of (ℤ/2)^dH (ArithmeticTensorProductFormulaPartIV §6.3), the dH bits of the lane l are moreover available at no cost."

Verified:
- **Part IV.** §6.3(d) defines lanes as the vectors of (ℤ/2)^dH.
- **The library.** I read OAI26lib Fl/Diag/Slide.lean at 25d68c0. `laneCode` is defined only for `c.Lane`, a lane of a scale, and the class `Slides` (slide moves and the lane id at cost 0) is stated on `σ × c.Lane`. A slide costs the width of the signal (`slide_cost`, `k + width α`).
- **What uses the lane code.** Clause (i) does not. The route of (ii), which counts "the dH bits of the lane code" among its variables, is at the lanes of a scale.

Same pattern elsewhere: the Check "One lane" (G = {0}) uses no lane code and stays as it is.

## RT-ArithmeticTensorProductFormulaPartIX~2b/N01 (format note) — applied in part

**Applied for the route of 2.2(c).** The *Needs:* line of 2.2 gains ArithmeticTensorProductFormulaPartVIII §6.3, §7.5, §8.2 and §10.2, each with its own sign. The Layer 2 Dependencies now read "ArithmeticTensorProductFormulaPartVIII §§6.3, 7.5, 8.2, 10.2 and 14.2".
- Why these are prerequisites: the route of (S) takes the box class §8.2(c) through §10.2(b), with the instances §6.3(d) of the pairing class and §7.5(e) of the radix class.
- Each exists at the open head e7bb34d with those clause labels.
- None of the four cites this roadmap on a *Needs:* line, so there is no cycle; the section check confirms it.
- The Part VIII entry under the supplier contracts already named all four, so it needed no change.

**Not added, for these reasons:**
- *The Remark of ArithmeticTensorProductFormulaPartVI §7.1.* It describes how the library's instance uses the failure of a flat and states nothing 2.2 uses. The route cites it as an outline ("outlines it"), and a *Needs:* line holds prerequisites only.
- *Sections cited only by Checks.* These are ArithmeticTensorProductFormulaPartIV §6.2 (1.2), ArithmeticTensorProductFormula §5.3 and ArithmeticTensorProductFormulaPartIII §1.1 (5.1), ArithmeticTensorPrices §9.1 and ArithmeticTensorProductFormula §2.4 (5.2), and ArithmeticTensorProductFormula §2.3 (7.1). A *Needs:* line lists what a section's statement and route need, so that the schedule does not hold a section behind one that only a sanity check reads. Each of these Checks already names its section in place, which is the marking the note allows as an alternative.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 1, π_c a chosen partition | k = 1: tips (−, 0), (+, 0), n_pg = 2·(P/q/T) pages; two different partitions | each partition gives P/q/T pages per tip; \|Strips\|·H = (P/q/T)·n_ex·q = E − E/r^1000 for both; Speed(c) holds at both (Part IV §7.3(c)) | holds; 1.2(i)–(iv) and 1.5 do not depend on which partition | reworded |
| 1.3, lane derivations over any G | G = {0}; G = ℤ/2 with δ = 1; G = (ℤ/2)^dH | slides are identities, and (i) is BooleanCircuitsAndBitArithmetic §3.1; b(v, l) = b(v, l + 1) has 2 obeying assignments per orbit, a Check unchanged; H = 2^dH lanes, lane code dH bits, counted in the rows of (ii) | holds; the code is defined only where (ii) uses it | reworded |
| 1.3, cost of a slide | a 1-bit signal; a code of width w | cost 1; cost w, as `slide_cost` (k + width α) | holds | none |
| 4.1(ii), commutative R | R = ℤ, A = ℚ, v = \|·\|₃, j onto 𝔽₃; R = ℤ with j onto 𝔽₂ | j(ρ) = 0 ⇔ 3 ∣ ρ ⇔ \|ρ\|₃ < 1, so the datum holds; j(3) = 1 although \|3\|₃ < 1, so the hypothesis fails, as the Check of 4.1 says | holds | "commutative" added |
| 5.1, atom formula from copies, flag on | λ = 1, s = 0, T = (3, 4); λ = 1, s = (0, 1), T = (1, 1); T = 0 | soft_(1/2)(ln 3, ln 4) = ½·ln 25 = 1.609438 = ln 5 = charge‖T‖; ½·ln(e⁰ + e²) = 1.063464 = ½·ln(1 + e²) = charge‖T‖_(C,s); −∞ = −∞ | holds | new paragraph |
| 5.1, atom formula from copies, flag off | cold tariff, s = (0, 3), T = (1, 1) | max(0 + 0, 3 + 0) = 3, Part I §4.1 Check | holds | none |
| 5.1, the view and the width | X = {1, 2}; X a point | atom_a(X) = copies_{a}: equality at a, full relation elsewhere; with one point the support is empty ⊆ {a}; W({a}) = 0 | holds | none |
| 5.1, Check "Single entries at every tariff" | T = (3, 4) at u = {a} | (λ/2)·ln 25 = λ·ln 5, the value of the new paragraph at s = 0 | agrees | none |
| 2.2(c), the added needs | Part VIII §§6.3(d), 7.5(e), 8.2(c), 10.2(b) | 8.2(c): box class for k ≥ 2 if (F_(k+1)) fails, instance 10.2(b); 6.3(d), 7.5(e): the pairing and radix classes hold | the route of (S) uses each | listed |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 (opening) | ArithmeticTensorProductFormulaPartIV §7.1 | open head a9f7484 | yes | partitions; one exists |
| Layer 1 (opening) | ArithmeticTensorProductFormulaPartIV §7.3 | open head a9f7484 | yes | (c) Speed(c) for every partition π |
| 1.3 | ArithmeticTensorProductFormulaPartIV §6.3 | open head a9f7484 | yes | (d) lanes are the vectors of (ℤ/2)^dH; already on the *Needs:* line |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §6.3 | open head e7bb34d | yes | (d) the pairing class holds |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §7.5 | open head e7bb34d | yes | (e) the radix class holds |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §8.2 | open head e7bb34d | yes | (c) the box class, its instance 10.2(b) |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §10.2 | open head e7bb34d | yes | (b) Boxed at all large scales if (F_(k+1)) fails |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §14.2 | open head e7bb34d | yes | (c) the speed class; unchanged |
| 4.1 | ArithmeticTensorPricesPartII §1.3 | open head 571f6d5 | yes | R a commutative ring, ι with v(ι(r)) ≤ 1, j surjective with kernel {v(ι r) < 1} |
| 5.1 | ArithmeticTensorProductFormula §4.1 | open head f8019b2 | yes | (b) the atom formula P(atom_a(X), s; T) = charge‖T‖_(C,s) |
| 5.1 | ArithmeticTensorProductFormula §4.3 | open head f8019b2 | yes | (f) third clause, copies_u at width W(u) + c_C |

## Checks

- **Elaboration.** `Suggested.lean` is unchanged. `lake env lean packages/ArithmeticTensorProductFormulaPartIX/Suggested.lean` exited 0 in 9 s. It printed ten `declaration uses 'sorry'` warnings (lines 700, 810, 828, 854, 966, 973, 981, 1020, 1028 and 1034) and nothing else.
- **Binders.** I ran no `#check @` file, because no declaration changed. The README now agrees with the elaborated type of `IsLocalPrice.exists_nearLimit` (`[CommRing R]`) in `signatures.md`. No backticked Lean name was added to or removed from the README.
- **Dependency check.**

      depcheck: 92 roadmaps, 390 edges, 0 problem(s)

- **Section check.**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); ArithmeticTensorProductFormulaPartVII (#8104 at bb06fbe); ArithmeticTensorProductFormulaPartVIII (#8092 at e7bb34d); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormula (#7719 at f8019b2)
      sections: 0 finding(s) against ff58ad07f753 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Sources.** No new work. Slide.lean belongs to the OAI26lib entry: same commit and a folder its locator already lists. I read it as text from the openai/math repository at 25d68c0. `sources.toml` is unchanged, and no text was requested.
- **Gate failures.** The brief lists none.

## For the maintainer

- **Names other roadmaps cite.** None changed: no section id, clause label or Lean declaration changed.
- **Part I's account of fullness, again.** 5.1 now says outright that the atom formula of ArithmeticTensorProductFormula §4.1(b) holds at every tariff, as the copies clause at one site. The Conventions of ArithmeticTensorProductFormula still say that the lower bound of the atom formula needs a full tariff. That is true of Part I's route but not needed for the statement. The last repair report raised the same point, and pass b of this round raised it for the human reviewers. Nothing here depends on how Part I words it.
- **Questions for the author (both passes).** These are not findings and changed nothing:
  - the passage to scored prices in step 1 of 4.4;
  - why 3.1 asks dim E ≥ 1. The library's anchor asks for a nontrivial E, and ArithmeticTensorProductFormulaPartIII §15.1(a), which 3.1 applies, has that hypothesis.

## Filed text

| filed section | where | status |
|---|---|---|
| §1 the diagonal step | Layer 1 opening, 1.3 | statement the same. The route's "the partition fixed by the scale" is reworded as a partition chosen once for each scale (b/C01). The lane code in the definition of 1.3, a section beyond the filed text, is confined to the lanes of a scale (b/C02). |
| §2 the induction; flats in every dimension | 2.2 *Needs:*, Layer 2 Dependencies | statement the same. Part VIII §§6.3, 7.5, 8.2 and 10.2 are added to the needs. The filed route of (S) names them as the box class and the pairing and radix instances, and the filed Needs line has "Part VIII §14" (b/N01). |
| §4 reduction; the addition to AP2 §1.3 | 4.1(ii) | statement the same. "commutative" is added, which is the hypothesis of AP2 §1.3, the statement the filed (ii) carries to E (a/C02). |
| §5 backings and the strip theorem | 5.1 | statements (a)–(e) the same, (c) still `corrected: RT-ArithmeticTensorProductFormulaPartIX~1a/F01, RT-ArithmeticTensorProductFormulaPartIX~1b/F01` in its citation of Part I §6. 5.1, beyond the filed text, gains the sentence on the atom formula (a/C03). |

## Beyond the filed text

- 5.1: the atom formula of ArithmeticTensorProductFormula §4.1(b) at every tariff, as the copies clause at one site.
- Layer 1: the sentence that Speed holds at every partition (ArithmeticTensorProductFormulaPartIV §7.3), so any choice of π_c serves.

## Doubts about the filed text

None.

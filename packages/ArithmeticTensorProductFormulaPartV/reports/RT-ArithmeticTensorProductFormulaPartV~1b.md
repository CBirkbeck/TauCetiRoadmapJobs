<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43966#issuecomment-8003955216 -->
Red team round 1 pass b (claude) of 49a97c1

Verdict: accepted

**Source independence:** 18 passages compared with 3 sources (the docstrings and statements at the named declarations of 6 library files, 12 passages of the two manuscripts), none shared beyond what the mathematics forces; largest share OAI26lib, 32 of 33 Locators lines; contents compared with OAI26lib's file list: independent (the order of the layers is forced by the Needs: 2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9). The library files listed under Not verifiable were not read.

**Research link:** Layers 2 and 4–6 are the class-level form of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 replace Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on OAI26 pp. 22 and 54–55, ATG pp. 18 and 27.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") applies: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

I read `packages/ArithmeticTensorProductFormulaPartV/README.md` in full (33 numbered sections in ten layers, the worked examples, the consumers, the scope and the contracts), `packages/ArithmeticTensorProductFormulaPartV/Suggested.lean` in full (25 declarations), the two supplier additions with their Lean statements, the filed text of board issue 40863, every section of another roadmap cited on a `*Needs:*` line (at main or at the head of the open pull request that carries it), and the three sources at the locators the README gives. I recomputed every statement and every Check that carries a value; the table below records the instances and the values. I found no statement that is false, no route that fails, no citation that does not state what is used, no departure from the filed text and no mistake in a source. One small correction and one format note follow; neither needs a repair round.

## C01 — Sections 1.3 and 1.4 name the planar instance in characteristic 0 only, while a cited roadmap states it in characteristic p as well

The Check "The plane" of 1.3 and the closing paragraph of 1.4 say that ℝ² lies in 𝒞_K, and that the hypothesis of 1.4(x) holds for j ≤ 2, for K of characteristic 0, from ArithmeticTensorPricesPartII §8.4(d); 1.4 ends "No other instance is stated here". PlanarPricesInPositiveCharacteristic, which 1.3 and 1.4 already cite for §§1.2 and 4.2 and which stands earlier in the merge order, states in its §4.3 the planar flat over every field of characteristic p. So the same two sentences hold over every field, with the status of that section in characteristic p. What is written is true; it is an underclaim, and the Checks of 3.2 and 7.1 that say "over a field of characteristic 0" inherit it. Smallest repair, if the author wants it: one clause in 1.4's closing paragraph, "and for K of characteristic p by PlanarPricesInPositiveCharacteristic §4.3, with the status of that section", and §4.3 added to the Needs line of 1.4. I verified the cited section by reading it at the head of pull request 7654.

## N01 — The Needs line of 3.2 lists 2.3, which its route does not use

The route of 3.2(c) uses the cube exclusion of 1.1, the tools of 1.2 and the strip of 3.1; I followed it step by step and no step calls 2.3(e), (f) or (g). The filed text lists §2(e) among the needs of its §3(c), so the entry is carried from the filing and is harmless (2.3 precedes 3.2, and Layer 3's Dependencies paragraph names Layer 2 in any case).

## Verified sound

Counts: 25 declarations of `Suggested.lean` read and 3 declarations of the additions; 33 targets of the README read and 2 added sections; 12 manuscript locators verified (5 of OAI26, 7 of ATG) and the library locators in 27 files of OAI26lib (every declaration name found in its file; 6 of the files read against the README's statements), the library files listed under Not verifiable being unchecked; 37 rows of the adversarial table, each with values computed by hand, covering the 33 sections, the two additions and the Lean theorems; 70 sibling citations checked on 23 Needs lines (table below), each section opened.

What I verified, with how:

- **Tool checks.** The dependency check and the section check (outputs below) report no problem. The merge order lists ArithmeticTensorProductFormulaPartV after every supplier it cites. The diff against main touches only files of the package folder.
- **Mathematics.** Every statement was tested on at least one instance by hand; see the adversarial table. The constants of 4.3(e) (ρ = 0.9375 and τ = 1/128 at k = 2 with η = 1/2), 5.3 (threshold 2048), 6.1 (64^10 = 2^60), 6.4 (d^r ≤ 2^(2nr) = 2^e), 7.2 (4m³/L ≤ 1, total at most mL + 3), 7.3 (m = 7, L = 1372), 9.1 (4k + 2), 9.3 (k = 1, n = 100, t = 1, z = 118, a ≤ 82) and 10.1 (r ≥ 13k + 6; 11002 ≤ 14641) agree with my values.
- **Suggested.lean.** Declarations use only Mathlib; the import `Mathlib.Analysis.InnerProductSpace.PiL2` suffices for `EuclideanSpace`, `Finset.expect` enters through it. No `set_option`, no sorry'd data (the five `sorry` are proofs of headline theorems), no padding lemma, no statement closable by a one-line tactic. `IsWireMetricClass` has the same fields as the structure of that name in ArithmeticTensorPricesPartII's Suggested.lean, in another namespace. `Frame.IsChain` shares its last component with Mathlib's root `IsChain` but sits in the namespace `Frame`, so there is no clash. The five theorems are true as typed on the empty class, the zero class and the line class, and at k = 1 (where excluding the 1-cube forces the zero class). The docstring names 8.3(a), 9.3 and 10.1 as not statable without the suppliers' objects, which is right: paid certificates, trips and scales are defined in roadmaps not yet on main.
- **Supplier additions.** `additions.json` adds CATZeroSpaces §1.4 (averaged quadrilateral inequality) and §5.3 (flat strip for two flats). Both are general statements about CAT(0) pseudometric spaces, they belong to the layers named, the ids 1.4 and 5.3 are the next free ones after 1.3 and 5.2 on main, and no roadmap on main or in an open pull request states either (searched by object: "averaged quadrilateral", "flat strip for two flats", "two flats"). The pinned declarations their routes use exist in Tau Ceti (`IsCATZeroSpace`, `IsGeodesicSegment.dist_sq_le`, `IsCATZeroSpace.dist_sq_add_dist_sq_le`, `IsGeodesicSegment.dist_le_of_isCATZeroSpace`, `isGeodesicSegment_lineMap`, `IsGeodesicSegment.comp_isometry`). The filed exponent-2 form follows from §1.4 as added. The earlier package report already records that the design of ArithmeticTensorProductFormulaPartX plans another CATZeroSpaces §5.3; the second to merge renumbers. No other package on the board adds to CATZeroSpaces today.
- **Pinned Mathlib names.** `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `Finset.exists_le_of_expect_le`, `MeasureTheory.Measure.support`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `IsCompact.exists_isMinOn`, `Ultrafilter.of`, `Nat.clog`, `hammingDist` exist at the pin.
- **Sources.** OAI26: display (4.5) on p. 22 (OAI26 line 994), Section 4.4 on pp. 22–23 (line 999), Definition 11.1 on p. 54 (line 2480), Proposition 11.2 (line 2504) and Lemma 11.3 (line 2533) on pp. 54–55. ATG: Lemma 5.6 (ATG line 736) and Proposition 5.7 (line 740) on p. 15, the ultralimit argument (lines 756–764), Theorem 6.1 on p. 18 (line 887), Lemma 7.1 on p. 23 (line 1096), Theorem 8.1 on p. 27 (line 1312), Corollary 8.5 on p. 33 (line 1669). Printed page numbers equal the page markers. OAI26lib at the pinned commit: the declaration names on the Locators lines exist in the 27 files I fetched; `Euc/Mesh.lean`, `Euc/Gain.lean`, `Euc/Frame.lean`, `Barrier/Obstruction.lean`, `TripSpec.lean` and `Barrier.lean` were read against the README's statements and agree (the library's lamp at `true` is −l and its pole at `true` is +1, as the README says).
- **Earlier review.** The repair round applied five findings of the earlier package review; I confirmed each in the text. Its sixth (to write `CATZeroSpaces §5.3` and `§1.4` on the Needs lines of 3.1 and 4.1) was disputed with the section check's evidence, and I do not raise it again.
- **Record.** The README reads as a reference: no history of the filing or of the reviews in the text, no reviewer's vocabulary. The sentence of soundness that the filed §8(b) ends with sits in 8.3(a); the Conventions say so, which covers the citation "§8(b)" that ArithmeticTensorProductFormulaPartIV makes.

Output of the dependency check:

```
depcheck: 98 roadmaps, 424 edges, 0 problem(s)
```

Output of the section check:

```
sections: 0 finding(s) against 63a37cf925b8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check read the citations of roadmaps not on main at the heads of pull requests 6991 (ArithmeticTensorPricesPartII), 7877 (ArithmeticTensorProductFormulaPartII), 7833 (PartIII), 7654 (PlanarPricesInPositiveCharacteristic), 8020 (PartVI), 8092 (PartVIII), 7719 (ArithmeticTensorProductFormula) and 8033 (PartIV).

### Declarations of Suggested.lean

| declaration | kind | README | what I checked | result |
|---|---|---|---|---|
| `IsBusemannConvex` | def | 1.1 | midpoint form against ArithmeticTensorPricesPartII §6.2; ℝ with \|x−y\|: holds | agrees |
| `SatisfiesCrossingInequality` | def | 1.1 | four points 0,1,2,3 of ℝ: both sides computed | agrees |
| `IsWireMetricClass` | structure | 1.1 | fields against §6.2's five conditions | agrees |
| `IsMember` | def | 1.1 | finite pull-backs; S empty: member of every class with the empty pull-back | agrees |
| `cubeDist` | def | 1.1 | k = 2: values 0, 1, √2 | agrees |
| `ExcludesCube` | def | 1.1 | zero class excludes Q_1; line class does not | agrees |
| `isMember_cubeDist_iff` | theorem, sorry | 2.3 | zero class, k = 1: both sides false; plane class k = 2: both true | true as typed |
| `exists_pos_forall_isMember_cube` | theorem, sorry | 2.3(g) | zero class: no cube is a member, hypothesis fails for k ≥ 1; k = 0 trivial | true as typed |
| `shift` | def | 4.1 | G = ℤ/2, D(0, 1) = 4, D(1, 0) = 0: shift(1) = 2 | agrees |
| `scatter` | def | 4.1 | values 4, 0, 0, 4: mean 2, scatter 2 | agrees |
| `IsConcentrated` | def | 4.2 | translation-invariant d: scatter 0 for every a | agrees |
| `HasGain` | def | 4.3 | k = 1 on the zero class: 0 ≤ ρw | agrees |
| `exists_hasGain` | theorem, sorry | 4.3(e) | k = 1 (zero class), k = 2 with ρ = 0.9375, τ = 1/128 | true as typed |
| `IsMesh` | structure | 6.1 | fields against ArithmeticTensorProductFormulaPartVI §6.1(a), centre constant 3 | agrees |
| `exists_isMesh` | theorem, sorry | 6.4(e) | k = 1: hypercube routes, d = e, e^r ≤ 2^e for large e | true as typed |
| `lamp` | def | 7.1 | k = 1, l = 2: +2 at `true`, −2 at `false`, as the Conventions state | agrees |
| `Frame` | structure | 7.2 | fields against ArithmeticTensorProductFormulaPartVIII §0.7 | agrees |
| `Frame.Fits` | def | 7.2 | the row of marks in ℝ^k fits by `dist_mark_le_cap` | agrees |
| `Frame.IsPair` | def | 7.2 | two copies of the marks at height 1 in ℝ^(k+1): d(r a, s a) = 1 | agrees |
| `Frame.IsChain` | def | 7.2 | m = 1: no splice condition, closing d(r₀a, s₀a) ≤ 1, as 7.2 | agrees |
| `Frame.catalyst` | def | 7.2 | against §0.7 | agrees |
| `Frame.credit` | def | 7.2 | k = 2, M = 5: 20 = 2kM | agrees |
| `Frame.probe` | def | 7.2 | against §0.7 | agrees |
| `Frame.IsValid` | def | 7.3 | η-validity against §0.7 | agrees |
| `exists_frame_isValid` | theorem, sorry | 7.3 | k = 1 zero class; `hk` is needed (palette of k ≥ 1 lamps) | true as typed |

### The adversarial pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Checks: empty and zero classes | both classes against the five conditions | every condition holds vacuously or with 0 ≤ 0 | pass | none |
| 1.1 Check: corners at k = 3 | Q_3 | sum of squared diagonals 3; value √3/2 | pass | none |
| 1.2(iii) | unit square in ℝ²; ℓ¹ on the square | 4 = 4; 8 > 4 | pass | none |
| 1.3 insertion and retraction Check | ArithmeticTensorPricesPartII §8.4(c) on three points | 1 ≤ 6 | pass | none |
| 1.4(viii)–(x) | four reals 0,1,2,3; Q_2 | 5, 9, 9; 2.828 > 2 | pass | none |
| 1.4 crossing inequality for four-point pseudometrics | the two orderings | both cases hold with equality or slack | pass | none |
| 2.1(a)–(c) | q(x, y) = \|x₁ − y₁\| on ℝ²; ℓ∞ on ℝ² | q(−t·e₂, t·e₂) = 0 < 2t, so e₂ is not hit; ‖t(1, 1)‖∞ = \|t\| < √2·\|t\|, so e₁ + e₂ is not exact and ℓ∞ fails CN | pass | none |
| 2.2(d) | S = {a, b}, d = 1, f(a) = 0, f(b) = 2, clamp onto [0, 1] | q(0, 2) = 1 = d(a, b); clamp 1-Lipschitz | pass | none |
| 2.3(e), (f), (g) | k = 2, 3 | e_i = corner({i}) + corner(all) | pass | none |
| 3.1(a), (b) | two lines in the plane | 0.854; o = −0.3; D = 0.8 | pass | none |
| 3.2(c) and axis bound | class excluding Q_2; equality Check | equality attained | pass | none |
| 4.1 Checks | ℤ/8 | 0.585786; 2; 2.343146 | pass | none |
| 4.2(c), (d) | translation-invariant d; s = ∅ | scatter 0 for every a; shift(0) = 0 = 0·w | pass | none |
| 4.3(e) | k = 2, η = 1/2 | ρ = 0.9375, τ = 1/128; scatter 2 for 4, 0, 0, 4 | pass | none |
| 5.1 count | P(3, 1, 1) | 4 ≤ 16 | pass | none |
| 5.2(b), (c) | Lipschitz function on words | 0.832e | pass | none |
| 5.3(d), (e) | threshold | 2048 | pass | none |
| 6.1 hypercube Check | e = 16 | mean absolute deviation 1.5710; 64^10 = 2^60 | pass | none |
| 6.2(a), (b) | j = 0, r = 2, n = 8, m = 4 | shift ≤ 4/8 = 1/2 = ρ⁰·1/2 | pass | none |
| 6.3(c), (d) | placement | 4 | pass | none |
| 6.4 parameter count | n, r | d^r ≤ 2^(2nr) = 2^e | pass | none |
| 7.1 Check | palette with L = 10 | 11 against √101 + η | pass | none |
| 7.2(i) | telescoping | 4m³/L ≤ 1; total ≤ mL + 3 | pass | none |
| 7.3 | k = 1 | m = 7, L = 1372, 1372 + 3/7 | pass | none |
| 8.1 width and wire price | ball of radius R in dimension k | 2kR; √(2π)·E\|g\| = 2 | pass | none |
| 8.3 rules, mix and wires | each of the eight rules of ArithmeticTensorProductFormulaPartIV §5.1 | each preserved | pass | none |
| 8.4 | empty (mix) at a = −5; wire with \|Y\| = 3; (place) with x ↦ 2x | −5 + 8k·r·0 = −5; ⌈log₂ 3⌉ = 2; cost 1 becomes 2, price (2 + 0)·ln 2 | pass | none |
| 9.1(i)–(iii) | deck with k places | 4k + 2 | pass | none |
| 9.2(iv)–(vi) | T = (3, 4) at the place 2; all-ones tensor with \|X\| = 4 | \|3\|₂ = 1, \|4\|₂ = 1/4, ‖T‖₂ = 1; correction t·(0 + 1)·ln 2 against ‖T‖_∞ ≤ 2 | pass | none |
| 9.3 | k = 1, n = 100, t = 1; k = 0 | z = 118, a ≤ 82; k = 0 degenerate case consistent | pass | none |
| 10.1 | inequalities at scale | r ≥ 13k + 6; r^400 ≥ 4k; E/r^500 ≥ 2(13k + 7 + s^500); 11002 ≤ 14641 | pass | none |
| 10.2 | scale built from M ≥ max(k, g), g = 10^18; Q(c): R ≥ 2^M | 2^67 ≈ 1.48·10^20 ≥ 6.7·10^19 = g·67; R = g²·M < 2^M for M ≥ g | pass | none |
| 10.3 | return rail with its own certificate | 2k·n ≥ 2k·E − 2k·⌊E/r^900⌋; ⌊E/r^500⌋ ≥ r^400·⌊E/r^900⌋ ≥ 4k·⌊E/r^900⌋ ≥ 4k | pass | none |
| CATZeroSpaces §1.4 (addition) | ℝ with G = ℤ/2; exponent-2 form | E(a+b) + E(b−a) ≤ 2E(a) + 2E(b) holds with equality on ℝ | pass | none |
| CATZeroSpaces §5.3 (addition) | parallel lines in ℝ²; ℓ∞ plane | Euclidean: strip; ℓ∞: (H1) holds, (H2) 1 > 3/4, (H3) 5 > 4, so the hypotheses fail as the Check says | pass | none |
| Lean theorems | empty, zero, line classes; k = 0, 1 | see the declaration table | pass | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §6.1 | yes | yes | wire pseudometrics |
| 1.1 | ArithmeticTensorPricesPartII §6.2 | yes | yes | class definition identical to 1.1 |
| 1.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | (f); fraction convention matches |
| 1.2 | ArithmeticTensorPricesPartII §6.2 | yes | yes | (a), (b) |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (a), (c), (d) |
| 1.3 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | pull-back API |
| 1.3 | PlanarPricesInPositiveCharacteristic §4.2 | yes | yes | steps 1 and 3 |
| 1.3 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes | flats |
| 1.4 | ArithmeticTensorPricesPartII §6.1 | yes | yes |  |
| 1.4 | ArithmeticTensorPricesPartII §6.2 | yes | yes |  |
| 1.4 | ArithmeticTensorPricesPartII §8.4 | yes | yes | (d) |
| 1.4 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | see C01 for §4.3 |
| 1.4 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes |  |
| 2.1 | ArithmeticTensorProductFormulaPartII §4.5 | yes | yes | third Check only; the ℓ∞ Check is there |
| 2.3 | ArithmeticTensorPricesPartII §6.2 | yes | yes | third Check only |
| 3.1 | CATZeroSpaces Layer 5 (flat strip for two flats) | yes, in `packages/ArithmeticTensorProductFormulaPartV/additions/` | yes | this package's addition §5.3 |
| 4.1 | CATZeroSpaces Layer 1 (averaged quadrilateral inequality) | yes, in `packages/ArithmeticTensorProductFormulaPartV/additions/` | yes | this package's addition §1.4 |
| 6.1 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes | (a), centre constant 3, (M) |
| 6.4 | ArithmeticTensorProductFormulaPartVI §6.1 | yes | yes |  |
| 7.2 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes | frames, chains |
| 7.3 | ArithmeticTensorProductFormulaPartVIII §0.7 | yes | yes | validity, orientation class |
| 8.1 | ArithmeticTensorProductFormula §1.3 | yes | yes |  |
| 8.1 | ArithmeticTensorProductFormula §2.1 | yes | yes |  |
| 8.1 | ArithmeticTensorProductFormula §2.3 | yes | yes | laws (1)–(6) |
| 8.1 | ArithmeticTensorProductFormula §3.1 | yes | yes | views |
| 8.1 | ArithmeticTensorProductFormula §3.2 | yes | yes | scores |
| 8.2 | ArithmeticTensorProductFormula §2.1 | yes | yes |  |
| 8.2 | ArithmeticTensorProductFormula §2.2 | yes | yes | layouts |
| 8.2 | ArithmeticTensorProductFormula §2.3 | yes | yes |  |
| 8.2 | ArithmeticTensorProductFormula §3.1 | yes | yes |  |
| 8.2 | ArithmeticTensorProductFormula §3.2 | yes | yes |  |
| 8.3 | ArithmeticTensorProductFormula §1.3 | yes | yes |  |
| 8.3 | ArithmeticTensorProductFormula §2.3 | yes | yes |  |
| 8.3 | ArithmeticTensorProductFormula §3.1 | yes | yes |  |
| 8.3 | ArithmeticTensorProductFormula §3.2 | yes | yes |  |
| 8.3 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes | (ii), status T2 |
| 8.3 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes | eight Paid rules |
| 8.3 | ArithmeticTensorProductFormulaPartIV §5.2 | yes | yes | (ii) |
| 8.4 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes |  |
| 8.4 | ArithmeticTensorProductFormula §3.1 | yes | yes |  |
| 9.1 | ArithmeticTensorProductFormula §2.1 | yes | yes |  |
| 9.1 | ArithmeticTensorProductFormula §2.2 | yes | yes |  |
| 9.1 | ArithmeticTensorProductFormula §2.3 | yes | yes |  |
| 9.1 | ArithmeticTensorProductFormula §4.1 | yes | yes | (b), (c), status T2 |
| 9.1 | ArithmeticTensorProductFormulaPartIII §3.3 | yes | yes |  |
| 9.1 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes | rail view and return rail paid at 2k·n |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes | (a) |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.2 | yes | yes | (c) |
| 9.2 | ArithmeticTensorProductFormulaPartIII §1.3 | yes | yes | (d), clauses 1–6 |
| 9.3 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes |  |
| 9.3 | ArithmeticTensorProductFormulaPartIII §1.3 | yes | yes |  |
| 9.3 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes | Near, ≈_z |
| 9.3 | ArithmeticTensorProductFormulaPartIV §5.1 | yes | yes |  |
| 9.3 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes |  |
| 9.4 | ArithmeticTensorProductFormula §2.2 | yes | yes |  |
| 9.4 | ArithmeticTensorProductFormula §3.1 | yes | yes |  |
| 9.4 | ArithmeticTensorPrices §3.1 | yes | yes | on main |
| 9.4 | ArithmeticTensorProductFormulaPartIV §2.1 | yes | yes |  |
| 9.4 | ArithmeticTensorProductFormulaPartIV §7.2 | yes | yes |  |
| 10.1 | ArithmeticTensorProductFormulaPartIII §1.1 | yes | yes |  |
| 10.1 | ArithmeticTensorProductFormulaPartIII §2.1 | yes | yes |  |
| 10.1 | ArithmeticTensorProductFormulaPartIII §7.2 | yes | yes | (b) |
| 10.1 | ArithmeticTensorProductFormulaPartIII §14.1 | yes | yes |  |
| 10.1 | ArithmeticTensorProductFormulaPartIV §1.1 | yes | yes | scales, g = 10^18 |
| 10.1 | ArithmeticTensorProductFormulaPartIV §1.2 | yes | yes | largeness |
| 10.1 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes | Trip(c) |
| 10.1 | ArithmeticTensorProductFormulaPartIV §8.1 | yes | yes | barrier class (B) |
| 10.2 | ArithmeticTensorProductFormulaPartIV §1.1 | yes | yes |  |
| 10.2 | ArithmeticTensorProductFormulaPartIV §1.2 | yes | yes |  |
| 10.3 | ArithmeticTensorProductFormulaPartIV §7.4 | yes | yes |  |

Filed text: 10 sections compared; departures: none

The filed additions to CATZeroSpaces §1.3 and §5.2 are carried as the added sections §1.4 (stated for every finite abelian group, of which the filed exponent-2 form is a case) and §5.3; the filed addition to ArithmeticTensorPricesPartII §6.2 is stated here as 2.3(e), since that roadmap is in an open pull request and cannot receive an addition. The filed §6 mesh definition is carried by citation of ArithmeticTensorProductFormulaPartVI §6.1(a) with a restatement, and §7(b) frames by citation of ArithmeticTensorProductFormulaPartVIII §0.7. Sections 8.4, 9.4, 10.2 and 10.3 gather notation the filing uses without numbering; 1.3(c), (vii), 1.4(viii)–(x), 2.3(g) and 9.2(vi) state as targets what the filing uses inside routes. Each status of the filing is carried.

## Not verifiable

- The OAI26lib files `Transcendence/Schanuel/Cube/Geodesic.lean`, `TensorPrice/Basic.lean`, the three `WireGeometry` files (Defs, Comparison, Kirsz) and the `HeckeWeil/T` files (Width/Basic, Core/Direct, Cloud/Support, Exact/Exists, Parity/Correction) named on Locators lines of Layers 1, 8 and 9: I did not fetch them, so the declaration names there are unchecked. The statements they locate were verified mathematically and against the manuscripts.
- Whether `Suggested.lean` compiles: no Lean build is run in this pass. The signature listing shows 25 declarations and no lost binder.
- The statuses of supplier targets (T2 for ArithmeticTensorProductFormulaPartIII §3.3 and ArithmeticTensorProductFormula §4.1) are as those roadmaps state them at the heads read; they are open pull requests and may change.

## Questions for the author

- none

## Source issues

- none

Source independence: 18 passages compared with 3 sources (the docstrings and statements at the named declarations of 6 library files, 12 passages of the two manuscripts), none shared beyond what the mathematics forces; largest share OAI26lib, 32 of 33 Locators lines; contents compared with OAI26lib's file list: independent (the order of the layers is forced by the Needs: 2 on 1; 3 on 1 and 2; 4 on 1 and 2; 5 on 4; 6 on 4 and 5; 7 on 2 and 3; 9 on 8; 10 on 9). The library files listed under Not verifiable were not read.

Research link: Layers 2 and 4–6 are the class-level form of the cube filling and port graphs of OpenAI, Euclidean geometry in the asymptotic spectrum of tensors (2026), Section 4.4 and Section 11; Layers 8–10 replace Theorems 6.1 and 8.1 of OpenAI, Arithmetic tensor geometry (2026). Rests on the README and on OAI26 pp. 22 and 54–55, ATG pp. 18 and 27.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") applies: the OpenAI collection's library (lean/OAI/NumberTheory/HeckeWeil/Flats) carries every headline for the wire pseudometrics over ℚ, and the arbitrary-class form generalises it by the same routes. Field: mathematics. No cited author matches the pull request's author.

## For the human reviewers

- `Frame`, `IsMesh` and `HasGain` of `Suggested.lean` follow the structure and field names of `Frame`, `Mesh`, `Gain` in the openai/math library (Apache-2.0); decide whether an attribution notice is wanted.
- The arbitrary-class statements of Layers 1–7, 1.3(vii), 1.4(ix) and 9.2(vi) have no declaration in the library, which proves the case 𝒞_ℚ; their routes are the README's own.
- Both manuscripts and the library are unrefereed 2026 texts by one corporate author; scope rests on the maintainers' decision 1 alone.
- ArithmeticTensorProductFormulaPartX's design plans another CATZeroSpaces §5.3; whichever merges second must renumber its addition and citations.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "49a97c1ffab7e812185340f8971210aa30216f92", "job": "RT-ArithmeticTensorProductFormulaPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->

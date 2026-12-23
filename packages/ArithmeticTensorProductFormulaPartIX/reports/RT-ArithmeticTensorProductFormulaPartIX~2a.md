<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43518#issuecomment-7990678660 -->
Red team round 2 pass a (claude) of d6ae68a

Verdict: accepted

**Source independence:** 14 passages compared with 4 sources (ATG Theorem 5.8 and Corollary 5.9 against 8.1; OAI26RHE Theorem 3.5, Definitions 3.22 and 3.28 against 8.2 and 8.4; ACT Theorem A.1 against 8.3; the docstrings and statements of eight library files against 1.1, 1.2, 1.3, 4.2, 5.2, 5.4, 6.2 and 7.1 and against the docstrings of `Suggested.lean`), none copied; longest shared run 8 words, in the attributed report of Definition 3.28 in 8.4; largest share OAI26lib, 21 of 26 locator lines; contents compared with ATG (its Sections 9–15 against Layers 1–2) and with the filed five layers: independent. OAI26lib is a tree of files with no order of chapters; the order of Layers 1 to 7 is forced by the needs 2.2 → 1.5, 3.1 → 2.2, 5.2 → 4.3, 6.1 → 5.1 and 7.2 → 3.1, 5.4, 6.2.

**Research link:** Layers 1–2 close the induction on the dimension of a flat that OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8, states for modular spectral flats; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; rests on the README and those texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened; manuscripts unrefereed) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI, no match with the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2 of the red team. The three findings of round 1 are repaired at this head and no repair introduced an error. The full pass was run again, this time with the collection's library files for Layers 1, 2, 4, 5, 6 and 7 opened beside the README (round 1 had one of them), with the design of ArithmeticTensorProductFormulaPartV read on the board, and with every restated Lean definition compared, declaration by declaration, with the Lean files of ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartIII. No finding. Three small corrections, none blocking.

Source independence: 14 passages compared with 4 sources (ATG Theorem 5.8 and Corollary 5.9 against 8.1; OAI26RHE Theorem 3.5, Definitions 3.22 and 3.28 against 8.2 and 8.4; ACT Theorem A.1 against 8.3; the docstrings and statements of eight library files against 1.1, 1.2, 1.3, 4.2, 5.2, 5.4, 6.2 and 7.1 and against the docstrings of `Suggested.lean`), none copied; longest shared run 8 words, in the attributed report of Definition 3.28 in 8.4; largest share OAI26lib, 21 of 26 locator lines; contents compared with ATG (its Sections 9–15 against Layers 1–2) and with the filed five layers: independent. OAI26lib is a tree of files with no order of chapters; the order of Layers 1 to 7 is forced by the needs 2.2 → 1.5, 3.1 → 2.2, 5.2 → 4.3, 6.1 → 5.1 and 7.2 → 3.1, 5.4, 6.2.

Research link: Layers 1–2 close the induction on the dimension of a flat that OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8, states for modular spectral flats; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; rests on the README and those texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened; manuscripts unrefereed) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI, no match with the pull request's author.

## The findings of round 1, at this head

| finding of round 1 | state | the repaired passage, and the witness |
|---|---|---|
| pass a, F01 and pass b, F01 (P2): 5.3 is stated at every tariff but cited the comparison rules of ArithmeticTensorProductFormula §6.2, which hold at full tariffs only, and 5.1 did not carry boxes, reindexing, copies and labels | repaired | The `*Needs:*` line of 5.3 (line 480), the Dependencies of Layer 5 (line 519) and the contract entry "§6.2: the comparison rules (6.2, 7.3)" (line 788) no longer send 5.3 to §6.2. 5.1 (line 416) now lists "§4.1(a) …, §4.1(c) (reindexing), §4.2(d) (faces and boxes), … the three clauses of §4.3(f) … §7.2(d) (labels)", each with its reason in the route, and the sentence after the route of 5.3 (line 476) reads "The routes use the rules of 5.1, no rule of comparison and no hypothesis that the tariff is full". Checked in the library: the strip for one price and the two theorems on good laws take an arbitrary tariff (T/Strip/Corner.lean, `backed`; T/Strip.lean, `mean_bound`, `Law.good_of_backing`), and no file of T/Strip, T/Middle or T/Backing in the cache has a hypothesis that the tariff is full. Each added rule was recomputed at ℝ with the flag on (table below). |
| pass a, F02 (P2): the Check "The projection inequality" of 2.3 said that equality holds only on pairs of V | repaired | Line 250: "Equality holds exactly when a − b ∈ V, in particular on the pairs of V: a = (0, 1) and b = (3, 1) lie outside V and give 3 = 3." Recomputed: ‖π_V(3, 0)‖ = 3 = ‖(3, 0)‖, and ‖x‖² = ‖π_V x‖² + ‖x − π_V x‖² gives equality exactly for x ∈ V. |
| pass a, C01 and pass b, N01: two additions carry the id 8.6 in ArithmeticTensorPrices | stands, by the rule for two adders | C01 below; no edit was due. |
| pass a, C02 and pass b, C01: the consequence for E-flats in the Downstream consumers had no citation | repaired | Line 724 now cites GaussianModelsFromPlanarPrices §3.1(a) and PlanarPricesInPositiveCharacteristic §1.2(b). Both opened: the first reads E-flats over K as ln 2 times the price systems on E with the distance of E (its design on the board), the second turns a dual-test price into a price system on its sites with the wire pseudometric. |
| pass a, C03 and pass b, N02: the count of types in 6.2, and the bound in the first Check of 4.1 | repaired | Line 554: "a type is a vector of \|I\| counts between 0 and n, so there are at most (n + 1)^\|I\| of them", with LargeDeviations §6.1 cited for the bound of a type class, which that section states. Line 320: "two sites at distance 1, one of them the origin", with the bound 0·log₂ 2 + 1·log₂ 2 = 1. |
| pass a, N01: needs lines that left out a section their statement names | repaired | 1.4 and 1.5 list ArithmeticTensorProductFormulaPartIV §§6.1 and 6.2, 4.2 lists ArithmeticTensorProductFormula §§3.1 and 3.2, 8.1 lists ArithmeticTensorProductFormulaPartIV §5.2 and ArithmeticTensorPricesPartII §8.4; the section check finds no cycle. |
| pass a, N02: the needs line of 5.3 names a layer; one docstring line over 100 characters | repaired in part, as the note allowed | No line of `Suggested.lean` exceeds 100 characters. The needs line of 5.3 keeps the layer and the title, which is the form the brief allows while the section is not on main. |

No repair introduced an error: the new list of 5.1, the new Check of copies at one site, the reworded Check of 2.3 and the reworded step 4 of 6.2 were each recomputed (table of the adversarial pass, rows marked "changed in round 1").

## C01 — Two additions and one open pull request give a section 8.6 to Layer 8 of ArithmeticTensorPrices

On main, Layer 8 of ArithmeticTensorPrices ends at 8.5, so 8.6 is the id this unit must carry today. The open head of ArithmeticTensorProductFormula adds its own §8.6 (archimedean local prices) and §8.7 there. The second to merge renumbers its addition and its citations (here lines 32, 468, 519, 744 and 854).

## C02 — 4.1(ii) takes "a ring R" where every other statement of the same datum takes a commutative ring

Line 303 reads "for a ring R, a ring map ι : R → A … and a surjection j : R → k onto a field". The section it carries to E, ArithmeticTensorPricesPartII §1.3, takes a commutative ring, as do 4.3(ii) (line 357), 4.4(iii) (line 377) and the Lean statement `IsLocalPrice.exists_nearLimit` (`[CommRing R]`). The route lifts matrices and scalars along j and multiplies lifts, and nothing is gained by a ring that is not commutative, since both maps go to fields. Write "for a commutative ring R".

## C03 — 5.1 leaves the atom formula out of its list, although its clause on copies at one site is that formula

5.1 lists from ArithmeticTensorProductFormula §4.1(b) "the constant scores and single entries", and its route says that fullness enters that roadmap in "the lower bound of its atom formula §4.1(b), which none of these routes takes" (line 419). A reader concludes that the atom formula is not available at a tariff that is not full. But copies_u at u = {a} is atom_a(X) (in copies_u every point of u sees everything), so the third clause of §4.3(f), which 5.1 does carry, reads P(atom_a(X), s; T) = soft_(c_C)(λ·ln|T_x| + s(x))_x, and that is charge‖T‖_(C,s): at ℝ with the flag on, s = 0 and T = (3, 4) it is (λ/2)·ln 25 = λ·ln 5, the value of the section's own Check (line 430). The list is true as it stands; a sentence after it would remove the doubt: "at u = {a} the clause on copies is the atom formula of §4.1(b), which therefore holds at every tariff, by the direct-sum law and single entries".

## Questions for the author

- Round 1 asked whether the passage "to scored prices" in step 1 of 4.4 rests on a limit over n. The library's statement (T/Reduction.lean, `score_near`) applies one lemma to a relation on pairs of entries that is closed under products and contains (0, 0) and (1, 1), which is what the route says; in the instance of round 1 (X = {0,1}², T = (1, 3; 0, 1) at the 3-adic tariff, scores 0, 0, c) the box of words with equally many ones at both sites is admissible for T with b = 0 and gives d·ln C(n, n/2)/n → d·ln 2 on the unreduced side. The lemma itself (T/Score/Dominates.lean) is not among the texts held; would a sentence in the route say that the comparison is made at every n and passes to the supremum?

## Verified sound

Counts: 96 declarations of `Suggested.lean` read (93 named: 10 theorems, 14 structures, 7 abbreviations, 62 definitions; and 3 anonymous instances), each elaborated type compared with its README statement; 26 numbered sections with their bold targets read whole; 1 supplier addition read and recomputed; 20 manuscript locators verified in the texts and 21 library files opened at the declarations the README names (T/ReductionAPI, Reduction, Cool/Limit, Backing/Defs and Make, Strip, Strip/Corner and Soft, Compare, System, Bridge/PF, API, Proof and Arithmetic; Fl/Induction, Goal, Spec, Proof, Diag/Plant, Machine and Compile); 50 Checks tested (45 of the README, 5 of the added unit), every one that carries a number recomputed; 167 supplier citations on `*Needs:*` lines checked against 84 distinct sections, every one opened this round (table below).

Filed text: 8 sections compared; departures: none. The rows of the last repair for §5 of the filed text (board issue 40875), `corrected: pass a F01 and pass b F01`, were checked against that finding: the statement (c) of §5 is carried as filed, at every tariff, and only the citation of Part I §6 was withdrawn from 5.3, which the finding asked for. What the package adds beyond the filed text (2.1(a′), 2.3, the form of 3.1 for every number field, 4.4(iii), 5.1, the range w, w′ ≥ 0 of the Hölder section, the Checks) was reviewed like the rest and is true as far as computed below.

Dependency check, run on the package as it stands:

    depcheck: 91 roadmaps, 382 edges, 0 problem(s)

Section check (the pull-request numbers of its first line left out):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (at a9f7484); BooleanCircuitsAndBitArithmetic (at 9cb6560); ArithmeticTensorProductFormulaPartIII (at 23a8442); ArithmeticTensorPricesPartII (at 571f6d5); ArithmeticTensorProductFormulaPartVI (at 29c6cc1); ArithmeticTensorProductFormulaPartVII (at bb06fbe); ArithmeticTensorProductFormulaPartVIII (at e7bb34d); PlanarPricesInPositiveCharacteristic (at 031ad26); ArithmeticTensorProductFormula (at f8019b2)
    sections: 0 finding(s) against 339c0221d096 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Neither check reads ArithmeticTensorProductFormulaPartV, which 2.2 cites without a sign; that point was settled by an earlier repair as not actionable in the package, the reason given there still holds (the roadmap is a design on the board, in no merge order), and it is put to the human reviewers below. No earlier part of the family cites this roadmap on a `*Needs:*` line (searched at the open heads of Parts I, III, IV, VI, VII and VIII), so there is no cycle through the family; ArithmeticTensorProductFormulaPartX, a later part, cites §2.2(c), which exists.

Policy: the pull request changes only the package folder (README, `Suggested.lean`, `additions.json`, the one unit under `additions/`, `metadata.toml`, `sources.toml` and reports); no pull-request number, process word, machine path, gap or "must provide" line in the README, the Lean file or the unit; `theorem` throughout, no `set_option`, no `#eval`, no sorry'd data (the ten `sorry` are the bodies of the ten theorems); every target has a locator or says that no declaration of the library states it (2.3); every backticked name of the roadmap's own in the README is declared in the Lean file and every declared name occurs in the README (compared mechanically).

Headline theorems (Summary): the diagonal step (1.5) and the induction (2.1), not statable, named in the module docstring with the missing carrier (Boolean derivations, hence gate counts, taggable workers, plans, prepared networks, fast functions); flats (2.2(c), 2.3), not statable, named there (dual-test prices are in neither library nor in the Lean file of the roadmap that defines them); the arithmetic statement (3.1), stated; the strip theorem (5.4(d), (e)(i)) with 5.3, stated. Of the others, 4.1 and 4.4 are stated. No padding: by the one-tactic probe none of the ten theorems follows from a definition or a library lemma, none is a boundary case and none mirrors a Check.

### Declarations of `Suggested.lean`

| declarations | Lean section and standing variables | what they state | compared with, and result |
|---|---|---|---|
| `Tariff` (structure), `Tariff.corr`, `Tariff.charge`, `Tariff.vecNorm`, `Tariff.opNorm`, `coldTariff` | Tariffs; `{K : Type*} [Field K] (C : Tariff K)` in the namespace | ArithmeticTensorProductFormula §2.1 | the Lean files of Parts I and III: identical. charge(0) = ⊥; opNorm of a matrix with no columns is 0, so its charge is ⊥ |
| `IsLayout`, `prodData`, `atomData`, `mapData`, `powData`, `IsLocalMatrix`, `IsBlockFamily`, `soft`, `PriceFn` (abbrev), `IsPrice` (structure) | Layouts; `{ι : Type*}` | §§2.2, 2.3, 3.1 and Conventions of Part I | Parts I and III: identical up to names of binders and universes. soft of the empty family is ⊥ at every w, which is law (5) at the empty sum (P(0) = ⊥) |
| `width`, `IsExactPrice` (structure) | Width; no variable, all binders explicit | §§1.1 and 2.3 | Parts I and III: identical |
| `IsSeparating`, `HasFiniteSupport`, `IsScore`, `IsBox`, `ClassTuple` (abbrev), `denseData`, `expand`, `viewPrice`, `scoredPriceReal` | ScoredPrices; `{K : Type} [Field K] {ι X : Type}` | §§3.1–3.3 | Part I: identical where it declares them. scoredPriceReal at T = 0 is sSup ∅ = 0 on both sides of every inequality that uses it |
| `Site`, `Plane` (abbrevs), `hub`, `cloud`, `hubData`, `hubPrice`, `volumePerRow` | Volume; `{K : Type} [Field K] {R X : Type}` | Conventions and §5.3 | Part I: identical; `[Fintype R]` and `C` are explicit in `volumePerRow` |
| `Generator` (structure), `Generator.IsGenerator`, `Generator.IsFull`, `Generator.ConfinedTo`, `Generator.TiledBy`, `Generator.mapCoeff`, `Generator.rows`, `Generator.tmul` | Generators; `{K K' R D : Type}`, `[Field K]` and `[Mul K]` explicit where needed | §§5.1 and 5.4(c) | Part I's README and the library's T/Compare.lean (`Tiles`, `TilesBy`, `Tiled`, `In`): the three clauses of a tiling, tiled by k through `Fin k`, confinement to {0} ∪ s₀ |
| `unit`, `stripRows`, `SatisfiesStrip`, `totalVolume` | Generators; explicit `{K : Type} [Field K] (C : Tariff K)` | §5.4(c), README 5.3 | T/Compare.lean (`tariffUnit`, `stripIndex`, `Law.Good`): the same unit, the same rows, the same inequality after \|B\|·t(g) + \|D\|·t(g_I) = \|B ⊔ D\|·t(g_I) + \|B\|·(t(g) − t(g_I)) |
| `PriceSpace`, three instances (topology, Borel σ-algebra, `BorelSpace`), `IsValueMeasurable`, `Law` (structure), `Law.scored`, `Law.vol`, `Law.total`, `Law.IsExact`, `Law.TranslationInvariant`, `Law.IsGood` | Laws; `{K : Type} [Field K] {C : Tariff K}` in the namespace | §5.4(c) of Part I, §1.3 of Part III | `PriceSpace` identical to Part III's; `Law` against T/Compare.lean (`Law`: support, nonempty, linear average, constants, monotone on the support for bounded functions, bounded convergence for cylinder functions) |
| `placeAbv`, `weight`, `tensorNorm`, `CoeffField` (structure), `CoeffField.tariff`, `CoeffFamily` (abbrev), `CoeffFamily.DenseAtInfinity`, `CostsAtMost`, `IsCompatible` (structure), `IsThermalFamily` (structure) | Places; `{K : Type} [Field K] [NumberField K]` | Part III §§1.1–1.3 | Part III's Lean file: identical, all ten |
| `exists_isExactPrice_forall_isThermalFamily` (theorem) | Places; K and its instances enter through `PriceFn K E` | README 3.1, first statement | Part III's `exists_isExactPrice_isThermalFamily_of_finrank_le_two` without the bound dim E ≤ 2: same conclusion, `1 ≤ finrank` kept |
| `IsNonzero`, `pad`, `softMaxBits`, `IsIntegralRestriction`, `IsCoordBlockFamily`, `IsFlexiblePrice` (structure), `IsLocalPrice` (structure), `groupAlong` | LocalPrices; `{A : Type} [Field A]` | ArithmeticTensorPrices §§8.1–8.4 | Part I's Lean file: identical up to the name of the field. `pad` and `groupAlong` do not carry `[Field A]`, which their types do not need |
| `placeAlong`, `mapCoeff` | LocalPrices | README 4.1: the tensor moved along a map of sites, new coefficients | for f = (a • ·) with a > 0 the map of sites is injective and nothing is grouped; for a = 0 all legs are grouped at the origin, a bijection of index tuples |
| `IsLocalPrice.convexOn_dilate`, `IsLocalPrice.exists_nearLimit`, `IsLocalPrice.exists_farLimit` (theorems) | LocalPrices; E with its five instances and v explicit | README 4.1(i)–(iii) | instances S = ∅ and diag(1, 3) below; the README's v^λ is the Lean's v |
| `integers`, `residueField` (abbrevs), `red`, `IsLowerReduction`, `IsUpperReduction`, `IsReductionAlong` (structures) | Reductions; `{K : Type}`, the field instances in each signature | README 4.2, 4.4(iii) | T/ReductionAPI.lean (`Residue`, `red`, `Lower`, `Upper`): clause for clause; the Lean states clause (1) for T̄ ≠ 0, as the README says |
| `exists_isLowerReduction`, `exists_isUpperReduction`, `exists_isReductionAlong` (theorems) | Reductions | README 4.4(i)–(iii) | T/ReductionAPI.lean (`ReductionAPI`) and T/Reduction.lean (`near`, `nearLower`): ¬arch and abv = norm for the lower one, ¬arch alone for the upper one |
| `IsBacking` (structure), `HasBacking` | Strip; `{K : Type} [Field K]` | README 5.2(a) | T/Backing/Defs.lean (`Backing`, `choi`): Q(A) on the product of the data of M and L, in that order; the product of two layouts is a layout, so the price of the product is the unscored price of the product view |
| `satisfiesStrip_totalVolume_of_hasBacking`, `Law.isGood_of_hasBacking`, `Law.isGood_of_arch_eq_false` (theorems) | Strip | README 5.3, 5.4(d), 5.4(e)(i) | T/Strip/Corner.lean (`backed`), T/Strip.lean (`Law.good_of_backing`, the instance of `StripAPI`): same hypotheses, an arbitrary tariff in the first two |

Elaborated signatures: each of the ten theorems and of the definitions they use was read in its elaborated form; `exists_isLowerReduction` is `∀ {K} [NormedField K] [IsUltrametricDist K] (C : Tariff K), C.arch = false → (∀ x, C.abv x = ‖x‖) → ∃ down downLaw, IsLowerReduction C down downLaw`, and the others agree with their README statements in the same way. The four declarations that do not carry the section's `[Field A]` are `pad`, `groupAlong`, `placeAlong` and `mapCoeff`; none loses a hypothesis of the README. This pass edited no file and ran no Lean.

### The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 loading | counts at a scale: ticks T, batches T/H, slots 2k·P/q, addresses < 2T², settings P/J⁸; the plan with b = 1 | one tick: P/J⁸ + 2k·(P/q)·(2·dT + 1) bits; times T/H: E/(H·J⁸) + (E/H)·2k·(2S⁴ + 1)/q, and q/J⁵ = 2^(5S² − 20MS) ≥ 4k·(2S⁴ + 1), so below E/(H·J⁵); grid E/J⁴ > 3·E/J⁵; flag Check: M(a, 1) = 1 with the flag, 2 without | holds; agrees with Fl/Diag/Machine.lean (`machine` sums over databases that satisfy the program with the flag on; `load_plan`) | none |
| 1.2 (i) n ≤ E ≤ n + E/r^900 | \|Strips\|·H, \|Chip\|·H | \|Strips\|·H = (P/T)·(T² − T²/r^1000) = E − E/r^1000; \|Chip\|·H ≤ (E/J⁴)·(2·log₂ E + 4) ≤ E·2^(10000MS + 3 − 4S²), and 4S² ≥ 900R + 10000MS + 4, so \|Chip\|·H + E/r^1000 ≤ E/r^900 | holds; `length_bound` of Fl/Diag/Plant.lean is the same statement | none |
| 1.2 (ii)–(iv) | k = 1; two families of rails that agree at one tip | the program is written at the chip positions of every tip and read at one; a planted cell of a page of tip τ is a bit of the rail of τ or of the program; echo = 1 iff ρ(−, i) = ρ(+, i) for all i | holds; `rails_plant`, `software_plant`, `plant_local` | none |
| 1.3 (i), (ii) | G trivial; a rule reading itself; δ of order 2; \|Γ\| above the bound | no solution of b = ¬b; two solutions per orbit {l, l + δ}; φ ≡ 1 gives 2^(H·\|Γ\|), against the bound 2^(6·E·s^400) of any prepared network; rows: 3·(2 + \|R\| + dH + bits of j + \|Γ\| + E/H·s^360) ≤ E·s^400/H | holds; `compile` of Fl/Diag/Compile.lean has the bounds \|R\|, \|Γ\| ≤ E/H·s^360 and the same variables | none |
| 1.4 | the fast function with no instruction; exponents e and e + 1 | ω_f = 0, g = ε; ratio 2 | holds | none |
| 1.5 the diagonal step | the precisions; the count of summands; the payment; k = 0 | r²·E + r³·E ≤ r⁵·E (shift), 10·r·E + E/r^1000 ≤ r²·E (sum), r·E < 10·r·E (transitivity); summands 2^(b + scratch bits) with b ≤ E/J⁶ and 2k·E/r^2000 scratch bits, at most 2^(E/r^1000); mix adds 8k·E/r^1000 ≤ E/r^990, and E/r^500 + E/r^990 ≤ E/r^100; bound E·s^400 + r³·E + E/r^1000 ≤ E·s^500 | holds; the numbers are those of ArithmeticTensorProductFormulaPartIV §§6.1, 6.2, 7.3 and 7.4 | none |
| 2.1 (a′), (a) | k = 0; k = 1; k ≥ 2 | Large_0 of anything holds, no scale; at k ≥ 1 a scale exists; (F) is used at k ≥ 1 and (S), (D), (B) at k ≥ 2 | holds; `step` of Fl/Induction.lean uses each class at k only, with 2 ≤ k | none |
| 2.2 (b), (c) | k = 0, 1, 2; the classes' hypotheses | pull-backs along x ↦ 0 and x ↦ (x₁, 0) are isometric; 3·log₂ q for the wire between 0 and 3; (F) at k uses meshes where ℝ^(k+1) has no flat (Part V 6.4(e) at k + 1 ≥ 1), (S) frames of dimension k (7.3(iii)), (B) 10.1 at every k | holds; `inductionAPI` and `api` (Fl/Induction.lean, Fl/Proof.lean) | none |
| 2.3 (changed in round 1: the Check) | E = 0; E = ℝ², V the first axis; F = {0} without the bound; E not complete | zero price; 3 ≤ 5, and 3 = 3 at (0, 1), (3, 1); d_p((0, 0), (0, 1)) = c unbounded; a finite-dimensional V is complete, so π_V exists in any E | holds | none |
| 3.1 | ℚ(√2); ℚ(i); dim E = 1 | two real places, completions dense, ℂ-family not; one complex place of weight 1; the first statement at d = 1 | holds; `arithmetic`, `extended` (T/Arithmetic.lean) install the term of flats | none |
| 4.1 (i)–(iii) (changed in round 1: the first Check) | A = ℚ, v = \|·\|₃, T = diag(1, 3), sites 0 and x with ‖x‖ = 1; S = ∅; the scalar 3 | quotient log₂(1 + 3^(−1/a)): 0.017703 at 1/4, 0.415037 at 1, 0.992099 at 100; limits 0 and 1; bound 0·1 + 1·1 = 1; at S = ∅ the function is constant, quotient 0 ≤ empty sum 0; F(3T) = F(T) − log₂ 3 and F⁺(3T) = F⁺(T) | holds | C02 (wording of (ii)) |
| 4.2 definitions | ‖x‖ > 1; the trivial norm | x̄ = 0 and clause (1) excludes it; O = K, κ = K, both reductions the identity on exact prices | consistent | none |
| 4.3 (i), (ii) | all points at the origin; ℚ at 3 with j onto 𝔽₂ | q ≡ 0, limit 0 or −∞; charge\|3\|/a → −∞ with j(3) = 1, no datum | holds; `Quench` of T/Cool/Limit.lean is the datum | none |
| 4.4 (i)–(iii) | ℚ with ‖·‖₃ and a tariff at \|·\|₂, T = 2; a scalar c with \|c\| ≤ 1 and > 1; the near datum (O, inclusion, residue) | 0 ≤ −λ·ln 2 fails; λ·ln\|c\| ≤ 0, fails for \|c\| > 1; j(ρ) ≠ 0 gives \|i(ρ)\| = 1 and charge 0, j(ρ) = 0 gives charge/a → −∞; inf q ≤ q(1) | holds; `near`, `val_near`, `score_near`, `nearLower` | none |
| 5.1 (changed in round 1: the list and a Check) | ℝ with the flag on: T = (3, 4) at one site; T = e₁; a single-entry box; wire_a | soft_(λ/2)(λ·ln 3, λ·ln 4) = (λ/2)·ln 25 = λ·ln 5; λ·ln 3 for both norms; {x} is a box of a separating view, so P(V, s; T) ≥ λ·ln\|T_x\| + s(x); hub price (√(J² + r²‖a‖²) + c_C)·ln\|R\|, volume 0, and 0 + 0 for the product | holds | C03 (a sentence) |
| 5.2 (a), (b) | X = Y a point, A = c; A the identity; A with no columns | equality charge\|e(c)\|; Q(identity) ≥ 0 at the cold tariff; both sides ⊥ | holds; `Backing`, `backing_nonarch`, `Compatible.backing` | none |
| 5.3 the strip (changed in round 1: the needs) | G = [[1, 0], [1, 1]], H = diag(2, 3), I and B the first rows; O, B, D or I empty; k = 0 | ln 12 on both sides (rows (2,0,0,0), (0,3,0,0), (2,0,2,0)); each empty case is the product rule with equality; k = 0 forces no column and no row of h, 0 ≤ 0 | holds; `backed` has these hypotheses and an arbitrary tariff | none |
| 5.4 (d), (e) | r = 1, s = {(1, 0)}; exchange of the factors | unit 1 at a nonarchimedean tariff; (e)(ii) is the strip clause after g ⊗ h ≅ h ⊗ g | holds; `Law.good_of_backing`, `good_of_nonarch`, `strip_left` (which asks a full tariff, as (e)(ii) does) | none |
| 6.1 | μ a point mass; an unbounded function ≥ 0 | f(P₀) for bounded f, support {P₀}; no clause of a law constrains it | holds; `riesz_extension` needs that every bounded function plus a constant is ≥ 0 | none |
| 6.2 (changed in round 1: step 4) | d = t = 1; ℚ(i); w ≡ 0; \|I\| = 2, n = 3 | (1/2)·ln 1.25 = 0.111572 ≤ 0.346574, and in general (d/2)·ln(1 + 2^(−2t/d)) ≤ (ln 2/2)·(d − t + t²·ln 2/(2d)); t/2 − t + t²/d; −(t²/d)·ln\|X\|; 4 types ≤ 16 | holds; `Thermal.pf` of T/Bridge/PF.lean has the same hypotheses and the same inequality | none |
| 7.1, 7.2 | one element, \|c\|_v ≤ 1; wire_0; ℚ(i) | t·ln\|c\|_v ≤ 0; 0 − 0 ≤ 0; one complex place | holds; `System`, `MatchesMeasure`, `make`, `systems` (T/System.lean, T/Proof.lean), E = Site of dimension 3 ≥ 2 | none |
| 7.3 the bundle | the nine classes | targets, systems, widths, scores, comparison, volumes, strips, reductions, fees | holds; `API` of T/API.lean extends exactly these, and `api` of T/Proof.lean fills them | none |
| 8.1–8.4 | each printed statement at its locator | 20 locators (list below) | the reports are the roadmap's own words | none |
| ArithmeticTensorPrices §8.6 (the added unit) | c = c′ = (0, 0); c = (1, 0), c′ = (0, 1) at w = w′ = 1 and at w = 0; c = (0, −∞), c′ = (−∞, 0); c ≡ −∞; the normalised c′ | 2 = 2; 3 < 2·log₂ 3 = 3.169925; 2 < 1 + log₂ 3 = 2.584963; −∞ < 0; −∞ = −∞ with the zero vector a multiple of the other; c′_i = w′·(c_i − soft_w(c))/w gives Σ 2^(c′_i/w′) = 1 and soft_(w+w′)(c + c′) = ((w + w′)/w − w′/w)·soft_w(c) | holds; the library's `boost` (T/Strip/Soft.lean) is the last clause, with entries −∞; both Mathlib lemmas exist at the pin | none |

Locators verified in the manuscripts (printed pages): ATG Definition 5.1 (p. 12), Proposition 5.7 (p. 15), Theorem 5.8 and Corollary 5.9 (p. 16), Corollary 8.5 (p. 33), Section 9 (p. 34), Section 15.4 (pp. 72–73, with the reference to Kleene on p. 73); OAI26RHE Definition 3.1 (p. 113), Theorem 3.5 (p. 114), Definition 3.22 (p. 121), Theorem 3.27 and Definition 3.28 (p. 125), Section 3.2.1.2 (p. 126), Section 3.2.2 (p. 141), Definition 3.53 (p. 175), Section 3.10 (p. 301), Definition 3.151 and Lemma 3.152 (p. 304), Section 4.47 (p. 462); ACT Theorem A.1 (p. 6).

Library declarations at the pins (each grepped): Mathlib `FiniteDimensional.completeSpace`, `Submodule.HasOrthogonalProjection.ofCompleteSpace`, `Submodule.starProjection`, `Submodule.starProjection_norm_le`, `IsCompact.inter_iInter_nonempty`, `Rat.castHom`, `riesz_extension`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `Real.cosh_le_exp_half_sq`, `ConvexOn.monotoneOn_slope_gt`, `NormedField.valuation`, `IsLocalRing.residue`, `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`, `Filter.limUnder`, `ProbabilityTheory.stdGaussian`; Tau Ceti `TauCeti.softMaximum`, `Matrix.kroneckerPi`, `TauCeti.CoordTensor`, `TauCeti.GlobalNumberFields.Place`, `NumberField.FinitePlace.relativeAbsValue`, `NumberField.FinitePlace.localDegree`. No target of this roadmap is a declaration of either library: the objects of the ten theorems (tariffs, prices at a tariff, local prices, thermal families, backings, soft maxima in bits) occur in no file of the pinned Mathlib or Tau Ceti (searched by object), and the automatic near-matches, which cover the first 80 declarations by their constants only, name none.

Ownership: Hölder's inequality for soft maxima is stated in no roadmap on main or at an open head (searched by object), and ArithmeticTensorPrices §8.1 has no such clause; the unit is placed after the last unit of Layer 8 in the form of that unit (a heading of the same level, a `*Needs:*` line as 8.1 writes it), cites no source and derives its statement from 8.1 and two Mathlib lemmas; the supplier's Lean file states headline theorems only and none on soft maxima, so no declaration is due. Backings, the strip inequality, reductions of prices at tariffs, lane derivations with slides, systems and flats of dimension at least 3 are stated in no other roadmap on main or at an open head (the closest roadmaps, Parts III and IV of the family, own the notions this roadmap cites from them and none of its targets). No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap: the restated definitions live in this roadmap's namespace.

### Supplier citations of the `*Needs:*` lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorProductFormulaPartIV §1.1 | open head a9f7484 | yes | scales and their numbers; E = T·P, q = H/p^20, powers of two |
| 1.1 | ArithmeticTensorProductFormulaPartIV §3.1 | open head a9f7484 | yes | encodings and gate counts |
| 1.1 | ArithmeticTensorProductFormulaPartIV §3.3 | open head a9f7484 | yes | cost rules (1)–(11) |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.1 | open head a9f7484 | yes | pages, exteriors, scratches, fetch; n_ex = T² − T²/r^1000, n_sc = T²/r^2000 |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.2 | open head a9f7484 | yes | commands with exponents in ℤ(r³·E), plans with b ≤ E/J^6 |
| 1.1 | BooleanCircuitsAndBitArithmetic §3.2 | open head 9cb6560 | yes | sums over solutions are sums over inputs |
| 1.2 | ArithmeticTensorProductFormulaPartIV §1.1 | open head a9f7484 | yes | scales and their numbers; E = T·P, q = H/p^20, powers of two |
| 1.2 | ArithmeticTensorProductFormulaPartIV §6.1 | open head a9f7484 | yes | pages, exteriors, scratches, fetch; n_ex = T² − T²/r^1000, n_sc = T²/r^2000 |
| 1.2 | ArithmeticTensorProductFormulaPartIV §6.3 | open head a9f7484 | yes | lanes, slices, unlanings, prepared networks with at most E·s^400/H rows |
| 1.2 | ArithmeticTensorProductFormulaPartIV §7.1 | open head a9f7484 | yes | partitions, fast functions |
| 1.2 | ArithmeticTensorProductFormulaPartIV §7.2 | open head a9f7484 | yes | socket and rail views, the return rail |
| 1.3 | BooleanCircuitsAndBitArithmetic §1.5 | open head 9cb6560 | yes | derivations over a basis |
| 1.3 | BooleanCircuitsAndBitArithmetic §3.1 | open head 9cb6560 | yes | the gate equations have one solution for each input |
| 1.3 | ArithmeticTensorProductFormulaPartIV §1.1 | open head a9f7484 | yes | scales and their numbers; E = T·P, q = H/p^20, powers of two |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.1 | open head a9f7484 | yes | encodings and gate counts |
| 1.3 | ArithmeticTensorProductFormulaPartIV §6.3 | open head a9f7484 | yes | lanes, slices, unlanings, prepared networks with at most E·s^400/H rows |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.2 | open head a9f7484 | yes | sign sums with guesses |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.3 | open head a9f7484 | yes | cost rules (1)–(11) |
| 1.4 | ArithmeticTensorProductFormulaPartIV §4.2 | open head a9f7484 | yes | stable sorting and batched lookup |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.1 | open head a9f7484 | yes | pages, exteriors, scratches, fetch; n_ex = T² − T²/r^1000, n_sc = T²/r^2000 |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.2 | open head a9f7484 | yes | commands with exponents in ℤ(r³·E), plans with b ≤ E/J^6 |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.3 | open head a9f7484 | yes | lanes, slices, unlanings, prepared networks with at most E·s^400/H rows |
| 1.4 | ArithmeticTensorProductFormulaPartIV §7.1 | open head a9f7484 | yes | partitions, fast functions |
| 1.4 | BooleanCircuitsAndBitArithmetic §8.3 | open head 9cb6560 | yes | the bitonic merge |
| 1.4 | BooleanCircuitsAndBitArithmetic §8.4 | open head 9cb6560 | yes | the bitonic sorting network |
| 1.4 | BooleanCircuitsAndBitArithmetic §10.1 | open head 9cb6560 | yes | batched lookup |
| 1.5 | ArithmeticTensorProductFormulaPartIV §1.1 | open head a9f7484 | yes | scales and their numbers; E = T·P, q = H/p^20, powers of two |
| 1.5 | ArithmeticTensorProductFormulaPartIV §1.2 | open head a9f7484 | yes | Large_k, (i) conjunction, (ii) a scale exists for k ≥ 1 |
| 1.5 | ArithmeticTensorProductFormulaPartIV §2.1 | open head a9f7484 | yes | closeness with rules (i)–(vii) |
| 1.5 | ArithmeticTensorProductFormulaPartIV §5.1 | open head a9f7484 | yes | paid functions, rules (pull), (mix) and clause (i) |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.1 | open head a9f7484 | yes | pages, exteriors, scratches, fetch; n_ex = T² − T²/r^1000, n_sc = T²/r^2000 |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.2 | open head a9f7484 | yes | commands with exponents in ℤ(r³·E), plans with b ≤ E/J^6 |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.4 | open head a9f7484 | yes | Feedback at precision 10·r·E |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.2 | open head a9f7484 | yes | socket and rail views, the return rail |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.3 | open head a9f7484 | yes | Speed: precision r⁵·E, bound 2^(E·s^400), payment 2k·E − E/r^100 |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.4 | open head a9f7484 | yes | Trip: n ≤ E ≤ n + E/r^900, precision r·E, payment 2k·E − E/r^500 |
| 1.5 | ArithmeticTensorProductFormulaPartIV §8.1 | open head a9f7484 | yes | the four classes with their ranges of k |
| 2.1 | ArithmeticTensorProductFormulaPartIII §2.1 | open head 23a8442 | yes | flats, (F_E), (F_d); (i) pull-backs along distance-preserving maps |
| 2.1 | ArithmeticTensorProductFormulaPartIV §1.2 | open head a9f7484 | yes | Large_k, (i) conjunction, (ii) a scale exists for k ≥ 1 |
| 2.1 | ArithmeticTensorProductFormulaPartIV §8.1 | open head a9f7484 | yes | the four classes with their ranges of k |
| 2.2 | ArithmeticTensorProductFormulaPartIII §2.1 | open head 23a8442 | yes | flats, (F_E), (F_d); (i) pull-backs along distance-preserving maps |
| 2.2 | ArithmeticTensorProductFormulaPartIII §7.2 | open head 23a8442 | yes | (b) an anchor given (F_E), dim E ≥ 1 |
| 2.2 | ArithmeticTensorProductFormulaPartIII §14.1 | open head 23a8442 | yes | thermal families from an anchor, families dense at infinity |
| 2.2 | ArithmeticTensorPricesPartII §8.4 | open head 571f6d5 | yes | (a) laws, (c) compactness for every D on any S and change of field, (d) the plane in characteristic 0 |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.4 | open head 031ad26 | yes | the inputs at every m ≥ 2 |
| 2.2 | ArithmeticTensorProductFormulaPartIV §1.2 | open head a9f7484 | yes | Large_k, (i) conjunction, (ii) a scale exists for k ≥ 1 |
| 2.2 | ArithmeticTensorProductFormulaPartIV §8.1 | open head a9f7484 | yes | the four classes with their ranges of k |
| 2.2 | ArithmeticTensorProductFormulaPartIV §9.4 | open head a9f7484 | yes | the deployment class holds at every scale |
| 2.2 | ArithmeticTensorProductFormulaPartIV §10.4 | open head a9f7484 | yes | the stamp class holds |
| 2.2 | ArithmeticTensorProductFormulaPartV 6.4 | board design, head 26bb703 | yes | (e) meshes for 𝒞_ℚ when ℝ^k has no flat, k ≥ 1; cited without a sign (see the human reviewers) |
| 2.2 | ArithmeticTensorProductFormulaPartV 7.3 | board design, head 26bb703 | yes | (iii) valid frames of dimension k when ℝ^(k+1) has no flat; as above |
| 2.2 | ArithmeticTensorProductFormulaPartV 10.1 | board design, head 26bb703 | yes | no trip at any scale given (F_k); as above |
| 2.2 | ArithmeticTensorProductFormulaPartVI §3.8 | open head 29c6cc1 | yes | (f) the strategy class |
| 2.2 | ArithmeticTensorProductFormulaPartVI §7.4 | open head 29c6cc1 | yes | (iv′) strategies under the mesh hypothesis |
| 2.2 | ArithmeticTensorProductFormulaPartVII §11.1 | open head bb06fbe | yes | (i) the feedback class for k ≥ 1 given three classes |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §14.2 | open head e7bb34d | yes | (c) the speed class for k ≥ 2 given the box class |
| 2.3 | ArithmeticTensorProductFormulaPartIII §2.1 | open head 23a8442 | yes | flats, (F_E), (F_d); (i) pull-backs along distance-preserving maps |
| 2.3 | ArithmeticTensorPricesPartII §8.4 | open head 571f6d5 | yes | (a) laws, (c) compactness for every D on any S and change of field, (d) the plane in characteristic 0 |
| 2.3 | PlanarPricesInPositiveCharacteristic §1.2 | open head 031ad26 | yes | (b) price systems; API pull-backs along any map of sites |
| 3.1 | ArithmeticTensorProductFormulaPartIII §1.1 | open head 23a8442 | yes | coefficient fields, completions, ℂ-family, extended family, density at infinity |
| 3.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families with clause 6, (e) (AP) and (BAP) |
| 3.1 | ArithmeticTensorProductFormulaPartIII §15.1 | open head 23a8442 | yes | (a) the first statement given (F_E), every number field, dim E ≥ 1 |
| 3.1 | ArithmeticTensorProductFormulaPartIII §15.2 | open head 23a8442 | yes | (c) (AP) and (BAP) dimension by dimension given the flat |
| 4.1 | ArithmeticTensorProductFormula §1.3 | open head f8019b2 | yes | w = V₁, pair values ‖x − y‖, homogeneity |
| 4.1 | ArithmeticTensorPrices §8.1 | main | yes | soft maxima in bits, bounds, shift, monotonicity, homogeneity |
| 4.1 | ArithmeticTensorPrices §8.4 | main | yes | width functions and local prices |
| 4.1 | ArithmeticTensorPrices §9.1 | main | yes | a tensor with all legs at one site has value log₂ max v(T_x) |
| 4.1 | ArithmeticTensorPrices §9.2 | main | yes | (a) sum bound, (c) moving legs |
| 4.1 | ArithmeticTensorPricesPartII §1.1 | open head 571f6d5 | yes | joint convexity of local prices in the placement |
| 4.1 | ArithmeticTensorPricesPartII §1.2 | open head 571f6d5 | yes | (a) translation invariance when W has pair values ‖a − b‖ |
| 4.1 | ArithmeticTensorPricesPartII §1.3 | open head 571f6d5 | yes | the near end on ℝ², commutative R, j surjective with kernel {v(ι r) < 1} |
| 4.2 | ArithmeticTensorProductFormula §2.1 | open head f8019b2 | yes | tariffs, c_C, charge, norms, full and cold tariffs |
| 4.2 | ArithmeticTensorProductFormula §2.3 | open head f8019b2 | yes | prices at a tariff, laws (1)–(6), exact prices |
| 4.2 | ArithmeticTensorProductFormula §3.1 | open head f8019b2 | yes | views, separation, support, push-forwards |
| 4.2 | ArithmeticTensorProductFormula §3.2 | open head f8019b2 | yes | scores, boxes, expansions |
| 4.2 | ArithmeticTensorProductFormula §3.3 | open head f8019b2 | yes | scored prices as a supremum over n, boxes and b |
| 4.2 | ArithmeticTensorProductFormula §5.1 | open head f8019b2 | yes | generators, full, confined, ⊗, collapse, wire_a |
| 4.2 | ArithmeticTensorProductFormula §5.3 | open head f8019b2 | yes | hub prices, volume per row with (J + c_C)·ln|R|, total volume |
| 4.2 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | laws, tilings, the unit, good laws with the strip inequality; says the strip theorem is planned for a later part |
| 4.3 | ArithmeticTensorProductFormula §2.3 | open head f8019b2 | yes | prices at a tariff, laws (1)–(6), exact prices |
| 4.3 | ArithmeticTensorProductFormula §2.4 | open head f8019b2 | yes | P/ln 2 is a local price for |·|^λ at the same width |
| 4.3 | ArithmeticTensorProductFormula §4.1 | open head f8019b2 | yes | (a)–(c); stated at full tariffs, carried to every tariff by 5.1 where 5.1–5.3 use it |
| 4.3 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation; (h) joint convexity and translation at nonarchimedean tariffs |
| 4.3 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | laws, tilings, the unit, good laws with the strip inequality; says the strip theorem is planned for a later part |
| 4.3 | ArithmeticTensorPrices §8.1 | main | yes | soft maxima in bits, bounds, shift, monotonicity, homogeneity |
| 4.4 | ArithmeticTensorProductFormula §3.3 | open head f8019b2 | yes | scored prices as a supremum over n, boxes and b |
| 4.4 | ArithmeticTensorProductFormula §4.2 | open head f8019b2 | yes | (d) faces and boxes, (e) products, scalars, shifts; as above |
| 4.4 | ArithmeticTensorProductFormula §5.3 | open head f8019b2 | yes | hub prices, volume per row with (J + c_C)·ln|R|, total volume |
| 4.4 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | laws, tilings, the unit, good laws with the strip inequality; says the strip theorem is planned for a later part |
| 4.4 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | (a) limit and bound, (b) isomorphisms and determinants, (c) shifts and products |
| 5.1 | ArithmeticTensorProductFormula §4.1 | open head f8019b2 | yes | (a)–(c); stated at full tariffs, carried to every tariff by 5.1 where 5.1–5.3 use it |
| 5.1 | ArithmeticTensorProductFormula §4.2 | open head f8019b2 | yes | (d) faces and boxes, (e) products, scalars, shifts; as above |
| 5.1 | ArithmeticTensorProductFormula §4.3 | open head f8019b2 | yes | (f), three clauses; as above |
| 5.1 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation; (h) joint convexity and translation at nonarchimedean tariffs |
| 5.1 | ArithmeticTensorProductFormula §4.5 | open head f8019b2 | yes | (i) boundedness, (j) local matrices |
| 5.1 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | (a) limit and bound, (b) isomorphisms and determinants, (c) shifts and products |
| 5.1 | ArithmeticTensorProductFormula §7.2 | open head f8019b2 | yes | (d) labels |
| 5.2 | ArithmeticTensorProductFormula §2.3 | open head f8019b2 | yes | prices at a tariff, laws (1)–(6), exact prices |
| 5.2 | ArithmeticTensorProductFormula §3.2 | open head f8019b2 | yes | scores, boxes, expansions |
| 5.2 | ArithmeticTensorProductFormula §4.2 | open head f8019b2 | yes | (d) faces and boxes, (e) products, scalars, shifts; as above |
| 5.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head 23a8442 | yes | coefficient fields, completions, ℂ-family, extended family, density at infinity |
| 5.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head 23a8442 | yes | (b) costs, (c) compatible prices |
| 5.3 | ArithmeticTensorProductFormula §3.3 | open head f8019b2 | yes | scored prices as a supremum over n, boxes and b |
| 5.3 | ArithmeticTensorProductFormula §4.3 | open head f8019b2 | yes | (f), three clauses; as above |
| 5.3 | ArithmeticTensorProductFormula §5.1 | open head f8019b2 | yes | generators, full, confined, ⊗, collapse, wire_a |
| 5.3 | ArithmeticTensorProductFormula §5.2 | open head f8019b2 | yes | tagged sums |
| 5.3 | ArithmeticTensorProductFormula §5.3 | open head f8019b2 | yes | hub prices, volume per row with (J + c_C)·ln|R|, total volume |
| 5.3 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | laws, tilings, the unit, good laws with the strip inequality; says the strip theorem is planned for a later part |
| 5.3 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | (a) limit and bound, (b) isomorphisms and determinants, (c) shifts and products |
| 5.3 | ArithmeticTensorProductFormula §7.2 | open head f8019b2 | yes | (d) labels |
| 5.3 | ArithmeticTensorPrices §8.1 | main | yes | soft maxima in bits, bounds, shift, monotonicity, homogeneity |
| 5.3 | ArithmeticTensorPrices Layer 8, the added section on Hölder's inequality | the unit of this package (main ends at 8.5) | yes | inequality, equality case and the normalised family; recomputed |
| 5.3 | OnlineConvexOptimization §3.2 | main | yes | the Gibbs variational identity for the entropic objective on a finite set |
| 5.4 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation; (h) joint convexity and translation at nonarchimedean tariffs |
| 5.4 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | laws, tilings, the unit, good laws with the strip inequality; says the strip theorem is planned for a later part |
| 5.4 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | (a) limit and bound, (b) isomorphisms and determinants, (c) shifts and products |
| 6.1 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | laws, tilings, the unit, good laws with the strip inequality; says the strip theorem is planned for a later part |
| 6.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families with clause 6, (e) (AP) and (BAP) |
| 6.2 | ArithmeticTensorProductFormula §1.3 | open head f8019b2 | yes | w = V₁, pair values ‖x − y‖, homogeneity |
| 6.2 | ArithmeticTensorProductFormula §3.3 | open head f8019b2 | yes | scored prices as a supremum over n, boxes and b |
| 6.2 | ArithmeticTensorProductFormula §4.3 | open head f8019b2 | yes | (f), three clauses; as above |
| 6.2 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation; (h) joint convexity and translation at nonarchimedean tariffs |
| 6.2 | ArithmeticTensorProductFormula §4.5 | open head f8019b2 | yes | (i) boundedness, (j) local matrices |
| 6.2 | ArithmeticTensorProductFormula §5.3 | open head f8019b2 | yes | hub prices, volume per row with (J + c_C)·ln|R|, total volume |
| 6.2 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | laws, tilings, the unit, good laws with the strip inequality; says the strip theorem is planned for a later part |
| 6.2 | ArithmeticTensorProductFormula §6.2 | open head f8019b2 | yes | rules of comparison, at full tariffs; used here only at full tariffs (6.2, 7.3) |
| 6.2 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | (a) limit and bound, (b) isomorphisms and determinants, (c) shifts and products |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head 23a8442 | yes | coefficient fields, completions, ℂ-family, extended family, density at infinity |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head 23a8442 | yes | (b) costs, (c) compatible prices |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families with clause 6, (e) (AP) and (BAP) |
| 6.2 | ArithmeticTensorPrices §2.2 | main | yes | Σ_(w|v) n_w·log₂|x|_w = n_v·log₂|x|_v, hence weights above one place of ℚ sum to 1 |
| 6.2 | LargeDeviations §6.1 | main | yes | two-sided bound for the probability of a type class |
| 6.2 | BooleanFunctionAnalysis §1.1 | main | yes | Walsh characters |
| 7.1 | ArithmeticTensorProductFormula §3.3 | open head f8019b2 | yes | scored prices as a supremum over n, boxes and b |
| 7.1 | ArithmeticTensorProductFormula §5.1 | open head f8019b2 | yes | generators, full, confined, ⊗, collapse, wire_a |
| 7.1 | ArithmeticTensorProductFormula §5.3 | open head f8019b2 | yes | hub prices, volume per row with (J + c_C)·ln|R|, total volume |
| 7.1 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | laws, tilings, the unit, good laws with the strip inequality; says the strip theorem is planned for a later part |
| 7.1 | ArithmeticTensorProductFormulaPartIII §1.1 | open head 23a8442 | yes | coefficient fields, completions, ℂ-family, extended family, density at infinity |
| 7.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families with clause 6, (e) (AP) and (BAP) |
| 7.2 | ArithmeticTensorProductFormula §7.3 | open head f8019b2 | yes | (j) the collapse; its Check gives wire_0 volume 0 |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head 23a8442 | yes | coefficient fields, completions, ℂ-family, extended family, density at infinity |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head 23a8442 | yes | (b) costs, (c) compatible prices |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families with clause 6, (e) (AP) and (BAP) |
| 7.3 | ArithmeticTensorProductFormula §1.3 | open head f8019b2 | yes | w = V₁, pair values ‖x − y‖, homogeneity |
| 7.3 | ArithmeticTensorProductFormula §4.1 | open head f8019b2 | yes | (a)–(c); stated at full tariffs, carried to every tariff by 5.1 where 5.1–5.3 use it |
| 7.3 | ArithmeticTensorProductFormula §4.2 | open head f8019b2 | yes | (d) faces and boxes, (e) products, scalars, shifts; as above |
| 7.3 | ArithmeticTensorProductFormula §4.3 | open head f8019b2 | yes | (f), three clauses; as above |
| 7.3 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation; (h) joint convexity and translation at nonarchimedean tariffs |
| 7.3 | ArithmeticTensorProductFormula §4.5 | open head f8019b2 | yes | (i) boundedness, (j) local matrices |
| 7.3 | ArithmeticTensorProductFormula §4.6 | open head f8019b2 | yes | (m) the scored price as a limit |
| 7.3 | ArithmeticTensorProductFormula §6.2 | open head f8019b2 | yes | rules of comparison, at full tariffs; used here only at full tariffs (6.2, 7.3) |
| 7.3 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | (a) limit and bound, (b) isomorphisms and determinants, (c) shifts and products |
| 7.3 | ArithmeticTensorProductFormula §7.2 | open head f8019b2 | yes | (d) labels |
| 7.3 | ArithmeticTensorProductFormula §7.3 | open head f8019b2 | yes | (j) the collapse; its Check gives wire_0 volume 0 |
| 7.3 | ArithmeticTensorProductFormula §7.4 | open head f8019b2 | yes | soft maxima at large width |
| 7.3 | ArithmeticTensorProductFormula §7.5 | open head f8019b2 | yes | tagged sums |
| 7.3 | ArithmeticTensorProductFormula §8.1 | open head f8019b2 | yes | fees of products and wires |
| 7.3 | ArithmeticTensorProductFormula §8.2 | open head f8019b2 | yes | fees of partitions |
| 8.1 | ArithmeticTensorProductFormulaPartIV §5.2 | open head a9f7484 | yes | (ii) soundness against every exact price |
| 8.1 | ArithmeticTensorPricesPartII §8.4 | open head 571f6d5 | yes | (a) laws, (c) compactness for every D on any S and change of field, (d) the plane in characteristic 0 |
| 8.2 | ArithmeticTensorProductFormula §2.2 | open head f8019b2 | yes | layouts (separate, glue), local matrices |
| 8.2 | ArithmeticTensorProductFormula §2.3 | open head f8019b2 | yes | prices at a tariff, laws (1)–(6), exact prices |
| 8.2 | ArithmeticTensorProductFormula §4.3 | open head f8019b2 | yes | (f), three clauses; as above |
| 8.2 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation; (h) joint convexity and translation at nonarchimedean tariffs |
| 8.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families with clause 6, (e) (AP) and (BAP) |
| 8.3 | ArithmeticTensorProductFormulaPartIII §16.1 | open head 23a8442 | yes | comparison with ACT Theorem A.1 |
| 8.3 | ArithmeticTensorProductFormulaPartIII §16.2 | open head 23a8442 | yes | comparison with OAI26RHE Theorem 3.27 |

## Not verifiable

- T/Score/Dominates.lean (the passage from unscored to scored prices in 4.4) and the files of Fl/Press, Fl/Speed, Fl/Euc, Fl/Deploy and Fl/Stamp behind the classes (F) and (S): not among the texts held. The statuses and declaration names the README gives for them are carried from the filed text and were not checked.
- The routes of 5.3 and 6.2 below their statements, and step 3 of 1.4 (the cost of the dispatch map): the statements, the hypotheses and the arithmetic of the Checks were compared with the library and recomputed; the steps were not followed lemma by lemma.
- ArithmeticTensorProductFormulaPartV: read in its design on the board (head 26bb703), where §§6.4(e), 7.3(iii) and 10.1 state what 2.2 uses. It has no text on main or in an open roadmap pull request, so the two checks do not read that edge.
- Nothing was compiled in this pass: `Suggested.lean` was read with its elaborated signatures, not elaborated again.

## Source issues

- none

## For the human reviewers

- Sequencing: 2.2(c), the headline on flats, uses ArithmeticTensorProductFormulaPartV 6.4(e), 7.3(iii) and 10.1 (README lines 219 and 260, cited without a sign). Part V is a design on the board, in no merge order.
- Own statements: 2.3 and the form of 3.1 for every number field have no declaration in the collection's library (README lines 244 and 270); each is derived here from carried statements. The nearest printed form of 2.3 is ATG Corollary 5.9 (p. 16).
- Licence: the four sources are in one repository under Apache-2.0 with an unfilled copyright line, and the library files carry no header. `Suggested.lean` restates no declaration of that library under its name; its statements follow the library's in content.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d6ae68a06f7a05b9e4008937dcf60f8aa27fbca5", "job": "RT-ArithmeticTensorProductFormulaPartIX~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

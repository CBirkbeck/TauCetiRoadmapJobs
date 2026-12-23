<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43518#issuecomment-7987613450 -->
Red team round 1 pass a (claude) of 5c29795

Verdict: needs_changes

**Source independence:** 12 passages compared with 4 sources (the module docstring and the proof of Close.lean against Layer 1 and 1.5; ATG Theorem 5.8, Corollary 5.9, Section 9 and Section 15.4 against 8.1; OAI26RHE Theorem 3.5, Definitions 3.22 and 3.28 and Section 3.2.2 against 8.1, 8.2 and 8.4; ACT Theorem A.1 against 8.3), none copied; longest shared run 8 words ("jointly convex in the positions of the legs"), in the attributed report of Theorem 3.5; largest share OAI26lib, 21 of 26 locator lines; contents compared with ATG (its parts and sections), independent; the file tree of OAI26lib has no order of chapters, and the order of Layers 1 to 7 is forced by the needs 2.2 → 1.5, 3.1 → 2.2, 5.2 → 4.3, 6.1 → 5.1 and 7.2 → 3.1, 5.4, 6.2.

**Research link:** Layers 1–2 close the induction on the dimension of a flat that OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8, states for modular spectral flats; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; rests on the README and those texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened; manuscripts unrefereed) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI, no match with the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The strip for one price is stated "full or not", but its route cites the comparison rules of ArithmeticTensorProductFormula §6.2, which that roadmap states at full tariffs only and which 5.1 does not carry to every tariff

   An implementer of 5.3 at a tariff that is not full (ℝ with its absolute value and the flag on, which 5.1's own Check names and at which 5.2(b)(ii) supplies backings for the completions of a field with a real place) is sent by the `*Needs:*` line of 5.3 (README line 480), by the Dependencies of Layer 5 (line 519) and by the contract entry "§6.2: the comparison rules (5.3, 6.2, 7.3)" (line 788) to a section that does not apply there. ArithmeticTensorProductFormula §6.2 opens "For every field K, full tariff C" (its README at the open head, line 863), and its Conventions say that the library and the roadmap state every rule of Layers 4 and 6–8 under that hypothesis. 5.1 lists what holds at every tariff: clauses of §§4.1, 4.2, 4.3 (the first two of (f)), 4.4, 4.5 and 7.1. §6.2 is not among them, and it is the one place where the question is real: its route takes rule (2) from the library's Atom.lean, and its `*Needs:*` line names §4.1, whose atom formula is the single clause for which fullness is used. So the sentence after the route of 5.3, "The routes use the rules of 5.1 and no hypothesis that the tariff is full" (line 476), and the Conventions sentence "5.1 states, at every tariff, the rules the strip theorem needs" (line 31) say more than 5.1 delivers. The third clause of §4.3(f) (copies), which 5.1 leaves out while 5.3 cites §4.3 whole, raises the same question.

   The smallest repair, tested on the tariff of ℝ with the flag on: if no step of the route of 5.3 takes a comparison rule (the seven steps name none), remove ArithmeticTensorProductFormula §6.2 from the `*Needs:*` line of 5.3, from the Dependencies of Layer 5 and from "(5.3" in the contract entry. If a step does, add to 5.1 the rules of §6.2 that are used, each with the reason its route does not take the lower bound of the atom formula (or with the hypothesis under which it holds), add §6.2 to the `*Needs:*` line of 5.1, and name the library files searched, as 5.1 does for the others. Either way cite §4.3 in 5.3 as its first two clauses.

2. **F02** (P2) The Check "The projection inequality" of 2.3 says that equality holds "only on pairs of V"; it holds exactly when a − b lies in V

   The sentence (README line 250) is false as written: with V the first axis of ℝ², a = (0, 1) and b = (3, 1) lie outside V, and ‖π_V(a) − π_V(b)‖ = ‖(3, 0)‖ = 3 = ‖a − b‖. A reader who takes it at its word concludes that the pulled-back price of step 1 separates the pairs of F from all others, which the route neither needs nor has: ‖π_V(a − b)‖ = ‖a − b‖ if and only if a − b ∈ V. Step 1 itself says only "with equality on V ⊇ F", which is correct and is all that step 2 uses. Replace "with equality only on pairs of V" by "with equality exactly when a − b ∈ V, in particular on the pairs of V".

**Summary.** Two findings, both P2, three small corrections and two format notes. The strip for one price (5.3) is stated at every tariff but cites a section of ArithmeticTensorProductFormula that holds at full tariffs only and that 5.1 does not extend; and one Check of 2.3 asserts a false equality case. The arithmetic of Layers 1, 2, 4, 5 and 6, the added Hölder section, every restated Lean definition and every manuscript locator were recomputed or opened and found correct. The three citations of ArithmeticTensorProductFormulaPartV could not be opened anywhere; they are a settled point of the last repair and are put to the human reviewers.

## C01 — Two packages and one open pull request add a section 8.6 to Layer 8 of ArithmeticTensorPrices

The open head of ArithmeticTensorProductFormula adds §§8.6 and 8.7 to ArithmeticTensorPrices (8.6 there is on archimedean local prices), and this package adds Hölder's inequality under the same id. On main, Layer 8 ends at 8.5, so 8.6 is the id this unit must carry today. The second to merge renumbers its addition and its citations (here lines 32, 468, 519, 744 and 853).

## C02 — The Downstream consumers state a consequence for E-flats and cite a remark on vocabulary for it

The third bullet of "Downstream consumers" (line 724) ends "E-flats exist on every real inner product space over every field of characteristic 0". It is true: PlanarPricesInPositiveCharacteristic §1.2(b) turns a dual-test price into a price system on (X, d_p), and an E-flat is ln 2 times such a system with the distance of E. But the sentence cites only "the passage … that ArithmeticTensorProductFormulaPartIII Conventions describe", which is a remark on vocabulary. Cite PlanarPricesInPositiveCharacteristic §1.2 there, as the Conventions of that Part III do.

## C03 — The route of 6.2 cites LargeDeviations §6.1 for "the types being few", which that section has only inside its proof route

LargeDeviations §6.1 states the method of types as a two-sided bound for the probability of a type class and Sanov's theorem; that there are at most (n + 2)^|α| types is a line of its proof route, not a stated item. Step 4 of 6.2 (line 554) uses the count. Either say that the count is the elementary one (a type is a vector of |α| counts between 0 and n + 1), or cite the bound of the type class that §6.1 does state, if that is what the library uses.

## N01 — Needs lines that leave out a section their own statement names

1.4 defines ω_f through the value of a command and through fetch, and 1.5 through p(w, x) and the exponent bound of commands (ArithmeticTensorProductFormulaPartIV §§6.1 and 6.2); both reach these sections only through 1.1. 4.2 says its scores and views are those of ArithmeticTensorProductFormula §§3.1–3.2 and lists §3.3 alone. 8.1 compares with ArithmeticTensorProductFormulaPartIV §5.2 and ArithmeticTensorPricesPartII §8.4 and lists only its own sections. Adding them creates no cycle.

## N02 — After the port, the `*Needs:*` line of 5.3 can name the Hölder section by its id

It now reads "ArithmeticTensorPrices Layer 8 (Hölder's inequality for soft maxima, the section this roadmap adds at the end of that layer)", a whole layer where one section is used; the Dependencies of Layer 5 already give the id. One docstring line of `Suggested.lean` (line 455) is longer than 100 characters.

## Questions for the author

- Clause (1) of a lower reduction for scored prices. The members of the supremum that defines a scored price are indexed by boxes B and reals b with the total score equal to b on the support of T^⊗n inside B. The support of T̄^⊗n is smaller than that of T^⊗n, so a pair (B, b) admissible for T̄ need not be admissible for T. I tried X = {0,1}² seen coordinatewise at two sites at distance d, T(0,0) = T(1,1) = 1, T(0,1) = 3, T(1,0) = 0 over ℚ with the 3-adic tariff, and scores 0, 0, c on the three nonzero entries: at n = 1 the reduced side has the member d·ln 2 (the wire, B = X, b = 0) and the other side only max(0, c − λ·ln 3); the inequality is recovered at large n on the boxes of words with equally many ones at both sites, where both sides tend to d·ln 2. Does the passage "to scored prices" in step 1 of 4.4 rest on such a limit over n, and should the route say so? I could not open T/Score/Dominates.lean; this is a question, not a finding.
- Does any step of 5.3 use the third clause of ArithmeticTensorProductFormula §4.3(f)? (See R01.)

## Verified sound

Counts: 93 declarations of `Suggested.lean` read (62 definitions, 14 structures, 7 abbreviations, 10 theorems; and 3 anonymous instances), each elaborated type compared with its README statement; 26 numbered sections and their bold targets read whole; 1 supplier addition read; 20 source locators verified in the texts; 50 Checks tested against their sections (45 of the README, 5 of the added unit), every one that carries a number recomputed; 158 supplier citations on `*Needs:*` lines checked (table below), 155 of them opened at main or at an open head.

Dependency check, run on the package as it stands:

    depcheck: 91 roadmaps, 382 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (at a9f7484); BooleanCircuitsAndBitArithmetic (at 9cb6560); ArithmeticTensorProductFormulaPartIII (at 23a8442); ArithmeticTensorPricesPartII (at 571f6d5); ArithmeticTensorProductFormulaPartVI (at 29c6cc1); ArithmeticTensorProductFormulaPartVII (at bb06fbe); ArithmeticTensorProductFormulaPartVIII (at e7bb34d); PlanarPricesInPositiveCharacteristic (at 031ad26); ArithmeticTensorProductFormula (at f8019b2)
    sections: 0 finding(s) against 45ea228d0393 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. Neither check reads ArithmeticTensorProductFormulaPartV, which the README cites without a sign (see "For the human reviewers").

Elaborated signatures: the elaborated type of each of the 93 declarations was compared with its README statement; nothing changed, as this pass edits no file and ran no Lean. Four definitions of the section on local prices (`pad`, `groupAlong`, `placeAlong`, `mapCoeff`) do not carry the section's `[Field A]`; their types do not need a field, and no hypothesis of the README is lost.

Restated definitions: every definition this file shares by name with the Lean files of ArithmeticTensorProductFormula (37 names), ArithmeticTensorProductFormulaPartIII (29 names) and ArithmeticTensorPrices (the five definitions of local prices) was compared token by token; all agree up to the names of bound variables (`softMaxBits` here is `softMax` there, `IsCoordBlockFamily` is its `IsBlockFamily`). No declaration has the fully qualified name of a declaration of another roadmap. `Generator`, `Law`, `Law.IsGood`, `Generator.TiledBy`, `unit` and `SatisfiesStrip` have no Lean counterpart in ArithmeticTensorProductFormula and were compared with its README §§5.1, 5.3 and 5.4(c): they agree, the strip inequality after the rearrangement |B|·t(g) + |D|·t(g_I) = |B ⊔ D|·t(g_I) + |B|·(t(g) − t(g_I)).

Headline theorems (README Summary): the diagonal step (not statable, named in the module docstring with the missing carrier); flats in every dimension and on every inner product space (not statable, named); the arithmetic statements (stated, `exists_isExactPrice_forall_isThermalFamily`; (AP) and (BAP) named as its cases at two families that are no declarations at the pins); the strip theorem (stated, `Law.isGood_of_arch_eq_false`, with `Law.isGood_of_hasBacking`). No stand-in, no sorry'd data, no `set_option`, no `lemma`, no `example`. Padding: none found; each of the 10 theorems fails the one-tactic probe (none follows from a library lemma or by unfolding).

Library names: the 11 Mathlib lemmas the routes name (`ConvexOn.monotoneOn_slope_gt`, `FiniteDimensional.completeSpace`, `Submodule.HasOrthogonalProjection.ofCompleteSpace`, `Submodule.starProjection_norm_le`, `IsCompact.inter_iInter_nonempty`, `riesz_extension`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `Real.cosh_le_exp_half_sq`, `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Real.young_inequality_eq_iff_of_nonneg`, `Rat.castHom`) and the Tau Ceti names `Matrix.kroneckerPi`, `NumberField.FinitePlace.relativeAbsValue` and `localDegree` were opened at the pins. Neither library has Hölder's inequality for soft maxima, a far-end limit of a local price, a backing or a strip inequality; nor has any roadmap on main or at an open head (searched by object).

Filed text: 8 sections compared; departures: none

The filed additions are carried as 4.1 (both ends of the dilation limit, the three clauses as filed) and as the unit for ArithmeticTensorPrices (Hölder, filed for w, w′ > 0, stated for w, w′ ≥ 0 with the filed case and its equality clause inside it). The filed citations of Part V stand at 6.4(e), 7.3(iii) and 10.1. Beyond the filed text and reviewed here: 1.1–1.4 as sections, 2.1(a′), 2.3, 4.3, 4.4(iii), 5.1, the Checks, the Lean file.

### Declarations of `Suggested.lean`

| section (line) | standing context | declarations (kind) |
|---|---|---|
| Tariffs (81) | none; each declaration binds `{K} [Field K]` itself or through `variable (C : Tariff K)` | `Tariff` (structure), `Tariff.corr` (def), `Tariff.charge` (def), `Tariff.vecNorm` (def), `Tariff.opNorm` (def), `coldTariff` (def) |
| Layouts (139) | `{ι : Type*}` | `IsLayout` (def), `prodData` (def), `atomData` (def), `mapData` (def), `powData` (def), `IsLocalMatrix` (def), `IsBlockFamily` (def), `soft` (def), `PriceFn` (abbrev), `IsPrice` (structure) |
| Width (240) | none | `width` (def), `IsExactPrice` (structure) |
| ScoredPrices (269) | `{K : Type} [Field K] {ι X : Type}` | `IsSeparating` (def), `HasFiniteSupport` (def), `IsScore` (def), `IsBox` (def), `ClassTuple` (abbrev), `denseData` (def), `expand` (def), `viewPrice` (def), `scoredPriceReal` (def) |
| Volume (326) | `{K : Type} [Field K] {R X : Type}` | `Site` (abbrev), `Plane` (abbrev), `hub` (def), `cloud` (def), `hubData` (def), `hubPrice` (def), `volumePerRow` (def) |
| Generators (369) | `{K K' R D : Type}` in `Generator` | `Generator` (structure), `Generator.IsGenerator` (def), `Generator.IsFull` (def), `Generator.ConfinedTo` (def), `Generator.TiledBy` (def), `Generator.mapCoeff` (def), `Generator.rows` (def), `Generator.tmul` (def), `unit` (def), `stripRows` (def), `SatisfiesStrip` (def), `totalVolume` (def) |
| Laws (478) | `{K : Type} [Field K] {C : Tariff K}` in `Law` | `PriceSpace` (def), `IsValueMeasurable` (def), `Law` (structure), `Law.scored` (def), `Law.vol` (def), `Law.total` (def), `Law.IsExact` (def), `Law.TranslationInvariant` (def), `Law.IsGood` (def) |
| Places (Layer 3) (575) | `{K : Type} [Field K] [NumberField K]` | `placeAbv` (def), `weight` (def), `tensorNorm` (def), `CoeffField` (structure), `CoeffField.tariff` (def), `CoeffFamily` (abbrev), `CoeffFamily.DenseAtInfinity` (def), `CostsAtMost` (def), `IsCompatible` (structure), `IsThermalFamily` (structure), `exists_isExactPrice_forall_isThermalFamily` (theorem) |
| LocalPrices (Layer 4) (712) | `{A : Type} [Field A]` | `IsNonzero` (def), `pad` (def), `softMaxBits` (def), `IsIntegralRestriction` (def), `IsCoordBlockFamily` (def), `IsFlexiblePrice` (structure), `IsLocalPrice` (structure), `groupAlong` (def), `placeAlong` (def), `mapCoeff` (def), `IsLocalPrice.convexOn_dilate` (theorem), `IsLocalPrice.exists_nearLimit` (theorem), `IsLocalPrice.exists_farLimit` (theorem) |
| Reductions (Layer 4) (871) | `{K : Type}`; each declaration binds its own `[NormedField K] [IsUltrametricDist K]` or `[Field K]` | `integers` (abbrev), `residueField` (abbrev), `red` (def), `IsLowerReduction` (structure), `IsUpperReduction` (structure), `IsReductionAlong` (structure), `exists_isLowerReduction` (theorem), `exists_isUpperReduction` (theorem), `exists_isReductionAlong` (theorem) |
| Strip (Layer 5) (991) | `{K : Type} [Field K]` | `IsBacking` (structure), `HasBacking` (def), `satisfiesStrip_totalVolume_of_hasBacking` (theorem), `Law.isGood_of_hasBacking` (theorem), `Law.isGood_of_arch_eq_false` (theorem) |

The ten theorems, with the binders each carries in its own signature:

| theorem | binders beyond the section's | README | compared |
|---|---|---|---|
| `exists_isExactPrice_forall_isThermalFamily` | `E` with inner product, finite dimension, Borel; `1 ≤ finrank` | 3.1, first statement | same generality; same form as the Part III theorem for dim ≤ 2, without that bound |
| `IsLocalPrice.convexOn_dilate` | `E`, `v`, `F`, `IsLocalPrice v width F`, `S`, `T`, `IsNonzero T` | 4.1(i) | convex on `Set.Ici 0`, monotone quotient on `Set.Ioi 0`, bound Σ_s ‖s‖·log₂ dim; `v` stands for v^λ |
| `IsLocalPrice.exists_nearLimit` | the same, `R` commutative ring, `k` field, `ι`, `j`, `v(ι ρ) ≤ 1`, `j` surjective, `j ρ = 0 ↔ v(ι ρ) < 1` | 4.1(ii) | all three hypotheses on (R, ι, j) present; limit on real values, −∞ case separate |
| `IsLocalPrice.exists_farLimit` | `E`, `v`, `F` | 4.1(iii) | inequality with log₂ sup v(T_y) for nonzero T |
| `exists_isLowerReduction` | `[NormedField K] [IsUltrametricDist K]`, `C.arch = false`, `C.abv x = ‖x‖` | 4.4(i) | the norm hypothesis of the Check is present |
| `exists_isUpperReduction` | `[Field K]`, `C.arch = false` | 4.4(ii) | every field |
| `exists_isReductionAlong` | `[Field K]`, `C.arch = false`, `R`, `F`, `i`, `j`, three hypotheses | 4.4(iii) | as the README |
| `satisfiesStrip_totalVolume_of_hasBacking` | `C` any tariff, `IsPrice C width P`, `HasBacking C P`, `r` | 5.3 | every tariff, as the README |
| `Law.isGood_of_hasBacking` | `C`, `L`, backings on the support, `L.TranslationInvariant` | 5.4(d) | as the README |
| `Law.isGood_of_arch_eq_false` | `C`, `C.arch = false`, `L` | 5.4(e)(i) | every field, every law |

### The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 injection into the rows | bits per tick against rows | control + (T/H)·(P/J⁸ + 2k·(P/q)·(2dT + 1)); P/q = P·p^20/H and H = J^10, so the second term is (T·P/H)·2k·p^20·(2dT + 1)/J^10 < T·P/(H·J⁵) = E/(H·J⁵) as 2k·p^20·(2dT + 1) < J⁵ (dJ ≥ g·dp) | holds | none |
| 1.1 positions | width of a display + b + gates against E/J⁴ | < E/J⁵ + E/J⁶ + E/J⁵ < E/J⁴ | holds | none |
| 1.1 Checks | empty plan; plan with one command at bit 1 | M = 0; M(a, 1) = 1 with the flag, 2 without | hold | none |
| 1.2 strips | |Strips|·H | (P/q/T)·(T² − T²/r^1000)·q = P·T − P·T/r^1000 = E − E/r^1000 | holds | none |
| 1.2(i) | n = E − E/r^1000 − |Chip|·H | |Chip|·H = (E/J⁴)·(2·log₂(E/J⁴) + 4) ≈ E·2h/J⁴ with h = 2^(10000·M·S) and J⁴ = 2^(4S²), S ≥ 2500·M; sum with E/r^1000 below E/r^900 | holds | none |
| 1.2(iv) | k = 1 | ε = [ρ(−, 0) = ρ(+, 0)] = ret(ρ) | holds | none |
| 1.3(i) Check | b(v, l) = ¬b(v, l); b(v, l) = b(v, l + δ), δ of order 2 | 0 solutions; 2 per orbit | the Check holds | none |
| 1.3(ii) rows | 3·(2 + |R| + dH + bits of j + |Γ| + steps) | ≤ 9·(E/H)·s^360 + small < (E/H)·s^400 | holds | none |
| 1.3(ii) pin | exterior pairs against |R|·(H/q) | 2k·(P/q/T)·n_ex ≈ 2k·E/q, so |R| ≥ 2k·E/H is needed and (E/H)·s^360 allows it | consistent | none |
| 1.3 Check, bound on Γ | φ ≡ 1 | Σ_a Π_l 1 = 2^(H·|Γ|) against |coeff_g| ≤ 2^(6·E·s^400) | the Check holds | none |
| 1.4 exponents | e_m + e | |e_m| ≤ r³·E, |e| ≤ E·s^300, sum within ℤ(E·s^400) = the index range of a network | consistent | none |
| 1.5 step 6 | shift, then sum | r²·E + r³·E ≤ r⁵·E; 10·r·E + E/r^1000 ≤ r²·E; summands 2^(E/J⁶)·2^(2k·E/r^2000) ≤ 2^(E/r^1000); r·E < 10·r·E | holds; the library's Close.lean has the same three precisions | none |
| 1.5 step 7 | bound; payment | E·s^400 + r³·E + E/r^1000 ≤ E·s^500; 2k·E − E/r^100 + 8k·E/r^1000 ≤ 2k·E − E/r^500 | holds; rule (mix) at radius 1, poles at distance 1 from 0 | none |
| 1.5, k = 0 | no scale | the class holds vacuously | holds | none |
| 2.1(a′) | k = 0; k = 1 | Large_0 of everything; at k = 1 a scale exists | k ≥ 1 needed and asked | none |
| 2.2 Checks | ℝ⁰; x ↦ (x₁, 0); x ↦ (2x₁, 0) | zero price; 3·log₂ q; 2·|a − b| | hold | none |
| 2.3 step 1 | V the first axis; a = (0,0), b = (3,4); a = (0,1), b = (3,1) | 3 ≤ 5; 3 = 3 with neither point in V | the Check's "only on pairs of V" is false | R02 |
| 2.3 step 2 | without the bound D | pull-backs of c times a line flat along x₂: d((0,0),(0,1)) = c unbounded | the Check holds | none |
| 2.3 step 3 | ℚ → K′ | ArithmeticTensorPricesPartII §8.4(c) gives the same value at σ(x); wires have entries 0, 1 | holds | none |
| 3.1 | ℚ(√2); ℚ(i); d = 1 | completions dense, ℂ-family not; both families dense; first statement applies | holds | none |
| 4.1(i) | A = ℚ, |·|₃, T = diag(1, 3), distance 1 | quotient log₂(1 + 3^(−1/a)): 0.01770 at 1/4, 0.41504 at 1, 0.99210 at 100; limits 0 and 1; bound 1 | holds | none |
| 4.1(i) | S empty; a site of dimension 0 | constant function, bound 0; no nonzero tensor | holds | none |
| 4.1(ii) independence of the lift | T′ = T + U, v(ι U) < 1 | on n-th powers the sum bound gives n·L′ ≤ n·L + W(S)·log₂ 2, and conversely, so L′ = L in every dimension | holds on E | none |
| 4.1(ii) wrong datum | R = ℤ, j onto 𝔽₂, v = |·|₃ | rate of the scalar 3 is −log₂ 3/a → −∞ though j(3) = 1 | excluded by the hypothesis on j | none |
| 4.1(iii) | scalar 3; restrictions by matrices with entries of absolute value > 1 | F⁺(3T) = F⁺(T); rescale the matrices into O, the scalars vanish in the limit | a local price for the trivial absolute value | none |
| 4.3(ii) | far end with ker i ≠ ker j; near end | charge|i(ρ)|/a → 0 unless i(ρ) = 0, so a far-end datum has ker i = ker j; a near-end datum is a residue datum | the limit depends only on j∘T | none |
| 4.4 Check, norm hypothesis | ℚ, 3-adic norm, tariff of |·|₂, T = 2 | P↓(2̄) = 0 against P(2) = −λ·ln 2 | clause (1) fails; the hypothesis is in the Lean statement | none |
| 4.4(ii), (1′) | T = 0; T = c | 0 ≤ 0 on real values; λ·ln|c| ≤ 0 iff |c| ≤ 1 | holds | none |
| 5.1 Checks | ℝ, flag on; T = 3·e₁, T = (3, 4) | single entry λ·ln 3 for both norms; 5 against 4 | hold | none |
| 5.2(b)(i) | A = 0; one point, A = c | −∞ ≤ anything; equality | holds; ‖A‖_C ≤ ‖A‖_op at the maximum norm | none |
| 5.3 | G = [[1,0],[1,1]], H = diag(2, 3) | left ln 6 + ln 2 = ln 12; rows (2,0,0,0), (0,3,0,0), (2,0,2,0) of volume 12 | equality without the error | none |
| 5.3 | O, B or D empty; I ⊔ O empty; B ⊔ D empty | product rule with equality in the first three; 0 ≤ 0 in the last two | holds as typed (junk values included) | none |
| 5.3 tariff | ℝ, flag on | §6.2 is stated at full tariffs | uncovered dependency | R01 |
| 5.4 Check | r = 1, s = {(1, 0)} | w = 1, 3·c_C = 0 | holds | none |
| 5.4(e)(i) as typed | T = 0 in translation invariance; a law with any support | both sides sSup ∅ = 0; pointwise equal functions have equal averages | holds | none |
| 6.2 Checks | d = t = 1; ℚ(i); w ≡ 0 | 0.111572 ≤ 0.346574; coupons t/2 and −t + t²/d; difference quotient 0 | hold; in general (d/2)·ln(1 + 2^(−2t/d)) ≤ (d − t + t²/d)·(ln 2)/2 because (ln 2)²/4 ≤ (ln 2)/2 | none |
| 7.1, 7.2 Checks | one element, |c|_v ≤ 1; wire_0 | t·ln|c|_v ≤ 0; 0 ≤ 0 | hold | none |
| Hölder unit | c = c′ = (0,0); c = (1,0), c′ = (0,1); w = 0, w′ = 1; c = (0, −∞), c′ = (−∞, 0); empty family; w = w′ = 0 | 2 = 2; 3 < 3.169925; 2 < 2.584963; −∞ < 0; −∞ ≤ −∞; max(c + c′) ≤ max c + max c′ | holds, equality exactly at proportional vectors | none |
| Hölder unit, last clause | c = (1, 0), w = w′ = 1 | c′ = (1, 0) − log₂ 3, soft₁(c′) = 0, soft₂(c + c′) = log₂ 3 = soft₁(c) | holds | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorProductFormulaPartIV §1.1 | open head a9f7484 | yes | scales and their numbers |
| 1.1 | ArithmeticTensorProductFormulaPartIV §3.1 | open head a9f7484 | yes | encodings, Gates |
| 1.1 | ArithmeticTensorProductFormulaPartIV §3.3 | open head a9f7484 | yes | cost rules (1)–(11) |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.1 | open head a9f7484 | yes | pages, exteriors, scratches, fetch, slots, taggable workers |
| 1.1 | ArithmeticTensorProductFormulaPartIV §6.2 | open head a9f7484 | yes | commands, plans and their values |
| 1.1 | BooleanCircuitsAndBitArithmetic §3.2 | open head 9cb6560 | yes | sums over solutions are sums over inputs |
| 1.2 | ArithmeticTensorProductFormulaPartIV §1.1 | open head a9f7484 | yes | scales and their numbers |
| 1.2 | ArithmeticTensorProductFormulaPartIV §6.1 | open head a9f7484 | yes | pages, exteriors, scratches, fetch, slots, taggable workers |
| 1.2 | ArithmeticTensorProductFormulaPartIV §6.3 | open head a9f7484 | yes | lanes, unlanings, prepared networks, coeff_g |
| 1.2 | ArithmeticTensorProductFormulaPartIV §7.1 | open head a9f7484 | yes | partitions, fast functions |
| 1.2 | ArithmeticTensorProductFormulaPartIV §7.2 | open head a9f7484 | yes | socket and rail views, ret |
| 1.3 | BooleanCircuitsAndBitArithmetic §1.5 | open head 9cb6560 | yes | derivations over a basis |
| 1.3 | BooleanCircuitsAndBitArithmetic §3.1 | open head 9cb6560 | yes | one solution of the gate equations for each input |
| 1.3 | ArithmeticTensorProductFormulaPartIV §1.1 | open head a9f7484 | yes | scales and their numbers |
| 1.3 | ArithmeticTensorProductFormulaPartIV §3.1 | open head a9f7484 | yes | encodings, Gates |
| 1.3 | ArithmeticTensorProductFormulaPartIV §6.3 | open head a9f7484 | yes | lanes, unlanings, prepared networks, coeff_g |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.2 | open head a9f7484 | yes | sign sums (Checks), tagged functions |
| 1.4 | ArithmeticTensorProductFormulaPartIV §3.3 | open head a9f7484 | yes | cost rules (1)–(11) |
| 1.4 | ArithmeticTensorProductFormulaPartIV §4.2 | open head a9f7484 | yes | (ii)–(iv) stable sorting, forward fill, batched lookup |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.3 | open head a9f7484 | yes | lanes, unlanings, prepared networks, coeff_g |
| 1.4 | ArithmeticTensorProductFormulaPartIV §7.1 | open head a9f7484 | yes | partitions, fast functions |
| 1.4 | BooleanCircuitsAndBitArithmetic §8.3 | open head 9cb6560 | yes | the bitonic merge |
| 1.4 | BooleanCircuitsAndBitArithmetic §8.4 | open head 9cb6560 | yes | the bitonic sorting network |
| 1.4 | BooleanCircuitsAndBitArithmetic §10.1 | open head 9cb6560 | yes | batched lookup |
| 1.5 | ArithmeticTensorProductFormulaPartIV §1.1 | open head a9f7484 | yes | scales and their numbers |
| 1.5 | ArithmeticTensorProductFormulaPartIV §1.2 | open head a9f7484 | yes | Large_k, (i) conjunction, (ii) a scale exists for k ≥ 1 |
| 1.5 | ArithmeticTensorProductFormulaPartIV §2.1 | open head a9f7484 | yes | z-closeness, (i)–(vii) |
| 1.5 | ArithmeticTensorProductFormulaPartIV §5.1 | open head a9f7484 | yes | Paid, eight rules, (i) |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.4 | open head a9f7484 | yes | Feedback |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.2 | open head a9f7484 | yes | socket and rail views, ret |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.3 | open head a9f7484 | yes | Speed |
| 1.5 | ArithmeticTensorProductFormulaPartIV §7.4 | open head a9f7484 | yes | Trip |
| 1.5 | ArithmeticTensorProductFormulaPartIV §8.1 | open head a9f7484 | yes | the classes (F), (S), (D), (B) |
| 2.1 | ArithmeticTensorProductFormulaPartIII §2.1 | open head 23a8442 | yes | flats, (F_E), (F_d), (i) pull-backs along distance-preserving maps |
| 2.1 | ArithmeticTensorProductFormulaPartIV §1.2 | open head a9f7484 | yes | Large_k, (i) conjunction, (ii) a scale exists for k ≥ 1 |
| 2.1 | ArithmeticTensorProductFormulaPartIV §8.1 | open head a9f7484 | yes | the classes (F), (S), (D), (B) |
| 2.2 | ArithmeticTensorProductFormulaPartIII §2.1 | open head 23a8442 | yes | flats, (F_E), (F_d), (i) pull-backs along distance-preserving maps |
| 2.2 | ArithmeticTensorProductFormulaPartIII §7.2 | open head 23a8442 | yes | (b) an anchor from (F_E), dim E ≥ 1 |
| 2.2 | ArithmeticTensorProductFormulaPartIII §14.1 | open head 23a8442 | yes | thermal families from an anchor, families dense at infinity |
| 2.2 | ArithmeticTensorPricesPartII §8.4 | open head 571f6d5 | yes | dual-test prices; (a) laws, (c) compactness for every D on any S, change of field along K → K′, (d) the plane in characteristic 0 |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.4 | open head 031ad26 | yes | the inputs (a_m), (c_m), (d_m), (e_m) |
| 2.2 | ArithmeticTensorProductFormulaPartIV §1.2 | open head a9f7484 | yes | Large_k, (i) conjunction, (ii) a scale exists for k ≥ 1 |
| 2.2 | ArithmeticTensorProductFormulaPartIV §8.1 | open head a9f7484 | yes | the classes (F), (S), (D), (B) |
| 2.2 | ArithmeticTensorProductFormulaPartIV §9.4 | open head a9f7484 | yes | Deploy at every scale; the deployment class |
| 2.2 | ArithmeticTensorProductFormulaPartIV §10.4 | open head a9f7484 | yes | the stamp class holds |
| 2.2 | ArithmeticTensorProductFormulaPartV 6.4 | no README on main, at an open head or in this checkout | not checked | cited without a sign; see "For the human reviewers" |
| 2.2 | ArithmeticTensorProductFormulaPartV 7.3 | no README on main, at an open head or in this checkout | not checked | cited without a sign; see "For the human reviewers" |
| 2.2 | ArithmeticTensorProductFormulaPartV 10.1 | no README on main, at an open head or in this checkout | not checked | cited without a sign; see "For the human reviewers" |
| 2.2 | ArithmeticTensorProductFormulaPartVI §3.8 | open head 29c6cc1 | yes | (f) the strategy class |
| 2.2 | ArithmeticTensorProductFormulaPartVI §7.4 | open head 29c6cc1 | yes | (iv′) strategies for 𝒞_ℚ under the mesh hypothesis |
| 2.2 | ArithmeticTensorProductFormulaPartVII §11.1 | open head bb06fbe | yes | (i) the feedback class from the strategy, stamp and deployment classes, k ≥ 1 |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §14.2 | open head e7bb34d | yes | (c) the speed class, k ≥ 2, given the box class |
| 2.3 | ArithmeticTensorProductFormulaPartIII §2.1 | open head 23a8442 | yes | flats, (F_E), (F_d), (i) pull-backs along distance-preserving maps |
| 2.3 | ArithmeticTensorPricesPartII §8.4 | open head 571f6d5 | yes | dual-test prices; (a) laws, (c) compactness for every D on any S, change of field along K → K′, (d) the plane in characteristic 0 |
| 2.3 | PlanarPricesInPositiveCharacteristic §1.2 | open head 031ad26 | yes | API: pull-backs and multiples along any map of sites |
| 3.1 | ArithmeticTensorProductFormulaPartIII §1.1 | open head 23a8442 | yes | coefficient fields, C_t, the three families, density at infinity |
| 3.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families, clause 6 the product inequality; (e) (AP), (BAP) |
| 3.1 | ArithmeticTensorProductFormulaPartIII §15.1 | open head 23a8442 | yes | (a) given (F_E), dim E ≥ 1, every number field |
| 3.1 | ArithmeticTensorProductFormulaPartIII §15.2 | open head 23a8442 | yes | (b), (c) (AP) and (BAP) given flats, dimension by dimension |
| 4.1 | ArithmeticTensorProductFormula §1.3 | open head f8019b2 | yes | w = V₁, pair values ‖a − b‖, homogeneity |
| 4.1 | ArithmeticTensorPrices §8.1 | main | yes | soft maxima, bounds, shift, homogeneity |
| 4.1 | ArithmeticTensorPrices §8.4 | main | yes | width functions, local prices |
| 4.1 | ArithmeticTensorPrices §9.1 | main | yes | value with all legs at one site, entry bound |
| 4.1 | ArithmeticTensorPrices §9.2 | main | yes | (a) sum bound, (c) moving a leg |
| 4.1 | ArithmeticTensorPricesPartII §1.1 | open head 571f6d5 | yes | joint convexity; API on a normed space with pair values ‖a − b‖ |
| 4.1 | ArithmeticTensorPricesPartII §1.2 | open head 571f6d5 | yes | (a) translation invariance on such a space |
| 4.1 | ArithmeticTensorPricesPartII §1.3 | open head 571f6d5 | yes | the near end on ℝ², residue data (R, ι, j) |
| 4.2 | ArithmeticTensorProductFormula §2.1 | open head f8019b2 | yes | tariffs, c_C, charge, the two norms, full and cold tariffs |
| 4.2 | ArithmeticTensorProductFormula §2.3 | open head f8019b2 | yes | prices with laws (1)–(6), exact prices |
| 4.2 | ArithmeticTensorProductFormula §3.3 | open head f8019b2 | yes | scored prices |
| 4.2 | ArithmeticTensorProductFormula §5.1 | open head f8019b2 | yes | generators, full, confined, the operations, the collapse |
| 4.2 | ArithmeticTensorProductFormula §5.3 | open head f8019b2 | yes | hub prices, v_P, t_P |
| 4.2 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | (c) laws, exact laws, tilings, the unit, good laws with the strip inequality |
| 4.3 | ArithmeticTensorProductFormula §2.3 | open head f8019b2 | yes | prices with laws (1)–(6), exact prices |
| 4.3 | ArithmeticTensorProductFormula §2.4 | open head f8019b2 | yes | P/ln 2 is a local price for |·|^λ at a nonarchimedean tariff |
| 4.3 | ArithmeticTensorProductFormula §4.1 | open head f8019b2 | yes | (b) constants, atoms, single entries; stated at full tariffs |
| 4.3 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation, (h) convexity and translation at nonarchimedean tariffs |
| 4.3 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | (c) laws, exact laws, tilings, the unit, good laws with the strip inequality |
| 4.3 | ArithmeticTensorPrices §8.1 | main | yes | soft maxima, bounds, shift, homogeneity |
| 4.4 | ArithmeticTensorProductFormula §3.3 | open head f8019b2 | yes | scored prices |
| 4.4 | ArithmeticTensorProductFormula §4.2 | open head f8019b2 | yes | (d), (e); stated at full tariffs |
| 4.4 | ArithmeticTensorProductFormula §5.3 | open head f8019b2 | yes | hub prices, v_P, t_P |
| 4.4 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | (c) laws, exact laws, tilings, the unit, good laws with the strip inequality |
| 4.4 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | (a)–(c); stated at full tariffs |
| 5.1 | ArithmeticTensorProductFormula §4.1 | open head f8019b2 | yes | at full tariffs; 5.1 is the statement that the listed clauses hold at every tariff |
| 5.1 | ArithmeticTensorProductFormula §4.2 | open head f8019b2 | yes | as above |
| 5.1 | ArithmeticTensorProductFormula §4.3 | open head f8019b2 | yes | as above |
| 5.1 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation, (h) convexity and translation at nonarchimedean tariffs |
| 5.1 | ArithmeticTensorProductFormula §4.5 | open head f8019b2 | yes | as above |
| 5.1 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | as above |
| 5.2 | ArithmeticTensorProductFormula §2.3 | open head f8019b2 | yes | prices with laws (1)–(6), exact prices |
| 5.2 | ArithmeticTensorProductFormula §3.2 | open head f8019b2 | yes | scores, boxes, expansions |
| 5.2 | ArithmeticTensorProductFormula §4.2 | open head f8019b2 | yes | (d), (e); stated at full tariffs |
| 5.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head 23a8442 | yes | coefficient fields, C_t, the three families, density at infinity |
| 5.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head 23a8442 | yes | (b) costs, (c) compatible prices |
| 5.3 | ArithmeticTensorProductFormula §3.3 | open head f8019b2 | yes | scored prices |
| 5.3 | ArithmeticTensorProductFormula §4.3 | open head f8019b2 | in part | the first two clauses at every tariff by 5.1; the third only at full tariffs (R01) |
| 5.3 | ArithmeticTensorProductFormula §5.1 | open head f8019b2 | yes | generators, full, confined, the operations, the collapse |
| 5.3 | ArithmeticTensorProductFormula §5.2 | open head f8019b2 | yes | tagged sums |
| 5.3 | ArithmeticTensorProductFormula §5.3 | open head f8019b2 | yes | hub prices, v_P, t_P |
| 5.3 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | (c) laws, exact laws, tilings, the unit, good laws with the strip inequality |
| 5.3 | ArithmeticTensorProductFormula §6.2 | open head f8019b2 | no | 5.3 is stated at every tariff; this section holds at full tariffs and 5.1 does not extend it (R01) |
| 5.3 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | (a)–(c); stated at full tariffs |
| 5.3 | ArithmeticTensorPrices §8.1 | main | yes | soft maxima, bounds, shift, homogeneity |
| 5.3 | ArithmeticTensorPrices Layer 8 (the added Hölder section) | the unit `additions/holder-inequality-for-soft-maxima.md`, id 8.6 | yes | inequality, equality case and normalised family recomputed |
| 5.3 | OnlineConvexOptimization §3.2 | main | yes | the Gibbs variational formula on the simplex (Hedge minimises entropy plus linear loss) |
| 5.4 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation, (h) convexity and translation at nonarchimedean tariffs |
| 5.4 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | (c) laws, exact laws, tilings, the unit, good laws with the strip inequality |
| 5.4 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | (a)–(c); stated at full tariffs |
| 6.1 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | (c) laws, exact laws, tilings, the unit, good laws with the strip inequality |
| 6.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families, clause 6 the product inequality; (e) (AP), (BAP) |
| 6.2 | ArithmeticTensorProductFormula §1.3 | open head f8019b2 | yes | w = V₁, pair values ‖a − b‖, homogeneity |
| 6.2 | ArithmeticTensorProductFormula §3.3 | open head f8019b2 | yes | scored prices |
| 6.2 | ArithmeticTensorProductFormula §4.3 | open head f8019b2 | yes | (f), three clauses; stated at full tariffs |
| 6.2 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation, (h) convexity and translation at nonarchimedean tariffs |
| 6.2 | ArithmeticTensorProductFormula §4.5 | open head f8019b2 | yes | (i) boundedness, (j) local matrices; stated at full tariffs |
| 6.2 | ArithmeticTensorProductFormula §5.3 | open head f8019b2 | yes | hub prices, v_P, t_P |
| 6.2 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | (c) laws, exact laws, tilings, the unit, good laws with the strip inequality |
| 6.2 | ArithmeticTensorProductFormula §6.2 | open head f8019b2 | yes | rules (1)–(5) of comparison; stated at full tariffs |
| 6.2 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | (a)–(c); stated at full tariffs |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head 23a8442 | yes | coefficient fields, C_t, the three families, density at infinity |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head 23a8442 | yes | (b) costs, (c) compatible prices |
| 6.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families, clause 6 the product inequality; (e) (AP), (BAP) |
| 6.2 | ArithmeticTensorPrices §2.2 | main | yes | Σ_(w|v) n_w·log₂|x|_w = n_v·log₂|x|_v |
| 6.2 | LargeDeviations §6.1 | main | yes | method of types on a finite alphabet; the count of types, at most (n + 2)^|α|, stands in its proof route |
| 6.2 | BooleanFunctionAnalysis §1.1 | main | yes | Walsh characters |
| 7.1 | ArithmeticTensorProductFormula §3.3 | open head f8019b2 | yes | scored prices |
| 7.1 | ArithmeticTensorProductFormula §5.1 | open head f8019b2 | yes | generators, full, confined, the operations, the collapse |
| 7.1 | ArithmeticTensorProductFormula §5.3 | open head f8019b2 | yes | hub prices, v_P, t_P |
| 7.1 | ArithmeticTensorProductFormula §5.4 | open head f8019b2 | yes | (c) laws, exact laws, tilings, the unit, good laws with the strip inequality |
| 7.1 | ArithmeticTensorProductFormulaPartIII §1.1 | open head 23a8442 | yes | coefficient fields, C_t, the three families, density at infinity |
| 7.1 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families, clause 6 the product inequality; (e) (AP), (BAP) |
| 7.2 | ArithmeticTensorProductFormula §7.3 | open head f8019b2 | yes | (g)–(l), with the collapse bound (j) |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.1 | open head 23a8442 | yes | coefficient fields, C_t, the three families, density at infinity |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.2 | open head 23a8442 | yes | (b) costs, (c) compatible prices |
| 7.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families, clause 6 the product inequality; (e) (AP), (BAP) |
| 7.3 | ArithmeticTensorProductFormula §1.3 | open head f8019b2 | yes | w = V₁, pair values ‖a − b‖, homogeneity |
| 7.3 | ArithmeticTensorProductFormula §4.1 | open head f8019b2 | yes | (b) constants, atoms, single entries; stated at full tariffs |
| 7.3 | ArithmeticTensorProductFormula §4.2 | open head f8019b2 | yes | (d), (e); stated at full tariffs |
| 7.3 | ArithmeticTensorProductFormula §4.3 | open head f8019b2 | yes | (f), three clauses; stated at full tariffs |
| 7.3 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation, (h) convexity and translation at nonarchimedean tariffs |
| 7.3 | ArithmeticTensorProductFormula §4.5 | open head f8019b2 | yes | (i) boundedness, (j) local matrices; stated at full tariffs |
| 7.3 | ArithmeticTensorProductFormula §4.6 | open head f8019b2 | yes | (m) the scored price as a limit |
| 7.3 | ArithmeticTensorProductFormula §6.2 | open head f8019b2 | yes | rules (1)–(5) of comparison; stated at full tariffs |
| 7.3 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | yes | (a)–(c); stated at full tariffs |
| 7.3 | ArithmeticTensorProductFormula §7.2 | open head f8019b2 | yes | (d)–(f) |
| 7.3 | ArithmeticTensorProductFormula §7.3 | open head f8019b2 | yes | (g)–(l), with the collapse bound (j) |
| 7.3 | ArithmeticTensorProductFormula §7.4 | open head f8019b2 | yes | (m) |
| 7.3 | ArithmeticTensorProductFormula §7.5 | open head f8019b2 | yes | (k) |
| 7.3 | ArithmeticTensorProductFormula §8.1 | open head f8019b2 | yes | fees of products and wires |
| 7.3 | ArithmeticTensorProductFormula §8.2 | open head f8019b2 | yes | fees of partitions |
| 8.2 | ArithmeticTensorProductFormula §2.2 | open head f8019b2 | yes | layouts, local matrices |
| 8.2 | ArithmeticTensorProductFormula §2.3 | open head f8019b2 | yes | prices with laws (1)–(6), exact prices |
| 8.2 | ArithmeticTensorProductFormula §4.3 | open head f8019b2 | yes | (f), three clauses; stated at full tariffs |
| 8.2 | ArithmeticTensorProductFormula §4.4 | open head f8019b2 | yes | (g) relocation, (h) convexity and translation at nonarchimedean tariffs |
| 8.2 | ArithmeticTensorProductFormulaPartIII §1.3 | open head 23a8442 | yes | (d) thermal families, clause 6 the product inequality; (e) (AP), (BAP) |
| 8.3 | ArithmeticTensorProductFormulaPartIII §16.1 | open head 23a8442 | yes | ACT Theorem A.1 compared |
| 8.3 | ArithmeticTensorProductFormulaPartIII §16.2 | open head 23a8442 | yes | OAI26RHE Theorem 3.27 compared |

### Sources

Locators verified in the texts (20): ATG Definition 5.1 (p. 12; ATG line 577), Proposition 5.7 (p. 15; line 740), Theorem 5.8 and Corollary 5.9 (p. 16; lines 768, 777), Corollary 8.5 (p. 33; line 1669), Section 9 (p. 34; line 1688), Section 15.4 (pp. 72–73; lines 3647–3701); OAI26RHE Definition 3.1 (p. 113; line 5703), Theorem 3.5 (p. 114; line 5738), Definition 3.22 (p. 121; line 6162), Theorem 3.27 and Definition 3.28 (p. 125; lines 6342, 6369), Section 3.2.1.2 (p. 126; line 6400), Section 3.2.2 (p. 141; line 7204), Definition 3.53 (p. 175; line 9015), Section 3.10 (p. 301; line 15368), Definition 3.151 and Lemma 3.152 (p. 304; lines 15491, 15506), Section 4.47 (p. 462; line 23592); ACT Theorem A.1 (p. 6; line 283); OAI26lib Fl/Diag/Close.lean, whose twelve named declarations are all there and whose proof of `diagonal` has the steps of 1.5 in the same order with the same constants. What 8.1, 8.2 and 8.4 report of the manuscripts agrees with the texts at these places.

Source independence: 12 passages compared with 4 sources (the module docstring and the proof of Close.lean against Layer 1 and 1.5; ATG Theorem 5.8, Corollary 5.9, Section 9 and Section 15.4 against 8.1; OAI26RHE Theorem 3.5, Definitions 3.22 and 3.28 and Section 3.2.2 against 8.1, 8.2 and 8.4; ACT Theorem A.1 against 8.3), none copied; longest shared run 8 words ("jointly convex in the positions of the legs"), in the attributed report of Theorem 3.5; largest share OAI26lib, 21 of 26 locator lines; contents compared with ATG (its parts and sections), independent; the file tree of OAI26lib has no order of chapters, and the order of Layers 1 to 7 is forced by the needs 2.2 → 1.5, 3.1 → 2.2, 5.2 → 4.3, 6.1 → 5.1 and 7.2 → 3.1, 5.4, 6.2.

Research link: Layers 1–2 close the induction on the dimension of a flat that OpenAI, *Arithmetic tensor geometry* (2026), Theorem 5.8, states for modular spectral flats; Layer 3 is the counterpart of Theorem 3.5 of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026). Both are unrefereed preprints; rests on the README and those texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the OpenAI collection's library (openai/math at 25d68c0, files opened; manuscripts unrefereed) carries 1.5, 2.2(c), 3.1, 4.4, 5.4 and 7.2. Field: mathematics. Authors: OpenAI, no match with the pull request's author.

The Scope line is carried as the last review of this roadmap wrote it; in this pass the one library file opened was Flats/Diag/Close.lean, which carries 1.5 (see "Not verifiable").

## Not verifiable

- ArithmeticTensorProductFormulaPartV §§6.4(e), 7.3(iii) and 10.1, on which 2.2(c) rests for the classes (F), (S) and (B): that roadmap has no README on main, at an open head or in this checkout, so neither the sections nor their hypotheses could be opened. The last repair report reads them at the head of a board design; I could not.
- The library files other than Flats/Diag/Close.lean (the definitions of 1.1–1.4, the classes of 2.1, the terms of 2.2, T/Cool, T/Backing, T/Strip, T/Bridge, T/System): only Close.lean is among the texts held for this pass. The statuses T2 and the declaration names of those files were not checked; the filed text gives them, and they are carried as filed.
- The claim of 5.1 that none of the listed library files has a hypothesis of a full tariff, and the counterpart for ArithmeticTensorProductFormula §6.2 that R01 asks for: same reason.
- The route of 5.3 and of 6.2 below their statements (outlines of the library's steps): the arithmetic of the Checks and the boundary cases were computed; the steps were not.

## Source issues

- none

## For the human reviewers

- Sequencing: 2.2(c), the headline on flats, uses ArithmeticTensorProductFormulaPartV §§6.4(e), 7.3(iii) and 10.1. Part V is a design on the board, in no merge order; the README cites it without a sign (lines 219, 260), so neither check reads that edge.
- Own corollaries: 2.3 (flats on every real inner product space, over every field of characteristic 0) and the form of 3.1 for every number field have no declaration in the library (README lines 244, 270); the nearest printed form of 2.3 is ATG Corollary 5.9 (p. 16).
- Licence: the four sources are in one repository under Apache-2.0 with an unfilled copyright line; the library files carry no header (the filed text says so). The Lean file here restates no declaration of that library by name.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5c297953349127de96492542e9b119955aec4e0e", "job": "RT-ArithmeticTensorProductFormulaPartIX~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->

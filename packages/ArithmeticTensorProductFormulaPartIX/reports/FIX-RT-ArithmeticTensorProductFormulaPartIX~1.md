# FIX-RT-ArithmeticTensorProductFormulaPartIX~1

Repair of red-team round 1. Pass a and pass b are both of head 5c29795. Three findings: two P2 findings on one defect, merged into one section below, and one P2 finding on a Check of 2.3. Every small correction and format note also has a section. Files changed: `packages/ArithmeticTensorProductFormulaPartIX/README.md` and `packages/ArithmeticTensorProductFormulaPartIX/Suggested.lean` (one docstring only). `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## RT-ArithmeticTensorProductFormulaPartIX~1a/F01, RT-ArithmeticTensorProductFormulaPartIX~1b/F01 (P2) — applied differently

Old: 5.3 cited ArithmeticTensorProductFormula §6.2; 5.1 lacked boxes, reindexing, copies and labels. New: §6.2 leaves 5.3's *Needs:*, the Layer 5 Dependencies and the contract's "(5.3". 5.1 adds §4.1(a), §4.1(c), §4.2(d), copies (§4.3(f)) and §7.2(d), each with its reason, and cites §7.2. 5.3 cites §7.2; step 3 says "by labels and determinants (5.1)".

Evidence, from the collection's library at 25d68c0, read as text:
- **The strip is proved at every tariff.** T/Strip/Corner.lean `backed` and T/Strip.lean `mean_bound` and `Law.good_of_backing` take `{C : Tariff K}` with no fullness instance anywhere in scope. Nothing beneath them can therefore use one.
- **No comparison rule is used.** I read all 25 files of the strip's chain: T/Strip.lean; Strip/Corner, Complement, Intermediate, Sectors, Separate, Input, Cargo, Teleport, Envelope, Square, Reverse, Archipelago and Soft; Middle/Copy, Anti and Path; Backing/Defs, Score and Make; Volume/Market, Broadcast, Gibbs, Frame, Determinant, Mean and Partition.
  - None of them names `Gets` or any lemma of the comparison calculus.
  - The only `Gets` lemmas in the import closure are Volume/Law.lean `v_get`, `t_get` and Transport.lean `band_get`, and no file of the chain calls them.
  - The library's comparison interface, GetsAPI.lean `GetsRules`, asks `[C.Full]` in every field. Part I §6.2 states its rules in that form.
- **What the route does use.** All of the following are fullness-free in their files:
  - single entries, `sc_single`;
  - reindexing, `sc_congr`, `sc_match`, `sc_embed`, `sc_iso` (Score/Reindex.lean);
  - boxes and faces, `sc_box` (Soft.lean, Separate.lean) and `sc_face`;
  - copies, `ghz_score` (Score/Direct.lean:119), in Soft, Copy, Frame, Sectors and Broadcast;
  - the direct-sum law, `sc_direct`;
  - local matrices, `sc_slot`, `sc_pass`, `sc_mv`;
  - labels, Partition.lean `t_split`, used by Frame.lean `frame_total`, which Square.lean `quote_upper` uses for step 3;
  - determinants, `t_left`;
  - `total_bnd`, `net_lim`, `net_ge`, `t_product`, `t_iso`, `t_rows`.
  Fullness enters the library's norms only at Norm/Kron.lean `exists_norming`, which needs `[C.Full]`. No file of the chain uses it.
- **Why the suggested repairs were not taken.** Pass a asked to cite §4.3 in 5.3 as its first two clauses only, but the route uses copies, the third clause. Restricting 5.3, 5.4(d) and the two Lean theorems to full tariffs, as pass b offered, would depart from filed §5(c), "Let C be a tariff on a field K", which is true at every tariff.
- **The added rules hold at every tariff without the atom lower bound.** Copies: the members T_x·e_x form a block family on u, so law (5) and single entries give soft_(W(u)+c_C)(λ·ln|T_x| + s(x)). Faces and boxes: the members of the supremum compare one by one, as `sc_face` does through `le_of_cuts`. Labels: `t_split` rests on the direct-sum law and the sum bound at the hub (Partition.lean `reserve_gap`).

Other places with the same pattern: the Conventions bullet "Full tariffs" and the route sentence after 5.3 stay true as written. The sentence after 5.3 now also says that no rule of comparison is used. 5.4, 6.1, 6.2, 7.1–7.3 and 8.2 were checked: 6.2 and 7.3 keep §6.2, because every tariff of the extended family is full; 5.4 and 6.1 use only rules in 5.1's list. The 5.1 Check "Single entries at every tariff" said that the atom formula "is the clause that needs fullness". Copies at u = {a} are the atom formula, so that clause was replaced by a computed Check (see the adversarial pass).

## RT-ArithmeticTensorProductFormulaPartIX~1a/F02 (P2) — applied

2.3, Check "The projection inequality". Old: "with equality only on pairs of V". New: "Equality holds exactly when a − b ∈ V, in particular on the pairs of V: a = (0, 1) and b = (3, 1) lie outside V and give 3 = 3."

Route step 1 ("with equality on V ⊇ F") was already correct, so no other place needed the change.

## RT-ArithmeticTensorProductFormulaPartIX~1a/C01, RT-ArithmeticTensorProductFormulaPartIX~1b/N01 (small correction, format note) — no change needed

No edit. Both are the brief's remark on two adders of one id: the second to merge renumbers its addition and its citations. On main, Layer 8 of ArithmeticTensorPrices ends at 8.5, so the unit must carry 8.6.

The *Needs:* line of 5.3 names the section by layer and title, and §8.6 appears only in route step 1, the Layer 5 Dependencies, the Conventions and the contracts. The port rewrites those.

## RT-ArithmeticTensorProductFormulaPartIX~1a/C02, RT-ArithmeticTensorProductFormulaPartIX~1b/C01 (small correction) — applied differently

In the third Downstream-consumers bullet, the claim stays and its chain is now cited. GaussianModelsFromPlanarPrices §3.1(a) reads E-flats as ln 2 times price systems on E with the distance of E. PlanarPricesInPositiveCharacteristic §1.2(b) turns a dual-test price into a price system on (sites, d_p). "Through these, 2.3 gives E-flats …".

Pass b could not read that consumer. Its design README, §3.1(a), states the reading, so the claim is supported and is not dropped.

## RT-ArithmeticTensorProductFormulaPartIX~1a/C03, RT-ArithmeticTensorProductFormulaPartIX~1b/N02 (small correction, format note) — applied

6.2 step 4. Old: "the types being few (LargeDeviations §6.1)". New: "the types being few (a type is a vector of |I| counts between 0 and n, so there are at most (n + 1)^|I| of them)". LargeDeviations §6.1 is now cited for the type-class bound, through which the hypothesis on w bounds the words of a type.

The contract for LargeDeviations §6.1 now names that bound. Pass b's other point, in the 4.1 Check, is applied: "two sites at distance 1, one of them the origin", with the bound Σ_i ‖x_i‖·log₂ q_i = 0·log₂ 2 + 1·log₂ 2 = 1.

## RT-ArithmeticTensorProductFormulaPartIX~1a/N01 (format note) — applied

*Needs:* additions, mirrored in the Layer Dependencies:
- 1.4 and 1.5: ArithmeticTensorProductFormulaPartIV §§6.1 and 6.2;
- 4.2: ArithmeticTensorProductFormula §§3.1 and 3.2;
- 8.1: ArithmeticTensorProductFormulaPartIV §5.2 and ArithmeticTensorPricesPartII §8.4.

Contracts: Part IV gains a §5.2 entry (8.1), and the ArithmeticTensorPricesPartII §8.4 entry names 8.1. The section check gives 0 findings and the dependency check 0 problems, with no cycle.

## RT-ArithmeticTensorProductFormulaPartIX~1a/N02 (format note) — applied in part

The `Suggested.lean` docstring of `SatisfiesStrip` is rewrapped, and every line is now at most 100 characters. Its text is unchanged in meaning.

Not applied: the *Needs:* line of 5.3 keeps "ArithmeticTensorPrices Layer 8 (Hölder's inequality …)". With §8.6 there, the section check reads ArithmeticTensorPrices on main, where 8.6 does not exist: `UNRESOLVED … ArithmeticTensorPrices §8.6: not in the README` (FIX-PKG~2, C02). The note itself says "after the port".

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.1, §4.1(a) at every tariff | ℝ with the flag on; T = 0; T = e₁ with s = (2, 0) | −∞ at T = 0; a box at entry 1 gives at least λ·ln 1 + 2 = 2 > −∞ | holds | listed |
| 5.1, copies at every tariff | ℝ with the flag on, u = {a}, T = (3, 4), s = 0; u = {a, b} at distance 2, T = (1, 1), λ = 1 | (λ/2)·ln 25 = λ·ln 5; soft_2.5(0, 0) = 2.5·ln 2 ≈ 1.7329, against 2·ln 2 ≈ 1.3863 without c_C | holds; the wrong width is excluded | listed; new Check |
| 5.1, §4.2(d) | B = ∅; B = X; face with w ≡ 0 | −∞ ≤ P; equality; equality | holds | listed |
| 5.1, §4.1(c) | the identity map; a permutation e of X | P(V, s; T) unchanged in both (`marks_reindex`, `sc_reindex`) | holds | listed |
| 5.1, §7.2(d) | \|I\| = 1; R = ∅ | bound 0 with t(g) = t(g); 0 ≤ 0 | holds; the library's constant \|R\|·unit·ln\|I\| is below Part I's 10·\|R\|·unit·ln\|I\| | listed |
| 5.3 without §6.2 | the seven route steps; the 25 library files | no step takes g ← h (c); `Gets` occurs in no file of the chain | holds | §6.2 dropped |
| 5.3 step 3 | square h, s = {(1, 0)}, k = 1 | `quote_upper` = `frame_total` (`t_split`) + `t_left` | uses labels and determinants | cited |
| 5.1 Check "A tariff that is not full" | wire_a at ℝ, R = {1, 2}, J = 100, r‖a‖ = 1 | hub price (√10001 + 1/2)·ln 2; volume 0 | unchanged, holds | none |
| 2.3 Check | V the first axis: (0, 0), (3, 4); (0, 1), (3, 1); Pythagoras ‖x‖² = ‖π_V x‖² + ‖x − π_V x‖² | 3 < 5; 3 = 3 outside V; equality iff x ∈ V | holds | reworded |
| 4.1 Check, the bound | x₁ = 0, ‖x₂‖ = 1; x = ±e/2; x = 5e, 6e | 1; 1; 11 | the origin fixes the value 1 | reworded |
| 4.1 Check, the quotient | a = 1/4, 1, 100 | log₂(82/81) = 0.017703; log₂(4/3) = 0.415037; log₂(1 + 3^(−0.01)) = 0.992099 | unchanged, below 1 | none |
| 6.2 step 4, count of types | \|I\| = 2, n = 3; \|I\| = 1; \|I\| = 0, n ≥ 1 | 4 ≤ 16; 1 ≤ n + 1; 0 ≤ 1 | holds | reworded |
| 6.2 step 4, words of a type | q(x) = e^(−w(b(x)))/Z with Z ≤ \|R\| | \|class\|·Π q^(nν) ≤ 1 gives \|class\| ≤ \|R\|^n·e^(n⟨ν, w∘b⟩) | holds | cited as the type-class bound |
| E-flat chain | 2.3 over K′ of characteristic 0 | d_p = ‖a − b‖ a metric; GaussianModelsFromPlanarPrices §3.1(a) over every field | holds | cited |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.1 | open head a9f7484 | yes | pages, exteriors, scratches, addresses, fetch |
| 1.4 | ArithmeticTensorProductFormulaPartIV §6.2 | open head a9f7484 | yes | commands and their values |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.1 | open head a9f7484 | yes | as above |
| 1.5 | ArithmeticTensorProductFormulaPartIV §6.2 | open head a9f7484 | yes | plans, p(w, x), exponent range ℤ(e_cmd) |
| 4.2 | ArithmeticTensorProductFormula §3.1 | open head f8019b2 | yes | views, separation, support |
| 4.2 | ArithmeticTensorProductFormula §3.2 | open head f8019b2 | yes | scores |
| 5.1 | ArithmeticTensorProductFormula §§4.1–4.5 | open head f8019b2 | at full tariffs; 5.1 is the statement at every tariff | (a)–(c), (d)–(e), (f) three clauses, (g), (i), (j) |
| 5.1 | ArithmeticTensorProductFormula §7.1 | open head f8019b2 | as above | (a)–(c) |
| 5.1 | ArithmeticTensorProductFormula §7.2 | open head f8019b2 | as above | (d) labels |
| 5.3 | ArithmeticTensorProductFormula §§3.3, 4.3, 5.1–5.4 | open head f8019b2 | yes; §4.3 at every tariff through 5.1 | definitions; the three clauses of (f) |
| 5.3 | ArithmeticTensorProductFormula §§7.1, 7.2 | open head f8019b2 | yes, through 5.1 | product rule, determinants, labels |
| 5.3 | ArithmeticTensorPrices §8.1; Layer 8 (the added §8.6) | main; the unit of this package | yes | soft maxima; Hölder |
| 5.3 | OnlineConvexOptimization §3.2 | main | yes | Gibbs bounds |
| 6.2 | LargeDeviations §6.1 | main | yes | bound for the probability of a type class |
| 8.1 | ArithmeticTensorProductFormulaPartIV §5.2 | open head a9f7484 | yes | (ii) soundness against every exact price |
| 8.1 | ArithmeticTensorPricesPartII §8.4 | open head 571f6d5 | yes | dual-test prices, (d) the plane |

## Checks

- **Elaboration.** `lake env lean packages/ArithmeticTensorProductFormulaPartIX/Suggested.lean` exited 0 in 16 s, with ten `declaration uses 'sorry'` warnings (lines 700, 810, 828, 854, 966, 973, 981, 1020, 1028 and 1034) and nothing else.
- **Binders.** A scratch copy with `#check @` for the ten theorems and `SatisfiesStrip`, `IsBacking`, `HasBacking`, `totalVolume`, `Law.IsGood`, `Law.TranslationInvariant` and `stripRows` elaborated with no error. The types agree with `signatures.md`. For example, `satisfiesStrip_totalVolume_of_hasBacking` is still `∀ {K} [Field K] (C : Tariff K) {P}, IsPrice C width P → HasBacking C P → ∀ r, SatisfiesStrip C r …`. Nothing changed, because only a docstring was edited.
- **Dependency check.**

      depcheck: 91 roadmaps, 382 edges, 0 problem(s)

- **Section check.**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); ArithmeticTensorProductFormulaPartVII (#8104 at bb06fbe); ArithmeticTensorProductFormulaPartVIII (#8092 at e7bb34d); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormula (#7719 at f8019b2)
      sections: 0 finding(s) against 74bd81225e30 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Line lengths.** No line of `Suggested.lean` is longer than 100 characters.
- **Sources.** No new work. The library files read for F01 (T/Strip, T/Middle, T/Backing, T/Volume, T/Score, T/Norm, GetsAPI.lean, Comparison.lean) belong to the OAI26lib entry: same commit, and folders its locator already lists. `sources.toml` is unchanged, and no text was requested.

## For the maintainer

- **Part I's account of fullness may be stronger than needed.** At u = {a}, the copies clause of ArithmeticTensorProductFormula §4.3(f) is its atom formula §4.1(b): copies_{a} = atom_a(X), W({a}) = 0, and soft_(c_C)(λ·ln|T_x| + s(x)) = charge‖T‖_(C,s) by the formula of §3.3. In the library, `ghz_score` and `sc_atom` (Score/Direct.lean) hold at every tariff. So Part I's Conventions claim that the atom formula's lower bound needs fullness looks stronger than needed; the library needs `[C.Full]` only at `exists_norming`. This roadmap makes no claim about it beyond the 5.1 Check. ArithmeticTensorProductFormula may want to look at it.
- **The plan keeps the old list.** The `gaps` entry `volume-rules-at-every-tariff` of `design/plan.json` still lists the rules of the accepted design. Under this brief the plan may change only by removing a gap stated already, so the wider list lives in the README's 5.1.
- **No name that another roadmap cites changed.** No Lean declaration changed.

## Filed text

| filed section | where | status |
|---|---|---|
| §5 backings and the strip theorem | 5.1, 5.3 | statement (c) the same, at every tariff as filed. The citation is corrected: RT-ArithmeticTensorProductFormulaPartIX~1a/F01, RT-ArithmeticTensorProductFormulaPartIX~1b/F01. The filed "Part I §§3–8" no longer reaches Part I §6 from 5.3, because the route uses no rule of comparison and §6.2 holds at full tariffs only. 5.3 now also names §7.2, inside the filed range. |
| §6 volumes under a thermal family | 6.2 step 4 | statement the same; the route's count of types reworded (C03, N02) |
| §4 addition (both ends of the dilation limit) | 4.1, first Check | statement the same; one Check, beyond the filed text, made precise (N02) |
| §1 the diagonal step | 1.4, 1.5 *Needs:* | statements the same; Part IV §§6.1–6.2 added, inside the filed "Part IV §§1, 2(a), 5–7" |
| §8 the manuscripts | 8.1 *Needs:* | statement the same; two citations added (N01) |

## Beyond the filed text

- 5.1's list, as extended here: §4.1(a), §4.1(c), §4.2(d), copies and §7.2(d) at every tariff.
- The new Check of copies at one site (5.1).
- The equality case of the 2.3 Check.
- The citations added under N01 and C02.

## Doubts about the filed text

None.

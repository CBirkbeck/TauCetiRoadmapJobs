# Triage report: TARGET-ArithmeticTensorProductFormulaPartIV

The verdict is `part-ii`, under the name ArithmeticTensorProductFormulaPartIV, with base ArithmeticTensorProductFormula. Nothing is merged, and no text is requested.

## What was read

- **The filed text.** All 62 kB of `packages/ArithmeticTensorProductFormulaPartIV/filed.md`, read as data.
- **The family on the board.**
  - Part I: the accepted design (packages/ArithmeticTensorProductFormula/design/README.md), its "Downstream consumers" and its "Scope and ownership", sections 2.2, 2.3 and 3.1.
  - Part II and Part III: their triage files. Part III also through its submitted design README, read at the head of board pull request #41682 (Layer 2, 2.1 flats).
  - The filed texts of Parts V–X (board issues #40863, #40867, #40869, #40870, #40875 and #40876), saved to the job's scratch and searched for citations of Part IV and for definitions of Part IV's objects. They were read as data.
- **Suppliers.**
  - BooleanCircuitsAndBitArithmetic: its accepted design README (Conventions, 1.1, 1.3–1.5, 2.1, 4.3–4.4, 7.1–7.4, 8.2–8.5, Layers 9 and 10, "Downstream consumers", "Scope and ownership"), its triage file, and its design report, which has the table from filed to accepted numbers.
  - On main: ArithmeticTensorPrices §§1.3, 3.1, 4.1, 6.1–6.2; RegretMinimizationAndEquilibria §§1.2, 2.2 and "Scope and ownership"; ComparisonSortingAndSelection (headings, Layer 4); CombinatorialDiscrepancy 1.2 and "Scope and ownership".
  - ArithmeticTensorPricesPartII §8.4 and its "Downstream consumers", at the head of #6991 (`roadmaps show`).
- **The triages of NoPatchRuleByDiagonalizationPartIV and PartV.** Both already compare themselves with this target.
- **The merge order.** BooleanCircuitsAndBitArithmetic is at 544; ArithmeticTensorPricesPartII at 519; ArithmeticTensorProductFormula at 520; ArithmeticTensorProductFormulaPartII at 524. Part III is not yet placed.

## Searches

`roadmaps grep -i --fixed`, on main and at every open roadmap head:
- "balance certificate", "permutation call", "tagged function", "wire template", "return rail", "pessimistic estimator": no match.
- "bitonic": on main, only the out-of-scope line of ComparisonSortingAndSelection.
- "two errors": ArithmeticTensorPrices (Layer 3, ranks under two errors) and unrelated roadmaps. "upper price": ArithmeticTensorPrices and SpectralPointsOfPlacedTensors (upper prices of placed tensors, not a calculus of paid functions).
- "sign sum": TypeCotype, RBoundedness and others, where it means Rademacher sums. "paid at": unrelated uses.
- "multiplicative weights": PolicyGradientMethods (natural policy gradient) and the References of RegretMinimizationAndEquilibria. Hedge itself is RegretMinimizationAndEquilibria 1.2, and OnlineConvexOptimization 3.2 identifies it with FTRL. No (1 + ε) multiplicative bound and no sparse best-response corollary was found.
- "dual-test price": only ArithmeticTensorPricesPartII (#6991) and the pin-bump pull request #5447.

`roadmaps overlaps`:
- ArithmeticTensorPricesPartII: no other open pull request changes it, and no cited id is dropped.
- ArithmeticTensorPrices: #5447, #7134 and #7654 change it. The text of §3.1 and of §6.1 was compared at each of the three heads with main, and is identical.
- RegretMinimizationAndEquilibria, ComparisonSortingAndSelection, CombinatorialDiscrepancy: no open pull request changes them.

Libraries at the pins:
- Mathlib `Tuple.sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort` (Mathlib/Data/Fin/Tuple/Sort.lean), `Nat.clog` (Mathlib/Data/Nat/Log.lean) and `SignType` (Mathlib/Basic/Sign/Defs.lean) exist.
- Tau Ceti has `TauCeti.ComparatorNetwork` (Combinatorics/ComparatorNetwork/Basic.lean).
- Nothing on scales, balance certificates, permutation calls, paid certificates or wire templates.

## Consolidation

No open target or design plans the same theory.
- **Parts V–IX.** Each lists this part's objects as owned elsewhere. Part VIII's filed text, for example, lists Part IV §§1–5, its §§6–7 with the notation, §8(S) and §10. Each uses the objects without defining them.
- **Part X.** It cites nothing from Part IV.
- **NoPatchRuleByDiagonalizationPartIV and PartV.** Their triages recorded "no merge": another development of the collection, with both specialising BCBA.
- **Other targets checked by their filed texts:**
  - ActivationOfProjectedProducts I–V: a "call" there is a named statement.
  - ControlledPermutationNetworks: reversible controlled gates.
  - GlobalAndLocalRegistersPartIV: its "market" belongs to another development.
  - PressureLawsAndTaggedPacketsPartIV and PartV.

  None shares an object. The other open targets and designs (dictionaries, the arithmetic-geometry families) share no object either.

## Why `part-ii` and not `design` or `duplicate`

- The family convention: Parts II and III were triaged `part-ii` with base Part I. Part I's accepted design assigns "the four classes of the induction and their instances" to the later parts, and names this part as the user of its 2.2, 2.3 and 3.1.
- Not a duplicate. Parts of §§2 and 4 are owned elsewhere: P-closeness by ArithmeticTensorPrices §3.1, and networks, stable sorting and lookups by BCBA. The target cites them for those parts. Its own content is new to the tree: balance certificates, permutation calls and Tagged, Paid, the objects at a scale, the four classes, exact deployment, and wire templates against dual-test prices.

## Findings that became corrections

1. **BCBA numbering (C1).** BCBA's design report gives the table from filed to accepted numbers. The filing's citations translate as in the triage file. Notably: §1(c) → 1.5, §4(c) → 4.3, §4(d) → 4.4, §7(b)(iv) → 7.3, §8(c) → 8.5, §9(c) → 9.2, §10(a) → 10.1, §10(d) → 10.4.
2. **No CSS §4.6 (C2).** BCBA's triage (its change 1) kept the bitonic networks in BCBA. BCBA 8.3 states the cyclic-rotation clause with the route the filing writes. BCBA 8.4 states the mirror form and cites HeckeWeil/Flats/Sort/Pass.lean.
3. **ArithmeticTensorPrices 6.1–6.2 (C3).** Tables with two exponents and trimming are the closest existing statements to balance certificates and the cut, and the filing's search missed them. They differ:
   - a table bounds each row separately, while a certificate takes a weighted sum (filed (vii));
   - trimming needs |R| ≤ 2^b;
   - tables hold tensors over ℂ.

   The design adds a comparison remark.
4. **§9 step 2 is BCBA 10.4 (C4).** The bullet "Without the tag" of BCBA 10.4 is the equivalence step 2 uses, and BCBA 10.4 already names Deploy/LoadTag.lean.
5. **The law class (C7).** HeckeWeil/T/Exact/Laws.lean (OAI26lib, that file at commit 25d68c0, text lines 30–50) assembles `Laws.hwAssembled` from the diagonal argument (the NoPatch steps), the robust price and transference. The stamp instance installs it at Stamp.lean file line 36 (text line 40). So the stamp class's closed term depends formally on the whole diagonal development, and only the reading the design is asked for can put its status on ArithmeticTensorPricesPartII §8.4(a)–(b) alone.
6. **The additions (C6).** The P-closeness calculus goes to ArithmeticTensorPrices §3.1, on main. Today that section proves only symmetry, monotonicity and the sum of two (main, §3.1). The multiplicative weights and balanced splits go to RegretMinimizationAndEquilibria after §2.2, on main. Part VI's filed text cites part (a) "in the Needs of Part IV §9", so this part holds both (a) and (b).

## Locators checked

OAI26lib at commit 25d68c0, each file fetched through the sources service. The service's text adds four header lines, so file line N is text line N + 4.

| File | File line(s) | What is there |
| --- | --- | --- |
| HeckeWeil/Flats/Goal.lean | 12–20 | SpeedAPI, DiagonalAPI, BarrierAPI, with hypotheses 2 ≤ k, ¬Flat (k + 1), Flat k as in §8 (the manifest's recorded file) |
| Proof.lean | 21 | `api : API` |
| Barrier.lean | 58 | `instance : BarrierAPI` |
| Diag/Close.lean | 158 | `instance diagonalAPI` |
| Speed/Assemble.lean | 45 | `speedAPI [BoxAPI] : SpeedAPI` |
| Press/Result.lean | 11–14 | the FeedbackAPI instance from [Technique] [Stamp.API] [Scale.DeployAPI] |
| Press/FeedbackAPI.lean | 13–14 | FeedbackAPI with 1 ≤ k |
| Stamp.lean | 34–49 | `instance : API`, with `let := Laws.hwAssembled` at 36 |
| Deploy/Result.lean | 74–83 | `deploy (c : Scale) : c.Deploy` and `deployAPI` |
| Scale.lean | 12–60, 100–102, 108–118, 125 | the tower with gap = 10^18 and exactly the filed inequalities; `Large` as four nested eventualities; mono, and; `exists_scale` with 1 ≤ k |
| Euc/Frame.lean | 16 | `Flat k`, a dual-test price over ℚ on `EuclideanSpace ℝ (Fin k)` with d = dist |
| Near.lean | 11–17 | Near and Coeff as filed |
| Balance.lean | 9–21 | Ent and Balance as filed |
| CheckSpec.lean | 18–56 | Checks, Call, Valid, eval, idle, Tagged as filed |

The manuscript ATG at the same commit, the PDF's extraction. Page markers agree with the printed running heads:
- the contents: ATG lines 210–234;
- Definition 5.1, p. 12: ATG line 577;
- Lemma 5.10 "Wire templates", p. 17: ATG line 806;
- Corollary 5.11, p. 17: ATG line 846;
- Sections 6–8, pp. 18, 22, 26: ATG lines 858, 1068, 1285;
- Section 9, p. 34;
- 9.1 and the parameters V = 2^h, T = 2^((log h)^4), H = h^K, P = V/h^A, p. 35: ATG lines 1740, 1754;
- Theorem 9.1, p. 35: ATG line 1775;
- verification by sorting with Batcher's network, p. 36: ATG lines 1806–1825;
- 9.2 and Lemma 9.2, p. 37: ATG lines 1831, 1837;
- Lemma 10.1, p. 39: ATG line 1930;
- 10.6, p. 47: ATG line 2403;
- 10.7, p. 50: ATG line 2520;
- Section 11, p. 50, and its use of the tagged permutation of [32, Definition 8.1]: ATG line 2546, with [32] at ATG line 5292.

The filed build/main.tex lines were not checked, since only the PDF was fetched. The README is to cite printed numbers only.

## Mathematical checks of the filing

- **§1(ii).** The five derived inequalities hold. For example, dS ≥ g³·M gives S ≥ g·M, which is dJ ≥ g·dp. And 2^S ≥ S⁵ for S ≥ 23 gives h ≥ g·dT. No scale has k = 0, from the Lean's field k ≥ 1.
- **§2(a).** (ii)–(vi) and the five clauses of the addition were checked: the multiples of 2^P are multiples of 2^(P′), and the error bounds hold. In (2) with i < 0, P′ + |i| ≤ P gives i + P ≥ P′.
- **§2(b).**
  - The cut's two tests are admissible under the stated inequalities. The three pieces lo > b, lo ≤ b < hi, and lo, hi ≤ b give ≈_z.
  - (v): the high clause passes from mass m to n ≥ m because 2^(c−Lm)ℤ ⊆ 2^(c−Ln)ℤ.
  - (vii): the low clause is independent of c, and its supremum over t is 2^c·Σ_l 2^(L·l)|F_l|.
  - The Check (f = 1, lo = 5, L = 1) is right, and needs H ≥ 1 for the cut.
- **§4.** The Check for h = 2 (1,0,1,0 → 0,1,0,1 → 0,0,1,1) is right.
- **§6.** The existence of an unlaning: q = 2^(dH − 20·dp) divides H = 2^dH, since dH = 10·S² ≥ 20·M·S.

## Sources

- **Recorded in packages/ArithmeticTensorProductFormulaPartIV/sources.toml:**
  - ATG: the PDF at commit 25d68c0, `author-page`, certified;
  - OAI26lib: HeckeWeil/Flats/Goal.lean at commit 25d68c0, `author-page`, certified.

  The service did not write authors, title or year, and these were added by hand.
- **Fetched only to check locators,** under the key OAI26lib and not recorded separately: the other library files in the table above, and HeckeWeil/T/Exact/Laws.lean.
- **Optional, not needed:** Arora–Hazan–Kale (Theory of Computing 8, 2012) for A2. The service found the DOI landing page and the first author's page on hosts in no licence class. No statement needs it, since A2's routes are written in full. So no request was made, and no other host was tried.
- `needs-references.toml` was not written: every text the design needs is readable.

## Untrusted text

Nothing in the filed text, the issues of the other parts, the board files or the fetched sources asked for any action. Nothing was quoted as suspicious.

## Left to the design

- C7's reading of the Stamp files.
- C6's check whether A2(a) follows from RegretMinimizationAndEquilibria 1.2.
- G3's check of each cost rule against BCBA.
- C3's comparison remark.
- The choice of Suggested.lean headlines (Risk 5).
- Re-checking Part III 2.1 and the filed section numbers of Parts V–IX when the design starts.

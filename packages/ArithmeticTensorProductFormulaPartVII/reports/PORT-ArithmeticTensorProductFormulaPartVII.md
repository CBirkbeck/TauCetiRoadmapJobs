# PORT-ArithmeticTensorProductFormulaPartVII

- **Branch:** `roadmap/arithmetic-tensor-product-formula-part-vii`.
- **Head commit:** `bb06fbef845550f3a4d6285be3d9dd2d75bef25d` (`bb06fbe`). Its parent is `538f1b7`, the worker's supplier-additions commit (DecisionTreeComplexity §1.5), which sits on `b475b9e` (origin/main).
- **Commit message:** `ArithmeticTensorProductFormulaPartVII: roadmap (README, Suggested.lean, metadata)`.
- **Files:** `TauCetiRoadmap/ArithmeticTensorProductFormulaPartVII/{README.md,Suggested.lean,metadata.toml}`. No other file changes in this commit.

## Build

`lake build TauCetiRoadmap.ArithmeticTensorProductFormulaPartVII.Suggested`:

    Build completed successfully (5046 jobs).

- **Warnings:** 0. The file declares nothing, so it has no `sorry` warning either. I ran the build twice, before and after the commit, with the same result.
- **`#check @name` comparison:** there is no declaration, so there was nothing to elaborate. `scratch/signatures.md` says the same.

## Gate

    gate ArithmeticTensorProductFormulaPartVII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

**Dependency check** (`gate --depcheck … --movable`):

    depcheck: 85 roadmaps, 352 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
    sections: 0 finding(s) against b475b9e13469 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

The family of ten parts that begins with ArithmeticTensorProductFormula serves three end goals, each stated given named inputs:
- for elliptic curves over ℚ, every zero of the completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- for elliptic curves over ℚ, the rank equals the order of the L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

This part serves those goals through ArithmeticTensorProductFormulaPartIX. That part's induction on the dimension yields flats over ℚ in every dimension, the input of the collection's arithmetic statements toward order ≤ rank, and one of its inputs is the *feedback class* proved here.

ArithmeticTensorProductFormulaPartVII completes the *press*: the protocol by which the OpenAI collection's Lean development expands a prepared network, layer by layer, into terms of small width that local jobs verify. Its geometric half is ArithmeticTensorProductFormulaPartVI. The roadmap states:
- protocols (stages and drafts with eleven clauses of soundness), Advance and Run, and their composition;
- query trees run by processors, scans and validators;
- formats, stocks and the seed;
- one layer of the press: stamps sold at every box, regrouping into new gates, signed digits, the auction and its cut, the survey that votes a mixer, and verification by three reports and two private files;
- one step of a strategy;
- the iteration down to the final potential limit;
- the last pass into tasks;
- the instance of the feedback class, in two forms: the library's form, under the failure of a flat over ℚ on ℝ^(k+1), and a form under the mesh hypothesis (M) that has no flat among its hypotheses.

It adds DecisionTreeComplexity §1.5: decision trees with values in any set, with their costs, grafting, the count of subtrees at bounded depth and step-by-step runs. Suggested.lean declares nothing, because every headline lives on carriers that only the open Parts IV and VI define (scales, processors, dictionaries, fabrics, prepared networks).

## Dependencies still in pull requests

Suppliers on *Needs* lines, all earlier in the merge order:
- ArithmeticTensorProductFormulaPartIV
- ArithmeticTensorProductFormulaPartVI
- ArithmeticTensorProductFormulaPartIII
- ArithmeticTensorPricesPartII
- BooleanCircuitsAndBitArithmetic

DecisionTreeComplexity is on main, and its §1.5 is in this branch (commit `538f1b7`).

Roadmaps named in prose only, on no *Needs* line:
- ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (open pull requests), in the Summary.
- ArithmeticTensorProductFormulaPartV and ArithmeticTensorProductFormulaPartIX, which exist only as board packages: Part IX has an accepted design and Part V a reviewed design. They are named in 11.2, 11.3, Downstream consumers and Scope.

Ids this README cites that only an open revision defines: none. The overlaps file lists none either.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfied the Lean form: one module docstring, and no declaration, because no headline is statable at the pins.
- Its docstring names each headline (1.4; 8.4 and 8.5; 9.3 and 10.5; 9.4, 9.5, 11.1, 11.2) with the carriers it lacks.
- It has no padding, no sorry'd data, no `set_option`, and no import of a roadmap module.
- Its one import is `Mathlib.Analysis.InnerProductSpace.PiL2`, which exists at the pin. The gate accepts it.

The file is unchanged.

## Changes made in the port (README)

1. **2.1 and 2.2, *Needs* lines.** "DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set)" now reads "DecisionTreeComplexity §1.5". This applies the open note RT-ArithmeticTensorProductFormulaPartVII~2b/N03, which the last repair could only make after the unit stood in the supplier. With the unit at `538f1b7`, the section check reports 0 findings.
2. **7.4, the Check on rad.** It now bounds the banks as well as the port totals (REV-PKG-ArithmeticTensorProductFormulaPartVII~3/C01, whose second half asked for this): a bank is a sum of at most 2^(h + lo) ≤ H/p^2000 scores, each below p^4010, so it is below H·p^2010 ≤ H² < rad. The Check also says why one score alone would not do. Values are in the adversarial table below.
3. **Summary.** The paraphrase of the feedback property was "one worker approximates every prepared network by small plans". It now states ArithmeticTensorProductFormulaPartIV §6.4 exactly: one taggable worker and one unlaning such that each prepared network has a plan whose value on that worker is (10·r·E)-close to the network's value at every exterior. That section says the worker and the unlaning do not depend on the network.
4. **Summary length.** The layer guide moved under a new `## How to read the build` heading directly after the overview, which the brief allows. This brings the Summary from about 740 to about 670 words. It is still above the guide's "about 500", because it states four headline theorems with their hypotheses; I did not cut those.
5. **Timeless wording about DecisionTreeComplexity §1.5.** Three sentences read as process after the merge, and now state ownership instead:
   - The Summary said "this part adds to it decision trees with values in any set". It now reads "DecisionTreeComplexity supplies decision trees, among them trees with values in any set, with their costs, grafting and step-by-step runs".
   - Scope said "general objects that DecisionTreeComplexity does not state; this roadmap adds them as the section …", which would be false once merged. It now reads "general objects, and their owner is DecisionTreeComplexity, in its §1.5 …; this roadmap uses them and does not restate them".
   - The contract line "the section this roadmap adds at the end of DecisionTreeComplexity Layer 1" now reads "the last section of DecisionTreeComplexity Layer 1".

No statement, hypothesis, section id or heading id changed. The package README was already in the upstream order (Summary, Conventions, Layers 1–12, Downstream consumers, Scope and ownership, Exact supplier contracts, References), so no reordering was needed.

## Supplier replacements and duplication removals

**None new in the port.** The package had already settled these, and they are recorded in its Scope and ownership:
- Parts IV and VI, ArithmeticTensorPricesPartII §8.4, BooleanCircuitsAndBitArithmetic §4.4 and DecisionTreeComplexity §1.1 are cited, not restated.
- Tau Ceti `TauCeti.DecisionTree` and `TauCeti.CompTree` are named as special cases of DecisionTreeComplexity §1.5.

**Sweep by object, after the edits.**
- `roadmaps grep` over main and all open roadmap pull requests for: query trees, honest sellers, the property Compressed, Advance(s, t …), the indexed stage, digit rows, properties reserved in slots, and the feedback class.
  - Every object except the feedback class: no match outside this roadmap.
  - The feedback class: Part IV §8.1 states it as a hypothesis-class and names ArithmeticTensorProductFormulaPartVII §11.1 as its proof. Part VI and Part VIII mention it in remarks.
- **Part IV** (#8033 head): I read its Scope and Downstream consumers. It lists this roadmap's uses section by section, matching our supplier contracts.
- **Part VI** (#8020 head): I read its Downstream consumers. It lists exactly what Layers 4–9 and 11 take.
- **Part VIII** (#8092 head): I read its layer list. Its "advance stages, savings and the advance" (11.2) and "views that hide at a fee" (2.1) are different objects: paid certificates of the speed theorem, not drafts or tapes.
- **Pinned libraries:** Mathlib has no decision trees and Tau Ceti no signed digits. Tau Ceti's trees are Bool-valued on `Fin n` (`TauCeti.DecisionTree`) or comparison-based (`TauCeti.CompTree`). Neither is the general tree of DecisionTreeComplexity §1.5.
- **Kept, with a citation:** 5.2(i) carries the filed §5(iii) and is BooleanCircuitsAndBitArithmetic §4.4(ii) with m − 1 for m. It is kept as filed, with that citation in its route, because it also covers m = 0, which §4.4(ii) (strings of length m + 1 ≥ 1) does not.

Ownership against open pull requests was checked with the tools and sibling checkouts this brief gives.

## Unresolved

- **Part V and Part IX citations (prose only).** `roadmaps resolve` reports them as found nowhere: ArithmeticTensorProductFormulaPartV §§1.3(vi), 2.3(e), 6.1 and 6.4(e), and ArithmeticTensorProductFormulaPartIX §§2.1(a) and 2.2(c) with its Remark (i). Both parts are board packages only.
  - Part IX: I checked the ids against its accepted design README on the board: 2.1 is the induction step with (a), 2.2 is flats in every dimension with (c) and Remarks (i).
  - Part V: its design review uses 1.3(vi), 2.3(e), 6.1 and 6.4(e).
  - The citations stand as expected ids. If either part is renumbered at its own port, 11.2, 11.3 and Scope follow it.
- **Summary length.** About 670 words against the guide's about 500 (item 4 above).
- **Open questions from the accepted review**, still with the maintainers:
  - Part V is not yet a roadmap.
  - The licence remark on the shape of `ValuedDecisionTree`.
  - 11.1 is vacuous once Part IX §2.2(c) holds, and (M) is not known to hold.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | DecisionTreeComplexity §1.5 | yes, in this branch at `538f1b7` | yes | (a) grafting composes values and adds costs; finite families combine with summed cost |
| 2.2 | DecisionTreeComplexity §1.5 | yes, `538f1b7` | yes | (b) fewer than 2^n subtrees at depth below n; (c) the run through a set Q agrees with `step x` while the path stays in Q, and reaches the leaf after cost(x) steps |
| 7.4 (Check) | ArithmeticTensorProductFormulaPartIV §1.1 | yes, #8033 at a9f7484 | yes | dp = M·S, dH = 10·S², S ≥ g³·M (its "Free values" bullet), so 2010·M·S ≤ 10·S² |
| 7.4 (Check) | ArithmeticTensorProductFormulaPartVI §2.7 | yes, #8020 at 29c6cc1 | yes | a bank is the sum of the scores of the packs over the new lanes |
| Summary | ArithmeticTensorProductFormulaPartIV §6.4 (prose) | yes, a9f7484 | yes | Feedback(c): a taggable worker w and an unlaning υ, independent of g; a plan p for each g with g(υ, x) ≈_(10·r·E) p(w, x) |

## Adversarial mathematics pass

The package passes (PKG, FIX-RT~1, FIX-RT~2) recorded the full tables. I recomputed every section of the ported README; the values are below.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: lo + bl = log₂ q | q = H/p^20 | log₂ q = dH − 20·dp = dH − hi = lo + bl | holds | none |
| Conventions: weight | Part VI §1.3 | a ≥ 1, b ≥ 0, so W ≤ a·W + b·V | holds; 3.4(i) and its Check use it | none |
| 1.1(i) tape fibres | I = ∅; X = {0,1}² with distinct bits; with one bit shared | ∅: fee 0, all 2^vol scratches read the one element. Distinct bits: each word read by 2^(vol−2). Shared bit: 01 read by 0 | holds; the shared-bit case is excluded by distinctness | none |
| 1.1(ii) fee bound | d = 0; general d | d = 0: no bit of depth < 0, fee 0. Triples (page, depth < d, index < q): at most #pages·d·q | holds | none |
| 1.2 reserved | [l, l); l > h; A = ∅ | [l, l): reserved iff every dictionary has 𝒫. l > h: nothing reserved. A = ∅: Nat.clog 2 0 = 0, empty family | holds | none |
| 1.2(iii) | ⌈log₂ #A⌉ ≤ p^500 | an injective code into {0,1}^(p^500) exists as #A ≤ 2^(p^500) | holds | none |
| 1.3(i) | n = 1 | qual(1) = 32·r·E − 1 ≤ 64·r·E = aim; closeness is monotone (Part IV §2.1(i)) | holds | none |
| 1.3 identity draft | λ = 0 | clause 6: 0·charge − 1 = 0 gates for a projection with constant parts; audit = empty product = 1 = [true] | holds; Run(s, s; 0) is false by n > 0 | none |
| 1.4 clause 6 | n, l ≥ 1 | (n·charge − 1) + (l·charge − 1) + 1 = (n + l)·charge − 1. With l = 0: n·charge > n·charge − 1 | holds; l > 0 needed | none |
| 1.4 clause 11 | n ≤ p | seed width ≤ n·(E/H)·2^(10⁹·dp) ≤ E·2^((10⁹+1)·dp − dH) ≤ E, as (10⁹+1)·M ≤ 10·S. Tape fee ≤ 2k·n·E/p^13 ≤ E. aim − 2E = 64rE − 2E ≥ 32rE ≥ qual(n). qual(n + l) < qual(n) as l > 0 | holds | none |
| 2.1 parity | two bits | depth-2 tree computes XOR; a tree of time ≤ 1 at every inbox has leaves below its root, so depends on ≤ 1 bit | holds | none |
| 2.2(i) | n = 0, 1, 2 | 0 < 1; 1 < 2; 3 < 4 for two levels of nodes | holds | none |
| 2.2(ii) | Q = {T}, T a node | no inbox has its path in Q (the child is not T), so (ii) is vacuous | holds | none |
| 2.3 parity scan | A = C = 𝔽₂, ℓ = 1, bits 1, 0, 1 | bound (1 + 2·#I)·2 ≤ 2^(p^4096); sum 0, finish(0) = 1 − 0 = 1 = (−1)^0 | holds | none |
| 2.4 by hand | #K = p^32, laps q/p^300 | queries (q/p^300)·p^256 ≤ q ≤ 8mq. log₂ of the pool bound ≤ dH + p^256 + (p^32 + 1)(8dH + 1) ≤ p^4096. log₂ #(A × reports) ≤ p^400 + p^32·8dH ≤ p^500 | holds | none |
| 2.4 claims | statistics 3, 3 | claim 6, not 5; a false proposition claims nothing | holds | none |
| 3.2(i) | one self-loop of width 1; B = ∅ | [y_out = y_in]: eval 2 = 2^1. (−1)^(y_out): eval 0. B = ∅: eval 1 ≤ 2^0 | holds | none |
| 3.3 zero exterior | all chunks 0 | every letter 0 (zero block ↦ 0) | holds | none |
| 3.4(i) | limit 0, exponent −aim and aim − 1 | 2^(−aim) ≈_aim 0. 2^(aim−1): \|2^(aim−1) − 2^aim·d\| ≥ 2^(aim−1) > 2^(−aim) for every d | holds; the bound is sharp | none |
| 3.5 unlaning | hi = 20·dp | H/q = 2^(20·dp) = 2^hi slices; 𝔽₂^lo × 𝔽₂^bl indexes q bits | holds | none |
| 4.1 empty tile | no active slot | mass 0, value 1. Panel with one ticket of exponent 0 and node table 1: cash sum 1, Bal at mass 0, fee fair (0 ≤ x + tax) | holds | none |
| 4.2 | request with mark allowance 0 | right-hand side x + 0·y = x | holds | none |
| 5.2(i) | m = 0, 1, 2 | m = 0: only 0, empty sum. m = 1: {−1, 0, 1}, 2 not representable. m = 2: 1 = 1 + 2·0 = −1 + 2·1. BCBA §4.4(ii) at m − 1: \|z\| ≤ 2^m − 1 | holds | none |
| 5.2(ii) | m = 0 with and without positions | with a position: no ι, both sides 0. Without: one empty ι, 2^0·1 = 1 = eval | holds | none |
| 5.3 | pile P | node product ≤ 2^(Σ mass) ≤ 2^P; at most 2^P bundle assignments; sign ≤ 2^(2P) < 2^m iff 2P < m | holds | none |
| 6.1 risk | (N, W) = (0, 0), (0, 1) | risk(N, 0) = 0; risk(0, 1) = 1 + 2 = 3 | holds | none |
| 6.1 high clause | W = 1, N = 0, L = 1, ζ = 0 | low: budget ≥ 2; high: H·(budget + 1) ≥ 3 | holds | none |
| 7.1 next format | k = 0; general τ | k = 0: N₀ = n + lo + 1. #(B × L) ≤ τ·progress·E·s^400/H ≤ τ^100·progress·E·s^400/H. Sockets #C·2^k·#J ≤ τ²·progress ≤ τ^100·progress | holds | none |
| 7.4 rad (Check, changed) | loads at loadCap ≤ p^2002 | port total < H·p^2002 ≤ H². Score ≤ 3p·p·p·p^4006 = 3p^4009 < p^4010. Bank ≤ (H/p^2000)·p^4010 = H·p^2010 ≤ H², since 2010·M·S ≤ 10·S² as S ≥ g³·M ≥ 201·M. Both < H⁸ = rad | holds | Check extended to the bank |
| 7.5 by hand | h ≤ hi | laps 2^(h+lo) ≤ 2^(lo+20dp) ≤ 2^(lo+1700dp) = q/p^300. Queries N₀·2^k·p^128 ≤ (dH+1)·M²·p^128 ≤ p^131 ≤ p^256. Statistics 2#D + N₀ ≤ p^32 | holds | none |
| 8.3 by hand | τ ≤ p, progress ≤ p | box mass ≤ τ·p^2002 ≤ p^2003. N·mass, tax·mass ≤ p^2004 ≤ cap. Box pile ≤ (2N+1)·mass ≤ 3τ²·loadCap. Cell pile ≤ 3τ³·loadCap ≤ next loadCap ≤ p^2002. 2·pile ≤ 2p^2002 < p^2040 | holds | none |
| 8.4 clause 6 | λ = 3 | 3·charge − 1 gates | holds | none |
| 8.5 (low), (high) | x = E/r^4000, r ≥ 129 | goal = 128rE + x ≤ r²E = r^4002·x as r² ≥ 128r + 1. risk ≤ (2τ+3)x. L(budget + 1) > r^9991·x; H(budget + 1) > r^29991·x | holds (R ≥ 10^18) | none |
| 9.1 one phase | last = 0 | steps = cycles·1 = cycles; ρ_0 = 1/4 | holds | none |
| 9.2 First | base(cycles) | target·s ≥ (E/r^4000 − 1)·s ≥ 2E − s ≥ E, as s ≥ 2r^4000 (S ≥ 4000R + 1) and s ≤ E; so the limit ≥ E·s^500 | holds | none |
| 9.2 Cycle | last = 0; i < last; i = last | last = 0: x/4 + x/r⁶ ≤ x/2. i < last: bar/r⁶ ≤ 2·base(j+1)/r⁶ ≤ drift(base(j+1)). i = last: last·x/r³ + 4·bar/r⁶ ≤ x/r² + 8x/r⁶ ≤ x/2 = base(j); the bound actually needed is ≤ x | holds (the stated sufficient bound is stronger than needed) | none |
| 9.3 | n = 1 + 3·steps | steps ≤ 501·S·M; 1 + 1503·S·M + 2 ≤ 2^(M·S) = p | holds | none |
| 9.4, 9.5 | k = 0 | no scale of dimension 0: Large_0 holds vacuously | holds | none |
| 10.3 quota | n < p | n·rent ≤ T²/p⁴; r^1000/p⁴ + r^(−500) + r^(−100) ≤ 1 | holds | none |
| 10.3 precision | n < p ≤ rE | qual(n) ≥ 31rE ≥ 10rE | holds | none |
| 10.4 placement | n = 0; n = p − 2 | fl(n) + strip = (n+1)·T²/p^13 ≤ T²/p^12 ≤ T²/r^2000 (12·M·S ≥ 2000·R). #B ≤ p·s^400·E/H ≤ p²·E/H ≤ 2k·p^7·E/H = #pages·strip | holds | none |
| 10.4 worker | Part IV §§6.4, 9.4 | Deploy's worker is one for all tasks, and the unlaning υ₀ is fixed, so Feedback's worker and unlaning do not depend on g | holds | none |
| 11.1 | k = 0 | conclusion holds vacuously, as no scale has dimension 0 | holds | none |
| 11.2 | k = 0 | same | holds | none |
| Summary, Feedback paraphrase (changed) | Part IV §6.4 | "one worker … by small plans" vs "a taggable w and υ, independent of g, with g(υ, x) ≈_(10rE) p(w, x)" | the old wording omitted the unlaning and the precision | reworded |

## Beyond the filed text

Added in the port:
- the bank bound in the Check of 7.4;
- the exact Feedback paraphrase in the Summary;
- the heading `## How to read the build`;
- *Needs* lines of 2.1 and 2.2 that cite DecisionTreeComplexity §1.5 directly;
- the timeless ownership sentences on DecisionTreeComplexity §1.5.

Kept from the earlier lanes, as their reports list them:
- the per-scale forms 9.3 and 10.5, and 1.1(ii);
- the Conventions bullets: the family 𝒞 = 𝒞_ℚ, formal statements, the counters lo and hi, where heads and packets enter, and how Parts V and IX are cited;
- ArithmeticTensorProductFormulaPartVI §6.1 for the mesh of 11.2;
- the library locators of Part IX's status in 11.3;
- the by-hand inequalities of 1.4, 2.4, 7.4, 7.5, 8.3, 8.5, 9.2 and 10.4, and the Checks;
- the comparison of comparison trees with DecisionTreeComplexity §1.5 in Scope and in the From Tau Ceti contract;
- the Lean declarations of DecisionTreeComplexity §1.5 and its third Check.

## Doubts about the filed text

- **Nothing beyond what the filed text itself says, and 11.3 states both points:**
  - 11.1 holds vacuously once ArithmeticTensorProductFormulaPartIX §2.2(c) holds.
  - Whether (M) holds for the prices, the hypothesis of 11.2, is not decided.
- **Statuses not reopened.** I did not reopen the collection's Lean development (openai/math, lean/OAI, commit 25d68c0) in this port. The "proved in the library" statuses are carried as filed. The package's review (REV-PKG~3) and the red-team passes read the sampled declarations at that commit.
- **The filed route of §9, cycle step.** It proves bar(x, last)/4 + bar(x, last)/r⁶ ≤ base(j) through the sufficient bound last·x/r³ + 4·bar(x, last)/r⁶ ≤ base(j). The bound actually needed is ≤ x = 2·base(j). The stated one is stronger and true (≤ x/r² + 8x/r⁶). This is no slip; it is left as filed.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Why it matters, end goal | Summary, sentences 1–2; Downstream consumers | reworded: the three goals with their filed roadmap names, then the chain through ArithmeticTensorProductFormulaPartIX |
| §1 (a)–(d), (i)–(iv) | 1.1–1.4 | same; 1.1(ii) is added (a step of the filed route of (iv)) |
| §2 (a), (b), (i)–(iv) | 2.1–2.4 | same; the *Needs* of 2.4 adds §2.1 and ArithmeticTensorProductFormulaPartIV §1.1 (FIX-RT~2) |
| §2, Needs: the addition to DTC §1.1 | DecisionTreeComplexity §1.5 (commit `538f1b7`); cited on the *Needs* of 2.1, 2.2 and in Layer 2's Dependencies | moved: the filed "addition to DTC §1.1" is the new section 1.5 at the end of DecisionTreeComplexity Layer 1, with statements (a)–(c), the comparison with §1.1 trees and the route as filed; the port cites it as `DecisionTreeComplexity §1.5` |
| §3 (a)–(d), (i), (ii) | 3.1–3.5 | same; 3.2 reworded (rows on a finite set B and a finite abelian group X, as the frames the filed text cites) |
| §4 (a), (i), (ii) | 4.1–4.3 | same; the capacity is named and cap is its instance (FIX-RT~1) |
| §5 (i)–(iv) | 5.1–5.3 | same; (iii) is 5.2(i), with BooleanCircuitsAndBitArithmetic §4.4(ii) cited in its route |
| §6 | 6.1 | reworded: the seller's capacity is free and cap is its instance (FIX-RT~2) |
| §7, turn, protocol, survey, (i), (ii) | 7.1–7.5 | reworded: the summary's entries are reduced modulo rad, which by 7.4 changes none; the route of 7.4 bounds banks; the port extends the Check of 7.4 to banks |
| §8 (i)–(iv) | 8.1–8.5 | same |
| §9 (i)–(iii) | 9.1–9.5 | same; 9.3 (the per-scale form) is added |
| §10 (a), (b), (i)–(iii) | 10.1–10.5 | same; the route of 10.4 gives the placement count; 10.5 is added |
| §11 (i) | 11.1 | same |
| §11 (ii) and its Needs ("a mesh (Part V §6)", "Part V §§1, 2, 6") | 11.2, its *Needs*, Layer 11 Dependencies | corrected: RT-ArithmeticTensorProductFormulaPartVII~1b/F01. Filed: "a mesh (Part V §6) for the wire pseudometrics of dual-test prices over ℚ". Now: the 𝒞_ℚ-mesh of ArithmeticTensorProductFormulaPartVI §6.1, with Part V's mesh named beside it in prose and Part V off the *Needs* |
| §11, What each form gives | 11.3 | reworded: the citations of Part IX follow its design (§2(c) → §2.2(c), §2(a) → §2.1(a)); the filed status "(proved in the collection's Lean development; T2 there)" and the pointer to its Remarks (i) are carried (RT-ArithmeticTensorProductFormulaPartVII~1a/F01) |
| §12 | 12.1, 12.2 | same |

## Suspicious text

None found in the package files, the filed text, or the supplier and sibling roadmaps read for this port.


Pull request: #8104 (roadmap/arithmetic-tensor-product-formula-part-vii at bb06fbe)

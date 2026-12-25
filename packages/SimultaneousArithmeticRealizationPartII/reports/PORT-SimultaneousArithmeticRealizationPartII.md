# PORT-SimultaneousArithmeticRealizationPartII

Port of the accepted package `packages/SimultaneousArithmeticRealizationPartII` into `TauCetiRoadmap/SimultaneousArithmeticRealizationPartII/{README.md,Suggested.lean,metadata.toml}`.

- **Branch:** `roadmap/simultaneous-arithmetic-realization-part-ii`, from main at 29bae3d.
- **Head commit:** `dedb12381` "SimultaneousArithmeticRealizationPartII: roadmap (README, Suggested.lean, metadata)". The diff against origin/main is three new files in the folder (948 insertions); nothing outside the folder changed.
- **Build:** `lake build TauCetiRoadmap.SimultaneousArithmeticRealizationPartII.Suggested` printed
  `✔ [1665/1666] Built TauCetiRoadmap.SimultaneousArithmeticRealizationPartII.Suggested (1.2s)` and `Build completed successfully (1666 jobs).` with **0 warnings**. The file declares nothing, so it has no `sorry`.
- **Gate (after the commit):**
  `gate SimultaneousArithmeticRealizationPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`.
  The run before the commit failed only on `dirty` (the folder was untracked).
- **Fingerprint check:** `check_fingerprint_changes.py --base origin/main` printed `0 sections of 0 roadmaps change fingerprint against origin/main`. The roadmap is new, so no `goals/fingerprint-changes` file is needed.

## Draft pull request body

This roadmap is the second of five parts of SimultaneousArithmeticRealization. That family's realization theorem, which SimultaneousArithmeticRealizationPartV proves through Parts III and IV and this part, is one step of the source collection's formal assemblies of three results:
- every zero of the completed L-function of an elliptic curve over ℚ lies on Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

The realization theorem passes through several objects between the theaters of Part I and the plays of Part V. This part builds them:
- a calculus of decks of a flow: budgets, an entropy preorder, packets, good flows, independent products and blocks;
- lifts of shards, joint packets of a kit, and piles;
- the entropy at a foot of a trace, computed for pairs, fresh seats and batches;
- a translator that shifts reading depths;
- a table operator that applies signed cell tables with shared multiplier bits;
- entropy bounds for the crossings of the translator and the table operator.

From these it proves:
- **The translation machine.** The translator, fed by the refinery with delay 1/v, is a machine that works. It moves forward at fee (|d| + |b|)·s^8·vol a. When the studio space(r) satisfies the activation inequality and vol a ≤ H², it loses at most 2·vol(a)/N of entropy at a foot.
- **The festival.** For a table Ready at tolerance L, under the activation inequality, vol S(r) ≤ ρ + L·vol S(r) + s.
- **Crossings and absorption.** In a frame, table operators passing the square test commute up to entropy s², and so do the table operator and the translator. The graph of a table operator absorbs a translated graph at vol S(r) + dust.
- **Quiet responses.** Lyrics have a render bound, and the square, add and slide lyrics are quiet.

None of the four headlines is statable at the pinned Mathlib and Tau Ceti: neither has traces, studios, theaters or machines. `Suggested.lean` therefore states nothing, and its docstring names what each headline lacks.

## Roadmaps this one depends on that are still pull requests

- On *Needs:* lines: PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIII. All six are earlier in the merge order, and the section check read each at its open head.
- Named in prose only (the chain under Downstream consumers, the comparisons, the Summary): PressureLawsAndTaggedPacketsPartIII §3.7, PressureLawsAndTaggedPacketsPartXI §§1.2 and 2.5, ActivationOfProjectedProductsPartV §3.14, SimultaneousFeasibilityOfPricesPartIV, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing.
- **Only an open pull request defines this id:** EntropyAndSourceCoding §1.4. EntropyAndSourceCoding is on main, but the PressureLawsAndTaggedPacketsPartV pull request adds §1.4 to it. This port cites it by id in four comparison passages (1.1, 6.18, Scope and ownership, the closing list of the contracts). It is no new dependency, since PressureLawsAndTaggedPacketsPartV is already a supplier.
- SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII are not pull requests and have no text anywhere: see "Unresolved".

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already declared nothing. Its docstring names the four headline theorems, why each is not statable, and the three lemmas that would be statable but are not headlines (README 2.3(a), 3.7(b), 3.9(d)). I kept the file and changed only its docstring:
- Its supplier citations now use the section ids the README uses. "ActivationOfProjectedProducts, the sections its family numbers 7, 8 and 11" became "§§3.7, 3.8 and 4.11", and likewise "§§2.6, 4.15 and 4.16", "§§2.9–2.11", "§1.2" and "§3.14".
- The quiet-response item writes the tables as `𝒯_a, …, 𝒯_d`, as README 6.22 does. One line was rewrapped to stay under 100 columns.

**Mechanical signature check (`#check @name`):** there is no declaration, so there was nothing to elaborate or compare.

**Imports:** the file imports one module, `Mathlib.Basic.Real.Basic`, which exists at the pin; it has no `TauCeti.*` import and no `set_option`. A file with no declarations needs no import, but I kept this one because the gate checks for files with no imports (`no-imports=0`).

## Supplier replacements and duplication removals

**Nothing new was replaced or removed in the port.** The package already cites its owners:
- traffic: PressureLawsAndTaggedPacketsPartIV §2.2;
- the recalled facts of 5.15(c): ActivationOfProjectedProductsPartII §§3.12(d), 4.16(d), 3.13(c);
- the base part's grids, scales, dust and fee: SimultaneousFeasibilityOfPricesPartII §§0.1, 0.5.

**Sweep by object**, over main and all 501 open roadmap pull requests at their heads (`roadmaps grep`), with the closest roadmaps read in their sibling checkouts. I searched for: entropy preorder, budgets of decks, good flows, joint packets, merged desks, blocks of decks, fresh desks, translator, table operator, return trip, warm problems, tuned signals, refinery, quiet lyrics/responses, festival, and Safe(a, b, …).
- **SimultaneousArithmeticRealizationPartIV** (open, later in the order): its only matches cite this roadmap by id (§§1.1(b)–(c), 1.2(c), 2.3(a)–(c), 2.5(a)–(d), 3.6(c), (e), 3.9(d), 4.12(a), 6.18). Every cited id exists here with the subject it uses.
- **Fresh desks:** PressureLawsAndTaggedPacketsPartIV, Parts V, X, XI and XII mention them only as Grading's fresh desk, which needs traffic or Grading. None states a desk with e = log #α and height 0 for every kit. So 2.24 stays this roadmap's section, saying it belongs in PressureLawsAndTaggedPacketsPartIV Layer 2 (a supplier still in a pull request: step 2 of the addition rule).
- **SimultaneousFeasibilityOfPricesPartIII §4.13** ("The translator calculus, the reverse estimate and the triangle") states the calculus of the translate of a general machine. This roadmap's translator is one instance (4.13); the remark closing 4.13 cites that section's (f) and restates nothing. Its triangle (c) carries a p_τ term and differs from the frame triangle of 6.18(a).
- **PressureLawsAndTaggedPacketsPartV §3.6's "tuner"** is a different object (a map into the ring of a radio), not a tuned signal.
- **ActivationOfProjectedProductsPartV** owns repetitions, grids, calls and the activation inequality from a call (its scope). Nothing there is stated here.
- **Mathlib / Tau Ceti:** neither pinned library has traces, studios, theaters, decks, kits or machines (the accepted review's search; the library-matches file lists no declaration). The Mathlib names the README cites exist at the pin: `Equiv.piSplitAt` (with `DecidableEq`) and `Equiv.prodAssoc` in `Mathlib/Logic/Equiv/Prod.lean`; `Nat.ceil` in `Mathlib/Algebra/Order/Floor/Defs.lean`; `Nat.le_ceil` and `Nat.ceil_lt_add_one` (with `0 ≤ a`) in `Mathlib/Algebra/Order/Floor/Semiring.lean`; `ZMod` in `Mathlib/Data/ZMod/Defs.lean`; `Real.log` in `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`.

**Ownership against open pull requests:** checked as above, by object, against the heads of all open roadmap pull requests and the 115 sibling checkouts listed. No object has a second owner.

## README changes made in the port

- **Format note N01 of the accepted review, applied.** I added the id EntropyAndSourceCoding §1.4 beside the description "the section on entropy of products of independent labels in groups that PressureLawsAndTaggedPacketsPartV adds at the end of …". This is in four places: the remark closing 1.1's route, the remark in 6.18, the compared-only line of Scope and ownership, and the closing "Compared only" list. At the PressureLawsAndTaggedPacketsPartV head that section is EntropyAndSourceCoding §1.4. Its first statement has Ruzsa's triangle inequality as the case φ = id, and its second is the submodularity H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X), which is what the two remarks compare with.
- **Small correction C01 of the accepted review:** already applied in the package after the review (by the red-team repair). The Dependencies entries of 2.5, 3.9 and 4.11 now list every item of their needs lines. Nothing more to do.
- **Shape:** the package README is already in the required order: title; overview opening with `**Summary.**` (end goal and chain in the first two sentences); Conventions; Layers 1–6, each ending with Examples and Dependencies; Comparison with the manuscript (filed §23); Downstream consumers; Scope and ownership; Exact supplier contracts; References. No reordering was needed.
- **Upstream reviewer's read:** I recomputed every Check and route constant (table below) and found nothing wrong, vacuous or unsourced to fix. The other prose citations resolve to headings of the same subjects at the open heads: PressureLawsAndTaggedPackets §§1.1, 2.10, 2.12; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartXI §§1.2, 2.5; SimultaneousFeasibilityOfPricesPartII §§0.4, 0.12, 5.17; SimultaneousFeasibilityOfPricesPartIII §4.13; ActivationOfProjectedProductsPartV §3.14. PressureLawsAndTaggedPacketsPartIV §2.3(a) states what 1.1(f)(ii) and 2.5(d) use: the flow laws for every kit, Grading from traffic, and traffic from an estate under WAPI. The page of rule (4) in comparison item 2 (p. 221) is the red-team's verified correction.
- **metadata.toml:** `topic = "math.NT"`, `core = true`, as in the package and in the form of the folders on main (TateShafarevichFiniteness has the same two lines). The roadmap builds number theory: steps of the realization theorem toward finiteness of Tate–Shafarevich groups. That is a core area.

## Checks of direction and sections

Dependency check (`gate --depcheck … --movable`):

    depcheck: 130 roadmaps, 621 edges, 0 problem(s)

There is no UPWARD, CYCLE or moved line.

Section check (`gate --sections … --base origin/main`; pull-request numbers left out of the quotation):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (at 4300cfd); PressureLawsAndTaggedPacketsPartIV (at 9924448); PressureLawsAndTaggedPacketsPartV (at aa68aba); SimultaneousFeasibilityOfPricesPartII (at 2c424ca); PressureLawsAndTaggedPacketsPartII (at b8bf580); SimultaneousFeasibilityOfPricesPartIII (at cd8f9a2)
    sections: 0 finding(s) against 29bae3d6b892 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Supplier sections cited on the *Needs:* lines, checked at the heads the section check reads. Every heading exists with the subject used; the statements were read by the accepted review and the red-team rounds and spot-checked here.

| supplier section | found | states what is used? | note |
| --- | --- | --- | --- |
| PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | reads, tests and recoverability |
| PressureLawsAndTaggedPackets §1.7 | yes, open head | yes | flows, contexts, dominance and rebates |
| PressureLawsAndTaggedPackets §1.8 | yes, open head | yes | the flow laws |
| PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | setups, desks and tags (Carries, Vanish, tickets, liquid) |
| PressureLawsAndTaggedPackets §2.1 | yes, open head | yes | the world rules (WAPI) |
| PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading |
| PressureLawsAndTaggedPacketsPartII §1.3 | yes, open head | yes | the cost class (pair, free) |
| PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | kits, estates, traffic |
| PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head | yes | clause (a), read in full above |
| PressureLawsAndTaggedPacketsPartIV §5.11 | yes, open head | yes | fresh sector desks and stations |
| PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | yes | decks |
| PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | rank, entropy, data processing, defect, fusion |
| SimultaneousFeasibilityOfPricesPartII §0.1 | yes, open head | yes | grids, shapes, labels |
| SimultaneousFeasibilityOfPricesPartII §0.5 | yes, open head | yes | the tower of scales, dust, fee |
| SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, open head | yes | trampolines and the bounce |
| SimultaneousFeasibilityOfPricesPartIII §2.4 | yes, open head | yes | machines, Works, Forward, Active |
| SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII (all ids) | no text anywhere | not verifiable | see "Unresolved" |

## Unresolved

1. **Three suppliers have no text anywhere.** SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII supply every layer from 2 on. None is on main, among the open roadmap pull requests or accepted on the board (each has only a filed target and design reviews).
   - SimultaneousArithmeticRealization and ActivationOfProjectedProducts are not in the merge order. ActivationOfProjectedProductsPartII now is, above this roadmap, but still has no text.
   - The package cites them on the *Needs:* lines and in the Dependencies by name and id without the section sign (`SimultaneousArithmeticRealization 2.8`). The Conventions paragraph "The family and the numbering of its suppliers" declares this form. With the sign, the section check refuses all of these citations (105 lines in the package round), and the gate refuses them in turn.
   - Without the sign, neither mechanical check reads these edges. This brief warns that unsigned ids lose their supplier edges.
   - The accepted review kept this decision ("not actionable in this package") and sent the sequencing to the human reviewers. The port keeps it, as the brief asks for the review's decisions. Whether this roadmap waits for those three is the maintainers' call.
   - When those roadmaps reach the repository, the citations should take the section sign, and their ids must be checked against those texts.
2. **The overview is long.** It runs to about 740 words against the roughly 500 the house style gives for a long roadmap. I kept it because each of its four headlines carries its real hypotheses, and shortening them would rewrite statements the review accepted.
3. **Library statuses not re-checked.** The filed status "proved in the collection's Lean development" (T1/T2) was not checked in this port; the library was not opened. The accepted review opened the files of fifteen sampled sections and found them in agreement.

## Adversarial pass

Each row computes values on a consistent dial: G = 10^6, N = n = H = G^10000 = 10^60000, s = H^(−10000) = 10^(−6·10^8), ε = s^(10^6), d ≤ s^(−1/10^5). This instance satisfies (F1)–(F5); s = 10^(−6) alone does not satisfy (F2). Logarithms are base 10. "No change" means the README already says what the computation shows.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) preorder | x = point(a), y arbitrary; x ≤ point(a) | ent(map(point a, φ) + z) = ent(z) ≤ ent(map(y, φ) + z); x ≤ point(a) ⇒ ent x ≤ ent(point a) = 0; fresh deck on 2 points has ent log 2 ≈ 0.693 > 0 | preorder not symmetric, 0 least up to equivalence (the Check) | none |
| 1.1(c) packets | injective g; #A = 1 | deck push(p̄, g); ent(p̄) = e(d_p); point: e = log 1 = 0 | consistent with 1.1(e) singleton Check | none |
| 1.1(e) first inequality, Shannon analogue | X, Y, B independent, φ = 0, φ injective, φ: ℤ/4 → ℤ/2 with Y uniform on {0, 2}, X uniform on {0, 1} | φ = 0: 0 ≤ H(Y + X) − H(Y); ℤ/4 example: left diff log 2, right diff log 4 − log 2 = log 2 (equal); general: H(Y+X \| φ(Y+X)) ≥ H(Y+X \| φ(Y+X), X) = H(Y \| φY) | the defect-free form holds for full decks, matching EntropyAndSourceCoding §1.4's second statement | none |
| 1.1(e) second, third | b = 0, x = y; φ = ψ | δ(map x) ≤ δ(x) + δ(x) = 2δ(x); 2δ (prod) + 3δ (fusion) = 5δ; at φ = ψ the term map(x, 0) = 0 | holds | none |
| 1.2(c), (d) | I = ∅; #I = 2 with ent x = log 2 | empty product: ent 0 = 0 = 0·ent x; block: 2·log 2 ≈ 1.386 vs diagonal log 2 ≈ 0.693 | holds; block ≠ diagonal (the Check) | none |
| 2.3(a) common lift | two lifts with fibers of sizes 2, 3; the empty family | fiber of v: 2·3 = 6; completing lift of u₁ has fiber size 3, 3·2 = 6; empty family: fiber a point, t = r | holds | none |
| 2.3(b) sizes | #f = 2 then #f′ = 3 | E(f′ × f × r) = 6·E(r) = 3·(2·E(r)); Z = n·E scales the same | holds | none |
| 2.3(c) copies | ent x = log #S | ent(copy) = size·log #S = log #S^size, the support of glue(S^I) | holds; diagonal would give log #S | none |
| 2.4(b) joint packet | I a point; I = ∅ | ht(⊗x) ≤ ht(d_x); ht ≤ 0 and ≥ 0 ⇒ 0 | holds | none |
| 2.24 fresh desk | #α = 1; #α = 2 | e = 0, ht 0; e = log 2 ≈ 0.693, ht 0 | as stated, every kit | none |
| 2.5(c) copies of piles | size(u) = 3 | e(copy) = 3·e(d_x)/(3·E(r)) = e(x); ht(copy) ≤ 3·ht(d_x)/(3·Z(r)) = ht(x) | holds | none |
| 3.6(a), (c) | s = ∅; seat of rate 0 | wings(A, ∅) = A, Hw(τ, A, ∅; f) = H_τ(A; f); H_τ(A; f) + 0 | bullets agree | none |
| 3.6(c) independent splice | disjoint s, t | H₀(s ∪ t; (f, g)) = H₀(s; f) + H₀(t; g), the second sentence of (a) at τ = start(s), B = roots(t, 0) | consistent with (a) | none |
| 3.7(b) Safe | (a, b) = (0.1, 0.5), η = 1.0; (0.1, 0.6), η = 1.2; η = 0 at [0, 0] and [0.1, 0.1] | (1 + 1)·(1 − 0.5) = 1 holds; (1 + 1.2)(1 − 0.6) = 0.88 < 1 fails; [0, 0]: holds; [0.1, 0.1]: 1 ≤ 0.9 fails | Safe(a, b, 0, 0, 2b) exactly for b ≤ 1/2; η = 0 needs [a, b] ⊆ {0} | none |
| 3.7(c) | η = 2b | (xCap − val) + 3·2b·xCap = (xCap − val) + 6b·xCap | the constant 6b | none |
| 3.8(b) | ℓ = 0, μ = s²; ℓ = 1 | log(3πk) ≤ log(3εH²) = −6·10^14 ≤ log s² = −1.2·10^9; val = (1 − s²)·xCap (equality); at ℓ = 1, −s²·xCap ≤ 0 | holds | none |
| 3.8(c) factor | a = π/2 | 2k + 1/a = 2k + 2/π | the Check's constant | none |
| 3.9(a) mixed point | coordinatewise bound | (1 − s^5)·span/2 + s^5·span/10 + s^5·span/10 = span/2 − 0.3·s^5·span; 100εM ≤ s^5: log ≈ −6·10^14 ≤ −3·10^9 | interior | none |
| 3.9(a) wrong direction | weight 1 − v on y | point near hop(i)/v, H-coordinate ≥ 1.9/(ε·s^100), site within 2M + 1 | far outside (the Check) | none |
| 3.9(b) load and claim | vol a ≤ H², width ≥ 1 | 2H²ε³ ≤ s^18: −1.8·10^15 ≤ −1.08·10^10; s³ + 10^4·s^10 ≤ s² ⇔ s + 10^4·s^8 ≤ 1 | valid | none |
| 3.9(c) count | #D ≤ 1/s, 2N ≤ 1/s | s^(−1)·s^(−1)·s^(−8) = s^(−10) | holds | none |
| 3.9(d) table fee | ⌈s^(−4)⌉ | #Bis·k ≤ 2s^(−4)H²: log 2.4·10^9 ≤ log s^(−8) = 4.8·10^9; s²G² ≤ s/2: −1.2·10^9 ≤ −6·10^8; 2H² ≤ s^(−3)/2: 1.2·10^5 ≤ 1.8·10^9 | V ≤ ρ + L·V + s | none |
| 3.9(e) capacities | shape with no slots | xCap = 0 = vol a, the empty sum | holds | none |
| 4.10(a) | e = id; a cross-colour swap | cf_id(z, x) = [z = x]; the swap has a nonzero cross-colour coefficient | swap not in Hom | none |
| 4.11(c) stroke inequality | q = v, d = 0, b = 1; q at the top of strokes | 1 ≤ 1 + s^8(1 − v); q ≤ 2ε² ≤ s^8/2 ≤ s^8(1 − q); b(q/v − 1) ≥ −\|b\|s^10 ≥ −\|b\|s^8(1 − q) | delay 1/v, fee (\|d\| + \|b\|)·s^8·vol a; with depth b·v the right side is s^8(1 − v) + v² ≪ 1 | none |
| 4.12(b) | b = 2v, ℓ = s² | (xCap − val) + 12v·xCap ≤ (2s² + 12ε²)·vol a ≤ 14s²·vol a; log 14s² = −1.2·10^9 ≤ log 1/N = −6·10^4 | loss vol(a)/N per step, 2·vol(a)/N in all | none |
| 4.13(b)–(d) | vol a ≤ H; vol a = 0 | s^8H² ≤ 1: −4.8·10^9 ≤ 0; 2G^64 ≤ N: 384.3 ≤ 6·10^4; fees 0 against dust > 0 | (b), (c) from (d) | none |
| 4.13 closing remark | φ = s^8·vol a, ψ = 2·vol(a)/N | ψ + 6φ = 2·vol(a)/N + 6·s^8·vol a | agrees with SimultaneousFeasibilityOfPricesPartIII §4.13(f)(ii) | none |
| 5.14(c) | c = d − 2δ\|d − e\|; d = e | c ≤ d − q(d − e) on [0, 2δ]; 2δ\|d − e\|·vol S ≤ \|d − e\|·H·δ as 2G² ≤ H; leak = Hεs^20: log −6·10^14 ≤ log s^5 = −3·10^9; fee 0 at d = e | holds | none |
| 5.15(b) | V₁ = V₂ covering, w₁ = w₂ = c = 1; one sector; c = 0 | left 2·beam vs right 1·beam; (a); empty sum ≡ 0 | interior-disjointness needed (the Check) | none |
| 5.16(a), (b) | 𝒯 = 0; −𝒯; σ = id; Missing 𝒯 | O_0 f = 0; O_𝒯 + O_(−𝒯) = O_0 = 0; post(id, 𝒯) = 𝒯; O_𝒯 f ≡ 0 | holds | none |
| 5.17(a) fan | sizes | #Bis·#r·#rows·#slots·#D on both sides | bijection of equal finite sets | none |
| 5.17(b) festival | L ≥ 1, ρ ≥ 0 | V ≤ ρ + L·V + s trivially | content only for L < 1 (the Check) | none |
| 6.18 | 0 against s | 0 ⊲_0 s; s ⊲_d 0 ⇒ H(s) ≤ d; two listenings at s^5 give 2s^5 | listening not symmetric | none |
| 6.19(a) | J = K; J = ∅ | proj_K x ≡ x transparent ⇒ H(x) = 0, cap(K) ≤ cap(K); H(x) ≤ cap(K) | consistent with cheapness | none |
| 6.19(b), (c) | Φ = Ψ; a with no slots | 0 ≤ 3s³·vol a + 2d; vol a = 0, all tracks 0 | holds | none |
| 6.20(a) slopes | fuel vs cell | 2/(εs^100) − s^100/(2ε) ≥ 1/ε; log 1/ε = 6·10^14 > log 2d ≤ 6000.3; centre hop(i) instead: 2·half ≤ 2 ≤ 2d | disjoint; division by v needed (the Check) | none |
| 6.20(d) | Square(0, 0, 0, 0) | c = 0, both sides 0 | holds | none |
| 6.21(c) | losses 2s^5 each; go loss | 3s³G² + 4s^5 ≤ s² ⇔ 3sG² + 4s³ ≤ 1: log 3sG² = −6·10^8 < 0; s^8G² ≤ s^5: −4.8·10^9 ≤ −3·10^9 | holds | none |
| 6.21(d) | decomposition | H((x − go y, ω)) ≤ vol S + s^5, + s²; s^5 + s² ≤ 2s² ≤ 1/H: −1.2·10^9 ≤ −6·10^4 | ≤ vol S(r) + dust | none |
| 6.22(a) | the four listenings; the exact lines p = ua x, q = ub x, m = uc x + ac u, n = v | s^5 + s^5 + 2s^5 + 2s^5 = 6s^5; syndromes 0, last column y + response(x) | as stated | none |
| 6.22(b) | slide(id, 0) with Missing; slide(slotMul σ, id) at post(σ, 𝒯_a) | O_a(0) ≡ 0 ≡ O_a f; O_(post(σ, a)) f ≡ σ ∘ O_a f | quiet | none |

## Filed text

| filed section | where in the roadmap | how carried |
| --- | --- | --- |
| Scope (family, chain to the realization theorem, six layers) | Summary; Conventions, "The family and the numbering of its suppliers"; Downstream consumers (the chain); Comparison with the manuscript (opening sentence) | reworded, moved |
| Deep terms | Conventions, "What carries depth" | corrected: RT-SimultaneousArithmeticRealizationPartII~2b/C01. The filed text reads "No world rule, prism statement, estate or zero of a zeta function occurs in this part's files". The roadmap now says no prism statement or zero of a zeta function occurs in a statement, and world rules and estates occur only in the WAPI clause of 1.1(f)(ii) |
| What the statuses mean | Conventions, "Sources and status"; the comparisons in 1.1, 1.2, 3.6, 6.18 | reworded; 1.1's comparison now names EntropyAndSourceCoding §1.4 by id |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded. SF-I §§1, 5: cited at SimultaneousFeasibilityOfPricesPartII §§0.1 and 0.5. AP, AP-II and Part I at the family's ids, unsigned on the dependency lines (Unresolved 1). SF-III at its own ids §§1.3, 2.4 |
| Notation | Conventions, "Notation", "Symbols inside this part", "Words with other meanings" | reworded |
| Scale facts (F1)–(F5) | Conventions, "Scales" | same; SF-I §5 cited: SimultaneousFeasibilityOfPricesPartII §0.5 |
| §1 | 1.1(a)–(e); (f) added | reworded |
| §2 | 1.2(a)–(d) | reworded |
| §3 | 2.3(a)–(c) | reworded; SF-I §1 cited: SimultaneousFeasibilityOfPricesPartII §0.1 |
| §4 | 2.4(a)–(c) | reworded; the definition of traffic cited: PressureLawsAndTaggedPacketsPartIV §2.2, which states its three clauses as filed |
| §5 | 2.5(a)–(d), with 2.24 | reworded; the null pile's fresh desk from 2.24 |
| §6 | 3.6(a)–(e) | reworded (τ + {root w} for the filed τ + {w}; same statements) |
| §7 | 3.7(a)–(c) | reworded (τ + {root w}) |
| §8 | 3.8(a)–(c) | reworded |
| §9 | 3.9(a)–(e) | reworded |
| §10 | 4.10(a)–(b) | reworded; SF-I §1 cited: SimultaneousFeasibilityOfPricesPartII §0.1 |
| §11 | 4.11(a)–(c) | reworded |
| §12 | 4.12(a)–(b) | reworded (τ + {root w}) |
| §13 | 4.13(a)–(c); (d) added | reworded; SF-I §5 cited: SimultaneousFeasibilityOfPricesPartII §0.5 |
| §14 | 5.14(a)–(c) | reworded |
| §15 | 5.15(a)–(b); (c) | (a), (b) reworded; (c) cited: ActivationOfProjectedProductsPartII §§3.12(d), 4.16(d), 3.13(c) |
| §16 | 5.16(a)–(b) | reworded |
| §17 | 5.17(a)–(b) | reworded |
| §18 | 6.18(a)–(b) | reworded; the comparison now names EntropyAndSourceCoding §1.4 by id |
| §19 | 6.19(a)–(c) | reworded (τ + {root ω}) |
| §20 | 6.20(a)–(d) | reworded |
| §21 | 6.21(a)–(d) | reworded |
| §22 | 6.22(a)–(b) | reworded |
| §23 | Comparison with the manuscript, items 1–9 | reworded; item 2 adds the page of rule (4), p. 221; item 6 carries e_22 as filed, with e_j defined |
| Why it matters (end goal) | Summary, first two sentences; the draft pull request body above | reworded |
| Known sources | References (the package's `sources.toml` records both works) | reworded |

No filed statement is NOT CARRIED. The one `corrected:` row repeats the earlier repair's finding id.

## Beyond the filed text

- As in the accepted package:
  - 1.1(f) (Grading gives a good flow);
  - 2.24 (the fresh desk of every kit, with its witness);
  - 4.13(d) (the fees before enlargement) and the derivation of the closing remark's ψ + 6φ from SimultaneousFeasibilityOfPricesPartIII §§1.3 and 4.13(f);
  - the proof clause of 2.5(d) and the Checks;
  - SimultaneousFeasibilityOfPricesPartII §§0.1, 0.5 and 0.12(e) in place of the filed SF-I citations and the wallet bank;
  - PressureLawsAndTaggedPacketsPartII §1.3 for the route of 2.24;
  - the needs-line extensions of the red-team repairs (PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.11, ActivationOfProjectedProducts 3.7, 3.8, 4.11, 5.12, ActivationOfProjectedProductsPartII 2.8, SimultaneousFeasibilityOfPricesPartII §0.5).
- Added in this port: the id EntropyAndSourceCoding §1.4 in the four comparison passages. The filed text names the same section as "the addition to EntropyAndSourceCoding Layer 1 in PL-V §2's Needs". I read it at the PressureLawsAndTaggedPacketsPartV head.

## Doubts about the filed text

- No new doubts. No statement was changed in the port.
- The filed citations of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealization cannot be checked against a roadmap text: none exists in the repository (Unresolved 1).
- The filed status "proved in the collection's Lean development" for §§1–22 was not re-checked in this port (Unresolved 3).
- The scale facts are consistent, but (F2) forces s ≤ 10^(−6·10^8), so the bound s ≤ 10^(−6) of (F1) is far from sharp. The README's Checks that compute at s ≤ 10^(−6) (for instance 14s² ≤ s^(1/10^4)) remain true for the forced range. Not a defect.

## Suspicious passages

None found in the files read.


Pull request: #8905 (roadmap/simultaneous-arithmetic-realization-part-ii at dedb123)

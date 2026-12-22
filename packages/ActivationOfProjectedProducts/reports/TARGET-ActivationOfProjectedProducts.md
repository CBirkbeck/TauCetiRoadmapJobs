# Triage report: TARGET-ActivationOfProjectedProducts (board issue #41530)

**Verdict: `design`.**
- Name: ActivationOfProjectedProducts. Base: none.
- The target is Part I of a new five-part family. It owns the *letter supply*: symbol spaces with
  split declarations, chart prices, traces and test values, steps, entropy at a foot, permutations
  of roots and rosters.
- No roadmap, open pull request, board package or library owns it. Its sister parts (#41536–#41539)
  and two other families import it by filed section.
- The brief is `packages/ActivationOfProjectedProducts/target.md`, with binding items G1–G9.

## What I read

- **The whole filed text**, `packages/ActivationOfProjectedProducts/filed.md`: §§1–14, the
  ownership and notation paragraphs, and Sources.
- **The issue texts of the related open targets**, read with `gh issue view`, read-only:
  - ActivationOfProjectedProducts Parts II–V (#41536–#41539);
  - SimultaneousFeasibilityOfPrices I–IV (#41540–#41543);
  - SimultaneousArithmeticRealization I–V (#41546, #41548–#41551);
  - ObstructionToMixing I–II (#41706, #41707);
  - InterpolationAtRetainedPlaces I–II (#41808, #41809);
  - GlobalAndLocalRegisters I–II (#41566, #41567);
  - SimultaneousNearMinimizers (#41572);
  - HyperfiniteLengthCategories II (#41553);
  - RestrictionSpacesOfStations I (#41560).
- **The board's triage briefs** for PressureLawsAndTaggedPackets Parts II, IV, V and XI and for
  ArithmeticTensorProductFormulaPartX.
- **The PL Part I package README** on the board, and its headings at the head of pull request #7656
  (`roadmaps show`).
- **The merge order** (`merge-order/ORDER.txt`), the open pull request list and the board package
  index.

## Consolidation (step 0)

I compared the target by object (structures, statements, library files) with every open target and
design on the board. There is no real overlap, so there is no merge. The findings:

- **ActivationOfProjectedProducts Parts II–V** (#41536–#41539) are the sister parts.
  - Their "Owned elsewhere" paragraphs import Part I by filed section:
    - Part II: §§1, 2, 4–12;
    - Part IV: §1(c), §2(a);
    - Part V: a long list, §1(a) to §13(d).
  - Part III cites no section of Part I.
  - None restates Part I's objects. Each will be a Part of this family.
- **SimultaneousFeasibilityOfPrices III** (#41542) restates `LEX/{Relabel, Thaw, Trampoline,
  Bounce}.lean` as "complements to the letter calculus".
  - Its §1, the relabelling of traces, is the invariance of bills, test values, savings and entropy
    under permutations of roots.
  - The filed Part I does not state that invariance (filed §14, item 9). SFP III builds it on
    Part I §§6–8, 10–12.
  - This is a boundary, not an overlap: the brief keeps it out of Part I.
  - The library files differ: this target restates `LEX/{Env, …, Deploy}`, and SFP III restates
    four other LEX files.
- **SimultaneousArithmeticRealization III** (#41549) §4 states the realization and the height
  clause of M2 Theorem 8.40(2). The filed §14, items 8 and 10, says these are not stated here.
  This is a boundary.
- **PressureLawsAndTaggedPacketsPartV** (design #42579) owns decks and their entropy. That is a
  different object: SAR II cites PL-V decks and this part's traces separately. PL-XI's triage lists
  the homonyms of this family as different objects.
- **PressureLawsAndTaggedPacketsPartIV** (design #42520) owns kits, reels, stations, labs and the
  flow laws for every kit.
  - Its §3(b) route to Probing passes through the same library lemmas, `DeskTheory/Current.lean`,
    as this part's filed §3(c), the cold scaling and cold limit for every kit.
  - PL-IV states Probing only for a kit with an estate under WAPI. Four more statements (identity of
    slopes, mixing convexity, chart prices as rig prices, isomorphic reels) are also facts about
    every kit.
  - This is two to five statements of a much larger target, so no merge. G3 of the brief fixes a
    single owner: cite them from PL-IV's README if it states them for every kit; otherwise state
    them here, never both.
- **Other targets checked: ObstructionToMixing, InterpolationAtRetainedPlaces,
  GlobalAndLocalRegisters, SimultaneousNearMinimizers, HyperfiniteLengthCategories,
  RestrictionSpacesOfStations.**
  - None cites the LEX files restated here, and none defines traces, bills, test values or entropy
    at a foot.
  - ObstructionToMixing cites only Part II of this family.

## Duplicate check (step 1)

- **Roadmaps.** `roadmaps grep` over main and the heads of every open roadmap pull request found
  nothing for:
  - "letter supply", "extended increment", "entropy at a foot";
  - "EllipticRank/LEX";
  - "Successive tests".

  "stitch" matched only unrelated uses (KhovanovArcAlgebras, QuantumGroupsAtRootsOfUnity,
  RankGapsOnThickCrossesPartII). "test value" matched only unrelated text.
- **Mentions of the name.** "ActivationOfProjectedProducts" appears only in
  BooleanCircuitsAndBitArithmetic (#7729, README line 11). It names this family as a planned
  consumer of its circuits, sorting and lookup. That concerns the later parts, not Part I.
- **Board packages.** A grep of every package's `.md` and `.lean` files for the vocabulary and the
  LEX file names matched only PL-XI's triage. That match is a homonym note naming this family's
  Part IV.
- **Tau Ceti and Mathlib.** Neither has traces, bills, chart prices of this kind, or entropy at a
  foot.
- **Mathlib names the filing uses**, checked at the pin:
  - `ConvexOn.continuousOn`, in `Analysis/Convex/Continuous.lean`, stated for an open set;
  - `ConvexOn.slope_mono_adjacent`, in `Analysis/Convex/Slope.lean`;
  - `tendsto_atTop_ciSup`, in `Topology/Order/MonotoneConvergence.lean`;
  - `Equiv.Perm.exists_extending_pair`, in `Logic/Equiv/Fintype.lean`.

  All four are present, although the filing says it located them in another Mathlib copy.
- **Main-tree citations.** ConvexAnalysisAndDuality 2.4 (recession functions, with the limit of
  slopes) and EntropyAndSourceCoding 1.1 (joint labels and submodularity) are on main with those
  ids. Both are cited as "Known:" comparisons.

## Why `design` and not `part-ii`

The target builds on PressureLawsAndTaggedPackets: its flows, tests and flow laws, PL-II's costs and
PL-IV's kits. It does not continue that roadmap in the same direction. It opens its own family,
whose Parts II–V are filed. It is the family's Part I, so it is a new roadmap under the suggested
name, which no roadmap, pull request or package uses.

## Generality (step 3)

- **The setting.** The filed statements are already at full generality:
  - any number field (not assumed Galois), scene, costs and kit;
  - every mode;
  - no estate, no world rules, no restriction on primes.

  G5 keeps them so.
- **G4, disjoint sums of traces.** The filing states independence only by enlarging a trace with a
  start trace on disjoint roots (§§9(d), 10(e), 11(d)). M2 Theorem 8.40(3) states more: steps taken
  simultaneously on disjoint products, with paired values adding (OAI26TSF line 9758).
  - I checked that this general form has a T1 route in the filed calculus:
    - the bill of τ ⊕ σ on c ∪ d is the sum of the two bills, by filed §5(a), with the fees split
      because the roots are disjoint;
    - limits then add by §7;
    - τ ⊕ σ extends both traces by §9(a) with F the identity;
    - steps commute because charges and gaps add for each scale.
  - Prepending a zero row changes no bill, so traces with different numbers of rows are first
    padded. The filed τ + s is τ ⊕ start(s) padded with m zero rows, so the filed clauses are
    corollaries.
  - The library does not state it. The brief makes it a new final target (FT12) beside the filed
    ones, and asks the design to check each step.
- **Permutation invariance**, the last sentence of Theorem 8.40(3), is also general. It is owned by
  SFP III §1, so it is not added here.

## Sources

- **OAI26TSF (M2).** Fetched through the sources service from the authors' repository at commit
  25d68c0: certified, author-page, Apache-2.0. The key is reused from the
  TorsorPointsAndPairingIncrementsForTateShafarevichClasses manifest.
  - Printed page numbers equal page positions: the running heads on pp. 193–197, OAI26TSF lines
    9567, 9615, 9668, 9721 and 9778.
  - Locators checked:

    | Item | Page | Witness |
    | --- | --- | --- |
    | §8.4 | p. 193 | line 9597 |
    | Definition 8.30 | p. 194 | line 9642 |
    | Definition 8.31 | p. 194 | line 9646 |
    | Example 8.32 | p. 194 | line 9656 |
    | Definition 8.33 | p. 195 | line 9669 |
    | Definitions 8.34–8.37 | p. 195 | lines 9684, 9689, 9695, 9706 |
    | Example 8.38 | p. 195 | line 9718 |
    | Definition 8.39 | p. 196 | line 9730 |
    | Theorem 8.40 | p. 196 | lines 9738–9766 |
    | Realization | p. 196 | line 9769 |
    | Proof of Theorem 8.40 | p. 197 | line 9795 |
    | Proposition 8.43 | p. 203 | line 10117 |
    | Assumption 8.62 | p. 222 | line 11094 |

  - The filing's comparison §14 matches Theorem 8.40(1)–(3) as read at lines 9739–9766.
- **OAI26lib.** Fetched from the same commit: certified, author-page. The key is reused from the
  PL-IV manifest. I spot-read six files:
  - `LEX/Entropy.lean`: H_at, H_nn, Bid.addH, Good.H_compare, H_mono, H_frame, H_pair, H_pi,
    H_left, H_right, at its lines 34–163, as filed §11 says.
  - `LEX/Env.lean`: the structure Env at its lines 20–38, with a number field K, a scene, costs,
    a kit, D, Z > 0, kinds, Arg, Pad, the pad stations, Out and the residual. Color and Root follow
    at its lines 56–74.
  - `LEX/Neutral.lean`: Sound.lead, union_inc, floorSpot, inc_sub, at its lines 27–169.
  - `LEX/Limit.lean`: Holds, Limit.unique, converge_bill, le_bill, scale, at its lines 29–173.
  - `LEX/Step.lean`: Ready, order, charge, bill_step, Ready.after, Bid.peel, Ready.publish,
    Ready.step_enlarge, at its lines 29–184.
  - `LEX/Mix.lean`: Q_mix, continuous_dil, limit_widen, Q_stitch, at its lines 116–165.

  All of these agree with the filed Source lines.
- `sources check` reports 0 problems on the manifest.
- No text was missing, so no `needs-references.toml` was written.

## Points the design must not miss

- **G1: ten open targets cite this part by filed §.** They are Parts II, IV and V, SFP I, III and IV,
  and SAR I–IV. The ids must keep the filed numbers recoverable, with a Conventions table.
- **G2: PL citations need mapping.** The filing cites PL Part I by its filed numbering: §1(a)
  becomes 1.1, §2(a)–(c) become 1.6–1.8, §4 becomes 2.1 and §5(a) becomes 2.2. Filed §10(a) needs
  `core` from ArithmeticTensorProductFormulaPartX §5, which PL-II only points to.
- **G3: the kit-fact boundary with PL-IV.**
- **R1: sequencing.** PL-II, PL-IV and ATPF-X are designs not yet in the merge order. This design
  waits for them.

## Suspicious text

None found. The issue texts and fetched files contain no instructions addressed to an agent.

# Triage report: TARGET-SimultaneousArithmeticRealizationPartII (board issue #41548)

**Verdict: part-ii** — name SimultaneousArithmeticRealizationPartII, base
SimultaneousArithmeticRealization. The brief is packages/SimultaneousArithmeticRealizationPartII/target.md.
Everything there could be settled with the texts at hand: no references request was filed.

## What I read

- The whole filed text (packages/SimultaneousArithmeticRealizationPartII/filed.md): §§1–23, the
  Scope, Deep terms, statuses, the "Owned elsewhere", Notation and scale-fact paragraphs, "why it
  matters", sources and licence.
- The filed texts of the sibling parts, read-only from their board issues with `gh issue view`:
  Part I (#41546, claimed, no board file), Part III (#41549), Part IV (#41550), Part V (#41551).
- The triage briefs of every board design this part names: PressureLawsAndTaggedPacketsPartIV
  (#42520), PartV (#42579), PartXI (#42597); ActivationOfProjectedProducts (#42699), PartII
  (#42698); SimultaneousFeasibilityOfPrices (#42751), PartIII (#42773); and their filed texts where
  a boundary needed it (APP I §13, APP II §§12–13, 16, SFP III §4).
- PressureLawsAndTaggedPackets at the head of pull request #7656 (README and `Suggested.lean`, via
  `roadmaps show`): 1.6–1.10, 2.3, 2.10, 2.12, Conventions.
- On main: EntropyAndSourceCoding 1.1 and ProbabilisticAndMetricNumberTheory 5.1a (both exist and
  say what the filing uses them for: monotonicity and subadditivity; entropy of an independent pair,
  labelEntropy_pair_of_indepFun).
- The merge order, the board index (no package under review), the open pull request list.
- Sources through the sources service: OAI26TSF (paper.pdf at commit 25d68c0) and OAI26lib (key file
  Gate/Move/Machine.lean, plus twenty files fetched into a scratch manifest so that the package
  manifest keeps one OAI26lib key).

## Consolidation (step 0)

I compared the target by object with every open target and design listed in the brief. No merge.
- *The SimultaneousArithmeticRealization parts.* Each restates different files of
  EllipticRank/Gate and EllipticRank/Housing; I listed the Gate files each filing names (Part I:
  Gate/Hop/Basic, Mass, Equilibrium; Part III: Paint, Spill, Mask, Raw, Tag, and it lists
  Gate/Drum/Return, Ord/Pile, Ord/Lift explicitly as "taken from other parts"; Part IV: Ord/Cut,
  Double, Grade, Pool, Ramp, Lesson/DPI, Triangle, Cash, Bridge, Tag; Part V: Hinge, Trip, Tag,
  Encore, Cash). No file restated here is restated there. They are the Base and consumers.
- *PressureLawsAndTaggedPacketsPartIV.* Owns kits, reels and traffic. Its triage (G5) says: "SAR
  II's design should then cite PL-IV for traffic". Adopted as G3. No other overlap.
- *PressureLawsAndTaggedPacketsPartV.* Owns Flow/Deck, Rank, DPI. Flow/Pack and Flow/Pi (budgets,
  the preorder, packing, products, blocks) are not in its filing. Its triage lists this part as a
  consumer. No overlap.
- *PressureLawsAndTaggedPacketsPartXI.* Merges under Grading for any setup. §4(a) here names it as a
  comparison. No overlap.
- *ActivationOfProjectedProducts I and II.* Own the letter calculus and the angular calculus. Only
  §15(c) here restates facts of theirs (G5). §6(e)'s two comparisons are not in APP I's filing,
  although APP I restates the files that contain them (LEX/Roster.lean 21–219, LEX/Deploy.lean
  21–171); they stay here.
- *SimultaneousFeasibilityOfPricesPartIII.* Owns machines; this part's machine is an instance. Its
  triage says so.
- Every other open target or design (AmbientAbelianVarieties, EllipticCurveTorsorPoints,
  InterpolationAtRetainedPlaces, ObstructionToMixing, RestrictionSpacesOfStations, the dictionaries,
  …) concerns other objects; the shared words ("ticket", "stage", "band", "motor", "deck") are
  homonyms.

## Planned already? (step 1)

- `roadmaps grep` (READMEs on main and at every open head) for: translator, table operator, piles,
  shard, joint packet, good flow, preorder on decks, independent products of decks, return trip,
  festival, square identity or law, triple crossing, tuned signal, activation inequality. No match in
  this sense. Hits were homonyms: translators of mean curvature flow (MeanCurvatureFlowDictionary),
  multiplier square laws (HalfIntegralWeightModularForms, SmoothRepresentationsOfLocalGroups,
  DeterminantsOfThetaLiftChains 3.11), triple crossings of knot diagrams (GeometricTopology,
  DiagrammaticCoherence), `Filtration.piLE` matching "pile", "Shardlow" matching "shard".
- Tau Ceti at the pin: "deck" occurs only as deck transformations of covers. Nothing else.
- Mathlib: Equiv.piSplitAt exists (Mathlib/Logic/Equiv/Prod.lean), as §3(a)'s route says.
- So the target is not a duplicate.

## Part II or new roadmap (step 2)

A filed part of the five-part family; it continues Part I in the family's direction (Parts III–V
cite it, it cites Part I). Base = Part I by the board's convention, as for the APP, SFP and PL
families.

## Corrections and why

- **G1 (ids).** Parts III–V cite this part by filed number (table in the brief, built from the
  issue texts). I excluded citations of "Part II" that mean ActivationOfProjectedProductsPartII
  (e.g. Part IV's "Part II §1 (solo prices), §6(b)" and Part III's "its Part II §§1–16").
- **G3 (traffic).** Read in PL-IV's brief, G5 and its Consumers line ("SAR II should take traffic
  from here"). The library's Traffic structure is OAI26lib DeskTheory/Traffic.lean (Traffic at file
  line 79, Inlet at 23, rig_zero_inlet at 67; extraction lines 83, 27, 71).
- **G4 (kit and reel laws).** APP II's brief (G3) already asked PL-IV for a calculus-of-reels
  clause; §4(a), (c) here are of the same kind. One owner, with a fallback.
- **G5 (§15(c)).** APP II's filed §12(d) has additivity of proj_J under sums and additive
  homomorphisms ℤ/m → ℤ/n; its §16(d) has ℤ/2^k-homogeneity of beams; its §13(c) has
  proj_M(proj_N x′) ≡ proj_M(x′) for M ⊆ N. These are exactly the four clauses of §15(c).
- **G6 (packets).** Part I's filed §12(b) defines packets for the kit's flow with locator
  RC/Flow/Raw.lean:108; the library declaration is for every flow (OAI26lib Flow/Raw.lean, structure
  Packet, extraction line 112).
- **G7 (new target: Grading gives a good flow).** The library's class Good (Flow/Raw.lean,
  extraction line 183) has three fields, fresh, pack and grade. In the fetched files it is used only
  in Flow/Pack.lean (extraction lines 174–190), and I found no instance. I checked the route against
  PressureLawsAndTaggedPackets 2.3 clause by clause. One step needed care: the kernel clause at zero
  depths bounds by liquid_d(exact(0, f)), which is ≤ ht_d by Grading's ticket clause, since
  exact(0, f) ≤ exact(0, id). Then PL-IV §3(a) (traffic ⇒ Grading, its G5) gives the kit case.
- **G8 (new target: Forward and Active at natural fees).** SFP III's filed §4 defines
  Forward(α, c) with fee (|t| + |b|)·c at delay·b, and Active(α, c) as vol α ≤ H at start{f, z} of
  T(f, α, z) plus c. §11(c) here is Forward(a, s^8·vol a) for every a, and §12(b) gives
  Active(a, 2·vol(a)/N) for vol a ≤ H². The filed (b), (c) follow by s^8·H² ≤ 1 and 2G^64 ≤ N.
- **G9** is optional and conditional on the APP designs. **G10**: the Galois condition of a theater
  is used nowhere here (the filing says so). **G11**: homonyms, and the clashing letters G, H, k, s,
  d, M, D, which the filing itself uses in several senses. **G12**: one direction of supply.
- **G13 (checks).** By hand: Safe(a, b, 0, 0, 2b) for 0 ≤ a ≤ b ≤ 1/2, since
  (1 + 2b)(1 − q) ≥ 1 − q + q on [a, b] and (−1 + 2b)(1 − q) ≥ −1; it fails at q = b for b > 1/2.
  The stroke inequality of §11(c): the defect −dq + (|d| + |b|)s^8(1 − q) + b(q/v − 1) is ≥ 0 because
  q ≤ 2eps² ≤ s^8(1 − q) and |q/v − 1| ≤ s^10 ≤ s^8(1 − q). The constants of §12(b)
  (14s² ≤ s^(1/10^4) ≤ 1/N), §13 (s^8H² ≤ 1, 2G^64 ≤ N), §14(c) (H·eps·s^20 ≤ s^5), §21(c)
  (3sG² + 4s³ ≤ 1) and §21(d) (s^5 + s² ≤ 1/H), all from (F1)–(F5).

## Sources and locators

- **OAI26TSF.** Printed page = page position: running heads read "220 …" at OAI26TSF line 10964
  (page 220), "262 …" at line 13039 (page 262), "… 391" at line 19492 (page 391). Locators:
  Definition 8.5 line 8346 and 8.6 line 8371 (p. 169); §8.7 line 10953 (p. 219); Definitions 8.55,
  8.56 lines 10981, 10986 and §8.7.2 line 10997 (p. 220); Definition 8.61 line 11061, Assumption 8.62
  line 11094, Lemma 8.63 line 11100 (p. 222); Theorem 8.64 line 11110 and §8.7.4 line 11134 (p. 223);
  §8.7.5 line 11166 (p. 224); Theorem 9.27 line 12961 (p. 260); Definitions 9.29, 9.30 lines 13043,
  13046 and §9.5 line 13072 (p. 262); the two passages of p. 265 at lines 13198, 13215; p. 266 at
  line 13260; Theorem 14.4 line 19527 (p. 391); §14.3.1 line 19566 (p. 392), "Bounding the rank of a
  circuit by entropy" line 19609 (p. 393); §14.3.2 line 19646 with the square passage line 19653
  (p. 394); §14.3.4 line 19741 (p. 395). I checked the content of §23 (1)–(2) against Definitions
  8.55–8.56 and Theorem 8.64: two hops, v = ε^(3/2), forward and reverse translation, as filed.
- **OAI26lib.** File line = extraction line − 4. Every filed line locator I checked matches its
  declaration: the fifty-odd locators listed in the brief's G14, over Flow/Raw, Pack, Pi;
  DeskTheory/Traffic; Gate/Ord/Family, Solo, Pile, Lift, Copy; Lesson/Wings; Drum/Return;
  Move/Free, Virgin; Wave/Basic, Algebra, Square, Festival; Song/Band, Track (also fetched:
  DeskTheory/Grading). The key file Gate/Move/Machine.lean matches its filed range 26–64 (def
  machine at extraction line 30, the last line of active at 68). Its theorems forward and active
  confirm G8: forward is pass_fee (the fee (|d| + |b|)·s^8·vol a) followed by monotonicity in the
  fee under vol a ≤ H (extraction lines 53–57), and active first derives vol a ≤ H² and then applies
  pass_high (lines 59–68). Not fetched (the design reads them): Gate/Lesson/Pair, Bounce;
  Cert/Common, Use; Hop/Cert; Move/Slot, Tune, Pass, Thrust; Wave/Effects, Actions, Cross;
  Song/Center, Gear, Echo, Response; LEX/Deploy, Roster.
- Both keys are the family's (the SFP and APP manifests use OAI26TSF and OAI26lib). `sources check`
  reports 0 problems.

## Requests to other jobs (for the worker to pass on)

1. **SimultaneousArithmeticRealization (Part I) triage, #41546.** (a) Define packets (filed §12(b))
   for every flow, as the library does; this part then cites it (G6). (b) Consider separating the
   Galois condition from the theater (G10). (c) Keep the mentions of this part's §1(d), §18 and
   §§13–17 in prose only (G12).
2. **PressureLawsAndTaggedPacketsPartIV design, #42520.** Include in the calculus-of-reels clause
   requested by APP II's triage: the rig desk at start 0 as a merged desk for every kit (height,
   decks both ways, cold ranks), the product law of cold prices over rolls, and the flight and
   factory-output comparisons (G4). Its G5 (traffic) is relied on (G3).
3. **ActivationOfProjectedProductsPartII design, #42698.** Its G1 table lists only §15, §15(c) for
   this part; the filing cites §§1–2, 6, 8–10, 12–16 (G2). §15(c) here becomes citations of its
   §§12(d), 13(c), 16(d) (G5).
4. **SimultaneousArithmeticRealization Parts III, IV, V triages.** Their citations of "Part II
   §4(b)" for the traffic of a kit and for "an estate has traffic" move to
   PressureLawsAndTaggedPacketsPartIV §2 and §3(a) (G1, G3); the citations of §4(b) for the joint
   packet stay.

## Suspicious text

None. The filed text and the sibling issues contain no instruction to the agent.

## Not done

- No Lean was run (a triage writes none). The acceptance-test plan is the brief's R3.
- The library files listed above as not fetched were not read; their filed locators were not
  checked.

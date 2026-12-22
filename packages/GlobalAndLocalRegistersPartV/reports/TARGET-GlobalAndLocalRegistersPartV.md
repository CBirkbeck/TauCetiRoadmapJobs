# Report: TARGET-GlobalAndLocalRegistersPartV (board issue #41571)

**Verdict: `part-ii`**, name GlobalAndLocalRegistersPartV, base GlobalAndLocalRegisters. The target is
the fifth and last part of the GlobalAndLocalRegisters family. It fills the delivery class of Part I
(§§12–15) on the models of Parts II and IV with the reads of Part III, and constructs the family's
headline, a delivery (filed §16(d)). No open target or design plans the same objects, and nothing on
main, at an open roadmap head, in Mathlib or in Tau Ceti owns them. No general target is added. One
precision is added from the library: the panes of pairs and graphs at every mode (C5). The brief
binds the design to conventions C1–C9.

## What was read

- The filed text, whole: `packages/GlobalAndLocalRegistersPartV/filed.md`.
- The family:
  - the board issues of Parts I–IV (#41566–#41569), read whole with `gh issue view` (read-only);
  - Part II's triage brief, sources manifest and report, on board pull request #42942 (head 7d8b3e5).
    Parts I, III and IV have no triage file yet.
- The suppliers' filed texts and triage briefs on the board:
  - HyperfiniteLengthCategories I, II, III, V;
  - RestrictionSpacesOfStations (Part I);
  - SimultaneousFeasibilityOfPrices (Part I).
- The other targets that name the family, read whole:
  - InterpolationAtRetainedPlaces I–V (#41808–#41812);
  - VerticalFluxReduction I–III (#42191–#42193);
  - ExtractionOfGaussianFlags I–II (#42163–#42164);
  - RestrictionToSynchronizedIntervals I and VIII (#42327, #42334);
  - InternalWeakCurves I–II (#42777–#42778).
- Sources, through the sources service, at openai/math commit 25d68c0:
  - the manuscript `paper.pdf` (OAI26TSF);
  - `FQ/Finish.lean`, the 36 files of `FQ/Kiln`, and `FQ/Mill.lean`, `FQ/Plant.lean`,
    `FQ/Chute.lean`, `FQ/Delivery.lean`, `Low/Compiler.lean` (OAI26lib).
  The extra library files went to a scratch manifest, so the package manifest keeps one OAI26lib key.

## Searches (consolidation and duplication)

- **`roadmaps grep`** (main 0a847de and 451 open heads):
  - no match for "GlobalAndLocalRegisters", "global and local registers", "FQ/Kiln", "compiler
    pairing", "delivery class", "Categories of global and local registers", "stockpile", "price
    reader" or "length category at";
  - "free bar" matches only bar resolutions (StableHomotopyKTheory, ClassicalAdicEtaleCohomologyPartII,
    K3BlochGroups);
  - "hyperfinite" matches only VonNeumannAlgebras, CategoricalOperatorAlgebras and
    InvariantDescriptiveSetTheory (hyperfinite factors and equivalence relations);
  - "register" in RankTestsAndBlockApproximation (#7661) is an auxiliary index set.
  None of these is the same object.
- **The board.** A search of the open board issues for "GlobalAndLocalRegistersPartV", "GLR-V" and
  "delivery" finds:
  - GLR I–IV: Part V only as the headline route;
  - IRP I–V: provision (6), "GlobalAndLocalRegistersPartV §16(d)";
  - RTSI VIII: "GLR-V §16(d)";
  - VFR III: "deliveries" of a menu (its §13), another object;
  - VFR II, EGF I–II, RTSI I: GLR I only.
  The board packages index lists no package under review. No other open target or design defines
  batches, panes, stamps, wallets of batches, heights of cold zones, reductions at labels, the gauge
  of an input, hush, mute, browse, stamp programs, the Kiln compilers, drop or a delivery.
- **Instances, not owners.**
  - RestrictionSpacesOfStations owns rolling actions (§8(a)), free bars (§9) and gauges (§17(b)).
    Its triage lists this part as a consumer of §§8(a), 9, 17, 17(b).
  - HLC III owns weights (§17).
  - InternalWeakCurves takes an arbitrary pair of length categories and a gauge as hypotheses.
  This part builds instances of all three; it is not a second owner.
- **SimultaneousFeasibilityOfPrices I.** Its triage (G1) lists this part as citing §§2–7 and 4(c), and
  names this part's wallet as a homonym of its own wallets. That matches C8.
- **Tau Ceti** (pinned): no internal types, length categories at a scale, price readers or gauges.
  The files matching "gauge" are gauge equivalences in topology and category theory.
- **Mathlib** (pinned):
  - `Countable.exists_injective_nat` (`Mathlib/Basic/Countable/Defs.lean`);
  - `Function.invFun` and `Function.leftInverse_invFun` (`Mathlib/Logic/Function/Basic.lean`).
  Both exist as the filing uses them (§12).
- **Comparisons.**
  - EntropyAndSourceCoding 1.1 "Joint labels and submodularity" is on main.
  - SlopesOfHermitianVectorBundles 1.4 "Degrees along a linear map" is at the head of pull request
    #3027, nested under RiemannHypothesisForDirichletLFunctions. Its clause (iii) is the comparison of
    degrees along a linear map with kernel and image.
  - Both stay prose (C3).
- **Name.** GlobalAndLocalRegistersPartV is used by no roadmap, pull request or other package.

## Checks

**Library anchors.** A scratch script compared every `name :line` pair of the filed Source lines with
the extraction (file line = extraction line − 4).
- All 218 dated anchors in `FQ/Kiln`, `FQ/Mill`, `FQ/Plant`, `FQ/Chute`, `FQ/Delivery` and
  `Low/Compiler` name the declaration at that line. The four reported misses are name lists whose
  first name sits at the line given (`Ready.count` :69, `low` :19, `lip` :16, `map` :32).
- In `FQ/Finish.lean`, `compiler` :16 and `delivery` :36 also check (OAI26lib line 20 and line 40).
- `FQ.delivery : Delivery` is a definition with no hypothesis, and its `budget` field is `rfl`.
- No file of the 42 read contains sorry, axiom or native_decide.
- The files set `synthInstance.maxSize 4096` (C7).

**Suppliers checked.** Each section and clause the filing cites was read where it stands.

| Supplier | What I checked |
| --- | --- |
| Part I | §5 has ready as a field, 1 ≤ A ≺ J (so A > 0) and D ≤ B. §10 Statement (i) makes 0, taps, blinds, sums, waits and stereos valid. §§12–15 define exactly the fields §16 fills, including mill (i)–(vi), plant (i)–(x), the yield's budget and the chute's clauses. |
| Part II | §§3(b), 14–16, as its triage lists them. |
| Part III | §1(b)–(d), §2(b)–(c), §3, §4(b), §7(a)–(b) (record, cold bound, step rule, monotonicity in depth), §8(a)–(d), §§11, 13. |
| Part IV | §1(b) (hurdle(cold) = 1, hurdle(hot i) = D); §3(b) (sources); §9(a), (c); §10(c); §11(a)–(c) (the nine operations and their zones); §12(d); §16(b)–(c); §18(b)–(c) (singing, raw plans, after); §19(b) (readiness of a batch, load, probe, read, cold depiction); §20(b)–(c). |
| HLC I | §§5, 7 (transfer, ℕˢ) and §§8–12. |
| HLC II | §§1–2, 11–12. |
| HLC III | §7(a)–(e), with (d): D(U, V) = dim(U ⊔ V) − dim V; §§14(a), 15–17, with the weight axioms of §17. |
| HLC V | §§2(b), 2(d), 4(e), 11(b). |
| RestrictionSpacesOfStations | §9 (Free(U, B, m)); §17(a)–(b). The grading with rebate there is filed §8(c) with labels the marks and depth res D. |
| SFP I | §2(c) (offer); §4(b)–(c); §5(a) (disc = 1/l, slack(v) = 1/M + v/G); §6(b)–(c); §7(a)–(f). |

**Routes re-derived.** These are written out in the filed routes, and I re-checked each step:
- **§3(b).** Read through the rates, the four clauses of Cut give four facts:
  - the dimension identity;
  - dim pane(high) = dim of the image of pane(x) under snd;
  - by the fringe and HLC III §7(a), (d), the image under snd lies in pane(high), so the two are equal;
  - the image of pane(low) under inl lies in the kernel of snd. Rank–nullity makes the two dims
    equal, so they are equal.
- **§4.** The honesty of reset(y, x) gives wallet(x) ≤ wallet(y) + L·(2diff − rate x − rate y) +
  slack. Since diff reads dim(U ⊔ V), this is lip·(leak(U, V) + leak(V, U)) with
  leak(U, V) = dim(U ⊔ V) − dim V. Cap and the reset at the pad bound the wallet between two moderate
  values.
- **§5.** (a) is split without earn. For (b), split with earn gives (1 − disc)(ht K + ht I) + r ≤
  ht(zone y); adding disc·(a) gives ht K + ht I + r ≤ (1 + disc)·ht(zone y).
- **§8(b)–(c).**
  - The marks' groups are disjoint, so at each place at most one φ_p is nonzero. Where it is, it is
    at most gap_i(chart), which uses the hot chart identity (C5). Elsewhere it is 0 ≤ gap_i.
  - A group has total weight 1, so ∫φ_p = c − dim of the image of red_p(zone y).
  - Exchanging the residue sum over the light marks with ∫, then adding §5(b), gives (c).
- **§11.** The honesty of cash, multiplied by 1 + d > 0, read through the rates, the charge and the
  wallet, gives the bound. The tiny term (1 + d)·slack drops by the On comparison.

**Library precisions (C5).**
- `pane_pair` (`Pair.lean`) and `pane_chart` (`Graph.lean`) take an eye and a mode. §8(b)'s route
  uses `pane_chart` at the hot modes through `gap_chart` (`GradeRed.lean`). The filed §§2(b), 3(c)
  write "pane" without subscript, so the README states both at every eye and mode.
- `stockpile` is the transfer of `prim`, the bundle with slot list `x.l.map seed` and x's
  coordinates. Its context is the offer of x's context (`prim_ctx` is `rfl`), so it is SFP §2(c)'s
  renaming.
- `Compile.lean`'s `trace_stamps` and `idc` reduce internal recursion and internal induction to
  `Nat.rec` and induction by the transfer tactic `standardize`. Hence C5's citation of HLC I §§5, 7.
- Filed §2(c) writes "pane_ω(u)" for pane_ω(y): a typo.

**Manuscript.** Printed pages equal page positions. The running heads were checked on pp. 280–290:
- Definition 10.13 starts at OAI26TSF line 13912 (p. 279);
- §10.2.2 starts at line 13936 (p. 279);
- Theorem 10.14 is at line 13949 (p. 280);
- "Subobjects of registers" is at line 13965 (p. 280);
- "Projecting the solutions" is at line 13997 (p. 281);
- Definition 10.19 is at line 14078 (p. 282);
- Definition 10.20 is at line 14093 (p. 283);
- the conclusion of the proof is at line 14438 (p. 290);
- §10.3 is at line 14464 (p. 290).

Definition 10.13's two height inequalities, with the factor 1 − e₁₅⁻¹ and the integral of the
deficits, and Definitions 10.19–10.20 agree with filed §17 items 3, 6 and 7.

## Why this verdict

- **Not a merge.** No open target or design plans these objects (Searches). The family's other parts
  cite only 6.16(d), and the consumers cite only 6.16(d) or Part I's classes.
- **Not a duplicate.** Nothing on main, at an open head or in the libraries owns them.
- **`part-ii` with base GlobalAndLocalRegisters.** This is the board's convention for a family's later
  parts. Here it is also a real supply: Part I's classes are what this part fills.
- **Generality.** Every statement is for every input, eye, mode, batch, arrow, label, valid command
  and zoom, and the construction has no hypothesis. The general calculi it instantiates (weights,
  free bars, gauges, compilers) are owned in full generality elsewhere. So no general final target is
  added. The only widening is to state the pair and chart panes at every mode, as the library does.

## For the worker

- No `needs-references.toml` was written: both sources are open and were read.
- Nothing suspicious was found in the fetched texts or issues. None of them contains an instruction
  addressed to the agent.
- Relay to the designs of the family and of the suppliers:
  - **Part I's design:** this part fills §§11–15 exactly as Part I's issue states them. C5 relies on
    §10 Statement (i) (0, taps and blinds are valid).
  - **Part IV's design:** this part cites §§18(b)–(c), 19(b), 20(b)–(c) as definitions it does not
    restate (C4). A renumbering there must be reported here.
  - **RestrictionSpacesOfStations' design:** the gauge of an input (6.16 via 3.8(d)) is an instance
    of its §17(b) and needs no change there.

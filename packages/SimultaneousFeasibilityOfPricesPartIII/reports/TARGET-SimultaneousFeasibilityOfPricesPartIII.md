# Triage report: TARGET-SimultaneousFeasibilityOfPricesPartIII (board issue #41542)

**Verdict:** `part-ii`, name SimultaneousFeasibilityOfPricesPartIII, base SimultaneousFeasibilityOfPrices.
The brief is packages/SimultaneousFeasibilityOfPricesPartIII/target.md; the manifest is
packages/SimultaneousFeasibilityOfPricesPartIII/sources.toml (two keys, both certified, `sources
check`: 0 problems). No references request: every text was readable.

## What I read

- The whole filed text (packages/SimultaneousFeasibilityOfPricesPartIII/filed.md): fifteen
  sections in five layers, with Needs, Source and Status lines.
- The triages of the two parts this one builds on:
  - ActivationOfProjectedProducts (packages/ActivationOfProjectedProducts/target.md, and its
    filed.md for the clause letters);
  - SimultaneousFeasibilityOfPrices, read from the commit of its triage on the branch
    chris-x23/TARGET-SimultaneousFeasibilityOfPrices (target.md, filed.md, sources.toml).
- PressureLawsAndTaggedPacketsPartIV's triage (G9, the order facts §1(o)) and
  PressureLawsAndTaggedPacketsPartV's triage (G7, G11, the planned entropy addition).
- PressureLawsAndTaggedPackets' README at the head of #7656 (`roadmaps show`), section 1.6.
- The board issues of every family member and of the targets that might cite or overlap this one
  (`gh issue view`, read-only): SFP I, II, IV; SAR I–V; APP II–V; GlobalAndLocalRegisters I–V;
  InterpolationAtRetainedPlaces I–V; VerticalFluxReduction I–III; SimultaneousNearMinimizers;
  ObstructionToMixing I–III; SamplingFromExpandingNets I–II; RestrictionSpacesOfStations I–VI;
  HyperfiniteLengthCategories I–VI; ExtractionOfGaussianFlags I–VI;
  RestrictionToSynchronizedIntervals I–VIII; EllipticCurveEnvironments I–III;
  LocalDifferentsThroughEmbeddings I–II; EllipticCurveTorsorPoints I–V; AmbientAbelianVarieties I–IV;
  DivisorClassesOnSurfacesOverFiniteFields II–III. `gh search issues` for the roadmap name.
- EntropyAndSourceCoding on main (Layer 1).
- The manuscript and thirteen library files through the sources service (below).

## Consolidation and duplication

**Citers of this part, by filed number** (extracted from the issue bodies):
- SFP IV (#41543): §3, §3(a)–(b), §§4–7, §4(4), §4(10), §6(3), §§8–10, §11(a), §12(a)–(c), (e),
  §13(a), (b), (d), (e), §14(a), (b), (d), (e), (f), §15(a), (b).
- SAR II (#41548): "SF-III = …PartIII §3 (trampolines, bounces), §4 (machines, Works, Forward,
  Active)"; its translator "is a machine (SimultaneousFeasibilityOfPricesPartIII §4)".
- SAR V (#41551): "…PartIII §§2, 5–7"; its §20 proves "the trip of q is ready (the sixteen
  hypotheses of SimultaneousFeasibilityOfPricesPartIII §6)"; §19(b) uses Pay of §5; §21(b) a quote
  of §7; §4 uses thawing (§2).
- SFP I (#41540): Part III §6 (its §13) and §13(c)–(d) (its §20), in prose.
- SFP II (#41541): names Part III only in the family paragraph (checked: no section number).

**Overlap candidates, compared by object.**
- *APP I.* Its triage's Boundaries put "Relabelling and thawing" in this part (§§1–2) and leave
  them out of APP. No overlap; APP is the supplier.
- *SAR V §§17–20.* The trip of a play is an expedition in the sense of §5; SAR V proves it ready.
  That is an instance, not a second owner of expeditions or readiness.
- *SAR II §13.* Its translator's machine is an instance of §4's machine.
- *SAR IV §1(e)* (library Gate/Lesson/Triangle.lean): a triangle inequality for covering signals
  at a clean start. I checked that it is the instance of §13(c) at τ = start(s ∪ t),
  A = roots(t, 0), signals −x, y, z (derivation in G3 of the brief, from APP §§9(c)–(d), 11(c)–(d)
  and SAR IV §1(b)). §13(c) holds on every trace and is not derivable from SAR IV §1(e). So this
  part owns the general triangle; SAR IV's triage is asked to state its §1(e) as a corollary.
  Not a merge: the rest of SAR IV is receipts, awards and tensorization.
- *Homonyms.*
  - Inside the family: SFP I's contract tickets (§7(h)), its Cut law and cut(f) ticket (§7(d), (h)),
    and its supply renaming (§11(a)).
  - Elsewhere on the board: "deal" and the Draw type in ExtractionOfGaussianFlagsPartV §9;
    stages in PressureLawsAndTaggedPacketsPartV and SAR I; "ready" in APP §10 and PL-IV §2.
  - Inside this part: "supply" and "side" each have two senses (G6).

**Searches on main and the open heads** (`roadmaps grep`, `--readme-only`, case-insensitive):
- `expedition`, `trampoline`, `wallet bank`: no match.
- `readiness`: only RankGapsOnThickCrosses and RankGapsOnThickCrossesPartII, another sense.
- `translator`: only SchemeAndStackFoundations, MeanCurvatureFlowDictionary and other unrelated
  senses.
- `Ruzsa`: AlmostPeriodicityAndBohrSets 3.1 (sets and measures), NilsequenceEquidistribution,
  GowersInverseTheorem; no entropic form on main.
- `reverse estimate|price of traces|relabel(l)ing of traces`: only HabiroCohomologyFoundations,
  another sense.
- `SimultaneousFeasibilityOfPrices`, `simultaneous feasibility|inventory theorem|Theorem 9.9`:
  no roadmap mentions the family; the Theorem 9.9 hits are Teschl's in HartmanGrobmanTheorem.
- `roadmaps overlaps SimultaneousFeasibilityOfPricesPartIII`: no such roadmap yet (expected).
- Pinned Mathlib: `Equiv.Perm.exists_extending_pair` is in Logic/Equiv/Fintype.lean
  (`[Finite α]`, any β), as APP §12(d) uses it.

**Why part-ii and not design.** The target is Part III of a filed four-part family. It continues
Part I in the family's direction: Part I states the wallet laws and banks, this part verifies the
laws at the wallets of states of an expedition, and Part IV builds the moves. The board's
convention for later parts (APP II–III, PL-II–XII) is `part-ii` with Part I as base. It is not a
duplicate and joins no other open job.

## Generality

**G4 (new final target).**
- IPC/Machine.lean defines Forward(α, fee) and Active(α, fee) for an arbitrary real fee
  (OAI26lib, IPC/Machine.lean, extraction lines 66–74).
- IPC/Reverse.lean states the trampoline and the reverse estimate only under Ready, with
  Forward(α, dust), Active(α, fee(vol α)) and vol α ≤ H (extraction lines 29–33 and 55–59). The
  last step closes fee + 6·dust ≤ 7·fee by its tactic (extraction line 64).
- The route uses nothing else, so the reverse estimate holds for every working machine with
  Forward(α, φ), φ ≥ 0, and Active(α, ψ), with error ψ + 6φ. The filed §13(b) is the case
  φ = dust, ψ = fee(vol α).
- I checked the four appending fees (1, (1 + |b|)φ ≤ 2φ, φ ≤ 2φ, (1 + |b|)φ ≤ 2φ) and the bounce
  arithmetic.

**G5 (readiness by clause).**
- IPC/Stationary.lean proves that the empty stage is a state with no readiness hypothesis
  (empty_state, extraction lines 45–56).
- Ready.start uses only clause (5), y_ht (extraction lines 65–69).
- So §15(b) is stated for every expedition. Weakening other statements is left optional.

## Routes checked by hand for this triage

- §3(b): the bounce arithmetic and the depth inequalities of both stitches.
- §10: linearity of a fresh ticket. This uses APP §13(c) (p(foot + z@t) = t·rate(raw s)), clause
  (13) at fee |t|·dust, and the supplier stamp (rate(s), dust) of SFP I §11(a).
- §13(b): as in G4.
- §13(c): the bids for L and R, the stitch to J, and the passage to G@0 + (x − x′)@1. I also
  compared it with the library statement (IPC/Triangle.lean, extraction lines 27–30: an
  AddCommGroup value type, A.stamp 0 = A, G = A + tap z, τ good for G, x, y live at A).
- §13(d): (b) for x − x′, then (c) on τ + {f}; a fresh seat at depth 0 adds 0.
- §15, the diag law: 2(rate + err) + (−rate + err) + 7·fee = rate + 3·err + 7·fee
  ≤ rate + G·(err + fee) for G ≥ 7.
- The scale facts used: G ≥ L³² ≥ l¹⁰²⁴ ≥ (10⁶)¹⁰²⁴; M ≥ G⁶⁴ ≥ 1; M ≤ M^(J⁴) = H;
  fee(u) ≥ dust for u ≥ 0.

## Sources and witnesses

**OAI26TSF (M2).** Fetched with the manifest at commit 25d68c0. The printed page equals the page
position (running heads checked: OAI26TSF lines 11917, 11963 and 12380).

| Item | Page | Witness |
| --- | --- | --- |
| Theorem 9.9 | p. 238 | line 11824 |
| Q6 | p. 239 | line 11882 |
| Q7 | p. 239 | line 11889 |
| hypotheses on successive tests | p. 240 | line 11918 |
| "Realizing expressions on the chosen inputs" | p. 240 | line 11939 |
| Definition 9.16 and the capacity requirement | p. 240 | lines 11953–11959 |
| "Linearity and repeated translation" | pp. 240–241 | lines 11960–11983; (1) at 11966, (2) at 11970, the reverse estimate at 11975, (3) at 11979 |
| the score bound for several demands | p. 241 | line 11984 |
| the paragraph on Q7 | p. 242 | lines 12017–12030 |
| Definition 9.21 | p. 246 | line 12263 |
| Definition 9.23 | p. 248 | line 12333 |
| the triangle inequality after Definition 9.23 | p. 248 | line 12337 |
| Definition 9.24 | p. 249 | line 12391 |

I compared the filing's correspondences in §6 (decorations ↔ (13), dummies, fuel, capacity,
linearity, translation of depths ↔ (3) and (4), directed absorption ↔ (15), the score bound ↔ (16))
with these passages; they hold as stated.

**OAI26lib.** The manifest key is fetched at IPC/Expedition.lean. Extraction line = file line + 4.
- Expedition is at line 22 (file 18), Pay at 62–69 (file 58–65), Ready at 72–106 (file 68–102),
  Reads/Quote/extra at 109–142 (file 105–138). These match the filed Source lines.
- The sixteen fields of Ready match the filed clauses (1)–(16).
- Read through the service at the same commit, without the manifest:
  - LEX/{Relabel, Thaw, Trampoline, Bounce}.lean;
  - IPC/{Machine, TestCast, Stage, Symmetry, Value, Reverse, Triangle, Diagonal, Cut, Deal,
    Stationary, Bank}.lean.
- Their declarations sit inside the filed line ranges: Relabel 21–233 of 236 lines; Thaw 22–94;
  Trampoline 23–47; Bounce 29–113; Machine 17–66; Stage 22–131; Value 25–62; Cut 20–139;
  Deal 25–126; Stationary 22–65.
- IPC/Stage.lean's Tag, Ticket, Supply, Stage, Safe, Symmetric, Linear, Absorbs, Sound and State
  (extraction lines 26–136) match the filed §8.
- IPC/Bank.lean states Ready.bank (extraction line 21), Part IV's headline.

## Not resolved here (for the design)

- Readiness clause (1) is `P.K.wt v = DeskTheory.wt E.K`, and clause (7) is
  `E.ht (D.raw s) ≤ P.cost s`. I did not open DeskTheory or LEX/Env, so I have not confirmed that
  these are "1/[K : ℚ]" and "ht/Z" as filed. G11 asks the design to check both.
- R1: APP I, PL-IV and SFP I must be accepted and ordered before this design can cite them.

## Suspicious text

None. The filed text and the issue bodies I read give no instruction to the worker.

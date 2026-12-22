# Triage report: TARGET-SimultaneousArithmeticRealizationPartV (board issue #41551)

**Verdict:** `part-ii`, roadmap SimultaneousArithmeticRealizationPartV, Base
SimultaneousArithmeticRealization. Brief: packages/SimultaneousArithmeticRealizationPartV/target.md.

## What I read

- The whole filed text (packages/SimultaneousArithmeticRealizationPartV/filed.md): §§1–25 with their
  routes, Checks and *Source:* lines, the Deep terms, Known mathematics, Notation, "why" and Known
  sources.
- The family's triage briefs: Part I (packages/SimultaneousArithmeticRealization/target.md) and
  Part II (packages/SimultaneousArithmeticRealizationPartII/target.md) on the board; Part IV's
  submitted triage (target.md and filed.md at the head ad56a6c of board pull request #42827, read
  with `gh api`, not checked out); Part III's issue body (#41549; no triage file yet).
- The supplier briefs on the board: SimultaneousFeasibilityOfPrices I–IV,
  ActivationOfProjectedProducts I, II and V, PressureLawsAndTaggedPacketsPartIII, PartIV and PartV
  (their G1 id schemes, and every paragraph that names this part).
- The issue bodies of the targets that cite this part: InterpolationAtRetainedPlaces I–V
  (#41808–#41812), RestrictionToSynchronizedIntervalsPartVIII (#42334), ObstructionToMixingPartIII
  (#41708, no citation of Part V).
- The merge order (only PressureLawsAndTaggedPackets, line 61, of the suppliers is in it).

## Consolidation and duplication searches

- **Open targets and designs, by object.** Hinges, gain, steadiness, bending, the centre and credit
  of a hinge, loot, duo decks, the squeeze, flatness from steadiness, Marked/Manuscript, Ink/Draft,
  seals, posters, glyphs, slot and table plays, the ceiling of an entry, the cast of a play,
  steadiness from a house, the trip, absorption and payment at the trip, readiness, quotes,
  choruses, voices, bookings. Only this family and its suppliers name these objects.
  - Part IV owns screens of a bill (its filed §13(e)), which the filed §5 here defines a second time
    (brief, G3), and the covering note (its §13(a)), whose library declaration Player.over sits at
    Gate/Hinge/Triad.lean:22, in a file this part restates from line 42. No other file is shared:
    I compared the *Source:* lines of Parts II–IV with this part's (Part III restates Gate/Tag/Start
    and Room, Part IV Gate/Tag/Competition and Line; this part Tag/Print, Ink, Seal, Poster, Pass).
  - The SimultaneousFeasibilityOfPrices briefs name this part as the one consumer of their two
    headlines and leave the composition "every ready expedition has a contract" to its §24
    (SFP II's Boundaries; SFP IV's Boundaries and Consumers). No overlap; G6 states the composition.
  - InterpolationAtRetainedPlaces I–V and RestrictionToSynchronizedIntervalsPartVIII take Audience as
    a hypothesis, "proved in SimultaneousArithmeticRealizationPartV §24(c)". Consumers.
  - Verdict on consolidation: no `merge-into`. The target shares suppliers and vocabulary with its
    family, as every part does, but no other target or design plans its statements.
- **Main and open roadmap pull requests** (`roadmaps grep`, `-i`): "Simultaneous arithmetic
  realization", "SimultaneousArithmeticRealization", "near-winner", "booking", "chorus",
  "expedition", "wallet bank", "inventory theorem", "Audience", "signed cell table",
  "steady pile|steadiness", "Steady\(", "EllipticRank/Gate", "Perform.lean": no match.
  "realization theorem": only a topology roadmap's realization of generalized maps (a name on the
  never-cite list; the brief does not name it). "hinge", "absorption", "translator", "optimal
  scores", "Production.lean", "Theorem 9.27": unrelated senses or other sources only.
  `roadmaps overlaps SimultaneousArithmeticRealizationPartV`: no roadmap of that name exists.
- **Board packages under review** (board-packages-index.txt): none of this family; no package
  plans these objects.
- **Libraries.** Mathlib at the pin: `convexHull_mono` (Mathlib/Analysis/Convex/Hull.lean, root
  namespace; a second `Convexity.convexHull_mono` lives in Mathlib/Geometry/Convex/Hull.lean),
  `ZMod.valMinAbs` (Mathlib/Data/ZMod/ValMinAbs.lean). Tau Ceti: no piles, traces, expeditions or
  bookings (its top-level folders were listed; none is about these objects).

## Why `part-ii`

The target is the fifth filed part of SimultaneousArithmeticRealization and continues it in the same
direction: it builds on the vocabulary of Part I and the tools of Parts II–IV and proves the family's
headline. By the board's convention the Base of every later part is Part I (as the triages of Parts II
and IV do).

## Generality (principle 3): what I read in the library

I fetched thirteen library files at commit 25d68c0 through the sources service (into a scratch
manifest; only the key OAI26lib is recorded in the package manifest) and read the hypotheses of the
terms behind the headline. Witnesses below are lines of the service's extraction, which are the
file's lines plus 4.

- **G4 (Rolling from an estate).** `Theater.House.rolling` is the pair of `h.estate.traffic` and
  `Pile.cap` (OAI26lib Gate/Run.lean, extraction line 47; file line 43). It follows a section
  `variable [WAPI]` (extraction line 41), unused in the term. `nil_steady` (extraction lines 30–39)
  precedes that variable. PressureLawsAndTaggedPacketsPartIV's triage (G5) records that an estate
  gives traffic with no WAPI. Part IV's triage (G4) proposes §13(g), Rolling iff traffic.
- **G5 (the trip under named hypotheses).** The house enters the readiness term only as
  `h.atSpace r`, `q.absorb h` and `q.pay_lot m h` (Gate/Trip/Ready.lean, extraction lines 35, 50,
  51); `absorb` uses it only through `q.steady h` and `h.rolling` (Gate/Trip/Steady.lean, extraction
  lines 74, 80); `pay_lot` only through `h.rolling` and `h.social` (Gate/Trip/Cash.lean, extraction
  line 100). Hence §§18(b), 19(d), 20(b).
- **G6 (ready expeditions have contracts).** `audience` takes the inventory theorem as a hypothesis
  and applies it to `(q.ready house m).bank` (Gate/Curtain.lean, extraction lines 35–45);
  `fullAudience` supplies `Inv.Palette.inventory` (Gate/Audience.lean, extraction lines 15–16). The
  composition for an arbitrary ready expedition is the general form; both SFP briefs assign it here.
- **G7 (Audience discharged).** Production.lean, extraction lines 32–37 (file lines 28–33):
  `prismAPI`, `Spectrum.wapi_of_prism`, then `Gate.fullAudience`. The same file composes the uniform
  fees into the prime count `PNT.Effective` (extraction lines 38, 48); the brief keeps that out of
  this part (G7, G8), as Part I's triage (G8) does.
- **Not generalised.** The six tags, the scale and the dial are parameters, as Part I's triage
  decides; the Galois condition on the theater's field is Part I's decision (Part II's triage, G10).

## Checks made

- **Scale inequalities** of the T1 routes, by hand (the list in the brief, G10): §3(e), (g), (h);
  §6(b), (c) (the library's own form at OAI26lib Gate/Hinge/Toll.lean, extraction line 73:
  2dust^64 + 4L·dust^48 ≤ dust^8·dust^8); §8; §9(c); §10(a); §12(b); §13(c); §14(a); §16; §20;
  §23(d), (e). All hold under the filed dial.
- **Library line numbers** (filed *Source:* lines are the files' own line numbers): Audience.lean:11,
  Curtain.lean:16–41, Run.lean:26–75, RunInitial.lean:14, Trip/Ready.lean:27–47,
  Trip/Steady.lean:25–77, Trip/Cash.lean:28–97, Hinge/Triad.lean:42–119, Hinge/Flat.lean:23–87,
  Hinge/Toll.lean:15–70, Tag/Pass.lean:29–115, Production.lean:27–44 and 28–33,
  Ambient/Perform.lean:14–19. All match. Part IV's triage (its G6) says the filing's numbers are
  "four short in every file"; that is the extraction's four header lines, not a shift of the
  filing. Part IV's design should keep the filed numbers (they are right) — I record this here
  because I cannot edit that brief.
- **Manuscript locators.** OAI26TSF: Theorem 9.6 at extraction line 11361 (page 228), Lemma 9.7 at
  11498 (p. 231), Theorem 9.9 at 11824 (p. 238), Theorem 9.27 at 12961 (p. 260), Definitions
  9.29–9.30 at 13043–13046, "Bounding the cost of adding a linear image" at 13066 and §9.5 at 13072
  (p. 262), "One repetition count for all optimizers" at 13491 (p. 270). Printed page numbers equal
  page positions (running heads at extraction lines 11823, 11869, 13439, 13500). OAI26BSD:
  Proposition 3.43 at extraction line 3077, on p. 63 (running head at line 3066).
- **The filed §25 comparison** was read against Theorems 9.6, 9.9, 9.27 and Definitions 9.29–9.30;
  it describes them correctly as differences, one line each.

## Sources

packages/SimultaneousArithmeticRealizationPartV/sources.toml records OAI26TSF, OAI26BSD and OAI26lib
(keyed by Gate/Curtain.lean), all from the authors' repository openai/math at commit 25d68c0,
Apache-2.0, licence class author-page, certified; `sources check` reports 0 problems. The keys are the
family's. No text was missing; no needs-references.toml was written.

## Notes for other jobs

- **Part I's design:** §15(e)'s pointer to §24(c) stays prose (a *Needs:* line would be a cycle).
- **Part IV's design:** keep screens in §13(e) and the covering note in §13(a) (this part recalls
  them, G3); its proposed §13(g) is what G4 cites; its filed library line numbers are correct.
- **SimultaneousFeasibilityOfPrices II and IV designs:** the composition "every ready expedition has
  a contract" is this part's §24(d); keep it out of their READMEs.
- **InterpolationAtRetainedPlaces I–V, RestrictionToSynchronizedIntervalsPartVIII:** cite the
  realization theorem as SimultaneousArithmeticRealizationPartV 5.24(c) under G1's scheme; §24(e)
  gives Audience with no hypothesis.

## Untrusted text

Nothing in the filed text, the issue bodies, the briefs or the fetched files asked me to run a
command, change files outside this job or contact a service. No suspicious passage.

# Triage report: TARGET-RankGapsOnThickCrossesPartII (#40651)

Verdict: **part-ii** of RankGapsOnThickCrosses, name RankGapsOnThickCrossesPartII, no owner.
Deliverables: `packages/RankGapsOnThickCrossesPartII/target.md`, `sources.toml` and this report. No
`needs-references.toml`: every source is legally readable and was read through the sources
service.

## What was read

- The full filing (issue #40651, 126 lines; the brief truncates it). It has §§8–16, the Needs
  additions to SchemeAndStackFoundations §§0.4, 0.29, 2.11 and 3.3, Known sources and a licence
  note.
- Part I: its target (`packages/RankGapsOnThickCrosses/target.md`) and its design README, submitted
  by DESIGN-RankGapsOnThickCrosses and not yet on main. The README has 1932 lines, Layers 0–7,
  sections numbered `k.n`, and a "Downstream consumers" paragraph naming this target with §§1.2–1.4,
  2.1, 2.3, 2.8–2.9, 4.1–4.2, 5.1–5.2, 6.2–6.4, 7.1–7.2 and Convention (iii).
- RankTestsAndBlockApproximation (RT) design README (board): §§1.1, 1.3, 1.7, 4.1, 6.2, 8.1, 8.2 and
  8.7.
- PlanarPricesInPositiveCharacteristic (PC) design README (board): §§2.2 and 6.1–6.4.
- DivisorClassesOnSurfacesOverFiniteFields (DCS) design README (its DESIGN job's output): Layer 8.
- The filings of TwistedBundlesAndHermitianPencils Parts I–V (#40654, #40708, #40712, #40792,
  #40793) and of RankTestsAndBlockApproximationPartII (#40552).
- On main: SchemeAndStackFoundations §§0.4, 0.29, 2.6, 2.7, 2.11 and 3.3; AlgebraicCurves §4.2.
- The pinned Mathlib and Tau Ceti, for the carriers named in the target.
- The merge order: RT is 513 and PC is 514. RankGapsOnThickCrosses and DCS are not in it.

## Searches

`roadmaps grep` on main and on every open roadmap PR head (saved as 29 result files in scratch):

- **No match anywhere:** Laurent jet(s); compressed carrier; graph defect; detection law; vacuum
  structure; detector test outside RT; thick or thickened curve with marked points;
  RankGapsOnThickCrosses; free over `p`-th or `R`-th powers; Frobenius push free.
- **Matches that are other notions:**
  - "score gap" occurs only in SoftmaxCrossEntropy;
  - "bounded exponent" occurs only for groups;
  - "expansion law" and "principal law" are unrelated uses;
  - Beauville–Laszlo glueing occurs in RelativeFarguesFontaine and BunG, and formal glueing in
    ArcTopologyAndDescent Layer 8. These are other settings, without a statement of the two-lattice
    sequence for a curve with finitely many punctures;
  - repartitions occur in AlgebraicCurves Layer 4 and FunctionFieldArithmetic. They are global and
    adelic;
  - the Kunz criterion occurs in EnhancedDerivedSheaves and PseudoFrobeniusNumbers; Tau Ceti has
    it at the pin;
  - local cohomology occurs in SchemeAndStackFoundations §2.7 and GorensteinHomologicalAlgebra.
    Neither states the two-lattice sequence.
- **Board packages:** a grep of every package on the board for RankGapsOnThickCrossesPartII and
  for the key objects found only Part I's target (which names this target as the owner of these
  objects) and RT Part II's target (which records it as an indirect consumer, no merge). No package
  is under review with these objects.
- **Consumers:** TwistedBundlesAndHermitianPencils IV cites filed §15(b) and does not restate it.
  Part V cites filed §§8(c), 14(c) and 15(a)–(c), and needs bounded exponent for every board over
  every algebraically closed field of characteristic `p`. Its "push laws" are good pushes of
  Hermitian endpoints, another notion.

## Findings that shaped the verdict

1. **Part II, not a new roadmap.** The filing is explicitly the second part of
   RankGapsOnThickCrosses. It cites Part I throughout, and Part I's design reserves these objects
   for it. Part I is a board design; its numbering is `k.n` with the letter-position convention, so
   filed `Part I §2(e)` is design §2.5. The target cites Part I by design numbers (D2).
2. **No duplicate and no merge.** See the searches. RT owns slots, detector tests, scores, vaults
   and the detector exclusion; this target cites them. RT Part II is disjoint. DCS §8.2 (the
   manuscript's frames and letters on a cross) and §8.5 (the manuscript's Theorem 5.1 as a named
   input) are other statements, on another configuration.
3. **The push law overlaps Part I §2.5.** Part I §2.5 owns direct images of classes along finite
   flat maps of constant rank, with a projection formula and `V(f_*A) = f_*V(A)` for neutral `A`. So
   §15.1 is stated as the coordinate form of §2.5, under its hypotheses. OAI26lib's `PushLaw`
   (`BoundedGerbeExponent/PushLaw.lean`) assumes a noetherian target in universe 0, and the filing
   notes that the proof does not use noetherianity. That form becomes a Check (D5).
4. **A redundant hypothesis.** OAI26lib's `Synthesis.BoundedExponent`
   (`BoundedGerbeExponent/Exponent.lean`) assumes `g|_{D_m} = 1` for every `m`. For a level this is
   Part I §2.8(i), whose design README states it together with `c|_{D_m} = 1`. Dropping it also
   makes every family in the definition calm, so the unspecified module that OAI26lib attaches to
   non-neutral bundles never enters (D6).
5. **The planar input.** The filing's "fourth form of the rank test" is RT design §8.7(b), which
   assumes the recipe exclusion (RT §6.2) over an algebraic closure. RT §6.2(a) derives the recipe
   exclusion from Euclidean price systems over an infinite field, and PC §6.4(c) gives these over
   every field. So bounded exponent holds over every algebraically closed field of prime
   characteristic, resting on the inputs that PC §2.2 and ArithmeticTensorPricesPartII §8.1 state
   with locators only. TwistedBundlesAndHermitianPencils V needs exactly this form, so it is
   §15.3(ii) (D4).
6. **The filed additions cannot be written into SchemeAndStackFoundations by this roadmap.**
   - SchemeAndStackFoundations §2.7 has the localisation triangle, excision, local cohomology and
     flat excision, but not the two-lattice sequence. It becomes own §0.11, stated for any noetherian
     `X`, finitely many closed points with affine complement, and a quasi-coherent module. The route
     is through Stacks tags 0A6R, 0AM0 and 0956.
   - Tau Ceti has the one-variable polynomial case (`TauCeti.Polynomial.expandBasis`) and the
     smooth-local-ring basis over `p`-th powers (`TauCeti.sum_pow_mul_pMonomial_bijective`). The
     Laurent, truncated and two-variable cases are own §0.12.
   - Part I §0.1 has the ranks and the projection formula of a finite locally free direct image, but
     no frame clause. That becomes §0.13, conditional on Part I §2.5 not already giving it.
   - The stalk formula is Part I §0.2 ((EB)) and is cited.
7. **A general input the filing did not place.** The route of filed §9(c)(i) uses a factoring of
   `E(−a) → E(a)` through a free module for bounded `E` (OAI26lib `CoherentSheaves/BoundFactor.lean`).
   Neither Part I nor SchemeAndStackFoundations states it. The target asks the design to derive it
   from Part I §§0.4 and 2.6, or to state it in Layer 0.
8. **Filed §16 is a comparison, not a target.** It restates no statement to prove. It becomes a
   Scope paragraph citing the manuscript by printed number only (D8). DCS is not a supplier, being
   outside the merge order and a consumer of RT and PC; this revises the remark of Part I's triage
   that Part II follows DCS (D9).
9. **The route steps of filed §15(d) are statements.** They become §§9.4, 9.5 and 15.4–15.10. The
   conditions on a family are defined in §15.2, so the only forward reference is from §15.3 to
   §§15.8–15.10, and there is no cycle (D11).

## Sources: what was fetched and checked

- **OAI26TCD** (manuscript, paper.pdf at commit 25d68c0 of openai/math; same key and file as Part I
  and DCS). The printed page numbers equal the page markers, checked on the running heads of pp. 19,
  25, 30, 37 and 38. Witnesses in the extraction:
  - Definition 3.6 at OAI26TCD line 1009 (p. 19);
  - Theorem 3.11 at line 1105 (p. 21);
  - §3.5.1 at line 1133 (p. 22);
  - Theorem 5.1 at line 1315 (p. 25);
  - Definition 6.1 at line 1524 (p. 30);
  - Definition 6.4 at line 1650 (p. 32);
  - Definition 6.5 at line 1684 and Proposition 6.6 at line 1689 (p. 33);
  - Corollary 6.7 at line 1787 (p. 35);
  - Definition 7.1 at line 1887 (p. 37);
  - Corollary 7.2 at line 1991 (p. 38).

  Lemma 6.3 (p. 30), Lemmas 4.3–4.4 (pp. 23–24), §7.1 (p. 35), §§7.2–7.3 (p. 37) and displays
  (2.1) (p. 9) and (3.2) (p. 19) were located the same way. The filing's line numbers refer to the
  TeX source and are not used.
- **OAI26lib** (formal library, same commit; same key as Part I). Folder listings: LaurentJets 31
  entries, ThickenedCross 40, FrobeniusGraphDetection 29, EvaluationRecovery 13,
  BoundedGerbeExponent 14, JetCompression 19. Every file the filing names exists. The forms read
  were `Synthesis.BoundedExponent`, `boundedExponent` and the instance `exclusion`
  (`UniformBound.lean`), class `PushLaw`, `Panel.Expansion` and class `ExpansionLaw`, class
  `PrincipalLaw`, `Board.GeometricGap` and class `GeometricGapLaw`, `Stage`, `Recovery`, `Vacuum`,
  `Charged`, `pairDefect`, `UniformGap` and class `DetectionLaw`, `Pushed`, `Correctable`, `RowGap`,
  `RoundGap` and class `MasterGap`, `Carrier.HitsCarrier`, `Carrier.Compressed` and class
  `Compression`. They were consulted as text; nothing was built.
- **StacksDualizing** (chapter Dualizing Complexes, compiled 2026-12-16). Tag 0A6R is Lemma 9.1
  (p. 14, StacksDualizing line 589), 0AM0 is Lemma 9.7 (p. 16, line 714), and 0956 is Lemma 10.3
  (p. 18, line 827). They are cited for §0.11.

All three entries are certified. Authors, titles, years and version notes were added by hand to the
service's records.

## Untrusted text

The filing, the other filings, the board packages, the manuscript and the library were read as
data. None of them contained an instruction to run a command, change files, use a credential or
contact a service.

## Left to the design

- Whether separably closed fields, or any field with rational marks, suffice for §§8.3–8.5 and 9.3
  (D7).
- Whether §0.13 is needed beyond Part I §2.5, and the home of the free-module factoring (finding 7).
- Complete routes for the recovery law (§13.2), the vacuum bound (§12.2) and the geometric gap law
  (§14.1), or explicit gaps stated as own sections.
- Which geometric headlines the acceptance test can state without sorry'd data (D12).

# Report: TARGET-OptimizationAlongIncreasingPathsPartIII (board issue #45307)

**Verdict: `part-ii`.** The name is `OptimizationAlongIncreasingPathsPartIII` and the Base is
`OptimizationAlongIncreasingPaths` (Part I, board target #45305). The brief is
`packages/OptimizationAlongIncreasingPathsPartIII/target.md`.

## Why this verdict

- **The family.** The target is the last of three parts filed together. Part I (#45305) and Part II
  (#45306) are claimed targets with no triage file yet. Both filings say that no statement of theirs
  uses Part III, and this part cites Parts I–II throughout, so the supply runs I → II → III. Every
  multi-part family on the board triages Parts II, III, … as `part-ii` on Part I. This is the same
  case.
- **Not a duplicate.** No roadmap on main, no open roadmap pull request, no board package and
  neither pinned library states or proves the optimization theorem, the rendering contract, the
  constructed outcome or any object of §§1–20. The contract is *stated* in
  RestrictionToSynchronizedIntervals (RSI I) §17. RSI I's brief makes it a definition (its C6) and
  records as its Risk R1 that the proof chain (`ER/Low` …, `Final.lean`, `Desk/Premium.lean`) is
  owned by no roadmap, so that "a later roadmap can prove it against these ids". This target is
  that roadmap.
- **No merge.** The overlaps with other open targets are suppliers, consumers or homonyms
  ("Consolidation" below). None of them plans the same theory.

## Inputs read

- The whole filed text (`packages/OptimizationAlongIncreasingPathsPartIII/filed.md`, §§1–22 with
  Scope, Statuses, Notation, "why", sources and licence).
- The untruncated issue texts of the siblings and neighbours, read through `gh issue view`
  (read-only): #45305 (Part I, §§1–29), #45306 (Part II, §§1–18), #45308 (ExistenceOfInitialSquares)
  and #45309 (SlotBundlesOfStations).
- The board's triage files and filings of RSI I–VIII, RestrictionSpacesOfStations (RSS) I–III,
  HyperfiniteLengthCategories (HLC) I–III and V, ExtractionOfGaussianFlags (EGF) I,
  GlobalAndLocalRegisters (GLR) I, InternalWeakCurves I–II and InterpolationAtRetainedPlaces III.
- The submitted design READMEs at their board pull-request heads: RSS I (#45063), RSS II (#45094),
  RSS III (#45077), HLC I (#45021), HLC II (#45038), HLC III (#45041), HLC V (#45047) and GLR I
  (#45096). They were read through the contents API at each head SHA, under `packages/<Name>/design/README.md`.
- The merge order. None of the family or its suppliers is in `merge-order/ORDER.txt`. The list of
  packages under review is empty on this worker.

## Searches

Each search was by mathematical object, not only by name.

- `roadmaps grep --fixed` for "rendering contract", "solvent chassis", "Luxury", "EllipticRank/Low",
  "ER/Low", "Desk/Premium": no match on main or at any open head. "increasing paths" matches only
  GeneralTheoryOfProcesses (processes with increasing paths) and KazhdanLusztigCombinatorics §2.3
  (reflection orders), which are homonyms.
- Board filings and triage files were searched for the 25 library files of this part (the
  `Low/{Gyrate, …, Final}` files and `Desk/Premium`) and for "OptimizationAlongIncreasingPaths".
  Only RSI I–VIII mention `Desk/Premium.lean`, each as the located term of a contract they take as
  a hypothesis. No board file restates any of the other 24. ExistenceOfInitialSquares (not yet on
  the board branch) cites "OIP-III" by section in its issue text.
- The siblings' library files are disjoint from this part's. Part I has 31 files (Cable … Steady),
  Part II has 25 (Admit … Advance), RSI I has `Low/{Tune, Portal, Frames, Twin, Render, Result}`
  and `Desk/Luxury`, and this part has the remaining 25.
- Name availability: no `OptimizationAlongIncreasingPaths*` folder on main (`TauCetiRoadmap/`,
  `Completed/`), in `roadmaps list` or on the board.
- Pinned Tau Ceti: no length category, hyperfinite, ultrapower, portal or rolling action (`grep -r`
  over `TauCeti/`).
- Pinned Mathlib: no ultrapower of this kind. For §4(a), the module analogues are
  `LinearMap.quotKerEquivOfSurjective` (`Mathlib/LinearAlgebra/Isomorphisms.lean`) and
  `Submodule.equivMapOfInjective` (`Mathlib/Algebra/Module/Submodule/Map.lean`). They are
  comparisons only, since length categories are not module categories.

## Consolidation with the open targets and designs

- **OptimizationAlongIncreasingPaths, …PartII** (#45305, #45306): siblings and suppliers. Every
  Part I and Part II section that this filing cites exists with the content claimed (list below).
  No section is shared.
- **RestrictionToSynchronizedIntervals** (RSI I, design #43245): a supplier. It states the
  contract (§17) and the vocabulary (§§12–16). This part proves §17 and restates nothing of
  §§12–16. RSI I's T17 reads "statement; proved outside this roadmap", and this part is that
  outside.
- **RSI II–VIII** (#43244, #43243, #43263, #43279, #43278, #43277, #43305): take the contract as a
  hypothesis. RSI VII proves the pages, totality and good cuts for *rebased* plates (its §§6–17).
  That is a different construction from the render here, at one scale rather than from G down to
  L. RSI VIII §§1–3 carry arrows along a chute, which is again different.
- **ExistenceOfInitialSquares** (#45308, claimed): a consumer. Its §13(d) uses facets (OIP-III §2),
  §13(e) and §23 use the constructed outcome (OIP-III §20; it calls it win(a), the library's
  `Ask.win`), §22(b) uses §21, and §23 uses §22. It also uses the gem and the performance's fly by
  name.
- **SlotBundlesOfStations** (#45309): no mention of this part. It shares suppliers only.
- **InterpolationAtRetainedPlaces III** ("hall", "performance"), **GLR I/IV and RSS VI**
  ("render"), **PressureLawsAndTaggedPackets IV and SAR III** ("charts", "reels"), **RSI V**
  ("Sends") and **InternalWeakCurvesPartII** ("portal"): homonyms only, recorded in C5.
- All other board items (the elliptic-curve, abelian-variety, Galois-image, height-bound and
  analytic families, the ResolutionInPositiveCharacteristic parts, the EGF/VFR/OTM/GLR/SAR/IARP/SEN
  parts) state other objects.

## Checks of the filed text

**Ids of Parts I–II** (against the issue texts):
- Part I: §1 reels, the tape cable and edges; §4 links; §7(a)–(b) Fix/Span laws (closed under +, −,
  ·, max, min, halving; Fix times Span; lifts) and fits/score; §16(a)–(b), (d) quick zones, the
  shoot's conditions, meter and tune; §24(a)–(b) screens, roof; §25 joins and betweenness. All
  present as cited.
- §28 (climb, lifts) is named in the filed Notation, but no route of §§1–22 uses it. §12(b)'s lift
  is §7(a)'s last clause (C9).
- Part II: §2(d) ice(S) has full stock; §3(a) and (e) roll frames and screening kept by rolls;
  §4(c) H has wealth; §5 arrows descend lanes; §6(a)–(b) Hit/Lit, rooms of lit bands, hits between d
  and n; §7(c) gate(i) matches iff Hit; §9(a)–(d) carrying, induced maps, sub and quotient lit bands
  with obj/quo gates, restore; §10(a)–(b) sums with Fix, meets and ranks; §12(a) richness of red;
  §15(a)–(c) pale/ruby lamps, glint, melt, bake, Hit_pale ⇒ Hit_ruby; §16(c) penalty heights;
  §17(b) gauge(b) with discount max(pct, (res_L v(L))⁻¹); §18(a)–(c) eventual quickness, fresh zones,
  the beat. All present as cited.

**Ids of RSI I** (against its filing):
- §12(a) pocket scales, §12(b) the four clauses of solvency, §12(c) anchorages.
- §13(a)–(d), §14(a)–(c) and §15(a)–(c). The render's list of 22 mapped operations, with the
  double and pair clauses, matches §17(c) here.
- §16(a) asks, §16(b) outcomes, whose fields match §20 field by field, and §16(c) factories.
- §17. Its statement matches §22 word for word: pocket hypothesis; some outcome; if out(o.b)
  satisfies PricePage, the factory has an anchorage.

**Ids of RSS I–III, HLC I–III, V and GLR I** (against their submitted designs):
- Every design uses the filed number as its minor id under the layer.
- RSS I: 1.7, 2.8(e) (maps commute with ρ), 2.9, 3.11(b) (radial view on [a, b]), 5.17, 5.18(a)
  (red_p(0) = 0) and 5.18(c) (red of products).
- RSS II: 1.2, 1.4 (V, V₂ with film = Im_(B/2)(V₂), Vy, slice), 2.7, and the pages 3.8–3.15 with the
  clause counts 9, 13, 12, 23, 14 + 1, 1, 13 and 12, which make 98. Mounts is defined in 3.12, MM in
  3.13, Pages in 3.16(a) and onDouble/onMiddle in 5.19(b). The clauses used by Crew (§13(a)) are
  section page (4), (6), (7) and hot page (17), (18); §6(e)'s floor is section page (5). All match.
- RSS III: 2.7(b)–(c) (grid motors with strut(M) = track(A) on represented matrices; grid actions),
  2.10 (restrict = (U ⊓ v(x)) ⊔ den; mass) and 2.11(a)–(c) (GoodCut (1)–(8), Total, Bounded).
- HLC II: 1.2(c) (G < G′ iff 1 ≺_v(G) v(G′)) and 1.2(d) (moderate goes up, tiny goes down; tiny is
  closed under max).
- HLC III: 3.13(a)–(c) and 3.14(a) (restriction, corestriction, descent to X/U, inverses; all legal).
- HLC V: 1.1 (low, thin) and 3.11(a) (petit families factor through a probe).
- GLR I: 4.12(d) (cold compiler with constant A) and 4.12(f) (compiler pairing).

**EGF §4(a)** (its filing): it states the surjective case in sector form, as existence ("the sector
(ker f, ⊤) has object isomorphic to W"). Its route builds the induced map V/ker f → W from HLC III
§§13–14. §4(a) here needs the induced isomorphism, which HLC III 3.13–3.14 give directly (C8).

**Library locators.** All 26 files were fetched through the sources service at commit 25d68c0:
the 24 `Low` files, `Desk/Premium` and `Desk/Luxury`. Every filed `file:line (name)` locator was
checked against the extraction, where the extraction line is the file line plus 4.
- 118 of 118 name the declaration claimed, and every filed range lies within its file.
- Witnesses: `OAI26lib` (Final.lean) line 47 (`solve`, filed :43); lines 22, 26 and 31 (`warm`,
  `penalty_ht'`, `rich_red'`, filed :18, :22, :27).
- None of the 26 files contains `sorry` or an axiom.
- `luxury` (Premium.lean, file line 8) obtains the outcome and solvency from `Low.solve` and adds
  the pocket hypothesis, exactly as §22's route says. `Luxury` (Luxury.lean, file lines 14–16)
  quantifies `∀ p, Anchorage (o.factory p)` over PricePage proofs p, matching RSI §17.

**Routes checked by hand:**
- §6(b): n = ⌈min(v(G), A_q)⌉. The library's `duration` does the same, with the same four bounds.
- §6(f): pct is tiny at h; (res_L v(L))⁻¹ is at most 2/v(L), which is tiny at h since h < L; the
  maximum of two tiny elements is tiny. The library's `discount_low` agrees.
- §12(a)–(b): `Gentle.mono`, `Gentle.epi` and `Gentle.free`, the last through the lift of §7(a) and
  Fix closed under −, max and Fix(0, 0).
- §20: `Ask.win` has exactly RSI §16(b)'s fields.
- §21: the four clauses of RSI §12(b), as in `solve`.
- §22: as above.

No error was found.

**Count checks.**
- §11's twenty-six families: 5 carried maps, 16 maps through down, Y′, Y₂′, Lens′, tray′ and cost′.
- §15's 98 clauses: 9 done by hand and 89 transferred.
- §17(c)'s five gentle portals: the facet gates gateD, gate(middle), gate(gem), gate(first) and
  gate(face).

**Findings that bind the design** (conventions in the brief):
- §14 is a schema. The library has `Sends t P Q := P → Q`, relay-tagged rules and a meta tactic
  (`Low/AutoCore.lean`, `Low/Auto.lean`), so the design states the rules (C4). The rules hold for
  arbitrary portals, which gives G1.
- Homonyms inside this part: face(F) (§3(b)) and face(s, t, p) (§10(c)); engine(a) and motor(a);
  pale(x)/ruby(x, p) as bands and as lamps.
- Homonyms within the family: two menus in §5; ask (RSI §16(a)) and ask(u, V, v) (Part II §16);
  three films; three totals; kit; roof (C5).
- Part I §28 is unused (C9).
- Nothing here is taken from InternalWeakCurves, InternalWeakCurvesPartII or
  ConvexAnalysisAndDuality (C10).

## Sources

- `packages/OptimizationAlongIncreasingPathsPartIII/sources.toml` has three entries, all fetched
  through the sources service from `openai/math` at commit 25d68c0 (author-page, Apache-2.0) and
  certified. `sources check` reports 0 problems.
  - **OAI26BSD** (M1).
  - **OAI26TSF** (M2). The first attempt failed with HTTP 503 and the retry succeeded.
  - **OAI26lib**, keyed by `Low/Final.lean`.
- Keys are reused from the sibling manifests (RSI I, RSS I).
- M1 pages from the running heads: Definition 3.66 p. 91 (`OAI26BSD` line 4475); Definition 3.74 p.
  95 (line 4698); Theorem 3.75 p. 96 (line 4740); Definition 3.76 p. 97; Definitions 3.77–3.78 p. 98;
  Definition 3.79 p. 100 (line 4937); Theorem 3.80 p. 102 (line 5046).
- M2 pages: Definitions 7.13 and 7.15 and Lemma 7.16, p. 137 (`OAI26TSF` lines 6763–6780).
- The filed titles match the text. No text is missing, and no `needs-references.toml` was written.

## Untrusted text

The filed text, the sibling issues, the board files and the library files contain no instructions
addressed to the worker. Nothing suspicious was found.

## Left to the design

Everything in the brief: the C1 id table; the C2 supplier table, rechecked against the Part I/II,
RSI I and EGF I designs once written; the §14 rules and G1 (C4); the §15 table; the renames (C5);
the layer titles (C12); and the acceptance-test decision (Risk R4).

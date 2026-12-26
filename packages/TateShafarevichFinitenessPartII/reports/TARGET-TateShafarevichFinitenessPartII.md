# Triage report: TARGET-TateShafarevichFinitenessPartII (board issue #45545)

Verdict: **part-ii**. Name: TateShafarevichFinitenessPartII. Base: TateShafarevichFiniteness (main).
The brief is `packages/TateShafarevichFinitenessPartII/target.md`; this report records what was
searched, what was found and why.

## 1. The base and the filed "Part I" ids

- TateShafarevichFiniteness is on main (merged as #7619, folder `TauCetiRoadmap/TateShafarevichFiniteness`,
  sections 1.1–3.5). Its board history: filed as board issue #40250 under the title "Torsor points and
  pairing increments for Tate–Shafarevich classes, part I: …" (the title this filing quotes),
  triaged as TorsorPointsAndPairingIncrementsForTateShafarevichClasses (board package of that name,
  `target.md`), ported and renamed. Read: its README on main, its triage brief, and the filed body of
  #40250 (saved in scratch; read with `gh issue view`, read-only).
- The filed body of #40250 has §§1–8 (§4 "Ambient objects and the joint", §5 "The final
  deduction", §6 "The contradiction between two bounds for one pairing increment"). Every "Part I
  §4(a)/(b)/(c), §5(b)/(c)/(d), §6(i)–(v)" of this filing is one of those numbers. The roadmap on
  main restructured them: its triage turned filed §§4(a)–(b), 5(b)–(d) into background record D1,
  §4(c) into D2 and §6(iii)–(v) into D3, "then later parts". On main these are prose: "Not planned
  here" in Scope and ownership, and the Downstream consumers paragraph. So none of the filed Part I
  ids resolves. The siblings' briefs report the same thing for their own filings
  (AmbientAbelianVarietiesPartV C2, AbelianTorsorPointsPartV C2, TensorizationAndEdgeCollisionsPartII
  C6, TorsionGridTransferMatricesPartV C7).
- Open PR #9248 (TateShafarevichFiniteness, draft, head 1cffb36) adds an unnumbered `## Provenance`
  section. It records (J), (B), (LF+), the zeta-function remark, (LE) with its two joints, the digit
  and the two bounds, "No route is given here". Read at its head with `roadmaps show
  TateShafarevichFiniteness --pr 9248`. It is the only place on main or at an open head where
  "arena step", `ArenaTheory`, `NoSimpleBad` and the edge-collision classes occur.
- Main's TateShafarevichFiniteness says, in its Downstream consumers paragraph, that a proof of the
  period bound "consumes 2.1 and 2.2" and that the manuscript's last step "lies outside this
  roadmap". Its triage's Consumers section assigns that step to "the later parts of this family".
  This filing is that later part. Its route ends in the collection's class NoSimpleBad, which
  AmbientAbelianVarietiesPartV (3.11(f), 4.14(d), its G3 and G1) carries to Part I's 2.1. Hence
  `part-ii`, with the landing as the new target 3.7 (brief G1–G3).

## 2. Consolidation and ownership

**Open targets and designs compared by object** (the statements in the brief's list, plus the
briefs of the family on the board):

| Candidate | What it owns | Relation |
| --- | --- | --- |
| TorsionGridTransferMatricesPartV (#45538, submitted) | the classes MX.Theory and ArenaTheory (2.4(b)–(c)), the instance of MX.Theory (2.5(e)(iii)), new 2.5(f) | supplier; its N2 and Consumers leave the term of the arena step to this part |
| EllipticCurveTorsorPointsPartV (#43348) | SeedOutput, the reduction to seeds, 5.20(b)–(d) given (H2) | supplier; its C5 never discharges (H2) and names "a future roadmap that states the supply of (H2)" |
| AmbientAbelianVarietiesPartV (#45417) | NoSimpleBad, NoBad, ShaFinite (3.11(a)), the passages 3.11(d), (f), 4.14(c)–(d) | supplier; its C6 locates `SAV.Bridge.noSimpleBad` only |
| AbelianTorsorPointsPartVI (#45463) | timing, catalogs, Facts (3.9(b)), the stage (6.19(b)) | supplier; locates `bounded` (Bridge/Contradiction.lean) only |
| AbelianTorsorPointsPartV (#45465) | Input/Output/Requests, the class of approximation (2.3(e)), its closure (6.15(c)) | supplier |
| TensorizationAndEdgeCollisions I–II (#45786, #45804) | Tensorization, the digit, EdgeCollision(V) and its term | suppliers; II's Consumers names this part |
| SwitchActivationAndDetection I–VI (I–IV submitted; V #45543, VI #45544 claimed) | CrossTheory, accounts, PulseTheoryV, PrimerTheoryV, ActivationTheoryV, Ready, Access(V), the detection bounds, (K)/(KV) | suppliers. VI's filed body (read, saved in scratch) says its headlines "are used to prove that prepared offsets are impossible at large parameters", which is this part. It states neither impossibility theorem. |
| PreparationAtComplexPlaces I, III | action data, matrix kits, ArchTheoryV | suppliers |
| ExistenceOfInitialSquares (#45324) | scripts, fit, invited, Plans under PrismAPI and WAPI (6.23, its C3) | supplier; its N2: no roadmap restates the instance of the initial-model class |
| EllipticCurveEnvironmentsPartVIII (#46817) | the proofs on zeros and rank | unrelated (filed body read) |

No target or design states the spectator, either impossibility theorem, the term of the arena
step, the junction or the instance of NoSimpleBad. **No merge.**

**Library and roadmap searches.**
- `roadmaps grep -i --fixed` (main and all open heads, mega-PRs #4629/#7284/#3027/#5447/#2772
  filtered out): "arena step", "ArenaTheory", "NoSimpleBad", "EdgeCollision" matched only #9248's
  Provenance, plus the "Not planned here" bullet of TateShafarevichFiniteness on main. "prepared
  system of offsets", "SeedOutput", "hard on multiples", "HardScaled" and "impossibleV" matched
  nothing. "spectator" matched only homonyms: PressureLawsAndTaggedPackets (#7656, "the unit object
  as spectator") and generic uses in #6810 and #7220. Two hits labelled #9315 and #9317 are
  progress-report PRs that do not touch the folder (checked with `gh pr view`); they come from a
  stale index.
- Board packages: grep for `NoSimpleBad`, `impossibleV`, `Assembly.impossible`, `ArenaImpossible`,
  `arenaTheory`, `Bridge/Contradiction`, `Guests`, `HardScaled`, `Op/Space`, `650000000`. Every hit
  is a brief that locates the declaration and leaves it to this part (table above). The
  ExistenceOfInitialSquares brief lists the constants n = QN_(10^9) and Cloud_(6.5·10^8) as
  parameters only. InterpolationAtRetainedPlacesPartII has a different `Room` (Supply/Tempo.lean),
  a homonym.
- Name: TateShafarevichFinitenessPartII is not on main, not in `roadmaps list`, not in
  `merge-order/ORDER.txt`, and the only board folder of that name is this job's.
- `ArithmeticSystemsOnShiftedLattices`: no match on main or at any open head, no board folder, not in
  ORDER; it appears only in board filings. "The roadmap of board systems" is described in words in
  every filing of the family, and every brief records that it exists nowhere (TensorizationAndEdgeCollisions,
  PreparationAtComplexPlaces I–III, SwitchActivationAndDetection I–IV, TorsionGridTransferMatrices
  I and V, EllipticJetMatrixKitsPartII).

## 3. Supplier census

| Supplier | Main | Open PR | ORDER | Board |
| --- | --- | --- | --- | --- |
| TateShafarevichFiniteness | yes | #9248 (Provenance) | – | reports only |
| AmbientAbelianVarieties II–V, ArcsAndDiscs III | – | – | – | triaged designs (target.md) |
| AbelianTorsorPoints V–VI, EllipticCurveTorsorPoints I, V | – | – | – | triaged designs |
| TorsionGridTransferMatricesPartV | – | – | – | target (submitted) |
| TensorizationAndEdgeCollisions I–II, PreparationAtComplexPlaces I, III | – | – | – | triaged designs |
| SwitchActivationAndDetection I, III, IV | – | – | – | targets (submitted) |
| SwitchActivationAndDetection V, VI | – | – | – | claimed targets, no file |
| ExistenceOfInitialSquares, LocalDifferentsThroughEmbeddings | – | – | – | triaged designs |
| HyperfiniteLengthCategories, PartII | – | – | 529, 527 | designs with design/README.md |
| PressureLawsAndTaggedPackets, PartIII | – | #7656, #8415 | 62, 559 | – |
| ArithmeticSystemsOnShiftedLattices; board systems | – | – | – | nowhere |

`board-packages-index.txt` lists no package under review. Ids: every family brief fixes "minor id =
filed § number" (C1 of each: AAV V 1.1–5.15 with §§9/10 swapped, not cited here; ATP V 1.1–6.15;
ATP VI 1.1–6.19; AAV III/IV; TEC I/II; PCP I/III; SAD I/III/IV; EIS 1.1–6.23; LDTE 1.1–4.12;
ECTP I 1.1–4.17). So the filed supplier citations keep their meaning at L.k. HLC and HLC II have
design READMEs; their headings were read: HLC 2.4 (germs, internal types), 2.5 (transfer), 3.6, 3.7;
HLC II 1.1 (orders of magnitude), 5.14 (the sequences).

Contents checked where the routes use them:
- HyperfiniteLengthCategoriesPartII 5.14(b), (d) (design README). They give exactly the gaps §1 uses:
  1 ≺_(Q_i) Q_j for i < j; Slack_0 = Q_K with K = 510000000; 1 ≺_(Q_j) Cloud_i for all i, j; and
  1 ≺_(Cloud_j) Cloud_i for i < j, so Cloud decreases in its index. The design names the numbers
  2^(Qbits_i) without the letter QN, so the filed (T-a) supplies the name.
- AmbientAbelianVarietiesPartIV filed §6(a)–(c). (b) gives g > 0 iff X ≠ {0} and X[n] ≅ (ℤ/n)^(2g)
  under TorusKit, as 2.5 steps 1 and 8 use.
- LocalDifferentsThroughEmbeddings filed §2(a), which is its 1.2(a): K ⊔ L and ℚ(s) are number fields,
  as 2.5 step 3 uses.
- TorsionGridTransferMatricesPartV's brief, G2. It gives new 2.5(f), the matrix theory with no class
  argument, from AAV III 2.6(e), AAV IV 2.7(b)–(c), ArcsAndDiscs III 2.14, AAV III 3.11a and
  SmallSections II 4.15(c). Brief G2 uses it.
- AbelianTorsorPointsPartV's brief. 6.15(c) closes the class of approximation by its table and is
  not a Lean declaration; 6.15(d) (its G1) lets S be any finite set.
- AmbientAbelianVarietiesPartV's brief. 3.11(e) lists the six classes of the instance of
  NoSimpleBad; G3 is 3.11(f); G1 is 4.14(d) (NoBad gives TSF 2.1(i) for number fields in `Type`).
- EllipticCurveTorsorPointsPartV's brief. G4 is 5.20(c) (per curve); G5 is 5.20(d) (from (H2),
  `WeierstrassCurve.sha` over ℚ is finite).
- ExistenceOfInitialSquares' brief. C3 states 6.23 as "assume PrismAPI (PL III 3.7) and WAPI
  (PL 2.1); then P(1/2) and Plans". It cites SAR G8, PL XII G3/R4, IRP V G3 and RSI VIII C3. The
  sections PL 2.1 ("The world rules") and PL III 3.7 ("Witt prisms") exist at the heads of #7656 and
  #8415 (`roadmaps show`).

## 4. The filed statements against the collection's Lean (commit 25d68c0)

Witnesses are lines of the worker's extraction of each file (file line + 4). For the files in the
table, the filed Source lines are file lines at this commit, and each lands on the declaration it
names: Guests :18–21, 23–48; SF Top :19–41; SAV SF Top :16–37; ArenaImpossible :14–20; SAV SF.lean
:3–23, 28–34; Contradiction :27–30, 33–34, 36–49, 51–56, 63–102; Bridge :22–35, 37–43, 45–54;
NoSimpleBad :17–19; ActData :34–43; Launch :9–11; Produce :31–39; Zeta/PNT :93–101; PNT :19–22.
The filed lines in the suppliers' files (Ops/Theory, Tensor/Interface, Edge/Interface, Access,
Detection, Catalog, Stage, Timing and others) belong to the suppliers' briefs and were not
re-checked here.

| Filed | Declaration | Witness | Agreement |
| --- | --- | --- | --- |
| §1 | `Assembly.spectator` (ShaFiniteness/Assembly/Guests.lean); private `dy` | OAI26lib (Guests) lines 22–25, 27–52 | ∃ spectator with n = QN 1000000000 and hcard ≤ Cloud 650000000; rounding at Cloud 650000001; Room by induction on k. Filed :18–21, 23–48 match. |
| §1 rounding | `upDySpec` (ShaFiniteness/ActData.lean) | OAI26lib (ActData) lines 38–47 | power of 2 with x ≤ k ≤ 2·max(1, x), from `exists_nat_pow_near`, k = 2^(l+1) |
| §2 | `Assembly.impossible` (ShaFiniteness/Assembly/Top.lean) | OAI26lib (SF Top) lines 23–45 | the seven classes, FlagTheory.{1}, Tensorization.{3}; ∀ᶠ u in large, ¬SeedOutput E u; steps as filed (`InitialTheory.start`, L ≥ 10^30·C, `Access.activate`, spectator, `Tensorization.tensorize`, `contradiction`) |
| §3 | `Assembly.impossibleV` (ShaAV/SF/Assembly/Top.lean) | OAI26lib (SAV SF Top) lines 20–41 | conclusion `ArenaTheory` with constant 1e30·C; kit used at the spectator |
| §3 | `ArenaV.HasKit`, `ArenaTheory` (ShaAV/SF/ArenaImpossible.lean) | OAI26lib (ArenaImpossible) lines 18–24 | "has a kit" = a matrix kit for every spectator; the class has the one field `limit` |
| §4 | `arenaTheory` (ShaAV/SF.lean) | OAI26lib (SAV SF) lines 7–27, 32–38 | twenty imports; installs tapeTheory, cabinetPortalTheory, rebuildTheory, opsTheory, crossTheory; then `Assembly.impossibleV` |
| §4 deep term | the instance of InitialTheory (ShaFiniteness/Initial/Launch.lean) | OAI26lib (Launch) lines 13–15 | under Tape, Flag.{1}, RCPortal, Wear, Show, Pod.{1}: `premiere produce.2` |
| §4 deep term | `produce` (ShaFiniteness/Initial/Produce.lean) | OAI26lib (Produce) lines 35–43 | `PNT.Effective ∧ Plans`; installs `prismAPI` and `Spectrum.wapi_of_prism` (basis of brief C3) |
| §4 PNT | `basic`, `effective` (RankCircuits/Analytic/Zeta/PNT.lean); `PNT.Basic`, `PNT.Effective` (RankCircuits/Analytic/PNT.lean) | OAI26lib (Zeta/PNT) lines 97, 107; (PNT) lines 23, 26, 29–30 | `basic` has no hypothesis; `effective` takes `RH ℚ`. `PNT.Basic` is W(x) − eˣ = o(eˣ), W(x) the sum of log p over log p ≤ x, i.e. θ(eˣ) ∼ eˣ |
| §5 | `HardScaled`, `bounded` (ShaAV/Bridge/Contradiction.lean) | OAI26lib (Contradiction) lines 37–38, 62–106 | six classes plus X.Standard, X.Simple; ∃ L ⊇ F number field, ∀ᶠ M, ∀ T killed by M, ¬HardScaled; F₀, L = F ⊔ F₀ ⊔ ℚ(i), S₀, S₁, S₂, R chosen before M; the stage and the arena step close it |
| §6 | `noSimpleBad`, private `facts`, `hard` (ShaAV/Bridge.lean) | OAI26lib (Bridge) lines 26–58 | the six classes; Facts from MetricKit; hard on multiples at the period; `exists_normalized` |
| §6 | `NoSimpleBad` (ShaAV/NoSimpleBad.lean) | OAI26lib (NoSimpleBad) lines 21–23 | ∀ X simple standard, F number field, d, ¬Unbounded |

The arithmetic of the routes was re-derived:
- §1 step 2: s ≥ 2 gives s² ≥ 2s ≥ 2x ≥ m.
- §1 step 5: n^k < Cloud_(650000001) ≤ m.
- §5 step 7: 2^(P^100) = exp(P^100·log 2) ≤ exp(P^101) for P ≥ 1, so exp(P^101)·2^(P^100) ≤
  exp(2P^101) ≤ M, hence exp(P^101) ≤ M/|a| for |a| < 2^(P^100).
- §6 step 2: per(T)/|a| ≤ per(a·T).
- §2 step 4: budget and fee agree at the labels valid for N₀.

No error found.

## 5. The manuscript (OAI26TSF, the same PDF as the family's key, sha256 37b8295c…)

| Filed | Found | Witness (OAI26TSF line) | Printed page |
| --- | --- | --- | --- |
| Theorem 1.1 "Finiteness" (l.17–18) | yes | 21 | 1 |
| display (1.1) (l.93) | yes | 99 | 2 |
| Lemma 1.3 (l.94–97) | yes | 102 | 3 |
| Proposition 2.24 "One field for all switches" (l.1859–1889) | yes | 1941 | 40 |
| Theorem 7.2 "Initial square" | yes | 6330 | 128 |
| Theorem 21.3 "Tensorization" | yes | 25853 | 517 |
| Theorem 22.2 "Collision" | yes | 26392 | 528 |
| Proposition 23.4 "Common model and small pairing increment" (l.25629–25641), proof (l.25642–25689) | yes; u_s ≤ 21 on weight ≥ 9/10 at line 26704, dyadic spectator N_sp with log N_sp ∼ (log n)² at line 26715 | 26699 | 534–535 |
| Theorem 29.1 "Detection of a signed difference" (l.28571–28575) | yes | 29763 | 595 |
| proof of Theorem 1.1, Section 30 (l.28783–28799) | yes: steps (i)–(v), 0 < c/P ≤ δ_e ≤ P^(−4), c ≤ P^(−3) | 29984–30000 | 599–600 |

The printed numbers and titles agree with the filing. The filed "l." numbers are not lines of this
extraction (the offset grows from 4 to about 1200), so the brief forbids citing them. Running heads
"534 Finiteness of …" (line 26697) and "600 Finiteness of …" (line 29992) confirm that printed pages
equal page positions.

## 6. Mathlib and Tau Ceti at the pins

- `exists_nat_pow_near`: Mathlib/Algebra/Order/Archimedean/Basic.lean, 1 ≤ x, 1 < y ⟹ ∃ n,
  y^n ≤ x < y^(n+1).
- `IntermediateField.finiteDimensional_sup`: Mathlib/FieldTheory/IntermediateField/Adjoin/Basic.lean,
  instance.
- `Complex.isIntegral_I`: Mathlib/Analysis/Complex/IsIntegral.lean. `isIntegral_rat_I`, which the
  collection's Lean uses, is a deprecated alias (since 2026-08-06).
- `Chebyshev.theta`, `Chebyshev.isEquivalent_theta_id`: Mathlib/NumberTheory/Chebyshev.lean and
  Mathlib/NumberTheory/LSeries/WeakPNT.lean (θ ~[atTop] id).
- Tau Ceti `WeierstrassCurve.sha`:
  TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.lean.

The objects of the headlines (ambient varieties, parameters, arenas, sites, classes) are in no pinned
library, so the acceptance test is limited to the three Mathlib-level statements of the brief's C8.

## 7. Why these decisions

- **part-ii, not design.** The base is on main, stops exactly where this filing starts (its Downstream
  consumers paragraph and its triage's D3), and is consumed by the new landing 3.7(a). No supplier
  uses this part.
- **C3 (PrismAPI and WAPI kept).** The collection's `arenaTheory` takes no hypothesis only because
  `produce` installs `prismAPI` and `Spectrum.wapi_of_prism` (section 4 above). Five briefs of the
  family forbid any section to state that composition without hypotheses; ExistenceOfInitialSquares
  states the very statement used (Plans) under them. Stating the filed §4 as filed would let G2
  conclude the finiteness of Ш outright modulo named inputs, which EllipticCurveTorsorPointsPartV
  (C5: "the family delivers implications, never finiteness of Ш outright") and
  AmbientAbelianVarietiesPartV (R4) also exclude.
- **G1–G3.** The filed headline is on the collection's model. The library's predicates are Part I's.
  The siblings' briefs already contain every passage (AAV V 3.11(f), 4.14(d); ECTP V 5.20(d); the
  instances of the five classes), so the general statements are compositions with a T1 or T2
  status, and they give the edge to the base.
- **C2.** Without the table the design would cite non-existent sections of a roadmap on main. That is
  the error each sibling brief corrected.

## 8. Sources and requests

`sources.toml` has two entries, OAI26TSF (the PDF) and OAI26lib (keyed by ShaAV/Bridge.lean), both
fetched through the sources service at commit 25d68c0 with licence class author-page, status
certified; `sources check` gives 0 problems. ShaFiniteness/Assembly/Guests.lean was also fetched
without the manifest (it was not cached); the other files were in the cache under the same commit.
No text is missing, so no `needs-references.toml` was written.

## 9. Untrusted text

The filed text, the sibling filings and briefs, the issue bodies and the source files were read as
data. None contained an instruction to run a command, change files or contact a service.

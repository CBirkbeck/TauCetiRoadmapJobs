# TARGET-InternalWeakCurvesPartII: triage report

Verdict: **part-ii**, name InternalWeakCurvesPartII, Base InternalWeakCurves (Part I, target #42777).
The brief is `packages/InternalWeakCurvesPartII/target.md`.

## What I read

- The whole filed text (`packages/InternalWeakCurvesPartII/filed.md`, board issue #42778, read again
  from the issue with `gh issue view`, read-only).
- Part I's whole issue text (#42777, claimed, no brief on the board and no branch in this checkout),
  read with `gh issue view` (read-only), to check every Part I id this part cites.
- The filed texts and briefs of every supplier on the board: HyperfiniteLengthCategories I, II,
  III, V; RestrictionSpacesOfStations I, II; RestrictionToSynchronizedIntervals I and V. Also the
  briefs of RSI II, RSI VI, RSS V, GlobalAndLocalRegisters I and V, ExtractionOfGaussianFlagsPartV,
  which mention InternalWeakCurves.
- M2's PDF (OAI26TSF) around §7.5.6 and §5.1.3.
- The 14 library files this part restates, the two it locates, the 22 files of `RC/Square/STA`
  (to find consumers) and `RC/Rectangle/{Pages, Port, Solvent}` (to check G1), all at commit
  25d68c0 through the sources service (scratch manifests; only OAI26lib is in the package
  manifest).

## Searches (consolidation and duplication)

- **Board, by object.** `grep -l` over every `packages/*/filed.md`, `target.md` and design README
  for: weak curve, curve of a station, yard, recut, gainAt, the modification, valid portal, valid at
  B, a back on, doubled roof, index of nested, `Square/Modify`, `Square/Yard`, `Square/Curve`,
  `Square/STA`, `Stage.lean`, `StageOps`.
  - Only this filing names `Square/Modify`, `Square/Yard`, `Square/Curve`. No filing names
    `Square/STA`.
  - "weak curve" appears elsewhere only in RSI I's manuscript comparison (§12(b)).
  - Other `Stage.lean` files (`Pr/`, `Sp/`, `Geo/`, `GT/`, `ER/Down/`, `GA/`, `IPC/`,
    `ER/PlateBuild/`) are other objects; "yard" elsewhere is `RC/Virtual/Yard` (APP IV) and
    "halyard" (IRP V); "recut" is NoPatchRuleByDiagonalizationPartX's.
- **Board, by brief.** Thirteen briefs mention InternalWeakCurves. All list it as their consumer or
  as a homonym. One is substantive: RestrictionToSynchronizedIntervalsPartV's merged brief (its C3)
  says that IWC II §§1–3 overlap RSI V §§1, 2, 4(b) in content and that RSI V owns the trace
  calculus. See "C3" below.
- **Main and open pull requests.** `roadmaps grep` (case-insensitive):
  - `InternalWeakCurves`: no match on main or in any open roadmap pull request.
  - `weak curve`: four hits, all BirmanHildenTheory (#7183), "weak curve lifting property" of a
    branched cover: another object.
  - `portal` (limit 60): hits in GeometricTopology and neighbours (portal files of web addresses),
    AnabelianGeometry, ComplexComparisonPartII (`properSupportAlgebraization`), EnriquesSurfaces:
    none is a span or a lattice change.
  - `modified degree|modification of (a|the) (label|weak|bundle)|index in a window`: only
    DiamondEtaleCohomology's modified degree of field extensions and PrismaticCohomologyPartIII:
    other objects.
- **Main, by folder.** No `TauCetiRoadmap/*Weak*` folder concerns weak curves (AlgebraicWeakFactorizationSystems,
  LocalWeakConvergenceOfGraphs, ToricWeakFactorization, WeakFactorizationOfBirationalMaps,
  WeakStabilityConditions). No README on main contains "weak curve".
- **Libraries.** `grep -rlE "WeakCurve|structure Portal"` over the pinned Mathlib and Tau Ceti: no
  hit. Neither has length categories, rolls, free bars, weak curves or stations (as the supplier
  briefs also record).
- **Merge order.** No roadmap of the family (HLC, RSS, RSI, IWC) is in `merge-order/ORDER.txt`.

Result: nobody owns weak curves, portals as lattice changes, the modification, stages, backs, the
yard or the curve of a station. Not a duplicate.

## Why not a merge

- **Part I (#42777).** Filed together with this part as "two parts" of one roadmap, with disjoint
  sections and library files (`WC/*`, `Budget` there; `Modify/*`, `Yard/*`, `Curve` here). Part I
  supplies this part; it is the Base. A merge would undo the filer's split for no overlap.
- **RSI V (#42331, design #43279).** The overlap is a sub-layer (span calculus against trace
  calculus), not the theory each plans: RSI V plans subquotients and the bindings of a synchronized
  cut, this part plans weak curves. RSI V's merged brief settles it by ownership, and I adopt that
  (C3 of the brief), so no merge.
- **RSI I §§13–14.** Portals between two categories at two scales (bijective views of films): a
  homonym, as both the filing and RSI I's brief say.
- No other open target or design states any object of this part.

## Why part-ii

The target continues Part I in the same direction: Part I gives the axioms and calculus of weak
curves; this part constructs weak curves (the modification, the yard, the curve of a station) and
proves the axioms for them. Under the board's convention for the later parts of a family, Part I
is the Base (as for RSI, RSS, HLC and IRP).

## C3: the portal calculus against RSI V, clause by clause

A portal P = (src, i, j) has the relation rel(P) = ⟨i, j⟩(⊤) (a subobject of X × X′, so a relation
of HLC III §11 and a trace of RSI V §1). dom rel(P) = range i = L; rel(P)(U) = j(i⁻¹U) = send U;
ker rel(P) = i(ker j); vert rel(P) = j(ker i). I checked each filed clause of §§1–2 against RSI V's
filed §§1–4 and its brief's G1 (§1(c′)) and G2 (§2(a′)), HLC III §§11–14 and RSS II §20(b):

| IWC II clause | Supplier statement | Fit |
| --- | --- | --- |
| §1(a) memberships of send U and L | HLC III §11(a) | exact |
| §1(a) seeing closed under 0, +, − | RSI V §1(a) first sentence (every trace) | exact |
| §1(a) uniqueness for injective i | HLC III §11(d) single-valuedness (vert = ⊥); RSI V §1(a) needs partial | exact via HLC III |
| §1(a) send(cross U) = send U; send ⊤ = ⊤ for surjective j | none | kept |
| §1(b) (id, id), (0, 0), +, −, ∘; f(U) ≤ V ⇒ f′(send U) ≤ send V | RSI V G2 (§2(a′)) | exact (Maps at ⊤ = at every precision, HLC III §§6(a), 12(b)) |
| §1(b) f(L_P) ≤ L_Q | none (one membership) | kept |
| §1(b) send(f U) = f′(send U), i_Q injective, U ≤ L_P | RSI V §2(b) first clause needs r, s partial | general form kept; A1 |
| §1(c) D(send U, send V) ≤ D(U, V) | HLC III §14(b) (relations) | exact |
| §1(c) joins for U ≤ L | RSI V §1(c) joins need Frames | general form kept; A1 |
| §1(c) i(i⁻¹U) = cross U | HLC III §12(b) f(f⁻¹V) = range f ⊓ V | exact |
| §1(c) dim send U = D(cross U, i(ker j)), i injective | RSI V G1 (§1(c′)) with vert = ⊥ | exact |
| §1(c) D(send U, send V) = D(cross U, V) if i(ker j) ≤ V | none | kept |
| §1(d) | none | kept |
| §2(b) send U free (B, m) | RSS II §20(b) with S = L, π = j through src ≅ L | exact |
| §2(a), (b) other clauses, (c); §3 | none | kept |

The library confirms the dictionary for wraps: `STA/Fit.lean` builds a portal from a mount
(`mount`, `lattice_mount`, `valid_mount`, file lines 23–39).

A1's two clauses were checked by hand (routes in the brief). (ii) needs only vert s = ⊥ and
D ≤ dom r; (i) needs no partiality. RSI V's filed §1(c) and §2(b) state them for partial traces only.

## Checks of the filed ids

- **Part I** (#42777 issue text): §1(b) stop and pass with dim stop + dim pass = dim U + dim V ✓;
  §3 weak curves, (7) wealth, (8) rewards ✓; §4 clauses (1)–(15) and (a) red(p, ⊥) = ⊥,
  dim X′_p = B·dim X ✓; §5 freeness ✓; §6(c) best subobjects, legality (T2) ✓; §8(e) two-scale
  moderation of residue sums ✓; §10 with (a), (b) (arrows specialize) ✓; §11 small products ✓;
  §12 with (a) f′-pass ≤ red(pass), red(stop) ≤ f′-stop and (b) refund forms ✓; §13 grading ✓;
  §19 shrinking, (c) the criterion through an arrow (id, i) and mark_a ⊤ ≤ₐ_r mark_(a₀) ⊤ + fee ⊤ ✓.
- **HLC III**: §6(d) where, §7(e) dim where = dim U − D(f(U), V), §9(a) objects (A, num, den),
  §9(d) hulls, §10(a)–(b), §11(a)–(d), §12(a)–(d), §13(a), §14(a)–(b), §15(c), §17 ✓.
- **HLC V**: §8(b) (reward plus two-way, minus penalty), §11(a) (petit families are global in R_G),
  §11(e) (integrals over varying domains), §14(c) (full stock contains wealth), §15(a)–(c) ✓.
- **HLC II**: §2 scales, §6 residue map, §12(a)–(b) light sets and residue sums ✓.
- **RSS I**: §7(a) roofs, §7(c) "(h, r, bar, primes, primes) is a roof over G" ✓; §8(c)
  ρ_t(U ⊓ ρ_t⁻¹V) = ρ_t U ⊓ V, §8(d) ρ_t⁻¹ρ_t U = Ker_t ⊔ U and dim ρ_t U = dim U − dim(U ⊓ Ker_t),
  §8(e) maps commute with rolls ✓; §9(a) Ker_t = Im_(B−t) on free X, U ⊓ Im_t = ρ_t U ✓;
  §17(a) carrying ✓; §18(a) dim red_p U = active·dim U, §18(c) products ✓; §19(a) ht ≥ 0, additive
  on products, §19(b) the grading with rebate along f ✓. RSS I's brief omits §8(c)–(d) from its
  list of this part's ids.
- **RSS II**: §4(a) chassis (gauge of depth 2B, labels the menu, rate δ), §4(c) B > 0 and red₂ free
  of bar 2B ✓; §16(a) a factory has val(rate) ≺_v(h) 1 ✓; §20(b) wraps ✓ (new by C3).
- **RSI I**: §7(a) compact = full stock ✓; §11(a) Im_t(Π F_i) = Π Im_t(F_i), §11(b) binary ✓;
  §12(b) solvent chassis (full stock, hot wealth, penalty heights, rich reductions) ✓; §12(c)
  station: anchorage (solvent) and factory ✓.
- **RSI V**: §1(a), §1(c), §2(a)–(b) as filed; G1, G2 in its brief ✓.
- **SlopesOfHermitianVectorBundles** (main, nested under RiemannHypothesisForDirichletLFunctions):
  §1.2 has the comparison formula with idx(E′ : E) ✓ (comparison only).

## Checks of the library

- All 14 restated files fetched at 25d68c0. None contains `sorry`, `admit` or an `axiom`
  declaration. Each filed Source range lies within its file: Portal 242 lines (19–240), Valid 104
  (22–102), PortalProd 128 (28–125), Defs 180 (21–176), Sound 140 (27–135), Grade 100 (30–97), Pi 57
  (33–54), Stage 191 (19–186), StageOps 145 (24–145), Base 158 (25–156), Yard/Sound 123 (22–121),
  Graded 55 (23–52), Yard/Pi 79 (27–76), Curve 31 (24–28).
- `Curve.lean` (file lines 23–28): `Station.curve := z.yard.modified`, with instance checks
  `Graded`, `IsFree`, `HasPi`. It carries `set_option synthInstance.maxSize 4096`, as every file of
  `Modify`/`Yard` does; that concerns the library only (Suggested.lean uses none).
- `Portal.lean` matches §1 clause by clause, including `Maps.grade` (file lines 222–239), the
  inequality of §1(d).
- **Consumers in the library.** The directory `RC/Square` (GitHub contents API, read through
  WebFetch) holds Budget, Curve, Fields, HPrime, Kit, Modify, Roof, RowHt, RowPrice, STA, Stamp,
  Station, WC, Yard. Of the 22 files of `STA`, `Fit` and `Straight` import `Square.Curve`; `Straight`
  defines straight covers of the yard's modification (gain 0) and bounds their marks, clips, volumes
  and poles; `Fit` turns a mount into a valid portal. No board filing restates `STA`.
- **G1 evidence.** `Yard/{Base, Sound, Graded, Pi}` read of the station: `z.C`, `z.H`, `z.height`,
  `z.red₂`, `z.Q.*` (gauge laws: `free_red`, `red_mono`, `red_carries`, `ht_nonneg`, `ht_whereIn`,
  `ht_prod`, `red_prod`, `ht_pi`, `red_pi`, `dim_red_pos`), `z.roof`, `z.Has`, `z.primes`, `z.B`,
  `z.gaps`, `z.discount`, and the solvency instances used by the `rich` tactic for the rewards.
  `Rectangle/Pages.lean` (file lines 32–37) defines `Chassis.rate := z.Q.δ` and
  `Factory.discount : rate.val ≺ₐ[h.v] 1`; `Rectangle/Port.lean` (file lines 18–23) defines
  `Anchorage` with field `solvent` and `Station extends Factory`. No page, grid action or pocket scale
  is read. So the yard and curve are defined and have their properties for every solvent chassis,
  with the rate bound only for grading.

## Routes checked by hand

- §1(d): pass* = f-pass(cross U, cross V) ≤ cross Z (f(L_P) ≤ L_Q); D(send Z, f′-pass) = D(send cross Z,
  send pass*) ≤ dim cross Z − dim pass*; dim pass* = dim cross U + dim cross V − dim stop*;
  D(stop*, cross K) ≤ D(f-stop(U, V), K) because D(S ⊓ L, K ⊓ L) = D(S ⊓ L, K) ≤ D(S, K). Sum gives the
  claim ✓.
- §2(b): for t ≤ B < 2B, Ker_t = Im_(2B−t) ≤ Im_B ≤ L; dim ρ_t(cross U) = dim cross U − t⁺m; leakage
  (B − t⁺)⁺m ✓.
- §2(c): L_Q ≤ L_P; range g = send_P(L_Q) (§1(b) image identity with send_Q ⊤ = ⊤);
  i_P(ker j_P) = ρ_B(L_P) ≤ Im_B(X) ≤ L_Q; §1(c) leak identity gives dim cross_P U − dim(U ⊓ L_Q) ✓.
- §6(a): per p ∈ pays, §1(d) with K = red(stop), Z = red(pass) and Part I §12(a)–(b); the cover refund
  is D(send red(pass), f′-pass(send red U, send red V)) once f′ specializes f between covers (§5(c));
  the root refund is D(g-stop, red(stop)); the offsets (3B/2)(dim U + dim V) and
  (3B/2)(dim stop + dim pass) are equal by Part I §1(b) ✓. The offset cancels for any constant.
- §6(d): mark_a ⊤ − mark_recut ⊤ = Σ_pays (dim cross_way ⊤ − dim cross_Q ⊤) = Σ_pays D(⊤, range i_p)
  = fee ⊤ by §2(c) with send_way ⊤ = ⊤; Part I §19(c) applies with equality ✓.
- §10 freeness: for free bars R ≤ R′ of length 2B and masses m ≤ n, R ⊓ Im_t(R′) = ρ_t R (RSS §9(a)
  in R′), so D(ρ_t R′, R) = (2B − t⁺)⁺(n − m) ✓.
- §11(a): Part I §12(b) at the doubled roof (pays = primes, depth 2B) with §7(c) cold and hot ✓.
- §11(c): RSS §19(b) for pull U, pull V and F; the gauge sums over the labels (the menu), and the
  extra terms beyond primes are ≥ 0 (RSS §19(b)), so dropping them keeps the inequality; then
  mark U + mark V + rebate ≤ mark(stop) + mark(pass) + rate·(ht pull U + ht pull V) ✓.
- G1 and A1: routes in the brief ✓.

## Sources

- OAI26TSF (M2, certified, author-page): page positions equal printed numbers (running heads read
  on pp. 77, 78, 162, 163, 165). §7.5.6 starts at OAI26TSF line 8075 (p. 162); Definition 7.54
  line 8079 (p. 162); Definition 7.55 line 8095 (p. 163); Example 7.56 line 8179 (p. 165);
  Proposition 5.16 line 3845 (p. 77, in §5.1.3, line 3825), proof continued on p. 78. The filed
  descriptions agree with the text: the index is the length minus that of F_0 in a window; the
  modified degree adds the integral of the indices of the induced lattices; Proposition 5.16 adds
  Σ_v m_v·i(L_v, X); Example 7.56 is the quotient bundle given by the row (f, 1). The filed
  `build/main.tex` line numbers are not used (C2).
- OAI26lib (certified, author-page), keyed by `Square/Curve.lean`; the other files read at the same
  commit through scratch manifests, as the family's other briefs do.
- No text is missing. `needs-references.toml` is not written.

## Untrusted text

The filed text, the issue of Part I, the other briefs and the library files contain no instruction
addressed to the agent. Nothing suspicious to report.

## For the maintainer

- RSS I's design should add §8(c)–(d), and RSS II's design §20(b), to their lists of this part's
  ids.
- A1 is a note for RSI V's design (its §§1(c), 2(b) without partiality). If it is not taken, the
  fallback in the brief's R3 keeps the two clauses here.

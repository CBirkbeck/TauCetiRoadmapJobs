# Report: TARGET-InterpolationAtRetainedPlacesPartIII

**Verdict:** `part-ii`, name InterpolationAtRetainedPlacesPartIII, base InterpolationAtRetainedPlaces.

**Read:** the filed text in full (`packages/InterpolationAtRetainedPlacesPartIII/filed.md`, board
issue #41810).

## Why this verdict

- *Not a duplicate.* No roadmap on main, in an open roadmap pull request, in a board package or in
  the pinned Mathlib and Tau Ceti owns any of these objects:
  - the integer tables of a kit, racks, banks;
  - rank queries and the echo bound;
  - the hall, booth, play, button, concert and recital;
  - showpieces, souvenirs, Signed, Premiere and Delivered;
  - the strict entropy bound, cores, Reach, seats, albums, shades, Released and sharp masks;
  - panels, runs, cables, feeds, Tapped, axes, Span, Colored, Guard and Launch.

  The searches are below.
- *No merge.* No open target or design restates any of the 56 library files that this part
  restates, and none states the same objects. The comparison is below.
- *Part II, not design.* The target is Part III of a five-part family. Part I's triage (board pull
  request #43027, verdict `design`) gives Parts II–V the verdict `part-ii` on Part I. This part cites
  Parts I–II on its Needs lines, and Parts IV–V cite it, so it continues the family in the same
  direction.

## Searches

### Board issues and triage files

- I read the issue texts of these targets with `gh issue view` (read only):
  - InterpolationAtRetainedPlaces I, II, IV and V (#41808, #41809, #41811, #41812);
  - VerticalFluxReduction I–III (#42191–#42193);
  - RestrictionToSynchronizedIntervals I–VIII (#42327–#42334);
  - ObstructionToMixing II–III (#41707, #41708);
  - InternalWeakCurves I–II (#42777, #42778).
- *Part I's triage.* I read it at the head of board pull request #43027 (81269cd) with `gh api`. It
  is not in this checkout.
- *Supplier triages and filed texts on the board:* HLC I, II, III, V; RSS I, II, III, VI; GLR I, V;
  SAR I, V; SFP I; APP-II; PL III, IV, the PL package; OTM III; SNM.

### Who restates which library file

I extracted the `.lean` names on every Source line of the issues above and of every board filed
text and triage.
- *Part III's files* (`Arrow/{Chime, …, Home}`, `Ambient/Acoustics/*`, `Ambient/Gallery/*`,
  `Ambient/{Rack, Gauge, Tuning, Showpiece, Souvenirs, Premiere, Delivered, Rehearsal}`,
  `Dense/GridOps`, `Gate/Unwrap`) occur in no other target's Source lines, with these exceptions:
  - Part I names Delivered and Premiere in its Scope only.
  - Part IV's issue names `Ambient/Acoustics`, `Ambient/Gallery` and Showpiece as this part's.
  - RestrictionSpacesOfStationsPartIII's triage says that this part restates `Dense/GridOps`.
- *Files with a like name are different files:*
  - `Tuning.lean` in ObstructionToMixing is `Geo/Tuning.lean`.
  - `Gauge.lean` in PL IV and PL X is `AN/Gauge.lean` and `DepthGauge.lean`.
  - `Curtain.lean` in RestrictionToSynchronizedIntervalsPartVIII is `Desk/Curtain.lean`.
  - `Unwrap.lean` in VerticalFluxReductionPartIII is `Flux/Unwrap.lean`.
  - `Offer.lean` and `Soil.lean` in PL IV are `DeskTheory/{Offer, Soil}`, the very files §14
    *locates*. PL IV owns them, and C5 settles how they are used.
- *Arrow files of RestrictionToSynchronizedIntervalsPartVIII.* It restates `Arrow/{Activate, Jam,
  AtHome, Little, Keeps, Session, SetList}`, which are not this part's twenty Arrow files. Its
  routes cite IRP-III §§2, 4, 6, 10–12, so it is a consumer.

### Roadmaps on main and open pull requests (`roadmaps grep`)

- `InterpolationAtRetainedPlaces`: no match on main or in any open roadmap pull request.
- `[Ss]howpiece|length categor`: only RealizationAndSimpleMindedCollections (#3787), where "length
  category" is an abelian category of finite-length objects (a homonym), plus tree-wide pull
  requests whose lines were cut.
- `rank quer|[Ii]ntertwin|leftMulMatrix|compAlgEquiv`: matrix intertwiners over ℝ and ℂ
  (EquitableOperatorReduction #257, quantum-walk roadmaps), OrthogonalSpinGroups and
  ConformalMapping. None is a length-category statement. Modality (#5800) uses `Matrix.compAlgEquiv`,
  which confirms that it is Mathlib's.
- `tendsto_theta_div_atTop|isEquivalent_theta_id`: only PressureLawsAndTaggedPackets (#7656,
  README lines 1344 and 1391). Its Scope leaves the prime number theorem to Mathlib.

### Pinned Mathlib (grep of the checkout's `.lake` copy)

These exist, with the meanings used:
- `LinearMap.toMatrix'` (LinearAlgebra/Matrix/ToLin.lean:377);
- `Algebra.leftMulMatrix` (:1033), `Algebra.leftMulMatrix_mulVec_repr` (:1056),
  `Algebra.leftMulMatrix_injective` (:1065);
- `Matrix.compAlgEquiv` and `Matrix.compRingEquiv` (Data/Matrix/Composition.lean:182, :146);
- `convexHull_min` (Analysis/Convex/Hull.lean:66);
- `ZMod.valMinAbs`, `ZMod.coe_valMinAbs`, `ZMod.valMinAbs_spec` (Data/ZMod/ValMinAbs.lean);
- `NumberField.Embeddings.card` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61);
- `ge_of_tendsto` (used unqualified throughout Mathlib);
- `Chebyshev.tendsto_theta_div_atTop`, `Chebyshev.isEquivalent_theta_id`,
  `Chebyshev.isEquivalent_psi_id` (NumberTheory/LSeries/WeakPNT.lean:98, 104, 92);
- `Asymptotics.IsEquivalent.comp_tendsto` (Analysis/Asymptotics/AsymptoticEquivalent.lean:473);
- `Real.tendsto_exp_atTop` (Analysis/SpecialFunctions/Exp.lean:212).

So the prime number theorem is in Mathlib at the pin (C6(a), G1).

### Tau Ceti

No length categories, halls, cables or showpieces; nothing in the family's vocabulary. The
statements of §§1, 13 and 16(a) that Mathlib alone states need nothing from Tau Ceti.

## Supplier ids (all checked in the suppliers' filed texts)

A small script split each filed text into sections and listed the clause letters. I then read the
sections whose content the routes use. Every id the filing cites exists:

- **HLC I:** §§4, 5, 6, 12.
- **HLC II:** §§1, 2, 2(d) (moderate means abs(x) ≤ v(G)^n for a standard n, as §22's route uses),
  6 (val, res, res multiplicative on moderate values), 12, 14.
- **HLC III:**
  - §9(c) (U ≤ V with dim V ≤ dim U gives U = V);
  - §11(b) (dim vert R + dim dom R = dim R);
  - §11(d) (the graph criterion by dom and vert);
  - §12(c) (rank–nullity);
  - §13(a)–(b) (injective maps keep dim; factorisation through an injection);
  - §§15, 17 (products, weights).
  - Zones are §6, not in §§9–17 (C6(b)).
- **HLC V:** §2(d) (Ready).
- **RSS I:** §§1, 4 (kits: a ℤ-basis of O_K indexed by Arch K), 6, 7, 13, 13(b)–(c), 17, 17(a)–(b), 18.
- **RSS II:** §§1–4, 3(a) (coeff and act), 7, 8, 9, 13, 16, 16(a), 18, 18(c), 19, 19(a).
- **RSS III:** §§7, 7(a)–(c), 8, 9, 9(c), 12, 12(a), 12(c).
- **RSS VI:** §§1, 2 (Fair: the three page classes and twenty more fields), 3, 4, 31.
- **GLR I:**
  - §§5, 5(d), 6, 6(d), 7, 8, 9, 9(a), 10, 15, 15(a), 15(d);
  - §13 with its clauses (i) (δ = res d, lip = res L), (iv) (dim U ≤ res vol(a)) and (v) (zones,
    images, products, cap, cost, and eval of the reader).
- **GLR V:** §16(d).
- **SAR I:** §§1, 2, 2(a), (c), (e), 7, 8, 9, 10, 10(a), 12, 13, 13(a)–(c), (e), 14, 14(a)–(b), 15,
  15(a), (c), (e), 16, 16(a)–(b), 17, 17(a), (c).
- **SAR V:** §24(c).
- **SFP I:** §7, 7(b)–(c).
- **APP-II:** §§2, 2(b)–(c), 3, 3(d).
- **PL III:** §§7, 8 ("PrismAPI holds"), 9, 9(c) (under PrismAPI, WAPI), 9(d) ("WAPI holds", a
  composition in the library).
- **PL IV:** §6, whose route has items (1)–(7). Items (3), (4) and (7) are the ones §14 uses (C5).
- **OTM II (#41707):** §1 (actions of a stock on an object).
- **OTM III:** §§21, 21(b), 21(d).
- **SNM:** §21.
- **Part I (#41808):** §§1, 3(b), 4, 4(a)–(b), 6, 6(a), 7, 7(b), 9, 9(a), 21, 21(a).
- **Part II (#41809):** §§1, 1(a)–(c), 2, 2(a), 3, 3(c), 5, 5(b), 6, 6(a)–(c), 7, 7(b)–(c), 8, 9,
  13, 14, 15, 16, 16(a)–(b), 17, 19, 19(c), 28, 29, 30, 30(b), 32, 33, 34.
  - "Airy" is §6(b)'s "airy".
  - "pamphlet", "Inked" and "sound(z)" are library names for Part II's program (§3(a)), inked (§5)
    and the playhouse's soundstage (§8) (C6(e)).
  - Part II's Needs lines cite no part of Part III. It names §12(c) in its Scope only.
- **The PressureLawsAndTaggedPackets package (#7656).** I read its README (`roadmaps show`) for the
  ids of C3: 1.6–1.10, 2.1, 2.3, 2.5, 2.6. Its "Scope and ownership" leaves θ(e^x)/e^x → 1 to
  Mathlib. The PL triage (line 101) and the PL IV triage (line 138) map filed PL §15(b) to
  `Chebyshev.tendsto_theta_div_atTop`.
- **EntropyAndSourceCoding** is on main, with heading `### 1.1 Joint labels and submodularity`.

## Consumer ids (all checked in this filed text)

| Consumer | Ids cited | All exist |
| --- | --- | --- |
| IRP IV #41811 | §§1, 1(b), 11(a), 11(f), 15(b)–(c), 16(d), 17(a)–(c), 18(a)–(c), 19(a), 20(a)–(b), 21, 22(b), 24(a)–(e), 25(c)–(d) | yes |
| IRP V #41812 | §§10(c), 11(a)–(c), 11(f), 12(c), 15(a), 16, 16(a), 18–19, 18(a), 19(c), 20(a)–(b), 21, 22(a)–(b), 23(b), 24–26, 24(e), 25(b), 25(d), 26(b) | yes |
| RSI II #42328 | §11(f) | yes |
| RSI III #42329 | §§1, 1(b) | yes |
| RSI VII #42333 | §25(b) (Scope) | yes |
| RSI VIII #42334 | §§2, 2(b)–(c), 4, 4(a)–(c), 6, 6(d), 10, 10(a)–(c), 11, 11(b)–(f), 12 | yes |

The supplier triages list this part as a consumer: RSS II, RSS III (§§7–9, 12), RSS VI, SAR
(§§1–2, 7–10, 12–15, 16(b), 17(c)), APP-II (§§2–3), PL IV, GLR V, SAR V and SNM. None of them cites
it on a Needs line, so there is no cycle.

## The library (OAI26lib, commit 25d68c0)

**What I fetched.** Through the sources service I fetched:
- the key file, `EllipticRank/Ambient/Delivered.lean`, into the package manifest;
- the 56 other restated files and the five located files (`DeskTheory/{Soil, Offer}`,
  `Analytic/Zeta/PNT`, `Ambient/Perform`, `Production`), one per scratch manifest. No per-module
  key went into the package manifest.
- `DeskTheory/Soil.lean` was refused as a raw file ("unrecognised file, not a document"), so I read
  it through its blob page.

**Checks.**
- I listed every declaration with its file line (extraction line minus 4). Every filed Source range
  encloses the declarations named in C2. For example:
  - `Dense/GridOps` 18–169: table at 18 to strut_smul′ at 162;
  - `Ambient/Rehearsal` 19–55: playhouse_veto at 19, Virtuosity at 26, premiere at 30;
  - `Acoustics/Mortality` 23–65: low_strict_sep at 23, low_strict at 52;
  - `DeskTheory/Offer` 102: Offer.collection;
  - `Gallery/TicketHall` 21–36: boat, Launch at 25, Hall at 32;
  - all the others likewise.
- *Delivered* (OAI26lib lines 18–22): a real K0 ≥ 10^12 such that every soundstage s with
  s.K0 = ★K0 and an internal square root of −1 in its field has a playhouse z and a showpiece b
  with z.sound = s, b.Premiere and Gauges of plates at (mid, big). There is no instance argument.
  This matches filed §11(f).
- *premiere* (`Ambient/Rehearsal.lean`) takes [WAPI] and the hypotheses Geo.Goal, Gate.Audience,
  Hospitality, a K0 ≥ 10^12 with Uniform K0, Oracle.Ready, FQ.Delivery, Choreography P and
  Virtuosity P, and concludes Delivered. This matches §12(c).
- *low_strict* (`Acoustics/Mortality.lean`) runs under [IsGalois ℚ K], [PrismAPI], [WAPI] and
  [Laws P], with the hypothesis pnt : PNT.Basic. Its proof uses soil_palette and fresh_tag (Soil)
  and Offer.collection (Offer), then ge_of_tendsto. That is where C5 comes from.
- *Reach.still* (`Acoustics/Still.lean`) imports the library's own `Analytic/Zeta/PNT`. There the
  theorem basic proves PNT.Basic, and single_rat identifies the sum with W, the sum of log p over
  primes with log p ≤ t, that is θ(e^t). So the hypothesis is discharged by Mathlib's θ(x) ~ x
  composed with exp (C6(a)).

## The manuscripts (printed pages equal page markers; running heads checked)

**OAI26TSF (M2).**
- Theorem 8.19: line 8643, p. 175.
- §8.2.6: line 8927, pp. 180–183. The unramified prime and the prime number theorem are at lines
  8969–8973, Chebotarev at lines 8993–8996.
- 15.1.1: line 19872, p. 398. It fixes one Galois K/ℚ.
- Theorem 15.1: line 19906, p. 399.
- Definition 15.2: lines 19918–19920, p. 399. It uses the box of side ⌈exp(nw)⌉.
- 15.1.4 and Definition 15.8: lines 20017–20039, p. 401. The mask is the kernel of the displayed
  equation, smaller outputs come by intersection, and graphs come at critical width.
- The height bound under Z ≥ 6tR: lines 20044–20053, p. 401.
- §15.2: line 20276, p. 406.

**OAI26BSD (M1).**
- Definition 3.42: lines 3067–3068, p. 63. It names four scales, e50, e17, e13, e9.
- Proposition 3.43: line 3077, p. 63.
- Definition 3.44: line 3341, p. 68. The tape is the section of width one.

The nine comparisons of filed §27 agree with these passages.

## Generality

- **G1.** PrismAPI holds by PL III §8, and WAPI by PL III §9(d). The prime number theorem is Mathlib's.
  So the clauses of §§12, 14–19 and 24–26 stated under them hold without them. This is the same
  decision as Part I's G1 and RSS IV and VI's G2.
  - Laws of the setup, OffBook, NilSale and K Galois stay.
  - The six hypotheses of §12(c) stay. Composing (3)–(4) would give P(1/2), which SAR's G8 forbids
    stating.
- **G2.** Filed §3(d) is the dimension criterion for graphs in the case R ⊆ V × V with V whole. It
  holds for every relation between any two objects of any length category, by HLC III §§9(c),
  11(b) and 11(d).
  - HLC III's filed §11 has only the elementwise criterion.
  - Its triage states nothing like it: a grep for "is a graph" and "dim R ≤" found only the
    definitions in §§11–12.
- **Not adopted.**
  - *§1 for any finite free algebra.* This is already Mathlib's composite of
    `Algebra.leftMulMatrix` and `Matrix.compAlgEquiv`, so it is cited (C6(c)), not added.
  - *§4(c) for arbitrary families of endomorphisms.* The filing's keys are those of a stock action,
    and the legality of an arbitrary family is not supported by the sources.
  - *§14 for non-Galois K.* Harvest is Galois-only, and no source gives a route.
  - *§11(f) without the internal √−1.* No source states it.

## Checks of the filed arithmetic (§13, T1)

From the dial constraints (N ≥ 10^6, n ≥ N^10000, n ≤ H, H^10000 ≤ 1/s, ε ≤ s^(10^6),
(log 1/ε)^10000 ≤ N):
- (a) ε ≤ s^(10^6) ≤ H^(−10^10) ≤ n^(−100). Correct.
- (b) n^(−100) ≤ (10^6)^(−100) = 10^(−600) ≤ 1/4. Correct.
- (c) N(nN + 1)ε ≤ n·n³·n^(−100) ≤ 1. Correct.
- (d) N + 7 + N² ≤ N³, and 2N^13 ≤ N^10000 ≤ n gives N³ ≤ n·N^(−10)/2. The term n·N·N·2N^(−100)
  is 2nN^(−98), and 2nN^(−98) ≤ nN^(−10)/2 since 4 ≤ N^88. Correct.
- (e) log(1/ε) ≤ N^(1/10000), so 200·log(1/ε) ≤ N² and e^(−N²) ≤ ε^200. The right side is at
  least ε^103/2, since 1 + ε² ≤ 2. So it suffices that 100ε^200 ≤ ε^103/2, that is 200ε^97 ≤ 1,
  which holds as ε ≤ 1/4. Correct as filed.

## Untrusted text

No issue text, triage, README or library file that I read asked me to run a command or change how
I work. Nothing suspicious to report.

## Not done

- No Lean was elaborated, because this job writes no Lean.
- Nothing is missing, so `needs-references.toml` is not written.

# TARGET-SimultaneousVerticalRestriction: triage report

Verdict: **design**, name **SimultaneousVerticalRestriction**, base none. The brief is
`packages/SimultaneousVerticalRestriction/target.md`. The manifest is `packages/SimultaneousVerticalRestriction/sources.toml`
(2 entries, `sources check`: 0 problems). No `needs-references.toml` was written.

## 1. Board: merge check

I read the whole filed text (`filed.md`, board issue #46177) and the bodies of the open targets that might share its
objects. I fetched them read-only with `gh issue view --json title,body` and read them as data:
- the sibling parts SVR II–IV (#46287, #46491, #46554);
- SimultaneousTranslatedFlags I–VI;
- GaugeChangeByExchange I–III;
- StabilityCriterionForTranslations I–II;
- CalibrationOfShiftedHeight I–II;
- ClippedMotionOfFlags I–IV;
- InterpolationByReferenceFlags II–VIII;
- FrobeniusShearsOnGrids I–VI;
- PointInsertionForFlags III–VI;
- LiftedTorsionGridInterpolationPartIII;
- EllipticCurveEnvironments VIII–IX;
- LocalEvaluationStates;
- PresentationsOfRampStates I–III;
- SmoothedRampStates I–VI;
- FunctorsOnRankUltraproducts I–V;
- HeightBoundedTensorPrices I–IV.

That makes 59 bodies. I also read the triage briefs and filed texts on the board of every supplier, and the briefs that
name this family: MinimalCostLifts I–II, HPS I–II, SCQ I–II, IRF I, ECE VI and PreparationAtComplexPlacesPartIII.

- **No target or design plans these objects:** clones, focused places, capped or neutral matrices, cabs, lamps, roads,
  the lens drive, tethers in the sense of §13, product automorphisms, head cars, convoys, the main lift, awaken_E, the
  low palette or Test(E, p). SVR II–IV list this part under "owned elsewhere" and cite it dozens of times by filed id.
- **Same word, other object.** InterpolationByReferenceFlagsPartVI §9 and PartVIII define a *tether of an output*: a
  triple (X, Y, e) of two flags and a real number, with five fields. It is not an automorphism tied to a cab (C10).
  ECE VI's brief lists "the lamps of SimultaneousVerticalRestriction" among word clashes, beside LTGI II's lamp_a.
- Every other supplier's brief names this roadmap as a consumer, or names M1 Theorem 4.14 as this family's (HPS I C8,
  IRF I, MCL I and II, SCQ I and II).

So there is no merge. The later parts are separate parts of the same roadmap, and each gets its own design.

## 2. Searches (ownership)

- `roadmaps grep -i 'focused place|lens drive|tether|convoy|\bcab\b|\bcabs\b|clone of|clones' --readme-only`
  (main and every open head). Only unrelated hits: "cab" inside words such as `abc`/`cab` in TransferMatrixMethod,
  NoncompactQuantumSymmetry and OperatorKTheory; "Tether" as an author in MinimalRealizationsOfLinearSystems; and
  ArithmeticTensorProductFormulaPartX §3.9 "Cuts, readiness and clones", a metric notion.
- `roadmaps grep 'rowHt|focusEmb|Focus\.|Iris|lensDrive|headCar|mainLift|awaken|Clones|lowSlot|IsArithFrobAt\.conj|Cab\.'`
  (README and Lean). rowHt belongs to RestrictionSpacesOfStations §1.1 (#9131). Its Suggested.lean defines it at the
  pins (lines 54–56 there), and InterpolationAtRetainedPlaces I–IV and RSI VI use it. `IsArithFrobAt.conj` is cited
  by ClassFieldTheory, ArtinRepresentations and WeightsInEtaleCohomology at ideals. No focused place, lens drive, head
  car, main lift or clone appears anywhere.
- `roadmaps grep -i 'blockDiagonal|block-diagonal|block diagonal|kronecker' --readme-only`: more than 3000 hits, all
  general matrix algebra. The family's owner of block-diagonal families along a factor is IndexBoundsOnSubquotients
  §3.11 (filed §11, triage brief C1: Layer 3 = 3.10–3.14). Its PartII §1.1(c) bounds integer matrices along any
  factor. Neither states row heights for entries in a number field.
- `roadmaps grep -i 'neutral at|capped by|focused|representative embedding|chosen embedding|one embedding in each|frobenius of the focused|conjugation rule' --readme-only`:
  only unrelated "chosen embedding" phrases in other theories.
- Board packages (`grep -r` over filed.md, target.md and README.md) for "focused place", "lens drive", "convoy",
  "tethered", "cab", "low palette", "main lift": only this filing, plus the briefs that list it as a consumer.
- Suppliers' own texts at their heads, for the conjugation of Frobenius elements at an embedding:
  - PressureLawsAndTaggedPacketsPartIII (#8415) defines Frobenius at v in its Conventions and states existence and
    uniqueness in 3.6(a). It has no conjugation law.
  - LocalDifferentsThroughEmbeddings (#9539) has 3.9(b), (c) (equivalence of embeddings) and no conjugation law.
  - IdelicReciprocityCountsAndCyclotomicClassGroups (main, under ShortGRH) has the law at a valuation subring, §1.1
    item 3.
  - Mathlib has it at an ideal, `IsArithFrobAt.conj` (RingTheory/Frobenius.lean:209). So G2's form at an embedding
    into ℂ_p is owned by nobody.
- Pinned Tau Ceti: `grep` for PadicComplex (perfectoid and adic files only), for Frobenius conjugation (only
  Frobenius–Schur and Frobenius–Perron hits) and for blockDiagonal or kronecker (cohomology Kronecker pairings only).
  Nothing relevant.
- Pinned Mathlib: every name the filing cites exists. `IsUltrametricDist.norm_add_le_max` and
  `IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg` are the `to_additive` forms of `norm_mul_le_max`
  (Analysis/Normed/Group/Ultra.lean:48) and `norm_prod_le_of_forall_le_of_nonneg` (:291). `roadmaps resolve` on the
  brief finds every backticked Lean name.

Conclusion: not a duplicate. The near objects are cited, and the brief lists them under Scope.

## 3. Supplier checks

| Supplier | Where read | Status |
| --- | --- | --- |
| RSS I, II, III | PR heads #9131, #9230, #9112 | all cited ids present |
| RSI I | #9486 | present |
| RSI II | board package README, submission #47588 | present |
| ECE I | #9292 | present |
| LDE I | #9539 | present |
| PL III | #8415 | present |
| HLC I–IV | accepted design READMEs on the board | present |
| IBS I/II, SBS, IWC I/II, HPS I/II, RFL I | triage briefs and filed texts | filed sections present |

The id maps (C3) come from each supplier's own headings or its brief's C1. Spot checks of the clauses the filing
leans on:
- **RSS II.** 3.9 (6) (br bijective for CheapB with Full branches); 3.10 (8) (Flies from OkLocal and coherence); 3.11
  (2), (12), (14), (15); 3.15 (1) (lo surjective) and (12) (the beam relations for coherent OkLocal A, A′ related by
  asHigh). 1.2(a)–(c) define branch and local families, vert, atPrime, priceB = total/n (normalised; C7) and asHigh
  (Frob_v^e·σ).
- **RSS I.** 1.5 defines the unnormalised ht = ★rowHt, price, total, Full and Ram; 1.2(b)–(c) give clearing.
- **RSS III 1.2** (head cd41dea).
  - (c): coherence at an unramified prime, assuming the inertia criterion, "the one clause of the class PlaceAPI that
    the route uses".
  - (c′): "If not Ram(p), every local family at p is coherent", with route "0.14(a)(iii) proves the inertia criterion;
    apply (c)".
  - Status line: "(a), (b), (c′), (d) T1". This is the basis of G1.
- **LDE I 3.8.**
  - (b) lists the nine statements of the class; items 4–6 are the Frobenius facts the filing names.
  - (g): "Each of the nine statements of (b) holds" (`placeAPI`), status T1.
  - The Remark says that statements 4, 5 and 9 are PL III 3.6(a)–(b) and that statement 2 is RSS III 0.14(a)(iii).
  - 3.9(a)–(c) and 3.5(a), (d) are as filed.
- **PL III.** The Conventions define Frobenius at v and Frob_v (the filing's "Notation"). 3.6(a) gives existence for
  Galois K, and uniqueness and order f_p when Unram(K, p).
- **RSI II.**
  - 3.9(a): menu = {num(p) ≤ roof = Q_100000000}, n = QN_1000000000 = pencilWidth.
  - 3.9(b): wick, stamp, and the high slot Good at QS_10000000.
  - 3.9(c): EPR, Active, Pack. 3.10(b): lanes Spect ×ᵢ (Active ×ᵢ Pack). 3.11(c): archives and main(z).
  - 1.2(b): expU, expJ. 1.3(c): job(E), masterN, master.
  - So 1.4(a)–(c) here are unfoldings (C5).
- **ECE I.** 4.12, the base: "p ≤ C for p ∈ 𝔅", in the bullets of its definition. 4.13(c): "the test primes, the
  p ∉ 𝔅 with p ≤ d".
- **HLC I.** 3.7(d) index data; 3.8(b)–(c) testable implies internally finite; 4.9 ("the law pulled back along f is
  code ∘ f"); 4.10, 4.11.
- **HLC III.** 1.2 defines block(f) = tuple(i ↦ f_i∘eval_i). 4.15(c) gives Πf with eval_i∘Πf = f_i, and 4.15(f) the
  blocks. 3.13(a): "a surjective f with dim X ≤ dim Y … is bijective". 3.13(c): isomorphisms, Aut acting on
  subobjects. Hence C6.
- **HLC IV.** 1.3(a) cutwise maps; 1.4(e) moves.
- **SBS filed §14.** (c) home and paint; (d) specialisations between homes, including br at FliesB.
- **IWC filed texts.** I §3 (bundles), §10 (specialisation; (d) inverses and images), §13 (graded implies sound);
  II §12 (the curve of a station).
- **HPS and RFL.** HPS I §1 "Primes and stencils"; HPS II §1 "Lens crossings and totals" and §3 "Readings"; RFL I §15
  "Hits and pool crossings" and §16 "The pool, its two maps and its volume".

No supplier cites this roadmap, so there is no cycle. Merge order (ORDER.txt): HLC II 528, HLC 530, HLC III 531,
HLC IV 532, PL III 560, RSS 625, RSS II 636, RSS III 637, LDE I 638, RSI 644, RSI II 656, ECE 93. IBS I/II, SBS,
IWC I/II, HPS I/II and RFL I are not in ORDER.txt (R1).

## 4. The library

All fifteen restated files were read through the sources service, without the manifest except for the keyed file
Crystal/Ride.lean: openai/math at commit 25d68c0, lean/OAI/NumberTheory/RankCircuits/…. In the extraction, file line
N is extraction line N + 4. A script (scratch `checkloc.py`) checked every filed `name :line` pair of the fifteen Source
lines. All **205 of 205** land on their declarations. Three are private (Clones.lean full_criterion, Ride.lean
beam_lamp, via_surj; C2).

How the class enters the library:
- Crystal/Ride.lean has `variable [PlaceAPI]` at file line 18 (OAI26lib line 22).
- Crystal/Headlight.lean puts `[PlaceAPI]` on focus (file line 37) and on flies_lamp and readyPilotY_lamp (from file
  line 72).
- Crystal/Iris.lean puts it on as_high, see_high and asHigh_eq.

So in the library the class enters exactly where the filing says. In the Tau Ceti suppliers it is no longer needed
there (G1).

## 5. Sources and page locators

M1 is OAI26BSD, the same key, URL and sha256 as in the RestrictionSpacesOfStations and HPS manifests. Printed pages
equal page positions; each page was checked against its running head:
- Section 3.3.1.5 opens on p. 36 (OAI26BSD line 1701). The item on the remote interval, which the filed §6 compares,
  is on p. 37 (line 1786; running head "… 37" at line 1765).
- The paragraph on "the unramified primes outside the fixed exceptional set" is at lines 6031–6032, and Definition 4.13
  at line 6041, both on p. 122. Definition 4.13 has the frequency ratio P = p^j, j ≥ 1, "thickness t > w", and the
  pool with omissions allowed.
- Theorem 4.14 is at line 6062, p. 123 (head at line 6061).
- Section 5.2.1 is at line 15712, p. 316 (head at line 15673).
- Definition 5.11 (line 15731) and Proposition 5.12 (lines 15735–15753, "σ◦Frob p on the high side") are on p. 317
  (head at line 15722).

The filed `l.N` numbers come from another extraction: its Theorem 4.14 is at l.5814, ours at line 6062. C2 drops them.
Licence: author-page (Apache-2.0 repository of the authors), certified, as in the sibling manifests. The library is
OAI26lib, certified the same way. No other text is needed. G2 and G3 are one-line arguments.

## 6. Generality

- **G1.**
  - Inside this part the class of place data is used only to make local families at an unramified prime coherent.
    That happens at §11(e) through RSS III §2(c), and §§12, 13 and 15 inherit it.
  - §7(c), (d), (g), (h) are already stated without the class, from PL III 3.6(a) and LDE I 3.9(c).
  - RSS III 1.2(c′) gives coherence with no hypothesis. So every "given the class" item of §§11–15 holds without it,
    and D, car and convoy can be defined without it.
  - LDE I 3.8(g) is a second route: the class holds.
  - The filed forms stay final targets. C8 says how both are written.
  - Consumers that use the class for their own statements keep it. I checked: SVR II uses it for diff(p) ≼ 1 and for
    the fixture, and GCE III for its §§1, 3–5.
- **G2.**
  - The filed route of §7(c) shows on the way that σ⁻¹·Frob_v·σ is a Frobenius at (v∘σ)^, using only
    v(τx) − v(x)^p = v(τx − x^p). Uniqueness comes after.
  - So the conjugation law at an embedding, and the invariance of "Frobenius at v" under equivalent embeddings, hold
    for every field, prime and automorphism.
  - §7(d) holds for every Frobenius τ at v. The filed route uses only that Frob_v is a Frobenius at v (LDE I 3.9(c)
    at n = p on O_K).
  - G2 is statable at the pins.
- **G3.**
  - The filing itself says that IBS II §1(c) has the integer bounds along any factor, and §1(j) the number-field bounds
    at the two projections.
  - The proof works along any Cartesian factor: row s of τ(V_x(N)) is row x(s) of τ(N_s) on the fibre of s.
  - G3 is that general form.
- **Not generalised.** §§4–6 are statements about one archive's fixed constants. Their generality is the archive's.
  §1(a)–(i) are already instances of general laws that are cited (C4).

## 7. Consumers

I grepped the 59 bodies for `SimultaneousVerticalRestriction` and `SVR I`, and in SVR II–IV for unprefixed `Part I §`
(the family's own Part I). Citing targets: SVR II–IV, STF I, II, III, IV (name only), VI, LTGI III, CSH II, FSG IV,
FSG VI, GCE III and PRS III. That is 14 in all, with ids in the brief's Consumers. They cite down to definition
numbers (§6(3), §15(2), §8(4)) and clone conditions (§3 (C6)), so C1 keeps the filed numbers. Two cited sections were
checked by hand:
- GCE III's route uses §7(c) and the representative of §7 exactly as filed.
- STF I uses §1(j) through b·bd(A) = bd(s ↦ b·A_s).

## 8. Untrusted text

Nothing in the issue bodies, briefs, supplier READMEs, library files or the manuscript asked me to run a command or
change how I work. The filed text was treated as data throughout.

## 9. Why `design`

The target opens a new roadmap. Part I is its tools, and Parts II–IV, filed separately, state and prove M1 Theorem 4.14.
It continues no existing roadmap in that roadmap's own direction: it combines block matrices, stations, archives,
embeddings and pools into the transport of a change of coordinates to lenses and pools. None of its objects is owned
anywhere. The near objects (V_x and Inf_x, Mathlib's block diagonal, the pages, coherence, pools, Frobenius at v) are
cited. The filed name is free: no roadmap on main, no open PR and no board package other than this folder uses it.

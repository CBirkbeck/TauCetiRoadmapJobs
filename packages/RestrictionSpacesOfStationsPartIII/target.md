Verdict: part-ii
Name: RestrictionSpacesOfStationsPartIII
Base: RestrictionSpacesOfStations
Owner: none

# Restriction spaces of stations, Part III: consequences of the pages for arbitrary plates, and the contracts of rebasing

Filed as board issue #41562. The design reads the whole filed text in
`packages/RestrictionSpacesOfStationsPartIII/filed.md`. This brief records the verdict and binds the
design to the items G1–G7 below. The most important:
- G1: fifteen other filed targets already cite this part by its filed numbers (`§2(d)`, `§3(a)`,
  `§6(d)`, `§9(c)`, `§12(b)(2)`, `§13(d)(2)`, …). The numbers stay readable.
- G2: §2(c) holds without the class PlaceAPI. The Lean itself proves the one field it uses with no
  class (RankCircuits/Place/Inertia.lean:81). The unconditional form is a new final target.
- G3: the standard form of §2(d) (diffLog ≥ 0, its vanishing, the sum R_K = Σ_p diffLog(K, p)) is a
  new final target. A downstream filing restates the same lemmas; it should cite this part.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | RestrictionSpacesOfStations | target #41560, submitted; no triage file |
| II | RestrictionSpacesOfStationsPartII | target #41561, claimed; no triage file |
| III | this roadmap | target #41562 |
| IV | RestrictionSpacesOfStationsPartIV | target #41563, available |
| V | RestrictionSpacesOfStationsPartV | target #41564, available |
| VI | RestrictionSpacesOfStationsPartVI | target #41565, available |

**Why `part-ii`.** The target is Part III of a six-part family and continues it in the same
direction. Part I builds station parameters, bars, radial views and gauges. Part II builds station
plates, their printing and the nine pages of laws. This part derives what the pages give for
arbitrary plates (Layer 1, §§1–6) and states, field by field, the contracts that later roadmaps
prove or assume (Layer 2, §§7–13). It rests only on Parts I–II among the parts of the family, and
Parts V and VI cite it. By the board's convention for the later parts of a family, Part I is the
Base (as for HyperfiniteLengthCategoriesPartVI and SimultaneousArithmeticRealizationPartV).

**No merge, not a duplicate.** I compared the target, object by object, with every open target and
design on the board, with main and the open roadmap pull requests, and with the pinned Mathlib and
Tau Ceti. The report has the detail.
- *RestrictionSpacesOfStationsPartII* (#41561) owns every definition this part uses (plates, the
  printing, the pages, Pass, fares, modes, Coherent, sepBill, ratioBill, booked, MM). Its filed text
  explicitly leaves this part's files to this part ("Not restated here (Part III of this roadmap):
  Rectangle/{Routing, Slice, Scalar, Vertical, Eval, Permit, Gap, Diff}, EllipticRank/Dense/{Grid,
  Bill}, EllipticRank/Rebase/…"). Both use Rebase/Budget.lean, at disjoint lines: Part II takes
  20–37 and 49–63, this part 65–88.
- *LocalDifferentsThroughEmbeddings* (#42586) §8 states the class PlaceAPI (§8(b)) and, "without
  the class", diffLog ≥ 0, its vanishing and the sum formula for R_K (§8(c)). Those are the same
  Lean lemmas as this part's §2(d) sources (RankCircuits/Place/API.lean:52–77). Its Needs line cites
  this part's §2(c), so it is downstream. The overlap is a handful of standard lemmas, not a theory:
  no merge. Ownership is settled by G2–G3.
- *RestrictionToSynchronizedIntervalsPartII* (#42328) §8 takes two fields of PlaceAPI and cites
  "RSS-III §2, Classification" for the classical proof of the inertia field. It is a consumer; G2
  turns that classification into a final target here.
- *InterpolationAtRetainedPlacesPartIII* (#41810) §1 restates EllipticRank/Dense/GridOps.lean, the
  laws of the grids of this part's §7. It cites §7 on its Needs line: a consumer.
- *RestrictionToSynchronizedIntervalsPartVII–VIII* (#42333, #42334) prove the contracts of
  §§12–13 (the rolling family and its soundness, the mesh law, the gain law, the upgrade). They cite
  §§7–13 here: consumers.
- *Libraries.* Neither library has station plates, the pages, flights or rebasing. Mathlib and
  Tau Ceti have the classical inputs of G2–G3 (Suppliers).

## Scope

**What this part owns.** Two layers, as filed. The order is forced: §§3–6 use §§1–2, and the
definitions of Layer 2 use §§3–5 (restrict, ev, br) and §9(e) uses §1.

1. *Consequences of the pages* (filed §§1–6).
   - §1: the ring laws of scalar(x), centrality, Full for x ≠ 0, OK(scalar(x)) ⟺ x integral,
     ht(scalar(x)) = home(x)/n; clearing denominators of branch families, matrices and elements.
   - §2: integrality at an internal prime (OkLocal, IntegralAt, atPrime, vertical) with their ring
     laws; coherence of vertical families; coherence at unramified primes (G2); the local
     differents diff(p), their hyperfinite sum rd over the menu and its residue form (G3).
   - §3: section maps under SectionPage: descent of the track, the five laws for vx, vy₂ and vy,
     monotonicity of v in the width, freeness of V₂ and Vy, injectivity of natMat(m) and its
     transfer to vy₂, vy, and the plain case as zone maps.
   - §4: branch actions under ColdPage: br and ver, their ring laws, commutation with rad and res,
     scalars.
   - §5: evaluation below and above the critical width: ev and res, the rank of a pair of apart
     slots, injectivity and surjectivity of Π_i ev(s_i, x) by comparing res x with Σ_i res μ_(s_i),
     and the G-forms.
   - §6: flights, Sub and their calculus under FlightPage; tolls and gap bills, with the bound
     toll(s, p) ≲_G s.t·(2·diff(p) + 3·log p) and the joining of any two modes by a power of p.
2. *The contracts of rebasing* (filed §§7–13). Definitions, stated field by field (G6):
   - §7: real and integer grids, scoping, representation, grid motors and grid actions;
   - §8: emitCols, maskCols, bill;
   - §9: Quota, quoteMesh, quotes, clients, bought families, target, cashBound, carts, costCart,
     the raw sale, saturation, quote sheets, quoted and net sheets; (e) the client facts (T1);
   - §10: restrict, mass, Sync, RadixSync;
   - §11: GoodCut, Total, Bounded, limit, MeshSale;
   - §12: mesh parameters, the class Rooted, watered plates, spans, amount, g-stability, gain,
     paying, minting, and the rebased sheets of a span;
   - §13: rolling families, trial(r, b), soundness, and the three laws as propositions: the gain
     law, the mesh law, the upgrade.

**Headlines of this part:** the evaluation theorem §5(e)–(g) and the toll and gap-bill calculus
§6(d)–(f), which Parts V–VI and RestrictionToSynchronizedIntervals take; and the contracts
§§12–13, which RestrictionToSynchronizedIntervalsPartVII–VIII prove and
InterpolationAtRetainedPlacesPartIII–V use.

**Imported by name and section, never restated.** Filed ids of each supplier until its design
numbers them (G1).
- *Part I* (the Base): §§1–2 (house, rowHt, clearing, §2(c)), §3 (guards), §4 (kits), §5 (station
  fields, home, rd, Ram, internal primes, §5(b) log p ≥ 1/2), §6(b) (n·t ≤ m(n) < n·t + 1),
  §7(c)–(d) (settings, the menu light at u, the fits), §18(a) and §19(c) (reductions of zones of
  height 0).
- *Part II*: §1 (widths, live, wide, dyadic, floorWide, loft, ledge, d), §2(a)–(d), §3(a), §4(a)–(c),
  §5(a), (c), §6(b), §7 (the printing and its derived families), §§8–10 (SectionPage, ColdPage,
  FlightPage, Coherent, sepBill, ratioBill), §13 (booked, bookingNum, MM, PricePage), §16 (Pages,
  trials), §19(a)–(c) (plus slots, onMiddle, air, AirPage).
- *HyperfiniteLengthCategories* I: §§4, 5, 6(c), 7(c). II: §§1(b), 2(b)–(d), 4(b), 6(b), 7(b),
  10(b), 12(a)–(b), 14(c)–(e). III: §§6–7 (7(b)), 9(a), (c), (d), 10(a)–(b), 12(a), (c), 13(a),
  14(a), 16(c), 17(d).
- *PressureLawsAndTaggedPackets* Conventions (R_K); *PressureLawsAndTaggedPacketsPartIII*
  conventions (Unram, diffLog) and §6(a) (Unram ⟺ e_p = 1).
- *IdelicReciprocityCountsAndCyclotomicClassGroups* 1.2(e) (on main): the prime 𝔭_v of an embedding
  into a p-adic normed field, and |v(x)| ≤ 1 ⟺ x integral at 𝔭_v (for G2).

**Not in this part** (as filed): any page (pages, the class Rooted and the smallness of Quota are
hypotheses wherever they occur); the headline (Part VI §§4, 31); the class PlaceAPI as a definition
(LocalDifferentsThroughEmbeddings §8(b); G2); the proofs of the contracts and the further rank
condition of the Lean's RebaseDone (RestrictionToSynchronizedIntervalsPartII §12(b), Part VIII
§19); the manuscripts' module hypotheses and their proof of Theorem 16.13 (M2 §16.4).

## Corrections and generality (binding on the design)

- **G1. Filed numbers stay readable.** The design numbers sections `### k.n`, the minor id being
  the filed number: §§1–6 become 1.1–1.6, §§7–13 become 2.7–2.13. If a check refuses ids that are
  not contiguous, use 2.1–2.7 for Layer 2. Either way, a Conventions table maps every filed `§k(x)`
  (including `§12(b)(1)`–`(10)` and `§13(d)(1)`–`(6)`) to its README id, together with the new
  clauses 1(b′), 2(c′), 2(d′) of G2–G4. Every id the citers use exists in the filed text (checked;
  Consumers).
- **G2. §2(c) without PlaceAPI.** The filed (c) takes an instance of the class PlaceAPI and uses one
  field, `unram_iff`: for K Galois over ℚ, a prime p and v : K → ℂ_p, p ∤ disc K iff the only
  σ ∈ Gal(K/ℚ) inertial at v (|v(σx) − v(x)| < 1 whenever |v(x)| ≤ 1) is 1. The Lean proves exactly
  this statement with no class (RankCircuits/Place/Inertia.lean:81, `unram_iff_inertia`).
  - New final target 2(c′): (i) the inertia criterion above, for every Galois number field K, prime
    p and v : K → ℂ_p; (ii) if not Ram(p), every local family at p is coherent, with no hypothesis.
  - Route of (i): σ inertial at v ⟺ σ lies in the inertia group of 𝔭_v = {x ∈ O_K : |v(x)| < 1}.
    By IdelicReciprocityCountsAndCyclotomicClassGroups 1.2(e), the valuation ring
    {x : |v(x)| ≤ 1} is the local ring at 𝔭_v. An inertial σ maps 𝔭_v into itself and acts
    trivially modulo 𝔭_v. Conversely an element of the inertia group acts trivially on the residue
    field of that local ring. The inertia group has order e_p (Mathlib
    `Ideal.card_inertia_eq_ramificationIdxIn`), and e_p = 1 ⟺ p ∤ disc K (PressureLawsAndTaggedPacketsPartIII
    §6(a); Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`; or directly Tau Ceti
    `Ideal.isUnramifiedAt_iff_inertia_eq_bot` with the conjugacy of the primes above p). (ii): transfer (i) to the internal station
    field (HLC I §5; station fields are Galois, Part I §5(a)), then the filed route. Status T1.
  - The filed (c) stays a final target as filed. Its hypothesis is written as the proposition (i)
    itself, named here, not as the class. The class is defined in LocalDifferentsThroughEmbeddings
    §8(b), whose Needs line cites this §2(c): importing it would be a cycle. PlaceAPI and its closed
    term (RankCircuits/Place/Complete.lean:84) appear in Source and Classification lines only.
  - If the design of PressureLawsAndTaggedPacketsPartIII (#42514) states (i) in its §6 before this
    design is written, the design cites it there and does not prove it twice.
- **G3. §2(d) in standard form.** New final target 2(d′): for every number field K and prime p,
  diffLog(K, p) ≥ 0; diffLog(K, p) = 0 if p ∤ disc K; and R_K = Σ_(p∈s) diffLog(K, p) for every
  finite set s of primes that contains every p dividing disc K. This is the filed route of (d),
  before transfer (Mathlib `Nat.prod_factorization_pow_eq_self`). The Lean states it as four
  lemmas (RankCircuits/Place/API.lean:52–77: `diffLog_nonneg`, `Unram.diffLog_eq`,
  `cofinite_unram`, `rdLog_sum`). The filed internal clauses of (d) are then its transfers (HLC I
  §5), with the residue sum of HLC II §12(b), as filed.
  - LocalDifferentsThroughEmbeddings §8(c) restates the same lemmas. It is downstream (it cites
    §2(c) here). It should cite 2(d′) rather than state it again (Consumers).
  - As in G2, if the design of PressureLawsAndTaggedPacketsPartIII states the same first, cite it.
- **G4. §1(b) at every bound above the price.** New final target 1(b′): for every branch family A
  and every r ∈ ℝˢ with r > priceB(A), some integral b ≠ 0 has OkB(b·A), home(b)/n ≤ r and
  htB(b·A) ≤ r; likewise for A ∈ mat with price, and for x ∈ K with price(scalar(x)). Route: Part I
  §2(c) (commonPrice < r gives one b clearing every member at r), transferred, divided by n. The
  filed (b) is the instance r = priceB(A) + 1/n and stays as filed.
- **G5. Direction of supply.** Suppliers are Parts I–II, HLC I–III, PL I (Conventions), PL III
  (conventions, §6(a)), IdelicReciprocityCountsAndCyclotomicClassGroups 1.2(e), Mathlib and Tau
  Ceti. No Needs line names a consumer. In particular:
  - not LocalDifferentsThroughEmbeddings (the class, G2);
  - not RestrictionToSynchronizedIntervals (the proofs of the contracts, the sound scan);
  - not Parts IV–VI;
  - not EllipticCurveEnvironments §13(a), whose remark identifies the inertial σ with an inertia
    group. It is a filed target of another family; it may be named in a Classification line as a
    comparison.
  - The filed purpose names RankAndOrderOfVanishing §§5.3, 5.4, 6.3. These stay in prose.
- **G6. Layer 2 is definitions, and its constants are the interface.**
  - State each structure field by field, as filed, with the Lean's constants. Conventions carries
    a table that names each constant once: Quota = [2^(Ejbits_14)], quoteMesh = Slack_590000000,
    the sheet bound Slack_580000000, the accuracies Slack_600000000 and Ej_12, K0 ≥ 10^9, the
    factors 1/100, 1/10^8, 50 and 10^4, and the scales EjS_17, EjS_54 and SlackS_600000000.
  - RestrictionToSynchronizedIntervalsPartVII–VIII prove the laws with exactly these constants, and
    InterpolationAtRetainedPlacesPartIII–V use them. No consumer asks for a parametric form, and none
    is a target.
  - Only §9(e) carries a proof (T1). §13(c)–(e) are propositions, not theorems of this part. The
    README says that the collection proves the soundness of a rolling family elsewhere
    (EllipticRank/Desk/Finale.lean:18, Exit.lean:13; restated in RestrictionToSynchronizedIntervalsPartVIII
    §19) and claims no status for it.
- **G7. Supplier ids.** The filing cites Parts I–II, HLC I–III and PL III by their filed numbers.
  The designs of HLC I–III and PL III keep the filed number as the minor id (their triages say so;
  PL III's §6 becomes 3.6). The design cites the ids those READMEs carry and rechecks them if a
  design renumbers. Parts I and II have no triage file yet (Risks, R1).

## Final targets

Each filed section is a final target at the filed generality, with the additions of G2–G4. The
locator is the filed section with its Source line in the formal library (OAI26lib, commit 25d68c0,
paths under lean/OAI/NumberTheory; RC = RankCircuits, Rect = RC/Rectangle, ER = EllipticRank,
DN = ER/Dense, RB = ER/Rebase). The triage checked every range against the declarations at those
lines (report). z is station parameters or plates as stated; K its station field, G = z.G,
B = res(bar), unit the motor's unit; ≲, ≈ are ≤ₐ, =ₐ at v(sharp), and ≲_G, ≈_G at v(G).

1. **Scalars and clearing** (filed §1(a)–(b); T1). The ring laws of scalar, scalar(x)·A = x·A =
   A·scalar(x), Full for x ≠ 0, the branch form with vert, OK(scalar(x)) ⟺ x integral,
   ht(scalar(x)) = home(x)/n, home ≥ 0. Clearing at priceB(A) + 1/n, price(A) + 1/n and
   price(scalar(x)) + 1/n. Source: Rect/Scalar.lean:16–116.
   - 1(b′) (G4): the same at every r > priceB(A), resp. price(A), price(scalar(x)).
2. **Integrality at a prime, coherence, local differents** (filed §2(a)–(d)). (a), (b), (d) T1;
   (c) T1 given its hypothesis. Source: Rect/Permit.lean:18–88; Rect/Diff.lean:17–50;
   RC/Place/API.lean:18–48 (the class), 52–77.
   - 2(c′) (G2): the inertia criterion for every Galois number field, and coherence at unramified
     primes with no hypothesis. T1. Source: RC/Place/Inertia.lean:43–84 (`mem_padInertia`,
     `card_padInertia`, `unram_iff_padE`, `unram_iff_inertia`).
   - 2(d′) (G3): diffLog ≥ 0, its vanishing off disc K, and R_K = Σ_(p∈s) diffLog(K, p). T1.
     Source: RC/Place/API.lean:52–77.
3. **Section maps under the section page** (filed §3(a)–(f); T1). Descent of track(A) from V(x) to
   V(y) under Pass(x, y, A) and vx as its map; the five laws for vx, vy₂, vy; x ≲_G y ⇒ v(x) ≤ v(y)
   and x ≈_G y ⇒ v(x) = v(y); vx(x, y, 1) injective; V₂(x, p) free of bar 2B and Vy(x, p) of bar
   B, both of mass unit·res x; vy = crop(vy₂, B/2, B); x + logSize(m) ≲ y ⇒ vx(x, y, natMat(m))
   injective; injectivity passes from vx to vy₂ and vy; the plain case as maps of zone objects.
   Source: Rect/Routing.lean:18–161; Rect/Slice.lean:19–100.
4. **Branch actions under the cold page** (filed §4(a)–(b); T1). br(s, 0) = 0, br(s, −A) =
   −br(s, A); ver a ring map on Cheap matrices, bijective on Cheap Full ones, commuting with rad(s)
   and res(s, t); scalars. Source: Rect/Vertical.lean:20–88.
5. **Evaluation below and above the critical width** (filed §5(a)–(g); T1). For apart s, t the
   rank of ⟨ev(s, x), ev(t, x)⟩ is unit·min(res x, res μ_s + res μ_t). Under both pages, for a
   legal family (s_i) of pairwise apart live slots on a G-small I: Π_i ev(s_i, x) is injective if
   res x ≤ Σ_i res μ_(s_i) and surjective if Σ_i res μ_(s_i) ≤ res x. The G-forms (f)–(g). Source:
   Rect/Eval.lean:20–174.
6. **Flights, tolls and gap bills** (filed §6(a)–(f); T1). The calculus of Flies, FliesB, FliesV
   and Sub; twisting; s.t ≤ ord(s)/n ≤ s.t + 1/n; fare(p, sepBill(s, p)) ≤
   2(s.t + 1/n)(diff(p) + log p); toll(s, p) ≲_G s.t·(2·diff(p) + 3·log p) for p in the menu;
   gapBill ≥ 0 with X ≤ fare(p, gapBill) ≤ max(X, 0) + log p/n and d-moderate load; toll + fare(shift n)
   ≤ fare(shift m) ⇒ Sub(s, p, m, n); Sub(s, p, twist(m, gapBill(s, p, m, n)), n) for all modes.
   Source: Rect/Permit.lean:92–178; Rect/Gap.lean:18–102.
7. **Grids and grid actions** (filed §7(a)–(c); definitions). Source: DN/Grid.lean:16–76.
8. **Column masks and bills** (filed §8; definitions, legal). Source: DN/Bill.lean:18–36.
9. **Quotes, clients, carts and the raw sale** (filed §9(a)–(e); definitions, (e) T1). Source:
   RB/Offer.lean:19–124; RB/Budget.lean:65–88.
10. **Synchronised cuts** (filed §10; definitions). Sync(z, U) with its six clauses; RadixSync.
    Source: RB/Sync.lean:16–49.
11. **Good cuts, totality, boundedness, mesh sales** (filed §11(a)–(d); definitions). Source:
    RB/Result.lean:16–65.
12. **Rooted and watered plates, spans, rebased sheets** (filed §12(a)–(e); definitions). Rooted
    is a class with the ten clauses of (b). Source: RB/Contract.lean:13–110.
13. **Rolling families and the laws of rebasing** (filed §13(a)–(e); definitions). Source:
    RB/Contract.lean:112–159.

The manuscript comparisons in the filed Source lines (M2 §16.1.3, Definitions 16.9 and 16.12,
Theorem 16.13; M1 Definition 3.31) are Classification lines, not targets. The 21 restated or
located files contain no `sorry`, `axiom` or `native_decide` (triage grepped them).

## Suppliers

On main:
- **IdelicReciprocityCountsAndCyclotomicClassGroups** 1.2(e) (ShortGRH folder): 2(c′) (G2).
- **Mathlib**: `Matrix`, `NumberField.house`, number fields and discriminants,
  `Ideal.inertia`, `Ideal.card_inertia_eq_ramificationIdxIn`,
  `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Nat.prod_factorization_pow_eq_self`,
  `PadicComplex` (ℂ_[p]).
- **Tau Ceti**: `Ideal.isUnramifiedAt_iff_inertia_eq_bot` (for a Galois extension of number
  fields; TauCeti/NumberTheory/NumberField/Frobenius/DecompositionGroup.lean), and
  `Ideal.isUnramifiedIn_iff_forall_inertia_eq_bot`
  (TauCeti/NumberTheory/RamificationInertia/Unramified.lean): an alternative step for 2(c′).
  ArithmeticGaloisRepresentations (main) already cites the first.

In open pull requests or on the board. All must precede this roadmap, and none of the family is yet
in `merge-order/ORDER.txt` (PressureLawsAndTaggedPackets is, at line 61):
- **RestrictionSpacesOfStations** (Part I, the Base; target #41560) and **Part II** (target #41561),
  as under Scope.
- **HyperfiniteLengthCategories** I–III (designs #42849, #42868, #42875), as under Scope.
- **PressureLawsAndTaggedPackets** (open PR #7656): Conventions, R_K = log|d_K|/n_K.
- **PressureLawsAndTaggedPacketsPartIII** (design #42514): conventions (Unram, diffLog) and §6(a).

**Additions to suppliers.** The filing asks none, and none is needed. The two classical statements
that a general library would want, the inertia criterion at an embedding into ℂ_p and the sum of
the local differents, are stated here as 2(c′) and 2(d′) (G2–G3). I searched for both by
mathematical object: Mathlib and Tau Ceti have the inertia group, its order and the
unramified ⟺ trivial-inertia criterion at a prime ideal, but not the formulation at an embedding
v : K → ℂ_p and not diffLog. The tree's roadmaps state neither (report).

## Consumers

Filed targets that cite this part by section (G1), with the ids each cites (every id exists in
the filed text):
- **RestrictionSpacesOfStationsPartV** (#41564): §§2(a), 2(d), 6(d).
- **RestrictionSpacesOfStationsPartVI** (#41565): §§3(a), 3(d), 5(a), 5(d).
- **InterpolationAtRetainedPlacesPartII** (#41809): §§2(d), 6(d), 7, 9, 9(b).
- **InterpolationAtRetainedPlacesPartIII** (#41810): §§7, 7(a)–(c), 8–9, 9(c), 12, 12(a), 12(c).
- **InterpolationAtRetainedPlacesPartIV** (#41811): §§7(a), 7(b), 8, 9, 9(c).
- **InterpolationAtRetainedPlacesPartV** (#41812): §§10, 12(b), 12(c).
- **RestrictionToSynchronizedIntervals** (#42327): §§7, 7(a), 7(c), 9(b), 9(d), 10, 11, 11(a)–(d).
- **RestrictionToSynchronizedIntervalsPartII** (#42328): §2 with its Classification (now 2(c′)),
  §§7, 12, 12(b), 12(d), 12(e), 13, 13(a), 13(b), and the Scope.
- **RestrictionToSynchronizedIntervalsPartIII** (#42329): §§3, 3(c), 7, 7(a), 7(c), 10.
- **RestrictionToSynchronizedIntervalsPartIV** (#42330): §§1, 1(a), 1(b), 3, 3(a), 3(c), 4, 4(a),
  4(b), 5, 5(a), 5(b), 5(d), 7, 8, 9, 9(a)–(c), 9(e), 10.
- **RestrictionToSynchronizedIntervalsPartV** (#42331): §§5, 5(a), 5(c), 10, 12, 12(b), 12(b)(2),
  12(b)(7), 12(e).
- **RestrictionToSynchronizedIntervalsPartVI** (#42332): §§2, 2(a), 3, 3(a), 3(e), 4, 4(a), 6, 6(a),
  6(b), 6(d)–(f), 10, 12, 12(a), 12(b), 12(b)(2), 12(d).
- **RestrictionToSynchronizedIntervalsPartVII** (#42333): §§1, 4, 5, 6(e), 6(f), 7–13, 8, 9(c),
  9(e), 10, 12(b), 12(b)(2), (3), (8), 12(e), 13(a), 13(b), 13(e). It proves the contracts of
  §§12–13.
- **RestrictionToSynchronizedIntervalsPartVIII** (#42334): §§3, 3(a), 3(b), 3–8, 7, 9, 9(a)–(d),
  9–13, 10, 12(c)–(e), 13(a), 13(b), 13(d), 13(d)(2). Its §19 states and proves the Lean's
  RebaseDone.
- **LocalDifferentsThroughEmbeddings** (#42586): §2(c). Note for its triage: its §8(c) restates
  2(d′) here and should cite it (G3); this part does not cite its §8(b) (G2).

None of them asks this part for an addition. Through them, the family's end goals are the
collection's statements on ranks, zeros and Ш (filed "Why it matters"; RankAndOrderOfVanishing
§§5.3, 5.4, 6.3, in prose).

## Sources

- **OAI26TSF (M2).** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: the authors' repository openai/math at commit 25d68c0, paper.pdf in the preprint's
    folder. Licence: Apache-2.0; class author-page; certified in `sources.toml`, same key as the
    sibling manifests. Machine-written, not refereed.
  - Locators checked in the PDF text (printed pages equal page positions): §16.1, from p. 436;
    16.1.3, from p. 438; Definition 16.9, p. 441; 16.1.8, p. 442; Definition 16.12 and Theorem
    16.13 "Slicing", p. 443. The filed comparisons agree with what these say (report).
- **OAI26BSD (M1).** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  ℚ*, same edition, same repository and licence; certified. §3.4.1 from p. 50; Definition 3.31
  "Critical width", p. 52. The filed comparison (isomorphism at the critical width; integral action
  when the increase in width covers the cost) agrees.
- **OAI26lib.** The formal library at commit 25d68c0. Apache-2.0; author-page; certified; keyed by
  RankCircuits/Rectangle/Scalar.lean. The other 20 files (Rectangle/{Permit, Diff, Routing, Slice,
  Vertical, Eval, Gap}, Place/{API, Inertia, Product, Complete}, Dense/{Grid, Bill},
  Rebase/{Offer, Budget, Sync, Result, Contract}, Desk/{Finale, Exit}) were read through the sources
  service at the same commit.
- **The tree.** The roadmaps under Suppliers, read at main or at their open heads, and the filed
  texts of Parts I, II, IV–VI and of the consumers.
- No book or paper is needed. No references request was filed: every text could be read.

## Risks

- **R1. Sequencing.** Parts I and II have no triage file, HLC I–III and PL III are designs not yet
  written, PL I is an open pull request, and the family is not in the merge order. The design waits
  until they are accepted and ordered, then maps G7's ids. Restating plates, pages, internal types
  or residue sums here is not an option.
- **R2. The acceptance test.** Plates, pages, ℝˢ, residue fields and legality are definitions of
  Parts I–II and HLC I–III and are in neither library. At the pins `Suggested.lean` can state:
  - 2(c′)(i) for K a Galois number field, p prime and v : K →+* ℂ_[p], with "inertial at v"
    defined in one line;
  - 2(d′) with diffLog(K, p) = v_p(disc K)·log p/[K:ℚ] and R_K = log|disc K|/[K:ℚ] defined in one
    line each;
  - optionally the standard core of the toll bound of §6(d): for reals t > 0, D ≥ 0, ℓ > 0 and
    n ≥ 1, with m = ⌈n·t⌉ and c = ⌈D/ℓ⌉, (m·ℓ + 2·m·c·ℓ)/n ≤ (t + 1/n)(2D + 3ℓ).

  Everything else is recorded as not statable until the suppliers exist, as the sibling parts
  record theirs. No `set_option`, no sorry'd data.
- **R3. Unrefereed source.** Everything rests on a machine-written, unrefereed manuscript and
  library, consulted as text; nothing was built. The triage checked by hand the routes of §§1,
  2(a)–(d), 3(c), 3(e), 5(a)–(b), 5(g), 6(a)–(f) and 9(e), every Source range, and the field lists of
  Layer 2 against the Lean (report). It found no mathematical error. The design rechecks what it
  rewrites.
- **R4. Citers use filed numbers** (G1). Renumbering without the Conventions table would leave
  fifteen targets citing ids that do not exist.
- **R5. Ownership of two standard facts** (G2–G3). If LocalDifferentsThroughEmbeddings or
  PressureLawsAndTaggedPacketsPartIII is accepted first with the same statements, the design cites
  them instead. Either way exactly one roadmap proves each, and no Needs line points downstream.
- **R6. Size.** Thirteen sections, several with long clause lists (§§3, 5, 6, 11–13). The design may
  split them into several `k.n` in their layer, keeping k.
- **R7. Homonyms.** The collection's words are defined at first use and kept apart from other
  meanings:
  - "quote" (§9; Part I §15 has unrelated quotes Quote_m);
  - "plate" (VerticalFluxReduction's plates are unrelated, as its filing says);
  - "span" (a pair of cuts, not a linear span), "net" (a covering quote sheet, not a topological
    net), "grid", "mesh", "bill", "toll", "sale", "cart", "rooted", "watered", "trial", "upgrade";
  - "the lowest universe" in §§5(e), 8 is a Lean detail of internal types. The README states it in
    a Lean note and states the mathematics for G-small internal types.
- **R8. The never-cite list.** Part I's filing cites a roadmap name that the worker's gate refuses
  in any README. This part needs none of it; the design must not copy Part I's Needs lines
  wholesale.
- No foundation far above the library is needed. Every route uses Parts I–II, HLC I–III, the named
  supplier sections, and finite matrix algebra, ramification of number fields and factorisation of
  integers from Mathlib.

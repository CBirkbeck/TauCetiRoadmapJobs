# Triage report: TARGET-RestrictionToSynchronizedIntervalsPartV

Verdict: **part-ii**, roadmap `RestrictionToSynchronizedIntervalsPartV`, Base
`RestrictionToSynchronizedIntervals`. The brief is `packages/RestrictionToSynchronizedIntervalsPartV/target.md`.

## What the target is

Part V of the eight-part family RestrictionToSynchronizedIntervals (board issues #42327–#42334). Two
layers, as filed:
- Layer 1 (§§1–5): subquotients U/L presented by a relation (a trace) onto a second object, with
  descent of subobjects, maps, products, ports, mounts and wraps; the hem rule; the cold balance.
- Layer 2 (§§6–10): shares of arcs; the bindings of a synchronized cut of rooted plates on the
  double-bar and middle sections; their exact balance on every arc; slot bindings (knots); reeds.

It restates 25 files of the collection's formal library: 23 under `EllipticRank/Rebase` and two
under `RankCircuits/VF`. It states none of the family's headlines.

## Why part-ii and not design, merge or duplicate

- **Family.** Part I's triage is merged (`design`, its brief lists Part V as a consumer of §17 in the
  Scope only). Part III's triage is submitted (`part-ii`, branch commit 0a6106878; read from the
  board branch). By the board's convention for later parts of a family, Part I is the Base, as for
  Part III. This part's only family supplier is Part III §7(b).
- **No duplicate.** No roadmap on main or in an open roadmap pull request, no board package and
  neither pinned library states traces with Frames, the descent along a framing relation with its
  dimension formula, the cold balance, bindings, heat, knots or reeds. Searches below.
- **No merge.** The one real content overlap is InternalWeakCurvesPartII §§1–3 (span portals).
  It is a sub-layer of each target, not the theory either plans (IWC II's subject is the
  modification and the curve of a station; this part's is the rebasing calculus), so I settled it
  by ownership (brief C3), not by a merge. Every other neighbour states other objects (below).

## Searches

**Board.** I read every board filing and brief that shares an object or a library folder:
- `grep` over `packages/*/filed.md` and `packages/*/target.md` for `Rebase/`, `VF/`, `SliceOK`,
  `ArcSlot`: only RSS II (Raw, Mount), RSS III (Offer, Budget, Sync, Result, Contract) and Part I
  (Raw, located only) name other `Rebase` files; nobody else names `VF/Spiral` or `VF/ArcSlot`.
- The issue texts of Parts II, IV, VI, VII, VIII and of InternalWeakCurves I–II (no board files
  yet), read with `gh issue view`, read-only. Parts VI and VII restate other `Rebase` files (Part VI:
  Shadow, Spread, Joint, Layer, Ratio, CropGap, Wind, …; Part VII: Tablet, Slit, Etch, Print,
  Sections, …). Part VIII restates `ER/Shuttle`, `ER/Desk`, `ER/Arrow`. IWC II restates
  `RC/Square/Modify/{Portal, Valid, PortalProd, …}`.
- Part I §§13–14 (portals, `ER/Low/{Tune, Portal, Frames, Twin}`): additive bijections between
  categories at two scales with approximate dimensions (Span_t). Other objects.
- Part VIII §§1–3 (cables, shuttles, knots of shuttles, relays): transfer between two categories
  along a chute, with approximate dimensions. Other objects; homonyms send and knot.
- InterpolationAtRetainedPlacesPartIV §22(c): the rank of joint evaluation for its own runs, by
  injectivity below the critical width (`Bl/AllCast`). §5(b) here is the abstract criterion for any
  plates. Comparison.
- HLC III §§11, 14 (relations; X/U and induced maps) and HLC VI §14(a) (sectors, down, dim down):
  suppliers. §3(d)'s stone frames obj(σ) as σ.hi/σ.lo and its descent is HLC VI's down, so HLC VI
  §14(a)'s dimension formula is the sector case of §1(c) (brief C4).

**InternalWeakCurvesPartII in detail** (issue #42778, §§1–3). A portal is a span i : src → X,
j : src → X′; send(U) = j(i⁻¹U); x sees x′ if (x, x′) = (i z, j z); P maps to Q by (f, f′) if seeing
is carried. Its relation R = {(i z, j z)} is a trace of §1. Clause by clause:
- §1(a) memberships and §1(b) mapping: §1(a) and the inclusions of §2(a) here, which need no
  partiality (G2 states them so).
- §1(c): D(send U, send V) ≤ D(U, V) is HLC III §14(b); for injective i, dim send U =
  D(cross U, i(ker j)) is the vert R = ⊥ case of G1 (with i injective, vert R = j(ker i) = ⊥,
  dom R = range i, ker R = i(ker j)).
- §2 (valid at B: i injective, Im_B X ≤ range i, j surjective, ker j = Im_B src): j∘i⁻¹ is a wrap
  of length B on range i in the sense of RSS II §20(b), and §2(b)'s freeness of send U is the drip
  freeness there.
- §1(d) (stop and pass), §2(c) (index of nested lattices), §3 (products of spans) are IWC II's own.

This part is broader on the shared calculus and was filed first (#42331 against #42778), so the
brief makes it the owner and asks IWC II to cite it. Direction check: no supplier of this part
(HLC I–III, VI; RSS I–III; RTSI I and III with III's suppliers DM, VFR I, IARP II–III, EGF I)
depends on InternalWeakCurves: the only briefs that name IWC (GLR I, GLR V, RSS V, EGF V, HLC I–V,
RSS I–II, RTSI I) list it as a consumer or a homonym. So IWC II can come after this part without a
cycle.

**Roadmaps on main and open pull requests** (`roadmaps grep -i --readme-only`): "additive
relation", "subquotient presentation", "SubquotientPresentation", "second isomorphism", "synchroni[sz]ed
cut", "bindings? of", "radial view", "subadditiv… on (arcs|intervals)", "superadditiv", "Frames\(",
"rebased". Findings:
- SpectralSequencesAndConvergence §1.1 (main) plans subquotient presentations in an abelian
  category, implemented in Tau Ceti (below). ExactSequencesOfTensorCategories (#6942) uses that
  Tau Ceti structure. Comparison for §§1–2.
- The other hits are other objects (additive relations in a Grothendieck group, transgressions,
  free products; "rebased" and "superadditive" in unrelated roadmaps of the large PR #5447).
- DimensionModulesAndDefinableSubspaces (#7645, `roadmaps show`): §§3.4, 4.1, 4.6 as filed; its
  README defers "subquotients" to Part II. DimensionModulesAndDefinableSubspacesPartII (#7646) §12.1:
  a subquotient is a family of subspaces closed under relative images and preimages, between a
  least and a largest member of arity one. Another object; comparison only.
- YoungIntegrationAndRoughPaths §2.1 (main): the sewing lemma's uniqueness clause (additive I
  within K(t − s)^γ′, γ′ > 1, of Ξ equals the sewing). SubadditiveAndMultiplicativeErgodicTheorems
  §1.1 (main): Fekete in EReal. Both as filed (§10's comparisons).

**Mathlib (pin).** Found: `LinearMap.quotientInfEquivSupQuotient` (LinearAlgebra/Isomorphisms),
`Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ` (LinearAlgebra/Quotient/Basic),
`Submodule.toLinearPMap`, `Submodule.existsUnique_from_graph` (LinearAlgebra/LinearPMap),
`LinearMap.rank_add_le` (LinearAlgebra/Dimension/LinearMap), `LinearMap.finrank_range_add_finrank_ker`,
`IsIdempotentElem.one_sub`, `CompleteOrthogonalIdempotents`, `le_of_forall_pos_le_add` (the
`to_additive` form of `le_of_forall_one_lt_le_mul`, Algebra/Order/Monoid/Unbundled/ExistsOfLE).
Searched and not found: any length category, rolling action, free bar, plate, or a descent
dimension formula along a relation (Mathlib's additive relations are only `LinearPMap` graphs).

**Tau Ceti (pin).** `grep` for LinearPMap, additive relation, subquotient, second isomorphism,
superadditive, subadditive, sewing, idempotents. Found `TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean`:
`TauCeti.SubquotientPresentation A X` (B ≤ Z in A with cokernel(B → Z) ≅ X), `π`, `image`,
`preimage`, `orderIso` onto [B, Z], `trans`, `subquotient`, `mapInduced` with `mapInduced_unique`,
`mapInduced_comp`, `MapsTo` with `MapsTo.Z_le_pullback`, `MapsTo.B_le_pullback`. This is the
lengthless form of Frames, descent and Sends in an abelian category; no length or dimension.
Comparison (brief C4), not an input: HLC III's length categories are not Mathlib categories.
Nothing else relevant (the other hits are tensor-category and Krull–Schmidt files).

## Checks of the filed mathematics

**Supplier ids.** I read each cited section in the supplier's filed text and checked the content
used:
- RSS I §5(b) (num p, log p = hlog num p), §6(a)–(d) (slots, cells, μ_s(l, r) ≤ (t/a)(r − l),
  μ/b ≤ ν ≤ μ/a, trim), §8(a)–(e), §9(a)–(d) (with the chord), §10(c), §11(a)–(c), §§17–18(a).
- RSS II §1(a)–(c), §2, §4(c), §6 (modes), §7, §8 (SectionPage (1)–(9)), §9 (ColdPage (1)–(13);
  §5(b)'s conclusion is (2)), §11 (HotPage, (10)), §12 (Seat, unwind, Mounts, TrayPage (1)–(14)),
  §14 (DigitPage (1)–(13)), §16(a), §19(a)–(c) (AirPage (1)), §20(a)–(b). RSS II's brief lists this
  part as citing §§1, 1(a)–(c), 2, 4, 4(c), 7–12, 14, 16, 19, 19(c), 20, 20(a)–(b); the filing also
  cites §6 and §19(a)–(b), which exist.
- RSS III §5(a), (c), (e), §10 (Sync (1)–(6)), §12(b) (2), (6), (7), §12(e). RSS III's brief lists
  this part's §§5, 5(a), 5(c), 10, 12, 12(b), 12(b)(2), 12(b)(7), 12(e); the filing also compares
  §5(e), which exists.
- HLC II §6(a)–(b), §14(e) (Ej_j, EjS_j). HLC III §§7, 9(c)–(d), 10(a)–(b), 11(a)–(d), 12(a)–(c),
  13(a), 14(a)–(b), 17. HLC VI §14(a).
- Part III §7(b) (filed text on its board branch): the telescoping rule with the quadratic form and
  the chunk form, as §§6(b), 10(a) use them.

**Routes checked by hand** (each step against the supplier clause it cites):
- §1(c) dimension (t = r ⊓ (D × ⊤) and HLC III §11(b)), and G1 (the same with vert t = vert r).
- §2(b) kernel clause and rank; §4(b) freeness of X′ (dim Im_d X′ = dim ρ_d U − dim ρ_d L).
- §5(a) hem rule (dimensions through RSS §18(a) and modularity); §5(b) cold balance, all three
  cases (res x = 0; Σ ≤ res x through y = val(c)·x; res x < Σ through the thinner slots t_i, whose
  bands are those of s_i, so they stay apart).
- §6(a) (share(p, b, a·num p) = 1 − share(p, a, b) as log p = hlog num p; μ_s = s.t·log p·share),
  §6(b) (F on [1, b/a] and the chunk rule).
- §7(b) cut identities (DigitPage (1), (10), with x ≈ fare(p, e), and dimensions with
  res w = res x + res y, sharp = G for rooted plates).
- §8(a); §8(b) twin bound (chord for S = T ⊓ ker f, ρ_(B−h)(D) ≤ ρ_(B−h)(S) ⊓ ker g, rank–nullity);
  §8(c) (DigitPage (3)–(4)); §8(f) both inequalities and the stability clause by RSS §11(a)'s leak
  formula.
- §10(a) (u with left-anchored subadditivity and the quadratic rule), §10(b)
  (ν_m − μ_m/m.b ≤ (s.t/s.a³)(m.b − m.a)²), §10(c) (kernels by ranks; cells by trims; the three slices).

No error found. §§6(c)–(d), 7, 8(d)–(e), 9, 10(d) are T2 as filed (the library's side conditions).

**Generality.** G1 and G2 are the forms of §1(c)'s dimension clause and §2(a)'s matching clauses
that need no partiality; both routes are checked above (G1 is the same computation as §1(c) with
vert t = vert r). I also checked that §§6(b), 10(a)–(b) cannot be stated over an arbitrary ordered
field: on [0, 1] in ℝ(ε), f(x, y) = −ε·st(y − x) is additive (st is additive on finite elements),
−f(x, y) = ε·st(y − x) ≤ (y − x)² (0 for infinitesimal y − x, and an infinitesimal against a
non-infinitesimal square otherwise), and f(0, 1) = −ε. So the legality hypothesis, which lets Part
III §7(b) telescope internally, is needed, and the filed form is the general one.

**Library.** I fetched all 25 files through the sources service at commit 25d68c0 (key
`EllipticRank/Rebase/Frames.lean`; extraction lines are file lines + 4). Every declaration named in
the filed Source lines is at the line the filing gives, and none of the 25 files contains `sorry`
or an axiom. Witness: OAI26lib line 21 (`Trace`, file line 17), line 36 (`Frames`), line 41
(`Sends`), line 147 (`dim_down`), line 162 (`dim`). Notes:
- The structure `Sends` is declared in `Frames.lean` (file line 37), not in `Send.lean`, which
  holds its lemmas and `Preserves` (file line 105). The design cites by declaration name, so this
  does not matter.
- `Balance.lean` has a private lemma `strip` (a ≤ b + x·m for 0 < x < 1, m ≥ 0 gives a ≤ b): brief
  C8 replaces it by Mathlib `le_of_forall_pos_le_add`.

**Manuscripts.** Fetched through the sources service (author-page, certified). Printed pages
equal page positions (running heads read):
- OAI26TSF: Definition 16.12 and Theorem 16.13 "Slicing", p. 443 (OAI26TSF line 22087 marker,
  line 22096 the theorem); §16.4, §16.4.2, p. 451 (lines 22493, 22502, 22523); §16.4.3,
  pp. 452–453 (lines 22542, 22567, 22591); Theorem 18.10, p. 490 (lines 24499, 24504; clause (3)
  line 24522). The filed comparisons agree: §16.4.2 proves proportionality on masks by permutation
  invariance and doubling and eliminates branch blocks (§10); §16.4.3 takes the station cut as the
  reduction of U, independent of width, makes a tall rectangle's cut project onto the station cut,
  and splits the rectangle cut over shell pieces by bounding each projection by the proportion
  (§§8–9); Theorem 18.10(3) descends cuts with length fractions as standard parts (§1).
- OAI26BSD: Theorem 3.80 "Final restriction theorem", p. 102 (lines 5017, 5046); its proof in
  §3.7.5, p. 103 (lines 5066, 5069), restricting a predicate W to U/D′ as ((W ∩ U) + D′)/D′
  (line 5093). The filed comparison agrees.

## Consumers

Read in the issue texts (data): Part VI (#42332) cites §§1, 4, 4(c), 6–9, 6(a), 6(c), 7, 7(a),
8(f), 9 (preliminaries, Definition), 9(c), 9(d), 10, 10(a)–(d). Part VII (#42333) cites §§1(a)–(c),
2, 2(a)–(d), 3(a), 3(c), 3(d), 4, 4(a), 4(b), 5(a), 5(b), 6(d), 7 (opening; Definition and (a)–(b)),
7(a), 7(b), 8(f), 9, 9(b)–(e), 10(c)–(d). Every id exists in the filed text. Parts II, IV and VIII
cite nothing here. Part III's brief lists "Part V: §§2, 7(b)"; the §2 comes from this filing's
Scope sentence on Part VI, so the only Part III id used here is §7(b) (brief C2).

## Sources

`sources.toml` records OAI26TSF, OAI26BSD and OAI26lib (keys of the sibling briefs), all certified,
author-page, Apache-2.0. No text is missing; `needs-references.toml` was not written.

## Untrusted text

Nothing in the filing, the issue texts, the READMEs or the fetched files asked for any action
outside the job.

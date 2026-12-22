# Triage report: TARGET-RestrictionSpacesOfStationsPartIV (board issue #41563)

**Verdict:** `part-ii`, name RestrictionSpacesOfStationsPartIV, base RestrictionSpacesOfStations.
The brief is `packages/RestrictionSpacesOfStationsPartIV/target.md`. The manifest is
`packages/RestrictionSpacesOfStationsPartIV/sources.toml` (`sources check`: 0 problems). No
`needs-references.toml` was written.

## Why this verdict

- **Family.** The filing is Part IV of the six-part family RestrictionSpacesOfStations.
  - Part I was triaged as a design (`packages/RestrictionSpacesOfStations/target.md`).
  - Parts II and III are claimed targets with no triage file. Parts V and VI are available
    targets.
  - Sibling parts of other families on this board were triaged as part-ii on their Part I
    (PressureLawsAndTaggedPacketsPartIII and PartIV; SimultaneousFeasibilityOfPricesPartIII;
    SamplingFromExpandingNetsPartII).
  - This part's Needs lines cite Part II §§6(a), 18(a) and no Part I section. The brief records
    that Part I need not precede it.
- **No merge.** No open target or design plans the same objects (Searches, 1 and 2).
- **No duplicate.** Neither library nor any roadmap owns lattices in a localised prism ring, and
  the general algebra the part uses is either cited (C5 of the brief) or absent from the libraries
  (Searches, 3 and 4).

## Searches

### 1. Open targets and designs on the board (consolidation)

I read, read-only, the issue bodies of the 58 open targets that have no file on the board
(`gh issue view`, saved in scratch). For designs I read the board packages' `filed.md` and
`target.md`.

- **By name.** I grepped for "RestrictionSpacesOfStationsPartIV", "RSS-IV" and "Part IV §".
  - RSS V (#41564), RSS VI (#41565) and IRP I (#41808) cite this part (Consumers of the brief, with
    every id).
  - RSS II and RSS III cite no Part IV section.
  - RSI VI's "Part IV §7(a)" and IRP V's "Part IV §§11, 26" are their own families' Parts IV.
- **By library file.** I grepped every body for the 35 restated file names (Rix, Gap, Box, Coat,
  Split, Axes, Squeeze, Fraction, Move, Principal, On, Canon, CRT, Double, Cross, Annex, Colors,
  Interpolate, Sep, Conduct, SepGap, Ratio, Rack, Stylus, Crate, Flat, Cabin, Fees, Letter, Side,
  Lock, Common, Signal, Outer, Boost).
  - Only IRP I names a file of this part, RL/Rix.lean, citing the transfer ("rix along braid").
  - The other hits are different files with the same base name in other folders: `Rect/Gap.lean`
    in RSS III, `Geo/Fraction.lean` in ObstructionToMixing, `A/CRT.lean` in
    EllipticCurveTorsorPoints, `R/Deck/Box.lean` in RSS V, `Rect/Mail/Double.lean` in RSS VI, and
    others.
- **Board packages.** I grepped `packages/*/filed.md` and `target.md` for `Rectangle/Local`,
  `1/(πU)`, `lat(X_j`, `sep(j, m)` and `crate C(k`.
  - Only PressureLawsAndTaggedPacketsPartIV matches.
  - Its filed §7 (the rebates, T2) defines panes `(p^k, u^d)` and
    `len(X, Y) = μ·log[Y : X ∩ Y]/log q` inline in its route, citing RL/{Annex, Rix, Gap}.lean
    and Mathlib's relative index.
  - Its triage (`packages/PressureLawsAndTaggedPacketsPartIV/target.md`) keeps that as the route of
    one theorem. It gives `len` no section.
  - So there is no second owner, only a definition repeated inside a route. PL-IV supplies the RSS
    family (it names RSS IV–V as citers of its §7) and cites nothing of it. This part owns `len`;
    PL-IV's route is mentioned in prose (C4).
- **Prisms.** PressureLawsAndTaggedPacketsPartIII (design #42514) owns prisms and PrismAPI (its
  triage's T7–T8) and lists the RSS family as consumers. ActivationOfProjectedProducts IV's prisms
  are other objects (PL-III triage).

### 2. Merge order and pull requests

- `merge-order/ORDER.txt` (board checkout and `origin/main`) contains PressureLawsAndTaggedPackets at
  line 61. It contains no RSS part, PL-III or PL-IV.
- `scratch/open-pull-requests.md` and `scratch/board-packages-index.txt` name none of them.
- The name RestrictionSpacesOfStationsPartIV is used by no roadmap on main, no open pull request
  (`roadmaps list`) and no package other than this one.

### 3. Roadmaps on main and in open pull requests (`roadmaps grep`, mega-PRs filtered)

| Query | Result |
| --- | --- |
| `relIndex\|relindex\|relative index` | uses of Mathlib's relative index in group theory, lattices and number fields (GlobalNumberFields, IntegralLattices `relIndex_mul_relIndex` for its carriers, ReductiveGroupsPartII, …); no calculus of lengths or gaps of submodules |
| `Commensurable\|commensurab` | commensurable subgroups in group theory (GromovHyperbolicGroups 1.4 with Tau Ceti `GroupTheory/Commensurable.lean`, DecompositionGroupsOfNumberFields 1.4, …); none for submodules of a ring |
| `IsWeaklyRegular\|weakly regular\|bi-regular\|biregular` | Koszul complexes and HKR (EnhancedDerivedSheaves, HochschildHomologyAndHKR); no counts of two-element quotients |
| `length_quotient_span_pair\|quotient by two equations\|span_pair` | GroebnerEliminationAndBezout §6.4 (README lines 1097–1111) and its Scope and ownership (line 1410), which name Tau Ceti's file of lengths of quotients by two equations and their additivity over a product of equations; SchemeAndStackFoundations cites `length_quotient_span_pair_comm`. The filed claim about §6.4 is accurate. |
| `shortExact_quotientInfSup\|quotientInfRingEquivPiQuotient\|quotientInfToPiQuotient` | uses of Mathlib's Chinese remainder theorem (ArithmeticInterpolationDeterminants, ClassicalArithmeticCompletion, …) |
| `PrismAPI\|Witt prism` | only PrismaticCohomology's "Witt prism ideal (p)", another object |
| `mulQuot\|quotOfMul` | no match |
| `-i --readme-only 'cabin\|separated lattice\|ratio lattice\|canonical lattice'` | canonical lattices of Hodge theory and VOAs only, other objects |

### 4. Pinned libraries

**Mathlib** (file and line at the pin):

- `Mathlib/GroupTheory/Index.lean`. Each lemma carries `@[to_additive]`, so each has an
  `AddSubgroup` form:
  - `relIndex_mul_relIndex` (126), `relIndex_eq_one` (487);
  - `relIndex_map_map_of_injective` (94), `relIndex_comap` (89);
  - `inf_relIndex_right` (132), `relIndex_sup_left` (149);
  - `relIndex_le_of_le_left` (404), `relIndex_le_of_le_right` (409);
  - `relIndex_ne_zero_trans` (414);
  - `index_pi` (643, an index, not a relative index).
- `Mathlib/GroupTheory/Commensurable.lean`.
  - `Subgroup.Commensurable` (61), with `@[to_additive]`, is defined by `IsFiniteRelIndex` both ways.
  - Its `refl`, `comm`, `symm`, `trans` and `equivalence` (66–81) have additive forms.
  - Its `map`, `comap`, `map_injective_iff` and `inf_left` (100–122) carry no `to_additive`, so
    there is no `AddSubgroup.Commensurable.map`. This corrects my first draft of C5.
- `Mathlib/RingTheory/Regular/RegularSequence.lean`: `RingTheory.Sequence.IsWeaklyRegular` (136).
- `Mathlib/RingTheory/OrderOfVanishing/Basic.lean`: `Ideal.mulQuot_injective` (62),
  `Ideal.quotOfMul_surjective` (84), `Ideal.exact_mulQuot_quotOfMul` (95) and `Ring.ord_mul` (111).
- `Mathlib/RingTheory/Localization/Away/Basic.lean`: `IsLocalization.Away` (54). It is at the pin,
  so the filing's remark that it was found in another revision is moot.
- `Mathlib/RingTheory/Ideal/Quotient/Operations.lean`: `Ideal.quotientInfToPiQuotient` (202) and
  `Ideal.quotientInfRingEquivPiQuotient`.
- `Mathlib/RingTheory/Coprime/Basic.lean`: `IsCoprime.mul_dvd` (130).
- `Mathlib/FieldTheory/Galois/Basic.lean`: `IsGalois.card_aut_eq_finrank` (106),
  `IsGalois.of_card_aut_eq_finrank` (516), used by G1.
- `Mathlib/RingTheory/Frobenius.lean`: no lemma on powers of a Frobenius element.

**Tau Ceti:**

- `TauCeti/RingTheory/Intersection/Basic.lean`:
  `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors` (215). Its hypothesis is
  that `h` is a nonzerodivisor modulo `f`, exactly the clause of bi-regularity §2(b) uses.
- `TauCeti/Algebra/Category/ModuleCat/Quotient.lean`:
  `Submodule.shortExact_quotientInfSupShortComplex` (120).
- `TauCeti/RingTheory/Frobenius.lean`: `IsArithFrobAt.mk_pow_smul` (151): `σ^n` acts on `S ⧸ Q` as
  the `q^n`-th power. This is the induction of §19(a), which the filing calls "written out here".
- `TauCeti/NumberTheory/LocalField/Different/Monogenic.lean`:
  `TauCeti.natCast_differentExponent_eq_addVal_aeval_derivative_minpoly`, the monogenic different
  of the §13 comparison. HodgeTateAndCanonicalSubgroups names it (README line 3146).
- Completed/LocalFieldsRamification's contract *Different and discriminant* exists (README line
  253).

## Sources read and locators checked

**M2 = OAI26TSF.** The extraction is the cached `paper.pdf` at 25d68c0. Printed page = position.

| Locator | Page | Witness |
| --- | --- | --- |
| §16.1 | 436 | OAI26TSF line 21769 |
| Definition 16.6 | 439 | line 21918 |
| Definition 16.8 | 440 | line 21941 |
| Definition 16.9 | 441 | line 21989 |
| Definition 16.11 | 442 | line 22058 (item (4) at line 22075, same page) |
| §16.3, 16.3.1 | 446 | lines 22281, 22287 |
| Definition 16.14, 16.3.2 | 447 | lines 22319, 22336 |
| 16.3.3 | 449 | line 22400 |
| 16.3.4 | 450 | line 22457 |

- Running heads: lines 22294 (447), 22343 (448), 22394 (449), 22444 (450).
- I read 16.3.2–16.3.4 (lines 22336–22470). The filed §22(2), (3) and (5) describe them correctly:
  - filtering by factors, the exact sequence for `I = (x^i)`, `J = (x′^k)` with `I ∩ J = IJ`, and
    node length `ikm`;
  - the Teichmüller factor of valuation `R_p` raised to `2nt`, with depth `2tR_p/a`;
  - the ratio option `Σ_(i<nt) (p/T)^i L`.

**M1 = OAI26BSD.**

| Locator | Page | Witness |
| --- | --- | --- |
| §3.4.1 | 50 | OAI26BSD line 2433 (running head line 2410) |
| Definitions 3.32, 3.33, and the paragraph on full separation after 3.33 | 52 | lines 2518, 2532, 2544 (running head line 2508) |
| §3.4.2 | 53 | line 2594 (running head line 2554) |
| Definition 3.35 | 54 | line 2606 (running head line 2605) |
| §3.4.4 | 58 | line 2808 (running head line 2807) |
| "Characters on the full module" | 59 | line 2862 (running head line 2856) |
| Definition 3.81 | 104 | line 5155 (running head line 5117) |

- The filed §22(10) agrees with the "Characters" paragraph: a unit per character reducing to the
  vertical root on each branch, after inverting two.
- The paragraph after Definition 3.33 describes full separation by simultaneous residues at
  branch factors, as §22(8) says.

**OAI26lib.** I read 37 files at 25d68c0 through the sources service. Extraction line = file
line + 4. In the table, each "found" entry is file line:declaration.

| File (under `RankCircuits/Rectangle` unless noted) | Filed lines | Found |
| --- | --- | --- |
| Local/Rix | 13–116 | 13 rix … 113 rix_le |
| Local/Gap | 18–110 | 18 Linked … 102 gap_add |
| Local/Box | 13–133 | 13 box, 42 Bi, 94 mult … 125 mult_prod |
| Local/Coat | 11–88 | 11 Coat … 80 box_eq |
| Local/Split | 12–89, 63 | 12 X_in … 80 box_hi; 63 box_ext |
| Local/Axes | 13–115 | 13 pi … 112 mult_X_pi |
| Local/Squeeze | 15–28, 31–62 | 15 pi_box, 24 U_box, 31 pp_uu |
| Local/Fraction | 13–72 | 13 pivot … 71 κ_of |
| Local/Move | 14–188 | 14 Lattice … 186 uu_le |
| Local/Principal | 12–66 | 12 atX … 64 atX_ι |
| Local/On | 12–79 | 12 I … 72 On.scale_box |
| Local/Canon | 12–104 | 12 incl … 100 step_of_mult |
| Local/CRT | 12–83 | 12 Fork … 78 fork_X |
| Local/Double | 14–83 | 14 double … 72 rix_relax |
| Local/Cross | 12 | 12 crate_cross |
| Local/Annex | 12–43 | 12 Pane … 41 finite |
| Local/Colors | 14–70 | 14 B … 62 stitch_at |
| Local/Interpolate | 13–78 | 13 cop_beta … 39 interpolate |
| Local/Sep | 15–97 | 15 sep … 89 Represents.mem_lat |
| Local/Conduct | 12–67 | 12 clearance … 54 conduct |
| Local/SepGap | 14–79 | 14 contact … 70 gap_sep |
| Local/Ratio | 15–68 | 15 rat … 62 ratio_pp_uu |
| Local/Rack | 17–66 | 17 lanes_le … 55 penNib_le |
| Local/Stylus | 15–85 | 15 penNib_mul … 72 mast_off |
| Probe/Crate | 16–80, 76 | 16 crate … 71 length_crate; 76 Linked.lanes |
| Probe/Flat | 45–107 | 45 flat … 103 flat_plinth |
| Dock/Cabin | 20–114 | 20 Cabin … 112 Part.berth |
| Dock/Fees | 22–54 | 22 clean … 53 link |
| Dock/Letter | 27–96 | 27 Letter … 81 stable |
| Lens/Side | 22–108 | 22 lock … 91 slit_layer |
| Lens/Lock | 21–58 | 21 lock_coat, 40 slit_upper, 49 slit_lower |
| Lens/Common | 24–81 | 24 frob_power, 29 collide_val, 50 common |
| Compass/Signal | 26–97 | 26 eval_iff … 90 lift_at |
| Compass/Outer | 27–95 | 27 outer … 70 outer_ratio |
| Compass/Boost | 33–81 | 33 order_here … 67 boost_ghost |
| `RankCircuits/Place/Inertia` | 101, 34 | 101 pad_frob_iter, 34 padAV_smul_pow |
| `RankCircuits/Prism` | (PL-III §7) | 61 WPrism, 106 PrismAPI |

Every filed range encloses the declarations it names; no drift was found.

## Checks of the filed mathematics

I checked these by hand from the filed definitions and the WPrism fields (`Prism.lean`, OAI26lib
lines 65–107).

- **§1.**
  - (a): each clause, including the transfer. The map `Y/(X ∩ Y) → Y′/(X′ ∩ Y′)` is injective by the
    membership condition and onto by the last hypothesis, since `y′ − f(y) ∈ X′ ∩ Y′`.
  - The monotonicity `ind(A, B) ≤ ind(X, Y)`.
  - (c) and (d) from the tower formula.
- **§2.**
  - (a): symmetry of bi-regularity (`xz = yw ⇒ x | w ⇒ z = y·(w/x)`), `xy | z`, the cancellation, and
    the closure clauses.
  - (b): exactness of `0 → A/(x, z) → A/(x, yz) → A/(x, y) → 0`. Cardinalities multiply, with 0 for an
    infinite one.
  - `N(x^n, y^m) = N(x, y)^(nm)` through the symmetric pair.
  - (c): the binomial clause (`n + m ≤ k + 1`), the induction for coats (step
    `(n, k) → (n + 1, k + 1)`), and the last two clauses.
- **§3.**
  - (a) from WPrism's `p_prime`, `u_prime`, `p_ndvd`, `u_ndvd`, `beta_reg`, `U_not`, `p_not` and the
    consequence `beta_prime`, with §2(a).
  - (b) from `Xi_eq` and `c_eq`.
  - (c) from `beta_card` and `c_sum_ne`.
  - (d) from `e_mul`.
  - (e), (f) as routed.
- **G1 (new).**
  - `N(U, X_j) = ∏_σ N(β(j, σ), U) = q^(#Gal)` by §§2(b), 3(a) and `beta_card`.
  - Also `(X_j, U) = (π, U)` because `a` is a unit. `T` is free of rank `n_K` over `R`, so
    `#T/(π, U) = q^(n_K)`.
  - `q_gt` gives `#Gal(K/ℚ) = n_K`, so `K` is Galois (`IsGalois.of_card_aut_eq_finrank`).
  - The Lean's WPrism has no Galois hypothesis; only PrismAPI.fine asks for one. So every prism
    lives over a Galois field, and the "K Galois" hypotheses of §§3(e), 13(e), 16(d), 18(c) are
    automatic.
- **§4.**
  - (a): `κ` exists because every nonzero `a ∈ O_K` divides its norm, a nonzero integer, which is a
    unit of `F`. Primes `ℓ ≠ p` are units of `R` (`nat_unit`), and `p = ι(π)` is a unit.
  - (c): the step calculus via §1(d).
- **§5(c).** `(πU)^n(y − z) = xt` and `(x, (πU)^n)` is bi-regular.
- **§6(c).** The transfer with `X = (x, y)`, `Y = T`, `X′ = cut`, `Y′ = lat`. The step is
  `gap(cut, lat) = len(cut, lat) = nμ`.
- **§7(c).** `U^(c(i,k)) ∈ (β(i), β(k))`, and `U` is a unit of `F`.
- **§8.** (a)–(d). In (d), the tower `lat(xy) ⊆ double ⊆ lat(x) ∩ L` and the transfer via the glued
  `w`.
- **§9(b).** `#R/(p^k, u^d) = q^(kd)` by §2(b).
- **§11(c).** The interpolation induction. Coherence gives `c = 0`, hence coprimality. The correction
  `r′ = r + wd(b − ar)` works modulo `f_t` and each `f_t′`.
- **§12(c), §13(d)–(e).** `contact(s ∪ {σ}) = contact(s) + 2Σ c` with `c(i, i) = 0`. The gap equals
  `m²·contact·μ/2` by `c_sum`.
- **§14(a)–(b).** The three cases of signs of `a` and `b`, with §3(f) and §5(e).
- **§18(b)–(c).** The coat with defect `m_X + m_Y`. The clause on `Z` through `D = (j_X, m_X − m_Z)`
  and §5(c). Both indices equal `q^(n_K e m_X m_Y)`. The last clause via §3(e) with `N = f`.
- **§19(b).** `g = Frob_v^k·colour(i)·colour(i′)^(−1)` is inertial by `c_norm`, `c_residue` and
  (a).
- **§20.** (b) by contraction of a maximal ideal of the integral extension `T ⊇ R`. (d) by
  `ζ_lifts`.
- **§21(c).** The exponent inequality for `n ≥ 1` and `n = 0`.
- **G2.**
  - Every "under PrismAPI" clause reaches PrismAPI only through §11(b), which uses only
    `local_frac`. PL-III §8 proves that clause (PL-III filed §8, "Local fractions: §6(c) …").
  - So the unconditional forms hold, T1 from the filed clauses and PL-III §8.

I did not re-derive §§15–17 and §20(a), (c), (e) beyond their routes' shape. The design checks
them (Risks).

## Untrusted text

Nothing in the issue bodies, roadmap READMEs, library files or manuscripts read for this job
asked for any action. No passage was treated as an instruction.

## Files written

- `packages/RestrictionSpacesOfStationsPartIV/target.md`
- `packages/RestrictionSpacesOfStationsPartIV/sources.toml` (OAI26TSF, OAI26BSD, OAI26lib; same
  keys and files as RestrictionSpacesOfStations)
- `packages/RestrictionSpacesOfStationsPartIV/reports/TARGET-RestrictionSpacesOfStationsPartIV.md`

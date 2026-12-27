# Triage report: TARGET-LiftedTorsionGridInterpolationPartIII (board issue #46830)

**Verdict: `part-ii` of LiftedTorsionGridInterpolation, name LiftedTorsionGridInterpolationPartIII.**
The brief is `packages/LiftedTorsionGridInterpolationPartIII/target.md`. This report records what I read,
what I searched and how, what I checked, and why the verdict follows.

## 1. What I read

- The whole filed text, `packages/LiftedTorsionGridInterpolationPartIII/filed.md` (§§1–7, the motivation,
  the sources and the licence field).
- The family's two briefs: `packages/LiftedTorsionGridInterpolation/target.md` (Part I, ids 1.1–1.8,
  2.9–2.16) and `packages/LiftedTorsionGridInterpolationPartII/target.md` (Part II, ids 1.1–1.5,
  2.6–2.12, 3.13–3.15, G3 = 3.13(e)), and the filed texts of both where Part III cites a clause.
- The suppliers' current texts: EllipticCurveEnvironments (board package README = PR #9292 head),
  EllipticCurveEnvironmentsPartII and III (accepted board designs), EllipticCurveEnvironmentsPartVI (brief
  and filed text), LocalDifferentsThroughEmbeddings (board package README, and the PR #9539 head through
  `roadmaps show`), PressureLawsAndTaggedPacketsPartIII and RestrictionSpacesOfStations (board package
  READMEs, PR heads through `roadmaps show`), SimultaneousTranslatedFlags, SimultaneousVerticalRestriction
  and PointInsertionForFlagsPartVI (briefs and filed texts), EllipticCurves and ArithmeticTensorPrices
  (main).
- The merge order `merge-order/ORDER.txt`, the board-packages index (header only: no package is under
  review today) and the open-pull-request list.

## 2. Consolidation (open targets and designs)

Method: by object, not by name. The objects of the target are: the cluster family on G × G with mixes
and presses; leaves, kernels and barrels at a test datum; harvest and crease; approximation at the
embeddings over one prime with an archimedean cost; fee, err and hits; labor, pallet and paged elements;
lifting a press; local and global pairs; served functions, vessels and the bottle; prepared functions
from basic tests, the shifted ζ-value and K-wraps; the strict Hasse inequality; τ_p, O_p, strain, grow,
bud; Frobenius data at every test datum; the order of a test prime on the grid.

- Board packages: `grep -l` over every `filed.md`, `target.md`, `README.md` and `design/README.md` for
  the paths Pas/CRT, Crystal/{Recess, Vintage, Bottle, Stave, Bunch, Crease, Forecast}, BottleUses,
  Spectral/Color and the name `small_lift`: only this target and PointInsertionForFlagsPartVI (which
  restates Spectral/Color and cites nothing of the Crystal files) match.
- Open board issues (`gh issue list -R TauCetiProject/TauCetiRoadmapJobs --search "<q> in:body"`, read
  only): for each of `Crystal/Forecast`, `Crystal/Bottle`, `Crystal/Vintage`, `Crystal/Recess`,
  `Pas/CRT`, `Crystal/Stave`, `Crystal/Crease`, `Crystal/Bunch`, `hasse_strict`, `global_pair` the only
  open issue is #46830, except `Crystal/Forecast`, which #47125 (FrobeniusShearsOnGridsPartIV) also names,
  in its list of files "cited as support through the entries that restate them, and not restated here".
  Searches for `LiftedTorsionGridInterpolationPartIII`, `"LGI III"` and `"LTGI III"`: #46830 and #47125
  only; `LiftedTorsionGridInterpolation` adds the two family designs and #46995
  (FrobeniusShearsOnGridsPartIII, which cites Part I §8 only).
- The statements of the other open targets in the job's list were read by object. The nearest are:
  FrobeniusShearsOnGrids II–VI (other Crystal files on the internal master grid; FSG IV restates
  Crystal/Breeze, whose frob, bud, gust, grow are the internal transfers of this part's §6(a), (b));
  SimultaneousTranslatedFlags II–VI (spectral tests, stamps; they share suppliers only);
  EllipticCurveEnvironmentsPartVIII, IX (their filings cite PIF VI and STF, not these files).
- EllipticCurveTorsorPointsPartII (DESIGN #43349, blocked), filed §1(c) and brief C1 (id 1.1(c)): adelic
  approximation at a finite set S of primes with targets in the completions K·padQ e, bound p^(−n_p) at the
  representative pads, integrality at the other primes, and archimedean cost adelicCost K + Σ_(p∈S)
  n_p·log p. The filed §2(b) here is its case S = {p}, n_p = d, with targets in K depending only on the
  place, plus the step |y|_v ≤ max(|y − x_v|_v, |x_v|_v) ≤ 1 that makes y integral. The hit of §2(e) is not
  an instance: it puts the centre −z at the archimedean places, which ECTP II 1.1(c) does not allow. This
  is a neighbour sharing one special case, not a second theory: §2 restates the collection's own
  declarations (Pas/CRT `small_lift`, `small_lift_matrix`; Crystal/Recess `hit`) with routes of two lines
  through LocalDifferentsThroughEmbeddings 3.8. The brief keeps §2(b) as filed and names ECTP II 1.1(c)
  in a Compare line (a blocked design with no ORDER line cannot be a supplier on a line of needs).

No merge.

## 3. Is it planned already? (duplicate search)

- `roadmaps grep` (main and the open roadmap pull requests) for
  `Crystal/(Stave|Bunch|Crease|Recess|Vintage|Bottle|BottleUses|Forecast)|Pas/CRT|small_lift|RankCircuits/Crystal|cluster function|coloured ratio|colored ratio`:
  no match anywhere. A broader pattern with "global pair", "vessel", "bottle", "paged" matched only
  unrelated uses (Klein bottle, global pairings of other theories).
- The strict Hasse inequality: `roadmaps grep -i` for `strict Hasse`, `a_[pq]² < 4[pq]`, `|a_[pq]| < 2√[pq]`,
  `²? + 1 ≤ 4[pq]`: only ModularSymbolsPadicLFunctions (README line ≈2278, a remark that a_p = 0 for
  supersingular p ≥ 5 "because p | a_p and a_p² < 4p") and AdicSpaces III/IV ("strict Hasse loci", another
  notion). No roadmap states a_q² < 4q for non-square q. EllipticCurves' README mentions non-squares only
  at line 1779, on quadratic twists. Tau Ceti: `grep -rn` for `frobeniusTrace_sq_lt`, `sq_lt_four`,
  `four_mul_card.*lt` in TauCeti/: only Golod–Shafarevich and modular-group lemmas; `HasseBound.lean`
  has the non-strict `frobeniusTrace_sq_le_four_mul_card` (line 48, every Weierstrass curve over a finite
  field), `abs_frobeniusTrace_le_two_mul_sqrt_card` and `hasse_bound`; `Isogeny/Frobenius/Subring.lean:167`
  has that π is not an integer when the cardinality is not a square, which is equivalent to the strict
  inequality for elliptic curves but is not it. Mathlib has no Hasse bound. Hence G2 is new.
- Frobenius on torsion and the adjunction: EllipticCurveEnvironmentsPartVI 2.2 owns the Frobenius element's
  action on the grid (it lists this part as a consumer); LiftedTorsionGridInterpolationPartII 3.13 owns the
  structure of Frobenius data and the adjunction given it; EllipticCurves §1.12 and Layer 2, and Tau Ceti
  `TauCeti.Isogeny.weilPairing_eq_weilPairing_dual`, own the classical forms. This part constructs the data
  (3.6(d)) and the ring homomorphism at a focused place (3.6(f)); no one else does.
- Adelic approximation: see §2 above (ECTP II 1.1(c)); LocalDifferentsThroughEmbeddings 3.8(b), (d), (f),
  (h) and ArithmeticTensorPrices §§2.3, 2.5 are this part's suppliers, not owners of hits or paged elements.

Not a duplicate.

## 4. Why `part-ii`, and of which base

Part II (brief) leaves Frobenius data as hypotheses (its C4) and says Part III constructs them; it lists
Part III as its consumer for 1.1, 2.8(a), 2.9(a), 2.12(a)–(c), 3.13(a)–(b), 3.14(d), 3.15(e). Part III's
filed text cites exactly those, plus 3.13(d). It continues the family in the same direction, starting
where Part II stops. The family's base is LiftedTorsionGridInterpolation, as in the sibling briefs
(EllipticCurveEnvironmentsPartVI, SimultaneousVerticalRestrictionPartIII, PointInsertionForFlagsPartVI and
others all give the family root as Base).

## 5. Supplier ids, checked at their current texts

| Supplier | Checked where | Clauses Part III cites, found with the meaning used |
| --- | --- | --- |
| EllipticCurveEnvironments | board README = PR #9292 head (`roadmaps show`) | Conventions "Numbering": §n → layer.n; 1.1(b) grids; 1.3(c) χ_n; 2.6(b); 4.11(b) tr counts nonsingular points; 4.12 every p ∉ 𝔅 good; 4.13(b) S contains the z with z^(d^(256+ℓ)) = 1; 4.13(c) jobs, test primes; 4.13(d) ζ(P) ∈ S for torsion P ∈ full, b ∉ main, χ_n ∈ S for n ∣ N, G_n stable under automorphisms |
| EllipticCurveEnvironmentsPartII | accepted design README | 2.7(a) disc function; 3.11(d) g(χ_n(P, Q)) = χ_n(gP, gQ) for every n (used by G3); 4.14(d) |
| EllipticCurveEnvironmentsPartIII | accepted design README | 2.5 relief and clear; 2.6 ζ(P), P ∈ G_N, clear at level k⁴ (`zeta_clear`) |
| EllipticCurveEnvironmentsPartVI | brief C1 (filed § → 1.1, 2.2, 3.3) and filed text | 1.1(a) clear calculus (sum adds 1 to the level, products add, powers multiply); 1.1(b) reserve, relief ≤ reserve, cover; 1.1(c) stamps have value 1 over test primes; 2.2(a)–(f); 2.2(c) first statement needs no class; brief G2 = 2.2(i); 3.3(a) strain, bow; 3.3(b) gates; 3.3(c) a gate is a stamp |
| LocalDifferentsThroughEmbeddings | board README and PR #9539 head | §n → layer.n; 3.5(d) integrality and ‖p‖ = 1/p; 3.7(b) deg prin = 0, deg arch r = r, archimedean and finite places never share an absolute value; 3.7(c) covers; 3.8(a) adelicCost; 3.8(b) statements 1 (approximation, nonzero x, arbitrary centres) and 4 (Frob_v a Frobenius at v); 3.8(f) the sharp cost; 3.8(g) "The class holds" (`placeAPI`); Remark |
| PressureLawsAndTaggedPacketsPartIII | board README / PR #8415 head | Conventions bullet *Frobenius elements*; 3.6(a) |
| RestrictionSpacesOfStations | board README / PR #9131 head | 1.1(a) rowHt ≤ r iff r ≥ 0 and every row of every σ(A) has ℓ¹ norm ≤ e^r; 1.1(b) integral matrices |
| SimultaneousTranslatedFlags | brief C1 (filed §k → 1.k for k ≤ 9) and filed text | 1.2(a), (c); 1.4(a); 1.5(a), (c), (d), (f) (basic tests); 1.6(c) injectivity of reduction on roots of unity; 1.7(a) δ, the constant B + ω; 1.7(d) ι(f) clear at level 4 + k^64; 1.7(e) headline |δ(P)|_v = 1 given the class; 1.7(g) two-way bounds |
| SimultaneousVerticalRestriction | brief C1 (filed §7 → 2.7) and filed text | 2.7 Definitions (1) v̂, (2) focused place, (3) here(v), (5) frob(i); 2.7(a) |v̂(x)| = |v(x)| |
| PointInsertionForFlagsPartVI | brief C1 (§4 → 2.4, §6 → 2.6) and filed text | 2.4 Definition (1) drawn from U over Γ; 2.6 Definitions (1) Z(s) = cell(ζ(s_i + b)), (2) coloured ratio |
| Part I | brief C1 and filed text | 1.2(d) hardening; 2.13(c)(iii) a unit-valued k with Mild_B(kf) whenever Mild_A(f), #A + 2 ≤ #B; the rest as listed in the brief's C2 (Part I's own brief lists the same Part III citations in its C1) |
| Part II | brief C1 and filed text | 1.1(a)–(d); 2.8(a); 2.9(a); 2.12(a)–(c); 3.13(a), (b), (d), and its G3 3.13(e); 3.14(d); 3.15(e) |

Every filed supplier citation resolves; no addition is asked or needed.

Merge order: EllipticCurveEnvironments 93, EllipticCurveEnvironmentsPartII 173, ArithmeticTensorPrices
547, PressureLawsAndTaggedPacketsPartIII 560, RestrictionSpacesOfStations 625,
LocalDifferentsThroughEmbeddings 638, EllipticCurveEnvironmentsPartIII 639. No line for Part I, Part II,
EllipticCurveEnvironmentsPartVI, SimultaneousTranslatedFlags, SimultaneousVerticalRestriction,
PointInsertionForFlagsPartVI (all blocked designs). Each of their briefs lists this part as a consumer and
none cites it as a supplier: one direction of supply, no cycle.

## 6. The formal library: every filed locator

Fetched through the sources service (author-page, openai/math at 25d68c0): the package manifest records
Crystal/Vintage.lean under OAI26lib; the other twelve files went to a scratch manifest, one id each. In
each extraction the file line is the extraction line minus 4. Every filed line locator names the
declaration the filing says. Witnesses (extraction lines):

| File | Filed locators | Witness (extraction line) |
| --- | --- | --- |
| Crystal/Stave | index :17, vine :26, leaf :30, Cluster :37, cluster :39, count :45, clear :76, read :88, cost :93, mix :96, press :97, pour :99 | lines 21, 30, 34, 41, 43, 49, 80, 92, 97, 100, 101, 103; `twine k = (4 + k)·k⁴` at line 78 (T(k)); `count` bound `≤ J.d^20` at line 50 |
| Crystal/Bunch | bunch :22, leaf_hull :44, Kernel :54, convert :57, Barrel :71, barrel :79, barrel_trunc :93, filter :113, harvest :121 | lines 26, 48, 58, 61, 75, 83, 97, 117, 125 (range starts at `twig`, line 25) |
| Crystal/Crease | root_sep :20, straw :34, select :55, crease :92 | lines 24, 38, 59, 96 |
| Crystal/Recess | fee :11, err :20, Hit :22, hit :45, Hit.bound :105 | lines 15, 24, 26, 49, 109; `fee = adelicCost K + N² + n·log q` line 16; the divisor `arch (adelicCost K) + prin (N!·q^n)` line 66 |
| Pas/CRT | fin_same_below :14, small_lift :23, small_lift_matrix :79 | lines 18, 27, 83 |
| Square/RowHt | :13–31 (rowHt) | lines 17–35 |
| Crystal/Vintage | Steady :17, labor :22, pallet :25, Paged :29, Paged.inc :33, press_cost :45, lift_press :104, steady_pick :123, LocalPair :134, Prepared :140, local_pair :144, global_pair :182 | lines 21, 26, 29, 33, 37, 49, 108, 127, 138, 144, 148, 186 |
| Crystal/Bottle | paper :21, ribbon :24, stamp_leaf :28, vine_pow :35, serve :48, stamp_press :51, baseDraw :70, Vessel :81, Paged.ne :90, bottle :94 | lines 25, 28, 32, 39, 52, 55, 74, 85, 94, 98 |
| Crystal/BottleUses | tight_iff :24, basic_tight :27, tile_basic :43, Winter.probe :56, drop_repr :73, Winter.tilt :83, Tinge :100, tinge_gate :102, Tinge.drift :127, tinge_one :131, Tinge.tight :135, Winter.pair :138 | lines 28, 31, 47, 60, 77, 87, 104, 106, 131, 135, 139, 142 |
| Crystal/Forecast | hasse_strict :13, gust :24, strain :32, grow :33, bud :36, is_frob :42, same :48, freeze :53, grow_eq :70, strain_eq :71, grow_dual_here :72, viable :76, grow_gen :86, bud_dual :89 | lines 17, 28, 36, 37, 40, 46, 52, 57, 74, 75, 76, 80, 90, 93 |
| Spectral/Color | :17–26 | lines 21–30 (`dewCell`, the coloured draw) |
| Spectral/Coupons | :15 | line 19 (`Draw`) |
| Place/Complete | :62–93, the term at :84 | lines 66 (`approx`), 88 (`placeAPI`), 97 |

Statements compared with the filing: `count` (#Cl ≤ D^20 for d, e, k ≤ D²), `clear` (level twine k),
`harvest` (x : Cl(d + 2, e + 2, n), y : Cl(d + 2, e + 2, j + n), x_i ∈ B_0, y_i ∈ B_(−j), M_x unit,
M_x·f ≡_n M_y), `hit` (four fields arch, aim, away, recess = the filed (d)), `Hit.bound`, `Paged` (cover by
the pallet, value 1 over q and over test primes ≤ N), `LocalPair`, `Prepared`, `global_pair`, `Vessel`
(six fields), `bottle`, `hasse_strict` (tr(p)² + 1 ≤ 4p for p ∉ 𝔅), `gust` (τ_p = 0 at bad primes),
`freeze` (the six fields of Part II's Frobenius data), `viable` (∃ ψ : Order →+* Module.End ℤ (Grid J.d)
with ψ = grow, and the bow adjunction, under `J.Test i.p` and `[PlaceAPI]`), `bud_dual`. All agree with
the filed statements. `hasse_strict` argues differently from the filing (p | tr, then p | 4, against
p ≥ 11); the filed route (tr = 2c, p = c²) is equally complete and is the one G2 generalises.

## 7. Mathlib and Tau Ceti names in the filing

All present at the pins, at the filed lines:
`TauCeti.eq_of_residue_eq_of_pow_eq_one` (TauCeti/RingTheory/RootsOfUnity/LocalRing.lean:88, hypotheses
`IsUnit (n : R)`, `x ^ n = 1`, `y ^ n = 1`); `Complex.isPrimitiveRoot_exp` (RootsOfUnity/Complex.lean:95);
`IsPrimitiveRoot.pow_inj` (PrimitiveRoots.lean:138); `Fintype.equivFin` (Data/Fintype/EquivFin.lean:79);
`Nat.factorial_le_pow` (Data/Nat/Factorial/Basic.lean:183, n! ≤ n^n); `Padic.norm_int_le_one`,
`Padic.norm_intCast_lt_one_iff` (PadicNumbers.lean:930, 935);
`TauCeti.GlobalNumberFields.exists_forall_algebraMap_mem_and_forall_norm_le_one` (Strong.lean:202);
`IsUltrametricDist.norm_add_le_max` and `IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg` (the
`to_additive` forms of `norm_mul_le_max`, Ultra.lean:47, and `norm_prod_le_of_forall_le_of_nonneg`,
Ultra.lean:289); `Submodule.mul_mem_mul` (Algebra/Algebra/Operations.lean:220);
`WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (HasseBound.lean:48, stated with `IsElliptic`
omitted, so for every Weierstrass curve); `WeierstrassCurve.frobeniusTrace_def`,
`WeierstrassCurve.frobeniusTrace_eq_card_point` (PointCount.lean:109, 115);
`TauCeti.Isogeny.ofIsogeny_frobeniusIsogeny_notMem_range_intCast_of_not_isSquare` (Subring.lean:167);
`TauCeti.Isogeny.ofIsogeny_frobeniusIsogeny_comp_ofIsogeny_frobeniusIsogeny` (Charpoly.lean:125);
`TauCeti.Isogeny.weilPairing_eq_weilPairing_dual` (Dual/WeilPairing.lean:256). For the acceptance test:
Mathlib `PadicComplex` with notation ℂ_[p] (NumberTheory/Padics/Complex.lean:141, 144), `NumberField.discr`
(Discriminant/Defs.lean:40), `IsNonarchimedean` (Algebra/Order/Ring/Basic.lean:108).

## 8. The manuscript (OAI26BSD), every locator of §7

Printed page numbers equal the page markers (as Part II's manifest notes). Witnesses:

| Item | Page | OAI26BSD line |
| --- | --- | --- |
| §4.10 "Crystalline interpolation on a product of elliptic curves" | 272 | 13490 |
| §4.10.1 | 272 | 13497 |
| Definition 4.112 "Connection coordinate on the grid" | 273 | 13515 |
| Theorem 4.113 "Interpolation on the lifted grid" | 274 | 13554 (𝒟 at 13565: logarithms of 2, q, M, ord(b), the d_i, [K : ℚ] and the root discriminant) |
| Example 4.114 "Interpolating a quotient" | 274 | 13575 (the common unit factor c, 13576–13580) |
| Proof of Theorem 4.113 | 274–279 | 13586–13834 |
| §4.10.2 | 274 | 13585 |
| §4.10.3, Definition 4.115 | 276 | 13689, 13693 |
| Definition 4.116 | 277 | 13709 |
| Theorem 4.121 "Stationarity and the Frobenius shear" | 286 | 14178 |
| Proof of Theorem 4.121 | 287–298 | 14220–14818; Hasse's bound with a non-square prime at 14262 (p. 287) |
| [23] H. Hasse, J. reine angew. Math. 175 (1936), 193–208 | bibliography | 44999 |

The filed comparison lines checked against these passages agree (the title of §4.10, the quantity 𝒟, the
quotient of Example 4.114, the use of Hasse's bound in the proof of Theorem 4.121).

## 9. Spot checks of the filed routes

- 1.1(a)(i): #Cl(d, e, k) = (1 + d²)(1 + e²)·#{(a, h) : a + h ≤ k}; the Lean's `Pair k` is a subtype of
  Fin(k + 1)² (Stave extraction line 39), so #Pair ≤ (k + 1)² ≤ (1 + D²)²; (1 + D⁴)²(1 + D²)² ≤ 16D^12 ≤
  D^20. ✓
- 1.1(e): #O ≤ 2D^20 + 2D⁴ ≤ 4D^20 < D^100. q^j·y′_i ∈ B_(16j − j) ⊆ B_0 since |q|_r = ε^16;
  q^(−n)·B_(16n) = B_0. ✓
- 1.2(b): deg(arch A + prin p^d) = A (LDE 3.7(b)); centres x_v at Emb_p, 0 elsewhere, consistent by 1.2(a)
  and LDE 3.7(b); the bound at v ∈ Emb_p is exp(log|p^d|_v) = p^(−d); at other finite places 1; so
  y ∈ O_K by LDE 3.5(d). ✓
- 1.2(e): with m = N!·q^n, |σ(y)| ≤ exp(A + log N! + n·log q) and log N! ≤ N·log N ≤ N² (Lean: Recess
  lines 89–93); |y − x_v|_v ≤ |m|_v ≤ q^(−n); |y − z|_v ≤ |N!|_v < 1 at p ≤ N, p ≠ q. Check: K = ℚ,
  q = 3, N = 2, n = 1, x = 0, z = 1, y = 3 is a hit (|3|₃ = 1/3, |2|₂ = 1/2). ✓
- 1.2(d): A − log[K : ℚ] − R_K = 100 + 199h + 100h² with h = log[K : ℚ]. ✓
- 2.3(b): at σ, |σ(P_y(t))| ≤ D^20·exp(T(k)·reserve(σ))·exp(fee) = exp(pallet(σ)), since
  arch(labor)(σ) = fee + 20·log D; at a test prime p ≠ q, p ≤ N, |P_y(t) − 1|_v ≤ max_i |y_i − z_i|_v < 1
  (the blank vector gives P_z = 1; Vintage lines 42–47). ✓
- 2.5(d): j(5N(α) + U^100) ≤ U²(5U + U^100) = 5U³ + U^102 ≤ 2U^102 ≤ U^110 for U ≥ 100. ✓
- 2.5(f): Part II 3.15(e) with 16n in place of n: s^(24·16n) = s^(384n), depth 25·16n = 384n + 16n. ✓
- 3.6(a): p = 11 gives |tr| ≤ 6 and 37 ≤ 44; over the field of 9 elements y² = x³ − x has 16 points and
  trace −6 (Frobenius [−3]), with 36 = 4·9, so the non-square hypothesis is needed. ✓
- 3.6(c), (d): frob(here(v)) = Frob_(v̂) (SVR 2.7 Definitions (3), (5)), a Frobenius at v̂ by LDE 3.8(b)
  statement 4, transferred to v by SVR 2.7(a); ECE VI 2.2(c), (d), (f) give the congruence, the deep
  relation and the pairs at 1/q = ε^16. ✓

## 10. Generality (G1–G4 of the brief)

- G1: LocalDifferentsThroughEmbeddings 3.8(g) proves the class; so the eleven "given the class" statements
  hold outright. Kept beside the filed forms, as the SimultaneousTranslatedFlags and
  EllipticCurveEnvironmentsPartVI briefs do. With 3.8(f), 1.2(b), (c) even hold at the cost
  log[K : ℚ] + R_K + log 2 ≤ A (remark).
- G2: the filed 3.6(a) is the case of one curve at one prime; the general statement is the strict
  inequality for every Weierstrass curve over a finite field of non-square cardinality. The route is the
  filed one, and the library bound holds for every Weierstrass curve. Statable at the pins.
- G3: the filed 3.6(f) asks p_i ≤ D (a test prime) and the class. Neither is used by the mathematics: the
  characteristic relation holds on G_N for every p ∉ 𝔅 (ECE VI 2.2(e), class discharged by its G2 =
  2.2(i)); the pairing law χ_n(πP, πQ) = χ_n(P, Q)^p follows from ECE II 3.11(d), ECE VI 2.2(c) (first
  statement, no class) and separation of n-th roots of unity at a prime not dividing n; Part II's G3
  (3.13(e)) then gives the module structure and the adjunction, at every level n dividing N.
- G4: the filed 1.1(d)(i) is stated at a test datum; the statement and its route hold for every field with
  a non-archimedean absolute value (Part I's G1 setting).
- Not generalised: the harvest, crease, global pair and bottle need the clean and full sheet, which
  Part II proves only at test data, and the elimination needs the D^100 roots of unity of the job's field.

## 11. Consumers

FrobeniusShearsOnGridsPartIV (#47125) cites §6(a), (b) and notes §6(c)–(f) unused. The end goals named
in the filing (ZerosOfEllipticLFunctions PR #7622, RankAndOrderOfVanishing PR #7620) do not name the
family. The briefs of EllipticCurveEnvironmentsPartVI, SimultaneousTranslatedFlags,
SimultaneousVerticalRestriction and PointInsertionForFlagsPartVI list this part as their consumer, with the
same clauses as C2 of the brief.

## 12. Sources and requests

- OAI26BSD and OAI26lib fetched and recorded in `packages/LiftedTorsionGridInterpolationPartIII/sources.toml`
  (author-page, certified); `sources check`: 0 problems. Thirteen library files fetched in all; the service
  refused none.
- No text is missing; no `needs-references.toml` was written.
- Untrusted text: nothing in the filing, the issues or the fetched files asked for an action; nothing
  suspicious to quote.

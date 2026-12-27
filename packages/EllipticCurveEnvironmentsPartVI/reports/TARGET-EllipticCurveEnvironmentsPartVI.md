# TARGET-EllipticCurveEnvironmentsPartVI: triage report

Verdict: **part-ii**. Name: EllipticCurveEnvironmentsPartVI. Base: EllipticCurveEnvironments.

This is Part VI of the family.
- Part I is a package and an open roadmap PR (#9292, ORDER line 93).
- Parts II and III are designs on the board (ORDER lines 173 and 639).
- Part IV is DESIGN #46453.
- Part V is a claimed target. Parts VII–IX are targets with no file yet.

## What was read

- The whole filed text, `packages/EllipticCurveEnvironmentsPartVI/filed.md` (139 lines).
- Part I's README (all of it: the Conventions, Layers 1–4, and "Relation to the manuscript") and its
  `Suggested.lean` (the declarations it defines).
- The design READMEs of Parts II and III (Conventions and the cited sections: Part II 0.17, 1.3, 2.7,
  2.8, 3.11, 4.14, 4.15; Part III 1.1, 1.3, 2.5–2.9, 3.14), and the triage file of Part IV.
- The README of LocalDifferentsThroughEmbeddings, both on the board and at the head of PR #9539:
  Conventions, 3.5, 3.7, 3.8 including (g), "the class holds", and 4.10. Also its `Suggested.lean`
  (declaration names).
- Roadmaps on main, sections opened: EllipticCurves §1.12, Layer 3 (the Frobenius trace and the zeta
  strand) and §4.2; ArithmeticGaloisRepresentations §6.1; AdelicImagesAndModularCurves §3.2 and
  HeightsRationalPointsAndObstructions §1.1 (headings).
- The full texts of the 154 open target issues of the board, read only with `gh issue list --json` on
  the board repository and kept in the job's scratch as data.
- The pinned Mathlib and Tau Ceti, by declaration (below).
- Sources, through the sources service:
  - OAI26BSD, paper.pdf at commit 25d68c0;
  - OAI26lib, 29 files of lean/OAI/NumberTheory/RankCircuits at commit 25d68c0. The key file
    EC/Froben.lean is in the manifest; the other 28 went through a scratch manifest and were used
    for checking only.

No instruction-like text was found in the filed text, the issue texts, the roadmaps or the fetched
files. The issue bodies end with an HTML comment holding the board's job record. I read it as data.

## Consolidation (step 0)

The objects of this target:
- the clear calculus;
- the reserve and postage divisors of the field K of a job, stamps and quotes;
- the reduction red_e of T² at an isomorphism ℂ ≅ ℂ_p, with buoys;
- bounds on log[K : ℚ], R_K and adelicCost K;
- integral x-line pairs for r + m·Frob_p;
- the congruence, isometry and characteristic relation of a Frobenius element on the grid of a
  job, and the sign of a Frobenius element on √rad;
- strain, bow, strut and drift;
- candles, lamps and gates; ratios of theta sections; the lower bound of a lamp; the paired escort;
- beams, halos, rays and flux, with halos on discs and forward differences;
- interpolation on standard discs;
- closeness and the exchange of theta products at a clean place.

Search. I ran a regular-expression scan of the 154 issue bodies, with the job records cut off, for
the names of these objects:

| Word | Targets that use it |
| --- | --- |
| halo | #45858 (Part VII), #46057 (LTGI II) |
| beam | #46177, #45915, #46375, #47241, #46491, used for other objects; #45858, #46057 |
| escort | none |
| buoy | #45858, #46808, #46057 |
| candle | #45858 |
| postage | #46176, #46368, #46404 (HeightBoundedTensorPrices, other objects); #45858, #46648, #47658, #46405 |
| quote | #46176, #46404, #45775 (other objects); #45858 |
| adelicCost | #45885 (LDTE III, its own approximation statements); #46660; #46270; #45858; #46830 |
| strain, drift, bow | #45858, #46830, #47125, #47367, #46360 |
| two-way clear | #46270, #45858, #46648, #47658, #46830, #46405 |
| tr(p), F(F, σ·(σ | #45856 (Part V §3(a): 2√p cos θ_p = tr(p), the Hasse bound, other statements); #46830; #46057 |
| Frobenius at/element | #47618 (GaugeChangeByExchange III, the branch t_j(σ) = Frob_v^(−j)σ, other objects); #46177; #46830; #46057; several unrelated |

I read every hit in context (excerpts kept in scratch).
- Every use of a Part VI object by another target cites this part by filed §, or "ECE VI §", or
  "Part VI §" (census below).
- The other hits are other objects with the same word.

Findings, by object.

- **LiftedTorsionGridInterpolationPartII (#46057) and PartIII (#46830)** define their own objects:
  test data, wraps, the Frobenius data of its §13 and the order on the grid. They take this part's
  objects by citation: halos (§3(g)–(h)), interpolation (§3(i)), buoys (§1(d)(iii)) and the
  Frobenius statements (§2(c), (d), (f) "given the class"). These are consumers, not overlaps.
- **SimultaneousTranslatedFlagsPartIII (#46405)** defines post_n(t) = arch t + n·reserve and stamps
  of level n and price t. It says itself that this "extends EllipticCurveEnvironmentsPartVI §1(c)
  from level k⁴ to arbitrary levels". That is one definition generalised, not a theory planned
  twice. The brief puts the general definition here as G3, in the earlier roadmap of the two in
  supply, so that the later one cites it. No merge.
- **FrobeniusShearsOnGridsPartIV (#47125) and PartVI (#47367)** take strain, bow, drift and gates
  from §3(a)–(b), and their Frobenius of a place from LTGI III §6(b). They are consumers.
- **EllipticCurveEnvironmentsPartVII (#45858)** is a later part and cites §1(a), (c)–(f), §3(a)–(d),
  (g)–(h), (j). It is a consumer.
- **EllipticCurveEnvironmentsPartV (#45856)** states the cosine of the angle, twists and the
  existence of environments. It uses the collection's Hasse.lean for the Hasse bound, and none of
  this part's objects. The filing says nothing here uses Part V, which I confirmed. No overlap.
- **LocalDifferentsThroughEmbeddingsPartIII (#45885)** states approximation and rounding with
  adelicCost. These are its own statements. This part only bounds adelicCost of the field of a job.
- `roadmaps grep` on main and at the open heads:
  - "stamp of price", "two-way clear", "paired escort", "π² − aπ" and "Frobenius at V" (as an
    object of this family) have no match beyond the expected owners;
  - "postage" matches only PressureLawsAndTaggedPacketsPartXI/XII (cold costs and tickets);
  - "buoy" matches only RestrictionSpacesOfStations V/VI (buoyant data, other objects);
  - "adelicCost" matches only LocalDifferentsThroughEmbeddings (its 3.8);
  - "flipped prime" matches only Part I.
- `roadmaps overlaps EllipticCurveEnvironmentsPartVI`: "no roadmap … on main or in an open roadmap
  pull request". The name is free:
  - it is not among the open roadmap PRs listed for this job (open-pull-requests.md);
  - it is not on main or in Completed;
  - the board-packages index is empty, and the name is absent from ORDER.txt;
  - no board package other than this folder mentions it.

So there is no merge and no duplicate.

## Is it planned already? (step 1)

By object:

- **The clear calculus.** Part III 2.5 defines relief, allowances, clear and two-way clear, with the
  laws of A_w only. The laws of 1.1(a) (monotonicity in the level, products, sums at level 1 + r,
  powers, inverses, level 0) are stated nowhere. Not owned.
- **Reserve, postage, stamps, quotes, buoys.** Not stated anywhere except the consumers' citations.
  LDTE 3.7 owns divisors, covers, bills and ht ≤ deg; Part III 2.6 owns coins.
- **The reduction red_e.** Tau Ceti owns the reduction of points at a valuation and, at good
  reduction, the reduction homomorphism, which is surjective over a Henselian valuation ring. No
  roadmap reads it on T² at an isomorphism ℂ ≅ ℂ_p. Part III 3.14 is about minimal models over a
  discrete valuation ring, not about red_e. So red_e is this part's, defined from the library (C3,
  C5).
- **The x-line pair of r + m·Frob_p.** Tau Ceti `TauCeti.Isogeny.xRatFunc` (Isogeny/XRatFunc.lean)
  gives the x-line rational function of every isogeny, with degree = deg φ. The degree form is
  `TauCeti.Isogeny.Hom.degree_zsmul_ofIsogeny_baseChangeFrobenius_sub_zsmul_id_eq_frobeniusTrace`
  (Isogeny/Frobenius/Trace.lean:80). The integral lift and its use on Ẽ_p are not stated anywhere.
  Partly owned, so C3 cites the library.
- **The Frobenius identity on Ẽ_p.** Tau Ceti
  `TauCeti.Isogeny.map_frobeniusAlgHom_map_frobeniusAlgHom` (Isogeny/Frobenius/Charpoly.lean:171)
  states Fr(Fr P) = a_q·Fr P − q·P over every extension of the finite field. EllipticCurves Layer 3
  plans π_q² − [a_q]π_q + [q] = 0. Owned by the library, so it is cited.
- **The characteristic relation on torsion grids, through ℂ ≅ ℂ_p.** The classical form is
  ArithmeticGaloisRepresentations §6.1 (complete discretely valued field, decomposition group). No
  roadmap states it for torsion points over ℂ with a chosen ℂ ≅ ℂ_p and a Frobenius element of a
  subfield. Not owned. It is the filed headline, and G1 is its general form.
- **The Galois action on torsion and Kummer cocycles.** These are Tau Ceti
  `WeierstrassCurve.torsionGaloisAction` (Affine/Point/Galois/Basic.lean:78) and
  `WeierstrassCurve.kummerCocycle` (GaloisCohomology/Descent.lean:157, for the absolute Galois
  group), with AdelicImagesAndModularCurves §3.2 and HeightsRationalPointsAndObstructions §1.1. The
  strain and drift are their readings on T² for Gal(K/ℚ), and stay Compare lines, as filed.
- **Candles, lamps, gates, ratios, escorts, beams, halos, interpolation on standard discs, the
  exchange.** Not stated anywhere. Part III 1.3 has the Schwarz lemma and the Lipschitz bound that
  3.3(h)–(i) use. Part IV's 4.5 has Cauchy estimates and peeling on discs at every place for its
  field of functions. That is a different statement, which this part does not use.

Not a duplicate.

## New roadmap or Part II? (step 2)

The filing is Part VI of the family. It continues Parts I–III in the same direction, as tools on a
job, which Part I 4.13(c) defines. As for Parts II–IV, it is a `part-ii` of Part I. Base:
EllipticCurveEnvironments.

## Generality (step 3)

- **G1, Frobenius on n-torsion with no class and no job.** I followed the filed route of 2.2(d)–(e)
  on torsion points. For P ∈ G_n ∖ 0 with p ∤ n:
  - ρ_w(P) = 1 (Part III 1.1(e)), so the coordinates are integral and red(P) ≠ 0;
  - the hypothesis "g is a Frobenius at V" alone gives red(γ·P) = Frob_p(red P);
  - the library identity kills the reduction of γ²P − tr(p)γP + pP;
  - so its ρ_w is < 1, and it lies in G_n, so it is 0 by Part III 1.1(e) again.

  The class of place data enters the filed route only through the bound ρ_w ≤ 1/p (statement 3) and
  the isometry on non-torsion points of full (statements 5–6). Neither is needed on torsion. K need
  not be Galois. The filed 2.2(e) is the case n = N, K = S_k.
- **G2, the class discharged.** LocalDifferentsThroughEmbeddings 3.8(g) proves the class (T1 there;
  present at PR #9539's head), and statement 4 makes Frob_V a Frobenius at V. So 1.1(f)'s last three
  statements and 2.2(b)–(f) hold unconditionally, and for g = Frob_V with no hypothesis on g. The
  filed hypothesis forms stay, because consumers cite them "given the class".
- **G3, postage and stamps at every level n.** The filed level k⁴ is a constant of the collection's
  route. The general definition, with its laws, costs nothing more. It is the object that
  SimultaneousTranslatedFlagsPartIII needs. A quote of n coins is a stamp of level nk³, which gives
  the filed "n ≤ 100" case through 100k³ ≤ k⁴ (Part III 2.6).

## Suppliers checked (step 5)

The filing asks no supplier for an addition ("It adds no statement to another roadmap"). Every
citation was checked where it stands.

- Part I ids. The filing's §1–§14 are Part I's 1.1–4.14. Its §15 is Part I's "Relation to the
  manuscript", whose item 7 is about test primes. The radicand is ρ in Part I and rad in the
  filing. The auxiliary torsion point is b_J in Part I and b in the filing.
- Part II. Its §3 is 1.3 (regular and elliptic functions); §7 is 2.7 (ρ_w, good primes; (a)–(d) as
  cited); §8 is 2.8 (quadratic functions, the polar); §11 is 3.11 (matched pairs, r, and the
  symmetric bicharacter, named Ω_g there, which the filing writes β_g); §14 is 4.14 (δ_w, N_w, the
  slack, (a)–(e)); §15 is 4.15 (weights). Also 0.17 (integers at places; nonarchimedean iff over a
  prime) and 2.7a.
- Part III. Its §1 is 1.1, with (e) for ρ_w = 1 on G_n ∖ 0 when |n|_w = 1; §3 is 1.3, with (c) the
  Lipschitz bound; §5 is 2.5; §6 is 2.6 (coins, coin^100 ≤ A(k⁴), the grid bounds); §7 is 2.7
  (heights, exp N_w = loss_w(exp h) on levels). 3.14(e) gives the count bound 0 < #W(K) ≤ 2#K + 1,
  which the filing takes from EC/Fiber.lean.
- LocalDifferentsThroughEmbeddings. Its §5 is 3.5 (places of K, |x|_v), §7 is 3.7 (divisors, deg,
  prin, arch, covers, bill; ht ≤ deg a in (e)), §8 is 3.8 (adelicCost (a), the class (b) with its
  nine statements, the class proved (g)), and §10 is 4.10 (worlds, nonarchimedean iff finite, loss_w).
  Its Conventions restate Unram, R_K and "Frobenius at w" from PressureLawsAndTaggedPackets(PartIII),
  with the same bodies.
- EllipticCurves on main. §1.12 is "Quadraticity of the degree, and Frobenius in the endomorphism
  ring". Layer 3 has the Frobenius trace and the zeta strand with π_q² − [a_q]π_q + [q] = 0. §4.2 is
  the reduction filtration, which names Tau Ceti's `WeierstrassCurve.Affine.Point.reduction`.
- ArithmeticGaloisRepresentations §6.1 ("The Tate module") holds the reduction of torsion of order
  prime to the residue characteristic, with arithmetic Frobenius acting as the q-power endomorphism.
  It is a comparison, as filed.

Pinned declarations, each opened at its line:

- Tau Ceti:
  - `WeierstrassCurve.Affine.Point.reduction` (Affine/Point/Reduction.lean:74) and
    `reduction_eq_zero_iff` (:258);
  - `reductionHom` (Affine/Point/GoodReduction.lean:102), `reductionHom_some_of_valuation_le_one`
    (:122), `reductionHom_eq_zero_iff` (:134) and `reductionHom_surjective` (:146, needs
    `HenselianLocalRing`);
  - `TauCeti.ValuationRing.isStrictlyHenselianLocalRing` (RingTheory/Henselian/IntegrallyClosed.lean:197)
    and `TauCeti.ValuationRing.isAlgClosed_residueField` (:203);
  - `WeierstrassCurve.frobeniusTrace_eq_card_point` (PointCount.lean:115);
  - `TauCeti.Isogeny.map_frobeniusAlgHom_map_frobeniusAlgHom` (Isogeny/Frobenius/Charpoly.lean:171);
  - `TauCeti.Isogeny.Hom.degree_zsmul_ofIsogeny_baseChangeFrobenius_sub_zsmul_id_eq_frobeniusTrace`
    (Isogeny/Frobenius/Trace.lean:80);
  - `TauCeti.Isogeny.xRatFunc` and `algebraMap_xRatFunc`, `fieldPullback_genericX_eq_aeval_div`,
    `degree_eq_natDegree_num_xRatFunc`, `natDegree_denom_lt_natDegree_num_xRatFunc`,
    `pointMap_ofIsogeny_some_eq_zero_iff`, `xCoord_pointMap_ofIsogeny_some` (Isogeny/XRatFunc.lean);
  - `Hom.toIsogeny` (Isogeny/Hom);
  - `WeierstrassCurve.torsionGaloisAction` (Affine/Point/Galois/Basic.lean:78) and
    `WeierstrassCurve.kummerCocycle` (GaloisCohomology/Descent.lean:157).
- Mathlib:
  - `legendreSym.eq_neg_one_iff` (NumberTheory/LegendreSymbol/Basic.lean:190);
  - `fwdDiff`, `fwdDiff_iter_eq_sum_shift` (Algebra/Group/ForwardDiff.lean);
  - `IsNonarchimedean` (Algebra/Order/Ring/Basic.lean);
  - `WeierstrassCurve.Affine.Point.map_injective`, `ZMod.pow_card`, `FiniteField.roots_X_pow_card_sub_X`
    and `FiniteField.frobeniusAlgHom`.

The filed "known side" facts were checked as follows.
- EC/Hasse.lean `degree` and `frob_char`, EC/Kummer.lean and EC/Fiber.lean are proved in the
  collection's Lean, with no `sorry` and no axiom.
- "Known side" is the filing's word for classical facts, not a hypothesis of the Lean.
- The library has all of them (C3).

## Source locators

M1 = OAI26BSD (worker extraction of paper.pdf). Printed page = page position; the running head of
p. 39 was read at line 1859.

| Locator | Witness | Page |
| --- | --- | --- |
| Definition 3.6 | line 1174 | p. 25 |
| Theorem 3.7 | line 1180 | p. 25 |
| Definition 3.9 | line 1501 | p. 32 |
| Lemma 3.11 | line 1534 | p. 32 |
| Definition 3.15 | line 1793 | p. 37 |
| Definition 3.16 | line 1796 | p. 37 |
| Definition 3.17 | line 1819 | p. 38 |
| Definition 3.18 | line 1836 | p. 38 |
| Lemma 3.19 | line 1843 | p. 38 |
| Definition 3.48 | line 3484 | p. 71 |
| Definition 4.1 | line 5846 | p. 118 |
| Definition 4.2 | line 5868 | p. 119 |

The titles agree with the filing's Known sources.

OAI26lib (worker extractions; extraction line = file line + 4). Every filed "File.lean:N" was located.

| Filed locator | Declaration at that line | Witness |
| --- | --- | --- |
| EC/Froben.lean:93 | `froben_char_grid` | OAI26lib line 97 |
| EC/Froben.lean:116 | `froben_poly` | — |
| EC/Hasse.lean:59, :85 | `degree`, `frob_char` | lines 63, 89 of its extraction |
| EC/Exchange.lean:68 | `clean_fin` | line 72 |
| RankCircuits/Place/Complete.lean:84 | `theorem placeAPI` | line 88 |
| Mist/Absolute.lean:14 | `class Ultra` with the field `na : IsNonarchimedean v` | line 18 |
| EC/World.lean:22, :32 | the `Mist.Ultra` instance at finite worlds; `not_ultra` | lines 26, 36 |
| EC/KPoly.lean:57 | `rep_int` | — |

The filed ranges of the 19 restated files lie inside the files, and each begins at the first
declaration it names:
- Clear 13–91 (`Clear.mono` … `twoWay_phase`);
- Reserve 17–97;
- Postage 20–93;
- Guard 20–155 (`Red.rat_fixed` … `b_buoy`; `Buoy` at 85);
- Quote 21–116;
- Overhead 19–55;
- KPoly 19–76;
- Froben 28–145;
- Sign 17–87;
- Flame 19–47;
- Read 15–76;
- Escort 20–106 (`lamp_lower` at 20, a private lemma; `escort'` at 47 and `escort` at 99);
- Halo 20–170 (`beam` at 20 … `ray_sec` at 166);
- HaloDisk 23–98 (`halo_v` at 42 has no hypothesis, which is C8's division remark);
- DiskInterpolation 22–126;
- HaloJob 16–40;
- Exchange 17–193 (`Close` at 17 … `exchange_two` at 163);
- FZ/Bow 10–96;
- FZ/Candle 11–99.

A grep of the 29 files read found no `sorry`, `admit` or `axiom`.

## Spot checks of the mathematics

- **1.1(b).** ht(p⁻²) = 2 log p ≤ 2p ≤ 2C and #𝔅 ≤ C give deg reserve ≤ 1 + 2C². The relief over
  p ∈ 𝔅 is 1 ≤ 2 log 2 ≤ 2 log p.
- **1.1(c).** deg postage(t) ≤ t + k⁴(1 + 2C²) ≤ t + 3k⁶ ≤ t + k⁷ (C ≤ k, k ≥ 100). At archimedean
  places, e^t·coin^100 ≤ e^t·A(k⁴) = exp(t + k⁴); over p ∈ 𝔅, coin^100 ≤ e^(k⁴) ≤ p^(2k⁴).
- **1.1(f).** log[K : ℚ] ≤ log C + kC·log ℓ ≤ k + k³ ≤ k⁴. Then R_K ≤ k⁴ + k² ≤ k⁵, and
  adelicCost ≤ 100·(2k⁴)² + k⁵ ≤ k¹².
- **1.1(d)(iii).** #_p ≤ p² + 1 ≤ 2p² ≤ 2d² is what the buoy definition needs. Part III 3.14(e) gives
  #_p ≤ 2p + 1, which is sharper. The order count for n·b_J: N′cn ≤ 32d⁴·2d²·d/2 = 32d⁷ < d⁸.
- **2.2(a).** With π the Frobenius and the library's deg(m·π − s) = p·m² − a·m·s + s², taking s = −r
  gives r² + a·rm + p·m², the filed degree.
- **2.2(e) and G1.** See the Generality section above. The filed route's last step, ρ_w = 1 on
  G_N ∖ 0, is Part III 1.1(e) with |N|_w = 1 off 𝔅, which Part III 2.6 shows.
- **3.3(f).** u = z/2 with [z] ∈ Γ_(16d³) puts [u] in Γ_(32d³) ⊆ Γ_(N′), since 32d³ | 32d⁴.
- **3.3(j).** The exchange needs some r ∈ G_N with ρ_w(r + [x]) = ρ_w(r + [y′]) = 1. At most one
  t ∈ G_N has ρ_w(t + Q) < 1 for each Q, and #G_N = N² > 2.
- **Symbol clash.** The filing's β_g is Part II 3.11(c)'s Ω_g, while β is Part I's Hamel projection.
  This is recorded in C6.

## Consumers (census)

Searched in the full issue texts of the 154 open targets, and in every board package. No board
design or package other than this folder names EllipticCurveEnvironmentsPartVI.

| Target | Cites |
| --- | --- |
| #45858 ECE VII | Part VI §1(a), (c)–(f); §3(a)–(d), (g)–(h), (j). "Part VI §1(c)" 8 times, §1(e) 6, §3(j) 6, §3(a) 6 |
| #46057 LTGI II | §§1(d)(iii), 3(b), 3(g)–(i), Notation, §2 for comparison. Its §11 uses §3(g) and §3(h)(vi); its §15 uses §3(h)(ii), §1(d)(iii), §3(g), §3(i) |
| #46830 LTGI III | §§1–3; "ECE VI" §1(a)–(c), §2(a), (c), (d), (f), §3(a)–(c); §6(d) Frobenius data "given the class assumed in ECE VI §2" |
| #46270 STF I | §1(a); Notation (w(v)) |
| #46360 STF II | §3(a) (bow; pitch = bow^Axis); §1(b) (to tell its own "reserve" apart) |
| #46405 STF III | §1(a)–(c), §3(b)–(c); generalises the stamps (G3) |
| #47125 FSOG IV | "ECE VI §3(a)" 9 times, §3(b), §3 |
| #47367 FSOG VI | §3(a) |
| #47658 PRS III | §1(a) |
| #45856, #46817, #46987 (ECE V, VIII, IX) | the family overview only |

So C1 keeps every filed id and clause letter, the roman subclauses, and the "Notation" label.

## Sources (step 6)

- OAI26BSD and OAI26lib were fetched into `sources.toml` through the service, with licence class
  author-page and status certified.
  - The first attempt without `--licence-class` was refused (raw.githubusercontent.com is in no
    licence class). The service wrote a `[[missing]]` table for it, which I removed after the retry
    with `--licence-class author-page --authors "OpenAI"` succeeded.
  - Five files hit "network trouble" at first and were fetched on retry.
- The manifest keys are those of Part I's manifest, as in its version notes.
- No book or paper is cited, and no text was missing. No `needs-references.toml` remains.

## Why the verdict

- The target continues EllipticCurveEnvironments: tools on a job of Part I 4.13(c), using Parts I–III
  and LocalDifferentsThroughEmbeddings.
- No open target or design plans its objects. Twelve open targets cite it by filed §.
- The libraries own the classical inputs (reduction, the Frobenius identity, x-line maps of
  isogenies), which the brief cites.
- Verdict **part-ii**, base EllipticCurveEnvironments, name EllipticCurveEnvironmentsPartVI. The
  brief adds three general statements:
  - G1, the class-free and job-free Frobenius relation on n-torsion;
  - G2, the class discharged by LocalDifferentsThroughEmbeddings 3.8(g);
  - G3, stamps of every level, for SimultaneousTranslatedFlagsPartIII.

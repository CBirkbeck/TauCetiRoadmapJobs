# Report: TARGET-EllipticJetMatrixKits (board issue #45532)

**Verdict: `design`, name EllipticJetMatrixKits.** This is Part I of a new two-part roadmap. Part II
is the open target #45533. Nothing on main, at an open head or on the board owns its objects. It
continues no roadmap in one direction. The brief is `packages/EllipticJetMatrixKits/target.md`.

## 1. What was read

- The whole filed text (`packages/EllipticJetMatrixKits/filed.md`), all four sections and the
  preamble.
- The full issue texts (read-only `gh issue view`) of the board targets that could overlap or cite
  this one:
  - EllipticJetMatrixKitsPartII (#45533);
  - TorsionGridTransferMatrices I–V (#45534–#45538);
  - SwitchActivationAndDetection I–VI (#45539–#45544) and TateShafarevichFinitenessPartII (#45545);
  - EllipticCurveEnvironments V–VII (#45856–#45858) and EllipticCurveEnvironmentsPartIV (#45498);
  - PreparationAtComplexPlaces I–III (#45485–#45487);
  - SimultaneousTranslatedFlags I–IV (#46270, #46360, #46405, #46449);
  - LiftedTorsionGridInterpolation I–II (#46056, #46057);
  - AbelianTorsorPoints I (#45433);
  - SmallSectionsOnAmbientAbelianVarieties I–II (#43379, #43398).
- The triage files on the board of every board supplier:
  - EllipticCurveEnvironments (accepted design README) and its Parts II, III and IV;
  - EllipticCurveTorsorPoints and its Part V;
  - LocalDifferentsThroughEmbeddings;
  - PreparationAtComplexPlaces and its Parts II and III.
- The 20 restated files and six support files of the collection's Lean development at commit
  25d68c0, and M2 (paper.pdf at the same commit), all through the sources service (section 6).

## 2. Searches for an owner (duplicate check)

`roadmaps grep` (READMEs of main and of every open roadmap pull request at its head):

| Query | Result |
| --- | --- |
| `EllipticJetMatrixKits` | no match on main or in any open pull request |
| `Taylor packet`, `torsion grid`, `padded decomposition`, `Newton interpolation`, `interpolation divisor`, `ShaFiniteness/Jets`, `fib_d`, `Coord\(d, j\)`, `inertia circle`, `rowVar`, `pairNode` | no match |
| `transfer matri` | only NetworkCodingAndMulticast (#3358), transfer matrices of network codes: another object |
| `Hermite interpolation` | ArithmeticInterpolationDeterminants §1.1 (main, the filed comparison); IntegralIwasawaTheory §4.1c (main, ultrametric bounds); the never-cite LinearFormsInLogarithms §8.5; GenericDoublePointInterpolation, ATPF Part II and numerical-analysis roadmaps (real or univariate Hermite): none states interpolation on a torsion grid of an elliptic curve |
| `Abel sum`, `dual kernel`, `integral interpolation` | only Abel summation and unrelated uses |
| `genus one`, `not principal` (main READMEs, by hand) | AlgebraicCurves §5.1 (ℓ(D) = deg D in genus one): no interpolation statement |

Board packages: `grep EllipticJetMatrixKits packages/*/{filed,target}.md` finds only the triage files
of EllipticCurveEnvironmentsPartIV, PreparationAtComplexPlaces and PreparationAtComplexPlacesPartII.
All three name this target as a consumer of theirs. `merge-order/ORDER.txt`, also at the board's
origin/main, does not contain the name.

Libraries:
- Neither Mathlib nor Tau Ceti has packets, transfers, cleared tests, dials or tracks.
- They do have the inputs of the routes (section 5).
- Tau Ceti also has the genus-one inputs of G1: `TauCeti.riemannRochSpace`,
  `TauCeti.riemannRochSpace_ne_bot_iff_exists_principal_eq_of_degree_eq_zero`,
  `TauCeti.Divisor.dim_eq_degree_of_genus_eq_one`, `WeierstrassCurve.Affine.divisorSum_eq_zero_iff`
  and `WeierstrassCurve.Affine.pointEquivDegreeOnePlace`.

So the verdict is not `duplicate`.

## 3. Overlap with open targets and designs (consolidation)

Compared by object (structures, statements, files restated):

- **TorsionGridTransferMatrices I–V** (#45534–#45538), the closest in title.
  - They restate lean/OAI/NumberTheory/ShaAV (their J = ShaAV/SF/Jets, and MX): packets of forms on
    an ambient abelian variety in a frame pulled back by 2^l, interface rings, padding of n
    coordinates, and right inverses.
  - None of their files is in ShaFiniteness/Jets.
  - Part I cites this target's §4(a) (polys, ball, slice), §4(e) (records), §4(e)–(g) and §4(g)(ii)
    (the inertia circle, rowVar).
  - Part IV cites §3(a)(iii), applying the elliptic padding lemma at level 0 to each coordinate;
    §3(b), the rank facts; §4(a)(i)–(ii); §4(f) and §4(g), stating "difference from the elliptic
    statements".
  - So they consume this part. No merge.
- **EllipticJetMatrixKitsPartII** (#45533): its own roadmap's later part, citing this one throughout
  (census, section 4). No merge: it plans fixtures, the arch kit, the workshop and the headline.
- **EllipticCurveEnvironmentsPartIV** (DESIGN #46453): the supplier of (F1)–(F5). Its triage
  already lists this target as a consumer and leaves packets and transfers to it ("Not here, Taylor
  packets on torsion grids").
- **PreparationAtComplexPlaces** (DESIGN #45826): owns Coord, LocParams, Localizes (1.1(a)), the
  action data (1.1(c)) and the matrix kit (1.1(h)), from Jets/ArchKit, ActData and Jets/MatrixKit.
  Its triage says "the construction of the kit matrices … belong[s] to EllipticJetMatrixKits and
  TorsionGridTransferMatrices". It is a supplier.
- **LiftedTorsionGridInterpolation I–II** (#46056, #46057). They restate RankCircuits/Crystal:
  - a non-archimedean value on ℂ with budgets;
  - sheets of mild functions with poles on a torsion grid, with dictionaries of keys;
  - interpolation on deep discs as congruences f ≡ Σ c_i L^i of values;
  - Newton lifting of points on the Weierstrass equation.

  These are other objects from other files. Its Part II §3(a), v(x(P) − x(Q)) = ρ(P + Q)ρ(P − Q), and
  this target's §4(b) isometry both follow from EllipticCurveEnvironmentsPartII 4.14(d). This is
  recorded as a risk; it is not a merge.
- **SimultaneousTranslatedFlags I–IV, AbelianTorsorPoints I, SmallSectionsOnAmbientAbelianVarieties
  II.** "Spectral tests on torsion grids", "packets of truncated power series at a good prime" and
  "weighted jet packets" are other objects. None names a ShaFiniteness/Jets file (checked by grep of
  the issue texts).
- All other open targets and designs in the brief's list: different areas (categories with length,
  flags, prices, L-functions, curves of general type and so on). No shared object.

## 4. Consumer census (why the filed numbering is kept)

From the issue texts, every citation of this part:

| Consumer | Sections of this part cited |
| --- | --- |
| EllipticJetMatrixKitsPartII (#45533) | Conventions: §1 (packets, α, clear, safe, slides, center_P, T_A), §2(c), §2(f), §2(g), §3(c), §3(e), §4(a), §4(b), §4(d), §4(e), §4(f), §4(g); sections: §1(b), §1(c)(ii)–(v), §1(e), §1(f), §2(f), §3(f), §4(a), §4(b), §4(d), §4(e)(i), (ii), (v), (vi), §4(f), §4(g), §4(g)(ii); lists §§1–2, 4, §§1–3, §§1–4 |
| TorsionGridTransferMatrices I (#45534) | §4(a), §4(e), §4(e)–(g), §4(g), §4(g)(ii) |
| TorsionGridTransferMatrices IV (#45537) | §3(a)(iii), §3(b), §4(a)(i), §4(a)(ii), §4(f), §4(g); §§3(a)–(b), 4(a), 4(e)–(g) |

SwitchActivationAndDetectionPartV (#45543) cites Part II §§4(e), 5 only. TateShafarevichFinitenessPartII,
SAD I–IV and VI, EllipticCurveEnvironments V–VII and PreparationAtComplexPlaces I–III do not name
this roadmap (grep counts 0).

## 5. Suppliers checked

**Board suppliers.** Each id was checked in the supplier's triage file or design:
- EllipticCurveEnvironments, accepted design README:
  - 1.1(a): |[z]| = |z| for |z| ≤ 1/2;
  - 1.1(b): grids, #G_n = n², n·|P| ≥ 1;
  - 4.11(a)–(c): places, good primes, metrized theta models.
  - Its 4.11(a) route already cites DeligneWeightsAndPurity §0.20(v) for #ℂ_p = 𝔠.
- EllipticCurveEnvironmentsPartII (triage C1, filed § = minor id):
  - 2.7(a)–(c): laws of ρ_w, the ultrametric law over primes, and the slope, distance and
    discriminant clauses;
  - 4.14(b)–(e): the slack, δ against ρ, the chord identity, and the bounds.
- EllipticCurveEnvironmentsPartIII: 1.1(d), ρ_w(nP) = |n|_w·ρ_w(P) when ρ_w(P)⁴ < |n|_w; 1.1(e),
  ρ_w = 1 on G_n ∖ 0 when |n|_w = 1. These are exactly the uses in §2(d)(ii) and §4(e)(v), (g).
- EllipticCurveEnvironmentsPartIV: 1.1, 2.2, 2.3, 3.4, 4.5 (triage C1). Each clause cited in
  (F1)–(F5) exists there:
  - 2.2(f) is stated there (its C4);
  - 4.5(e) has the law of multiples and tiny discs;
  - 4.5(f) has s¹³/r and the moving bound;
  - 4.5(g) has |pole_n| ≥ 1 near 0 and the peeling bound.
- EllipticCurveTorsorPoints (C1: Layer 1 = 1.1, Layer 2 = 2.2–2.5): 1.1 (the parameter) and 2.2
  (E(K)).
- EllipticCurveTorsorPointsPartV (C1: 1.1–1.3, …): 1.1 holds arenas, the gauge, the point of
  order 15, hot primes, Avoid and Follows (Jets/Arena.lean names listed in its triage).
- LocalDifferentsThroughEmbeddings (C1: Layer 1 = 1.1–1.2, Layer 3 = 3.5–3.9):
  - 1.2(b), "pads onto p-adic embeddings", by Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`
    with #ℂ_p = 𝔠;
  - 3.8, the nine statements of the class, with filed statement 2 defining "inertial" and statement
    3 the bound 1/p;
  - its G1 makes them theorems, 3.8(g), with no class.
- PreparationAtComplexPlaces (C1: Layer 1 = 1.1): 1.1(a) holds Coord, LocParams and Localizes. This
  matches OAI26lib Jets/ArchKit.lean (Coord, Localizes, LocParams), which takes any K ∈ Amb.

**Filed citations that change** (target.md C4):
- *LinearFormsInLogarithms §8.5* (filed §4(a)).
  - The name is on the never-cite list (`dropped-names.txt`).
  - Replacement comparison: IntegralIwasawaTheory §4.1c on main (`exists_hasseDeriv_eval_eq_ite`),
    read: Hermite interpolation with ultrametric bounds for nodes separated by ϱ in the closed unit
    disc.
- *DeligneWeightsAndPurity §0.5 with GlobalAndLocalRegisters §1 items (v)–(vi)* (filed §4(g)).
  - DeligneWeightsAndPurity §0.5 on main holds (i)–(iv) only: extension into ℂ, isomorphisms
    ℚ̄_ℓ ≅ ℂ, #ℚ_ℓ = #ℚ̄_ℓ = 𝔠.
  - GlobalAndLocalRegisters (open PR #9167, read with `roadmaps show`) now has §1 = 1.1, "Levels of
    cardinality". It cites DeligneWeightsAndPurity §0.20(v)–(vii). The same pull request adds
    §0.20 to that roadmap: (v) #ℂ_p = 𝔠, (vi) isomorphisms extending two embeddings, (vii) fixed
    fields.
  - The fact the route needs, a ring map K → ℂ_p of a number field K ⊆ ℂ extending to a field
    isomorphism ℂ → ℂ_p, is LocalDifferentsThroughEmbeddings 1.2(b), a supplier this target already
    cites for other statements. The collection's form is OAI26lib Jets/Copy.lean (extendFinite),
    from ShaFiniteness/Green/World.lean (place_surjective) and RankCircuits/EC/Extend.lean (mk_Cp,
    extend_pair_Cp). Each was read (witnesses in section 6).
- *Item 3 of the class of place data* (filed §4(f)). The class field becomes the theorem
  LocalDifferentsThroughEmbeddings 3.8(g), statement 3. The collection's form is
  RankCircuits/Place/Uniformizer.lean (Unram.le_inv_p), a lemma with a closed term. Tau Ceti
  `RingHom.norm_pow_localDegree` is the route that triage names.
- *Part II named in the Scope, in §4(f) and in the closing note*: a consumer. Under the board's
  edge rules it is named only under Downstream consumers.

**Roadmaps on main.**
- ArithmeticInterpolationDeterminants §1.1 was read. It gives the Hermite jet map over a field,
  bijective for injective nodes, with the coefficient-extension naturality ("the interpolating
  polynomial of K-valued data has coefficients in K"). That is the filed comparison.
- AlgebraicCurves §5.1 was read: genus-one Riemann–Roch through Tau Ceti.

**Mathlib and Tau Ceti names** (grep of the pinned copies; each found):
- Mathlib:
  - `LinearMap.injective_iff_surjective_of_finrank_eq_finrank` (LinearAlgebra/FiniteDimensional/Lemmas.lean);
  - `Polynomial.sub_dvd_eval_sub` (Algebra/Polynomial/Div.lean);
  - `Polynomial.liftsRing` (Algebra/Polynomial/Lifts.lean);
  - `Valuation.mem_valuationSubring_iff` and `ValuationSubring.eq_of_le_of_ne_top` (RingTheory/Valuation/ValuationSubring.lean);
  - `IsDedekindDomain.HeightOneSpectrum.valuationSubringAtPrime_eq_valuationSubring` (RingTheory/DedekindDomain/AdicValuation/Valuation.lean);
  - `mem_rightCoset_iff` (GroupTheory/Coset/Basic.lean);
  - `ValuationSubring.inertiaSubgroup` (RingTheory/Valuation/RamificationGroup.lean);
  - `Lagrange.interpolate`, `Lagrange.eq_interpolate_of_eval_eq`, `Lagrange.degree_interpolate_lt` (LinearAlgebra/Lagrange.lean);
  - `Finite.isField_of_domain` (RingTheory/IntegralDomain.lean).
- Tau Ceti:
  - `Matrix.rank_add_le` and `Matrix.rank_map` (LinearAlgebra/Matrix/Rank.lean);
  - `RingHom.padicPrime`, `RingHom.norm_apply_le_norm_apply_iff`, `RingHom.norm_pow_localDegree` (NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean, namespace RingHom);
  - `TauCeti.IsAlgClosed.exists_ringEquiv_extend` (FieldTheory/IsAlgClosed/Embedding.lean);
  - `TauCeti.riemannRochSpace` (FieldTheory/FunctionField/RiemannRoch/Basic.lean);
  - `TauCeti.riemannRochSpace_ne_bot_iff_exists_principal_eq_of_degree_eq_zero` (RiemannRoch/DegreeZero.lean);
  - `TauCeti.Divisor.dim_eq_degree_of_genus_eq_one` (FunctionField/Consequences/HighDegree.lean);
  - `WeierstrassCurve.Affine.divisorSum_eq_zero_iff` and `pointEquivDegreeOnePlace` (AlgebraicGeometry/EllipticCurve/Affine/FunctionField).
- Not found in the form G1's route uses: a lemma giving dim_k 𝒪_P/𝔪_P^n = n·deg P. The route writes
  it (Risks).

## 6. Sources

The manifest is `packages/EllipticJetMatrixKits/sources.toml`; `sources check` reports 0 problems.

**OAI26TSF** (paper.pdf at commit 25d68c0, author-page, certified). Every printed number of the
filing was found, and the running heads show that printed pages equal page positions:
- witnesses `OAI26TSF` line 26878 ("538 …") and line 26928 ("… 539");
- line 26811, Definition 24.1 "Taylor packet", p. 536;
- line 26835, Lemma 24.3, p. 537;
- line 26923, Definition 24.4 "Forward evaluations", p. 538;
- line 26935, Lemma 24.5 "Clearing denominators in the evaluation matrices", p. 539;
- line 26982, Definition 24.6 "Admissible paths", p. 540;
- line 27157, Theorem 24.12 "Simultaneous paths", p. 543;
- line 27238, Lemma 24.14 "The loss of rows at an unramified place", p. 545;
- line 27491, §25.3 "Approximating jets at a complex place", p. 550, which ends where §25.4 begins
  (line 27675, p. 553);
- line 27510, (25.6), p. 550; line 27575, (25.7), p. 551; line 27616, (25.8), p. 552;
- line 28489, Lemma 26.8 "Varying the centers", p. 569;
- line 28505, the pole change in its proof ("Changing the pole at level d = D"), p. 570.

The filing's "l." numbers are of another extraction and are not cited.

**OAI26lib** (author-page, certified), keyed by Jets/Packet.lean. A script compared every filed
"File.lean:a–b (name :N, …)" with the files; file line N is extraction line N + 4.
- 66 numbered locators name the stated declaration.
- 122 unnumbered names are declarations inside the filed range.
- The remaining name, "Based" in Transfer.lean:17–142, is a namespace (file lines 126–142) holding
  Based.function, Based.center and Based.transfer, inside the filed range. The script looked for a
  declaration keyword and so did not count it.

Per file (numbered OK / unnumbered found):

| File | Numbered | Names | File | Numbered | Names |
| --- | --- | --- | --- | --- | --- |
| Observation | 0 | 9 | Gain | 0 | 9 |
| Packet | 7 | 14 | Padding | 3 | 4 |
| Transfer | 5 | 7 (+ namespace) | Coarsen | 3 | 0 |
| Patch | 2 | 3 | Focus | 3 | 11 |
| Overlap | 2 | 4 | Localization | 3 | 2 |
| Dual | 1 | 9 | Interpolation | 3 | 4 |
| ColumnBound | 6 | 9 | Newton | 12 | 6 |
| TransferBound | 0 | 7 | Arc | 3 | 5 |
| Track | 7 | 1 | Clearance | 0 | 10 |
| PairTrack | 2 | 1 | RamTrack | 4 | 7 |

Support files:
- Jets/ArchKit.lean: Coord at line 18, Localizes at 26, LocParams at 40 (file lines 14, 22, 36).
- Jets/Copy.lean:79 is extendFinite (`OAI26lib` line 83, from the Copy fetch).
- ShaFiniteness/Green/World.lean:28 is place_surjective (line 32).
- RankCircuits/Place/Uniformizer.lean:100 is Unram.le_inv_p (line 104).
- RankCircuits/EC/Extend.lean:34 and :80 are mk_Cp and extend_pair_Cp (lines 38, 84).
- Jets/Rank.lean (file lines 18–67) holds the rank facts of §3(b): rank_add, rank_sum, rank_scalar, rank_map,
  rank_rows and rank_same_rows.

No file contains `sorry`, `admit` or an axiom.

No text was missing. No `needs-references.toml` was written.

## 7. Spot checks of the filed mathematics

- §1(b).
  - Σ fib_d(y) = d·y, as Σ G_d = 0. So the Abel sum of diff is j·(−d·b) − 0 = −α.
  - The route of unique_zero matches the Lean (Packet extraction lines 131–144): fit diff, then
    `zero_of_abel`.
- §1(e). With h = a(c − b), excluding S ∈ {0, dP, −h, dP − h} leaves 11 of the 15 multiples of c.
  The divisor D′ has degree 0 and Abel sum d(h − (S + h) + S) = 0. It vanishes on both grids by the
  four non-vanishing hypotheses.
- §3(a)(iii).
  - 4qb + b ≤ (4(m − 1) + 1)b ≤ (512/ε + 1)·εR/10⁶ ≤ 513R/10⁶ ≤ 3R/32 ≤ 3/(16n), as R ≤ 2/n.
  - At most 64 flagged radii, by injectivity into G_8 (distinct points of G_8n within 1/(2n) of each
    other differ by an element of G_n of norm < 1/n, hence by 0).
  - #bad ≤ 64·#ι/m ≤ (ε/2)·#ι.
- §3(e).
  - The rank side: ε·r²/8·jd² = ε³R²jd²/(8·10¹²·s⁸⁰) ≥ 3·10³⁰·X ≥ 2n, using L ≥ s¹⁰⁰⁰ ≥ 2⁹²⁰·s⁸⁰.
  - The error side: inner·outer = s⁻¹⁰ ≤ e⁻¹; 1/(εR) ≤ d/L follows from ε³R² ≥ L²/d² and ε ≤ 1;
    cost ≤ e^(10²⁰L); error ≤ C³·e⁻ⁿ ≤ e^(−τ).
- §4(a)(ii).
  - The Lean (Interpolation extraction lines 87–107) uses only K.div_mem and the subring structure
    of ball(e). This is the basis of G2.
  - (iii) (lines 109–130) uses c ∈ ℕ, injective into a characteristic-zero domain. G3 replaces this
    by c ∈ R, or by a Lagrange multiplier when R is finite.
- §4(f). f = coord(P) + X·r/p has f(0) = coord(P) and f(p) = coord(Q), and the nodes (X, X + p) have
  derivative 1.

## 8. Generality (principle 3)

- **G1.** The interpolation isomorphism of §1(b) is a statement about one curve over ℂ, in the
  analytic model FF(E), for one divisor pair. Its route is pure genus-one Riemann–Roch: a degree-0
  divisor with nonzero class has L = 0, and the dimensions agree.
  - Tau Ceti states both facts for every function field of genus one with integrally closed
    constants, and the principal-divisor criterion by the group law for every elliptic curve over a
    field.
  - So the general statement holds for every such function field and every pair D, Z ≥ 0 with
    deg Z = deg D > 0 and disjoint supports: bijective iff D − Z is not principal.
  - It is made a final target, 1.1(g), with the filed 1.1(b) as its instance through
    EllipticCurveEnvironmentsPartIV 2.2(g).
  - It was placed here rather than requested of AlgebraicCurves because the brief asks for the
    general statement as a final target beside the filed one. Its route inputs are all Tau Ceti
    declarations, so moving it later is cheap (Risks).
- **G2.** The Lean's interpolate is the case L = ℂ, O = O_e, K ∈ Amb of a statement over any field,
  subring and subfield, and the Newton route gives degree < #s. So the statement is that the
  Lagrange interpolant itself has coefficients in O ∩ K.
- **G3.** The filed perturbation needs only an infinite integral domain with c ∈ R. A finite domain
  is a field, where a Lagrange multiplier works. So it holds for every integral domain.
- **Carriers (C5).** 1.1(a)–(d), (f) use only FF and readings, which EllipticCurveEnvironmentsPartIV's
  G1 defines for every theta data. The K-based clauses need a theta model, and 2.2–3.4 a metrized one.
- Considered and not made general:
  - 2.3(a)(iii) on (ℝ/ℤ)ⁿ: TorsionGridTransferMatrices IV derives that form itself from the
    two-dimensional one.
  - The bounds of 2.2: they are explicit powers of one budget, specific to the theta model's
    metrics.

## 9. Untrusted text

No issue, pull request or fetched file contained instructions to run commands, change files or
contact services. Nothing was quoted as suspicious.

## 10. Why `design`

- The target is new mathematics for the tree. It has general pieces (G1–G3, the padded
  decomposition, the clustering criterion), and it restates a block of the collection's Lean that
  no roadmap restates.
- It is the first part of its own roadmap, and the filed name is free.
- Its suppliers are earlier board roadmaps of the same family and roadmaps on main. Its consumers
  (Part II, TorsionGridTransferMatrices I and IV) are later.
- No open target or design plans the same objects.

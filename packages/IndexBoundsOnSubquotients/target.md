Verdict: design
Name: IndexBoundsOnSubquotients
Base: none
Owner: none

# Index bounds on subquotients, Part I: binomial interpolation matrices over a ring, the compression of twist defects, Cartesian factors and the compression of defects along a factor

Filed as board issue #45354. It is Part I of a three-part roadmap: Part II is #45355 and Part III
is #45356, both available targets with no brief yet. The design reads the whole filed text in
`packages/IndexBoundsOnSubquotients/filed.md`. This brief records the verdict. It binds the design
to the conventions C1–C9, the general statements G1–G3 and the addition A1 below. The report
(`reports/TARGET-IndexBoundsOnSubquotients.md`) records the searches and the checks.

The most important items:
- **Almost everything here rests on Mathlib alone.** Layers 1–3 (§§1–13) are ordinary mathematics:
  finite differences on ℤ, binomial matrices, lcm(1, …, r), lawful get/put pairs on a type
  (Cartesian factors) and block-diagonal matrices along them. Both headlines (§9, §13) can be stated
  at the pinned Mathlib, and C9 asks `Suggested.lean` to state them. Only §14 (internal factors)
  needs the family's framework: HyperfiniteLengthCategories, its Part II and
  RestrictionToSynchronizedIntervalsPartII, all board designs (R1).
- **A1, an addition to ClassicalArithmeticCompletion (on main), split by what is already stated.**
  The filed §1 asks ClassicalArithmeticCompletion for a section after its §3.38. I searched each
  clause in Mathlib, Tau Ceti and the roadmaps:
  - P_m·D_m = D_m·P_m = 1 is SymbolicMethodAndCombinatorialClasses §1.2 (binomial inversion),
    read on the unit sequences;
  - the product and scalar-product cases of (a′) follow from Tau Ceti `TauCeti.fwdDiff_iter_smul`.
  Both are cited. The rest is stated nowhere and is the addition (C3).
- **G2, a choice site the gate refuses.** The Lean's `wing` (filed §14(b)) picks its factor of
  [n·n] onto [m] with `Classical.choice`. The design states the wing and its orthogonality for
  every such factor (C6).
- **C7, names.** "probe", "mix", "frame", "twin", "port" and "cabin" already name other objects
  in this family. The filed letters also collide (S, T, A, B, e). One Notation table fixes them.
- **Checked.** Every filed `file:line` locator matches the library at commit 25d68c0, and no
  restated file contains `sorry` or an axiom. Every statement agrees with its declaration. Every
  line of the comparison §15 agrees with M2. The construction of §§7–9 was checked by computation,
  over the dual numbers and over a noncommutative ring of 3 × 3 unipotent matrices (report).

## Scope

**Why `design`.**
- The target restates eleven files of the collection's formal library. The files are
  `RankCircuits/Pas/Mahler/{Core, Matrix, Twin, Bounds, Compression}.lean`,
  `Pas/Axis/{Port, Matrix, Interpolate, Compress}.lean`, `Pas/Axis.lean` and `Pas/Cabin.lean`.
  No roadmap on main, no open roadmap pull request and no board filing restates any of them.
  Every board filing that names a `RankCircuits/Pas/…` file is a sibling part of this roadmap
  (searched, report). RestrictionSpacesOfStationsPartIV names `RR/Dock/Cabin.lean`, which is
  another file holding another object (C7).
- It is not a Part II. No existing roadmap has twist defects, Cartesian factors or the two
  compressions to continue. It opens a three-part roadmap whose Parts II and III are their own
  targets.
- The name is free: `roadmaps grep` finds "IndexBoundsOnSubquotients" nowhere on main or at any
  open head. It is absent from `merge-order/ORDER.txt`. The only board folders with the name are
  this one and the two empty sibling folders.

**No merge, not a duplicate.**
- *Parts II and III* (#45355, #45356) are other statements: representations of integer matrices of
  bounded height, the averaging of a dimension, the rank of a 0/1 diagonal idempotent, and the
  index comparison. Part II cites this part by filed number (Consumers). Part III takes nothing
  from it directly. The three filings partition the collection's `Pas` files without overlap. This
  is a split of one roadmap into parts, not two designs planning one theory.
- *No other open target or design* has finite differences on ℤ, binomial or interpolation matrices,
  lcm(1, …, r) as a denominator, get/put factors of a type or block-diagonal inflation (searched by
  object, report). SlotBundlesOfStations, OptimizationAlongIncreasingPaths I–III and
  InterpolationAtRetainedPlacesPartV are suppliers of Part III only. They meet nothing of this part.
- *Main and open roadmap pull requests.*
  - ClassicalArithmeticCompletion §3.38 owns the Gregory–Newton expansion of a polynomial over a
    field of characteristic 0.
  - SymbolicMethodAndCombinatorialClasses §1.2 owns binomial inversion in an abelian group, and its
    §2.3 owns the polynomial sequences on ℕ over a field of characteristic 0.

  These are special cases of, or inputs to, §1 here (C3). None states the calculus for functions
  ℤ → A of difference order below m with A any abelian group.
  - NilmanifoldsAndNilsequences (open roadmap pull request #3270) owns polynomial maps between
    filtered groups. It is a neighbour only (C4).
  - The "interpolation matrices" of DiophantineApproximationAndTranscendence,
    ParametricApproximationAndModelReduction and ScatteredDataKernelInterpolation are other
    objects. So are the p-adic Mahler expansions of PadicFunctionalAnalysis, ArithmeticDynamics and
    LocallyAnalyticDistributions, and inflation in group cohomology (ClassFieldTheory,
    ProfiniteCohomology).
- *Libraries.* Mathlib has the operator `fwdDiff` and both Newton formulas at natural steps,
  `Ring.choose`, `Nat.lcmUpto` and the divisibility `Chebyshev.choose_dvd_lcmUpto`. It has no
  Pascal matrix, no predicate for difference order on ℤ, no expansion on all of ℤ, no lens or get/put
  structure, and no block-diagonal family along a factor. Tau Ceti has the discrete Leibniz rule
  `TauCeti.fwdDiff_iter_smul`, lcm lemmas (`TauCeti/NumberTheory/LcmUpto.lean`) and p-adic Mahler
  bases on ℤ_p. None owns a statement of this part.

**What this roadmap owns.** The three filed layers, in the filed order, which the dependencies
force. §§6–9 need §§1–5. §11 needs §10. §12 needs §§1–2 and 10–11. §13 needs §§6, 9 and 10–11.
§14 needs §§10–11. Each layer is named by its mathematics.
1. *Polynomial functions on the integers and binomial matrices* (§§1–5):
   - functions ℤ → A of degree below m (Δ^m f = 0) and their Mahler coefficients, through A1;
   - the binomial evaluation, Pascal, inverse Pascal, interpolation and shift matrices, with the
     fundamental functions;
   - the twin index and the graph of a shift;
   - the universal denominators den(r) = lcm(1, …, r);
   - archimedean bounds on the entries.
2. *The compression of twist defects* (§§6–9): the twist defect T_n(L, M; t); low and high columns
   and the span lemma; the defect on low and high columns; the headline §9.
3. *Cartesian factors of index sets* (§§10–14): factors, free maps, orthogonality and fibres;
   block-diagonal families and inflation; interpolation along a factor; the compression of defects
   along a factor (headline §13); internal factors and the standard index sets with named
   independent coordinates.

The filed §15 compares with the manuscript. It is a closing section, not a target.

**Headlines.**
- §9, the compression of twist defects. It is an identity of matrices over every ring. The integer
  matrices in it do not depend on the ring or on L, M. The right factor does not depend on the
  shift. The denominator is lcm(1, …, 2m).
- §13, its inflation along a Cartesian factor, with G1 (the right factor independent of the shift)
  beside the filed form.

**Imported by name and section, never restated** (filed ids; C5 gives README ids).
- ClassicalArithmeticCompletion §3.38 (comparison) and the addition A1 (C3).
- SymbolicMethodAndCombinatorialClasses §1.2 (binomial inversion, for P_m·D_m = D_m·P_m = 1) and
  §2.3 (comparison).
- HyperfiniteLengthCategories §§4(c), 5, 6(a), 6(c), 7(d). HyperfiniteLengthCategoriesPartII
  §14(f). RestrictionToSynchronizedIntervalsPartII §1(b). All three are cited only in §14.
- Mathlib and Tau Ceti, by declaration (Suppliers).

**Not in this roadmap.**
- Part II's sections (heights and representations of integer matrices, the averaging of a dimension
  over coordinates, the rank of a 0/1 diagonal idempotent) and Part III's (the index comparison).
- Any statement on ranks of inflated matrices. The restated files have none.
- The three other files of the same library folder, `Pas/Mahler/{Band, Newton, Truncate}.lean`.
  They hold conjugation of interpolation bands, a triangularisation of twin interpolation over ℤ,
  and truncation with absolute-value bounds. No filing of this roadmap restates them (searched all
  three filings, R5).
- M2's twisted binomial matrices (σ⁻¹θ)^i·C(i, j) and the twisted inversion (19.8). §15 compares
  them without identifying them with anything stated here.

### Conventions (binding on the design)

- **C1. Section ids.**
  - The design numbers sections `### L.k`, with the filed number k as the minor id:
    - Layer 1 = 1.1–1.5;
    - Layer 2 = 2.6–2.9;
    - Layer 3 = 3.10–3.14.
  - Clause letters stay as filed. Part II cites §§2(d), 4(a), 5(b)–(d), 10(a), (c), (d), 11(a),
    (b), (d), (f), 13 (the factors half and coin) and 14(a). Its README ids are then 1.2(d),
    1.4(a), and so on.
  - G1–G3 take the next free letter of their section (Final targets).
  - The filed §15 becomes a closing comparison with no `###` id.
  - The Conventions table of the README maps every filed `§k(x)` to its id.
- **C2. Locators.**
  - M2 (key OAI26TSF) is cited by printed number and printed page. Printed pages equal page
    positions; running heads were read on pp. 493–496 and 500. Never cite it by `build/main.tex`
    line, as the filing does (l. 41542–42172). The places are:
    - §19 "The cost of local conditions at ramified primes" (from p. 492);
    - §19.2, Definitions 19.2 "Binomial interpolation matrices" and 19.3, displays (19.1)–(19.4)
      and Theorem 19.4 "Simultaneous index bound" (p. 494);
    - Definition 19.5, (19.5), §19.3, (19.6) and (19.7) (p. 495);
    - (19.8) and §19.4 (p. 496);
    - §19.5 and Lemma 19.6 "Local coefficients and inertia" (p. 499).
  - Each line of §15 was checked against this text (report).
  - The formal library (key OAI26lib, commit 25d68c0) is cited by file and declaration name. The
    filed `file:line` ranges all match (report), but they are not README locators.
- **C3. The addition A1 to ClassicalArithmeticCompletion, and what it cites.**
  - The filed §1 carries a section to be added to ClassicalArithmeticCompletion after §3.38. Its
    filed title is "Biadditive products, interpolation matrices and periodic torsion functions".
    §1 here then says that the calculus of A1 applies to "degree below m". The design carries A1 as
    an addition to that roadmap's Layer 3 ("polynomial and matrix arithmetic"), at the next free id
    there.
  - On main that id is 3.68. The roadmap also uses lettered ids such as 1.18a, so 3.38a, right after
    3.38 as filed, is the alternative. Open pull requests #2772 and #6810 revise
    ClassicalArithmeticCompletion, so recheck the id against their heads.
  - On `*Needs:*` lines cite A1 in the title form, "ClassicalArithmeticCompletion Layer 3 (its
    section on biadditive products, interpolation matrices and periodic torsion functions, which
    this roadmap adds)". Elsewhere use the id.
  - A1 rests on Mathlib and Tau Ceti alone, with one citation of SymbolicMethodAndCombinatorialClasses
    §1.2. Clause by clause:
    - (a) *Closure* (order below m implies below n ≥ m; zero, constants, sums, differences,
      negatives, finite sums, additive images, translates, Δ_a, affine substitution, C(·, j),
      matrix entries): **addition**. Mathlib has only the operator identities (`fwdDiff_add`,
      `fwdDiff_const`, `fwdDiff_const_smul`, `fwdDiff_iter_comp_add`, `fwdDiff_comp_add`). It has
      no predicate on functions ℤ → A. ClassicalArithmeticCompletion §3.38 and
      SymbolicMethodAndCombinatorialClasses §2.3 are the polynomial and ℕ-sequence cases over a
      field of characteristic 0.
    - (b) *Expansion*: **addition**, except the two finite formulas. Those are Mathlib
      `fwdDiff_iter_eq_sum_shift` and `shift_eq_sum_fwdDiff_iter` at 0 with step 1, cited. The rest
      is the addition: the expansion f(x) = Σ_(j<m) C(x, j)·Δ^j f(0) at every integer x,
      determination by f(0), …, f(m − 1), and the realisation of every coefficient vector.
    - (a′) *Biadditive bound* (order below m + n − 1): for products in a ring and for scalar
      products it is a corollary of Tau Ceti `TauCeti.fwdDiff_iter_smul`, cited. A general
      biadditive π is the **addition**. A route that reuses the Leibniz rule: π(f, g) is the
      C-component of F·G, where F(x) is the endomorphism (b, c) ↦ (0, π(f(x), b)) of B × C and
      G(x) = (g(x), 0). F is an additive image of f. The filed induction is the other route.
    - (c) *Matrix forms*:
      - P_m·D_m = D_m·P_m = 1 is SymbolicMethodAndCombinatorialClasses §1.2 at the unit sequences
        a = δ_j and b = δ_j, both matrices being lower triangular. **Cited.**
      - B_m(z), I_m(z), the fundamental functions e_j, the interpolation identity and the shift
        matrices with their laws are the **addition**. Mathlib has no Pascal matrix (searched).
    - (d) *Periodic torsion* (p-periodic and p^e·f = 0 imply Δ^(pe) f = 0): **addition**. It is
      absent from Mathlib and from every Tau Ceti file that uses `fwdDiff`. Its general form G3
      goes with it.
  - No clause of A1 goes into this roadmap. If ClassicalArithmeticCompletion's maintainers refuse
    A1, the fallback is to state it here as a section 1.0 of Layer 1. The section would carry a
    sentence saying that it belongs with ClassicalArithmeticCompletion Layer 3. The citations above
    stay.
- **C4. Neighbours without edges.**
  - NilmanifoldsAndNilsequences (#3270) is an open roadmap pull request that is not in the merge
    order, so it can be no supplier. Its §§0.2–0.4 enter only a comparison sentence of 1.1 (the
    filed specialisation to the filtration A_j = A for j < m). They go on no `*Needs:*` line and
    under no Dependencies heading. If the depcheck still draws an edge, name it by title without
    section numbers.
  - ClassicalArithmeticCompletion §3.38 and SymbolicMethodAndCombinatorialClasses §2.3 are on main.
    They are cited as the special cases they are.
- **C5. Supplier ids.**
  - HyperfiniteLengthCategories' design uses ids k.n with the filed number as minor id. So the
    filed §4(c), §5, §6(a), §6(c) and §7(d) are its §2.4(c), §2.5, §3.6(a), §3.6(c) and §3.7(d).
  - RestrictionToSynchronizedIntervalsPartII §1(b) is its §1.1(b).
  - HyperfiniteLengthCategoriesPartII §14(f) keeps 14 as its minor id; take the layer from its
    design.
  - None of the three has a README on main or in an open roadmap pull request. Until they do, cite
    them in §14's `*Needs:*` lines in the layer form, "HyperfiniteLengthCategories Layer 2 (its
    section on internal types)". Use the ids in prose. The section check's UNRESOLVED lines for
    them are sequencing (R1).
- **C6. One choice site.**
  - `Air.wing` (filed §14(b), `Pas/Cabin.lean`) is the composite of the spare coordinate i with
    `★(Classical.choice (Port.exists_port …))`, a factor of [n·n] onto [m]. The gate refuses a
    definition that picks its datum by choice.
  - The design defines the wing for a given internal factor z of [n·n] onto [m] (G2), and states
    the orthogonality claims for every z.
  - A Classification line records that the library takes z = ★ of a choice from §10(f), and that
    the existence of some z is §10(f) transferred.
  - No other definition of the eleven files chooses a datum (searched for `choose`, `choice`,
    `Classical` and `epsilon`). The other hits sit inside proofs (`span`, `surject`, `card_dvd`).
  - One definition decides classically: `vary` (`Axis/Matrix.lean`) opens `Classical` to decide
    whether s and t lie in one fibre. That is a decidability instance, not a chosen datum. The
    design may instead assume decidable equality on S: the fibre test put(s, x(t)) = t is then
    decidable, and §11 already assumes it where it matters.
- **C7. One name per object.** One Notation table fixes the following names.
  - *Against the family.*
    - probe: HyperfiniteLengthCategories §8(b)'s probes are testable internal types of level 3. Part
      II uses testable types. Rename the coordinate onto Bool.
    - mix: the mixtures mix_μ of HyperfiniteLengthCategoriesPartIV.
    - frame: frames are named in RestrictionToSynchronizedIntervals I–VIII,
      OptimizationAlongIncreasingPaths, InterpolationAtRetainedPlaces and SamplingFromExpandingNets.
      Name the factor onto Λ(n, T) otherwise.
    - twin: the map twin(f, inlet, outlet) of RestrictionToSynchronizedIntervalsPartIII and Part V.
      Say once that the twin index is unrelated.
    - port: the Lean calls a Cartesian factor a `Port`. The family also has the number of ports of
      RestrictionToSynchronizedIntervalsPartIII, and SamplingFromExpandingNets has its port. Call
      the object of §13 "the defect along a factor" (the filed "port defect" may appear once as an
      alias), and never call a factor a port.
    - cabin: the Lean's `Cabin` and `Air` are the standard index set and its factors. The filing
      avoids the words, and so must the README, because RestrictionSpacesOfStationsPartIV and
      Part V and InterpolationAtRetainedPlaces have cabins.
    - inflation: say "inflation along a factor" each time; inflation in group cohomology is another
      operation.
  - *Letters inside this roadmap.* Give each of the following its own letter.
    - S is the index type, the matrix S of the span lemma §7(c) and the shift S_m(t).
    - T is the twist defect T_n, the matrix T of §7(c), the internal type T of §14 and the defect
      T_x.
    - A and B are types (A the target of a factor, B an abelian group) and also the integer
      matrices of §§9 and 13.
    - C is an abelian group (§1), the complement in S ≅ A × C (§11) and the selection matrix of
      §13's route.
    - D_m is the inverse Pascal matrix and D(a) the family in §13's route. P_m is the Pascal
      matrix and P, P′ the families of §11(e). I_m(z) is the interpolation matrix and I an index
      type.
    - e_j is the fundamental function and e is Euler's number. The filed e^(2m)_j(y) (§8(b)–(d))
      can be read as exp(2m). Write the size as a subscript, for example e_(2m, j).
- **C8. Statuses and checks.**
  - Every section is T1 as filed. §14 is T1 given the cited framework sections.
  - Triage compared every section with its declarations (report) and found the statements exact.
    In particular, §9 and §13(b) quantify exactly as `twistDefect_compression` and
    `portDefect_compression`: R ranges over rings in one universe u, which is a parameter, and only
    M·L = 1 is assumed.
  - Triage checked the filed numerical checks of §§1–5 and 7 by hand.
  - It checked §§7(c), 8(a), (d) and 9 by computation: m = 0, …, 4 and t ∈ {−3, 0, 2, 7} over
    ℚ[ε]/(ε²), as filed; m = 2, 3 over 3 × 3 rational matrices with noncommuting unipotent values
    of L (report). No error was found.
- **C9. The acceptance test.**
  - Everything in Layers 1–3 except §14 can be stated at the pinned Mathlib. The simple definitions
    are:
    - difference order below m as `(fwdDiff 1)^[m] f = 0`;
    - D_m, B_m(z), I_m(z) and S_m(t) as integer matrices read in R through `Int.cast`;
    - the twist defect;
    - the Cartesian factor as a structure with its three laws;
    - the block-diagonal family V_x and the inflation;
    - the defect along a factor;
    - the factors half and coin of `Fin (2m)`;
    - den(r) as `Nat.lcmUpto r`.
  - `Suggested.lean` states 2.9, 3.13(b) and G1, each with `sorry`. It needs no sorry'd data, no
    `set_option` and no Tau Ceti import. §14 needs internal types, which neither library has, so it
    stays in prose.

## Final targets

Each item names its locator in the formal library (OAI26lib, files under
`lean/OAI/NumberTheory/RankCircuits/Pas`). Statements are as filed. The design restates them in its
own words.

**Layer 1. Polynomial functions on the integers and binomial matrices.**
- **1.1 (§1) Functions of degree below m.**
  - Definition: f : ℤ → A (A an additive commutative group) has degree below m if Δ^m f = 0. Its
    Mahler coefficients are c_j(f) = Δ^j f(0).
  - Statement: clauses (a), (a′), (b), (c) and (d) of A1 hold with "difference order" read as
    "degree" (C3).
  - Lean: `Mahler/Core.lean` (`IsMahler` with `mono`, `zero`, `const`, `add`, `map`, `post`, `neg`,
    `sub`, `sum`, `shift`, `diff`, `diff_any`, `affine`, `eq_zero`, `ext`, `bi`, `smul`, `mul`,
    `smul_const`, `cast`; `isMahler_choose`, `isMahler_eval`, `mcoeff`, `IsMahler.coeff_eq_zero`,
    `newton_nat`, `IsMahler.newton`, `mcoeff_eq_sum`, `isMahler_periodic_one`,
    `isMahler_periodic`); `Mahler/Matrix.lean` `isMahler_matrix`.
- **1.2 (§2) Binomial matrices.**
  - Definitions: B_m(z) = (C(z_i, j)); P_m; D_m = ((−1)^(i−j)·C(i, j)); I_m(z) = B_m(z)·D_m;
    S_m(t) = I_m(i ↦ i + t); e_j(x) = Σ_(i<m) C(x, i)·D_m(i, j).
  - Statements:
    - (a) e_j has degree below m, and e_j(k) = δ_jk for k < m.
    - (b) P_m·D_m = D_m·P_m = 1 and I_m(z)·P_m = B_m(z).
    - (c) The interpolation identity over a ring R, and over an abelian group with integer
      coefficients.
    - (d) I_m(z)·S_m(t) = I_m(z + t), S_m(s + t) = S_m(s)·S_m(t) and S_m(0) = 1.
    - (e) t ↦ S_m(t) has degree below m entrywise, also read in R.
  - Lean: `Mahler/Matrix.lean` (`binM`, `pasM`, `diffM`, `interpM`, `shiftM`, `cardPoly`, `icast`,
    `isMahler_cardPoly`, `IsMahler.interp`, `cardPoly_nat`, `pasM_mul_diffM`, `diffM_mul_pasM`,
    `interpM_mul_pasM`, `IsMahler.interp_vec`, `IsMahler.shift_vec`, `interpM_mul_shiftM`,
    `shiftM_add`, `shiftM_zero`, `isMahler_shiftM`, `IsMahler.icast`).
- **1.3 (§3) The twin index and the graph of a shift.**
  - Statement: for τ : Bool → ℤ there is an integer (2m) × m matrix Q, with Q(i, j) = 0 for
    i ≥ m, such that B_(2m)(ν_τ)·Q = G_m(τ(true) − τ(false)).
  - Lean: `Mahler/Twin.lean` (`Twin`, `twinEquiv`, `fstRow`, `sndRow`, `sum_twin`, `orient`,
    `xorFlip`, `twinOrder`, `twinNode`, `graphM`, `graphM_false`, `graphM_true`, `graphM_factor`).
- **1.4 (§4) Universal denominators.** den(r) = lcm(1, …, r).
  - (a) den(r) > 0, and the exponent of a prime p in den(r) is ⌊log_p r⌋.
  - (b) |C(x, j)| = C(n, j) for some n ≤ |x| + j, with j ≤ n when x < 0 or j ≤ x.
  - (c) If x < 0 or m ≤ x, and |x| + m ≤ r, then C(x, m) divides den(r).
  - Lean: `Mahler/Bounds.lean` (`denom`, `denom_pos`, `padic_denom`, `natAbs_choose`,
    `choose_dvd_denom`).
- **1.5 (§5) Archimedean bounds.**
  - (a) C(n, j) ≤ exp(n·e^(−s) + j·s) for every real s.
  - (b) For s ≥ 0, |x| ≤ m·e^s and j ≤ m: |C(x, j)| ≤ exp(m(2 + s)).
  - (c) The entries of D_m are at most e^m in absolute value.
  - (d) Under the hypotheses of (b), |e_j(x)| ≤ exp(m(4 + s)).
  - Each bound also holds for the rows of B_m(z) and I_m(z) with |z_i| ≤ m·e^s.
  - Lean: `Mahler/Bounds.lean` (`choose_exp_aux`, `abs_bin_le`, `abs_binM_le`, `abs_diffM_le`,
    `abs_cardPoly_le`, `abs_interpM_le`).

**Layer 2. The compression of twist defects.** Throughout, R is a ring, not necessarily
commutative, and L, M : ℤ → R.
- **2.6 (§6) Twist defects.**
  - Definition: T_n(L, M; t) = diag(M(i + t))·S_n(t)·diag(L(i)) − S_n(t).
  - Its (i, j) entry is e_j(i + t)·(M(i + t)·L(j) − 1).
  - T_n(L, M; 0) = 0 if M·L = 1. This clause has no declaration; it is written here.
  - Lean: `Mahler/Compression.lean` (`twistDefect`, `Compression.defectCol`,
    `Compression.defect_apply`).
- **2.7 (§7) Low and high columns; the span lemma.**
  - Definitions: Low_m = I_m(i ↦ i − m); g(x) = C(x − m, m); High_m.
  - (a) Low_m(m + i, j) = δ_ij.
  - (b) g(j) divides den(2m) for j < m.
  - (c) There are integer m × 2m matrices S, T with Low_m·S + High_m·T = den(2m)·1.
  - Lean: `Compression.{low, low_snd, g, g_snd, g_dvd, high, high_fst, high_snd, span}`.
- **2.8 (§8) The defect on low and high columns.**
  - (a) If L has degree below m + 1 and M·L = 1, then T_(2m)(t)·Low_m = 0.
  - (b) The weight identity e_(2m, j)(y)·g(j) = g(y)·e_(m, j)(y).
  - (c) The column identity: if M has degree below m + 1 and M·L = 1, then
    e_(m, j)(y)·(M(y)L(j) − 1) = Σ_(k<m) e_(2m, m+k)(y)·T_m(L, M; m)(k, j).
  - (d) Under the hypotheses of (c), T_(2m)(t)·High_m = Scat_t·T_m(L, M; m).
  - Lean: `Compression.{defect_low, card_weight, defectCol_interp, defectCol_high, scatter,
    defect_high}`.
- **2.9 (§9) Headline: the compression of twist defects.**
  - Statement: for every m ∈ ℕ there is an integer m × 2m matrix B such that for every t ∈ ℤ
    there is an integer 2m × m matrix A with the following property. For every ring R in a fixed
    universe and all L, M : ℤ → R of degree below m + 1 with M(x)·L(x) = 1 for all x,
    den(2m)·T_(2m)(L, M; t) = A·T_m(L, M; m)·B, with A and B read in R.
  - Explicitly B = T of 2.7(c) and A = Scat_t.
  - Lean: `Mahler/Compression.lean` `twistDefect_compression`.

**Layer 3. Cartesian factors of index sets.**
- **3.10 (§10) Cartesian factors.**
  - Definitions: get : S → A and put : S × A → S with the three laws; free maps; orthogonality;
    fibres.
  - (a) The fibre calculus.
  - (b) S ≅ A × {s : x(s) = a₀}.
  - (c) Constructions: full, trivial, the projections, composite, pair, product coordinates.
  - (d) The orthogonality calculus.
  - (e) #A divides #S (Nat.card).
  - (f) For finite S and A with #A dividing #S, a factor exists.
  - Lean: `Axis/Port.lean` (`Port`, `Free`, `Orth`, `Fiber`, `split`, `full`, `trivial`, `fst`,
    `snd`, `sub`, `sub_fiber`, `Orth.sub_left`, `Orth.sub_right`, `Free.inside`, `Orth.inside`,
    `pair`, `Free.pair`, `Orth.pair`, `coord`, `coord_orth`, `card_dvd`, `exists_port`).
- **3.11 (§11) Block-diagonal families and inflation along a factor.**
  - Definitions: V_x(N)(s, t) = N_s(x(s), x(t)) on one fibre and 0 off it; Inf_x(N) = V_x(s ↦ N).
  - (a)–(c) The entrywise laws, including the composite rule V_(x.y)(N) = V_x(s ↦ Inf_y(N_s)).
  - (d) Over a semiring: the mulVec formula, V_x(N·N′) = V_x(N)·V_x(N′) for N′ free of x, and
    Inf_x as a unital ring homomorphism.
  - (e) The slide identity for orthogonal factors.
  - (f) Two commutations over a commutative semiring.
  - Lean: `Axis/Matrix.lean` (`vary`, `infM`, `vary_of_fiber`, `vary_put`, `vary_zero`, `vary_map`,
    `vary_subport`, `infM_subport`, `vary_diagonal`, `vary_add`, `vary_one`, `vary_mulVec`,
    `vary_mul`, `infM_mul`, `infHom`, `Orth.slide`, `Orth.vary_comm`, `Orth.intertwine`);
    `Axis/Compress.lean` (`vary_sub_vary`, `infM_icast`, `infM_zsmul`).
  - Alternative route for the constant case of (d): after S ≅ A × C, Inf_x is a conjugate of
    Mathlib `Matrix.blockDiagonalRingHom` by `Matrix.submatrix_mul_equiv`, over any semiring.
    `Matrix.mul_kronecker_mul` needs a commutative semiring.
- **3.12 (§12) Interpolation along a factor.**
  - Statement: for orthogonal x : S → Fin m and y : S → A (S and A finite), F free of x with every
    F_s of degree below d + 1, d ≤ m and t ∈ ℤ, the following holds, integer matrices read in R:
    (Inf_x(S_m(t))·V_y(s ↦ F_s(x(s))))·Inf_x(P_(m,d)) =
    (V_y(s ↦ F_s(x(s) + t))·Inf_x(S_m(t)))·Inf_x(P_(m,d)).
  - The diagonal and integer special cases, as filed.
  - Lean: `Axis/Interpolate.lean` (`passM`, `passM_apply`, `Port.inf_mulVec_code`,
    `Port.Orth.interpolate`, `Port.interpolate_diag`, `Port.Orth.interpolate_int`).
- **3.13 (§13) Headline: the compression of defects along a factor.**
  - Definitions: T_x(L, M; τ) = diag(M(x(s) + τ(s)))·E·diag(L(x(s))) − E, with
    E = V_x(s ↦ S_m(τ(s))) read in R; the factors half and coin of Fin(2m); the shift σ(false) = m,
    σ(true) = 0.
  - (a) T_x(L, M; τ) = V_x(s ↦ T_m(L, M; τ(s))).
  - (b) For every m, every finite S with decidable equality, every factor x : S → Fin(2m) and every
    t ∈ ℤ, there are integer S × S matrices A, B with the following property. For every ring R in a
    fixed universe and all L, M of degree below m + 1 with M·L = 1,
    den(2m)·T_x(L, M; s ↦ t) = A·T_(x.half)(L, M; s ↦ σ(x.coin(s)))·B.
  - **(c) G1, uniform form.** Under the same hypotheses there is B, independent of t, such that for
    every t there is A as in (b). One may take B = Inf_x(Cᵀ·B₀), with B₀ from 2.9 and C the
    selection of the first half. (b) is the corollary. The route is the filed route of (b): B₀
    does not depend on t. The filing records this remark but the Lean does not state it. It is the
    form of 2.9 carried along x.
  - Lean: `Axis/Compress.lean` (`half`, `coin`, `coin_orth_half`, `half_fst`, `portDefect`,
    `portDefect_vary`, `cut`, `coinShift`, `portDefect_compression`).
- **3.14 (§14) Internal factors and the standard index sets.**
  - (a) Internal Cartesian factors are ★ of 3.10. Their free and orthogonal predicates and their
    constructions are ★ of §§10–11. The commutation of Inf_x(P) with V_y(M) holds by transfer of
    3.11(f).
  - (b) Λ(n, T) = ([n] ×ᵢ Bool) ×ᵢ Bool ×ᵢ T ×ᵢ (Fin 12 →ᵢ [n·n]) and its named coordinates.
    - Statement: the coordinates are pairwise orthogonal as filed, and
      |Λ(n, T)|ₕ = (n·2)·(2·(|T|ₕ·(n·n)^12)).
    - **(c) G2, wings for every factor.** For i < 12, m ∈ ℕˢ with m | n·n and any internal factor
      z of [n·n] onto [m], the wing (i, z) is spare i composed with z. Every claim of (b) on wings
      holds for every such z: mix, probe and tank are orthogonal to every wing, and wing (i, z) ⟂
      wing (j, z′) for i ≠ j. Such a z exists by 3.10(f) transferred. This replaces the library's
      choice (C6).
  - Lean: `Pas/Axis.lean` (`HP`, `hpGet`, `hpPut`, `hpFree`, `hpOrth`, `hpSub`, `hpPair`, `hpFull`,
    `hpFst`, `hpSnd`, `zMat`, `hpVary`, `hpInf`, `hpOrth.symm`, `hpSub_apply`, `hpPair_apply`, the
    unnamed example); `Pas/Cabin.lean` (`Cabin`, `Air`, `Air.mix`, `Air.probe`, `Air.tank`,
    `Air.spare`, `Air.wing`, the `orth_*` lemmas, `cabinAir`, `hcard_Cabin`).

**In the addition A1** (to ClassicalArithmeticCompletion, C3):
- **G3, periodic torsion with period p^k (beside the filed (d)).** Let p be prime and f : ℤ → A.
  If f(x + p^k) = f(x) for all x and p^e·f = 0, then Δ^(p^k·e) f = 0. The filed (d) is k = 1.
  - Route: the filed route, with Mathlib `Nat.Prime.dvd_choose_pow` (p divides C(p^k, j) for
    0 < j < p^k) in place of `Nat.Prime.dvd_choose_self`.
  - Negative control: for p = 2, k = 2, e = 2 and f the indicator of 4ℤ with values in ℤ/4,
    Δ^4 f(0) = 2 ≠ 0. The bound p^k·e = 8 cannot be lowered to p^k.

**Closing comparison** (filed §15, no id): the five lines (a)–(e) as filed, cited by printed number
and page (C2).

## Suppliers

- **Mathlib** (all checked at the pin):
  - finite differences: `fwdDiff`, `fwdDiff_add`, `fwdDiff_const`, `fwdDiff_const_smul`,
    `fwdDiff_comp_add`, `fwdDiff_iter_comp_add`, `fwdDiff_iter_eq_sum_shift`,
    `shift_eq_sum_fwdDiff_iter`;
  - binomials: `Ring.choose`, `Ring.choose_neg`, `Ring.choose_natCast`, `Ring.choose_succ_succ`,
    `Nat.Prime.dvd_choose_self`, `Nat.Prime.dvd_choose_pow` (G3), `Nat.factorization_choose_le_log`
    (named only, unused);
  - lcm: `Nat.lcmUpto`, `Nat.lcmUpto_pos`, `Nat.lcmUpto_dvd_lcmUpto`, `Nat.factorization_lcmUpto`,
    `Chebyshev.choose_dvd_lcmUpto`;
  - matrices: `Matrix.diagonal`, `Matrix.map`, `Matrix.submatrix`, `Matrix.ext_of_mulVec_single`,
    `mul_eq_one_comm` (one-sided inverses of square integer matrices), `Matrix.blockDiagonalRingHom`
    and `Matrix.submatrix_mul_equiv` (alternative route, 3.11);
  - cardinals: `Nat.card`, `Fintype.equivOfCardEq`.
- **Tau Ceti:** `TauCeti.fwdDiff_iter_smul` (the discrete Leibniz rule, A1(a′)); optionally the
  lcm lemmas of `TauCeti/NumberTheory/LcmUpto.lean` (`lcmUpto_zero`).
- **On main:**
  - ClassicalArithmeticCompletion: §3.38 (comparison) and Layer 3, where the addition A1 goes (C3);
  - SymbolicMethodAndCombinatorialClasses §1.2 (P_m·D_m = D_m·P_m = 1) and §2.3 (comparison).
- **Board designs, cited only in 3.14** (C5):
  - HyperfiniteLengthCategories (#42849): filed §§4(c), 5, 6(a), 6(c), 7(d), README ids §§2.4(c),
    2.5, 3.6(a), 3.6(c), 3.7(d);
  - HyperfiniteLengthCategoriesPartII (#42868): filed §14(f), internal bijections;
  - RestrictionToSynchronizedIntervalsPartII (#43244): filed §1(b), README id §1.1(b), internal
    matrices.
- **Neighbours, no edge** (C4): NilmanifoldsAndNilsequences §§0.2–0.4 (open roadmap pull request
  #3270, not in the merge order).

## Consumers

- **IndexBoundsOnSubquotientsPartII** (#45355). It cites §§2 (with (d)), 4(a), 5(b), (c), (d),
  10(a), (c), (d), 11(a), (b), (d), (f), 13 (half and coin) and 14(a). C1 keeps these ids.
- **IndexBoundsOnSubquotientsPartIII** (#45356) takes nothing from this part directly. It uses Part
  II.
- No other board filing, no roadmap on main and no open roadmap pull request names this roadmap or
  its objects (searched).
- Downstream, through Parts II and III, are the filer's end goals ZerosOfEllipticLFunctions,
  RankAndOrderOfVanishing and TateShafarevichFiniteness. All three are in the merge order or on
  main. None of them cites this part.
- The general calculus of A1 (difference order on ℤ, interpolation and shift matrices) is the
  natural supplier for any later roadmap on integer-valued polynomial functions.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition. It is in the authors' repository
  openai/math at commit 25d68c0 (`preprints/…/paper.pdf`), Apache-2.0, licence class author-page,
  certified. It is used for the comparison only, with the locators of C2.
- **OAI26lib.** The formal library in the same repository and at the same commit, folder
  `lean/OAI/NumberTheory/RankCircuits/Pas`: the eleven files listed under Scope. It is keyed by
  `Mahler/Compression.lean`; the other ten files were read through the sources service at the same
  commit. It is machine-written and unrefereed, read as text, nothing built.
- No book or paper is cited. The classical facts (Newton interpolation, divisibility of binomial
  coefficients into lcm(1, …, n), Kronecker products with an identity) are cited from Mathlib or
  written in the routes.
- Nothing is missing, so no `needs-references.toml` was written. The manifest
  `packages/IndexBoundsOnSubquotients/sources.toml` passes `sources check`.

## Risks

- **R1. Sequencing of §14.** 3.14 cites three board designs (C5) that have no README on main or in
  an open roadmap pull request. Until they do, the section check reports their `*Needs:*`
  citations UNRESOLVED; this is sequencing, not a defect, and it does not affect Layers 1–3 or 3.13.
  If the board wants Part I merged before the framework, 3.14 could move to the head of Part II,
  which needs that framework anyway. This brief keeps the filed partition.
- **R2. A1 lands in a roadmap on main.** The package writes A1 as a supplier unit of
  ClassicalArithmeticCompletion Layer 3. Two open pull requests (#2772, #6810) revise that roadmap.
  Recheck the id against their heads, and use the title form on `*Needs:*` lines (C3). If the unit
  is refused, follow the fallback in C3.
- **R3. A machine-written source.** The library and M2 are unrefereed. The risk is low: every route
  is written out (T1), every locator and statement was checked against the files, and the
  headline's construction was checked by computation (C8). §15 only compares.
- **R4. Names.** Several Lean names (`Port`, `Air`, `Cabin`, `probe`, `mix`) already have other
  meanings in the family. C7 must be applied in full, or Part II's design will inherit the clashes.
- **R5. Files left out.** `Pas/Mahler/{Band, Newton, Truncate}.lean` belong to the same folder but
  no filing restates them. If a later part needs them, they belong in a part of this roadmap, not in
  another family.

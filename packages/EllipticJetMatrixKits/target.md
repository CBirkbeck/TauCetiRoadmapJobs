Verdict: design
Name: EllipticJetMatrixKits
Base: none
Owner: none

# Elliptic jet matrix kits, Part I: Taylor packets on the torsion grid with their transfers and changes of poles, local bounds at one place, localisation of the cleared tests at the complex places, and integral interpolation and tracks at finite places

Filed as board issue #45532. It is Part I of a two-part roadmap; Part II is the open target
EllipticJetMatrixKitsPartII (#45533). The filed text (`packages/EllipticJetMatrixKits/filed.md`) is
the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the conventions C1–C9 and the general statements G1–G3 below. The report
(`reports/TARGET-EllipticJetMatrixKits.md`) records the searches, the check of every filed locator
against the formal library and the manuscript, and the consumer census.

The most important items:
- **Not a merge, not a duplicate.** No roadmap, open pull request or board package states Taylor
  packets on a torsion grid, their transfer matrices, the padded localisation of cleared tests, or
  integral interpolation and tracks on a dial. TorsionGridTransferMatrices I and IV (the abelian
  forms, from other files) cite this part by filed §, so they are consumers.
- **C1.** Three open targets cite this part by filed § and clause (Consumers). The filed numbering
  is kept.
- **C4, four filed citations change.**
  - The comparison with a never-cite roadmap in §4(a) is replaced.
  - The stale "DeligneWeightsAndPurity §0.5 with GlobalAndLocalRegisters §1 items (v)–(vi)" in §4(g)
    becomes LocalDifferentsThroughEmbeddings 1.2(b).
  - "Item 3 of the class of place data" in §4(f) becomes the unconditional theorem
    LocalDifferentsThroughEmbeddings 3.8(g), statement 3.
  - Part II leaves the Scope's supplier positions and §4(f).
- **G1–G3 (general statements).**
  - G1: interpolation on every function field of genus one (Tau Ceti), of which the interpolation
    isomorphism of §1(b) is an instance.
  - G2: the Lagrange interpolant of an integral polynomial with values in a subfield has
    coefficients in the intersection, for every field, subring and subfield.
  - G3: the derivative perturbation over every integral domain.

## Scope

**The family.** EllipticJetMatrixKits has two parts, each filed as its own target. Part I is a new
roadmap (`design`). Part II continues it.

| Part | Roadmap | Board | Subject (filed) | Ids |
| --- | --- | --- | --- | --- |
| I | this roadmap | #45532 | packets, transfers, changes of poles, overflow (§1); local bounds at one place (§2); localisation at the complex places (§3); integral interpolation, dials, arcs, records and tracks (§4) | 1.1; 2.2, 2.3; 3.4 (C1) |
| II | EllipticJetMatrixKitsPartII | #45533 (target, no file yet) | fixtures, stamps and heights of one term; calibration and the tests of the arch kit; local paths at finite places; the elliptic workshop; the matrix kit of every elliptic action datum (headline, its §5) | — |

**Why `design`.**
- The target restates one block of the collection's Lean development: 20 files of
  lean/OAI/NumberTheory/ShaFiniteness/Jets at commit 25d68c0, all read (report). They are
  Observation, Packet, Transfer, Patch and Overlap (§1); Dual, ColumnBound, TransferBound and Gain
  (§2); Padding, Coarsen, Focus and Localization (§3); Interpolation, Newton, Arc, Clearance, Track,
  PairTrack and RamTrack (§4).
- The six support files that the filing cites without restating were read as well: Jets/ArchKit,
  Jets/Rank, Jets/Copy, ShaFiniteness/Green/World, RankCircuits/Place/Uniformizer and
  RankCircuits/EC/Extend.
- None of the 26 files contains `sorry` or an axiom.
- No roadmap on main, no open roadmap pull request and no board filing restates these files.
- It continues no existing roadmap in one direction. It builds on EllipticCurveEnvironmentsPartIV,
  whose function field, jets, readings and discs it takes as (F1)–(F5), but it plans other objects.
  So it is not a Part II of that roadmap.
- The name is unused: `roadmaps grep` finds no "EllipticJetMatrixKits" on main or at any open head,
  and the name is absent from `merge-order/ORDER.txt`. On the board only this package, the issues of
  Part II and of TorsionGridTransferMatrices I and IV, and the triage files of
  EllipticCurveEnvironmentsPartIV, PreparationAtComplexPlaces and PreparationAtComplexPlacesPartII
  name it.

**What this part owns.** The three filed layers, in the filed order. The dependencies force the
order: §2 needs §1, §3 needs §§1–2, and §4 needs neither. Each layer is named by its mathematics.
1. **Layer 1, Taylor packets on the torsion grid (filed §1, id 1.1).**
   - Observation arrays and multiplication matrices on Coord(d, j).
   - Packets of level (d, j): the space V = L(j·fib_d(−b)), its dimension j·d², the interpolation
     divisor, and the interpolation isomorphism with its columns.
   - Transfers T_A and center_P, with their laws and invertibility.
   - The change of poles (a deg D-thin difference) and patches.
   - The overlap matrix and the overflow bound.
   - G1, interpolation on a function field of genus one (new 1.1(g)).
2. **Layer 2, local bounds and localisation (filed §§2–3, ids 2.2, 2.3).**
   - 2.2: dual kernels; the peeling bound for columns; budgets and their discs; the reciprocal and
     localisation bounds; column bounds (M^j)^300 and (M^j)^600; scaled charts and transfer bounds;
     gains and Leaf(d, j, k).
   - 2.3: grid covers, nets and a padded decomposition of a sample; the clustering criterion; cleared
     tests and their displacement; focus data and the approximation; the numerics at large
     parameters; the clustering and localisation of the cleared test.
3. **Layer 3, integral interpolation and tracks at finite places (filed §4, id 3.4).**
   - Integral interpolation, with G2 and G3 as new items 3.4(a)(iv)–(v).
   - Clean functions and dials, and Newton interpolation on a dial.
   - K-arcs, the readings along a path, and their existence.
   - Records, tracks and avoidance of the pole places.
   - Pair tracks at the arena's prime, and tracks over right cosets of inertia (the ram track).
4. **A closing subsection, "Relation to the manuscript"** (C2). It collects the filed "M2" lines of
   §§1–4 and the filed "Not in this part" note, without § ids for Part II (C4(d)).

**Headlines.** The roadmap's one headline is Part II §5, as filed. This part has none of its own. The
statements a reader takes away are 1.1(b) with G1, 1.1(d), 2.2(e), 2.3(f) and 3.4(g).

**Boundaries.**
- *Not here: the function field of a theta model and its tools.* FF(E), orders, divisors, fitting,
  L(D), fibre divisors, Green products, jets Jet_k(R), flat and thin matrices, readings, charts,
  Taylor readings, moving jets, discs, the maximum principle, Holds, charges and peeling are
  EllipticCurveEnvironmentsPartIV 1.1, 2.2, 2.3, 3.4 and 4.5 (the filed (F1)–(F5)). They are cited
  with those ids (C3) and never restated.
- *Not here: the torus, places, metrics and good primes.* These are EllipticCurveEnvironments 1.1,
  4.11; EllipticCurveEnvironmentsPartII 2.7, 4.14; and EllipticCurveEnvironmentsPartIII 1.1.
- *Not here: the parameters, points over subfields, arenas and pads.*
  - Parameters and E(K) are EllipticCurveTorsorPoints 1.1, 2.2.
  - Arenas, the gauge, b₁₅, hot primes, avoidance and "follows" are EllipticCurveTorsorPointsPartV
    1.1.
  - Pads (field isomorphisms ℂ → ℂ_p), their existence over a given ring map of a number field, and
    statements 2 and 3 of the place data are LocalDifferentsThroughEmbeddings 1.2(b) and 3.8.
- *Not here: Coord, LocParams and Localizes.* These are PreparationAtComplexPlaces 1.1(a), cited.
  The action data 1.1(c) and the matrix kit 1.1(h) appear only in the description of Part II's
  headline (C4(e)).
- *Not here: Part II's objects.* Fixtures, stamps, heights of one term, the caliber, the arch kit's
  tests, local paths with their row losses, the workshop and the matrix kit belong to Part II.
- *Not here: the abelian forms.* TorsionGridTransferMatrices I–V restate lean/OAI/NumberTheory/ShaAV
  (SF/Jets and MX), on ambient abelian varieties. Their Part IV applies this part's padding (2.3(a)(iii))
  coordinatewise, and their Parts I and IV cite 3.4(a), (e)–(g). They are consumers, not owners.
- *Not here: values of sections on a lifted torsion grid.* LiftedTorsionGridInterpolation (#46056,
  #46057; targets) restates RankCircuits/Crystal: sheets, mild functions, value filtrations with
  budgets, interpolation on deep discs as congruences of values, and Newton lifting of points. These
  are other objects in the same area. Its Part II §3(a) and this part's 3.4(b) isometry both come
  from EllipticCurveEnvironmentsPartII 4.14(d), which each cites (Risks).
- *Comparisons, never inputs:*
  - Hermite interpolation over a field: ArithmeticInterpolationDeterminants §1.1 (for 3.4(a)(ii) and
    3.4(c), as filed);
  - Hermite interpolation with ultrametric bounds under separation: IntegralIwasawaTheory §4.1c
    (`exists_hasseDeriv_eval_eq_ite`), in place of the never-cite roadmap (C4(a));
  - M2's Lemma 24.3 and Definitions 24.1, 24.4, 24.6 (closing subsection).

**Consolidation.** Every open target and design on the board was compared by object (report,
"Overlap"). None of them plans Taylor packets with poles of nonzero Abel sum, transfers, padded
labels on torsion grids, cleared tests, dials or tracks:
- EllipticCurveEnvironmentsPartIV (DESIGN #46453) is a supplier;
- Part II (#45533) and TorsionGridTransferMatrices I and IV (#45534, #45537) are consumers;
- PreparationAtComplexPlaces (DESIGN #45826) is a supplier of the localisation predicate;
- LiftedTorsionGridInterpolation (#46056–#46057), SimultaneousTranslatedFlags I–IV, AbelianTorsorPoints
  I and SmallSectionsOnAmbientAbelianVarieties II share the words "torsion grid", "packet" or "jet"
  for other objects, from other files.

So there is no merge and no duplicate.

## Corrections and conventions (binding on the design)

- **C1, section ids.**
  - Keep the filed numbering, with the filed § number as the minor id: Layer 1 = 1.1 (§1);
    Layer 2 = 2.2 (§2) and 2.3 (§3); Layer 3 = 3.4 (§4).
  - Clause letters and roman items stay as filed. The Conventions say once that "§n(x)(y)" is
    clause (x), item (y) of the section whose minor id is n.
  - New clauses take the next free letter or item: G1 is 1.1(g); G2 is 3.4(a)(iv); G3 is 3.4(a)(v).
    Anything else new is a last clause or a Remark, never inserted between filed clauses.
  - If a check refuses ids that are not contiguous, use 1.1, 2.1–2.2 and 3.1 and give a table.
  - Consumers cite §§1(b), 1(c)(ii)–(v), 1(e), 1(f), 2(c), 2(f), 2(g), 3(a)(iii), 3(b), 3(c), 3(e),
    3(f), 4(a), 4(a)(i)–(ii), 4(b), 4(d), 4(e), 4(e)(i), (ii), (v), (vi), 4(f), 4(g) and 4(g)(ii)
    (Consumers). No filed id, clause letter or item may move.
  - The filed preamble keeps its two parts: (F1)–(F5) taken from EllipticCurveEnvironmentsPartIV,
    and the Coord/LocParams/Localizes paragraph taken from PreparationAtComplexPlaces. Both go to
    the Conventions.
- **C2, citations of the sources.**
  - M2 is OAI26TSF, cited by printed number and page. The report checked each against the PDF, and
    the printed pages equal the page positions:
    - Definition 24.1 (p. 536); Lemma 24.3 (p. 537); Definition 24.4 (p. 538); Lemma 24.5 (p. 539);
    - Definition 24.6 (p. 540); Theorem 24.12 (p. 543); Lemma 24.14 (p. 545);
    - §25.3, displays (25.6)–(25.8) (pp. 550–553);
    - Lemma 26.8 (p. 569), and the pole change in its proof ("Changing the pole at level d = D",
      p. 570).
  - The filing's "l.NNNNN" are lines of an extraction of the text. Never cite them.
  - The formal library is OAI26lib (lean/OAI/NumberTheory/ShaFiniteness/Jets at commit 25d68c0),
    cited by path and declaration name and never by line.
    - Every filed "File.lean:N" names the declaration the filing gives beside it. All 66 numbered
      locators and all 123 unnumbered names were checked against the files (report). 122 of the
      names are declarations inside the filed line range. The other, "Based" in Transfer, is the
      namespace holding Based.function, Based.center and Based.transfer.
    - The cited support files resolve as follows: Copy.lean:79 is extendFinite;
      Green/World.lean:28 is place_surjective; RankCircuits/Place/Uniformizer.lean:100 is
      Unram.le_inv_p; and RankCircuits/EC/Extend.lean:34 and :80 are mk_Cp and extend_pair_Cp.
      They appear in Remarks only. Their statements are owned by the suppliers of C4(b)–(c).
  - Lean names in `Suggested.lean` avoid the collection's names (Packet, Read, FF, Disk, Holds,
    Track, Dial and so on). They reuse the names of supplier `Suggested` modules where those exist.
- **C3, supplier ids.** Cite each board supplier by the ids its triage file or design adopts. Every
  filed citation maps as follows; if a supplier design renumbers, follow it.

  | Filed | Cite as |
  | --- | --- |
  | EllipticCurveEnvironments §1(a), (b); §11(a)–(c) | 1.1(a), (b); 4.11(a)–(c) (accepted design) |
  | EllipticCurveEnvironmentsPartII §7, §7(a)–(c); §14, §14(b)–(e) | 2.7(a)–(c); 4.14(b)–(e) |
  | EllipticCurveEnvironmentsPartIII §1(d), (e) | 1.1(d), (e) |
  | EllipticCurveEnvironmentsPartIV §1(a)–(c); §2(a)–(d), (f); §3(a), (c), (d); §4(a)–(d); §5(a), (c)–(g) | 1.1(a)–(c); 2.2(a)–(d), (f); 2.3(a), (c), (d); 3.4(a)–(d); 4.5(a), (c)–(g) |
  | EllipticCurveTorsorPoints §1; §2 | 1.1; 2.2 |
  | EllipticCurveTorsorPointsPartV §1, §1(c) | 1.1, 1.1(c) |
  | LocalDifferentsThroughEmbeddings §8(b)2, item 3 | 3.8, statement 2 (the notion "inertial"); 3.8(g), statement 3 (C4(c)) |
  | PreparationAtComplexPlaces §1(a); §1(c), (h) | 1.1(a); 1.1(c), (h) (prose only, C4(e)) |

- **C4, filed citations that change.**
  - (a) *A never-cite roadmap.*
    - The "Known result applied" line of §4(a) compares with LinearFormsInLogarithms §8.5. That name
      is on the worker's never-cite list, and the full gate refuses any mention of it, in prose too.
    - Write the comparison against IntegralIwasawaTheory §4.1c (`exists_hasseDeriv_eval_eq_ite`) on
      main instead. It states the same thing: Hermite interpolation with ultrametric coefficient
      bounds, for nodes separated by ϱ in the closed unit disc. Keep the filed point that 3.4(a)(ii)
      needs no separation.
  - (b) *Extending a ring map of a number field to a pad (§4(g), "Still").*
    - The filing cites "DeligneWeightsAndPurity §0.5, items (v)–(vi) of GlobalAndLocalRegisters §1".
      This is stale. GlobalAndLocalRegisters 1.1 (open PR #9167) is now on levels of cardinality,
      and the items moved to DeligneWeightsAndPurity §0.20 in the same pull request. §0.5 on main has
      only (i)–(iv), with ℚ_ℓ and ℚ̄_ℓ in place of ℂ_p.
    - The fact used is that every ring map v : K → ℂ_p of a number field K ⊆ ℂ is the restriction of
      a field isomorphism ℂ → ℂ_p. That is LocalDifferentsThroughEmbeddings 1.2(b) ("pads onto
      p-adic embeddings"), whose route is Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`
      with #ℂ_p = 𝔠.
    - Cite LocalDifferentsThroughEmbeddings 1.2(b) and name the declaration. DeligneWeightsAndPurity
      and GlobalAndLocalRegisters leave the Needs lines and the suppliers.
  - (c) *The 1/p bound at an unramified prime (§4(f)).*
    - The filing cites "item 3 of the class of place data (LocalDifferentsThroughEmbeddings §8(b))",
      which is a field of a class. Its own status line requires that no statement take a class
      argument.
    - That roadmap's triage (its G1) makes the nine statements theorems, 3.8(g), with no class.
      Statement 3 there is: for K Galois with Unram(K, p), v : K → ℂ_p and |v(x)| < 1, |v(x)| ≤ 1/p.
      Its route is Tau Ceti `RingHom.norm_pow_localDegree`.
    - Cite 3.8(g), statement 3. The notion "inertial at v" of the Conventions is statement 2's
      (3.8). Cite it as a definition in the Notation.
  - (d) *Part II is a consumer.*
    - The filed Scope, §4(f) ("the loss of rows is Part II §3(d)") and the closing note name Part II
      by section. The section-edge reader takes a roadmap named in a Scope or Needs sentence for a
      supplier.
    - Name Part II only under "Downstream consumers", in the planned wording ("Part II plans …").
      In §4(f), write that a later part of the roadmap states the loss of rows, without a § id.
    - The description of the roadmap's two parts and of its headline stays in words.
  - (e) *PreparationAtComplexPlaces 1.1(c), (h)* (action data, matrix kit) appear only in the
    description of Part II's headline. They are not Needs of this part. Its 1.1(a) (Coord, LocParams,
    Localizes) is a real input of 2.3(c)–(f).
- **C5, carriers (principle 3, no new ids).**
  - 1.1(a)–(d) and (f) use only FF, divisors and readings. State them at the carrier of
    EllipticCurveEnvironmentsPartIV's G1 (every theta data). The filed statements are the instance
    at the theta data of E.
  - The K-based clauses need a theta model (its action of the automorphisms of ℂ): the last sentence
    of 1.1(b), 1.1(c)(vi), 1.1(e), and the K-based sentence of 1.1(f).
  - 2.2–2.3 and 3.4 need a metrized theta model (places, δ_w, s_w).
  - 3.4(a)(i) holds for the valuation ring of every non-archimedean absolute value on a field. A
    Remark says so; the filed form stays.
- **C6, names kept for consumers, and homonyms.**
  - The family's names stay, each defined once in the Notation:
    - polys(R), ball(e), slice(K, e) beside R[X], O_e and O_(K,e), as filed in §4(a);
      TorsionGridTransferMatrices I cites them as "EllipticJetMatrixKits §4(a)";
    - "inertia circle" for I_v·τ (cited by TorsionGridTransferMatrices I and IV);
    - Coord, Leaf, budget, sharp, mMax, dial, clean, K-arc, along, change, record, track, needed,
      avoid, pairNode, rowVar, node and still, which Part II's Conventions cite by these names.
  - Homonyms to keep apart in the Conventions:
    - *place*: a place w of ℂ, versus a place of a function field in G1 (write "place of F");
    - *D*: a divisor, the scale D = P^B of a parameter, and a disc (write "the disc D" or 𝒟);
    - *b*: the point of a packet, versus the radius b of a focus;
    - *s*: the slack s_w, an automorphism s of ℂ, a finite set or multiset of nodes, and s(t) in
      §3(f)'s route;
    - *R*: a ring, versus the radius of the localisation parameters;
    - *e*: an automorphism of ℂ, or a pad;
    - *test*: the cleared test of 2.3(c), versus the torsion and formal tests of
      PreparationAtComplexPlaces;
    - *budget*: 2.2(c), versus the budgets of LiftedTorsionGridInterpolation;
    - *packet*: this part's, versus the packets of AbelianTorsorPoints I and of M2's Definition 24.1
      (closing subsection);
    - *j*: the jet order, versus the j-scale of PreparationAtComplexPlaces 1.1(c).
- **C7, direction of supply.**
  - Suppliers come earlier in the merge order:
    - EllipticCurveEnvironments I–IV;
    - EllipticCurveTorsorPoints and its Part V;
    - LocalDifferentsThroughEmbeddings;
    - PreparationAtComplexPlaces;
    - and the roadmaps on main under Suppliers.
  - `merge-order/ORDER.txt` (also at the board's origin/main) lists only EllipticCurveEnvironments
    (line 93) of these. The design job places this part after all of them. None of them cites this
    part: their issue texts and triage files were searched (report).
  - Consumers come later: Part II, TorsionGridTransferMatrices I and IV.
- **C8, statuses, as filed.**
  - 1.1: T1 given (F2)–(F4). 2.2(a), (c), (f), (g): T1. 2.2(b), (d), (e): T2.
  - 2.3(a)–(c), (e), (f): T1. 2.3(d): T2.
  - 3.4(a), (c)–(f): T1. 3.4(b): T2 (the tail bound; its other clauses are T1). 3.4(g): T2.
  - G1–G3: T1, argued here.
  - The report re-derived these filed computations: the Abel sums of 1.1(b), (e); the radii and the
    count of 2.3(a)(iii); the numerics of 2.3(e); the constructions of 3.4(a), (f).
- **C9, the acceptance test (`Suggested.lean`).**
  - Headlines, each with `sorry`, all statable at the pins without supplier modules:
    - G1 (1.1(g)), in Tau Ceti's function-field vocabulary;
    - G2 (3.4(a)(iv)), with Mathlib `Lagrange.interpolate`, `Subring` and `Subfield`;
    - G3 (3.4(a)(v));
    - 2.3(a)(iii), the padded decomposition, on T² = `UnitAddCircle × UnitAddCircle` with its grids
      as simple local definitions (EllipticCurveEnvironments has no `Suggested` module yet);
    - 2.3(b)(ii), the clustering criterion, with Mathlib `Matrix.rank`.
  - 1.1(b) and 1.1(c)(v) are added when EllipticCurveEnvironmentsPartIV's `Suggested` module defines
    FF and readings: import it and define nothing of it again. Otherwise they stay in the README.
  - No sorry'd data and no `set_option`. Import the Mathlib and Tau Ceti modules used, not all of
    Mathlib.

## Final targets

Each target is as filed (the whole statement is in `filed.md`, at the filed §), with the
declarations of C2. The Lean's are lean/OAI/NumberTheory/ShaFiniteness/Jets.

**Layer 1 (filed §1).**

- **1.1.** Fix d ≥ 1 and j ∈ ℕ.
  - (a) Observation arrays obs_A f and multiplication matrices mult_A f on Coord(d, j), with
    #Coord(d, j) = j·d². Their additivity, multiplicativity and invertibility on the grid, and their
    reading at here_P and under transport.
  - (b) A packet of level (d, j) is a point b with (j·d)·b ≠ 0.
    - V = L(j·fib_d(−b)) has dimension j·d².
    - **The interpolation isomorphism (headline of the layer):** f ↦ input f is a bijection
      V → ℂ^Coord(d, j). Its columns satisfy the jet, vanishing, centre and translation laws.
    - Columns of a K-based packet are K-based.
  - (c) Transfers T_A and center_P, with (i)–(vi): the action on inputs, constant and post-composed
    readings, center_t on the grid, the slide identity, invertibility at a safe point (also over
    Jet_k(ℂ)), and K-basedness.
  - (d) Change of poles: T_A(H) − mult_A(r⁻¹)·T_A(G)·mult_(const_0,R)(r) is deg D-thin.
  - (e) Patches: existence for c of order 15, and the ((j/a)·d²)-thin comparison.
  - (f) Overlap and overflow: the depth bounds j + a ≤ i + b and i′ + a ≤ i + b on the flats.
  - **(g) G1, interpolation in genus one (new, principle 3).**
    - Statement. Let k be a field and F/k a function field of genus one in which k is integrally
      closed (the hypotheses of Tau Ceti `TauCeti.Divisor.dim_eq_degree_of_genus_eq_one`). Let D and
      Z be divisors of F/k with Z ≥ 0, deg Z = deg D > 0, and D(P) = 0 at every place P with
      Z(P) > 0.
    - Then the k-linear map from L(D) (`TauCeti.riemannRochSpace`) to ∏_(Z(P)>0) 𝒪_P/𝔪_P^(Z(P)),
      sending f to its classes, is bijective if and only if D − Z is not principal.
    - When F is the function field of an elliptic curve W over k and D − Z is supported on places of
      degree one, "not principal" reads: the sum of D − Z in W(k) is not 0 (Tau Ceti
      `WeierstrassCurve.Affine.divisorSum_eq_zero_iff`, `pointEquivDegreeOnePlace`).
    - Route. f ∈ L(D) lies in 𝒪_P where Z(P) > 0, as D(P) = 0. Its classes vanish exactly when
      f ∈ L(D − Z). D − Z has degree 0, so L(D − Z) ≠ 0 exactly when D − Z is principal (Tau Ceti
      `TauCeti.riemannRochSpace_ne_bot_iff_exists_principal_eq_of_degree_eq_zero`). Both sides have
      dimension deg D: L(D) by genus one, and the product as Σ Z(P)·deg P. So injective gives
      bijective (Mathlib `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`).
    - Instance (Remark). Through the bridge EllipticCurveEnvironmentsPartIV 2.2(g) (B1)–(B2), take
      F = ℂ(W_E), D = j·fib_d(−b) and Z = j·Σ_(t∈G_d)[t]. The Taylor reading in the standard chart
      identifies 𝒪_t/𝔪_t^j with Jet_j(ℂ) (3.4(b) there), and the sum of D − Z is −α ≠ 0. So the
      bijectivity of 1.1(b) is this case. The filed route of 1.1(b), inside FF(E), stays.
    - Status T1, argued here.

**Layer 2 (filed §§2–3).**

- **2.2.** At one place w, for a packet H = b and a point P:
  - (a) dual kernels (existence, with the order statements);
  - (b) the peeling bound |column(0, n)(P)|·|coeff_P g| ≤ B·(s^40/r)^j, T2;
  - (c) budgets M and their discs of radius M^(−32);
  - (d) the reciprocal bound c ≤ |coeff_P g|·(M^j)^20 and the localisation bound c·(M^j)^56, T2;
  - **(e) column bounds:** |column_i(P)| ≤ (M^j)^300, and the budget disc holds column_i with
    (M^j)^600, T2;
  - (f) scaled charts, and the transfer bounds (M^650)^j·(M^46·|m|)^i;
  - (g) gains, Leaf(d, j, k) of size j·d²·k, and the bounds on obs and on flat(mult).
- **2.3.**
  - (a) Grid covers, nets with #G_d ≤ 4/R², and **the padded decomposition**:
    - (iii) label : G_d → G_d moving points by at most R;
    - #bad ≤ (ε/2)·#ι;
    - labels agree within buffer(ε, R) = ε·R/10^6 off bad.
  - (b) Clustered matrices; (i) R ≥ 1; **(ii) the local-to-global clustering criterion.**
  - (c) Cleared tests test_(P,m,k) = m^j·flat(T_A), and their displacement of rank ≤ deg D·k.
  - (d) Focus data and the approximation of rank ≤ 2n·k with error(m, j, k, n, j·d²·k, C), T2.
  - (e) Numerics: under the localisation parameters (PreparationAtComplexPlaces 1.1(a)), R ≤ 1,
    d ≤ D, j > 0, m ≤ mMax(u) and s^1000 ≤ L, some n satisfies the rank and error bounds.
  - **(f) The clustering of e(test) and the localisation theorem:** A localizes with
    point = (i ↦ (a i)₁), translation P and (ε, τ, R).

**Layer 3 (filed §4).** Fix p, a pad e : ℂ → ℂ_p, w = w_e and K ∈ Amb.

- **3.4.**
  - (a) Integral interpolation: (i) |f(b) − f(a)| ≤ |b − a| on the unit ball; (ii) descent of
    interpolants to O_(K,e)[X]; (iii) a perturbation with nonzero derivatives at the nodes.
    - **(iv) G2, the integral Lagrange interpolant (new, principle 3).**
      - Statement. Let L be a field, O ⊆ L a subring, K ⊆ L a subfield, s ⊆ O ∩ K finite and
        f ∈ O[X] with f(a) ∈ K for every a ∈ s. Then the Lagrange interpolant of f on s (Mathlib
        `Lagrange.interpolate`, the unique polynomial of degree < #s agreeing with f on s) has all
        its coefficients in O ∩ K.
      - Route. The filed induction of (ii), with the degree tracked: g = f(a) + (X − a)·g₁ has
        degree < #s. Then apply uniqueness (Mathlib `Lagrange.eq_interpolate_of_eval_eq`). The
        induction uses only that K is a field and that O is a ring containing the nodes, which is
        all the Lean's interpolate uses.
      - (ii) is the instance L = ℂ, O = O_e, K ∈ Amb, O ∩ K = O_(K,e). Its g may be taken of degree
        < #s.
      - T1.
    - **(v) G3, the derivative perturbation over every integral domain (new).**
      - Statement. For an integral domain R, a finite s ⊆ R and f ∈ R[X], some g ∈ R[X] has
        g(a) = f(a) and g′(a) ≠ 0 for every a ∈ s.
      - Route. Put P = ∏_(a∈s)(X − a); then P′(a) ≠ 0 at each node.
        - R infinite: g = f + c·P with c ∈ R. Each node excludes at most one c, as in the filed
          route, which takes c ∈ ℕ.
        - R finite: R is a field (Mathlib `Finite.isField_of_domain`). Take g = f + h·P, with h the
          Lagrange interpolant of values h(a) ≠ −f′(a)/P′(a).
      - (iii) is the instance R ⊆ ℂ. T1.
  - (b) Clean functions, dials, the isometry |coord(P) − coord(Q)| = ρ_w(P − Q), charts, tails,
    Lipschitz and units. T2 for the tail bound, T1 otherwise.
  - (c) Newton interpolation on a dial by g ∈ O_(K,e)[X], with its three consequences.
  - (d) K-arcs, along(P, a, k), change(L, k), and existence of a path with prescribed truncation.
  - (e) Records and tracks (i)–(iv), and avoidance (v)–(vi).
  - (f) Pair tracks at the arena's prime, with nodes (X, X + p).
  - **(g) Tracks over right cosets of inertia (the ram track):** (i), (ii), the laws of h(σ) and
    node(σ), and the ram track theorem for z still or following at (v, τ). T2.

**Closing subsection "Relation to the manuscript"** (not a target): the filed M2 lines of §§1–4 in the
design's own words, with the C2 locators. Part II is named without § ids (C4(d)).

## Suppliers

On main (each section opened at the content checkout, report):
- **ArithmeticInterpolationDeterminants** §1.1 (the Hermite jet map over a field, with coefficients
  in K for K-valued data): the comparison of 3.4(a)(ii) and 3.4(c), as filed.
- **IntegralIwasawaTheory** §4.1c (`exists_hasseDeriv_eval_eq_ite`): a comparison for 3.4(a), in
  place of the never-cite roadmap (C4(a)).
- **AlgebraicCurves** §5.1 (ℓ(D) = deg D in genus one, through Tau Ceti): the setting of G1. Name it
  in G1's Needs together with the Tau Ceti declarations.

On the board (they must precede this part; ids per C3):
- **EllipticCurveEnvironments** (Part I, design accepted, ORDER line 93):
  - 1.1(a), (b): the norm of T² attained by a lift; grids, #G_n = n², and n·|P| ≥ 1 on G_n;
  - 4.11(a)–(c): places, good primes, metrized theta models.
- **EllipticCurveEnvironmentsPartII** (DESIGN #43332): 2.7(a)–(c), the laws of ρ_w at every place,
  the ultrametric law over primes, and the slope, distance and discriminant clauses; 4.14(b)–(e),
  standard places and the slack s_w, δ_w against ρ_w and max(1, |x|), the chord identity, and the
  bounds for x and the slope.
- **EllipticCurveEnvironmentsPartIII** (DESIGN #43328): 1.1(d) (ρ_w(nP) = |n|_w·ρ_w(P) when
  ρ_w(P)⁴ < |n|_w) and 1.1(e) (ρ_w = 1 on G_n ∖ 0 when |n|_w = 1).
- **EllipticCurveEnvironmentsPartIV** (DESIGN #46453): (F1)–(F5) = 1.1(a)–(c), 2.2(a)–(d), (f),
  2.3(a), (c), (d), 3.4(a)–(d), 4.5(a), (c)–(g); also 2.2(g) for G1's Remark.
- **EllipticCurveTorsorPoints** (DESIGN #43338): 1.1 (the parameter u, L, D = P^B) and 2.2 (E(K)).
- **EllipticCurveTorsorPointsPartV** (DESIGN #43348): 1.1, with 1.1(c) "follows" (arenas, the
  gauge, b₁₅, hot primes, avoidance).
- **LocalDifferentsThroughEmbeddings** (DESIGN #43302):
  - 1.2(b), pads onto p-adic embeddings (C4(b));
  - 3.8, statement 2 (the notion "inertial");
  - 3.8(g), statement 3 (C4(c)).
- **PreparationAtComplexPlaces** (DESIGN #45826): 1.1(a), Coord, LocParams and Localizes, for
  2.3(c)–(f).

Mathlib and Tau Ceti (pinned; every name was found, report):
- Mathlib:
  - `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`, `Polynomial.sub_dvd_eval_sub`,
    `Polynomial.liftsRing`;
  - `Valuation.mem_valuationSubring_iff`,
    `IsDedekindDomain.HeightOneSpectrum.valuationSubringAtPrime_eq_valuationSubring`,
    `ValuationSubring.eq_of_le_of_ne_top`, `ValuationSubring.inertiaSubgroup`;
  - `mem_rightCoset_iff`, `Matrix.rank`;
  - for G2 and G3: `Lagrange.interpolate`, `Lagrange.eq_interpolate_of_eval_eq` and
    `Finite.isField_of_domain`.
- Tau Ceti:
  - `Matrix.rank_add_le`, `Matrix.rank_map`;
  - `RingHom.padicPrime`, `RingHom.norm_apply_le_norm_apply_iff`, `RingHom.norm_pow_localDegree`;
  - `TauCeti.IsAlgClosed.exists_ringEquiv_extend`;
  - for G1: `TauCeti.riemannRochSpace`, `TauCeti.riemannRochSpace_ne_bot_iff_exists_principal_eq_of_degree_eq_zero`,
    `TauCeti.Divisor.dim_eq_degree_of_genus_eq_one`, `WeierstrassCurve.Affine.divisorSum_eq_zero_iff`
    and `WeierstrassCurve.Affine.pointEquivDegreeOnePlace`.

Dropped from the filed suppliers (C4):
- LinearFormsInLogarithms (never cited);
- DeligneWeightsAndPurity §0.5 and GlobalAndLocalRegisters §1 (stale; the fact is
  LocalDifferentsThroughEmbeddings 1.2(b));
- EllipticJetMatrixKitsPartII (a consumer).

Additions requested of other roadmaps: none. The filing asks for none. G1–G3 are stated here, beside
the filed statements they generalise.

## Consumers

Census from the full issue texts (report). Each consumer cites this part by filed §:
- **EllipticJetMatrixKitsPartII** (#45533):
  - its Conventions take §1 (packets, α, clear, safe, slides, center_P, T_A), §2(c), §2(f), §2(g),
    §3(c), §3(e), §4(a), §4(b), §4(d), §4(e), §4(f) and §4(g);
  - its sections cite §1(b), §1(c)(ii)–(v), §1(e), §1(f), §2(f), §3(f), §4(a), §4(b), §4(d),
    §4(e)(i), (ii), (v), (vi), §4(f), §4(g) and §4(g)(ii).
- **TorsionGridTransferMatrices** Part I (#45534): §4(a) (polys, ball, slice), §4(e) (records),
  §4(e)–(g), §4(g) (the inertia circle, rowVar) and §4(g)(ii).
- **TorsionGridTransferMatrices** Part IV (#45537): §3(a)(iii) (the padding, applied
  coordinatewise), §3(b) (the rank facts), §4(a)(i)–(ii), §4(f) and §4(g), and §§3(a)–(b), 4(a),
  4(e)–(g) in its list.
- Through Part II's headline: SwitchActivationAndDetectionPartV (#45543), which cites Part II §§4(e)
  and 5, and the collection's proof for elliptic curves over ℚ (TateShafarevichFiniteness, the
  filing's "Why it matters").

## Sources

- **OAI26TSF** (M2): OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Read from the authors' repository openai/math at commit 25d68c0, paper.pdf; Apache-2.0,
    author-page, certified (manifest).
  - Locators of C2: Definitions 24.1, 24.4, 24.6; Lemmas 24.3, 24.5, 24.14; Theorem 24.12; §25.3
    with (25.6)–(25.8); Lemma 26.8 and its proof (pp. 536–553, 569–570).
  - Comparison only (the closing subsection and Remarks), never a route input.
- **OAI26lib**: the formal library, lean/OAI/NumberTheory/ShaFiniteness/Jets at commit 25d68c0;
  Apache-2.0, author-page, certified.
  - Keyed by Jets/Packet.lean. The 19 further restated files and the six support files of C2 were
    read through the service at the same commit.
  - Cited by path and declaration (C2). None contains `sorry` or an axiom.
- No book or paper is needed. The classical inputs come from the roadmaps and libraries cited, which
  carry their own sources. No text was missing, and no references request was written.

## Risks

- **Eight board suppliers without designs.** EllipticCurveEnvironments II–IV,
  EllipticCurveTorsorPoints I and V, LocalDifferentsThroughEmbeddings and
  PreparationAtComplexPlaces have triage files, not designs.
  - If their designs renumber, C3 follows them.
  - At package time, the section check treats a supplier that has neither a main copy nor a content
    pull request as unresolved on Needs lines, signed or bare. Cite such suppliers in the
    Dependencies and in prose by the rule then current.
- **The whole of Layer 1 rests on EllipticCurveEnvironmentsPartIV**, which is not yet designed.
  - If its design renames the collection's objects (FF, readings, Holds), this part follows its
    names.
  - Its 2.2(f) must be stated there (its C4). The routes of 1.1(b), (d), (e) and 2.2(a) use it.
- **The acceptance test.** Most statements need FF, readings, discs and metrized theta models from
  `Suggested` modules that do not exist yet. G1–G3, 2.3(a)(iii) and 2.3(b)(ii) are statable now
  (C9). If a supplier module lacks a notion, the design chooses headlines that avoid it rather than
  define it twice.
- **G1 needs one dimension count.** dim_k 𝒪_P/𝔪_P^n = n·deg P for a place P is used in G1's route,
  and the report found no Tau Ceti lemma stating it in that form. It follows from the valuation ring
  of P being a discrete valuation ring with residue field of degree deg P, and is written in the
  route (T1, argued here). If a reviewer holds that G1 belongs with AlgebraicCurves Layer 5, it can
  move there as an addition with the same route; this part then cites it.
- **A never-cite roadmap in the filed text** (C4(a)). If the README copies the filed "Known result"
  line of §4(a), the full gate refuses the package.
- **Stale filed citations** (C4(b), (c)). Copying "§0.5 with GlobalAndLocalRegisters §1" or "item 3 of
  the class" either cites a section that lacks the statement or brings in a class argument.
- **A near-duplicate in another target.** LiftedTorsionGridInterpolationPartII §3(a) (a target) and
  3.4(b) here both derive an isometry of the x-coordinate from EllipticCurveEnvironmentsPartII
  4.14(d). Each must cite 4.14(d) and not restate the chordal law. This part files first.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. The T2 routes
  name the Lean's steps, and their side inequalities are the Lean's tactic closures. The report
  records the spot checks that recomputed the filed inequalities.

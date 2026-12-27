Verdict: design
Name: SimultaneousTranslatedFlags
Base: none
Owner: none

# Simultaneous translated flags, Part I: spaces of functions up to a nowhere-zero factor, pencils of theta sections of degree two and their readings, tests on a job with a root of unity of large order, the descent of linear systems with disequations, and norms, heights and clearing on internal arrays

Filed as board issue #46270. The filed text (`packages/SimultaneousTranslatedFlags/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design to
the corrections and conventions C1–C10 and to the general targets G1–G3 below. The report
(`reports/TARGET-SimultaneousTranslatedFlags.md`) records the searches, the locator checks and the
clause-by-clause checks of the filed routes. The filed routes check out; no filed statement is false
as written.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | this roadmap | target #46270 |
| II | SimultaneousTranslatedFlagsPartII | target #46360, available; no triage file |
| III | SimultaneousTranslatedFlagsPartIII | target #46405, available; no triage file |
| IV | SimultaneousTranslatedFlagsPartIV | target #46449, available; no triage file |
| V | SimultaneousTranslatedFlagsPartV | target #46648, available; no triage file |
| VI | SimultaneousTranslatedFlagsPartVI | target #46808, available; no triage file |

**Why `design`.** This entry opens a new six-part roadmap and continues no existing one. Its objects
are new: containment of spaces of functions up to a nowhere-zero factor, base-point-free pencils of
degree two with their readings, tests on a job, the shift by a root of unity of order d^(256+ℓ), the
descent of a linear system with disequations, and the internal norms, closeness, heights and
clearing statements of §§10–14. It builds on the EllipticCurveEnvironments family, on
LocalDifferentsThroughEmbeddings and on the RestrictionSpacesOfStations family. It continues none of
them in its own direction. Parts II–VI are separate targets. Each is a consumer and should be
triaged `part-ii` on the part before it.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the 182 open roadmap pull requests and with the pinned Mathlib
and Tau Ceti. The report has the detail.
- *No other filing restates these 21 files* (RankCircuits/Spectral/{Codes, Monomials, Pencil,
  Series, Test, Weft, Basic, Inoculate, Drop, Blue, Descend, Fund}, Grid/{Norm, Real, KArray,
  KArray3, Adelic, ClearBlock}, Marker/Magnitude, HGridArray, HGridArray2). PointInsertionForFlagsPartVI
  restates Spectral/{Coupons, Stacks, Separate, Color, Price}. EllipticCurveEnvironmentsPartVII
  restates Spectral/{Spectrum, Fourier, Change, Kernel} and the Freeze files.
  EllipticCurveEnvironmentsPartVIII restates the Exterior files. Each of these cites this part by
  filed id and restates none of its files.
- *Sixteen open targets cite this part by filed id* (Consumers). None restates a clause of it.
- *Neighbours, not overlaps.*
  - EllipticCurveTorsorPointsPartIII 2.6 (design #43339) has a pencil statement for the level-m
    sections Sects(m, n) of a metrized theta model, from other files. 1.3(c) here concerns the theta
    sections S(d, z) of theta data. Both rest on the pencil trick of EllipticCurveEnvironmentsPartII
    1.5, which neither restates.
  - LiftedTorsionGridInterpolation 1.5 (design #47867) has pull-backs of budgeted filtrations with a
    common denominator. That is another object; its brief already calls this part a neighbour.
  - RestrictionSpacesOfStationsPartII 1.2(c) bounds price(scalar c) by home(c)/n for integral c.
    2.13(d) here bounds it for every x through the Weil height and the adelic cost.
  - SimultaneousVerticalRestriction 1.1–1.2 (target #46177, triaged) own bd(A) and P ⊗ 1_L with
    their sizes. 2.14 here proves only that clearing passes to them.
- *Libraries.*
  - Mathlib has the semiring of subspaces of an algebra with `Submodule.mapHom`, the Frobenius norm,
    Cramer's rule, lifting the exponent and the action of an arithmetic Frobenius on roots of unity.
  - Tau Ceti has the height of a determinant, the Schwartz–Zippel count, the injectivity of reduction
    on roots of unity and `Finset.exists_forall_dotProduct_ne_zero`, the existence in 1.8(d) without
    its bound.
  - Neither has containment up to a factor, the descent with disequations (A1) or anything internal.
  - DiophantineApproximationAndTranscendence §2.8 (main) has Siegel lemmas, that is, kernel vectors
    of bounded height, but no disequation.

## Corrections and conventions (binding)

- **C1 — ids.** Consumers cite this part by filed §k(x). Number the sections `L.k` with the filed
  number k as minor id and keep every clause letter:
  - Layer 1 = 1.1–1.9. Filed §1, the setting and notation, is section 1.1: it defines spaces on a set
    and their semiring, and ECE IX and PIF VI cite "§1".
  - Layer 2 = 2.10–2.14.
  - Filed §15 becomes the section "Relation to the manuscript" after Layer 2, as in
    EllipticCurveEnvironments.
  - The Conventions carry the table "filed §k(x) ↦ L.k(x)" once and say that "§n(x)" in the family's
    numbering is clause (x) of the section with minor id n.
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: G1 is 1.2(f) and 1.9(d); G2 is 1.6(g) and 1.6(h); G3 is 1.6(i), 1.7(h) and 2.13(e).
- **C2 — supplier ids.** The filed text cites its suppliers in the family's §k numbering. Translate
  each citation once, to the ids of the supplier's current README, design or brief (Suppliers table).
  Two filed citations do not resolve as written:
  - "PressureLawsAndTaggedPacketsPartIII §6, Known results (a)" is 3.6(a) at #8415 with its route
    item (a); there is no "Known results" heading.
  - "PressureLawsAndTaggedPacketsPartIII (Notation)" is the Conventions bullet *Frobenius elements*
    there.
- **C3 — one symbol, one meaning.** The filing reuses letters that its suppliers fix. The Conventions
  rename the clashes once and keep the suppliers' letters. Galois elements and some section letters
  clash:
  - Galois elements: write elements of Gal(K/ℚ) as h, as EllipticCurveEnvironments 4.13 does, never
    σ. σ is the theta function, and LocalDifferentsThroughEmbeddings writes σ ∈ Arch K.
  - The auxiliary torsion point is b_J (EllipticCurveEnvironments 4.13(c)), not b.
  - y(P) of filed §7(a), the reading of ζ(P + b_J), clashes with the coordinate y(P) of
    EllipticCurveEnvironments 2.5. δ(P) clashes with the metric δ_w of 4.11(c). Rename both; the
    Lean's names are bar, float and drop.
  - The gap g of a quadruple clashes with g = v(G) (2.13(d)), with g, h ∈ HGL (2.11) and with the
    automorphisms g of ℂ in EllipticCurveEnvironments. P_n, the set of pairs in 1.2(e), clashes with
    points P.

  Index sets clash with the job's letters:
  - The index sets D, N, J of 1.8–1.9 and the field C of 1.8(e) clash with the depth D = d^(256+ℓ),
    the full level N, the job J and the constant C ≥ 100 of the base. Rename the index sets and the
    field in Layer 1.
  - The multiplier k of 1.2(b) and 1.9(a) clashes with the level k of a job. It is renamed under C4.
  - Layer 2 may use k for an internal station field, as RestrictionSpacesOfStations does, and I, J
    for internal types.
  - d is the degree of S(d, z) in 1.3–1.4 and ℓ^k from 1.5 on, as in EllipticCurveEnvironments; say
    so.

  Two words are used in two senses:
  - "Clear at level t" (EllipticCurveEnvironmentsPartIII 2.5) and "b clears A at r"
    (RestrictionSpacesOfStations 1.2(a)).
  - "Reads": a pencil that reads u at x (1.4(d)), and the reading map ℂ → K.

  Keep the filed words "cell", "fresh", "pencil" and "test", which consumers use, with one
  Conventions sentence each:
  - "cell" is not a cell of RestrictionSpacesOfStations 1.6;
  - "fresh" is not a fresh coordinate of HyperfiniteLengthCategories 1.2;
  - "pencil" is not the pencil trick, which is EllipticCurveEnvironmentsPartII 1.5;
  - a test on a job is not a test prime.
- **C4 — "multiplier".** The filed relation U ⊑ V calls k a *multiplier*. EllipticCurveEnvironments
  2.5 already defines "multiplier of degree d" and the lattice multiplier μ(l, x), and 1.4(c) here
  uses both senses in one route. Call k a *nowhere-zero factor* (or another word that is not
  "multiplier") and the relation *containment up to a factor*. Keep the symbol ⊑.
- **C5 — the class of place data.**
  - It is LocalDifferentsThroughEmbeddings 3.8(b), statements 1–9 at #9539. The filed routes use
    statement 4 (Frob_v is a Frobenius at v) and statement 6 (|v(Frob_v x)| = |v(x)|), and 3.8(e)
    for numerators and denominators.
  - Keep the filed items 1.6(d)–(f), 1.7(c), the second statements of 1.7(e)–(f) and of 2.13(a), and
    2.13(d) "given the class", as filed. PartIV cites 2.13(d) in that form.
  - LocalDifferentsThroughEmbeddings 3.8(g) proves the class (`placeAPI`), and 3.8(h) proves the
    numerator–denominator statement without it. G3 records the unconditional forms as new clauses.
    No statement may discharge the hypothesis silently.
  - The collection's instance is OAI26lib Place/Complete (placeAPI), and the Remark of 3.8 says
    which roadmaps supply which statement.
- **C6 — locators.**
  - The manuscript (OAI26BSD) is cited by printed number and page: Definitions 3.17–3.18 and Lemma
    3.19 (p. 38, proof to p. 40), Definition 3.20 (p. 40), Theorem 4.16 (p. 125), Definition 4.26
    (p. 134), and the unnumbered rule on solvable linear systems after it (p. 135).
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap.
    Cite OAI26lib by folder, file and declaration name in plain type (`pull`, `Below`, `cell`,
    `Pencil`, `pow_space`, `pairs`, `Reads.cover`, `Weft`, `basic`, `inocDepth`, `lower_inoculated`,
    `drop`, `basic_blue`, `descend`, `ReadsWith`, `Mild`, `HardNear`, `NF.weil`,
    `price_scalar_le_weil`, `clear_bundle`, …), as EllipticCurveEnvironments does.
- **C7 — the comparison in "Why it matters".** That paragraph compares 1.8 with three roadmaps. One
  of them is on the board's never-cite list (`dropped-names.txt`), and the gate refuses any mention
  of it in the README or in Suggested.lean. Drop that comparison. Keep NilpotentLieHeightsAndFiltrations
  §1.1 (Cramer bounds for integer matrices) and DiophantineApproximationAndTranscendence §2.8 (Siegel
  lemmas, kernel bases) as comparisons, and add Tau Ceti `Finset.exists_forall_dotProduct_ne_zero`
  beside 1.8(d).
- **C8 — the addition A1 and its fallback.** The descent with the sharp bound
  log(n!) + n(n − 1)H + n·log m is recorded as an addition to DiophantineApproximationAndTranscendence
  §2.8 (Suppliers). 1.8(e) keeps the filed bound n²(H + log m + 1) and derives it from A1. If the
  addition is refused, state A1 here as 1.8(f), with the filed route.
- **C9 — boundaries in the Summary.** Say what this part does not state:
  - frames, flags and every clause of M1 Theorem 4.16 (Parts II–VI);
  - the theta sections, their dimensions and the pencil trick (EllipticCurveEnvironments I–II);
  - localisation with a rank (EllipticCurveEnvironmentsPartVII 3.3(b));
  - the class of place data (LocalDifferentsThroughEmbeddings 3.8);
  - bd(A) and P ⊗ 1_L with their sizes (SimultaneousVerticalRestriction 1.1–1.2);
  - the internal calculus (HyperfiniteLengthCategories I–II, NonstandardExtensionsAndTransfer);
  - rowHt, rowPrice and price (RestrictionSpacesOfStations I–II).
- **C10 — the comparison with the manuscript.** Filed §15 checks out against M1 (report). It stays a
  comparison in the author's words, with the locators of C6 and no status. The A and A′ of Lemma
  3.19 are compared with the primary quadruple of 1.5(f): the same zeros 3b_J and −b_J, and two
  simple poles at 4b_J and −2b_J in place of a double pole at b_J. Its item (4) says that ω and the
  shifted ζ-value of 1.6–1.7 have no counterpart there, and that stays.

## Scope

**What this part owns.** Two layers that use nothing of each other, as filed.

1. *Layer 1, spectral tests on torsion grids and descent* (1.1–1.9). Inside the layer the
   dependencies force this order: 1.4 needs 1.2–1.3, 1.5 needs 1.3–1.4, 1.7 needs 1.5–1.6, and 1.9
   needs 1.2 and 1.8. 1.6 and 1.8 need only suppliers. Keep the filed order (C1).
   - 1.1: the setting. Spaces on a set and their semiring; the conventions 0⁻¹ = 0 and log 0 = 0;
     the notation taken from each supplier.
   - 1.2: pullbacks, containment up to a factor, cells, spans of families, and powers of cells.
   - 1.3: pencils of degree two, flips and ratios; spans; products with S(d, w); the two product
     headlines; S(0, 0) = 1; sections nonzero on a finite family.
   - 1.4: images of evaluation R(d, z; x) and readings by pencils, with the two headlines.
   - 1.5: tests on a job, two-way bounded tests, fresh labels, quadruples of labels and their tests,
     the primary quadruple and the two basic tests, with localisation of rank 4.
   - 1.6: the ℓ-adic bound, ω of order d^(256+ℓ), separation of roots of unity, Frobenius on roots of
     unity, and the headline shift lemma.
   - 1.7: the shifted ζ-value, its clearness and its absolute values, with the two-way bound of the
     basic tests.
   - 1.8: covers of products and of determinants, the height of a determinant, small integer points
     off finitely many hyperplanes, and the headline descent.
   - 1.9: families read with given denominators and numerators, and the headline on their
     coefficients of bounded height.
2. *Layer 2, norms, heights and clearing on internal arrays* (2.10–2.14).
   - 2.10: Euclidean and Frobenius norms and their transfers.
   - 2.11: moderate elements of HGL and closeness.
   - 2.12: pointwise operations on internal arrays with values in K_k and G_n.
   - 2.13: the internal Weil height weil(x), adelic(k), and the price of a scalar matrix.
   - 2.14: clearing passes to block-diagonal matrices and Kronecker products with an identity,
     standard and internal.

**What it does not own** (C9). Everything the filed "Owned elsewhere" paragraph lists, with the ids of
the Suppliers table.

**Additions to suppliers.** One, A1 to DiophantineApproximationAndTranscendence §2.8 (Suppliers,
C8). I checked every other object the routes take from a supplier: each is stated where the filed
text cites it (report).

## Final targets

Notation is the filed text's after C3–C4. E is an environment, J = (k, b_J) a job of E, d = ℓ^k,
K = S_k with ι: K → ℂ, D = d^(256+ℓ), and G_d is the grid of d-torsion (EllipticCurveEnvironments
1.1(b), 4.13(c)).

1. **Products of pencils** (filed §3(d), (f), item 1.3(d), (f); headline). Let T be theta data
   (EllipticCurveEnvironments 2.5). A pencil of T is a label z ∈ ℝ² with den, num ∈ S(2, z) and no
   common zero. Let p and q be pencils with [z_q] ≠ [z_p] and let k ∈ ℕ. Then, in the semiring of
   subspaces of the functions ℝ² → ℂ:
   - S(2, z_p)^k·S(2, z_q) = S(2k + 2, k·z_p + z_q);
   - (S(2, z_p)·S(2, z_q))^k = S(4k, k·(z_p + z_q)).

   Status: T1. Locator: OAI26lib Spectral/Pencil (pow_space, pairs).
2. **Readings cover the images of evaluation** (filed §4(e), (f), item 1.4(e), (f); headline). Let x
   be a family X → ℝ². Let p read u at x and q read v at x, that is den_p(x_i) ≠ 0 and
   num_p(x_i) = den_p(x_i)·u_i for every i, and likewise for q, v. Assume [z_q] ≠ [z_p] and k ∈ ℕ.
   - If X is finite, d ≤ 2k and z ∈ ℝ², then R(d, z; x) ⊑ cell(u)^k·cell(v).
   - Without finiteness, R(4k, k·(z_p + z_q); x) ⊑ (cell(u)·cell(v))^k.

   Status: T1. Locator: Spectral/Series (Reads.cover, Reads.pairs).
3. **The shift by a root of unity of large order** (filed §6(e), (f), item 1.6(e), (f); headline). Let
   ω ∈ K be the primitive D-th root of unity read from exp(2πi/D) (1.6(b)), and assume the class of
   place data. Let p be a prime with p ≤ d and p ≠ ℓ, and let v: K → ℂ_p. Let x ∈ K be such that
   every h ∈ Gal(K/ℚ) has some r with 0 < r ≤ d^256 and h^r(x) = x. Then |x + ω|_v ≥ 1, and
   x + ω ≠ 0.

   Status: T1 given the class (unconditional in G3). Locator: Spectral/Inoculate (lower_inoculated,
   inoculated_ne).
4. **The shifted ζ-value** (filed §7(e), item 1.7(e); headline). For P ∈ G_d let Δ(P) ∈ K be the
   reading of ζ(P + b_J) plus ⌈exp(k^64)⌉ + 2 + ω (the filed δ(P), renamed under C3).
   - ι(Δ(P)) is clear at level k^100.
   - Given the class of place data, |Δ(P)|_v = 1 for every test prime p and every v: K → ℂ_p.
   - |Δ(P)|_v ≥ 1 for every v: K → ℂ.

   Status: T1. Locator: Spectral/Blue (drop_clear, drop_test, drop_inf) with Spectral/Drop.
5. **The basic tests are two-way bounded** (filed §7(g), item 1.7(g); headline). The tests of the
   primary quadruple (−4b̃_J, 2b̃_J, −3b̃_J, b̃_J) and of its negative have ι(read(P)) two-way clear at
   level k^100 for every P ∈ G_d. For n ≥ 1 dividing d, P ↦ ι(read(P)) on G_n localizes with rank 4
   (EllipticCurveEnvironmentsPartVII 3.3(b)).

   Status: T1. Locator: Spectral/Blue (basic_blue, basic_localizes_read).
6. **Descent of a linear system with disequations** (filed §8(e), item 1.8(e); headline). Letters N,
   J, C as filed; the README renames them under C3. Let K be a number field with absolute logarithmic height ht (Mathlib `NumberField.absLogHeight₁`).
   - Data: a field C, a ring homomorphism φ: K → C, finite sets N and J, any set I, and H ≥ 0. Rows
     u: I → K^N with ht(u_i,k) ≤ H for all i and k, and rows w: J → K^N with no bound.
   - Hypothesis: some x ∈ C^N has φ(u_i)·x = 0 for every i and φ(w_j)·x ≠ 0 for every j.
   - Conclusion: some y ∈ K^N has u_i·y = 0 for every i, w_j·y ≠ 0 for every j, and
     ht(y_k) ≤ |N|²·(H + log|J| + 1) for every k, with log 0 read as 0.

   Status: T1, from A1. Locator: Spectral/Descend (descend). Comparison: OAI26BSD, the rule after
   Definition 4.26 (p. 135).
7. **Coefficients of bounded height for a reading** (filed §9(c), item 1.9(c); headline). Letters D,
   N as filed; the README renames them under C3. Let S, I, D, N be finite, K a number field and
   φ: K → ℂ.
   - Hypotheses: u: I → K^S is read with denominators e: D → K^S and numerators g: N → K^S (1.9(a)),
     and H ≥ 1 bounds log|S| and the heights of all values of u, e and g at the points of S.
   - Conclusion: there are a ∈ K^D and c ∈ K^(I×N) with three properties. Σ_r a_r e_r(p) ≠ 0 for
     every p ∈ S. (Σ_r a_r e_r(p))·u_i(p) = Σ_j c_ij g_j(p) for all i and p. Every a_r and c_ij has
     height ≤ (|D| + |I|·|N|)²·4H.

   Status: T1. Locator: Spectral/Fund (descend).
8. **The price of a scalar matrix** (filed §13(d), item 2.13(d); headline). Assume the class of place
   data, and let z be station parameters (RestrictionSpacesOfStations §1.7(d)) with field k, n and
   scales u < G ≤ sharp. For x ∈ K_k:
   - price(scalar(x)) ≤ (weil(x) + adelic(k))/n;
   - price(scalar(x)) ≤ₐ_g weil(x)/n for g = v(G).

   Status: T1 given the class (unconditional in G3). Locator: Grid/Adelic (price_scalar_le_weil_add,
   price_scalar_le_weil).
9. **G1 — spaces of functions over any field** (new clauses 1.2(f) and 1.9(d)).
   - For every field F and every set X, 1.2(a)–(e) hold verbatim for the F-subspaces of the
     F-algebra of functions X → F, with nowhere-zero factors in X → F. The filed clauses are the case
     F = ℂ.
   - 1.9(a)–(c) hold with φ: K → C for any field C, the spans taken over C.

   Route: the filed routes use of ℂ only these facts:
   - it is a field, so a product of nowhere-zero functions is nowhere zero;
   - Mathlib `Submodule.mapHom`, `Submodule.span_mul_span` and `Submodule.prod_span` hold for
     algebras over any commutative ring;
   - 1.8(e) already allows any C.

   Statable at the pins (Mathlib alone), and a Suggested.lean headline.
10. **G2 — the shift lemma without the job** (new clauses 1.6(g), (h)).
    - (g) Let ℓ be an odd prime, p ≥ 2 with ℓ ∤ p, r ≥ 1 and e ∈ ℕ. If ℓ^e divides p^r − 1, then
      ℓ^e ≤ (p^(ℓ−1) − 1)·r. Route: lifting the exponent (Mathlib `Nat.multiplicity_pow_sub_pow`) at
      q = p^(ℓ−1), with ℓ | q − 1 by Fermat.
    - (h) Let K be any field, p a prime and v: K → ℂ_p a ring homomorphism. Let h be an automorphism
      of K with |v(h(y))| = |v(y)| for all y, and |v(h(y)) − v(y)^p| < 1 whenever |v(y)| ≤ 1. Let
      ω ∈ K be a primitive D-th root of unity with p ∤ D, and let x ∈ K and r ≥ 1 satisfy h^r(x) = x
      and D ∤ p^r − 1. Then |v(x + ω)| ≥ 1. Route: the filed route of 1.6(e) with 1.6(c), which uses
      only these two properties of h.
    - Filed 1.6(a) is (g) at ℓ^e = d^(256+ℓ), p ≤ d and r ≤ d^256. Filed 1.6(e) is (h) at h = Frob_v.
    - Both are statable at the pins (Mathlib `PadicComplex`) and are Suggested.lean headlines.
11. **G3 — the class discharged** (new clauses 1.6(i), 1.7(h), 2.13(e)). By LocalDifferentsThroughEmbeddings
    3.8(g) the class of place data holds, so every "given the class" statement of this part also
    holds without it:
    - 1.6(d)–(f) for K = S_k;
    - 1.7(c), and the second statements of 1.7(e) and (f);
    - the second statement of 2.13(a), and 2.13(d).

    Routes:
    - For 1.6: PressureLawsAndTaggedPacketsPartIII §3.6(a) gives a Frobenius at v for K Galois, and
      statement 6 of 3.8(b) (proved in 3.8(g)) makes it an isometry, so G2(h) applies.
    - For 2.13(a): directly from LocalDifferentsThroughEmbeddings 3.8(h).
    - 2.13(e) is the transfer of that.

    The filed forms stay final targets as filed (C5).

## Suppliers

**Merge order.** The suppliers that ORDER.txt places are DiophantineApproximationAndTranscendence and
NilpotentLieHeightsAndFiltrations (main), EllipticCurveEnvironments (93), EllipticCurveEnvironmentsPartII
(173), HyperfiniteLengthCategoriesPartII (528), NonstandardExtensionsAndTransfer (529),
HyperfiniteLengthCategories (530), PressureLawsAndTaggedPacketsPartIII (560), RestrictionSpacesOfStations
(625), RestrictionSpacesOfStationsPartII (636), LocalDifferentsThroughEmbeddings (638),
EllipticCurveEnvironmentsPartIII (639) and RestrictionToSynchronizedIntervalsPartII (656).

Four suppliers have no ORDER line yet: EllipticCurveEnvironmentsPartVI, EllipticCurveEnvironmentsPartVII,
SimultaneousVerticalRestriction and IndexBoundsOnSubquotientsPartII. Place this roadmap after all of
them, and before every consumer below. None of the suppliers cites this roadmap: the briefs of ECE VI,
ECE VII and SVR I list it as a consumer, and IBOS II does not mention it. So there is no cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| EllipticCurveEnvironments | open PR #9292 | §1 → 1.1 (b), (c); §3 → 1.3(b); §5 → 2.5; §6 → 2.6; §7 → 2.7 (b), (c); §10(d) → 3.10(d); §11(a) → 4.11(a); §§12–13 → 4.12, 4.13 (b)–(d) |
| EllipticCurveEnvironmentsPartII | accepted board design (#47498), no PR | §1(a) → 1.1(a); §4(c) → 1.4(c); §5 → 1.5 |
| EllipticCurveEnvironmentsPartIII | accepted board design (#47484), no PR | §5 → 2.5; §6 → 2.6 |
| EllipticCurveEnvironmentsPartVI | triage brief; DESIGN #47825 blocked | §1(a) → 1.1(a); Notation (a labelled Conventions bullet) |
| EllipticCurveEnvironmentsPartVII | triage brief; DESIGN #47832 blocked | §3(b) → 3.3(b) |
| LocalDifferentsThroughEmbeddings | open PR #9539 | §5(a), (c), (d) → 3.5; §7(a), (c), (e) → 3.7; §8(a)–(e) → 3.8 (class = 3.8(b), statements 4 and 6; 3.8(g), (h) for G3); §10 → 4.10(a) |
| PressureLawsAndTaggedPacketsPartIII | open PR #8415 | Notation → Conventions, *Frobenius elements*; §6 → 3.6(a) (C2) |
| SimultaneousVerticalRestriction | triage brief on board main (#47897), design pending | §1 → 1.1, Definitions (1), (2), (a), (j); §2 → 1.2, Definitions (1), (2) |
| IndexBoundsOnSubquotientsPartII | triage brief; DESIGN #45371 blocked | §13 → 4.13 (the internal Clears) |
| NonstandardExtensionsAndTransfer | open PR #8484 | §1(a, d) → 1.1(a), (d); §3(a, d) → 2.3(a), (d); §5(a, b, d) → 3.5(a), (b), (d) |
| HyperfiniteLengthCategories | accepted board design (#45021), no PR | §§5–7 → 2.5, 3.6, 3.7 (3.7(c) √ and log; 3.7(d) index data and internal vectors) |
| HyperfiniteLengthCategoriesPartII | accepted board design (#45038), no PR | §1(a) → 1.1(a); §§1–2 → 1.1, 1.2; §2(d) → 1.2(d) |
| RestrictionToSynchronizedIntervalsPartII | board package (#47588), no PR | §1(a) → 1.1(a) (internal grids G_n); §1(b) → 1.1(b) (HMatrix, HGL, m) |
| RestrictionSpacesOfStations | open PR #9131 | §1 → 1.1 (rowHt, logHouse); §2(a), (b) → 1.2(a), (b); §5(a) → 1.5(a); §7(c)–(d) → 1.7(c)–(d) |
| RestrictionSpacesOfStationsPartII | open PR #9230 | §2(a), (b) → 1.2(a), (b) (scalar, price) |
| DiophantineApproximationAndTranscendence | main | §2.8 (addition A1; comparison) |
| NilpotentLieHeightsAndFiltrations | main | §1.1 (comparison only) |

**Citation form.**
- Sign the names that have an open PR or are on main (`LocalDifferentsThroughEmbeddings §3.8(b)`,
  `RestrictionSpacesOfStations §1.2(a)`, …).
- Board-only suppliers take the board's bare form (`EllipticCurveEnvironmentsPartVII 3.3(b)`) on the
  Needs lines and in the Dependencies together, while they have no PR. These are ECE II, III, VI and
  VII, HLC I and II, RTSI II, SVR I and IBOS II.
- Re-check `open-pull-requests.md` each round and sign a name once its PR opens.

**Addition A1, to DiophantineApproximationAndTranscendence §2.8** (descent off finitely many
hyperplanes, with bounded height).
- Statement:
  - Data: a number field K with absolute logarithmic height h, a field C and a ring homomorphism
    φ: K → C, finite sets N and J with n and m elements, any set I, and H ≥ 0. Rows u_i ∈ K^N with
    h(u_i,k) ≤ H for all i and k, and rows w_j ∈ K^N with no bound.
  - Hypothesis: some x ∈ C^N has φ(u_i)·x = 0 for all i and φ(w_j)·x ≠ 0 for all j.
  - Conclusion: some y ∈ K^N has u_i·y = 0 for all i, w_j·y ≠ 0 for all j, and
    h(y_k) ≤ log(n!) + n(n − 1)H + n·log m for all k, with log 0 read as 0.
- Route, as filed:
  - a pair (A, s) with |s| least;
  - Cramer (Mathlib `Matrix.cramer_transpose_apply`, `Matrix.cramer_apply`);
  - the Schwartz–Zippel count (Tau Ceti `MvPolynomial.card_filter_piFinset_eval_eq_zero_le`);
  - the height of a determinant (Tau Ceti `Matrix.logHeight₁_det_le` with
    `Height.logHeightAff_le_sum_logHeight₁`, and `NumberField.absLogHeight₁_natCast`).
- Why there: §2.8 owns Siegel lemmas, that is, kernel vectors of bounded height over number fields.
  This is the same kind of statement with disequations, and no roadmap or library has it (searches
  in the report). Its fallback is C8.

**Library, cited and not restated** (each name found in the pinned sources).
- Mathlib: `Submodule.mapHom`, `Submodule.span_mul_span`, `Submodule.prod_span`,
  `ZMod.pow_card_sub_one_eq_one`, `Nat.multiplicity_pow_sub_pow`, `Complex.isPrimitiveRoot_exp`,
  `AlgHom.IsArithFrobAt.apply_of_pow_eq_one`, `Matrix.cramer_apply`, `Matrix.cramer_transpose_apply`,
  `Matrix.cramer_eq_adjugate_mulVec`, `Matrix.adjugate_transpose`, `Matrix.adjugate_mul`,
  `Matrix.frobenius_norm_def`, `Matrix.frobenius_norm_sq_eq_trace`, `PiLp.norm_eq_of_L2`,
  `Real.sum_mul_le_sqrt_mul_sqrt`, `Matrix.frobenius_norm_replicateCol`, `Matrix.frobenius_norm_mul`,
  `Matrix.norm_apply_le_frobenius_norm`, `Matrix.frobenius_nnNorm_one`, `Matrix.frobenius_norm_transpose`,
  `Matrix.GeneralLinearGroup.map`, `NumberField.absLogHeight₁`, `PadicComplex`.
- Tau Ceti: `TauCeti.eq_of_residue_eq_of_pow_eq_one`,
  `AbsoluteValue.isArithFrobAt_iff_forall_apply_smul_sub_pow_lt_one`, `Matrix.logHeight₁_det_le`,
  `Height.logHeightAff_le_sum_logHeight₁`, `MvPolynomial.card_filter_piFinset_eval_eq_zero_le`,
  `NumberField.absLogHeight₁_natCast`; for comparison `Finset.exists_forall_dotProduct_ne_zero` (C7).

## Consumers

These board targets cite this part by filed id. All are open and come later than this roadmap; their
designs should translate the ids by C1.
- **SimultaneousTranslatedFlagsPartII** (#46360): §§5(a), (b), (f), 7(a), (e), (g), 10(a)–(c),
  11(b)–(d), 12(a)–(b); §15 in prose.
- **SimultaneousTranslatedFlagsPartIII** (#46405): §§12(a)–(b), 13(b)–(c), 14(a), (c).
- **SimultaneousTranslatedFlagsPartIV** (#46449): §§12(a)–(b), 13(b), (d), the last "given the class".
- **SimultaneousTranslatedFlagsPartV** (#46648): §§2(b)–(e), 4(a), (e), 5(a)–(c), (f), 9(a), (c),
  13(b).
- **SimultaneousTranslatedFlagsPartVI** (#46808): names the family only.
- **EllipticCurveEnvironmentsPartVIII** (#46817): §§1–4, 2(a)–(c), 3(a), (g), 4(a), (d), (f), 5(a).
- **EllipticCurveEnvironmentsPartIX** (#46987): §§1–5, 7, 9; 2(a)–(e), 3(f), 4(b), (d), (f), 5(a),
  (c), (f), 7(a), 9(a)–(c).
- **PointInsertionForFlagsPartVI** (#46660): §§1, 2(b)–(e), 3(a), 4(a), (d), (e), 5(a), 7(a), 9(a),
  13(a)–(c).
- **LiftedTorsionGridInterpolationPartIII** (#46830): §§2(a), (c), 4(a), 5(a), (c), (d), (f), 6(c),
  7(a), (d), (e), (g).
- **PresentationsOfRampStates** I (#47431: §§10(c), 11(b), (d)), II (#47506: §10(c)) and III (#47658:
  §§5(b), 6(d), (e), 7(e), 10(c), 12(a)).
- **FrobeniusShearsOnGrids** I (#46661: §§10(b), (c), 11(a)–(d)), III (#46995: §§10(c), 11(c), (d))
  and V (#47241: §§10(b), (c), 11(b)–(d)).
- **SmoothedRampStates** II (#46786: §10(b), (c)) and III (#47025: §11(c)).

Further up, the programme ends in ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, which are
named only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*,
  OpenAI Math Release preprint, December 19, 2026 edition. It comes from the authors' repository
  openai/math at commit 25d68c0 (Apache-2.0; licence class author-page, certified; recorded in
  `packages/SimultaneousTranslatedFlags/sources.toml`). It is machine-written and not refereed, so
  it is used for the comparison only, with the locators of C6. What it cites from the literature is
  not cited here, as filed.
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits: the 21
  restated files of the Scope, with Frames/Cast and Place/Complete as support. Same licence and
  status; read as text, nothing built. I read all 23 files at commit 25d68c0: none contains sorry or
  an axiom, and every filed line locator points at the declaration it names (report). Cite them by
  file and declaration name (C6).
- Roadmaps cited for comparison: DiophantineApproximationAndTranscendence §2.8 and
  NilpotentLieHeightsAndFiltrations §1.1 (both on main).
- No missing text; `needs-references.toml` is not written.

## Risks

- **Suppliers without a merge-order line.** EllipticCurveEnvironmentsPartVI and PartVII (blocked
  designs), SimultaneousVerticalRestriction (triage brief, design pending) and
  IndexBoundsOnSubquotientsPartII (blocked design, whose Part I is only triaged) have no ORDER line.
  This roadmap cannot be placed until they are. If one of them renumbers, the ids of the Suppliers
  table must follow. 2.14 is the only user of SVR I and IBOS II, and 1.5(e)–(f), 1.7(b), (g) the
  only users of ECE VII.
- **Long chains of board-only suppliers.** ECE II, III, VI and VII, HLC I and II, RTSI II, SVR I and
  IBOS II have no roadmap PR, so the section check cannot read them. Use the bare form (Suppliers).
- **Suggested.lean.** The headlines on theta data, jobs and internal objects (1.3, 1.4, 1.6(e),
  1.7(e), (g), 2.13(d)) need EllipticCurveEnvironments' theta data and jobs and the internal calculus
  of HyperfiniteLengthCategories. Neither pinned library has these. EllipticCurveEnvironments'
  Suggested (#9292) has theta data and S(d, z), so 1.3 and 1.4 become statable if the design may
  import it; it stops at bases, so the job-level headlines do not. The statable acceptance test is:
  - G1 (1.2 over any field);
  - G2(g)–(h);
  - the descent 1.8(e) with 1.8(d);
  - 1.9(c) over any target field, with the simple definitions of ⊑ and "read with".

  The module docstring must name the other headlines as not statable and say why.
- **A silently discharged hypothesis.** The class of place data is proved (LocalDifferentsThroughEmbeddings
  3.8(g)). Dropping "given the class" from the filed statements would change what PartIV cites. G3
  states the unconditional forms beside them (C5).
- **Homonyms with the base family.** σ, y(P), δ, b, "multiplier", D, N, J, k and C all mean something
  else in EllipticCurveEnvironments or in the job (C3, C4). A README that copies the filed letters
  would contradict its suppliers' Conventions.
- **Ids under load.** Sixteen targets cite more than 40 distinct filed ids, from §1 to §14(c). Any
  numbering other than C1's breaks them.
- **Unrefereed sources.** M1 and the Lean library are machine-written and unrefereed, and nothing was
  built. The routes are written out in the filed text and I checked them (report), so the roadmap
  does not depend on the sources' correctness. M1 serves only the comparison.

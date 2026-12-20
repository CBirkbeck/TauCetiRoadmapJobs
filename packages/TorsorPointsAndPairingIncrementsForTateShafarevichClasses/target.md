Verdict: design
Name: TorsorPointsAndPairingIncrementsForTateShafarevichClasses
Base: none
Owner: none

## Scope

This is the first part of a roadmap family. It records one public, machine-written development
(an OpenAI Math Release manuscript and its Lean library) that claims to prove that the
Tate–Shafarevich group of every abelian variety over a number field is finite. Part I is the top
of that argument. It does not assume that any of it holds. Every statement here is either proved
from the tree or stated given one named predicate.

The filed text (board issue #40250) states the collection's objects in their own terms. Those
terms include a second abelian variety, a second Ш, a Ш with local coefficients and "ambient"
complex models. The tree already owns most of these objects. The design therefore states Part I
on the tree's carriers and owns only what is new:

1. **Reducing finiteness of Ш to a bound on the exponent of Ш for geometrically simple
   varieties** (filed §§5(a), 5(c), 6(i)–(ii)).
   - The unconditional lemmas:
     - a kernel of restriction to a finite extension is killed by the degree;
     - an isogeny kernel on Ш is killed by an integer;
     - Ш of a product is the product of the Ш's;
     - a torsion group with finite n-torsion for every n is finite exactly when its exponent is
       finite.
   - The equivalence theorem: finiteness of Ш for all abelian varieties over number fields holds
     exactly when Ш has finite exponent for every geometrically simple abelian variety, even
     restricted to those with a principal polarisation from a symmetric ample line bundle.
   - The manuscript's form of the reduction: a counterexample yields a geometrically simple,
     principally polarised one whose Ш stays infinite over every finite extension.
2. **The period-bound predicate and the headlines given it** (filed §§1(d)–(e), 3(d)–(e),
   4(b), 5).
   - The predicate `PeriodBound`, stated on native abelian varieties and the native Ш.
   - Given it: HeightsRationalPointsAndObstructions §6.5's `ShaFinitenessConjecture` in every
     universe.
   - Given it: finiteness of Tau Ceti's `WeierstrassCurve.sha` for every elliptic curve over
     every number field.
   - The collection's two statement-file forms, as Checks.
3. **Abelian Selmer groups at p^∞** (filed §7).
   - Unconditional: on SelmerIwasawaCohomology's carriers, the limit sequence
     0 → A(K) ⊗ ℚ_p/ℤ_p → Sel_{p^∞}(A/K) → Ш(A/K)[p^∞] → 0 and the corank formula.
   - Given finite Ш(A/K)[p^∞]: the divisible part, corank = rank, and the rational Tate module
     with its action of the k-automorphisms of K.
4. **Background records (README prose, no statement).**
   - The collection's ambient formulation of the joint and the route it gives (filed §§4(a)–(b),
     5(b), 5(d)).
   - The statements about zeros of zeta functions inside that route (filed §4(c)).
   - The manuscript's last step with its three inputs (filed §6(iii)–(v)). This is the contract
     for the later parts.
   - The manuscript's further applications (filed §8), with the roadmaps that own their
     conditional forms.

**Not owned here, cited.**
- SelmerIwasawaCohomology §2.12a owns:
  - the Galois cohomology of the discrete geometric points of a native abelian variety;
  - Ш(A/K), which is Mathlib's `ContinuousCohomology.tateShafarevich` over all places;
  - Sel_φ(A/K) and the descent sequence;
  - that H¹ and Ш are torsion, and that Ш(A/K)[n] is finite;
  - restriction under finite extensions;
  - the local H¹ comparison, which makes the fixed-coefficient kernel the classical
    everywhere-locally-trivial kernel;
  - the comparison of the elliptic Selmer and Sha carriers with EllipticCurves Layer 7;
  - the p-primary decomposition of Ш[p^∞].
- SelmerIwasawaCohomology §2.11 owns coranks; §2.12 owns the elliptic p^∞ Selmer sequence.
- HeightsRationalPointsAndObstructions owns:
  - native points and kernels (§1.0a);
  - the Sha carriers, descent and finite Selmer groups (§§1.3–1.5);
  - Mordell–Weil (§1.7);
  - the predicate `ShaFinitenessConjecture` (§6.5);
  - Cassels–Tate and the Brauer classes of torsors (§§3.17a–3.17d).
- AbelianSchemesAndArithmeticModuli owns:
  - the abelian-scheme adapter (§A0.1);
  - multiplication maps (§A3.2);
  - principally polarised quotients and their descent to a finite field of definition (§A3.11);
  - simple abelian varieties (§A6.4);
  - Poincaré complete reducibility (§A6.5).
- ProfiniteCohomology §§6.2 and 10.5 own corestriction.
- EllipticCurves §7.1 owns Ш(E/K) of an elliptic curve.
- RiemannHypothesisStatementsAndConsequences §§9.5, 9.9 own the extended Riemann hypothesis
  predicate and prime counts. They are background only (record D2).
- Tau Ceti owns:
  - `TauCeti.AlgebraicGeometry.AbelianVariety` (universe-polymorphic, the same four fields as the
    collection's structure) and `AbelianVariety.baseChange`;
  - `WeierstrassCurve.sha` over every number field, with `sha_eq_shafarevichTateGroup`,
    `mem_sha_iff` and `finite_torsionBy_sha`;
  - `WeierstrassCurve.toAbelianVariety` and `toAbelianVarietyBaseChangeIso`, and the
    field-points dictionary under `EllipticCurve/Scheme/FieldPoints/`.
- Mathlib owns `ContinuousCohomology.tateShafarevich`, `mem_tateShafarevich`,
  `tateShafarevich_eq_ker_pi`, `continuousCohomology`, `ContinuousCohomology.map` and
  `Field.absoluteGaloisGroup.map`. These were checked at the pins: `tateShafarevich` is in
  `Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean`.

**Not in this part.** The following are not in Part I:
- the manuscript's objects (switches and their data, tensor models, flags, mean flags, the
  pairing of flags, readings);
- the exact statements of filed §6(iii)–(v) and the contradiction step;
- the collection's ambient complex models, their law data and re-embedding;
- the elliptic development of filed §5(d);
- everything below the joint.

The later parts of this family define the manuscript's objects and consume this part.

### Corrections to the filed text that the design must make

1. **No second abelian variety and no second Ш.**
   - The filing's abelian variety (filed §1(a)) is Tau Ceti's `AbelianVariety`, with the same four
     fields.
   - Its Ш_fix (filed §1(b)) is SelmerIwasawaCohomology §2.12a's Ш(A/K): the same Mathlib
     construction. The meet over the infinite and the finite places is the infimum over all
     places.
   - Its Ш_loc (filed §1(c)) is the classical kernel, which SelmerIwasawaCohomology §2.12a's
     local H¹ comparison identifies with Ш(A/K). So filed §2 (the injective map Ш_fix → Ш_loc)
     and §3(a)–(c) are citations of §2.12a, not targets: the comparison there is an
     isomorphism, and its injective half is part of that target.
   - Filed §3(d)–(e) are §2.12a's elliptic comparison together with Tau Ceti's
     `toAbelianVariety` and field-points dictionary.
   - At the pins neither Mathlib nor Tau Ceti has the topological Galois module of the
     K̄-points of a native abelian variety. Suggested.lean may define it as a simple definition:
     precomposition with Spec σ, discrete topology, no sorry'd data. The collection's statement
     file does this in about fifteen lines. Name it as SelmerIwasawaCohomology §2.12a's planned
     interface, not as a new object.
2. **Universe and base field.**
   - The headlines hold in every universe u: Mathlib's `tateShafarevich`, Tau Ceti's
     `AbelianVariety` and HeightsRationalPointsAndObstructions §6.5 are all
     universe-polymorphic.
   - The elliptic headline holds over every number field, on `WeierstrassCurve.sha`.
   - The collection's forms are special cases and become Checks of target B: number fields in
     `Type`, and Weierstrass curves over ℚ with fixed coefficients E(ℚ̄).
3. **The joint is stated natively.**
   - Filed §4(a)–(b) phrase the joint (J) on "ambient abelian varieties", with Aut(ℂ/F)-twists,
     law data and a re-embedding class. These are normalised coordinate sets in ℂ^ι with a
     regular group law, which amounts to a second theory of complex projective abelian varieties
     beside Tau Ceti's `AbelianVariety` and AbelianSchemesAndArithmeticModuli. The roadmap does
     not plan it.
   - The general statement is `PeriodBound` (target B): for every number field F and every
     geometrically simple abelian variety A over F, Ш(A/F) has finite exponent.
   - The collection's ambient form implies `PeriodBound`. Inflation along Aut(ℂ/F) → G_F carries
     each class of Ш(A/F) to a twist in the filing's sense, with period equal to its order. This
     is filed §5(b)'s descent restricted to orders, and it also needs the collection's
     projective-model and re-embedding classes. Only finite places enter, and the quotient of the
     finite-place kernel by Ш is a finite 2-group.
   - The ambient definitions are background (record D1). The collection's class `SAV.NoSimpleBad`
     is cited by declaration name as the place where the T3 claim lives.
   - Filed §5(b)'s (B), the non-simple form, is equivalent to `PeriodBound` by target A.
4. **The final deduction is the elementary one.**
   - `PeriodBound` gives finiteness through SelmerIwasawaCohomology §2.12a (Ш is torsion and
     Ш[n] is finite), restriction–corestriction, Poincaré reducibility and isogenies.
   - None of filed §5(b)'s background classes is needed. The torus class, the metric class,
     inflation, splitting of twist cocycles and Hermite–Minkowski for twists killed by m only
     re-prove that Ш[m] is finite, which SelmerIwasawaCohomology owns.
   - Target A makes `PeriodBound` equivalent to `ShaFinitenessConjecture`. The README must say
     so: "stated given (J)" means "stated given a statement equivalent to the conclusion". The
     content of Part I is the reduction (A), the Selmer theory (C) and the contract for the later
     parts.
5. **Filed §6 keeps only its exact part.**
   - (i), the reduction (manuscript Lemma 1.3), is target A(4). (ii) is SelmerIwasawaCohomology
     §2.12a.
   - (iii)–(v) and the final contradiction use objects the filing does not define:
     - the switches of manuscript Proposition 2.24 and their data;
     - the tensor models of its Theorem 21.3;
     - the mean flag Φ, the flags F[·] and the pairing ⟨·,·⟩;
     - the readings of Definition 23.1.

     A statement that is exact "only up to those objects" is not a roadmap statement.
   - Part I cannot cite a later part, because supply runs one way. So (iii)–(v) and the
     contradiction c ≤ P^(−3) are final targets of the later part that defines those objects,
     which consumes targets A and B here.
   - In Part I they are background (record D3), with the locators of the Sources table.
6. **Filed §7 is restated on the tree's carriers and generalised.**
   - Sel_{p^m}(A/K) is SelmerIwasawaCohomology §2.12a's Selmer group of [p^m]. Corank is §2.11's.
   - Sel_{p^∞}(A/K) is the direct limit. Open PR #3403 (SelmerIwasawaCohomology §2.12b at its
     head) uses this object but does not define it.
   - The general statement is unconditional: the limit sequence and corank Sel = rank A(K) +
     corank Ш[p^∞]. This is the abelian analogue of §2.12, which is elliptic only.
   - The divisible-part, corank and V_p clauses need only that Ш(A/K)[p^∞] is finite, not all of
     Ш(A/K).
   - The rank is the finite Mordell–Weil rank (HeightsRationalPointsAndObstructions §1.7), not a
     cardinal.
   - The filing's own Selmer groups with local coefficients and its cardinal-valued corank are
     not new carriers. If kept, they are comparisons.
   - The representation clause for every k-automorphism of K (no Galois hypothesis) and the
     uniqueness of κ and ρ are kept.
7. **Locators.**
   - The filing cites the manuscript by line numbers of its LaTeX source ("M2 L…") and the Lean
     by file and line. The roadmap cites the manuscript by statement and section numbers and the
     printed pages of the PDF (Sources table), and the Lean by declaration name and file path,
     never by line.
   - The filed status words T1/T2/T3 may be kept. Target ids here are letters, so the two do not
     collide.

## Final targets

Filed § → target: §§1(a)–(c), 2, 3(a)–(c) → cited (correction 1); §§1(d)–(e), 3(d)–(e), 4(b),
5(a) → B; §§5(c), 6(i)–(ii) → A; §5(b) → A, with its descent in record D1; §4(a), 5(d) → D1;
§4(c) → D2; §6(iii)–(v) → D3, then later parts; §7 → C; §8 → D4.

Throughout: k, K and F are number fields in any universe u. "Abelian variety" means Tau Ceti's
`AbelianVariety`. Ш(A/K) is SelmerIwasawaCohomology §2.12a's carrier. "Geometrically simple"
means that the base change to K̄ is simple in the sense of AbelianSchemesAndArithmeticModuli
§A6.4.

### A. Reduction to bounded exponent on geometrically simple factors

**A1 (restriction).** For a finite extension K/k and A over k, the kernel of restriction
Ш(A/k) → Ш(A_K/K) is killed by [K:k], and so it is finite.

**A2 (isogenies and products).**
- For an isogeny φ : A → B over k, let n ≥ 1 be any integer with ψ ∘ φ = [n] for some ψ. Then
  n kills the kernel of φ_* : Ш(A/k) → Ш(B/k), which is therefore finite.
- Ш(A × B) = Ш(A) × Ш(B).

**A3 (groups).** A torsion abelian group whose n-torsion is finite for every n ≥ 1 is finite
exactly when its exponent is finite.

**A4 (equivalence).** The following are equivalent.
- (i) `ShaFinitenessConjecture` (HeightsRationalPointsAndObstructions §6.5): Ш(A/k) is finite for
  every k and every A over k.
- (ii) `PeriodBound`: for every F and every geometrically simple A over F, some N ≥ 1 kills
  Ш(A/F).
- (iii) The same as (ii), for those geometrically simple A over F that carry a principal
  polarisation φ_L with L a symmetric ample line bundle over F.
- (iv) There is no pair (F, X) with X as in (iii) such that Ш(X/F′) is infinite for every finite
  extension F′/F.

Route:
- (i) ⇒ (ii) ⇒ (iii) are immediate.
- For (iii) ⇒ (i), take A over k. Choose a finite K/k over which every abelian subvariety of A
  over k̄ is defined and A_K is K-isogenous to a product of geometrically simple X_j. Each X_j is
  replaced up to isogeny by a principally polarised quotient with a symmetric polarising bundle
  (AbelianSchemesAndArithmeticModuli §§A6.5, A3.11, with a translation as in the proof of
  manuscript Lemma 1.3). A1 and A2 then bound the exponent of Ш(A/k) by [K:k]·n·∏e_j. A3, with
  SelmerIwasawaCohomology §2.12a, gives finiteness.
- (iv) ⇔ (i) is manuscript Lemma 1.3 with A1.

Status: complete from the tree.

Checks:
- The zero abelian variety has Ш = 0.
- ℚ_p/ℤ_p is torsion with finite n-torsion and infinite exponent. ⊕_ℕ ℤ/2 has exponent two and
  infinite 2-torsion. So both hypotheses of A3 are needed. Compare
  HeightsRationalPointsAndObstructions §6.5's Check on ⊕_ℕ ℤ/2.
- For [K:k] = 1 the restriction kernel is zero.

### B. The period bound and the headlines given it

**B0 (predicate).** `PeriodBound` is A4(ii).

Lean form:
- In Suggested.lean the hypothesis may be stated for all abelian varieties: "for every F and A,
  some N ≥ 1 kills Ш(A/F)". By A4 this is equivalent, and it avoids a simplicity predicate,
  which is not in the library at the pins.
- The README states the sharper simple form.

Status: T3. The only claimed proof known to this roadmap is the collection's, and it is not
refereed:
- the manuscript's proof of its Theorem 1.1, Sections 2–30;
- in its Lean, the instance `Bridge.noSimpleBad` of the ambient class `SAV.NoSimpleBad`, used by
  `SAV.afterBaseChange` and `SAV.main`.

That route passes through the statements recorded in D2.

**B1.** Given `PeriodBound`, `ShaFinitenessConjecture` holds, in every universe. This is A4.

**B2.** Given `PeriodBound`, for every number field K and every `W : WeierstrassCurve K` with
`W.IsElliptic`, `W.sha` is finite.

Route:
- `W.toAbelianVariety` is geometrically simple, being of dimension one.
- `PeriodBound` bounds the exponent of its Ш.
- SelmerIwasawaCohomology §2.12a's elliptic comparison transports the bound to `W.sha`.
- Tau Ceti's `finite_torsionBy_sha` and A3 finish.

**B3 (Checks).**
- **Abelian statement file.** The collection's abelian statement file has number fields k in
  `Type`. Its group is the meet over `InfinitePlace k` and `HeightOneSpectrum (𝓞 k)` of
  `tateShafarevich` on the discrete k̄-points. That group is the native Ш, so the file's theorem
  is B1 restricted to `Type`.
- **Elliptic statement file.** The collection's elliptic statement file has
  `WeierstrassCurve.Affine ℚ` with fixed coefficients E(ℚ̄). Its group maps isomorphically onto
  `W.sha`: this is SelmerIwasawaCohomology §2.12a's local comparison in the elliptic case, with
  Tau Ceti's `sha_eq_shafarevichTateGroup` for the choice of embeddings. Its theorem is B2 at
  K = ℚ.
- **Zero variety.** For the zero variety both groups are 0.

### C. Abelian Selmer groups at p^∞

Let K be a number field that is a k-algebra, let A be over k, and let p be prime.
Sel_{p^∞}(A_K/K) is the direct limit of SelmerIwasawaCohomology §2.12a's Sel_{p^m}(A_K/K), along
the maps induced by A[p^m] ⊂ A[p^{m+1}].

**C1 (unconditional).**
- There is an exact sequence 0 → A(K) ⊗ ℚ_p/ℤ_p → Sel_{p^∞}(A/K) → Ш(A/K)[p^∞] → 0. It is
  natural in K-homomorphisms of abelian varieties and in finite extensions.
- Sel_{p^∞}(A/K) is cofinitely generated.
- corank_{ℤ_p} Sel_{p^∞}(A/K) = rank A(K) + corank_{ℤ_p} Ш(A/K)[p^∞], with coranks as in
  SelmerIwasawaCohomology §2.11.

**C2 (given that Ш(A/K)[p^∞] is finite).**
- The image of A(K) ⊗ ℚ_p/ℤ_p is the maximal divisible subgroup, and the quotient by it is
  finite.
- corank Sel_{p^∞}(A/K) = rank A(K).
- T_p Sel_{p^∞}(A/K) ≅ (A(K)/A(K)_tors) ⊗ ℤ_p, and V_p Sel_{p^∞}(A/K) ≅ A(K) ⊗ ℚ_p.
- The group of k-automorphisms of K acts on Sel_{p^∞}(A_K/K) by transport of cocycles along any
  extension to K̄. The action is unique, κ is equivariant, and the V_p isomorphism intertwines it
  with the action on points. No Galois hypothesis on K/k is needed.

**C3.** Given `PeriodBound`, C2 holds for every K and every p.

Route: the finite-level sequences of SelmerIwasawaCohomology §2.12a form a direct system, with
multiplication by p on the point quotients and inclusion on Ш[p^m]. The limit is exact, and
SelmerIwasawaCohomology §2.12a's decomposition (ℚ_p/ℤ_p)^r ⊕ (finite) of Ш[p^∞] gives the
corank. Divisibility, Hom(ℚ_p/ℤ_p, −) and Mordell–Weil (HeightsRationalPointsAndObstructions
§1.7) give C2. Surjectivity of [n] on K̄-points and finiteness of A[n] come from
AbelianSchemesAndArithmeticModuli §A3.2 through §A0.1. These follow manuscript Corollary 1.8
with its proof in Section 30, and SelmerIwasawaCohomology §2.12 as the elliptic model.

Status: C1 and C2 are complete from the tree; C3 is complete given B0.

Checks:
- Rank 0 with Ш[p^∞] finite makes Sel_{p^∞} finite.
- A divisible Ш[p^∞] ≅ ℚ_p/ℤ_p adds corank 1 (C1), so C2's hypothesis is needed.
- p = 2 is included.
- The zero variety gives zero groups.

### Background records (README prose; not targets)

- **D1. The collection's ambient joint and its route** (filed §§4(a)–(b), 5(b)–(d)).
  - The ambient abelian varieties, standardness, law data, Aut(ℂ/F)-twists, their periods and
    unboundedness, in words.
  - The Lean classes `SAV.NoSimpleBad`, `SAV.NoBad` and `SAV.ShaFinite`, with the declarations
    `SAV.afterBaseChange`, `SAV.main` and `SAV.mordellWeil`.
  - Correction 3's remark on why the ambient form implies `PeriodBound`.
  - The elliptic development of the collection's `ShaFiniteness` folder, as a pointer.
- **D2. Zeros of zeta functions inside the collection's route** (filed §4(c)).
  - The manuscript says (its Section 1.1) that it uses the arithmetic tensor product formula of
    the elliptic-curve manuscript, Theorem 3.5. It also applies Theorem 1.1 of the Dedekind-zeta
    manuscript, which claims the extended Riemann hypothesis for every number field.
  - The filing records that the Lean route passes through a lemma deducing the vanishing of the
    zeros, off Re s = 1/2, of the Lean's own completed zeta functions of ℚ and of number fields.
  - No statement here takes such a hypothesis. The extended Riemann hypothesis predicate and
    prime counts belong to RiemannHypothesisStatementsAndConsequences §§9.5, 9.9.
  - This is recorded so that "given `PeriodBound`" is read with it.
- **D3. The manuscript's last step** (filed §6). The proof of Theorem 1.1 in Section 30 takes:
  - the reduction (Lemma 1.3; A4 here);
  - finite n-torsion (sequence (1.1));
  - Proposition 2.24 (one field for all switches);
  - Proposition 23.4 (some nonzero signed difference has pairing increment, in the sense of
    Definition 23.1, of absolute value at most P^(−4));
  - Theorem 29.1 (every nonzero signed difference has increment at least c/P in the same model).

  The two bounds concern one increment, and P = log p → ∞, so they are incompatible. The exact
  statements of the three inputs, and the contradiction, are final targets of the later part
  that defines the manuscript's objects.
- **D4. Further applications** (filed §8; manuscript Corollaries 1.10, 30.1, 30.2 and Section
  30.2, Proposition 30.3). Each is deduced from finiteness.
  - Cassels–Tate perfectness and detection given finite Ш, and Brauer classes on torsors:
    HeightsRationalPointsAndObstructions §§3.17a–3.17d.
  - Stabilisation in finite descent (Corollary 30.1) is unconditional and follows from C1's
    finite levels. The design may add it to C as a Check or a lemma.
  - Root-number parity (Corollary 30.2) applies the Dokchitsers' parity theorem (the
    manuscript's reference [12]).
    - The tree has Selmer parity for congruent-number curves (SelmerIwasawaCohomology §4.29),
      and several roadmaps cite the Dokchitsers' papers.
    - A text search of main found no section stating root-number parity from finiteness of
      the 2- and 3-primary parts of Ш.
    - Leave it out. If the design records it, it must first look for an owner.

## Suppliers

All the suppliers below are on main.

| Supplier | Sections | Used for | Merge order |
|---|---|---|---|
| SelmerIwasawaCohomology | §2.12a | Ш(A/K), Sel_n, Ш torsion and Ш[n] finite, restriction, local H¹ comparison (correction 1), elliptic comparison (B2, B3), Ш[p^∞] decomposition (C1) | ORDER line 101 |
| SelmerIwasawaCohomology | §§2.11, 2.12 | coranks; elliptic p^∞ model for C | line 101 |
| HeightsRationalPointsAndObstructions | §§1.0a, 1.3–1.5, 1.7, 6.5 | native points; Sha carriers; Mordell–Weil (C); `ShaFinitenessConjecture` (A4, B1) | line 167 |
| HeightsRationalPointsAndObstructions | §§3.17a–3.17d | owners of D4 | line 167 |
| AbelianSchemesAndArithmeticModuli | §§A0.1, A3.2, A3.11, A6.4, A6.5 | adapter; [n]; principal quotients; simplicity; Poincaré (A4, C) | line 55 |
| ProfiniteCohomology | §§6.2, 10.5 | corestriction (A1) | main |
| EllipticCurves | §7.1 | elliptic Ш (B2, B3) | main |
| RiemannHypothesisStatementsAndConsequences | §§9.5, 9.9 | background only (D2); nested under RiemannHypothesisForDirichletLFunctions | main |
| GenusOneCurvesAndJacobians | its citation of `WeierstrassCurve.toAbelianVariety` | B2 | main |

Library suppliers:
- Tau Ceti: `AbelianVariety`, `AbelianVariety.baseChange`, `WeierstrassCurve.sha`,
  `sha_eq_shafarevichTateGroup`, `mem_sha_iff`, `finite_torsionBy_sha`, `toAbelianVariety`,
  `toAbelianVarietyBaseChangeIso`, and the field-points dictionary.
- Mathlib: `ContinuousCohomology.tateShafarevich` with its API, `continuousCohomology`,
  `TopRep`, `Field.absoluteGaloisGroup.map`, `NumberField.InfinitePlace.Completion`, and
  `IsDedekindDomain.HeightOneSpectrum.adicCompletion`.

Open PR #3403 (SelmerIwasawaCohomology §2.12b at its head) uses Sel_{p^∞}(A/K) of abelian
varieties. It is not a supplier. If it merges first with a definition of that object, C must
cite it instead of defining the limit.

## Consumers

- **The later parts of this family.** They define the manuscript's objects (switches, tensor
  models, flags, mean flags, pairings of flags) and state D3's inputs and contradiction exactly.
  They consume A4 and B0. Their own suppliers will include the board's arithmetic tensor geometry
  family: the manuscript cites the OpenAI preprints "Arithmetic tensor geometry" and
  "Simultaneous adelic comparison and arithmetic tensor geometry" (its references [62], [63]),
  which ArithmeticTensorPrices and its relatives already cite.
- **Results stated given finite Ш.** Many roadmaps on main state results given finiteness of Ш
  (EllipticCurves §§7.2–7.3, RankOneConverse, KatoEulerSystems,
  HeightsRationalPointsAndObstructions §3.17b). They are earlier in the order and keep their
  hypotheses. B and C do not discharge them, because `PeriodBound` is T3.
- **Other roadmaps.** No roadmap now cites this entry.

## Sources

All the texts below were fetched through the sources service from the authors' own repository
`openai/math`, pinned at commit 25d68c0 (Apache-2.0, "author-page", certified). They are
machine-written and not refereed. No text was missing, so the job wrote no
`needs-references.toml`.

| Key | Work | Locators (printed pages = running heads; the PDF has no front matter) |
|---|---|---|
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint of December 19, 2026, 606 pp. | Theorem 1.1, p. 1; Section 1.1 (inputs), p. 2; Definition 1.2 and sequence (1.1), p. 2; Lemma 1.3 with proof, p. 3; Corollaries 1.8 and 1.10, p. 14; Proposition 2.24, p. 40; Theorem 7.2, p. 128; Definition 23.1, p. 532; Proposition 23.4, p. 534; Theorem 29.1, p. 595; Section 30, proofs of Theorem 1.1 and Corollary 1.8, pp. 599–600; Corollaries 30.1, 30.2, p. 600; Section 30.2 and Proposition 30.3, p. 601 |
| OAI26lib | OpenAI, formal library in `openai/math`, folder `lean/OAI/NumberTheory` (ShaAV, ShaFiniteness, ShaCohomology, RankCircuits, EllipticRank) and the guide `lean/docs/386.md` | declarations `SAV.NoSimpleBad`, `SAV.NoBad`, `SAV.afterBaseChange`, `SAV.main`, `SAV.mordellWeil`, `Bridge.noSimpleBad`; files `ShaAV/Finiteness.lean`, `ShaAV/Comparator.lean`, `ShaCohomology.lean`, `ShaAV/Poincare/Reduction.lean`, `ShaAV/Line/Standard.lean`, `ShaAV/Twist/Action.lean` |
| OAI26CC | The two statement files `lean/ComparatorChallenges/ShaAV.lean` and `ShaFiniteness.lean` | `SAV.AbVar.finite_tateShafarevich`; `WeierstrassCurve.Affine.Rat.finite_tateShafarevich` |
| OAI26ERH | OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, preprint of December 11, 2026 | Theorem 1.1, p. 1 (D2 only) |
| OAI26RHE | OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, preprint of December 19, 2026 | Theorem 3.5, Section 3.3.8 (D2 only) |

- **The LaTeX source.** `build/main.tex` of the manuscript, at the same commit, was read only to
  convert the filing's line locators. It is the same work as OAI26TSF and is noted in that key's
  `version_note`, not given a key.
- **Standard facts.** The standard facts used by A and C are the suppliers' (Milne, *Arithmetic
  Duality Theorems*, I §§3, 6, through SelmerIwasawaCohomology §2.12a; Conrad and Mumford through
  AbelianSchemesAndArithmeticModuli §§A3.11, A6.5).
- **Mathlib's docstring.** The Mathlib docstring of `tateShafarevich` names Milne ADT I,
  Remark 3.10 for the agreement of the fixed- and local-coefficient definitions. That agreement is
  SelmerIwasawaCohomology §2.12a's target.

## Risks

- **The joint carries all the content.** By A4, `PeriodBound` is equivalent to the conclusion.
  The only claimed proof is a machine-written, unrefereed manuscript of 606 pages and its Lean
  library. Nothing was built here. According to the filing and the manuscript, that route passes
  through claimed proofs of the Riemann hypothesis for Dedekind zeta functions (D2). The README
  must not present B1, B2 or C3 as theorems. Part I's own mathematics is A and C. These are
  modest, but complete from the tree.
- **Carriers missing at the pins.**
  - The Galois module of K̄-points of a native abelian variety, and so Ш(A/K) in Lean, is planned
    in SelmerIwasawaCohomology §2.12a but not in the library. Suggested.lean needs a local simple
    definition (correction 1). Its continuity, through open stabilisers, must be proved or the
    discrete-module construction used, not filled by sorry.
  - The simplicity predicate (AbelianSchemesAndArithmeticModuli §A6.4) is planned, not built. B0
    can avoid it (Lean form above).
  - The elliptic carrier `WeierstrassCurve.sha` exists.
- **Supplier targets still open.** A1, C1 and B3 rest on SelmerIwasawaCohomology §2.12a targets:
  torsion, finite Ш[n], the local comparison and the elliptic comparison. A4 rests on
  AbelianSchemesAndArithmeticModuli §§A3.11 and A6.5. The roadmap is complete from the tree
  only once those are built.
- **Supply direction for the family.** If the design keeps filed §6(iii)–(v) as statements of
  Part I, it creates a cycle with the later parts that define their objects. Keep them as D3.
- **The source edition may change.** The collection replaced earlier editions of its manuscripts.
  This is why the operator holds the board's other targets from the same collection. All
  locators here are for commit 25d68c0. If the folder is replaced, re-read the statement numbers.
- **Statement-file headers.** The two statement files carry Apache-2.0 headers of "The Formal
  Conjectures Authors", with copied Mathlib attribution. They are cited by path and declaration,
  and no line is copied.

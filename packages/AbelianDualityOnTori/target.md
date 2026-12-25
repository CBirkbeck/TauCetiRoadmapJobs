Verdict: design
Name: AbelianDualityOnTori
Base: none
Owner: none

## Scope

AbelianDualityOnTori is Part I of a two-part roadmap in the function-field family around
DivisorClassesOnSurfacesOverFiniteFields (DIV, roadmap PR #8015). Part II is the open board target
TARGET-AbelianDualityOnToriPartII (#45409). It holds the step at the characteristic (local laws, the
residue character of vector groups, the Verschiebung and Frobenius steps) and the instance of the
duality class. That is other mathematics. Part II cites this part by filed `§N(x)` (Consumers), so it
is not merged here.

The roadmap states, in the shape the formal library OAI26lib gives it, a duality for abelian schemes
over the torus `U_p = Spec 𝔽_p[T, T⁻¹]`. The duality uses compact supports through the two Laurent ends
`𝔽_p((T))` at `0` and `∞`. Its headline is the duality class (filed §9(e)), whose instance Part II
proves from fourteen class arguments (OAI26lib Assembly/BirchSwinnertonDyer.lean, lines 295–311,
checked). This part owns the filed sections:

- **Layer 1, the setting and the coefficients (filed §§1–5).**
  - §1 recalls the torus, its ends, pockets, the compact complex `C(F)`, frames, `cup_n` and
    `endPair` from their owners (Boundaries). It states the comparison with étale compact support
    (G3 below).
  - §2: lisse sheaves, generisation maps, lifting over strictly local schemes, and lisse kernels of
    étale proper homomorphisms.
  - §3: pulling pockets, tameness for `n`, and the tame class, which is a theorem here (§3(d) from
    §2(d) and AbelianSchemesAndArithmeticModuli §A3.2).
  - §4: `Top(p, ℓ)`, the top class and the coinvariants class, as definitions.
  - §5: units of the Laurent rings and their orders, and Pic of a principal ideal domain.
- **Layer 2, the algebra (filed §§6–8).**
  - §6: characters into `ℚ/ℤ`, `Splits`, locks and their assembly.
  - §7: kernels, torsion pockets, additivity of `C`, and maps out of pulling pockets.
  - §8: extensions of commutative groups and their compact sequences, functoriality of `HC`,
    `endPair` in low degrees, split exact sequences, and torsion of `H^i`, `i ≥ 2`.
- **Layer 3, the statement, the pairing, the trace and the step away from `p` (filed §§9–12).**
  - §9: skeins (recalled), traces, calibration, pairings compatible with a trace, the predicate
    "satisfies duality", and the duality class.
  - §10: independence of skeins, additivity, the pairing `cap(tr, B)` with its naturality, rich
    traces, and watches.
  - §11: the trace of a good frame from a degree, `(W_p)`, the calibrated trace, and richness.
  - §12: homomorphisms from maps of sheaves when the source is étale, realization of torsion maps,
    and the step at `ℓ ≠ p` (exported statement OAI26lib CompactSupportDuality/Away.lean, lines
    175–180, checked).
- **The four filed additions, A1–A4.** They are planned as gaps of the design (Suppliers) at
  EtaleCohomologyFoundations §F.2.5 (A1), §F.0.1 (A2) and ArithmeticGaloisDuality §R02.4.5 (A3, A4).
- **The general forms G1–G4** (Final targets).

Boundaries. Each of these is imported by name and section and never planned again:

- NeronModelsAndHeights (DESIGN #45513), filed §1(a), (b): `G_p`, `L_p`, the signs of the ends, the
  end maps `ι_v`, and the torus with its two ends. Its triage maps filed `§1(a)` to 1.1(a).
- CrystalsAndSyntomicWindows (DESIGN #45528), filed §1(a), (b): `k`, the geometric rings and `φ`
  (1.1(a)); `K[T, T⁻¹]` is a principal ideal domain (1.1(b), from Tau Ceti
  `LaurentPolynomial.instIsPrincipalIdealRing`).
- CrystalsAndSyntomicWindowsPartVI (TARGET #45406), §1:
  - complexes and fibres with their sign;
  - frames and good frames (a), `cupMod` and `cup` (b), and their naturality (c);
  - banks, cospans and pockets with their compact complexes (e);
  - the pockets of a commutative group (f);
  - conditions (g);
  - the compact frame and `endPair` (i).
- AbelianDualityAndLifting (DESIGN #45481):
  - commutative groups and abelian schemes in the library's sense (§1(a));
  - dual pairs (§1(b));
  - the isogeny class (§3) and the class of the dual (§4);
  - biextensions, classes and flips (§6(a)), and bends (§6(b));
  - row extensions, the filed "skeins" (§6(d)), and the extension criteria (§6(e));
  - (Rig), stated in its paragraph on instance arguments.

  Its triage maps filed `§N` to minor id `N` (`§6(e)` = 3.6(e)).
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (DIV-III, roadmap PR #8864, ORDER 537). Its design
  works entirely on Mathlib's small étale site with `CategoryTheory.Sheaf.H`. **It does not state the
  formal library's own étale site, Godement cohomology or a "bridge (e)" to `Sheaf.H`, and it states
  none of the library classes (RE), Hochschild–Serre or (LB).** Each was replaced there by a cited
  theorem. So the filed DIV-III citations are remapped as follows:
  - filed "DIV-III §2(a)–(c)" (the sheaf of points `A_s`, stalks as points over strict
    localisations, pullback) = DIV-III 1.2(a)–(c);
  - filed "DIV-III §2(e)" (the bridge) has no counterpart. This roadmap works on Mathlib's site as
    DIV-III does, so no bridge is needed. The filed remarks "carried by the bridge" (§§1, 11(b),
    11 known statement) become direct statements;
  - filed "DIV-III §8, the class (RE) with its SSF §2.14 addition" = DIV-III's addition to
    SchemeAndStackFoundations: torsion of cohomology above the non-torsion locus, numbered §2.28 in
    DIV-III's package. Cite it as "SchemeAndStackFoundations Layer 2 (DIV-III's addition)" until it
    is applied; `roadmaps overlaps` shows #7685 adding a §2.28 too;
  - filed "the first clause of the GAEC §2.5 addition of DIV-III §9" = DIV-III's addition
    GaloisActionOnEtaleCohomology §2.7(a), the Frobenius fibre sequence over a finite field. Cite it
    as Layer 2 of that roadmap until it is applied.
- Provenance only, with no supplier edge: the Hochschild–Serre class, (LB), the bounds and
  compact-support bridge classes (filed "FunctionFieldLeadingTerms §7") and the curve class of
  TwistedBundlesAndHermitianPencils §2(a). They are class arguments of the Lean's closed terms for
  the top and coinvariants classes (ASM lines 272–287), which this part applies and does not prove.
  FunctionFieldLeadingTerms Part I cites this part (§§1–3, 7), so a *Needs:* citation of its §7 here
  would be a cycle. Write these in prose.

Class arguments the tree proves. The design keeps the filed statements as the library has them. It
also records that, on Mathlib's site:

- §8(e) needs no (RE): DIV-III's SSF addition with `d = 1` on `Spec K[T, T⁻¹]` and `d = 0` at the
  ends gives the torsion.
- `(W_p)` (§11(b)) is a corollary of SchemeAndStackFoundations §2.16 `curve_Gm_cohomology`. So is all
  of step 1 of the route of §11(c), `H²(Spec G_k, 𝔾_m) = 0`, without the top and tame classes (G2).
  For Part II: its §3, which proves `(W_p)`, becomes a citation.
- The tame class is a theorem (§3(d)).
- The top and coinvariants classes follow from A1, A3 and the comparison G3.

Organisation and numbering. The filed layers follow the dependencies (coefficients, then algebra, then
the statement and its proof away from `p`) and are named by their mathematics. Recommended ids: filed
`§N` becomes the section with minor id `N`, with layer major and clause letters kept:

- Layer 1: 1.1–1.5;
- Layer 2: 2.6–2.8;
- Layer 3: 3.9–3.12.

So `§9(e)` = 3.9(e) and `§6(b)` = 2.6(b). §6 is pure algebra and depends on nothing in Layer 1. The
design may place it first only if it keeps the minor ids. Siblings cite filed §§1, 1(a)–(d), 2(a),
3(a)–(c), 4(b), 5, 5(a)–(c), 6(a)–(d), 7, 7(b), 8, 8(a), 8(e), 9(a), 9(b), 9(d), 9(e), 10(c)–(e),
11(b)–(d) and 12(c) (Consumers), so this mapping must survive the design.

Statuses as filed: T1 (route complete from Mathlib, Tau Ceti, the cited roadmaps, the additions with
their routes, and earlier sections). OAI26lib works on its own site in universe 0, so a statement that
the Lean proves something refers to that object. Nothing in the tree identifies it with Mathlib's
site.

## Final targets

Locators are files of OAI26lib at commit 25d68c0, folder lean/OAI/AlgebraicGeometry/FunctionFieldBSD
(CSD = CompactSupportDuality, CSC = CompactSupportCohomology). Closed terms are in
Assembly/BirchSwinnertonDyer.lean (ASM). The locators marked "checked" were read at that commit
(report).

**As filed (the library's shape).**

1. *The duality class (3.9(e); CSD/Spec.lean lines 40–64, checked; closed in ASM lines 295–311 by
   Part II's instance).*
   - A trace is an additive `tr : HC³(GM_p) → ℚ/ℤ`.
   - It is calibrated for a proof `h` that the compact frame of `GM_p` is good if
     `tr(cup_n(endPair(u))) = frac_n(ord_0(u_0) + ord_∞(u_∞))` for every `n ≥ 1` and every pair of
     local units `u`.
   - It satisfies duality if, for all commutative groups `A`, `D` over `U_p` and every biextension
     `B` of `(A, D)` such that `(A, D, [B])` is a dual pair (AbelianDualityAndLifting §1(b)) and
     `D(U_p)` is finitely generated: `HC^i(A) = 0` for `i ≥ 3`, and some pairing `d` compatible
     with `tr` through skeins of `B^t` has `Splits(d)`.
   - The class: for every prime `p` and every such `h` there is a calibrated trace satisfying
     duality.

   This part states the class. Part II proves it.
2. *The step at `ℓ ≠ p` (3.12(c); CSD/Away.lean lines 175–180, checked).* Assume the extension
   criteria, the isogeny class, the top class and the tame class. Let `ℓ ≠ p` be primes, `tr` a rich
   trace, and `B` a biextension of `(A, D)` with `(A, D, [B])` a dual pair and `D(U_p)` finitely
   generated. Then:
   - `Lock(cap(tr, B), cap(tr, B), ℓ, ℓ)` holds;
   - if `cap(tr, B)` is onto, no nonzero element of `HC^i(A)`, `i ≥ 3`, is killed by `ℓ`.
3. *The calibrated trace (3.11(c), (d); CSD/Trace.lean, `trace_exists` and `Calibrated.rich`,
   checked).* Under (RE) at universe 0, the top class and the tame class: if `(W_p)` holds and `h`
   proves the compact frame of `GM_p` good, there is a calibrated trace for `h`, and every calibrated
   trace is rich. The trace of a good frame from a degree (3.11(a)) comes with it.
4. *The algebra of splittings (2.6(b)–(d)).* In particular the assembly 2.6(d): if `Y` is finitely
   generated and `Lock(d, d, ℓ, ℓ)` holds for every prime `ℓ`, then `Splits(d)`. Also the
   criterion 2.6(c) and detection.
5. *The pairing (3.10(c)).* For every trace `tr` and biextension `B`, `cap(tr, B)` is the unique
   pairing compatible with `tr`, natural along bends.
6. *The tame class (1.3(c), (d); CSC/Top.lean lines 28–44, checked; ASM lines 174–176).* For every
   prime `p` and `n` prime to `p`, every abelian scheme over `U_p` and `𝔾_m` are tame for `n`.
   Route: §2(d) with AbelianSchemesAndArithmeticModuli §A3.2 and the Kummer map.
7. *Definitions with their stated properties:*
   - 1.2(a), (b) (lisse, generisation maps) and 1.2(c), (d) (lifting over strictly local schemes,
     lisse kernels);
   - 1.3(a), (b);
   - 1.4(a), (b) and the coinvariants class (CSC/Top.lean lines 46–72 and CSC/Coinv.lean lines
     16–28, checked);
   - 1.5, 2.7, 2.8;
   - 3.9(a)–(d), 3.10(a), (b), (d), (e), 3.11(a), (b), 3.12(a), (b).

**General forms (final targets beside the filed ones).**

- *G1, duality away from the characteristic for abelian schemes over open curves over finite
  fields.*
  - Setting:
    - `X` a smooth projective geometrically connected curve over a finite field `𝔽_q` of
      characteristic `p`;
    - `U ⊂ X` a dense affine open with missing points `x_1, …, x_r` and fraction fields `K_i` of
      the henselisations (or completions) there;
    - `A` an abelian scheme over `U` with dual abelian scheme `A^t` and its Poincaré biextension,
      `A^t(U)` finitely generated;
    - `RΓ_c(U, A)` the fibre of `RΓ(U, A) → ⊕_i RΓ(Spec K_i, A)` on Mathlib's site (`A` through
      DIV-III 1.2).
  - Conclusions, for every prime `ℓ ≠ p`:
    - (a) `H^i_c(U, A)[ℓ^∞] = 0` for `i ≥ 3`;
    - (b) `H³_c(U, 𝔾_m) ≅ ℚ/ℤ`, by the sum of the local invariants;
    - (c) the pairing `H²_c(U, A) × A^t(U) → H³_c(U, 𝔾_m) ≅ ℚ/ℤ` by boundaries of the extensions
      that the biextension gives maps `H²_c(U, A)[ℓ^∞]` onto `Hom(A^t(U), ℚ_ℓ/ℤ_ℓ)`, with divisible
      kernel.
  - Sources: Milne, *Arithmetic Duality Theorems*, II, Proposition 2.6 (p. 169), Proposition 5.1(b)
    (p. 197), and Theorem 5.2 with its proof (pp. 199–200). Surjectivity and divisibility of the
    kernel hold with no finiteness hypothesis on Ш. The proof of Theorem 5.2(c) shows that the map
    from the `ℓ`-adic completion of `A^t(U)` into the dual of `H²_c(U, A)(ℓ)` is injective, and its
    diagram embeds the cokernel in `T_ℓ H¹(U, A^t)`, which is torsion-free. Dually, the map out of
    `H²_c(U, A)(ℓ)` is onto, with kernel dual to a torsion-free `ℤ_ℓ`-module of finite type, hence
    divisible.
  - Route: A1 and A3 with Kummer sequences for `A[ℓⁿ]` and the limit argument of that proof.
  - With the `p`-primary part (Milne, III, Theorem 8.2 (p. 290); Suzuki, Theorem 3.1.3 and
    Proposition 3.2.1), which belongs to Part II, G1 for all primes is the tree's form of the
    duality class. Filed 3.12(c) with 2.6(d) is the library's `ℓ`-part on `U_p`. Neither implies the
    other until G3 identifies `C(F)` with `RΓ_c`, so the filed statements stay final targets.
- *G2, the calibrated trace with no class hypothesis.* For every prime `p` and every proof `h` that
  the compact frame of `GM_p` is good, there is a calibrated trace for `h`, and it is rich. Route:
  the filed route of 3.11(c), with these replacements:
  - step 1 is SchemeAndStackFoundations §2.16 `curve_Gm_cohomology` for `Spec k[T, T⁻¹]`;
  - the torsion of `H²(ar)` is DIV-III's SSF addition;
  - steps 2–5 are as filed.

  This needs the complexes of CrystalsAndSyntomicWindowsPartVI §1(e) to compute Mathlib's
  `Sheaf.H`, which that design must fix. Filed 3.11(c) stays as filed.
- *G3, the comparison of the compact complex with étale compact support.*
  - Statement: for every coefficient pocket `F` over `U_p` that pulls (1.3(a)) with `F.U` torsion,
    `H^i(C(F)) ≅ H^i_c(U_p, F.U)` (EtaleCohomologyFoundations §F.2.5), naturally in `F` and
    compatibly with the long exact sequences. The same holds for the geometric pocket over `k`, and
    for the pockets `A_k` of the coinvariants class with the ends `k((T))`.
  - Route: the filed Comparison paragraph of §1, which is A1 for `ℙ¹_{𝔽_p}` with the points `0` and
    `∞`, then the step to completions (DefectOfValuedFields §4.1 and SchemeAndStackFoundations §2.15
    `etale_galois_comparison`).
  - Consequences: `Top(p, ℓ)` for every `ℓ ≠ p` (the top class) follows from A3. The coinvariants
    class follows from A3 with GaloisActionOnEtaleCohomology Layer 2 (DIV-III's Frobenius fibre). The
    filed 1.4 keeps both as classes.
- *G4, the trace for `𝔾_m` on every open curve.*
  - A4 for every smooth geometrically connected affine curve `U` over `𝔽_q`, with the further clause
    that `tr : H³_c(U, 𝔾_m) → ℚ/ℤ` is an isomorphism (Milne, II, Proposition 2.6, p. 169, where
    compact support is the same fibre over the local fields).
  - The filed hypothesis `H¹(U_k̄, 𝔾_m) = 0` serves the filed route only, to make `∂` onto
    `H¹_c(U_k̄, 𝔾_m)`. The design should either keep it or define the degree through Pic of the
    compactification.
  - The sign of the calibration must be fixed against the filed Check `u = (T, 1)`.

## Suppliers

On main (sections read):

- EtaleCohomologyFoundations:
  - §0.7 (`supportLocalization`, the triangle `j_!j^* → id → i_*i^*`);
  - §0.11 (smooth trace and curve duality over a base, for constructible coefficients of finite Tor
    amplitude);
  - §F.0.1 (the carrier, geometric stalks and `Sheaf.IsLocallyConstant`) and §F.0.2;
  - §F.2.5 (`RΓ_c` through `Ra_!`, computed by a compactification);
  - §F.3 (`affineArtinVanishing`, finiteness) and §F.3.0.
- ArithmeticGaloisDuality §R02.4.5 (finite compact support and function-field Poitou–Tate in Galois
  form, with the invariant map on `H³_c(G_{F,S}, μ_m)`) and §R02.2.1. AGD already cites ECF, and
  neither ECF nor GAEC cites AGD, so A3 and A4 add no cycle.
- SchemeAndStackFoundations:
  - §2.1 (pullback, direct images, adjunction);
  - §2.11 (`hilbert90`, Kummer, `finite_pushforward_exact`);
  - §2.15 (`gabber_affine_proper_base_change`, `etale_galois_comparison`, `etale_cohomology_limits`);
  - §2.16 (`curve_Gm_cohomology`).
- GaloisActionOnEtaleCohomology §2.5 (Hochschild–Serre over a field).
- DefectOfValuedFields §4.1. A henselian field is separably algebraically closed in its completion,
  and close separable polynomials have the same splitting field: the step to completions.
- AbelianSchemesAndArithmeticModuli §A3.2 (`[n]` finite locally free of rank `|n|^{2g}`, étale where
  `n` is invertible; `A[n]` finite étale there).
- EtaleHomotopyTypes §3.8a: prose only (its gap request, below).

Family roadmaps not on main. Each must precede this part in the merge order:

- NeronModelsAndHeights (DESIGN #45513): 1.1(a), 1.1(b).
- CrystalsAndSyntomicWindows (DESIGN #45528): 1.1(a), 1.1(b).
- CrystalsAndSyntomicWindowsPartVI (TARGET #45406, claimed): §1, (a)–(c), (e), (f), (i), with
  whatever ids its triage fixes. Its §1(e) cites "the Godement complexes of DIV-III §2(a)", the same
  stale citation (Risks).
- AbelianDualityAndLifting (DESIGN #45481): 1.1(a), 1.1(b), 2.3, 2.4, 3.6(a), 3.6(b), 3.6(d),
  3.6(e), and (Rig).
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (PR #8864, ORDER 537): 1.2(a)–(c); its SSF
  addition (torsion above the non-torsion locus) and its GAEC addition §2.7(a). These are cited
  through the layers named above until they are applied.

Additions. Each was searched in the pinned Mathlib and Tau Ceti, in the supplier's text, and through
`roadmaps grep` over main and the open heads.

- **A1, EtaleCohomologyFoundations §F.2.5.** Let `X` be proper over a field, `x_i` closed points
  with discrete valuation local rings, `j : U → X` the complement, and `F` torsion. Then `RΓ_c(U, F)`
  is naturally the fibre of `RΓ(U, F) → ⊕_i RΓ(Spec K^h_i, F)`.
  - Not stated. ECF §F.2.5 has only `Ra_!` with localization; ECF §0.7 has the triangles; AGD
    §R02.4.5 is the Galois-form fibre for finite `G_{F,S}`-modules, not the étale-sheaf statement.
  - Source: Milne, *Arithmetic Duality Theorems*, II, Proposition 2.3 and Lemma 2.4 (pp. 166–167),
    where compact support is defined as this fibre; III, Lemma 8.1 (p. 289) for henselian versus
    complete fields.
  - The filed route (localization triangle, Gabber, limits) stands.
- **A2, EtaleCohomologyFoundations §F.0.1.** On a locally noetherian scheme, an étale sheaf of sets
  with finite stalks is locally constant if and only if all its generisation (specialization) maps
  are bijective.
  - Not stated in ECF. Tau Ceti has the carrier `CategoryTheory.Sheaf.IsLocallyConstantIn` but no
    specialization maps on étale stalks.
  - EtaleHomotopyTypes asks ECF for the constructible case (its "gap:constructible-set-subsheaves",
    SGA 4 IX 2.11).
  - Stacks Lemma 59.75.5 (Tag 0GJ7) is exactly the filed statement, under the weaker hypothesis
    that every quasi-compact open has finitely many irreducible components. Lemma 59.75.6 (Tag 0GKC)
    is the form for sheaves of `Λ`-modules. The filed route is the Stacks proof's outline.
  - The design should state A2 with the Stacks hypothesis and note that it also answers the second
    half of EtaleHomotopyTypes' request.
- **A3, ArithmeticGaloisDuality §R02.4.5, the étale-sheaf form on an open curve.** Let `U` be a
  smooth geometrically connected affine curve over `𝔽_q` and `F` lisse, killed by `ℓ` prime to `q`,
  with free stalks. Then:
  - `H^i_c(U, F)` is finite, and 0 for `i > 3`;
  - `#H³_c(U, μ_ℓ) = ℓ`;
  - `Hom(F, μ_ℓ) ≅ Hom(H³_c(U, F), H³_c(U, μ_ℓ))`, naturally;
  - `H³_c(U, F) = H²_c(U_k̄, F)_φ`;
  - `H²(U_k̄, F) = 0`.

  Not stated anywhere: AGD has the Galois form, and ECF §0.11 has geometric curve duality without
  Frobenius. Source: Milne, II, Theorem 3.1 and Corollary 3.3 (p. 177). The filed route (A1, GAEC
  Layer 2, ECF §§0.11, F.3, F.3.0) stands.
- **A4, ArithmeticGaloisDuality §R02.4.5, the trace for `𝔾_m` on `H³_c`.** Not stated:
  - AGD has the invariant map for finite coefficients only;
  - HeightsRationalPointsAndObstructions §3.9c uses `H³_c(U, 𝔾_m)` over number fields as a step and
    states nothing over function fields.

  Source: Milne, II, Proposition 2.6 (p. 169). See G4 for the generality.

Mathlib and Tau Ceti, checked in the pinned copies:

- Mathlib:
  - `CharacterModule` (Algebra/Module/CharacterModule.lean) with
    `CharacterModule.dual_surjective_of_injective`,
    `CharacterModule.exists_character_apply_ne_zero_of_ne_zero` and
    `CharacterModule.eq_zero_of_character_apply`;
  - `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`;
  - the instance `Subsingleton (Pic R)` for GCD domains (RingTheory/PicardGroup.lean);
  - the five lemmas `MonoidHom.*`, `LinearMap.*` of Algebra/FiveLemma.lean.
- Tau Ceti:
  - `LaurentPolynomial.instIsPrincipalIdealRing`;
  - `TauCeti.AlgebraicGeometry.LineBundleClass.specEquivPic` and `…subsingleton_spec`;
  - `AlgebraicGeometry.Scheme.GmEtale`;
  - `CategoryTheory.Sheaf.IsLocallyConstantIn`;
  - `CategoryTheory.NatTrans.resolution` (a functorial Godement-type resolution; see Risks).

## Consumers

- AbelianDualityOnToriPartII (TARGET #45409): filed §§1, 1(d), 3(c), 4(b), 5, 5(b), 6(a)–(d), 8,
  8(e), 9(a), 9(b), 9(d), 9(e), 10(c)–(e), 11(b)–(d), 12(c).
- FunctionFieldLeadingTerms (TARGET #45410), as "DAS I": §§1, 1(a)–(c), 2(a), 3(a)–(c), 7(b), and
  §§1–3, 7 in its entry list.
- FunctionFieldLeadingTermsPartII (TARGET #45411): §§5(a), 5(c), 6(b), 8(a), 9(e). It applies the
  duality class in its §12.
- FunctionFieldLeadingTermsPartIII (TARGET #45412): §6(b) (as "DAS I").
- FunctionFieldLeadingTermsPartIV (TARGET #45413): the closed terms of the tame, top and duality
  classes (provenance).
- DivisorClassesOnSurfacesOverFiniteFields §10.7 (PR #8015), through the family. This is prose
  there: DIV proves its joint through Kato–Trihan (its §5.3) and cites nothing of this family.

## Sources

All are recorded in `packages/AbelianDualityOnTori/sources.toml`, all certified:

- **OAI26lib**: OpenAI, the formal library of github.com/openai/math, commit 25d68c0, folder
  lean/OAI.
  - Apache-2.0, machine-written, not refereed, read as text (author-page).
  - Keyed by CompactSupportDuality/Spec.lean.
  - Assembly/BirchSwinnertonDyer.lean, CompactSupportDuality/{Away, Trace, Duality}.lean and
    CompactSupportCohomology/{Top, Coinv, LisseGen, Tame}.lean were read at the same commit.
  - Same key as the family's other manifests.
- **OAI26TCD**: OpenAI, *The Tate conjecture for divisors in positive characteristic*, December 19,
  2026 edition (author-page). Theorem 1.2 (p. 2); §13.2.1 (p. 64), which takes duality over the
  locus of good reduction from Suzuki (Proposition 3.2.1, Theorem 3.1.3) and from Milne, III,
  Lemma 8.1 and B.4–B.5.
- **MilneADT**: J. S. Milne, *Arithmetic Duality Theorems*, 2nd ed., 2006, author's electronic
  version (open). Locators:
  - II, Proposition 2.3 (p. 166), Proposition 2.6 (p. 169), Theorem 3.1 and Corollary 3.3 (p. 177),
    Proposition 5.1 (p. 197), Theorem 5.2 (pp. 199–200);
  - III, Lemma 8.1 and Theorem 8.2 (pp. 289–290).
- **Stacks**: the Stacks project, Étale Cohomology, Lemmas 59.75.5 (Tag 0GJ7) and 59.75.6 (Tag 0GKC)
  (open).
- **Suz20**: T. Suzuki, *Duality for cohomology of curves with coefficients in abelian varieties*,
  Nagoya Math. J. 240 (2020), arXiv:1803.09291v4 (open). Theorem 3.1.3 (p. 40) and Proposition 3.2.1
  (p. 41), numbered as in v4, which the manuscript cites. It is for G1's `p`-part and Part II.

No text was missing; no `needs-references.toml` was written.

## Risks

- **Stale family citations.** The filing and its siblings (CrystalsAndSyntomicWindowsPartVI §1(e),
  FunctionFieldLeadingTerms) cite a "DIV-III §2" library site with Godement cohomology and a bridge
  to `Sheaf.H`, and DIV-III classes (RE), Hochschild–Serre and (LB). DIV-III's design states none of
  these.
  - This design must use the remap under Boundaries.
  - CrystalsAndSyntomicWindowsPartVI must decide on which complexes its pockets live. Tau Ceti's
    `CategoryTheory.NatTrans.resolution`, with the stalk functors of Mathlib's points of the étale
    site, gives a functorial Godement resolution; that its sections compute `Sheaf.H` is a lemma
    the CSW VI design must plan.
  - Until then G2 and G3 depend on that choice.
- **Unapplied additions of another roadmap PR.** §8(e), G2 and A3 use DIV-III's SSF and GAEC
  additions, whose ids collide with other open PRs (`roadmaps overlaps`: SSF §2.28 also in #7685).
  Cite them by layer until applied (the family's rule).
- **Ordering.** NeronModelsAndHeights, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI
  and AbelianDualityAndLifting are designs or targets not yet in ORDER.txt. This part must follow
  all of them and DIV-III, and precede Part II and FunctionFieldLeadingTerms I–IV. A *Needs:*
  citation of FunctionFieldLeadingTerms §7 (filed under Deep terms) would close a cycle: keep it in
  prose.
- **The library's object versus the tree's.** The Lean has no comparison of `C(F)` with `RΓ_c` (filed
  §1). Until G3 is proved, the top and coinvariants classes are hypotheses applied in 3.11 and 3.12,
  not theorems. G3 itself needs A1 for `ℙ¹` and the step to completions.
- **Machine-written sources.** OAI26lib and the manuscript are not refereed. The library's locators
  that were not read (most Source lines of §§1–10) are unverified; those read (Spec, Away, Trace,
  Top, Coinv, ASM) are exact. The `p`-part behind Part II rests on Suzuki and Milne III, which are
  heavy (flat duality, perfect group schemes), but no statement here needs them.
- **A4's hypothesis and sign.** The calibration sign and the hypothesis `H¹(U_k̄, 𝔾_m) = 0` must be
  checked (G4).

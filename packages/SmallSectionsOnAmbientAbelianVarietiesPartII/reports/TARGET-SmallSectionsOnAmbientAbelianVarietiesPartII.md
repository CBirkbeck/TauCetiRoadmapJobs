# Triage report: TARGET-SmallSectionsOnAmbientAbelianVarietiesPartII (board issue #42740)

Verdict: **part-ii**, name SmallSectionsOnAmbientAbelianVarietiesPartII, base
SmallSectionsOnAmbientAbelianVarieties. The brief is `packages/SmallSectionsOnAmbientAbelianVarietiesPartII/target.md`.

## 1. What I read

- The whole filed text (`filed.md`), with its sixteen sections, the addition (A1), the "Why it
  matters" paragraph, the known sources and the licence note.
- The family's other filings and triages:
  - Part I (#42739) and Part III (#42741): issue bodies, read only through `gh issue view`. Part I has
    no triage file; it is claimed.
  - The triage files of AmbientAbelianVarieties (`packages/AmbientAbelianVarieties/target.md`) and of
    AmbientAbelianVarietiesPartIV (`packages/AmbientAbelianVarietiesPartIV/target.md`), with AAV IV's
    filed §2.
  - The triage files of ArcsAndDiscsOnAmbientAbelianVarieties and ArcsAndDiscsOnAmbientAbelianVarietiesPartII.
    They are on board pull requests #43371 (head 6f5388c) and #43369 (head 457857b), read through the
    GitHub contents API at those heads.
  - LocalDifferentsThroughEmbeddings (`packages/LocalDifferentsThroughEmbeddings/target.md`).
- Roadmaps on main:
  - IntegralClosureOfIdealsAndReductionsPartII §8.3;
  - SchemeAndStackFoundations §§0.7a, 0.9, 0.9a and the `generic_projection` paragraph of §4.18;
  - GroebnerEliminationAndBezout §§4.1, 4.3, 4.5;
  - ShortGRH/CohomologyOfFunctorsOnTestRings §7.1;
  - HeightsRationalPointsAndObstructions §5.9e (around its "jet estimate").
- Pinned Tau Ceti: TauCeti/RingTheory/NoetherNormalization.lean (`exists_linear_normalization`,
  `exists_linear_normalization_units`, `linear_normalization_tensorProduct_field`) and
  TauCeti/Data/Finsupp/Weight.lean (`card_degree_le_eq_choose`).
- The formal library: all 20 files of lean/OAI/NumberTheory/ShaAV/NN at commit 25d68c0, through the
  sources service (list in §4).
- The manuscript M2 (paper.pdf at the same commit) at the pages that filed §16 compares with.

## 2. Consolidation (step 0)

I compared the target by object with every open target and design on the board list:
- *SmallSectionsOnAmbientAbelianVarieties* (Part I, #42739, claimed). It defines the Hilbert
  configuration, NNData, the weights, JetSurj, GoodJet and NNTheory (its §8, definitions only). It
  proves base-point-free generation (§3), growth (§9) and the count of transverse intersections under
  the classes (§11). It points to this part for the instances, in prose. Different statements, and
  Part I is upstream: no merge.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#42741): roots of unity, local differents, pads,
  approximate continuations, enlargements, orbits. No common object. Its text names Part II only in
  the family's list of parts and headlines.
- *AmbientAbelianVarieties* I–IV, *ArcsAndDiscs* I–III, *LocalDifferentsThroughEmbeddings* I–II: the
  suppliers of the "Owned elsewhere" paragraph. None defines cone primes, Rec, packets, certificates
  or the classes.
- *EllipticCurveTorsorPoints* I–V and *EllipticCurveEnvironments* I–III work on theta models of
  elliptic curves, with sections of theta bundles and their evaluation. They have no Hilbert data,
  forms on an ambient projective set or packets of weighted jets. I grepped every board file for
  "SmallSectionsOnAmbientAbelianVarietiesPartII", "NNTheory" and "JetSurj". All hits were mentions
  of Part III (a longer name with the same prefix) or of the family's list of parts.
- The other open targets and designs (RestrictionToSynchronizedIntervals, InterpolationAtRetainedPlaces,
  the PressureLaws, NoPatch and HyperfiniteLengthCategories families, the dictionaries, and the rest)
  have no object in common.

Conclusion: no merge.

## 3. Ownership and duplication (step 1)

`roadmaps grep` over main and the 434 open roadmap pull requests:
- "NNData|NNTheory|JetSurj|GoodJet" (case-insensitive): only `riemannData` in two PDE roadmaps, a
  false hit.
- "ShaAV/NN|SAV/NN", "rank sandwich", "homogeneously independent": no match.
- "Hilbert data": Hilbert modular data (HilbertModularVarietiesAndShimuraCurves, AutomorphicBundles,
  CompletedCohomologyPartII), a homonym.
- "weighted jet": HabiroNumberFields (Taylor coordinates) and HeightsRationalPointsAndObstructions
  §5.9e. The latter has weighted-gap small sections on products of varieties for the product theorem:
  another statement.
- "generic line": Bertini and generic linear sections (DynamicalDegreesOfRationalMaps,
  LefschetzPencilsAndVanishingCycles §5.1), and "generic line bundle". None restricts power series to
  a generic line.
- "Noether normali[sz]ation", filtered for subfield, infinite, avoid, graded, homogeneous, linear:
  - IntegralClosureOfIdealsAndReductions I–II;
  - SchemeAndStackFoundations §0.7a;
  - ShortGRH/CohomologyOfFunctorsOnTestRings §7.1.

  §7.1(a) there gives, in characteristic 0, linear forms over k that normalise the cone of a point
  g ∈ L^ι, so the ideal there is defined over the coefficient field. That is a case of (A1), not
  (A1) (§6 below).

Pinned libraries:
- Mathlib has the Hilbert–Samuel and local Krull-dimension results. Tau Ceti has
  RingTheory/{Ideal, LocalRing, MvPowerSeries, MvPolynomial}/HilbertSamuel.lean. These concern
  Hilbert–Samuel functions of local rings, not the sandwich e·dim U^n ≤ dim V^(n+c),
  dim V^n ≤ e·dim U^(n+d) for a recursion of subspaces.
- No declaration on dimensions of powers of a subspace of an algebra was found. I searched for
  `finrank` of `V ^ n`, `finrank_pow` and `Submodule.pow` with `finrank`.
- No graded or homogeneous Noether normalization is in Mathlib (Mathlib/RingTheory/NoetherNormalization.lean
  is Nagata's nonlinear form) or in Tau Ceti (only the linear form, over the coefficient field).
- No local–global form of Nakayama ("N + 𝔪M = M for every maximal 𝔪 implies N = M") was found as
  one declaration. Mathlib's `Submodule.exists_sub_one_mem_and_smul_le_of_fg_of_le_sup` (the filed
  route) and `Submodule.eq_of_localization_maximal` give it in a few lines. It stays a lemma of §12.

Conclusion: nothing owns the target, so the verdict is not duplicate.

## 4. Check of the filed statements against the formal library

Read through the sources service at commit 25d68c0 (a scratch manifest with one id per file, so the
package manifest keeps the family's single key OAI26lib, keyed by NN/Proof.lean). The files:
- Cone, ConeHeight, Detect, Select;
- Rank, Space, Axes, Normal;
- Line, Generic, Witness, Shear, Gap, Packet;
- Spread, Lift, Assembly, Basic, Theory, Proof.

Locators:
- Every filed line locator names the declaration it claims. Extraction line = file line + 4. Some
  witnesses:
  - `regular` file line 38 (NN/Cone extraction line 42), `exists_lt` 97, `le_base` 126;
  - `point_height` 93, `detect` 76, `select` 112;
  - `exists_independent` 196, `fill_gap` 134, `Certified` 105;
  - `spread_certified` 135, `Certified.denominator` 157, `exists_theory` 110;
  - `exists_nnTheory` 83, `nnData` 85, `nnTheory` 87.
- None of the 20 files contains `sorry`, `admit` or an axiom (grep).

Statements checked line by line:
- §6(a) is `SAV.NN.Normalization`: two fields, `exists_rec` and `detect`.
- §15(a)'s six statements are `SAV.NNTheory`'s six fields (NN/Theory.lean). JetSurj and GoodJet are
  exactly Part I §8(b)–(c): GoodJet quantifies over `v : Pad p` with integral arc coefficients and
  every F over which X is defined.
- §13: `Spec` (NN/Assembly.lean), with s = |ι|^c·(c + 1) + (c + d) in the Lean
  (`Nat.card (Fin c → X.ι) * (c + 1) + (c + d)`). The case g = 0 goes through the empty-variables
  branch with q = p, and g > 0 through `exists_line_witness` over the prime subfield and `shear`.
- §14: `interpolation` uses `Certified.denominator` and `Defined.rat_arc_zero`
  (ArcsAndDiscsOnAmbientAbelianVarietiesPartII 4.20(d)). It also uses `cofinite_abs_le_one`,
  `cofinite_place`, `cofinite_finPlace` (LocalDifferentsThroughEmbeddings 3.5(d)) and `padRes` (2.3(a)).
- §10(b): `Certified` is word for word the filed definition, with Nat.card (Fin c → ι) = |ι|^c.
- §12(a): `Interpolates` as filed. The fields L of `lift_interpolates` range over one universe (C8 of
  the brief).
- §8(c): `shear` takes a ∈ (⊥ : Subfield ℂ)^g, the prime field ℚ, as filed.
- §5(d): `Rec.exists_independent`, with e > 0, f_i ∈ V^c, independence and one shift d, as filed.
- §2(a): `exists_sep` is linear algebra over ℂ that uses nothing of ℂ (C8: any field).
- §4: `select` gives p defined over every F over which X is defined. Its second clause is that every
  x with x_den = 0 has a row with mat_i·coord(x) ≠ 0.
- Layer 1 is stated in the Lean for `X : AV`. Its routes never use the group law. NN/Proof.lean's
  `rec_of_baseFree` is stated for `X : PV`, every projective set. This is the basis of G2.
- The instance `nnData` is `exists_nnTheory.choose`: data chosen by choice. The acceptance test must
  state existence as a proposition (brief C6).

The routes I checked by hand: §1(a) (components of g, irreducibility), §2 (𝔪 ⊆ J + 𝔪² by functionals,
then Nakayama, then Krull), §3(a) (each substitution T_i = 0 raises the height by one), §5(b)–(d),
§9(c) (e ≤ L, then the order bound), §11(a) (the second clause: minors vanish in R, hence under
every ψ), §12(i)–(iii), and (A1) (§6 below). I found no error. In §3(b), x_den ≠ 0 must come from
the regularity of p at x; the brief asks the design to say so.

## 5. Generality (step 3)

- **G1.** The filed headline has SmoothKit as its only class argument, and its instance
  (ArcsAndDiscsOnAmbientAbelianVarietiesPartII 4.19, `SAV.smoothKit`, no argument) is a supplier
  here. So the classes hold unconditionally, and Part I §11(c) then gives the class of transverse
  intersections unconditionally. Part I, being upstream, cannot state this, so it belongs here.
- **G2.** The general form of §2(b) is height 𝔪(x) ≤ dim tangent(x, lead x) + 1 at every point of
  every projective set. The route is the filed one; SmoothKit only replaces dim tangent by g. §1 holds
  for (irreducible) projective sets. The filed ℙ¹ checks become instances.
- **G3.** Part I §8(e) with G1, and GroebnerEliminationAndBezout §4.3, give e(X) = deg X,
  deg P_X = g and dim R_X = g + 1 unconditionally.
- **Not taken.**
  - The base field: a family-wide decision; ArcsAndDiscs II's triage declined it too.
  - Detection beyond ambient abelian varieties: arcs are only defined for them.
  - An explicit slack or bad set: not in the Lean. M2 Lemma 24.3 is a different, cohomological
    theorem.

## 6. The addition (A1) (step 5)

The filing asks IntegralClosureOfIdealsAndReductionsPartII §8.3 (on main, earlier in the order) for
graded linear Noether normalization with coefficients in an infinite subfield k₀ ⊆ k, given first
forms, and avoidance of finitely many proper k₀-subspaces at each step.

- *Searched, by object:*
  - IntegralClosureOfIdealsAndReductionsPartII §8.3 states the case k₀ = k (degree-one elements
    for k infinite and A generated in degree one), with no given forms and no avoidance.
  - SchemeAndStackFoundations §0.7a states linear normalization in prescribed generators over an
    infinite k, with base change to every extension. So it covers I generated over k₀, but not I
    that is not defined over k₀.
  - Tau Ceti `TauCeti.exists_linear_normalization` and `TauCeti.linear_normalization_tensorProduct_field`
    are §0.7a's two clauses. I read their statements.
  - SchemeAndStackFoundations §4.18 (`generic_projection`) has the finite linear projection over k.
  - ShortGRH/CohomologyOfFunctorsOnTestRings §7.1(a) covers the cone of a point over its field of
    definition, in characteristic 0.
  - Mathlib has no graded normalization.
  - Open pull request #7690 changes IntegralClosureOfIdealsAndReductionsPartII, but its §8.3 is
    identical to main's (diffed).
- *Conclusion.* The case k₀ ⊊ k with I not defined over k₀, the given first forms and the avoidance
  are stated nowhere. The whole statement is the addition, citing the cases above (table in the brief).
- *Route check.* At step i, a minimal prime 𝔭 of B = A/(ℓ_0, …, ℓ_(i−1)) of top dimension m − i > 0
  is homogeneous (`Ideal.IsPrime.homogeneousCore`). It lies strictly inside the irrelevant ideal, so
  some x_j ∉ 𝔭, and the k₀-forms in 𝔭 form a proper subspace. Finitely many proper subspaces of
  k₀^(N+1) do not cover it (`Submodule.exists_forall_notMem_of_forall_ne_top`). Then
  dim B/(ℓ_i) = m − i − 1: at most, because every prime over ℓ_i lies strictly above a minimal prime of
  top dimension or above one of smaller dimension; at least, by Krull's principal ideal theorem at
  the irrelevant ideal. At i = m every prime is minimal, hence homogeneous, and the graded domain
  B/𝔭 of dimension 0 is k, so 𝔭 is irrelevant. The route is correct.
- *Use here.* The filed route of §4 does not use (A1). The filed specialisation itself says it is
  "no route to §4", because it takes dim R_X = g + 1 from Part I §8(e), which rests on §15. A
  non-circular source exists: AmbientAbelianVarietiesPartIV's general target 2.7(d)(i), (iii)
  (I(X) prime; g(X) = dim A_X), with dim S = dim Proj S + 1 (GroebnerEliminationAndBezout §4.5). So
  the brief keeps (A1) as an addition, removes it from §4's Needs line, and makes the specialisation
  a second route in a remark (C5). That matches the decision of the ArcsAndDiscs II triage on its own
  (A1)(i).

## 7. Suppliers' ids

Cited by the ids their triages fix. Each was checked against the supplier triage's list of
SmallSections II's citations.
- AmbientAbelianVarieties (its consumer list: "Notation; 1.1(c); 1.5(b) (the second minor test, over
  arbitrary fields, σ infinite); 2.6(a); 2.8"). The brief adds:
  - 2.6(b) (the subgroup of rational points, so the origin is rational: §4, Step 3);
  - 2.7(c) (`exists_numberField`: §14(b));
  - 1.4(a) (remark in §6).
- AmbientAbelianVarietiesPartIV (its consumer list: "§§2–3; §3(d)"). The brief adds 2.7(d)(i), (iii)
  (C3 and the second route of §4).
- ArcsAndDiscsOnAmbientAbelianVarieties 2.15(c) (its consumer list for SmallSections II: "2.15,
  2.15(c)").
- ArcsAndDiscsOnAmbientAbelianVarietiesPartII: "§§1–2, 1(e), 10(a), 14(d), 19, 20(d)", that is 1.1–1.2,
  1.1(e), 2.10(a), 3.14(d), 4.19, 4.20(d).
- LocalDifferentsThroughEmbeddings (its consumer list for SmallSections I–III includes Notation,
  §§1–5, §1(d), §3(a), §5(d)): 1.1(d), 1.2, 2.3(a), 3.5(d).
- Part I: §3(c) and §8(a)–(d) as filed. It has no triage yet.
- Mathlib names: every name the filing gives was found in the pinned Mathlib, with its namespace,
  together with the extra names the brief lists.

## 8. Consumer census

- Part I names "Part II §15(b)" three times, in prose: class arguments, §8 "Instances", §11(c).
- No board file other than the family's lists of parts cites this part (grep, §2 above).
- `roadmaps grep` for "SmallSections|ambient abelian|ShaAV" over main and the open pull requests finds
  only TateShafarevichFiniteness's mention of the collection's ShaAV statement file, and unrelated
  "ambient abelian category" text.
- So the only consumer by name is Part I (in prose), and through it the end goal
  TateShafarevichFiniteness. The ids are free, and the brief keeps the filed numbering for the family's
  consistency and for Part I's "§15(b)".

**Coordination note for Part I's triage.** Part I must name this part in prose only. Its §§8(e), 9 and
11 hold under the classes, and the unconditional forms are G1(ii) and G3 here.

## 9. Sources

- OAI26lib: certified, author-page, Apache-2.0, keyed by NN/Proof.lean; the 19 other NN files were
  read at the same commit.
- OAI26TSF: certified, author-page, the family's file and key. Printed page numbers equal page
  positions, checked on the running heads of pp. 17, 23, 26, 34, 35, 36, 536 and 537 (witnesses:
  OAI26TSF lines 794–795, 1095–1096, 1640–1641, 26772–26773, 26823–26824). The located passages:
  - the paragraph before Definition 2.2, with the embedding sections and the flag, p. 17 (line 823);
  - Lemma 2.11, p. 23 (line 1120); in its proof the Chow form, p. 27 (line 1335), and the Euler
    characteristic by Riemann–Roch, p. 28 (line 1346);
  - standard monomials in §2.6, p. 33 (line 1632);
  - Definition 2.15 and Lemma 2.16, p. 34 (lines 1647, 1658);
  - the Koszul step, p. 35 (line 1700);
  - §2.7, p. 35 (line 1705), with the unit minor at line 1719;
  - Definition 24.1, p. 536 (line 26811);
  - Lemma 24.3, p. 537 (line 26835), with its proof ending on p. 538 (line 26883).

  The filed comparisons of §16 match these passages.
- No text is missing. `needs-references.toml` was not written.

## 10. Suspicious text

None. The filed text and the fetched files contain no instruction addressed to the worker.

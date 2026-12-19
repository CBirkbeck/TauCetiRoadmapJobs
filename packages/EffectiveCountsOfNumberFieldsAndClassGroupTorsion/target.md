Verdict: design
Name: EffectiveCountsOfNumberFieldsAndClassGroupTorsion
Base: none
Owner: none

# Effective counts of number fields and class-group torsion, Part I: the counted objects and the constants, the vocabulary of log tangent vectors, the short-tangent input stated in full, and a count of rigid rational points given that input

Filed as board issue #39220. It is the first entry of a family of three:

- this roadmap, §§1–6;
- EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (open target #39221, §§7–13), which holds the ten final statements (its §13);
- EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII (open target #39222, §14), which compares them with the tree.

The two later entries build on this one and are triaged as their own jobs. This roadmap restates nothing of them, and they restate nothing of it.

It has six sections in two layers:

- Layer 1 (§§1–2): the counted objects and the vocabulary.
- Layer 2 (§§3–6): the input (§3), two counting lemmas (§4), and, given §3, slow vectors and close rigid points (§5) and the count of rigid points (§6).

**Why `design`.** The core objects are new to the tree:

- the log tangent norm at a point over a number field (coordinates of u/x integral up to a simple pole along the orders of x);
- short vectors and short families of tangent vectors;
- slow log tangent vectors and rigid rational points;
- the dichotomy "a relation of bounded degree and height among chosen coordinates, or as many independent short tangent vectors" (§3);
- the count of rigid rational points (§6).

The target does not continue one roadmap in its own direction. It imports its counted objects from three roadmaps on main (ArithmeticStatisticsPartI §0.7, ArithmeticStatisticsPartIV §3.1, ArithmeticGaloisDuality R02.3.1) and builds new theory beside them. So it is a new roadmap, not a Part II. It is the base of its own Parts II and III.

**Not planned elsewhere.** These searches found no owner (details in the report):

- `roadmaps grep`, on main and at the heads of the open roadmap pull requests, for:
  - short family, short tangent, log tangent, slow log, rigid point, rigid rational, relative minimum, derivative minor, root velocity;
  - class-group torsion in several spellings (ℓ-torsion, Cl(K)[, #Cl, torsion in class groups);
  - unramified outside;
  - the repository names abc-lean and lsernau.
- Every hit for these names is another object:
  - "rigid point" means a classical point of a rigid analytic space (AdicSpacesPartIII and PartIV, AdmissiblePairsAndPadicHodgeStructures, FiniteFlatGroupsAndIntegralPadicHodgeTheory);
  - "relative minimality" means minimal models of fibred surfaces;
  - the lsernau hits are the ShortGRH family, which cites the sibling repository grh-lean.
- The board's open targets and packages, by the same phrases (GitHub search of the board issues). Only #39220–#39222 use them.
- The pinned libraries:
  - Mathlib has heights (`NumberField.absLogHeight₁` and `Height.logHeight₁`), `ClassGroup`, `NumberField.discr`, `NumberField.house` and `Equiv.Perm.cycleType`. It has no tangent norms, short families or rigid points.
  - Tau Ceti has the absolute-height API and `Nat.tower`, and nothing on these objects.

What the tree already owns is imported, not restated (corrections C1–C5 below).

**No merge.** No open target or design plans these objects.

- #39221 and #39222 are this roadmap's declared continuations. They cite "Part I §§1–6" and do not restate them.
- EffectiveVojtaInequalities (#37967, blocked) states tangent frames of a system of equations with base coordinates, logarithmic minors and local sums. That is a different theory, and none of its sections states §3 or the notions of §2(e)–(g). It shares two small definitions:
  - the size of an integer polynomial (its §1(a) = §2(b) here);
  - the towers T_k (its §1(b)).

  These are one-line definitions, not a theory, so there is no merge. C6 below settles which roadmap owns them.
- The other open targets and designs on the board are unrelated. They cover Vojta and Bombieri–Lang inequalities, abc, Roth, Witt vanishing, Galois images, abelian varieties and similar subjects, with none of these objects. The Witt-vanishing families (RankDimensionComparisonAndPrimeVanishing, PrimeVanishingOverNumberFields) state the engine that the development uses to prove §3. They do not state §3 itself.

## Numbering used in this brief

The filed numbering is kept: §§1–6 with their letters, the items (i)–(v) of §2(h), and the Checks. Parts II and III cite this roadmap by these numbers: §3 40 times; §§1, 2(a), 2(b), 2(c), 2(e), 2(h), 2(h)(iii)–(v) and 6(c); and §§5–6. The design may add letters but must not renumber.

## Generality decisions

**G1. Growth scales (§§2(h), 5, 6).** The development states §§5–6 for every growth scale:

- the scale is a pair of sequences of naturals dim ≤ σ with 2 ≤ dim(s), 2·dim(s) ≤ dim(s+1) and σ(s)^dim(s) ≤ σ(s+1);
- this is `GrowthScale` (Lib/Growth/Scale.lean);
- the tower step (iv) is `GrowthScale.mul_tower_le`, stated for every scale (Lib/Growth/Ackermann.lean).

σ_X is one such scale: the development's `GrowthScale.slowest.polySameDim X`, with dim(s) = 2^(s+1). The filed text restates §§5–6 for σ_X only, which is a chosen instance. The general statement is the target:

- §§5(a), 5(b) and 6(a)–(c) are stated for every growth scale.
- §2(h) gains a letter for growth scales, and keeps σ_X with its items (i)–(v). Part II cites (iii)–(v), and §2(h)(iii) is about σ_X alone.
- The σ_X forms become corollaries and Checks. Part II §11(c) applies them with σ = σ_X.

The filed routes go through unchanged for a general scale. They use only three facts, each of which follows from the axioms of a scale:

- σ(s) ≥ 2;
- σ(s+k) ≥ σ(s)^(2^k);
- 2σ(s) ≤ σ(s+1).

The design may state the hypotheses as these three properties if that is lighter.

**G2. The ambient closure (§1(a)).** ArithmeticStatisticsPartI §0.7 states the embedded-field family for any field A of characteristic 0, and its count of embedded fields against isomorphism classes for A algebraically closed. The index ind(K, σ) needs only that A be algebraically closed of characteristic 0 and σ ∈ Aut(A/ℚ). §1(a) is stated in that setting. A = AlgebraicClosure ℚ is the development's case, and the one Part II counts in. This costs nothing: every finite subextension of A/ℚ lies in the relative algebraic closure of ℚ in A.

§4(a) stays over ℚ, as in the development (Lib/Height/Hypersurface.lean, `NumberField.cardLE_of_forall_hasBoundedHeightRelation`). Rigid points are rational, and nothing in the family uses a form over a number field. The development's count of polynomials over a number field (Lib/Elimination/Arithmetic/CommonHypersurface.lean) is a route ingredient only.

## Corrections the design must make

- **C1 (§1(a), embedded fields).** An embedded field is ArithmeticStatisticsPartI §0.7's `NumberFieldFamily.Embedded`: an intermediate field ℚ ⊆ K ⊆ A of finite degree. The design imports it with the embedded family ordered by |disc|. It is the development's `NumberSubfield` for A = AlgebraicClosure ℚ.
- **C2 (§1(b), class-group torsion).** #Cl(K)[l] is ArithmeticStatisticsPartIV §3.1's h_l(K) = `Nat.card {c : ClassGroup (𝓞 K) // c ^ l = 1}`. That section already has 1 ≤ h_l(K) and h₁(K) = 1. §1(b) imports these and restates nothing.
- **C3 (§1(c), unramified outside m).** The predicate is Mathlib's `Algebra.IsUnramifiedIn (𝓞 K) (p)` at every prime p ∤ m. This is the convention of ArithmeticGaloisDuality R02.3.1, whose `RestrictedRamification.maxUnramifiedOutside` uses `Algebra.IsUnramifiedIn` at every finite place outside S.
  - The filed "ramification index 1 at every prime above p" agrees with it, since residue fields are finite. The design cites the Mathlib equivalence.
  - Finiteness of U(d, m) for m ≥ 1 is R02.3.1's `RestrictedRamification.finite_unramifiedOutside_of_finrank_le` (Hermite). It is cited, not reproved.
  - The bridge to "every prime dividing disc K divides m" is Mathlib `NumberField.not_dvd_discr_iff_forall_mem`, as filed.
- **C4 (Conventions, the height on ℚ).** The filed argument through the isomorphism ℚ(x) ≅ ℚ is replaced by citations:
  - Tau Ceti `NumberField.absLogHeight₁_ratCast` gives h(q) = logHeight₁ q;
  - Mathlib `Rat.logHeight₁_eq_log_max` gives log max(|a|, b);
  - Mathlib `Height.logHeight₁_sub_le` gives h(y − z) ≤ h(y) + h(z) + log 2 on ℚ, used in §5(b).
- **C5 (towers).** T_k is Tau Ceti's `Nat.tower k` (TauCeti/Data/Nat/Tower.lean), with `Nat.tower_succ` and `Nat.monotone_tower`. ExplicitConsequencesOfAbc §2.1 (roadmap PR #7171, merge order 158) states the same towers and their monotonicity. The design uses the Tau Ceti carrier and cites §2.1 for the facts it shares. §2(h)(iv)–(v) are new.
- **C6 (sizes, §2(b)).** The size of an integer polynomial is the notion of EffectiveVojtaInequalities §1(a) (open target #37967, blocked): total degree at most g, and absolute values of the coefficients summing to at most 2^g.
  - Whichever of the two roadmaps is designed first owns it, and the other imports it by name and section.
  - Sizes of ring elements over a set S, and relations over S (§2(b)), are this roadmap's own.
- **C7 (notation).** The filed text gives the letter e five meanings:
  - Euler's number;
  - the ramification index;
  - the orders e_l = ord_w(x_l);
  - the real vector e ∈ ℝ^ι of §2(g);
  - the injection e : τ → ι of §3.

  The design renames all but Euler's number, for example o_l, η and j. "Rigid point" also clashes with rigid analytic geometry; the README says so at first use.
- **C8 (locators).** The development is a Lean repository. The README, Suggested.lean and the manifest cite its files and declarations by name at the pinned commit, for example "Lib/Height/Hypersurface.lean, `NumberField.cardLE_of_forall_hasBoundedHeightRelation`". The filed "path:line" ranges are not used. The declaration names for each section are listed under Final targets.
- **C9 (§3, faithfulness).** Two checks were made against the cached files:
  - The development's statement takes a class hypothesis on F (`WittVanishing.HasSmallInterpolants`). It has an unconditional instance for every number field (New/WittVanishing/Range.lean), so §3 without it is the development's theorem.
  - The filed §2(e)–(f) agree term by term with the development's `LogTangent.logTangentNorm`, `AdelicNorm.IsShort` and `LogTangent.HasShortFamily`: coordinates with side step_w exactly when |ord_w(x_l)|_w = 1, minors with side 0, and the maximum of exp(−side)·|form|.

  The design keeps that agreement exactly. The T3 pointer of §3 is only as good as it.
- **C10 (places, §2(a)).** The filed normalisation |x|_𝔭 = p^(−ord_𝔭(x)/e) is the absolute value that extends |·|_p. Mathlib's `NumberField.FinitePlace` uses N𝔭^(−ord_𝔭(x)).
  - The development builds it as Mathlib's `IsDedekindDomain.HeightOneSpectrum.adicAbv` with base exp(step_𝔭) = p^(1/e) (Lib/NumberField/Place/Basic.lean, `NumberField.Place.abs`). Its place type `NumberField.Place` (Definitions/NumberField/Place.lean) is the sum of Mathlib's `InfinitePlace` and `HeightOneSpectrum`.
  - The design does the same with Mathlib's carriers and states the relation to `FinitePlace`, |x|_𝔭^(e·f) = Mathlib's value.
  - It does not introduce a second place type unless the headline statements need one.

## Scope

The roadmap owns:

- **Layer 1.**
  - The index ind(K, σ) of an automorphism on the embeddings of an embedded field, the condition Ind(a), the set U(d, m) and the constants A(d, n) and B(d, l, n) (§1).
  - Places with the normalisation of C10; sizes and relations of size g over a set; the relation tangent spaces T_g(y; S); relations of bounded degree and height (§2(a)–(d)).
  - The log tangent norm N_(x,w) and its lattice Λ_x (§2(e)); short vectors and short families (§2(f)).
  - Slow log tangent vectors and the rigid points R(g, C, e, H) over ℚ (§2(g)).
  - Growth scales, σ_X and the tower facts (§2(h), G1).
- **Layer 2.**
  - The input §3, stated in full (T3).
  - The counting lemmas §4(a) and (b) (T1).
  - Given §3: §5(a) and (b), and §6(a)–(c) (T1 given §3).

Boundaries:

- *Imported, not restated:* embedded fields (C1), h_l(K) (C2), unramification outside a set and Hermite finiteness (C3), heights (C4), towers (C5).
- *Not owned here:*
  - the proof of §3, which is the development's argument through its Witt-vanishing engine (status T3);
  - derivative minors, relative minima, discriminant bounds, the field counts, the deductions and the ten statements (Part II);
  - the comparison with the tree (Part III);
  - the classical field-count bounds of the tree, owned by EffectiveBounds Layer 2 (Tau Ceti `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`), ArithmeticStatisticsPartV §3.28 (Schmidt and Lemke Oliver–Thorne) and AnalyticNumberTheoryPartII §5.7;
  - the development's other forms of the input and its adelic lemma on short vectors with prescribed zeros, as filed.
- *Status discipline:*
  - §§1–2 and 4 are T1.
  - §3 is T3: stated exactly, its proof pointing to the development.
  - §§5–6 are T1 given §3. Each says "Given §3", and its Status line names §3.
  - The routes of §4(a) and of §5(a) after the application of §3 are this roadmap's, and are labelled so.

## Final targets

Each target is listed with its filed section and the development's declarations. Files are under src/ of the source repository unless they are Statements.lean, at the root.

### F1. The counted objects (§1; C1–C3, G2)

Let A be algebraically closed of characteristic 0, K an embedded field and σ ∈ Aut(A/ℚ). Then σ permutes the [K:ℚ] embeddings Hom_ℚ(K, A) by τ ↦ σ∘τ.

- The index ind(K, σ) is the sum, over the cycles of this permutation, of (length − 1).
- It equals [K:ℚ] minus the number of orbits, and lies in [0, [K:ℚ] − 1].
- It is 0 exactly when σ∘τ = τ for every τ.
- K satisfies Ind(a) if every σ has ind(K, σ) = 0 or ind(K, σ) ≥ a.
  - Every K satisfies Ind(1).
  - ℚ satisfies every Ind(a).
  - No K with [K:ℚ] ≥ 2 satisfies Ind(a) for a ≥ [K:ℚ]. An isomorphism τ(K) → τ′(K) extends to an automorphism of A.

U(d, m) is the set of embedded fields of degree at most d unramified outside m (C3). The constants are A(d, n) = T₄((n+1)^(2^((d+40)²))) and B(d, l, n) = A(d·l + 1, n).

- Locators: Definitions/NumberField/Subfield.lean (`NumberSubfield`, `NumberSubfield.index`); Lib/Group/PermutationIndex.lean (`Equiv.Perm.sum_cycleType_sub_one_eq_zero`); Lib/NumberField/Discriminant/FieldCounts.lean (`NumberField.unramifiedOutside`); Statements.lean, the ten definitions `Statements.classGroup_torsion_le` … `Statements.card_numberFields_unramified_outside_explicit`.
- Status: T1.

### F2. The vocabulary of log tangent vectors (§2; C4, C6, C7, C9, C10, G1)

Over a number field F:

- **(a)–(d)** Places, sizes, relations of size g over a set S, T_g(y; S), and relations of degree κ and height H.
  - T_(g′)(y; S′) ⊆ T_g(y; S) for g ≤ g′ and S ⊆ S′.
  - For g ≥ 1, u_l = 0 wherever y_l = 0 or y_l ∈ S.
- **(e)** For ρ ≥ 0, N_(x,w)(ξ) ≤ ρ if and only if some c ∈ F has |c|_w ≤ e^(step_w)·ρ and |ξ_l − c·ord_w(x_l)|_w ≤ ρ for every l. Λ_x is an additive group.
- **(f)–(g)** Short vectors and families; slow log tangent vectors; rigid points. R(g, C, e, H) grows with H and with e.
- **(h)** Growth scales (G1) and σ_X(s) = (X + 2)^(2^(s(s+1))) with items (i)–(v). Item (v) is 2^t·T_(k+1)(y) ≤ T_(k+1)(y + t).
- **Check.** y = 12 has no relation of size at most 3, Λ_12 = (1/3)ℤ, and 12 is rigid for g ≤ 3 and H ≥ log 12 exactly when exp(e) > 3. This was verified by hand in this triage.

Locators:

- Definitions/NumberField/Place.lean (`NumberField.Place`) and Lib/NumberField/Place/Basic.lean (`NumberField.Place.abs`, `NumberField.Place.valueGroupStep`) (places);
- Definitions/Size/Polynomial.lean (`Size.PolySizeLE`) and Lib/Elimination/Ball.lean (`Size.smallPolyValues`, `Size.HasSmallRelation`) (sizes);
- Lib/Elimination/Derivation/Tangent.lean (`Size.relationTangentSpace`, `Size.relationTangentSpace_anti`, `Size.apply_eq_zero_of_eq_zero`);
- Lib/Height/Hypersurface.lean (`NumberField.HasBoundedHeightRelation`);
- New/Vojta/TangentVectors/Defs.lean (`LogTangent.logTangentNorm`, `LogTangent.logTangentNorm_le_iff`, `LogTangent.IsShort`, `LogTangent.HasShortFamily`);
- Lib/NumberField/Adelic/Norm.lean (`NumberField.AdelicNorm`, `AdelicNorm.IsShort`) and Lib/NumberField/Adelic/Duality.lean (`AdelicNorm.lattice`);
- New/Corollaries/FieldCount/RigidPoints.lean (`FieldCount.IsSlowLogTangent`, `FieldCount.rigidPoints`, `FieldCount.rigidPoints_mono`);
- Lib/Growth/Scale.lean (`GrowthScale`, `GrowthScale.slowest`, `GrowthScale.polySameDim`) and Lib/Growth/Ackermann.lean (`Growth.two_pow_mul_tower_le`, `GrowthScale.mul_tower_le`).

Status: T1.

### F3. The input (§3), stated in full

Let F be a number field, ι and τ finite sets, x ∈ F^ι and j : τ → ι injective. Let g, L, B, Q, κ be naturals, Λ ≥ 0 and ℓ real, and C a set of algebraic integers of F whose houses are at most e^Λ. Assume:

1. #ι ≤ B;
2. h(x_l) ≤ B·ℓ for every l;
3. 0 < g ≤ 2^(2^L);
4. κ ≥ 2^(2^((8B)^20·(L+1)));
5. Q ≥ 2;
6. Q^κ·(Λ + (1 + log [F:ℚ])^κ + log|disc F|/[F:ℚ]) ≤ B·ℓ.

Then one of two things holds:

- (i) the point (x_(j(t)))_(t∈τ) has a relation of degree κ and height ℓ/Q; or
- (ii) T_g(x; C) has a short family at x indexed by τ, of total length ℓ.

Notes for the design:

- The bracket in (6) is the development's `NumberField.degreeDiscrError F κ` plus Λ (Lib/NumberField/Discriminant/Basic.lean). It equals 1 for F = ℚ, Λ = 0 (`NumberField.degreeDiscrError_rat`).
- Locator: New/Vojta/TangentVectors/Main.lean, `LogTangent.hasBoundedHeightRelation_or_hasShortFamily` ("Short tangent theorem", step 9 of the development's overview). Its standing hypotheses are the `variable` lines of that file, and the class of C9.
- Status: T3. This is the one input of the family, applied once, at F = ℚ, C = ∅, Λ = 0 (§5(a)).
- In Suggested.lean, §3 is a `Prop`-valued definition of the statement, not an axiom or sorry'd data. The headline theorems of §§5–6 take it as a hypothesis.

### F4. Two counting lemmas (§4)

- **(a)** Let k ≥ 1 and κ be naturals, H ≥ 1 and U ⊆ ℚ. If every t ∈ U^k has a relation of degree κ and height H, then U is finite with at most exp(49·(κ+1)^k·H) elements.
  - The route is this roadmap's. It counts polynomials, then applies Mathlib `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` to their product.
  - It was checked in this triage, and in fact gives exp(5(κ+1)^k·H).
  - Locator: Lib/Height/Hypersurface.lean, `NumberField.cardLE_of_forall_hasBoundedHeightRelation`.
- **(b)** For reals P, L ≥ 1 there is f : ℝ → {−1, 0, 1} × ℤ with the following properties:
  - f takes at most 18·L·P values on {r : |log r| ≤ L};
  - f(r) = f(s) implies P·|r − s| ≤ |r|.

  Locator: Lib/Combinatorics/CardBound.lean, `Real.exists_classes_mul_abs_sub_le`; the convention "at most y elements" is `Set.CardLE`.
- Status: T1.

### F5. Slow vectors fixing chosen coordinates; close rigid points (§5; G1)

For a growth scale σ and s ∈ ℕ:

- **(a)** Given §3, with the filed hypotheses on x, κ ≥ T₂(σ(s+8)), Q ≥ 2, Q^κ ≤ L, j : τ → ι, c : α → ι and b with #α·(2b+1) + 2 < #τ: there is a nonzero slow log tangent vector for (σ(s), ∅, (−L)_l) at x that vanishes at the coordinates c(a).
  - The route after §3 is this roadmap's pigeonhole argument. It was checked step by step in this triage.
  - Locator: New/Corollaries/FieldCount/RigidPoints.lean, `FieldCount.exists_isSlowLogTangent_of_not_hasBoundedHeightRelation`.
- **(b)** Given §3, let κ ≥ T₂(σ(s+16)), k = σ(s+4), and let y_0, …, y_k be rigid points in R(g, C, e, σ(s)·L) that are close in the filed sense. Then every coordinate (y_(j,i))_j has a relation of degree κ and height L/Q.
  - Locator: RigidPoints.lean, `FieldCount.hasBoundedHeightRelation_of_close`. The step through points and differences is Lib/Elimination/Derivation/Tangent.lean, `Size.pointsAndDifferences` and `Size.eq_pointsAndDifferences`.
- Status: T1 given §3.

### F6. Rigid points are few (§6; G1) — the headline

For a growth scale σ, s ∈ ℕ, #ι ≤ σ(s), g ≤ σ(s), C ⊆ ℚ and e ∈ ℝ^ι:

- **(a)** Given §3: if L ≥ T₃(σ(s+22)) and U ⊆ R(g, C, e, σ(s)·L) is pairwise close, then #U ≤ e^(#ι·L). Locator: `FieldCount.cardLE_of_close`.
- **(b)** Given §3: if e ≥ 0 and L ≥ T₃(σ(s+22)), then #R(g, C, e, σ(s)·L) ≤ e^(3·#ι·L)·e^(Σe_l). Locator: `FieldCount.cardLE_rigid_of_height_le_mul`.
- **(c)** Given §3: if e ≥ 0 and H ≥ 0, then #R(g, C, e, H) ≤ T₄(σ(s+26))·e^(H/σ(s))·e^(Σe_l). Locator: `FieldCount.cardLE_rigid`.

Notes:

- With σ = σ_X these are the forms Part II applies; they are corollaries and Checks under G1.
- The filed numerical steps were checked in this triage: Q = 49(κ+1)^k gives Q^κ ≤ T₃(σ(s+22)); the class count uses 18σ(s)L ≤ e^L; and e^(3σ(s)L₀) ≤ T₄(σ(s+26)) holds by §2(h)(iv).
- Status: T1 given §3; the routes are the development's.

## Suppliers

| Roadmap / library | Where | Merge order | Used for |
|---|---|---|---|
| ArithmeticStatisticsPartI | main | 122 | §0.7: `NumberFieldFamily.Embedded`, the embedded family ordered by abs(disc), and the embedded/isomorphism-class count (C1, G2) |
| ArithmeticStatisticsPartIV | main | 127 | §3.1: "Torsion count of class groups", h_m(K), with 1 ≤ h_m(K) and h₁(K) = 1 (C2) |
| ArithmeticGaloisDuality | main | 71 | R02.3.1: unramified at every finite place outside S, and Hermite's finiteness `RestrictedRamification.finite_unramifiedOutside_of_finrank_le` (C3) |
| NumberFieldArithmetic | Completed | — | §6.4, exact tame and wild exponents of the different. Part II §10 applies it; it is named here because the filed family lists it as owned elsewhere |
| ExplicitConsequencesOfAbc | roadmap PR #7171 (draft, head c4be794) | 158 | §2.1, towers and their monotonicity (C5); optional, as Tau Ceti's carrier suffices |
| EffectiveVojtaInequalities | open target #37967 (blocked) | not placed | §1(a), size of an integer polynomial: shared notion; the first designed owns it (C6) |

All roadmaps in the table are on main or earlier in the merge order. EffectiveVojtaInequalities is the exception, and C6 settles it either way. None of them cites this roadmap, so there is no cycle.

Library carriers:

- **Mathlib.** `AlgebraicClosure`, `IntermediateField`, `NumberField`, `NumberField.RingOfIntegers`, `NumberField.discr`, `NumberField.not_dvd_discr_iff_forall_mem`, `Algebra.IsUnramifiedIn`, `ClassGroup`, `NumberField.house`, `NumberField.InfinitePlace`, `NumberField.FinitePlace`, `IsDedekindDomain.HeightOneSpectrum.valuation`, `IsDedekindDomain.HeightOneSpectrum.adicAbv`, `IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one`, `NumberField.absLogHeight₁`, `Height.logHeight₁`, `NumberField.logHeight₁_eq`, `Rat.logHeight₁_eq_log_max`, `Height.logHeight₁_sub_le`, `MvPolynomial` with `MvPolynomial.pderiv` and `MvPolynomial.totalDegree`, `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset`, `Equiv.Perm.cycleType`, `Equiv.Perm.sum_cycleType`, `Real.log`, `Real.rpow`.
- **Tau Ceti.** `NumberField.absLogHeight₁_ratCast`, `NumberField.absLogHeight₁_eq_div` and `NumberField.zero_le_absLogHeight₁` (TauCeti/NumberTheory/Height/NumberField.lean); `Nat.tower`, `Nat.tower_succ` and `Nat.monotone_tower` (TauCeti/Data/Nat/Tower.lean).
- **Comparison only (Why; Part III).** Tau Ceti `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le` (EffectiveBounds Layer 2); ArithmeticStatisticsPartV §3.28; AnalyticNumberTheoryPartII §5.7.

## Consumers

- **EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII** (#39221). It uses all of §§1–6:
  - §3 throughout ("Given Part I §3");
  - §§1, 2(a)–(c), (e), (h) and (h)(iii)–(v);
  - §6(c), in its §§8(c) and 11.
- **EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII** (#39222): §§1–2, 1(a), 3 and 5–6, for its comparisons.
- No other roadmap of the tree uses these objects yet. A future roadmap that proves §3 from the Witt-vanishing families would turn the family's T3 status into T1. It would consume §2(e)–(f) and §3.

## Sources

**LSABC26**, the only source: the GitHub repository lsernau/abc-lean at commit 6b1a33c1a32933e35fb9584b09ac00f74f4eea16, its single commit ("Initial release", 18 December 2026).

- **What it is.** Its README calls it a shorter, readable rewriting of the Lean proofs of the release of Alpöge et al., stated in one tree over Mathlib. It credits the proof to Alpöge et al. with Claude, the simplification to Luke Sernau with Claude, and the Lean text to Claude.
- **Licence.** LICENSE is Apache-2.0. NOTICE gives the copyright as Anthropic, PBC.
- **Licence class: author-page.** The repository belongs to Luke Sernau (lsernau), whom the README names as an author of the rewriting. This follows the board's record of the sibling repository lsernau/grh-lean (key ShortProof in the ShortGRH packages).
- **Certification.** The work is machine-written and unrefereed. Its README says the build checks each theorem's type and its axioms, and that no person has read the proof in full. It is cited for definitions, statements and proof routes only.
- **What was read.** The README was fetched into the package manifest. All 32 files the filed text names exist at the pinned commit, and all were read through the sources service (scratch manifests, one key):
  - Lib/Growth/Ackermann.lean is refused raw as "not a document". It was read from its GitHub blob page.
  - The other 31 were read raw.
  - The filed line locators agree with the files (extraction line = file line + 4 for raw files), and the restated statements agree with the declarations listed under Final targets.
- **Manifest.** It holds one key with a folder-level locator. File and declaration names belong in the README sections (C8).
- **Original release.** The release the repository rewrites (the readable edition is AndrewVSutherland/alpoge-anon-claude, key AAC26 in other packages) is not cited. The filed statements are the rewriting's. The design may cross-check against it, under that existing key.

No book or paper is cited, and no text is missing: nothing is requested. The names attached to the ten statements in the development's docstrings (Brumer–Silverman, Duke, Ellenberg–Venkatesh, Malle) are attributions for Part II and Part III. They are not needed here.

## Risks

- **Everything substantive rests on one T3 input.**
  - §3's proof is the development's whole Witt-vanishing argument: TVM and its imports, 624 files.
  - Within the tree, §§5–6 and the family's ten statements hold only given §3.
  - The design must keep every "Given §3" and every Status line exact.
  - The family's final statements are long-standing open problems in the literature (the ℓ-torsion conjecture, the discriminant-multiplicity conjecture, the Malle upper bound, N_d(X) ≪ X^(1+ε)). The tree may state them only as conditional on §3.
- **Faithfulness of §3.** The T3 pointer is correct only if §2(e)–(f) and §3 match the development's definitions exactly (C9). The design must re-read `LogTangent.logTangentNorm`, `AdelicNorm.localNorm`, `AdelicNorm.IsShort`, `LogTangent.HasShortFamily`, `Size.relationTangentSpace` and `NumberField.HasBoundedHeightRelation` before writing the README. The places of Definitions/NumberField/Place.lean are hand-made; the README of the source says their agreement with textbook definitions is not proved (C10).
- **Carriers for Suggested.lean.** The headline statements need definitions that are in neither library:
  - places with the step normalisation;
  - sizes and relations over a set, and the relation tangent space;
  - the log tangent norm and its short families;
  - slow vectors and rigid points;
  - growth scales.

  They are moderate, explicit structures. Suggested.lean must keep only those the headlines need, and state §3 as a `Prop` with no sorry'd data.
- **Shared small notions.** Sizes (C6) and towers (C5) are also defined by EffectiveVojtaInequalities and ExplicitConsequencesOfAbc. If both families design before either merges, they must agree on one owner.
- **Source quality.** The development is machine-written, with machine-made names and long thresholds (towers of height 4). Junk values (log 0 = 0, ord 0 = 0, quotients with value 0 where x_l = 0) enter the definitions. The README must state each convention, and no statement may depend on a junk value except as the conventions say.
- **Names.** "Rigid point" (rigid analytic geometry), "index" (subgroup index; Malle's index is meant), "size" and "short" collide with other meanings in the tree. The design disambiguates at first use (C7).

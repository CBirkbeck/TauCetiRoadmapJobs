Verdict: design
Name: MotivicHomotopyAndCobordismDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap. It states definitions, each with a few sanity checks
(computed values, degenerate cases, agreement with a familiar notion,
non-examples). It states no research theorem. Two strands meet only at the end.

- **Strand A: oriented theories over a field.** Levine–Morel oriented
  cohomology theories, including the Borel–Moore version with localisation, and
  the first Chern class. Algebraic cobordism and the free theories built from
  it. Brown–Peterson theory BP, its quotients P(m) by invariant ideals, and
  algebraic Morava K-theory. The degree pairing and the numerical quotient.
  This strand needs no homotopy theory.
- **Strand B: motivic homotopy over a base.** The unstable motivic category,
  spheres, Thom spaces, Grassmannians, A¹-homotopy sheaves and A¹-connected
  varieties. Then motivic T-spectra, Ω-spectra, stable motivic weak
  equivalences and SH(S), with its smash product, compact objects, base change,
  Λ-localisation, bigraded homotopy groups and Hopf maps. Then ring spectra and
  orientations: MGL, KGL, the motivic Eilenberg–MacLane spectra, and the motive
  functor to the big DM(k,R). Then hermitian K-theory KQ and the
  Grothendieck–Witt spectra of schemes it needs. Last come the homotopy
  t-structure, the slice filtration, very effective spectra and kq.

**Base conventions** (fixed here; the design keeps them):

- **Unstable and stable theory.** S is a Noetherian scheme of finite Krull
  dimension, and Sm_S is the category of smooth separated S-schemes of finite
  type. This is the standing hypothesis of MV99 and of PPR09K Appendix A. The
  same base is used for the slice filtration and very effective spectra, as
  the filing asks.
- **KGL, KQ and kq.** S is regular, Noetherian and separated of finite Krull
  dimension, and KQ and kq also need 1/2 ∈ Γ(S, O_S) (PW18 §2). KGL itself
  needs no ½. For KGL, regularity is what makes ℤ×Gr represent K-theory
  (SchemeKTheoryOperations §6.9).
- **Motive functor and MR.** k is a perfect field, the domain of
  MotivesAndAlgebraicCycles §4.6.
- **Strand A.** k is any field for the definitions. Characteristic 0 is
  assumed only where a check relies on Levine–Morel's theorems (Lev02 Theorem
  3.6; LM07 Chapter 4).

**A general form stated here, with the narrower owner named.**
SchemeKTheoryOperations §6.9 constructs the pointed A¹-homotopy category H•(S)
and the infinite Grassmannian, but only for regular Noetherian separated S, and
only as preliminaries for K-representability. The filing's own rule applies:
where an existing section defines a narrower form, this roadmap states the
general one and says so. So T5 and T8 are stated over Noetherian
finite-dimensional S. Agreement with SKO §6.9 on regular S is a check, and
SchemeKTheoryOperations is a supplier, never a consumer, of these sections.

**Out of scope:**

- representability and universality theorems (MGL universality, Morel's
  structure of the heart, Levine–Morel universality);
- coefficient computations;
- convergence of the slice tower;
- comparison theorems (Asok–Morel R-equivalence, Robalo's comparison, Morel's
  connectivity);
- Spitzweck's Mℤ over Dedekind bases;
- Hu–Kriz–Ormsby equivariant motivic categories. KTheoryFiniteLocalFields
  §6.12a builds these inside a proof, in a narrower form.
- Non-A¹-invariant motivic spectra MS_S over derived schemes (AHI25 §§6–7),
  which would need derived algebraic geometry foundations. The Pic-orientation
  variant in the filing belongs there. See Risks.

## Final targets

The filing's 24 definitions are all kept and are mapped below (filed name →
target). The additions are required by the filing's "no gaps" rule: in each
case a needed notion has no owner in any roadmap, open PR or library.

**Filed names and their targets:**

| Filed definition | Target |
|---|---|
| Oriented cohomology theory | T1 |
| Motivic spectrum | T5, T11, T14 |
| MGL | T21 |
| Motivic sphere spectrum | T15, T18 |
| Motivic ring spectrum | T19 |
| A¹-homotopy sheaf | T9 |
| A¹-connected variety | T9 |
| Brown–Peterson theory | T3 |
| Brown–Peterson theory modulo an invariant ideal | T3 |
| Degree pairing | T4 |
| Homotopy t-structure | T27 |
| Motivic sphere | T7 |
| Motivic Thom space | T7 |
| Motivic stable homotopy group | T16 |
| Motivic Hopf map | T17 |
| Motivic Eilenberg–MacLane spectrum | T24 |
| Orientation | T20 |
| Slice filtration | T28 |
| Very effective spectrum | T29 |
| kq | T30 |
| Motivic Ω-spectrum | T12 |
| Stable motivic weak equivalence | T12 |
| Stable motivic homotopy category | T14, T23 |
| KQ | T26 |

**Additions:**

| Target | Why it is needed |
|---|---|
| T2 Ω* and free theories | Needed by BP |
| T5, T6, T8 | The general form of SKO §6.9 |
| T10 realisations | Needed by the sphere, stem and Hopf checks |
| T13 symmetric T-spectra | Needed for the smash product |
| T22 KGL | Needed by KQ and by checks |
| T23 big DM(k,R) and motive functor | Needed by the filed SH definition and by MR |
| T25 GW^[n] of schemes | Needed by KQ |

**Proposed layers.** They follow the dependencies, not any source's chapters.

- Strand A:
  - A0: T1;
  - A1: T2;
  - A2: T3;
  - A3: T4.
- Strand B:
  - B0: T5–T8;
  - B1: T9–T10;
  - B2: T11–T15, T18;
  - B3: T16–T17;
  - B4: T19–T22;
  - B5: T23–T24;
  - B6: T25–T26;
  - B7: T27–T30.

The strands meet only in consumers: an oriented ring spectrum E gives an
oriented theory E^(2*,*) on Sm_k (PPR08 §2), which is recorded as a check of
T20.

The filed layer order cannot be kept. It places SH(k) (filed Layer 13) after
notions that use it in Layers 1, 3, 7, 9 and 11, and KQ (Layer 14) after kq
(Layer 12).

### Strand A: oriented theories over a field k

**T1. Oriented cohomology theory; oriented Borel–Moore theory with localisation.**

An oriented cohomology theory A* on smooth quasi-projective k-schemes consists
of:

- a contravariant functor to commutative graded rings;
- push-forwards f_* along projective morphisms, shifting degree by the relative
  dimension;
- the projection formula, and compatibility with transverse cartesian squares;
- the projective bundle formula for ℙ(E) → X, with basis 1, ξ, …, ξ^r where
  ξ = c₁(O(1));
- homotopy invariance for affine-space bundles (torsors under vector bundles).

The first Chern class is c₁(L) := s^* s_*(1) for the zero section s. The
localisation variant is an oriented Borel–Moore theory A_* on separated
finite-type k-schemes, with:

- push-forward along projective maps and pull-back along lci maps;
- the operators c̃₁(L);
- exactness of A_*(Z) → A_*(X) → A_*(X∖Z) → 0 for every closed immersion.

Vishik's "theory with localisation" adds the excision axiom (EXCI). The design
chooses whether (EXCI) is part of T1 or a named strengthening.

The formal group law F_A with c₁(L⊗M) = F_A(c₁L, c₁M) is part of the structure.
It is classified by a ring map 𝕃 → A*(k), using the Lazard ring of
BordismFormalGroups F1.2.

Locators:

- LM07 Definition 1.1.2 (uncertified);
- Lev02 §1 and Remarks 1.2, pp. 57–58; §2;
- Vis19 Definition 2.1;
- Vis24 §2.

Checks:

- With the additive orientation, CH*(ℙ¹) = ℤ[h]/(h²) and c₁(O(1)) = h. This
  uses the SchemeAndStackFoundations §5.3 identification of the zero-section
  class with the divisor class.
- c₁(O_X) = 0.
- The rank-one projective bundle formula is the identity A*(ℙ(L)) = A*(X).

**T2. Algebraic cobordism Ω_* and free theories.**

Ω_*(X) is built by generators and relations, following Lev02 §3:

1. cobordism cycles (f: Y → X projective, Y smooth irreducible, L₁, …, L_r
   line bundles on Y);
2. modulo the dimension relation;
3. modulo the section relation;
4. after tensoring with 𝕃, modulo the formal group law relation.

Ω* on Sm_k is obtained by regrading. For a ring map 𝕃 → R, the free theory is
Ω*⊗_𝕃 R. The definition makes sense over any field, while universality is a
theorem in characteristic 0. The double point presentation ω_* (LP09 §0.6) is
recorded as an equivalent presentation (LP09 Theorem 1, char 0), not as a
second definition.

Locators:

- Lev02 §3, pp. 59–60;
- LM07 Chapter 2 (uncertified);
- Vis24 §3.1.

Checks:

- CH* = Ω*⊗_𝕃 ℤ for the additive law. This is a cited-theorem check in char 0
  (Lev02 Theorem 3.6).
- c̃₁ of a trivial line bundle acts by 0.
- The class [ℙ¹ → Spec k] lies in Ω^(−1)(k) = Ω₁(k), and its image in
  CH*(k) = ℤ is 0.

**T3. BP, P(m), K(p,m), P{m}.**

Fix a prime p. Let 𝕃 → BP_* = ℤ_(p)[v₁, v₂, …] classify the p-typicalised
universal law (BordismFormalGroups F3.1), with v_i of cohomological degree
1 − p^i and v₀ = p. The theories are:

- BP* := Ω*⊗_𝕃 BP_*.
- P(m)* := BP*⊗_(BP_*) BP_*/I(m) for 0 ≤ m ≤ ∞, where I(m) = (v₀, …, v_(m−1))
  is the invariant ideal of BordismFormalGroups F5.1. Then P(0) = BP,
  P(1) = BP/p and P(∞) = CH*/p.
- K(p,m)* := BP*⊗ 𝔽_p[v_m^(±1)].
- P{m}* := P(m)*[v_m^(−1)].

Locators:

- Vis24 §3.2;
- Vis19 Proposition 4.9(2) is cited there for BP* as a free theory.

Correction to the filing. The definition is the tensor product. "Equivalently
the image of Quillen's idempotent" is a theorem resting on universality, so it
becomes a recorded comparison. The filed range 1 ≤ m ≤ ∞ is widened to
0 ≤ m ≤ ∞.

Checks:

- The formal group law of BP* is p-typical.
- BP*(ℙⁿ) = BP*(k)[h]/(h^(n+1)) (from T1).
- P(1)* = BP*/p.
- For m ≤ m′ there is a natural map P(m)* → P(m′)*.
- P(m)*(Spec k) = 𝔽_p[v_m, v_(m+1), …] for finite m. This is a cited-theorem
  check (char 0, Ω*(k) ≅ 𝕃).

**T4. Degree pairing and numerical quotient.**

Take smooth projective X with structure map π. Define
⟨x, y⟩_X := π_*(x·y) ∈ A*(k). A class x is numerically trivial if
⟨x, y⟩_X = 0 for all y, and A*_Num(X) is the quotient by these classes. For CH
this is MotivesAndAlgebraicCycles §0.5 numerical equivalence (the narrower
owner); the general A here says so.

Locators:

- Vis24 Observation 2.2 and §2.

Anisotropic classes and isotropic equivalence (Vis24 Definitions 2.1, 2.5) are
left to a consumer roadmap.

Checks:

- ⟨hⁱ, h^(n−i)⟩ = 1 on ℙⁿ for CH.
- ⟨1, [x]⟩ = 1 for a rational point.
- ⟨1, 1⟩_X = [X] ∈ Ω^(−dim X)(k).

### Strand B: motivic homotopy over a Noetherian base S of finite Krull dimension

**T5. Motivic spaces H(S) and pointed motivic spaces H•(S).**

Motivic spaces are simplicial presheaves on Sm_S. They are localised for:

- Nisnevich descent, using the Nisnevich topology of SchemeAndStackFoundations
  §§2.12–2.13 (Tau Ceti `nisnevichTopology`);
- the projections X×𝔸¹ → X.

This gives A¹-local objects and A¹-weak equivalences (MV99 §3.2 Definition 2.1,
p. 106). The design builds a model structure as a left Bousfield localisation
(ModelCategoryTheory/BousfieldLocalization, PR 5440, §§1.1, 2.1, 3.2) of the
diagram model structure of ModelCategories §6.1. PPR09K Definition A.13 and
Theorem A.17 give a symmetric monoidal closed version. BH21 §2.2 is the
∞-categorical form: Nisnevich sheaves that are A¹-invariant, a presentable
localisation (EnhancedDerivedSheaves E0.3, E3.2).

Locators:

- MV99 §3.2 Definition 2.1;
- PPR09K Theorems A.17, A.19;
- BH21 §2.2.

Checks:

- X×𝔸¹ → X is an A¹-weak equivalence.
- An elementary distinguished square gives a homotopy pushout.
- For regular separated S, H•(S) agrees with the category of SKO §6.9.

**T6. Smash product and pointed mapping spaces.**

X ∧ Y and the derived pointed mapping space RMap_*(A, −) on H•(S), giving the
loop functor Ω_T. Representables X₊ and homotopy cofibres are included.

Locators:

- MV99 §3.2 Lemma 2.13 (p. 110);
- PPR09K Theorem A.17.

Checks:

- S⁰ = (Spec S)₊ is the unit.
- (X×Y)₊ ≅ X₊ ∧ Y₊.

**T7. Spheres S^(p,q) and Thom spaces.**

The spheres are:

- S^(1,0), the simplicial circle;
- S^(1,1) = (𝔾_m, 1);
- S^(p,q) = (S^(1,0))^∧(p−q) ∧ 𝔾_m^∧q for p ≥ q ≥ 0;
- T = 𝔸¹/(𝔸¹∖0).

For a vector bundle V → X with X in Sm_S, the Thom space is
Th(V) = V/(V∖0), the homotopy cofibre pointed at the image of V∖0.

Locators:

- MV99 §3.2, pp. 110–112: Lemma 2.15, Definition 2.16, Proposition 2.17,
  Corollary 2.18, Example 2.20.

Checks:

- (ℙ¹, ∞) ≃ T ≃ S^(2,1) (MV99 Corollary 2.18 and Lemma 2.15).
- 𝔸ⁿ∖0 ≃ S^(2n−1,n) (Example 2.20).
- Th(O_Xⁿ) ≃ T^∧n ∧ X₊.
- Th(V ⊞ W) ≃ Th(V) ∧ Th(W).
- Functoriality Th(f^*V) → Th(V).
- Th of the zero bundle is X₊.

**T8. Infinite Grassmannians, ℙ^∞ and tautological Thom spaces.**

Gr(n,∞) := colim_N Gr(n,N), as a sequential colimit in motivic spaces, with
the tautological bundles γ_n and Th(γ_n) as colimits of Thom spaces. ℙ^∞ = Gr(1,∞).
The finite Grassmannians come from Tau Ceti `grassmannian` and
SchemeAndStackFoundations §4.14. This is the general form of SKO §6.9's
infinite Grassmannian.

Correction to the filing. No ind-scheme theory is needed, so the filed "Needs:
Ind-scheme" is dropped.

Locators:

- MV99 §4 Proposition 3.7 (p. 138), which gives BGL_n ≃ Gr(n,∞) and
  B𝔾_m ≃ ℙ^∞;
- MV99 §4 Proposition 3.8 for [U, ℙ^∞] = Pic(U) on regular S.

Checks:

- Gr(1,N) = ℙ^(N−1).
- Th(γ₀) = S⁰.
- γ_n restricted along Gr(n,N) → Gr(n,N+1) is the tautological bundle.

**T9. A¹-homotopy sheaves and A¹-connectedness.**

For a pointed motivic space (Y, y) and i ≥ 0, π_i^A¹(Y, y) is the Nisnevich
sheafification of U ↦ [S^i ∧ U₊, Y] in H•(S). It is a sheaf of pointed sets
for i = 0, of groups for i = 1, and of abelian groups for i ≥ 2. The bigraded
form is π_(i,j)^A¹(Y) = [S^(i+j,j) ∧ U₊, Y] sheafified; Fas25 uses the
contraction notation for it. Over a field k:

- a smooth k-scheme X is **A¹-connected** if π_0^A¹(X) is the point sheaf;
- X is **A¹-rigid** if X(L) → X(𝔸¹_L) is bijective for all finitely generated
  separable L/k.

Locators:

- MV99 §3.2, p. 110;
- AM11 Definitions 2.1.2, 2.1.4, 2.1.8.

The Asok–Morel comparison with R-equivalence (AM11 Theorem 2.4.3, Corollary
2.4.4) is recorded, not definitional, so "R-equivalence" leaves the Needs line.

Checks:

- π_i^A¹ is invariant under A¹-weak equivalences, and 𝔸ⁿ has trivial sheaves.
- A discrete A¹-invariant sheaf F has π₀ = F and higher sheaves trivial.
- Compatibility with products.
- 𝔸ⁿ is A¹-connected.
- A smooth projective curve of genus ≥ 1 is A¹-rigid, hence π_0^A¹(C) = C and
  C is not A¹-connected (AM11 Lemma 2.1.9, Lemma 2.1.11; Example 2.1.10 for
  abelian varieties).

**T10. Complex and real realisation.**

For a ℂ-point Spec ℂ → S, base change followed by the complex points functor
gives H(S) → H(ℂ) → H. The complex points functor is left Quillen and strict
symmetric monoidal, and it extends to P¹-spectra and SH(ℂ) → SH. For an
ℝ-point, base change followed by real points gives a functor to spaces; MV99
refines it ℤ/2-equivariantly.

Locators:

- MV99 §3.3 Lemmas 3.4–3.6 (pp. 119–122);
- PPR09K Theorems A.23, A.45.

Only the checks in T7, T16 and T17 use this target. If the design keeps none of
those checks, T10 can be dropped.

Checks:

- S^(p,q) realises to S^p over ℂ, and to S^(p−q) under real points.
- Gr(n,∞)(ℂ) ≃ BU(n).

**T11. Motivic T-spectra (prespectra).**

Sequences (E_n) of pointed motivic spaces with bonding maps T ∧ E_n → E_(n+1),
with T = (ℙ¹, ∞) or 𝔸¹/(𝔸¹∖0) (equivalent by T7). In Hovey's terms this is
Sp^ℕ(M•(S), T ∧ −). Also included: suspension spectra Σ^∞_T X and the free
spectra Fr_n.

Locators:

- Hov01 Definition 1.1;
- PPR09K Definition A.25, Example A.26, Remark A.27.

Checks:

- Level n of Σ^∞_T X is T^∧n ∧ X.
- The zero space gives the zero spectrum.

**T12. Motivic Ω-spectra and stable motivic weak equivalences.**

An **Ω-spectrum** is level-wise motivically fibrant, and every adjoint bonding
map E_n → RMap_*(T, E_(n+1)) is a motivic weak equivalence.

A map is a **stable motivic weak equivalence** if it induces weak equivalences
of derived mapping spaces into every Ω-spectrum, computed in the level model
structure. These are Hovey's S-local equivalences. PPR09K Definition A.29 (the
Q^∞ form) is recorded as equivalent through PPR09K Theorem A.30.

Locators:

- Hov01 Definition 3.1 and §3 (Theorem 3.4);
- PPR09K Definitions A.28, A.29.

The general theorem in Hov01 does not give Jardine's description through
stable homotopy sheaves for the motivic model category. So the S-local form is
the definition, as the filing has it.

Checks: the filing's two checks are kept. Level equivalences are stable. The
truncated suspension spectrum is stably, but not level-wise, equivalent.

**T13. Symmetric T-spectra and the smash product.**

Symmetric T-spectra have their stable model structure. The smash product is
symmetric monoidal, and the forgetful functor is a Quillen equivalence to T11
and T12.

Locators:

- Hov01 §§6–7 (Theorem 7.8);
- PPR09K Definition A.35, Theorem A.38 (Jardine's theorem).

Checks:

- Σ^∞_T X₊ ∧ Σ^∞_T Y₊ ≃ Σ^∞_T (X×Y)₊.

**T14. The stable motivic homotopy category SH(S).**

SH(S) is the localisation of T-prespectra at the stable motivic weak
equivalences, using Mathlib `CategoryTheory.Localization`. It carries:

- the derived smash product from T13;
- the bigraded suspensions Σ^(s,w) for all integers s and w, with T invertible;
- base change f^*: SH(S) → SH(S′), which is left Quillen and symmetric monoidal
  (PPR09K Proposition A.47);
- compact objects: E is compact when Hom(E, −) preserves coproducts.

The presentably symmetric monoidal ∞-category
SH(S)^⊗ = H•(S)[(ℙ¹, ∞)^(−1)] (EnhancedDerivedSheaves E5:presentability.2,
`tensorInversion`) is the ∞-categorical incarnation. Its comparison with the
model category is recorded (Rob15 Definition 5.10 and the theorem after it).

Locators:

- PPR09K Theorem A.30;
- BH21 §4.1;
- Rob15 Definition 5.10.

The filing's "motive functor" part of this definition moves to T23.

Checks:

- Σ^∞_T (X×𝔸¹)₊ ≅ Σ^∞_T X₊.
- The covering of ℙ¹ by two affine lines gives (ℙ¹, ∞) ≃ S¹ ∧ 𝔾_m, so Σ^(2,1)
  is invertible.
- Pull-back of suspension spectra is the suspension spectrum of the pull-back.

**T15. The sphere spectrum.**

𝟙_S := Σ^∞_T S₊ is the unit of ∧. E^(p,q)(X) := [Σ^∞X₊, Σ^(p,q)E].

Locators:

- BH21 §4.1;
- PPR09K Example A.26.

Checks: the filing's checks 1–3 are kept.

- 𝟙 ∧ E ≃ E.
- f^*𝟙_S = 𝟙_(S′).
- [𝟙, Σ^(p,q)E] = E^(p,q)(S).

**T16. Bigraded stable homotopy groups and sheaves.**

π_(s,w)(E) := [Σ^(s,w)𝟙, E]. The homotopy sheaves are the Nisnevich
sheafifications of U ↦ [Σ^(s,w)Σ^∞U₊, E]. The k-line is ⊕_n π_(n+k,n). This
follows Hoy15's grading convention.

Locators:

- Hoy15 Conventions (p. 4).

Checks:

- π_(s,w)(Σ^(a,b)E) = π_(s−a,w−b)(E).
- Finite wedges go to direct sums.
- Over ℂ, realisation gives maps to the classical stems (T10).

**T17. Hopf elements η, ν, σ.**

η ∈ π_(1,1)(𝟙) is the stable class of 𝔸²∖0 → ℙ¹. ν ∈ π_(3,2) and σ ∈ π_(7,4)
are Hopf constructions on the quaternionic and octonionic Cayley–Dickson
spheres (S_ℍ ≅ SL₂).

Locators:

- DI13 Definition 4.7, Proposition 4.10, Remark 4.4;
- MV99 Example 2.20.

Correction to the filing. The classes depend on chosen identifications
𝔸²∖0 ≃ S^(3,2) and ℙ¹ ≃ S^(2,1), and the sign of η depends on these
orientations (DI13 Remark 2.8, Example 2.12). The design fixes the
identifications once. DI13 Remark 4.3 needs 2 invertible for its change of
coordinates, so ν and σ are stated over S with 1/2 ∈ O_S unless the design
finds a coordinate-free form.

Checks:

- Bidegree (3,2) − (2,1) = (1,1).
- Complex realisation gives the classical Hopf maps (T10).
- The filed real check is restated unstably: the real points of 𝔸²∖0 → ℙ¹
  form a self-map of S¹ of degree ±2.

**T18. Λ-localisation and Moore spectra.**

For a subring Λ ⊆ ℚ, 𝟙_Λ is the sequential colimit of 𝟙 along multiplication
by the inverted integers. SH(S)_Λ is the Bousfield localisation, and
E_Λ = E ∧ 𝟙_Λ. The topological analogue is in GeneralizedCohomology G3.9 and
StableHomotopyKTheory §7.1. The filing (sphere spectrum, kq) uses this; RSO24
§1 uses Λ = ℤ[1/c].

Checks:

- π_(s,w)(𝟙_Λ) = π_(s,w)(𝟙) ⊗ Λ.
- Successive localisations compose.

**T19. Motivic ring spectra.**

A homotopy ring spectrum is a monoid in the homotopy category SH(S),
commutative if the multiplication commutes with the twist. Highly structured
versions are E₁ and E_∞ algebras in SH(S)^⊗ (EnhancedDerivedSheaves
E5:abstract.2), or monoids in symmetric T-spectra.

Locators:

- PPR08 §1.1;
- BH21 §4.1.

Checks: the filing's three checks are kept. They are 𝟙, MGL, and the bigraded
ring E^(*,*)(X) with ring-map pull-backs.

**T20. Orientations.**

For a commutative homotopy ring spectrum E, a Chern orientation is a class
c ∈ Ẽ^(2,1)(ℙ^∞) whose restriction to ℙ¹ ≃ T is the class given by the unit.
A Thom orientation is the same thing on Th(O(1)) or Th(γ₁). Maps of oriented
ring spectra preserve the classes. As a recorded check, an oriented E gives a
T1 theory on Sm_k by E^(2*,*) (PPR08 §2).

Locators:

- PPR08 Definition 1.2.1, Example 1.2.3;
- NSO09 §6.2.

Correction to the filing: the sign convention is not uniform. PPR08 normalises
the restriction to ℙ¹ to the negative of the suspended unit; NSO09 and the
filing use the unsigned class. The design states one convention and records
the other as a check: negating c gives the other convention. The filed
"Pic = B𝔾_m when E is not A¹-invariant" clause is out of scope (AHI25 §6, MS_S).

Checks:

- Mℤ is oriented by c₁(O(1)) (NSO09 §10).
- MGL is oriented by its first space.
- Images of orientations under ring maps are orientations.

**T21. MGL.**

MGL_n := Th(γ_n → Gr(n,∞)). Its bonding maps come from γ_n ⊕ O ↪ γ_(n+1), and
its multiplication from direct sums. It is a commutative monoid in symmetric
T-spectra. The E_∞ refinement is the Thom spectrum of the motivic
J-homomorphism.

Locators:

- PPR08 Definition 2.1.1;
- BH21 §16.2;
- SO12 Theorem 5.7 (very effective), as a recorded fact for T29.

Checks: the filing's three checks are kept. They are rank 0 gives S⁰, the
trivial-bundle Thom space, and unit multiplication.

**T22. KGL (S regular).**

KGL is the ℙ¹-spectrum with every level ℤ×Gr. Its bonding map is multiplication
by the Bott class [O(−1)] − [O], using SKO §6.9's representability of K-theory
by ℤ×Gr.

Locators:

- PPR09K Definition 2.1, Remark 2.2 (BGL).

Checks:

- KGL^(2n,n)(X) = K₀(X) (Bott periodicity in the definition).
- Pull-back along a map of regular bases.

**T23. Big DM(k,R) and the motive functor (k perfect).**

DM(k,R) is the tensor inversion of R(1) (equivalently of the reduced motive of
ℙ¹) in the presentable ∞-categorical enhancement of MotivesAndAlgebraicCycles
§4.6 DM_eff(k,R). It is built by the same EnhancedDerivedSheaves
E5:presentability.2 `tensorInversion` that MotivesAndAlgebraicCyclesPartII
§10.1 uses for DM_et.

The motive functor M: SH(k) → DM(k,R) is induced by X₊ ↦ R_tr(X)
(MotivesAndAlgebraicCycles §4.2) on motivic spaces. Its right adjoint is γ^*.

Locators:

- CD19 §11.1, §11.2.c.

Checks:

- M(Σ^∞X₊) = M(X).
- M(T) = R(1)[2].
- The compact part of DM(k,R) agrees with MotivesAndAlgebraicCycles §4.11
  DM_gm(k,R) (InvertTensor).

**T24. Motivic Eilenberg–MacLane spectrum MR (k perfect).**

MR := γ^*(R(0)), a commutative ring spectrum. Then
H^(p,q)(X; R) := [Σ^∞X₊, Σ^(p,q)MR] = Hom_DM(M(X), R(q)[p]) by adjunction.
Voevodsky's level model R_tr((ℙ¹)^∧n) is recorded as a check.

Locators:

- CD19 §11.2.c;
- NSO09 §10.

Checks:

- H^(2q,q)(X; ℤ) = CH^q(X) (MotivesAndAlgebraicCycles §4.18).
- H^(p,0)(k; R) is R in degree 0 and zero otherwise.
- R → R′ induces MR → MR′.

**T25. Shifted Grothendieck–Witt spectra of schemes.**

Take X regular, Noetherian and separated with 1/2 ∈ O_X. Such X has an ample
family of line bundles. GW^[n](X) is the Grothendieck–Witt spectrum of the dg
category of perfect complexes on X with the n-shifted duality. It specialises
GeometryOfNumbersAndQuadraticArithmetic §6.8a (dg categories with duality) and
§6.10 (the Bott sequence and 4-periodicity in n). It agrees with
HermitianKTheoryOfPoincareCategories §§0.2, 0.5 on affine X = Spec A.

Locators:

- Sch17 Definition 9.1 (pp. 77–78);
- Sch17 Theorem 9.7 (Nisnevich descent) and Theorem 9.8 (homotopy invariance,
  p. 82), both used to make KQ an Ω-spectrum;
- Sch17 Theorems 6.1, 6.2.

Checks:

- GW^[0]_0(k) = GW(k) of QuadraticFormInvariants §4A.
- GW^[n+4] ≃ GW^[n].
- GW^[n](X) → K(X) → GW^[n+1](X) is a cofibre sequence.

**T26. KQ.**

S is regular, Noetherian and separated of finite Krull dimension, with
1/2 ∈ O_S. KQ (PW18's BO) is the T-spectrum with levels fibrant models
KO^[n] of X ↦ GW^[n](X). Its bonding maps come from the projective-line
bundle theorem, and it is periodic in n modulo 4. It is stably fibrant, and
KQ^(p,q)(X) = GW^[q]_(2q−p)(X).

The (8,4)-periodicity is a recorded theorem. The forgetful map KQ → KGL and
the hyperbolic map KGL → KQ are part of the structure (HermitianK §1.3 on
rings).

Locators:

- PW18 Definition 7.1, Theorems 7.2, 7.5, Theorem 1.1.

Checks:

- π_(0,0)KQ = GW(k) over a field of characteristic ≠ 2.
- Forgetful ∘ hyperbolic acts as 1 + duality, which is 2 on K₀(k).
- The unit sends 1 to ⟨1⟩.

**T27. Homotopy t-structure.**

SH(S)_(≥0) is generated under colimits and extensions by Σ^(p,q)Σ^∞X₊ with
p − q ≥ 0 and X in Sm_S. SH(S)_(≤0) is its right orthogonal shifted by one.
This is defined over any base.

Locators:

- Hoy15 §2.1, Lemma 2.2 (base change).

Morel's description over a field is recorded, not definitional (Hoy15 Theorem
2.3, Corollary 2.4). It says that E is connective iff π_(s,w)(E) = 0 for
s − w < 0. That the heart is the category of homotopy modules is also a
theorem.

Existence of the generated t-structure needs a presentable stable ∞-category
statement. It comes from InfinityCategoryTheory (PR 2270)
StableInfinityCategories §11.1, or from
TriangulatedGenerationAndDecompositionsDictionary (a target, Layer 11).

Checks:

- 𝟙 and Σ^∞X₊ are connective.
- The connective cover of a connective E is E.

**T28. Effective spectra and the slice filtration.**

SH(S)^eff is the localising subcategory generated by the Σ^(s,0)Σ^∞X₊ for X
in Sm_S and s ∈ ℤ. For each q, the inclusion of Σ^(2q,q)SH(S)^eff has a right
adjoint (Neeman–Brown representability, using compact generation). Its counit
is the q-th effective cover f_q E → E. Then s_q E := cofib(f_(q+1)E → f_q E). The localising subcategory and the
right-adjoint existence come from EnhancedDerivedSheaves E3.3,
E5:presentability.1, or from TriangulatedGenerationAndDecompositionsDictionary
Layer 8.

Locators:

- Voe02 §§1–2;
- SO12 §5;
- Bac17 §3.

Checks: the filing's three checks are kept.

**T29. Very effective spectra and the very effective cover.**

SH(S)^veff is the smallest full subcategory containing the Σ^∞_T X₊ and closed
under colimits and extensions. It is closed under ∧ and under Σ^(1,0) and
Σ^(2,1), but not under Σ^(−1,0), so it is not triangulated. The cover
f̃₀E → E is the right adjoint's counit, by presentability.

Locators:

- SO12 Definition 5.5, Lemma 5.6.

Over a perfect field, f̃₀E ≃ f₀(E_(≥0)) and SH(k)^veff = SH(k)^eff_(≥0) are
recorded comparisons (ARO20 Remark 2.2; Bac17 §3 Proposition 4).

Checks:

- 𝟙 is very effective, and so is Σ^(2,1)E for very effective E.
- SH(S)^veff ⊆ SH(S)_(≥0), from the generators.
- Correction to the filing's check "Σ^(−1,0)𝟙 is not very effective". Over a
  general base it has no elementary proof, so it is stated over a field k as a
  cited-theorem check. π_(−1,0)(Σ^(−1,0)𝟙) = π_(0,0)𝟙 is nonzero, because the
  unit 𝟙 → KGL sends 1 to 1 ∈ K₀(k). Connective spectra have π_(s,w) = 0 for
  s − w < 0 (Hoy15 Theorem 2.3).
- f̃₀E = E for very effective E.

**T30. kq.**

kq → KQ is the very effective cover of KQ, with the induced ring structure.
The same hypotheses as T26 apply. ARO20 imposes (1.6), essential smoothness
over a Dedekind domain, only for its theorems. Also kq_Λ = kq ∧ 𝟙_Λ.

Locators:

- ARO20 Definition 2.1;
- SO12 §5.

Checks: the filing's three checks are kept. They are unique factorisation of
the unit, π_(0,0) kq = GW(k), and the coreflection property.

## Suppliers

All on main unless marked otherwise. Sections are cited by number and title as
they stand on main.

- **SchemeKTheoryOperations §6.9.** H•(S), ℤ×Gr and K-representability for
  regular S. Used by T5 (comparison check), T8 and T22.
- **SchemeAndStackFoundations:**
  - §§2.12–2.14 (Nisnevich topology, distinguished squares, points);
  - §4.14 (Hilbert/Quot, Grassmannians);
  - §§5.1–5.6 (Chow groups, push-forward, c₁, projective bundles, Gysin,
    intersection products);
  - §5.13 (homotopy invariance).
- **AlgebraicVectorBundles Layers 1–4.** Pull-back, Hom, determinant, linear
  schemes.
- **MotivesAndAlgebraicCycles:**
  - §0.5 (numerical equivalence);
  - §§4.1–4.3 (finite correspondences, transfers, Nisnevich sheaves with
    transfers);
  - §4.6 (big DM_eff);
  - §4.9 (cancellation);
  - §4.11 (DM_gm, InvertTensor);
  - §4.18 (Chow bridge).
- **EnhancedDerivedSheaves:**
  - E0.3 and E3.2 (localisations, adjoints);
  - E3.3 (compact generation);
  - E5:abstract.1–4 (symmetric monoidal ∞-categories, algebras, monoidal
    localisations);
  - E5:presentability.1–2 (`tensorInversion`, Sp(C)).
- **GeneralizedCohomology:**
  - G2.2–G2.4 (topological symmetric spectra; target of realisation);
  - G2.11 (E∞ foundations);
  - G3.9 (localisation);
  - G4.2–G4.3 (Thom spaces and orientations, for comparison);
  - G5.3 (Thom spectra).
- **StableHomotopyKTheory §7.1.** Moore spectra.
- **BordismFormalGroups:**
  - F1.2 (Lazard ring);
  - F3.1 (p-typicalisation, BP_*);
  - F3.3 (K(n) coefficients, for comparison);
  - F5.1 (invariant ideals I_n).
- **GeometryOfNumbersAndQuadraticArithmetic.** §6.8a (dg categories with
  duality) and §6.10 (periodicity, Bott sequence).
- **HermitianKTheoryOfPoincareCategories.** §§0.2, 0.5, 1.3.
- **QuadraticFormInvariants §4A.** GW(k).
- **ModelCategoryTheory/ModelCategories §6.1.** Diagram model structures.
- **Open PR 5440, ModelCategoryTheory:**
  - BousfieldLocalization §§1.1, 2.1, 3.2;
  - MonoidalModelCategories.
- **Open PR 2270, InfinityCategoryTheory.** StableInfinityCategories §11.1
  (t-structures) and PresentableInfinityCategories.
- **Optional target supplier: TriangulatedGenerationAndDecompositionsDictionary
  (board target, not designed).** Layer 8 (localising subcategories) and Layer
  11 (generated t-structures). It consumes nothing motivic, so no cycle.
- **Libraries:**
  - Mathlib: `CategoryTheory.Localization`, `HomotopicalAlgebra` model
    categories, `SSet`, presheaves and sheaves, triangulated categories,
    `TStructure`, graded rings.
  - Tau Ceti: `TauCeti.AlgebraicGeometry.Scheme.nisnevichTopology`,
    `IsNisnevichCovering`, `ChowGroup`, `grassmannian`, projective bundles,
    `TauCeti.SymmetricSpectrum`.

## Consumers

The research papers of the census:

- **RSO24** (second motivic stable stems): T15–T19, T26–T30.
- **Vis24** (isotropic and numerical equivalence for Morava theories): T1–T4,
  T14, T21.
- **DV25** (Balmer spectrum of SH(k)): T1, T14, T21.
- **Fas25** (Suslin cancellation, smooth case): T9.
- **LS25** (rationality of low-degree hypersurfaces): T9.
- **AHI25** (Conner–Floyd for K-theory): partly. Its MS_S setting is out of
  scope; T20–T22 give the A¹-invariant shadow.

Future roadmaps on:

- isotropic motives and the Balmer spectrum of SH(k), which would also consume
  TensorTriangularGeometryDictionary;
- motivic stable stems;
- A¹-algebraic topology of vector bundles;
- the motivic Conner–Floyd and Hopkins–Morel theorems.

No roadmap on main or in an open PR consumes these notions today.

## Sources

The manifest is `sources.toml`; all entries are certified except LM07.

**Definitional:**

- Lev02, LM07 (uncertified), Vis19, Vis24 and LP09 for T1–T4;
- MV99 and PPR09K for T5–T13;
- Hov01 for T11–T13;
- Rob15 and BH21 for T5, T14, T21;
- Hoy15 for T16, T27;
- AM11 for T9;
- DI13 for T17;
- PPR08 and NSO09 for T19–T21, T24;
- CD19 for T23–T24;
- Sch17 for T25;
- PW18 for T26;
- Voe02 (author page), SO12, Bac17 and ARO20 for T28–T30.

**Consumers:** RSO24, DV25, Fas25, LS25, AHI25.

**Not read.** Jardine, *Motivic symmetric spectra* (Doc. Math. 2000), and
Voevodsky's ICM 1998 address are open access but sit on a host in no licence
class. They are not cited; their content enters through PPR09K Appendix A,
Hov01 and PPR08.

## Risks

- **Foundations in open PRs.** Left Bousfield localisation (PR 5440) and
  t-structures and presentable stable ∞-categories (PR 2270) are not on main.
  T5, T12, T27–T29 wait on them or on the TGD target. The design should route
  each through whichever lands first and must not restate them.
- **Size and carriers.** Sm_S is large. Lean carriers need an essentially small
  model (affine-bounded or finite-presentation skeleton). Mathlib has model
  categories and localisation, but no simplicial-presheaf injective/projective
  model structure on a site and no Bousfield localisation. So most of Strand B
  is a README target only, and Suggested.lean is likely limited to Strand A
  shapes (T1 as a structure) and the Nisnevich-site pieces.
- **Two forms of SH.** The model-categorical form (T14) and the ∞-categorical
  form (`tensorInversion`) must be declared once each, with the comparison
  recorded, not proved.
- **The big DM(k,R) is new.** MotivesAndAlgebraicCycles has only the
  triangulated DM_eff and the small DM_gm. T23 needs an ∞-categorical
  enhancement of §4.6, which is a real piece of work. If the design cannot
  build it, the motive functor and MR (T23–T24) shrink to statements over DM_gm
  on compact objects, recorded as a narrowing.
- **Sign conventions.** These are the orientation sign (T20), the sign of η
  (T17), and the bidegree grading (Hoy15 versus the filing's (s,w)). Each
  needs one stated convention.
- **Generality versus SKO §6.9.** T5 and T8 are wider than SKO's regular-S
  forms. The comparison is a check in this roadmap, so SKO must not later
  consume T5 (that would be a cycle).
- **Paywalled LM07.** Its section-level locators are uncertified. The
  definitions are pinned instead through Lev02, Vis19 and Vis24.
- **AHI25 is only partly served.** Its main theorem lives in MS_S, which is out
  of scope.
- **KQ chain.** KQ depends on GeometryOfNumbersAndQuadraticArithmetic dg-level
  GW and on HermitianKTheoryOfPoincareCategories, which sit at different
  positions in the merge order.

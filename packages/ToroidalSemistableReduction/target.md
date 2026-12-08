Verdict: design
Name: ToroidalSemistableReduction
Base: none
Owner: none

# Toroidal semistable reduction: semistable models after base change in characteristic zero, the base-change dictionary, and weak semistable reduction

Filed as board issue #26535. The triage evidence (searches, verified locators, sibling comparison) is in
`reports/TARGET-ToroidalSemistableReduction.md`. A design job starts from the decisions D1–D10 below,
the final targets S1–S6, and the table mapping the filed layer letters to those targets.

## Scope

This roadmap owns the passage from a family to a semistable family by a finite (or generically finite)
base change followed by a modification, read through the cone complex of a toroidal scheme:

- semistable models over a discrete valuation ring in chart form, their logarithmic and fan
  descriptions, and their comparison with the strict semistability predicate of
  SchemeAndStackFoundations §4.20;
- weakly semistable and semistable morphisms of toroidal schemes over a base of any dimension, the
  corresponding maps of cone complexes, and the coordinate form of a semistable morphism;
- the base-change dictionary: the fs base change of a toroidal morphism along a Kummer morphism of the
  base is the normalized base change, and its complex is the induced lattice alteration, cone by cone;
  Kawamata's covering and the toroidal base change built on it; Cartier coverings of simplicial bases;
- semistable reduction over a base of dimension one: T. Saito's theorem for log smooth schemes over any
  discrete valuation ring, its consequence over discrete valuation rings of residue characteristic zero,
  the global form over a regular one-dimensional base, and the theorem of Kempf, Knudsen, Mumford and
  Saint-Donat (KKMS) in its published form;
- over a base of any dimension: the classical toroidalization theorems as comparisons, combinatorial
  weak semistable reduction, Illusie–Temkin's saturation theorem and weak semistable reduction for
  quasi-excellent schemes of characteristic zero, Abramovich–Karu's theorem as its case, and Karu's
  theorem in relative dimension at most three.

It does not own, and imports by name and section: cone complexes, subdivisions, lattice alterations and
the Knudsen–Mumford–Waterman theorem for complexes (ConeComplexesAndSubdivisions); toroidal schemes,
their strata, Kato fans, cone complexes, the dictionary between subdivisions and toroidal modifications,
toroidal blow-ups, toroidal morphisms and the criteria for equidimensionality and reduced fibres
(ToroidalEmbeddings); log structures, fs fibre products, integral, Kummer and log smooth morphisms, log
regularity (CrystallineCohomology CR.5:log-algebra); log regular pairs, log blow-ups as normalized
blow-ups, monoidal desingularization, alterations of Noetherian schemes, pseudo-projective morphisms,
snc supports, universal resolvability and the log smooth desingularization of morphisms
(AdicCoefficientsAndComparisonsPartII); resolution and principalization in characteristic zero
(ResolutionOfSingularitiesCharacteristicZero); the strict semistability predicate, de Jong's alteration
theorems, snc divisors (SchemeAndStackFoundations); Kummer extensions of a discrete valuation ring
(AbhyankarLemma).

Outside the roadmap, with their owners: nodal and stable reduction of curves (StableReduction Layers 7–8;
TropicalAndBerkovichArithmetic §2.10 over rank-one valuation rings; AdicCoefficientsAndComparisonsPartII
Layer PA.5); semistable reduction of abelian varieties (NeronModelsAndSemistableAbelianVarieties
§§3.1, 3.10); dual complexes and skeleta of models (NormalizedLinksAndModelFunctions Layer 5, §§5.1
and 5.4 of its board design #27426, not yet a roadmap pull request; TropicalAndBerkovichArithmetic);
factorization of birational maps (the planned
WeakFactorizationOfBirationalMaps); nearby cycles and monodromy (LefschetzPencilsAndVanishingCycles).
Not treated: semistable reduction in positive or mixed residue characteristic beyond the log smooth case
of S4 (a); models over non-discrete valuation rings; polystable models; reduction procedures compatible
with base change or using stacks. Not targets (named only): the semistable reduction conjecture over a
base of any dimension (Abramovich–Karu, Conjecture 0.2 and its combinatorial form Conjecture 8.4;
Karu, Conjecture 1.5 beyond relative dimension three), Adiprasito–Liu–Temkin, Theorems 2.7, 4.5 and 4.7
(preprint), Abramovich–Rojas, Theorem 0.6 (preprint).

### Decisions taken in triage

- **D1 (new roadmap).** No roadmap on main, no open roadmap pull request, no board package and no
  pinned declaration owns the semistable reduction theorem of KKMS, Saito's log smooth semistable
  reduction, the base-change dictionary, weakly semistable morphisms, weak semistable reduction or
  Karu's theorem. The neighbours own adjacent statements only: AdicCoefficientsAndComparisonsPartII §6.1
  the log smooth desingularization of morphisms (with P = ∅ it is Illusie–Temkin, Theorem 3.9);
  ConeComplexesAndSubdivisions §11.2 the combinatorial theorem over the half-line;
  SchemeAndStackFoundations §4.20 strict semistability and de Jong's semistable alteration theorem;
  StableReduction Layer 7 the case of curves. StableReduction and its Part II continue towards moduli
  of curves, not towards toroidal methods, so this is not a Part II: verdict `design`.
- **D2 (no merge).** ToroidalEmbeddings (#26516) and ConeComplexesAndSubdivisions are suppliers and
  name this target as a consumer. WeakFactorizationOfBirationalMaps (#26543) plans factorization; it
  cites this filing's Layer 0 (d) only for reading toroidal morphisms as log smooth, which is now
  ToroidalEmbeddings T9 (a)–(b), so it needs nothing from here. WeightedResolutionCharacteristicZero
  plans weighted blow-ups. NormalizedLinksAndModelFunctions' target lists this roadmap as citing its
  Layer 5; the filing names that layer only as the owner of an excluded subject (dual complexes,
  skeleta), so there is no edge in either direction.
- **D3 (carrier).** The filing leaves open whether statements are made for toroidal embeddings in the
  sense of KKMS or for Zariski log regular schemes (its convention (iv)). The ToroidalEmbeddings triage
  (its D3) chose the carrier for the family: a toroidal scheme is a Noetherian (X, U) with (X, X ∖ U) a
  log regular pair (AdicCoefficientsAndComparisonsPartII §4.1) whose log structure is Zariski, and a
  toroidal morphism is a log smooth morphism of toroidal schemes (ToroidalEmbeddings T9 (a)). This
  roadmap states its definitions and general theorems on that carrier. Statements printed only for
  toroidal embeddings over an algebraically closed field (Abramovich–Karu, Karu, KKMS) are stated in
  their setting as consequences, read through the comparisons ToroidalEmbeddings T1 (b) and T9 (b);
  they are not a second theory.
- **D4 (generality).** Base of dimension one: the general statements are S4 (a) (log smooth schemes over
  any discrete valuation ring), S4 (b) (any discrete valuation ring of residue characteristic zero) and
  S4 (c) (a regular one-dimensional base of characteristic zero with finitely many bad points); the
  theorem of KKMS (S4 (d)) is their consequence in its published setting. Base of any dimension: the
  general statements are Illusie–Temkin, Theorems 3.7 and 3.10 (S5 (c), (d)); Abramovich–Karu,
  Theorem 0.3, is the case Z = ∅ for projective varieties over an algebraically closed field
  (Illusie–Temkin, Remark 3.10.1 (i)) with projectivity added (S5 (e)). Toroidalization is owned by
  AdicCoefficientsAndComparisonsPartII §6.1 (P = ∅); here only its classical forms are compared (S5 (a)).
- **D5 (strict semistability over any discrete valuation ring).** The Lean predicates of
  SchemeAndStackFoundations §4.20 (`Formal.DeJong.IsSVariety`, `SemistableConditions`,
  `IsStrictlySemistable`, `IsStrictSemistablePair`) already take an arbitrary `IsDiscreteValuationRing`
  with no completeness hypothesis; only the README's API statements (`.isRegular`, `.snc_specialFiber`,
  `.smooth_over_model`) sit in the trait context. Gap on SchemeAndStackFoundations §4.20: state those
  three over an arbitrary discrete valuation ring (`.snc_specialFiber` keeps its perfect residue field;
  `.baseChange_etale` is not requested). No second predicate is defined. Since `IsSVariety` asks for an
  integral total space and a base change of an integral model can be reducible, conclusions over a ring
  R′ are stated with the chart condition of S1 (b), which is equivalent to strict semistability of
  every connected component (S1 (b)).
- **D6 (saturated morphisms).** Saturated morphisms of fs log schemes (Illusie–Temkin §3.6.1, after
  Tsuji) are not defined on main. Gap on CrystallineCohomology CR.5:log-algebra.2: the definition, its
  stability under composition and fs base change (Illusie–Temkin, Remark 3.6.2 (ii)), the chart
  description (Remark 3.6.2 (iii)), and Proposition 3.6.4 (ii) (an integral log smooth morphism is
  saturated exactly when its fibres are reduced; Proposition 3.6.4 (i), flatness, is already the
  supplier's). This roadmap states its targets with "integral, with geometrically reduced fibres", so
  that only the comparison with "saturated" waits on the gap.
- **D7 (Abramovich–Karu §§5–7).** ToroidalEmbeddings leaves §§5–7 of Abramovich–Karu here. Owned: the
  Kawamata covering and the toroidal base change (§5), and the Cartier covering of a base with quotient
  singularities (Proposition 7.1), which the geometric form of Karu's theorem needs through
  Abramovich–Karu, Proposition 8.5. The design should state Proposition 7.1 with the normalized base
  change of S3 (a) in place of the unnormalized fibre product; then mild morphisms (Definition 0.4,
  Proposition 6.5, with the rational Gorenstein singularities of §6) are not needed and are not treated.
  If the design keeps the source's unnormalized form, §6 comes with it.
- **D8 (filed conventions).** (i) "Kummer base change" of a model over R is the fs base change of S3 (a)
  along R → R[s]/(sᵉ − π) (AbhyankarLemma §0.2), whose underlying scheme is the normalization of the
  closure of the generic fibre in the fibre product; whether it gets a name is the design's choice, as
  is a name for "strict normal crossings model". (ii) The chart condition of S1 (b) needs a name
  distinct from SchemeAndStackFoundations' "strictly semistable". (iii) "Trait" is
  SchemeAndStackFoundations' word for a complete discrete valuation ring and is not used for others.
  (v) Convex functions as in ConeComplexesAndSubdivisions §4.1; T. Saito's Lemmas 2.4–2.5 enter with a
  minus sign. (vi) Projective means ModularCurves §0.7 (Stacks, Tag 01W8), over an affine base Tau
  Ceti's `AlgebraicGeometry.Scheme.IsProjectiveOver`.
- **D9 (texts not needed).** The local steps of Illusie–Temkin's proof of Theorem 3.7 cite
  Illusie–Kato–Nakayama (J. Math. Sci. Univ. Tokyo 12 (2005)), Appendix A.4.3–A.4.4, which was not
  opened (no legal copy found by the service). Their combinatorial content is Abramovich–Karu,
  Proposition 4.4 (exactness by a projective subdivision of the base) and Proposition 5.9 with the proof
  of 5.1 (reduced fibres by a lattice alteration), which are readable; S5 (b) and S3 (a) carry them.
  Tsuji's paper is cited for attribution only, through Illusie–Temkin §3.6. No text is requested.
- **D10 (size).** Six target families. If one reviewable roadmap is not possible, the natural cut is
  after S4: a ToroidalSemistableReductionPartII with S5–S6 (bases of any dimension), which consumes
  S1–S3.

## Final targets

Notation: k a field; R a discrete valuation ring with uniformizer π, fraction field K and residue field
κ; toroidal schemes, their complexes Σ_X and the map Σ_f of a toroidal morphism as in
ToroidalEmbeddings T3; morphisms, subdivisions and lattice alterations of cone complexes as in
ConeComplexesAndSubdivisions §§1.3, 2.1, 2.4. Sources are cited by their own numbering; versions are in
`sources.toml` (Abramovich–Karu by its arXiv v1 numbering, T. Saito by the numbering of the preprint
UTMS 2001-27).

**S1. Semistable models over a discrete valuation ring.**
(a) Strict semistability over any R is SchemeAndStackFoundations' `IsStrictlySemistable` (D5), with the
API requested there.
(b) Chart condition (T. Saito, Definition 1.6). For X locally of finite presentation over R and U ⊆ X
open: (X, U) satisfies the chart condition when, étale locally on X, X is étale over
Spec R[T_0, …, T_n]/(T_0 ⋯ T_r − π) with U the preimage of the locus where T_0 ⋯ T_m is invertible,
0 ≤ r ≤ m ≤ n, π some uniformizer, n allowed to vary between charts; the Zariski-local form replaces
étale neighbourhoods by Zariski opens. Prove: X is regular, U ⊆ X_K is the complement of a normal
crossings divisor (same place); for κ perfect, X satisfies it with U = X_K exactly when X is regular and
flat over R, X_K is smooth and the complement of U is a normal crossings divisor with relative normal
crossings generic fibre (T. Saito §1.2, after Definition 1.6). Comparison, to be established (no opened
source states it over a non-complete ring): for f : X → Spec R with `IsSVariety f`, the Zariski-local
chart condition with U = X_K is equivalent to `SemistableConditions K f`; for U ⊊ X_K, its relation with
`IsStrictSemistablePair` (the horizontal strata). For X separated and of finite type over R, the
Zariski chart condition with U = X_K holds exactly when every connected component of X is strictly
semistable (a Zariski chart makes every component of the special fibre regular, so the components form
an `SNCData`).
Checks: Spec R[x, y]/(xy − π) satisfies it; xy − π² (singular) and x² − π (non-reduced special fibre)
do not; the chart condition implies neither integrality nor separatedness.
(c) Log and fan form (T. Saito, Lemmas 1.7 and 2.7 (2), Definition 2.2). With the log structure of the
closed point on Spec R (Kato fan Spec ℕ, ToroidalEmbeddings T2): a pair satisfying the chart condition
is log smooth over R; a Noetherian Zariski log regular X, log smooth over R, satisfies the Zariski chart
condition with its interior exactly when every stalk of its fan is free and each rank-one stalk receives
ℕ by an isomorphism or by zero (T. Saito's "saturated over ℕ"). Through ToroidalEmbeddings T3: exactly
when Σ_X is regular and Σ_f : Σ_X → ℝ_{≥0} takes the value 0 or 1 at every primitive ray generator. When
U = X_K (no ray on which Σ_f vanishes) this says that Σ_f is semistable over the half-line in the sense
of S2 (a); rays with value 0 are the horizontal boundary, which S2 (a) excludes. Owned elsewhere and compared: the formal semistable charts
over a complete ring of mixed characteristic (CrystallineCohomology CR.5:log-algebra.6) and the local
form of a log smooth morphism to a regular one-dimensional scheme
(AdicCoefficientsAndComparisonsPartII §4.8).

**S2. Weakly semistable and semistable morphisms.**
(a) Maps of complexes (Abramovich–Karu, Definition 8.1; Karu, Definition 1.4, printed p. 113). A
morphism f_Σ : Σ_X → Σ_B of cone complexes (ConeComplexesAndSubdivisions §1.3) whose preimage of the
zero cells is the zero cells is weakly semistable when Σ_B is regular and every cell of Σ_X maps onto a
cell of Σ_B with its lattice mapping onto that cell's lattice; semistable when Σ_X is regular too.
Check: for the half-line this is the condition of ConeComplexesAndSubdivisions §11.2.
(b) Morphisms (Abramovich–Karu, Definition 0.1; Illusie–Temkin, Remark 3.6.6). A toroidal morphism
f : (X, U_X) → (B, U_B) is weakly semistable when B is regular, U_X = f⁻¹(U_B), f is integral and its
geometric fibres are reduced; semistable when X is regular too. Comparisons: for B regular, f is
integral exactly when it is flat, exactly when it is equidimensional (Abramovich–Karu's item 4.6 as
recorded by Illusie–Temkin, Remark 3.6.6; Illusie–Temkin, Propositions 3.6.4 (i), 3.6.5 over a field;
the general case to be established); for f integral, reduced fibres is saturatedness (D6). Dropping
U_X = f⁻¹(U_B) gives the notion of Illusie–Temkin ("log smooth and saturated", with horizontal boundary
allowed), which S5 (c), (d) produce; it is a condition on the same predicates, not a second definition.
(c) The dictionary. For f surjective toroidal: U_X = f⁻¹(U_B) exactly when Σ_f⁻¹ of the zero cells is the
zero cells (Abramovich–Karu, proof of Proposition 4.4); f is weakly semistable, resp. semistable, exactly
when Σ_f is (from ToroidalEmbeddings T7 (a) for regularity and T9 (e) for equidimensionality and reduced
fibres, whose general form that roadmap proves or keeps in its setting). Check: for B a regular curve,
o ∈ B closed, X regular, f⁻¹(o) = Σ mᵢEᵢ with snc support and U_X = X ∖ f⁻¹(o), on the cone ℝ^r_{≥0} of
a stratum on exactly E_{i_1}, …, E_{i_r}, Σ_f is a ↦ Σ_j m_{i_j} a_j (ToroidalEmbeddings T3 (a), (d)).
(d) Coordinate form (Karu, Conjecture 1.3; Abramovich–Karu §0.3). Over a field, a semistable toroidal
morphism of schemes of finite type has, at every closed point, formal coordinates x_1, …, x_n and
t_1, …, t_m with t_i = x_{l_{i−1}+1} ⋯ x_{l_i}, 0 = l_0 < ⋯ < l_m ≤ n (Karu §1.1, after Conjecture 1.5,
for his complexes; route through Kato's structure theorem, the gap D9 of ToroidalEmbeddings). Check: for
t_1 = x_1x_2, t_2 = x_3x_4 not every fibre is a normal crossings divisor (Abramovich–Karu §0.4;
Casalaina-Martin, (9.1), p. 106).

**S3. Base change, normalization and lattice alterations.**
(a) The dictionary for base change. Let f : (X, U_X) → (B, U_B) be a toroidal morphism and
g : (B′, U_B′) → (B, U_B) a morphism of toroidal schemes with U_B′ = g⁻¹(U_B) whose characteristic maps
are Kummer (CrystallineCohomology CR.5:log-algebra.2). The fs fibre product X′ (same supplier) with its
interior is a toroidal scheme, log smooth over B′; its underlying scheme is the normalization of the
closure of U_X ×_{U_B} U_B′ in X ×_B B′; the map of Kato fans is locally an isomorphism onto the fibre
product of fans (T. Saito, Lemma 2.8 (1), §2.2). When Σ_B′ → Σ_B is an isomorphism on every cell onto a
lattice alteration N′ of Σ_B, Σ_X′ → Σ_X is an isomorphism on every cell onto the induced lattice
alteration N ∩ Σ_f⁻¹(N′) (ConeComplexesAndSubdivisions §2.4), several cells possibly lying over one
(Abramovich–Karu, proof of Proposition 8.5). No characteristic hypothesis: inseparable Kummer maps are
allowed (Illusie–Temkin, proof of Theorem 3.7).
Checks: Abramovich–Karu, Lemma 5.3 (toric morphisms, normalization of the fibre product); the base
change along ℕ → ℕ, 1 ↦ e, over a discrete valuation ring (the filing's T. Saito comparison); KKMS,
Chapter II, Lemmas 1–2, pp. 102–103, as printed by Casalaina-Martin, Examples 3.2–3.4 and Remark 3.5:
for X = V(t − x_1^{a_1} ⋯ x_r^{a_r}) over k[t] and d a multiple of ℓ = lcm(aᵢ), the normalized base change
X_d along t ↦ t^d has gcd(aᵢ) connected components, reduced fibre over 0, is toroidal, and
X_d = B_d ×_{B_ℓ} X_ℓ; X_d need not be regular; xy = t becomes the singular xy = s² after t = s², so
semistability is not stable under base change.
(b) Global covers over a regular base (Kawamata, Theorem 17, printed p. 262, over ℂ; Abramovich–Karu,
Lemma 5.6, over an algebraically closed field of characteristic zero, with the auxiliary divisors H_ij;
Lemmas 5.7–5.8; Propositions 5.1 and 5.9). For f : X → B projective, surjective, equidimensional and
toroidal with B regular and U_X = f⁻¹(U_B), and positive integers mᵢ on the rays of Σ_B: a finite cover
B′ → B with B′ regular and toroidal, Σ_B′ → Σ_B an isomorphism on cells onto the lattice alteration
generated by the mᵢuᵢ, and the normalized base change X′ as in (a); with mᵢ the least common multiple of
the multiplicities over the ray uᵢ, X′ → B′ is equidimensional with reduced fibres. The source states X′
without discussing its irreducibility: stated for each connected component.
(c) Cartier covering (Abramovich–Karu, Proposition 7.1, D7). For a projective toroidal base with
simplicial complex (quotient singularities) and a toroidal f with U_X = f⁻¹(U_B): a finite cover by a
regular toroidal B′ whose complex maps isomorphically on cells onto the lattice alteration generated by
the primitive ray generators, with the normalized base change of (a).

**S4. Semistable reduction over a base of dimension one.**
(a) Log smooth schemes over any R (T. Saito, Theorems 1.8 and 2.9; the case U = X_K is attributed there
to Yoshioka). Let X be an fs log scheme log smooth and of finite type over R with interior U. Fix, for a
finite separable extension L/K, a discrete valuation of L extending that of K, with valuation ring R_L
and ramification index e_L (unique when R is henselian). There is e ≥ 1 such that: if e_L = e, a log
blow-up of a fractional ideal (T. Saito §2.1: projective, log étale) of the fs base change X ×^{fs}_R R_L
satisfies the Zariski-local chart condition with its interior (Theorem 2.9 (1)); if (X, U) satisfies the
Zariski chart condition, so does some log blow-up of its fs base change to any such R_L (Theorem 2.9 (2));
and for every L with e | e_L there is a projective log étale W → X ×^{fs}_R R_L, an isomorphism over
U ⊗_K L, with (W, preimage of U ⊗_K L) satisfying the chart condition (Theorem 1.8). No hypothesis on the
residue characteristic. Route: T. Saito §2 (fan forms of the regular subdivision and of the theorem of
Knudsen, Mumford and Waterman, his Lemmas 2.3–2.5) read through ConeComplexesAndSubdivisions §§8.2,
10.1, 11.1–11.2 and S1 (c), S3 (a); the reduction of a fan with horizontal part (proof of Lemma 2.3 (2))
is to be established before design.
(b) Residue characteristic zero (KKMS, Chapter IV §3, by locator, as used by Kollár–Nicaise–Xu,
paragraph 16, over an excellent discrete valuation ring containing a field of characteristic zero; no
opened source states it in this form: to be established). Let κ have characteristic 0 and X be integral,
separated, flat and of finite type over R with X_K smooth. There is e ≥ 1 such that for every positive
multiple e′ of e, with R′ = R[s]/(s^{e′} − π) (a discrete valuation ring, AbhyankarLemma §0.2) and K′ its
fraction field, there is a projective X′ → X ×_R R′, an isomorphism over K′, with (X′, X′_{K′})
satisfying the Zariski-local chart condition; equivalently (S1 (b)) every connected component of X′ is
strictly semistable over R′. Route: R is excellent (SchemeAndStackFoundations §0.21); a regular projective
modification with snc special fibre support, isomorphic over X_K (ResolutionOfSingularitiesCharacteristicZero
§7.7); its log smoothness over R from the local equations π = u·∏ x_i^{a_i}, the smoothness of strata in
characteristic zero and Kato's chart criterion (CrystallineCohomology CR.5:log-algebra.3;
AdicCoefficientsAndComparisonsPartII §4.8 is the converse); then (a) over R[s]/(sᵉ − π) and (a) again
from there to R′.
(c) Global form over a one-dimensional base (to be established). Let B be a regular one-dimensional
Noetherian scheme over ℚ, T a finite set of closed points, and π : X → B separated, flat and of finite
type with X integral and π smooth over B ∖ T. There are a finite f : B′ → B with B′ regular of dimension
one and f⁻¹(o) a single point for each o ∈ T, and a projective p : X′ → X ×_B B′, an isomorphism over
f⁻¹(B ∖ T), with X′ regular and every fibre over f⁻¹(T) reduced with snc support. KKMS's form adds that p
is the blow-up of an ideal sheaf trivial away from f⁻¹(T). Route: (b) at each point of T, a Kummer cover
from a rational function with simple zeros at T, spreading out and gluing; composites of blow-ups are
blow-ups (LocalUniformization §3.2).
(d) The theorem of KKMS (the theorem on p. 53 of the book, by locator; as printed by Casalaina-Martin,
Theorem 3.1, p. 78, and Karu, Theorem 1.1). k algebraically closed of characteristic 0, B open in a
nonsingular curve, o ∈ B closed, π : X → B surjective from a variety, smooth over B ∖ {o}: a finite
f : B′ → B with B′ nonsingular and f⁻¹(o) = {o′}, a nonsingular variety X′ and a projective
p : X′ → X ×_B B′, the blow-up of an ideal sheaf trivial away from the fibre over o′, an isomorphism over
B′ ∖ {o′}, with π′⁻¹(o′) reduced with snc support; hence X′ ×_{B′} Spec O_{B′,o′} is
`IsStrictlySemistable` over O_{B′,o′} (S1 (a), D5). Derived from (c), with one more step: X′ is integral
only for a suitable f (see Risks, catch 1). Karu prints the theorem with π flat (automatic here) and p
proper birational.

**S5. Bases of any dimension.**
(a) Toroidalization: owned by AdicCoefficientsAndComparisonsPartII §6.1 (with P = ∅, which is
Illusie–Temkin, Theorem 3.9; qe ℚ-schemes are universally resolvable, Illusie–Temkin, Remark 3.3.4 (i)).
Here, as comparisons read through ToroidalEmbeddings T1 (b), T9 (b): Abramovich–Karu, Theorem 2.1 (k
algebraically closed of characteristic 0, f projective surjective with geometrically integral generic
fibre, Z a proper closed subscheme; m_X⁻¹(Z) has snc support in the boundary), a Check of §6.1; and
Abramovich–Denef–Karu, Theorem 1.1 (any field of characteristic 0, f dominant, strict toroidal
embeddings, f′ quasi-projective, X′ and B′ quasi-projective), whose conclusions (1)–(3) follow from §6.1
and whose conclusion (4) (m_X restricted to U_X′ is an open immersion) and quasi-projectivity are
targets here, with ADK's proof as route.
(b) Combinatorial weak semistable reduction (Abramovich–Karu, Proposition 4.4 and the proof of
Proposition 5.1; as recorded by Karu, §1.1, after Conjecture 1.5). For f_Σ : Σ_X → Σ_B surjective with
f_Σ⁻¹(zero cells) = zero cells: projective subdivisions Σ′_B (regular) and Σ′_X with an induced morphism
(ConeComplexesAndSubdivisions §§2.3, 4.2–4.4, 8.2), and a lattice alteration of Σ′_B with its induced
alteration of Σ′_X, after which the morphism is weakly semistable (S2 (a)). The source's complexes have
cells meeting in one face; for the complexes of ConeComplexesAndSubdivisions the design passes through
barycentric subdivisions (its §5.1), as that roadmap does in §11.1.
(c) Saturation (Illusie–Temkin, Theorem 3.7). Let f : (X, Z) → (S, W) be log smooth of finite type with
(S, W) a log regular pair, S Noetherian and universally ℚ-resolvable (Illusie–Temkin §3.3.3;
AdicCoefficientsAndComparisonsPartII §0.9 with all primes allowed). There is an alteration h : S′ → S
with S′ regular, h⁻¹(W) an snc support, and the fs base change of f integral with reduced fibres. No
characteristic hypothesis. Route: Illusie–Temkin's proof, with the local steps of D9 taken from (b) and
S3 (a), the reduction to a regular base with snc boundary by AdicCoefficientsAndComparisonsPartII §4.3,
and toroidal blow-ups (ToroidalEmbeddings T6).
(d) Weak semistable reduction for quasi-excellent schemes (Illusie–Temkin, Theorem 3.10). S reduced,
Noetherian, quasi-excellent of characteristic 0, f : X → S maximally dominating of finite type
(AdicCoefficientsAndComparisonsPartII §0.2) with X reduced, Z ⊆ X nowhere dense closed: an alteration
S′ → S with S′ regular, a modification X′ → (X ×_S S′)^pr of the proper transform (the schematic closure
of the generic fibres, Illusie–Temkin, Theorem 3.4), a pseudo-projective f′ : X′ → S′ compatible with f
(§0.5), an snc support W′ ⊆ S′, and Z′ the union of the preimage of Z and f′⁻¹(W′), with (X′, Z′) →
(S′, W′) log smooth, integral, with reduced fibres. When Z = ∅, Z′ = f′⁻¹(W′); the log structure of
(X′, Z′) being Zariski, as Illusie–Temkin's construction (fs base change of a pair with snc boundary)
gives, to be checked at design, f′ is then weakly semistable in the sense of S2 (b). Route: §6.1
(P = ∅) then (c).
(e) Abramovich–Karu's theorem (Abramovich–Karu, Theorem 0.3; published form as printed by
Casalaina-Martin, Theorem 9.1, p. 106). k algebraically closed of characteristic 0, X → B surjective of
projective varieties with geometrically integral generic fibre: a projective alteration B′ → B with B′
nonsingular, a projective variety X′ with a projective modification X′ → P, P the proper transform in
X ×_B B′, and X′ → B′ weakly semistable. Derived from (d) with Z = ∅ (Illusie–Temkin, Remark 3.10.1 (i));
projectivity from f proper (pseudo-projective and proper is projective, §0.5) and from the projective
alterations in Illusie–Temkin's proofs. The source's "modification of X ×_B B_1" presupposes an
irreducible fibre product (its §0.10); the published "strict modification" was not opened; the proper
transform is used.

**S6. Semistable reduction in relative dimension at most three (Karu, Theorem 1.6).**
(a) Combinatorial: for f_Σ as in S5 (b) with dim σ − dim f_Σ(σ) ≤ 3 for every cell σ, S5 (b) holds with
"semistable" in place of "weakly semistable" (Karu §§2–4).
(b) Geometric: k algebraically closed of characteristic 0, f : X → B surjective of projective varieties
with geometrically integral generic fibre, of relative dimension at most three: a proper surjective
generically finite B′ → B and a proper birational X′ → P, P the proper transform in X ×_B B′, with
X′ → B′ semistable (S2 (b)) and hence of the coordinate form (S2 (d)). Karu writes X′ → X ×_B B′, which
need not be integral; P is used. Route: Abramovich–Karu, proof of Proposition 8.5, with S5 (a), (e),
(a) of this target, S3 (b)–(c), ToroidalEmbeddings T4, T9 (c); the passage from complexes whose cells
may share several faces (ToroidalEmbeddings T3 (c)) to Karu's complexes by barycentric subdivision is to
be established before design.

### Filed layer letters and the targets above

| filed | here | filed | here |
|---|---|---|---|
| 0 (a) strict semistability | S1 (a), D5 (gap on SchemeAndStackFoundations §4.20) | 2 (a) KKMS; finite set T | S4 (d); S4 (c) |
| 0 (b) chart form | S1 (b) | 2 (b) T. Saito | S4 (a) |
| 0 (c) weakly semistable, coordinate form | S2 (b), (d) | 2 (c) residue characteristic 0 | S4 (b) |
| 0 (d) log form, saturated | S2 (b), D6 (gap on CR.5:log-algebra.2) | 3 (a) toroidalization | AdicCoefficientsAndComparisonsPartII §6.1; S5 (a) |
| 1 (a) maps of complexes | S2 (a) | 3 (b) combinatorial weak semistable reduction | S5 (b) |
| 1 (b) semistability on the complex | S2 (c) | 3 (c) Abramovich–Karu, Theorem 0.3 | S5 (e) |
| 1 (c) toric base change | S3 (a), Check | 3 (d) Illusie–Temkin 3.7, 3.10 | S5 (c), (d) |
| 1 (d) Kawamata's covering | S3 (b) | 3 (e) Karu, Theorem 1.6 | S6 |
| 1 (e) toroidal base change, Proposition 7.1 | S3 (b), (c), D7 | 3 (f) not targets | Scope |
| 1 (f) base of dimension one (KKMS Lemmas) | S3 (a), Checks | conventions (i)–(vi) | D3, D8 |
| 1 (g) log form over R (Lemmas 1.7, 2.7, 2.8) | S1 (c), S3 (a) | | |

Supplier labels as filed and their sections: ConeComplexesAndSubdivisions (its design report's table)
0 (b) → §§1.1–1.2, 0 (c) → §1.3, 0 (e) → §§1.4, 3.3, 0 (f) → §2.4, 0 (g) → §§1.3, 2.4, 1 (a) → §2.1,
1 (c) → §§0.2, 2.1, 1 (e) → §3.3, 1 (g) → §§5.1–5.2, 2 (d) → §4.2, 2 (e) → §4.3, 3 (c) → §8.2,
5 (a), (b) → §10.1, 6 (e) → §11.1, 6 (f) → §11.2. ToroidalEmbeddings (its target.md table) 0 (a) → T1 (b1),
0 (c) → T1 (b2)–(b3), 1 (a) → T3 (a), 1 (c) → T3 (c), 1 (d) → T3 (d), 2 (b) → T4, 2 (c) → T5 (b),
2 (d) → T7 (a), 2 (f) → T9 (c), 3 (a) → T9 (a)–(b), 3 (e)–(f) → T9 (e), 3 (g) → T9 (b), 4 (b)–(c) → T2,
T3 (a)–(c), 4 (e3) → T6 (b).

## Suppliers

On main:

- SchemeAndStackFoundations §4.20 (`IsSVariety`, `SemistableConditions`, `IsStrictlySemistable`,
  `IsStrictSemistablePair`, `TraitHom.ramificationIndex`; gap D5), §4.17 (snc divisors), §4.16
  (alterations of integral schemes), §4.11 (modifications, strict transforms), §4.13 (regular schemes),
  §§0.20–0.21 (excellence; Dedekind domains of characteristic zero are excellent).
- AdicCoefficientsAndComparisonsPartII §0.2 (maximally dominating morphisms), §0.3 (alterations of
  Noetherian schemes), §0.5 (pseudo-projective morphisms), §0.8 (snc supports), §0.9 (universal
  resolvability), §4.1 (log regular pairs), §4.2 (log blow-ups as normalized blow-ups), §4.3 (monoidal
  desingularization), §4.7 (intermediate boundaries), §4.8 (local forms over regular one-dimensional
  bases), §6.1 (log smooth desingularization of morphisms).
- CrystallineCohomology CR.5:log-algebra.1 (charts, fs monoids), .2 (integral and Kummer morphisms, fs
  fibre products; gap D6), .3 (log smooth morphisms, Kato's chart criterion, flatness of integral log
  smooth morphisms), .4 (log regularity, log smoothness over log regular schemes), .6 (formal semistable
  charts, a comparison).
- LefschetzPencilsAndVanishingCycles §0.10 (log blow-ups, regular log blow-up resolution).
- ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7.
- AbhyankarLemma §0.2 (A[X]/(Xⁿ − π) is a discrete valuation ring of ramification index n), §§0.3–0.4.
- AlgebraicModuliForArithmeticGeometry §5.4 (normalization); ModularCurves §0.7 (projective
  morphisms); StableReduction Layers 0, 2, 4 (`FiniteDVRExtension`, relative Proj, blow-ups);
  WeilConjectures §6.2 (toric schemes over any ring, for the toric Checks).
- Library: Mathlib `IsDiscreteValuationRing`, `AlgebraicGeometry.Scheme.Hom.normalization`, `Etale`,
  `Smooth`; Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular`, `TauCeti.AlgebraicGeometry.IsNormalScheme`,
  `TauCeti.AlgebraicGeometry.IsModification`, `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
  `AlgebraicGeometry.Scheme.IsProjectiveOver`, `TauCeti.specialFiberι`, `TauCeti.genericFiber`.

Earlier in the merge order (open roadmap pull requests and board items):

- ConeComplexesAndSubdivisions (#4702): §§1.1–1.4, 2.1–2.4, 3.3, 4.1–4.4, 5.1–5.2, 8.2, 10.1, 11.1–11.2;
  its Lean carriers (cone complexes on ℤ^r cells, subdivisions, projectivity) are reused, not redefined.
- ToroidalEmbeddings (target #26516, triaged, not yet designed): T1 (b), T2, T3, T4, T5, T6 (b)–(c),
  T7, T9 (a)–(e); its gap D9 (Kato's structure theorem) for S2 (d).
- LocalUniformization §3.2 (composites of blow-ups) for S4 (c).

The roadmap goes after ToroidalEmbeddings, ConeComplexesAndSubdivisions and
AdicCoefficientsAndComparisonsPartII in the merge order.

## Consumers

Likely consumers, none of which plans these theorems today: roadmaps on degenerations of Hodge
structures and nearby cycles in residue characteristic zero (MixedHodgeModulesAndIrregularHodgeTheory's
limits over a punctured disc; LefschetzPencilsAndVanishingCycles), on weight spectral sequences of
semistable models (WeightsInEtaleCohomology, which would cite the log smooth case S4 (a) and the chart
condition), on skeleta of semistable models after base change (a proposed
NormalizedLinksAndModelFunctionsPartII), on compactifications of moduli of higher-dimensional varieties
(Kollár–Nicaise–Xu), and any later roadmap on semistable reduction outside residue characteristic zero.
ConeComplexesAndSubdivisions and ToroidalEmbeddings already name this roadmap as their consumer.

## Sources

All texts below were read legally except where marked; `sources.toml` records each with its version.

| key | work | locators used | access |
|---|---|---|---|
| kkms1973 | Kempf–Knudsen–Mumford–Saint-Donat, *Toroidal Embeddings I*, LNM 339 (1973) | p. 53; Ch. II pp. 98–108, Lemmas 1–2 (pp. 102–103); Ch. III Thm 4.1 (p. 161); Ch. IV §3 | paywalled: uncertified, cited by locator through the sources below |
| casalaina-martin2013 | Casalaina-Martin, *A tour of stable reduction with applications*, Clay Math. Proc. 18 (2013) | Thm 3.1 (p. 78), Exs 3.2–3.4, Rem 3.5, proof sketch (pp. 78–80), Thm 9.1 (p. 106) | publisher open (Clay), operator-local copy |
| karu2000 | Karu, DCG 23 (2000) | Thm 1.1, Conj 1.3, §1.1, Def 1.4, Conj 1.5, Thm 1.6, §§2–4 | author page |
| abramovich-karu2000 | Abramovich–Karu, Invent. Math. 139 (2000) | Def 0.1, Thm 0.3, Def 0.4, §0.10, Thm 2.1, Lemma 4.1, Prop 4.4, Props 5.1, 5.9, Lemmas 5.2, 5.3, 5.6–5.8, Prop 6.5, Prop 7.1, Defs 8.1–8.3, Conj 8.4, Prop 8.5 | arXiv v1 (operator-local); published numbering not checked |
| adk2013 | Abramovich–Denef–Karu, Manuscripta Math. 142 (2013) | Thm 1.1, §§2.1–2.2 | published text from an author's page (operator-local) |
| kawamata1981 | Kawamata, Compositio Math. 43 (1981) | Thm 17 (p. 262) | Numdam (operator-local copy) |
| saito2004 | T. Saito, J. Algebraic Geom. 13 (2004) | Def 1.6, Lemma 1.7, Thm 1.8, §2.1, Def 2.2, Lemmas 2.3–2.8, Thm 2.9 | preprint UTMS 2001-27 (operator-local); published numbering not checked |
| illusie-temkin2014-x | Illusie–Temkin, Exposé X, Astérisque 363–364 (2014) | §3.3.3, Rem 3.3.4, Thm 3.4, §3.6.1, Rem 3.6.2, Props 3.6.4–3.6.5, Rem 3.6.6, Thms 3.7, 3.9, 3.10, Rem 3.10.1 | Numdam (operator-local copy) |
| knx2018 | Kollár–Nicaise–Xu, Acta Math. Sin. 34 (2018) | Notation 15, ¶16 | arXiv v1 (operator-local) |
| abramovich2018icm | Abramovich, ICM 2018 | Thms 5.2.2, 5.3.2 (numbering cross-check) | arXiv (operator-local) |
| alt2019, abramovich-rojas1998 | Adiprasito–Liu–Temkin (2019); Abramovich–Rojas (1998) | named only | arXiv (operator-local); preprints |
| tsuji2019 | Tsuji, Tunis. J. Math. 1 (2019) | II 2.13, 3.5, 4.2, as cited by Illusie–Temkin | not opened: uncertified, attribution only |
| yoshioka1995 | Yoshioka, Master's thesis (1995) | as attributed by T. Saito | not opened: uncertified, attribution only |

No text is requested (D9).

## Risks

1. **Foundations not yet built.** Every general statement sits on ToroidalEmbeddings (triaged, not
   designed) and on the log geometry of CrystallineCohomology CR.5 and
   AdicCoefficientsAndComparisonsPartII, which are roadmap prose with no Lean carriers at the pins. Two
   gaps are filed from here (D5 on SchemeAndStackFoundations §4.20, D6 on CrystallineCohomology
   CR.5:log-algebra.2) and S2 (d) needs ToroidalEmbeddings' gap D9.
2. **Statements without an opened proof.** KKMS is paywalled: the route of S4 (b)–(d) goes through
   ResolutionOfSingularitiesCharacteristicZero §7.7, S3 (a), ConeComplexesAndSubdivisions §11.2 and
   T. Saito's §2, not through the book. S1 (b)'s comparison over non-complete rings, S4 (b) in the
   stated form, S4 (c), the fan reduction in T. Saito's Lemma 2.3 (2), the one-face reduction in S6 (b)
   and the general forms of S2 (b)–(c) are to be established at design.
3. **Mathematical catches.** (1) The conclusion "X′ is a variety" of S4 (d) depends on the choice of
   B′: for X = Spec k[t, y]/(y² − t) over B = Spec k[t] (étale over t ≠ 0), the Kummer cover s^e = t
   splits X ×_B B′ into two components when e is even, and for e odd the nonsingular model is a double
   cover ramified over o′, with non-reduced fibre; the theorem holds with a B′ whose function field is
   linearly disjoint from the algebraic closure of k(B) in k(X), totally ramified of even index at 0
   (for instance the double cover s² = t(t − 1), branched at 0 and 1, over which the normalized base
   change is a nonsingular curve with two reduced points over o′). S4 (c) therefore allows X′
   non-integral. (2) The same splitting makes X ×_R R′ reducible in S4 (b), hence the chart
   condition rather than `IsSVariety` there (D5). (3) Semistability is not stable under base change
   (S3 (a) Check), so S6 (b) needs base changes that realize exactly the lattice alteration (S3 (b)–(c)).
   (4) T. Saito's Theorem 2.9 (1) is for ramification index exactly e; Theorem 1.8 for multiples of e.
4. **Versions.** Abramovich–Karu and T. Saito are read in preprint versions whose numbering may differ
   from print (the published texts are paywalled); the meaning of Abramovich–Karu's published "strict
   modification" is unknown, so S5 (e) is stated for the proper transform.
5. **Abramovich–Karu §§6–7.** The geometric form of Karu's theorem routes through Proposition 7.1 and,
   in the source, mildness and rational Gorenstein singularities (§6), which no roadmap owns; D7 removes
   the need for §6 if Proposition 7.1 is stated with normalized base change, to be confirmed at design.
6. **Size and statability.** Six families of targets across two settings (dimension one, any dimension);
   D10 gives the cut. `Suggested.lean` can state S1 (b), S4 (b)–(d) with Mathlib and Tau Ceti carriers
   (étale and smooth morphisms, `IsRegular`, blow-ups, `IsStrictlySemistable`), and S2 (a), S5 (b), S6 (a)
   on ConeComplexesAndSubdivisions' Lean carriers; the statements about toroidal schemes and log smooth
   morphisms (S2 (b)–(d), S3 (a), S4 (a), S5 (c)–(d)) wait for log-structure carriers.

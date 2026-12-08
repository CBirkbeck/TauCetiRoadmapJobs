Verdict: design
Name: ToroidalEmbeddings
Base: none
Owner: none

# Toroidal embeddings: toroidal schemes, strata, Kato fans, cone complexes and the dictionary between subdivisions and toroidal modifications

Filed as board issue #26516. The triage evidence (searches, verified locators, sibling comparison) is in
`reports/TARGET-ToroidalEmbeddings.md`. A design job starts from the decisions D1–D9 below, the final
targets T1–T10, and the table mapping the filed layer letters to those targets.

## Scope

This roadmap owns the geometry of varieties and schemes that are locally toric along a boundary, in
the general form the sources prove, and its dictionary with cone complexes:

- the carrier (toroidal schemes) and its comparison with the classical definitions of toroidal
  embeddings by formal or étale charts;
- strata, stars and closures of strata of a toroidal scheme, and its Kato fan with the retraction
  onto it;
- the cone complex with integral structure of a toroidal scheme, its faces, and its functoriality for
  morphisms of toroidal schemes;
- the modification attached to a subdivision of that complex, and the equivalence between toroidal
  modifications and subdivisions, with toroidal birational maps;
- order functions of monoidal fractional ideals, toroidal blow-ups as the modifications of projective
  subdivisions, saturation and integral closure of toroidal ideals;
- the regularity criterion, toroidal centres, blow-ups of closures of strata as star subdivisions, and
  the barycentric modification;
- toroidal resolution and principalization of toroidal ideals read through the dictionary;
- toroidal morphisms, their maps of complexes, the lifting criterion, equidimensionality and reduced
  fibres read on the complex;
- the case with self-intersection: generalized cone complexes and the passage to a Zariski log
  structure by a log blow-up.

It does not own, and imports by name and section: log structures, log regularity, log smoothness, log
blow-ups and their identification with normalized blow-ups, and functorial monoidal desingularization
(CrystallineCohomology CR.5:log-algebra, AdicCoefficientsAndComparisonsPartII Layer PA.4,
LefschetzPencilsAndVanishingCycles §0.10); cone complexes, subdivisions, convex functions and their
projectivity, star, barycentric and regular subdivisions (ConeComplexesAndSubdivisions); toric schemes
of fans over any ring (WeilConjectures §6.2); strict normal crossings divisors and their nc-to-snc
blow-ups (SchemeAndStackFoundations §4.17). Outside the roadmap, with their owners: factorization of
subdivisions (ToricWeakFactorization); toroidal weak factorization, torification and toroidal group
actions (the planned WeakFactorizationOfBirationalMaps); Kummer base change, lattice alterations in
geometric form, toroidalization of morphisms and semistable reduction (the planned
ToroidalSemistableReduction); toroidal orbifolds and stacks, Kummer and weighted toroidal blow-ups and
toroidal destackification (no owner; WeightedBlowUps proposes a logarithmic part after this roadmap
and a WeightedBlowUpsPartII for destackification); the embedding of the cone complex in a Berkovich
space and Thuillier's retraction (a proposed NormalizedLinksAndModelFunctionsPartII); stratified
toroidal varieties in the sense of Włodarczyk and Artin fans (not treated).

### Decisions taken in triage

- **D1 (new roadmap).** No roadmap on main, no open roadmap pull request, no board package and no
  pinned declaration owns toroidal embeddings, Kato fans, the cone complex of a toroidal scheme or the
  dictionary between subdivisions and toroidal modifications. Main owns the log-regular foundations
  (AdicCoefficientsAndComparisonsPartII §§4.1–4.3, LefschetzPencilsAndVanishingCycles §0.10,
  CrystallineCohomology CR.5:log-algebra.1–4), and this roadmap builds on them rather than continuing
  one of them in the same direction: verdict `design`, not `part-ii`.
- **D2 (no merge).** The open targets WeakFactorizationOfBirationalMaps (#26543) and
  ToroidalSemistableReduction (#26535) cite this target by layer and letter as a supplier; they are
  consumers. The open designs WeightedResolutionCharacteristicZero and NormalizedLinksAndModelFunctions
  plan other objects (weighted blow-ups; spaces of semivaluations) and leave toroidal skeleta to later
  parts.
- **D3 (carrier, generality).** The filing names two candidate carriers and chooses neither. Triage
  chooses: the carrier is the **toroidal scheme** of Kato and Abramovich–Temkin, a pair (X, U) of a
  Noetherian scheme and an open subscheme such that (X, X ∖ U) is a log regular pair in the sense of
  AdicCoefficientsAndComparisonsPartII §4.1 whose log structure is Zariski (the pull-back of its
  restriction to the Zariski site). Everything that the sources prove for log regular schemes is stated
  over that base, with no field, characteristic or closedness hypothesis. The classical toroidal
  embeddings (formal charts over an algebraically closed field; étale charts in characteristic 0 or
  over any field) are special cases reached by comparison theorems (T1 (b)), and the statements printed
  only in a classical setting are Checks of the general ones or comparison targets, never a second
  theory. "Without self-intersection" means Zariski; the general log regular pair (étale log structure)
  is the case with self-intersection (T10). Reasons: the sources prove the fan, the complex and the
  blow-up dictionary in this generality (Nizioł; Abramovich–Temkin 2017; Illusie–Temkin, Exposé VIII);
  Abramovich–Karu, Remark 1.1, and Abramovich–Temkin 2017, Remark 2.3.5 and §2.3.16, identify the
  classical notions with these; and main already owns log regular pairs, so a chart-based second carrier
  would plan the same objects twice.
- **D4 (filed supplier labels).** The filing cites ConeComplexesAndSubdivisions by its filed letters.
  Their sections in that design (open pull request #4702): 0 (a) → 0.1–0.2; 0 (b) → 1.1–1.2; 0 (c) →
  1.3; 0 (d) → 6.1–6.3; 1 (a) → 2.1 (common refinements 2.2); 1 (b) → 2.3; 1 (c) → 0.2, 2.1; 1 (e) →
  3.3 (projectivity 4.3); 1 (g) → 5.1–5.2; 2 (c), (d) → 4.2; 2 (f) → 4.4; 3 (c) → 8.2. The items the
  filing calls "marked there" (description of subdivisions by morphisms, star subdivision of a cone
  complex, regular projective subdivision of a complex) are owned targets of those sections. The
  filing's "ReesValuationsAndNormalizedBlowUps" is IntegralClosureOfIdealsAndReductionsPartII (open
  pull request): its filed Layer 0 (i) is §6.4; its Layer 0 (j) and Layer 7 (integral closure of ideal
  sheaves, normalized blow-ups) moved to a proposed IntegralClosureOfIdealsAndReductionsPartIII that is
  not filed, so they have no owner (D6).
- **D5 (toric schemes).** The toric scheme X(Σ, R) of a finite fan over any commutative ring has an
  owner on main: WeilConjectures §6.2 (construction, base change, smoothness for regular fans,
  properness), with ShimuraCompactifications §0.16 a second construction compared there. The filing's
  "owner not yet fixed" is superseded; local models are affine charts of X(Σ, R), and over ℂ they are
  Tau Ceti's `TauCeti.Toric.affineToricScheme` (GroebnerGeometry §2.4 compares them).
- **D6 (normalized blow-ups).** No roadmap owns normalized blow-ups. This roadmap needs only (i) the
  carrier, Mathlib's `AlgebraicGeometry.Scheme.Hom.normalization` of Tau Ceti's
  `AlgebraicGeometry.Scheme.IdealSheafData.blowup` (as NormalizedLinksAndModelFunctions decided), and
  (ii) for toroidal ideals, the identification of the saturated log blow-up with the normalized blow-up,
  which AdicCoefficientsAndComparisonsPartII §4.2 owns. Nothing else of the general theory is used.
- **D7 (no destackification, no factorization consumed).** The filing names WeightedBlowUps Layer 9
  only as the owner of a subject it excludes. WeightedBlowUps' design read this as "ToroidalEmbeddings
  consumes Layer 9" and moved the layer to a proposed WeightedBlowUpsPartII "before ToroidalEmbeddings";
  that ordering constraint is not needed. Likewise ToricWeakFactorization's note that this roadmap uses
  its 7.2 and 7.4 (b) does not hold: factorization of toroidal modifications belongs to
  WeakFactorizationOfBirationalMaps, which consumes both.
- **D8 (strata without orbit theory over arbitrary fields).** Strata are the connected components of
  the rank strata of AdicCoefficientsAndComparisonsPartII §4.1 (Illusie, Exposé VI, §1.5). The filing's
  request for an orbit decomposition of toric varieties over fields that are not algebraically closed
  (beyond GroebnerGeometry §2.5) is not needed.
- **D9 (Kato's structure theorem).** The comparison with formal local models (T1 (b1)) and the local
  form of toroidal morphisms use Kato's theorem on the completed local rings of a log regular scheme
  (Kato (3.2); printed without proof in Illusie, Exposé VI, §1.6, and Abramovich–Temkin 2017,
  Lemma 2.3.9). Its owner is the owner of log regularity: a gap on CrystallineCohomology
  CR.5:log-algebra.4, whose route for log smoothness over log regular schemes already uses that
  argument without stating it.

## Final targets

Notation: (X, U) a toroidal scheme (D3), M its log structure, M̄ = M/O^× its characteristic sheaf,
F(X) its Kato fan, Σ_X its cone complex (ConeComplexesAndSubdivisions §1.1). Sources are cited by
their own numbering; versions are in `sources.toml`.

**T1. Toroidal schemes and the classical definitions.**
(a) Definition as in D3, with: (X, U) is a toroidal scheme exactly when (X, M) is a Zariski log
regular scheme in Kato's sense with triviality locus U (Abramovich–Temkin 2017, §2.2.1, Remark 2.2.2,
§2.3.4 and Remark 2.3.5 (i); Illusie, Exposé VI, §§1.3–1.4; Nizioł, Proposition 2.6); for a log
regular pair, the log structure is Zariski exactly when every irreducible component of X ∖ U is normal
(to be proved by the design from Nizioł, Proposition 2.9, and the normality of closures of strata, T2).
(b) Comparisons, each a target with the hypotheses of its source:
(b1) over an algebraically closed field k, for a normal variety X and a dense open U, U ⊆ X is a
toroidal embedding in the formal sense (Abramovich–Karu §1.2; Abramovich–Matsuki–Rashid,
Definition 8.1) exactly when (X, X ∖ U) is a log regular pair, and is without self-intersection exactly
when (X, U) is a toroidal scheme (asserted without proof in Abramovich–Temkin 2017, Remark 2.3.5 (ii),
and Abramovich–Karu, Remark 1.1; route: Kato's structure theorem (D9) in one direction; in the other,
the description of effective boundary Cartier divisors at x by the local model (KKMS Ch. II §1,
Corollary 1, p. 61, as printed in Abramovich–Karu §1.3) and an étale chart by Artin approximation;
the charts on Zariski opens are KKMS Ch. IV §3, II, p. 195, as printed in
Abramovich–Caporaso–Payne §5.1 and Remark 5.1.1);
(b2) over any field k, a toroidal embedding X₀ ⊆ X in Thuillier's sense (§3, étale charts to toric
varieties over k; simple when the charts are Zariski-local) is exactly a log regular pair
(X, X ∖ X₀) that is log smooth over k with the trivial log structure, the simple ones being those with
Zariski log structure (one direction is Ulirsch, Corollary 4.10; the other follows from strict étale
charts); the étale-chart definitions of Abramovich–Karu–Matsuki–Włodarczyk (Definition 1.5.1) and
Włodarczyk 2003 (§1.1) are its case of characteristic 0;
(b3) over a perfect field every log regular pair locally of finite type over k is log smooth over k
(asserted in Brown–Mazzon (1.10.5); to be proved at design), and this fails over imperfect fields.
Checks: U = X exactly when X is regular (Abramovich–Karu §1.2 case; AdicCoefficientsAndComparisonsPartII
§4.1, (X, ∅)); a regular scheme with a strict normal crossings boundary (SchemeAndStackFoundations
§4.17) is a toroidal scheme, the Zariski charts coming from the local equations; the toric scheme of a
fan over any ring with its torus (WeilConjectures §6.2); the toric schemes over a discrete valuation
ring of Burgos–Philippon–Sombra, Definition 3.5.1 and Theorem 3.5.3, with the open torus of the
generic fibre (via Abramovich–Temkin 2017, Theorem 2.3.11); the affine plane with a nodal cubic is a
log regular pair whose log structure is not Zariski (ACMUW §4.6.1); over an imperfect field k and a
purely inseparable extension L of degree p, (Spec L, ∅) is log regular and not log smooth over k.

**T2. Strata, stars and the Kato fan.** For a toroidal scheme (X, U): the strata (connected components
of the rank strata, D8) are irreducible, regular and locally closed and cover X; the closure of a
stratum is a union of strata and is the toroidal subscheme V(p·O_X) of a prime monoid ideal, normal,
and with the open stratum it is again a toroidal scheme; the closures of strata are X and the
irreducible components of the intersections of components of X ∖ U; the star of a stratum is open and
contains the stratum as a closed subset (Abramovich–Temkin 2017, Lemmas 2.3.7, 2.3.13, Corollary 2.3.14;
Abramovich–Karu §1.3; Thuillier, Lemme 3.2, Définition 3.3, Proposition 3.4, Lemme 3.16, over a
field). The set F(X) of points x at which the non-units of M_x generate the maximal ideal, with the
induced topology and M̄ restricted to it, is a fine saturated Kato fan (sharp monoidal space locally
the spectrum of a monoid: ACMUW Definition 4.4), its points are the generic points of the strata, and
the map c : X → F(X) to the generic point of the stratum is a continuous retraction, initial among
morphisms from (X, M̄) to Kato fans (ACMUW Theorem 4.15, Lemmas 4.16–4.18; Nizioł §2.2; Illusie–Temkin,
Exposé VIII, §3.4.11; Brown–Mazzon, Theorem 2.2.1, Lemma 2.2.3; Kato (10.1), (10.2)). F(X) is finite.

**T3. The cone complex and its functoriality.**
(a) For x ∈ F(X), σ_x = Hom(M̄_x, ℝ≥0) in the lattice Hom(M̄_x^gp, ℤ) is a cone with integral structure
(ConeComplexesAndSubdivisions §0.1) of dimension dim O_{X,x}, the codimension of the stratum, with dual
monoid M̄_x, and the primitive generators of its rays are the valuations of the boundary components
through x (Nizioł, Lemmas 2.7, 2.10); M̄_x is the monoid of effective Cartier divisors supported in the
boundary of Spec O_{X,x} (Abramovich–Temkin 2017, Lemma 2.3.13 (iii)), and the classical cone σ^Y of
a stratum, dual to the effective boundary Cartier divisors on Star(Y) (Abramovich–Karu §1.3;
Abramovich–Matsuki–Rashid, Definition 8.1), is σ_x for x the generic point of Y.
(b) Specialization induces face morphisms, and the strata whose closure contains x correspond
bijectively to the faces of σ_x (Nizioł, Lemma 2.12; Abramovich–Temkin 2019, §3.2; Thuillier,
Proposition 3.15 (2) without lattices).
(c) These cones and face morphisms form a finite cone complex Σ_X in the sense of
ConeComplexesAndSubdivisions §1.1, with exactly one zero cell for each connected component of X;
two cells may share several faces (ACMUW §2.8, the plane with a line and a transverse conic). Ulirsch,
Definition 3.6 and Proposition 3.7 (Kato fans and rational polyhedral cone complexes): the design proves
that for finite complexes this agrees with ConeComplexesAndSubdivisions §§1.1–1.3 and §2.1.
(d) A morphism f : (X′, U′) → (X, U) of toroidal schemes (f(U′) ⊆ U; Abramovich–Temkin 2017, §2.3.16)
induces a morphism Σ_f : Σ_X′ → Σ_X (ConeComplexesAndSubdivisions §1.3) by pull-back of boundary
Cartier divisors, functorially (Abramovich–Karu, Lemma 1.3 and Remark 1.4; ACMUW §2.10; Ulirsch,
Proposition 3.10).

**T4. The modification of a subdivision.** For every subdivision Σ′ → Σ_X
(ConeComplexesAndSubdivisions §2.1) there is a modification X_Σ′ → X (Kato's X ×_F F′: Kato (9.9),
(10.3), printed in Abramovich–Temkin 2017, §4.1.1; for varieties the gluing of relative spectra in
Abramovich–Karu §1, before Lemma 1.7, KKMS p. 74) which is proper, an isomorphism over U and log étale,
such that (X_Σ′, preimage of U) is a toroidal scheme with complex Σ′ and Σ of the modification is the
given subdivision; it is compatible with composition of subdivisions and with strict base change. The
construction is to be read through fan charts (Illusie–Temkin, Exposé VIII, §3.3.13 and Remark 3.3.14:
the fibre-product notation is an abuse).

**T5. Toroidal modifications and subdivisions.**
(a) A toroidal modification of (X, U) is a proper morphism of toroidal schemes (X′, U′) → (X, U) that is
log étale, with U′ the preimage of U and U′ → U an isomorphism. Comparison: over an algebraically
closed field of characteristic 0 these are the proper birational toroidal morphisms of
Abramovich–Karu–Matsuki–Włodarczyk, Definition 1.5.2, and of Abramovich–Karu, Definition 1.2, between
embeddings without self-intersection.
(b) X′ ↦ Σ_X′ is an equivalence between the category of toroidal modifications of (X, U) and the
category of subdivisions of Σ_X, inverse to T4 (KKMS Ch. II, Theorem 6, p. 90; statements without
proof: Abramovich–Matsuki–Rashid, Lemma 8.4, ACMUW Theorem 2.2, Abramovich–Temkin 2019, §3.2 (1);
over any field for strict embeddings with étale charts, with a sketch of proof: Włodarczyk 2022,
Definition 3.11.1 and Theorem 3.11.2). Consequences: a composite of toroidal modifications is one; for
two toroidal modifications the coarsest common refinement (ConeComplexesAndSubdivisions §2.2) is the
complex of the normalization of the closure of the graph of the induced birational map
(Abramovich–Karu–Matsuki–Włodarczyk, Remark (1) after Definition 1.5.4).
(c) Toroidal birational maps (Abramovich–Karu–Matsuki–Włodarczyk, Definition 1.5.4): a proper
birational map is toroidal when a toroidal scheme has toroidal modifications to both sides compatible
with it; such maps compose and induce isomorphisms of the open parts.

**T6. Order functions, toroidal blow-ups and projective subdivisions.**
(a) Saturated coherent fractional ideals of M^gp correspond bijectively to families of continuous,
positively homogeneous, conewise linear, concave, integral functions on the cones σ_x compatible with
cospecialization; J ↦ ord_J, and the ideal of ord_J is the saturation of J (Nizioł, Definition 3.8,
Propositions 3.7 and 3.14; classical form KKMS Ch. I §2, Theorem 9). The sign convention is
ConeComplexesAndSubdivisions §4.1: −ord_J is convex.
(b) For a coherent ideal I ⊆ M all of whose stalks are nonempty, the toroidal blow-up (the normalized
blow-up f of I·O_X, AdicCoefficientsAndComparisonsPartII §4.2, with open part the complement of
f⁻¹((X ∖ U) ∪ V(I·O_X)), which is f⁻¹(U) because nonempty stalks make I·O_X the unit ideal on U)
is the modification T4 of the subdivision of the convex function −ord_I
(ConeComplexesAndSubdivisions §4.2); it is a toroidal modification, I·O becomes invertible, and it
commutes with strict base change (Nizioł, Theorem 4.7, proved there when F(X) embeds in one lattice:
the design removes that assumption, the argument being local on cones; Abramovich–Temkin 2017,
§§4.4.1–4.4.2, Lemma 4.4.3).
(c) The modification of a subdivision is projective over X exactly when the subdivision is projective
(ConeComplexesAndSubdivisions §4.2), and it is then a toroidal blow-up; every toroidal modification is
dominated by a projective one (ConeComplexesAndSubdivisions §4.4 with T5) (KKMS Theorem 10*, p. 93;
Abramovich–Karu §1).
(d) The integral closure of the toroidal ideal I·O_X is I^sat·O_X, and for n large the toroidal blow-up
along I·O_X is the blow-up of (I^n)^sat·O_X (Abramovich–Temkin 2017, Lemmas 5.1.3, 5.3.5, Theorem 5.2.3,
Corollary 5.3.6; the filing reports that the arXiv proofs use that the Rees monoid of a saturated ideal
is saturated, which fails for ideals that are integrally closed but not normal: the design re-proves
both; IntegralClosureOfIdealsAndReductionsPartII §6.4 is the case of polynomial rings over a field).

**T7. Regularity, toroidal centres, star and barycentric subdivisions.**
(a) X is regular at x exactly when σ_x is regular (ConeComplexesAndSubdivisions §0.2) (Nizioł, Lemma 5.2;
Illusie, Exposé VI, §1.7); a regular toroidal scheme has strict normal crossings boundary and regular
closures of strata (Abramovich–Temkin 2017, Lemma 2.3.7; Abramovich–Temkin 2019, §3.2 (4), (5));
hence X_Σ′ is regular exactly when Σ′ is regular.
(b) On a regular toroidal scheme the blow-up along the closure Z of a stratum of codimension at least
two is the modification T4 of the star subdivision of Σ_X at the barycentre of σ_Z
(ConeComplexesAndSubdivisions §3.3), and the blow-up of a regular toroidal subscheme with pairwise
disjoint components is the simultaneous star subdivision at the barycentres of their cones
(Abramovich–Temkin 2019, §3.2 (6), listed as well known). In codimension one both sides are
identities.
(c) The barycentric subdivision of Σ_X (ConeComplexesAndSubdivisions §5.1) gives the barycentric
modification, a sequence of toroidal blow-ups which is also a single toroidal blow-up, with simplicial
complex; for regular X it is a sequence of blow-ups of regular toroidal subschemes, and for connected
regular X its complex is the complex of a regular fan (ConeComplexesAndSubdivisions §5.2)
(Abramovich–Temkin 2017, §4.1.2 and Remark 4.1.3; Nizioł, Theorem 5.6).

**T8. Resolution and principalization through the dictionary.**
(a) For a toroidal scheme, the modification of a regular projective subdivision of Σ_X
(ConeComplexesAndSubdivisions §8.2) is a projective toroidal blow-up X′ → X with X′ regular and strict
normal crossings boundary, an isomorphism over the regular locus (Nizioł, Theorem 5.8; classical form
KKMS Theorem 11*; ACMUW Theorem 4.12). It is compared with, not substituted for, the log blow-up
resolution owned by LefschetzPencilsAndVanishingCycles §0.10 and the functorial tower owned by
AdicCoefficientsAndComparisonsPartII §4.3 (Illusie–Temkin, Exposé VIII, Theorem 3.4.9), whose steps
are toroidal blow-ups (T6 (b)).
(b) For a coherent ideal I ⊆ M with nonempty stalks, the toroidal blow-up along I·O_X followed by (a)
gives a regular toroidal scheme, isomorphic over U, on which the pull-back of I·O_X is locally a
monomial in local equations of the boundary components (Abramovich–Temkin–Włodarczyk, §2.1 and
Proposition 2.1.1, for toroidal orbifolds in characteristic 0).

**T9. Toroidal morphisms and their complexes.**
(a) A toroidal morphism is a morphism of toroidal schemes that is log smooth (Abramovich–Temkin 2017,
§2.3.16); composites are toroidal; on each cone, Σ_f (T3 (d)) is the linear map of a local chart
(Abramovich–Karu, Lemmas 1.3 and 1.5, Remark 1.6).
(b) Comparison: over an algebraically closed field of characteristic 0, the toroidal morphisms of
Abramovich–Karu, Definition 1.2, between embeddings without self-intersection are the toroidal
morphisms of (a) (asserted in Abramovich–Karu, Remark 1.1, and Abramovich–Temkin 2017, §2.3.16;
Abramovich–Caporaso–Payne §5.3 for separable morphisms; Abramovich–Denef–Karu §2.2 for fields of
characteristic 0 by base change).
(c) Lifting: given toroidal modifications X′ → X and B′ → B with subdivisions Σ′_X, Σ′_B, a toroidal
f : X → B lifts to X′ → B′ exactly when Σ_f maps every cone of Σ′_X into a cone of Σ′_B; the
subdivision of Σ_X induced by Σ′_B (ConeComplexesAndSubdivisions §2.3) always qualifies
(Abramovich–Karu, Lemma 1.7).
(d) If X and B are regular and f is surjective and toroidal, then (X, f⁻¹(U_B)) is a toroidal scheme
and f is toroidal for it (Abramovich–Karu, Proposition 3.1). This is not planned here: its general
form is AdicCoefficientsAndComparisonsPartII §4.7 (log smoothness for intermediate boundaries, applied
with the boundary f⁻¹(B ∖ U_B), a union of components of the strict normal crossings boundary of X by
T7 (a)), which is cited, with Proposition 3.1 as a Check.
(e) For a surjective toroidal f between toroidal schemes of finite type over a field: f is
equidimensional exactly when Σ_f maps every cone onto a cone, and an equidimensional f has
geometrically reduced fibres exactly when Σ_f maps the lattice points of each cone onto the lattice
points of its image (Abramovich–Karu, Lemmas 4.1 and 5.2, over an algebraically closed field: Checks;
the design proves the general form through Kato's chart criterion, CrystallineCohomology
CR.5:log-algebra.3, and the toric computation of those lemmas, or records why it stays in their
setting).

**T10. Toroidal schemes with self-intersection.** For a log regular pair (X, Z) with étale log
structure: (a) its strata (Ulirsch §4.3, after Example 4.11, for log smooth schemes over a field) and
its generalized cone complex Σ(X) (ConeComplexesAndSubdivisions §6.1), the colimit of the complexes of
an étale cover by toroidal schemes and of its fibre product, independent of the cover, equal to the
disjoint union of the quotients of the open cones by the monodromy groups
(Abramovich–Caporaso–Payne, Definitions 6.2.2, 6.2.4 and Proposition 6.2.6, for toroidal Deligne–Mumford
stacks over an algebraically closed field: their case; Thuillier §3.3); (b) there is a coherent ideal of
M with nonempty stalks whose log blow-up has Zariski log structure, and it can be chosen so that the
result is moreover simplicial (Nizioł, Theorems 5.4 and 5.6); (c) over a field of characteristic 0, a
toroidal embedding has a projective toroidal modification by a regular scheme without
self-intersection (Abramovich–Denef–Karu §2.5.2, Assertion 2, from resolution of singularities).
Check: for the affine plane with a nodal cubic there is no chart on a Zariski neighbourhood of the node
(ACMUW §4.6.1; Illusie–Temkin, Exposé VIII, Remark 3.4.12) and Σ(X) is a cone over a circle.

### Filed layer letters and the targets above

The sibling targets cite the filed letters; the design keeps this table in its report.

| filed | here | filed | here |
|---|---|---|---|
| 0 (a) formal definition | T1 (b1) | 3 (a)–(c) toroidal morphisms | T9 (a), (b) |
| 0 (b) étale definition | T1 (b2) | 3 (d) Proposition 3.1 | T9 (d) |
| 0 (c) other fields | T1 (b2), (b3) | 3 (e), (f) equidimensional, reduced | T9 (e) |
| 0 (d) strata, star | T2 | 3 (g) comparison with log smooth | T9 (b) |
| 1 (a) cones | T3 (a) | 4 (a) toroidal schemes | T1 (a) |
| 1 (b) faces | T3 (b) | 4 (b), (c) Kato fans, fan of X | T2, T3 (a)–(c) |
| 1 (c) the complex | T3 (c) | 4 (d) Kato's structure theorem | gap (D9) |
| 1 (d) functoriality | T3 (d) | 4 (e), (e1), (e3) toroidal blow-ups | T6 (b) |
| 1 (e) self-intersection | T10 (a) | 4 (e2) order functions | T6 (a) |
| 2 (a) toroidal modifications | T5 (a) | 4 (e4) modification of a subdivision | T4 |
| 2 (b) modification of a subdivision | T4 | 4 (e5) saturation | T6 (d) |
| 2 (c) correspondence | T5 (b) | 4 (f) comparisons | T1 (b) |
| 2 (d) regularity | T7 (a) | 4 (g) self-intersection | T10 (b) |
| 2 (e) projective subdivisions | T6 (c) | 5 (a)–(c) centres, star, barycentric | T7 |
| 2 (f) lifting | T9 (c) | 5 (d) principalization | T8 (b) |
| 2 (g) toroidal birational maps | T5 (c) | 5 (e) resolution | T8 (a) |
| 6 settings | D3 and the Checks of T1 | | |

## Suppliers

On main:

- AdicCoefficientsAndComparisonsPartII §4.1 (log regular pairs, rank stratification, normality, the
  regular snc case), §4.2 (monoidal ideals, saturated log blow-up = normalized blow-up, strict
  pull-back, the modification clause), §4.3 (functorial saturated monoidal desingularization), §4.7
  (log smoothness for intermediate boundaries: the general form of Abramovich–Karu, Proposition 3.1).
- CrystallineCohomology CR.5:log-algebra.1 (étale log structures, charts, fine and saturated monoids,
  characteristic monoids), .2 (strict and integral morphisms, fs fibre products), .3 (log smooth and log
  étale morphisms, Kato's chart criterion), .4 (log regular schemes, log smoothness over log regular
  schemes); gap: Kato's structure theorem (D9).
- LefschetzPencilsAndVanishingCycles §0.10 (log blow-ups; regular log blow-up resolution).
- SchemeAndStackFoundations §0.30 (normal schemes), §4.11 (modifications, strict transforms), §4.13
  (regular schemes), §4.17 (strict normal crossings divisors, nc-to-snc).
- WeilConjectures §6.2 (toric schemes of finite fans over any ring); ShimuraCompactifications §§0.16–0.17
  (the second construction and toric maps), GroebnerGeometry §§2.4–2.5 (integral model, comparison with
  `affineToricScheme`, faces and orbits over an algebraically closed field), for Checks and charts.
- ResolutionOfSingularitiesCharacteristicZero §§7.5–7.6 (for T10 (c) only).
- Library: Tau Ceti `TauCeti/Geometry/Toric/Algebraic/` (`IsIntegralLattice`, `IsToricCone`,
  `dualSemigroup`, `affineToricScheme`, `Fan.algebraicRealization`, over ℂ), `TauCeti/AlgebraicGeometry/Blowup/`
  (`IdealSheafData.blowup`, its universal property), `TauCeti.AlgebraicGeometry.IsNormalScheme`,
  `TauCeti.AlgebraicGeometry.IsRegular`, `TauCeti.AlgebraicGeometry.IsModification`; Mathlib
  `AlgebraicGeometry.Scheme.Hom.normalization`.

Earlier in the merge order (open roadmap pull requests):

- ConeComplexesAndSubdivisions (#4702): §§0.1–0.2, 1.1–1.4, 2.1–2.3, 3.3, 4.1–4.4, 5.1–5.2, 6.1–6.3, 8.2
  (D4).
- IntegralClosureOfIdealsAndReductionsPartII: §5.1 (integral closure of ideals), §6.4 (monomial ideals,
  a Check of T6 (d)).
- LocalUniformization §3.2 (integrality of blow-ups of integral schemes, blow-ups are modifications,
  composites of blow-ups), wherever a design route composes blow-ups.

The roadmap goes after ConeComplexesAndSubdivisions in the merge order. It needs nothing from
WeightedBlowUps, its proposed Part II, or ToricWeakFactorization (D7).

## Consumers

- WeakFactorizationOfBirationalMaps (open target #26543): toroidal schemes and embeddings, the
  complex, the dictionary, toroidal birational maps, toroidal blow-ups and saturation, toroidal centres
  and star subdivisions, the barycentric modification (its cited letters 0 (a), (b); 1 (c); 2 (a)–(e),
  (g); 3 (a), (g); 4 (a), (e), (e3), (e5); 5 (a)–(c)).
- ToroidalSemistableReduction (open target #26535): the complex and its functoriality, the dictionary,
  regularity, lifting, toroidal morphisms with equidimensionality and reduced fibres, Kato fans and
  order functions (its letters 0 (a), (c); 1 (a), (c), (d); 2 (b)–(d), (f); 3 (a), (e)–(g); 4 (b), (c),
  (e3)).
- The logarithmic part proposed by WeightedBlowUps (weighted toroidal blow-ups) and the proposed
  NormalizedLinksAndModelFunctionsPartII (Thuillier's skeleta of toroidal embeddings).
- Roadmaps on resolution: toroidal ideals and their principalization (T6, T8).
- LogCalabiYauPairs (open pull request #4246) owns the cone complex of a normal crossing pair on a
  smooth variety and blow-ups of strata as subdivisions (§§3.1–3.3): the special case of T3, T7 (b) and
  T10 for regular toroidal schemes over a field. The comparison is stated by whichever of the two comes
  later in the merge order; neither imports the other's construction.

## Sources

All texts below were read legally; `sources.toml` records each with its version.

| key | work | locators used | access |
|---|---|---|---|
| kkms1973 | Kempf–Knudsen–Mumford–Saint-Donat, *Toroidal Embeddings I*, LNM 339 (1973) | as given by the opened sources (T3–T8) | paywalled: uncertified, cite by locator |
| kato1994 | K. Kato, *Toric singularities*, Amer. J. Math. 116 (1994) | (3.2), (9.9), (10.1)–(10.3), (11.6) and others as cited by the opened sources | paywalled (JSTOR): uncertified, cite by locator |
| niziol2006 | W. Nizioł, *Toric singularities: log-blow-ups and global resolutions*, J. Algebraic Geom. 15 (2006) | Props 2.6, 2.9; Lemmas 2.7, 2.10, 2.12; §3; Thm 4.7; Lemma 5.2; Thms 5.4, 5.6, 5.8 | author page |
| abramovich-temkin2017 | Abramovich–Temkin, *Torification of diagonalizable group actions on toroidal schemes*, J. Algebra 472 (2017) | §§2.2–2.3, 4.1, 4.4, 5 | arXiv v4 (operator-local) |
| abramovich-temkin2019 | Abramovich–Temkin, *Functorial factorization of birational maps for qe schemes in characteristic 0*, ANT 13 (2019) | §§3.1–3.2 | arXiv v1 (open) |
| acmuw2016 | Abramovich–Chen–Marcus–Ulirsch–Wise, *Skeletons and fans of logarithmic structures* (2016) | §§2.7–2.10, Thm 2.2, Defs 4.4, 4.8, Thms 4.12, 4.15, Lemmas 4.16–4.18, §4.6.1 | arXiv v2 (operator-local) |
| ulirsch2017 | M. Ulirsch, *Functorial tropicalization of logarithmic schemes*, PLMS 114 (2017) | Def 3.6, Props 3.7, 3.10, §4.3, Cor 4.10 | arXiv v4 (operator-local) |
| brown-mazzon2019 | Brown–Mazzon, *The essential skeleton of a product of degenerations*, Compos. Math. 155 (2019) | (1.10.5), Thm 2.2.1, Ex 2.2.2, Lemma 2.2.3 | arXiv v1 (operator-local) |
| illusie2014-vi | L. Illusie, Exposé VI, Astérisque 363–364 (2014) | §§1.3–1.8 | Numdam (operator-local copy) |
| illusie-temkin2014-viii | L. Illusie, M. Temkin, Exposé VIII, Astérisque 363–364 (2014) | §§3.3.13–3.3.14, Thm 3.4.9, §3.4.11, Rem 3.4.12 | Numdam (operator-local copy) |
| abramovich-karu2000 | Abramovich–Karu, *Weak semistable reduction in characteristic 0*, Invent. Math. 139 (2000) | Rem 1.1, §§1.1–1.3, Def 1.2, Lemmas 1.3, 1.5, 1.7, 4.1, 5.2, Prop 3.1 | arXiv v1 (operator-local) |
| amr1999 | Abramovich–Matsuki–Rashid, Tohoku Math. J. 51 (1999) | Def 8.1, Lemma 8.4 (no proof there) | J-STAGE (publisher open) |
| akmw2002 | Abramovich–Karu–Matsuki–Włodarczyk, *Torification and factorization of birational maps*, JAMS 15 (2002) | Defs 1.5.1–1.5.5 with Remarks | published text from an author's page (operator-local) |
| wlodarczyk2003 | J. Włodarczyk, *Toroidal varieties and the weak factorization theorem*, Invent. Math. 154 (2003) | §1.1 | arXiv v5 (operator-local) |
| wlodarczyk2022 | J. Włodarczyk, *Functorial resolution except for toroidal locus*, Adv. Math. 407 (2022) | Def 3.4.1, Lemma 3.8.5, Cors 3.8.6–3.8.7, Thm 3.8.11, Def 3.11.1, Thm 3.11.2 | arXiv v1 (open) |
| thuillier2007 | A. Thuillier, Manuscripta Math. 123 (2007) | §3 (Lemme 3.2 – Lemme 3.16), §3.3 | published text (operator-local) |
| acp2015 | Abramovich–Caporaso–Payne, Ann. Sci. ÉNS 48 (2015) | §5.1, Rem 5.1.1, §5.3, Defs 6.2.2, 6.2.4, Prop 6.2.6 | Numdam |
| adk2013 | Abramovich–Denef–Karu, Manuscripta Math. 142 (2013) | §2.2, Rem 2.2.1, §2.5.2 | published text from an author's page (operator-local) |
| denef2013 | J. Denef, *Some remarks on toroidal morphisms*, arXiv 1303.4999 (preprint) | Prop 2.1, Rem 2.4, Lemma 2.5, Def 3.1, Prop 3.3 | arXiv (operator-local); not a target source |
| atw2020 | Abramovich–Temkin–Włodarczyk, *Principalization of ideals on toroidal orbifolds*, JEMS 22 (2020) | §2.1, Prop 2.1.1, §8.1.2 | arXiv v1 (open) |
| bps2014 | Burgos–Philippon–Sombra, Astérisque 360 (2014) | §3.5, Def 3.5.1, Thm 3.5.3 | Numdam (operator-local copy) |

No text is requested: every work the targets rest on is readable, and the two paywalled works (KKMS,
Kato) are cited by locator through opened sources that print or reprove the statements used.

## Risks

1. **The converse half of the dictionary (T5 (b)) has no complete printed proof in a readable source.**
   Abramovich–Matsuki–Rashid, Lemma 8.4, states it and refers to KKMS (not readable) and
   Abramovich–Karu; ACMUW Theorem 2.2 and Abramovich–Temkin 2019, §3.2 (1), state it as known;
   Włodarczyk 2022, Theorem 3.11.2, gives a sketch over any field. The design must give its own route
   (for instance: Σ of a toroidal modification maps each cone injectively onto a subcone with saturated
   lattice by Nizioł, Lemma 2.12, and the universal property of Kato's base change of T4), or reduce the
   statement to T4 plus uniqueness and record the converse as named.
2. **Comparisons with the classical definitions (T1 (b), T9 (b)) are printed without proof.** They need
   Kato's structure theorem (gap D9 on CrystallineCohomology), Artin approximation for the formal
   definition, and care in positive characteristic: the toric morphism s ↦ s^p of the affine line is
   toroidal in the sense of Abramovich–Karu, Definition 1.2, but its chart ℕ → ℕ, 1 ↦ p has cokernel
   ℤ/p, so it is not log smooth in characteristic p (to be confirmed at design); hence characteristic 0
   (or separability, Abramovich–Caporaso–Payne §5.3) in T9 (b). The only written proofs of some
   comparisons (Denef, Proposition 2.1, Lemma 2.5, Proposition 3.3) are in an unpublished preprint and
   are not targets until checked.
3. **The general forms of T9 (e) are not printed.** Note that "cones onto cones" is equidimensionality,
   not flatness or integrality: the quotient A² → A²/μ₂ (characteristic ≠ 2) is log étale, maps the cone
   onto the cone (lattice of index 2), is finite and equidimensional, and is not flat (the fibre at the
   vertex has length 3, the generic degree is 2). The general statements must not be routed through
   CrystallineCohomology's integral morphisms.
4. **Nizioł, Theorem 4.7, assumes that the fan embeds in one lattice**, and Abramovich–Temkin 2017, §5,
   reportedly uses a false lemma on Rees monoids; T6 (b), (d) need the design's own arguments.
5. **Size.** About ten headline families with comparisons in four settings. If one reviewable roadmap is
   not possible, the natural cut is after T8: a ToroidalEmbeddingsPartII with toroidal morphisms (T9)
   and the case with self-intersection (T10), placed before ToroidalSemistableReduction, which consumes
   T9.
6. **Lean statability.** The pins have no log structures (CrystallineCohomology is a roadmap, not Lean),
   no normal crossings divisors and no toric schemes outside ℂ. The package's `Suggested.lean` will be
   able to state the combinatorial side (Kato fans, cone complexes of ConeComplexesAndSubdivisions) and
   chart-level statements over ℂ; headlines about toroidal schemes themselves may not be statable until
   the log-structure carriers exist.

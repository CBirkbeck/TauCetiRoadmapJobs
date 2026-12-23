<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42219#issuecomment-7977495130 -->
Red team round 2 pass a (claude) of 6b97be4

Verdict: accepted

**Source independence:** 18 passages compared with 5 sources, none shared; largest share OAI26lib, 30 of 52 locators; contents compared with OAI26lib's file list: sections correspond to files in the order the dependency lines force, the layering and the general forms are the roadmap's own.

**Research link:** 25.1 is the geometric deformation statement, one of the inputs from which the formal library derives the exclusion statement behind the Tate conjecture for divisors on surfaces over finite fields (OpenAI, 2026, preprint and formal library); rests on the README's Summary and on OAI26lib (UniformBound.lean, Bridge.lean, Main.lean) as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, which carries every headline here (OAI26lib, read; OAI26TCD, a preprint, not refereed). Field: arithmetic geometry, mathematics. The cited authors (OpenAI) do not match the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and three format notes, none blocking. The four findings
of round 1 are repaired at this head and no repair introduced an error. The full pass was run again:
the 30 targets and the three supplier additions were recomputed on their degenerate cases, every
supplier citation was resolved again at main or at the supplier's open head, and, new in this round,
the Locator lines and the statuses were checked against the formal library's files themselves (the
earlier passes had read one or a few of them): the statements of 17.1–17.3, 18.1, 19.1, 22.3, 22.4,
23.3, 24.1, 24.2 and 25.1 agree with the declarations they name, hypothesis by hypothesis.

## Round 1 findings at this head

**Pass a, F01 (the resolution statement (R₀) cited at a section that is the finiteness of Ш):
repaired.** Conventions (iv), line 138, now reads "the case in dimension at most one of the
resolution statement (R₀) that the formal library takes as a class,
DivisorClassesOnSurfacesOverFiniteFields §10.6", and Scope and ownership, line 1380, "the resolution
statement (R₀) of DivisorClassesOnSurfacesOverFiniteFields §10.6". At that roadmap's open head
(6ef3960, newer than the one the repair read) the heading `### 10.6 The resolution statement` is at
README line 1815 and defines (R) and (R₀); §5.2 is still "Finiteness of Ш". No occurrence of "§5(b)"
remains. Pass b's small correction C01 was the same point.

**Pass a, F02 (two statements attributed to DivisorClassesOnSurfacesOverFiniteFields that it does
not make): repaired.** The paragraph (lines 1435–1446) now reads "That roadmap states, in the
manuscript's form, the joint statement J7 … as a named input with the manuscript's locators
(DivisorClassesOnSurfacesOverFiniteFields §8.4). In the formal library the geometric deformation
statement is one of the seven class hypotheses from which the exclusion statement is derived, the
compression statement being another (OAI26lib, BoundedGerbeExponent/UniformBound.lean, instance
exclusion, supplied in Assembly/TateSurface.lean; TwistedBundlesAndHermitianPencils §4.5, Checks)".
I checked each half. At the open head, §8.4 (line 1449) states J7 with a failure hypothesis, a
Galois-fixed class, a cross and clause (i) on orders, and says "It is a named input"; the words
"deformation", "compression" and "seven" occur nowhere in that README. In the formal library the
instance `exclusion` takes `[ExpansionLaw] [PushLaw] [Coding.Theorem] [MasterGap]` from its variable
line and `[Fld.Generic] [Carrier.Compression] [GeometricDeformation]` in its own binders (OAI26lib,
UniformBound.lean, lines 60 and 72 of the worker's extraction): 4 + 3 = 7.
TwistedBundlesAndHermitianPencils §4.5, Checks, records the same count.

**Pass a, F03 (finiteness of the normalisation in a finite extension cited to a section that
assumes it): repaired.** Step (3) of 19.2 (lines 449–454) now reads "It is finite over S, the
coordinate rings of the affine opens of S being normal Noetherian domains of finite type over k,
whose integral closures in finite separable extensions of their fraction fields are finite
(SchemeAndStackFoundations §0.20); being normal of dimension 1, B is regular
(SchemeAndStackFoundations §4.13)". §0.20 on main states both facts used
(`finite_integralClosure_of_isSeparable` for a Noetherian N-1 domain, `IsN1.of_isIntegrallyClosed`)
and, for 17.5, `isFinite_fromNormalization_of_isJapanese`. §0.20 is in the `*Needs:*` lines of 17.5
and 19.2, in the Layer 1 Dependencies and in the supplier contracts. Tested on the instance of the
repair report (S = ℙ¹, U = 𝔾_m, U′ : sⁿ = t): the closure of k[t] in k(s) is k[s], free of rank n.

**Pass b, F01 (the status "proved in the collection's Lean development" attached to statements in
every universe): repaired.** Conventions (i), lines 63–67: "The formal library states the statements
of §§17–25 for fields and schemes in universe 0 …: that case of each statement is a target of this
roadmap beside the general one, and follows from it by specialisation; the status … is that of this
case." Conventions (v) and Provenance say the same. I opened the three files it names:
`variable {k : Type} [Field k] {S : Scheme.{0}}` (SurfaceTate/Transport.lean), `move {k : Type}`
(SurfaceDeformation/Bridge.lean), and `Dilation` over `Scheme.{0}` (SurfaceDeformation/Dilation.lean).

**Small corrections and notes of round 1.** The Check of 23.1 now says "a family of covers of the
projective plane, not a family of sheets" and is right: at the corner x = y = 0 the book T² − (xy −
b·w²) restricts to T² + b, whose roots are not in k[b] (corner roots are sections over the base in
TwistedBundlesAndHermitianPencilsPartII §3.1(c)). The h-descent sentence now names
PrismaticCohomology §2.0, which states arc descent for torsion étale cohomology. The
AlgebraicModuliForArithmeticGeometryPartII §0.1 contract gives the divisor formula as the reason for
nonnegativity. The unit for SchemeAndStackFoundations §5.14 names
`TauCeti.AlgebraicGeometry.existsUnique_comp_affineBlowup_eq_iff`, whose statement at the pin
(`TauCeti/AlgebraicGeometry/Blowup/Dilatation.lean`) is what the added sentence says. The two
disputed points (no Lean signature for the additions; `*Needs:*` lines naming the added sections by
layer and title) were optional or are forced by the section check, and are not raised again.

**New errors from the repairs:** none found. Each changed sentence was recomputed (rows marked
"repair" in the table below).

## C01 — "Regular, hence smooth over the perfect k" in 17.5 and in step (3) of 19.2 is a step that no cited section states, although the pinned Tau Ceti has it

An implementer following the `*Needs:*` lines of 17.5 and 19.2 finds finiteness (§0.20) and
regularity (§4.13) of the normalisation, but not the passage from regular to smooth, which 17.5 needs
for C to be a curve over k in the sense of Conventions (ii) and 19.2 for B to be one.
SchemeAndStackFoundations §4.13 states the other direction (`isRegularLocalRing_stalk_of_smooth`).
The Scope paragraph (lines 1381–1384) attributes the whole sentence "finite, regular, hence smooth"
to §4.13 with §0.20. The step is `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`
(`TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`): a scheme locally of finite type over a
perfect field all of whose local rings are regular is smooth. Naming it in the two `*Needs:*` lines
and under "From Tau Ceti" would close the route; nothing else changes.

## N01 — "Specified form" is used in Conventions (v) and (vi) and in Provenance without saying who specifies

A reader cannot tell what "a specified form" (lines 155, 159–160, 1451) refers to. "The formal
library's form" says it.

## N02 — 23.4 and 24.2 speak of dilated families, defined in 20.2, which their `*Needs:*` lines reach only through 20.3 and 20.4

Would be clearer with §20.2 listed, as the other direct uses are.

## N03 — SchemeAndStackFoundations §5.14 is added by two other changes as well

An open pull request and the board package DonaldsonThomasTheoryDictionary each add a §5.14 (Segre
classes) to the same layer: the second to merge renumbers its addition and its citations.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (49 lines read whole: a module docstring and an empty
namespace); 30 README targets read (17.1–17.6, 18.1–18.2, 19.1–19.2, 20.1–20.5, 21.1–21.4,
22.1–22.4, 23.1–23.4, 24.1–24.2, 25.1) and the 3 supplier additions; 68 source locators verified (46
declaration names of OAI26lib in 20 of its files, 14 of OAI26TCD, 5 of MRR20, 2 of StacksEtale, 1 of
Elkik), and every other file named in a Locator line found in the worker's copy except the six under
Not verifiable; 65 Checks recomputed (58 in the README, 7 in the units); 74 rows of supplier
citations checked; 24 pinned declarations opened.

**Headline theorems and `Suggested.lean`.** Headlines: descent (18.1, 18.2), extension (19.1, 19.2),
depth (22.4), travel (23.3, 23.4), geometric deformation (25.1). None is stated, and the docstring
names each with what it lacks. At the pin, `TauCeti/AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean`
has `smallEtaleExtensionByZero`, its adjunction and the isomorphism j^*j_! ≅ 1, and no comparison of
j_! with pullback along a morphism of schemes (the three files that mention the functor were
searched); so f^* on H^i(X, j_!j^*ℤ/n) for a map of pairs is not definable by a simple definition.
`CategoryTheory.Sheaf.relativeH'` has no map between two sites. Flags and panels are not at the pins.
No statable headline is absent; nothing is padding; no `set_option`, no sorry'd data, no `lemma`. The
two imported modules exist at the pins. No Lean was run: there is no named declaration whose type
could be compared.

**The formal library against the README (new in this round).**

| README | declaration read | hypotheses compared | result |
|---|---|---|---|
| 17.1 | `Cover` (SurfaceTate/Transport.lean) | B integral, smooth of relative dimension 1, projective; f finite, surjective, flat, étale over U; W = f⁻¹U ∪ {mark} | same |
| 17.2, 17.3 | `Cover.Extends`, `OneAffine` | all cartesian squares with preimage boundaries, surjectivity in degree 2; an affine interior smooth of relative dimension 2 over a k-point of U | same, with 17.2(a) for the squares |
| 18.1 | `Transport.descend` | k algebraically closed and algebraic over a finite field; P projective integral of dimension 2; boundary the range of a closed immersion of an integral scheme of dimension 1; Q separated of finite type; f finite, f⁻¹∂Q = ∂P; V with f iso over V and f(x) ∈ V for some x ∈ ∂P; (n : k) ≠ 0; v curve-zero | same |
| 19.1 | `Transport.lift` | S projective, smooth of relative dimension 1, integral; φ outside U; p proper, smooth over U; D → S smooth over U; one affine fibre; ℓ prime, ℓ ≠ 0 in k, level ℓ^t | same |
| 22.3 | `Deep` (SurfaceDeformation/Sweep.lean) | f affine, b flat and locally of finite type, (n : k) ≠ 0, good(δ) nonempty, an open V ⊇ bad(δ) with δ = (r^*g)^N on V, E cut out by y, echo along b⁻¹(bad δ) | same |
| 22.4 | `eventually_deep` | k algebraically closed, s separated of finite type, good(g) nonempty, D cut out by x, D → B smooth at points over good(g); conclusion for all large N | same |
| 23.3 | `travel` (SurfaceDeformation/Travel.lean) | S.X and D_S smooth, docks at distinct places, ℓ ≠ 0 in k; R and the cost before t; R smooth of relative dimension 2 | same |
| 24.1, 24.2 | `DeformationData`, `Sufficient` | ν with ν^*F_A = F_U bijective on stalks at the marked points; path smooth of relative dimension 2; lines trivial on D_S; scalar > 0; lattice for every root datum, α, r coprime to n, digits < n; transport for α vanishing on smooth projective integral curves | same |
| 25.1 | `GeometricDeformation.move`, instance `deformation` | k algebraically closed, algebraic over a finite field, of characteristic p; Y projective, smooth, integral of dimension 2; ∃ d, U, f; a nonempty open over which f is an isomorphism; U.X, D_U smooth; ∀ ℓ ≠ p ∃ data ∀ t | same |

The declarations take the classical inputs as class hypotheses (for instance `[EtHomotopy]`,
`[Transport]` on `travel`), which Conventions (iv) says and replaces by cited theorems.

**Adversarial pass** (statement; instances; values on each side; result; change).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conv. (i), c₁^ζ | n = 3, 5 with u = 2; n ≤ 2 | (ζ∘u)_* = ζ_*∘u, so c₁^(ζ∘u) = u⁻¹c₁^ζ; 2⁻¹ = 2 in ℤ/3 and 3 in ℤ/5; −1 = 1 for n ≤ 2 | Checks true | none |
| Conv. (i), universe sentence (repair) | 25.1 with k : Type against k in a higher universe | `move {k : Type}` is the case u = 0 | status attached to the right case | none |
| 17.1 | U = ∅; f = id | {m} is not open in an irreducible curve; W = U ∪ {φ} is cofinite, open | holds | none |
| 17.2 | n = 1; Z = X; S × F | groups 0; H²(X, X) = 0; fibre over the k-point m is F, retraction splits restriction | holds | none |
| 17.3 | ℙ² minus a line, minus a conic, Z = ∅; empty complement | 𝔸²; complement of a section of O(2); ℙ² not affine; ∅ is affine and smooth, then H^i(X_σ, Z_σ) = 0 and 19.2 still holds | holds | none |
| 17.4 | nodal cubic; Y = Spec k with X elliptic, U = ∅; dim X = 0; n = p | E two points, H^{>0}(E) = 0, H¹(Y) → H¹(Z) ⊕ H¹(X) onto, H²(Y) injects; H¹(pt) = 0 does not reach (ℤ/n)²; E = ∅; nothing in the route inverts n | holds; g(X) ∩ U ≠ ∅ needed | none |
| 17.4(d) | K-points for all K | injective on K-points for all K = universally injective; proper = universally closed; with surjectivity a universal homeomorphism | holds | none |
| 17.5 | degree 1 on the nodal cubic; h on ℙ², n = 2; dim Y₀ = 0; cusp y² = x³ (repair) | loop class dies on every curve, not on Y; h restricts to the generator on a line; C a point, H² = 0; k[t] finite over k[t², t³] | holds; U = S₀ ∩ V₀ is open in Y; smoothness of C is C01 | none |
| 17.6 | pushforward of ℤ/2 along t ↦ t² on 𝔾_m; fibre of V ×_W V over m | stalk (ℤ/2)², sections ℤ/2; the fibre is Spec(k ⊗_k k), one point, on the diagonal, so the two pullbacks agree on the diagonal and equal a off it | holds | none |
| 18.2 | f = id; ℙ² with a conic, n = 2; n = 1; n = p; f(η) ∈ ∂Q | H²(ℙ², conic; ℤ/2) = ℤ/2 with π(v) = h not curve-zero; all groups 0; excision needs no invertibility; f(η) ∈ ∂Q gives P = ∂P, dimension 1 ≠ 2 | holds; Q separated is not used | none |
| 19.2 | constant family; n = p (Legendre); empty affine complement; S = ℙ¹, U = 𝔾_m (repair) | E₂^(a,b) = 0 for a > 0, b < 2, so d₂ : E^(0,2) → E^(2,1) = 0 and d₃ → E^(3,0) = 0; H¹(E_λ; ℤ/p) = ℤ/p or 0; R² = 0 on U; B = ℙ¹ finite over S | holds | none |
| 20.1 | j = 0, 1; τ = σ² | X₀ = ∅ as t⁰ = 1; X₁ the fibre; zero scheme a double point, excluded | holds | none |
| 20.2 | constant family; O(−1) on ℙ¹; Δ = O, δ = 0 | H ⊗ H_x⁻¹ = O (a panel has H_x = H); degree −1 excluded; allowed, good locus empty, no evaluation | holds | none |
| 20.3, 20.4 | a zero of δ; conic without real points; deg Δ = 1, κ = 0 | ι₁^*π^*δ = δ(c) = 0 ≠ 1; no place, no evaluation; 1 ≤ 0·e fails | holds | none |
| 20.5 | corner section | τ^*m_(b,j) = t_g·δ_(ij) (PartII §3.1(c)), read as δ_(ij) through the ink | matches the split condition of RankGapsOnThickCrosses §1.2 | none |
| 21.1, §5.14(a)–(c) | x = v, δ = t^N; x = 0, δ = t; δ ↦ aδ; y = 0 | k[t, u] with v = t^N u; k[t, u]/(tu), not the blow-up of (t); y ↦ a⁻¹y; g^*y = 0 iff a factors through D, so {y = 0} = D ×_S T with no hypothesis | holds | none |
| 21.2, §5.14(d)–(e) | x = 0; regular pair with O flat over A | u is t-torsion; O/I = O_D ⊗ A/δ flat over A/δ gives Tor_q^A(O/I, −) = 0 for q ≥ 2; Tor_q(I^(n+1)) lies between Tor_(q+1)(I^n/I^(n+1)) = 0 and Tor_q(I^n) = 0; colimit along δ is O[x/δ] | flat with no noetherian hypothesis, which goes beyond MRR20 Proposition 2.16(3) and is proved in the unit | none |
| 21.3, 21.4 | unit ink, r = id, δ = 1 | Y = M.X, y = x; marks in π^*(r^*Λ_ink ⊗ Λ_h) = π^*Δ = H ⊗ H_x⁻¹; pullback of an ample bundle along the affine X → ℙ²_B is ample | holds; the four clauses of "over π in degree d" checked | none |
| 22.1 | S = ∅; E = Y; S = Y = 𝔸¹ with {0} and {0, 1}; n = p | H⁰: ℤ/n → (ℤ/n)² diagonal; class of t ≠ 0 in H¹(𝔸¹; ℤ/p); in (b) the base change of e⁻¹(S) ≅ S to E is again an isomorphism of reduced subschemes | holds | none |
| 22.2 | S = Y; S = ∅ | conclusion H^q(Y, E) = 0, which is the hypothesis through the sequence of the pair; identity | holds | none |
| 22.3 | good(g) = B; r constant into bad(g); r constant into good(g) | bad(δ) = ∅; δ = 0 on a nonempty open of the integral C, so good(δ) = ∅, excluded; r^*g a unit, bad(δ) = ∅ | definition as intended | none |
| 22.4 | basic example; x = z² − t on 𝔸², δ = t^N; D = {tz = 0} | H^q_(t=0)(𝔸²) = H^(q−1)(𝔾_m) = H^q_0(𝔸¹); Y : t(1 + t^(N−1)u) = z², smooth, t-torsion-free, E the z-line with H²_0 = ℤ/n, and Y is henselian-locally D × 𝔸¹ along t = 0; t(t^(N−1)u − z) has t-torsion, b not flat, not admitted | holds; bad(δ) ⊂ r⁻¹(U); N₀ = max(2h_α + 1) fixed before C, r, δ, n; K′₀ = K₀ follows as the route says | none |
| §F.2.8 | nodal cubic; Z = ∅; origin of 𝔸¹ | coker((a, b) ↦ (a − b, a − b)) = ℤ/n; topological invariance; stalks ℤ/n and 0 at 1 | holds | none |
| §A1.17 | ℤ[X]/(X² − 7), p = 14, 2; p = 1; p nilpotent; A = 0 | 14 = X·2X − 2(X² − 7); mod 7, H + J = (X) ∌ 2; V = 0; p^h = 0 ∈ H + J and V = 0; H + J = (1) | holds; agrees with A1.0.4 (*henselian-approximate-solutions*) at t = p, I = V | none |
| 23.1 | z² = xy − b·w² (repair); o outside good(ink) | at x = y = 0: T² + b, roots not in k[b]; singular at z = x = y = 0 for b = 0 | (c) needs the smooth fibre | none |
| 23.2 | u = id, c = o; u constant | restriction of M near o; V ⊂ u⁻¹(O ∩ good(ink)) is all of a neighbourhood of c | holds | none |
| 23.4 | unit ink, r = id, F = {a} | μ = N, δ = σ_a^N σ_a^(−N) = 1, Δ = O; in general good(δ) = (r⁻¹U ∖ m) ∪ {m} = W and deg Δ = eκ − μ ≤ κe − 1 | steps (1)–(10) hold; R and κ before n | none |
| 24.1, 24.2 | identity data; m = 0; r = 0; n = 5, u = 2 | product path smooth; c·π(α) = 0; gcd(0, n) = n; r′ = u⁻¹r = 3r | holds; lattice clause equals PartII §4.3(b) | none |
| 25.1 | p = 2, e = 1; order of quantifiers | d = 3 ≥ 2; S and M do not depend on ℓ, so the panel U is chosen before ℓ, and L_i, c, R, κ after it | holds | none |
| Relation paragraph (repair) | count of class hypotheses | 4 + 3 = 7, `Carrier.Compression` and `GeometricDeformation` among them | true | none |

**Supplier citations of the `*Needs:*` lines** (all sections are new; each cited section was opened
on main, or at the open head named below the table).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | pairs, π, maps of pairs, the long exact sequence, H^i(X, X) = 0 |
| 17.4 | EtaleCohomologyFoundations Layer EC.4 (proper excision) | the added §F.2.8 | yes | used with K = ℤ/n |
| 17.4 | EtaleCohomologyFoundations §F.3 | yes | yes | affine torsion vanishing over separably closed k, no condition on orders |
| 17.5 | SchemeAndStackFoundations §0.20 | yes | yes | `isFinite_fromNormalization_of_isJapanese` |
| 17.5 | SchemeAndStackFoundations §4.13 | yes | yes | regular normalisation, a modification; smoothness is C01 |
| 17.5 | EtaleCohomologyFoundations §F.0.4 | yes | yes | topological invariance |
| 17.5 | TwistedBundlesAndHermitianPencils §4.4 | yes | yes | "vanishes on curves" is its Conventions (ii) |
| 18.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 18.2 | TwistedBundlesAndHermitianPencils §4.4 | yes | yes | curve-zero: π(v) vanishes on curves, k algebraically closed |
| 18.2 | EtaleCohomologyFoundations Layer EC.4 (proper excision) | the added §F.2.8 | yes | |
| 19.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 19.2 | EtaleCohomologyFoundations §0.7 | yes | yes | extension by zero, open–closed sequence |
| 19.2 | EtaleCohomologyFoundations §F.0.2 | yes | yes | lisseMonodromyEquiv on connected X |
| 19.2 | EtaleCohomologyFoundations §F.2.1 | yes | yes | D⁺ torsion, geometric-stalk form |
| 19.2 | EtaleCohomologyFoundations §F.2.3 | yes | yes | smooth ULA, cospecialisation |
| 19.2 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness; lisse direct images for smooth proper f, invertible annihilator |
| 19.2 | EtaleDualityAndPerverseSheaves §4.1 | yes | yes | clause (d): H^i_c(U, L) = 0 for i < d, U smooth of pure dimension d |
| 19.2 | SchemeAndStackFoundations §0.20 | yes | yes | `finite_integralClosure_of_isSeparable` |
| 19.2 | SchemeAndStackFoundations §2.2 | yes | yes | Leray with edge maps |
| 19.2 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact`, integral base change |
| 19.2 | SchemeAndStackFoundations §4.13 | yes | yes | normal of dimension ≤ 1 is regular |
| 19.2 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | (EB) |
| 20.1 | RankGapsOnThickCrosses §1.1 | yes | yes | flags, pullback |
| 20.1 | RankGapsOnThickCrosses §1.2 | yes | yes | split flags over a base, panels |
| 20.2 | RankGapsOnThickCrosses §1.1 | yes | yes | H, H_x |
| 20.2 | RankGapsOnThickCrosses §1.2 | yes | yes | a flag over π in degree d |
| 20.2 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | degree, divisor formula |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | clause (a) over every base |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | (c), (e) |
| 20.5 | RankGapsOnThickCrosses §1.1 | yes | yes | marks over U_z in H ⊗ H_x⁻¹ |
| 20.5 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 21.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | gauges as pairs |
| 21.1 | SchemeAndStackFoundations Layer 5 (dilatations) | the added §5.14 | yes | N03 |
| 21.2 | SchemeAndStackFoundations Layer 5 (dilatations) | the added §5.14 | yes | clauses (a), (c), (d), (e) |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | |
| 21.3 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 21.3 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | x_M regular, D_M flat over the base |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | |
| 21.4 | RankGapsOnThickCrosses §1.1 | yes | yes | |
| 21.4 | RankGapsOnThickCrosses §1.2 | yes | yes | d ≥ 2 is a clause of "over π in degree d" |
| 21.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | |
| 22.1 | EtaleCohomologyFoundations §0.7 | yes | yes | supports, excision, Mayer–Vietoris |
| 22.1 | PurityForFlatCohomology §0.2 | yes | yes | étale excision when Z ×_X X′ → Z is an isomorphism of reduced subschemes; agreement with étale supports for smooth groups |
| 22.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 22.2 | EtaleCohomologyFoundations §0.7 | yes | yes | the two localisation triangles |
| 22.2 | SchemeAndStackFoundations §2.11 | yes | yes | |
| 22.2 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | |
| 22.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | |
| 22.4 | AdicEtaleGeometry §A1.0.4 | yes | yes | *henselian-approximate-solutions*, R neither noetherian nor complete |
| 22.4 | AdicEtaleGeometry Layer A1 (uniform approximation) | the added §A1.17 | yes | |
| 22.4 | SchemeAndStackFoundations §0.12 | yes | yes | filtered colimit of étale neighbourhoods |
| 22.4 | SchemeAndStackFoundations §0.13 | yes | yes | ind-étale, flat |
| 22.4 | SchemeAndStackFoundations §0.14 | yes | yes | henselian pairs |
| 22.4 | SchemeAndStackFoundations Layer 5 (dilatations) | the added §5.14 | yes | |
| 22.4 | LefschetzPencilsAndVanishingCycles §2.5 | yes | yes | homotopy lemma for any U, T connected of finite type; k algebraically closed, Λ prime to char k |
| 22.4 | AdicSpacesPartIII §R2.1 | yes | yes | *adic-local-flatness-criterion*, its noetherian case |
| 22.4 | EtaleCohomologyFoundations §0.7 | yes | yes | |
| 22.4 | PurityForFlatCohomology §0.2 | yes | yes | |
| 22.4 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | listed; the route does not invoke (EB) |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | (d), (e)(i) |
| 23.1 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 23.2 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | (e)(iii) |
| 23.2 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 23.4 | RankGapsOnThickCrosses §1.2 | yes | yes | H_x = H ample on a panel |
| 23.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | deg π^*L = [κ(C′) : κ(C)]·deg L |
| 24.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes | yes | 2d marked points on D |
| 24.2 | TwistedBundlesAndHermitianPencils §§1.1, 4.3 and 4.4 | yes | yes | root data are its Conventions (iii) |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §§1.1, 1.2, 2.2, 2.3, 3.1, 3.2 and 4.3 | yes | yes | 2.2(d) at an integer p ≥ 2; 2.3 an isomorphism over an open around each corner; 3.1(e)(ii); 3.2(d); 4.3(b), (d), (e) with the same digits, r and c |
| 25.1 | RankGapsOnThickCrosses §1.2 | yes | yes | X, D integral of dimensions 2 and 1, π projective |
| §F.2.8 (unit) | EtaleCohomologyFoundations §§0.7, F.0.4 and F.2.1 | yes | yes | its own roadmap |
| §A1.17 (unit) | AdicEtaleGeometry §A1.0.4 | yes | yes | its own roadmap |

Open heads read: TwistedBundlesAndHermitianPencils at 2c3f882, TwistedBundlesAndHermitianPencilsPartII
at ebd44f1, RankGapsOnThickCrosses at 0eaa575, DivisorClassesOnSurfacesOverFiniteFields (prose
citations only) at 6ef3960. The other suppliers are on main.

**Supplier additions.** The three units were reviewed as statements. §F.2.8 follows F.2.3 in Layer
EC.4 in the form of that unit (heading, bold label, `*Needs:*`, Checks), with the next free id
(F.2.4–F.2.7 are headings of Layer EC.5); its two stalk cases were redone. §5.14 follows 5.13 at the
end of Layer 5; (a)–(e) recomputed, and its eight pinned names exist with the meanings it gives
(`TauCeti.AlgebraicGeometry.totalSpace`, `totalSpaceHomEquiv`, `InvertibleSheaf`, `Ideal.affineBlowup`,
`Ideal.adjoinRootEquivAffineBlowup` for a weakly regular pair, `Ideal.affineBlowupQuotEquivPolynomial`,
`RingTheory.Sequence.IsWeaklyRegular.associatedGradedEquiv`,
`TauCeti.AlgebraicGeometry.existsUnique_comp_affineBlowup_eq_iff`). §A1.17 follows A1.16; its route
was checked against A1.0.4 on main, and the equivalence "smooth at a prime iff the prime does not
contain H" was rederived for an arbitrary base ring (a basis of J/J² ⊗ κ chosen among the f_j
generates J near the prime by Nakayama's lemma). None has a record line or a gap; each cites sources
only at locators the consumer or the supplier gives (Stacks 0EW5 and 0EW3; MRR20; Elkik §0.2, which
AdicEtaleGeometry already cites at p. 555). Ownership: no other roadmap on main or at an open head
states proper excision for étale cohomology, this dilatation, or the uniform approximation.

**Mechanical checks.** Dependency check: `depcheck: 86 roadmaps, 349 edges, 0 problem(s)`; no UPWARD
or CYCLE line. Section check: `sections: citations of roadmaps not on main read against the head of
the open pull request that adds each: TwistedBundlesAndHermitianPencils (at 2c3f882);
RankGapsOnThickCrosses (at 0eaa575); TwistedBundlesAndHermitianPencilsPartII (at ebd44f1)` and
`sections: 0 finding(s)`.

**Policy.** The pull request changes only the package folder (README, `Suggested.lean`, the three
units, `additions.json`, `metadata.toml`, `sources.toml`, reports). No pull-request number, machine
path, extraction line number, gap token or "must provide" in the README, the units or the Lean file;
30 targets, 30 Locator lines, 30 `*Needs:*` lines. The planned fourth and fifth parts are on no
board package, pull request or main, and the README calls them planned throughout.

**Sources.** OAI26TCD: Proposition 8.3 (p. 41), Lemma 8.5 (p. 44), Lemma 9.1 (p. 45), Lemma 9.2 and
§9.4 (p. 47), Definition 10.1 (p. 48), Definition 10.2 and Lemma 10.3 (p. 49), Remark 10.4, Lemma
10.5 and Definition 10.6 (p. 50), Propositions 10.7–10.8 (p. 51) found (OAI26TCD lines 2078, 2220,
2292, 2362, 2387, 2440, 2445, 2452, 2496, 2507, 2537, 2543, 2583). MRR20: Definition 2.1, Lemma 2.5,
Propositions 2.6, 2.9, 2.16 on pp. 3, 4, 5, 6, 11 (MRR20 lines 148, 198, 230, 289, 490);
Proposition 2.16(3) has the noetherian or finite-presentation alternatives the unit says it has.
StacksEtale Lemmas 0EW5, 0EW3 (lines 10979, 11016). Elkik §0.2 on printed p. 555 (line 89).
Wording: 18 passages set beside the sources (the nine items of the comparison with the manuscript
against OAI26TCD at their locators; 17.1, 22.3, 24.1, 24.2 and 25.1 against the Lean declarations;
§F.2.8 against Stacks 0EW3; §5.14 against MRR20 Lemma 2.5 and Propositions 2.6 and 2.16; §A1.17
against Elkik §0.2). None reproduces a sentence, and no run of more than three consecutive words is shared (the
closest is the last clause of Lemma 10.3, OAI26TCD line 2457, against item (vi)). Arrangement: the sections correspond to files of the
formal library in the order the `*Needs:*` lines force (18 and 19 need 17; 21 needs 20; 22 needs 21;
23 needs 19–22; 25 needs 18, 23, 24); the three lemmas 17.4–17.6 and the general forms 18.2, 19.2,
23.4 are the roadmap's own cuts. Reuse: no table, figure or list is taken over.

Filed text: 15 sections compared (Scope, statuses, Owned elsewhere, Conventions, §§17–26, the relation paragraph of board issue 40712); departures: none (the relation paragraph is `corrected:` by the round-1 finding F02 of pass a, checked above; (R₀) follows its text to §10.6; the universe-0 forms are targets beside the general ones).

Source independence: 18 passages compared with 5 sources, none shared; largest share OAI26lib, 30 of 52 locators; contents compared with OAI26lib's file list: sections correspond to files in the order the dependency lines force, the layering and the general forms are the roadmap's own.

Research link: 25.1 is the geometric deformation statement, one of the inputs from which the formal library derives the exclusion statement behind the Tate conjecture for divisors on surfaces over finite fields (OpenAI, 2026, preprint and formal library); rests on the README's Summary and on OAI26lib (UniformBound.lean, Bridge.lean, Main.lean) as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, which carries every headline here (OAI26lib, read; OAI26TCD, a preprint, not refereed). Field: arithmetic geometry, mathematics. The cited authors (OpenAI) do not match the pull request's author.

## Not verifiable

- OAI26lib files SurfaceDeformation/Principal.lean, LiftRing.lean and Correction.lean, and
  NumberTheory/Transcendence Deep/ProjectiveLine/Induction.lean, Deep/ProjectiveLine/KummerRoot.lean
  and PeriodRelations/Picard/Etale.lean are not in the worker's copy. They locate route steps (21.2;
  22.4, step 3) and class inputs (18.2, 24.2), not statements.
- That the formal library's proofs are closed: the statements were read and nothing was built.
- The numbering of MRR20 in the published version (the README says it cites arXiv v4).
- Whether `Suggested.lean` elaborates: no Lean command was run in this pass; the file is unchanged
  since the repair that reports an elaboration with no output.

## Source issues

- none

## For the human reviewers

- Licence: OAI26TCD and OAI26lib are recorded with licence class `author-page`
  (`packages/TwistedBundlesAndHermitianPencilsPartIII/sources.toml`); the filed text says the
  repository is Apache-2.0 with the copyright placeholder unfilled.
- Arrangement: the sections correspond to files of the formal library, in an order the dependency
  lines force; whether a file list counts as a source's arrangement is yours to decide.
- Status: "proved in the collection's Lean development" is carried as filed; the declarations read
  take classical inputs as class hypotheses (for example `[EtHomotopy]`, `[Transport]` on `travel`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6b97be4c0826ea582dd6d92f56d6c51e73617f6b", "job": "RT-TwistedBundlesAndHermitianPencilsPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42219#issuecomment-7975482364 -->
Red team round 1 pass b (claude) of 3fc6a2f

Verdict: needs_changes

**Source independence:** 12 passages compared with 5 sources, none shared; largest share OAI26lib, 30 of 52 locators; contents compared with OAI26lib's file list: sections correspond to files in the order the dependency lines force, the layering and the general forms are the roadmap's own.

**Research link:** the geometric deformation statement (25.1) is an input of the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors on surfaces over finite fields, the subject of OAI26TCD (OpenAI, 2026, preprint, not refereed) §§8–10; this rests on the README's Summary and on OAI26TCD as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and of personal mathematics and of importance: every headline and central notion is carried by the OpenAI collection (OAI26lib, read; OAI26TCD, unrefereed). Field: algebraic geometry, étale cohomology. Fit: rests on EtaleCohomologyFoundations and SchemeAndStackFoundations on main.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The statuses "proved in the collection's Lean development" are attached to statements made in every universe, while the formal library proves, and the filed text specifies, the universe-0 case

   A reader of 18.1, 19.1, 21.2, 21.4, 22.2, 22.4, 23.2, 23.3 and 25.1 is told that the formal library
   has a declaration with a closed proof of the statement as written (Conventions (v), lines 146–148).
   Conventions (i), line 62, puts all schemes "in one universe, as in TwistedBundlesAndHermitianPencils
   Conventions (i)", and that convention reads "one universe u". The formal library's declarations are
   for universe 0 only: `Transport.descend` and `Transport.lift` take `{k : Type}` and `Scheme.{0}`
   (OAI26lib, SurfaceTate/Transport.lean, the structure `Cover` and the class `Transport`),
   `GeometricDeformation.move` takes `{k : Type}` (SurfaceDeformation/Bridge.lean), and `Dilation` has
   `B : Scheme.{0}` (SurfaceDeformation/Dilation.lean). The filed text says the same: its Conventions
   (i), board issue 40712, read "Schemes are in universe 0". So the filed forms have been made more
   general without the filed form staying beside them, which is what Conventions (vi) does for the
   field and the level (18.1 beside 18.2, 19.1 beside 19.2, 23.3 beside 23.4), and the status is
   claimed for more than the locator holds. The sibling TwistedBundlesAndHermitianPencilsPartII
   settles the same point in its Conventions (i): the formal library states its statements for schemes
   in universe 0, that case of each statement is a target beside the general one and follows from it by
   specialisation.

   The smallest repair is that sentence in Conventions (i) here: the formal library states the
   statements of §§17–25 for fields and schemes in universe 0; that case of each statement is the
   specified form, a target beside the general one, and follows from it by specialisation; the status
   "proved in the collection's Lean development" refers to that case. No statement changes. Tested on
   25.1: with the sentence, the status of 25.1 says what `GeometricDeformation.move` and the instance
   `deformation` of SurfaceDeformation/Main.lean hold.

**Summary.** One finding (P2), four small corrections and two format notes. The finding is a
one-sentence repair: the statuses "proved in the collection's Lean development" are attached to
statements that the README states in every universe, while the formal library, and the filed text,
state them in universe 0. The mathematics of the 30 targets and of the three supplier additions
survived the adversarial pass; every supplier citation resolves at the suppliers' current heads and
states what is used; `Suggested.lean` rightly states nothing.

## C01 — The resolution statement (R₀) is cited as DivisorClassesOnSurfacesOverFiniteFields §5(b), and that roadmap now has it at §10.6

In Conventions (iv), line 132, and in Scope and ownership, line 1365, (R₀) is located at
DivisorClassesOnSurfacesOverFiniteFields §5(b). By Conventions (vi) of this README, §5(b) means
§5.2, and at the head of that roadmap's open pull request §5.2 is "Finiteness of Ш"; the resolution
statement is its §10.6 "The resolution statement" (README line 1815 there), which also records
that in dimension one (R₀) holds without (R). The filed text wrote §5(b) under the numbering that
roadmap had then; the citation follows the text to §10.6. That roadmap is not a supplier here, so
no dependency changes.

## C02 — The comparison of proper excision with h-descent names only half of its input

Scope and ownership, lines 1355–1357, says that the isomorphism case of proper excision "is also
reached through h-descent (ArcTopologyAndDescent §§1.3–1.4)". Those two sections define abstract
blowup squares and prove that an h-sheaf sends them to pullbacks; they do not say that torsion étale
cohomology is an h-sheaf. That is PrismaticCohomology §2.0 (torsion étale v- and arc-descent on
every qcqs base), as ArcTopologyAndDescent's own summary and its line 1590 say. Add
"with the torsion étale v-descent of PrismaticCohomology §2.0" to the sentence, so that a reader who
follows the comparison finds both halves. The ownership conclusion stands: neither roadmap states
the excision sequence for étale cohomology, and the new section's universal-homeomorphism case is
not reached that way.

## C03 — The three supplier additions come with no Lean signature, although two of the suppliers state their sections in `Suggested.lean` and the package says one addition is statable

The package's `additions/` holds three README units and no `.lean` file. AdicEtaleGeometry's
`Suggested.lean` states sections of Layer A1 (A1.0.2, A1.0.5), and SchemeAndStackFoundations' file
states sections of its layers. The module docstring of this package's `Suggested.lean` says that
dilatations "would be statable on invertible sheaves and total spaces". Clause (b) of A1.17 uses only
Mathlib carriers that exist at the pin: `HenselianRing`, `Algebra.FinitePresentation`,
`Algebra.Smooth`, `Localization.Away` and quotients by `Ideal.span {p ^ n}`. I did not elaborate a
signature (no Lean is run in this pass), so this is offered, not required: a signature for A1.17(b),
quantified as "there is h such that for every V, n > 2h and ψ", and one for the existence clause
5.14(a), would let the two suppliers test the additions as they test their neighbours. The
neighbouring unit A1.0.4 has no signature either, so leaving A1.17 without one is consistent.

## C04 — Another open roadmap also adds a §5.14 to SchemeAndStackFoundations

DonaldsonThomasTheoryDictionary's open pull request, and its board package, add "§5.14 Segre classes
of cones and of closed subschemes" at the end of the same Layer 5. The second to merge renumbers its
addition and its citations. Here the id is cited on lines 136, 654, 658, 691, 764, 874, 904, 943,
944, 953, 1135, 1305, 1347, 1458, 1460, 1528 and 1529.

## N01 — Process words in the README

"filed" and "specification" (Conventions (v) and (vi), lines 143–154; Provenance, lines 1429–1431),
"nothing was built for this roadmap" (lines 147–148, 1430–1431) and "none of its open roadmap pull
requests" (line 1325) describe how the text was made or the state of the repository on a day. The
status words can be introduced as the roadmap's own ("T1", "T2", "applied"), and the ownership
sentence can say "no other roadmap states".

## N02 — The Check of 22.1 uses homotopy invariance, which its `*Needs:*` line does not list

The second Check of 22.1 (line 793) rests on LefschetzPencilsAndVanishingCycles §2.5, and the supplier
contracts (line 1555) name 22.1 as a user of it, but the `*Needs:*` line of 22.1 lists only
EtaleCohomologyFoundations §0.7 and PurityForFlatCohomology §0.2. List it, marked as used by the
Check only.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (module docstring and an empty namespace, 49 lines); 30
README targets read (17.1–17.6, 18.1–18.2, 19.1–19.2, 20.1–20.5, 21.1–21.4, 22.1–22.4, 23.1–23.4,
24.1–24.2, 25.1) and 3 supplier additions; 52 source locators checked against the texts (30 of
OAI26lib by file and declaration, of which the six files under Not verifiable were not opened; 14 of
OAI26TCD by printed number and page; 5 of MRR20; 2 of StacksEtale; 1 of Elkik); 58 Checks of the
README, 9 of the additions and 6 worked examples evaluated against the statements of their sections
(the table below records the computed values); 72 rows of supplier citations checked at the current
heads.

**`Suggested.lean`.** No declaration, so no signature table. The four headline theorems are descent
(18.1/18.2), extension (19.1/19.2), depth (22.4) and the geometric deformation statement (25.1), with
the travel statement (23.3/23.4) between them. The docstring names each with what it lacks. I checked
the claims at the pin: Tau Ceti's `AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean` has
`smallEtaleExtensionByZero`, its adjunction, `smallEtaleExtensionByZeroCompSmallEtalePullbackIso`
(`j^*j_! ≅ 1`) and `isZero_smallEtalePullback_smallEtaleExtensionByZero_obj` (vanishing off the
image), and no comparison `f⁻¹j_! ≅ j′_!f′⁻¹` for a morphism of schemes; the pullback of relative
classes would need that isomorphism as a theorem, so no simple definition supplies it.
`CategoryTheory.Sheaf.relativeH'` exists
(`TauCeti/CategoryTheory/Sites/SheafCohomology/Relative.lean`) with no map between two sites. Flags
and panels are not at the pins. TwistedBundlesAndHermitianPencils' own `Suggested.lean` records the
same two absences (the Kummer class and the pullback of relative groups). Nothing is padding, nothing
statable is absent. The two imported modules exist at the pins. No `set_option`, no `lemma`.

**Gates.** Dependency check: `depcheck: 86 roadmaps, 349 edges, 0 problem(s)`. Section check:
`sections: 0 finding(s)` (citations of TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and
TwistedBundlesAndHermitianPencilsPartII read against the heads of their open pull requests). No
UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

**Policy.** No `gap:` token and no "must provide" in the README, the additions or the Lean file. No
pull-request number, no machine path, no line number of a source extraction. Every target has a
Locator line. The pull request changes only the package folder (README, `Suggested.lean`,
`additions/`, `additions.json`, `metadata.toml`, `sources.toml`, reports).

**Ownership.** Searched the roadmaps on main and the open heads for proper excision and abstract
blow-up squares, dilatations and Néron blowups, uniform Elkik approximation, marked covers, dilated
families and deformation data. No second owner: ArcTopologyAndDescent §§1.3–1.4 and
MotivesAndAlgebraicCycles state abstract blow-up squares for h- and cdh-sheaves, not the étale
excision sequence; NeronModelsAndSemistableAbelianVarieties cites dilatations of group schemes in
passing; PerfectoidQuotientsPartII §Q7.5 has the affine blow-up algebra of a regular pair, which the
README cites. Pinned Tau Ceti has `Ideal.affineBlowup`, `Ideal.adjoinRootEquivAffineBlowup`,
`Ideal.affineBlowupQuotEquivPolynomial`,
`RingTheory.Sequence.IsWeaklyRegular.associatedGradedEquiv`, `TauCeti.AlgebraicGeometry.totalSpace`,
`totalSpaceHomEquiv`, `InvertibleSheaf` and `LineBundleClass.IsAmple`, all cited by the names they
have; Mathlib has `Algebra.IsSmoothAt.of_formallySmooth_fiber`,
`AlgebraicGeometry.Scheme.Hom.smoothLocus`, `Algebra.FormallySmooth.iff_split_injection`,
`Algebra.smoothLocus`, `HenselianRing`, `AlgebraicGeometry.UniversallyInjective`.

**Supplier additions.** F.2.8 takes the next free id of Layer EC.4 (F.2.4–F.2.7 are used in Layer
EC.5), in the form of F.2.1–F.2.3 (heading, bold label, `*Needs:*`, Checks), with no record line.
5.14 follows 5.13 in the form of that unit. A1.17 follows A1.16. Each cites sources only with
locators the README gives. Each is stated in its supplier's generality (any proper morphism and any
bounded-below torsion complex; any base scheme; any ring R and element p).

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conv. (i) c₁^ζ | n = 2, 3, 5; u = 2 | −1 = 1 in ℤ/2, ≠ 1 in ℤ/3; 2⁻¹ = 2 in ℤ/3, 3 in ℤ/5 | Checks true as stated | none |
| 17.1 | U = ∅; identity cover | W = {m} not open in a curve; W = U ∪ {φ} cofinite | both Checks true | none |
| 17.2 | n = 1; Z = X; constant family | all groups 0; j_! of the empty open is 0; retraction (F, G) → (W × F, W × G) → (F, G) is the identity | true | none |
| 17.4(a)–(c) | nodal cubic; Y = Spec k, X elliptic, U = ∅; n = p; dim X = 0 | H¹(Y) = ℤ/n for every n (H¹(ℙ¹; ℤ/p) = 0 by Artin–Schreier), E two points; H¹(X) = (ℤ/n)² not hit; E = ∅ | true; hypothesis U ≠ ∅ needed | none |
| 17.4(d) | K-points for all fields K | unique lifting ⇒ universally injective and surjective; proper ⇒ universally closed | true | none |
| 17.5 | degree 1 on the nodal cubic; ℙ², n = 2; dim Y₀ = 0; n = p | loop class ≠ 0 and killed on ℙ¹; line class not curve-zero; C a point with H² = 0; route uses no invertibility | true | none |
| 17.6 | pushforward of ℤ/2 along t ↦ t² on 𝔾_m | stalk (ℤ/2)² at 1, global sections ℤ/2 | hypothesis needed; gluing on V ×_W V checked (diagonal ∪ complement of the fibre over m) | none |
| 18.2 | f = id; ℙ² with a conic, n = 2; n = 1; generic point | H²(ℙ², conic; ℤ/2) = ℤ/2 (degree map 2 = 0), generator not curve-zero; f(η) ∉ ∂Q else dim P ≤ 1 | true; five steps of the route recomputed | none |
| 19.2 | n = p (Legendre); U = ∅; empty affine fibre; constant family | H¹(E_λ; ℤ/p) jumps ℤ/p → 0; no cover; all groups 0; identity cover | true; d₂ : E₂^(0,2) → E₂^(2,1) = 0 and d₃ → E₃^(3,0) = 0 | none |
| 20.1 | product path; τ = σ² | X_j = P.X × k[τ]/τ^j, X₀ = ∅; first jet nonreduced | true | none |
| 20.2 | constant family; O(−1) on ℙ¹ | H ⊗ H_x⁻¹ = O (a split flag has H_x = H); deg = −1, only section 0 | true | none |
| 20.3 | constant family; zero of δ | ι_j by a uniformiser; δ(c) = 0 ≠ 1 | true | none |
| 20.4 | deg Δ = 0, κ = 0; conic without real points; deg Δ = 1, κ = 0 | 0 ≤ 0·e; no place, so no evaluation; 1 ≰ 0 | true | none |
| 20.5 | corner section | marks pull back to t_g·δ_(ij), read as δ_(ij) through the ink (PartII §3.1(c)) | matches the split condition | none |
| 21.1, 5.14 | x = v, δ = t^N; x = 0, δ = t; unit rescaling | k[t, v, u]/(t^N u − v) = k[t, u]; k[t, u]/(tu) with u t-torsion; y ↦ a⁻¹y | true | none |
| 5.14(d) | kernel of O[u] → O[1/δ] | leading coefficient a_n ∈ δO as x is a nonzerodivisor mod δ; induction on degree | kernel is (δu − x) | none |
| 5.14(e) | Tor computation | Tor_q^A(O/I, −) = O/I ⊗ Tor_q^A(A/δ, −) = 0 for q ≥ 2; I^n flat by induction; colimit flat | flatness holds with no noetherian hypothesis | none |
| F.2.8 | x̄ ∈ Z; x̄ ∉ Z; Z = ∅; X′ = Z = origin of 𝔸¹ | both vertical maps isomorphisms on stalks; fibre universally homeomorphic to a point; topological invariance; stalk ℤ/n against 0 at 1 | square cartesian; hypothesis needed | none |
| A1.17 | ℤ[X]/(X² − 7) with p = 14, 2; p = 1; h = 0 | 14 = X·2X − 2(X² − 7); H + J ≡ (X) mod 7; (V, V) henselian forces V = 0; η = p^h(1 − p^(n−h)v) a unit multiple | true; n > 2h gives n > h | none |
| 21.2, 21.4 | x = 0; r = id, h = 1 | not flat; hull is M.X | true; marks f^*m·π^*h become m/r^*ink over good(δ) | none |
| 22.1 | S = ∅; E = Y; origin and {0, 1} in 𝔸¹; n = p | H⁰ diagonal into (ℤ/n)²; H¹(𝔸¹; ℤ/p) ∋ class of t ≠ 0 | true | none |
| 22.2 | S = Y; S = ∅ | conclusion H^q(Y, E) = 0, as the pair sequence gives; identity | true | none |
| 22.3 | good(g) = B; r constant | bad(δ) = ∅; a constant r into bad(g) makes δ = 0 on a nonempty open, against good(δ) ≠ ∅ | definition as intended | none |
| 22.4 | basic example; k[q, e]/(q^m e) as chart of D | H^q_(t=0)(𝔸²) = H^(q−1)(𝔾_m) = H^q_0(𝔸¹); H + J = (q^m), h = m, torsion e ↦ q^(N−m)A″, so K′₀ = K₀ as the route derives | route steps (1)–(6) hold; bound chosen before C, r, δ, n | none |
| 23.1 | z² = xy − bw² | fibre at b = 0 the quadric cone | (c) needs the smooth fibre | none |
| 23.2 | u = id | restriction of M near o; base inside good(ink) | true | none |
| 23.4 | unit ink, r = id | F = {a}, μ = N, δ = σ_a^N σ_a^(−N) = 1, κ = N; good(δ) = (r⁻¹U ∖ m) ∪ {m} = W; deg Δ = eκ − μ | steps (1)–(10) hold; R, κ before n | none |
| 24.1, 24.2 | identity data; m = 0; n = 1; change of root datum, n = 5, u = 2 | product path smooth; c·π(α) = 0; transport clause still asks for a travel; r′ = 3r | true | none |
| 25.1 | p = 2, e = 1; ℓ = p; t = 0 | d = 3 ≥ 2; excluded through 19.2; n = 1 handled by 23.3 at t = 0 | 18.1 applies to ν: hypotheses checked against RankGapsOnThickCrosses §1.2 and PartII §2.3 | none |

**Supplier citations of the sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2 | TwistedBundlesAndHermitianPencils §4.3 | yes, open head | yes | pairs, maps of pairs, long exact sequence, H^i(X, X) = 0 |
| 17.4 | EtaleCohomologyFoundations Layer EC.4, proper excision | the addition F.2.8 | yes | used with K = ℤ/n |
| 17.4 | EtaleCohomologyFoundations §F.3 | yes, main | yes | affine vanishing with no condition on the torsion |
| 17.5 | SchemeAndStackFoundations §4.13 | yes, main | yes | regular normalisation of an integral scheme of dimension ≤ 1 |
| 17.5 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | topological invariance |
| 17.5 | TwistedBundlesAndHermitianPencils §4.4 | yes, open head | yes | "vanishes on curves" itself is its Conventions (ii) |
| 18.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 18.2 | TwistedBundlesAndHermitianPencils §4.4 | yes | yes | curve-zero classes |
| 18.2 | EtaleCohomologyFoundations Layer EC.4, proper excision | the addition F.2.8 | yes | |
| 19.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 19.2 | EtaleCohomologyFoundations §0.7 | yes, main | yes | extension by zero, open–closed sequence |
| 19.2 | EtaleCohomologyFoundations §F.0.2 | yes, main | yes | finite lisse sheaves and π₁ |
| 19.2 | EtaleCohomologyFoundations §F.2.1 | yes, main | yes | proper base change, D⁺ torsion, stalk form |
| 19.2 | EtaleCohomologyFoundations §F.2.3 | yes, main | yes | smooth ULA, cospecialisation |
| 19.2 | EtaleCohomologyFoundations §F.3 | yes, main | yes | finiteness, lisse direct images (invertible coefficients, as used) |
| 19.2 | EtaleDualityAndPerverseSheaves §4.1 | yes, main | yes | H^i_c = 0 for i < d on smooth affine U |
| 19.2 | SchemeAndStackFoundations §2.2 | yes, main | yes | Leray with edge maps |
| 19.2 | SchemeAndStackFoundations §2.11 | yes, main | yes | `finite_pushforward_exact`, integral base change |
| 19.2 | SchemeAndStackFoundations §4.13 | yes, main | yes | used for the normalisation of S in a finite extension |
| 19.2 | RankGapsOnThickCrosses Conventions (iii) | yes, open head | yes | (EB) |
| 20.1 | RankGapsOnThickCrosses §1.1 | yes | yes | flags, pullback |
| 20.1 | RankGapsOnThickCrosses §1.2 | yes | yes | split flags, panels |
| 20.2 | RankGapsOnThickCrosses §1.1 | yes | yes | |
| 20.2 | RankGapsOnThickCrosses §1.2 | yes | yes | flag over π in degree d |
| 20.2 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes, main | yes | degree, divisor formula |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes, open head | yes | clause (a) over every base |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes, open head | yes | families, ink, marks, (e)(i)–(iii) |
| 20.5 | RankGapsOnThickCrosses §1.1 | yes | yes | |
| 20.5 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 21.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | gauges as pairs |
| 21.1 | SchemeAndStackFoundations Layer 5, dilatations | the addition 5.14 | yes | |
| 21.2 | SchemeAndStackFoundations Layer 5, dilatations | the addition 5.14 | yes | clauses (a), (c), (d), (e) |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | |
| 21.3 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 21.3 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | deg ≥ 0 from the divisor of a section |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | x_M regular, D_M flat over the base |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | |
| 21.4 | RankGapsOnThickCrosses §1.1 | yes | yes | marks over U_z |
| 21.4 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 21.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | |
| 22.1 | EtaleCohomologyFoundations §0.7 | yes | yes | supports, excision, Mayer–Vietoris |
| 22.1 | PurityForFlatCohomology §0.2 | yes, main | yes | étale excision for fppf supports, with its agreement with étale supports for smooth groups (ℤ/n is one) |
| 22.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 22.2 | EtaleCohomologyFoundations §0.7 | yes | yes | localisation triangles |
| 22.2 | SchemeAndStackFoundations §2.11 | yes | yes | |
| 22.2 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | |
| 22.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | gauges, base curves |
| 22.4 | AdicEtaleGeometry §A1.0.4 | yes, main | yes | *henselian-approximate-solutions* with I the unit ideal |
| 22.4 | AdicEtaleGeometry Layer A1, uniform approximation | the addition A1.17 | yes | |
| 22.4 | SchemeAndStackFoundations §0.12 | yes | yes | henselisation as a filtered colimit of étale neighbourhoods |
| 22.4 | SchemeAndStackFoundations §0.13 | yes | yes | ind-étale, flat |
| 22.4 | SchemeAndStackFoundations §0.14 | yes | yes | henselian pairs |
| 22.4 | SchemeAndStackFoundations Layer 5, dilatations | the addition 5.14 | yes | |
| 22.4 | LefschetzPencilsAndVanishingCycles §2.5 | yes, main | yes | k algebraically closed, Λ prime to char k, homotheties |
| 22.4 | AdicSpacesPartIII §R2.1 | yes, main | yes | *adic-local-flatness-criterion* stands in that section |
| 22.4 | EtaleCohomologyFoundations §0.7 | yes | yes | |
| 22.4 | PurityForFlatCohomology §0.2 | yes | yes | |
| 22.4 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | (d), (e)(i) |
| 23.1 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 23.2 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | (e)(iii) |
| 23.2 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 23.4 | RankGapsOnThickCrosses §1.2 | yes | yes | H_x = H ample on a panel |
| 23.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | deg r^*Λ = e·deg Λ |
| 24.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes | yes | |
| 24.2 | TwistedBundlesAndHermitianPencils §§1.1, 4.3 and 4.4 | yes | yes | root data are its Conventions (iii) |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §§1.1, 1.2, 2.2, 2.3, 3.1, 3.2 and 4.3 | yes | yes | 2.2(d), 2.3 (isomorphism near each corner), 3.1(e)(ii), 3.2(d), 4.3(b), (d), (e) |
| 25.1 | RankGapsOnThickCrosses §1.2 | yes | yes | D integral of dimension 1, marked points on D |
| F.2.8 (addition) | EtaleCohomologyFoundations §§0.7, F.0.4 and F.2.1 | yes | yes | its own roadmap |
| A1.17 (addition) | AdicEtaleGeometry §A1.0.4 | yes | yes | its own roadmap |

**Copyright, licences and scope.** Wording: the README's and the additions' text set beside the
sources at their locators (OAI26TCD Proposition 8.3, Lemma 8.5, Lemma 10.3 in two clauses, Remark
10.4; OAI26lib `Cover` and `Cover.Extends`, `Deep`, `Sufficient`, `Dilation` with `Travel`; MRR20
Lemma 2.5 and Proposition 2.16; Elkik §0.2; Stacks 0EW3). No sentence is reproduced; the longest
shared run is four words of a mathematical phrase ("a line bundle of degree zero on both branches"
in the source against "lines of degree 0 on the branches" here, OAI26TCD line 2457). The clause that the colon ideals only grow under base change (A1.17) is a statement of fact
that Elkik §0.2 also makes (Elkik line 108), in French. Arrangement: 30 of 52 locators are OAI26lib's.
Its folder has no order of its own beyond its imports. The sections here correspond to its files
(17.1–17.3 ↔ Transport, 18 ↔ TransportDescent, 19 ↔ TransportProof, 20.1 ↔ Path, 20.2–20.4 ↔
Dilation, 21.1–21.2 ↔ Sprout, SproutExists, 21.3–21.4 ↔ Hull, 22.1–22.2 ↔ Echo, 22.3–22.4 ↔ Sweep,
23.1 ↔ Dock, Fair, 23.2 ↔ Route, 23.3–23.4 ↔ Travel, 24.1 ↔ Shape, 24.2 ↔ Spec, 25.1 ↔ Bridge,
Main), in the order the `*Needs:*` lines force (17 before 18 and 19; 20, 21, 22, 23, 24, 25 each
needing the one before), and the three lemmas 17.4–17.6 and the general forms 18.2, 19.2, 23.4 are
the roadmap's own cuts. Reuse: no table, figure or list is taken over, and `Suggested.lean` has no
declaration.

Source independence: 12 passages compared with 5 sources, none shared; largest share OAI26lib, 30 of 52 locators; contents compared with OAI26lib's file list: sections correspond to files in the order the dependency lines force, the layering and the general forms are the roadmap's own.

Research link: the geometric deformation statement (25.1) is an input of the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors on surfaces over finite fields, the subject of OAI26TCD (OpenAI, 2026, preprint, not refereed) §§8–10; this rests on the README's Summary and on OAI26TCD as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and of personal mathematics and of importance: every headline and central notion is carried by the OpenAI collection (OAI26lib, read; OAI26TCD, unrefereed). Field: algebraic geometry, étale cohomology. Fit: rests on EtaleCohomologyFoundations and SchemeAndStackFoundations on main.

Filed text: 10 numbered sections (§§17–26) with the preamble, the conventions and the closing paragraph compared; departures: R01.

## Not verifiable

- OAI26lib files SurfaceDeformation/Principal.lean, LiftRing.lean and Correction.lean, and
  NumberTheory/Transcendence Deep/ProjectiveLine/Induction.lean, Deep/ProjectiveLine/KummerRoot.lean
  and PeriodRelations/Picard/Etale.lean: their texts were not among those I could read. Principal,
  LiftRing, Induction and Picard/Etale are imported by files I read, so they exist; what they hold at
  the cited places was not checked. They locate route steps (21.2, 22.4 step 3) and class inputs
  (18.2, 24.2), not statements.
- That the formal library's proofs are closed (the status "proved in the collection's Lean
  development"): I read the statements and found no `sorry` in the library files I read; nothing was built.
- Whether signatures for A1.17(b) and 5.14(a) elaborate (C03): no Lean is run in this pass.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib and OAI26TCD come from the repository github.com/openai/math; `sources.toml`
  records both as `author-page`. The filed licence note says Apache-2.0 with the copyright placeholder
  unfilled. I did not read the LICENSE file.
- Arrangement: the sections correspond to the files of the formal library that carries them (pairs
  under Verified sound). The order is forced by the dependency lines; whether a file list counts as a
  source's arrangement is yours to decide.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3fc6a2fe74a4fd34794d867a7bea470c63e757f9", "job": "RT-TwistedBundlesAndHermitianPencilsPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

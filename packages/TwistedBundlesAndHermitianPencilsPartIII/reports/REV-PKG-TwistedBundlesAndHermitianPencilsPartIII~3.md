<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42219#issuecomment-7973856698 -->
Review (claude) of 3fc6a2f

Verdict: accepted

**Source independence:** 23 passages compared with 4 sources (OAI26lib, OAI26TCD, MRR20, StacksEtale), none shared; largest share OAI26lib, 30 of the 30 Locator paragraphs; contents compared with OAI26lib (its folders and files): independent, the order 17 → 25 being forced by the Needs lines (25.1 needs 18.1, 23.3, 24.2; 23.4 needs 19.2, 21.4, 22.4; 22.4 needs 21.2; 21.3 needs 20.5).

**Research link:** 25.1 is the formal library's geometric deformation statement (OAI26lib, SurfaceDeformation/Bridge.lean and Main.lean), an input of the exclusion statement from which the OpenAI 2026 release deduces the Tate conjecture for divisors on surfaces over finite fields and the function-field Birch–Swinnerton-Dyer formula; rests on the README's Summary and on OAI26lib, Assembly/TateSurface.lean.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions…”, covers the OpenAI Lean collection's deformation, transport and depth constructions despite its non-refereed status. The field is algebraic geometry; the source assembly serves the surface Tate programme. Schemes, line bundles and étale cohomology are native at the pins; the comparisons and geometric structures are named supplier work.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: the one finding of the previous round (the unsigned Part II prerequisites) is repaired in all 34 places, and this round found no false statement, missing hypothesis or unowned prerequisite in the 30 targets, the three supplier additions or the Lean file. There are three small corrections (the pointers into DivisorClassesOnSurfacesOverFiniteFields do not match that roadmap at its open head; the id 5.14 has three adders; one excision citation needs a clause saying how it is applied) and three format notes, none blocking. `Suggested.lean` elaborates with no output and states no theorem, for reasons checked at the pins.

Source independence: 23 passages compared with 4 sources (OAI26lib, OAI26TCD, MRR20, StacksEtale), none shared; largest share OAI26lib, 30 of the 30 Locator paragraphs; contents compared with OAI26lib (its folders and files): independent, the order 17 → 25 being forced by the Needs lines (25.1 needs 18.1, 23.3, 24.2; 23.4 needs 19.2, 21.4, 22.4; 22.4 needs 21.2; 21.3 needs 20.5).

Research link: 25.1 is the formal library's geometric deformation statement (OAI26lib, SurfaceDeformation/Bridge.lean and Main.lean), an input of the exclusion statement from which the OpenAI 2026 release deduces the Tate conjecture for divisors on surfaces over finite fields and the function-field Birch–Swinnerton-Dyer formula; rests on the README's Summary and on OAI26lib, Assembly/TateSurface.lean.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions…”, covers the OpenAI Lean collection's deformation, transport and depth constructions despite its non-refereed status. The field is algebraic geometry; the source assembly serves the surface Tate programme. Schemes, line bundles and étale cohomology are native at the pins; the comparisons and geometric structures are named supplier work.

## C01 — The pointers into DivisorClassesOnSurfacesOverFiniteFields do not match that roadmap as it stands at its open head.

A reader who follows them lands on the wrong section or on nothing. Conventions (iv) (README line 132) and Scope and ownership (line 1365) place the resolution statement (R₀) at "DivisorClassesOnSurfacesOverFiniteFields §5(b)". By the README's own Conventions (vi) that is §5.2, which at the head of the open pull request that adds that roadmap is "Finiteness of Ш"; (R₀) is stated there in `### 10.6 The resolution statement`, which also records that in dimension one (R₀) holds without the general statement, exactly the point this roadmap makes. Write §10.6 in both places.

The paragraph "Relation to DivisorClassesOnSurfacesOverFiniteFields" (lines 1419–1427) says that roadmap "gives the geometric deformation statement as its formal locator" and "counts that statement among the seven inputs of the formal exclusion term". I searched its README at that head for "deformation", "seven", "locator", `Bridge.lean` and `SurfaceDeformation` and found none of them; the joint statement itself is there, as J7 in `### 8.4 Transition matrices from a Frobenius-fixed class`. The two facts are true of the formal library, not of that roadmap's text: the exclusion term takes the compression and the geometric deformation instances among its arguments (OAI26lib, Assembly/TateSurface.lean, OAI26lib line 216–223 of that file's extraction), and the count of seven class hypotheses is stated in TwistedBundlesAndHermitianPencils §4.5, Checks. The smallest change: name §8.4 for the joint statement, and attribute the locator and the count to the formal library (and to TwistedBundlesAndHermitianPencils §4.5) instead of to that roadmap. The roadmap is not a supplier here, so no Needs line is touched.

## C02 — Three texts add a section 5.14 to SchemeAndStackFoundations; the second to merge renumbers its addition and its citations.

Carried from the previous round and still true. Main ends Layer 5 of SchemeAndStackFoundations at `### 5.13 Homotopy invariance for vector bundles` (`TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 10017), so 5.14 is the id this package's `additions/dilatations-of-a-section.md` rightly takes today. Pull request 6898 gives 5.14 to another subject, and the board package DonaldsonThomasTheoryDictionary adds a 5.14 as well. This roadmap cites the id thirteen times (for instance in 21.1, 21.2 route, 21.4, 22.4 and the supplier contracts); they follow the id at the port. Nothing to change now. §F.2.8 and §A1.17 have no other adder.

## C03 — The étale-map excision of 22.1(b) is cited to a section about fppf cohomology, without saying how it applies.

A reader who opens PurityForFlatCohomology §0.2 finds "Flat cohomology with supports": its excision along an étale map that is an isomorphism over the reduced support is stated for an abelian sheaf on the big fppf site (`TauCetiRoadmap/PurityForFlatCohomology/README.md`, lines 952–953). The statement used in 22.1(b) and in 22.4 step (6) is for étale cohomology with supports and coefficients ℤ/n. The section does give it, through its own bullet that for a smooth commutative group scheme the supported fppf groups agree with étale cohomology with supports (lines 967–970), applied to the constant group ℤ/n, which is étale over the base. So the citation holds; one clause would save the reader the search: "(excision along étale maps, PurityForFlatCohomology §0.2, applied to the constant group scheme ℤ/n through the comparison with étale cohomology with supports stated there)".

## N01 — One sentence of Scope and ownership speaks of open pull requests.

Line 1325: "No roadmap on the content repository's main branch and none of its open roadmap pull requests states a marked cover …". That dates the text. "No other roadmap states …" says the same.

## N02 — Five Needs lines name a layer where the Dependencies paragraphs name the section.

17.4 and 18.2 ("EtaleCohomologyFoundations Layer EC.4 (its section on proper excision)"), 21.1, 21.2 and 22.4 ("SchemeAndStackFoundations Layer 5 (its section on dilatations)", "AdicEtaleGeometry Layer A1 (its section on uniform approximation over a base)") cite a layer, while the routes and the Dependencies paragraphs cite §F.2.8, §5.14 and §A1.17. Once the three sections stand in their roadmaps, the Needs lines should carry the ids, so that 17.4 waits for one section and not for a layer.

## N03 — The Check of 22.1 uses homotopy invariance, which its Needs line does not list.

The supplier contracts say LefschetzPencilsAndVanishingCycles §2.5 is "for 22.1 and 22.4"; in 22.1 only the second Check uses it (H^q(𝔸¹; ℤ/n) = 0 for q > 0). Either add it to the Needs of 22.1 marked as used by the Check only, or drop "22.1" from the contract line.

## Questions for the author

- Scope and ownership says the isomorphism case of proper excision "is also reached through h-descent (ArcTopologyAndDescent §§1.3–1.4)". Those two sections define the h-site and give the abstract-blowup criterion for h-descent of a functor; I did not find in them the statement that torsion étale cohomology satisfies h-descent, which the sentence needs. Which section states it? The sentence is a comparison and no route uses it.

## Verified sound

### The previous round's remarks

| previous remark | the passage now | assessment |
|---|---|---|
| F01 (R01), P2: Part II prerequisites without section signs | 20.5, lines 648–649: "*Needs:* TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1; RankGapsOnThickCrosses §§1.1 and 1.2."; 25.1, lines 1269–1270: "TwistedBundlesAndHermitianPencilsPartII §§1.1, 1.2, 2.2, 2.3, 3.1, 3.2 and 4.3"; Layer 2 Dependencies, lines 946–948: "21.4 uses §§20.5, 21.2 and 21.3, TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1, AlgebraicModuliForArithmeticGeometryPartII §0.1 and RankGapsOnThickCrosses §§1.1 and 1.2" | Repaired. A search of the README for a Part II name followed directly by a digit finds 0 occurrences (34 before). The shorthand "the same … sections" is gone. |
| C01: 5.14 has several adders | unchanged, as it should be | Carried as C02 above. |

The same pattern in the rest of the package: no Needs line or Dependencies paragraph has another roadmap's name followed by a bare id, a list after a singular sign, or a shorthand ("there", "base"); the three additions' Needs lines cite only their own supplier's ids (`§§0.7, F.0.4 and F.2.1`; `A1.0.4`) and library names.

### Adversarial table

Λ = ℤ/n; k algebraically closed unless said.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 17.1 | t ↦ t² on ℙ¹, char ≠ 2, U = ℙ¹ ∖ {0, ∞}, φ = 0; U = ∅; φ ∈ U | rank e = 2, fibre over 1 is {1, −1}, 2 points; W = 𝔾_m ∪ {0} = 𝔸¹, open. U = ∅: W = {m}, a closed point of an irreducible curve, not open. φ = 1 ∈ U, m = 1: W = f⁻¹(U) | (a), (c) and both Checks hold | none |
| 17.2 | n = 1; Z = X; constant (ℙ², line) and (ℙ², conic, n = 2) over ℙ¹ | all groups 0; 0 → 0 onto; line: H²(ℙ², line) = ker(Λ → Λ, id) = 0; conic: 𝔽₂ → 𝔽₂, projection then fibre inclusion = id | extends in each case | none |
| 17.4 | normalisation of the nodal cubic, Z the node; elliptic curve over a point | H¹: Λ → 0 onto; H²(Y) = Λ → 0 ⊕ Λ injective. Control: H¹(pt) = 0 → (Λ)² not onto for n > 1 | (b), (c); g(X) ∩ U ≠ ∅ is needed | none |
| 17.5 | Y = P the nodal cubic, n invertible; Y two points; degree 1 | degree 2: H²(P) ≅ H²(ℙ¹) = Λ, so a class vanishing on the normalisation is 0. Two points: H² = 0. Degree 1: loop class ≠ 0 in H¹(P) = Λ, while H¹(ℙ¹) = 0 | statement holds; its degree-1 analogue fails as the Check says | none |
| 17.6 | 𝔸¹, m = 0, F = skyscraper A at 0 plus constant B; pushforward of 𝔽₂ along t ↦ t² on 𝔾_m at m = 1 | stalk A ⊕ B = global sections A ⊕ B. Control: stalk 𝔽₂², global sections 𝔽₂, image of size 2 of 4 | holds; "constant off m" is needed | none |
| 18.2, headline descent | f = id; (ℙ², conic), n = 2, char ≠ 2; n = 1 | H¹(conic) = 0 and H²(ℙ²) → H²(conic) is ×2 = 0, so H²(ℙ², conic) = 𝔽₂ with π(v) = h; h restricts to 1 on a line, so the curve-zero subgroup is 0 | relative classes and curve-zero classes are not conflated; statement holds | none |
| 19.2, headline extension | constant (ℙ², conic), n = 2; Legendre family, n = p > 2 | R⁰ = R¹ = 0 (H⁰(ℙ²) → H⁰(conic) bijective, H¹(conic) = 0), R² = 𝔽₂ constant; E₂^{2,1} = E₂^{3,0} = 0, edge map onto 𝔽₂. n = p: H¹(E_λ; ℤ/p) has rank 1 at an ordinary λ and 0 at a supersingular one | route holds; n invertible is used in step (2) | none |
| 20.2 | constant family; Δ = O(−1) on ℙ¹; Δ = O(1), δ a coordinate | deg 0, H ⊗ H_x⁻¹ = O = π^*O; h⁰(O(−1)) = 0 so δ = 0 and deg = −1 < 0, excluded; deg 1 ≥ 0, good locus 𝔸¹ | (a), (b) and Checks hold | none |
| 20.3 | product path, j = 0, 1, 2; a zero of δ | dim k[τ]/(τ^j) = 0, 1, 2; ι_1^*π^*δ = δ(c) = 0 ≠ 1 | jets have the stated lengths; (b) holds | none |
| 20.4 | C = ℙ¹, constant family, e = 3, κ = 0; deg Δ = 1, κ = 0; u² + v² + w² = 0 over ℝ | 0 ≤ 0·3; 1 ≤ 0 false; a real point forces u = v = w = 0, so 0 places and 0 evaluations | Checks hold, the negative control included | none |
| 20.5 | unit ink; a corner section | σ^*m_(b,j) = t_g·δ_ij, read through the trivialisation as δ_ij; without it the marks are sections of L_g, not of O | (a)–(c) hold | none |
| 21.1 | x = v, δ = t^N; x = 0, δ = t; rescaling a = 2 | k[t, v, u]/(t^N u − v) = k[t, u]; k[t, u]/(tu) against the blow-up k[t]; (2t)·(u/2) = t·u | universal property is the intended one; (c) has the right direction | none |
| 21.2 and addition 5.14 | I = (t, v) in k[t, v]; x = 0 | I^n/I^(n+1) free of rank n + 1 over O/I = k, flat over A/δ = k; so every I^n is flat over k[t] and so is the colimit k[t, u]. x = 0: u is killed by t, not flat | flatness route holds without a noetherian hypothesis; regularity of x is needed | none |
| 22.1 | 𝔸¹ with S = 𝔸¹: the origin; {0, 1}; n = p | H⁰: Λ → Λ bijective, H^q = 0 for q > 0; Λ → Λ² not onto for n > 1; H¹(𝔸¹; ℤ/p) ∋ class of t ≠ 0 against 0 | Checks hold | C03 on the citation of (b) |
| 22.4, headline depth | x = v, g = t on B × 𝔸¹_v | A_α/(x) = O(U) with no variables: H + J = (1), h = 0, N₀ = 2·0 + 1 = 1, so deep at every N ≥ 1, as the Check says; supported groups: H²_{t=0}(𝔸²) = H¹(𝔾_m × 𝔸¹) = Λ(−1) = H¹(𝔾_m) = H²_0(𝔸¹), others 0 | N₀ is fixed before C, r, δ and n; statement and Check agree | none |
| 23.1 | z² = xy − b·w², char ≠ 2 | gradient (2z, −y, −x) vanishes at z = x = y = 0 on the fibre b = 0; branch conic smooth for b ≠ 0 | (c) needs the smooth fibre | none |
| 23.3 / 23.4 | degenerate case; e = 3, N·deg Λ_g = 4, μ = 2 | F = {a}, g = (O(a), σ_a), κ = N, μ = N, deg Δ = N − N = 0 ≤ N·1; generic: deg Δ = 3·4 − 2 = 10 ≤ 12 | clipping sign and bound correct; R and κ precede n | none |
| 24.1 | identity data; L = H_x | m = 0, c = 1, κ = 0, U.X × 𝔸¹ smooth of relative dimension 2; deg H_x on D_S = d ≥ 2 > 0, so not trivial on D_S | Checks hold | none |
| 24.2 | n = 5, u = 2; n = 1; m = 0 | u⁻¹ = 3, c₁^(ζ∘2)(L^r) = 3r·c₁^ζ(L) = c₁^ζ(L^(3r)); gcd(0, 1) = 1, gcd(0, 5) = 5; empty product gives c·π(α) = 0 | independence of the root datum holds | none |
| 25.1, headline | p = 2, e = 1; p = 3, e = 2; t = 0 | d = 3; d = 10; ℓ⁰ = 1, both clauses about the zero group, the transport clause still asking for a travel | d ≥ 2; one datum for all t | none |
| Conventions (i), Checks | n = 3, u = 2; n = 5, u = 2; pairs of ℙ¹ | 2⁻¹ = 2 in ℤ/3; 2⁻¹ = 3 ≠ 2 in ℤ/5; {0} ⊂ {0, ∞} but not conversely | Checks hold | none |
| F.2.8 (addition) | nodal cubic; Z = ∅; closed immersion of the origin in 𝔸¹ | coker((a, b) ↦ (a − b, a − b)) on Λ² is Λ = H¹(Y); Z = ∅ is topological invariance; control: K → i_*i^*K has stalks Λ and 0 at 1 | statement and Checks hold | none |
| A1.17 (addition) | ℤ[X]/(X² − 7), p = 14; p = 2; p = 1 | X·2X − 2(X² − 7) = 14, so h = 1; modulo 7, H + J = (X), a proper ideal, and 2 is a unit; (V, V) henselian forces V = 0 | (a) and Checks hold | none |
| Needs lines changed by the repair | the 18 lines of 20.5, 21.1, 21.3, 21.4, 22.3, 23.1, 23.2, 25.1 | this roadmap's ids run 17.1–25.1, the cited ones 1.1–4.3: none can be read as its own; each resolves at the Part II head (table below) | edges are Part II's | none |

### Source sample

OAI26lib is cited by file and declaration at commit 25d68c0; it has no printed pages. Read at the locator:

| target | locator read | comparison |
|---|---|---|
| 17.1 | SurfaceTate/Transport.lean, `Cover` | integral, smooth of relative dimension 1, dimension 1, projective; f finite, surjective, flat, étale over U; W open, the mark a k-point of W over φ, W = f⁻¹U ∪ {mark}. As stated. |
| 17.2 | same file, `Cover.Extends`; Deep/Et/SchPair.lean, `SchPair` | quantified over all cartesian squares with the preimage boundaries; surjectivity of the pullback in degree 2. As stated, with (a) for the quantification. |
| 17.5 | SurfaceTate/TransportDescent.lean, `remove`, `vanish` | positive characteristic and a resolution class in the source; the README says so and states the general case with its own route. |
| 17.6 | SurfaceTate/Puncture.lean, `extend`; Split.lean | irreducible smooth S over algebraically closed k, a closed point, a sheaf split off the point: every germ extends. As stated. |
| 19.2 | SurfaceTate/TransportProof.lean, `one`, `lisse`, `transport`; Edge.lean (`edge_surj`, `Family.germ_exists`); Finiteness.lean (`Finiteness`), Deep/PBC/Spec.lean (`EtProperBaseChange`), Deep/ProjectiveLine/SmoothSpec.lean (`SmoothGeneric`) | the declarations exist; the formal clause is `Transport.lift` at ℓ^t, which 19.1 carries, and 19.2 is labelled an added general form. |
| 20.2 | SurfaceDeformation/Dilation.lean, `Dilation`; IntersectionTheory/Defs.lean, `degree` | base curve, Δ with section δ, 0 ≤ deg Δ, an ample line bundle on X, flag over π in degree d, H/H_x = π^*Δ. As stated. |
| 20.3 | same file, `Dilation.Eval` | k-point, line of degree 1 with regular section cutting it out, fibre square, flag, jets with flag, δ = 1, cut out by the j-th power, compatibility, closed fibre. As stated. |
| 20.4 | same file, `Dilation.Travel` | path of A, φ, 0 < e, e evaluations at injective points, deg Δ ≤ c·e. As stated. |
| 20.5 | SurfaceDeformation/Family.lean, `Family.Painted`, `Painted.pull`, `Painted.unique` | line bundles, three sections and marks pulled back; pullback and uniqueness. As stated, the good-locus trivialisation spelled out. |
| 21.1 | SurfaceDeformation/Sprout.lean, `Sprout` | square, x = δ·y, uniqueness and lifting over all test schemes. As stated. |
| 22.1 | SurfaceDeformation/Echo.lean, `Echo`, `open_iff`, `excise_iff`; EchoGlue.lean, `On.sup`, `On.echo` | a quasi-isomorphism of supported complexes; open and étale excision; gluing over opens. As stated. |
| 23.1 | SurfaceDeformation/Dock.lean, `Dock`; Fair.lean, `Fair`, `Family.Dock.fair` | place in the good locus of the ink, painted flag, fibre square; fairness near a dock. As stated. |
| 23.3 | SurfaceDeformation/Travel.lean, `travel`, `PassageResult`; Passage.lean, Clip.lean, TravelEval.lean, JetShift.lean, Embark.lean | algebraically closed and algebraic over a finite field, S.X and D_S smooth, two docks at distinct places, ℓ ≠ 0: a path and a cost, then for all t. As stated. |
| 24.1 | SurfaceDeformation/Shape.lean, `DeformationData` | A, ν with flag and bijective on local rings at the marks, S smooth with smooth D, a path smooth of relative dimension 2, lines trivial on D_S, positive scalar, cost. As stated. |
| 25.1 | SurfaceDeformation/Bridge.lean, `GeometricDeformation.move`; Main.lean, `deformation` | characteristic p, Y projective smooth integral of dimension 2; ∃ d, U, f, an isomorphism over a nonempty open, both smooth; ∀ ℓ ≠ p ∃ data ∀ t. As stated; the instance assembles position, projected sheet, endpoint, pencil. |

Also read: `Transport.descend` and `Transport.lift` (18.1, 19.1: every hypothesis matches), `DeformationData.Sufficient` in Spec.lean (24.2: both clauses match, the digits in `Fin n`, r coprime to n). OAI26TCD: Proposition 8.3 (p. 41), Lemma 8.5 (p. 44), Lemmas 9.1 (p. 45) and 9.2 (p. 47), §9.4 (p. 47), Definition 10.1 (p. 48), Definition 10.2 and Lemma 10.3 (p. 49), Remark 10.4, Lemma 10.5 and Definition 10.6 (p. 50), Propositions 10.7–10.8 (p. 51): each number is on the page given. MRR20: Definition 2.1 (p. 3), Lemma 2.5 (p. 4), Propositions 2.6 (p. 5), 2.9 (p. 6), 2.16 (p. 11): as given. StacksEtale: Lemmas 0EW5 and 0EW3 are the blow-up square for a centre of finite type and its long exact sequence, as the addition says.

### Library declarations opened at the pins

Mathlib: `AlgebraicGeometry.IsFinite` (`Mathlib/AlgebraicGeometry/Morphisms/Finite.lean`), `AlgebraicGeometry.Flat` (`Morphisms/Flat.lean`), `AlgebraicGeometry.Etale` (`Morphisms/Etale.lean`), `AlgebraicGeometry.IsProper` (`Morphisms/Proper.lean`), `AlgebraicGeometry.IsAffineHom` (`Morphisms/Affine.lean`), `AlgebraicGeometry.SmoothOfRelativeDimension` and `AlgebraicGeometry.Scheme.Hom.smoothLocus` (`Morphisms/Smooth.lean`; the latter needs `LocallyOfFinitePresentation`, as the README says), `AlgebraicGeometry.UniversallyInjective`, `AlgebraicGeometry.UniversallyClosed`, `AlgebraicGeometry.Scheme.smallEtaleTopology` (`Mathlib/AlgebraicGeometry/Sites/Etale.lean`), `CategoryTheory.Sheaf.H` (`Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean`), `Algebra.IsSmoothAt.of_formallySmooth_fiber` (`Mathlib/RingTheory/Smooth/Fiber.lean`: finite presentation and a formally smooth whole fibre, as used in 23.1(c)), `Algebra.FormallySmooth.iff_split_injection` (`Mathlib/RingTheory/Smooth/Basic.lean`), `Algebra.smoothLocus` (`Mathlib/RingTheory/Smooth/Locus.lean`), `HenselianRing` (`Mathlib/RingTheory/Henselian.lean`). Tau Ceti: `AlgebraicGeometry.Scheme.Hom.smallEtaleExtensionByZero` (`TauCeti/AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean`), `CategoryTheory.Sheaf.relativeH'` (`TauCeti/CategoryTheory/Sites/SheafCohomology/Relative.lean`), `TauCeti.AlgebraicGeometry.InvertibleSheaf` (`TauCeti/AlgebraicGeometry/LineBundle/Basic.lean`), `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple` (`LineBundle/Ample.lean`), `TauCeti.AlgebraicGeometry.totalSpace` (`VectorBundle/Geometric/Basic.lean`), `TauCeti.AlgebraicGeometry.totalSpaceHomEquiv` (`VectorBundle/TotalSpace.lean`), `Ideal.affineBlowup` (`TauCeti/RingTheory/Ideal/AffineBlowup/Basic.lean`), `Ideal.adjoinRootEquivAffineBlowup` and `Ideal.affineBlowupQuotEquivPolynomial` (`AffineBlowup/RegularPair.lean`, both for a weakly regular pair), `RingTheory.Sequence.IsWeaklyRegular.associatedGradedEquiv` (`TauCeti/RingTheory/Regular/AssociatedGraded.lean`). All 26 exist under the names written.

What the pins lack, as Conventions (vii) and the module docstring say: `ExtensionByZero.lean` has the adjunction j_! ⊣ j^*, exactness, stalks, j^*j_! ≅ id and the vanishing of the pullback of j_!F off the image of j, but no isomorphism f⁻¹j_! ≅ j′_!f′⁻¹ along a morphism of schemes; `relativeH'.map` is a map within one site. No file of the pinned Tau Ceti declares a flag, a panel or a Kummer class on the small étale site. So none of the four headlines is statable, and none is forced through a stand-in.

### Suppliers of the sections the repair changed, and of the additions

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §1.2 | pull request 7915 at ebd44f1, `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/README.md`, `### 1.2 Sheets and the flag of a cover` | yes | clause (a), over every base scheme: π∘p proper, flat, of finite presentation; the flag lies over π∘p in degree d; D_X → S × ℙ¹ a cover of degree d |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §3.1 | same file, `### 3.1 Gauges, families and contained sheets` | yes | families with ink, marks in the ink's line bundle and corner sections with τ^*m = t_g·δ (c); panel flags (e)(i)–(iii) |
| 20.5 | RankGapsOnThickCrosses §§1.1 and 1.2 | pull request 7685 at 0eaa575, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, `### 1.1 Flags`, `### 1.2 Flags over a base, split flags and panels` | yes | marks are sections of H ⊗ H_x⁻¹ over the open where y + w generates; split: σ^*m_(b,j) = δ_ij |
| 21.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | as above | yes | (a): a gauge is a line bundle with a section; good locus where it generates |
| 21.1 | SchemeAndStackFoundations Layer 5 (its section on dilatations) | this package, `additions/dilatations-of-a-section.md`, `### 5.14`; Layer 5 on main ends at 5.13 | yes | the universal property, uniqueness, restriction to opens and rescaling: its (a), (b) |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1 | as above | yes | families over a base curve (3.1(b), (c)); the flag over the base (1.2(a)) |
| 21.3 | RankGapsOnThickCrosses §1.2 | as above | yes | "lies over π in degree d": d ≥ 2, π flat, quasi-compact, locally of finite type, separated, x regular, D → S × ℙ¹ finite flat of rank d |
| 21.3 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | main, `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometryPartII/README.md`, line 35 | yes | on a regular integral proper curve the degree is that of the divisor of a nonzero rational section, so ≥ 0 for a bundle with a nonzero section |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1 | as above | yes | as for 21.3 |
| 21.4 | RankGapsOnThickCrosses §§1.1 and 1.2 | as above | yes | the four conditions of "over π in degree d" are the ones 21.4 verifies |
| 21.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | as above | yes | as for 21.3 |
| 22.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | as above | yes | base curves (b) and gauges (a) |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1 | as above | yes | attached and contained sheets (d), the panel flag (e)(i); properness and flatness (1.2(a)) |
| 23.1 | RankGapsOnThickCrosses §1.2 | as above | yes | panels: projective, H ample, X and D integral, dimensions 2 and 1 |
| 23.2 | TwistedBundlesAndHermitianPencilsPartII §3.1 | as above | yes | (e)(iii): base change over the good locus of the ink is proper with a split flag of degree d |
| 23.2 | RankGapsOnThickCrosses §1.2 | as above | yes | split flags |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.1 | same file, `### 1.1 Covers, books and spectral covers` | yes | spectral covers of a book, used through 2.3 and 3.2 |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.2 | `### 2.2 The projection and the positioning` | yes | (d): for every integer p ≥ 2 some e > 0, a sheet of degree p^e + 1, f an isomorphism over a nonempty open, X_U and D_U smooth |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.3 | `### 2.3 The projected sheet` | yes | a spectral sheet A with the corner values of U and ν, an isomorphism over p_A⁻¹(V) for an open V ∋ c_b |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.2 | `### 3.2 The pencil` | yes | (d): two spectral sheets of degree d lie in one family over ℙ¹_k at places φ ≠ ψ |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §4.3 | `### 4.3 The digit lemma, the lattice and the endpoint specification` | yes | (b) the lattice, with r ≥ 0 prime to ℓ^t and digits below ℓ^t; (d), (e) a spectral sheet of degree p^e + 1, smooth with smooth D, with the lattice at every ℓ ≠ p |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §§1.2 and 3.1 | as above | yes | (e)(ii): U attached through i∘ν with the pulled-back panel flag |
| 25.1 | RankGapsOnThickCrosses §1.2 | as above | yes | marked points are k-points of D |
| F.2.8 (addition) | EtaleCohomologyFoundations §§0.7, F.0.4 and F.2.1 | main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, lines 724, 423 and 858 | yes | supports and triangles for any coefficient ring; étale topological invariance; proper base change for torsion D⁺ with the stalk form |
| A1.17 (addition) | AdicEtaleGeometry A1.0.4 | main, `TauCetiRoadmap/AdicEtaleGeometry/README.md`, line 1547; the clause on henselian pairs at line 1648 | yes | (R, tI) henselian, R neither noetherian nor complete, t^h ∈ H + p_a, n > 2h, solution b with b − a ∈ t^(n−h)I; I = R gives the form used |
| 17.2 | TwistedBundlesAndHermitianPencils §4.3 | pull request 7673 at 2c3f882, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, §4.3 | yes | pairs, relative groups, maps of pairs and the long exact sequence, for any m ≥ 1 |
| 17.4 | EtaleCohomologyFoundations Layer EC.4 (its section on proper excision) | this package, `additions/proper-excision.md`, §F.2.8; Layer EC.4 on main (line 856) has no such unit | yes | the homotopy cartesian square and the long exact sequence for K in D⁺ of torsion sheaves, used with K = ℤ/n; no noetherian hypothesis, as 17.4 needs |
| 17.4 | EtaleCohomologyFoundations §F.3 | main at b8a3ebf, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 1059 | yes | vanishing of torsion cohomology above the dimension for an affine scheme of finite type over a separably closed field, and finiteness there |
| 17.5 | SchemeAndStackFoundations §4.13 | main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 8027 | yes | the normalisation of a curve is regular (resolution of curves) |
| 17.5 | EtaleCohomologyFoundations §F.0.4 | main, line 423 | yes | a universal homeomorphism induces an equivalence of small étale sites, so cohomology does not see the reduction |
| 17.5 | TwistedBundlesAndHermitianPencils §4.4 | pull request 7673 at 2c3f882, §4.4 | yes | curve-zero classes, defined for any m ≥ 1 |
| 18.2 | TwistedBundlesAndHermitianPencils §§4.3 and 4.4 | as above | yes | relative groups of a pair and curve-zero classes |
| 18.2 | EtaleCohomologyFoundations Layer EC.4 (its section on proper excision) | this package, §F.2.8, as for 17.4 | yes | the long exact sequence, natural in the square |
| 19.2 | TwistedBundlesAndHermitianPencils §4.3 | as above | yes | pairs and the long exact sequence |
| 19.2 | EtaleCohomologyFoundations §§0.7, F.0.2, F.2.1, F.2.3 and F.3 | main, lines 724, 268, 858, 899 and 1059 | yes | supports and Mayer–Vietoris for any coefficient ring; finite lisse sheaves as finite continuous π₁-modules; proper base change for torsion; cospecialisation and acyclicity for smooth morphisms; affine vanishing, with H² = 0 for a finite lisse sheaf on a smooth affine curve |
| 19.2 | EtaleDualityAndPerverseSheaves §4.1 | main, `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md`, line 3697 | yes | vanishing on affine schemes of finite type over a separably closed field, n invertible, and weak Lefschetz for complexes |
| 19.2 | SchemeAndStackFoundations §§2.2, 2.11 and 4.13 | main, lines 4740, 5389 and 8027 | yes | the Leray spectral sequence of a morphism of sites; exactness of pushforward along a finite morphism; normalisation of curves |
| 19.2 | RankGapsOnThickCrosses Conventions (iii) | pull request 7685 at 0eaa575, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, Conventions | yes | the exactness and base-change package for integral direct images |
| 20.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | as for 20.5 | yes | flags and their marks; panels and marked points |
| 20.2 | RankGapsOnThickCrosses §§1.1 and 1.2 | as for 20.5 | yes | flags, their pullback, and flags over a base in degree d |
| 20.2 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | as for 21.3 | yes | the degree of a line bundle on a proper curve, additive and multiplied by the degree under finite pullback |
| 21.2 | SchemeAndStackFoundations Layer 5 (its section on dilatations) | this package, §5.14, as for 21.1 | yes | existence as {x = δ·u} in the total space, the good locus, the zero scheme, the local form for a regular pair and flatness: its (c)–(e) |
| 22.1 | EtaleCohomologyFoundations §0.7 | main, line 724 | yes | cohomology with supports in a closed subscheme and its triangle, any scheme and any coefficient ring |
| 22.1 | PurityForFlatCohomology §0.2 | main, `TauCetiRoadmap/PurityForFlatCohomology/README.md`, line 907 | yes | excision along an étale map that is an isomorphism over the support, for fppf cohomology, with the comparison for a smooth group scheme that gives the étale form for ℤ/n (C03) |
| 22.2 | TwistedBundlesAndHermitianPencils §4.3 | as above | yes | relative groups of a pair |
| 22.2 | EtaleCohomologyFoundations §0.7 | as for 22.1 | yes | supports and their triangle |
| 22.2 | SchemeAndStackFoundations §2.11 | main, line 5389 | yes | exactness of finite pushforward, for the relative cochains of a pair |
| 22.2 | RankGapsOnThickCrosses Conventions (iii) | as for 19.2 | yes | base change for integral direct images |
| 22.4 | AdicEtaleGeometry §A1.0.4 | main, `TauCetiRoadmap/AdicEtaleGeometry/README.md`, line 1547, the clause on henselian pairs at line 1648 | yes | approximate solutions over a henselian pair (V, tV), t a nonzerodivisor |
| 22.4 | AdicEtaleGeometry Layer A1 (its section on uniform approximation over a base) | this package, `additions/uniform-approximation-over-a-base.md`, §A1.17; Layer A1 on main ends at A1.16 (line 5514) | yes | p^h ∈ H + J and approximation modulo p^(n−h) for n > 2h, h depending only on the presentation |
| 22.4 | SchemeAndStackFoundations §§0.12, 0.13 and 0.14 | main, lines 1292, 1393 and 1445 | yes | the henselisation of a pair as a filtered colimit of étale neighbourhoods, its flatness, henselian pairs |
| 22.4 | SchemeAndStackFoundations Layer 5 (its section on dilatations) | this package, §5.14 | yes | the local form Spec O[x/δ] and flatness over T |
| 22.4 | LefschetzPencilsAndVanishingCycles §2.5 | main, `TauCetiRoadmap/LefschetzPencilsAndVanishingCycles/README.md`, line 1864 | yes | homotopy invariance for torsion coefficients prime to the characteristic over an algebraically closed field, the case 22.4 uses |
| 22.4 | AdicSpacesPartIII §R2.1 | main, `TauCetiRoadmap/AdicSpacesPartIII/README.md`, line 3256, the criterion at line 3466 | yes | M flat over A when every M/IⁿM is flat over A/Iⁿ, in the noetherian setting of that unit |
| 22.4 | EtaleCohomologyFoundations §0.7 | as for 22.1 | yes | supports and excision triangles |
| 22.4 | PurityForFlatCohomology §0.2 | as for 22.1 | yes | étale excision, step (6) (C03) |
| 22.4 | RankGapsOnThickCrosses Conventions (iii) | as for 19.2 | yes | base change for integral direct images |
| 23.4 | RankGapsOnThickCrosses §1.2 | as for 20.5 | yes | flags over a base in degree d, split flags, panels |
| 23.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | as for 21.3 | yes | degrees of line bundles on proper curves, nonnegative with a nonzero section |
| 24.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | as for 20.5 | yes | flags, marks and panels |
| 24.2 | TwistedBundlesAndHermitianPencils §§1.1, 4.3 and 4.4 | pull request 7673 at 2c3f882, §§1.1, 4.3 and 4.4 | yes | the Kummer class c₁; pairs; curve-zero classes for any m ≥ 1 |

The other supplier sections, unchanged since the previous round, were opened again on main at b8a3ebf: EtaleCohomologyFoundations §§F.0.2, F.2.3, F.3, F.7 (lines 268, 899, 1059, 2075); SchemeAndStackFoundations §§0.12–0.14, 2.2, 2.11, 4.13, 5.5 (lines 1292, 1393, 1445, 4740, 5389, 8027, 9358); EtaleDualityAndPerverseSheaves §4.1 (line 3697); LefschetzPencilsAndVanishingCycles §2.5 (line 1864); PurityForFlatCohomology §0.2 (line 907; C03); AdicSpacesPartIII §R2.1 (line 3256, the criterion at 3466); PerfectoidQuotientsPartII §Q7.5 (line 815). TwistedBundlesAndHermitianPencils at 2c3f882: Conventions (i)–(iii), (v), (vi), §§1.1, 4.3, 4.4, 4.5 state what Conventions (i), 18.1–18.2 and 24.2 take from them (curves and "vanishes on curves" in (ii); root data as isomorphisms ℤ/n → μ_n in (iii); curve-zero in 4.4 for any m ≥ 1). RankGapsOnThickCrosses at 0eaa575: Conventions (ii)–(iii) and §1.4 are there.

### The additions

Each of the three units is at the end of the layer the plan names, in the form of that layer's last unit (a `###` heading; a bold label under it for EtaleCohomologyFoundations and AdicEtaleGeometry), carries a Needs line and no record line, states no gap, and cites sources only by locators this README gives (Stacks 0EW5, 0EW3; MRR20; [Elkik] §0.2, p. 555). None is stated elsewhere: SchemeAndStackFoundations on main does not contain the word "dilatation"; proper excision for torsion étale sheaves is in no roadmap on main (MotivesAndAlgebraicCycles has abstract blow-up triangles for motives, CrystallineCohomologyPartII §1.4 for Witt vector cohomology); AdicEtaleGeometry A1.0.4 has the approximation over a henselian pair but not the power p^h ∈ H + J of a presentation over a base. Their mathematics is in the table above; the flatness route of 5.14(e) and the two cases of the stalk argument of F.2.8 were checked step by step.

### Checks run

Elaboration of `packages/TwistedBundlesAndHermitianPencilsPartIII/Suggested.lean` with `lake env lean` from the content checkout: exit 0, no output, no warning; both imports had object files. The file has no declaration, no `sorry`, no `set_option`; the signature comparison and the one-tactic probe have nothing to act on. `metadata.toml`: `topic = "math.AG"`, `core = true`.

```text
depcheck: 85 roadmaps, 345 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); RankGapsOnThickCrosses (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartII (#7915 at ebd44f1)
sections: 0 finding(s) against b8a3ebfa2145 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or moved line. The merge order lists TwistedBundlesAndHermitianPencils, its Part II and RankGapsOnThickCrosses before this roadmap; every other supplier is on main. DivisorClassesOnSurfacesOverFiniteFields is named, not consumed.

No machine path, pull-request number, HTML comment or LaTeX delimiter in the README, the Lean file, the manifest or the additions. The manifest records all five cited works, one key each; it is unchanged by this review.

Overlap check: read TwistedBundlesAndHermitianPencils, TwistedBundlesAndHermitianPencilsPartII, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, DivisorClassesOnSurfacesOverFiniteFields, EtaleDualityAndPerverseSheavesPartII, DeligneWeightsAndPurityPartII, CrystallineCohomologyPartII; nothing shared. Pairs, relative classes, curve-zero classes and the exclusion statement are the first's; sheets, gauges, families, the pencil and the endpoint the second's, whose Scope hands "the transport of relative classes, dilatations and the geometric deformation statement" to this roadmap; flags and panels the third's.

Downstream use: geometric deformation statement (25.1; from the Summary and the consumer TwistedBundlesAndHermitianPencils §4.5), 7 clauses: k algebraically closed and algebraic over a finite field, Y a smooth projective integral surface → 25.1; a panel U with U.X and D_U smooth → TwistedBundlesAndHermitianPencilsPartII §§2.2(d), 3.1(e)(i)–(ii); f an isomorphism over a nonempty open → Part II §2.2(d); deformation data → 24.1; lattice clause → 24.2 and Part II §4.3(b), (d), (e); transport clause → 18.1, 23.3, 24.2; one datum for all t → 23.4 steps (1)–(4). The exclusion statement asks for an integral surface X, g an isomorphism over an open and a curve D ⊂ X: U.X, f and D_U supply each.

Downstream use: descent (18.2), 6 clauses: k algebraically closed → 18.2; pairs and relative groups → TwistedBundlesAndHermitianPencils §4.3; f finite with f⁻¹(∂Q) = ∂P → 18.2; an isomorphism over an open meeting f(∂P) → 18.2; curve-zero → TwistedBundlesAndHermitianPencils §4.4; v = f^*u → 17.4, 17.5 and EtaleCohomologyFoundations §F.2.8.

Downstream use: travel (23.4), 6 clauses: panels with docks at a ≠ b → 23.1; S.X and D_S smooth → 23.1(c); a path smooth of relative dimension 2 → 23.2; a dilated family and a travel → 20.2–20.4, 21.4; deg Δ ≤ κ·e → 23.4 step (6) and AlgebraicModuliForArithmeticGeometryPartII §0.1; ι_φ^* onto at every invertible n → 19.2, 22.2, 22.4.

In Lean: none of the three is written, for the reason checked above (no pullback of relative classes at the pins); the module docstring names what each lacks, and it is right about the pins as they are.

Headline theorems (from the Summary): descent (18.2), extension (19.2), depth (22.4), the geometric deformation statement (25.1). Each is named in the module docstring as not statable, with the missing carrier; the travel statement is named there as well. No padding: the file has no declaration.

Filed text, board issue 40712, section by section: §17 → 17.1–17.3, same; §18 → 18.1 with its Steps A and B as 17.4 and 17.5 and the general form 18.2 beside it, status as filed; its addition → EtaleCohomologyFoundations §F.2.8; §19 → 19.1 (status T2, proved in the collection's Lean development) with the route in 19.2; §20 → 20.1–20.4, and the painted flags of its Conventions (iii) → 20.5; §21 → 21.1–21.4, its addition → SchemeAndStackFoundations §5.14; §22 → 22.1–22.4, its addition → AdicEtaleGeometry §A1.17; §23 → 23.1–23.3 with 23.4 beside it; §24 → 24.1–24.2; §25 → 25.1, d not fixed and d = p^e + 1 from the route, as filed; §26 and the two closing paragraphs → Scope and ownership, all nine comparisons. The filed citations of Parts I and II and of RankGapsOnThickCrosses follow those texts to the ids they have now; the filed citations of DivisorClassesOnSurfacesOverFiniteFields have not followed it (C01, a pointer, not a statement).

Filed text: 10 sections compared; departures: none

## Not verifiable

- OAI26lib was read as text, not built; "proved in the collection's Lean development" is carried as filed and means a declaration with a closed term at the locator, which I saw for `travel`, `deformation`, `descend`, `transport` and `Dock.fair`.
- Deep/ProjectiveLine/Induction.lean (a second locator for the proper-excision class in 18.2) was not opened; the class itself, `EtExcision`, was read in Deep/PBC/ExcSpec.lean.
- The numbering of the published version of MRR20 (Algebr. Geom. 2023) was not compared with arXiv v4, which is the version the README says it read.
- TwistedBundlesAndHermitianPencilsPartII §1.1 was checked by its heading and by the clauses of it that §§2.3 and 3.2 use, not read in full.

Automatic checks set aside as false positives: the two citations reported as found nowhere, EtaleCohomologyFoundations §F.2.8 and AdicEtaleGeometry §A1.17, are sections this package adds (`additions/proper-excision.md`, `additions/uniform-approximation-over-a-base.md`); and the report that only an open revision defines SchemeAndStackFoundations §5.14 does not apply, since this package supplies its own 5.14 on another subject (C02).

## Source issues

- none

## For the human reviewers

- Licence: `sources.toml` records OAI26TCD and OAI26lib (github.com/openai/math at 25d68c0) as `author-page`; the filed text reports an Apache-2.0 LICENSE with its copyright placeholder unfilled. `Suggested.lean` declares nothing, so no declaration is adapted from that library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3fc6a2fe74a4fd34794d867a7bea470c63e757f9", "job": "REV-PKG-TwistedBundlesAndHermitianPencilsPartIII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->

<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41865#issuecomment-7925143654 -->
Review (codex) of f142bf9

Verdict: needs_changes

**Source independence:** 20 passages compared with 3 sources (OAI26lib, OAI26TCD and StacksEtale), including the 15 sampled targets and five further definition/proof passages; no copied expressive passage identified. OAI26lib accounts for all 30 target Locator blocks. Its sampled module dependency structure and the manuscript's contents were compared: the three layers group mathematical inputs needed by transport, depth and deformation, rather than a run of manuscript chapters. Layer 3 uses Layers 1–2 through 23.4; Layer 2's definitions support depth independently of most of Layer 1. A comprehensive repository-wide source arrangement audit was not performed.

**Research link:** The targets implement the geometric-deformation input of OpenAI's 2026 Tate-divisor/function-field BSD development, as seen directly in Main.lean and Bridge.lean and the README's consumer description. Proper excision and dilatation comparisons connect this route to étale cohomology and Néron blowups; this statement is based on the opened source text, not on independent refereeing of the release.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's unrefereed status. Bridge.lean and Main.lean carry the geometric headline; the sampled modules carry its central notions. The field is algebraic geometry and arithmetic, with explicit étale-cohomology suppliers and native scheme carriers at the pins. Independent importance or refereeing of the release is not inferred.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The negative controls require n > 1, and the elliptic-curve control also requires invertible coefficients in the plan.

   An implementer following these Checks at the permitted level n = 1 obtains the opposite answer. In `packages/TwistedBundlesAndHermitianPencilsPartIII/design/README.md`, the elliptic-curve Check of 17.4, lines 273–276, says that 0 does not map onto (ℤ/n)²; the nodal-cubic Check of 17.5, lines 300–303, calls the loop class nonzero; and the two-point Check of 22.1, lines 776–777, says the two points do not echo the affine line. At n = 1 these are respectively the surjection 0 → 0, the zero element of the zero group, and an isomorphism 0 → 0 in every degree. All three are counterexamples to the sentences as quantified, rather than defects in the main theorems.

   Add n > 1 to these negative controls and synchronize their entries in `design/plan.json`. In the plan's 17.4 elliptic-curve test also retain the README's invertibility condition: at n = p in characteristic p, H¹ of an elliptic curve has ℤ/p-dimension its p-rank, 0 or 1, not 2. The README itself gives those two values in 19.2, lines 462–465. With n = 2 over an algebraically closed characteristic-zero field, the corrected negative controls give 0 → (ℤ/2)², a nonzero loop in ℤ/2, and the nonsurjective diagonal ℤ/2 → (ℤ/2)², as intended.

2. **F02** (P1) The geometric deformation route consumes sections that Part II has not yet supplied.

   The headline cannot presently be implemented against the named suppliers. The contract in `packages/TwistedBundlesAndHermitianPencilsPartIII/design/README.md`, lines 1421–1435, explicitly cites the section ids of Part II's triage and postpones their fixation to its design. Section 25.1, lines 1195–1218, needs positioning, the projected sheet, the endpoint lattice and the pencil at §§2.2, 2.3, 4.3 and 3.2. These are not sections of an available Part II README. The available `packages/TwistedBundlesAndHermitianPencilsPartII/target.md`, lines 114–133, contains a proposed numbering table, not a supplier design. Its package has no design README or accepted package README, and the roadmap lookup does not resolve it on main or at an open roadmap head. This is not a claim that Part II exists nowhere: its filed text and target exist, but the contract being consumed does not.

   Finish the Part II supplier design with those statements and then resolve every citation against its actual sections before accepting this design. Preserve the single owner in Part II; do not duplicate its theory here or make this acceptance conditional. By contrast, RankGapsOnThickCrosses has a readable design with §§0.2, 1.1 and 1.2, so the similarly worded resolver messages for that roadmap do not establish this defect.

3. **F03** (P2) Three foundational inputs are still scheduled as gaps instead of cited as supplied sections.

   The routes cannot be scheduled from their prerequisites as written. The prerequisites of 17.4 and 18.2 in `packages/TwistedBundlesAndHermitianPencilsPartIII/design/plan.json` contain `gap:proper-excision`; those of 21.1, 21.2 and 22.4 contain `gap:dilatations-of-a-section`; and 22.4 contains `gap:uniform-approximation-over-a-base`. The README's ownership paragraph, lines 1312–1320, calls these planned additions, and its Needs lines still cite entire layers. The full mathematical formulations under Exact supplier contracts are useful, but they have not become the referenced numbered supplier units. No `additions.json` or addition unit files accompany this design. On main, the suppliers do not contain the claimed new §§F.2.8, 5.15 and A1.17.

   Materialize each statement as an addition at the end of its designated supplier layer, with its prerequisites, or as an owned section here where the supplier-addition rules require that placement. Replace gap prerequisites and whole-layer proxies with the resulting section citations. Proper excision belongs in EtaleCohomologyFoundations EC.4, the general representability result in SchemeAndStackFoundations Layer 5, and uniform approximation in AdicEtaleGeometry A1. Choose ids against main when writing them: SchemeAndStackFoundations currently ends this layer at 5.13 and contains no reservation of 5.14; another proposed addition alone does not reserve that number. The second addition to merge renumbers its unit and citations. The formulations can be retained; this finding asks for owned, addressable units, not a new proof strategy.

4. **F04** (P2) The formal locator does not prove 17.5 in the characteristic-zero generality claimed by its status.

   The words “proved in the collection's Lean development” at `packages/TwistedBundlesAndHermitianPencilsPartIII/design/README.md`, lines 308–309, certify more than the cited declaration. Section 17.5 allows every algebraically closed field. At OAI26lib, `SurfaceTate/TransportDescent.lean`, declaration `vanish` (source lines 200–205; extraction lines 204–209), the signature explicitly requires `0 < ringChar k` and the resolution class. Its `remove` input also requires positive characteristic. Taking k = ℂ gives ringChar k = 0, so that binder asks for 0 < 0; the cited theorem is unavailable on this instance. This does not refute the README's normalization proof of the general result.

   Keep the general theorem and its route, but distinguish that added general form from the positive-characteristic result proved at the formal locator, just as 18.2 and 19.2 already do. The filed §17 contains definitions, not this additional theorem, so this correction does not weaken any filed status. Do not remove the general theorem or impose a finite-field restriction merely to match the source.

5. **F05** (P2) The filed citation of the resolution statement has been redirected without preserving its exact identity.

   The design loses part of the filed supplier record. In the filed text, board issue 40712, Owned elsewhere, Conventions (iv), and §19 Needs explicitly cite DivisorClassesOnSurfacesOverFiniteFields §5(b), the resolution statement (R₀), in addition to SchemeAndStackFoundations §4.13. In `packages/TwistedBundlesAndHermitianPencilsPartIII/design/README.md`, lines 1328–1333, the former becomes an unnamed section of that roadmap and the text says the fact is cited instead at SchemeAndStackFoundations. The author’s design report, its Filed text row for Owned elsewhere and §19 Needs, explicitly records this citation as NOT CARRIED because the later roadmap lacks that id. That is a disclosed departure, but it is not a correction authorized by an earlier finding; this is round 1.

   Preserve the exact filed citation and its identity in the provenance/comparison text, distinguishing it from the earlier supplier's curve-normalization theorem actually used by the independent route. Keep the executable Needs edge to SchemeAndStackFoundations §4.13; do not introduce an upward dependency on the later resolution roadmap. Resolve the disclosed departure against the filed supplier attribution; the design report’s NOT CARRIED row alone does not authorize replacing it. The original source status can remain visible without making the later roadmap a prerequisite.

**Summary.** Changes are needed: Part II's cited sections are not yet supplied, and three general prerequisites remain gap entries rather than installed supplier sections. Three negative-control Checks need nontrivial coefficients, the status of the general vanishing statement exceeds its formal locator, and a filed supplier citation has been redirected. There are five blocking findings, no small corrections and no format notes; source and elaboration limitations are recorded below.

## Verified sound

Read the 30 design targets, their routes and Checks, the plan's target statements and prerequisites, and the ten numbered filed sections 17–26. No previous review or maintainer notes were supplied. No computational algorithm, copied source passage, sorry'd data, set_option, or second copy of this roadmap on main was identified in the reviewed design. This is a design review: no Suggested.lean exists here, and no Lean build or one-tactic probe was performed. Elaboration: not available (this lane does not elaborate; say so in the report).

The headline statements are descent (18.1–18.2), marked-cover extension (19.1–19.2), depth (22.4), travel (23.3–23.4, an essential intermediate headline), and geometric deformation (25.1). Section 21.2 supplies the additional existence theorem proposed for the acceptance test. The actual Lean signatures, imports, binder retention and padding remain package-stage checks, not demonstrated successes of this design.

### Adversarial computations

These rows record computations, not proofs by example. The main routes were also read: proper excision and correction by H¹ of the boundary for descent; vanishing below degree 2 and the Leray edge map for extension; and approximation, tubular comparison and excision for depth. The last two routes depend on R02–R03 where indicated.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| Conventions, root change | n=5, u=2, O(1) | 2⁻¹=3; 2·3=1 mod 5, whereas 2·2=4 | inverse convention distinguished | none |
| 17.1 | identity cover; U empty | degree 1, one fibre point; W={m} has empty interior when U is empty | correct | none |
| 17.2 | constant pair; n=1 | fibre inclusion followed by projection=id; H²=0 on both sides at n=1 | extension holds | none |
| 17.3 | plane minus line; no boundary | open part A² of dimension 2; H⁰(P²,O)=k so P² is not affine of dimension 2 | correct examples | none |
| 17.4 negative control | n=1, elliptic curve to point | H¹(point)=0, H¹(E)=0; image=target | contradicts non-surjectivity | R01 |
| 17.5 negative control | nodal cubic, n=1 and n=2 invertible | loop group 0 at n=1; ℤ/2 at n=2, pullback to P¹=0 | first level contradicts nonzero claim | R01 |
| 17.5 formal status | k=ℂ | ringChar=0; required inequality 0<0 is false | source signature narrower | R04 |
| 17.6 | constant stalk A; connected double cover of G_m | Γ=A → A identity; for pushforward ℤ/2, Γ=ℤ/2, stalk=(ℤ/2)², image={(0,0),(1,1)} | constant-off-point hypothesis discriminates | none |
| 18.1–18.2 | plane/conic, n=2, char≠2 | H²(P²)→H²(conic) is ×2=0; relative H²=ℤ/2; restriction of its absolute generator to a line is 1 | curve-zero subgroup=0, as stated | none |
| 19.1–19.2 | constant family (P²,line); t=0 | restriction has projection as right inverse; at ℓ⁰=1 both groups=0 | no cover obstruction in constant case | none |
| 19.2 edge map | b=0,1 supported at m | E₂^(a,b)=0 for a>0; outgoing targets from (0,2): (2,1)=0, (3,0)=0 | obstruction groups vanish | none |
| 20.1 | product path, j=0,1,2 | k[t]/(1)=0, k[t]/(t)=k, k[t]/(t²) has length 2; replacing τ by t² gives length 2 already at j=1 | jets and negative control agree | none |
| 20.2 | Δ=O, δ=1; Δ=O(-1) | degrees 0 and -1; latter fails ≥0 | nonnegativity discriminates | none |
| 20.3 | product evaluation; bad point | k[t]/(t^j)≅O_C/m_c^j; at a bad point δ(c)=0≠1 | evaluation excludes bad point | none |
| 20.4 | constant family; degree 1 at cost 0 | 0≤0·e=0; 1≤0·e=0 false | cost bound discriminates | none |
| 20.5 | two corner marks | values (1,0) and (0,1); untreated ink leaves the wrong line bundle | marks normalized correctly | none |
| 21.1–21.2 | x=v, δ=t^N; x=0, δ=t | k[t,v,u]/(t^N u-v)=k[t,u]; k[t,u]/(tu) has u≠0 and tu=0 | universal scheme differs from blow-up, flatness control works | none |
| 21.3–21.4 | r=id, δ=ink=1 | Y=M.X; Δ=O, deg Δ=0; δ/ink=1 | unit hull recovers family | supplier R02–R03 |
| 22.1 | two points in A¹, n=1 and n=2 | at n=1 H^q=0 on both sides; at n=2 H⁰ is diagonal ℤ/2→(ℤ/2)² | claimed non-echo fails at n=1 | R01 |
| 22.1 characteristic-p control | n=p, origin in A¹ | [t]≠0 in k[t]/(F-1), since deg(f^p-f)=p deg(f) for nonconstant f; H¹(point)=0 | invertibility essential | none |
| 22.2 | E=Y; S empty | relative complexes 0→0; restriction for empty support=id | localization agrees | none |
| 22.3 | good(g)=B | bad(δ)=empty; supported groups=0→0 | depth automatic in this case | none |
| 22.4 | x=v, δ=t^N, n invertible | H²_(t=0)(A²)=ℤ/n(-1)=H²_0(A¹); groups in q≠2 are 0 | restriction is identity under product identification | none |
| 23.1 | z²=xy-bw², char≠2 | at b=0, point [0:0:1:0] has gradient (0,0,0,0); b≠0 gives no projective singular point | smooth-fibre hypothesis needed | none |
| 23.2 | u=id, affine neighbourhood of dock | base inclusion étale; special fibre=P; j-th base jet O_C/m^j | route construction matches path | supplier R02 |
| 23.3–23.4 | constant fair family, F={a}, r=id | κ=N, μ=N, deg Δ=N-N=0≤N·1 | cost independent of n; strict improvement by μ | supplier R02–R03 |
| 24.1 | A=S=U smooth, ν=id, m=0,c=1,κ=0 | local maps=id; empty tensor=O; cost=0 | data exist without asserting sufficiency | none |
| 24.2 | n=1; n=5,u=2 | cπ(α)=0=c₁(O) at n=1; 2⁻¹r=3r mod5 | transport still asks for a travel; root-change convention matches | none |
| 25.1 | p=2,e=1; ℓ=3,t=0 | d=2¹+1=3≥2; ℓ⁰=1; cohomology=0 but datum/travel still required | numeric boundary and quantifier order agree | supplier R02 |
| proper-excision addition | nodal normalization, n=2 | (a,b)↦(a-b,a-b) has image diagonal in (ℤ/2)², cokernel ℤ/2 | expected H¹ loop | R03 |
| approximation addition | A=R[X], J=0 | smoothness ideal=unit, h=0; every map mod p^n lifts by lifting X, agreement mod p^n | no loss in smooth case | R03 |

### Seeded locators

OAI26lib was read at commit 25d68c071b4859f800ddbe07a3d51f37830104d2 through the sources service, reusing its existing manifest key. File names below are relative to its FunctionFieldBSD folder. Lean source files have no printed page or theorem numbers: file and declaration are the locators. A signature comparison does not certify the full transitive formal development.

| target | source opened | outcome |
|---|---|---|
| 17.6 | SurfaceTate/Puncture.lean, Puncture.extend; Split.lean, split_cover | smooth irreducible scheme, nonempty punctured open and split restriction; the curve specialization and independent gluing argument fit |
| 18.2 | SurfaceTate/TransportDescent.lean, descend and correct | source descend has FFAlg and n nonzero in k; README explicitly labels the broader statement as added and supplies its own excision route |
| 19.1 | SurfaceTate/Transport.lean, Transport.lift; TransportProof.lean, transport | FFAlg, prime powers, proper/smooth family, smooth boundary and OneAffine match |
| 19.2 | TransportProof.lean, one and lisse | prime-power source; extension to general invertible n is explicitly an added form with a finite-coefficient argument |
| 20.1 | SurfaceFlags/Path.lean, Panel.Path, Path.Jet | affine smooth one-dimensional base, nonzerodivisor parameter, proper split family and fibre identification match |
| 20.3 | SurfaceDeformation/Dilation.lean, Eval | degree-one section, every j, flag, normalized gauge, hypersurface, compatibility and closed fibre fields match |
| 20.4 | Dilation.lean, Travel | positive e, Fin e evaluations, injective points and degree≤cost·e match |
| 21.1 | SurfaceDeformation/Sprout.lean, Sprout | equation, extensionality and lifting fields read; interpretation of Line.Reg noted below |
| 22.1 | SurfaceDeformation/Echo.lean, Echo, open_iff, excise_iff | quasi-isomorphism and support conditions match; R01 concerns an added Check |
| 22.2 | Echo.lean, pair | closed boundaries, open complement, cartesian square and EB input match |
| 22.3 | SurfaceDeformation/Sweep.lean, Deep | quantification over C,r,δ and n, local power condition, flatness and finite type match |
| 23.1 | SurfaceDeformation/Dock.lean, Dock; Fair.lean, Fair and Family.Dock.fair | dock and relative dimensions 2 and 1, smooth special fibre and proper/flat route match |
| 23.2 | SurfaceDeformation/Route.lean, Route and Family.Dock.route | étale base, prescribed point, cartesian total space, painting and chosen open match |
| 24.1 | SurfaceDeformation/Shape.lean, DeformationData | local-ring bijections at marks, smooth path, trivial boundary restrictions, positive scalar and cost match |
| 24.2 | SurfaceDeformation/Spec.lean, Sufficient | quantifier order ζ,α,r, digits; curve-zero transport and composite pullback match |

Additionally, Bridge.lean, GeometricDeformation.move, and Main.lean, deformation/complete, were opened. Main chooses U before ℓ and chooses the data after ℓ but before t. StacksEtale 0EW5–0EW3, printed pp. 232–233, state the blow-up case; the proposed broader proper-excision result uses its own stalkwise argument and is not misrepresented as their literal theorem. MRR20 Proposition 2.16, printed p. 11, supplies the stated flatness comparison, with regular immersion and flatness hypotheses. Its Proposition 2.6 is on test schemes where the divisor stays Cartier, as the README explicitly warns.

### Supplier citations

The table lists the target-level cross-roadmap citations; repeated uses get separate rows. Locations below refer to the supplier README, not to an extraction. Main is used for existing roadmaps; TwistedBundlesAndHermitianPencils is the new roadmap at pull request 7673. The available RankGaps design is sufficient to check the cited mathematics, but does not make the section tool resolve its absent publication automatically.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | §1.1 line 230; §4.3 line 726; §4.4 line 776; PR 7673 |
| 17.4 | gap:proper-excision | proposed contract only | not installed | R03 |
| 17.4 | EtaleCohomologyFoundations §F.3 | yes | yes | §0.7 line 724; F.0.2 line 268; F.0.4 line 423; F.2.1 line 858; F.2.3 line 899; F.3 line 1059 |
| 17.4 | EtaleCohomologyFoundations §F.0.4 | yes | yes | §0.7 line 724; F.0.2 line 268; F.0.4 line 423; F.2.1 line 858; F.2.3 line 899; F.3 line 1059 |
| 17.5 | SchemeAndStackFoundations §4.13 | yes | yes | §§0.12–0.14 lines 1292,1393,1445; §2.2 line 4740; §4.13 line 8027 |
| 17.5 | EtaleCohomologyFoundations §F.0.4 | yes | yes | §0.7 line 724; F.0.2 line 268; F.0.4 line 423; F.2.1 line 858; F.2.3 line 899; F.3 line 1059 |
| 17.5 | TwistedBundlesAndHermitianPencils §4.4 | yes | yes | §1.1 line 230; §4.3 line 726; §4.4 line 776; PR 7673 |
| 18.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | §1.1 line 230; §4.3 line 726; §4.4 line 776; PR 7673 |
| 18.2 | TwistedBundlesAndHermitianPencils §4.4 | yes | yes | §1.1 line 230; §4.3 line 726; §4.4 line 776; PR 7673 |
| 18.2 | gap:proper-excision | proposed contract only | not installed | R03 |
| 19.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | §1.1 line 230; §4.3 line 726; §4.4 line 776; PR 7673 |
| 19.2 | EtaleCohomologyFoundations §0.7 | yes | yes | §0.7 line 724; F.0.2 line 268; F.0.4 line 423; F.2.1 line 858; F.2.3 line 899; F.3 line 1059 |
| 19.2 | EtaleCohomologyFoundations §F.0.2 | yes | yes | §0.7 line 724; F.0.2 line 268; F.0.4 line 423; F.2.1 line 858; F.2.3 line 899; F.3 line 1059 |
| 19.2 | EtaleCohomologyFoundations §F.2.1 | yes | yes | §0.7 line 724; F.0.2 line 268; F.0.4 line 423; F.2.1 line 858; F.2.3 line 899; F.3 line 1059 |
| 19.2 | EtaleCohomologyFoundations §F.2.3 | yes | yes | §0.7 line 724; F.0.2 line 268; F.0.4 line 423; F.2.1 line 858; F.2.3 line 899; F.3 line 1059 |
| 19.2 | EtaleCohomologyFoundations §F.3 | yes | yes | §0.7 line 724; F.0.2 line 268; F.0.4 line 423; F.2.1 line 858; F.2.3 line 899; F.3 line 1059 |
| 19.2 | EtaleDualityAndPerverseSheaves §4.1 | yes | yes | §4.1, smooth compact-support vanishing lines 3763–3771 |
| 19.2 | SchemeAndStackFoundations §2.2 | yes | yes | §§0.12–0.14 lines 1292,1393,1445; §2.2 line 4740; §4.13 line 8027 |
| 19.2 | SchemeAndStackFoundations §4.13 | yes | yes | §§0.12–0.14 lines 1292,1393,1445; §2.2 line 4740; §4.13 line 8027 |
| 19.2 | RankGapsOnThickCrosses §0.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 20.1 | RankGapsOnThickCrosses §1.1 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 20.1 | RankGapsOnThickCrosses §1.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 20.2 | RankGapsOnThickCrosses §1.1 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 20.2 | RankGapsOnThickCrosses §1.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 20.2 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | §0.1 lines 35–55 |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §1.2 | target only | not supplied | R02; no design section to resolve |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §3.1 | target only | not supplied | R02; no design section to resolve |
| 20.5 | RankGapsOnThickCrosses §1.1 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 20.5 | RankGapsOnThickCrosses §1.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 21.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | target only | not supplied | R02; no design section to resolve |
| 21.1 | gap:dilatations-of-a-section | proposed contract only | not installed | R03 |
| 21.2 | gap:dilatations-of-a-section | proposed contract only | not installed | R03 |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §1.2 | target only | not supplied | R02; no design section to resolve |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | target only | not supplied | R02; no design section to resolve |
| 21.3 | RankGapsOnThickCrosses §1.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 21.3 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | §0.1 lines 35–55 |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §1.2 | target only | not supplied | R02; no design section to resolve |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §3.1 | target only | not supplied | R02; no design section to resolve |
| 21.4 | RankGapsOnThickCrosses §1.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 21.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | §0.1 lines 35–55 |
| 22.1 | EtaleCohomologyFoundations §0.7 | yes | yes | §0.7 line 724; F.0.2 line 268; F.0.4 line 423; F.2.1 line 858; F.2.3 line 899; F.3 line 1059 |
| 22.1 | PurityForFlatCohomology §0.2 | yes | yes | §0.2, étale excision and comparison, lines 951–985 |
| 22.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | §1.1 line 230; §4.3 line 726; §4.4 line 776; PR 7673 |
| 22.2 | EtaleCohomologyFoundations §0.7 | yes | yes | §0.7 line 724; F.0.2 line 268; F.0.4 line 423; F.2.1 line 858; F.2.3 line 899; F.3 line 1059 |
| 22.2 | RankGapsOnThickCrosses §0.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 22.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | target only | not supplied | R02; no design section to resolve |
| 22.4 | AdicEtaleGeometry §A1.0.4 | yes | yes | §A1.0.4, approximate-solutions paragraph lines 1635–1650 |
| 22.4 | gap:uniform-approximation-over-a-base | proposed contract only | not installed | R03 |
| 22.4 | SchemeAndStackFoundations §0.12 | yes | yes | §§0.12–0.14 lines 1292,1393,1445; §2.2 line 4740; §4.13 line 8027 |
| 22.4 | SchemeAndStackFoundations §0.13 | yes | yes | §§0.12–0.14 lines 1292,1393,1445; §2.2 line 4740; §4.13 line 8027 |
| 22.4 | SchemeAndStackFoundations §0.14 | yes | yes | §§0.12–0.14 lines 1292,1393,1445; §2.2 line 4740; §4.13 line 8027 |
| 22.4 | gap:dilatations-of-a-section | proposed contract only | not installed | R03 |
| 22.4 | LefschetzPencilsAndVanishingCycles §2.5 | yes | yes | §2.5 lines 1864–1874 |
| 22.4 | AdicSpacesPartIII §R2.1 | yes | yes | §R2.1, local-flatness paragraph lines 3465–3479 |
| 22.4 | EtaleCohomologyFoundations §0.7 | yes | yes | §0.7 line 724; F.0.2 line 268; F.0.4 line 423; F.2.1 line 858; F.2.3 line 899; F.3 line 1059 |
| 22.4 | PurityForFlatCohomology §0.2 | yes | yes | §0.2, étale excision and comparison, lines 951–985 |
| 22.4 | RankGapsOnThickCrosses §0.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | target only | not supplied | R02; no design section to resolve |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | target only | not supplied | R02; no design section to resolve |
| 23.1 | RankGapsOnThickCrosses §1.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 23.2 | TwistedBundlesAndHermitianPencilsPartII §3.1 | target only | not supplied | R02; no design section to resolve |
| 23.2 | RankGapsOnThickCrosses §1.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 23.4 | RankGapsOnThickCrosses §1.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 23.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | §0.1 lines 35–55 |
| 24.1 | RankGapsOnThickCrosses §1.1 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 24.1 | RankGapsOnThickCrosses §1.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |
| 24.2 | TwistedBundlesAndHermitianPencils §1.1 | yes | yes | §1.1 line 230; §4.3 line 726; §4.4 line 776; PR 7673 |
| 24.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | §1.1 line 230; §4.3 line 726; §4.4 line 776; PR 7673 |
| 24.2 | TwistedBundlesAndHermitianPencils §4.4 | yes | yes | §1.1 line 230; §4.3 line 726; §4.4 line 776; PR 7673 |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.1 | target only | not supplied | R02; no design section to resolve |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | target only | not supplied | R02; no design section to resolve |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.2 | target only | not supplied | R02; no design section to resolve |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.3 | target only | not supplied | R02; no design section to resolve |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | target only | not supplied | R02; no design section to resolve |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.2 | target only | not supplied | R02; no design section to resolve |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §4.3 | target only | not supplied | R02; no design section to resolve |
| 25.1 | RankGapsOnThickCrosses §1.2 | design | yes | packages/RankGapsOnThickCrosses/design/README.md:182,649,679 |

The proposed proper-excision unit additionally cites EtaleCohomologyFoundations §§F.0.4 and F.2.1: both exist and supply topological invariance and proper base change. The approximation unit cites AdicEtaleGeometry §A1.0.4: its nonnoetherian henselian approximate-solutions paragraph is present, despite the section's shorter heading mentioning the noetherian theorem. The general dilatation unit uses the total-space and affine-blow-up carriers described below. The comparison citations to PrismaticCohomology, ArcTopologyAndDescent and PerfectoidQuotientsPartII were not used to certify a prerequisite; their exact comparison scopes remain unverified here.

Dependency-order output:

```text
candidate: TwistedBundlesAndHermitianPencilsPartIII is not in the merge order yet; checked as if placed after TwistedBundlesAndHermitianPencils (the intake inserts it when its design is accepted)
depcheck: 69 roadmaps, 258 edges, 0 problem(s)
```

The section check returned exit status 1. Its complete output follows; no CYCLE, HELD, NO-NEEDS or UNSECTIONED diagnostic occurred.

```text
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:477: RankGapsOnThickCrosses §0.2: not in the README
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:638: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:638: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:668: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:721: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:721: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:755: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:755: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:809: RankGapsOnThickCrosses §0.2: not in the README
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:827: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:906: RankGapsOnThickCrosses §0.2: not in the README
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:985: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:985: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:1022: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:1243: TwistedBundlesAndHermitianPencilsPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:1243: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:1243: TwistedBundlesAndHermitianPencilsPartII §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:1244: TwistedBundlesAndHermitianPencilsPartII §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:1244: TwistedBundlesAndHermitianPencilsPartII §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:1244: TwistedBundlesAndHermitianPencilsPartII §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:1244: TwistedBundlesAndHermitianPencilsPartII §4.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 825b153); RankGapsOnThickCrosses (#7685 at 2ce376f)
sections: 21 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Automatic checks set aside as false positives: the RankGapsOnThickCrosses “no roadmap has that name” diagnostics do not establish mathematical absence: its design §§0.2,1.1,1.2 were opened and state the used facts. They remain a publication/resolution limitation. Part II's unresolved diagnostics are not set aside (R02).

### Pins, ownership and downstream use

Opened at the pin: Mathlib `CategoryTheory.Sheaf.H`, `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60`, is Ext from the constant integer sheaf and includes sheafification/Ext assumptions. `Scheme.smallEtaleTopology`, `Mathlib/AlgebraicGeometry/Sites/Etale.lean:51`, supplies the site. `Algebra.IsSmoothAt.of_formallySmooth_fiber`, `Mathlib/RingTheory/Smooth/Fiber.lean:192`, uses finite presentation and a formally smooth whole fibre; the standing flatness hypothesis is retained in the README's use. `Scheme.Hom.smoothLocus` is in `Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean:299`. The finite, flat, étale, proper, affine, universally closed/injective and relative-dimension carriers were located in their Mathlib morphism modules; no nonexistent name was found.

Tau Ceti's `InvertibleSheaf`, `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean:170`, is the full subcategory of invertible O-modules, not a free predicate or a choice of trivialization. The other cited carriers occur at `TauCeti/AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean:77`, `LineBundle/Ample.lean:140`, `VectorBundle/Geometric/Basic.lean:221` and `TauCeti/RingTheory/Ideal/AffineBlowup/Basic.lean:86`. Those carriers alone do not prove the new transport or deformation statements.

The ownership search covered main and indexed open README files by the objects dilatation, Néron blowup, marked cover, proper excision, uniform approximation and deformation data. Hits for Galois deformation data and quasiconformal dilatations describe different objects. No second ownership of this particular panel transport/deformation package was established. No other open change to this roadmap, dropped cited id, or second copy was reported, and no contrary overlap was found in the texts read.

Overlap check: read TwistedBundlesAndHermitianPencils, MinimalModelProgramDictionary, LefschetzPencilsAndVanishingCycles, TateShafarevichFiniteness, AlgebraicModuliForArithmeticGeometryPartII, EtaleDualityAndPerverseSheavesPartII, CrystallineCohomologyPartII and DeligneWeightsAndPurityPartII; relative pairs and curve-zero classes belong to TwistedBundlesAndHermitianPencils, homotopy invariance to LefschetzPencilsAndVanishingCycles §2.5, and the imported degree pairing to AlgebraicModuliForArithmeticGeometryPartII §0.1. The other closest roadmaps do not own these marked covers, hulls, echoes or panel deformation data; general étale vanishing is imported from EtaleCohomologyFoundations and EtaleDualityAndPerverseSheaves, not replanned here.

Downstream use: descent, 5 clauses: finite map of pairs → 18.1 hypotheses and TwistedBundlesAndHermitianPencils §4.3; curve-zero hypothesis → its §4.4; boundary surjectivity → 17.4; absolute descent → 17.5 and proper-excision addition (R03); relative correction → 18.2 and pair exact sequence.

Downstream use: marked-cover extension, 6 clauses: marked finite flat cover → 17.1; affine fibre → 17.3; proper and smooth family with boundary → 19.2 hypotheses; finite lisse R² → EtaleCohomologyFoundations §§F.2.1,F.2.3,F.3; extension of germs → 17.6; surjectivity from global cohomology → SchemeAndStackFoundations §2.2 and 19.2 steps (6)–(7).

Downstream use: geometric deformation, 7 clauses: smooth projective input surface → 25.1 hypotheses; positioned panel birational over Y → Part II §2.2 (R02); marked projection ν → Part II §§2.3,3.1 (R02); smooth endpoint and lattice → Part II §4.3 (R02); connecting family → Part II §3.2 (R02); one path and cost before all levels → 23.3–23.4, using 22.4 and the additions (R03); sufficiency at every ℓ^t → 24.2 and 25.1 step (5), using 18.1. The clauses and order fit the source Main.lean; the supplier gaps prevent a complete closed implementation contract today.

Filed text: 10 sections compared; departures: R05.

## Beyond the filed text

Added targets include 17.4–17.6, the general forms 18.2, 19.2 and 23.4, 20.5 as a separate unit for painting, explicit Checks, the expanded tube/approximation route, the MRR20 comparison and the proposed AdicSpacesPartIII flatness input. The first three general forms preserve their filed special cases as targets. Section 26's manuscript comparison is moved into Scope and ownership; this is not a dropped result.

| filed section, board issue 40712 | design location | comparison |
|---|---|---|
| 17 | 17.1–17.3 | reworded; all three definitions retained |
| 18 | 18.1, route via 18.2 | same filed hypotheses and status; general form added beside it |
| 19 | 19.1, route via 19.2 | theorem/status retained; supplier attribution R05 |
| 20 | 20.1–20.4 | reworded; jets, evaluations and positive travel multiplicity retained |
| 21 | 21.1–21.4 | reworded; universal property and hull conditions retained |
| 22 | 22.1–22.4 | reworded; uniform order of quantifiers retained |
| 23 | 23.1–23.3, route via 23.4 | theorem/status retained; general form added beside it |
| 24 | 24.1–24.2 | reworded; scalar, digits and both sufficiency clauses retained |
| 25 | 25.1 | same quantifier order and status |
| 26 | Scope and ownership, Comparison with the manuscript | moved; nine comparisons retained |

## Not verifiable

- Elaboration, #check binder probes, headline coverage and one-tactic padding probes: not available in this design lane, and no Suggested.lean was supplied. The design's proposed existence signature has not been tested.
- Full transitive closed-proof validation of OAI26lib: the sampled declarations and proof text were read, but the external project was not built, and every imported class instance was not audited. This review does not certify the whole mathematical release.
- The README's interpretation of `Line.Reg` in its Sprout comparison needs further checking against the underlying line-bundle implementation. The source distinguishes `Line.Reg` from `IsRegular` in Path.lean; no finding about the former's full semantics is asserted here.
- The complete wording audit of every manuscript-comparison locator and the full independent duplication audit of every foundational lemma are not certified. The sampled source passages and supplier scopes above were checked; the absence of an ownership hit is not a proof of library-wide absence.
- The PR author's identity was not supplied in a form allowing a reliable comparison with the source authors. No personal-authorship inference is made.

Source independence: 20 passages compared with 3 sources (OAI26lib, OAI26TCD and StacksEtale), including the 15 sampled targets and five further definition/proof passages; no copied expressive passage identified. OAI26lib accounts for all 30 target Locator blocks. Its sampled module dependency structure and the manuscript's contents were compared: the three layers group mathematical inputs needed by transport, depth and deformation, rather than a run of manuscript chapters. Layer 3 uses Layers 1–2 through 23.4; Layer 2's definitions support depth independently of most of Layer 1. A comprehensive repository-wide source arrangement audit was not performed.

Research link: The targets implement the geometric-deformation input of OpenAI's 2026 Tate-divisor/function-field BSD development, as seen directly in Main.lean and Bridge.lean and the README's consumer description. Proper excision and dilatation comparisons connect this route to étale cohomology and Néron blowups; this statement is based on the opened source text, not on independent refereeing of the release.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's unrefereed status. Bridge.lean and Main.lean carry the geometric headline; the sampled modules carry its central notions. The field is algebraic geometry and arithmetic, with explicit étale-cohomology suppliers and native scheme carriers at the pins. Independent importance or refereeing of the release is not inferred.

## Source issues

- none

## For the human reviewers

- OAI26lib was read as formal source text without a build or transitive axiom audit. The claimed closed proofs and their dependence on imported class instances remain distinct from an independently checked build of the release.
- The full source repository arrangement and every manuscript-comparison passage were not audited. The sampled checks and manuscript contents comparison are recorded above; a complete copyright/arrangement certification is not claimed.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f142bf9075dcbf5fbb4d8203f770932dea691af4", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartIII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->

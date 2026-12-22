<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42219#issuecomment-7936559487 -->
Review (codex) of 3c9022b

Verdict: needs_changes

**Source independence:** the fifteen sampled targets and five additional formal-source passages (17.1, 17.2, 17.3, 18.1 and 20.2), plus the repaired proper-excision route, were compared with OAI26lib and StacksEtale. No copied exposition was identified. OAI26lib has the largest share, 30 of 30 numbered-target Locator paragraphs. The earlier contents comparison is retained: the three mathematical stages depend on transport, section division/supports and final assembly, rather than reproducing the source's individual file organization.

**Research link:** OAI26lib Main.lean assembles the deformation statement from transport, the pencil and the endpoint. The README identifies this as an input to the surface exclusion statement and thence the Tate conjecture for divisors and function-field Birch–Swinnerton-Dyer, as in OpenAI's 2026 release. This describes the stated research programme, not an independent certification of its final proof.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions…”, covers the OpenAI Lean collection's deformation, transport and depth constructions despite its non-refereed status. The field is algebraic geometry; the source assembly serves the surface Tate programme. Schemes, line bundles and étale cohomology are native at the pins; the comparisons and geometric structures are named supplier work.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Part II prerequisites still need explicit section signs.

   Re-raised: F01.

   The dependency record must identify the sections supplying sheets, gauges, families and the final assembly. In `packages/TwistedBundlesAndHermitianPencilsPartIII/README.md`, the Needs of 20.5, line 648, still say `TwistedBundlesAndHermitianPencilsPartII 1.2` and `TwistedBundlesAndHermitianPencilsPartII 3.1`; the Needs of 25.1, lines 1272–1275, repeat the unsigned form for seven prerequisites. There are 34 occurrences across the Needs and Dependencies paragraphs. The supplied mathematics is real: `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, 1.2 at line 275 and 3.1 at line 603, state the cover flag, its flat boundary, gauges and families.

   The repair's reason for leaving this unchanged is partly correct: the resolver cannot find Part II on main or in an open roadmap pull request, despite its board design. But its conclusion does not follow. The explicit citation rule applies even when this roadmap has no colliding local numbers today; successful parsing of the present bare numbers is not an exemption. Restore `§` on each single citation, or `§§` for a list, preserving every prerequisite. Report the resolver's board-package limitation separately, with the existing design as evidence, rather than changing the mathematical document to evade it. No supplier mathematics, section number or merge order needs changing. This re-raises the same issue; it does not allege that Part II is absent from the board.

**Summary.** Two previous mathematical findings are repaired, but the Part II prerequisite citations still use the deliberately unsigned form. The supplier exists as a board design; the resolver's inability to read it does not justify suppressing the required citation syntax. There is one blocking finding, one small correction carried forward, and no format notes; Suggested.lean elaborates without warnings.

## C01 — SchemeAndStackFoundations §5.14 has two independent additions.

The second to merge renumbers its addition and its citations. This package's `additions/dilatations-of-a-section.md`, line 1, assigns 5.14 to section dilatations. Pull request 6898 assigns 5.14 to Segre classes in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 9850 at the head read here. Main ends this layer at 5.13. These are different objects; the collision creates no mathematical dependency on that revision. Keep the package's presently valid addition id until the merge order determines which addition moves.

## Verified sound

### Previous findings and repairs

| previous remark | present evidence | assessment |
|---|---|---|
| R01 / repair F01 | README 648: `TwistedBundlesAndHermitianPencilsPartII 1.2`; same form at 680, 736–737, 773–774, 848, 1013, 1051 and 1272–1275 | Not repaired; re-raised above, with the genuine resolver limitation distinguished from the required text repair. |
| R02 / repair F02 | Proper-excision addition, line 19: “with the complex `K_x̄`, in its own degrees: the fibre adds no higher direct images” | Repaired. The proof now preserves the degrees of K. Its other replacements by “quasi-isomorphism” and “homotopy cartesian” agree with the derived statement. |
| R03 / repair F03 | README 605: “If the base curve C has a place”; 607: “for any e ≥ 1 such that C has e places” | Repaired. The negative control at 609–612 excludes the real anisotropic conic. The Layer 2 example at 935 has the same qualification; the Layer 3 example at 1284 chooses ℙ¹. |
| C02 | README 675–678 distinguishes “sheaf-membership predicate Reg” from Conventions (iii); 845–847 uses the same interpretation | Repaired. OAI26lib, Geo/Proj/Line.lean, RegAt/Reg and regAt_zero (extraction 42–44, 95–98), and Sprout.lean, fields reg/lift (29, 32–35), support this distinction. |
| C01 | Dilatation addition retains 5.14, also used by pull request 6898 | Still a merge-time correction, carried above. |

The previous adversarial ledger contains numerical or group-valued rows for all 30 numbered targets and all three additions. For unchanged, unsampled statements this review relies on those rows, rather than treating the earlier prose summaries as fresh verification. The following rows recompute the requested sample, the headlines and the repaired passages. Write Λ = ℤ/n; in the projective-space and purity computations n is invertible in the algebraically closed field.

| statement | instances tried | values computed on both sides | result | change |
|---|---|---|---|---|
| 17.4 | Normalization ℙ¹ → nodal cubic; closed set the node | H¹(Y)=Λ maps onto H¹(ℙ¹)=0; H²(Y)=Λ → H²(node)⊕H²(ℙ¹)=0⊕Λ sends a to (0,a) | Surjectivity and joint injectivity hold | None |
| 18.2, and headline descent | Identity on (ℙ², smooth conic), n=2, char k≠2 | H¹(conic)=0; H²(ℙ²)→H²(conic) is ×2=0; relative H²=𝔽₂. Its nonzero class restricts to 1 on a line; curve-zero subgroup=0 | Descent carries 0 to 0; relative and curve-zero are not conflated | None |
| 19.1 | Constant (ℙ², conic) over ℙ¹ over F̄₃, ℓ=2, t=1 | Relative fibre group=𝔽₂; projection followed by fibre restriction is multiplication by 1 | Identity marked cover extends every fibre class | None |
| 19.2, and headline extension | Same constant family over any algebraically closed field of characteristic ≠2 | Restriction composed with projection pullback=1 on 𝔽₂. In the route, outgoing edge targets H²(W,R¹) and H³(W,R⁰) are both 0 | The cover precedes the choice of class; the edge obstruction vanishes | None |
| 20.3 | Product family at a rational point with parameter t; j=0,1,2 | Quotients k[t]/(1)=0, k[t]/(t)=k, k[t]/(t²) of dimensions 0,1,2; gauge pullback=1 | The jets have the required multiplicities | None |
| 20.4 and repaired examples | Constant family over ℙ¹, e=1 or 2; real conic u²+v²+w²=0 | Degree 0≤0·1 and 0≤0·2. For the conic, a real point would force u=v=w=0; number of places=0, hence number of evaluations=0 | New qualifications exclude the old counterexample | None |
| 20.5 | Unit ink; two marks | Evaluation matrix is diag(1,1); using two constant-one marks instead gives the all-one matrix | Ink trivialization and the Kronecker conditions matter | R01 concerns only the citation |
| 21.1 | x=v, δ=t²; x=0, δ=t | k[t,v,u]/(t²u−v)=k[t,u]; in the second case k[t,u]/(tu), whereas the blow-up of (t) is k[t] | The all-test-scheme universal property has the intended object | None |
| 21.1 repaired Reg note | Zero section on Spec ℝ | Reg(0)=true by regAt_zero; multiplication by 0 has kernel ℝ, hence nonzerodivisor=false | The new distinction is correct | None |
| 21.2 | x=v, δ=t² over k[t] | Y has ring k[t,u], flat over k[t]; y=u is regular; quotient by y=k[t] | Flatness, zero scheme and good-locus claims agree | None |
| 21.3 | Unit ink, r=id, δ=1 | Equation y=x gives Y=X; H/H_x=O=π*O; deg O=0 | Hull gives the original painted family | None |
| 21.4 | Local δ=ink·h and x=δu | H_x=H⊗Δ⁻¹, so H⊗H_x⁻¹=Δ; painted mark after division by δ is m·h/(ink·h)=m/ink | Twist and mark directions agree | R01 concerns only the citation |
| 22.2 | Y=𝔸²_(t,u), E=(u=0), S=(t=0) | Supported H² on both sides=Λ(−1), restriction=1; other supported groups=0; comparison fibre=0 | Relative restriction is an isomorphism | None |
| 22.3 | g=1 and any N≥1 | A zero of δ would satisfy 0=1 under the required local identification; thus bad(δ)=∅ and both supported groups=0 | Correct empty-support case and quantifier domain | None |
| 22.4, headline depth | x=v, δ=t^N, N≥1; h=2 | Y=k[t,u], E=k[t]; supported H² map=1 on Λ(−1); N₀=2h+1=5 and N−h≥3 for N≥5 | The threshold is chosen before coefficients and base change | None |
| 23.4 | Cover degree e=3, κ=N deg g=4, μ=2 | deg Δ=3·4−2=10; κe=12; 10≤12 | Correct clipping sign and bound | None |
| 25.1, headline geometric deformation | p=2, e=1; coefficient exponent t=0 | d=2¹+1=3≥2; ℓ⁰=1 and both lattice classes=0. Transport still requires an existing travel for α=0 | Small characteristic and zero exponent do not remove the geometric existence clause | None |
| F.2.8 repaired route | Identity of a geometric point, Z=∅, K with Λ=𝔽₂ in degree 1 | H¹(K)=𝔽₂=H¹(Rg*g*K), H⁰=0 on both sides; other corners=0 | Homotopy cartesian without concentrating K in degree 0 | None |
| F.2.8 at a boundary stalk | Nodal normalization, node Z | Four stalk complexes are Λ, Λ², Λ, Λ²; map between the two Λ² terms=1 | Homotopy pullback is Λ | None |

### Source sample

The formal-source locators are file/declaration locators at OAI26lib commit 25d68c0; they have no printed theorem pages. The cache headers identify that commit. Source classes and their supplied terms are distinguished; this is a text review, not a build of the external formalization.

| target | locator read | comparison |
|---|---|---|
| 17.4 | SurfaceTate/TransportDescent.lean, Singular.step, extraction 170–199 | Source assumes algebraic closure and the field-point lifting condition. The separably closed, universal-homeomorphism extension is explicitly supported by the package's proper-excision argument. |
| 18.2 | TransportDescent.lean, correct and descend, 255–315 | Boundary H¹ surjectivity, absolute descent and correction are the stated route. The arbitrary-characteristic/all-n version is labelled added, not attributed to the narrower source binders. |
| 19.1 | SurfaceTate/Transport.lean, Transport.lift, 77–86; TransportProof.lean, transport, 140–170 | Proper family, smooth pair over U, one affine fibre, marked bad point, prime-power coefficients and finite-field algebraic closure retained. |
| 19.2 | TransportProof.lean, one, lisse and transport | The README separates its general coefficient theorem from the formal prime-power theorem. Its direct route uses lisse R² and point-supported lower terms. |
| 20.3 | SurfaceDeformation/Dilation.lean, Eval, 41–59 | Rational point, degree-one cutting line, fibre square, all jets, gauge normalization and compatibility retained. |
| 20.4 | Dilation.lean, Travel, 65–72 | e>0, injective evaluation locations and the degree inequality retained; no requirement separates φ from the σ locations. |
| 20.5 | SurfaceDeformation/Family.lean, Painted and Painted.pull/unique, 67–84 | Pulled lines, sections and marks; README spells out the good-locus ink trivialization in its native bundle convention. |
| 21.1 | SurfaceDeformation/Sprout.lean, Sprout, 25–35; Geo/Proj/Line.lean, Reg | Universal lifting ranges over sections, including zero, rather than nonzerodivisors. |
| 21.2 | SurfaceDeformation/SproutExists.lean, sprout_exists, 116–122 | Locally noetherian T, flat s and r, affine r, flat divisor, regular x and δ; conclusions include affine f, flat b and regular y. |
| 21.3 | SurfaceDeformation/Hull.lean, Hull and dilation, 25–76 | Nonempty good locus, affine f, sprout, flag over base, ratio line and painting retained. |
| 21.4 | Hull.lean, hull_exists, 148–174 | Finite flat r, ink divisibility and nonempty good locus; the altered x-line and multiplied marks match. |
| 22.2 | SurfaceDeformation/Echo.lean, Echo.pair, 86–95 | Integral-base-change input, open complement, closed boundary and supported quasi-isomorphism give relative bijectivity. |
| 22.3 | SurfaceDeformation/Sweep.lean, Deep, 112–120 | C, r, δ, affine f, flat locally-finite-type b and invertible n all occur after the depth parameter. |
| 23.4 | SurfaceDeformation/Travel.lean, travel, 86–112, and finish, 63–82 | Source has finite-field/prime-power scope; the added theorem explicitly replaces transport by 19.2 and retains the coefficient-independent path and cost. |
| 25.1 | SurfaceDeformation/Bridge.lean, GeometricDeformation.move, 18–26; Main.lean, deformation, 92–119 | Surface hypotheses, birational open, smooth panel and boundary, and ∀ℓ ∃data ∀t agree. Main supplies the assembly term using the named inputs. |

The repaired proper-excision proof was also compared with StacksEtale, Lemmas 105.1 (0EW5) and 105.2 (0EW3), printed pp. 232–233, extraction 10989–11029. Those lemmas concern actual blow-ups with finite-type center; the broader addition is derived from the separately supplied topological invariance and proper base change, not incorrectly called the literal Stacks statement. No new unread source was needed for these comparisons. The source manifest keeps one key per work.

### Suppliers, ownership and acceptance file

Changed sections' supplier checks:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2 | TwistedBundlesAndHermitianPencils §4.3 | Open pull request 7673, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, line 726 | Yes | Relative groups, maps of pairs, pullback and the open–closed exact sequence. |
| 17.4 | EtaleCohomologyFoundations §F.2.8 | Package `additions/proper-excision.md`, line 1 | Yes | Homotopy-cartesian proper-excision square and its exact sequence for arbitrary D⁺ torsion complexes. |
| 17.4 | EtaleCohomologyFoundations §F.3 | Main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 1059 | Yes | Affine torsion vanishing, proper finiteness and lisse direct images; the latter two retain invertible finite coefficients. |
| 17.5 | SchemeAndStackFoundations §4.13 | Main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 8045 | Yes | Finite normalization resolves integral curves; the finite-type field schemes here satisfy the Nagata hypothesis. |
| 17.5 | EtaleCohomologyFoundations §F.0.4 | Main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 442 | Yes | Universal-homeomorphism invariance of étale sheaves and cohomology; no coefficient invertibility restriction. |
| 17.5 | TwistedBundlesAndHermitianPencils §4.4 | Open pull request 7673, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, line 776 | Yes | Curve-zero means vanishing after every smooth projective curve test; preserved by pullback. |
| 18.1 | TwistedBundlesAndHermitianPencils §4.4 | Open pull request 7673, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, line 776 | Yes | Curve-zero means vanishing after every smooth projective curve test; preserved by pullback. |
| 18.1 | EtaleCohomologyFoundations §F.2.8 | Package `additions/proper-excision.md`, line 1 | Yes | Homotopy-cartesian proper-excision square and its exact sequence for arbitrary D⁺ torsion complexes. |
| 18.2 | TwistedBundlesAndHermitianPencils §4.3 | Open pull request 7673, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, line 726 | Yes | Relative groups, maps of pairs, pullback and the open–closed exact sequence. |
| 18.2 | TwistedBundlesAndHermitianPencils §4.4 | Open pull request 7673, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, line 776 | Yes | Curve-zero means vanishing after every smooth projective curve test; preserved by pullback. |
| 18.2 | EtaleCohomologyFoundations §F.2.8 | Package `additions/proper-excision.md`, line 1 | Yes | Homotopy-cartesian proper-excision square and its exact sequence for arbitrary D⁺ torsion complexes. |
| 19.2 | TwistedBundlesAndHermitianPencils §4.3 | Open pull request 7673, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, line 726 | Yes | Relative groups, maps of pairs, pullback and the open–closed exact sequence. |
| 19.2 | EtaleCohomologyFoundations §0.7 | Main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 724 | Yes | Derived localization, supports, extension by zero and Mayer–Vietoris for arbitrary coefficient rings. |
| 19.2 | EtaleCohomologyFoundations §F.0.2 | Main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 305 | Yes | Finite lisse modules correspond to continuous finite monodromy actions; the action kernel gives the finite étale trivialization. |
| 19.2 | EtaleCohomologyFoundations §F.2.1 | Main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 858 | Yes | Proper base change and geometric stalks for D⁺ torsion complexes, without noetherian or invertibility restrictions. |
| 19.2 | EtaleCohomologyFoundations §F.2.3 | Main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 899 | Yes | Smooth ULA and cospecialization for finite lisse invertible coefficients, as used over the smooth open. |
| 19.2 | EtaleCohomologyFoundations §F.3 | Main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 1059 | Yes | Affine torsion vanishing, proper finiteness and lisse direct images; the latter two retain invertible finite coefficients. |
| 19.2 | EtaleCohomologyFoundations §F.7 | Main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 2088 | Yes | Smooth ample weak Lefschetz, the special case distinguished from the general affine-complement argument. |
| 19.2 | EtaleDualityAndPerverseSheaves §4.1 | Main, `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md`, line 3764 | Yes | Smooth affine compact-support vanishing below the dimension for finite invertible coefficients; applies to the affine smooth surface fibre. |
| 19.2 | SchemeAndStackFoundations §2.2 | Main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 4740 | Yes | Leray spectral sequence and edge maps for morphisms of sites. |
| 19.2 | SchemeAndStackFoundations §2.11 | Main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 5407 | Yes | Finite pushforward is exact with no higher direct images; integral pushforward commutes with arbitrary base change. |
| 19.2 | SchemeAndStackFoundations §4.13 | Main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 8045 | Yes | Finite normalization resolves integral curves; the finite-type field schemes here satisfy the Nagata hypothesis. |
| 19.2 | RankGapsOnThickCrosses Conventions (iii) | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 75 | Yes | Integral direct images: base change, stalks and exactness (EB), naming the foundational owners. |
| 20.1 | RankGapsOnThickCrosses §1.1 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 109 | Yes | Flags, section-valued marks and pullback; zero divisors pull back. |
| 20.1 | RankGapsOnThickCrosses §1.2 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 140 | Yes | Degree-d split flags and panels, with d ≥ 2, flat structure map, regular x and finite flat boundary. |
| 20.2 | RankGapsOnThickCrosses §1.1 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 109 | Yes | Flags, section-valued marks and pullback; zero divisors pull back. |
| 20.2 | RankGapsOnThickCrosses §1.2 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 140 | Yes | Degree-d split flags and panels, with d ≥ 2, flat structure map, regular x and finite flat boundary. |
| 20.2 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | Main, `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometryPartII/README.md`, line 35 | Yes | Curve degree is additive and multiplies by the degree of a finite surjective map; the divisor description gives nonnegativity for a nonzero section on the regular base curve. |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §1.2 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 275 | Yes | Sheets and cover flags over arbitrary bases; d ≥ 2, flat boundary and marked corner fibres. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §3.1 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 603 | Yes | Gauges, base curves, families, attachment and split panel flags on the good locus of the ink. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 20.5 | RankGapsOnThickCrosses §1.1 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 109 | Yes | Flags, section-valued marks and pullback; zero divisors pull back. |
| 20.5 | RankGapsOnThickCrosses §1.2 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 140 | Yes | Degree-d split flags and panels, with d ≥ 2, flat structure map, regular x and finite flat boundary. |
| 21.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | Board design, line 603 | Yes | Gauge is a line bundle with section and good-locus trivialization; R01 records the unsigned citation. |
| 21.1 | SchemeAndStackFoundations Layer 5, dilatations | Package addition 5.14 | Yes | Universal property, restriction and rescaling; general construction remains in the supplier. |
| 21.2 | SchemeAndStackFoundations §5.14 | Package `additions/dilatations-of-a-section.md`, line 1 | Yes | Universal section dilatation, representability, good locus, zero scheme, regular-pair local form and flatness. |
| 21.2 | PerfectoidQuotientsPartII §Q7.5 | Main, `TauCetiRoadmap/PerfectoidQuotientsPartII/README.md`, line 815 | Yes | Regular-pair comparison R[u]/(δu − x) ≅ R[x/δ]; cited as the existing algebraic comparison. |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §1.2 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 275 | Yes | Sheets and cover flags over arbitrary bases; d ≥ 2, flat boundary and marked corner fibres. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 603 | Yes | Gauges, base curves, families, attachment and split panel flags on the good locus of the ink. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 21.3 | RankGapsOnThickCrosses §1.2 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 140 | Yes | Degree-d split flags and panels, with d ≥ 2, flat structure map, regular x and finite flat boundary. |
| 21.3 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | Main, `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometryPartII/README.md`, line 35 | Yes | Curve degree is additive and multiplies by the degree of a finite surjective map; the divisor description gives nonnegativity for a nonzero section on the regular base curve. |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §1.2 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 275 | Yes | Sheets and cover flags over arbitrary bases; d ≥ 2, flat boundary and marked corner fibres. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §3.1 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 603 | Yes | Gauges, base curves, families, attachment and split panel flags on the good locus of the ink. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 21.4 | RankGapsOnThickCrosses §1.1 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 109 | Yes | Flags, section-valued marks and pullback; zero divisors pull back. |
| 21.4 | RankGapsOnThickCrosses §1.2 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 140 | Yes | Degree-d split flags and panels, with d ≥ 2, flat structure map, regular x and finite flat boundary. |
| 21.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | Main, `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometryPartII/README.md`, line 35 | Yes | Curve degree is additive and multiplies by the degree of a finite surjective map; the divisor description gives nonnegativity for a nonzero section on the regular base curve. |
| 21.4 | SchemeAndStackFoundations §5.14 | Package `additions/dilatations-of-a-section.md`, line 1 | Yes | Universal section dilatation, representability, good locus, zero scheme, regular-pair local form and flatness. |
| 22.1 | EtaleCohomologyFoundations §0.7 | Main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 724 | Yes | Derived localization, supports, extension by zero and Mayer–Vietoris for arbitrary coefficient rings. |
| 22.1 | PurityForFlatCohomology §0.2 | Main, `TauCetiRoadmap/PurityForFlatCohomology/README.md`, line 952 | Yes | Étale excision for a map inducing an isomorphism on the reduced support, with the étale support formalism imported from EtaleCohomologyFoundations §0.7. |
| 22.2 | TwistedBundlesAndHermitianPencils §4.3 | Open pull request 7673, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, line 726 | Yes | Relative groups, maps of pairs, pullback and the open–closed exact sequence. |
| 22.2 | EtaleCohomologyFoundations §0.7 | Main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 724 | Yes | Derived localization, supports, extension by zero and Mayer–Vietoris for arbitrary coefficient rings. |
| 22.2 | SchemeAndStackFoundations §2.11 | Main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 5407 | Yes | Finite pushforward is exact with no higher direct images; integral pushforward commutes with arbitrary base change. |
| 22.2 | RankGapsOnThickCrosses Conventions (iii) | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 75 | Yes | Integral direct images: base change, stalks and exactness (EB), naming the foundational owners. |
| 22.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | Board design, line 603 | Yes | Base curves and gauges; same R01 issue. |
| 22.4 | AdicEtaleGeometry §A1.0.4 | Main, `TauCetiRoadmap/AdicEtaleGeometry/README.md`, line 1648 | Yes | The henselian approximate-solutions clause allows nonnoetherian rings, requires a regular parameter and n > 2h, and gives precision n − h. |
| 22.4 | AdicEtaleGeometry §A1.17 | Package `additions/uniform-approximation-over-a-base.md`, line 1 | Yes | Presentation-dependent h works for every henselian base with regular p and precision n > 2h. |
| 22.4 | SchemeAndStackFoundations §0.12 | Main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 1292 | Yes | Henselization as the filtered colimit of étale neighbourhoods with the same closed fibre. |
| 22.4 | SchemeAndStackFoundations §0.13 | Main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 1393 | Yes | Ind-étale henselization is flat; regularity of the base parameter survives. |
| 22.4 | SchemeAndStackFoundations §0.14 | Main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 1445 | Yes | Henselian-pair characterizations and permanence, on the Mathlib HenselianRing carrier. |
| 22.4 | SchemeAndStackFoundations §5.14 | Package `additions/dilatations-of-a-section.md`, line 1 | Yes | Universal section dilatation, representability, good locus, zero scheme, regular-pair local form and flatness. |
| 22.4 | LefschetzPencilsAndVanishingCycles §2.5 | Main, `TauCetiRoadmap/LefschetzPencilsAndVanishingCycles/README.md`, line 1864 | Yes | Homotopic maps induce the same cohomology map over algebraically closed k with prime-to-characteristic torsion; applies to the cylinder and its open complement. |
| 22.4 | AdicSpacesPartIII §R2.1 | Main, `TauCetiRoadmap/AdicSpacesPartIII/README.md`, line 3466 | Yes | Adic local flatness criterion; the noetherian local case supplies Artin–Rees and separatedness in the tube argument. |
| 22.4 | EtaleCohomologyFoundations §0.7 | Main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 724 | Yes | Derived localization, supports, extension by zero and Mayer–Vietoris for arbitrary coefficient rings. |
| 22.4 | PurityForFlatCohomology §0.2 | Main, `TauCetiRoadmap/PurityForFlatCohomology/README.md`, line 952 | Yes | Étale excision for a map inducing an isomorphism on the reduced support, with the étale support formalism imported from EtaleCohomologyFoundations §0.7. |
| 22.4 | RankGapsOnThickCrosses Conventions (iii) | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 75 | Yes | Integral direct images: base change, stalks and exactness (EB), naming the foundational owners. |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 275 | Yes | Sheets and cover flags over arbitrary bases; d ≥ 2, flat boundary and marked corner fibres. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 603 | Yes | Gauges, base curves, families, attachment and split panel flags on the good locus of the ink. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 23.1 | RankGapsOnThickCrosses §1.2 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 140 | Yes | Degree-d split flags and panels, with d ≥ 2, flat structure map, regular x and finite flat boundary. |
| 23.2 | TwistedBundlesAndHermitianPencilsPartII §3.1 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 603 | Yes | Gauges, base curves, families, attachment and split panel flags on the good locus of the ink. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 23.2 | RankGapsOnThickCrosses §1.2 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 140 | Yes | Degree-d split flags and panels, with d ≥ 2, flat structure map, regular x and finite flat boundary. |
| 23.4 | RankGapsOnThickCrosses §1.2 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 140 | Yes | Degree-d split flags and panels, with d ≥ 2, flat structure map, regular x and finite flat boundary. |
| 23.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | Main, `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometryPartII/README.md`, line 35 | Yes | Curve degree is additive and multiplies by the degree of a finite surjective map; the divisor description gives nonnegativity for a nonzero section on the regular base curve. |
| 23.4 | SchemeAndStackFoundations §5.14 | Package `additions/dilatations-of-a-section.md`, line 1 | Yes | Universal section dilatation, representability, good locus, zero scheme, regular-pair local form and flatness. |
| 24.1 | RankGapsOnThickCrosses §1.1 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 109 | Yes | Flags, section-valued marks and pullback; zero divisors pull back. |
| 24.1 | RankGapsOnThickCrosses §1.2 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 140 | Yes | Degree-d split flags and panels, with d ≥ 2, flat structure map, regular x and finite flat boundary. |
| 24.2 | TwistedBundlesAndHermitianPencils §1.1 | Open pull request 7673, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, line 230 | Yes | Kummer boundary and its naturality, with n invertible. |
| 24.2 | TwistedBundlesAndHermitianPencils §4.3 | Open pull request 7673, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, line 726 | Yes | Relative groups, maps of pairs, pullback and the open–closed exact sequence. |
| 24.2 | TwistedBundlesAndHermitianPencils §4.4 | Open pull request 7673, `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/README.md`, line 776 | Yes | Curve-zero means vanishing after every smooth projective curve test; preserved by pullback. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.1 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 154 | Yes | Finite flat covers and spectral covers of monic books, with arbitrary base change. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 275 | Yes | Sheets and cover flags over arbitrary bases; d ≥ 2, flat boundary and marked corner fibres. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.2 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 452 | Yes | Clause (d) positions a smooth projective integral surface birationally in degree p^e + 1. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.3 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 544 | Yes | Projected spectral sheet and a comparison isomorphism near both corner fibres. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 603 | Yes | Gauges, base curves, families, attachment and split panel flags on the good locus of the ink. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.2 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 682 | Yes | Clause (d) joins two spectral sheets of the same degree over ℙ¹, with distinct marked places. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §4.3 | `packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, line 919 | Yes | Clauses (b), (d), (e) supply the lattice and the smooth endpoint in degree p^e + 1 over the finite-field algebraic closure. R01 concerns the unsigned prerequisite syntax, not the supplied mathematics. |
| 25.1 | RankGapsOnThickCrosses §1.2 | Open pull request 7685, `TauCetiRoadmap/RankGapsOnThickCrosses/README.md`, line 140 | Yes | Degree-d split flags and panels, with d ≥ 2, flat structure map, regular x and finite flat boundary. |
| A1.17 addition | AdicEtaleGeometry §A1.0.4 | Main, `TauCetiRoadmap/AdicEtaleGeometry/README.md`, line 1648 | Yes | The henselian approximate-solutions clause allows nonnoetherian rings, requires a regular parameter and n > 2h, and gives precision n − h. |
| F.2.8 addition | EtaleCohomologyFoundations §0.7 | Main, line 724 | Yes | Derived localization and support triangles for arbitrary coefficients. |
| F.2.8 addition | EtaleCohomologyFoundations §F.0.4 | Main, lines 442 onward | Yes | Universal-homeomorphism equivalence, without noetherian or invertibility restrictions. |
| F.2.8 addition | EtaleCohomologyFoundations §F.2.1 | Main, line 858 | Yes | D⁺ torsion proper base change, including the geometric-stalk form. |

The other repairs are Checks and examples with unchanged internal prerequisites. The addition still states the full D⁺ theorem. Nothing about the repairs introduces a new generic carrier, computational algorithm, cycle, later supplier or second plan of a roadmap on main. This package is not a second copy of a main folder. The three general additions retain their distinct owners; the local regular-pair algebra is explicitly imported, also appearing in PerfectoidQuotientsPartII §Q7.5, lines 815–824. The dilatation numbering collision with another subject is C01, not an unowned prerequisite.

The current main sections opened for transport and depth include EtaleCohomologyFoundations §§0.7, F.0.2, F.0.4, F.2.1, F.2.3 and F.7; SchemeAndStackFoundations §§0.12–0.14, 2.2, 2.11 and 4.13; EtaleDualityAndPerverseSheaves §4.1; AdicEtaleGeometry §A1.0.4; LefschetzPencilsAndVanishingCycles §2.5; PurityForFlatCohomology §0.2; AdicSpacesPartIII §R2.1; AlgebraicModuliForArithmeticGeometryPartII §0.1; and PerfectoidQuotientsPartII §Q7.5. The open base roadmap's §4.4 still defines curve-zero by all smooth projective curve tests, and RankGapsOnThickCrosses §§1.1–1.2 still supply marks and panels with d≥2. These are imported objects, not new declarations of this package.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, ResolutionInPositiveCharacteristic, MinimalModelProgramDictionary, EtaleDualityAndPerverseSheavesPartII, DeligneWeightsAndPurityPartII and CrystallineCohomologyPartII. Relative classes and curve-zero belong to the first; flags and panels to the second; principal laws on thickenings to its Part II. General curve normalization is SchemeAndStackFoundations §4.13. The remaining scopes concern resolution, birational models, excellent duality, weight-monodromy or Witt cohomology and supply no competing ownership of this deformation construction.

The four summary headlines are descent, extension, depth and geometric deformation. Suggested.lean additionally explains the omitted travel theorem. Its module docstring names the missing relative pullback, supported restriction and panel/deformation interfaces. At the pin, `TauCeti/CategoryTheory/Sites/SheafCohomology/Relative.lean:267` defines relativeH' as Ext for a morphism in one site; its map at line 415 takes a commutative square in that same site. It does not supply the arbitrary change-of-small-étale-site map required here. `TauCeti/AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean:77` defines the extension-by-zero functor, with its adjunction at line 82; its presence alone does not give that missing comparison. No stand-in headline has been inserted.

Elaboration of `packages/TwistedBundlesAndHermitianPencilsPartIII/Suggested.lean` with `lake env lean` from the pinned content checkout exited 0, with no output or warnings. No preliminary build was required. The file has zero named declarations, zero sorried theorems, no sorry'd data and no set_option. Thus the all-declarations signature comparison and all-theorems one-tactic probe each have zero cases. Metadata has `topic = "math.AG"` and `core = true`.

Dependency check on the actual README:

```text
depcheck: 74 roadmaps, 270 edges, 0 problem(s)
```

Section check on the actual README:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 825b153); RankGapsOnThickCrosses (#7685 at 2ce376f)
sections: 0 finding(s) against 320ecc716bb8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line appeared. These successful checks are recorded without treating them as a waiver of R01. A second section check, with only the 34 bare Part II citations signed, reproduced 18 unresolved Part II prerequisites. One representative output and its summary are:

```text
UNRESOLVED: TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/README.md:648: TwistedBundlesAndHermitianPencilsPartII §1.2: no roadmap has that name
sections: 18 finding(s) against 320ecc716bb8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The other unresolved entries are the Part II Needs of 20.5, 21.1, 21.3, 21.4, 22.3, 23.1, 23.2 and 25.1. This confirms the repair's tooling observation without accepting its unsigned workaround.

Downstream use: descent, 6 clauses: algebraically closed field and finite morphism → 18.2; projective integral surface and integral boundary curve → 18.1's geometry as retained by 18.2; inverse-image boundary → 18.2; open isomorphism meeting boundary → 18.2; curve-zero input → base roadmap §4.4; relative preimage → 17.4–17.5 and 18.2's absolute lift and H¹ boundary correction.

Downstream use: coefficient-uniform travel, 6 clauses: distinct docks and smooth endpoint → 23.1 and Part II §3.1; fixed path and cost → 23.4 steps 1–4; cover at each invertible n → 19.2; hull → 21.4; degree bound → 23.4 step 6 and AlgebraicModuliForArithmeticGeometryPartII §0.1; onto evaluation → 22.2–22.4 and 23.4 step 10.

Downstream use: geometric deformation, 7 clauses: finite-field algebraic closure and smooth projective integral surface → 25.1; birational smooth panel → Part II §2.2(d); marked local isomorphisms → Part II §2.3 and 24.1; endpoint lattice → Part II §4.3(b),(d),(e); connecting pencil → Part II §3.2(d); data fixed for all t → 23.3 and 24.1; transport of every curve-zero class → 18.1, 23.3 and 24.2.

The ten-section filed correspondence of board issue 40712 remains: 17→17.1–17.6; 18→18.1; 19→19.1; 20→20.1–20.5; 21→21.1–21.4; 22→22.1–22.4; 23→23.1–23.3; 24→24.1–24.2; 25→25.1; 26→Scope and ownership. The repair changes examples and source interpretation, not the filed transport/depth/deformation statements or their statuses. The finite-field forms remain beside the added general forms 18.2, 19.2 and 23.4.

Filed text: 10 sections compared using the earlier correspondence and the repaired passages; departures: none.

### Beyond the filed text

The new real-conic negative control and the corrected explanation of Reg are sound. The earlier additions remain the three general-form targets, the three supplier additions, proof routes, Checks and pin-interface explanations; none of this repair replaces a filed headline.

Source independence: the fifteen sampled targets and five additional formal-source passages (17.1, 17.2, 17.3, 18.1 and 20.2), plus the repaired proper-excision route, were compared with OAI26lib and StacksEtale. No copied exposition was identified. OAI26lib has the largest share, 30 of 30 numbered-target Locator paragraphs. The earlier contents comparison is retained: the three mathematical stages depend on transport, section division/supports and final assembly, rather than reproducing the source's individual file organization.

Research link: OAI26lib Main.lean assembles the deformation statement from transport, the pencil and the endpoint. The README identifies this as an input to the surface exclusion statement and thence the Tate conjecture for divisors and function-field Birch–Swinnerton-Dyer, as in OpenAI's 2026 release. This describes the stated research programme, not an independent certification of its final proof.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions…”, covers the OpenAI Lean collection's deformation, transport and depth constructions despite its non-refereed status. The field is algebraic geometry; the source assembly serves the surface Tate programme. Schemes, line bundles and étale cohomology are native at the pins; the comparisons and geometric structures are named supplier work.

## Not verifiable

- The external OpenAI formalization was read, not built. Its source declarations and assembly terms are evidence for the filed status, not a claim of interoperability with the pinned Tau Ceti environment.
- Part II is available as a board design, but the current roadmap resolver reports no main or open-pull-request roadmap of that name. R01 identifies the remaining document correction; resolution of the board visibility limitation is an infrastructure matter.
- The unchanged MRR20 and Elkik source checks, and the manuscript contents comparison, are inherited from the preceding review, not newly certified here. Their earlier computed addition rows are retained; this round changed neither addition's mathematics nor those locators.

Automatic checks set aside as false positives: the apparent requirement to depend on pull request 6898 for SchemeAndStackFoundations §5.14 is not applicable: this package supplies its own, different addition. The shared number is C01. F.2.8 and A1.17 are also supplied additions, not missing sections.

## Source issues

- none

## For the human reviewers

- OAI26lib and OAI26TCD are non-refereed release sources covered by scope decision 1. Their licences were not independently adjudicated; Suggested.lean contains no copied external declaration.
- R01 re-raises the repair's F01: the board design exists, but the resolver cannot see it. A maintainer should resolve that infrastructure conflict while preserving explicit section citations in the mathematical text.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "3c9022b95992a9be170f2055533604e4b7734192", "job": "REV-PKG-TwistedBundlesAndHermitianPencilsPartIII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->

# Review of SurfaceSubgroupsOfHyperbolicThreeManifolds (pull request #7242 at 77b6e6a)
**Verdict:** needs changes

**Summary.** Changes are needed, for three findings. The two findings of the previous review (the domain of skew pants and the sign of the formal feet) are repaired, and so are its small corrections and format notes. The new Layer 0 brings the three findings: §0.7 plans again the modulus and removability theorems that PlanarQuasiconformalMaps, now on main, states; §0.3 asserts that the boundary of every convex hull is a complete hyperbolic surface, which fails for two points; and §11.8 applies the quasi-Fuchsian criterion of §11.4, stated for compact boundary, to a manifold whose boundary has cusps. There are five small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — §0.7 plans again the moduli of ring domains, their quasi-invariance and the removability theorem, which PlanarQuasiconformalMaps on main already states

A roadmap on main is cited, not planned a second time: as written, two roadmaps ask an implementer for the same three theorems, and the *Needs:* lines of §§3.6 and 6.2 carry no edge to the roadmap that owns them.

§0.7 (lines 409–426) says "These statements belong in PlanarQuasiconformalMaps §§1.3, 2.4, 3.1 and 6.1, which state them in general" and then "Prove:", with a route for removability. PlanarQuasiconformalMaps is on main (it arrived after this branch left main). Its §1.3 defines the modulus of a ring domain and proves `mod{r < |z| < R} = log(R/r)/(2π)`, monotonicity and Teichmüller's extremal problem with `log(1 + P) < 2π mod T(P) < log(16(1 + P))`; its §2.4 proves `mod(A)/K ≤ mod(f(A)) ≤ K mod(A)`; its §6.1 proves removability of closed sets of σ-finite length, points, segments and circles among them, by the same absolutely-continuous-on-lines route that §0.7 sketches. Every item of §0.7 is one of these.

The smallest change: merge main into the branch; in §0.7 replace "Prove" and the route by a sentence that the section states, for use in §§3.6 and 6.2, what PlanarQuasiconformalMaps §§1.3, 2.4, 3.1 and 6.1 prove (as §4.1 does for §0.10), and put those sections on its *Needs:* line beside TeichmullerGeometry §7.4. The two Checks can stay. The sentence of *Scope and ownership* on Layer 0 then lists §0.7 under what is not owned here.

## R02 (P2) — §11.8 applies the second item of §11.4 to `Z′`, whose boundary is not compact, while that item assumes compact boundary

The last step of §11.8 rests on a statement whose hypothesis it does not meet, so the quasi-Fuchsian conclusion for the surface of one immersed slope is unsupported as written.

§11.4 (line 2232) states Cooper–Futer's Theorem 2.2 for "a convex hyperbolic 3-manifold of finite volume with compact nonempty boundary", and its route uses the compactness: `Γ_Y` is geometrically finite "since `Th₁(Y)` … has finite volume". Step 9 of §11.8 (line 2594) says "`Z′` is convex of finite volume with `∂Z′ ≠ ∅` … so `H = π₁E` is quasi-Fuchsian by §11.4, second item". But step 8 (line 2581) takes "a component of `∂Z′` with a cusp": the special cusps `Ŵ′, Ŵ″` lie in no rank-two cusp, so `∂Z′` runs out the rank-one ends and is not compact. Cooper–Futer's Theorem 2.2 (p. 5 of arXiv v3) assumes only `∂Y ≠ ∅`, and the end of their proof of Theorem 7.3 applies it to exactly this `Z′`; their proof goes through the covering theorem, not through `Th₁(Y)`.

The smallest change: in §11.4 replace "compact nonempty boundary" by the hypothesis the route uses, "nonempty boundary, with `Th₁(Y)` of finite volume" (automatic when `∂Y` is compact, which is the case of §11.5), and in step 9 of §11.8 say why `Th₁(Z′)` has finite volume (the thickened pieces of the modified prefabricated manifold are again finite-volume pieces of the same kind).

## R03 (P2) — §0.3 asserts that `∂CH(A)` is a complete hyperbolic surface for every closed `A` with at least two points; for `A = {0, ∞}` it is a geodesic line

The item is a target of Layer 0 at the generality of the section's opening sentence, and at that generality it is false.

Line 248: "`∂CH(A)` is a complete hyperbolic surface in its path metric". For `A = {0, ∞}`, `CH(A)` is the vertical axis over `0`, with empty interior, so its boundary in `ℍ³` is the axis itself. For `A` three points it is an ideal triangle, a surface with geodesic boundary. The section's own second Check says that `CH(A)` has empty interior for every `A` in a round circle. Thurston's notes, §8.5, in the paragraph before Proposition 8.5.1, make the statement for "any closed set" as well; the text has taken over that imprecision.

The smallest change: "when `A` is not contained in a round circle, `∂CH(A)` is a complete hyperbolic surface in its path metric", which is the case §8.3 uses; the two-point hull would make a negative-control Check.

## C01 — The labels (2) and (4) of §0.4 read as Kapovich–Liu's numbering, in which the compact noncuspidal core is (3)

Lines 305–309 cite "Kapovich–Liu, Theorem 1.4" and then list "(2) the part of `CH(Λ(Γ))` outside … horoballs … is compact modulo `Γ`; (4) …". In Theorem 1.4 of that paper (p. 2) item (2) is the conical or bounded parabolic condition, the definition used here, and the compact noncuspidal core is item (3); (4) agrees. §§0.6, 7.3 and 11.4 then cite "§0.4, (2)" and "(4)". Call the first one (3), or say that the labels are this roadmap's own.

## C02 — Several cited theorems of §§0.8, 0.13 and 0.14 carry an author and no theorem number

§0.8 cites "Bers–Royden; Mañé–Sad–Sullivan, the λ-lemma; Slodkowski", "Tukia–Väisälä" and "Douady–Earle" (lines 440–457) with no theorem or section; §0.13 "M. Hall" (line 606); §0.14 the enclosing theorem by two monographs with no number (line 644). A reader cannot find the statement whose hypotheses are restated. Give each its theorem number, as the other sections of Layer 0 do.

## C03 — The first Check of §0.8 illustrates the dilatation bound on an elementary group, outside the item's hypothesis

Line 463 takes `Γ = ⟨z ↦ 2z⟩`, while the item is for non-elementary `Γ`. The computation is right (`|μ| = |t|/|2 + t|`), and the bound holds there; say that the example is elementary and shows the bound only, or use a Schottky group.

## C04 — "`Γ_Y ≤ Γ` being torsion-free" in §11.4 names a `Γ` that the item does not have

Line 2238: the item is about an abstract convex `Y`, with no lattice `Γ` in its statement. What §0.11 needs is that `Γ_Y = π₁Y` is torsion free, which holds because `Y` is a manifold. Say that.

## C05 — In §8.4, "rejoinings lift through covers" states Lemma 4.1 of the counting paper in the wrong direction

Line 1755. The lemma (p. 17) starts from a rejoining of the covering surface and produces a rejoining of the covered one, so that the rejoined surfaces cover: rejoinings descend. The proof of Theorem 4.2 uses it in that direction.

## N01 — The four conditions of §0.6 are numbered (1), (2), (3), (5)

Lines 371–376 skip (4); number them consecutively or say whose numbering it is.

## Previous findings

- R01 — repaired: §1.2 now reads "for a real `r > 1` and every `(h₀, h₁, h₂) ∈ ℂ³` with `|h_i − r| < 1` there is a skew pair of pants", and §1.3 "holomorphic in `(z, w) ∈ D_r^𝒞 × ℂ^𝒞`"; the degenerate triple is a Check. §3.8 (`|hl − R| < ε₀ ≤ 1`) and §8.3 lie in the new domain.
- R02 — repaired: §2.2 now reads "the unique `α′_±` with `α′_+ − α_+ = α_− − α′_−` of modulus less than `1` and `α′_+ − α′_− = hl(γ)`", for `R ≥ 3` and lifts within `1` of `R`.
- C01 — repaired: "No representation is `(R, 0)`-good, the inequalities being strict" (§2.4); "the five comparisons of Theorem A.25 are exact" (§3.3).
- C02 — repaired: §8.4 states "if `γH₁γ⁻¹` is commensurable with `H₂` … then `γH₁γ⁻¹ = H₂`".
- C03 — repaired: §11.2 has `R̂ = π/sinh(ε/4) + ε/2`.
- C04 — repaired: §8.3 describes Lemma 3.3 as the distance statement for sparsely bent pleated planes.
- C05 — not repaired: deferred (D01)
- N01 — repaired: the three sentences now say "the route is that of".
- N02 — repaired: the Dependencies of Layer 11 cite sections.
- N03 — repaired: §8.2 names both helper definitions.

## Deferred findings

- D01 — stands

## Verified sound

Abbreviations: KW Kahn–Wright (arXiv 1809.07211v2), KMS Kahn–Markovic, surface paper (arXiv 0910.5501v5), KMC the counting paper (arXiv 1012.2828v1), CF Cooper–Futer (arXiv 1705.02890v3), BC Baker–Cooper (arXiv 1408.4691v2), HR Hruska (arXiv 0801.4596v3), KL Kapovich–Liu (arXiv 1801.08239v3), TN Thurston's notes, PQM PlanarQuasiconformalMaps, CGGD CoarseGeometryOfGroupsDictionary, CZCC CATZeroCubeComplexes.

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| 0.1 complex length (Checks) | `diag(2, 1/2)`; `diag(2i, −i/2)` | `tr² = 25/4 = 4cosh²(log 2)`; `tr² = −9/4`, `2 + 2cosh(log 4 + iπ) = 2 − 17/4` | holds |
| 0.2 limit set, definition | `⟨z ↦ 2z⟩`, `⟨z ↦ z + 1⟩`, finite group, `PSU(2)` | orbit accumulation in `Ĉ`: `{0, ∞}`, `{∞}`, `∅`, `Ĉ`; CGGD §5.1 has the same `AccPt` body as the Lean definition | holds |
| 0.2 quasi-Fuchsian | TN Def. 8.7.1, Prop. 8.7.2; KL p. 2, footnote 2 | 8.7.1 asks only `L_Γ ≈ S¹`, README adds the two clauses and says so; 8.7.2 (i) ⇒ (iii) for torsion-free groups | holds |
| 0.3 boundary of the hull | `A = {0, ∞}`; three points; `ℝ̂` | axis (a line); ideal triangle with boundary; plane | R03 |
| 0.3 Carathéodory constant | ideal tetrahedron | `log(1 + √2) + ½ log 3 = 1.43068`; inradius `artanh(1/2) = ½ log 3` | holds |
| 0.4 geometric finiteness | `ℤ[i]` translations; fibre subgroup; KL Thm 1.4 | `(Λ ∖ {∞})/Γ_∞ = ∅` compact; `Λ = Ĉ` with infinite volume so (4) fails; KL (3) is the compact core | holds; C01 |
| 0.5 Checks | path along the axes in `ℝ²`; circle of length `ℓ` | `(√2, 0)`-quasi-geodesic at distance `n/√2`; triangles `ℓ/4`-slim, loop `ℓ/2`-local geodesic | holds |
| 0.6 Checks | `⟨z ↦ z + 1⟩` | `cosh d = 1 + n²/2 = cosh(2 arsinh(n/2))` | holds |
| 0.7 moduli and removability | PQM §§1.3, 2.4, 6.1 on main | same statements, same bound `log 16(1 + P)`, same route | R01 |
| 0.8 Check | `f_t = z·|z|^t` | `f_t(2z) = 2^{1+t} f_t(z)`; `|μ| = |t|/|2 + t|`; group elementary | holds; C03 |
| 0.11 pleated surfaces; subgroups | TN §8.7 (c), Defs 8.8.1, 8.10.1; Canary §8 after Cor. 8.1 | spiralling leaves have distinct ends (a common fixed point forces commuting images, against injectivity); Canary states the infinite-volume form | holds |
| 0.13 Checks | `⟨a²⟩ ≤ F(a, b)`; `BS(1, 2)`, `x = t⁻¹at` | `x² = a`; image of `a` of odd order `n`, `x = a^{(n+1)/2}`; `x = 1/2 ∉ ℤ` in `ℤ[1/2] ⋊ ℤ` | holds |
| 1.2 perfect pants (Check) | `h_i = R` | `cosh a − 1 = 1/(cosh R − 1)`, so `sinh(a/2) = 1/(2 sinh(R/2))` | holds |
| 1.2, 1.3 domain | polydisc `|h_i − r| < 1`, `r > 1` | `Re h_i > 0`, `|Im(h₀ ∓ (h₁ ± h₂))| < 3 < π`; degenerate triple outside | repaired |
| 1.4 frames | KW Lemmas A.8–A.10, (A.3.1) | statements agree; `(gu) → (gv) = u → v` | holds |
| 2.2 formal feet | `α₊ = 0`, `α₋ = −R − 0.1`, `hl = R`; uniqueness | `d = −0.05`; other solutions differ by `πik + m·hl`, of modulus ≥ 2 for `R ≥ 3` | repaired |
| 2.2 rung length (Check) | `R = 10` | `ℓ = 9.6773375`, `R − 2 log sinh 1 = 9.6771213`, difference `4.7616 e^{−R}`, `2cosh² 1 = 4.7622` | holds |
| 2.3 assemblies | KW §§2.3–2.5; one pants | `τ(α₊) = σ(α)₋`, `τ(α₋) = σ⁻¹(α)₊` as in §2.5; three cuffs have no fixed-point-free involution | holds |
| 3.1 matrix products | KW Thm A.1; `n = 1`, `b = 0` | README's `X` is KW's `Y` up to sign; conjugation by `θ(π/2)` carries one product to the other, norm unchanged; bound `12e^{A+2B}Bε` | holds |
| 3.4 bounded distortion | KW Thm A.18 | quantifiers "for all `D` there are `C, R₀`, for all `ε`" agree | holds |
| 4.1 counts | KW (3.1.1), Lemma 3.1 | `c_ε ε² e^{4R}/R`; `C R e^{−2h}`, empty for `h ≤ ½ log R` | holds |
| 5.2 Check | torus `ℂ/(2πiℤ + Rℤ)`, band | `4π/(πR) = 4/R = 4a/|T|` with `a = 2π` | holds |
| 5.3 matching | KW Thms 5.7, 5.1, 5.2 | `η ≥ 8Rδ`; error `ε/R`; `|A′| < C′R⁻³|Π|/|Γ|` | holds |
| 5.4, 6.5 surface subgroup theorem (Lean) | torsion; trivial tactics | Selberg through `Ad` into `GL(6, ℝ)`; not closed by `rfl`, `simp`, `infer_instance`, `trivial` | holds |
| 7.1 ubiquity (Lean) | `U = Ĉ`; `z, w ∉ U` | second clause empty; `z, w ∈ Ω(H) ∖ C` so both sides defined | holds |
| 7.2 separation (Lean) | `z ≠ w` | bisector circle and `U` missing `z, w` give it from 7.1 | holds |
| 8.1 pleated surfaces | noninjective `ρ` through `ℤ` | pinched curve: no lower bound on the injectivity radius | holds |
| 8.4 maximal subgroups | KMC Lemma 4.1, Thms 4.1, 4.2; genus | `χ = 2n(2 − 2g₀)`, `g_n = 2n(g₀ − 1) + 1`; source prints `n(2g₀ − 1)` | holds; C05 |
| 8.5 count (Lean) | infinite class set; class map | `Nat.card = 0` is excluded by `Finite`; conjugate implies equivalent, so `s₁ ≤ s₂`; `(n!)^{4g₀−4}` against `(c g_n)^{2g_n}` differ by `C^n` | holds |
| 10.3 Ehrenpreis (Lean) | `H_i = 1`; `K = 1` | trivial subgroup has `relIndex = 0`, excluded; `K > 1` strict | holds |
| 11.4 type-preserving groups | HR Thm 5.2, Thm 7.2, proof of Prop. 7.1; CF Thm 2.2 | uniqueness of the boundary as combined there; CF assumes `∂Y ≠ ∅` only | first item holds; R02 |
| 11.6 prescribed cusp (Lean) | torsion in `Γ` | `g^k` lies in a torsion-free subgroup of finite index | holds |
| 11.7 peripheral walls | HR Cor. 1.6; coordinate slopes of `ℤ²` | (1) ⇔ (3); lines `x = k + ½`, `y = k + ½`, square tiling | holds |
| 11.8 one immersed slope (Lean) | CF Thm 7.3, Prop. 7.2, proof; BC Thms 3.4, 2.16, Prop. 1.6, Cor. 1.4; `m = 0` in the Lean | `∂Z′` has rank-one cusps; `(γhγ⁻¹)ⁿ = 1` impossible for parabolic `h` | R02 |

Downstream use: every lattice of `PSL(2, ℂ)` contains a quasi-Fuchsian surface subgroup, 4 clauses: lattice → Tau Ceti `Subgroup.IsCofiniteKleinian`; surface group of genus ≥ 2 → Tau Ceti `SurfaceGroup.Orientable`; quasi-Fuchsian → §0.2 and `IsQuasiFuchsian`; existence → §§5.4, 6.5.

Downstream use: the hypothesis of CZCC §9.3 for closed `M`, 5 clauses: finitely generated `G` → §0.4; `∂G = Ĉ` → §0.6; quasiconvex `H` → §7.3 with CGGD §4.2; `H`-wall of CZCC §8.1 (union, invariance, `H`-finite intersection and frontier) → §7.3, fourth item; `u ∈ ΛU ∖ ΛV`, `v ∈ ΛV ∖ ΛU` → §7.3 with §7.2.

Downstream use: the two hypotheses of RelativelyHyperbolicGroupsAndDehnFilling §12.3 for cusped `M`, 3 clauses: quasi-isometrically embedded `H_i` → §11.7, first item; separation → §7.3; proper action of each cusp group on its restricted walls → §11.7 with §11.6.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | KleinianGroups §§0.1, 0.2, 0.4 | yes | yes | Möbius action, stabilizer `SU(2)`, isometries, distance |
| 0.1 | CoarseGeometryOfGroupsDictionary §§3.1, 3.2 | yes | yes | slim triangles with the constant `log(1 + √2)`; bordification |
| 0.1 | GeometricTopology §7.1 | yes | yes | hyperbolic manifolds as quotients |
| 0.2 | CoarseGeometryOfGroupsDictionary §§5.1, 5.2 | yes | yes | `limitSet` by `AccPt` of an orbit; convergence actions; conical points |
| 0.2 | KleinianGroups §§1.1, 1.3 | yes | yes | proper discontinuity; covolume |
| 0.2 | GeometricTopology §7.3.1 | yes | yes | equivariant families of horoballs |
| 0.2 | TeichmullerGeometry §7.4 | yes | yes | quasiconformal maps on Riemann surfaces |
| 0.3 | CATZeroSpaces §§1.1, 3.3 | yes | yes | CN inequality; nearest-point projection onto complete convex sets |
| 0.3 | RealSemisimpleLieGroups §5.4 | yes | yes | Hessian of the squared distance at least `2g` |
| 0.3 | GeometricTopology §7.1 | yes | yes | Cartan–Hadamard property |
| 0.4 | GeometricTopology §§7.3, 7.3.1 | yes | yes | Margulis lemma, torus cusps, horoball families |
| 0.4 | CoarseGeometryOfGroupsDictionary §5.4 | yes | yes | geometrically finite convergence actions, three-point hypothesis |
| 0.4 | FuchsianOrbifoldsPartII §0.3 | yes | yes | Nielsen core compact after removing cusp horodiscs |
| 0.4 | KleinianGroups §1.3 | yes | yes | cofiniteness |
| 0.5 | CoarseGeometryOfGroupsDictionary §§1.2, 1.3, 1.4, 3.1, 3.2, 3.3 | yes | yes | headings read for 1.2–1.4 and 3.3; definitions only are used |
| 0.6 | CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 4.2, 5.4 | yes | yes | §4.2: quasiconvex iff quasi-isometrically embedded in hyperbolic groups |
| 0.7 | TeichmullerGeometry §7.4 | yes | yes | the owner of the section's theorems is not cited: R01 |
| 0.8 | TeichmullerGeometry §§5.2, 7.4 | yes | yes | Douady–Earle extension and its conformal naturality |
| 0.12 | GeometricTopology §§5.2, 7.3 | yes | yes | Dehn filling; hyperbolic Dehn surgery theorem |
| 0.14 | GeometricTopology §§8.1, 8.3, 8.3.1 | yes | yes | Dehn's lemma; incompressible surfaces; boundary patterns |
| 1.3 | TeichmullerGeometry §§7.2, 7.3 | yes | yes | headings read; twist coordinate, Fenchel–Nielsen homeomorphism |
| 1.5 | TeichmullerGeometry §7.3; FuchsianOrbifolds §1.3 | yes | yes | headings read; coarse quotient |
| 3.6 | TeichmullerGeometry §§5.2, 7.4 | yes | yes | as for 0.8 |
| 5.2 | GeometricMeasureTheory §2.4 | yes | yes | coarea formula for Lipschitz maps with a weight |
| 5.4 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | Selberg's lemma for finitely generated subgroups of `GL_ι(F)` |
| 6.2 | TeichmullerGeometry §7.4 | yes | yes | normal-family compactness is named in its §7.5 as §7.4's |
| 7.3 | CoarseGeometryOfGroupsDictionary §4.2 | yes | yes | as for 0.6 |
| 7.3 | CATZeroCubeComplexes §§8.1, 9.2, 9.3 | yes | yes | at its open head: `H`-walls, walls at infinity, the criterion |
| 10.1 | CoarseGeometryOfGroupsDictionary §4.2; TeichmullerGeometry §5.2 | yes | yes | realization of isomorphisms by diffeomorphisms |
| 10.3 | TeichmullerGeometry §§4.5, 7.4 | yes | yes | uniformization |
| 11.1 | GeometricTopology §7.1 | yes | yes | |
| 11.5 | GeometricTopology §8.1 | yes | yes | Alexander's theorem |
| 11.6 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | |
| 11.7 | CATZeroCubeComplexes §§8.1, 8.2 | yes | yes | properness from the number of separating walls; its `ℤ × 0` Check |
| 11.8 | GeometricTopology §8.1; BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | Dehn's lemma |

- Source locators checked against the text: 46, in 9 sources (KW 14, KMC 6, KMS 4, CF 6, BC 8, HR 4, KL 2, Canary 1, TN 7; the extra ones beyond the sample are KMS Theorem 4.2 and Lemma 4.4 for §0.9).
- Cross-roadmap citations resolved: the 35 rows above against main and the merge base, and in prose CATZeroCubeComplexes §8.2's Check, RelativelyHyperbolicGroupsAndDehnFilling §§12.2 and 12.3, GeometricallyFiniteKleinianGroups §5.3, TamenessAndTheCoveringTheorem §8.2 and AmenableGroups §8.2, each present. The layers named by the fourteen "These statements belong in" sentences exist with those subjects.
- Library declarations: the build elaborates the file's eleven imports; CGGD §5.1's `limitSet` body compared with the Lean `limitSet`.
- Elaboration: `lake env lean` of `Suggested.lean`: seven `sorry` warnings and nothing else. One-tactic probe on a copy of the file (`rfl`, `simp`, `infer_instance`, `trivial`): none of the seven theorems closes. Elaborated types of all 18 declarations compared with the README: each theorem carries its lattice hypothesis as an explicit binder; nothing changed.
- Dependency check: `depcheck: 59 roadmaps, 210 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 328cbd6e9868`. The check of supplier lists reports `0 problem(s)`.
- Nothing changes outside the roadmap folder. Title and description agree with the head: the supplier lists, the Layer 0 list and the two consumers are those of the README.
- Overlap check: read GeometricallyFiniteKleinianGroups, VirtualPropertiesOfThreeManifoldGroups, HomogeneousDynamicsOnHyperbolicManifolds (open); TeichmullerGeometry, CoarseGeometryOfGroupsDictionary, PlanarQuasiconformalMaps (main). Moduli of ring domains and removable sets: owner PlanarQuasiconformalMaps (R01). Limit sets, convex hulls, geometric finiteness, mixing and connection counts: owners the open roadmaps that each section of Layer 0 names, restated here in the form used. Walls of quasi-Fuchsian subgroups and peripheral walls: owner this roadmap; VirtualPropertiesOfThreeManifoldGroups restates them and says they belong here.

Source independence: 26 passages compared with 9 sources, none shared beyond formulas and statements the mathematics forces; largest share Kahn–Wright, 96 of about 245 source mentions; contents compared with Kahn–Wright: independent (its Appendix A is Layer 3, before its §3 in Layer 4; its §2 is split between §1.5 and Layer 2; its §§3.4, 4, 5.3 and 5.4 form Layer 6; the order is forced by the *Needs:* lines of Layers 3–6).

Research link: Layers 3–7 are Kahn–Markovic's surface subgroup theorem (2012), its cusped and ubiquitous forms (Kahn–Wright 2021; Cooper–Futer 2019) and the walls that Bergeron–Wise (2012) turn into cubulations, on the way to Agol's virtual Haken theorem. Layers 9–10 are the Ehrenpreis conjecture (Kahn–Markovic 2015). This rests on the README Summary and on KW §1.

Scope: mainstream mathematics — Kahn–Markovic, Ann. of Math. 175 (2012) and 182 (2015), and Geom. Topol. 16 (2012); Kahn–Wright, Duke Math. J. 170 (2021); Cooper–Futer, Geom. Topol. 23 (2019); Bergeron–Wise, Amer. J. Math. 134 (2012). Venues verified from Crossref and arXiv journal references. No cited author matches the pull request's author.

## Not verifiable

- Scott, *Subgroups of surface groups are almost geometric*, Lemma 1.4 (§0.13): the journal copy is paywalled and no open copy was fetched; the proof written in §0.13 was checked on its own.
- Müller–Puchta (§8.5) and Gitik–Mitra–Rips–Sageev, Lemma 2.9 (§0.6): publisher copies only; the statements were checked for consistency (`⟨a²⟩ ≤ F(a, b)`; the count against `(c g_n)^{2g_n}`), not at their locators.
- Tukia–Väisälä, Douady–Earle, Bers–Royden, Slodkowski, Johannson, Jaco–Shalen, Ahlfors and Lehto–Virtanen (§§0.7, 0.8, 0.14): not read; §§0.8 and 0.14 give no theorem numbers to check (C02).
- Fenchel, Kourouniotis, Tan (§§1.2–1.3): not read, as before.
- The third Check of §1.2 (which shift by `iπ` the second conjugacy class realises for the sample triple) was not recomputed this round.
- Kahn–Markovic's Ehrenpreis paper was not opened again; the locators of Layers 9 and 10 are unchanged since the reviews that read them.

## Source issues

Source ids: KMCounting = arXiv 1012.2828v1, ThurstonNotes = *The Geometry and Topology of Three-Manifolds*, electronic version 1.1; pages are those printed in these versions.

- **Error** in ThurstonNotes at §8.5, the paragraph before Proposition 8.5.1: the source says the boundary of the hull of any closed subset of the sphere is a complete hyperbolic surface; it should be for sets not contained in a round circle, two points giving a line; affects a stated result.
- **Error** in KMCounting at §1, p. 1: the source says `s₁` counts surface subgroups modulo commensurability, which is infinite; it should be modulo commensurability and conjugacy; affects a stated result.
- **Error** in KMCounting at §4.2, p. 19: the source says `g_n = n(2g₀ − 1)`; it should be `2n(g₀ − 1) + 1`, by Euler characteristic; affects the proof.
- **Error** in KMCounting at Theorem 4.3, p. 19: the source says maximal degree-`n` covers number `(n!)^{g₀−2}(1 + o(1))`; pairs of them then fall short of `(c g_n)^{2g_n}`, and the exponent should be `2g₀ − 2`; affects the proof.

## For the human reviewers

- none

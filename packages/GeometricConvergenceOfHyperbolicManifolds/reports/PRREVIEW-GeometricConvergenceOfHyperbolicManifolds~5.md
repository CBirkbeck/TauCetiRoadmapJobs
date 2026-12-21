# Review of GeometricConvergenceOfHyperbolicManifolds (pull request #7235 at bd504db)
**Verdict:** needs changes

**Summary.** Changes are needed: the ordinal-index formula omits index zero, the filling argument incorrectly makes the core rotation tend to zero, and the convergence arguments use a false assertion about closed cutoffs. Four further mathematical sentences need correction, two targets duplicate existing owners, and one proof prerequisite is missing from its section's dependencies: ten findings altogether. There are two small corrections and no format notes. Several cited texts could not be read legally, so their locators remain for human verification.

## R01 (P2) — The ordinal formula excludes the least volume

The formula in §6.3 item 7, `TauCetiRoadmap/GeometricConvergenceOfHyperbolicManifolds/README.md:971`, cannot hold for every cusp count. Its requirement “`α ≥ 1`” excludes the least element of the volume set: the order isomorphism to `Iio (ω^ω)` in `Suggested.lean:475` sends that element to `0`. A manifold realizing the least volume has no cusps, since filling a cusp would give a smaller volume by §4.4. Thus `k = 0`, whereas `ω^0·α = α ≥ 1`, not `0`.

State the nonzero-multiple conclusion for `k ≥ 1`, and allow index zero when `k = 0`. Thurston's §6.6, printed p. 139, starts the informal enumeration at `v₁`; that enumeration must not be identified with the zero-based order isomorphism used here.

## R02 (P2) — A short filling core need not have complex length tending to zero

The reason given for §4.3 item 4 would incorrectly force the rotational holonomy of every short core to disappear. The route at `README.md:617–618` says the core's complex length “tends to `0`”. Take primitive manifold-filling slopes `(p,q) = (2m+1,2)` and `(r,s) = (m,1)`, so `ps−qr = 1`. The surgery equation gives

`(2m+1)u + 2v = 2πi`, hence `ru+sv = mu+v = πi − u/2 → πi`.

This is nonzero even modulo `2πiℤ`. The equation and determinant convention are exactly those of GeometricTopologyPartII §4.2, `TauCetiRoadmap/GeometricTopologyPartII/README.md:739–751`, at #3784. Replace this step with convergence of the absolute real part to zero, using that supplier's §4.5 real-length formula; retain the separate argument that the core leaves compact sets.

## R03 (P2) — Chabauty convergence does not preserve intersections with a fixed closed cutoff

The reverse approximation in §3.2's route, `README.md:400–401`, fails at the boundary of `C_R`; §3.3's claimed bijection at a fixed displacement cutoff, lines 440–441, has the same problem. Let `H = X = ℝ` act by translations, `x₀ = 0`, `R = 1/4`, and `Γ_n = (1+1/n)ℤ → Γ = ℤ`, for `n ≥ 1`. Then `C_R = [−1,1]`, `Γ_n ∩ C_R = {0}`, and `Γ ∩ C_R = {−1,0,1}`. The two boundary points remain distance `1` from the truncated approximants. For §3.3, use cyclic hyperbolic translations along an axis through `o` with lengths `8R(1+1/n)`: the limit generator reaches the cutoff, but no nonidentity approximant does.

Use a larger compact cutoff for approximating elements of the smaller one, or choose cutoff radii avoiding limit displacements. In §3.2 choose representatives to construct the approximation map; the identity on representatives is not itself a well-defined map between different quotient sets. These changes repair the routes without weakening either convergence theorem.

## R04 (P2) — The closed-set convergence criterion needs eventual membership

The criterion at `README.md:143–144` excludes convergent sequences with an empty initial term. In `ℝ`, take `F₀ = ∅` and `F_n = {0}` for `n ≥ 1`. This sequence converges to `{0}` in the stated Fell topology, but no sequence with `x_n ∈ F_n` for every `n` exists. Replace clause (i) by convergence of points belonging to `F_n` for all sufficiently large `n`, or formulate it on a tail. This preserves the general closed-set theorem; closed subgroups happen to avoid this issue because they always contain the identity. RandomClosedSetsAndBooleanModels §1.1 uses the correct inner-limit predicate, although its prose sequential paraphrase has the same omission.

## R05 (P2) — The Summary overstates the volume conclusion for arbitrary filling sequences

The Summary, `README.md:20–26`, promises strict decrease under filling and says the volumes “increase to `vol(M)`” whenever the coefficients tend to infinity. The first conclusion requires a nonempty filled set: for `J = ∅`, the quotient is `M` and the volumes are equal. The second requires monotonicity of the multiplicities with fixed slopes, as §4.4 actually states. For a fixed admissible slope, interleave multiplicities `2m+1, 2m`; they tend to infinity but §4.4 gives a strict volume decrease within every pair.

Say that nonempty sufficiently long fillings have volume below `vol(M)`, and that volumes converge to it as the filled coefficients tend to infinity. Reserve “strictly increasing” for increasing multiplicities with the slopes fixed.

## R06 (P2) — Selberg's lemma cannot exclude the eigenvalue one

The subgroup required in §5.1's route cannot exist: `README.md:693–694` asks that every eigenvalue of every element differ from “`−1` and every other root of unity”. Its identity matrix has eigenvalues `1,1`. BallQuotientsAndComplexHyperbolicLattices §6.3, `TauCetiRoadmap/BallQuotientsAndComplexHyperbolicLattices/README.md:413`, instead excludes nontrivial roots of unity. Use that wording here; it permits identity and unipotent matrices while giving the stated torsion conclusion.

## R07 (P2) — The thin-part argument reverses the volume-to-area ratio

The explanatory sentence in §6.1, `README.md:890`, asserts an area-to-volume ratio below `1/2` for tubes and equal to `1/2` for cusps. The formulas in its own Check, lines 896–897, give `V/A = (1/2)tanh r`, hence `A/V = 2 coth r`. For `ℓ = 1` and `r = arctanh(1/2)`, `V = π/3`, `A = 4π/3`, and `A/V = 4`; a cusp has `A/V = 2`.

Change “area-to-volume” to “volume-to-area”. The displayed volume bound is correct. The inverted fraction is also printed in Thurston, immediately before inequality 5.11.2a, p. 119; it is a source misprint, not a normalization to adopt.

## R08 (P2) — Covolume semicontinuity still has two owners

§3.5, `README.md:478–486`, plans a new proof of the inequality already supplied by LatticesInLieGroups §2.3, `TauCetiRoadmap/LatticesInLieGroups/README.md:321–331`, at #7217. That supplier proves lower semicontinuity of Haar covolume on every uniformly discrete family. Here §1.3 item 3 supplies uniform discreteness eventually. HomogeneousDynamicsOnHyperbolicManifolds §1.5, `TauCetiRoadmap/HomogeneousDynamicsOnHyperbolicManifolds/README.md:262–265`, at #7159, identifies the normalized group covolume with hyperbolic volume; its lattice equivalence also identifies the infinite values. Thus its inequality specializes to exactly the first assertion of §3.5.

Cite LatticesInLieGroups §2.3 and the volume comparison for that assertion and add them to the supplier contracts and needs. Keep the hyperbolic tail estimate as this section's target. Replace the repeated acceptance target `covolume_le_liminf` with a citation of its owner, or state the additional comparison if that is the intended new work. This is the remaining part of the previous R05 ownership issue.

## R09 (P2) — The quotient-map contraction is already in the pinned library

The instruction to prove that the orbit quotient map is `1`-Lipschitz in §3.1, `README.md:374–376`, duplicates a theorem in the module the file already imports. `MulAction.orbitRel.Quotient.dist_mk_mk_le`, at `TauCeti/Topology/MetricSpace/Orbit/Quotient.lean:196`, states `dist ⟦x⟧ ⟦y⟧ ≤ dist x y` for an isometric group action, exactly this contraction bound; `ball_mk` at line 202 supplies the image-of-balls identity used for openness. Cite these facts and leave properness and the geometric comparisons as the new targets.

## R10 (P2) — The length-spectrum route has no scheduled Morse-lemma input

§5.4's route explicitly uses the hyperbolic Morse lemma (`README.md:834`), but its needs line at 847 supplies only local convergence, fillings, spectra, and GeometricallyFiniteKleinianGroups §1.4. That last section, `TauCetiRoadmap/GeometricallyFiniteKleinianGroups/README.md:259–289` at #7236, supplies axes, translation lengths and closed geodesics, not stability of quasi-geodesics. GeometricTopology §7.2 does state the hyperbolic Morse lemma in its boundary-extension bullet (`TauCetiRoadmap/GeometricTopology/README.md:7907–7911`). Cite that section on §5.4's needs line and identify this use in the supplier contract, or replace the route by an explicit argument from continuity of the loxodromic axes already supplied by the cited sections.

## Deferred findings

- D01 — stands.

## C01 — The pull-request description repeats the monotonicity overclaim

The Dehn-fillings bullet says “with volumes increasing to `vol(M)`”. Match the corrected §4.4 conclusion: “with volumes converging to `vol(M)`; with slopes fixed, they increase strictly as the multiplicities increase.” The description otherwise identifies the new folder, the suppliers and the present scope of the change.

## C02 — The consumer note should identify the cusp-refined comparison now planned by its owner

`README.md:801–805` and the consumer entry at 1001 describe the downstream count simply as Calegari–Freedman–Walker's Lemma 5.4. PositivityOfUniversalPairings §9.1, `TauCetiRoadmap/PositivityOfUniversalPairings/README.md:1112–1173` at #7249, instead uses the tuple of cusp count, cusp data and real spectrum, and expressly distinguishes it from the unqualified cusped `σ` comparison. Say that §§5.2–5.3 supply the spectra and arc geometry for that cusp-refined comparison; retain the historical reference to Lemma 5.4.

## Earlier review

- R01 — repaired: `Suggested.lean:435` now uses `{V : ℝ≥0}`, so the bounded-volume hypothesis cannot be discharged by `V = ∞`.
- R02 — repaired: `README.md:421` says the collapse is “isometric to `ℍ²`”; line 228 gives the rotation group's limit set as “`Ĉ ∖ {0, ∞}`”.
- R03 — repaired: `traceSq` now has the explicit quotient-respect proof (`Suggested.lean:95`); the quotient metric extends `orbitRel.Quotient.instPseudoMetricSpace` using closed-orbit definiteness (line 311), with no sorry in data.
- R04 — repaired: §1.3 targets an “Abelian neighbourhood”, §6.1 targets “the Margulis lemma for Kleinian groups”, and §5.3's needs now cite “GeometricTopology §§1.1, 1.3, 7.1, 7.3.1”.
- R05 — partly repaired: §1.1 says “the Fell topology of RandomClosedSetsAndBooleanModels §1.1”; §1.2 names “LatticesInLieGroups §2.2's `chabauty`”. The covolume overlap remains as R08 above.
- R06 — repaired: §2.1 assigns the representation-space topology and closed embedding to “GeometricallyFiniteKleinianGroups §9.3”; the repeated `isClosedEmbedding_eval` target is gone.
- C01–C08 — repaired in the corresponding consumer, import, docstring, liminf, counting, primitive-filling, volume-ownership and Lie-group passages. The additional consumer drift is C02 above.
- C09 — not repaired: deferred (D01).
- N01–N03 — repaired; the renamed order-isomorphism declaration and proposed-name prose agree with the files.

## Verified sound

The following are computed tests, including failures; they are not claims that an unproved theorem follows from its examples. In this section, `README.md` and `Suggested.lean` mean the files in `TauCetiRoadmap/GeometricConvergenceOfHyperbolicManifolds/`.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: trace square | Lifts `A` and `−A`, `A=diag(2,1/2)` | Traces `5/2,−5/2`; both squares `25/4` | Agrees | none |
| Translation length / pure hyperbolicity | `diag(2,1/2)`; `diag(2i,−i/2)` | Squares `25/4,−9/4`; lengths both `2log2`; rotations `0,π` | Distinguishes real length | none |
| Elementary / invariant pair | Rotations about `0`; finite `A₅` | Circle limit set `Ĉ−{0,∞}`, invariant pair size `2`; finite limit set empty | Distinct notions retained | none |
| `IsPointedApprox` | Identity on a metric ball; constant map on `[0,1]` | Identity distortion `0`; constant distortion `1`, fails at `ε<1` | Agrees | none |
| `PointedGHConverges` | Constant pointed family, nontrivial filter | Identity distortion `0`, density error `0`, every radius | Agrees | none |
| 1.1 Fell topology | `{n}` in `ℝ`; constant `{0}` | Compact sets eventually missed; limits `∅` and `{0}` | Agrees | none |
| 1.1 Kuratowski criterion | `F₀=∅`, all later `F_n={0}` | Fell limit `{0}`; total selection nonexistent | Fails | R04 |
| 1.2 compact subgroup space | `nℤ`; `(1/n)ℤ` in `ℝ` | Limits `{0}` and `ℝ`, respectively | Includes discrete and indiscrete limits | none |
| 1.2 `range_le_of_tendsto` | Identity homomorphisms into a fixed subgroup | Limit range equals that subgroup, hence inclusion is equality | Agrees | none |
| 1.3 item 0 | Near-identity translations; half-turn | Translations commute; half-turn trace square `0` excluded | Agrees | none |
| 1.3 item 1 | `(1/n)ℤ` translations | Limit `ℝ`; all commutators `1` | Agrees | none |
| 1.3 discreteness | `⟨z↦z+1/n⟩`; constant non-elementary group | First limit `ℝ` fixes `∞`; second remains discrete | Hypothesis separates cases | none |
| 1.3 uniform discreteness | Constant `ℤ` in `ℝ` | Intersection with `(−1/2,1/2)` is `{0}` for all terms | Agrees | none |
| 1.3 `torsionFree_of_tendsto` | Constant torsion-free group; screw motions `e^(1/n)ω` | Constant limit torsion-free; indiscrete limit contains order `3` rotation | Discrete-limit hypothesis needed | none |
| 1.3 congruence-group Check | Conjugation by `z↦z/n` | Matrix lower-left entry becomes `nc`; cusp lattice becomes `(2+i)ℤ[i]/n→ℂ` | Collapse is two-dimensional translations | none |
| 2.1 representations | Trivial group; cyclic group | Hom space one point; evaluation on generator gives `PSL₂ℂ` | Native homomorphism condition retained | none |
| 2.2 `isClosed_discreteFaithful` | `G=ℤ`, generator translation `1/n` | Faithful discrete representations tend to trivial representation | Excluded by virtual-abelian hypothesis | none |
| 2.2 `discrete_nonelementary_of_tendsto` | Constant discrete non-elementary representation | Same range at limit; both predicates unchanged | Agrees | none |
| 2.2 trace inequality input | Upper and lower unipotents with off-diagonal `1` | `tr²A−4=0`, `tr[A,B]=3`; sum `1` | Constant correct | none |
| 2.3 `t2Space_AH` | One conjugacy orbit of a fixed faithful representation | Quotient of this orbit one point; distinct markings only identified by conjugation | No unintended marking quotient | none |
| 2.4 algebraic/geometric inclusion | Thurston's cyclic matrices, `w_n=n⁻²+πi/n` | Generator tends to translation `πi`; its nth power to translation `1` | Inclusion can be strict | none |
| 3.1 quotient metric | All complex translations | Minimum distance `abs(log(t/s))`, horizontal coordinates disappear | Agrees | none |
| 3.1 discrete quotient | Generator `z↦2z` | Core length `log2`; quotient topologically open solid torus | Agrees | none |
| 3.1 contraction | Trivial group; translations | Distances unchanged; horizontal distance decreases to `0` | Already pinned theorem | R09 |
| 3.2 compact cutoff | `(1+1/n)ℤ`, cutoff `[−1,1]` | Intersections `{0}` versus `{−1,0,1}`; distance `1` | Fails | R03 |
| 3.2 pointed GH theorem | Real translation meshes | Minimized cosh distance `1+((ΔIm z)²+(Δt)²)/(2tt′)` | Limit `ℍ²` | none |
| 3.2 frames | Alternate `Γ`, `kΓk⁻¹`, `k∈K` not normalizing | Pointed quotient distance `0`; two distinct subgroup subsequential limits | Agrees | none |
| 3.3 smooth ball convergence | Constant torsion-free group | Identity embedding, distortion `1`, tensor error `0` | Statement passes; cutoff route fails | R03 |
| 3.4 compactness | Trivial group; cyclic generator length `a` on axis | Displacement infimum `∞` and `a`; membership exactly `a≥ε` | Closed threshold correct | none |
| 3.5 semicontinuity | Nested congruence groups tending to `{1}` | Limit covolume `∞`; liminf covolume `∞` | Equality; overlaps supplier | R08 |
| 3.5 tail | Constant finite-volume manifold, exhaustion by balls | `vol(M)−vol(B_R)→0` | Finite-volume hypothesis retained | none |
| 4.1 orbifold completion | Angle `2π`; angle `π` | Local isotropy orders `1,2`; disk quotient angles `2π,π` | Manifold and singular cases distinguished | none |
| 4.2 cone coefficients | Primitive meridian multiplied by `n` | Relation `n u=2πi`; angle `2π/n`, isotropy order `n` | Vectors, not just slopes | none |
| 4.2 empty filled set | `J=∅` | Filled quotient `M`; volume difference `0` | Layer allows identity filling | R05 in Summary |
| 4.3 algebraic/geometric convergence | Fixed admissible slope, multiplicity `n→∞` | `u→0`; limiting peripheral holonomy parabolic; core real length `→0` | Expected limit retained | none |
| 4.3 complex core length | `(p,q)=(2m+1,2)`, `(r,s)=(m,1)` | `ps−qr=1`; `ru+sv=πi−u/2→πi`, not `0` | Fails | R02 |
| 4.3 all coefficients grow | Whitehead cusp one fixed, other unbounded | Limit `M(c₁)`, volume strictly below `vol(M)` | Correct negative control | none |
| 4.4 Schläfli / monotonicity | One fixed slope, `α=2π/n` | `dV/dα=−ℓ/2`; `dα/dn=−2π/n²`; `dV/dn=πℓ/n²>0` | Sign correct | none |
| Summary volume monotonicity | Multiplicities `2m+1,2m` | Coefficients tend to infinity; `V(2m+1)>V(2m)` within every pair | Fails | R05 |
| 5.1 loxodromic finiteness | Finite-volume group, `L≤0` | No loxodromic class has length `≤0`; count `0` | Boundary correct | none |
| 5.1 eigenvalue route | Identity in any finite-index subgroup | Eigenvalues `1,1`, both roots of unity | Fails | R06 |
| 5.1 infinite-volume Check | Figure-eight fibre subgroup, conjugates by meridian powers | Every length `τ(γ)` equal; infinitely many distinct fibre conjugacy classes | Finite covolume needed | none |
| 5.1 real-trace Check | Traces in Eisenstein integers, real square greater than `4` | Smallest possible real absolute trace `3`; length bound `2arcosh(3/2)=1.924847…` | Agrees | none |
| `realLengthCount_ne_top` | Cofinite group, `L=0` | Count `0`, hence not `∞` | No unnecessary torsion-free binder | none |
| 5.2 counting convention | Pure cyclic generator length `ℓ`, cutoff `jℓ` | Oriented count `2j`; threshold `2(n+1)` gives `(n+1)ℓ` | Factor two correct | none |
| 5.2 empty real spectrum | Trivial group | Count `0` at every cutoff; infimum empty in `ENNReal` is `∞` | Padding correct | none |
| 5.2 nonreal primitive | Cyclic loxodromic rotation `π`, real length `ℓ` | Primitive excluded; even powers contribute real lengths `2ℓ,4ℓ,…` | Powers matter | none |
| 5.2 lexicographic direction | First unequal lengths `1` and `2` | Numeric `1<2`; dual-lex spectrum with `1` is larger | CFW sign correct | none |
| `sigma_map_conj` | Conjugate pure cyclic group | Same traces, lengths and `2j` counts; spectra equal | Agrees | none |
| `translationLength_of_isPurelyHyperbolic` | `diag(2,1/2)` | `2arcosh(5/4)=2log2=1.386294…` | Normalization correct | none |
| 5.3 double | Finite-volume half with reflection | Two interiors of volume `v`; seam measure `0`; double volume `2v` | Agrees | none |
| 5.3 orthogeodesic / doubling | Disjoint boundary planes at distance `d` | Unique perpendicular length `d`; reflection product translation `2d`, rotation `0` | Agrees | none |
| 5.3 annular cusp | Vertical planes distance `1`, equal height `t=10` | Arc length `2asinh(1/20)=0.099958…`; tends to `0`, no perpendicular | Essentiality insufficient | none |
| 5.3 cusp bound | Plane separation `w`, start height `t` | Distance to other plane `asinh(w/t)`; hence `t≥w/sinh δ` | Bound direction correct | none |
| 5.3 decomposition | Doubled orthogeodesic | Two boundary crossings, two arcs of length `d`; total `2d` | Parity correct | none |
| 5.4 spectrum continuity | Constant group, threshold off spectrum | Same classes and lengths; count difference `0` | Agrees | none |
| 5.4 threshold | Lengths approaching `L` from above | Counts at `≤L`: approximants `0`, limit `1` | Avoiding spectrum needed | none |
| 5.4 peripheral classes | Core with isotropy `n=2` | Orbifold peripheral group `ℤ×C₂`; lengths integral multiples of core length | Orbifold group understood | none |
| 6.1 thin cusp types | Rank-one and rank-two parabolics | Rank-one horoball quotient volume `∞`; rank-two volume `A/2` | Finite-volume exclusion correct | none |
| 6.1 tube volume | `ℓ=1`, `r=arctanh(1/2)` | `V=π/3`, `A=4π/3`; `V/A=1/4`, `A/V=4` | Explanatory ratio fails | R07 |
| 6.1 cusp normalization | Horotorus area `A` | `∫₀∞ A e^(−2t)dt=A/2`; `A/V=2` | Explanatory ratio fails | R07 |
| 6.2 `exists_tendsto_covolume` | Constant thick-framed finite-volume group | Identity subsequence; identical group and volume, finite bound `V` | Correct finite type of bound | none |
| 6.2 thin-base counterexample | Fixed cusped manifold, frames at height `t→∞` | Injectivity radius `∼1/t→0`; limit translation group indiscrete | Thick framing needed | none |
| 6.3 closedness | Constant volume `v`; hypothetical limit `0` | Constant limit `v`; ball bound gives volumes `≥c>0`, excluding `0` | Correct ambient `ℝ` | none |
| 6.3 well-foundedness | Nonincreasing volumes with filling subsequence | Limit `v`; filling terms `≤v`, nonincreasing convergent terms `≥v`, hence equal | Argument's inequalities agree | none |
| 6.3 finite-to-one | Volume `0` | No cofinite hyperbolic quotient of volume zero; fibre empty | Boundary correct | none |
| 6.3 derived sets | `k=0`; one-cusped limit | Zeroth derived set equals original set; nontrivial fillings approach one-cusped volume from below | Quantifiers agree | none |
| 6.3 cusp multiplicities | Two Whitehead double covers | Cusp counts `2,3`, same volume `2·3.6638…` | “At least” necessary | none |
| 6.3 arbitrarily many cusps | Cyclic cover degree `m=1,2` | Cusp count `m+1=2,3`; covering volume `m·vol(W)` | Unbounded derived ranks | none |
| 6.3 ordinal formula | Least volume, `k=0` | Order-isomorphism index `0`; `ω⁰·α=α≥1` | Fails | R01 |

Supplier citations in the changed numbered sections were resolved as follows. A grouped entry lists each cited section explicitly; “yes” concerns the input described, not the truth of every theorem in the supplier.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RandomClosedSetsAndBooleanModels §1.1 | main | yes, with R04's prose correction | Fell topology, compactness, inner/outer-limit criterion |
| 1.2 | LatticesInLieGroups §2.2 | #7217 | yes | ClosedSubgroup topology, compactness, conjugation |
| 1.2 | KleinianGroups §§0.1, 0.2, 1.1 | main | yes | Upper half-space action and discreteness |
| 1.3 | BallQuotientsAndComplexHyperbolicLattices §4.4 | main | yes | Zassenhaus theorem for closed linear groups |
| 1.3 | GeometricallyFiniteKleinianGroups §§1.1, 1.3, 1.5, 2.3 | #7236 | yes | Boundary action, fixed sets, inequality, elementary classification |
| 1.3 | KleinianGroups §3.3 | main | yes | Torsion-free congruence subgroup used by Check |
| 2.1 | GeometricallyFiniteKleinianGroups §9.3 | #7236 | yes | Pointwise topology and closed evaluation embedding |
| 2.2 | GeometricallyFiniteKleinianGroups §§1.3, 1.5, 2.3 | #7236 | yes | Classification and Jørgensen inequality |
| 2.3 | GeometricallyFiniteKleinianGroups §§1.3, 2.3 | #7236 | yes | Loxodromic fixed points and elementary alternatives |
| 2.4 | KleinianGroups §1.3 | main | yes | Covolume and index law |
| 3.1 | KleinianGroups §§0.4, 1.1, 5.2 | main | yes | Proper action, free quotients, volume comparison |
| 3.1 | GeometricTopology §7.1 | main | yes | Complete manifold quotient and frames |
| 3.2 | LengthSpacesAndPointedLimitsDictionary §§1.1, 1.3 | #6314 | yes | Pointed approximations; uniqueness requires proper limits |
| 3.3 | GeometricTopology §7.1 | main | yes | Hyperbolic charts and universal-cover model |
| 3.3 | RiemannianGeometry R4 | main | yes | Local isometries, exponential coordinates |
| 3.5 | KleinianGroups §§1.2, 1.3, 2.1, 5.2 | main | yes | Fundamental domains and quotient volume; ownership issue R08 separate |
| 4.1 | GeometricTopologyPartII §1.1 | #3784 | yes | Developing maps, holonomy, complete local model |
| 4.1 | GeometricTopology §1.1 | main | yes | Collars |
| 4.1 | RiemannianGeometry R4 | main | yes | Complete local-isometry covering theorem |
| 4.2 | GeometricTopologyPartII §§1.5, 4.1, 4.2, 4.3, 4.4, 4.5 | #3784 | yes | Unfilled ends, deformation and manifold surgery; orbifold extension targeted here |
| 4.2 | GeometricTopology §§5.2, 7.3 | main | yes | Slopes, topological filling, cusp tori |
| 4.3 | GeometricTopologyPartII §§1.3, 4.1, 4.2, 4.3 | #3784 | yes, not the complex-limit inference | Deformation parameters and completion; R02 |
| 4.4 | GeometricTopologyPartII §§1.3, 4.1, 4.5 | #3784 | yes | Smooth deformation and manifold-filling Schläfli theorem |
| 4.4 | GeometricTopology §7.3 | main | yes | Complete cusp geometry and volume |
| 5.1 | KleinianGroups §§0.1, 0.2, 1.1, 1.2, 1.3 | main | yes | Action, compact-set finiteness, covolume |
| 5.1 | GeometricTopology §§7.3, 7.3.1 | main | yes | Finite-volume cusp truncation and cusp metric |
| 5.1 | GeometricallyFiniteKleinianGroups §§1.1, 1.3, 1.4 | #7236 | yes | Loxodromic axes, complex length and conjugacy classes |
| 5.1 | HomogeneousDynamicsOnHyperbolicManifolds §1.5 | #7159 | yes | Finite generation for all lattices in dimension three |
| 5.1 | BallQuotientsAndComplexHyperbolicLattices §6.3 | main | yes, with R06's correction | Nontrivial root-of-unity exclusion |
| 5.3 | GeometricTopology §§1.1, 1.3, 7.1, 7.3.1 | main | yes | Collars, doubles, universal covers and cusp lattices |
| 5.3 | RiemannianGeometry R4 | main | yes | Completeness and covering comparison |
| 5.3 | GeometricallyFiniteKleinianGroups §1.4 | #7236 | yes | Axis/reflection length calculation |
| 5.4 | GeometricallyFiniteKleinianGroups §1.4 | #7236 | yes for lengths; no for Morse lemma | R10 concerns the additional route input |
| 6.1 | BallQuotientsAndComplexHyperbolicLattices §4.4 | main | yes | Compact-set covering argument from Zassenhaus |
| 6.1 | GeometricallyFiniteKleinianGroups §§1.3, 2.3 | #7236 | yes | Torsion-free elementary groups are abelian |
| 6.1 | GeometricTopology §§7.3, 7.3.1 | main | yes | Cusp metric and lattice geometry; exact thin theorem targeted here |
| 6.1 | KleinianGroups §5.2 | main | yes | Hyperbolic manifold quotient |
| 6.2 | GeometricTopology §§5.2, 7.3 | main | yes | Topological filling and finite-volume Mostow–Prasad rigidity |
| 6.3 | KleinianGroups §§5.1, 5.2 | main | yes | Volume set and finite-volume quotients |
| 6.3 | GeometricTopology §7.3 | main | yes | Cusps and Whitehead/figure-eight examples |
| 6.3 | GeometricTopologyPartII §§4.3, 4.4, 4.5 | #3784 | yes | Long manifold fillings and volume convergence |

Source checks for the seeded sample (unread texts are not certified). CFW page numbers below refer to arXiv:0802.3208v3; Thurston page numbers are printed numbers in electronic version 1.1:

| Sampled target | Opened source or resolved input | Locator and scope outcome |
|---|---|---|
| 1.1 | Thurston; RandomClosedSetsAndBooleanModels §1.1 | Definition 9.1.1, p. 225, concerns nonempty closed subgroups; arbitrary closed-set paraphrase has R04 |
| 1.2 | Thurston; LatticesInLieGroups §2.2 | Proposition 9.1.6, p. 228, is for Lie groups; README labels that restriction |
| 1.3 | Thurston; BallQuotientsAndComplexHyperbolicLattices §4.4 | Lemma 5.10.1 proof, pp. 113–114; Corollary 9.1.8 proof, p. 229, uses the abelian identity-component argument |
| 2.2 | Jørgensen, Chuckrow, Jørgensen–Klein unavailable | Source text not certified; elementary degeneration and trace inequality checked separately |
| 3.1 | Thurston; KleinianGroups and GeometricTopology | Definition 9.1.1 discussion, p. 225, relates groups to base frames; quotient metric checked at pin |
| 3.3 | Canary–Epstein–Green and Benedetti–Petronio unavailable | Smooth and torsion-allowed version not source-certified; R03 is an independent counterexample to its route |
| 3.4 | Thurston | Corollary 9.1.7, p. 228, compactness with frames in the thick part |
| 3.5 | LatticesInLieGroups §2.3 and native Dirichlet-domain input | Haar semicontinuity specializes via volume comparison; R08 |
| 4.1 | Thurston | Proposition 13.3.2, p. 310, complete homogeneous isometric orbifolds develop as coverings |
| 4.2 | Thurston and GeometricTopologyPartII §§4.1–4.5 | Generalized-coefficient completion in §§4.4–4.5, 5.8; extension to orbifold vectors explicitly targeted here |
| 4.3 | Thurston and GeometricTopologyPartII §§1.3, 4.2–4.3 | Example closing §5.12 supports the manifold-filling example, not a universal vanishing rotation; R02 |
| 5.1 | CFW; resolved cusp and finite-generation inputs | Definition 5.3, p. 29, defines the real spectrum, not the orbifold finiteness proof; route read independently |
| 5.3 | CFW | Definition 5.3, Lemma 5.4, pp. 29–32; §5.3, p. 32; cusp-crossing gap distinguished from the closed-boundary argument |
| 6.2 | Thurston | Theorems 5.11.2 and 5.12.1, pp. 116–119; finite volume and the thick-framed interpretation retained |
| 6.3 | Thurston | Theorem 6.5.6, p. 138; Corollaries 6.6.1–6.6.2 and discussion, p. 139; ordinal convention needs R01 |

- Source checks: all 15 seeded targets attempted; 27 distinct numbered/section locators read in Thurston and CFW, with further proof paragraphs compared; the unavailable works are listed below.
- Pinned declarations opened: `ClosedSubgroup` (Mathlib/Topology/Algebra/Group/ClosedSubgroup.lean:36); torsion-free and cofinite Kleinian predicates (TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/Kleinian/Basic.lean:84 and Covolume.lean:133); orbit quotient distance and definiteness (TauCeti/Topology/MetricSpace/Orbit/Quotient.lean:185–211); parabolic carrier (TauCeti/LinearAlgebra/Matrix/ProjectiveSpecialLinearGroup/FinTwo.lean:91).
- Supplier audit: 41 grouped section-citation rows above, covering every external supplier in a numbered section's needs; five open supplier heads and five suppliers on main read, plus the closest-roadmap and downstream scopes.
- Automatic checks: the targeted build, dependency check, section check, supplier-gap check and text checks all passed at this head; no failed check was set aside.
- Independent checks: dependency check reported zero problems; section check reported zero findings; direct `lake env lean` elaboration succeeded with exactly 20 `sorry` warnings and no other diagnostic.
- Signature and padding probes: all 45 named declarations checked with `#check @name`; relevant binders retained, including `Group.FG`, discreteness, finite covolume and the finite `NNReal` bound; none of 20 admitted targets closed with the tested single tactics `simp`, `rfl`, `infer_instance`.
- Repository comparison: new folder at the merge base; no pre-existing layers removed, no other folder changed, no overlapping revision or second copy found; no filed text applies.
- Filed text: none found.

The prescribed dependency check returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

The prescribed section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LatticesInLieGroups (#7217 at 6d68aca); GeometricallyFiniteKleinianGroups (#7236 at fd5f3ee); LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); GeometricTopologyPartII (#3784 at ca69cb7); HomogeneousDynamicsOnHyperbolicManifolds (#7159 at bbec31a)
sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline coverage: the README's closedness of discrete faithful representations, algebraic/geometric limit comparison, pointed quotient convergence, thick-framed compactness, spectrum finiteness and volume-set structure have native-carrier signatures. Its filling convergence, smooth comparison embeddings, boundary doubles, geometric spectrum convergence and topological filling description are individually listed in the module docstring with the missing structures. The pin has topological slopes and Dehn fillings, but these do not supply a hyperbolic filling's holonomy or an orbifold filling; no freely chosen proposition stands in for those structures.

Downstream use: orbifold filling and geometric convergence (Summary and §§4.2–4.3), 7 clauses: finite-volume cusped manifold and peripheral bases → GeometricTopology §§7.3–7.3.1; primitive slope and multiplicity → §4.2 and GeometricTopology §5.2; local holonomy parameters → GeometricTopologyPartII §§4.1–4.3; completion as a Kleinian quotient → §§4.1–4.2; group quotient and peripheral image → §4.2; pointed and smooth convergence → §§3.2–3.3, 4.3; volume convergence → §4.4. The filling holonomy and smooth regular quotient carriers remain absent from the pins, as the Lean docstring states; R02 corrects a proof step, not a missing carrier.

Downstream use: real-spectrum and doubling inputs for PositivityOfUniversalPairings §9.1, 6 clauses: finite-volume quotient → KleinianGroups §5.2; loxodromic classes and complex lengths → GeometricallyFiniteKleinianGroups §1.4; finite multiplicity → §5.1; unoriented enumeration and reversed lexicographic order → §5.2 and `realLengthSpectrum`/`sigma`; complete double and real doubled lengths → §5.3 items 1–3; orthogeodesic/cusp-crossing decomposition → §5.3 items 5–6. The native counting signatures elaborate; the boundary and arc carriers are explicitly deferred from the acceptance file, and C02 aligns the consumer description.

Downstream use: Jørgensen–Thurston compactness and volume-set structure (Summary and §§6.2–6.3), 7 clauses: finite uniform volume bound → `{V : ℝ≥0}` and `hV`; thick framing → displacement hypothesis and §3.4; subsequential geometric limit → §§3.4, 6.2; finite-volume limit → §3.5; long fillings of the limit → §§4.2–4.3, 6.2; volume convergence → §4.4; closedness, well-ordering, finite fibres and derived sets → §6.3 and the six corresponding volume-set targets. R01 corrects the prose's cusp-index formula at zero.

Overlap check: read GeometricallyFiniteKleinianGroups (elements, complex lengths, elementary groups and representation topology belong there), TamenessAndTheCoveringTheorem (tameness/covering there, thin-part input here), HyperbolizationOfHakenManifolds (hyperbolization there, algebraic-limit inputs here), SurfaceSubgroupsOfHyperbolicThreeManifolds (surface subgroups there, orbifold convergence here), GeometricTopologyPartII (deformations and manifold surgery there, orbifold quotient/convergence here), KleinianGroups (native action, covolume and volume set there), BallQuotientsAndComplexHyperbolicLattices (linear Zassenhaus and Selberg there), and GeometricTopology (complete hyperbolic manifolds, collars, gluing and cusps there). Also read RandomClosedSetsAndBooleanModels (Fell topology), LatticesInLieGroups (closed-subgroup topology and covolume semicontinuity: R08), LengthSpacesAndPointedLimitsDictionary (pointed GH), HomogeneousDynamicsOnHyperbolicManifolds (lattice finite generation and volume comparison), PositivityOfUniversalPairings (spectral comparison), and VirtualPropertiesOfThreeManifoldGroups §0.10 (explicitly assigns orbifold filling ownership here). Native orbit contraction remains a duplicate, R09.

Source independence: 23 roadmap passages compared with 2 source texts, including 5 additional passages beyond the seeded locators; no copied exposition or reused table/figure identified. Thurston has the largest share, 29 of 44 grouped source-citation occurrences within Layers 1–6. Its contents were read: the roadmap uses Chapters 9, 13, 5 and 6 across its own six layers, not a consecutive chapter-by-chapter plan. The needs force topology before quotients, quotients before filling convergence, and filling convergence before volume-set structure. Comparison with the unavailable sources' wording remains unverified.

Research link: the Jørgensen–Thurston convergence and volume theory underlies hyperbolic deformation theory (Marden, Cambridge 2016, Chapter 4); the real spectrum and doubling geometry are inputs to Calegari–Freedman–Walker's positivity theorem (2010, Definition 5.3 and Lemma 5.4). These links are stated by the README and supported by the opened CFW text and the publisher's chapter description.

Scope: mainstream mathematics — Hyperbolic geometry: Benedetti–Petronio (Springer, 1992), Marden (Cambridge, 2016), Calegari–Freedman–Walker (JAMS 23, 2010), Cooper–Hodgson–Kerckhoff (MSJ Memoirs 5, 2000). Venues checked through publisher records and CFW's arXiv journal reference. Thurston's unpublished notes' central theory also occurs in the published monographs.

Scope evidence: the targets are mathematical theorems about discrete groups, geometric limits and volumes. The [Springer record](https://link.springer.com/book/10.1007/978-3-642-58158-8) and [Cambridge chapter record](https://www.cambridge.org/core/books/abs/hyperbolic-manifolds/algebraic-and-geometric-convergence/A5D436BEB9B3FC49EE613BBD1F66D78D) place the convergence/volume theory in published monographs; [Annals](https://annals.math.princeton.edu/1968/88-1/p03) verifies Chuckrow, volume 88 (1968), and [OUP](https://academic.oup.com/qjmath/article-abstract/33/3/325/1542103) verifies Jørgensen–Klein, volume 33 (1982). The [CFW arXiv record](https://arxiv.org/abs/0802.3208) identifies JAMS 23 (2010), the authors and the positivity application; the [MSJ publisher's catalogue](https://www.kurims.kyoto-u.ac.jp/~kenkyubu/kashiwara/memoirs.html) identifies Cooper–Hodgson–Kerckhoff, volume 5 (2000). The [AJM issue record](https://www.jstor.org/stable/i340814) verifies Jørgensen, volume 98 (1976); the [Cambridge reprint preface](https://www.cambridge.org/core/books/abs/fundamentals-of-hyperbolic-manifolds/preface-2005/CA08731A74CF39542F5E92714AB989C9) verifies the 1987 publication of Canary–Epstein–Green in LMS Lecture Notes. No cited manuscript author or repository owner matches kim-em/Kim Morrison. The lowest layer is directly expressible on the pinned closed-set, closed-subgroup, matrix-group and upper-half-space carriers. The added constructions therefore connect to both established research and the existing formal library; no maintainer scope exception is needed.

## Not verifiable

- Canary–Epstein–Green: the sources service found no legal readable text; §3.3's exact smooth/torsion formulation and locator were not certified.
- Benedetti–Petronio: Springer DOI 10.1007/978-3-642-58158-8 was paywalled/uncertified; Chapter E's wording and detailed locators were not read.
- Jørgensen (1976) and Chuckrow (1968): DOI/JSTOR routes supplied no readable classified text; the exact scope of their statements was not certified from the originals.
- Jørgensen–Klein: OUP DOI 10.1093/qmath/33.3.325 returned access failure; venue verified, original theorem text not read.
- Jørgensen–Marden: Math. Scand. publisher route was not accepted by the sources service; venue verified, original theorem text not read.
- Gromov, Bourbaki 546, and Kapovich, Chapter 8: the sources service found no legal readable copies; original compactness/properness locators were not certified.
- Cooper–Hodgson–Kerckhoff: no legal readable text returned; Theorem 3.20 was not checked against the book.
- Hodgson–Kerckhoff: the Project Euclid DOI route yielded no readable PDF through the service; the original deformation hypotheses were not certified.
- Marden: the Cambridge book route supplied no readable full text; only the publisher's Chapter 4 description and displayed Theorem 4.1.1 were available.
- LeanSearch near-match requests failed with HTTP errors/timeouts; the duplication audit used the pinned files and roadmap texts rather than treating those requests as evidence of absence.

## Source issues

- **Misprint** in Thurston at the fraction immediately before inequality 5.11.2a, printed p. 119: the source says area divided by volume equals one half of the hyperbolic tangent of the radius; it should be volume divided by area; affects a stated result.
- **Misprint** in Thurston at §4.4, printed p. 56: the source says the cone angle is the lifted rotation of the longitudinal generator α₂; it should be the lifted rotation of the meridional generator α₁; affects nothing.
- **Misprint** in Thurston at the end of Lemma 5.8.1, printed p. 103: the source says complex translation length is log λ when λ plus its inverse is the matrix trace; it should be 2 log λ, as the diagonal matrix diag(2,1/2) has translation length 2 log 2; affects nothing.
- **Gap** in CFW at §5.3, printed p. 32, applying Lemma 5.4's proof, pp. 29–30: the source says the same real-spectrum argument applies directly with cusps; it should be supplemented by an argument handling essential arcs crossing annular cusps, which need not have orthogeodesic representatives; affects the proof.

## For the human reviewers

- Eleven cited works were unavailable or uncertified through the sources service. Their detailed locators, wording and source coverage remain unchecked; the largest-share source, Thurston, and its contents were readable and checked.

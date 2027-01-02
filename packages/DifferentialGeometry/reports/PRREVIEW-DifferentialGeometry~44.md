# Review of DifferentialGeometry (pull request #10052 at 62d2bec)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 102 changed lines since `bedeb34`. The Whitney and relative Borel statements pass the mathematical checks, and the compact scalar specialization elaborates in Lean. Changes are needed because #7211 assigns both results to a second roadmap and this pull request edits two generated GRH files outside its folders. There are five small corrections and one format note, with a source-status question for human reviewers.

## R01 (P2) — Two open revisions assign the same extension theorems to different roadmaps.

Merging both heads would schedule the same proofs twice. Compare §1.6 in `TauCetiRoadmap/DifferentialGeometry/README.md`, lines 1007–1036, with #7211, `TauCetiRoadmap/MotivicEtaleKTheory/README.md`, lines 362–373 and 751. Its §3.5 asks for the same relatively closed sets, vector coefficients, compact-uniform remainders and prescribed normal Taylor series. Its supplier contract explicitly assigns that work to itself. On `main`, line 728 asks DifferentialGeometry for it.

Keep §1.6 here as the single supplier. State the merge order in the description and coordinate a rebase of #7211 onto this change so its §§3.2 and 3.6 and supplier contract cite DifferentialGeometry §1.6. Its flat-ideal theorem remains separate.

## R02 (P2) — The change includes two generated GRH files outside the roadmap folders.

The diff also changes the GRH work list. In `umbrellas/GRH.toml`, line 1464 adds §1.6, and `umbrellas/GRH-targets.md`, lines 905, 1299–1300, 1304 and 3702, add the target and four dependency entries. Restore both files to their base versions. The repository regenerates them on `main` as described in `.github/workflows/umbrellas.yml`, lines 3–9.

## C01 — The finite-dimension convention now needs an exception for §1.6.

The README says “Layers 0–1 and the rest of 3 stay Banach-general” at lines 173–174. A reader applying that convention to §1.6 would miss both finite-dimensional hypotheses retained by the theorem in `Suggested.lean`, lines 232–233 and 260–265. At the opening of §1.6, identify this as an exception to the Layer 1 convention.

## C02 — The bibliography gives the title of a different Michor book.

The link in the README, lines 3298–3300, opens *Isometric Actions of Lie Groups and Invariants*. Replace “Topics in Differential Geometry” with that title. The date and §3.4, pp. 13–14, match the linked draft.

## C03 — The description leaves the conflict with #334 unordered.

The two revisions conflict in both files. In #334, `TauCetiRoadmap/DifferentialGeometry/README.md`, lines 300–321, puts the exterior derivative in §9, and `Suggested.lean`, lines 116–120, goes straight from `end ExtDeriv` to flows. This head inserts §1.6 before orientations and the Lean declarations at lines 230–267. I would add to the description that #334 should rebase onto this revision, preserving §1.6 and its signatures.

## C04 — Untouched text: README §§3.1, 5.6 and 6.4 cite three superseded names.

For a separate revision, update lines 336 and 1313 to `ODE.exists_contDiffOn_localFlow` (`TauCeti/Analysis/ODE/LocalFlow.lean`, line 42), which already gives a Banach flow on a neighbourhood. Lines 492 and 2299 use the `Fin 1` case of `TauCeti.BoxIntegral.hasIntegral_GP_iff_Henstock_of_unique` (`TauCeti/Analysis/BoxIntegral/FundThmCalculus.lean`, line 49). Line 2523 uses the vector-space case of `TauCeti.compactlySupportedDeRhamCohomologyIntegralEquiv` (`TauCeti/Geometry/Manifold/DeRham/Integration/Bijective.lean`, line 118).

## C05 — Untouched text: Suggested.lean still presents proved results as open in §§3.1, 9–10 and 12.

A separate update can keep the README statements, name their realizations and retire the corresponding admissions at lines 507, 880–904, 923, 1076–1113 and 1131. Besides the flow in C04, see the following files under `TauCeti/Geometry/Manifold/`. Top integration, nonorientable vanishing and duality are in `DeRham/Integration/Bijective.lean` line 109, `DeRham/OrientationCover.lean` line 161 and `DeRham/PoincarePairing/Duality.lean` line 104.

The proper-map formula in `Degree/Global.lean` line 137 applies since both manifolds are compact Hausdorff. The two boundary statements in `Riemannian/DivergenceTheorem/Boundary.lean` lines 312 and 335 cover smooth fields, and `Riemannian/Circle/Volume.lean` line 56 gives the round volume.

## N01 — The Lean supplier addition introduces a section and a variable block.

For the declaration-only supplier format, put the binders directly on the three declarations in `Suggested.lean`, lines 230–267, without the surrounding `section`, `variable` and `end` commands.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.6 jet and restriction | f(x)=x³ at 2 | F₀,…,F₄=(8,12,12,6,0), derivatives (8,12,12,6,0) | equal | none |
| Jet continuity | A=ℝ, F₀=1 on positive inputs and 0 elsewhere | F₀(0)=0, right limit 1, order-zero error 1>½ | rejected | none |
| Smooth jet satisfies the remainder bound | x³, m=2, k=1, increment h | 3(x+h)²−3x²−6xh=3h², ratio 3 abs(h)→0 independently of x | uniform | none |
| Whitney converse | A={0,1}, f(x)=x², U=ℝ | jets (0,0,2,0,…) and (1,2,2,0,…), both recovered by x² | equal | R01 |
| Empty set and zero dimension | A=∅, then V=0, F₀(0)=7 | 0 constraints met by f=0, constant 7 has jet (7,0,…) | both extend | none |
| Relative closure | A=(0,1], U=(0,∞) | closure in U=(0,1], ambient closure=[0,1] | subtype correct | none |
| Finite-dimensional scope | V=ℓ², E=ℝ, F=0 | remainder 0≤0 for m>k on diagonal, predicate true, finite-dimensional source instance unavailable | theorem excludes V | C01 |
| Symmetry in IsWhitneyJet | B(u,v)=u₁v₂ at a singleton | B(e₁,e₂)=1, B(e₂,e₁)=0, all diagonal remainders 0 | symmetry rejects B | none |
| applyFirst | B as above, v=(2,3), w=(5,7) | j=0 keeps B, j=1 gives 14 versus reversed 15, j=2 gives 6 | first slots | none |
| Multilinear and multi-index Taylor sums | f(x,y)=xy, h=(2,3) at 0 | D²f(h,h)/2!=12/2=6, mixed term 2·3/(1!1!)=6 | equal | none |
| Sum endpoints and diagonal | x=y, k=m and k<m | j=0 cancels F, j>0 gives 0, bounds 0≤ε and 0≤0 | no division | none |
| Coordinate reduction | f(x)=(x,x²) at 2 | first derivatives (1,4), assembled differential on 3 gives (3,12)=3(1,4) | equal | none |
| Cutoffs and Leibniz rule | F₀=2, F₁=3, weights ¼,¾ with derivatives 1,−1 | values ½+3/2=2, derivatives 11/4+1/4=3, outside support all terms 0 | jet recovered | none |
| Compact cube construction | A={0,2}, midpoint 1, constant data 5 | distances 1,1, either Taylor polynomial 5, weighted sum 5 | ties harmless | none |
| Relative Borel, two normals | f(y,t)=y²t₁²t₂ at y=3 | normal derivative 2!1!·9=18, tangential derivative 12=2!1!·6 | equal | R01 |
| No normals | k=n, F∅(y)=y² at 3 | ∂⁰f=9=0!·9 | identity | none |
| Complex and real conventions | f(z)=z² at 0 | normalized Burgos coefficient 1, raw derivative 2!=2, real-axis component pair (2,0) | converted | none |
| Borel at a point | derivatives (k!)², k=2,3 | 4/2=2, 36/6=6, successive absolute term ratio (k+1)abs(x)→∞ for x≠0 | radius 0 | none |
| Failed jet on ℝ | F₀(x)=x, F₁=0, h>0 | error h, ratio 1>½, actual derivative 1≠0 | rejected | none |
| Nonuniqueness | zero and exp(−1/x²) | all derivatives at 0 equal 0, values at 1 are 0 and e⁻¹ | distinct | none |
| Compact uniformity | sin(1/x), reciprocals of 2πj+π/2 and 2πj+3π/2 | points tend to 0, values 1,−1, difference 2, compact K⊆A stays away from 0 | no continuous extension across 0 | none |
| One normal and parameter | aₘ=m!² sin y, δ=1, m=2, y=π/2 | prescribed a₂=4, Taylor coefficient 2, derivative 2!·2=4 | Tau Ceti specialization | none |
| Compact scalar consumer | K=A=[0,1], U=ℝ, f=x² | derivative at 1 equals 2 on both sides, full K=A bound restricts to every compact subset | elaborated | none |
| GRH files | compare occurrences of DifferentialGeometry.1.6 | 0→5 in targets, 0→1 in area list | outside folders | R02 |
| Michor §3.4 | printed pages 13–14 | 1 compact infinite-order theorem under linked title, 0 matching title pages for cited title | title differs | C02 |
| #334 insertion context | after ExtDeriv | next layer 3 there, 2 here, 3 new declarations between | conflict | C03, N01 |
| Smooth 2-forms | dx∧dy on e₁,e₂ | 1·1−0=1, transposition gives −1, dω=0 | closed | none |
| Canonical interfaces and reuse | D=span(∂ₓ), X=∂ₓ, Y=x∂ₓ | [X,Y]=∂ₓ, transverse component 0 | tangent | none |
| Acceptance examples §4 | α=dz−y dx, X=∂ₓ+y∂z, Y=∂y | α(X)=α(Y)=0, α([X,Y])=−1 | noninvolutive | none |
| Conventions and existing inputs | P=0, Q=1, γ(t)=it, t=0..2 | integral 2, reverse −2 | orientation | none |
| Henstock–Kurzweil | constant 3 on [0,2] | GP and Henstock sums 3·2=6, distortion 2/2=1 | equal | C04 |
| Acceptance examples §5.6 | ellipse a=2,b=3 | integrand 3, circulation 6π=πab | equal | none |
| Flat punctured-plane family | (1,0), α=0,1 | curls 2,0 match 2(1−α), unit-circle integrand 1 for both, periods 2π | nonexact | none |
| Ownership and ordering | unit square, P=0,Q=x | directed edges 0+1+0+0=1, curl integral 1 | flat comparison | none |
| Banach local flow | constant field 2, x=1, t=3 | Φ=7, time derivative 2=v(7) | agrees | C04, C05 |
| Top integration and duality | point, classes 2 and 3 | integration 3→3, pairing 6=2·3 | agrees | C04, C05 |
| Nonorientable vanishing | deck-invariant pullback on orientation cover of ℝP² | integral I=−I implies I=0, top real class 0 | agrees | C05 |
| Degree | circle reflection and normalized angular form | pullback integral −1, signed count −1 times 1 | equal | C05 |
| Boundary divergence and integrability | X=x∂ₓ on [0,1] | integral 1, outward flux 0+1=1, both absolute integrals 1 | equal | C05 |
| Circle volume | radius 1 | speed 1, length 2π=2π·1 | equal | C05 |


| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | Mathlib `ContDiffOn` | yes | yes | `Mathlib/Analysis/Calculus/ContDiff/Defs.lean` 471, 548, within-set smoothness at each point of U |
| 1.6 | Mathlib `iteratedFDeriv` | yes | yes | `Mathlib/Analysis/Calculus/ContDiff/FTaylorSeries.lean` 802, 813, 906, order zero and agreement on open U |
| 1.6 | Mathlib `ContinuousMultilinearMap.curryLeft` | yes | yes | `Mathlib/Analysis/Normed/Module/Multilinear/Curry.lean` 114, 119, inserts the head of the tuple |
| 1.6 | Mathlib `SmoothPartitionOfUnity` | yes | yes | `Mathlib/Geometry/Manifold/PartitionOfUnity.lean` 128, 566, use a locally finite relatively compact cover of U for compact supports |
| 1.6 | Tau Ceti `TauCeti.exists_contMDiff_iteratedDeriv_fst_eq` | yes | yes | `TauCeti/Geometry/Manifold/ContMDiff/Borel.lean` 151, take aₘ=m!Fₘ and δ=1 on the open parameter manifold |
| SingularPoissonGeometry 3.3(4) | DifferentialGeometry §1.6 | yes | yes | Lines 559–569, U=ℝⁿ and K=A gives the compact scalar statement |
| SingularPoissonGeometry 3.4 | DifferentialGeometry §1.6 | yes | yes | Lines 649–654, 713 use the same specialization |

- Previous review of #7229 at `5df2edb` had zero outstanding findings. Its corrected consumer description concerned that pull request alone.
- All 14 earlier layers and their items survive verbatim. Three Lean declarations added, none removed, zero changed fingerprints. The description identifies §1.6, relative Borel and the compact scalar use.
- None of the eight seeded passages changed. Three new locators verified at Burgos, Theorems 3.1 and 3.3, pp. 71–73 (multiply normalized coefficients by α!), and Michor §3.4, pp. 13–14 (compact statement).
- Five library inputs resolved, zero outgoing roadmap citations added. `TauCeti/Analysis/Calculus/Jet/Realization.lean` 131–136 realizes finite jets at one point. `TauCeti/Geometry/Manifold/ContMDiffMap/WeakWhitney/Open.lean` 92 extracts jets of given maps.
- `depcheck: 156 roadmaps, 1106 edges, 0 problem(s)` and `sections: 0 finding(s) against bedeb343ae3f (CYCLE, UNRESOLVED and HELD block)`. The targeted build and supplier-gap check passed. The sole failed check concerns R02.
- `lake env lean` succeeded with 37 admission warnings only. All 64 named declarations elaborated under `#check @name`. Of 11 possible binder losses, seven definitions need no missing hypothesis and four flow statements retain finite dimension, hence completeness. Both finite dimensions survive on the new theorem.
- None of the 37 admissions closed by `rfl`, `infer_instance` or `simp`. Direct library comparisons yielded C04–C05. The compact scalar example elaborated using `hA.isClosed.preimage continuous_subtypeVal` and `contDiffOn_univ.mp`.
- Filed text: none found.

Downstream use: Whitney extension for Schwarz's theorem in SingularPoissonGeometry §§3.3(4), 3.4, 4 clauses: compact A in ℝⁿ → closed in univ by `IsCompact.isClosed`; symmetric scalar data and all Taylor bounds → `IsWhitneyJet` with K=A; global smoothness → §1.6 and `contDiffOn_univ`; all prescribed derivatives → `exists_contDiffOn_iteratedFDeriv_eq_of_isWhitneyJet`, lines 260–265.

Downstream use: relative Borel extension for MotivicEtaleKTheory §3.2 on main, contract line 728, 4 clauses: relatively closed coordinate plane in open U → §1.6 lines 1029–1033; every smooth normal coefficient family → mixed derivatives `β! ∂_y^γ F_β` and tangential Taylor at lines 1032–1034; simultaneous realization → Whitney extension in §1.6; complex coefficients → real and imaginary parts at lines 1035–1036.

Overlap check: read DeRhamCohomologyAndDuality (relative comparison), ContactGeometry (contact structures), SmoothBundlesConnections (connections) and RiemannianGeometry (curvature), including #6810, #6771 and #9035 where applicable. DifferentialGeometry owns forms, flows, integration, Stokes and absolute de Rham comparison. None of those four claims Whitney extension. Searches of main, open heads and board packages found the competing §3.5 and four shared examples in #7211 (R01). #334 conflicts (C03), #6810 and #7229 merge cleanly.

Source independence: changed passages only. Compared eight passages covering jets, remainders, coordinates, localization, compact extension, Borel, examples and Lean documentation with Burgos and Michor. No distinctive wording or tables shared. Burgos heads two of three new citation groups. Lee heads 59 of 64 named groups overall. No layer added, removed or reordered, so no contents comparison. Malgrange and Tougeron unavailable.

Research link: Burgos (1994) uses relative Borel extension in the logarithmic Dolbeault complex (§3, Theorem 3.3). Michor (2005), §§3.4 and 3.14, uses compact Whitney extension for Schwarz's invariant function theorem, the use named in SingularPoissonGeometry §3.4.

Scope: mainstream mathematics — Burgos, Compositio Mathematica 92 (1994), Theorems 3.1 and 3.3, verified in Numdam's journal scan, gives Whitney extension and relative Borel for a complex hyperplane. The real variants follow by localization and tangential Taylor expansion. No author matches tobiasdiez. Differential calculus starts at Mathlib's iterated derivatives.

## Not verifiable

- Malgrange, Chapter I. The sources service returned a JSTOR record without accessible text.
- Tougeron, pp. 68–78 and Chapter IV. Springer access was paywalled. Michor §3.4 states the compact theorem without detailing the cube construction.

## Source issues

- **Error** in Michor at §3.3(2), p. 13: the source says polynomial images of complex affine varieties are always algebraic sets; it should be constructible sets in general, since projecting xy=1 onto x misses precisely zero; affects nothing.
- **Misprint** in Michor at §3.5, p. 14: the source says the two jet norms agree on 1-regular sets; it should be equivalent norms, since the first jet of x² on [0,1] has norms 2 and 4; affects nothing.

## For the human reviewers

- The link at README lines 3298–3300 points to Michor's author-hosted lecture notes dated 21 March 2005. Is that draft acceptable as the supplementary reference for the compact statement in §3.4?

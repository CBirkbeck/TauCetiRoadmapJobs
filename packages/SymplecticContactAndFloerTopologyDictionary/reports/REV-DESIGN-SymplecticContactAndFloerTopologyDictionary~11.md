<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41651#issuecomment-7950748022 -->
Review (claude) of 910e8bc

Verdict: needs_changes

**Source independence:** 19 passages compared with 12 sources (GR24, ABE25, CHLS07, Hut14, EHK16, CW, KMOS07, LM18, MSi25, CGHMP, GPS20, EN18), none shared beyond what the mathematics forces (the chain-level description of `H₂(Y, α, β)`, the conditions on `Γ_H`, CGHMP's twelve-word definition); largest share KMOS07, 30 of 240 source-key mentions in the layers; contents compared with KMOS07 §4: independent.

**Research link:** the capacity layers state the notions of Abbondandolo–Benedetti–Edtmair (2025) and McDuff–Siegel (2025); the Legendrian layers those of Ekholm–Honda–Kálmán (2016) and Casals–Weng; the gauge layers those of Kronheimer–Mrowka–Ozsváth–Szabó (2007) and Manolescu (2003). Rests on the sources read: ABE25 Introduction, MSi25 §1.2b, EHK16 §1, CW §4.6, KMOS07 §4, and the README's citation of Man03 §6.

**Scope:** mainstream mathematics — symplectic and low-dimensional topology; headline sources AAO08 (Int. Math. Res. Not. 2008), KMOS07 (Ann. of Math. 165, 2007), Man03 (Geom. Topol. 7 (2003) 889–932, read from the printed head of the text); the first two venues as the References give them, not reopened this round.

1. **F01** (P2) The Maslov potential of §5.3 is stated for every Legendrian link, but its cusp rule has a meaning only for a generic front, and without that hypothesis two potentials of a knot need not differ by a constant

   An implementer who takes §5.3 as written gets a definition that does not grade the algebra of §5.4: §5.4 fixes only a chord-generic `Λ` with a base-pointed potential, and for such `Λ` the degree of a chord can depend on an arbitrary choice. The repair of the last round defined cusp points intrinsically, as the zeros of `dx|_Λ`, "so that strands are defined for every `Λ`" (§5.1, lines 692–696), and §5.3 (lines 749–756) then defines a potential on `Λ` minus its cusp points with the rule that "at each cusp point, of the two strands that end there, the upper one in the front has potential one larger than the lower", with no assumption on the front. The filed text (board issue 41461, Maslov potential) has "with generic front", and EN18 Remark 3.4 states the rule at the cusps of `F(Λ)`.

   The instance. Take the standard unknot of §5.1 and alter its upper strand near `x₀ = ±1/2` so that the Lagrangian projection there is `t ↦ (x₀ + t³, y₀ − t)`, compensating the enclosed area by a small bump elsewhere on the same strand and leaving a neighbourhood of `x = 0` alone. The projection is still a smooth immersed curve whose only double point is at `x = 0` (the altered `y`-coordinate stays close to `−3x(1 − x²)^{1/2}`, which meets its negative only at `0`), so `Λ` is chord-generic with the same single chord. But `dx|_Λ = 3t² dt` vanishes at `t = 0`, so by §5.1 these are two further cusp points, and the front there is `z = z₀ + y₀(x − x₀) − ¾(x − x₀)^{4/3}`, a `C¹` graph and not a cusp: the two strands that end at such a point lie to its left and right, and neither is the upper one. The upper strand is now three strands `U₋, U₀, U₊`; the rule constrains only the two genuine cusps, giving `µ(U₋) = µ(U₊) = µ(lower) + 1`, and leaves `µ(U₀)` free. So `(1, 1, 1, 0)` and `(1, 7, 1, 0)` are both Maslov potentials of this connected knot, their difference is not constant, and the chord, whose upper end lies on `U₀`, has degree `1 − 0 + 1 − 1 = 1` for one and `7 − 0 + 1 − 1 = 7` for the other. This contradicts the fourth Check of §5.3 (lines 776–778, "Two Maslov potentials of a connected knot differ by a constant … the cusp rule makes it agree on the two strands meeting at a cusp point"). Read the other way, with the rule demanding an upper strand at every cusp point, this `Λ` has no potential at all although its rotation number is `0`, against the second Check. The plan's hypothesis for §5.3, "`Λ` chord-generic or front-generic", admits the same link.

   The smallest change: open §5.3 with "Let `Λ` be front-generic" (the filed hypothesis), state the chord degree for `Λ` chord-generic and front-generic with no chord endpoint at a cusp point, let §5.4 fix such a `Λ`, and change the §5.3 hypothesis in `design/plan.json` accordingly. On the instance: the altered unknot is not front-generic, since its front has a singular point that is not a semicubical cusp, so it is excluded; and for front-generic `Λ` every zero of `dx|_Λ` lies over a semicubical cusp, where one of the two strands is the upper one, so the rule is defined at every cusp point and the argument of the fourth Check goes through. The intrinsic definition of cusp points and strands in §5.1 can stay as it is. If the author prefers to keep §5.3 for every `Λ`, the rule would have to say what happens at a zero of `dx|_Λ` that is not over a cusp (equal values on the two strands); that is more work and not needed by any later section.

**Summary.** The round-10 finding is repaired: strands and Maslov potentials now live on `Λ`, and the two points over a front crossing are kept apart. The repair exposes one remaining gap in the same definition: §5.3 states the potential for every Legendrian link, but its cusp rule only has a meaning when the front is generic, and without that hypothesis one of its own Checks fails (one finding, P2). There are two small corrections and one format note, none blocking; both dependency checks pass and every sampled locator holds.

## Previous findings

| previous finding | status | repaired passage and evidence |
|---|---|---|
| F01 (P1), strands and Maslov potentials must distinguish the two preimages of a front crossing | repaired | §5.1 now reads "A **strand** is a connected component of `Λ` minus its cusp points, seen through its front projection", with cusp points "the points at which the restriction of `dx` to `Λ` vanishes", and "over a crossing of the front lie two points of `Λ` … on two different strands". §5.3 defines both potentials on "`Λ` minus its cusp points" and adds the Check with branches `z = 0`, `z = x`. This agrees with EN18 Remark 3.4, printed pp. 11–12 (EN18 lines 463–475), which puts the potential on `Λ` minus the preimages of the cusps and the base points. `design/plan.json` carries the same carrier in the §5.1 and §5.3 statements. On the round-10 witness: lifts `(0, 0, 0)` and `(0, 1, 0)`, two strands, values `0` and `1` admitted, crossing degree `0 − 1 = −1`. |

No finding of the last repair was marked not actionable, and no maintainer note was left for this roadmap.

## C01 — §7.1 does not say that WrappedFukayaCategoriesDictionary §1.1 gives the same name to the finite-type notion, so two roadmaps answer "is `T*ℝ` a Liouville manifold?" differently

§7.1 (line 1159) has the Check "`T*ℝ` is a Liouville manifold that is not of finite type", and line 1163 says the symplectization is a Liouville manifold. WrappedFukayaCategoriesDictionary §1.1 on main defines a Liouville manifold as the completion of a Liouville domain and has the Checks "`T*ℝ` is not a Liouville manifold" and that the symplectization "is not a Liouville manifold". §7.1 says this of GPS20 §2.2 and says "Finite type is WrappedFukayaCategoriesDictionary §1.1", which is correct, but a reader who cites both roadmaps is not told that the bare name means two things. One clause would do: "WrappedFukayaCategoriesDictionary §1.1, like GPS20, calls the finite-type ones Liouville manifolds; a Liouville manifold in its sense is a Liouville manifold of finite type here".

## C02 — The Morse–Bott sentence of §9.1 cites KLMM26 Definition 3.6 for reducible and irreducible critical submanifolds, and that definition treats irreducible ones only

KLMM26 Definition 3.6 (KLMM26 line 1364) is about a submanifold "consisting entirely of irreducible monopoles"; the reducible case is Definition 3.8 (KLMM26 line 1444), stated on the reducible locus. Cite "KLMM26 Definitions 3.6 and 3.8" at line 1403, and in the KLMM26 entry of `sources.toml`, whose locator names only Definition 3.6.

## N01 — `fourierCoeff` is `AddCircle.fourierCoeff` at the pin

The *Needs* line of §2.4 and the Mathlib contract write `fourierCoeff`; in `Mathlib/Analysis/Fourier/AddCircle.lean` the definition stands inside `namespace AddCircle`. Write the name with its namespace.

## Verified sound

The design has 10 layers and 39 targets. There is no `Suggested.lean` at the design stage, and elaboration is not available (this lane does not elaborate; say so in the report): no build, binder comparison or one-tactic probe is claimed. The README holds no machine path, pull-request number, job id or round label, no executable procedure and no gap token. The 35 works of the References are the 35 entries of `sources.toml` (30 certified, 5 uncertified).

Headline statements of the Summary: (1) the action and period of closed characteristics on `∂Ē(a)` and `c_EHZ(Ē(a)) = min_j a_j` (§§2.1–2.2); (2) the gauge change `2π²([u] ∪ c₁(s))[Y]` of the Chern–Simons–Dirac functional (§8.4); (3) no irreducible trajectory leaves a boundary-stable point or arrives at a boundary-unstable one (§9.2). Each is stated in its layer with the same hypotheses. A later `Suggested.lean` has to be judged against these statements; nothing here certifies it.

### Adversarial computations

Rows cover the sampled targets, the headlines, the repaired sections and the finding. The values are mine, recomputed this round.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.4 cylindrical capacity; `d` Check | `d = c_Z` on bounded, `2c_Z` on unbounded sets; `n = 1` | `d(B(1)) = π`, `d(Z(1)) = 2π`, `d(E(1,2)) = 1 = N₁(1,2)`; bounded→unbounded gives `c_Z(A) ≤ 2c_Z(A′)`; for `n = 1`, `Z(1) = B(1)` is bounded and `d(Z(1)) = π` | `1`-normalized, not normalized, and only for `n ≥ 2`, as stated | none |
| 2.1–2.2 headline | `Ē(1, 2)`; mixed orbit; reversed loop | `γ̇ = J(2πz_j/a_j)`; action `T Σπ\|z_j\|²/a_j = T`; coordinate circles `1`, `2`; mixed orbit closes at `T = 2`; reversed `−2`; minimum `1` | agrees | none |
| 2.3 Fadell–Rabinowitz index | `∅`; free orbit; unit sphere of `ℂᵏ`; fixed point; `S¹/(ℤ/2)` | `0`; `1`; `u^{k−1} ≠ 0`, `u^k = 0` so `k`; `∞`; rational `1`, integral `∞` since `H*(ℝP^∞; ℤ) = ℤ[u]/(2u)`; GR24's `max{k : u^k ≠ 0}` gives `k − 1` on the sphere | the shift by one and the rational coefficients are both needed | none |
| 2.4 action on a mode | `x = e^{2πkJt}x_k` | `−Jẋ = 2πk x`; `½∫⟨−Jẋ, x⟩ = πk\|x_k\|² = ½‖x^±‖²` with sign of `k` | extends §2.1 | none |
| 2.5 scaling | `H_s(z) = s²H(z/s)` | slope `s²·a/s² = a`; `A_{H_s}(sx) = s²A_H(x)`; ball `⌈k/n⌉πr²`: `n = 2` gives `π, π, 2π` | agrees | none |
| 3.1 embedding function | `X = E(1,1)`, `x = 1, 4`; `ω ↦ 2ω`; MS12 | `x = 1`: both bounds `1`; `x = 4`: `2 ≤ c ≤ 4`; doubling halves `c`; MS12's `E(1, a) ↪ B(µ)` is `Ē(π, πa) ↪ Ē(πµ, πµ)`, so `c = c_{E(1,1)}` | agrees | none |
| 3.2 full filling | `E(1, x)` in `X`; ball in `P(1,1)` | `vol(E(1,x), ω₀/λ) = x/(2λ²)`, supremum `x/(2c_X²) = vol X` iff `c_X = (x/(2 vol X))^{1/2}`; ball of area `≤ 1` has volume `≤ 1/2 < 1` | attainment not required; non-example holds | none |
| 3.3 staircases | model on `[1, 2)`; corner at every integer | up-pieces of lengths `1/2, 1/8, …` sum to `2/3`, limit `5/3`; outer corners `2 − 2^{−k−1}`, `k` even; integer corners: infinitely many non-smooth points, finitely many on each bounded interval | the two notions differ as stated | none |
| 3.4 stabilization | `N = 0`; `ω ↦ µω`; `X = E(1,1)` | `N = 0` is `c_X`; scaling divides by `µ`; `E(1,x) × ℂ^N ⊂ E(x,x) × ℂ^N` gives `≤ x`; target volume `∞` for `N ≥ 1` | agrees; MSi25 (1.3.1) has `N ≥ 1`, `N = 0` is the README's extension | none |
| 4.2 relative classes | `α = β = ∅`; unknot in `S³`; `S¹ × {p} ⊂ S¹ × S²` | `H₂(M)`; one point since `H₂(S³) = 0`; empty since `[α] ≠ 0` in `H₁ = ℤ` | agrees | none |
| 4.3 relative Chern number | disc with `z^d`; twist by `z`; trivial cylinder | `e = d`; `c_{τ′} = 0 + 1·1 = 1`; `0` | sign of the twisting formula agrees with the third Check of §4.1 | none |
| 5.1 strands (repaired) | `z = 0`, `z = x`; unknot | lifts `(0,0,0)`, `(0,1,0)`: one `x`, two `y`, so two strands; unknot: cusp points `(±1, 0, 0)`, two strands | carrier correct | none |
| 5.3 potential (repaired) | crossing of two rotation-0 components; unknot with base points | values `0, 1`, degree `−1`; jumps `−2, 2`, chord degree `3 − 0 + 1 − 1 = 3`; one base point: `\|t\| = U − D = −2ρ` | consistent with EN18 §3.1 (`\|t\| = −2 rot`) | none |
| 5.3 cusp rule, any `Λ` | unknot with two points where the projection is `(x₀ + t³, y₀ − t)` | front `z₀ + y₀(x − x₀) − ¾(x − x₀)^{4/3}`, no upper strand; potentials `(1,1,1,0)` and `(1,7,1,0)`; chord degree `1` or `7` | fourth Check false without a generic front | R01 |
| 5.4–5.5 unknot | `∂a = 1 + t^{−1}` | `ε(t) = −1` in characteristic `≠ 2`, `ε(t) = 1` over `𝔽₂`; `t = 1` over `ℚ` gives `2 ≠ 0` | agrees | none |
| 6.1 cobordisms | trivial cylinder; two-component positive end | `e^sα₀` restricts to `0`, primitive constant; a primitive constant on each component only could take two values, EHK16 (i) and the README ask one on the whole end | whole-end reading carried | none |
| 6.3 merodromy | disc, two marked points, framings `v₁, v₂` | `H₁ ≅ ℤ`; `A_η = v₁/v₂`, reversed `v₂/v₁`, product `1`; `v₁ ↦ sv₁` multiplies by `s` | homomorphism and framing rule agree | none |
| 7.1 Liouville manifolds | `ℂⁿ`; `T*ℝ`; symplectization; open disc | flow `e^{t/2}z`; `(q, e^tp)` complete, zero section fixed and noncompact, and a backward orbit in a domain converges to `(q, 0)`, so no domain exists; `∂_s` complete, no compact backward-invariant set; radius `½` leaves at `t = 2 log 2` | agrees | C01 |
| 7.2 polygons | `k = 2, 3`; exact triangle | `dim R = 0, 1`; `Σ_i (f_i(x_{i+1}) − f_i(x_i)) = Σ_j (f_{j−1} − f_j)(x_j)` | index convention consistent | none |
| 8.4 headline | `h = 2πiη`, `F = −2πiϕ` | change `¼∫h ∧ (2F₀ + dβ) = ½∫h ∧ F₀ = ½(2πi)(−2πi)∫η ∧ ϕ = 2π²`; first variation `−½∫c ∧ F = ½⟨c, ∗F⟩` | factor and sign agree | none |
| 8.5 blow-up | `(B, 2, ψ)`; `S³ ⊔ S³` | blow-down `(B, 2ψ)`, inverse `(B, ‖2ψ‖, ψ) = (B, 2, ψ)`; single `r`: stabilizer `(1, e^{iθ})`; product: trivial | agrees with KMOS07 §4.1 for connected `Y` | none |
| 9.1 critical points | eigenvalue `λ`; multiplicity `2` | `ṙ = −λr`: decays forward for `λ > 0`; `ℂP¹` critical, normal Hessian `λ′ − λ` and `λ` | names and Morse–Bott claim agree | C02 |
| 9.2 trajectories, headline | `λ₁ > λ₂`; `λ₁ > 0 > λ₂`; `λ₁ > λ₂ > 0` | `ψ → φ₁` at `−∞`, `φ₂` at `+∞`; normal operator `ρ̇ + Λρ`: kernel `exp(−∫Λ)` grows at both ends, cokernel `exp(∫Λ)` decays at both, so index `−1`; third case both grow at one end, invertible; `r(t) = r₀e^{−λt}` unbounded as `t → −∞` | regularity convention and end exclusion agree | none |
| 9.3–9.4 complexes | `C^o = 0`; KMOS07 matrices mod 2 | `∂̌ = ∂̄^s_s + ∂^u_s∂̄^s_u`; `im j ≅ ȞM/ker j = ȞM/im i` | agrees | none |
| 10.2–10.3 | `(V⁺ ∧ X, q + e_i)`; `l = −1` on `ℝ` | identity in the colimit gives `≅ (X, q)`; downward flow `ẋ = x`, index `S¹`, desuspended `S⁰`; upward flow would give `S^{−1}` | agrees | none |

### Seeded source sample

Read in the cached versions the manifest records; page numbers are the printed ones where the text shows them.

| sampled target | source read | outcome |
|---|---|---|
| 1.4 | CHLS07 §3.2 (lines 475–512); ABE25 Introduction (lines 42–67) | embedding capacity of the cylinder and its relative form found; CHLS07 normalizes by `1` on the ball, as Convention 3 says |
| 2.3 | GR24 §1.2 (lines 89–106) and §2.2 (lines 223–230) | index written `max{k : f*u^k ≠ 0}`, rational coefficients, `ind_EH(ξ) = min_h ind_FR(ξ ∩ h(S⁺))`: as the README reports; FR78 uncertified |
| 3.1 | MSi25 §1.2b (1.2.3) (lines 191–201); CGHMP (1.1) (line 98) | both forms of the function found, closed ellipsoids in MSi25 |
| 3.2 | MSi25 Theorem A (lines 300–305) | full filling as arbitrarily close volumes |
| 3.3 | CGHMP Definition 1.2 (lines 105–106); MSi25 §1.2b (lines 203–209) | infinitely many non-smooth points; the zigzag description supports "staircase-shaped" |
| 3.4 | MSi25 (1.3.1) (lines 287–288); CGHM18 §1 (lines 73–76) | found, with `N ≥ 1` |
| 4.2 | Hut14 §3.1 (lines 1442–1452) | chains modulo boundaries, affine over `H₂(Y)` |
| 4.3 | Hut14 §3.2 and Exercise 3.2 (lines 1472–1495) | definition through a section constant in `τ`, representative `f : S → [−1, 1] × Y`, parts (a) and (b) |
| 6.1 | EHK16 Definition 1.1 (lines 55–68) | direction from `Λ₊` to `Λ₋`, constants on each whole end, compact core |
| 6.3 | CW §4.6.1 and Definition 4.10 (lines 2348–2363); §4.5 (lines 2236–2244) | framings on components of `Λ ∖ T`, ratio after transport, classes in `H₁(L ∖ T, Λ ∖ T)` |
| 7.1 | GPS20 §2.2, Examples 2.2–2.3 (lines 344–379) | finite-type definition; `T*Q` not one for noncompact `Q` |
| 7.2 | GPS20 §3.2, (3.31)–(3.34) (lines 1650, 1715–1739) | strip-like ends and compatible families found |
| 8.5 | KMOS07 §4.1 (lines 763–801) | quadruples, `L²_{k−1/2}`, boundary fibre a projective space |
| 9.1 | KMOS07 §4.2, Example 4.2.1, §4.5, Definition 4.4 (lines 802–826, 912–962); LM18 Definitions 4.3.1, 4.3.3, 4.5.1, Proposition 4.5.2; Lin18 Chapter 2, Definitions 1.1–1.2; KLMM26 Definitions 3.6 and 3.8 | all found; the KLMM26 locator is C02 |
| 9.2 | KMOS07 Definitions 4.5–4.6, Remark 4.5.1 (lines 969–1000); LM18 (49)–(50), Definitions 4.5.7–4.5.8, Theorem 4.5.9 | found; the three conditions of a regular perturbation and LM18's two are reported correctly |

Also opened for the repair and the finding: EN18 §2.1, §3.1 (line 342), Remark 3.4, Example 3.5 and §3.3; Ng03 §2.2. No author-flagged unverified locator remains in the README; no source was fetched and the manifest is unchanged.

### Suppliers, ownership and library names

Every cited section heading was opened on main and exists under the id cited: HeegaardFloer §§2.2, 2.4, 4.1, 4.6f, 5.2; DGFloer §§6.0, 6.1, 6.2, 6.4, 6.5, 7.4, 7.5; ConvexAnalysisAndDuality §3.7; GeneralizedCohomology §§2.4, 5.1, 5.7; CharacteristicClasses §§2.2, 2.3, 3.0; AlgebraicTopology §§2.1, 2.6, 6.4, 6.5; ContactGeometry §§2.1, 4.1, 4.3, 5.3; CotangentLagrangian §§2.2, 4.7; HamiltonianReduction §§R1a.1, R1a.4; DGAInfinity §1.1; SymplecticFieldTheory §§0.3, 0.5; SmoothBundlesConnections §§B4.2, B5.2; ClusterAlgebras §§1.1, 1.2; WrappedFukayaCategoriesDictionary §§1.1, 3.1, 4.1, 5.1–5.3, 6.1–6.5; FukayaTheory §§2.1, 2.2; HamiltonianFloerOperations §2.2; PseudoholomorphicCurveAnalysis §2.2; SpinGeometry §§3.1–3.3, 6.1, 6.3; FourManifolds §4.1; SeibergWittenTheory §§1.2–1.4, 4.1, 4.3, 10.1. EmbeddedContactHomologyDictionary §§1.3, 1.4, 3.1 were read at the head of its open pull request. All of these are on main or earlier in the merge order; none is on the list of roadmaps never to cite.

Citations of the sections the repair changed (§5.3 cites no other roadmap):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | ContactGeometry §5.3 | `TauCetiRoadmap/SymplecticGeometry/ContactGeometry/README.md`, heading "5.3 Legendrian submanifolds and one-jet spaces" | yes | Legendrian submanifolds of `J¹Q` and the graph criterion (Legendrian sections are the one-jets of functions), which gives a strand as `{(x, f′(x), f(x))}` |

Library declarations opened at the pins: `Manifold.IsSmoothEmbedding` (`Mathlib/Geometry/Manifold/SmoothEmbedding.lean`), `Flow` (`Mathlib/Dynamics/Flow.lean`), `AddCircle.fourierCoeff` (`Mathlib/Analysis/Fourier/AddCircle.lean`, N01); the Mathlib files named for `EuclideanSpace`, `MeasureTheory.volume`, `MeasureTheory.integral`, `AddCircle`, `FreeAlgebra`, `LaurentPolynomial`, `MvPolynomial` exist. In Tau Ceti: `TauCeti.SmoothTwoForm.IsSymplecticMap` and `IsSymplectomorphism` (`TauCeti/Geometry/Symplectic/Manifold/SymplecticMap.lean`), `TauCeti.IsHZNormalized`, `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible` and `contractibleHZCapacity` (`TauCeti/Geometry/Symplectic/Capacity/HoferZehnder.lean`), `TauCeti.contractibleHZCapacity_annulus_eq_top` (`…/Capacity/Annulus.lean`), `TauCeti.SmoothTwoForm.hamiltonianVectorField` (`…/Hamiltonian/Manifold.lean`), `TauCeti.IsLiouvilleDomain` (`…/Liouville/Domain.lean`), `TauCeti.IsLiouvilleCompletion` (`…/Liouville/Completion.lean`), `TauCeti.IsDGAlgebra` (`TauCeti/Algebra/Homology/DG/Algebra/Defs.lean`), `TauCeti.DGAlgAugmentation` (`…/DG/Algebra/Augmentation.lean`, an abbreviation), `Flow.exitTime` (`TauCeti/Dynamics/Flow/ExitTime.lean`). All exist under the names and files the README gives.

Duplication by object. Searches of the roadmaps on main and of the open roadmap pull requests for Conley index, Gromov width, Maslov potential, ellipsoid embedding and merodromy find no statement of them; "Chekanov" occurs on main only in CombinatorialHeegaardFloer, for a Legendrian non-simplicity result, not the algebra; SeibergWittenTheory declares three-dimensional monopole Floer theory outside its scope; BauerFurutaInvariants names the Seiberg–Witten Floer homotopy types of three-manifolds as outside its own text. The pinned libraries have Legendrian embeddings in one-jet spaces (`TauCeti/Geometry/Contact/OneJet.lean`), which §5.1 reaches through ContactGeometry §5.3, and no Maslov potential, Conley index or Gromov width. The five sections the plan records as belonging with other roadmaps (§§4.1, 4.2, 8.1, 10.1, 10.2) are stated here, each saying where it belongs; no addition to another roadmap is made and none is left to be provided.

Overlap check: read EmbeddedContactHomologyDictionary, BauerFurutaInvariants, SkeinLasagnaModules, SurfacesInFourManifolds, WrappedFukayaCategoriesDictionary, HeegaardFloer, DGFloer; relative classes and relative first Chern numbers in three-manifolds: EmbeddedContactHomologyDictionary (§§4.2–4.3 here are the forms in any dimension and for any bundle); relative Euler numbers of normal bundles: SurfacesInFourManifolds §2.4 (§4.1 here is the general bundle); Liouville manifolds of finite type, sectors, branes and wrapped Floer complexes: WrappedFukayaCategoriesDictionary (§7.1 here owns the complete-field notion, see C01); nonsqueezing: HeegaardFloer; the `π₁`-sensitive capacity and symplectic homology: DGFloer; nothing shared with BauerFurutaInvariants or SkeinLasagnaModules. SymplecticGeometry was not reread this round; its constituent roadmaps ContactGeometry, CotangentLagrangian and HamiltonianReduction were.

The dependency check returned:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 79 roadmaps, 293 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against dc0585cbab74 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Organisation. The layers are the roadmap's own four strands; the source with the largest share, KMOS07, is used in Layers 8–9, whose order (configurations, functional, blow-up, critical points, trajectories, complexes, groups) is forced by the *Needs* lines of §§8.3–9.4 and is not KMOS07's section order (the blow-up there precedes the functional, and four-manifolds stand between).

Downstream use: ellipsoid action and minimum, 5 clauses: finite positive axes → §1.1; loops in `J N_K` → §2.1 with ConvexAnalysisAndDuality §3.7; action → §2.1; periods `m a_j` → the ellipsoid Check of §2.1; minimum → §2.2, existence cited to AAO14 Proposition 2.7.

Downstream use: gauge-change formula, 5 clauses: Spinᶜ connection and `B^t` → §8.2; gauge action → §8.3; functional → §8.4; `c₁ = [(i/2π)F]` → Convention 8 and SeibergWittenTheory §1.4; cup product evaluated on `[Y]` → AlgebraicTopology §6.4.

Downstream use: reducible-end exclusion, 4 clauses: blown-up space, `Y` connected → §8.5; boundary-stable and boundary-unstable points → §9.1; trajectories and their limits → §9.2; the radial equation `ṙ = −Λr` → §9.1.

Downstream use: grading of the Chekanov–Eliashberg algebra (the filed Maslov potential), 4 clauses: strands and cusp points → §5.1; cusp rule → §5.3, with no provider when the front is not generic (R01); chord degree → §5.3; even jumps → §§5.3–5.4.

Filed text: 25 sections compared; departures: none. The filed text of board issue 41461 is carried as the earlier rounds record: capacities in §§1.3–2.5; embedding function, full filling, staircase and stabilization in §§3.1–3.4 (the filed staircase definition is the notion called staircase-shaped in §3.3, with CGHMP's wider notion beside it); relative first Chern number in §§4.1–4.3; Maslov potential in §5.3, `corrected: F01` of round 10; the algebra in §5.4; surgery in §6.2; merodromy in §6.3, `corrected: F01` of rounds 8 and 9; Liouville manifolds and polygons in §§7.1–7.2; branes and Floer complexes `cited: WrappedFukayaCategoriesDictionary §6.1 with §§5.1–5.3, and §§6.2–6.5`; the monopole sections in §§8.2–10.3. R01 asks for a hypothesis the filed Maslov-potential section has ("with generic front") and the design lost.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 are settled as uncertified; their texts were not read, so the original Ekeland–Hofer and Fadell–Rabinowitz definitions, Chekanov's algebra and the integral signs of KM07 Definition 22.1.3 rest on the secondary sources cited beside them.
- Lean elaboration, binder comparison and the one-tactic probe: not available at the design stage.
- The chord-degree formula `|a| = m(a⁺) − m(a⁻) + I(a) − 1` of §5.3 was tested on the unknot (value `1`) and on a resolved crossing (value `m(a₋) − m(a₊)`, as EN18 Remark 3.4); I did not find the formula itself in EN18 §3.3 or Ng03 §2.2, which give the front generators, so it is checked against them only through these two instances.
- The analytic theorems cited as such (nonsqueezing, existence of index pairs, regular perturbations, `∂² = 0`, invariance) are not proved by any computation above.
- Sections outside the sample were checked for mathematics by recomputation of their Checks, not against their sources this round; for those locators the earlier rounds' readings stand.

Automatic checks set aside as false positives: none.

Source independence: 19 passages compared with 12 sources (GR24, ABE25, CHLS07, Hut14, EHK16, CW, KMOS07, LM18, MSi25, CGHMP, GPS20, EN18), none shared beyond what the mathematics forces (the chain-level description of `H₂(Y, α, β)`, the conditions on `Γ_H`, CGHMP's twelve-word definition); largest share KMOS07, 30 of 240 source-key mentions in the layers; contents compared with KMOS07 §4: independent.

Research link: the capacity layers state the notions of Abbondandolo–Benedetti–Edtmair (2025) and McDuff–Siegel (2025); the Legendrian layers those of Ekholm–Honda–Kálmán (2016) and Casals–Weng; the gauge layers those of Kronheimer–Mrowka–Ozsváth–Szabó (2007) and Manolescu (2003). Rests on the sources read: ABE25 Introduction, MSi25 §1.2b, EHK16 §1, CW §4.6, KMOS07 §4, and the README's citation of Man03 §6.

Scope: mainstream mathematics — symplectic and low-dimensional topology; headline sources AAO08 (Int. Math. Res. Not. 2008), KMOS07 (Ann. of Math. 165, 2007), Man03 (Geom. Topol. 7 (2003) 889–932, read from the printed head of the text); the first two venues as the References give them, not reopened this round.

## Source issues

- **Misprint** in EN18 at Example 3.5, printed p. 12: the source says the standard Legendrian unknot has Thurston–Bennequin number 1; it should be −1; affects nothing.
- **Misprint** in EN18 at Remark 3.4, printed p. 12: the source says the base-point variable of a component has degree twice its rotation number; it should be minus twice, as in its own §3.1; affects a stated result.
- **Misprint** in KMOS07 at Definition 4.6 and the display before it, §4.5: the source says the moduli space of trajectories from a to b is the stable manifold of a meeting the unstable manifold of a (then of b); it should be the unstable manifold of a meeting the stable manifold of b, as its next paragraph uses; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "910e8bc73b952cf75d32159820d6f93a2097c872", "job": "REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~11", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

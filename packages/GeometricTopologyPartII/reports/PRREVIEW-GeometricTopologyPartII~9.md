# Review of GeometricTopologyPartII (pull request #3784 at 974b51a)

**Verdict:** needs changes

**Summary.** Two findings, both false sentences outside the stated results; every theorem I could check against its source, and every Lean statement, is correct as stated. First, the README says that Neumann and Zagier use the basis (μ, −λ) in its own notation and that their cusp shape is −τ. In fact, with the README's own orientation convention (outward normal first, μ·λ = +1), the README's basis *is* Neumann–Zagier's, and a §1.4 Check gives the mirror a cusp shape with negative imaginary part, against §1.4's own theorem. Second, the route of §3.2 asserts an integrality of I_λ over ℂ[I_μ] that is false for admissible peripheral bases. There are also nine small corrections, three format notes and one question for the author. One item is left for the human reviewers: three main sources could not be read.

## R01 (P2) — The README's basis (μ_i, λ_i) is Neumann–Zagier's, not its negative, so the sentences giving their cusp shape as −τ_i, and the Check giving the mirror a shape of negative imaginary part, are false

**Why it matters.** Anyone who reads Neumann–Zagier through these sentences will flip the sign of their expansion v = c₁u + ⋯. They will then get a cusp shape of negative imaginary part, which contradicts §1.4.

**Where the README says it.** The Conventions (lines 140–142) say Neumann and Zagier "use the basis (μ_i, −λ_i), which replaces τ_i by −τ_i". §4.3 (lines 723–724) says the same.

**How I know.** The README cites Hodgson–Masai's footnote 2 (p. 13) for this, but that footnote compares Neumann–Zagier with the *standard* knot basis, not with the README's basis. For the standard basis, Hodgson–Masai's Remark 2.1 (pp. 5–6) says the cusp shape has negative imaginary part.

- The standard meridian and longitude meet with μ·λ = +1 on the boundary of the tubular neighbourhood. At a point of the torus r = ε around the oriented z-axis, (∂_r, ∂_φ, ∂_z) is a positive frame.
- So on ∂M̄ oriented outward-normal first, the standard pair meets with μ·λ = −1.
- The README's positive basis is therefore (μ, −λ_std), which is exactly Neumann–Zagier's basis.

The numbers agree. Hodgson–Masai's Example 5.1 (p. 13) records Neumann–Zagier's linear coefficient for the figure-eight knot as c₁ = 2√−3. That is the README's own τ, both in the Check of §1.4 and in the Check of §4.3.

**The mirror clause.** Separately, the figure-eight Check of §1.4 (line 331) says the imaginary part is "negative for the mirror". But §1.4 proves Im τ_i > 0 in the pinned orientation for every cusp. The very next Check also shows that reflection sends τ to −τ̄, which has the same imaginary part.

**Repair.** In both places, say that Neumann–Zagier's basis is this roadmap's (μ_i, λ_i). Say also that the standard knot-theoretic basis used by Hodgson–Masai and SnapPy is (μ_i, −λ_i), in which the shape is −τ_i, with negative imaginary part. Delete "and negative for the mirror".

## R02 (P2) — The route of 3.2 asserts that I_{λ_i} is integral over ℂ[I_{μ_i}] on the image of r_i; this is false, and the local fact the route needs holds for a different reason

**Why it matters.** Anyone who formalises the route (lines 610–612) will be asked to prove a false lemma.

**How I know.** The claim already fails on X(ℤ²): fix m = 1, and ℓ + ℓ⁻¹ is free, so it is not integral over ℂ[m + m⁻¹].

It also fails on a canonical curve, for a basis the Conventions allow:

- Regard the figure-eight exterior as the exterior of the core of its slope-4 filling. Take meridian μ′ = 4μ + λ and longitude λ′ = −μ, so that μ′·λ′ = +1.
- Slope 4 is a vertex slope of the norm on X₀ (the Check of §5.4).
- By Boyer–Zhang, Proposition 4.7(2) (p. 762), at the ideal point associated with slope 4, f_{μ′} is finite while f_μ has a pole.
- So I_{μ′} is finite there and I_{λ′} = I_μ is infinite. A function integral over ℂ[I_{μ′}] cannot behave like that.

The commuting-matrix relation the README cites gives no algebraic relation between the eigenvalues m and ℓ.

**What the route needs, and why it holds.** The needed fact is local and true. Near ρ₀ we have ρ(μ_i) ≠ ±1, an open condition. So I_{μ_i} = ±2 forces ρ(μ_i) to be ±parabolic. Then ρ(λ_i), which commutes with it, is ±parabolic or ±1, so I_{λ_i} = ±2.

**Repair.** Replace the clause with this argument. The statement of 3.2 is unaffected.

## C01 — MPvL's Lemma 7.3 is not used by the genus formulas

§7.3 (line 1014) asks to "prove here Macasieb–Petersen–van Luijk's Lemma 7.3 for the two cases with k odd, which the genus formulas of §7.4 use". In MPvL, however, Theorems 1.1 and 1.2 follow from Theorems 6.2 and 6.5 (§6). Lemma 7.3 (p. 33) is used only in the proof of Theorem 7.2, the commensurability result, which this roadmap does not state.

Either drop the clause, or say what the odd-k Alexander polynomials serve.

## C02 — The route of 3.1 names k + 1 redundant relators but counts k

The sentence says that "the last [relator], together with one relator per boundary torus" is redundant. Taken literally, that gives a dimension bound of k + 6, not the k + 3 of the displayed count 3(g − 1) − 3k + 2k.

Thurston's own route (proof of 5.6, printed pp. 98–100) is different:

- hollow out k arcs α_i to get N;
- use a presentation of π₁N with m generators and p relators, where m − p = 1 + k;
- add two trace equations per torus (Lemma 5.6.2), giving 3m − 3p − 2k = k + 3.

Rewrite the sentence along these lines, or make the prose agree with the count.

## C03 — GraphManifolds does not consume Layer 8

Line 80 and the downstream-consumers list (lines 1577–1578) say that GraphManifolds consumes Layer 8's JSJ theorems. GraphManifolds says otherwise at its head: its scope paragraph takes the JSJ theorems as hypotheses of its Layer 6 and "does not consume" them.

Say instead that Layer 8 here discharges the hypotheses of GraphManifolds Layer 6. This also stops the text from suggesting a two-way supply between the two roadmaps.

## C04 — The module docstring does not say why only the knot case of hyperbolic Dehn surgery is stated

The headline in the Summary and in §4.4 is the k-cusp theorem with partial fillings. `Suggested.lean` states only the case of one knot in S³ (`hyperbolic_dehn_surgery`, `hyperbolic_dehn_surgery_volume`), because Tau Ceti's `TauCeti.DehnFilling` fills a single knot exterior.

The docstring lists the knot case among the statements but never says that the general form cannot be stated at the pins, or why. Add that sentence.

## C05 — The lens-space theorem is called the smooth form but stated for analytic diffeomorphisms

Line 1235 says `Suggested.lean` "states the smooth form as `nonempty_lensSpace_diffeomorph_iff`". The Lean statement actually uses analytic diffeomorphisms (`≃ₘ^ω`), and its docstring says "analytically diffeomorphic". For compact analytic manifolds the two forms are equivalent, but they are different propositions, and the README's route proves the C^∞ one.

`Nonempty (TauCeti.LensSpace m q ≃ₘ^∞⟮𝓡 (2 * k + 1), 𝓡 (2 * k + 1)⟯ TauCeti.LensSpace m q')` elaborates at the pin. Either state that form, or call the Lean statement the analytic form in the README.

## C06 — The 11.3 Check "Reeb components break the inequality" exhibits no violation

The Reeb foliation of S³ breaks nothing: H₂(S³) = 0, so every pairing ⟨e, [S]⟩ is 0.

Here is an instance that does break the inequality. Every oriented plane field on T³ is homotopic to the tangent plane field of a foliation (Wood), and such a foliation necessarily has Reeb components. Take the plane field pulled back from TS² along T³ → T² → S² (degree one on the second map). It has ⟨e, [T² × pt]⟩ = 2, which exceeds −χ(T²) = 0.

## C07 — A Check relies on HomotopySpheres for a published fact

The Check "E₈ in dimension 8" of 12.1 (line 1436) ends "(Milnor's exotic 7-sphere, by HomotopySpheres)". The project does not take HomotopySpheres as a supplier, and nothing in the Check needs the exoticness.

Drop the parenthesis, or cite the published theorem (Kervaire–Milnor 1963) with its locator.

## C08 — Several targets cite sources without a locator

A reader cannot check these citations as they stand:

- 1.3: Canary–Epstein–Green.
- 3.2: Mumford, for the classical open mapping theorem.
- 3.3: Kapovich; Porti; Hodgson–Kerckhoff.
- 11.1: the dual-norm and fibred-face statements of Thurston's memoir.
- 12.1: Browder; Hirzebruch–Neumann–Koh; Gompf–Stipsicz.

Add the theorem, section or page numbers.

## C09 — The dependency list omits the SurfaceGroupCharacterVarieties revision that Layer 2 and §7.2 cite

The README cites SurfaceGroupCharacterVarieties §§0.1, 0.3, 0.4, 0.5 and 0.7. These sections exist only at the head of the open revision of that roadmap (#3797), which adds its Layer 0.

The description names that revision in prose, but its dependency list names only the SchurWeyl revision. As a result, nothing holds this pull request back until Layer 0 has merged. Add the revision to the list.

## N01 — Pull-request numbers and process wording in the README

"(PR 4019)" appears in the disposition table (line 1605). "The SchurWeyl extension", "the SurfaceGroupCharacterVarieties extension" (including "added by …") and "the SchemeAndStackFoundations extension" appear at lines 62–70, 404, 467, 494–496, 984, 1005, 1078, 1547, 1557–1558 and 1582. All of these refer to pull requests. Write the roadmap and section instead, for example "SchurWeyl Layer 10".

## N02 — The `letI`/`haveI` in `hg₀` are unnecessary

In `hyperbolic_dehn_surgery_volume`, `hg₀` installs the Borel measurable structure with `letI`/`haveI`. The open set `U` already carries one at the pin (instance search finds `BorelSpace U`), so write `g₀.HasFiniteVolume` directly.

## N03 — Six Lean declarations are not named in the README

`IsDevelopingMap`, `slRep`, `cuspedVolume`, `Torus3`, `torus3Model` and `torusLinear` do not appear in the README. Name them where it describes these objects (§§1.1, 2.1, 4.5 and 8.3).

## Questions for the author

- The last clause of 5.4 claims ‖α‖ = s for every slope that is "not a detected boundary slope" and whose filling "has no irreducible characters on X₁". Boyer–Zhang's version (Theorem 6.2, p. 773) assumes a cyclic filling and the zero condition at every ideal point. Their Proposition 4.8 (p. 762) puts the obstruction at an ordinary point in a representation that sends α to ±I and has noncyclic, possibly reducible, image.
  - Which statement of CGLS (§1.1) supports the weaker hypotheses?
  - In particular, does it cover representations with ρ(α) = −I, reducible noncyclic representations, and ideal points that detect closed surfaces when α is a boundary slope not detected on X₁?

  I could not check this myself: no legal copy of CGLS was available.

## Verified sound

| Statement | Instances tried | Values computed (source side / roadmap side) | Result | Change |
|---|---|---|---|---|
| 1.5 completeness at parabolic holonomy | Thurston §5.8, Lemma 5.8.1 (p. 103), proof of 5.8.2 | Parabolic H(α) forces parabolic H(β), standard end; Mostow makes Tr⁻¹(±2,…,±2) one point / README same | holds | none |
| 3.1 dimension bound | Thurston 5.6 (p. 97), proof pp. 98–100 | m − p = 1 + k, 3m − 3p − 2k = k + 3 / README 3g − k − 3 equations gives k + 3; prose says k + 1 redundant | statement holds | C02 |
| 3.3 H¹ dimensions | ℤ², parabolic image | h⁰ = 1, h² = 1, χ(T²) = 0 gives h¹ = 2; Z¹ = 2 + 2 = 4 / README 4 and 2 | holds | C08 (locators) |
| 4.1 deformation space | Boileau–Porti II, Thm 1.1 (arXiv p. 11); figure-eight | coefficient parametrisation near (∞,…,∞) / y = 2 gives r² − 3r + 3 = 0, r = (3 ± √−3)/2 | holds | none |
| 4.5 volumes of fillings | Thurston 6.5.6, §5.11 (5.11.2a) | strict decrease; solid-torus volume πl sinh² r₀; continuity / Weeks 0.9427 < 3.6638 | holds | none |
| 5.2 ideal points | AlgebraicCurves 0.3, Layer 2 on main | places and affine models exist / CS §1.4 not readable | consistent | none |
| 5.4 CS seminorm | Boyer–Zhang Prop 5.2 (p. 766), Thm 6.2 (p. 773); figure-eight | finite polygon, vertices at associated slopes / slopes ±4, ‖μ‖ = s | holds; last clause unclear | Q1 |
| 7.1 Riley normal form | MPvL §2.2.2 (pp. 7–8); exact computation | AB⁻¹ = [[1+u, λ],[λ⁻¹u, 1]], trace 2 + u; figure-eight value at u = r − 2 is (1 − r)y + r² − r + 1 | holds | none |
| 7.2 Riley polynomials | entry (1,2) of AW − WB, computed exactly | trefoil, figure-eight, J(4,±2), J(4,4) factorisation, J(3,2) = J(2,−2): all equal README up to units | holds | none |
| 7.3 J(k,l) groups | MPvL (4)–(6), p. 9; Lemma 7.3, p. 33 | presentations match; Lemma 7.3 used only in Thm 7.2's proof / README says genus uses it | false clause | C01 |
| 7.4 MPvL theorems | Theorems 1.1, 1.2, Cor 1.5 (p. 2) | J(2,−2): m=1, n=−1, a=1, b=0 gives 1; X₀(4,4): \|n\|−1 = 1; Y(4,2n): \|n\|−1 | holds | none |
| 9.1 cyclic surgery | Boyer–Zhang §7 (p. 779), §9 use of CGLS 2.0.1; T(2,3) | fillings 5, 7 cyclic, Δ(5,7) = 2, Δ(∞,5) = 1 / README same | holds | none |
| 9.2 Gordon–Luecke | unknot, trefoil | unknot 1/n fillings S³; trefoil +1 gives Poincaré sphere, π₁ of order 120 | consistent | source not readable |
| 11.1 Thurston norm | trefoil; T² × I | x = 2·1 − 1 = 1, unit ball [−1,1]; x ≡ 0 on T² × I | holds | C08 |
| 12.1 plumbing in dim 2n | n = 1 annuli; D(TS²); E₈ in dim 8 | punctured torus, form [[0,1],[−1,0]]; e = 2, \|H₁(ℝP³)\| = 2; det E₈ = 1; swap sign (−1)ⁿ | holds | C07 |
| 12.2 Neumann plumbing | triangle; A_k chain; e8Plumbing | det 0 / −4 after one sign flip; \|det\| = k + 1; e8Plumbing weights −2 (pinned) | holds | none |
| 2.1 points of X_k(Γ) | char 2, Γ = ℤ, t = 0; Q₈ | λ² = 1 forces λ = 1; Q₈ trace 2, −2, 0 not realisable over ℝ | holds | none |
| Cusp shape sign (R01) | HM Rem 2.1, fn 2, Ex 5.1; frame (−∂_r, ∂_φ, ∂_z) | standard μ·λ = −1 on ∂M̄; NZ c₁ = 2√−3 = README τ | README sentences false | R01 |
| 3.2 integrality (R02) | figure-eight, basis (4μ+λ, −μ); BZ Prop 4.7 | I_{μ′} finite, I_{λ′} pole at slope-4 ideal point | false | R02 |
| `exists_developingMap` | M simply connected, X locally path connected | germ space is a covering by unique extension; section exists; M nonempty by SimplyConnectedSpace | true | none |
| `exists_smul_of_isDevelopingMap` | ConnectedSpace M | g′g⁻¹ locally constant via unique extension; uniqueness needs nonempty, included | true | none |
| `exists_semisimple_of_traceFunction` | char 2, Q₈ | Chenevier 2.12 via IntegralHecke §1.2; h_comm derivable from δ = 1 | true | none |
| `exists_conj_of_trace_eq` | [[1,1],[0,1]] versus trivial | same trace; first not semisimple, excluded by hypothesis | true | none |
| `hyperbolic_dehn_surgery` | figure-eight | E ⊇ {∞, 0, ±1, …, ±4} (Thurston 4.7); finite | true | C04 |
| `hyperbolic_dehn_surgery_volume` | incomplete g₀ | HyperbolicMetric includes completeness (pin), so incomplete finite-volume structures excluded | true | N02 |
| `exists_diffeotopy_of_homotopic` | constant isotopy | Diffeotopy starts at id (snd_apply_zero'), not vacuous; Haken includes IsSphereBoundsBall | true | none |
| `existsUnique_diffeotopic_torusLinear` | diag(−1,1,1) | in GL₃(ℤ) \ SL₃(ℤ); distinct A act differently on H₁ | true | none |
| `nonempty_lensSpace_diffeomorph_iff` | m=7: (1,1) vs (1,2); m=5: (1,1,1) vs (1,1,2); m=1 | no a, σ, ε; no; trivially yes | true | C05 |
| `nonempty_lensSpace_homeomorph_iff` | k = 1, q = ![1, q₁] | identity σ gives ±q₁; swap gives ±q₁⁻¹ | true | none |

- Downstream use: hyperbolic Dehn surgery with volumes (consumer GeometricTopology 7.3), 6 clauses: M → `TauCeti.IsFiniteVolumeHyperbolic`; core M̄ → GeometricTopology 7.3; slopes → `TauCeti.Slope`; filling → `TauCeti.DehnFilling` (knot only; general GeometricTopology 5.2, not statable); volume → `TauCeti.hypVolumeOfMetric`, `cuspedVolume`; finite sets → `Set.Finite`.
- Downstream use: π₀ Diff(T³) ≅ GL₃(ℤ) (consumer FourDimensionalTorusSurgery §2.1), 5 clauses: T³ → `Torus3` (same type and model as that roadmap's `Torus3`, `torus3Model`); diffeomorphism → Mathlib `Diffeomorph`; isotopy → `TauCeti.Diffeotopy` (starts at id); GL₃(ℤ) → Mathlib `GL`; linear map → `torusLinear`.
- Downstream use: cyclic surgery (consumer GeometricTopology 5.4, `cyclic_surgery_theorem`), 5 clauses: irreducible → `TauCeti.IsSphereBoundsBall`; not Seifert → `TauCeti.IsSeifertFibered`; cyclic π₁ → Mathlib `IsCyclic`, `FundamentalGroup`; distance → GeometricTopology 5.1 slopes; norm curve → §§4.6, 5.4 here.
- Source locators checked against the text: 24. These are Thurston 4.7, 5.6, Lemma 5.6.2, §5.8, Lemma 5.8.1, 5.8.2, §5.11, 6.5.6; Boileau–Porti II.1.1; Boyer–Zhang 4.7, 5.2, 6.2, §§7, 9; MPvL §2.2.2, (4)–(6), Thms 1.1, 1.2, Cor 1.5, Lemma 7.3; Hatcher 1.9–1.18; Hodgson–Masai Rem 2.1, (5.1), Ex 5.1.
- Library declarations opened at the pin:
  - `TauCeti.HyperbolicMetric` (Geometry/Manifold/Riemannian/Hyperbolic.lean)
  - `TauCeti.IsFiniteVolumeHyperbolic` (…/Hyperbolic/FiniteVolume.lean)
  - `TauCeti.hypVolumeOfMetric` (…/Hyperbolic/Volume.lean)
  - `TauCeti.Diffeotopy` (Geometry/Diffeomorphism/Diffeotopy/Basic.lean)
  - `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` (Geometry/Manifold/Haken.lean)
  - `TauCeti.DehnFilling` (LowDimTopology/DehnSurgery/Filling.lean)
  - `TauCeti.smulGroupoid` (Geometry/Manifold/SMulGroupoid.lean)
  - `TauCeti.lensRotation` (AlgebraicTopology/UniversalCover/LensSpace/Basic.lean)
  - `TauCeti.e8Plumbing` (LowDimTopology/Plumbing/E8.lean)
  - Mathlib `Representation.IsSemisimpleRepresentation` (RepresentationTheory/Semisimple.lean)
  - 17 further Tau Ceti names resolved.
- Cross-roadmap citations resolved:
  - On main: GeometricTopology (19 section ids, including 5.4.1, 5.4.2, 7.3.1, 8.5.1, 11.2), SurfaceGroupCharacterVarieties §§4.1, 7.2, KleinianGroups, AlgebraicCurves, IntegralHeckeAndGaloisDeterminants §§0.2, 0.5, 1.2 with their Lean names, FreeGroupsAndLimitGroups, ReductiveGroupsPartII, MorseNovikov, CharacteristicClasses, AlgebraicTopology, SmoothBundlesConnections, RiemannianGeometry, FourManifolds, HomotopySpheres 6B.
  - At open heads: TanglesLongKnotsAndSatellites §§6.1–6.4, GraphManifolds, EquivariantKhovanovHomology §§7.4–7.5, SchurWeyl §§10.6–10.10, SurfaceGroupCharacterVarieties §§0.5, 0.7, SchemeAndStackFoundations §0.9b, DiffeomorphismGroupsOfThreeManifolds.
- Elaboration: `lake env lean` of `TauCetiRoadmap/GeometricTopologyPartII/Suggested.lean` gives only 10 `sorry` warnings. A copy elaborated with probes showed:
  - no theorem closes by `rfl`, `trivial`, `infer_instance`, `simp` or `decide`;
  - `g₀.HasFiniteVolume` without `letI` elaborates;
  - the `≃ₘ^∞` lens form elaborates.
  Elaborated signatures were compared with the README statements: no binder lost.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the PR-number hit is real (N01); the `letI`/`haveI` hit is real (N02); of the dropped-name hits, one is real (C07) and three are set aside (below).

Overlap check: read TanglesLongKnotsAndSatellites, GeometricTopology (main and open revisions), CombinatorialHeegaardFloer, FourManifolds, GraphManifolds and DiffeomorphismGroupsOfThreeManifolds. Shared objects and their owners:

- Riley normal form, Riley polynomial, J(k,l) groups: TanglesLongKnotsAndSatellites, cited here.
- Statements of hyperbolic Dehn surgery, cyclic surgery, Gordon–Luecke, JSJ, lens spaces and the Thurston norm: GeometricTopology; proofs here, which both sides agree on.
- The 4-dimensional E₈ plumbing: FourManifolds §1.6, cited as an instance.
- Plumbing graphs and M(Γ): GraphManifolds. Four-dimensional plumbings and ∂P(Γ) = M(Γ): here, which GraphManifolds agrees with.
- Lattice homology: CombinatorialHeegaardFloer.
- π₀ Diff of Haken manifolds: here, consumed by DiffeomorphismGroupsOfThreeManifolds and FourDimensionalTorusSurgery.

Source independence: 18 passages compared with 7 sources (Thurston notes, Boileau–Porti, Boyer–Zhang, MPvL, Hatcher, Hodgson–Masai, Garoufalidis–Zagier); nothing shared beyond forced formulas and hypothesis lists. Largest share: Thurston's notes, 13 of about 110 locators. Contents compared with Thurston's chapters 4–6: independent. Only Layers 1, 3 and 4 draw on them, in an order forced by the *Needs:* lines (3.1 before 4.1–4.4 before 4.5). Within Layer 7, the order 7.1 → 7.4 follows MPvL §§2.2–6, but it is forced by 7.2 needing 7.1 and 7.4 needing 7.2–7.3, and 7.5 is the roadmap's own.

Research link: Layers 3–7 and 9 prove the deformation and character-variety theory behind Thurston 1979 (hyperbolic Dehn surgery), Culler–Shalen 1983 and Culler–Gordon–Luecke–Shalen 1987 (cyclic surgery), Cooper–Culler–Gillet–Long–Shalen 1994 (A-polynomial), Boyer–Zhang 1998 and Macasieb–Petersen–van Luijk 2011. Layer 12.3 proves Piccirillo 2020. Basis: the README and Boyer–Zhang and MPvL, which I read.

## Not verifiable

- Culler–Shalen 1983 and CGLS 1987: the only copies are on JSTOR, behind a paywall; no legal copy found.
- Gordon–Luecke 1989, Neumann 1981, Milnor 1966: the AMS site returned HTTP 403 to the sources service.
- Neumann–Zagier 1985 (Elsevier), Hatcher–Thurston 1985 and CCGLS 1994 (Springer): paywalled; recorded as uncertified.
- Thurston, *A norm for the homology of 3-manifolds* (1986): no legal source found.
- Gabai 1987: Project Euclid landing page without a PDF.
- Goldman, Kapovich, Porti, Hodgson–Kerckhoff, Browder, Hirzebruch–Neumann–Koh, Gompf–Stipsicz: books or memoirs not fetched; several are cited without locators (C08).

Automatic checks set aside as false positives: three mentions of HomotopySpheres (the instance remark in 12.1, the scope list, and the downstream-consumers list) describe that roadmap and do not cite it as a supplier.

## Source issues

- **Misprint** in Thurston1979 (The Geometry and Topology of Three-Manifolds) at Lemma 5.8.1, proof, printed p. 103: the source says the complex length of an isometry of trace λ + λ⁻¹ is log λ; it should be 2 log λ, the logarithm of the eigenvalue ratio λ²; affects nothing.
- **Error** in Thurston1979 at Theorem 5.6, Remark, printed p. 97: the source says condition (b), no fixed point at infinity, is also equivalent to the holonomy group being solvable; it should say only that fixing a point at infinity implies solvable, since the Klein four-group in PSL(2,ℂ) satisfies (b) and is abelian; affects nothing.

## For the human reviewers

- Not tested: the texts of Culler–Shalen 1983, CGLS 1987 and Gordon–Luecke 1989, the main sources of Layers 2, 5 and 9, could not be read from a legal place (JSTOR paywall; AMS returned 403). Their locators and wording were not compared. Thurston's notes, the source with the largest share, were read (chapters 4–6, SLMath electronic edition).

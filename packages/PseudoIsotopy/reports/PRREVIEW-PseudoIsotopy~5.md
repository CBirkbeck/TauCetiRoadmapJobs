# Review of PseudoIsotopy (pull request #7162 at 86010cb)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding. The previous review's three findings and nine smaller remarks are repaired (the first k-invariant is now §4.5, the concordance theorem has its source, the Needs lines are complete), but the repair of the boundary convention left the function space of a manifold with boundary defined in two ways that are not equal: `P(M)` acts on functions equal to `pr₂` near `∂M × [0, 1]`, while Layer 2 and CerfTheory work with a fixed frozen collar, and the README equates the two. The closed case (Layer 3 and `Suggested.lean`) is unaffected. There is one small correction and one format note. For the humans: Igusa's 1984 paper and Hudson's paper could not be read, and the roadmap depends on the open WhiteheadTorsionAndSCobordism pull request.

## R01 (P2) — Conventions 3 defines `𝓕(M)` by "equal to `pr₂` on a neighbourhood of `∂M × [0, 1]`" and then equates it with the cornered triad space of the fixed frozen collar; the two differ, and `P(M)` preserves only the first.

For `∂M ≠ ∅`, §1.2 lets `P(M)` act on `𝓕(M)` and Layer 4 then applies Layer 2, which is stated for `𝓕(W)` with a fixed frozen collar, to families in `𝓕(M)`. An implementer has to pick one of the two spaces, and with either choice one of these steps is not available as written. CerfTheory §1.3 defines the function space of a cornered triad as the functions equal to the reference function on `U`, the image of the collar on `∂_vW × [0, 1/2)`; Conventions 3 (line 67) repeats this ("equal to the reference function `pr₂` on the frozen collar") and concludes "Thus `𝓕(M) = 𝓕(M × [0, 1])`" (line 71). Take `M = [0, 1]`, a point `(x₀, 1/2)` of `U`, a smooth `β` with `0 ≤ β ≤ 1`, `β = 0` near `x = 0, 1` and `β(x₀) = 1`, and `g(x, t) = (x, t + ε β(x) t(1 − t))` with `0 < ε < 1` (the t-derivative is at least `1 − ε > 0`). Then `g` preserves levels near `{0, 1} × [0, 1]`, so `g ∈ P(M)` by Conventions 2, and `g · pr₂ = pr₂ ∘ g⁻¹` equals `pr₂` near `{0, 1} × [0, 1]`, so it is in `𝓕(M)` by the first sentence of Conventions 3; but it differs from `pr₂` at `(x₀, 1/2) ∈ U`, so it is not in the cornered triad space. This is the README's own Check of §1.1 with a cutoff. Reading "a neighbourhood" in Conventions 2 as the fixed `U` does not help: an isotopy `(h_t(x), t)` that preserves levels everywhere and pushes `x₀` out of the collar, followed by a diffeomorphism that preserves levels only on `U`, no longer preserves levels on `U`, so that set is not a group.

Smallest change, one of two. Either ask in Conventions 2 that a pseudo-isotopy map the frozen collar `U` to itself and preserve `pr₂` on it: this is a group, it acts on the cornered triad space, the stabilizer of `pr₂` is the isotopies preserving `U`, the gradient-flow section of §1.2 is the identity on `U`, and the comparison of §1.1 goes through with restrictions to `U` in place of germs. Or keep Conventions 2, define `𝓕(M)` by the condition near `∂M × [0, 1]` only, delete the equality, and add the statement that carries Layer 2 over to it (for instance that the inclusion of the pair `(𝓕(M × [0, 1]), 𝓔(M × [0, 1]))` for one collar into `(𝓕(M), 𝓔(M))` induces bijections on `π₀ 𝓔` and on the relative `π₁`).

## C01 — §4.3 makes the construction of χ "with both its components" part of the target, but no cited text that could be read constructs it.

Singh (§1, p. 3) names χ and refers to Igusa's 1984 paper; Igusa's 2021 paper (§2, p. 14) gives only the factorisation of the `π₂ M`-component through `H₃(π; π₂ M)` and the cap product with `k₁`, again referring to 1984. Exactness at `Wh₁⁺` needs the `ℤ/2`-component and the map `K₃(ℤ[π]) → H₃(π; π₂ M)` as well. The References give the 1984 paper by its page range only (pp. 104–172); a section or theorem number there for the definition of χ would let an implementer find it. This is what remains of the previous review's C01.

## N01 — §3.3 speaks of "the nerve of `𝓖_q`", but §3.2 defines `𝓖_i`, indexed by the index i, as a union over the number q of pairs.

Name the space of §3.2, or define the piece with q pairs.

## Verified sound

Previous review (at 64451a0), finding by finding. R01 (Cerf's lemma false for `∂M ≠ ∅`): repaired in substance: Conventions 2 now asks `pr₂ ∘ f = pr₂` "on a neighbourhood of `∂M × [0, 1]`", §1.1 adds the comparison with Hatcher–Wagoner's group and a Check; what it leaves is R01 above. R02 (`k₁ M` undefined): repaired by §4.5 ("Define the first k-invariant `k₁ M ∈ H³(π; π₂ M)` … as the first obstruction to a section of this fibration"), with the Check asked for. R03 (Needs on WhiteheadTorsionAndSCobordism): the author took the first of the two repairs offered, no change of text and that pull request merging first (the description's dependency list); the `§1.1` citation of 4.1 is gone; see the last section. C01 partly (above). C02 repaired (second step of 2.2, lines 222–228). C03 repaired ("in local coordinates of the `(n + 1)`-manifold W"). C04 repaired ("an orientation-preserving diffeomorphism of `Dⁿ`"). C05 repaired ("the groups `Wh₁⁺` and `Wh₂` on either side of `π₀ P(M)`"). C06 repaired (Hudson, Theorem 2.1 and Addendum 2.1.2, through Muñoz-Echániz, Theorem 3.1, p. 12). C07 repaired (3.2 lists §2.4; 3.4 lists GeometricTopology §§1.1 and 3.3; 1.1 lists CerfTheory §3.2). C08 repaired (description). N01 repaired (`Γₙ` as a cokernel).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions 2–3, `𝓕(M)` against `𝓕(M × [0,1])` | M = [0,1], g = (x, t + εβ(x)t(1−t)), β(x₀) = 1, β = 0 near 0, 1 | ∂ₜ ≥ 1 − ε > 0; g ∈ P(M); g·pr₂ = pr₂ near ends, ≠ pr₂ at (x₀, 1/2) ∈ U | two spaces differ; action only on the first | R01 |
| Conventions 2 with fixed U | isotopy h_t pushing x₀ out of U, then g level-preserving on U only | composite changes level at (x₀, t) for t near 1 | not a group | R01 |
| 1.1 Check, M a point | diffeomorphisms of [0,1] fixing 0 | {f(0)=0, f(1)=1, f′>0}, convex | true | none |
| 1.1 Check, g with ε x(1−x) t(1−t) | 0 < ε < 4 | ∂ₜ = 1 + εx(1−x)(1−2t) ≥ 1 − ε/4; levels kept only at x = 0, 1; pr₂∘g⁻¹ < pr₂ in the open square | true | none |
| 1.1 comparison with Hatcher–Wagoner's group | germs along ∂M×I | isotopies from id contractible (HW Remark, p. 19); germs fixing ∂M×I contract to (x+ua, ub, t+uc), b>0, a convex set; same fibre | route sound | none |
| 1.1 concordance theorem | dim Q = 0, N = ℝ³; Q = S¹, N = ℝ³ | points: isotopic; codimension 2 excluded by dim N ≥ dim Q + 3; Muñoz-Echániz Thm 3.1: p ≤ d − 3 | matches | none |
| 1.1 Lemma 1.1 route | dim M = 6, k = 3 | A: index ≤ 2, core codim ≥ 4; B dually index ≤ 3, codim ≥ 3; HW p. 19 same A, B | holds | none |
| 1.2 Cerf's lemma, closed M and M with collar | f ∈ 𝓔, product metric | f = pr₂ near ∂M×I gives gradient ∂ₜ there, section identity there; stabilizer of pr₂ = J(M) | true for the germ space | R01 for the collar |
| 1.2 stacking | f = g = pr₂ | (2t)/2 = t; (1 + 2t − 1)/2 = t | consistent, HW p. 18 | none |
| Conventions 4, flow invariance | field ∂ₜ on collar | flow lines in collar are full verticals V₀ → V₁, none ends at a critical point | true | none |
| 2.1 group of pairs (g, φ) | f = pr₂ on collar, g = id × φ there | φ∘pr₂∘(id×φ)⁻¹ = pr₂; g(U) = U, so a group | consistent; Cerf I 3.1, 3°, p. 24 | none |
| 2.1 Checks | x⁴+sx²+tx; three points on a level | disc(4x³+2sx+t) = −16(8s³+27t²), zero set 8s³+27t² = 0; 3 − 1 = 2 | true | none |
| 2.2 route | orders 3 and 4; value coincidences | order 4 sees x⁴; coincidences handled by Σ aᵢβᵢ with Sard, as CerfTheory §2.5 | sound | none |
| 2.3 locators | HW I §§3–8 | Thm 3.1 p. 42; §4 p. 51; §5 p. 54; §6 p. 62; Lemma 7.1 p. 65; Prop 8.1 p. 68; Prop 8.2 p. 70 | match | none |
| 2.4 locators | Cerf II–IV, HW V | II 4.1 Props 3, 4; III 1.3 Cor 2; III 2.4 Prop 4; IV Props 1, 2, 4, 5; HW V §§1–5 at pp. 172, 180, 184, 199, 206 | match | none |
| 3.1 Théorème 1 | any compact triad | Cerf p. 96: no hypothesis beyond compact triad, 𝒪 path-connected, 1′ equivalent | match | none |
| 3.2 Théorème 2 | Cerf p. 100 | dim V = n−1, n ≥ 6, π₁V = 0, 2 ≤ i ≤ n−3 on both sides | match | N01 for 3.3 |
| 3.4 Théorème 3, Théorème 0, Corollaire 2 | n = 6; reflection of Dⁿ | π₁V = 0, dim V ≥ 5 (Cerf pp. 8, 156); π₀Diff(Dⁿ) = ℤ/2 ⟺ π₀Diff⁺ = 0; Γₙ = coker | match | none |
| 4.1 `Wh₁⁺`, `Wh₂(1)` | π = 1; π = Γ = ℤ/2; π = D∞ | 0; (ℤ/2)²/⟨b·1⟩ = ℤ/2; one ℤ/2 per nontrivial class, infinitely many; w₁₂(1)⁴ generates K₂(ℤ) | agree with 4.4 Check | none |
| 4.3 sequence, splitting | π = 1; Singh p. 3 | 0 → π₀P → 0 for π = 1; dim ≥ 6; χ = 0 and Θ_σ when k₁ = 0; Θ on ker Σ independent of σ | supported | C01 |
| 4.5 definition | fibre of P₂ → P₁ | π₁F = 0 (π₁P₂ ≅ π₁P₁), π₂F = π₂M, πᵢF = 0 for i ≥ 3; primary obstruction in H³, higher coefficients 0 | well defined by AlgebraicTopology §8.9 | none |
| 4.5 Check | M = ℝP² × D⁴ | H³(ℤ/2; ℤ⁻) = ℤ/2; H³(ℝP^∞; ℤ/2) = ℤ/2; H³(ℝP²; ℤ/2) = 0; M → P₂ 3-connected; H³(ℤ/2; ℤ) = 0 | k₁ ≠ 0, true | none |
| `PseudoIsotopyGroup` | closed V | `fixingSubgroup` of diffeomorphisms of V × Icc 0 1 at {p.2 = 0}; no vertical boundary | Cerf's Définition 2 | none |
| `connectedSpace_pseudoIsotopy` | `rfl`, `simp`, `infer_instance` | all fail; binders compact, T2, model 𝓡 n, simply connected, 5 ≤ n | not padding; equals README | none |
| `natCard_zerothHomotopy_diff_closedBall` | `rfl`, `simp`, `infer_instance`, `decide` | all fail; 6 ≤ n | not padding; equals README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CerfTheory §§1.1–1.3, 3.2, 3.2a | yes (main) | yes | ordered decompositions in §3.2a |
| 1.1 | GeometricTopology §§1.1, 3.1–3.3 | yes (main) | yes | collars; Diff(M); isotopy extension |
| 1.2 | CerfTheory §§1.3, 2.6 | yes | yes, for a fixed collar U | R01 |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 1.2 Check | WhiteheadTorsionAndSCobordism §5.4 | open pull request it depends on | yes, n + 1 ≥ 6, also cornered | Check only |
| 2.1 | CerfTheory §§1.2–1.3, 2.1–2.3, 2.5 | yes | yes | uniform interior in §1.2 |
| 2.2 | CerfTheory §§1.2, 2.4–2.5 | yes | yes | both steps of the route are §2.5's |
| 2.2 | DifferentialGeometry §10.2 | yes | yes | Sard |
| 2.3 | CerfTheory §§1.2–1.3, 3.1–3.4 | yes | yes | prescribed field on U in §3.1 |
| 2.4 | CerfTheory §§1.3, 3.2a, 3.4 | yes | yes | |
| 2.4 | WhiteheadTorsionAndSCobordism §§5.1–5.3 | open pull request it depends on | yes, on triads and cornered triads | |
| 3.1 | CerfTheory §§2.5, 3.2a | yes | yes | |
| 3.3 | AlgebraicKTheory §§1.1–1.3 | yes | yes | |
| 3.4 | GeometricTopology §§1.1, 3.3 | yes | yes | restriction fibration, disc theorem |
| 4.1 | AlgebraicKTheory §§5.1–5.2 | yes | yes | |
| 4.1 | K2SymbolsBrauer §§6.12, 12.10 | yes | yes | |
| 4.2 | WhiteheadTorsionAndSCobordism §§5.1–5.3 | open pull request it depends on | yes | slide as `e_q ↦ e_q ± g e_p` |
| 4.2 | CerfTheory §3.2a | yes | yes | |
| 4.3 | GeneralAlgebraicKTheory Layer 3 | yes | yes | K-groups of rings |
| 4.5 | AlgebraicTopology §§5.5, 8.9, 8.20 | yes | yes | fibre transport; section obstructions with local coefficients, first class independent for an (n−1)-connected fibre; P₂K → P₁K |

- Source locators checked against the text: 22 in Cerf1970 (numdam scan), 27 in HatcherWagoner1973 (numdam scan), 3 in Singh2021, 2 in Igusa2021, 1 in Munoz2023. Witnesses: Cerf1970 lines 135–152, 697, 752–762, 823, 1824–1826, 2245, 2458, 2530, 2566, 2733, 3035, 3119–3123, 3265, 5305–5306; HatcherWagoner1973 lines 24–65, 395–435, 989, 1213, 1281, 1450, 1517, 1638, 1888, 2346, 2981, 3916, 4116, 4216, 4615, 4723, 4852, 5031, 5238, 5340, 5647, 6158, 6330; Singh2021 lines 95–108, 432–475, 1362–1367; Igusa2021 lines 49–52, 567–579; Munoz2023 lines 546–549.
- Library declarations opened at the pins: `TauCeti.RelativeDiff` (Geometry/Diffeomorphism/FixingSubgroup/Basic.lean), `TauCeti.Diff` (Geometry/Diffeomorphism/Group.lean), `TauCeti.Diffeotopy` (Geometry/Diffeomorphism/Diffeotopy/Basic.lean), `TauCeti.instIsManifoldClosedBall` (Geometry/Manifold/Instances/ClosedBall/Basic.lean), the scoped weak Whitney instance (Geometry/Diffeomorphism/Topology.lean), `TauCeti.AlgebraicK2` (LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/K2.lean). No pseudo-isotopy group, `Wh₂`, k-invariant or `K₃` at the pins.
- Cross-roadmap citations resolved: the 20 rows above; KirbyCalculus (§3.2) and TopologicalManifolds at their open heads cite PseudoIsotopy §§2.2–2.4 and §3.4, which exist with those subjects.
- Dependency check: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`. Section check: four lines, `WhiteheadTorsionAndSCobordism §5.1` and `§5.3` at README lines 275 and 372, each "no roadmap has that name"; no cycle, no section without a Needs line, no other unresolved citation.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (two declarations). `#check @` of the three declarations in a scratch file: the elaborated types equal the README statements, no binder lost, nothing changed. The file is unchanged since the previous review.
- Nothing outside the folder is changed by the pull request. `metadata.toml` has `topic = "math.GT"` and `core = true`. The description agrees with the head sentence by sentence (boundary convention, suppliers, the Lean file, the sources).
- Headline theorems: Cerf's pseudo-isotopy theorem (stated), the disc corollary (stated), the Hatcher–Wagoner–Igusa sequence (named in the module docstring as not statable: no `K₃` at the pins, and Σ, ρ, χ are constructions).

Downstream use: Cerf's pseudo-isotopy theorem (Summary, 3.4), 6 clauses: V closed → `CompactSpace`, `T2Space`, model `𝓡 n`; simply connected → `SimplyConnectedSpace`; dim ≥ 5 → `5 ≤ n`; P(V) → `PseudoIsotopyGroup` on `TauCeti.RelativeDiff`; topology → the scoped weak Whitney instance; connected → `ConnectedSpace`.

Downstream use: `π₀ Diff⁺(Dⁿ) = 0` for n ≥ 6 (Summary, 3.4), 4 clauses: Dⁿ → `TauCeti.instIsManifoldClosedBall`; Diff(Dⁿ) with topology → `TauCeti.Diff`; orientation → the two-component form; n ≥ 6 → `6 ≤ n`.

Downstream use: Hatcher–Wagoner–Igusa sequence (Summary, 4.3), 12 clauses: M compact connected, dim ≥ 6 → Mathlib; P(M) with boundary → Conventions 2, 1.1; π₀P(M) ≅ π₀𝓔(M) ≅ π₁(𝓕, 𝓔) → 1.2, and its transfer to the fixed-collar space of Layer 2 → none (R01); K₃(ℤ[π]) → GeneralAlgebraicKTheory Layer 3; Wh₂, Wh₁⁺ → 4.1; Σ → 4.2; ρ → 4.3; χ → 4.3 by citation (C01); k₁M → 4.5; section of P₂ → P₁ → 4.5 with AlgebraicTopology §8.20; Θ_σ → 4.3; naturality → 4.3.

Overlap check: read CerfTheory (main and its open revision), KirbyCalculus, WhiteheadTorsionAndSCobordism, KnottedSurfaceMovies, SurfacesInFourManifolds and FourManifolds. Shared objects and owners: one-parameter strata, generic paths, cornered triads and handle moves (CerfTheory, cited; its scope puts two-parameter theory outside); the handle chain complex over `ℤ[π]`, the Whitney trick with fundamental group, the s-cobordism theorem (WhiteheadTorsionAndSCobordism, cited; it names this roadmap as consumer); four-dimensional stable pseudo-isotopy (FourManifolds, excluded here); `π₀ Diff⁺(Sⁿ⁻¹) ≅ Γₙ` (this roadmap; TopologicalManifolds cites §3.4). Nothing else shared.

Source independence: 8 passages compared with 5 sources (the route of Lemma 1.1 and the Remark of p. 19 with HatcherWagoner1973; 2.1's orbit statement and 3.1 with Cerf1970; 4.3 and 4.5 with Singh2021; 4.3 with Igusa2021; the concordance theorem with Munoz2023), none shared beyond statements the mathematics forces; largest share HatcherWagoner1973, about half of some 85 locators; contents compared with HatcherWagoner1973 and Cerf1970: independent (Hatcher–Wagoner's Chapter I is spread over 1.1–2.3, their Chapter V precedes Chapters II–IV here, Layer 2 interleaves both sources; the order 3.1 → 3.4 and 4.1 → 4.4 is forced by the Needs lines of 3.2, 3.3, 3.4 and 4.2, 4.3, 4.4).

Research link: Layers 3–4 are Cerf's pseudo-isotopy theorem (Cerf 1970) and the Hatcher–Wagoner obstructions with Igusa's correction (Hatcher–Wagoner 1973; Igusa 1984), which Singh (2021) and Igusa (2021) use to study pseudo-isotopies of 4-manifolds. Rests on Singh2021 §1 and Igusa2021, Introduction.

Scope: mainstream mathematics — Cerf, Publ. Math. IHÉS 39 (1970), and Hatcher–Wagoner, Astérisque 6 (SMF, 1973), carry the theorem and the obstructions (venues read on the numdam scans); Igusa, Lecture Notes in Math. 1046 (Springer, 1984), carries the corrected sequence (venue from Singh's and Igusa's bibliographies; text not read). No cited author is the pull request's author.

## Not verifiable

- Igusa 1984 (Lecture Notes in Math. 1046, pp. 104–172): paywalled, no legal copy found; the sequence and χ were checked only against Singh2021 §1 and Igusa2021 pp. 2 and 14.
- Hudson, *Concordance, isotopy, and diffeotopy* (Ann. of Math. 91, 1970): not read; Theorem 2.1 and Addendum 2.1.2 were checked only through the statement and attribution in Munoz2023, Theorem 3.1, p. 12.
- Siebenmann's torsion invariant (Cerf's reference [15]): not read; the Check of 3.4 was checked against Cerf, Remarque 6, and Hatcher–Wagoner, p. 12, only.

Automatic checks set aside as false positives: the four lines of the section check that say no roadmap is named WhiteheadTorsionAndSCobordism (Needs lines of 2.4 and 4.2). The roadmap is the new folder of the open pull request that the description lists as a dependency merging first; at that head §§5.1–5.3 exist and state what 2.4 and 4.2 use, on triads and cornered triads. The lines disappear once that pull request is on main and main is merged into this branch.

## Source issues

- **Error** in HatcherWagoner1973 at the main theorem, Introduction, p. 11: the source says Σ ⊕ Θ is an isomorphism for every connected compact M of dimension ≥ 7 (≥ 6 by the note added in proof); it should assume the first k-invariant of M vanishes, since Θ is defined on all of π₀P(M) only then; affects a stated result; corrected in print at Igusa, Lecture Notes in Math. 1046 (1984), as restated in Singh §1 and §8.
- **Misprint** in Igusa2021 at §2, p. 14: the source says the exact sequence there has the term π₁P(M); it should be π₀P(M), as in sequence (0.2) of its Introduction, p. 2; affects nothing.

## For the human reviewers

- The exact sequence of 4.3, a headline, and its map χ rest on Igusa (Lecture Notes in Math. 1046, 1984), which could not be read; they were checked only against the restatements in Singh2021 §1 and Igusa2021.
- The Needs lines of 2.4 and 4.2 (README lines 275, 372) cite WhiteheadTorsionAndSCobordism, which exists only in the open pull request the description names as merging first; this pull request cannot be scheduled section by section until that one is on main.
- Hudson's concordance theorem (target of 1.1) was checked only through its statement in Muñoz-Echániz, arXiv:2311.05541v3, Theorem 3.1; Hudson's paper was not read.

# Review of ScalarCurvatureAndHyperbolicVolume (pull request #7237 at cfd6db8)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding (P2), which is local: the routes of the new Layer 0 rest on Waldhausen's theorem that an incompressible surface homotopic into the boundary is parallel into it, and that homotopic incompressible surfaces are isotopic, and no section of this roadmap, no cited supplier section and no reference provides it. The four findings of the previous review are repaired, and the statements of the seeded sample agree with their sources where the sources could be read. There are one small correction and one format note, neither blocking, and nothing is left for a human to decide.

## R01 (P2) — The routes of §0.4 (and through it §§7.5 and 8.5) and of §0.2 use Waldhausen's isotopy theorem, which nothing in the roadmap, its suppliers or its references provides

An implementer of §0.4 reaches two steps with no statement to prove them from. In the second item of its route (lines 319–325) the annuli of an incompressible torus are "each homotopic relative to its boundary into `∂Â` by acylindricity, hence parallel into `∂Â` (Waldhausen's isotopy of homotopic incompressible surfaces)", and a torus homotopic to a torus of `P` is "homotopic, hence parallel"; in the third item (lines 333–335) the fixed surface of the isometric involution is "isotopic to it by Waldhausen's theorem". §0.2 uses the same theorem for the uniqueness of `Σ` (lines 234–235). §§7.5 and 8.5 take over §0.4's argument for `AB`, so the hyperbolicity of `AB`, `AA` and `BB` rests on it.

The theorem is named in prose only. The `*Needs:*` lines of §§0.2 and 0.4 cite §§0.1 and 0.3 and GeometricTopology §§7.1, 7.3, 8.2, 8.3, 8.3.1 and 8.4. §0.1 states gluing, cutting and Hatcher's boundary-compression lemma, not this. GeometricTopology §8.3 and §8.3.1 on main state Waldhausen's other theorem, that a homotopy equivalence of Haken manifolds (closed, or relative to the boundary) is homotopic to a homeomorphism; a search of the roadmaps on main finds no statement that homotopic incompressible surfaces are isotopic. The References have no entry for Waldhausen.

Smallest repair: add the statement as a fourth item of §0.1, which already collects the lemmas on embedded surfaces and is on both `*Needs:*` lines: in an irreducible `M`, a properly embedded incompressible surface that is homotopic relative to its boundary into `∂M` is parallel into `∂M`, and two properly embedded incompressible surfaces homotopic relative to the boundary are isotopic (Waldhausen, *On irreducible 3-manifolds which are sufficiently large*, Ann. of Math. 87 (1968), §5, with the item numbers there), with the reference entry; then cite §0.1 at the three places. If the annulus and torus theorems named in §0.2's route (line 234) are meant as inputs rather than as steps of Jaco–Shalen's proof, they are items of the same kind.

## Deferred findings

- D01 — stands

## C01 — `Suggested.lean` points to README §5.1 for Perelman's volume, which the README defines in Conventions 5

The module docstring (line 30) and the docstrings of `minScalarCurvature` and `perelmanVolume` (lines 89 and 97) say "README §5.1". §5.1 is Hamilton's monotonicity and the comparison profile and uses `V_R` without defining it; the definition, with both Lean names, is item 5 of the Conventions (README lines 112–116). A reader who follows the pointer finds no definition. Write "README, Conventions" there, as the docstrings of `lobachevsky` and `regularIdealTetrahedronVolume` already do.

## N01 — Some citations that carry a target still have no numbered locator

Miyamoto in §7.3 ("the main theorem"), Soma in §4.5, Hamilton §2 in §5.1 (cited through Agol–Storm–Thurston), Manning in §9.1 and both Besson–Courtois–Gallot papers in §§9.2–9.4 have no theorem number. Francaviglia–Frigerio–Martelli in §4.4 now has one.

## Questions for the author

- The References give Hatcher's boundary-compression lemma as "Lemma 1.11 of the revised version; Lemma 1.10 of the 2007 version". In the one copy of the notes I could read it is Lemma 1.11, and Lemma 1.10 there is the lemma on essential surfaces in the solid torus. Is the second number right? The older file is no longer on the author's page, so I could not compare.
- §8.4's equality case (line 1320) uses "the strong maximum principle and unique continuation" to put a whole vertical plane piece in `∂X`. MinimalSurfacesInThreeManifolds §1.2 is cited for the maximum principle at line 1330; does it also give the unique continuation used here? I did not read §1.2 far enough to decide.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 0.1 pared manifolds, gluing | solid torus with `P` an annulus of winding `p`; `T² × [0,1]`; double of genus-2 handlebody | `p ≥ 2`: cylinder with track the core not in `⟨c^p⟩`; `p = 1`: torus `∂V ⊄ P`; `(S²×S¹)#(S²×S¹)` reducible | definition matches Thu86 §7 (a)–(d); Hat3M Lemma 1.11 as stated | none |
| 0.2 simple pieces | `P₀ × [0,1]`, `P = ∂P₀ × [0,1]`; `F × [0,1]` | centralizer of a boundary curve is cyclic: pared; `Σ = M`, no simple piece; thickened cylinder not essential ⇒ into `∂C` | holds; uniqueness step unowned | R01 |
| 0.3 torus-boundary geometrization | solid torus, `T² × [0,1]` | `π₁ = ℤ, ℤ²`, centre nontrivial; GeometricTopology §7.3 says trivial centre | AFW15 Theorem 1.14 as stated | none |
| 0.4 doubles, geodesic boundary | annulus and disc components of `∂_h`; once-punctured torus × `I`; involution of `ℍ³` | annulus on one `Q`: torus outside `P`; point reflection commutes only with stabilizer of a point; `D = S × S¹` | statement holds; CFW10 Remark 5.2 and text after Theorem 5.5 agree | R01 |
| 0.5 convex cores | Fuchsian `Γ`; two-point `A`; rank-two cusp | nearest point of `(x, y, t)` is `(x, 0, √(y²+t²))`; `CH` a geodesic; hull of a lattice orbit contains a horoball | ThuGT3M Def. 8.4.1, Prop. 8.5.1, p. 182; KL18 Theorem 1.4 (2), (4) and p. 2 | none |
| 1.3 doubles, drilling | `φ = 1 + t³(1−t)³`; tube radius `R` | `R = −24|t| + O(t²)`; `coth R + tanh R = 2 coth 2R`; both sides `sinh²R/cosh 2R` | holds | none |
| 1.4 flat collars | `Ψ′ = 1 − (ε/2) log(z/z₀)` | `Ψ|Ψ″| ≤ ε/2`; `R ≥ −6 − 4ε`; volume ratio `2(e^(3/ε) + 1/z₀ − 1)` | holds | none |
| 2.1 Miao's mollification | signs on the unit sphere | Miao `H(g₋) − H(g₊)` = `H(Σ,M₋) + H(Σ,M₊)`; `2 + (−2) = 0` | Miao Prop. 3.1, (31), (32), Cor. 3.1 match | none |
| 2.2 positive mass with corners | `n = 3`, conformal factor | `R(u^(4/(n−2)) g_δ) = u^(−4/(n−2)) R₊`; Miao Theorem 1, Cor. 1.1, Lemma 4.1, (35) | holds | none |
| 2.3 conformal correction | inside and outside `Σ × (−δ/2, δ/2)` | `R(g_δ) − R_δ ≥ 0` and `≥ −6`; `R = u⁻⁴(λ_δ + R(g_δ) − R_δ)` | AST07 Prop. 4.2, Lemma 4.3, Cor. 4.4–4.5 match | none |
| 3.2 smooth data | — | not computed against the source | Simon not readable | not verifiable |
| 3.4 approximation, scalar bound | `h` `(1+ε/2)`-fair, `g_j ≤ (1+ε_j) g`; hyperbolic data | `(1+ε_j)(1+ε/2) ≤ 1+ε` eventually; `ρ′ = (2/3)ρ²`: `24/(1+4t)²` both sides | AST07 Theorem 6.1 (1)–(5), Cor. 6.3 match | none |
| 4.1 relative simplicial volume | `S³`, `S³/Γ`; degree direction | `0 = 0/|Γ|`; Tau Ceti `abs_mul_simplicialVolume_le`: `|d|‖N‖ ≤ ‖M‖`, same direction | holds; Gromov82 §0.2 | none |
| 4.4 relative proportionality | figure-eight exterior | `2v₃/v₃ = 2` | FFM12 Theorem 1.4 and §1.1 state it | none |
| 5.1 profile | flow `(1+4t) g` | `d log V_R ≤ −R_min + R_min = 0`; `F′ = −(1+4t)^(−3/2) ∫(R + 6/(1+4t))`; `24/(1+4s)²` both sides | holds; Hamilton not readable | none |
| 5.2 surgery | — | AST07 §3: surgery lowers volume, leaves `min(R_min, 0)` | matches | none |
| 5.3 Perelman | late slice; `T³` | `(4t)^(3/2) = 8t^(3/2)`; `R = −(3/2)/t`; `V_R ≥ (1−o(1)) Σ vol(H_i)`; `0 = 0` | AST07 Theorem 3.1; Bam18 Theorem 1.4 (a)–(d), (e1), (e2), (e6) | none |
| 5.4 equality, rigidity | `vol(g) = vol(M)`; `cg`, `c → 0` | `vol(M) ≤ V_R ≤ F(t) ≤ F(0) = vol(M)`; `c^(3/2) vol → 0` | holds; Lean matches | none |
| 6.2 Yamabe | hyperbolic `g`, `u = 1` | pinned quotient, `a₃ = 8`, `p = 6`: `−6 vol/vol^(1/3) = −6 vol^(2/3)` | holds; Lean matches | none |
| 7.1 main inequality | `∂X = ∅`; geodesic boundary | `vol ≥ ½ v₃ · 2‖X‖`; `2 vol(X) = v₃‖DX‖` | holds | none |
| 7.3 guts, Miyamoto | `k` ideal octahedra; `T² × [0,1]` region | `χ(∂) = −2k`, `χ = −k`, `vol = kV₈`; region now excluded from guts | AST07 Def. 2.1 and their statement of Miyamoto match | none |
| 7.5 closed gluing | `S` geodesic, `vol A ≠ vol B` | `2vol(AB) = vol(AA) + vol(BB)`, `vol(AA) ≠ vol(BB)` | README form holds; CFW10 Theorem 5.1 alternative fails; AST07 proof of Cor. 11.2 | none (source issue) |
| 8.4, 8.6 formulas | profile `y = b + φ(z)`; Jacobi equation | `H′ = Ψκ_E − 2Ψ′n_z`, `n_z ≤ 0`; `a(a−1) = 2`: `a = 2, −1` | holds | none |
| 8.9 drilling | rescale by `κ = coth 2R` | curvature `−1/κ² ≥ −1`; volume `κ³(vol(M) + (π/2)ℓ tanh R tanh 2R)` | holds | none |
| 9.1 volume entropy | `c² g` | `h(c²g) = c⁻¹h(g)`; `h(g₀) = n − 1` | holds; Manning not readable | none |
| 9.3, 9.4 Jacobian, theorem | `H = I/n`; `F^*g_N = c²g` | `(c/√n)ⁿ n^(n/2)/(n−1)ⁿ = (c/(n−1))ⁿ`; `(c(n−1))ⁿ c⁻ⁿ d vol(N)` both sides | holds; Lean matches | none |

- R01 — repaired: "the doubled metric is `C¹` across `∂X` … exactly when `∂X` is totally geodesic", with the Check on `φ(t) = 1 + t³(1 − t)³`.
- R02 — repaired: guts are "the union of the simple pieces of `(Y, P)`", the product regions `T² × [0, 1]` going to the graph-manifold part.
- R03 — repaired: §0.2 thickens the cylinder to a Seifert pair and uses the enclosing property in `C`.
- R04 — repaired: §4.1 takes "the `ℓ¹` seminorm on relative homology (GeometricTopology §7.5)", added to GeometricTopology in this pull request.
- C01 — not repaired: deferred (D01). C02 — applied ("`(1 + ε(n)/2)`-fair"). N01 — partly applied (N01 above). Both questions on §9.3 are answered in the text.
- Source locators checked against the text: 34 (AST07 14, CFW10 5, Miao 7, ThuGT3M 4, Thu86 2, KL18 2, Bam18, FFM12, AFW15 3, Hat3M, Gromov82).
- Library declarations opened at the pin: `TauCeti.Yamabe.yamabeQuotient`, `TauCeti.hypVolume`, `TauCeti.riemannianTotalVolume`, `TauCeti.HomologicalOrientation.abs_mul_simplicialVolume_le`; found by name: `fundamentalClassRel`, `isPushout_fundamentalGroup`, `isFiniteVolumeHyperbolic_iff_isHyperbolic`, `GeometrizationConjecture`, `boundaryMeanCurvature`, `SSet.chainL1Norm`, `SSet.homologyL1Seminorm`, Mathlib `Monoid.PushoutI.of_injective`, `HNNExtension.of_injective`.
- Elaboration: `lake env lean` on `Suggested.lean` gives nine `sorry` warnings and nothing else. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `positivity`) closes none of the nine theorems. The 17 elaborated types agree with the README; the only binder absent from a type is `[T2Space M]` on `totalVolume`, which it does not use.
- Dependency check: `depcheck: 54 roadmaps, 184 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the two folders of the pull request.
- Pull request text: title and description agree with the head (a new roadmap; Layer 0; the GeometricTopology §7.5 addition; the statable headlines and the four families named as not statable).
- Downstream use: `vol(AB) ≥ min(vol(AA), vol(BB))` with its equality case (PositivityOfUniversalPairings §9.2), 8 clauses: finite-type `S`, `χ < 0` → Conventions 10; pared pairs → §0.1; hyperbolicity → §§0.3, 0.4, 8.5 (closed: §7.5), with R01; volumes → GeometricTopology §§7.2–7.3; least-area `S` → §8.6; inequality → §§8.2, 4.4; strictness → §§8.7–8.8; equality ↔ isometric boundary metrics → §0.4.
- Downstream use: Perelman's inequality, 5 clauses: closed oriented 3-manifold → `IsManifold (𝓡 3) ∞` with `TauCeti.HomologicalOrientation`; metric → `ContMDiffRiemannianMetric`; `V_R` → `perelmanVolume`; `‖M‖` → `simplicialVolume`; `v₃` → `regularIdealTetrahedronVolume`. Stated in Lean.
- Downstream use: Agol–Storm–Thurston Theorem 7.1, 5 clauses: compact `X` → Conventions 1; `R ≥ −6` → `scalarCurvature`; minimal boundary → MinimalSurfacesInThreeManifolds §1.1; `DX`, `‖DX‖` → §1.3; equality → §5.5. Not statable: no doubles at the pins, as the docstring says.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | GeometricTopology §8.1 | yes | yes | |
| 0.2 | GeometricTopology §§8.2, 8.3, 8.3.1, 8.4 | yes | Kneser finiteness, hierarchies, Seifert spaces: yes; Waldhausen's isotopy of surfaces: no | R01 |
| 0.3 | GeometricTopology §§7.3, 8.1, 8.5, 8.5.1, 8.6 | yes | yes, read: §8.5.1 relative JSJ, §8.6 closed geometrization, §7.3 trivial centre | |
| 0.4 | GeometricTopology §§7.1, 7.3, 8.4 | yes | yes, read: §8.4 vertical or horizontal, §7.3 Mostow–Prasad | R01 for the isotopy steps |
| 0.5 | GeometricTopology §§7.1, 7.3; RealSemisimpleLieGroups §5.4 | yes | yes, read: Margulis lemma; convexity of `d(γ(t), σ(t))` | |
| 1.1, 3.2 | RicciFlow §§2.1–2.4, 3.2; Poincare3D §2.2; RiemannianGeometry R4 | yes | yes | |
| 1.2, 2.1, 2.3 | MinimalSurfacesInThreeManifolds §1.1; RiemannianGeometry R5a.5, R5c; Yamabe §0.1; PDE §5.4 | yes | yes | |
| 1.3, 1.4 | GeometricTopology §§7.1, 7.3, 7.3.1; MinimalSurfacesInThreeManifolds §9.1 | yes | yes, read: curvatures `−Ψ′²`, `ΨΨ″ − Ψ′²` | |
| 2.2 | PositiveMass §§0.1, 0.4, 1.4, 8.1 | yes | yes | |
| 3.1, 3.4, 5.1 | RicciFlow §§1.2, 2.4, 4.1, 4.2; DifferentialGeometry Layer 3 | yes | yes | |
| 4.1 | GeometricTopology §7.5; AlgebraicTopology Layer 2, §6.3 | yes (§7.5 in this pull request) | yes, read: seminorm and monotonicity under maps of pairs | |
| 4.2, 4.3, 4.4, 4.5 | GeometricTopology §§7.2, 7.3, 8.2, 8.4; AmenableGroups §1.4; GraphManifolds Layer 4 | yes | yes | |
| 5.2, 5.3 | Poincare3D §§1.3, 6.2, 7.2, 12.1; SingularRicciFlows §7.2; GeometricTopology §7.2 | yes | yes, read: §7.2 items 1, 3, 5 (Bamler's Theorem 1.4 with items (e1)–(e9)) | |
| 5.5, 6.1 | PositiveScalarCurvature §§2.1, 3.3; RicciFlow §4.2; GeometricTopology §§8.1, 8.2 | yes | yes | |
| 6.1 | SingularRicciFlows §7.2 | yes | yes, read: item 1 (initial `R ≥ a > 0` gives extinction and a connected sum of spherical space forms and copies of `S² × S¹`) | |
| 6.2 | Yamabe §§3.1, 9.1, 9.2, 10.3 | yes | yes | |
| 7.2, 7.4, 7.5 | MinimalSurfacesInThreeManifolds §§1.2, 7.4, 8.2; GeometricTopology §§7.2, 8.1 | yes | yes, read: §7.4's three alternatives | |
| 8.1–8.8 | MinimalSurfacesInThreeManifolds §§6.1, 7.5, 8.3, 8.5, 9.1, 9.3, 9.4; GeometricTopology §§7.3, 7.3.1 | yes | yes, read: §8.5 item 1, §9.1 | |
| 9.1–9.4 | RiemannianGeometry R4; GeometricTopology §§7.1, 7.2; DifferentialGeometry Layer 10 | yes | yes | |
| 9.2 | GeometricTopology §7.1 | yes | yes, read: hyperbolic space, its metric and its isometries; the sphere at infinity and the Busemann functions are introduced by name in 9.2 itself | |
| 9.3 | DifferentialGeometry Layer 10 | yes | yes, read: the Brouwer mapping degree with its integral formula (10.3–10.5) | |

Overlap check: read GeometrizationAndItsConsequences, CharacteristicSubmanifoldsOfThreeManifolds, HyperbolizationOfHakenManifolds, MinimalSurfacesInThreeManifolds, TamenessAndTheCoveringTheorem, SingularRicciFlows, GeometricTopology, RicciFlow, PositivityOfUniversalPairings; pared manifolds, the characteristic submanifold, torus-boundary geometrization and convex cores have their home in three roadmaps that are still pull requests, so Layer 0 states what is used here and names each home (recorded as a move down, not a second owner); modified cusp metrics: MinimalSurfacesInThreeManifolds §9.1 (cited); the `ℓ¹` seminorm on relative homology: GeometricTopology §7.5 (cited); Calegari–Freedman–Walker Lemma 5.4 and Theorem 5.23: PositivityOfUniversalPairings. A search of the open roadmaps and of main for Miyamoto's inequality, Soma's theorem, the volume entropy, metrics with corners, amenable vanishing and the drilling bound finds no other owner. No `Suggested.lean` name collides.

Source independence: 13 passages compared with 10 sources (Agol–Storm–Thurston, Calegari–Freedman–Walker, Miao, Thurston's notes, Thurston 1986, Kapovich–Liu, Bamler, Francaviglia–Frigerio–Martelli, Aschenbrenner–Friedl–Wilton, Hatcher), none shared beyond statements of a dozen words that the hypotheses force and the alternative of CFW Theorem 5.1 that §7.5 quotes in order to correct it; largest share Agol–Storm–Thurston, about 40 of about 130 locators; contents compared with Agol–Storm–Thurston: independent (Layers 0, 1, 4, 6 and 9 have no counterpart there, and the order of Layers 2, 3, 5, 7, 8 is forced by §5.5 needing §§2.3 and 3.4, §7.1 needing §5.5, and Layer 8 needing §7.2).

Research link: Layers 5–8 are Perelman's volume inequality and the volume bounds of Agol–Storm–Thurston (2007); their cusped gluing form is the volume term of the hyperbolic complexity in Calegari–Freedman–Walker (2010, Theorem 5.23). Rests on the README and on both papers as read.

Scope: mainstream mathematics — headline targets stated in Agol–Storm–Thurston, J. Amer. Math. Soc. 20 (2007); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Miao, Adv. Theor. Math. Phys. 6 (2002), read in the paper's own header; Besson–Courtois–Gallot, Geom. Funct. Anal. 5 (1995); the others as verified in earlier rounds. No cited work is the author's.

## Not verifiable

- Simon, Comm. Anal. Geom. 10 (2002), for §§1.1 and 3.2–3.3 (the sample's §3.2): the publisher's page refused the request and no open copy was found; Agol–Storm–Thurston §6 confirms that Theorem 5.2 and Lemma 5.1 exist and what they give.
- Hamilton, Comm. Anal. Geom. 7 (1999), §2, for §5.1: the publisher's page refused the request; the monotonicity was computed here and Agol–Storm–Thurston §3 attributes it to Hamilton.
- Manning, Ann. of Math. 110 (1979), for §9.1: JSTOR only.
- Miyamoto, Topology 33 (1994), for §7.3: paywalled; checked against Agol–Storm–Thurston's statement of it (§2).
- Besson–Courtois–Gallot 1995 and 1996, for §§9.2–9.4, and Soma 1981, for §4.5: not readable.
- Waldhausen, Ann. of Math. 87 (1968), for the repair of R01: JSTOR only, so its item numbers were not opened.

## Source issues

- **Error** in CFW10 at Theorem 5.1, p. 28, and Theorem 5.5 (arXiv v3): the source says either the inequality is strict or the three volumes agree and `S` is totally geodesic; it should be that equality holds exactly when `S` is totally geodesic, the three volumes agreeing only if `vol(A) = vol(B)`; affects a stated result.
- **Error** in AFW15 at Theorem 1.13 (arXiv version): the source says a compact orientable irreducible atoroidal manifold with empty or toroidal boundary and infinite fundamental group is hyperbolic; it should also exclude the Seifert fibred ones, such as the solid torus and `T² × [0, 1]`; affects a stated result.

## For the human reviewers

- none

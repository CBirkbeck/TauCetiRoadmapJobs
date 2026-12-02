# Review of EllipsoidalFiguresOfEquilibrium (pull request #3455 at 9e9377b)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every identity, closed form, derivative factorisation, enclosure and worked value in the README was recomputed independently (quadrature of the defining integrals, a direct evaluation of the potential from its definition, bisection for the two roots) and agrees with the text and with the Lean statements; `Suggested.lean` elaborates with `sorry` as its only warning. There are two format notes and no small correction. Lamb and Kellogg, which carry 17 of the 27 source locators, could not be read from a permitted host, so their locators and the comparison of wording and arrangement with Lamb are left to the human reviewers.

## N01 — Two Lean names promise a different shape of statement than they have

`jacobiDefect_existsUnique` states strict decrease on `(0, c₀]`, negativity for `c ≥ c₀` and existence of a zero (uniqueness is a consequence, not a conjunct), and `tendsto_jacobi_bifurcation` is an ε–δ statement with no `Tendsto`. The statements are right; a reader searching by name expects `∃!` and a filter. Would a name such as `jacobiDefect_strictAntiOn_and_exists_zero`, or an added `∃!` conjunct, suit better?

## N02 — "Maclaurin's theorem" names two different results in the README

The heading of 2.3 uses it for the rotation law of the oblate spheroid, while the scope section lists "Maclaurin's theorem on confocal ellipsoids" as not treated. A reader may take 2.3 for the confocal theorem; "Maclaurin's formula" in the heading of 2.3 (the wording the pull request description already uses) would separate them.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 index symbols, `∑Aᵢ = 2`, `∑aᵢ²Aᵢ = I` | `a = (3,2,1)`, `(1,2,5)`, `(0.3,7,2)`, `(2,2,5)`, sphere; DLMF 19.21.8–9 | `(3,2,1)`: `A = 0.312601, 0.534308, 1.153091`, sum `2.000000`; `∑a²A = 6.1037354`, `I = 6.1037354`. Sphere `2/3, 2/3, 2/3`, `I = 2`. | holds | none |
| 1.2 interior potential | `(3,2,1)` at `0`, `(1,.5,.3)`, boundary `(3,0,0)`, `(0,0,1)`; `(1,2,5)` at `(.4,−1,2)`; unit ball | definition `1.3884447145`, formula `1.3884447145`; boundary `0.8225807110` both; `(1,2,5)`: `1.5995543459` both; ball `‖x‖=2`: `1/6` vs `−1/6` | holds; hypothesis needed | none |
| 1.3 homoeoid | unit ball `t = 2` at `0` and at `‖x‖ = 3/2`; `t = 1`; scaling of `R_D`, `R_F` | `3/2 = 3/2`; outside the cavity `19/36 + 7/8 = 101/72 ≠ 3/2`; `t = 1`: `0 = 0`; `Aᵢ(ta) = Aᵢ(a)`, `I(ta) = t²I(a)` | holds | none |
| 2.1 equilibrium conditions | sphere; `(3,2,c)` at Jacobi's `c`; sign of centrifugal term | sphere forces `w = 0`; `(3,2,1.391868)`, `w = 0.350462`: three products `1.8802563` each; `e = 1/2` gives `w = +0.1380`, the opposite sign gives `−0.1380` | holds | none |
| 2.2 spheroidal index symbols | `(R,e) = (1,.5)`, `(2.5,.9)`, `(1,.05)` | `(2.5,.9)`: integrals `0.4349742, 1.1300515, 6.7791141`; closed forms the same. `e = .05`: `0.6663329` vs `2/3 − 2e²/15 = 0.6663333` | holds | none |
| 2.3 Maclaurin's formula | `e = 1/2`; `e → 0`; prolate `(2,2,5)` | `maclaurinW(1/2) = 0.1379936 = 10√3π/3 − 18`; `(W − 8e²/15)/e⁴ = 0.07616` at `e = .2` vs `8/105 = 0.07619`; prolate `w = −1.64895` | holds | none |
| 2.4 fastest spheroid | `W′ = P·h` and `h′` at 7 points; endpoints of the enclosure | `e = .9`: `W′ = 0.5130402` both, `h′ = 0.4550859` both; `h(.92995) = −9.807e−6`, `h(.92996) = 7.444e−6`; `e₀ = 0.9299556855`, `W(e₀) = 0.4493314121`; `|P| ≤ 15.14` | holds | none |
| 3.1 Jacobi's condition | `(3,2,1)`, `(1,2,5)` for positivity; `(3,2,c)` for the equivalence | `w`-value `0.2705` and `0.7533`, both positive (also when `a₀ < a₁`); at the zero of the integral the three products of 2.1 agree to `5·10⁻¹⁴` | holds | none |
| 3.2 existence and uniqueness | `(1,1)`, `(3,2)`, `(1,b)`; monotonicity sampled | `(3,2)`: values `0.3509, 0.1836, 0.0739, −0.0013, −0.0382, −0.0750, −0.1420, −0.1949` at `c = .2 … 10`; zero `1.391868 < c₀ = 1.664101`; `(1,1)`: zero `0.5827242 < 0.7071068` | holds | none |
| 3.3 bifurcation eccentricity | closed form of the integral at 6 values of `e`; `R = 3`; Lamb's `ζ` form | `e = .5`: integral `−0.2030029617`, closed form the same; `R·J(R,R,Rs)` equal for `R = 1, 3`; `hb(.81267) = −4.118e−9`, `hb(.81268) = 3.877e−6`; `e_b = 0.8126700106`; `W(e_b) = 0.3742297`; both sides of the `ζ` equation `0.9487195303` | holds | none |
| 3.4 branching | `R = 1`, `b = .9, .99, .999, 1` | zeros `0.551873, 0.579794, 0.582433, 0.582724 = √(1 − e_b²)`; each below `c₀(1,b) = 0.6690, 0.7035, 0.7068, 0.7071` | holds | none |
| Conventions: kernel, `w` | `TauCeti.newtonianKernel_three`; Laplacian of the quadratic | kernel `(4π‖x‖)⁻¹`; `Δ((I − ∑Aᵢxᵢ²)/4) = −(∑Aᵢ)/2 = −1` | consistent | none |
| DLMF normalisation | 19.21.8, 19.21.9 with `(x,y,z) = (a₀²,a₁²,a₂²)` | `(2/3)a₀a₁a₂ · 3/(a₀a₁a₂) = 2`; `(2/3)a₀a₁a₂ · 3R_F = I` | consistent | none |

- Source locators read against the text: 10 (DLMF 19.21.8 and 19.21.9; Yoshida (7), (8), (10), (11)–(13) and p. 1; Braviner–Ogilvie (3), (4) and p. 4); all support the statements as written.
- Library declarations opened at the pin: every Mathlib and Tau Ceti name the README cites (34 qualified names and the unqualified ones of the supplier list) found at the pin, by `#check` under its qualified name or in its file (`TauCeti.locallyIntegrable_newtonianKernel`, Euclidean/Distribution.lean:76); statements read for `Complex.carlsonRF` (Carlson/Basic.lean:91), `Complex.carlsonRD_eq_integral` (Carlson/RJ.lean:173), `Complex.carlsonRD_ofReal_mul` (RJ.lean:216), `Complex.carlsonRC_ofReal_eq_arccos` (Basic.lean:334), `TauCeti.newtonianKernel_three` (Euclidean/Basic.lean:344), `MeasureTheory.setIntegral_sdiff` (Bochner/Set.lean:96), `Real.arccos_eq_arcsin` (Trigonometric/Inverse.lean:394), `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd` (HaarToSphere.lean:143).
- Cross-roadmap citations resolved: EllipticIntegrals Convention 4 and §§6.2, 6.3, 6.4 on main (each with the Tau Ceti declarations the README names); NewtonianPotentialAndKelvinTransform, SelfGravitatingSphericalEquilibria and SpecialFunctionsLame read for scope only.
- Pinned Mathlib and Tau Ceti searched for ellipsoid potentials, homoeoids, Maclaurin spheroids and Jacobi ellipsoids: none; no target is already in the libraries.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings and nothing else; the 21 elaborated signatures agree with the README statements; nothing changed.
- One-tactic probe (`rfl`, `simp` with the definitions unfolded, `norm_num`, `infer_instance`) on a probe copy of the file: none of ten theorems closes; `indexSymbol_spheroid` and `isRotatingEquilibrium_iff_jacobiDefect` decided by reading. No padding.
- Headline theorems (interior potential, Newton's theorem, Maclaurin's formula and its maximum, Jacobi's condition with existence and uniqueness, the bifurcation and the branching): all stated in `Suggested.lean`. The pull request's title and description agree with the head (12 theorems, 9 definitions, three Tau Ceti modules, one supplier).

Overlap check: read NewtonianPotentialAndKelvinTransform, SelfGravitatingSphericalEquilibria, PlanarOrientationDynamics, EllipticIntegrals, SpecialFunctionsJacobiElliptic, SpecialFunctionsTheta (and SpecialFunctionsLame); nothing shared. The Carlson integrals are EllipticIntegrals', cited; spherical shells are NewtonianPotentialAndKelvinTransform's, which lists ellipsoidal shells as not treated; ellipsoidal coordinates are SpecialFunctionsLame's. This roadmap is the only owner of the solid-ellipsoid potential and the rotating figures.

Source independence: 8 passages compared with 3 sources (Yoshida2023, BravinerOgilvie2014, DLMF19.21), none shared; largest share Lamb1906, 13 of 27 locators, whose text and table of contents could not be read, so wording and arrangement were not compared with it. By the README's own locators Layers 1, 2, 3 sit at Lamb's Arts. 347, 348, 349; that order is forced by the dependencies 2.1 ← 1.2, 3.1 ← 2.1 and 3.3 ← 2.4, and each layer holds material located elsewhere or proved here (1.1, 1.3, 2.4, 3.2, 3.4).

Research link: The Maclaurin and Jacobi sequences and their bifurcation at `e ≈ 0.81267` are the starting point of Yoshida (2023), who perturbs them by a ring, and of Braviner and Ogilvie (2014), who study oscillation modes of Maclaurin spheroids; this rests on the two papers as read (Yoshida2023 lines 62–74, BravinerOgilvie2014 lines 355–384), not on a README motivation.

## Not verifiable

- Lamb, *Hydrodynamics*, 3rd ed. (1906), Arts. 347–349, pp. 602–608 (cited for 1.2, 2.1–2.4, 3.1–3.4 and the tabulated values `0.0690`, `0.2247`, `0.1871`, `0.7171`, `1.7161`): no copy on a permitted host; the sources service found none and does not classify the Internet Archive. The numbers the README attributes to Lamb agree with the values computed here.
- Kellogg, *Foundations of Potential Theory* (1929), Ch. I §9 p. 22 and Ch. VII §6 pp. 192–195 (cited for 1.2 and 1.3): resolves only to a paywalled page; recorded as uncertified and cited by locator.
- The description of lean-codes in the scope section was read through a fetched summary of the two files at commit d8d7311, not the raw text: the five declaration names, their content and the Apache-2.0 header agree with the README.

Automatic checks set aside as false positives: none failed. (The five names reported as found in no pinned library are declarations of the external lean-codes repository, quoted as prior work and labelled as such.)

## Source issues

- **Misprint** in Yoshida2023 at equation (11), printed page 3: the source says, in the text layer of arXiv v1, that the second term carries the factor a₁² minus a₂ without a square; it should be a₁² − a₂²; affects nothing.
- **Misprint** in Yoshida2023 at equation (12), printed page 3: the source says the third expression for Ω²/(2πGρ) is a₂²A′₂ − a₃²A′₂ over a₂²; it should be a₂²A′₂ − a₃²A′₃ over a₂²; affects nothing.

## For the human reviewers

- **Scope.** The subject is classical (Newton, Maclaurin 1742, Jacobi 1834, Meyer 1842); the main sources are textbooks of 1906 and 1929. Two cited research papers (Yoshida 2023, Braviner–Ogilvie 2014) build on these results. Topic tag `math.MP`.
- **Scope.** Two headline statements are numerical enclosures of constants (`e₀`, `e_b` and the two values of `w`), proved in the README by interval evaluation at two points each (2.4, 3.3).
- **Not tested.** Lamb1906 has the largest share of the locators (13 of 27) and could not be read: its locators, wording and table of contents were not checked. Layers 1–3 correspond to its Arts. 347–349 by the README's own citations.
- **Licence.** A legally readable copy of Lamb's 1906 edition (public domain by date) and of Kellogg (1929) would let the remaining 17 locators be certified.

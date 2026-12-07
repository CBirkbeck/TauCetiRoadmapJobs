# Review of AnnularKhovanovHomology (pull request #3778 at fc341e2)

**Verdict:** needs changes

**Summary.** The four findings and the corrections of the previous review are repaired, and one new finding remains, so the roadmap needs changes: §7.4 asks for invariance of the `#^r(S¹ × S²)` homology under handle slides between sites and cites two theorems of Willis that do not treat handle slides (Willis proves that only for knotifications, in another section). There are two small corrections and one format note, none blocking. Two questions are put to the author, and one fact about preprint sources is left to the human reviewers.

## R01 (P2) — §7.4 claims invariance "under handle slides between sites" on the authority of Willis, Theorems 1.1 and 3.9, which prove invariance only for isotopies of the link in a fixed `#^r(S¹ × S²)`

An implementer is asked to prove a statement that the cited source does not prove at this generality, and that the layer's headline (an invariant of links up to isotopy in `#^r(S¹ × S²)`) does not need.

The sentence (line 1328) reads "prove invariance, up to an overall shift of the bigrading, under handle slides between sites and under sphere moves (Willis, …, Theorems 1.1 and 3.9)". Willis's Theorem 3.9 is proved by checking the moves of his Proposition 3.2: Reidemeister moves, mirror moves (a braid at one attaching sphere and its inverse at the other), finger moves, point-pass moves and the surgery-wrap move, the last by his Theorem 3.15, which is where the grading shift arises (Willis2021 lines 1468–1503, 1885–1889, 1948–1953). His Remark 3.16 says that the proofs fix the projection of `M^r` and that moves altering it are only expected to be treatable (line 2085). Handle slides appear in his §6 alone: Theorem 6.7 proves invariance under a handle-slide move for knotification diagrams of a link in `S³`, where all the shift data vanish (lines 2611, 2760, 2809). The introduction announces the general handle-slide statement as future work (line 101).

Smallest change: "prove invariance, up to an overall shift of the bigrading, under the conjugation moves and the sphere moves at each site (Willis, Proposition 3.2 for the moves, Theorems 3.9 and 3.15 for the invariance and the shift, Theorem 1.1)". If handle slides are wanted, state them as a separate item restricted to knotifications with Theorem 6.7 as its locator, or list the general case under "Outside this roadmap".

## C01 — §4.4 calls the representation one "of the affine Temperley–Lieb algebra `ATL_n(2)` of TemperleyLiebOperatorAlgebras §4.1 at `v = −1`", but that section has no parameter `v` and defines `ATL_n(δ)` over `ℂ`

A reader who opens the supplier to find what `v = −1` fixes finds nothing: §4.1 there has the loop parameter `δ` only, with the essential circle and the winding kept as diagram data, and its morphisms are complex linear combinations of affine diagrams. The affine paragraph of §4.4 (line 665) acts on `AKh(Cₙ)` over the coefficients of Layer 4. Either drop "at `v = −1`" and say what the representation does with the data the supplier keeps (the essential circle acts by `2`, as `e₁ e₂ e₁ = 4 e₁` on `V ⊗ V*` shows for `n = 2`, and `τ^n` by the identity), or define `v`; and say that the statement is over `ℂ`, or over a field containing it, as the supplier's algebra is.

## C02 — The summary block of the description says "colored annular gl(N) homology with an `sl_N` action over characteristic-zero fields"; at this head that homology and its action are over `ℂ`

Convention 5 and §5.8 now state annular gl(N) homology, its `sl_N` action, its Euler characteristic and its spectral sequence over `ℂ`, and "Outside this roadmap" lists the same over other coefficients; only the annular evaluation of §5.7 is over a field of characteristic zero. The prose of the description already says "over ℂ". Text that would be right in the summary block: "and colored annular gl(N) homology with an `sl_N` action over `ℂ`".

## N01 — The Check of §5.3 sets the evaluation of `(2, id)`, of rank four, beside `HH₀(H¹)`, of rank two, without saying which Hom module of the trace the latter is

By §5.2 `HH₀(H¹)` is the module of morphisms from `(0, 1_0)` to `(2, 1_2)`, while the endomorphisms of `(2, 1_2)` are `HH₀(H²)`, of rank six; one clause naming the Hom module would make the comparison readable.

## Questions for the author

- §5.7 states the annular evaluation over every field of characteristic zero and cites Queffelec–Rose, Proposition 5.1, and Queffelec–Rose–Sartori, Theorem 3.2, both of which work over `ℂ`. Was the proof read for the constants it inverts, so that it runs over `ℚ`? I did not go through the proof of Proposition 5.1 step by step, so I could not confirm or refute the wider statement.
- §2.2 says "Deduce Morton's theorem" from the annular Reidemeister theorem. The annular moves include conjugation by cups and caps and Reidemeister moves that leave braid form, so the deduction needs an argument that keeps the closure braided (a Markov theorem without stabilization in the solid torus). Is that argument meant to be supplied by GeometricTopology §4.2, and which statement of Morton's paper is the locator? The paper has no open copy that I could read.

## Verified sound

Previous remarks (review at 9498b17), each against this head:

- R01 (traciator, adjoint side): repaired. "when `F` has a left adjoint `L` in `𝒜`, with unit `1_b → F ∘ L` and counit `L ∘ F → 1_a`"; checked against Gorsky–Hogancamp–Wedrich, Lemma 6.21, with `X ⋆ Y = Y ∘ X` (GorskyHogancampWedrich2022 line 2161).
- R02 (degree bound): repaired. "if `𝒜` and `P` are concentrated in cohomological degree `0`", with the counterexample as a Check.
- R03 (`IsSl2Triple`): repaired. "exactly when `h ≠ 0`, that is, when multiplication by `k` is nonzero on `AKh^{*,*,k}` for some `k`", with the `𝔽₂` Check.
- R04 (cup–cap conjugation): repaired. Cup at positions `i + 1, i + 2`, cap at `i, i + 1`; the composite is the zigzag.
- C01 (coefficients of §§5.7–5.8): repaired for §5.8 and the generation statement (over `ℂ`); the evaluation stays over characteristic zero (first question above).
- C02 (cyclicity needs duals): repaired. §5.1 states the hypothesis and cites Foams §5.1.
- C03 (description): repaired. C04 (`0`-surgery): repaired, §7.1 cites GeometricTopology §5.2 and `TauCeti.unknotZeroDehnFilling`. N01: repaired.

| Statement | Instances | README side | Computed / source side | Result |
|---|---|---|---|---|
| 1.3 essential circles | closure of `σ₁`; braid closure with one cup–cap smoothing | parity `m`, at most `m`; six edge types | odd seam count per essential circle; a cap forces two points of one circle on a level, so fewer than `m` | sound |
| 1.4 cup–cap example | `m = 1`, `i = 1` | `T₂ ∘ T₁` zigzag; `T₁ ∘ T₂` on 3 strands | strand `i` → cap → cup → output `i`; closure: one circle meeting seam 3 times | sound |
| 2.1 annular links | Convention 1; `σ₁` closure | image in open solid torus `V` | `V` interior of `A × I`; class 2 in `H₁(V)` | sound |
| 3.1 Check | `ℤ →(1) ℤ`, gradings 1 → 0 | lower-triangular, diagonal differential 0 | component `(k′, k) = (0, 1)`, `0 ≤ 1`; diagonal homology `ℤ²` | sound |
| 3.2 table | five edge types against `m`, `Δ` | listed parts | `m(X⊗1) = X`, `Δ(1) = 1⊗X + X⊗1`, `Δ(X) = X⊗X`; same as Roberts §2 (Roberts2013 lines 122–129, 177–178) | sound |
| 3.6 invariance | Grigsby–Licata–Wehrli Prop. 3 | invariant of annular isotopy class | source: isomorphism type invariant, over `ℂ`; README's integral proof is §3.5 | sound |
| 3.7 spectral sequence, state sum | `σ₁` closure; `q = −A⁻²` | `q³s² + q + q⁻¹s⁻² − q³`; core ↦ `qs + q⁻¹s⁻¹` | six states sum to the same; `s = 1`: `q + q⁻¹`; Roberts: core ↦ `qx + q⁻¹x⁻¹`; `A^(n−2abs S) = Aⁿ(−q)^(abs S)` | sound |
| 3.8 computations | `σ₁`, `m = 2`; general `β` | rank 4; top degree `R` at `(0, m + w)` | `ker d₀` rank 3, coker `w₊`; `q = m + n₊ − n₋`; Grigsby–Ni Props 2.4–2.5 over `𝔽₂` | sound |
| 4.2 equivariance, triple | labels on `V*`; `𝔽₂`, two circles | `e(v₋⊗v₋) = v₊⊗v₋ − v₋⊗v₊`, then `−2v₊⊗v₊`; triple iff `h ≠ 0` | `e v₊* = −v₋*`; same values; Mathlib `IsSl2Triple.h_ne_zero`; `h = 0` over `𝔽₂` | sound |
| 4.3 rotation functor | cap, cup, torus | `B = [[0,1],[1,0]]`, loop 2, trace 2 | merge then death: `v₊v₋, v₋v₊ ↦ 1`; TemperleyLieb §3.6 at `q = 1`: same `B`, circle `2` | sound |
| 4.4 signs, affine | `s` through `V ≅ V*`; `τ^n`; `n = 2` | `e_i = 1 − sᵢ`; `τ^n = 1`; "at `v = −1`" | `s(v₊v₋) = −v₋v₊`, `(1 − s)² = 2(1 − s)`; sign count `n − 1` or `n`, even; no `v` in supplier | sound; C01 |
| 5.1 cyclicity | `Z = F`, `φ = id` | `[G∘F] → [Σ(F)∘G]`, iso with left adjoint | types `Σ(F)∘G∘F ⇒ Σ(F)∘G∘F`; Beliakova–Putyra–Wehrli Prop. 3.4: shadow with right duals | sound |
| 5.2 traciator and inverse | `Z = L` | unit `1_b → F∘L`, counit `L∘F → 1_a` | inverse `Σ(L∘F)∘G → G → G∘F∘L` typechecks; Lemma 6.21 `coev: 1 → *X⋆X`, `ev: X⋆*X → 1` | sound |
| 5.2 degree bound, Checks | `P = k[y]/(y²)`; dual numbers; `Σ_q` | `H¹ ≠ 0`; `H^(−1) = ℤ ⊕ ℤ/2`; quotient by `(q² − 1)X` | normalized complex is `k[y]/(y²)`; `A/(2X)`; `Σ_q(X) − X = (q² − 1)X` | sound |
| 5.2 generation, Fubini | Def. 5.5, Prop. 5.8, Thm 5.19; bisimplicial object | deformation retract; shuffle quasi-isomorphism | source as cited; diagonal `X_(r,r) = (𝒜⊗ℬ)^(⊗r) ⊗ P`, Eilenberg–Zilber needs no flatness | sound |
| 5.6 Khovanov–Seidel | `m = 1`; ranks | rank `4m + 1`; `HH₀` rank 2; shift `[n₋]{(m−1) + n₊ − 2n₋}` | `(m+1) + 2m + m`; commutators span arrows and `(1 0 1)`; Auroux–Grigsby–Wehrli Thm 5.1 same shift; trivial braid: `q = m − 1` | sound |
| 6.2 APS complex | Thm 5.1; disc; annulus | `d² = 0`; one-to-one edges zero; disc gives Khovanov | source: `F ≠ RP²`; incidence needs `J`, `Ψ` preserved; disc case stated (AsaedaPrzytyckiSikora2004 lines 166–172, 216, 221) | sound |
| 6.3 invariance, Euler | Thms 2.1, 6.2, 8.1, Cor. 8.2; Przytycki 2.3(b), 3.1 | free on multicurves; `φ` injective for orientable `F` | as in the sources; `γ ↦ x_γ + x_γ⁻¹` there, `q`-weights from the README's `q` counting essential labels | sound |
| 6.4 movies | KnottedSurfaceMovies §§2.3, 4.2–4.5; Queffelec–Wedrich Lemma 4.2 | Euler count `χ(Σ) − abs E / 2`; fifteen moves | both in the supplier at its head; Lemma 4.2 for links, `E = ∅` | sound |
| 7.1 embedding Check | `(2, 0, 0)`; origin; closure of `V` | `(4,0,0,3)/5`; `(−i, 0)` on unknot | same; `2√2·r ≥ r² + t² + 1` on `1 ≤ r ≤ 2`, `abs t ≤ ½`; unknot `(ζ, 0)`, exterior `‖z‖ ≤ ‖w‖` at the pin | sound |
| 7.2 stabilization and Lean | `σ₁^(2k)`; `m ≤ 1` | `R` in `q = 0, −2`; fixed `i`, large `k` | `ker`: `1⊗X − X⊗1`, `X⊗X`; letter `(i, 1)` positive at the pin, `A`-state in degree 0; `m ≤ 1`: empty twist | sound |
| 7.3 sphere-move Check | `T′ = σ₁²` | quantum degree raised by 2 | `T′Δ^(2k) = TΔ^(2k+2)`; `n₊(T′) − 2n₋(T′) = 2` | sound |
| 7.4 `#^r` | Willis Thms 1.1, 3.9, 3.15, 6.7, Prop. 3.2 | handle slides between sites and sphere moves | moves: Reidemeister, mirror, finger, point-pass, surgery-wrap; handle slides only for knotifications | unsupported (R01) |

- Source locators checked against the text this round: 34, in 11 sources (Gorsky–Hogancamp–Wedrich 7, Asaeda–Przytycki–Sikora 5, Willis 5, Grigsby–Licata–Wehrli 4, Roberts 2, Grigsby–Ni 2, Przytycki 2, Khovanov–Seidel 2, Auroux–Grigsby–Wehrli 2, Beliakova–Putyra–Wehrli 1, Queffelec–Wedrich 1), all arXiv versions.
- Library declarations opened at the pin: `TauCeti.BraidWord.closure`, `crossingSign_closure`, `writhe_closure`, `closure_nil` (`TauCeti/KnotTheory/BraidWord/PDCode.lean`), `TauCeti.PDCode.khovanovBracket` (`TauCeti/KnotTheory/Khovanov/Resolution/Cube.lean`), `TauCeti.unknotZeroDehnFilling` (`TauCeti/LowDimTopology/DehnSurgery/Unknot.lean`), `TauCeti.unknotSolidTorus` (`TauCeti/LowDimTopology/SolidTorusNeighborhood/Unknot.lean`), `TauCeti.zigzagAlgebra` and its `A₂` form (rank 6).
- Cross-roadmap citations resolved: the sections cited of TwoKacMoodyAlgebras (§§0.7, 5.1–5.2, 6.1–6.2), KnottedSurfaceMovies, EquivariantGlNLinkHomology, GlNLinkHomologyFunctoriality, KhovanovArcAlgebras, LocalizationOfDGCategories, SkeinLasagnaModules §5.4 at their open heads, and of Foams §5.1, TemperleyLieb §§3.6, 5.6, TemperleyLiebOperatorAlgebras §§2.1, 4.1, GeometricTopology §§1.4–1.5, 1.7, 3.3, 4.2, 5.2 on main: all present.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings only. The four elaborated signatures were compared with the README: nothing lost. One-tactic probes (`simp`, `rfl`, `infer_instance`, `decide`, `exact?`) close neither theorem.
- Automatic checks: all passed; no change outside the folder.
- Downstream use: invariance of `AKh` and `dim AKh ≥ dim Kh`, 6 clauses: annular link → §2.1; annular closure → §1.1; `AKh` → §3.3; invariance → §§3.5–3.6; `Kh` → `TauCeti.OrientedPDCode.khovanovHomology`; spectral sequence → SpectralSequencesAndConvergence §§5.1, 5.3. Not statable at the pins (no annular PD-codes), as the module docstring says.
- Downstream use: stabilization along full twists, 5 clauses: braid word → `TauCeti.BraidWord`; `Δ²` → `fullTwist`; planarity → `isPlanar_closure`; bracket → `TauCeti.PDCode.khovanovBracket`; homology → Mathlib; stated in `Suggested.lean`. Invariance in `#^r(S¹ × S²)`, 4 clauses: presentation by sites → §7.4; moves → §7.4 with Willis Prop. 3.2; stabilization → §7.2; invariance under the moves → Willis Thms 3.9, 3.15 (the handle-slide clause has no provider, R01).

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantGlNLinkHomology, KnottedSurfaceMovies, SkeinLasagnaModules, TwoKacMoodyAlgebras, KhovanovArcAlgebras (open) and KhovanovHomology, Foams, GeometricTopology (main); EquivariantKhovanovHomology was not reopened this round. Horizontal traces of linear bicategories: TwoKacMoodyAlgebras §0.7 (cited). Diagrams on surfaces and movie theorems: KnottedSurfaceMovies (cited). Colored tangle complexes: EquivariantGlNLinkHomology (cited). `S¹ × S²` as `0`-surgery on the unknot: GeometricTopology §5.2 (cited). Arc algebras and their Hochschild homology: KhovanovArcAlgebras (cited). Homology of links in `S¹ × S²`: this roadmap.

Source independence: 14 passages compared with 11 sources, none shared (the only common run is the shift formula of Auroux–Grigsby–Wehrli, Theorem 5.1, which the mathematics forces); largest share Queffelec–Rose, 10 of 52 locators; contents compared with Queffelec–Rose §§2–6: independent (its §§3–6 fall inside §§5.3, 5.7 and 5.8 of one layer).

Research link: Layers 3–5 state the annular theories of Asaeda–Przytycki–Sikora (2004), Roberts (2013), Grigsby–Licata–Wehrli (2018), Queffelec–Rose (2018), Auroux–Grigsby–Wehrli (2015) and the derived traces of Gorsky–Hogancamp–Wedrich (2022); Layer 7 is Rozansky (2010 preprint) and Willis (2021). Rests on the README's references and the sources read.

## Not verifiable

- Morton (1986) is cited without a locator and has no open copy; the conjugacy theorem of §2.2 was not checked against it.
- Published versions were not compared with the arXiv versions the references name; the README says its locators follow the arXiv numbering.
- The locators of §§5.3–5.4, 5.7–5.8, 7.1 and 7.3 (Queffelec–Rose, Queffelec–Rose–Sartori, Rozansky) were outside this round's sample and were not reopened; the previous review read them.
- Whether Queffelec–Rose, Proposition 5.1, holds over every field of characteristic zero was not settled (first question to the author).

## Source issues

- **Gap** in QueffelecWedrich2021 at Lemma 4.2, printed p. 28: the source says the planar proof of the movie-move theorem extends at once to a surface times an interval; it should treat isotopies of the surface and interchanges of distant events; affects nothing.

## For the human reviewers

- Two sources carry no journal reference in the README: Queffelec–Rose–Sartori (arXiv:1802.04131), on which §§5.7–5.8 rest for the route through current algebras, and Rozansky (arXiv:1011.1958), the source of §§7.1 and 7.3.

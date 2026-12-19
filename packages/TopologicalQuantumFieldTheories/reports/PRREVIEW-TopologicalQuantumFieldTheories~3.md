# Review of TopologicalQuantumFieldTheories (pull request #7151 at 77c5e17)
**Verdict:** accepted

**Summary.** Accepted: this head repairs the three findings of the previous review (no `sorry`'d bordism category remains, the lens-space and Frobenius–Mednykh headlines are stated, and the knot exteriors of §11.4 have a provider), and a full pass over the mathematics, the sources and the supplier citations found nothing false or unsupported. There are six small corrections and two format notes, none blocking; the two that matter most are that the pinned Tau Ceti already has the smooth collar theorem and the gluing of two manifolds along their whole boundaries, which the module docstring and the description deny, and that it already proves the first step of §2.2. Nothing is left for a human to decide.

## C01 — The module docstring says neither library has smooth collars or smooth gluing, and the pinned Tau Ceti has both

The first "not statable" item of the docstring of `Suggested.lean` (lines 21–23) gives as its reason that "neither smooth collars nor smooth gluing is in Mathlib or Tau Ceti". At the pin, `TauCeti.nonempty_smoothCollar` (`TauCeti/Geometry/Manifold/Boundary/Collar/Existence.lean`) is the smooth collar theorem for a Hausdorff σ-compact manifold over `𝓡∂ (n + 1)`, and `TauCeti.BoundaryPushout` with `TauCeti.BoundaryPushout.chartedSpace` and `TauCeti.BoundaryPushout.isManifold` (`TauCeti/Geometry/Manifold/Gluing/Boundary/Basic.lean`) is the smooth gluing of two manifolds along a diffeomorphism of their whole boundaries, with the three-piece atlas §1.3 describes. An implementer reading the docstring would rebuild them.

The conclusion stands, for a narrower reason: composition in `Bord_n` glues along a union of boundary components, not the whole boundary, and is well defined on classes only by the independence of collars and the associativity of gluing, none of which is at the pin. Say that instead. §1.3 and the Tau Ceti contract would then name the two declarations beside GeometricTopology §§1.1 and 1.3.

## C02 — The description repeats the same claim

The second paragraph of the description says the bordism categories are not statable "since neither library has smooth collars or smooth gluing". The text that would be right: "since the pinned libraries glue two manifolds only along their whole boundaries (`TauCeti.BoundaryPushout`) and have neither gluing along a union of boundary components nor its independence of the collars and associativity".

## C03 — The first step of §2.2 is already a theorem of the pinned Tau Ceti

§2.2 (line 344) asks to "Prove that an object of `ModuleCat k` that is part of an exact pairing is finite dimensional". `ModuleCat.finite_projective_of_hasRightDual` (`TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Dualizable.lean`) is this statement over any commutative ring, and the same file has the converse and the exact pairing with `Module.Dual` (`ModuleCat.exactPairingDual`), which is what the identification of `Z(Ȳ)` with the dual uses. I checked that `(ModuleCat.finite_projective_of_hasRightDual M).1` proves `FiniteDimensional k M` for `M : ModuleCat.{0} k` with a right dual. Cite it in §2.2 and in the Tau Ceti contract, and keep as the target what the library lacks: that a monoidal functor carries exact pairings to exact pairings. `finiteDimensional_obj` remains a real target; no declaration at the pin gives the second step.

## C04 — Three locators point at a neighbouring item of the source

- §8.1 (line 840) cites Freed–Quinn (2.12) for the form `⟨χ_α, χ_β⟩ = δ_{αβ}/|Aut α|`. (2.12) is the path integral of a manifold with boundary; the inner product is (2.11), with the mass `1/#Aut` of (2.1).
- §9.1 (line 974) cites Freed–Quinn (1.2) and (2.12) for the closed partition function. (1.2) is right; the partition function of a closed manifold is (2.9). (2.12) is used correctly in §9.4.
- §11.2 (line 1185) cites Calegari–Freedman–Walker, Corollary B.3, for `Z_G(M) ≤ ‖Z_G(H_g)‖² = |G|^{g−1}`. The corollary states a bound for the Heegaard genus of `DC_i`; the inequality is the first line of its proof. Write "proof of Corollary B.3".

## C05 — Three hypotheses of `Suggested.lean` are used by nothing

`exists_relPartition_ne` assumes `hi` and `hj`, that the two ends are injective. The statement holds without them: the local system `a` is the restriction of one on `B` detecting `γ`, so its fibre over `B` is nonempty, and its fibre over `A` is empty because `γ` dies in `A`, whatever `i` and `j` are. Likewise `dwForm_self_pos` assumes `[Finite G]` beside `hY`, which already makes the sum finite with positive weights. Injectivity is needed in `relPartition_eq_of_iso` (two circles mapped onto one, with holonomies `x` and `gxg⁻¹`, `g` not commuting with `x`, give an empty and a nonempty fibre), and is rightly kept there. Would you drop the three, or say in the docstrings that they are kept to match the README's setting?

## C06 — The exterior of `J` in `C` is cited to a statement about closed ambient manifolds

§11.4 (lines 1229–1230 and its *Needs:* line) takes `N ∖ int N(J)` from GeometricTopology §1.5, "sphere and disc bundles". That bullet makes the closed tube a compact manifold with boundary for a compact core in a boundaryless manifold, and the complement of the open tube a manifold with boundary only "when `M` is compact", that is, closed. For `K ⊂ S¹ × S²` this is what is used; for `J ⊂ int C` the ambient boundaryless manifold `int C` is not compact. One clause repairs it: the tube is taken in `int C` by §1.5, and `C ∖ int N(J)` is a compact manifold with boundary `∂C ⊔ ∂N(J)` because `∂N(J)` is a closed two-sided hypersurface of `int C`.

## N01 — No declaration of `Suggested.lean` is named in the README

None of the 26 names occurs in the README, so a reader of §2.3, §8.3 or §11.4 cannot tell which statements have a formal counterpart, or in which generality (§3.2 says in words that the Gram statement holds for any monoidal category with a morphism-reversing map; the others do not). A line per stated section naming its declaration would do.

## N02 — §5.1 and the Mathlib contract describe a design "proposed for Mathlib"

"Follow the shape of the `FrobeniusAlgebra R A` design proposed for Mathlib … so that adopting it is a deletion plus an import" (lines 564–565, 1386–1387) dates the text and names a structure that is at no pin. State the shape wanted (a structure with a field `dual`) without the reference to a proposal.

## Earlier findings

- R01 (the `sorry`'d category, monoidal, symmetric and rigid instances on `Bord n` and `dagger`; the double monoidal structure of `TQFT`): repaired. The file declares no bordism category; §§2.2, 2.3, 2.5 and 3.2 are stated for a functor `F : C ⥤ ModuleCat k` with `[F.Monoidal]` or `[F.Braided]` alone out of a rigid (symmetric) monoidal `C`, the dagger is the explicit argument `dag` of `UnitaryStructure`, and the docstring names `Bord_n` and the TQFT-level forms as not statable.
- R02 (two statable headlines absent): repaired. `groupoidMass_loc_lensSpace`, `card_hom_surfaceGroup` and also `card_hom_nonorientableSurfaceGroup` are stated, and the docstring says what each README-only headline lacks.
- R03 (knot exteriors cited to a section on links in `S³`): repaired, "for `N(J)` a closed tubular neighbourhood of `J` in the interior of `N` (GeometricTopology §1.5, sphere and disc bundles)", with CharacteristicSubmanifoldsOfThreeManifolds §8.1; the residue is C06.
- C01 (suppliers without sections, "planned"): repaired; §7.4, §3.1, §§8.1–8.2 are cited and "planned" is gone. C02 (Remark 3.21): repaired, "is its closed two-piece case". C03 (Atiyah §2 for finite dimensionality): repaired, §2.2 cites Lurie, Proposition 1.1.8. C04 (Example 1.1.9): repaired, the locator stands at the first conclusion. C05 (Freed–Quinn §5): repaired, the route is given and §5 is cited for the setting. C06 (Foams §0.4): repaired, Foams §0.3 and "is not made in this roadmap". C07 (the §1.5 Check): repaired, "of `Bord_3^O`".
- N01 (pull-request numbers): repaired, none remain. N02 (docstring): repaired. N03 (two wording slips): repaired.
- For the review of PositivityOfUniversalPairings, not of this folder: its supplier contract still says its Lean file copies `BordObj`, `Bordism`, `Bord`, the instances and `dagger` from this one, which no longer declares them.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1, §1.3, §1.4 (sample) | supplier sections; pin | GeometricTopology §§1.1, 1.3 state collars, three-piece atlas, associativity, exterior collars; pin has `nonempty_smoothCollar`, `BoundaryPushout` | supplied; no source locator to check | C01 |
| §1.5 `C_f† = C_{f⁻¹}` | `(m, t) ↦ (f m, 1 − t)` | ends `(f⁻¹n, 1) ↦ (n, 0)`, `(m, 0) ↦ (f m, 1)`; orientation reversed | holds | none |
| §1.7 Dehn twist Check | `A − 1 = [[0,1],[0,0]]` | coker `ℤ`, so `H₁(T_f) = ℤ²`; `H₁(T³) = ℤ³` | holds | none |
| §2.2 / Lurie Prop. 1.1.8; Lean `finiteDimensional_obj` | text; pin | finite dimensional and perfect pairing; pin proves dualizable ⇒ finite projective | supports; first step in library | C03 |
| Lean `partition_catTrace_id`, `partition_catTrace` | `F = id` on `FGModuleCat`; types | `η ≫ (f ▷ Yᘁ) ≫ β ≫ ε` is `tr f`; `tr 𝟙 = dim` cast to `k` | true; `simp`, `rfl` close nothing | none |
| Lean `isIso_of_monoidal` | inverse at `Y` | transpose of `α_{Yᘁ}` through the two pairings | true | none |
| §3.1 Hermitian Check | `ℝ`, `ε(1) = −1` | `h(xy, z) = −xyz = (h⊗h)(x⊗y, δz)` with `δ(1) = −1⊗1`; `Z(S²) = −1` | Hermitian, not unitary | none |
| §3.2 / CFW (3.2.2) (sample) | `A = B` | three values equal; source: strict or `Z_k(A) = Z_k(B)` | matches | none |
| §3.2 Gram; Lean `posSemidef_partition` | entry `(i, j)`, `v_i = F(A_i)(ε 1)` | `partition(A_j ≫ dag A_i) = form(v_i, v_j)` by `unit` and `adjoint`; `Σ c̄_i c_j form(v_i, v_j) = form(v, v) ≥ 0` | PSD; agrees with `⟨Z B, Z A⟩` | none |
| §4.2 / Lurie Ex. 1.1.9 (sample) | text | theory determined by `V = Z(P)`; vector spaces | supports the first conclusion | none |
| §5.4, §5.5 | `k^r`; real `ℂ` factor; `ℤ/3` | `h = Σ λ_i⁻¹ e_i`; `ε = Re(w·)` symmetric iff `w` real; `9^{g−1} + 2·9^{g−1} = 3^{2g}/3` | holds | none |
| §5.5 / FQ (5.15)–(5.16) | `λ_i²` vs `λ_i` | `Σ (λ_i²)^{1−g}` vs `Σ λ_i^{1−g}` | agree | none |
| §6.2 Check | `k[x]/(x^N)`, `N ≥ 3` odd | `θ² = N x^{N−1}`; `ε(θ) = 0`; `ε(θ²) = N = tr id` | holds | none |
| §7.1 fibre formula | disc over circle; annulus | `1/|G|`; `1 = Σ_{[x]} 1/|C(x)|` | holds | none |
| §7.3 strict pullback | closed pieces with collars | `π(S) → π(A)` injective on objects, so the strict pushout has object set `X` and is `π(X)` | isomorphism holds | none |
| §7.4 (sample) | pin | `monodromyEquivalence`, `homotopicQuotientEquivMonoidHomConjQuotient`, contractible `universalGSpace` exist | supplied; no source locator | none |
| §8.1 / CFW App. A; FQ (sample) | form | CFW: `1/|π₁(M(Y); α)|`; FQ inner product is (2.11) | CFW matches; FQ number off | C04 |
| §8.2, §8.3 | cylinder; `S³`; solid torus | `|Iso(a, a′)|`, so identity; `1·1/|G|`; `1` iff meridian trivial (FQ: `#(ι*)⁻¹(γ)`) | holds | none |
| Lean `relPartition_eq_of_iso` | two circles onto one | fibres over `(x, x)` and `(x, gxg⁻¹)`: nonempty, empty | injectivity needed and present | none |
| Lean `groupoidMass_loc_eq_dwPairing` | `A ∩ B = ∅`; fibres | `|Loc X| = |Loc A||Loc B|`; fibre classes are cosets of `Aut a`, finite | true | none |
| §8.5 / CFW Lemma B.2; Lean `groupoidMass_loc_of_free` | `g = 0, 1` | `1/|G|`, `1`; source `D^{g−1}` | match | none |
| §9.1 / FQ (1.2), (2.9) (sample) | Klein four | `Σ_{a,b} β(a, b) = 4`, `Z_ω(T²) = 1`; `Z_G(T²) = 4` | holds; locator (2.12) off | C04 |
| §9.3 / FQ Thm 1.7 (sample) | items (a)–(d) | functoriality, orientation, additivity, gluing; action `0` when `Aut` acts nontrivially | match | none |
| §9.4 / FQ (2.12), Thm 2.13, (2.17) (sample) | items (a)–(d) | functoriality, orientation, multiplicativity, `Z_X = Tr_Y(Z_{X^cut})` | match | none |
| §10.1 / FQ Prop. 5.17, (5.19); Lean `card_hom_surfaceGroup` (sample) | `g = 0, 1`; `S₃`, `g = 2` | `|G| Σ (χ(1)/|G|)² = 1`; class number; `36 + 36 + 9 = 81`; source `(#Γ)^{2g−2} Σ (dim)^{2−2g}` | holds | none |
| §10.2; Lean `card_hom_nonorientableSurfaceGroup` (sample) | `m = 0, 1, 2`, `S₃` | `1`; `Σ ν χ(1) = 4`; `6·3 = 18 = Σ_g r(g)² = 16 + 1 + 1` | holds; `θ = Σ x²` gives `ε(θ) = 4/6` | none |
| §10.3; Lean `groupoidMass_loc_lensSpace` (sample) | `p = 1, 2, 3, 6`, `S₃` | `1/6`, `4/6`, `3/6`, `6/6`; pin has `π₁(LensSpace m ℓ) ≃* ℤ/m` | holds | none |
| §10.4 Check | Klein four | only the identity regular; `1 = Z_ω(T²)` | holds | none |
| §11.1; Lean `exists_relPartition_ne` | detecting quotient | fibre over `A` empty (mass `0`), over `B` nonempty with finite classes (mass `> 0`) | true; `hi`, `hj` unused | C05 |
| §11.2 / CFW proof of Cor. B.3; Lean bound (sample) | `S³`; `#_g S¹×S²`; pin lemma | `1/|G| ≤ |G|⁰/|G|`; equality; `|Hom| ≤ |G|^{rank} ≤ |G|^{genus}` with the pin's hypotheses | holds | C04 |
| §11.3 / CFW (B.0.1)–(B.0.2) | `i = 1, 2` | `‖Z S‖ = 1`, `⟨Z C, Z S⟩ = 1`, `l > 1`; `‖Z C_{i+1}‖ ≥ ‖Z C_i‖²`; `Z(DC_i) ≥ l^{2^i}` | holds with `≥` | source issue |
| §11.4 / CFW Thm B.1; Lean statement (sample) | statement; steps 3, 6 | `2, 4` pieces; `g − 1 ≥ 2^i log l/log|G|`, `T ≤ c″2^i`; genus `→ ∞` forces `T → ∞` | matches the source's statement | C06 |
| Lean `triangulationComplexity` | no triangulation | `sInf ∅ = 0`; `Tendsto` to `∞` excludes the junk value | sound | none |
| 16 `sorry`'d theorems | `rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance` | 16 `sorry` warnings remain | no padding | none |

- Source locators checked against the text this round: 21, in three sources (Calegari–Freedman–Walker 10, Freed–Quinn 9, Lurie 2). Turaev–Turner and Atiyah, not in this sample, were not reopened.
- Library declarations opened at the pins: `TauCeti.groupoidMass` (`TauCeti/CategoryTheory/Groupoid/Mass.lean`), `TauCeti.rank_fundamentalGroup_le_heegaardGenus` (`TauCeti/LowDimTopology/Heegaard/FundamentalGroup.lean`), `TauCeti.Representation.frobeniusSchurIndicator` (`.../CharacterTable/FrobeniusSchur/Basic.lean`), `TauCeti.SurfaceGroup.Orientable` and `Nonorientable`, `TauCeti.LensSpace`, `TauCeti.IsClosedConnectedManifold`, `TauCeti.nonempty_smoothCollar`, `TauCeti.BoundaryPushout`, `ModuleCat.finite_projective_of_hasRightDual`, `TauCeti.leftTrace` (pivotal; no symmetric-rigid instance, so `catTrace` is no copy), Mathlib `Functor.Fiber`. Every file path of the two library contracts exists at the pins.
- Cross-roadmap citations resolved: 21 sections in 5 roadmaps on main and 4 sections in 2 open roadmaps (table below); all exist and state what is used, with C06 on one.
- Dependency check: `depcheck: 47 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder. The worker's automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else. I compared the 26 elaborated types with the README statements; none lost a binder.
- Downstream use: CFW Theorem B.1, 8 clauses: closed orientable 3-manifold → `TauCeti.IsClosedConnectedManifold`, `TauCeti.Orientable`; irreducible → `TauCeti.IsSphereBoundsBall`, CharacteristicSubmanifoldsOfThreeManifolds §3.1; homology of `S¹ × S²` → Mathlib `singularHomologyFunctor`; genus → `TauCeti.heegaardGenus`; `T(M)` → `triangulationComplexity`; DW bound → §§11.2–11.3; Hempel, Myers → GeometrizationAndItsConsequences §7.4, CharacteristicSubmanifoldsOfThreeManifolds §8.2; exteriors → GeometricTopology §1.5 (C06). Stated in Lean.
- Downstream use: Gram positivity (§3.2, the form PositivityOfUniversalPairings consumes), 4 clauses: unitary TQFT → §3.1 / `UnitaryStructure`; bordisms `∅ → S` → Layer 1 (README only, not statable); `A ≫ B†` → §1.4 / `dag`; `Matrix.PosSemidef` → Mathlib. Stated in Lean in generic form.
- Downstream use: real DW package (§8.4), 4 clauses: `V_G(S)` → §8.1 / `StateSpace`, `dwForm`; `Z_G(A)` → §8.2 / `relPartition`; gluing → §8.3 / `groupoidMass_loc_eq_dwPairing`; bundle dictionary → §7.4.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2, §1.3, §1.4, §1.7, §4.1, §7.3 | GeometricTopology §1.1 | yes | yes | smooth collars, existence |
| §1.3, §1.5, §1.7, §8.5 | GeometricTopology §1.3 | yes | yes | gluing, three-piece atlas, associativity, exterior collars, *Gluing map is data*, handles |
| §5.2 | GeometricTopology §1.3.1 | yes | yes | Morse functions on triads |
| §8.5 | GeometricTopology §1.4 | yes | yes | connected sum, `π₁` a free product |
| §11.4 | GeometricTopology §1.5 | yes | yes for `K`; for `J` see note | complement stated for compact boundaryless ambient (C06) |
| §5.2, §6.2 | GeometricTopology §1.7 | yes | yes | compact surfaces with boundary, both kinds |
| §1.5, §5.2, §10.3 | GeometricTopology §1.7.2 | yes | yes | `Mod⁺`, cutting |
| §1.5 | GeometricTopology §3.1 | yes | yes | `Diff(M)` as a topological group |
| §10.3 | GeometricTopology §5.2 | yes | yes | lens spaces, `π₁ = ℤ/p` |
| §11.1 | GeometricTopology §8.1 | yes | yes | Dehn's lemma |
| §11.4 | GeometricTopology §8.3 | yes | yes | Haken manifolds |
| §8.5, §11.2 | GeometricTopology §9.1 | yes | yes | handlebodies, existence of splittings |
| §11.2, §11.4 | GeometricTopology §9.2 | yes | yes | genus, rank bound |
| §11.4 | GeometricTopology §11.2 | yes | yes | triangulations in dimension three |
| §7.2, §7.4 | GeometricTopology §11.3 | yes | yes | smooth triangulations, with boundary |
| §1.2 | TangentialBordism §2.4, §3.1 | yes | yes | collared witnesses, bordism quotient |
| §1.5 | TeichmullerGeometry §0.2 | yes | yes | paths and smooth isotopies, every compact manifold |
| §5.1 | Foams §0.8 | yes | yes | finite free Frobenius algebras, handle |
| §9.2 | AlgebraicTopology §6.3 | yes | yes | homological orientation, with boundary |
| §11.1, §11.4 | GeometrizationAndItsConsequences §7.4 | yes, at its open head | yes | all compact 3-manifolds; Haken case stated separately |
| §11.4 | CharacteristicSubmanifoldsOfThreeManifolds §3.1 | yes, at its open head | yes | remaining incompressible boundary components stay incompressible |
| §11.4 | CharacteristicSubmanifoldsOfThreeManifolds §§8.1, 8.2 | yes, at its open head | yes | excellent exteriors; knot form with no sphere boundary |

Overlap check: read PositivityOfUniversalPairings, CharacteristicSubmanifoldsOfThreeManifolds, TuraevViroStateSum, GeometricTopology and Foams (SeifertFiberedSpaces, SurfacesInFourManifolds and GraphManifolds by a search for bordism categories and finite gauge theory, no hit on an owned object); nothing shared. PositivityOfUniversalPairings leaves TQFTs, unitarity and the finite gauge theories to this roadmap; TuraevViroStateSum §2.1 owns the oriented PL 3-bordism category, a different carrier whose comparison the scope section records; the gluing lemma, Myers' theorem and residual finiteness belong to the two open suppliers.

Ownership: a search of main and the open heads by object (bordism category, Dijkgraaf–Witten, local systems to `SingleObj G`) found no other owner of smooth `Bord_n`, of TQFTs on it or of finite gauge theory.

Source independence: 12 passages compared with 3 sources (§§2.2, 5.5, 8.1, 8.2, 8.4, 9.3, 9.4, 10.1, 11.3, 11.4 and the docstrings of `relPartition` and `exists_heegaardGenus_gt_triangulationComplexity`), none shared beyond formulas and forced hypothesis lists; largest share Freed–Quinn, 22 of 86 mentions, with Calegari–Freedman–Walker at 21; contents compared with both: independent (Layer 9 takes Appendix B, §1, §2 of Freed–Quinn in the order its *Needs:* lines force, after a section of its own).

Research link: Layers 3, 8 and 11 carry the unitary Dijkgraaf–Witten machinery that Calegari, Freedman and Walker (2010) use for positivity of the 3-dimensional universal pairing and for their Theorem B.1; Layers 5–6 are the classifications of Abrams (1996) and Turaev–Turner (2006). Rests on the README and on CFW §3.2 and Appendices A–B, which I read.

Scope: mainstream mathematics — Atiyah, Publ. Math. IHÉS 68 (1988), Numdam header; Turaev–Turner, Algebr. Geom. Topol. 6 (2006), article header; Freed–Quinn, Comm. Math. Phys. 156 (1993), and Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010), by Crossref; author kim-em matches no cited author.

## Not verifiable

- Kock, *Frobenius Algebras and 2D TQFTs* (CUP 2004), 1.3.32, 1.4.16, Lemma 2.4.5, Theorems 3.3.2 and 3.6.19: no open copy.
- Turaev, *Quantum invariants of knots and 3-manifolds*, Chapter III; Milnor, *Topology from the Differentiable Viewpoint*, Appendix: no open copy.
- Mednykh (1978), for the non-orientable formula of the sample target §10.2: not readable; the formula was checked by computation instead (`m = 0, 1, 2` on `S₃`).
- Myers (1993): settled as cited by locator alone. Abrams (1996), Hempel (1987), Dijkgraaf–Witten (1990): not fetched, none a locator of the sample.

## Source issues

- **Misprint** in CFW at (B.0.2), proof of Theorem B.1, arXiv v3 p. 77: the source says the partition function of `DC_i` strictly exceeds `l^{2^i}`; it should be `≥`, since the value for the first double is exactly `l²`; affects nothing.
- **Misprint** in CFW at the end of Appendix B, arXiv v3 p. 78: the source says it combines "(B.3)" with (B.0.4), and no (B.3) exists; it should be (B.0.3); affects nothing.
- **Misprint** in CFW at (B.0.5), arXiv v3 p. 78: the source says the genus exceeds `c′c″` times `T`; it should be `c′/c″` times `T`, from `h > c′·2^i` and `T < c″·2^i`; affects nothing.
- **Gap** in CFW at the proof of Theorem B.1, arXiv v3 pp. 77–78: the source says the `DC_i` are irreducible while asking of `ω` only a homology isomorphism; it should choose `ω` with irreducible, boundary-incompressible exterior and apply a gluing lemma; affects the proof.

## For the human reviewers

- none

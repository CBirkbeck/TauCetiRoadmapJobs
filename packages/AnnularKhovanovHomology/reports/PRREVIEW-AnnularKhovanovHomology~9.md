# Review of AnnularKhovanovHomology (pull request #3778 at 9498b17)

**Verdict:** needs changes

**Summary.** The seven findings of the previous review are all repaired, but four statements still need a hypothesis or a correction, so the roadmap needs changes. In §5.2 the traciator is claimed to be a homotopy equivalence under the adjoint on the wrong side, and a degree bound is stated for every bimodule family although it fails for one not in degree zero; in §4.2 the `IsSl2Triple` claim fails in small characteristic; in §1.4 the cup–cap example of conjugation compares two different annular links. There are four small corrections and one format note; one fact about preprint sources is left to the human reviewers.

## R01 (P2) — In §5.2 the traciator `w_(F,G)` is a homotopy equivalence when `F` has a left adjoint, not a right adjoint: the cited lemma, read in the README's conventions, needs the unit `1_b → F ∘ L` and the counit `L ∘ F → 1_a`

An implementer given only a right adjoint `R` of `F` (unit `1_a → R ∘ F`, counit `F ∘ R → 1_b`) cannot build the inverse, so the statement of the paragraph "Trace classes and traciators" (line 788, "when `F` has a right adjoint in `𝒜`") is unsupported as written.

In the README's conventions a morphism `(b, Σ(F) ∘ G) → (a, G ∘ F)` of bar degree zero is a 1-morphism `Z : b → a` with a 2-morphism `Σ(Z ∘ F) ∘ G → G ∘ F ∘ Z`. With `Z = L` and `L ⊣ F` this is `(G ∘ η′) ∘ (Σ(ε′) ∘ G)`, and the composite with `w_(F,G)` slides along `ε′` to `(1_a, G ∘ [(F ε′)(η′ F)]) = (1_a, id)` by the triangle identity. With `Z = R` one would need `Σ(R ∘ F) → 1` or `1 → F ∘ R`, which a right adjoint does not give. This is Gorsky–Hogancamp–Wedrich, Lemma 6.21 (GHW20 line 2161): their right dual has `1 → *X ⋆ X` and `X ⋆ *X → 1`, and the README's `Z·p = Σ(Z) ∘ p` against their `X ⋆ Z` shows `⋆` is composition in the reverse order, so `*X ⋆ X = F ∘ *F`.

Smallest change: "when `F` has a left adjoint `L` in `𝒜` (unit `1_b → F ∘ L`, counit `L ∘ F → 1_a`, closed of degree zero)". Nothing downstream changes: in `BN` and in the foam 2-categories every 1-morphism has both adjoints.

## R02 (P2) — In §5.2 the bound "the Hom complexes of `Trᴸ_𝒜(P)` are concentrated in degrees `≤ 0`" needs `P` in degree zero as well as `𝒜`

The paragraph "Relation with the underived trace" (line 830) states the bound for every strict bimodule family `P`. Take `𝒜` with one object and `𝒜(⋆, ⋆)` the one-object category `k`, and `P(⋆, ⋆)` the one-object dg category with endomorphisms `k[y]`, `|y| = 1`, `d = 0`. The chain `‖y` has bar degree `0` and cohomological degree `1`, and the normalized Hom complex is `k[y]`, with `H¹ ≠ 0`.

Smallest change: "if `𝒜` and `P` are concentrated in cohomological degree `0` (for instance `P = P_Σ`)". The Summary's "have the underived trace as `H⁰`" is then also the statement for `𝒜` in degree zero, which is what the next sentence of the paragraph proves.

## R03 (P2) — In §4.2 "`e`, `f`, `h` form an `IsSl2Triple` whenever some annular degree `k ≠ 0` carries nonzero homology" fails when `k` is zero in `R`

Mathlib's `IsSl2Triple` (`Mathlib/Algebra/Lie/Sl2.lean`) has the field `h_ne_zero : h ≠ 0`. Over `R = 𝔽₂`, the closure of the empty word on two strands has `AKh = V ⊗ V*` in annular degrees `2, 0, −2`, all nonzero, and `h` acts by `k · 1 = 0` on each: `h = 0` and the three endomorphisms are not an `IsSl2Triple`. The same happens over `ℤ` when the homology in every degree `k ≠ 0` is killed by `k`.

Smallest change: replace the condition by "whenever `k · 1_R` acts nontrivially on `AKh^{*,*,k}` for some `k`", or state the `IsSl2Triple` over a field of characteristic zero. The second Check of §4.2 has the same dependence: `e(v₊ ⊗ v₋ − v₋ ⊗ v₊) = −2 v₊ ⊗ v₊`, a nonzero multiple only when `2 ≠ 0` in `R`.

## R04 (P2) — In §1.4 the cup and the cap "at the same position" compose to the identity together with a closed circle, so the two closures the sentence compares are different annular links

The sentence (lines 292–294) says conjugation "relates the closure of the identity on `m` strands to the closure of cap-then-cup on `m + 2` strands". For the cup `T₁ : m → m + 2` and the cap `T₂ : m + 2 → m` at the same position, `T₂ ∘ T₁` is the identity on `m` strands with one extra closed circle in the square. For `m = 0` the closure of `T₁ ∘ T₂` is the trivial circle crossing the seam twice (the second Check of §1.1), of annular homology `W` of rank two, while the closure of the identity on `0` strands is the empty link, of rank one.

Smallest change: take the cap one position over, so that `T₂ ∘ T₁` is the zigzag and is planar-equivalent to the identity: "for the cup `m → m + 2` at positions `i + 1, i + 2` and the cap `m + 2 → m` at positions `i, i + 1`". Then `T₁ ∘ T₂` on `m + 2` strands closes to the same `m` essential circles, one of them meeting the seam three times.

## C01 — §§5.7–5.8 are stated over every field of characteristic zero, but the two sources and the supplier's contract are over `ℂ`

Convention 5 calls characteristic zero "the coefficients of Queffelec–Rose and Queffelec–Rose–Sartori". Both papers work over `ℂ` (QRS18 line 867, complex super vector spaces; QR15 line 1256, `ℂ[q, q⁻¹] ⊗ Rₙ`), and TwoKacMoodyAlgebras §6.2 states the `gl_m` current-algebra identification that §5.7 consumes "Over `ℂ`". Either state §§5.7–5.8 over `ℂ`, or keep characteristic zero, drop the attribution, and ask TwoKacMoodyAlgebras §6.2 for the `gl_m` statement at that generality.

## C02 — The cyclicity isomorphisms that §§5.3, 5.4 and 5.7 use for conjugation need duals, and no *Needs:* line supplies them

§5.1 lists "cyclicity isomorphisms `[Σ(G) ∘ F] ≅ [F ∘ G]`" for a linear bicategory with no hypothesis. The cyclicity maps are invertible when the 1-morphisms have duals (Beliakova–Putyra–Wehrli, Proposition 3.4, BPW16 line 1185: a shadow when the bicategory has right duals), which is R01 again in degree zero. For `BN` and `NFoam` the duals are those of Foams §5.1. Add "for bicategories with duals" in §5.1 and Foams §5.1 to the *Needs:* lines of §§5.3 and 5.7. (TwoKacMoodyAlgebras §0.7 states the isomorphisms without the hypothesis, and types them with `F : a → b`, `G : b → Σa`, for which neither composite is defined unless `Σ` fixes objects.)

## C03 — The pull request's description still says that this roadmap builds horizontal traces of linear bicategories and calls TwoKacMoodyAlgebras "planned"

The description lists "horizontal traces of linear bicategories" among what the roadmap builds, and "the planned TwoKacMoodyAlgebras roadmap (foamation and vertical traces of categorified quantum groups)" among the suppliers. At this head §5.1 takes the horizontal trace, its trace classes, its extension to complexes and the twist `Σ_q` from TwoKacMoodyAlgebras §0.7, the scope section gives their ownership to that roadmap, and that roadmap is an open pull request. Text that would be right: "…; the derived horizontal traces and relative tensor products of Gorsky–Hogancamp–Wedrich …, built on the horizontal traces of linear bicategories of the TwoKacMoodyAlgebras roadmap (§0.7)", and "the TwoKacMoodyAlgebras roadmap (horizontal traces, foamation and vertical traces of categorified quantum groups)".

## C04 — §7.1 asks to construct `S¹ × S²` as `0`-surgery on the axis from GeometricTopology §1.3, but GeometricTopology §5.2 and the pinned Tau Ceti already have it

GeometricTopology §5.2 (Dehn filling and surgery) states `S³_0(unknot) = S¹ × S²`, and the pinned library has `TauCeti.unknotZeroDehnFilling` (`TauCeti/LowDimTopology/DehnSurgery/Unknot.lean`), the filling of the exterior of `TauCeti.unknotSolidTorus`. Cite §5.2 and that declaration in §7.1 and in its *Needs:* line, and say what §7.1 adds to it: the smooth structure, and the inclusion of the open solid torus `V` of Convention 1.

## N01 — TwoKacMoodyAlgebras is cited without section numbers in the *Needs:* lines of §§5.7 and 5.8, in "How to read the build" and in the Layer 5 dependencies

"TwoKacMoodyAlgebras (foamation and the vertical trace)" and "(the current algebra)" are its §5.2 (foamation and eventual fullness), §6.2 (traces of `𝒰`) and §6.1 (current algebras and the action on `ℂᵐ ⊗ 𝒱`).

## Verified sound

Previous findings (review at 969845a), each against this head:

- R01 (`sorry` bodies): repaired. `fullTwist` has the body `(List.replicate m ((List.finRange (m - 1)).map …)).flatten`; the annular theorems are named in the module docstring as not statable.
- R02 (state sum): repaired. "`(q s + q⁻¹ s⁻¹)^(essential circles)`".
- R03 (Khovanov–Seidel algebra): repaired. "the quotient of the zigzag algebra of the path with vertices `0, …, m` … free of rank `4m + 1`".
- R04 (invariance up to shift): repaired. "well defined up to an overall shift of the bigrading".
- R05 (coefficients of §7.3): repaired. "Over `ℚ`, prove Rozansky's theorem"; Convention 5 lists §7.3.
- R06 (sign): repaired. "`e_i` at `δ = −2` acts as `sᵢ − 1`".
- R07 (skein module): repaired. "free over `ℤ[A^±]` on the multicurves of `F`".

| Statement | Instances | README side | Computed / source side | Result |
|---|---|---|---|---|
| 1.3 essential circles | closure of `σ₁`; six edge types | A-state 2 essential, B-state 1 trivial meeting seam twice | positive crossing: A is the oriented smoothing; `1 + 1 = 0` in `H₁(A; ℤ/2)` | sound |
| 1.4 cup–cap example | `m = 0` | identity on `0` strands vs cap-then-cup | empty link (rank 1) vs trivial circle (`W`, rank 2) | false (R04) |
| 2.1 annular links | Convention 1 | image in open solid torus `V` | `V` = interior of `A × I`; class in `H₁(V)` = 2 for `σ₁` closure | sound |
| 3.1 lower-triangular Check | `ℤ →(1) ℤ`, grading 1 → 0 | diagonal has zero differential | `k′ = 0 ≤ k = 1`; contraction goes 0 → 1, excluded | sound |
| 3.2 table | five edge types | listed parts | `m(X⊗1) = X`, `Δ(1) = 1⊗X + X⊗1`, `Δ(X) = X⊗X`: identical | sound |
| 3.7 state sum | closure of `σ₁` | `q³s² + q + q⁻¹s⁻² − q³` | six states: `q³s² + 2q + q⁻¹s⁻² − q³ − q`; formula `q((qs+q⁻¹s⁻¹)² − q(q+q⁻¹))` equal; `s = 1`: `q + q⁻¹` | sound |
| 3.7 skein | `q = −A⁻²` | `A^(−n)` times bracket | `A^(n−2abs S) = Aⁿ(−q)^(abs S)`, loop `−A² − A⁻² = q + q⁻¹` | sound |
| 3.8 `σ₁` and top degree | `m = 2`; general `β` | rank 4; `(0, m + w)` | `ker d₀`: `v₊v₊`, `v₊v₋ − v₋v₊`, `v₋v₋`; coker `w₊`; `q = m + n₋ + n₊ − 2n₋` | sound |
| 4.1 `V`, `V*` | weights on `V*` | both labels keep weight | `h·v₋* = +v₋*`; `V ≅ V*`, `v₋ ↦ −v₊*` is equivariant (`e(−v₊*) = v₋*`) | sound |
| 4.2 equivariance | merge of adjacent essential circles | evaluation then `1 ↦ w₋` | `v₊⊗v₊* ↦ 1`, `v₋⊗v₋* ↦ 1`, `v₊⊗v₋* ↦ 0` | sound |
| 4.2 `IsSl2Triple` | `R = 𝔽₂`, two concentric circles | triple when some `k ≠ 0` has homology | degrees `2, 0, −2` nonzero, `h = k·1 = 0`; Mathlib needs `h ≠ 0` | false (R03) |
| 4.2 factorization | Grigsby–Licata–Wehrli Prop. 2 | through image of `U(sl₂)` in `End(V^{⊗m})` | source: arc meeting in `n` points, Schur algebra `S(2, n)` | sound |
| 4.3 rotation functor | cap then cup; torus | trace 2; loop 2 | `v₊v₋, v₋v₊ ↦ v₊v₋ + v₋v₊`; birth, split, merge, death: `2` | sound |
| 4.4 sign | `(1 − s)²`, `(s − 1)²` | `δ = 2`, `δ = −2` | `2(1 − s)`, `−2(s − 1)`; `(1 − sᵢ)(v₊v₋) = v₊v₋ + v₋v₊` | sound |
| 5.2 traciator | `Z = L`, `Z = R` | right adjoint | inverse needs `1_b → F∘L`, `L∘F → 1_a`; GHW Lemma 6.21 with `⋆` reversed | wrong side (R01) |
| 5.2 degree bound | `𝒜 = k`, `P = k[y]`, `abs y = 1` | degrees `≤ 0` | `‖y` in degree 1, `H¹ = k` | missing hypothesis (R02) |
| 5.2 Checks | dual numbers; twist `Σ_q` | `H^(−1) = ℤ ⊕ ℤ/2`; quotient by `(q² − 1)X` | periodic resolution: `A/(2X)`; `Σ_q(X)·1 − 1·X = (q² − 1)X` | sound |
| 5.2 relative tensor product | `P = M ⊠ N` | two-sided bar `B(N(b)(−·n, n′), 𝒜(a,b), M(a)(m, m′·−))` | `Q(Z, Z′) = M(a)(m, m′·Z′) ⊗ N(b)(Z·n, n′)` | sound |
| 5.2 solid torus | `m = m′ = n` | `End((n, 1_n)) ≃ C(Hⁿ)` | `Q` is the diagonal bimodule; KhovanovArcAlgebras §7.1 gives `End(⊕ cup_a) ≅ Hⁿ` on `2n` points | sound |
| 5.4 quantum annular | `q = 1`; degree-zero 2-morphisms | `Σ_q` is the identity on them | `Σ_q(α) = q^(−deg α) α` (Beliakova–Putyra–Wehrli (3.30)) | sound |
| 5.6 Check | `m = 1`, trivial braid | `HH₀` of rank 2 | basis `e₀, e₁, (0|1), (1|0), (1|0|1)`: 5 = 4m + 1; commutators span the last three | sound |
| 5.7 annular evaluation | Queffelec–Rose Prop. 5.1, 4.2, Conj. 5.4 | equivalence of homotopy categories; equivalence at `N = 2` | as stated in the source, over `ℂ` | sound; coefficients C01 |
| 5.7 downward strands | digon with edges `N`, `N − a` | isomorphic to `(N − a)` up beside `N` down | bubble coefficient `[N − a choose N − a] = 1` | sound |
| 5.7 Check | circle of label 1 | endomorphisms of rank `N` | `𝕜[x]/(xᴺ)` at `eᵢ = 0`, commutative, `HH₀` itself | sound |
| 5.8 `Υ_N` | Queffelec–Rose–Sartori Prop. 3.7, Rem. 3.8, Thm. 3.9, Lemma 4.4 | `Υ^∧` at `(𝕜ᴺ, 0)` | third item of Thm. 3.9: standard representation, `T = 0` | sound |
| 5.8 Check | `N = 2`, `a = 1` | `v₊` at `(1, 1)`, `v₋` at `(−1, −1)`, `j′ = 0` | `q − k = 0` twice | sound |
| 6.1 diagrams on surfaces | torus | classes `(1, 0)`, `(0, 1)` not disjoint; one-to-one edge | intersection number 1; one-crossing diagram: both smoothings one circle | sound |
| 6.4 movies | KnottedSurfaceMovies §§2.3, 4.2–4.5 | Euler count `χ(Σ) − abs E / 2`, fifteen moves | both in the supplier at its head; Queffelec–Wedrich Lemma 4.2 for `E = ∅` | sound |
| 7.1 sphere move | `γ₂ = σ₁²`; Rozansky Thms 2.2, 2.4 | conjugation and sphere moves | unlink and Hopf link, linking numbers 0, 1; source: kernel generated by that braid, closures by conjugation | sound; manifold C04 |
| 7.2 Check and Lean | `σ₁^(2k)`; `m = 0, 1, 2, 3` | `R` in quantum degrees `0, −2` | `ker m`: `1⊗X − X⊗1`, `X⊗X`; `fullTwist` lengths `0, 0, 2, 6` by `decide` | sound |
| 7.3 Hochschild description | Rozansky Thms 6.3, 6.8 | over `ℚ`; shift under sphere move | source in graded `ℚ`-vector spaces; `T′ = σ₁²`: quantum shift `+2` | sound |
| 7.4 `#^r` | Willis Thms 1.1, 3.9 | even intersection numbers, up to overall shift | as in the source (Willis, arXiv text, lines 44 and 1697) | sound |

- Source locators checked against the text: 56, in 11 sources (Gorsky–Hogancamp–Wedrich 12, Queffelec–Rose 12, Queffelec–Rose–Sartori 12, Grigsby–Licata–Wehrli 4, Beliakova–Putyra–Wehrli 3, Rozansky 4, Willis 2, Queffelec–Wedrich 2, Beliakova–Hogancamp–Putyra–Wehrli 1, Przytycki 2 and Khovanov–Seidel 2, the last two for existence only), all arXiv versions.
- Library declarations opened at the pin: `IsSl2Triple` (Mathlib `Algebra/Lie/Sl2.lean`), `TauCeti.BraidWord`, `TauCeti.BraidWord.closure`, `closure_nil`, `writhe_closure`, `TauCeti.PDCode.khovanovBracket`, `TauCeti.DGTwistedObject`, `TauCeti.dgTensorHom`, `TauCeti.unknotZeroDehnFilling`, `TauCeti.TemperleyLieb.jones`; no planarity theorem for braid closures exists at the pin.
- Cross-roadmap citations resolved: about 95 section citations in 19 roadmaps, all present (12 on main; GlNLinkHomologyFunctoriality, EquivariantGlNLinkHomology, KnottedSurfaceMovies, KhovanovArcAlgebras, LocalizationOfDGCategories, TwoKacMoodyAlgebras, SkeinLasagnaModules at their open heads).
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. The six open suppliers each add a new roadmap folder; none cites this roadmap except as a consumer.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings only. Elaborated signatures of the four declarations compared with the README: nothing lost. One-tactic probes (`simp`, `rfl`, `infer_instance`, `exact?`) close neither theorem.
- Automatic checks: all passed; no change outside the folder.
- Downstream use: invariance and `dim AKh ≥ dim Kh`, 6 clauses: annular link → §2.1; annular closure → §1.1; `AKh` → §3.3; invariance → §§3.5–3.6; `Kh` → `TauCeti.OrientedPDCode.khovanovHomology`; spectral sequence → SpectralSequencesAndConvergence §§5.1, 5.3.
- Downstream use: `AKhR_N` with its `sl_N` action and `AKhR₂ ≅ AKh`, 8 clauses: colored tangle complex → EquivariantGlNLinkHomology §2.3; `NFoam` → Foams §4.1; `hTr` → TwoKacMoodyAlgebras §0.7; conjugation → cyclicity with duals (C02); evaluation to circles → §5.7; generators of the vertical trace → TwoKacMoodyAlgebras §§5.2, 6.2 (over `ℂ`, C01); `Υ_N` → §5.8; rank two → GlNLinkHomologyFunctoriality §§7.1–7.2 and §5.3. Stabilization along full twists, 5 clauses: braid word → `TauCeti.BraidWord`; `Δ²` → `fullTwist`; planarity → `isPlanar_closure`; bracket → `TauCeti.PDCode.khovanovBracket`; homology → Mathlib; stated in `Suggested.lean`.

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantGlNLinkHomology, KnottedSurfaceMovies, EquivariantKhovanovHomology, SkeinLasagnaModules, TwoKacMoodyAlgebras, KhovanovArcAlgebras (open) and KhovanovHomology, Foams, GeometricTopology (main). Horizontal traces of linear bicategories: TwoKacMoodyAlgebras §0.7 (cited). Diagrams on surfaces and movie theorems: KnottedSurfaceMovies (cited). Colored tangle complexes: EquivariantGlNLinkHomology (cited). `S¹ × S²` as `0`-surgery on the unknot: GeometricTopology §5.2 (not cited, C04). Homology of links in `S¹ × S²`: this roadmap (SkeinLasagnaModules and KhovanovArcAlgebras defer to it). "Essential circles" in TemperleyLiebOperatorAlgebras are loops of affine diagrams, a different object.

Source independence: 10 passages compared with 8 sources, none shared (longest common run 4 words, in the description of a trace morphism as a foam sliding around the annulus); largest share Queffelec–Rose and Queffelec–Rose–Sartori, 10 each of 54 locators; contents compared with Queffelec–Rose §§2–6 and Gorsky–Hogancamp–Wedrich §§5–6: independent (each is covered by one or two subsections of Layer 5).

Research link: Layers 3–5 state the annular theories of Asaeda–Przytycki–Sikora (2004), Grigsby–Licata–Wehrli (2018), Queffelec–Rose (2018), Queffelec–Rose–Sartori (2018 preprint) and the derived traces of Gorsky–Hogancamp–Wedrich (2022); Layer 7 is Rozansky (2010) and Willis (2021). Rests on the README's references and the sources read.

## Not verifiable

- Morton (1986) is cited without a locator and has no open copy; Morton's conjugacy theorem in §2.2 was not checked against it.
- Published versions were not compared with the arXiv versions the references name; the README says its locators follow the arXiv numbering.
- Asaeda–Przytycki–Sikora, Roberts, Auroux–Grigsby–Wehrli and Grigsby–Ni were outside the sample and not reopened this round.
- Whether the traciator can fail to be a homotopy equivalence when `F` has only a right adjoint was not settled by a counterexample; R01 rests on the cited proof and the direct construction.

## Source issues

- **Gap** in QW18 at Lemma 4.2, printed p. 28: the source says the planar proof of the movie-move theorem extends at once to a surface times an interval; it should treat isotopies of the surface and interchanges of distant events; affects nothing.

## For the human reviewers

- Two sources carry no journal reference in the README: Queffelec–Rose–Sartori (arXiv:1802.04131), on which §§5.7–5.8 rest for the route through current algebras, and Rozansky (arXiv:1011.1958), the source of §§7.1 and 7.3.

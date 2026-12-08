# Review of EquivariantGlNLinkHomology (pull request #3924 at 376a4d1)

**Verdict:** needs changes

**Summary.** Needs changes: one finding. The quantum shifts that the new text of §2.2 writes out for the crossing complexes (`q^(k − x)`) are not invariant under the first Reidemeister move: a positive `1`-labelled curl comes out as the strand shifted by `q^(2−2N)`, which contradicts §2.2's own claim, the Hopf link Check of §2.4 and the trefoil values of §7.2, and the same sign runs through the quantum shifts of the new §3.3. The five small corrections of the previous review are repaired; there are two small corrections and three format notes here, none blocking, and one question for the author. Nothing is left for a human to decide.

## R01 (P1) — The quantum shifts `q^(k − x)` of §2.2 are not invariant under the first Reidemeister move; the invariant normalization is `q^(k + x)`, and the quantum shifts of §3.3 inherit the error

An implementer who builds the crossing complexes from the generators written in §2.2 gets a bigraded homology that changes under a curl, so the bigraded invariance of §3.2, the Euler characteristic of §2.4 and the filtration degrees of Layer 7 are false for the object defined. §2.2 (lines 337–347) says "The positive `(1, 1)` crossing complex is `q^(1−N)·(oriented smoothing)` in cochain degree `0` … then `q^(2−N)·(merge–split web)` in cochain degree `1`", in the convention that a foam `q^l V → q^k W` has degree `k − l`, and that in this normalization "first Reidemeister curls are equivalent to the strand with no shift".

Compute the positive curl with these shifts. The circle deloops into `q^(N−1−2i)`, `i = 0, …, N − 1`, and the closed merge–split web into `q^(N−2−2l)`, `l = 0, …, N − 2` (both symmetric, as the Check of §3.1 says). So cochain degree `0` holds strands with `q^(−2i)`, `i = 0, …, N − 1`, and degree `1` strands with `q^(−2l)`, `l = 0, …, N − 2`; Gaussian elimination cancels equal powers and leaves the strand with `q^(2−2N)`, not `q^0`. Decategorified: `q^(1−N)[N] − q^(2−N)[N−1] = q^(2−2N)`, and no reading of the sign of the `q`-shift helps, since `[N] − q^(±1)[N−1] = q^(∓(N−1))`. At `N = 2` the one-crossing diagram of the unknot gets homology in `q`-powers `−1, −3` against `1, −1` for the circle, and the positive Hopf link gets bidegrees `(0, −4), (0, −2), (2, 0), (2, 2)` against the `(0, 0), (0, 2), (2, 4), (2, 6)` of the Check of §2.4. The skein relation of §2.4 (`q^(−N)P(L₊) − q^N P(L₋) = (q^(−1) − q)P(L₀)`) forces the positive crossing to be `q^(N−1)Γ₀ − q^N Γ₁`. The exponent `k − x` is what Ehrig–Tubbenhauer–Wedrich print in (3-2); with their Definitions 2.12–2.13 (cup of degree `a² − Na`, zip of degree `ab`, the same as Foams' conventions) it does not give their Remark 3.8, so the source's sign of `x` is a misprint and the README carries it over.

The smallest change: in §2.2 the term `k` of the positive `(a, b)` complex is `q^(k + x)` times its ladder web, so the positive `(1, 1)` complex is `q^(N−1)·(oriented smoothing)` in degree `0`, then `q^N·(merge–split web)` in degree `1`, and the negative one `q^(−N)·(merge–split web)` in degree `−1`, then `q^(1−N)·(oriented smoothing)` in degree `0`; say that (3-2) prints `−x`. In §3.3 the fork-compatible generators (`q^(k − min(a, b))` in degree `k − min(a, b)`) can stay, and what changes is everything measured against §2.2: the conversion factor is `q^(−min(a, b)(N − min(a, b) + 1))` (lines 480–481, 509), `r(a, b) = −min(a, b)(N − min(a, b) + 1)` (line 486), a positive curl on an `a`-labelled strand is the strand shifted by cochain degree `−a` and `q^(−a(N − a + 1))`, bidegree `(−1, −N)` for `a = 1` (lines 492–496), and in the second Check (lines 526–536) the thick side has `q^(N−1)`, the thin side `q^((N−1) + N)`, the shift is `(1, N)` and `r(1, 2) − 2r(1, 1) = −N + 2N = N`. These are then the values of Queffelec–Rose: their change of framing in the proof of Theorem 4.8 is `q^(−a(n−a+1))` with the shift `[a]`, and a direct computation of the curl of the fork-compatible `(1, 1)` generator gives `q^(−1)·q^(1−N) = q^(−N)` in degree `−1`. The cochain degrees of §3.3, its first and third Checks, and Layers 5–7 need no change.

## C01 — The list of downstream consumers does not say that GlNLinkHomologyFunctoriality consumes §3.3

The bullet for GlNLinkHomologyFunctoriality under Downstream consumers (lines 913–921) lists §§2.1–2.3 and 3.1–3.2 of Layer 3 and below, but that roadmap's §4.3 (Simple resolutions) cites "EquivariantGlNLinkHomology §3.3" on its *Needs:* line for the comparison of the two normalizations. Adding §3.3 (the fork-compatible normalization and its conversion) to the bullet would make the list complete.

## C02 — The pull request's description does not mention the fork slides and the fork-compatible normalization

The description lists what the roadmap owns layer by layer but says nothing of §3.3, which this head adds and which a downstream roadmap already cites. One clause would do: "…and the fork slides with the fork-compatible normalization of crossing complexes and its conversion to the Reidemeister-invariant one".

## N01 — "From the second page on" in §6.2 is weaker than its sources

§6.2 (line 727) still says the spectral sequence "from the second page on is a link invariant"; Wu's Theorem 1.2 (*On the quantum filtration*) gives every page `E_k`, `k ≥ 1`, with `E_1` the undeformed homology, as the README's own indexing has it.

## N02 — "Exact in each input" in §1.5 has no stated meaning in an additive envelope

§1.5 (line 256) still asks that insertion be "additive and exact in each input"; `Mat(b)` is additive and not abelian. If "carries mapping cones to mapping cones" is meant, say so.

## N03 — Notation in §3.3

The merge is written `a + b → a + b` (line 459) and `1 + 1 → 2` (line 521); `(a, b) → a + b` is meant. The letter `m` is the displacement parameter (`s(a, b) = m·ab − min(a, b)`) and, in the comparison with Soergel bimodules, the number of strands of a cable (`mn`, `[−mn, 0]`); "so `m = 0` is their choice" reads ambiguously beside it.

## Questions for the author

- §5.2 for repeated roots: Rose–Wedrich prove their Theorem 65 and Proposition 68 over `ℂ`. The decomposition of §1.3 holds over every ring with unit gaps, but I could not check at that generality that the `λ`-colored part of the deformed foam category is the rank-`N_λ` foam category. By what route is that meant over a ring that is not a `ℚ`-algebra? (Carried over from the previous review; the text does not address it.)

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Previous C01: normalizations of `ℷ_N`, `s_P^{(m)}` | unknot; trefoils, `N = 2` | LL17: `γ(U)(t) = (n−1)(2t−1)` so `x^{n−1}` at `j = n−1`; Wu 1.17, 1.18 force `2`; README average `(1+3)/2 = 2` | repaired | none |
| Previous C02: Lewark–Lobb's subcomplex | any ring, `P = (x − α)f` | `fg ∈ (P)` iff `(x − α) ∣ g` (`f` monic); `f` of quantum degree `−2(N−1)`; LL15 Def. 2.3 is `f·C[1−n]` | repaired | none |
| Previous C03: shift for repeated roots | `a ≥ b`; simple roots; Hopf, `λ ≠ μ` | `Σ_λ max(0, b_λ − a_λ) = b − Σ_λ min(a_λ, b_λ)`; RW15 Remark 63 `k_min = |B∖A|`; Hopf `1 + 1 = 2 = 2·lk` | repaired | none |
| Previous C04: reversal | Wu Cor. 1.5 | README now "for coefficient systems over `ℂ`"; source: every `P` over `ℂ`, matrix factorizations | repaired | none |
| Previous C05: `aeval_eq_zero` | file | proved in place; docstring says auxiliary | repaired | none |
| Previous N01, N02 | lines 727, 256 | text unchanged | not repaired | N01, N02 |
| §2.2 crossing shifts (sampled; headline invariance) | positive curl, all `N`; unknot and Hopf, `N = 2` | README: `{−2i}_{i<N}` against `{−2l}_{l<N−1}` leaves `q^(2−2N)`; claimed `q^0`; Hopf `(0,−4),(0,−2),(2,0),(2,2)` against `(0,0),…,(2,6)` | false | R01 |
| §2.2 cochain degrees and vanishing | `(1,1)`, `N = 1`; `(2,2)`, `N = 2, 3` | ETW17 (3-2): rungs `a − b + k`, `k`, degree `k`; uprights `a + k`: `k = 2` gives `4 > 3` | holds | none |
| §3.3 cochain displacement (sampled) | fork slide `c = a = b = 1`, colors `λ; λ, μ` | thick `1 − 1 = 0`; thin `0 + 1 = 1`; `s + min` biadditive gives `m·ab − min`; fork-compatible both `−1` | holds | none |
| §3.3 quantum shifts (sampled) | `(1,1)` curl; `c = a = b = 1` | fork-compatible curl: `q^(−1)·q^(1−N) = q^(−N)`, degree `−1`; README `(−1, N − 2)`; QR14 `q^(−a(n−a+1))[a]` | false | R01 |
| §3.3 Soergel comparison | LMR+24 Defs 2.2.3, 2.2.7 | `F(σ⁻¹) = R⟨1⟩ → B_i` degrees `−1, 0`; `F(σ) = B_i → R⟨−1⟩` degrees `0, 1`; `X′_{m,n}` in `[−mn, 0]` | holds | N03 |
| §3.3 renumbering Check | Hopf, same root | fork-compatible degrees `−1, −1`: sign `(−1)^1 = −1`; §2.2 degrees `0, 0`: `+1` | holds | none |
| §1.1 universal ring (sampled) | `N = 0, 1, 2`; Krasner Thm 2 | `N = 2`: `x² − e₁x + e₂ ↦ x² − hx − t`; `circlePolynomial 0 = 1`; unknot ring `ℚ[a_i][x]/(xⁿ + ⋯)` | holds | none |
| §1.2 change of variable (sampled) | `N = 2`; `a = −p₁/N` | `e₁' = e₁ − 2a`, `e₂' = e₂ − ae₁ + a²`; coefficient `p₁ + Na = 0`; Wu Prop. 1.4 has `a ≠ 0` | holds | none |
| §1.3 split decompositions | `x³ − x` over `ℤ[1/2]`, `ℤ` | `e₀ = 1 − x²`, `e_{±1} = (x² ± x)/2`; over `ℤ` four idempotents (triples with `f(1) ≡ f(−1)` mod `2`) | holds | none |
| §1.4 rank two (sampled) | Frobenius identities | `(ε ⊗ id)Δ(x) = x`, `(ε ⊗ id)Δ(1) = 1`; Gram determinant `−1`; `(c⁻¹h, c⁻²t)` | holds | none |
| §2.1 colored diagrams (sampled) | supplier sections | KhovanovHomology §§1.6, 1.8, DiagrammaticCoherence §1.4, Foams §7.2 exist on main; `crossingSign`, `IsPlanar`, `Component` at the pin | holds | none |
| §2.3 unknot (sampled) | `a = 1`, `P = xᴺ` | degrees `N − 1, …, 1 − N`; ETW17 Def. 3.7 bigraded finite-rank module | holds | none |
| §2.4 Euler characteristic | Hopf, `N = 2` | `q⁴[2]² + q²(q⁻¹ − q)[2] = 1 + q² + q⁴ + q⁶`; requires `q^(N−1)Γ₀ − q^NΓ₁` | holds; contradicts §2.2 | R01 |
| §3.1 Reidemeister equivalences (sampled) | positive curl | `N` strands against `N − 1`; ETW17 Thm 3.5, Rems 3.6, 3.8; QR14 Prop. 4.11 (R2 and web move) | holds | R01 for the shift |
| §4.1 symmetries (sampled) | Wu Cor. 1.5; field | reversal over `ℂ` as in source; dual gives `(i, j) ↦ (−i, −j)` | holds | none |
| §4.2 reduced homology | unknot | `A{−(N−1)} ⊗_A R{N−1}` in degree `0`; rank `N` for connected sum with unknot | holds | none |
| §5.2 splitting (sampled) | `(1,1)` crossing | `1 − |A ∩ B| ∈ {0, 1}`; ETW17 Lemma 3.13 `|B∖A| = k`; RW15 Lemmas 60, 61, Thm 65, Prop. 68 as described | holds | question |
| §5.3 split deformation (sampled; headline) | Hopf `λ ≠ μ`; `N = 5` example; `ℤ`, `T ⊔ T` | summand `R` in degree `2`; RW15 Thm 1 sum over `b_{i,j}`, three summands; `Tor₁(ℤ/2, ℤ/2) = ℤ/2` | holds | none |
| §5.3 generalized Lee (headline) | Hopf, `N = 3`; `K²`, `N = 4` | `3` in degree `0`, `6` in degree `2`; `binom(4, 2) = 6`; Gornik Thm 2 ordered pairs give `2·lk` | holds | none |
| §5.4 Frobenius identities (sampled) | `N = 2` | `Δ(e_α) = (α − β)e_α ⊗ e_α` from `ε(e_α) = (α − β)⁻¹` | holds | none |
| §6.2 spectral sequence (sampled; headline) | `xᴺ − 1` | Lewark Prop. 2.5 `2N ∣ k`; Wu06 Thm 1.2 `E₁ = H_n`, every `E_k` invariant; Rasmussen Thm 2.1 | holds | N01 |
| §6.3 generic deformations (sampled) | LL15 | Thm 3.7 finitely many classes, one generic; Thm 3.10 `n − 1` classes, Gornik class not generic for `n > 2`; Def. 3.5 `(x − β)ⁿ − γ` | holds | none |
| §7.1 `j_r` (headline) | unknot; mirror | `j_r = 2r − N − 1`; dual reverses order; LL15 Prop. 2.13 printed `n − i` | holds given R01 repaired | R01 |
| §7.2 invariants (sampled) | unknot; trefoils | `s̃ = 0`, `2`; LL15 Def. 2.6 gives `−1` on the positive trefoil `= −½·2`; LL17 `ℷ = t` on the left trefoil | holds given R01 repaired | R01 |
| `map_circlePolynomial_specialization`, `circleAlgebraEval_bijective` | `N = 0`; zero ring; probes | `P = 1`, both sides `1`; `AdjoinRoot 1` and `Fin 0 → R` trivial; `rfl`, `simp`, `exact?`, `infer_instance` close neither | holds | none |

- Source locators checked against the text this round: ETW17 Convention 3.1, Defs 2.12, 2.13, 3.3 with (3-2), 3.7, Thm 3.5, Rems 3.6, 3.8, Lemma 3.13; QR14 (4.1)–(4.2), Thm 4.8 and its proof, Prop. 4.11, Thm 4.12; LMR+24 Defs 2.2.3, 2.2.7; RW15 Thm 1 and its examples, Remark 63, Lemmas 60, 61, Thm 65, Prop. 68; LL15 Thms 1.1, 1.2, 2.4, 3.7, 3.10, 3.11, Defs 2.3, 2.6, 3.1, 3.5, Props 2.13, 3.9; LL17 §§1.3, 2, Defs 2.1–2.3, Thm 1.3; Wu10 Thms 1.2, 1.17, 1.18, Prop. 1.4, Cor. 1.5, Def. 1.13; Wu06 Thms 1.1, 1.2; Kra08 Thm 2; Gor04 Thms 1, 2; Lew13 Props 2.3–2.5; Ras04 Thm 2.1.
- Library declarations: the eight elaborated signatures compared with the README by `#check @name`; none lost a binder. Supplier declarations named in the README were not reopened one by one this round; none is reported missing at the pin.
- Cross-roadmap citations resolved on main: Foams Conventions (shift, zip degree `ab`, circle `A{−c}`), §§0.7, 0.8, 2.1, 2.3, 2.6, 2.8, 2.10, 2.11, 4.1, 5.1, 6.1, 6.2, 7.1–7.3; KhovanovHomology §§1.6, 1.8, 3.6, 4.2, 4.3, 4.6, 6.3, 7.3; SpectralSequencesAndConvergence §§3.4, 5.1, 5.3; DiagrammaticCoherence §1.4; KLRAlgebras §0.2. Open heads read: GlNLinkHomologyFunctoriality (cites §3.3 in its §4.3), EquivariantKhovanovHomology, AnnularKhovanovHomology, KhovanovArcAlgebras, SkeinLasagnaModules.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only.
- Downstream use: universal bigraded invariance, 5 clauses: colored diagram → §2.1; crossing complexes → §2.2 (Foams §§4.1, 6.1); tangle complex → §§1.5, 2.3; Reidemeister equivalences of degree zero → §3.1; bigraded invariance under the first move → §2.2's shifts, which fail it (R01). Not statable at the pins (no foam 2-category), as the module docstring says.
- Downstream use: generalized Lee theorem, 6 clauses: diagram → `TauCeti.OrientedPDCode`, `TauCeti.PDCode.IsPlanar` (§2.1); split separable `(R, P)` → `IsSplitSeparable`, `specialization`; `KhR_N(D; φ)` → §2.3; colorings → `TauCeti.OrientedPDCode.Component` (§5.1); degree → §5.2; free basis → §5.3. Not statable at the pins.
- Downstream use: `j_r(K)` with mirror symmetry, 7 clauses: knot in `S³` → Conventions 7, KhovanovHomology §§4.6, 7.3; simple roots → Conventions 5; homology → §2.3; dimension `N` in degree `0` → §5.3; filtration → §6.1 on the quantum shifts of §2.2 (R01); invariance → §§3.2, 6.1; mirror → §4.1.

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantKhovanovHomology, AnnularKhovanovHomology (open), Foams, KhovanovHomology (main); TwoKacMoodyAlgebras, TensorProductAlgebrasAndKnotHomology and GeometricTopology only through the citations of them. Complexes over the foam disk categories, colored tangle complexes, Reidemeister equivalences, both normalizations of crossing complexes with their conversion, idempotent colorings, the quantum filtration and the Layer 7 invariants as knot invariants: this roadmap. Cobordism maps and concordance properties: GlNLinkHomologyFunctoriality, which uses the normalization of §2.2 and cites §3.3 without owning it. Lee's theorem on Khovanov's cube and Rasmussen's invariant: EquivariantKhovanovHomology. Foams, circle algebras, disk categories: Foams.

Source independence: 24 passages compared with 8 sources, none shared beyond forced formulas; largest share Ehrig–Tubbenhauer–Wedrich and Lewark–Lobb (2016), about a dozen distinct locators each of about 88 locator mentions; contents compared with both (ETW §§2–4; Lewark–Lobb §§1–3): independent, no layer maps onto a run of their sections.

Research link: Layers 5–7 state the deformation and filtration results of Gornik (2004), Lobb (2009), Wu (2009, 2011), Rose–Wedrich (2016) and Lewark–Lobb (2016, 2019), inputs to the sl(N) slice-genus bounds and slice-torus invariants; Layers 1–3 are the complexes of Ehrig–Tubbenhauer–Wedrich (2018). Rests on the sources, read at their locators.

## Not verifiable

- Lee 2005 (§5.3 Check): cited without a locator; not opened.
- Mackaay–Stošić–Vaz §7, Bar-Natan Lemma 4.2, Lobb Proposition 2.7, Robert–Wagner Theorem 3.30, Corollary 4.3 and Definition 4.5: texts fetched, locators not reopened in this round (the previous review read them and the passages are unchanged).
- The works cited only in the scope section (Khovanov–Rozansky 2008 I, II and the SO(2N) paper, Webster, Mackaay–Webster, Cautis, Cautis–Kamnitzer, Mazorchuk–Stroppel, Sussan, Bodish–Elias–Rose, Mackaay–Vaz, Wu's colored and equivariant colored homologies): outside the sample; not opened.
- TwoKacMoodyAlgebras §5.3 and TensorProductAlgebrasAndKnotHomology §9.3, named as consumers: their files were not available to this review, so the cited sections were not opened and ownership against those two was not checked.
- The decomposition of the term with two merge–split webs in the second Check of §3.3 (square switch and Serre relation): not recomputed web by web; only its bidegrees were checked.

## Source issues

- **Misprint** in Ehrig–Tubbenhauer–Wedrich, *Functoriality of colored link homologies* (arXiv:1703.06691v2) at Definition 3.3, display (3-2), p. 19: the source says the term `k` of the positive crossing carries the shift `q^(k−x)` with `x = b(N−b)`; it should be `q^(k+x)` for the invariance under the first Reidemeister move claimed in Remark 3.8, given Definitions 2.12–2.13; affects a stated result.
- **Misprint** in Lewark–Lobb, *New quantum obstructions to sliceness* (arXiv:1501.07138v2) at Proposition 2.13, p. 15: the source says the mirror's i-th degree is minus the degree with index n − i; it should be index n + 1 − i; affects nothing.
- **Error** in Lewark–Lobb, *New quantum obstructions to sliceness* (arXiv:1501.07138v2) at Theorem 3.11, p. 23: the source says that for every link the deformed homology is a sum over roots of the undeformed homology of the whole link; it should be a sum over assignments of roots to components, or be stated for knots; affects nothing.

## For the human reviewers

- none

<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44722#issuecomment-8042743480 -->
Review (claude) of 9d206e4

Verdict: needs_changes

**Source independence:** 22 passages compared with 14 sources (BDT20, Spa25, Ruh22, EM10, EG02, DWZ08, FR25, AGKRRV, AG15, DG16, LNY24, Ber17, Ber21, Bei16), none shared beyond what the mathematics forces (the clauses of Ruh22, Definitions 1.1, 1.6 and 1.8; eight words and a formula defining the restricted local system prestack in AGKRRV, §1.4.2, which the filed entry also has; about six words on the `𝔪`-adic topology in DWZ08 before (2.3)); largest share DWZ08, 52 of 274 source citations; contents compared with DWZ08: independent (only Layer 5 draws on it, §5.9 stands before §5.10 against the source's order, §§5.11–5.12 are not in it, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is forced by the *Needs:* lines).

**Research link:** the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025), Raskin and Yang (2024) and Færgeman and Raskin (2025) state their main theorems; rests on the filed text and on the sources read.

**Scope:** mainstream mathematics — headline theorems are in Lusztig, CRM Monograph Series 18 (AMS, 2003), Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008) and Brown–Wemyss, Forum Math. Pi 13 (2025); venues as the manifest's DOIs and the arXiv headers of the texts read give them, not opened at the publishers.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The fibre functor of `QLisse(X)` in §6.1 is called conservative for every scheme of finite type, and it is not when `X` is disconnected

   The last bullet of §6.1 (line 1416) says that "the `*`-fibre at a point is a conservative t-exact symmetric monoidal functor to `Vect_e` (AGKRRV, §1.2.8)", under the section's standing hypothesis "schemes `X` of finite type over `k`". A reader who uses the bullet as stated has a fibre functor that detects zero objects on any `X`; §7.5 builds the tautological bundles `V_x` on it, and a consumer treating `QLisse(X)` as a Tannakian category with this fibre functor needs the conservativity.

   For `X = Spec k ⊔ Spec k` one has `QLisse(X) = Vect_e × Vect_e`, and the `*`-fibre at the first point sends the nonzero object `(0, e)` to `0`. The source does not claim otherwise: its Section 1 opens with the standing assumption that `X` is a connected scheme (AGKRRV line 1077), and §1.2.8 is stated under it. §7.5 of the README does assume `X` connected, so only the bullet of §6.1 is at fault.

   The smallest change: write "for `X` connected and `x ∈ X(k)`, the `*`-fibre at `x` is a conservative t-exact symmetric monoidal functor to `Vect_e`". Tested: the two-point scheme is excluded; for `X = pt` the functor is the identity of `Vect_e`; on a connected `X` a lisse object with one zero fibre has rank zero, and the bullet agrees with its use in §7.5.

**Summary.** The second round's two findings and all eight of its smaller remarks are repaired, and the repaired passages survive the adversarial pass: the Betti and de Rham contexts of §6.1 now rest on supplier sections that state what is used, and the convolution target of §6.5 carries the Levi hypothesis its route needs. One finding remains, in §6.1: the bullet on the fibre functor of `QLisse(X)` calls it conservative for every scheme of finite type, which fails on a disconnected one; the source assumes `X` connected, and one clause repairs it. There are three small corrections and four format notes, none blocking; `Suggested.lean` elaborates with `sorry` as its only warning and none of its four theorems is padding.

## Repairs of the second round

| second-round remark | status | repaired passage |
|---|---|---|
| F01 (P2), Betti and holonomic categories uncited | repaired | §6.1: "whose homotopy category is the category `D^b_c(X, ℂ)` of algebraically constructible complexes of MixedHodgeModulesAndIrregularHodgeTheory §1.2; for any `e` it is the same construction with coefficients in `e`" and "holonomic in the sense of SpringerResolutionAndCharacteristicCycles §9.4 … `f^† = Lf^*[dim X − dim Y]` and the direct image `f_+` of SpringerResolutionAndCharacteristicCycles §9.1". The three supplier sections were opened on main and state this (table below); the *Needs:* line, the Dependencies paragraph, the scope list and the three contracts name them. |
| F02 (P2), convolution target wider than its route | repaired | §6.5: "when `K` has a **Levi decomposition** `K = K_r ⋉ K_u`, with `K_r` a reductive group and `K_u` a normal pro-unipotent group subscheme (Ber17, §4.2), that these functors make `D(H/K)^K` a monoidal DG category acting on `C^K`"; `G` is introduced as an affine algebraic group, and `G[[t]] = L ⋉ K_u` for connected `G` through ReductiveGroups §6A.4. Ber17, §4.2 and Theorem 4.2.4 (Ber17 lines 1285, 1313) read as cited. |
| C01, two facts attributed to FR25, §2.2.1 | repaired | §6.1 argues the independence of the embedding through Kashiwara's equivalence; §6.2 states the reducedness fact with its reason. The cofinality step is correct: `S ↦ S_red` is a right adjoint, hence final, and the diagram is unchanged by composing with it because `!`-pullback along `S_red → S` is an equivalence. See C01 below for what the new sentence of §6.1 leaves out. |
| C02, "which this roadmap adds" in six *Needs:* places | repaired as far as a package can | The six places read "RepresentationTheory/QuiverRepresentations Layer 0 (its section on the completed path algebra)"; the id form is used in prose, scope and contracts. See N01. |
| C03, status "cited" in the route of §6.5 | repaired | "(cited: Ber17, Theorem 4.2.4)", "(cited: Ber21, §2.5.4)". |
| C04, Hecke-action locators of §7.1 | repaired | "(AG15, §12.7; Ber21, §§1.3.1 and 5.2.1; FR25, §2.6.2)"; FR25, §2.6.2 (FR25 line 781) is the application to `D(Bun_G)`. |
| C05, faithful actions in §4.2 | repaired | "except that the cited PBW theorem is stated for faithful actions, `W ⊂ GL(𝔥)` (EM10, §2.5; …)"; EM10, §2.5 (EM10 line 318) takes a finite subgroup of `GL(𝔥)`. |
| C06, `σ_J` and Ruh22, Theorem 1.3 | repaired | "(cited: Ruh22, Theorem 1.3, which states that such a bijection exists). It is the one given by the tensor factorization of RepresentationTheory/InductionRestriction §7.5". |
| N01, `version_note` fields | repaired | Each note now says which version's numbering the README cites. |
| N02, TypeAHeckeAlgebras §§1.1 and 1.4 | repaired | "the type-`A` Hecke algebra `H_n(q)` of TypeAHeckeAlgebras §1.1, whose canonical trace is in its §1.4"; both headings and the trace were read on main. |

## C01 — §6.1 defines `D(X)` for a general `X` through a closed embedding into a smooth variety, which not every scheme of finite type has

"For general `X`, `D(X)` and `Shv(X)_constr` are the corresponding categories of a smooth variety `V` into which `X` embeds as a closed subscheme" gives nothing when no such `V` exists. The affine line with a doubled origin is of finite type and is a closed subscheme of no separated variety, and SpringerResolutionAndCharacteristicCycles §8.1 works on smooth separated schemes. Nothing stated becomes false, since §6.2 defines the category of any prestack as a limit over affine schemes, where an embedding exists. Say "for `X` affine, or admitting such an embedding", and that for an arbitrary `X` the category is the limit of §6.2 over its affine open subschemes.

## C02 — §6.4 cites LNY24, §1.3.2, for a normalizing shift that the passage does not mention

The sentence "the normalizations of the sources add a shift by an integer depending only on `(G, P)`, fixed by each user (Li, Nadler and Yun, …, §1.3.2, for the Betti context; …)" points to a paragraph (LNY24 lines 216–222) that only says that the transition functors between the categories of sheaves on the adjoint quotients `L_J/L_J` are given by parabolic induction; the functor itself appears as `Ind_{L⊂P}^G` in LNY24, §5.1 (LNY24 line 3102), with a reference elsewhere for its construction. Neither place states a shift. Cite LNY24, §§1.3.2 and 5.1, for the use of the functor in the Betti context, and let the remark on shifts stand as the roadmap's own convention, as the filed entry has it.

## C03 — §6.1 places the shift `[n]` on the lisse heart in all three contexts, where AGKRRV, §1.2.3, has it only in the de Rham one

"For `X` smooth of dimension `n`, `Lisse(X)^♥[n]` is the category of local systems: topological local systems of finite rank, `ℓ`-adic local systems, or `O`-coherent D-modules (AGKRRV, §1.2.3)". With the heart taken for the usual t-structure, as §6.1 defines it, AGKRRV, §1.2.3 (AGKRRV lines 1154–1160), says that `Lisse(X)^♥` itself is the category of topological, respectively `ℓ`-adic, local systems, and that in the de Rham context `Lisse(X)^♥[n]` is that of `O`-coherent D-modules; in every context `Lisse(X)^♥[n]` is the category of lisse perverse sheaves (§1.2.4). As written, the Betti and étale objects are the local systems shifted by `n`. Split the sentence accordingly.

## N01 — When the unit `0.2` stands in RepresentationTheory/QuiverRepresentations, the six "Layer 0 (its section on the completed path algebra)" citations of Layer 5 become `RepresentationTheory/QuiverRepresentations §0.2`.

## N02 — The unit added to RepresentationTheory/QuiverRepresentations cites Derksen–Weyman–Zelevinsky by a full inline reference, while that roadmap cites by key with an entry under its References; at the port, give the source an entry there and cite it in that roadmap's form.

## N03 — §3.7 gives the title of Ruh25 as *The Alperin–McKay conjecture for the prime 2* and the References as *The Alperin–McKay and Brauer's height zero conjecture for the prime 2*; use one.

## N04 — The opening of Layer 6 refers to Conventions item 7 for the coefficient field `e`, which that item does not mention; §6.1 is where `e` is fixed.

## Questions for the author

- §1.6, product of families: is there a locator in Lus84, §4.2? That text is recorded as uncertified and could not be read; the route given in the README is self-contained.
- §5.7, uniqueness of the reduced summand with loops: the route says the proofs of DWZ08, Propositions 4.9 and 4.10 with Lemmas 4.11 and 4.12, "are checked without condition (4.1)". I did not redo that check line by line; is there a written account of it?

## Verified sound

**Elaboration.** `lake env lean` on `packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/Suggested.lean`, run from the content repository: four warnings "declaration uses `sorry`" (lines 79, 182, 201, 222) and nothing else. No `set_option`, no sorried data, no `lemma`; six `TauCeti.*` imports, all present at the pin; 237 lines. `#check @name` for the 12 declarations on a scratch copy: every binder the README statements need is present (`[Finite V]`, `[∀ i j, Finite (A i j)]`, `[DecidableEq W]`, `(2 : k) ≠ 0 ∨ ∀ i, IsEmpty (A i i)`, `coeff 0 = 0`, `coeff 1` a sum of commutators, respectively `= 0` in the corank theorem). Nothing in the file changed since the second round.

**One-tactic probe, all four theorems.** Each `sorry` replaced by `first | rfl | simp | infer_instance | (intros; trivial) | decide | exact?` on a scratch copy: all four fail (two "`exact?` could not close the goal", two "unsolved goals"). No padding. The eight definitions and instances have real bodies and each is used by a theorem.

**Headline theorems** (from the Summary). (1) `τ(T_x T_y) = δ_{xy,1}` for every Coxeter system, ring and parameter: stated (`heckeCanonicalTrace_Tw_mul_Tw`); the generic degrees with their values at `1`, `sgn` and `v = 1`: named in the module docstring as not statable (no split semisimplicity of `CoxeterMatrix.HeckeAlgebra` over `ℂ(v)` and no deformation `E ↦ E_v` at the pins; no declaration of that kind was found under the pinned Hecke-algebra files). (2) Splitting, existence and uniqueness: stated. (3) Corank: the loop count is stated; the `𝔪/𝔪²` clause is named as not statable, and the reason holds at the pin (`TauCeti/RingTheory/GradedAlgebra/Completion.lean` defines `gradedCompletion` as a subalgebra of `PowerSeries` and carries no topology). The 12 backticked names the README gives as this roadmap's own are all declared.

**Adversarial table** (the sampled targets, the headlines, the repaired passages, the target of R01).

| statement | instances | values computed | result |
|---|---|---|---|
| §1.2 trace (headline) | `A₁`; coordinate on `T_s` | `τ(T_s²) = τ(cT_s + 1) = 1`; wrong coordinate has form `(0 1; 1 c)` | holds; wrong model excluded |
| §1.3 generic degree (headline) | `S₃`; `B₂`; sign | `P/D = (1+t)(1+t+t²)/(t(1+t)) = t⁻¹+1+t`; `1 + 2·t(t+1)²/2 + 2·t(t²+1)/2 + t⁴ = 1+2t+2t²+2t³+t⁴ = (1+t)(1+t+t²+t³)`; `Σ_w t^{−ℓ(w)} = t^{−N}P_W(t)` | holds |
| §1.7 dual families | `B₂`; `S₃` | `ε′ ⊗ sgn = ε″`, `ρ ⊗ sgn ≅ ρ`; `a(ρ) = 1`, `N − 1 = 3`; `(2,1)′ = (2,1)` | holds; BDT20, §1.3 (BDT20 lines 201–205) |
| §2.3 Jordan decomposition | `SL₂(q)`, `s` of order 2 in a split torus; a torus with `σ`; composition of duals | `ε_Gε_{C°(s)} = (−1)(−1)`, `⟨χ, R⟩ = 1 = ⟨J(χ), 1 + sgn⟩`; degree `(q²−1)/(2(q−1)) = (q+1)/2`; `θ_χ∘σ = θ_{χ∘σ} ↔ s_{σ*δ(χ)} = σ*(s)`, so `χ∘σ⁻¹ ∈ E([σ*⁻¹(s)])`; `δ(χ∘σ∘τ) = τ*σ*δ(χ)`, an antihomomorphism as in Spa25, (2.3) | formula and both equivariance clauses agree with Spa25, Theorem B and Proposition 3.11, under the left action `σ.χ = χ^{σ⁻¹}` of Spa25, §2.1 |
| §3.3 `≥_b` | `ℓ ∤ |A|`; `(S₃, S₃, 1)`, `(S₃, S₃, sgn)`, `ℓ = 5` | `D = 1`, `C_A(1) = A ≤ H`, blocks are singletons so `χ′ = χ`; `Z(S₃) = 1` gives `≥_c` | `≥_b` strictly finer; Ruh22, Definition 1.6 |
| §3.5 centralizer clause | `(x, γ)` centralizing `X` | `xγ(y)x⁻¹ = y` for all `y`, so `γ = inn(x⁻¹)`, which fixes `S` iff `x ∈ N_X(S) ≤ N` | `C_{X⋊Γ_χ}(X) ≤ N ⋊ Γ_χ` holds |
| §3.6 iAM-bijection | `A₅`, `ℓ = 2`, `M = A₄`; `D ≤ Z(G)`; `SL₂(5)`, `ℓ = 5` | `Irr₀`: `1, 3, 3, 5` against `1, 1, 1, 3`; `N_G(D) = G`, no proper `M`; degrees `1,2,2,3,3,4,4,6` against `1,1,1,1,2,2,2,2` (`4 + 16 = 20`), four on each side nontrivial on `{±1}` | holds; Ruh22, Remark 1.7 and Definition 1.8 |
| §4.1 roots and coroots | `ℤ/2`; `ℤ/3` by `ζ`; `s` on `α^∨` | `s(y) = y − ½·2·1·2y = −y`; `λ_s = ζ⁻¹`, `λ_{s²} = ζ`; `α^∨ − (1 − λ⁻¹)α^∨ = λ⁻¹α^∨`; contragredient eigenvalue on `α_s` is `λ_s` | holds; EM10, §2.5 (EM10 lines 318–321) |
| §4.2 (C05) | `S₂` on `ℂ²`; `ℤ/2 × ℤ/2` on `ℂ` by `(−1)^{a+b}` | `[y₁, x₁] = t − cs`, `[y₁, x₂] = cs`; two reflections `(1,0)`, `(0,1)`, kernel `⟨(1,1)⟩` | definition sound for a non-faithful action; PBW cited only for faithful ones |
| §5.7 splitting (headline) | route step with `W = x² + xw`, `w = xy + y²`; `xy + x²y`; `±x²` over `ℝ`; no arrows | `w′ = −wy/2`, `φ(W) ∼ x² − xwy/2 − w²/4 + w²y/4`; inverse series `x − x² + 2x³ − …`; degree-two part `c²x²`; `W = 0`, both summands empty | holds; both terms of `S_{1,l}` needed |
| §5.8 Check 2 | 3-cycle `[ba] a* b*` mutated at `1` | new arrow `c = [[ba]a*] : 2 → 3`, potential `c(b* + a**[ba]*)`, reduced part `a** : 1 → 2`, `[ba]* : 3 → 1`, `W = 0` | linear `A₃` |
| §5.9 nondegenerate | Kronecker; 3-cycle with `W = 0` | sinks and sources only; premutation `[ba]a*b*` has no quadratic term, 2-cycle stays | holds; DWZ08, Definition 7.2 (DWZ08 lines 1421–1425) |
| §5.11 Hessian corank | `x²` in characteristic 2; `xy`; `x² + y³` | `H = (0)`, corank `1`; `H = (0 1; 1 0)`, rank `2`; `diag(2, 0)`, corank `1` | holds; agrees with the Conventions of RightEquivalenceOfFormalPowerSeries (`H(f) = ((∂ᵢ∂ⱼf)(0))`, `corank = n − rank`) |
| §5.12 corank (headline) | `x² + y³`; `x²y`; `xy + yx`; `d = 0`; a sum `T ⊕ Rd` | ranks `1, 0`; `C + Cᵀ = (0 2; 2 0)`, rank `2` or `0`; `0 = 0 − 0`; `∂(T + Rd)^{(2)}` spans the arrows of `T`, so `rank = |B|` and `|C| = d − |B|`; `Jac(x² + y³) = k[y]/(y²)` | holds in every characteristic |
| §6.1 Betti and de Rham (F01) | `pt`; `𝔸¹` with `O`, `δ_0`, `D`; `i : pt → 𝔸¹` | `dim Ch = 1, 1, 2`; `Li^*δ_0 = k[1]`, `i^†δ_0 = k` | `D_{𝔸¹}` excluded; `f^†` matches `f^!` |
| §6.1 fibre functor (R01) | `X = pt ⊔ pt`; `X = pt` | `(0, e) ↦ 0`; identity | false without connectedness |
| §6.2 sheaves on prestacks | `S = Spec k[ε]/ε²`; adjunction; `B𝔾_m`; `G[[t]]` on a point | `D(S) = D(pt)`; `Hom(T, S) = Hom(T, S_red)` for reduced `T`, right adjoints are final; `H^*(B𝔾_m) = e[c]`; kernel of `G[[t]] → G` pro-unipotent | holds; FR25, §§2.2.1–2.2.3, AG15, §12.2.1 |
| §6.3 singular support | `ℙ¹`, zero section; `pt/G`; `D/D(x∂ − ½)` | `End(e_{ℙ¹}) = e[η]/η²`, `IndLisse ≠ QLisse`; `T(pt/G) = 𝔤[1]`, `H⁰ Sym = O`; symbol `xξ`, zero set the zero section and `T*_0` | holds; AGKRRV, §§E.5.4, E.5.5, E.2.6, F.6.1, F.6.3, H.1.2 |
| §6.4 parabolic induction | `P = G`; `GL₂`, `B` | identity; fibres of `G̃_B → G`: 2 points, 1 point, `ℙ¹` | holds |
| §6.5 Levi hypothesis (F02) | `GL₂`; `𝔾_a`; `B ⊂ GL₂`; finite `G`; `K = 1` | `G ⋉ G_1`; `L = 1`, `K_u = 𝔾_a[[t]]`; `T ⋉ (U ⋉ B_1)`; `G((t)) = G`; `D(H)` acts on `C` | covered cases have Levi decompositions |
| §7.2 constant term | `P = G`; `GL₂`, `B` | identities; `p` schematic, not proper, `q` smooth | holds; DG16, §§0.2.3, 0.3.1, 0.4.1, Remark 0.2.9 |
| §7.3 cuspidal | torus; adjunction | no proper parabolic; `Hom(Eis_!F′, F) = Hom(F′, CT_*F)` | the two descriptions agree; DG16, §§1.4.1–1.4.2 |
| §7.5 restricted local systems | `H = 1`; `X = pt` | one symmetric monoidal functor from `Vect`; `QLisse(pt) = Vect`, `pt/H` | holds; AGKRRV, §1.4.2, Example 1.4.3 |
| §7.7 Whittaker coefficient | torus; `PGL₂` | `Bun_N^Ω = pt`; `h¹(Ω) = 1`, `h⁰(Ω) = g`, dimension `1 − g`, shift `g − 1`; `⟨α_i, ρ̌⟩ = 1` gives `α_i(ρ̌(Ω)) = Ω` | holds; FR25, §§5.1.1–5.1.3, 5.2.1, 2.7.1 |
| §7.8 `IndCoh` and singular support | `pt ×_{𝔸¹} pt`; countable disjoint union of points | `Ext^*(e, e) = e[u]`, support `𝔸¹`; `Hom(c, ⊕δ_n) = ∏ e ≠ ⊕ e` | holds |
| §7.10 Check | `d + tω`, genus `≥ 1` | `(t − t′)ω = d log f` forces `f` constant, `t = t′` | holds |
| unit `0.2` of RepresentationTheory/QuiverRepresentations | `x ↦ 1 + x` on `k[[x]]`; corner argument; acyclic quiver | `1 − x` is a unit with image `−x`, not a unit; `f − λe_i` a unit of the corner with image in `𝔪′`; finitely many paths | holds |

**Sources at their locators (the seeded sample).** §1.7: BDT20, §1.3. §2.3: Spa25, §§2.1, 2.2, (2.1), §2.4 with (2.3), §2.6 with (2.6)–(2.10), Theorem B, Definition 3.10, Proposition 3.11; Gec17, Theorem 5.10 (located). §3.3: Ruh22, Definitions 1.1, 1.2, 1.6. §3.6: Ruh22, Remark 1.7, Definitions 1.8, 1.9, 1.11. §4.1: EM10, §§2.2, 2.4, 2.5, Proposition 3.2; EG02, (1.15) and §4. §5.9: DWZ08, Definition 7.2, (5.1), Proposition 2.4. §5.11: no source; the open roadmap it names was read. §6.2: FR25, §§2.2.1–2.2.3; AG15, §12.2.1. §6.3: AGKRRV, §§1.2.4, 1.2.9, E.5.1, E.5.4–E.5.6, E.2.6, F.6.1, F.6.3, F.8.1, H.1.2; Bei16, §§1.2–1.3 (located); FR25, §2.2.4. §6.4: LNY24, §§1.3.2 and 5.1 (C02). §7.2: DG16, §§0.2.3, 0.3.1, 0.4.1, Remark 0.2.9, Theorem 0.3.4. §7.3: DG16, §§1.4.1–1.4.2; FR25, Remark 1.2.7.1. §7.5: AGKRRV, §1.4.2, Example 1.4.3, Main Theorem 1.4.5, §§4.1.1, 4.1.3, Lemma 4.1.4, Example 4.1.5, Proposition 4.1.8, §8.4.9. §7.7: FR25, §§1.2.4, 2.7.1, 5.1.1–5.1.3, 5.2.1, 10.2.4; FGV01, §§4.1.1–4.1.2 (located). §7.8: AG15, §1.5.4, §8.1.5, (8.3), §8.2.2, (8.4), Definitions 4.1.4, 4.1.5, Lemma 4.1.7, Theorem 4.2.6, Corollary 4.3.3, Corollary 8.2.8, §8.2.11, Corollary 8.2.12, Remark 8.2.13, §8.3.1, §§9.1.1, 9.2.1, Corollaries 9.2.7, 9.2.8, Proposition 10.6.6, §11.1.6. The repaired passages: Ber17, §4.2 and Theorem 4.2.4; Ber21, Remark 2.5.3 and §2.5.4; FR25, §2.6.2; EM10, §2.5; Ruh22, Theorem 1.3 and Lemma 1.4; the unit `0.2`: DWZ08, Definition 2.2, (2.2), (2.3), Proposition 2.4. All agree with the text except as R01, C02 and C03 say. No author flagged a locator as unverified.

**Library declarations at the pin.** Opened again: `CoxeterMatrix.HeckeAlgebra.lift`, `.T_mul_self`, `.Tw_mul_Tw`, `.T_sub_algebraMap_mul_T_add_algebraMap_eq_zero` (`TauCeti/GroupTheory/Coxeter/Hecke/Basic.lean`), `.basisTw` (`Hecke/Basis.lean`), `TauCeti.poincarePolynomial`, `TauCeti.eval_one_poincarePolynomial` (`Coxeter/Poincare.lean`), `CoxeterSystem.parabolic` (`Coxeter/Parabolic/Basic.lean`), `TauCeti.TypeAHeckeAlgebra.canonicalTrace_Tw_mul_Tw` (`Algebra/TypeAHeckeAlgebra/CanonicalTrace.lean`), `TauCeti.irreducibleCharacters` (`CharacterTable/Table.lean`), `TauCeti.ClassFunction.characterPairing` (`CharacterTable/Pairing.lean`), `TauCeti.IsProjectiveRep` (`ProjectiveRepresentation/Basic.lean`), `TauCeti.IsProjectiveInertiaExtension` (`Induction/Clifford/Obstruction/Basic.lean`), `.tensorRep` (`Clifford/TensorFactorization.lean`), `Representation.finrank_dvd_card` (`CharacterTable/Degree/Basic.lean`), `TauCeti.gelfandGraev` (`CharacterTable/GLn/GelfandGraev.lean`), `TauCeti.pathAlgebra`, `.vertexIdempotent` (`Quiver/PathAlgebra/Basic.lean`), `.grade`, `.gradeBy_const_one` (`PathAlgebra/Grading.lean`), `.mapAlgHom`, `.mapAlgHom_mem_gradeBy` (`PathAlgebra/Map.lean`), `.cyclicDerivative`, `.cyclicDerivative_mul_comm`, `.cyclicDerivativeCyclicQuotient`, the cyclic identity (`PathAlgebra/Cyclic/Derivative.lean`), `TauCeti.pathSpan` (`Quiver/Radical.lean`), `TauCeti.commutatorSubmodule`, `TauCeti.cyclicQuotient`, `TauCeti.cyclicQuotientEquivOfComm` (`Algebra/Algebra/CyclicQuotient.lean`), `TauCeti.gradedCompletion`, `TauCeti.mem_gradedCompletion_iff`, `TauCeti.toGradedCompletion` (`RingTheory/GradedAlgebra/Completion.lean`), `TauCeti.ginzburgThreeDifferential` (`Algebra/Homology/Ginzburg/ThreeDimensional.lean`), `TauCeti.IceQuiver.mutation` (`Algebra/Cluster/IceQuiver/Mutation.lean`); Mathlib `CoxeterSystem.lengthParity`, `LinearMap.BilinForm.dualBasis`, `LinearMap.BilinForm.exists_orthogonal_basis` (it asks `Invertible (2 : K)`), `Representation.ind`, `RootPairing.pairing_same`, `SkewMonoidAlgebra`, `Matrix.rank`. All exist. No canonical trace of `CoxeterMatrix.HeckeAlgebra` exists at the pin (only the type-`A` one), so the Lean headline of §1.2 restates nothing.

**Supplier citations.** Every cited section was resolved against the roadmap repository's main as it is now, the heading read; DonaldsonThomasTheoryDictionary and QuasicoherentSheavesOnPrestacks at the heads of the open pull requests that add them, both earlier in the merge order. For the sections the last repair changed, the body was read as well.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | SpringerResolutionAndCharacteristicCycles §11.3; TypeAHeckeAlgebras §§1.1, 1.4 (prose) | yes | yes | §11.3 constructs the equal-parameter Hecke algebra with `(T_s−v)(T_s+v⁻¹)=0` in its body; TypeAHeckeAlgebras §1.4 holds `canonicalTrace` |
| §2.1 | ReductiveGroups Layers 7, 7a, §7a.5; ReductiveGroupsPartII §RG2.5.1; DeligneLusztigTheory §1.2 | yes | yes | |
| §2.2 | DeligneLusztigTheory §§1.2, 1.8 | yes | yes | |
| §2.2 | InductionRestriction Layer 5 | yes | yes | the roadmap is RepresentationTheory/InductionRestriction |
| §2.3 | DeligneLusztigTheory §§1.2, 1.7 | yes | yes | |
| §2.4 | ReductiveGroups Layers 4, 7, 7b; NilpotentOrbits §§2.1, 2.2 | yes | yes | |
| §2.5 | ReductiveGroups Layer 4 | yes | yes | |
| §2.6 | ReductiveGroups §7i.1 | yes | yes | |
| §2.6 | InductionRestriction Layer 2 | yes | yes | the roadmap is RepresentationTheory/InductionRestriction |
| §2.6 | FiniteReductiveGroups §2.1 | yes | yes | the roadmap is RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups |
| §3.1 | InductionRestriction §§7.2, 7.5 | yes | yes | the roadmap is RepresentationTheory/InductionRestriction |
| §3.2 | InductionRestriction §7.5 | yes | yes | the roadmap is RepresentationTheory/InductionRestriction; tensor factorization, used for `σ_J` (C06 of the second round) |
| §3.3 | ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | the roadmap is RepresentationTheory/ModularCharactersAndBlocks |
| §3.4 | ModularCharactersAndBlocksPartII §§6.3, 6.4 | yes | yes | |
| §3.5 | ModularCharactersAndBlocksPartII §1.1 and Layer 1 | yes | yes | |
| §3.6 | ModularCharactersAndBlocksPartII §§1.1, 6.3, 6.4, 9.2 | yes | yes | |
| §3.6 | ModularCharactersAndBlocks §§4.2, 6.2, 7.1 | yes | yes | the roadmap is RepresentationTheory/ModularCharactersAndBlocks |
| §3.7 | FiniteGroupInvariants §1.5; ModularCharactersAndBlocksPartII §§6.3, 6.4, 9.2 | yes | yes | |
| §4.1 | ReflectionInvariantTheory Layer 2 | yes | yes | |
| §4.2 | McKaySkewGroup §§3.1, 3.2; ReflectionInvariantTheory Layers 2 and 3 | yes | yes | McKaySkewGroup states no Cherednik algebra |
| §5.1 | QuiverRepresentations Layer 0 (the unit `0.2` this package adds) | the unit is in the package's `additions/` | yes | the roadmap is RepresentationTheory/QuiverRepresentations; N01; `0.2` is free in that layer on main |
| §5.3 | QuiverRepresentations Layer 0 (the unit `0.2` this package adds) | the unit is in the package's `additions/` | yes | the roadmap is RepresentationTheory/QuiverRepresentations; N01; `0.2` is free in that layer on main |
| §5.4 | QuiverRepresentations Layer 0 (the unit `0.2` this package adds) | the unit is in the package's `additions/` | yes | the roadmap is RepresentationTheory/QuiverRepresentations; N01; `0.2` is free in that layer on main |
| §5.6 | QuiverRepresentations Layer 0 (the unit `0.2` this package adds) | the unit is in the package's `additions/` | yes | the roadmap is RepresentationTheory/QuiverRepresentations; N01; `0.2` is free in that layer on main |
| §5.7 | QuiverRepresentations Layer 0 (the unit `0.2` this package adds) | the unit is in the package's `additions/` | yes | the roadmap is RepresentationTheory/QuiverRepresentations; N01; `0.2` is free in that layer on main |
| §5.2 | ZigzagPreprojective §6.1 | yes | yes | |
| §5.3 | DonaldsonThomasTheoryDictionary §4.2 | yes (open head) | yes | the Jacobi algebra `kQ/(∂_a W)` is in that section's body |
| §5.8 | ClusterAlgebras §1.1 | yes | yes | |
| §6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.1, 9.2, 9.4; MixedHodgeModulesAndIrregularHodgeTheory §1.2; EnhancedDerivedSheaves §0.1, E5:presentability.1; GlobalShtukasAndFunctionFieldLanglands §1.4; EtaleDualityAndPerverseSheaves Layer 2 | yes | yes | §9.1: `f† = Lf*[dim Y − dim Y′]` and `f_+` for smooth separated schemes; §9.4: holonomic means `dim Ch(M) ≤ n`; §1.2: `D^b_c(X, Λ)`, `Λ ∈ {ℚ, ℂ}`, separated `X`, six operations; §0.1: enhanced derived category of module sheaves on a site |
| §6.2 | QuasicoherentSheavesOnPrestacks §2.1 and Layer 7 (open head); SchemeAndStackFoundations §§1.19, 1.21; EnhancedDerivedSheaves E3.1, E5:presentability.2; GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | |
| §6.3 | SpringerResolutionAndCharacteristicCycles §8.5; EtaleCohomologyFoundations §F.2.3; SchemeAndStackFoundations §§1.19, 1.22 | yes | yes | |
| §6.4 | ReductiveGroups Layers 7, 7b; SchemeAndStackFoundations §1.21; SpringerResolutionAndCharacteristicCycles §2.1; GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | |
| §6.5 | MixedHodgeModulesAndIrregularHodgeTheory §2.3; FormalConnectionsOpers §§3.1, 3A.5; GlobalShtukasAndFunctionFieldLanglands §1.7; GeometricRepresentationCategories §1.1; ReductiveGroups §6A.4 | yes | yes | §6A.4: a Levi complement `L`, connected and reductive, with `U ⋊ L ≅ G`, for smooth connected affine `G` in characteristic zero |
| §7.1 | FormalConnectionsOpers §§3.1, 3A.5; GlobalShtukasAndFunctionFieldLanglands §§1.1, 1.7; KloostermanSheavesAndBesselIsocrystals §1.3; GeometricSatakeAndFusion §2.4; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| §7.2 | ReductiveGroups Layer 7b; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| §7.3 | GlobalShtukasAndFunctionFieldLanglands Layer 0; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| §7.4 | NilpotentOrbits Layer 1; EndoscopicTransferAndUnitaryTraceComparison §3.1; GlobalShtukasAndFunctionFieldLanglands §0.1 | yes | yes | |
| §7.5 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2 (open head); EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |
| §7.6 | QuasicoherentSheavesOnPrestacks §2.2; EnhancedDerivedSheaves E5:presentability.2; AutomorphicGaloisRepresentationsPartII AG2.6.13 | yes | yes | |
| §7.7 | VirtualFundamentalClass §0.2; EndoscopicTransferAndUnitaryTraceComparison §3.1 | yes | yes | |
| §7.8 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2; EnhancedDerivedSheaves E5:presentability.1, E5:presentability.2; LanglandsParameterStacks §§1.16, 1.17 | yes | yes | |
| §7.9 | EnhancedDerivedSheaves E5:presentability.3; ReductiveGroupsPartII §RG2.5.1 | yes | yes | |
| §7.10 | QuasicoherentSheavesOnPrestacks §§2.1, 2.2, 7.4; EnhancedDerivedSheaves E5:presentability.2 | yes | yes | |

**The supplier addition.** The unit `### 0.2 The completed path algebra` was reviewed as part of the work. It belongs to Layer 0 of RepresentationTheory/QuiverRepresentations, whose only unit is `### 0.1`, takes that unit's heading form and the next free id, is stated for every finite quiver over a field, has a `*Needs:*` line and no record line, and states no gap. Its locators (DWZ08, Definition 2.2, (2.2), (2.3), §2 and Proposition 2.4) are ones this README gives, and each was read. Its statements were checked: `𝔪ⁿ` is the `n`-th power of `𝔪` because a finite quiver has finitely many paths of each length; the corner argument for `φ(𝔪) ⊆ 𝔪′` is correct; the three Checks hold. No roadmap on main or at an open head states the completed path algebra of a quiver (the section of that name in AnabelianGeometryAndNonabelianChabauty is a completed tensor algebra of a universal connection), and neither library has the topology or the continuity statement. That roadmap's `Suggested.lean` holds headline theorems only, so the unit needs no signature. The second planned statement, the Hessian corank, is §5.11 of this roadmap, which says where it belongs; its owner-to-be is an open pull request outside the merge order.

**Dependency check.** Output: `depcheck: 119 roadmaps, 549 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary; QuasicoherentSheavesOnPrestacks` (each with its pull request and head) and `sections: 0 finding(s) against 889a6c9cd9b1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. None of the roadmaps that may not be cited as suppliers is cited.

**Duplication audit.** By object, on main: Schur elements (one hit, an unrelated notion in PSHAlgebras), generic degrees of Hecke algebras, Lusztig families, character triples (one unrelated use of the words), rational Cherednik algebras (none; McKaySkewGroup has no Cherednik or symplectic reflection algebra), right-equivalence of quivers with potential, Jordan decomposition of characters (named only as outside the scope of RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups), Kawanaka data and generalized Gelfand–Graev characters, Springer isomorphisms, the spherical Hecke category, constant term and Eisenstein functors, restricted local systems, the de Rham prestack (only analytic de Rham stacks, another object), ind-coherent sheaves (LanglandsParameterStacks, cited), strong actions: no second owner. The overlap computation over the open heads lists no pull request that changes this roadmap, drops an id it cites or adds the id it adds; I did not recompute it. Ownership against the open pull requests was checked through the search of their heads for the completed path algebra and through the heads of the cited sections.

Overlap check: read DonaldsonThomasTheoryDictionary, DeligneLusztigTheory, RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups, ModularCharactersAndBlocksPartII; the uncompleted Jacobi algebra is DonaldsonThomasTheoryDictionary's and the completed one this roadmap's; geometric Lusztig series are DeligneLusztigTheory's and rational series this roadmap's; RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups places Lusztig's Jordan decomposition outside its scope, and this roadmap owns it as a datum; the Alperin–McKay predicate is ModularCharactersAndBlocksPartII's, which leaves the inductive conditions out, and they are this roadmap's.

Downstream use: the inductive McKay condition as Cabanes and Späth state it (the filed entry), 6 clauses: Sylow subgroup and `Aut(X)_S` → Mathlib `Sylow`, `MulAut`; `Irr_{ℓ′}` → §3.4; action on characters → ModularCharactersAndBlocksPartII §1.1; `X ⋊ Γ_χ` → Mathlib `SemidirectProduct`; `≥_c` → §3.2 on §3.1; equivariant bijection → §3.5.

Downstream use: "the reduced part of a quiver with potential is well defined" (the filed entries of Casals and Gao), 5 clauses: completed path algebra → the unit RepresentationTheory/QuiverRepresentations §0.2; cyclic equivalence → §5.1; right-equivalence and direct sum → §5.4; trivial and reduced → §§5.5, 5.6; existence and uniqueness → §5.7, written in Lean in the package's file with no hypothesis the README lacks.

Downstream use: "a category with a strong `G((t))`-action carries an action of `D(Gr_G)^{G[[t]]}` on its `G[[t]]`-invariants" (the filed entry of Raskin and Yang), 4 clauses: `D^*(G((t)))` and strong action → §6.5; invariants → §6.5 with §6.2; `D(Gr_G)^{G[[t]]}` → §7.1; the action → the target of §6.5 for `K = G[[t]]`, whose Levi decomposition §6.5 gives for reductive and for connected `G`.

Filed text: 28 sections compared; departures: none. Three statements differ from their filed wording and each is a recorded correction in the reports of the earlier rounds: the reduced part (`corrected: F02`), zero singular support (`corrected: F03`) and convolution (`corrected: F01`); each was checked again on its instance (one loop with `W = x`; `IndLisse(ℙ¹) ≠ QLisse(ℙ¹)`; the `K`-equivariance needed for descent). The filed citation of McKaySkewGroup for the rank-one Cherednik algebra finds nothing there, and the case is stated in §4.2, as the design report records. The filed Hessian citation is carried as §5.11. The filed text (board issue 41466) names no end goal, and the Summary names none.

Source independence: 22 passages compared with 14 sources (BDT20, Spa25, Ruh22, EM10, EG02, DWZ08, FR25, AGKRRV, AG15, DG16, LNY24, Ber17, Ber21, Bei16), none shared beyond what the mathematics forces (the clauses of Ruh22, Definitions 1.1, 1.6 and 1.8; eight words and a formula defining the restricted local system prestack in AGKRRV, §1.4.2, which the filed entry also has; about six words on the `𝔪`-adic topology in DWZ08 before (2.3)); largest share DWZ08, 52 of 274 source citations; contents compared with DWZ08: independent (only Layer 5 draws on it, §5.9 stands before §5.10 against the source's order, §§5.11–5.12 are not in it, and the order §5.1 → §5.2 → §5.3 → §5.4 → §5.7 → §5.8 → §5.9 is forced by the *Needs:* lines).

Research link: the definitions are those in which Brunat, Dudas and Taylor (2020), Späth (2025), Cabanes and Späth (2026), Ruhstorfer (2025), Casals and Gao (2024), Brown and Wemyss (2025), Raskin and Yang (2024) and Færgeman and Raskin (2025) state their main theorems; rests on the filed text and on the sources read.

Scope: mainstream mathematics — headline theorems are in Lusztig, CRM Monograph Series 18 (AMS, 2003), Derksen–Weyman–Zelevinsky, Selecta Math. 14 (2008) and Brown–Wemyss, Forum Math. Pi 13 (2025); venues as the manifest's DOIs and the arXiv headers of the texts read give them, not opened at the publishers.

## Not verifiable

- Lus84 (§§4.1, 4.2), DM20 (§11.5, Definition 11.1.10), GM20 (Definition 1.5.17, Theorem 2.6.22) and Car85 (Chapter 4) are recorded as uncertified: the recursive definition of families and the general existence of Jordan decompositions were checked on instances only.
- The published versions of the sources: every text read is the arXiv version the manifest records.
- Gec17, Theorem 5.10 and the Example of §3.3, Bei16, §§1.2–1.3, and FGV01, §§4.1.1–4.1.3, were located and not compared line by line this round; the second round did compare the first.
- The sections outside the seeded sample that no repair touched (§§2.4–2.6, 7.6, 7.9 among them) rest on the second round's computed rows.
- Automatic checks set aside as false positives: the citation `QuiverRepresentations §0.2` reported as found nowhere is the unit this package adds.

## Source issues

- **Misprint** in AGKRRV at §H.1.2: the source says `F ∈ Shv(F)` and speaks of irreducible components of constructible sub-objects; it should be `F ∈ Shv(Y)` and the components of the singular supports of those sub-objects; affects nothing.

## For the human reviewers

- §5.7 states the splitting theorem with loops, over any field of characteristic other than 2 and any finite quiver, as this roadmap's own target; the refereed sources read state it without loops (DWZ08, Theorem 4.6) and for one vertex over `ℂ` (BW25, Theorem 4.5).
- §6.5 states as a target that `D(H/K)^K` is monoidal and acts on `C^K` for `K` with a Levi decomposition; no source read states it in this form (Ber17, Ber21, RY24 give the ingredients).
- AGKRRV, GLC1, EM10, DG16, Gec17 and FGV01 are listed in the References as arXiv preprints; the venues on the `Scope:` line come from the manifest's DOIs.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9d206e459f16e19bb827478c31dfbb967dc01d9f", "job": "REV-PKG-RepresentationTheoryOfGroupsAndAlgebrasDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->

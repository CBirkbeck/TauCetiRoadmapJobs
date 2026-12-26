# Review of StabilityScatteringDiagrams (pull request #9238 at 462871f)
**Verdict:** needs changes

**Summary.** Changes are needed, for three findings of one kind: the roadmap restates objects that already have an owner. Its quantum integer is the pinned library's Laurent quantum integer, its basis of K₀ from a full exceptional collection is stated by an open roadmap earlier in the merge order, and its motivic Hall algebra with the quiver flag stacks is stated by another, with the opposite order of factors. The mathematics I recomputed (every Check, the Euler twists, the pentagon, the chart formulas, the Lean statements) is correct. There are four small corrections and three format notes, and one point for a human: the only source of §3.4 is an unrefereed manuscript.

## R01 (P2) — The quantum integer of §5.3 and of `Suggested.lean` is the pinned library's Laurent quantum integer, defined a second time

An implementer would build a second API for an object the library already has, and the regularity at y=1 that §5.3 and §5.4 rest on would be proved twice. Tau Ceti at the pin has `TauCeti.laurentQuantumInteger` in `TauCeti/QuantumGroups/QuantumInteger/Laurent/Basic.lean`, the Laurent polynomial `[r]_v` for every integer r, with `TauCeti.laurentEval_one_laurentQuantumInteger` (its value at 1 is r), `TauCeti.sub_inv_mul_laurentEval_laurentQuantumInteger` (`(u − u⁻¹)[r]_u = u^r − u^(−r)` at a unit of any ring) and `TauCeti.laurentQuantumInteger_natCast_eq_sum` (the sum of n monomials). The roadmap's `quantumInt y n` is `TauCeti.laurentEval y (TauCeti.laurentQuantumInteger n)`, `quantumInt_one` is the first of these lemmas, and with the second `monomial_commutator` is one rewriting chain from `TauCeti.QuantumTorus.monomial_mul_monomial` (I elaborated that form). The README's list of what it takes from Tau Ceti names none of them, and §5.3 (line 371) defines `[m]ᵧ` afresh.

Delete `quantumInt` and `quantumInt_one`, state `monomial_commutator` with `TauCeti.laurentEval y (TauCeti.laurentQuantumInteger (β a b))`, and in §5.3 and under "From Tau Ceti" cite the three declarations for `[m]ᵧ`, its value at 1 and its product with `y − y⁻¹`.

## R02 (P2) — The basis of K₀ given by a full exceptional collection (§1.1) is already stated by TriangulatedGenerationAndDecompositionsDictionary §3.1

Two roadmaps would own one theorem with different hypotheses. TriangulatedGenerationAndDecompositionsDictionary, added by the open pull request #6850 and earlier in the merge order, proves in §3.1 (iv) (its README, lines 519–523) that for a full exceptional collection the classes `[E₁], …, [E_n]` form a basis of `K₀(T) ≅ ℤⁿ`, with `End(E_i)` any division ring; §3.1 (ii)–(iii) there is the cone construction that §1.1 (line 26) describes again. §1.1 restricts to `End(Tᵢ)=k` and neither cites that section nor says how it differs.

Cite TriangulatedGenerationAndDecompositionsDictionary §3.1 on the `*Needs:*` line of §1.1 for the basis and the exhaustion by cones, and keep as §1.1's own content what that section does not state: the unit triangular Euler matrix, the coordinates of X as the solution of the triangular system with right side `χ(Tᵢ,X)`, and invariance under marked equivalences. Name the roadmap under "Exact supplier contracts" and in the pull request's description as a dependency.

## R03 (P2) — The motivic Hall algebra over ℂ and the quiver flag stacks (§§2.2, 2.3) are owned by DonaldsonThomasTheoryDictionary §§4.2, 6.1 and 6.2, with the opposite order of factors

The same algebra would be built twice with products that are opposite to each other, and nothing in either text says so. DonaldsonThomasTheoryDictionary (open pull request #6898, earlier in the merge order) lists "quiver and flag stacks" and "motivic Hall algebras" under what it owns. Its §4.2 defines `𝔐_d=[Rep_d(Q,I)/G_d]` and the stack of short exact sequences with its two maps; its §6.1 defines `K(St/F)` with the scissor and fibration relations; its §6.2 defines the Hall product on `K(St/𝔐)` for quivers with relations "so that the subobject comes first". §2.2 here (line 109) defines the same group and product with the quotient first, `(f∗g)(X)=Σ f(X/U)g(U)`, and §2.3 (line 126) the same stacks. That roadmap states that it does not prove the integration map or wall crossing, so the two are complementary once the shared objects have one owner.

In §2.2 and §2.3 cite DonaldsonThomasTheoryDictionary §§4.2, 6.1 and 6.2 for the representation and flag stacks, `K(St/𝔐)` and its product, say in one sentence that the product here is the opposite one, and keep what is not stated there: the counting model, the completion by size, the abstract flag correspondences for a graded length category, and the constructibility of the Harder–Narasimhan strata. Add the roadmap to the supplier contracts and to "Scope and ownership".

## C01 — The five theorems of `Suggested.lean` are short identities, and none is a headline of the roadmap

Each asks an implementer for a few lines: on a copy of the file, `quantumInt_one` closes with one `simp` using `Int.sign_mul_abs`; `shear_preserves` with `simp` and one `linear_combination` of the antisymmetry; `integrated_extension` after `subst` and `simp` is an identity of exponents; `integrated_strata` is `integrated_extension` summed with `Finset.sum_mul_sum`; `monomial_commutator` is R01. They are useful as records of conventions (quotient first, `β=χᵀ−χ`). If that is their purpose, say in each docstring that it is a sanity check of the convention; `integrated_strata` adds nothing to `integrated_extension` and would be better as a sentence of §3.1a.

## C02 — The reflected heart of §1.4 is the shift by [1] of the tilt that the cited sections define

A reader who takes the tilt from BridgelandStability §7.1 (or EtaleDualityAndPerverseSheaves §2.3) gets the heart with `H⁰ ∈ F`, `H¹ ∈ T`, that is `⟨F, T[−1]⟩`. With `F = add Sₖ` and `T = {Hom(−,Sₖ)=0}`, §1.4 (lines 71–73) uses the heart generated by `Sₖ[1]` and the universal extensions, which is `⟨F[1], T⟩`, the same heart shifted by [1]. I checked that this is the heart the simple classes `−eₖ`, `eᵢ+[−εᵢₖ]₊eₖ` belong to. Add "the shift by [1] of the tilt of BridgelandStability §7.1".

## C03 — Three locators point at passages that do not carry the statement, and §§3.1a, 4.3 and 6.3 carry none

In §4.2 (line 268), "DM Definition 7.3 (weight-space realization)": Definition 7.3 defines genteel quivers, those whose only incoming walls are the vertex walls. The passage to weight space is the paragraph of DM §7.1 before (93). In §1.3 (line 54), MAI §5.2 is the second equivalence for the projective plane and says nothing of a seed. The References list BRI Theorem 1.5 and §11.7, which no layer cites.

These belong in §4.3, whose two tests are DM Definition 7.3 and whose acyclic Check is BRI Theorem 1.5 with §11.5. For §3.1a, BRI Theorem 11.1 is the integration homomorphism that it localises to pairs; for §6.3, MAI Remark 2.20 (4) gives the universal family for primitive d. Add these locators, each marked as the special case it is.

## C04 — §2.1 cites two sections of BridgelandStability that do not apply to its setting

§2.1 works in an abelian length category with no bound on the number of simples. BridgelandStability §3.4 defines stable objects as the simple objects of `P(φ)` for a stability condition on a triangulated category, and §8.2 assumes finitely many simples. What §2.1 uses is BridgelandStability §2.1 (stability functions and Harder–Narasimhan filtrations on an abelian category), which it also cites. Drop §§3.4 and 8.2 from that `*Needs:*` line, or say which statement of each is used.

## N01 — Sixteen formulas use `_{…}` or `^{…}` outside code spans (for example lines 54, 58, 109, 160, 202, 255, 257, 339, 371, 373); put them in code spans.

## N02 — None of the nine Lean names appears in the README, so a formal statement cannot be matched to its section; `shear_preserves` and `quantumInt_one` have no docstring.

## N03 — The module docstring says that the full comparison is not statable but does not say which headline lacks what. At the pin Tau Ceti has positive degrees, directed wall spaces, wall groups and path products under `TauCeti/Geometry/ScatteringDiagram/`, and no Hall algebra of a category, no outgoing completion and no weight on stack classes; name these.

## Questions for the author

- In §4.5 (line 318), "the positive θ chart uses MOU's minus mutation, which adds [βᵢₖ]₊eₖ". MOU §4.1.3 defines `μ⁻ₖ(s)ᵢ = sᵢ + [Bᵢₖ]₊sₖ` with `Bᵢₖ={sᵢ,sₖ}`. Is `{sᵢ,sₖ}` this roadmap's `βᵢₖ` or its negative? MOU §3.3.1 calls B "the adjacency matrix" without fixing the direction of arrows, so I could not decide it from the text.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Checks | `𝔽₂`; 1→2 at (−1,1) | `h=√2−1/√2=1/√2`; mass of a line `1/(q−1)=1`; sub `S₂` has θ=1>0 | true | none |
| 1.1 exceptional coordinates | empty sequence; one object and its shift; n=2 backward cones | `K₀=0`; coordinate −1; `Hom(T₂,C₁)=0` from later-to-earlier vanishing | true; MAI Def. 2.28 and the lines after it | R02 |
| 1.2 shifted heart | n=2, s=1 | shifts `n−j−s = 1,0,−1`; MAI Remark 2.31 gives `Eᵢ[n−i]` for s=0 | agrees | none |
| 1.3 seed | 1→2→3 with zero composite; isolated vertex; `k[u]/(u²)` | `χ₁₃=0−0+1=1`, `β₁₃=χ₃₁−χ₁₃=−1`; `β(eᵢ,eⱼ)=#(i→j)−#(j→i)`; partial sums 1,0,1,… | true | C03 |
| 1.4 reflection | two arrows 1→2, sink 2; source case | new classes (1,2), (0,−1); `[−εᵢₖ]₊=#(i→k)=dim Ext¹(Sᵢ,Sₖ)`; source `[εᵢₖ]₊=#(k→i)` | true | C02 |
| 2.1 slope sectors | `S₁⊕S₂` and identity arrow at (−1,1) | θ(S₁)=−1<0 excluded; only sub `S₂`, θ=1; phase of `θ+i·size` increases with μ | true; BRI Def. 6.1 has the opposite sign, as stated | C04 |
| 2.2 convolution | `𝔽₂²`, `𝔽₂³` | 3 lines (6 ordered bases); 7·3=21 flags both ways | true | R03 |
| 2.4 Hall walls | 1→2 at (1,−1), size 2 | `S₁∗S₂` counts identity arrow 1, `S₂∗S₁` 0; chambers (−,+): `E₂E₁₂E₁`, (+,−): `E₁E₂` | consistent with pentagon below | none |
| 3.1 weights | `𝔸¹`, `𝔾ₘ`, `B𝔾ₘ`, rank 0 | `y²`; `y²−1`; `1/(y²−1)`; empty product 1 | true | none |
| 3.1a pair integration | exponent; zero factor | `χ(a+b,a+b)−χ(a,a)−χ(b,b)−2χ(a,b)=χ(b,a)−χ(a,b)`; weight-zero part is an algebra map on weight ≥0 | true | C03 |
| 3.2 extension fibres | three arrows; one loop, equal scalars; `S₃`, `C₃` | `y⁶` and 1; `(S₁,S₁)`: `y⁻²`; `y²/y²=1`; 1/6, 1/3 | true | none |
| 3.3 integration maps | one arrow | `X₁X₂=y^(β₁₂)X^(1,1)`, `X₂X₁=y^(−1)X^(1,1)`, ratio `y²`; MOU (3.5) `q^(½{d₁,d₂})` | true | none |
| 3.4 restricted product | 1→2→3 with relation; exponent | `Ext¹(S₁,S₃)=0`, mass 1 against `y⁻²`; `χ(u,u)+χ(v,v)+χ(u,v)−χ(v,u)` both sides; rank `dim C⁰−χ(v,u)` constant | true; XIN Prop. 3.2 states the gl.dim 2 case | none |
| 4.1 vertex series | r=0,1,2 over `𝔽₂`; one loop | `a_r=y^r/∏(y^(2i)−1)`: 1, √2, 2/3; ratio `y/(y^(2r)−1)`; log coefficient `2/3−1=−1/3=−1/(2(2−½))`; loop gives 2 | true; MOU (3.10), DM (18) | none |
| 4.2 completion | bracket normal; one vertex with dual probe | `μ=ε(n′,n)(n+n′)`; `[X^e/h,X^p]=X^(e,eᵛ)` since `β=1` | wall spaces satisfy ScatteringDiagrams §3.1 | C03 |
| 4.3 recognition | acyclic, source i of a mixed support; pentagon to degree (1,1) | `ε(d,eᵢ)=Σ_(i→j)dⱼ>0` so quotient `Sᵢ` destabilises at `ρ(d)`; `a²y = a²y⁻¹+a` with `a=1/h` | true | C03 |
| 4.4 open halves | three arrows into a sink | zero triple: kernel 3, quotient `Sₖ`; nonzero: kernel 2; `θₖ<0` forces `Xₖ=0` | true; MOU Thm 4.9, Lemmas 4.12–4.14 | none |
| 4.5 gluing | three arrows 1→2, k=2; shear | `L₊ᵀ(−1,1)=(2,−1)`, `L₋ᵀ(−1,1)=(−1,−1)`; `L₋L₊⁻¹eᵢ=eᵢ−βᵢₖeₖ`, `eₖ↦eₖ` | true; MOU Thms 4.21–4.22 | question |
| 5.1 logarithms | vertex; `Ω_b=y` | `C₂ₑ=−h/(2(y²−y⁻²))=−1/(2(y+y⁻¹))`; `+y²/(2(y+y⁻¹))`; DM's Ω is the negative of this one | true as defined | none |
| 5.2 primitive extraction | loopless vertex; empty locus | `h/(y²−1)=y⁻¹`; `y^(1−1)·1=1=C_e`; without gerbe `y(y−y⁻¹)=y²−1` | true; XIN Lemma 4.1 has a weaker hypothesis | none |
| 5.3 regular Lie algebra | `β₁₂=3`, swapped, radical | `y²+1+y⁻²→3`; −3; 0; `[D_a,D_b]=[β]D_(a+b)` from `h[β]/h²` | true | R01 |
| 5.4 specialization | r=1,2 | `(−1)^(r−1)/(r[r])`: 1, −1/4 at y=1; `1/h` has a pole | true | R01 |
| 6.1 concentration | `ε : k[ε]→k[ε]` | fibre map 0, cohomology k in degrees −1, 0; cokernel k not flat | true | none |
| 6.2 groupoids | three arrows, (1,0,0), weight (−1,1) | sub (0,1) weight 1; zero triple admits (1,0), weight −1; MAI Def. 2.18 has ≥ for semistable | true | none |
| 6.3 wall coefficient | m arrows between lines; two arrows | `χ(d,d)=2−m`, `y^(1−m)W(ℙ^(m−1))`; m=2: `y+y⁻¹→2` | true | C03 |
| `integrated_extension` | Tau Ceti `monomial_mul_monomial` | both sides `χ(a,a)+χ(b,b)+χ(b,a)−χ(a,b)` | true | C01 |
| `shear_preserves` | expansion | `β(a,b)−β(a,e)(β(b,e)+β(e,b))` | true | C01 |
| `monomial_commutator` | m=β(a,b) of either sign | `y^m−y^(−m)=(y−y⁻¹)[m]` | true | R01 |

- Downstream use: the primitive wall coefficient of the Summary, 7 clauses: wall factor is an integrated semistable series → §§2.4, 3.1a, 3.3; classes of weight zero are multiples of d → §2.1; neutral scalar gerbe over M → §6.3, StackPointsAndResidualGerbes §2.2; W → §3.1; χ → §1.3; normalised logarithm → §5.1, ScatteringDiagrams §§0.3–0.4; value → §5.2.
- Downstream use: equality of the integrated stability diagram with the quantum completion, 6 clauses: lattice, cone and ε → §1.3, ClusterAlgebras §3.1; Hall diagram → §2.4; integration → §§3.1a, 3.3; E and the completion → §4.2, ScatteringDiagrams §§3.3–3.4, 4.3; the two tests → §§4.1, 4.3; generic paths → ScatteringDiagrams §1.2. Not statable at the pin (N03); the probe statement written was the commutator in the library's form (R01).
- Source locators read at the text: 31 in 5 sources (BRI 6, MAI 7, MOU 9, DM 7, XIN 2); KRE located only.
- Library declarations opened at the pin: `TauCeti.QuantumTorus.monomial_mul_monomial`, `monomial_mul_monomial_eq_smul_mul` (`TauCeti/Algebra/QuantumTorus/Basic.lean`); `TauCeti.laurentQuantumInteger` and four lemmas (`TauCeti/QuantumGroups/QuantumInteger/Laurent/Basic.lean`); `TauCeti.quantumInteger`; `TauCeti.laurentEval`; the contents of `TauCeti/Geometry/ScatteringDiagram/`.
- Cross-roadmap citations resolved: 128 items of the `*Needs:*` lines, all on main (table below); two open roadmaps read for ownership.
- Automatic checks: dependency check, 0 problems; section check, 0 findings; elaboration of `Suggested.lean`, five `sorry` warnings and nothing else; `#check` types compared with the README, no binder lost.
- Overlap check: read QuiverRepresentations, CountingBundlesAndHallAlgebrasOfCurves, HallAlgebraOfFiniteAbelianPGroups, DonaldsonThomasTheoryDictionary, TriangulatedGenerationAndDecompositionsDictionary; shared: K₀ basis of a full exceptional collection (owner TriangulatedGenerationAndDecompositionsDictionary), motivic Hall algebra and quiver flag stacks (owner DonaldsonThomasTheoryDictionary); the curve Hall algebra stays with CountingBundlesAndHallAlgebrasOfCurves, as the scope section says.
- Filed text: none found.
- Source independence: 17 passages compared with 5 sources, none shared; largest share DM and MOU, 10 each of 37 locators; contents compared with DM and MOU: independent (no layer follows a run of their sections).
- Research link: Layers 2–4 give Bridgeland's Hall algebra scattering diagram and its comparison with the cluster diagram (Bridgeland 2017, Theorems 6.5 and 1.5) and Mou's mutation of stability diagrams (2019 preprint); Layer 5 the logarithmic invariants of Davison–Mandel (2021); rests on the sources read.

Scope: mainstream mathematics — Bridgeland, Algebraic Geometry 4 (2017) 523–561, and Davison–Mandel, Invent. Math. 226 (2021) 725–843, carry the headline targets; venues verified from the arXiv record's note on the published version, a bibliography I read, and the publisher's listing.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GrothendieckEulerForms §2.4 | yes, on main | yes | triangulated K₀ |
| 1.2 | DGAInfinity §1.2 | yes, on main | yes | dg categories |
| 1.2 | DGAInfinity §5.4 | yes, on main | yes | pretriangulated envelope |
| 1.2 | DGAInfinity §5.5 | yes, on main | yes | perfect modules, compact objects |
| 1.2 | DGAInfinity §6.3 | yes, on main | yes | Morita equivalences |
| 1.2 | DGAInfinity §6.4 | yes, on main | yes | compact generator and RHom(G,G) |
| 1.2 | DGAInfinity §10.2 | yes, on main | yes | Euler pairing on K₀(Perf) |
| 1.2 | GrothendieckEulerForms §2.5 | yes, on main | yes | bounded-complex comparison |
| 1.2 | GrothendieckEulerForms §4.2 | yes, on main | yes | projective/simple pairing |
| 1.2 | GrothendieckEulerForms §4.4 | yes, on main | yes | finite projective resolutions |
| 1.2 | BridgelandStability §1.1 | yes, on main | yes | bounded t-structures and hearts |
| 1.2 | RepresentationTheory/QuiverRepresentations §1.1 | yes, on main | yes | left modules, vertex simples |
| 1.3 | BridgelandStability §1.1 | yes, on main | yes | bounded t-structures and hearts |
| 1.3 | BridgelandStability §3.3 | yes, on main | yes | Jordan–Hölder multiplicities |
| 1.3 | BridgelandStability §8.2 | yes, on main | yes | simple-class basis for finitely many simples, as 1.3 assumes |
| 1.3 | ClusterAlgebras §1.5 | yes, on main | yes | quantum frames, compatibility |
| 1.3 | ClusterAlgebras §3.1 | yes, on main | yes | signed mutation e_i+[±ε_ik]₊e_k, same form as 1.4 |
| 1.3 | ClusterAlgebras §3.2 | yes, on main | yes | B̃_ik=ε_ki, same transpose as 1.3 |
| 1.3 | RepresentationTheory/QuiverRepresentations §3.3 | yes, on main | yes | Cartan and Euler matrices |
| 1.3 | RepresentationTheory/QuiverRepresentations §4.1 | yes, on main | yes | standard resolution, cycles allowed |
| 1.4 | RepresentationTheory/QuiverRepresentations §1.1 | yes, on main | yes | left modules, vertex simples |
| 1.4 | RepresentationTheory/QuiverRepresentations §4.1 | yes, on main | yes | standard resolution, cycles allowed |
| 1.4 | RepresentationTheory/QuiverRepresentations §4.2 | yes, on main | yes | kernel and cokernel reflection |
| 1.4 | EtaleDualityAndPerverseSheaves §2.3 | yes, on main | yes | torsion theories and the tilt |
| 1.4 | BridgelandStability §7.1 | yes, on main | in part | tilt with heart ⟨F,T[−1]⟩; see C02 |
| 1.4 | ClusterAlgebras §3.1 | yes, on main | yes | signed mutation e_i+[±ε_ik]₊e_k, same form as 1.4 |
| 1.4 | ClusterAlgebras §3.2 | yes, on main | yes | B̃_ik=ε_ki, same transpose as 1.3 |
| 2.1 | BridgelandStability §2.1 | yes, on main | yes | stability functions and HN filtrations on abelian categories |
| 2.1 | BridgelandStability §3.4 | yes, on main | in part | stable objects of a slicing on a triangulated category; see C04 |
| 2.1 | BridgelandStability §8.2 | yes, on main | in part | simple-class basis; assumes finitely many simples; see C04 for its use in 2.1 |
| 2.1 | ScatteringDiagrams §0.1 | yes, on main | yes | positive degrees, finite sublevels |
| 2.2 | SchemeAndStackFoundations §1.18 | yes, on main | yes | stacks in groupoids, 2-fibre products |
| 2.2 | SchemeAndStackFoundations §1.19 | yes, on main | yes | algebraic stacks |
| 2.2 | SchemeAndStackFoundations §1.20 | yes, on main | yes | inertia, presentations |
| 2.2 | SchemeAndStackFoundations §1.21 | yes, on main | yes | quotient stacks |
| 2.2 | ScatteringDiagrams §0.2 | yes, on main | yes | positively graded Lie algebras, truncations |
| 2.2 | ScatteringDiagrams §0.3 | yes, on main | yes | filtered algebras and completions |
| 2.2 | ScatteringDiagrams §0.4 | yes, on main | yes | exponential and BCH groups |
| 2.2 | ScatteringDiagrams §0.5 | yes, on main | yes | completed groups, ordered products |
| 2.3 | RepresentationTheory/QuiverRepresentations §1.1 | yes, on main | yes | left modules, vertex simples |
| 2.3 | SchemeAndStackFoundations §1.1 | yes, on main | yes | descent of quasi-coherent modules |
| 2.3 | SchemeAndStackFoundations §1.21 | yes, on main | yes | quotient stacks |
| 2.3 | SchemeAndStackFoundations §2.6 | yes, on main | yes | quasi-coherent cohomology |
| 2.3 | AlgebraicModuliForArithmeticGeometry §1.3 | yes, on main | yes | Grassmannians and partial flags |
| 2.3 | AlgebraicModuliForArithmeticGeometry §1.7 | yes, on main | yes | rank loci |
| 2.4 | ScatteringDiagrams §1.2 | yes, on main | yes | generic paths |
| 2.4 | ScatteringDiagrams §2.1 | yes, on main | yes | finite labelled complexes, path products |
| 2.4 | ScatteringDiagrams §2.2 | yes, on main | yes | KS complexes, completed diagrams |
| 2.4 | ScatteringDiagrams §2.3 | yes, on main | yes | sign factorization, reconstruction (g₊,g₀,g₋) |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §4.7 | yes, on main | yes | strictness |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §5.1 | yes, on main | yes | f_!, external product, Tate twists |
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §5.2 | yes, on main | yes | weight bounds |
| 3.1 | SchemeAndStackFoundations §1.1 | yes, on main | yes | descent of quasi-coherent modules |
| 3.1 | SchemeAndStackFoundations §1.5 | yes, on main | yes | étale equivalence relations |
| 3.1 | SchemeAndStackFoundations §1.6 | yes, on main | yes | quotients by étale equivalence relations |
| 3.1 | SchemeAndStackFoundations §1.18 | yes, on main | yes | stacks in groupoids, 2-fibre products |
| 3.1 | SchemeAndStackFoundations §1.19 | yes, on main | yes | algebraic stacks |
| 3.1 | SchemeAndStackFoundations §1.20 | yes, on main | yes | inertia, presentations |
| 3.1 | SchemeAndStackFoundations §1.21 | yes, on main | yes | quotient stacks |
| 3.1 | StackPointsAndResidualGerbes §0.5 | yes, on main | yes | reduced closed substack |
| 3.1 | StackPointsAndResidualGerbes §2.2 | yes, on main | yes | gerbe with a section is a classifying stack |
| 3.1 | StackPointsAndResidualGerbes §2.6 | yes, on main | yes | dense open gerbe (inertia quasi-compact) |
| 3.1a | ScatteringDiagrams §0.5 | yes, on main | yes | completed groups, ordered products |
| 3.1a | ScatteringDiagrams §0.6 | yes, on main | yes | complete coefficient actions |
| 3.1a | ScatteringDiagrams §0.7 | yes, on main | yes | limits of diagrams, label actions |
| 3.1a | ScatteringDiagrams §0.8 | yes, on main | yes | homogeneous correspondences |
| 3.1a | ScatteringDiagrams §2.4 | yes, on main | yes | change of coefficients, ray presentations |
| 3.1a | CountingBundlesAndHallAlgebrasOfCurves §2.1 | yes, on main | yes | homotopy-fibre mass formula |
| 3.2 | RepresentationTheory/QuiverRepresentations §1.1 | yes, on main | yes | left modules, vertex simples |
| 3.2 | RepresentationTheory/QuiverRepresentations §4.1 | yes, on main | yes | standard resolution, cycles allowed |
| 3.2 | WeilConjectures §1.7 | yes, on main | yes | mass of a groupoid with finite π₀ and finite Aut |
| 3.2 | AlgebraicModuliForArithmeticGeometry §1.7 | yes, on main | yes | rank loci |
| 3.3 | ScatteringDiagrams §0.5 | yes, on main | yes | completed groups, ordered products |
| 3.3 | ScatteringDiagrams §0.6 | yes, on main | yes | complete coefficient actions |
| 3.3 | ScatteringDiagrams §0.7 | yes, on main | yes | limits of diagrams, label actions |
| 3.3 | ScatteringDiagrams §0.8 | yes, on main | yes | homogeneous correspondences |
| 3.3 | ScatteringDiagrams §2.4 | yes, on main | yes | change of coefficients, ray presentations |
| 3.3 | ScatteringDiagrams §4.3 | yes, on main | yes | z^p z^p'=q^β z^(p+p'); Ψ_q(q²T)=(1+qT)Ψ_q(T), same as E |
| 3.3 | CountingBundlesAndHallAlgebrasOfCurves §2.1 | yes, on main | yes | homotopy-fibre mass formula |
| 3.3 | WeilConjectures §1.7 | yes, on main | yes | mass of a groupoid with finite π₀ and finite Aut |
| 4.1 | ScatteringDiagrams §4.3 | yes, on main | yes | z^p z^p'=q^β z^(p+p'); Ψ_q(q²T)=(1+qT)Ψ_q(T), same as E |
| 4.2 | ScatteringDiagrams §0.1 | yes, on main | yes | positive degrees, finite sublevels |
| 4.2 | ScatteringDiagrams §2.2 | yes, on main | yes | KS complexes, completed diagrams |
| 4.2 | ScatteringDiagrams §2.4 | yes, on main | yes | change of coefficients, ray presentations |
| 4.2 | ScatteringDiagrams §3.1 | yes, on main | yes | wall spaces; bracket normal m(ρ(n'))m'−m'(ρ(n))m, recomputed for normal d |
| 4.2 | ScatteringDiagrams §3.2 | yes, on main | yes | incoming iff ρ(w) in recession cone; matches the test of 4.2 |
| 4.2 | ScatteringDiagrams §3.3 | yes, on main | yes | existence of outgoing completion |
| 4.2 | ScatteringDiagrams §3.4 | yes, on main | yes | uniqueness, naturality |
| 4.2 | ScatteringDiagrams §4.2 | yes, on main | yes | skew data, p₁*(n)={n,−}; equals ρ(d)=ε(d,−) |
| 4.2 | ScatteringDiagrams §4.3 | yes, on main | yes | z^p z^p'=q^β z^(p+p'); Ψ_q(q²T)=(1+qT)Ψ_q(T), same as E |
| 4.2 | ClusterAlgebras §3.1 | yes, on main | yes | signed mutation e_i+[±ε_ik]₊e_k, same form as 1.4 |
| 4.3 | ScatteringDiagrams §2.3 | yes, on main | yes | sign factorization, reconstruction (g₊,g₀,g₋) |
| 4.3 | ScatteringDiagrams §2.4 | yes, on main | yes | change of coefficients, ray presentations |
| 4.3 | ScatteringDiagrams §3.4 | yes, on main | yes | uniqueness, naturality |
| 4.4 | RepresentationTheory/QuiverRepresentations §4.2 | yes, on main | yes | kernel and cokernel reflection |
| 4.5 | ClusterAlgebras §3.1 | yes, on main | yes | signed mutation e_i+[±ε_ik]₊e_k, same form as 1.4 |
| 4.5 | ClusterAlgebras §3.2 | yes, on main | yes | B̃_ik=ε_ki, same transpose as 1.3 |
| 4.5 | ScatteringDiagrams §0.5 | yes, on main | yes | completed groups, ordered products |
| 4.5 | ScatteringDiagrams §1.2 | yes, on main | yes | generic paths |
| 4.5 | ScatteringDiagrams §2.1 | yes, on main | yes | finite labelled complexes, path products |
| 4.5 | ScatteringDiagrams §4.3 | yes, on main | yes | z^p z^p'=q^β z^(p+p'); Ψ_q(q²T)=(1+qT)Ψ_q(T), same as E |
| 5.1 | ScatteringDiagrams §0.3 | yes, on main | yes | filtered algebras and completions |
| 5.1 | ScatteringDiagrams §0.4 | yes, on main | yes | exponential and BCH groups |
| 5.2 | ScatteringDiagrams §2.4 | yes, on main | yes | change of coefficients, ray presentations |
| 5.2 | StackPointsAndResidualGerbes §2.2 | yes, on main | yes | gerbe with a section is a classifying stack |
| 5.3 | ScatteringDiagrams §0.2 | yes, on main | yes | positively graded Lie algebras, truncations |
| 5.3 | ScatteringDiagrams §0.6 | yes, on main | yes | complete coefficient actions |
| 5.3 | ScatteringDiagrams §4.2 | yes, on main | yes | skew data, p₁*(n)={n,−}; equals ρ(d)=ε(d,−) |
| 5.3 | ScatteringDiagrams §4.3 | yes, on main | yes | z^p z^p'=q^β z^(p+p'); Ψ_q(q²T)=(1+qT)Ψ_q(T), same as E |
| 5.4 | ScatteringDiagrams §0.4 | yes, on main | yes | exponential and BCH groups |
| 5.4 | ScatteringDiagrams §0.5 | yes, on main | yes | completed groups, ordered products |
| 5.4 | ScatteringDiagrams §0.6 | yes, on main | yes | complete coefficient actions |
| 5.4 | ScatteringDiagrams §0.7 | yes, on main | yes | limits of diagrams, label actions |
| 5.4 | ScatteringDiagrams §0.8 | yes, on main | yes | homogeneous correspondences |
| 5.4 | ScatteringDiagrams §2.3 | yes, on main | yes | sign factorization, reconstruction (g₊,g₀,g₋) |
| 5.4 | ScatteringDiagrams §3.3 | yes, on main | yes | existence of outgoing completion |
| 5.4 | ScatteringDiagrams §3.4 | yes, on main | yes | uniqueness, naturality |
| 5.4 | ClusterAlgebras §5.1 | yes, on main | yes | classical cluster scattering diagram |
| 6.1 | SchemeAndStackFoundations §2.18 | yes, on main | yes | pseudo-coherent complexes, derived categories |
| 6.1 | EnhancedDerivedSheaves §E1.8 | yes, on main | yes | quasicoherent derived sheaves, base change |
| 6.2 | SchemeAndStackFoundations §1.1 | yes, on main | yes | descent of quasi-coherent modules |
| 6.2 | SchemeAndStackFoundations §1.18 | yes, on main | yes | stacks in groupoids, 2-fibre products |
| 6.2 | SchemeAndStackFoundations §1.23 | yes, on main | yes | coarse moduli spaces |
| 6.2 | SchemeAndStackFoundations §2.18 | yes, on main | yes | pseudo-coherent complexes, derived categories |
| 6.2 | EnhancedDerivedSheaves §E1.8 | yes, on main | yes | quasicoherent derived sheaves, base change |
| 6.2 | EnhancedDerivedSheaves §E1.9 | yes, on main | yes | perfect pushforward |
| 6.2 | AlgebraicModuliForArithmeticGeometry §1.5 | yes, on main | yes | Hilbert polynomials |
| 6.3 | StackPointsAndResidualGerbes §2.2 | yes, on main | yes | gerbe with a section is a classifying stack |

## Filed text

Filed text: none found.

## Not verifiable

- EKE Theorem 1.2 (cited in §3.1): the text was fetched from arXiv but its extraction is unreadable (glyph names, and the character recognition failed).
- KRE Lemma 4.5.1 and Proposition 4.5.2: found at their numbers, not compared with §3.1 line by line.
- Whether MOU and MAI have appeared in journals: their arXiv records show no journal reference.

## Source issues

- none

## For the human reviewers

- Licence: XIN (hexagon:2612.06439v2, December 2026) is an unrefereed manuscript on a repository that screens deposits without peer review; its closing statement says an AI system developed and checked proofs. It is the only source of §3.4 and is compared in §5.2.
- Not tested: EKE could not be read, so the wording of §3.1 was not compared with it.

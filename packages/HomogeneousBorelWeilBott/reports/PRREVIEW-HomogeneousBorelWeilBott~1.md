# Review of HomogeneousBorelWeilBott (pull request #8424 at ff027a9)
**Verdict:** accepted

**Summary.** Accepted: I found no false or unsupported statement in the README or in `Suggested.lean`, the dependency and section checks are clean, and the file elaborates with 57 `sorry` warnings and nothing else. There are four small corrections and three format notes, none blocking; the main one is that the README names at least 37 Tau Ceti declarations that exist on Tau Ceti's main branch but not at the commit this repository pins. Two facts are left for the human reviewers: that pin gap, and the way this roadmap takes over the general form of statements that two roadmaps on main state in special cases.

## C01 — At least 37 of the Tau Ceti declarations the README cites do not exist at the pinned Tau Ceti

A reader who checks a `*Needs:*` line against the library this repository builds with finds nothing, and cannot tell a declaration that is there from one that is not. Examples: `RootPairing.latticeDotAction` (§0.10, line 529), `TauCeti.binaryFormDualEquiv` (§0.11, line 560), `CategoryTheory.Functor.rightDerivedCompObjIsoOfRightAcyclic` (§0.2, line 212), `TauCeti.SchemeAction.LinearizedModules` (§0.6, line 361), `BialgHom.parabolicCharacterEquivLevi` (§0.9, line 489), `AlgebraicGeometry.Scheme.IdealSheafData.dualSheafSection` (§0.4, line 282), `Module.Basis.cohomologyTopTrace` (§1.6, line 853), `TauCeti.Comodule.quasiIso_toCobarResolution` (§2.6, line 1031), and `isZero_higherDirectImage_projection_of_rank_le` (§1.1, line 643). I searched the Tau Ceti sources at the commit of `lake-manifest.json` (f98bd9c) for each of these and for six more of the same list; none occurs. The first eight do occur on Tau Ceti's main branch today (for instance in `TauCeti/LinearAlgebra/RootSystem/Weyl/KacWalton.lean`, `TauCeti/NumberTheory/ModularForms/BinaryForms.lean`, `TauCeti/CategoryTheory/Abelian/RightDerived/Acyclic.lean`), so the README describes a later Tau Ceti than the pinned one. No stated result depends on this: each fact is either a target of the section that cites it or is on Tau Ceti's main.

One consequence is visible in `Suggested.lean`: it declares its own `latticeDotAction` and `two_smul_latticeDotAction_add` (lines 530–541), with a docstring saying "Tau Ceti has it as `RootPairing.latticeDotAction`", which is untrue at the pin and becomes a second copy once the pin moves. The smallest change is one sentence under `### From Tau Ceti` saying which of the listed declarations are later than the pinned commit, and the same clause in that docstring; the local copies then go when the pin reaches them.

## C02 — Forty-five theorems of `Suggested.lean` are proved in the file, and its last section computes small values

`Suggested.lean` is read as the list of statements the finished roadmap is tested against. Of its 102 theorems, 57 end in `sorry` and 45 carry proofs (for example `two_mul_shiftedPairing`, `latticeDotAction_ofIdx`, `setOf_shiftedPairing_dotReflection_neg`, `bijective_binaryFormDual_iff`, `forall_isUnit_choose_iff`, `weightProduct_latticeDotAction`, `IsPSmall.of_rootLE`), so as targets these ask an implementer for nothing; `isUnit_binomialProduct_iff` and `dotReflection_zero` are one `simp` each. The section `## Checks` (lines 1761–1838) holds six examples, two of which evaluate numbers (`binomialProduct 3 = 2`, the units of `ZMod 2`) and so repeat Checks of §§1.4 and 4.1. I tried each of the 57 open theorems with `rfl`, `infer_instance`, `simp` and `exact?`: none closes, so the open statements are real targets.

The proved lemmas are evidently kept as support for the statements of Layers 4 and 7 and as sanity checks of the definitions `shiftedPairing`, `weightProduct` and `IsPSmall`. If so, saying that in the module docstring (which now says only "Short ones are given") and gathering them under one heading would let a reader find the 57 targets. The two examples that test a convention (the one on `B⁻` against `B⁺` for the standard pinning of `GL_{r+1}`, and `R¹ ind (−α) ≅ ind 0`) are worth keeping as they are.

## C03 — The comparison of the trace with Tau Ceti's isomorphism in §1.2 leaves its sign open

In §1.2, line 663, the trace on `ℙ¹_R` "is, up to a universal sign to be determined and recorded, Tau Ceti's `cohomologyOneDifferentialsLinearEquiv`". An implementer cannot tell from this what is to be proved, and §1.6 later fixes the same kind of sign by a computed witness (`d(x/y) ↦ (x ∧ y) ⊗ y⁻²`, with `κ_W` equal to the trace). Either state the item as a target ("there is `ε ∈ {1, −1}`, independent of `R`, with `tr_p = ε ·` that isomorphism; compute `ε` on the class `dz/z` of the standard cover"), or give the sign.

## C04 — The `*Needs:*` lines of §§4.5 and 5.2 omit sections their routes use

Work is scheduled from these lines, so an implementer of §4.5 is not told to wait for §0.9. The routes for sharpness and for minimal weights in §4.5 (lines 1244–1270) use the Levi subgroup of `P_α`, the modules `ind_{B⁻}^{P_α}` and `R¹ind_{B⁻}^{P_α}`, and `ind_{P_α}^G` of the latter; these are §0.9 (parabolic subgroups and inflation) and §0.8 (transitivity), and the line at 1286 lists neither. In §5.2 the last item, `ω_f ≅ 𝓔(χ)`, rests on the tangent bundle of `𝒫/P` in §3.1 and on the characters of `P` in §0.9; the line at 1345 lists neither. Adding `§§0.8 and 0.9` to the first and `§§0.9 and 3.1` to the second repairs it; no cycle arises, since both are earlier layers.

## N01 — Two theorem statements open with `letI`

`nonempty_tensor_derivedInduction_iso` (lines 498–500) and `nonempty_derivedInduction_top_iso_dual` (line 1717) install comodule structures by `letI` inside the statement, so a user of the theorem must reproduce the same terms. A named instance or an explicit `ComoduleCat.of` with the structure as an argument would state the same thing.

## N02 — Four library names are written without their namespace

In §1.1 (lines 642–643) and §1.2 (lines 664 and 668), `symmetricPowerIsoPushforwardTwistingSheaf`, `isZero_higherDirectImage_projection_of_rank_le`, `cohomologyOneDifferentialsLinearEquiv` and `cohomologyOneDifferentialsLinearEquiv_eq_relativeDifferentialsResidueTrace` appear bare; the contracts section gives the namespace of the first two, and writing it at the place of use helps a search.

## N03 — The `*Needs:*` paragraph of §0.9 ends with commentary

Lines 489–493 ("For the subgroups of a cocharacter Tau Ceti also has that `U` is normal … So the first item asks for `P = P_G(ν)`") are remarks, and every sentence of a `*Needs:*` paragraph is read as a prerequisite. Moving them into the *Route* paragraph keeps the content.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Summary 1 and §1.4, `θ_L` iso iff all `binom(d,i)` units | `d = 0, 1, 2, 3`; `p = 2`; `Y` empty | `d=2`: entries `1,2,1`, rank 2 mod 2; `d=3`: `1,3,3,1` units; map `x^[a]y^[b] ↦ binom(d,a)x^a y^b`; composite with norm `= d!` | holds | none |
| §0.11, `binom(d,i)` prime to `p` iff `d+1 = c p^k`, `1 ≤ c < p` | `d = 2, 3, p−1, p`; Lucas | digits of `d` all `p−1` below the top; `3 ≠ c·2^k`, `4 = 2²`, `p+1` impossible | holds; proved in Lean | none |
| §0.5 base change for complexes | `ℤ →p ℤ`; `k[t]/(t²)` with all `d = t`; `C^i` not flat | `H¹⊗M = M/p` both sides; `H⁰ = 0` against `𝔽_p`; `Z^i⊗M = Z^i(C⊗M)` from `B^{i+1}`, `C^{i+1}/B^{i+1}` flat | holds; both Checks true | none |
| §0.8 induction in all degrees | `H = 1`, `H = G`; `SL₂ ⊇ B⁻`, extension of class `p` | `ind V = 0`, `R¹ind V = ℤ/p` over `ℤ`; `ind = 𝔽_p` over `𝔽_p`; `Ext¹_B(ℤ, χ_{−2}) = H⁰(G, R¹ind χ) = ℤ` | holds; Jantzen 4.2, 4.5(c), 4.7(b), 4.8, 4.13(b) read | none |
| §1.3 duality | `d = 0`; `ℙ(W)`, `L = 𝒪(d)`; real conic, `L = ω⁻¹` | `R¹π_*𝒪(−d−2) = (Sym^d W)^∨ ⊗ (det W)^∨`; `h¹(ω²) = h⁰(ω⁻¹) = 3` | holds | none |
| §1.6 maps in the projective bundle formula | `r = 1`; `r = 2, d = 1`; twist by `N` | `r=1`: `κ_W = id` of `W^∨`; scalar `t` acts by `t⁻³` on `H¹(𝒪(−3))`; `κ_{W⊗N} = κ_W ⊗ N^{−r}` | holds; Stacks 01XX read | none |
| §2.1 exactness | `R = ℤ`, `G = 1`, `S = Spec 𝔽_p`; `R` a field | functor is `−⊗𝔽_p` on `0→ℤ→ℤ→ℤ/p→0`: not exact; pullback to `𝒫` is `𝒪_𝒫 ⊗_R V` | holds; Jantzen 5.11(a) read | none |
| §2.2 change of group, filtrations | `𝔾_m` and a line bundle; `GL₂`, `S` a curve | quotient `V/F^nV` flat gives injectivity over every `S` by §2.1 | holds; Jantzen 5.16(1) read | none |
| §2.3 linearizations | `H = 1`, `H = G`, `SL₂/B⁻` | sections `f(gb) = λ(b)⁻¹f(g)`; fundamental weight gives `𝒪(1)`, matching ReductiveGroups §10B `∇(λ)` | holds | none |
| §2.4 degree zero | `H = G`, `H = 1`, `SL₂/B⁻` | `Γ(ℙ¹, 𝒪(n))` of rank `n+1`, zero for `n < 0`; both sides `(fj)_*(𝒪_𝒫 ⊗ M)` on cofree | holds; Jantzen 5.10(3), 5.12(2)–(3), Alexandre 5.10 read | none |
| §2.5 all degrees | `G/H` affine; `SL₂/B⁻`, weight `−2` | `R¹ind χ_{−2} = R`; cofree sheaf is `j_*`, acyclic as `j`, `fj` affine | holds; Jantzen 5.13, 5.14 read | none |
| §2.6 bases that are not flat | `S = Spec 𝔽_p`, class-`p` extension; `V = χ` | `H⁰ = 𝔽_p` against `𝒫×^G ind V = 0`, with `R¹ind V = ℤ/p` not flat; `R¹ind χ = ℤ` free | holds; Andersen (1983) 1.18 read | none |
| §3.2 rank-one projections | `SL₂`, `PGL₂`, `SO₅`, `Sp₄` | `ω = 𝓛(−α)`, degree `−2`; `𝓛(λ)⊗ω^{d+1} = 𝓛(λ−(d+1)α) = 𝓛(s_α•λ)`; short coroot of `SO₅` is `2ε₂*` | holds; Demazure no. 6 read | none |
| §4.1 the numbers `D`, `D⁻` | `Sp₄` weights `(a,b)`; `SL₂`, `λ = 2, 3`, `p = 2` | `n_β = a−b+1, a+b+3, a+2, b+1`; `D(2) = 2`, `D(3) = 9`; `d = −n_α−1 = ⟨s_α•λ, α^∨⟩` | holds | none |
| §4.2 the shift | `SL₂`, `λ = 2` over `ℤ`; `λ = −2ρ`; singular `λ` | cokernel of `Γ²→Sym²` is `ℤ/2`; chain ends at `n_α = 0`, `d = −1`; `D⁻` divides along steps | holds; Andersen (1979b) 2.3(ii), 2.9, Andersen–Kulkarni §3.6 read | none |
| §4.3 and Summary 3, Bott's theorem | `μ = 0`; `GL_n`; `w₀•μ` | `D⁻(w₀•μ) = D(μ)`; `H^q(μ) ≅ H^{q+N}(w₀•μ) = 0` for `q > 0` by dimension `N` | holds | none |
| §4.5 with Kempf, sharpness, minimal weights | `SL₂`, `λ = −4`, `p = 2`; `SL₃`, `Sp₄`, `−2ρ`; `SL₂`, `μ = 1` | `ν = μ−iα` dominant since `⟨α, β^∨⟩ ≤ 0`; `SL₃`: `d = 0, 1, 0`, `D⁻ = 1`; `Sp₄`: value `−3` gives `2` | holds; Andersen (1983) (2.4), 2.6(iv), survey 5.8 read | C04 |
| §5.2 and Summary 4, Bott on `𝒫/P` | `ℙ²`, `Ω(1)`; `ω` on `ℙ^{r−1}`; Lagrangian Grassmannian | `λ+ρ = (0, r−1, …, 1)`: values `−1, …, −(r−1)`, `ℓ = r−1`, needs `(r−2)!`; `Ω_X`: `(2,−1)`, `ℓ = 1`, `D⁻ = 1` | holds | C04 |
| §5.4 groups that are not split | `Res_{K/k} SL₂`; Severi–Brauer | `H²` only, of dimension `(n+1)²`; rank `1` in degree `r−1` | holds; Demazure Remark 1, Tits 3.3, Ananyevskiy–Samokhin §2.3 read | none |
| §7.1 simple induced modules | `SL₂`, `n = p−1, p`; `GL_n`, `ε₁` | `𝓛(w₀•λ)^∨⊗ω = 𝓛(−w₀λ)`; `n_β(ε₁)` takes `1, …, n`, and `p+1` is not `c p^k`: admissible iff `p ≥ n` | holds; survey §4.1, Andersen–Kulkarni §3.4, Andersen (1983) 2.10, 4.1, 4.4, 4.7 read | none |
| §§7.2–7.3 and Summary 5 | `End(kⁿ)`; `Sp_{2r}` tensor powers; `SL₂`, `Λ = {1,3}`, `p = 2`; `SL₂`, `p = 3`, weight `8` | `⟨ε₁−ε_n+ρ, θ^∨⟩ = n+1`; `m+2r−1`; `dim ∇ ≥ ⟨λ, θ^∨⟩ + h − 1`; `7 ≠ c·3^k`; `Hom(∇(2), ∇(0)) ≠ 0` only outside `Λ` | holds | none |
| §1.2 the trace | real conic; `ℙ¹_R` | `ω_{pr₂}(δ)` has degree `−1`, so the connecting map is an isomorphism | holds; sign against Tau Ceti left open | C03 |
| Lean: `derivedInduction_of_latticeDotAction_mem_dominantChamber` | singular `x`; `w = 1` | `w•x` dominant forces `n_β ≠ 0`; degree is the number of inversions of `w`, equal to `#{β > 0 : n_β(x) < 0}` | agrees with §4.5 for `𝒫 = G` | none |
| Lean: `exists_iso_biproduct_induced`, `nonempty_baseChange_derivedInduction_iso` | local ring; `X` not affine | weight condition equals §7.2's `Λ`; the quotient scheme is kept, as §0.5 needs a bounded complex | agree with §§7.2, 2.6 | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | SchemeAndStackFoundations §§1.1 and 2.6 | yes | yes | descent of modules; quasi-coherent cohomology |
| 0.4 | StableReduction §0.1 | yes | yes | `Ω` over a base that is not affine, with base change |
| 0.5 | SchemeAndStackFoundations §2.6 | yes | yes | |
| 0.6 | SchemeAndStackFoundations §1.1; EquivariantIntersectionTheory §1.1 | yes | yes | linearization as `a^*L ≅ pr₂^*L` with cocycle |
| 0.7 | SchemeAndStackFoundations §§1.1, 1.1a and 1.15–1.16 | yes | yes | |
| 0.8 | ReductiveGroups §1.1 | yes | yes | cotensor induction for flat coalgebras, reciprocity; derived induction is not there |
| 0.9 | SchubertGeometry §1.0; ReductiveGroups §§7.3, 9D.4 and 9D.5 | yes | yes | §7.3 is over a field, used on fibres as the route says |
| 0.11 | DerivedModuleAlgebra §0.DP.2 | yes | yes | `Γ^d`, base change, symmetric tensors |
| 1.1 | SchemeKTheoryOperations §5.3; StableReduction §0.1; SchemeAndStackFoundations §§0.11, 1.1 and 2.6 | yes | yes | direct images of `𝒪(n)` with base change |
| 1.3 | SchemeKTheoryOperations §5.3 | yes | yes | |
| 1.6 | SchemeKTheoryOperations §5.3 | yes | yes | Koszul complex of `π^*E⊗𝒪(−1) → 𝒪` |
| 2.1 | AutomorphicBundles §0.4; SchemeAndStackFoundations §1.1 | yes | yes | arbitrary comodules give a quasi-coherent module; rank only for finite locally free |
| 2.2 | AutomorphicBundles §0.4 | yes | yes | same convention `(t,v) ∼ (tg, ρ(g)⁻¹v)` |
| 2.3 | AutomorphicBundles §0.4; EquivariantIntersectionTheory §1.4 | yes | yes | |
| 3.1 | SchubertGeometry §1.0; ReductiveGroups §§9D.4 and 9D.8; GroupSchemesOverABase §6.1; SchemeAndStackFoundations §1.1 | yes | yes | `Par_t`, ample `det(Lie P_univ)^*`; §9D.4 is written for an affine base |
| 3.2 | SchubertGeometry §§1.0, 2.1–2.2 and 3.1 | yes | yes | minimal parabolic projection, lines and degrees |
| 4.3 | SchemeAndStackFoundations §2.6; ReductiveGroups §10B | yes | yes | vanishing above the fibre dimension needs a locally Noetherian base; used over `ℤ[1/D]` |
| 4.4 | ReductiveGroups §§6.2 and 10B | yes | yes | |
| 4.5 | SchubertGeometry §§5.5–5.6; ReductiveGroups §§1.1 and 10B | yes | yes | dominant vanishing over every field |
| 5.2 | ReductiveGroups §§6.2 and 10B | yes | yes | |
| 5.3 | ReductiveGroups §§6.2 and 7.3 | yes | yes | |
| 5.4 | SchubertGeometry §1.0; ReductiveGroups §§9D.4–9D.5 | yes | yes | |
| 6.1 | LieGroups §§8.3–8.7 | yes | yes | `L_μ = E_{−μ}` is the negative-Borel `L(−w₀μ)`, as the conventions say |
| 6.2 | SchubertGeometry §§1.1 and 1.6; LefschetzPencilsAndVanishingCycles §2.1 | yes | yes | §1.6 is added by this pull request |
| 7.1 | SchemeAndStackFoundations §§2.6 and 2.20; ReductiveGroups §§9D.4 and 10B | yes | yes | Serre duality; socle, head and characters |
| 7.2 | ReductiveGroups §§1.1, 7.2 and 10B | yes | yes | |
| 7.3 | ReductiveGroups §§6.2 and 10B | yes | yes | |

- Source locators checked against the text: 53, in 12 sources (Andersen 1983 and 1979b, Andersen–Kulkarni, Andersen's survey, Jantzen 1985, Demazure 1968, Stacks, Alexandre, Ananyevskiy–Samokhin, Tits, Snowden–Wiles, Franjou–van der Kallen); all agree. Stacks 00RW sends `a db` to `a⊗b − ab⊗1`, as the sign remark of §0.4 says.
- Library declarations opened at the pin: `TauCeti.binaryFormDual` and `binaryFormDual_apply` in `TauCeti/NumberTheory/ModularForms/BinaryForms.lean` (the sign `(−1)^d` of §0.11 computed from them); 20 further cited names found at the pin, 15 not found (C01).
- Cross-roadmap citations resolved: 69 section citations in 27 `*Needs:*` lines, all found, on main or, for SchubertGeometry §1.6, at this head.
- Dependency check: 156 roadmaps, 811 edges, 0 problems. Section check: 0 findings.
- Elaboration of `Suggested.lean`: 57 `sorry` warnings, no other warning or error. One-tactic probe of the 57 open theorems: none closes. The dropped-binder leads for 71 declarations were compared with the README statements: each hypothesis is present (`hb`, `hN`, `hu` are arguments; the instances named are not needed by the declarations in question).
- Downstream use: Bott's theorem on `𝒫/P` (§5.2), 9 clauses: split `G` over `ℤ` → ReductiveGroups §9D.3; `P ⊇ B⁻` → §0.9; torsor → SchemeAndStackFoundations §1.15; `𝒫/P` a scheme → §§0.7, 3.1; `V_P(λ)` → §5.1; `𝓔(V)` → AutomorphicBundles §0.4; `R^q f_*` → Tau Ceti `higherDirectImage`; `D⁻(λ)`, `w`, `ℓ(w)` → §§0.10, 4.1; `∇_ℤ(w•λ)` → §4.5. In Lean only for `𝒫 = G` over a connected affine base, as the docstring says and for the reason it gives (AutomorphicBundles §0.4 has no Lean carrier).
- Downstream use: lattices for PotentialModularityAndCompatibleSystems §1.20 (§7.3), 6 clauses: discrete valuation ring and split `G` → ReductiveGroups §9D.3; `p`-small → §7.2; isotypic splitting → §7.2; `∇_𝒪(λ)` free with base change → §4.5; reductions simple → §7.1; dimensions → ReductiveGroups §10B. In Lean as `exists_iso_biproduct_induced` over a local ring.
- Filed text: none found.

Overlap check: read Resultants (open), ReductiveGroups, GroupSchemesOverABase and QuantumGroupsAtRootsOfUnity (main). Shared objects: induction in degree zero, `∇(λ)`, `Δ(λ)` — ReductiveGroups §§1.1, 10B, cited; `𝓛(λ)` on `G/B⁻` over a base — GroupSchemesOverABase §6.1, cited; simplicity of `∇(λ)` on the closed lowest alcove — QuantumGroupsAtRootsOfUnity §7.3 (and PotentialAutomorphyInfrastructure §0.4 for `GL_n`) own that case, this roadmap owns the statement for all admissible weights over a base and says so in its scope; nothing shared with Resultants.

Source independence: 12 passages compared with 7 sources, none shared; largest share Demazure (1968), 9 of about 75 locators (Andersen's four papers together 21); contents compared with Demazure (1968), nos. 1–11: independent (Layers 0, 2, 5, 6 and 7 have no counterpart there, and the order of §§1.1, 1.5, 3.2, 4.2, 4.3 is forced by their `*Needs:*` lines). Weyman and Andersen (1979a) could not be read.

Research link: §§7.2–7.3 are the decomposition and lattice statements Snowden–Wiles (arXiv:0908.1991, §§3.1–3.3, Proposition 3.5) use for bigness in compatible systems, and §§4.2–4.5 the integral form of Andersen (1979, 1983) and Andersen–Kulkarni (2008). Rests on the README's consumers section and on those texts, which I read.

Scope: mainstream mathematics — Demazure, Invent. Math. 5 (1968), and Andersen, Ann. Sci. École Norm. Sup. 12 (1979) and 16 (1983), state the headline theorems; venues read from the GDZ and Numdam copies. Bott, Ann. of Math. 66 (1957), as the README gives it. No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Andersen (1979a), Invent. Math. 51: the publisher's copy is paywalled and the GDZ listing of the volume did not show the article. Its locators (Lemma 1.2, Corollaries 1.3, 2.2 and 3.2, Lemma 2.3, Theorem 3.5) were not read; Jantzen 5.14 cites its §1.2 and the survey's Theorem 5.8 cites its Theorem 3.5 for the same statements.
- Weyman, *Cohomology of Vector Bundles and Syzygies*: no open copy. Theorem 4.1.8 (§5.2) and (4.2.1)–(4.2.2) (§1.4) were not read.
- Outside the sample and not opened: Conrad, Lan–Suh, Polo–Tilouine, Garibaldi–Guralnick–Nakano, Dhillon–Roy-Chowdhury, Jiang, Kuznetsov–Polishchuk, Lurie.
- Of the Tau Ceti names missing at the pin, eight were looked up on Tau Ceti's main branch; the others were not.

## Source issues

- none

## For the human reviewers

- The README and two docstrings name at least 37 Tau Ceti declarations that are on Tau Ceti's main branch but not at the commit pinned in `lake-manifest.json` (f98bd9c); see C01. Whether this merges before the pin moves is yours to decide.
- PotentialAutomorphyInfrastructure §§0.4 and 0.6, on main, become consumers of this new roadmap in the same pull request, and QuantumGroupsAtRootsOfUnity §7.3 states the closed-alcove case; `TauCetiRoadmap/HomogeneousBorelWeilBott/README.md` lines 1716–1725 describe the division.

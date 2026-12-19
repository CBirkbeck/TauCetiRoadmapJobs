# Review of ExtensionsAndCocyclesOfMeasurePreservingSystems (pull request #7210 at e29f8b0)
**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review, and the full pass over every statement found no new one. The four headline theorems that were missing are now stated in `Suggested.lean` and each was checked on instances; the eigenfunction item of §3.1 now carries its condition and is true. There are one small correction and three format notes, none blocking. A human should note that the source with the largest share of locators (Host–Kra 2005) could again not be read, so wording and arrangement were not tested against it.

## C01 — `exists_factorMap_comap_eq` states less than the realization item of §0.1 that it is named for

The realization item of §0.1 (lines 110–115) promises a factor on a compact metrizable space, on which `Γ` acts by homeomorphisms, with a factor map equivariant at every point. The Lean statement (`Suggested.lean`, lines 93–101) gives a standard Borel `Y` with a measurable action and `IsFactorMapSMul`, which is equivariance almost everywhere only. An implementer who proves the Lean statement has not proved the item, and the existence route of §0.2 uses the pointwise form. Either add the three clauses to the Lean statement (the route's `Y = Γ × ℕ → Bool` gives them directly), or say in its docstring that it is the measurable part of the item.

## N01 — The third Check of §0.1 should say "sum modulo 2"

On `Bool × Bool` (line 145) the sum of the coordinates read in `ℕ` takes three values with masses `1/4, 1/2, 1/4`, and the Check's claim "two points of mass `1/2`" then fails; it holds for the sum in `Bool`.

## N02 — The overview's dichotomy sentence names a σ-algebra on `X` for a subset of `X × X`

Lines 24–26 say an invariant set of the self-joining is measurable "with respect to the maximal compact extension of `Y` in `X`"; §2.4 states it for the product `𝒦(X | Y).prod 𝒦(X | Y)`. Say "the product of the maximal compact extension with itself".

## N03 — `IsQuasiCoboundary` is used by no statement of `Suggested.lean`

The file's own docstring says it keeps only the definitions its theorems need; this one (line 129) is needed by none. Drop it from the file, or state a target that uses it (the weak-mixing criterion of §3.1 would).

## Verified sound

Previous findings, at this head:

- R01 (four headline theorems absent from `Suggested.lean`): repaired. The file now states `exists_rotation_of_compact`, `exists_abelian_rotation_of_compact`, `isIsomorphicModNullSMul_iff_eigenvalueGroup_eq`, `exists_rotation_eigenvalueGroup_eq`, `isCompactOver_iff_exists_homogeneous`, `aeSMulInvariants_relativeIndependentJoining_le`, `ergodicSMul_relativeSelfJoining_iff` and `eqModNull_distalTower_iff`, and the module docstring lists every headline with its declarations ("The headline theorems of the README's overview are all statable at the pins").
- R02 (eigenfunction item of §3.1): repaired. The item now reads "with `χ : K̂` and `f ∈ L²(ν)` nonzero such that `f (g • y) * χ (α g y) = λ g * f y`"; the previous counterexample (`χ = 1`, `f = 1_[0,1/2)`) no longer satisfies it.
- C01–C07, N01, N02: all repaired (names aligned and placed at their items; the one-line declaration removed; the consumer sentence corrected; `Subgroup`, `IsClosed` and `OpenSubgroup` cited; Remark 5.6 cited in §4.1; "nontrivial ergodic rotation"; proposed names in prose; `Λ(α)_⊥`).
- The previous question on the route of the first item of §3.3 is answered by a computation: the projection `P` decomposes over the invariant map `p`, and for a transfer function `φ_w` of `μ_w` and `f_n → conj φ_w` in `L²(μ_w)` from the dense set, `ψ_(f_n) → conj φ_w`, so the sets `{ψ_f ≠ 0}` cover `μ_w`-almost everything. No question remains.

| statement | instances tried | values computed (one side / other side) | result | change |
|---|---|---|---|---|
| 0.1 realization (`exists_factorMap_comap_eq`) | shift on `Γ × ℕ → Bool` | `(h•h'•ω)(g,n)=ω(ghh',n)`; `π(h•x)(g,n)=[gh•x∈A_n]=(h•πx)(g,n)`; Lean has a.e. form only | holds; Lean weaker | C01 |
| 0.1 Check, `Bool × Bool` | sum in `ℕ` and in `Bool` | `ℕ`: masses `1/4,1/2,1/4`; `Bool`: `1/2,1/2` | holds for xor | N01 |
| 0.2 inverse limits | `ZMod (2^n)`, `+1`; constant sequence | limit `ℤ_[2]`, infinite, ergodic; constant gives `X_0` | holds | none |
| 0.3 cocycles, `B¹` Borel | one-point base; rotation, constant `c` | homs up to conjugacy; coboundary iff `c=e(na)`; `B¹` injective image of Polish quotient | holds | none |
| 0.3 `IsCocycle.exists_strict` | invariant null set, `β=1` on it | `β g =ᵐ α g`, identity at every point | holds | none |
| 0.4 skew products, `H_σ` | `g·(f⊗⟪v,σ·w⟫)`; `V_uV_v` | `f(gx)⟪σ(α)*v,σ(k)w⟫ ∈ H_σ`; `V_uV_v=V_(uv)` | holds | none |
| 0.5 free actions, Lemma C.8 form | `u•z=u²z`; `φ(j(y,k))=Φ(k⁻¹,j(y,1))` | stabilizer `{±1}`; `Φ(u,x)=φ(u•x)/φ(x)`; trivial-stabilizer set is `G_δ` | holds | none |
| 1.1 Kronecker factor, `measurableSet_kroneckerFactor_iff` | product of bounded compact vectors | `‖g(fh)−g'(fh)‖₂ ≤ ‖f‖∞‖gh−g'h‖₂+‖h‖∞‖gf−g'f‖₂`; closed under `L²` limits | holds | none |
| 1.2 rotations | `(z,z)` on the torus; `SO(3)/SO(2)` | closure is the diagonal, not ergodic; multiplicity 1 against 3 | holds | none |
| 1.3 `exists_rotation_of_compact` (headline) | one-point system; quotient σ-algebra on `K ⧸ L` | `K` trivial; saturated Borel preimage gives Borel set, so `m.map mk` is the intended measure | holds | none |
| 1.3 `exists_abelian_rotation_of_compact` (headline) | rotation by `a` | `range (χ ↦ χ∘c) = {e(na)}` = eigenvalues | holds | none |
| 1.3 `isIsomorphicModNullSMul_iff_eigenvalueGroup_eq` (headline) | `a`, `−a`, `2a`; one point | same set for `±a`, iso `x↦−x`; `e(a)∉{e(2na)}`; both sides true | holds | none |
| 1.3 `exists_rotation_eigenvalueGroup_eq` (headline) | `Z = dual of Λ`, `c g λ = λ g`; `Λ = ⊥` | annihilator of `range c` trivial, dense; eigenvalue of `χ_λ` is `λ`; trivial `Z` | holds | none |
| 1.3 `exists_rotation_kroneckerFactor` (headline) | weakly mixing `X` | `Z` trivial, `comap π = ⊥ =` Kronecker factor | holds | none |
| 1.4 `aeSMulInvariants_prod_le` | weakly mixing `X`; rotation square | sets `X×B`; `μ_s` image of `z↦(z,sz)`, `∫μ_s=m⊗m` | holds | none |
| 2.1 compact extensions | `Y×Bool`; Anzai; bounded generators | rank 2; Kronecker = first coordinate; `∑‖f_i‖²` invariant, so constant | holds | none |
| 2.2 `exists_mackeyGroup` (headline) | `M⊂M'`; point base | larger `M'` strengthens `B`-invariance, smaller strengthens `β∈M`: `M` pinned; `M=closure(range c)` | holds | none |
| 2.3 `isCompactOver_iff_exists_homogeneous` (headline) | Check `θ x=e(x)`; `Y=pt` | `e(−x−a)e(a)e(x)=1`, `H=⊥`; reduces to 1.3; action formula is an action by strictness | holds | none |
| 2.4 `ergodicSMul_relativeSelfJoining_iff` (headline) | swap over a point; `X=Y` | `μ×μ` on 4 points not ergodic, `𝒦=⊤≠⊥`; diagonal measure ergodic, `𝒦=⊤=comap id` | holds | none |
| 2.4 `aeSMulInvariants_relativeIndependentJoining_le` (headline) | `𝒦=Y` case | `Y⊗Y` sets on the joining come from `Y`, so trivial | holds | N02 (overview wording) |
| 2.4 `relKroneckerFactor_bot` | `𝓨=⊥`, non-ergodic | `⊥`-measurable = constants, modules = finite-dimensional invariant subspaces, span `H_c` | holds | none |
| 3.1 eigenfunction item | Anzai `χ=1`, `f=1_[0,1/2)`; `φ=1/f` | excluded by the new condition; `χ(α)=φ(gy)λ φ(y)⁻¹` | holds | none (R02 repaired) |
| 3.1 `ergodicSMul_skewProduct_iff_forall_character` | Anzai; constant `e(a)`; `(a,b)` | no `L²` solution for `n≠0`; `e(na)` coboundary; `e(nb)` not | holds | none |
| 3.2 `isCoboundary_iff_forall_character` (headline) | elaborated binders | countable `Γ`, standard Borel `Y`, second countable `K`, invariant `ν`, no ergodicity: Theorem 1.1 (a)–(c) | holds | none |
| 3.3 coboundary lemmas | `id` on two points; `λ` not an eigenvalue; route | `ρ=−1` not a coboundary; quotient `1`; `(h conj e)(gx)=α(h conj e)(x)` | holds | none |
| 3.4 invariant cocycle | connected `K`; compactness of `𝒢` | `K₀=K`; `𝒢/Circle → K` bijective between Polish groups, so open | holds | none |
| 4.1 `distalTower`, `exists_distalTower_succ_eq` | Anzai; weakly mixing | order 2; order 0; `η.card ≤ ℵ₀` | holds | none |
| 4.2 `eqModNull_distalTower_iff` (headline) | Anzai, `W=pt`; `W=X`; both directions | `⊥≠⊤` and `X×X` not ergodic: both false; `ξ=2` and diagonal ergodic: both true; tower of `𝓦` in `W` = tower in `X` when `𝓦=𝓓` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1, 0.2, 0.3, 0.4, 1.3, 2.1 | ClassicalErgodicTheory §0.1 | yes, this head | yes: factor maps, isomorphism mod 0 | |
| Conventions, 1.1, 3.3 | ClassicalErgodicTheory §0.2 | yes | yes: Koopman representation | |
| Conventions | ClassicalErgodicTheory §0.11 | yes | yes: toral factor maps, kept distinct | |
| 1.4, 2.1, 2.2, 2.4 | ClassicalErgodicTheory §0.8 | yes | yes: joinings, relatively independent products | |
| 2.4, 4.2 | ClassicalErgodicTheory §1.5 | yes | yes: relative weak mixing; "for an ergodic base it is equivalent to ergodicity of the relative self-product" | |
| 1.1, 1.3 | ClassicalErgodicTheory §2.3 | yes | yes: discrete spectrum, spectral form | |
| 0.2, 1.1, 1.4 | ClassicalErgodicTheory §2.4 | yes | yes: weak mixing, finite-dimensional part | |
| 1.4, 2.2, 2.3, 3.3 | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes | yes: ergodic decomposition of countable actions | |
| 1.3, 3.1, 3.2, 3.4 | LocallyCompactAbelianGroups §1.1 | yes | yes: dual group | |
| 1.2, 1.3, 3.1 | LocallyCompactAbelianGroups §1.2 | yes | yes: annihilators, written `S^⊥` and `T_⊥` | |
| 1.3, 3.4 | LocallyCompactAbelianGroups §1.5 | yes | yes: compact iff discrete dual | |
| 1.3, 3.2 | VonNeumannAlgebras §11.12 | yes | yes: Pontryagin duality | |
| Conventions | CompactGroups §0.1 (RepresentationTheory/CompactGroups) | yes | yes: Haar probability measure | |
| 0.4 | CompactGroups §§0.1, 5.2 (RepresentationTheory/CompactGroups) | yes | yes: Haar probability measure; density of representative functions | |
| 1.2 | CompactGroups §§0.1, 5.2 (RepresentationTheory/CompactGroups) | yes | yes: Haar probability measure; density of representative functions | |
| 2.2 | CompactGroups §5.2 (RepresentationTheory/CompactGroups) | yes | yes: density of representative functions | |

- Source locators checked against the text: 14. Jamneshan (arXiv v4): Theorems 1.1, 1.2, 5.3 with its proof, Remarks 4.2, 5.5 and the new 5.6 (Jam21 lines 66, 88, 1005, 1334, 1372, 1397, 1407–1410: countable length because `L²` is separable). Jamneshan–Tao, Moore–Schmidt: Theorems 1.1 (a)–(c), 1.6 (JT19 lines 50–58, 273). Jamneshan–Tao, Mackey–Zimmer: Theorems 1.6 (ii), 1.7 (JT20 lines 304–322, 334).
- Library declarations opened at the pin, Tau Ceti: `IsFactorMapSMul` (`Dynamics/Ergodic/Action/Factor.lean`), `IsIsomorphismModNullSMul`, `IsIsomorphicModNullSMul` (`…/IsomorphicModNull.lean`), `aeSMulInvariants` (`…/AEInvariants.lean`), `relativeIndependentJoining`, `relativeSelfJoining` (`…/Factor/RelativeProduct.lean`), `factorDisintegration`, `Ergodic.koopmanEigenvalues`, the two selection theorems, `Measure.exists_isProjectiveLimit_nat`. Mathlib: `OpenSubgroup`, `AddCommGrpCat.injective_of_divisible`, `tendsto_eLpNorm_condExp`, `PointwiseConvergenceCLM`, the `BooleanRing Bool` instance.
- Duplication: measurable cocycles, skew products, the Mackey group, Moore–Schmidt and the distal tower occur in no other roadmap on main or open; "Kronecker factor" and "Halmos–von Neumann" on main are ClassicalErgodicTheory §§0.11 and 2.3, cited and kept distinct.
- Cross-roadmap citations resolved: 14 sections of five roadmaps, all present at this head. Dependency check output: `depcheck: 49 roadmaps, 173 edges, 0 problem(s)`. No change outside the pull request's own folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives 20 `sorry` warnings and nothing else. The elaborated type of each of the 39 declarations was compared with its README statement; the three flagged for a dropped binder (`StrictCocycle`, `SkewProduct`, `SkewProduct.toProd`) are algebraic and need no σ-algebra, and the section binders of the three theorems on group extensions (`Countable Γ`, `StandardBorelSpace Y`, `SecondCountableTopology K`) are present. No change.
- Padding probe: each of the 20 sorried theorems was tried on a scratch copy with `rfl`, `infer_instance`, `simp` with the two unfolded definitions, and `constructor <;> simp`; none closed (19 kept `sorry`, one ran out of heartbeats).
- Automatic checks: all passed at this head. The pull request's title and description agree with the folder's change.
- Downstream use: Furstenberg–Zimmer, 7 clauses: countable `Γ` on a standard Borel space → Mathlib; ergodic `μ` → `ErgodicSMul`; factor σ-algebra → §0.1 `IsFactorAlgebra`; tower and stable level → §4.1 `distalTower`, `exists_distalTower_succ_eq`; realizing factor map → §0.1 `exists_factorMap_comap_eq`; relative weak mixing → ClassicalErgodicTheory §1.5, `TauCeti.relativeSelfJoining`; distality and uniqueness → §4.2 `eqModNull_distalTower_iff`. Stated in Lean.
- Downstream use: Kronecker factor as a rotation (HostKraSeminormsAndCubeMeasures), 6 clauses: commutative countable `Γ` → Mathlib; ergodic standard system → Mathlib; compact metrizable `Z` with Haar probability → `IsHaarMeasure`, CompactGroups §0.1; dense `c` → `DenseRange`; equivariant measure-preserving `π` → `MeasurePreserving`; `π⁻¹(Z)` = Kronecker factor modulo `μ` → §1.1, `EqModNull`. Stated in Lean.
- Downstream use: invariant sets of a product (HostKraSeminormsAndCubeMeasures), 4 clauses: two systems → Mathlib; diagonal action → `Prod.smul`; invariant σ-algebra → `TauCeti.aeSMulInvariants`; product of Kronecker factors modulo null sets → §1.1, `LEModNull`. Stated in Lean.

Overlap check: read ClassicalErgodicTheory, SubadditiveAndMultiplicativeErgodicTheorems, PolynomialOrbitsAndCubeGroups; factor maps, joinings, relative weak mixing and the spectral Halmos–von Neumann theorem are shared, owned by ClassicalErgodicTheory and cited here; nothing else is shared.

Source independence: 19 passages compared with 3 sources (the 14 locators above and five further passages: the §2.1 definitions, the §2.3 route, the §3.2 route, the §4.1 stabilization item and the docstring of `eqModNull_distalTower_iff`), none shared beyond forced phrasing; largest share HK05 (Host–Kra 2005), about 15 of 58 locators; its contents could not be read, so the comparison of contents was not made. Layer 3 cites its Appendix C lemmas roughly in their order, and §3.3 needs §3.2.

Research link: Layer 4 is the Furstenberg–Zimmer structure theory behind Furstenberg's ergodic proof of Szemerédi's theorem (Furstenberg 1977); Layers 0–3 (cocycle cohomology, Moore–Schmidt, the Kronecker factor) are inputs to Host and Kra's structure theorem (Host–Kra 2005, Appendix C). Rests on the README's references and on Jamneshan–Tao (Moore–Schmidt) §1.

Scope: mainstream mathematics — headline targets in Zimmer, Illinois J. Math. 20 (1976), two papers; Mackey, Illinois J. Math. 8 (1964); Host–Kra, Ann. of Math. 161 (2005); Moore–Schmidt, Proc. LMS 40 (1980). Venues verified from DOI landing pages (Project Euclid, Annals) and the Jamneshan–Tao bibliography; no source author matches kim-em.

## Not verifiable

- Host–Kra 2005 (§3.2, formulas (6) and (7), Appendix A.1, Lemmas C.1, C.2, C.5, C.6, C.8, C.9, Corollary C.4; targets 0.3, 0.5, 3.3, 3.4 of the sample): the DOI resolves to the Annals site, a host in no licence class.
- Host–Kra 2018, *Nilpotent Structures* (Ch. 3–5; targets 0.2, 0.4, 1.1, 1.2): AMS, no open copy.
- Zimmer 1976, *Extensions* (§3, Lemmas 3.3, 3.6, Theorems 3.5, 3.9, 4.3, Corollary 3.8; targets 0.4, 2.2, 2.3) and *Generalized discrete spectrum* (Theorems 7.3, 8.7, 9.11, Definitions 7.9, 8.4, Corollary 7.10, Proposition 8.6; target 2.4): Project Euclid landing pages, no PDF link.
- Mackey 1964, Theorem 1 (target 1.3) and Halmos–von Neumann 1942: no legal copy found.
- Moore–Schmidt 1980, Theorem 4.3 (target 3.2): Wiley returned HTTP 403; checked through Jamneshan–Tao, Theorem 1.1, which attributes it.
- Glasner 2003 (Ch. 9–10) and Furstenberg 1977, 1981: no open copy.

## Source issues

- none

## For the human reviewers

- Not tested: Host–Kra 2005, the source with the largest share of locators (about 15 of 58), could not be read (no host in a licence class), so its wording and its table of contents were not compared with the README.

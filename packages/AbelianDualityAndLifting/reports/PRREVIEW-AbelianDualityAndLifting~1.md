# Review of AbelianDualityAndLifting (pull request #9810 at 71c17c1)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of §§1.1–3.7 and all thirteen declarations of `Suggested.lean` were recomputed on degenerate and separating instances, and none failed. The file elaborates with `sorry` as its only warning, every supplier section cited on a `*Needs:*` line exists and states what is used, and the formal-library statuses in the sample match the cached files. There are three small corrections and one format note, none blocking. The first correction concerns a dependency the description leaves out: §3.5 cites a SchemeAndStackFoundations section that exists only in another open pull request. The second concerns two sentences of the description that the head contradicts. The third concerns a clause of §1.1 (e) that leaves its adjoint-pair hypothesis implicit. Two licence and source questions are left for a human; neither affects the verdict.

## C01 — §3.5 rests on a SchemeAndStackFoundations section that main lacks, and the description does not name the pull request that adds it

An implementer of §3.5 (b′) cannot find this input on main. If this pull request merges first, the citation points at nothing.

The route of (b′) (lines 679–681) uses `(F_X^e)^*L ≅ L^(⊗p^e)` for every line bundle on a scheme of characteristic `p`. It cites "SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres)". The same citation appears on the *Needs:* line of §3.5 (line 698), in the Layer 3 Dependencies (line 877), in the scope section (lines 1040–1041) and in the contract (line 1222). On main, SchemeAndStackFoundations Layer 0 ends at §0.32 and states nothing of the kind. Its §0.29 has the Frobenius maps but not their action on line bundles, and no other roadmap on main states that action as a target. The section exists only in the supplier addition of the open pull request that adds RankGapsOnThickCrosses (pull request 7685), as `### 0.35 Frobenius on line bundles, thickenings and fibres`, clause (a). Tau Ceti has only the affine one-fold case, `CommRing.Pic.mapRingHom_frobenius`.

The description says that the pull requests that must merge first are those in its merge order. That order lists 4629, 6991, 8015 and 8589, and not 7685. Because the citation names the section by its title rather than by an id, nothing else in the pull request records the dependency. The repair is to name that pull request in the description as one that must merge first. Once it has merged, cite the section by its id, §0.35, on those four lines.

## C02 — Two sentences of the description do not describe the head

- "every dual pair is identified with Tau Ceti's dual abelian scheme": Tau Ceti at the pin has no dual abelian scheme. The module docstring of `Suggested.lean` says so, and that is why 2.4 (comparison) is not stated there. §2.4 (comparison) identifies a dual pair with the dual abelian scheme of AbelianSchemesAndArithmeticModuli §A2.2, which is a roadmap target. Would read "… is identified with the dual abelian scheme of AbelianSchemesAndArithmeticModuli".
- "(new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)": the change also appends one theorem, `AbelianScheme.isClopen_setOf_isIso_baseChange`, to the `Suggested.lean` of AbelianSchemesAndArithmeticModuli, for its new §A1.10. Would add "and one declaration in AbelianSchemesAndArithmeticModuli's `Suggested.lean`".

## C03 — The kernel clause of §1.1 (e) holds only for an adjoint pair `(f, g)`, which the sentence leaves implicit

An implementer who states the clause as written gets a false lemma. The clause is at line 208: "if `P` is biadditive and `j : H → E` is a kernel of `g`, then `(f × j)^*Q = 0`". Take `P = 0` on `E × E` (biadditive), `Q = pr₁^*O(0)` on `E × E`, `f = id` and `g = [2]`. Then `(f × j)^*Q` restricts to `O(0)` on `E × {0}`, of degree 1, so it is not `0`.

With `(f, g)` adjoint the clause holds: `(f × j)^*Q = (1 × g∘j)^*P = (1 × 0)^*P = 0`. The formal library's lemma takes the adjoint pair as a hypothesis (OAI26lib, AbelianVarieties/PairAdj.lean, `PairAdj.killed`, whose first argument is `h : PairAdj P Q f g`). The surrounding "so `g` is determined by `f`" shows that this was meant. Writing "if `(f, g)` is an adjoint pair, `P` is biadditive and `j : H → E` is a kernel of `g`, then …" makes it exact. The filed text (§1 (e), board issue 45396) has the same wording, and this repair only states its hypothesis.

## N01 — Two paths in the provenance section break the section's own path rule

Line 905 says that paths are under lean/OAI/AlgebraicGeometry/FunctionFieldBSD unless they begin with NumberTheory. Line 955 then writes "PadicHeights/Gluing.lean" and "PadicHeights/IntegralFrame.lean". FunctionFieldBSD has no PadicHeights folder: these files are under NumberTheory/Transcendence/PeriodRelations/PadicHeights. Writing them in full would let a reader find them.

## Verified sound

### Adversarial table

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 (b) `IsBiadditive` | `P = 0`; `P = pr₁^*O(0)` on `E × E` | `0 = 0 + 0` in both identities; `P(id, 0) = O(0)`, degree 1, while biadditivity forces `0` | separates the two | none |
| 1.1 (c), (e) `([n],[n])` for integer `n` | `n = −1`, Poincaré `P` on `E` | `P(−x, y) = −P(x, y) = P(x, −y)`; library `adj_n` takes `n : ℕ` | true; library form is `n ≥ 0`, as said | none |
| 1.1 (e) kernel clause | `P = 0`, `Q = pr₁^*O(0)`, `f = id`, `g = [2]` | literal: degree 1 on `E × {0}`, not `0`; adjoint: `(1 × g∘j)^*P = 0` | holds for adjoint pairs only | C03 |
| 1.1 (g) tangent modules | `𝔾_m`; `μ_p` over an `𝔽_p`-algebra; `[2] + [3]` | `(1+bε)(1+b′ε) = 1+(b+b′)ε`, `a·(1+bε) = 1+abε`; `(1+bε)^p = 1`; `2b + 3b = 5b` | true | none |
| 1.1 Checks (empty base, zero group) | `S = ∅`; `G = H = S = ℙ¹_k` | `Pic(∅) = 0`; biadditive `P = P(0, id) = 0`, while `O(1)` has degree 1 | true | none |
| 1.2, `finrank_cohomology_one_eq_dim` | `Spec k`; `E`; `E₁ × E₂`; `E × α_p`; `𝔾_a` | `0=0`; `1=1`; `2=2`; `1·p + 1·0 = p > 1` (not smooth); `0 < 1` (affine) | true; hypotheses needed | none |
| 2.3, fourteen clauses | `[2]` on `E`; `[2]∘[3]`; Frobenius `F` of `E`; `E → E²`; `E² → E` | deg 4 in every char; `36 = 4·9`; `[K(E) : kK(E)^p] = p`; finite, `dim B = 2 > 1`; surjective, `dim A = 2 > 1` | true; IsogenySpec has 14 fields, as listed | none |
| 2.4, `exists_dual` | `Spec k`; `E` | `D = Spec k`, `P = 0`, `Q = Q(0, id_B) = 0`, unique `g = 0`; `D = E^∨`, `dim 1 = 1` | true | none |
| 2.4, `IsUniversalPairing` without biadditivity | `A = Spec k`, `D = E`, `P = O(0)` | `g = 0` gives `0`; `g ≠ 0` gives `O(ker g) ≠ 0`; `P(0, id) = O(0) ≠ 0`; dims `1 ≠ 0` | universal but not duality; Lean carries `IsBiadditive` | none |
| 2.4, universality excludes isogenies | `2P = (1×[2])^*P` on `E × E` | `(1×g)^*(2P) = P` forces `[2]g = 1`, `4·deg g = 1` impossible | `2P` not universal | none |
| `isUniversalPairing_swap` | `E` with Poincaré `P` | `P^t` is the Poincaré class of `E^∨` under biduality `κ` | true | none |
| `exists_polarisation` | `E`, `L = O(0)`; `Spec k` | `t_a^*O(0) = O([−a])`, `f(a) = O([−a]−[0])`; `a ↦ O([a]−[0])` solves it for `−L` (degree −1); `0 = 0` | sign pinned | none |
| 2.4 (diagonal), (cube) | `E`, `L = O([a])` with `2a ≠ 0` | `[2]^*L = 3L + [−1]^*L`, degrees `4 = 3 + 1`; Tau Ceti `ParallelogramLaw` would need `[2]^*L = 4L`, i.e. `2a = 0` | cube ≠ parallelogram, as the Check says | none |
| `isUniversalPairing_of_baseChange` | `K = k`; `P` the Poincaré class times 2 | hypothesis equals conclusion; `2P_K` classifier `[2]`, degree 4, hypothesis false | consistent | none |
| 3.5 (b′), `exists_verschiebung_adjunction` | `n = 0`; `A = D = S`; pullback along `1 × F_D` | `V = F⁻¹`: both sides `P`; `P = 0`; after `1 × F_D` both sides `pⁿP`; difference a character trivial on `0 × ker F`, hence `0` | true | none |
| 3.5 (c′), `exists_verschiebung_isogeny` | `g = 0`; `E/𝔽_p`, `n = 1, 2` | rank `1 = p⁰`; `deg V = p`, `p·p = deg [p]`; `deg V = p²`, `p²·p² = deg [p²]` | true | none |
| 3.6 (e) and Conventions (iii)–(iv) | `y` of order 3; `n = 1`; `A = D = S` over `𝔽₃`; `frameTorsor` | frames of `L` have weight-one functions `Γ(L⁻¹)`, row at `y` is `E_(−y)`; `z = y`; `#𝔾_m(𝔽₃) = 2`; `φ ↦ φ∘g⁻¹` gives `E_y` | true; ExtensionSpec matches | none |
| 3.7 (b), `isClopen_dualityLocus`, `IsDualPair` | `E/ℤ_(p)` with `P`, `(1×[p])^*P`, two copies; `S = ∅`; `x ↦ px` on `𝔾_a/ℤ_(p)` | `U = S`; degree `p²` on both fibres, `U = ∅`; first copy; `∅`; iso on generic fibre only: open, not closed | clopen for abelian schemes; properness needed | none |
| `pairingBaseChange`, `fibreAt` | `u = id`; residue fibres of `E/ℤ_(p)` | `P_T` is `P` under the canonical iso; fibres `E_ℚ`, `E_(𝔽_p)` of dimension `1, 1` | true | none |

### Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | open head (8589) | yes | Lie algebra, good groups, `finrank_tangentSpace_eq_dim` |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | representing predicate (b), (c) (i), (ii), (iv), (v) |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | open head (8015) | yes | projective morphisms, as in Conventions |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes | abelian varieties of the statement file |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.1 | main | yes | carrier, points API, field adapters |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | (1) universal functions |
| 1.1 | AbelianSchemesAndArithmeticModuli §A1.2 | main | yes | commutativity (2) |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | Poincaré bundle, dual map |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.10 | main | yes | `Pic⁰ = ker(L ↦ φ_L)` |
| 1.1 | JacobianChallenge §E.2 | main | yes | projectivity |
| 1.1 | JacobianChallenge §E.4 | main | yes | `(f × 1)^*P_B ≅ (1 × f^∨)^*P_A` |
| 1.1 | FunctorOfPoints §4.4 | main | yes | local representability |
| 1.1 | FunctorOfPoints §5.1 | main | yes | `tangentSpace` through dual numbers |
| 1.1 | SchemeAndStackFoundations §3.15 | this branch | yes | kernel of reduction, `Hom_R(s^*ω_G, R)` |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | (c) (iv) |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3 | open head | yes | `Pic⁰` represents (smoothness not asserted there; supplied by §A2.1) |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.4 | open head | yes | `Lie(D) ≅ H¹(X, O_X)` |
| 1.2 | AbelianSchemesAndArithmeticModuli §A2.1 | main | yes | (2) `Pic⁰` smooth of the relative dimension |
| 1.2 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | field comparison |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.1 | main | yes | surjectiveHom_flat |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | (1) |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.1 | main | yes | degree as function-field degree, multiplicativity |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.3 | main | yes | images |
| 2.3 | GroupSchemesOverABase §4.9 | main | yes | `exists_flat_closedImmersion_factorization` |
| 2.3 | GroupSchemesOverABase §4.10 | main | yes | `etale_zsmul_id`, connected or not |
| 2.3 | GroupSchemesOverABase §5.6 | this branch | yes | `[n]` étale, any base |
| 2.3 | ModularCurves §0.2 | main | yes | killed by rank |
| 2.3 | ModularCurves §0.10 | main | yes | fppf quotient |
| 2.3 | JacobianChallenge §E.7 | main | yes | `[n]` finite locally free, étale criterion |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | (c) (ii), (iv), (v), (d) |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3 | open head | yes | existence |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.4 | open head | yes | tangent space |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 | open head | yes | (b) splitting |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes | duality predicate |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.1 | main | yes | relative dimension locally constant |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.5 | main | yes | cube, `[2]^*L ≅ L³ ⊗ [−1]^*L` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.1 | main | yes | smooth `Pic⁰` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | dual, biduality, products |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.3 | main | yes | `(id × φ_L)^*P` Mumford bundle |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.4 | main | yes | `deg φ_L = χ(L)²` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.5 | main | yes | polarizations |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.10 | main | yes | `NS` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.11 | this branch | yes | duality locus clopen |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | (1) |
| 2.4 | AbelianSchemesAndArithmeticModuli §A6.5 | main | yes | Poincaré reducibility |
| 2.4 | AbelianSchemesAndArithmeticModuli §A6.16 | main | yes | `NS(A)` torsion-free |
| 2.4 | JacobianChallenge §E.1 | main | yes | cube over a field |
| 2.4 | JacobianChallenge §E.2 | main | yes | projective, so ample `L` |
| 2.4 | JacobianChallenge §E.3 | main | yes | dual of dimension `dim A` |
| 2.4 | JacobianChallenge §E.5 | main | yes | `φ_L`, polarizations |
| 3.5 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | (1) |
| 3.5 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | dual maps, base change of the dual |
| 3.5 | AbelianSchemesAndArithmeticModuli §A3.5 | main | yes | dual isogeny with Cartier-dual kernel |
| 3.5 | AbelianSchemesAndArithmeticModuli §A3.14 | this branch | yes | characters of the kernel |
| 3.5 | AbelianSchemesAndArithmeticModuli §A6.1 | main | yes | `deg f^∨ = deg f` |
| 3.5 | ShimuraCompactifications §6.18 | main | yes | `F`, `V`, uniqueness for smooth `G` |
| 3.5 | ShimuraCompactifications §6.19 | this branch | yes | `n`-fold maps, rank `p^(ng)` |
| 3.5 | HodgeTateAndCanonicalSubgroups §0.27 | main | yes | `V_A = (F_(A^∨))^∨`, agreement with 6.18 |
| 3.5 | SchemeAndStackFoundations §0.29 | main | yes | `isUniversalHomeomorphism_relativeFrobenius` |
| 3.5 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | open head of 7685 only (§0.35) | yes, there | C01 |
| 3.6 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | (1) |
| 3.6 | AbelianSchemesAndArithmeticModuli §A1.2 | main | yes | rigidity |
| 3.6 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | Poincaré bundle |
| 3.6 | AbelianSchemesAndArithmeticModuli §A2.3 | main | yes | biextension identities |
| 3.6 | AbelianSchemesAndArithmeticModuli §A2.12 | this branch | yes | biextensions, rows, lifting criterion |
| 3.6 | AbelianSchemesAndArithmeticModuli §A3.5 | main | yes | `β` convention |
| 3.6 | AbelianSchemesAndArithmeticModuli §A7.2 | main | yes | weight-`χ` functions are sections of `c(χ)` |
| 3.6 | AbelianSchemesAndArithmeticModuli §A7.10 | this branch | yes | `∂`, divisibility, splitting |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | (c) (v) |
| 3.7 | AbelianSchemesAndArithmeticModuli §A1.10 | this branch | yes | iso locus clopen |
| 3.7 | AbelianSchemesAndArithmeticModuli §A2.11 | this branch | yes | duality locus clopen |

Downstream use: the class of the dual (§2.4, filed headline; `exists_dual`, `IsUniversalPairing`), 9 clauses: field → Mathlib `Field`; `A`, `B`, `D` → Tau Ceti `AbelianVariety`; class on `A × D` → Tau Ceti `LineBundleClass` of the `Over` fibre product; biadditive → `IsBiadditive` (§1.1 (b)); homomorphism → Mathlib `IsMonHom`; universal → `IsUniversalPairing`; dimension → `AbelianVariety.dim`; duality → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b) through §2.4 (characterisation); dual pair over `Spec k` → `IsDualPair` (the statement `IsDualPair (ofAbelianVariety A) (ofAbelianVariety D) P` elaborates against the file).

Downstream use: the Frobenius–Verschiebung adjunction (§3.5 (b), (b′)), 8 clauses: `S` with `p = 0` → Mathlib `Γ(S, ⊤)`; `A`, `D` → Tau Ceti `AbelianScheme`; commutativity → `IsCommMonObj` (AbelianSchemesAndArithmeticModuli §A1.2 (2)); twist → Mathlib `Over.pullback` along Tau Ceti `Scheme.iterateFrobenius`; `F` → Tau Ceti `iterateRelativeFrobeniusCommGrpHom`; `V` → §3.5 (a) with ShimuraCompactifications §6.19 (unique); biadditive → `IsBiadditive`; `P′` → `pairingBaseChange`.

Downstream use: the extension criteria (§3.6 (e), filed headline), 7 clauses: biextension and row extension → AbelianSchemesAndArithmeticModuli §A2.12 with §3.6 (a), (d); transposed biextension → §A2.12 (exchange); dual pair → §1.1 (b); `A[n]` → kernel of `[n]` in Tau Ceti `CategoryTheory.CommGrp.instPreadditive`; characters → homomorphisms to `𝔾_m`; divisibility and splitting → AbelianSchemesAndArithmeticModuli §A7.10 (2), (3); sign → Conventions (iii)–(iv). Not statable: no biextension carrier in Mathlib or Tau Ceti at the pins (grep), as the docstring says.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, NeronModelsAndHeights, AbelianDualityOnToriPartII, AbelianSchemesAndArithmeticModuli (main), TateShafarevichFiniteness and ModularCurves. The dual abelian scheme and Poincaré bundle belong to AbelianSchemesAndArithmeticModuli §A2.2 and are cited here. The representing predicate belongs to DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 and is cited here. Biextensions by `𝔾_m` belong to AbelianSchemesAndArithmeticModuli §A2.12, added by this pull request. The class of the dual and the tangent modules belong to this roadmap, and NeronModelsAndHeights and AbelianDualityOnToriPartII cite it for them. TateShafarevichFiniteness shares nothing, and ModularCurves shares only §§0.2 and 0.10, which are cited.

- Source locators checked against the text: OAI26lib DualSpec (16 fields), IsogenySpec (14), HopSpec, FrobSpec, VerschSpec, ExtensionSpec, PairSpec, Bi, PairAdj, RelativeFrobenius/Versch; OAI26TCD Prop. 13.2 (pp. 62–63), §13.2.2 (p. 64), Lemma 13.7 (p. 65), §13.3.1 (p. 68), §13.4.1 (p. 70); EGA4-4 Cor. 17.9.5 (p. 80), Cor. 18.12.6 (p. 182); Stacks Lemma 28.5.10 (Tag 054F). All as cited.
- Library declarations: all 65 qualified names in the README found at the pins; opened `AbelianVariety.dim`, `finrank_tangentSpace_eq_dim`, `InvertibleSheaf.trivial`, `cohomologyBaseModule`, `ParallelogramLaw`, `isIsogeny_iff_isFinite_and_surjective`, `flat_of_surjective`, `frameTorsor`, `instPreadditive`, `mapRingHom_frobenius`, `iterateFrobenius_pullback`.
- Cross-roadmap citations resolved: 71 *Needs:* citations (table above); consumers NeronModelsAndHeights, CrystalsAndSyntomicWindowsPartIII, AbelianDualityOnToriPartII cite ids this README has.
- Automatic checks: gate passed every check; dependency check `depcheck: 157 roadmaps, 1031 edges, 0 problem(s)`; section check `0 finding(s)` (DivisorClasses parts read at their open heads); supplier-gap check passed.
- Elaboration: `lake env lean` on a copy with `#check @` for all 13 declarations: only the 8 `sorry` warnings; every elaborated type carries its README hypotheses (`[Field k]`, `[Algebra k K]`, `[Fact p.Prime]`, `hS`, both `IsCommMonObj`, `SmoothOfRelativeDimension g`, `IsBiadditive P`); nothing changed.
- One-tactic probe (`rfl | simp | infer_instance | trivial | decide`) on all 8 theorems: none closes; no padding. Statements of 3.7 (a) (filed form) and 2.4 (pair) against the file's definitions elaborate.
- `metadata.toml`: `topic = "math.AG"`, `core = true` (algebraic geometry, core).
- Filed text: 12 sections compared (Scope, Statuses, Instance arguments, Conventions, §§1–7 with Additions 1–8, The manuscript); departures: none. The two rows `corrected: F01` (Checks of filed §1 and §6) hold; the filed forms of (étale multiplication), (fibrewise criterion), (multiplication), §5 (b), (c), §6 and §7 are kept as special cases of the general forms.

Source independence: 15 passages compared with 4 sources (OAI26lib 10 files, OAI26TCD 2, EGA4-4 2, Stacks 1), none shared beyond formulas and declaration names; largest share OAI26lib, 69 of 78 locators; contents compared with OAI26lib's folder tree: independent (the layers draw on several folders each, and the order 1.1 → 1.2, 2.3 → 2.4 → 3.5, 3.6, 3.7 is the one the *Needs:* lines force; the clauses inside §§2.3 and 2.4 follow the field order of two library classes, see the human reviewers' section). SGA7VII could not be read.

Research link: §§2.4, 3.5 and 3.6 are the duality, Frobenius–Verschiebung and biextension inputs to the route to the function-field Birch–Swinnerton-Dyer formula in OpenAI (2026), OAI26lib; OAI26TCD, Proposition 13.2 and §13.2.2, uses polarisations and the Poincaré biextension. Rests on the README's Summary and on source files read here.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the published-mathematics, personal and fit tests: OAI26lib (unrefereed) carries the filed headlines (DualTheory, AVUpper/AVLower, FVAdjunction, VerschDegree, ExtensionCriteria, PairSpreadTheory, files read). Field: algebraic geometry. Authors: OpenAI, Grothendieck–Dieudonné; none match the pull request's author. Lowest rung: Tau Ceti's `AbelianScheme`, `LineBundleClass`.

## Not verifiable

- SGA7VII (SGA 7 I, Exposé VII): recorded as uncertified in the manifest, no legal text read; it is cited only for AbelianSchemesAndArithmeticModuli §A2.12.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib is Apache-2.0 (filed licence section). §§2.3 and 2.4 list their clauses in the field order of its classes `IsogenyTheory` and `DualTheory` (IsogenySpec.lean, DualSpec.lean), as filed; the References entry is the only attribution.
- SGA7VII could not be read legally; the definition of a biextension in AbelianSchemesAndArithmeticModuli §A2.12, which cites it, was not compared with its text.

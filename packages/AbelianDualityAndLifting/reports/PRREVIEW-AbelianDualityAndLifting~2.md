# Review of AbelianDualityAndLifting (pull request #9810 at 71c17c1)
**Verdict:** accepted

**Summary.** Accepted: no finding. The head is the one the previous review read, so its three small corrections and its format note are not repaired and are repeated below. Every statement of §§1.1–3.7 and all thirteen declarations of `Suggested.lean` were recomputed on degenerate and separating instances without a failure; the file elaborates with `sorry` as its only warning, and every supplier section cited on a `*Needs:*` line exists and states what is used, except the one of C01, which exists only in another open pull request. Three small corrections and one format note, none blocking; two licence and source questions are left for a human.

## C01 — §3.5 rests on a SchemeAndStackFoundations section that main lacks, and the description does not name the pull request that adds it

An implementer of §3.5 (b′) cannot find this input on main, and if this pull request merges first the citation points at nothing.

The route of (b′) (lines 677–681) uses `(F_X^n)^*c = pⁿ·c` for every class `c` on a scheme with `p = 0`, and cites "SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres)"; the same citation stands on the *Needs:* line of §3.5 (line 698), in the Layer 3 Dependencies (line 877), in the scope section (lines 1040–1041) and in the contract (lines 1222–1224). On main, Layer 0 of SchemeAndStackFoundations ends at §0.32 and has no section of that title; its §0.29 has the Frobenius maps and not their action on line bundles. The section is `### 0.35 Frobenius on line bundles, thickenings and fibres`, clause (a), in the supplier addition of the open pull request that adds RankGapsOnThickCrosses (pull request 7685). Tau Ceti has only the affine one-fold case, `CommRing.Pic.mapRingHom_frobenius`.

The description says that the pull requests that must merge first are those of its merge order, which lists 4629, 6991, 8015 and 8589 and not 7685; the citation carries no id, so nothing else records the dependency. Name that pull request in the description as one that must merge first, and once it has merged cite the section as §0.35 on those lines.

## C02 — Two sentences of the description do not describe the head

- "every dual pair is identified with Tau Ceti's dual abelian scheme": the pinned Tau Ceti has no dual abelian scheme (no declaration of a dual or a Poincaré bundle under its AbelianScheme and AbelianVariety folders, and the module docstring of `Suggested.lean` says so). §2.4 (comparison) identifies a dual pair with the dual abelian scheme of AbelianSchemesAndArithmeticModuli §A2.2, a roadmap target. Would read "… with the dual abelian scheme of AbelianSchemesAndArithmeticModuli".
- "(new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)": the change also appends one theorem, `AbelianScheme.isClopen_setOf_isIso_baseChange`, to the `Suggested.lean` of AbelianSchemesAndArithmeticModuli, for its new §A1.10. Would add "and one declaration in AbelianSchemesAndArithmeticModuli's `Suggested.lean`".

## C03 — The kernel clause of §1.1 (e) holds only for an adjoint pair `(f, g)`, which the sentence leaves implicit

Read by itself, the clause at line 208, "if `P` is biadditive and `j : H → E` is a kernel of `g`, then `(f × j)^*Q = 0`", is false: with `P = 0` on `E × E`, `Q = pr₁^*O(0)` on `E × E`, `f = id` and `g = [2]`, the class `(f × j)^*Q` restricts to `O(0)` on `E × {0}`, of degree 1. With `(f, g)` adjoint it holds: `(f × j)^*Q = (1 × g∘j)^*P = (1 × 0)^*P = 0`. The surrounding sentence is about the adjoint pair `(f, g)` and the Check of the section uses it so, and the formal library's lemma takes the pair as a hypothesis (OAI26lib, AbelianVarieties/PairAdj.lean, `PairAdj.killed`, first argument `h : PairAdj P Q f g`). Writing "if `(f, g)` is an adjoint pair, `P` is biadditive and `j : H → E` is a kernel of `g`, then …" makes the clause exact. The filed text (§1 (e), board issue 45396) has the same wording; the repair states its hypothesis and changes nothing else.

## N01 — Two paths in the provenance section are not written as its own rule says

Line 905 says that paths are under lean/OAI/AlgebraicGeometry/FunctionFieldBSD unless they begin with NumberTheory; lines 955–956 then write "PadicHeights/Gluing.lean" and "PadicHeights/IntegralFrame.lean", which lie under NumberTheory/Transcendence/PeriodRelations/PadicHeights. Writing them in full lets a reader find them.

## Verified sound

### Earlier remarks at this head

The previous review had no finding. Its C01 ("SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres)", line 698), C02 (the two description sentences), C03 ("if `P` is biadditive and `j : H → E` is a kernel of `g`", line 208) and N01 (lines 955–956) are not repaired: the folder and the description are unchanged. Each was checked again and is repeated above.

### Adversarial table

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 (b) `IsBiadditive` | `P = 0`; `P = pr₁^*O(0)` on `E × E`; `A = Spec k` | `0 = 0 + 0`; `P(id, 0) = O(0)`, degree 1 against forced `0`; on `Spec k × B`, `Q = 2Q` gives `Q = 0` | separates | none |
| 1.1 (c), (e) `([n], [n])` | `n = −1`, `n = 0`, Poincaré `P` on `E` | `P(−x, y) = −P(x, y) = P(x, −y)`; `P(0, y) = 0 = P(x, 0)`; library `adj_n` has `n : ℕ` | true | none |
| 1.1 (e) kernel clause | `P = 0`, `Q = pr₁^*O(0)`, `f = id`, `g = [2]` | literal: degree 1 on `E × {0}`; adjoint: `(1 × g∘j)^*P = 0` | holds for adjoint pairs | C03 |
| 1.1 (f) unique `g` | `B = ℤ/2` (not connected); `B = α_p` | `Q` on `A × {1}` primitive, so in `Pic⁰`: `g` exists; additivity in `y` alone makes the classifying map additive | true; connectedness harmless | none |
| 1.1 (g) tangent modules | `𝔾_m`; `μ_p` over `𝔽_p`-algebra; `[2] + [3]` | `(1+bε)(1+b′ε) = 1+(b+b′)ε`, `a·(1+bε) = 1+abε`; `(1+bε)^p = 1`; `2b + 3b = 5b` | true | none |
| 1.1 Checks | `S = ∅`; `G = H = S = ℙ¹_k`; `P = 0` on `E × E` | `Pic(∅) = 0`; biadditive forces `0`, `O(1)` has degree 1; rows all `0`, so `y ≠ 0` and `0` share a row | true | none |
| 1.2, `finrank_cohomology_one_eq_dim` | `Spec k`; `E`; `E₁ × E₂`; `E × α_p`; `𝔾_a` | `0 = 0`; `1 = 1`; `2 = 2`; `1·p + 1·0 = p > 1`; `0 < 1` | true; smooth and proper both needed | none |
| 2.3, fourteen clauses | `[2]` on `E`; `[2]∘[3]`; Frobenius of `E`; `E → E²`; `E² → E`; `[2]` on `𝔾_a/𝔽₂` | degree 4; `36 = 4·9`; `[K(E) : kK(E)^p] = p`; finite with `2 > 1`; surjective with `2 > 1`; zero map | true; IsogenySpec has 14 fields in the forms listed | none |
| 2.4, `exists_dual` | `Spec k`; `E` | `D = Spec k`, `P = 0`, every biadditive `Q` on `B` is `0`, unique `g = 0`; `D = E^∨`, `1 = 1` | true | none |
| 2.4, `IsUniversalPairing` both ways | Poincaré `P₀`; `P = O(0)` on `Spec k × E`; `2P₀` on `E × E` | existence by classifying map, uniqueness by rescaling; `g^*O(0) = O(ker g) ≠ 0` for `g ≠ 0`, universal with `1 ≠ 0` dimensions; needs `[2]g = 1`, `4·deg g = 1` | universal ⇔ duality only with biadditivity, as stated | none |
| `isUniversalPairing_swap` | `E` with Poincaré class | `P^t` is the Poincaré class of `E^∨` under biduality | true | none |
| `exists_polarisation`, (diagonal), (cube) | `E`, `L = O(0)`; `L = O([a])`, `2a ≠ 0`; `Spec k` | `φ(a) = t_a^*L − L = O([−a] − [0])`; degrees `4 − 2 = 2`; cube at `x = y`: `4 + 0 = 2 + 1 + 1`; parallelogram would need `2a = 0` | sign pinned; cube is not parallelogram | none |
| `isUniversalPairing_of_baseChange` | `K = k`; `2P₀` | hypothesis is conclusion; classifier `[2]` of degree 4 after every extension, hypothesis false | consistent | none |
| 3.5 (a), Checks | `n = 0`; `𝔾_m`; `𝔾_a`; `α_p` | `F = c⁻¹`, `V = c`; `x ↦ x^p`, `V = 1`; `V = 0 = [p]`; `F = 0 = [p]`, every `V` works | true; smoothness needed for uniqueness | none |
| 3.5 (b′), `exists_verschiebung_adjunction` | `n = 0`; `A = D = S`; pull back along `1 × F_D` | both sides `P`; `0 = 0`; left `(1 × [pⁿ])^*P = pⁿP`, right `F_abs^*P = pⁿP`; difference classified by `m` with `m∘F_D = 0`, `F_D` epi, so `0` | true over every base | none |
| 3.5 (c′), (d), `exists_verschiebung_isogeny` | `g = 0`; `E/𝔽_p`, `n = 1, 2`; `n = 0` | rank `1 = p⁰`; `p·p = p²`, `p²·p² = p⁴ = deg[p²]`; `V = id`, rank 1 | true | none |
| 3.6 (e) and Conventions (iii)–(iv) | `n = 1`; `A = D = S` over `𝔽₃`; `y` of order 3; Ext sequence | `z = y`; row extension `𝔾_m` with points `1, 2`; frames have weight-one functions `Γ(L⁻¹)`, so `E_(−y)`; `Hom(A[n], 𝔾_m) → A^∨(S) → A^∨(S) → Ext¹(A[n], 𝔾_m)` exact | true; matches ExtensionSpec | none |
| 3.7 (b), `isClopen_dualityLocus`, `IsDualPair` | `E/ℤ_(p)` with `P₀`, with `(1 × [p])^*P₀`, two copies; `S = ∅`; `x ↦ px` on `𝔾_a/ℤ_(p)`; a valuation ring | `U = S`; degree `p²` on both fibres, `U = ∅`; first copy; `∅`; open not closed; `ℓ^m`-torsion kernel finite étale of constant rank, so isomorphy specialises | clopen for abelian schemes | none |
| `pairingBaseChange`, `fibreAt` | `u = id`; residue fibres of `E/ℤ_(p)` | `P_T = P` under the canonical isomorphism; fibres of dimension `1, 1` | true | none |

### Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | open head | yes | Lie algebra, good groups, line classes |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | (b) representing; (c) (i), (ii), (iv), (v) read |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | open head | yes | projective morphisms, as in Conventions |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes | notions of the statement file |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.1 | main | yes | carrier, field equivalence |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | (1) `O_T → (π_T)_*O` an isomorphism |
| 1.1 | AbelianSchemesAndArithmeticModuli §A1.2 | main | yes | commutativity |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | Poincaré bundle, dual homomorphism |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.10 | main | yes | `Pic⁰` as a kernel |
| 1.1 | JacobianChallenge §E.2 | main | yes | projectivity |
| 1.1 | JacobianChallenge §E.4 | main | yes | dual homomorphism |
| 1.1 | FunctorOfPoints §4.4 | main | yes | schemes as functors of points |
| 1.1 | FunctorOfPoints §5.1 | main | yes | tangent space through dual numbers |
| 1.1 | SchemeAndStackFoundations §3.15 | this branch | yes | kernel of reduction, `Hom_R(s^*ω_G, R)`, naturality, base change |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | (c) (iv) |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3 | open head | yes | representability |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.4 | open head | yes | tangent space is `H¹` |
| 1.2 | AbelianSchemesAndArithmeticModuli §A2.1 | main | yes | `Pic⁰` smooth |
| 1.2 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | dual |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.1 | main | yes | surjectiveHom_flat |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | (1) rank `|n|^(2g)`, étale where `n` invertible |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.1 | main | yes | degree, multiplicativity |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.3 | main | yes | images |
| 2.3 | GroupSchemesOverABase §4.9 | main | yes | `exists_flat_closedImmersion_factorization` |
| 2.3 | GroupSchemesOverABase §4.10 | main | yes | `etale_zsmul_id` for smooth `G`, connected or not |
| 2.3 | GroupSchemesOverABase §5.6 | this branch | yes | `[n]` étale over any base |
| 2.3 | ModularCurves §0.2 | main | yes | killed by rank |
| 2.3 | ModularCurves §0.10 | main | yes | fppf quotient, exactness |
| 2.3 | JacobianChallenge §E.7 | main | yes | multiplication over a field |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | (c) (ii), (iv), (v), (d) |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3 | open head | yes | existence |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.4 | open head | yes | tangent space |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 | open head | yes | splitting of finite homomorphisms |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes | duality predicate |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.1 | main | yes | relative dimension locally constant |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.5 | main | yes | cube, `[n]^*L` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.1 | main | yes | smooth `Pic⁰` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | dual, biduality, products |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.3 | main | yes | Mumford bundle |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.4 | main | yes | `deg φ_L = χ(L)²` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.5 | main | yes | polarizations |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.10 | main | yes | Néron–Severi group |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.11 | this branch | yes | duality locus, classifying homomorphism an isomorphism over it |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | (1) |
| 2.4 | AbelianSchemesAndArithmeticModuli §A6.5 | main | yes | Poincaré reducibility |
| 2.4 | AbelianSchemesAndArithmeticModuli §A6.16 | main | yes | torsion-freeness |
| 2.4 | JacobianChallenge §E.1 | main | yes | cube |
| 2.4 | JacobianChallenge §E.2 | main | yes | projectivity, ample `L` |
| 2.4 | JacobianChallenge §E.3 | main | yes | dual abelian variety |
| 2.4 | JacobianChallenge §E.5 | main | yes | polarisations |
| 3.5 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | (1) |
| 3.5 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | dual maps, base change |
| 3.5 | AbelianSchemesAndArithmeticModuli §A3.5 | main | yes | dual isogeny, `β` |
| 3.5 | AbelianSchemesAndArithmeticModuli §A3.14 | this branch | yes | trivial pullback gives a character of the kernel |
| 3.5 | AbelianSchemesAndArithmeticModuli §A6.1 | main | yes | degrees |
| 3.5 | ShimuraCompactifications §6.18 | main | yes | `F`, `V`, uniqueness for smooth `G` |
| 3.5 | ShimuraCompactifications §6.19 | this branch | yes | `n`-fold maps, rank `p^(ng)`, uniqueness |
| 3.5 | HodgeTateAndCanonicalSubgroups §0.27 | main | yes | `V_A = (F_(A^∨))^∨` |
| 3.5 | SchemeAndStackFoundations §0.29 | main | yes | `isUniversalHomeomorphism_relativeFrobenius` |
| 3.5 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | open head of pull request 7685 only, as §0.35 | yes, there | C01 |
| 3.6 | AbelianSchemesAndArithmeticModuli §A0.3 | main | yes | (1) |
| 3.6 | AbelianSchemesAndArithmeticModuli §A1.2 | main | yes | rigidity |
| 3.6 | AbelianSchemesAndArithmeticModuli §A2.2 | main | yes | Poincaré bundle |
| 3.6 | AbelianSchemesAndArithmeticModuli §A2.3 | main | yes | biextension identities |
| 3.6 | AbelianSchemesAndArithmeticModuli §A2.12 | this branch | yes | biextensions, row extensions, (1)–(3) |
| 3.6 | AbelianSchemesAndArithmeticModuli §A3.5 | main | yes | `β` convention |
| 3.6 | AbelianSchemesAndArithmeticModuli §A7.2 | main | yes | extensions by tori |
| 3.6 | AbelianSchemesAndArithmeticModuli §A7.10 | this branch | yes | `∂`, (2) divisibility, (3) splitting over `[n]` |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | (c) (v) |
| 3.7 | AbelianSchemesAndArithmeticModuli §A1.10 | this branch | yes | isomorphism locus open and closed |
| 3.7 | AbelianSchemesAndArithmeticModuli §A2.11 | this branch | yes | duality locus open and closed |

Downstream use: the class of the dual (§2.4, the filed headline; `exists_dual`, `IsUniversalPairing`), 9 clauses: field → Mathlib `Field`; `A`, `B`, `D` → Tau Ceti `AbelianVariety`; class on `A × D` → Tau Ceti `LineBundleClass` of the `Over` product; biadditive → `IsBiadditive` (§1.1 (b)); homomorphism → Mathlib `IsMonHom`; universal → `IsUniversalPairing`; dimension → `AbelianVariety.dim`; duality → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b) through §2.4 (characterisation); dual pair over `Spec k` → `IsDualPair` (a probe statement `IsDualPair (ofAbelianVariety A) (ofAbelianVariety D) P` elaborates against the file).

Downstream use: the Frobenius–Verschiebung adjunction (§3.5 (b), (b′)), 8 clauses: `S` with `p = 0` → Mathlib `Γ(S, ⊤)`; `A`, `D` → Tau Ceti `AbelianScheme`; commutativity → `IsCommMonObj` (AbelianSchemesAndArithmeticModuli §A1.2); twist → Mathlib `Over.pullback` along Tau Ceti `Scheme.iterateFrobenius`; `F` → Tau Ceti `iterateRelativeFrobeniusCommGrpHom`; `V` → §3.5 (a) with ShimuraCompactifications §6.19; biadditive → `IsBiadditive`; `P′` → `pairingBaseChange`; `(F_X^n)^*c = pⁿc` → SchemeAndStackFoundations §0.35 at the open head only (C01).

Downstream use: the extension criteria (§3.6 (e), filed headline), 7 clauses: biextension and row extension → AbelianSchemesAndArithmeticModuli §A2.12 with §3.6 (a), (d); transposed biextension → §A2.12 (exchange); dual pair → §1.1 (b); `A[n]` → kernel of `[n]` in Tau Ceti `CategoryTheory.CommGrp.instPreadditive`; characters → homomorphisms to `𝔾_m`; divisibility and splitting → AbelianSchemesAndArithmeticModuli §A7.10 (2), (3); sign → Conventions (iii)–(iv). Not statable: no biextension carrier in Mathlib or Tau Ceti at the pins, as the docstring says.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII, NeronModelsAndHeights, AbelianSchemesAndArithmeticModuli (main), ModularCurves; searched every open head and main for the thirteen declaration names. The dual abelian scheme and Poincaré bundle belong to AbelianSchemesAndArithmeticModuli §A2.2 and the representing predicate to DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2, both cited here; biextensions belong to AbelianSchemesAndArithmeticModuli §A2.12, added by this pull request; the class of the dual and dual pairs belong to this roadmap, which NeronModelsAndHeights cites for them; ModularCurves shares only §§0.2 and 0.10, cited. No declaration name is declared elsewhere.

- Source locators checked against the text: OAI26lib DualSpec (16 fields), IsogenySpec (14), HopSpec, FrobSpec, VerschSpec, ExtensionSpec, PairSpec, PairAdj; OAI26TCD Proposition 13.2 with proof (printed pp. 62–63), §13.2.2 (p. 64), Lemma 13.7 with proof (p. 65), §13.3.1 (p. 68), §13.4.1 (p. 70); EGA4-4 Corollaire 17.9.5 (printed p. 80), 18.12.6 (p. 182); Stacks Lemma 28.5.10 (Tag 054F). 15 locators, all as cited.
- Library declarations opened at the pins: Mathlib `Scheme.Hom.finrank` (Morphisms/FlatRank.lean), `IsFinite.iff_isIntegralHom_and_locallyOfFiniteType` (Morphisms/Finite.lean), `isBilimitOfTotal` (Preadditive/Biproducts.lean); Tau Ceti `GroupScheme.degree`, `degree_eq_finrank`, `degree_pos`, `finrank_hom_hom_left`, `degree_comp` (GroupScheme/Degree.lean), `factorisationDual` with both composites, `AbelianVariety.flat_of_surjective`, `isIsogeny_of_surjective_of_dim_eq`; 30 further names located in the files the README gives. No dual abelian scheme, biextension or Verschiebung of an abelian scheme at the pins.
- Cross-roadmap citations resolved: 71 *Needs:* citations (table above), 70 on main, at the two DivisorClasses open heads or on this branch, one at another open head (C01). The consumers named exist as open pull requests or board packages.
- Automatic checks: every check of the worker passed; the dependency check gives `depcheck: 162 roadmaps, 1083 edges, 0 problem(s)`; the section check gives `sections: 0 finding(s)`, the two DivisorClasses roadmaps read at their open heads.
- Elaboration: `lake env lean` on a copy with `#check @` for all 13 declarations: no error, `sorry` the only warning of the statements; every elaborated type carries its README hypotheses (`[Field k]`, `[Algebra k K]`, `[Fact p.Prime]`, `hS`, both `IsCommMonObj`, `SmoothOfRelativeDimension g`, `IsBiadditive P`); nothing changed.
- One-tactic probe (`rfl | simp | infer_instance | trivial | decide`) on the 8 theorems: none closes; no padding.
- `metadata.toml`: `topic = "math.AG"`, `core = true`.
- Filed text: 12 sections compared (Scope, Statuses, Instance arguments, Conventions, §§1–7 with Additions 1–8, The manuscript); departures: none. The rows `corrected: F01` (Checks of filed §1 and §6) hold; the filed forms of (étale multiplication), (fibrewise criterion), (multiplication), §5 (b), (c), §6 and §7 stand as the stated special cases of the general forms.

Source independence: 15 passages compared with 4 sources (OAI26lib 8 files, OAI26TCD 4 passages, EGA4-4 2, Stacks 1), none shared beyond formulas and declaration names; largest share OAI26lib, 69 of 84 locators; contents compared with OAI26lib's folder tree: independent (each layer draws on several folders, and the order 1.1 → 1.2, 2.3 → 2.4 → 3.5, 3.6, 3.7 is forced by the *Needs:* lines; the clauses of §§2.3 and 2.4 stand in the field order of two library classes, see the human reviewers' section). SGA7VII could not be read.

Research link: §§2.4, 3.5 and 3.6 are the duality, Frobenius–Verschiebung and biextension inputs of the route to the function-field Birch–Swinnerton-Dyer formula in OpenAI (2026), OAI26lib; OAI26TCD, Proposition 13.2 and the proof of Lemma 13.7, uses polarisations and the Poincaré biextension. Rests on the README's Summary and on source files read here.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the published-mathematics, personal and fit tests: OAI26lib (unrefereed) carries the filed headlines (DualTheory, AVUpper/AVLower, FVAdjunction, VerschDegree, ExtensionCriteria, PairSpreadTheory, files read). Field: algebraic geometry. Authors: OpenAI, Grothendieck–Dieudonné; none match the pull request's author. Lowest rung: Tau Ceti's `AbelianScheme`, `LineBundleClass`.

## Not verifiable

- SGA7VII (SGA 7 I, Exposé VII): recorded as uncertified, no legal text read; it is cited only for AbelianSchemesAndArithmeticModuli §A2.12.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib is Apache-2.0 (filed licence section). §§2.3 and 2.4 list their clauses in the field order of its classes `IsogenyTheory` and `DualTheory` (IsogenySpec.lean, DualSpec.lean), as filed; the References entry is the only attribution.
- SGA7VII could not be read legally; the definition of a biextension in AbelianSchemesAndArithmeticModuli §A2.12, which cites it, was not compared with its text.

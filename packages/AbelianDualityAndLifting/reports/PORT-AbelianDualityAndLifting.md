# PORT-AbelianDualityAndLifting

- Branch: `roadmap/abelian-duality-and-lifting`, created at `f6a3e90` (main `8c4420f` plus the worker's supplier-additions commit).
- Head commit: `71c17c1b78390c12bd432ef54404dfddcba81d7a` ("AbelianDualityAndLifting: roadmap (README, Suggested.lean, metadata)").
- Files: `TauCetiRoadmap/AbelianDualityAndLifting/README.md`, `TauCetiRoadmap/AbelianDualityAndLifting/Suggested.lean`, `TauCetiRoadmap/AbelianDualityAndLifting/metadata.toml`. Nothing outside the folder is changed by this commit.

## Build

`lake build TauCetiRoadmap.AbelianDualityAndLifting.Suggested`:

    Build completed successfully (10422 jobs).

8 warnings, all `declaration uses \`sorry\`` (lines 98, 118, 125, 136, 148, 165, 184, 207): one per theorem. No other warning, no error.

## Gate

    gate AbelianDualityAndLifting: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)

Dependency direction (`gate --depcheck … --movable`):

    depcheck: 157 roadmaps, 1031 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Needs of the sections (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
    sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

The end goal is the Birch–Swinnerton-Dyer theorem over global function fields: for every abelian variety `A` over a global function field `K`, `Ш(A/K)` is finite, the order of `L(A, s)` at `s = 1` is the rank of `A(K)`, and the leading coefficient is the predicted one, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One of those inputs, that the formula follows once one primary part of `Ш(A/K)` is finite, is derived in AbelianDualityAndLiftingPartII and the later roadmaps of the family, the FunctionFieldLeadingTerms roadmaps writing its route. This roadmap gives that route the duality theory of abelian varieties and abelian schemes in the form it takes. Over an arbitrary base it builds pairings of commutative groups as line-bundle classes on fibre products, with biadditivity, rows, faithfulness, dual pairs, adjoint pairs and tangent modules through dual numbers. Over a field it proves `h¹(A, O_A) = dim A`, the isogeny theorems and the dual, characterised as a biadditive class through which every biadditive class on `A × B` factors uniquely; the dual has the same dimension, is exchanged by transposition, carries polarisations `P(x, f y) = (x + y)^*L − x^*L − y^*L`, and duality descends along field extensions. Over a base of characteristic `p` it proves the adjunction `(1 × V)^*P = (F × 1)^*P′` of Frobenius and Verschiebung for every biadditive class, and that the Verschiebung of an abelian scheme of relative dimension `g` is an isogeny of degree `p^(ng)`. It also builds biextensions by `𝔾_m`, with the two extension criteria for dividing points and realising characters of `A[n]`, and proves that the locus where a biadditive class is a duality is open and closed. The general statements these rest on are added to their owners: five sections of AbelianSchemesAndArithmeticModuli (the isomorphism and duality loci, biextensions, line bundles with trivial pullback along an isogeny, the boundary map on `A[n]`), iterated Frobenius and Verschiebung in ShimuraCompactifications, multiplication by an invertible integer in GroupSchemesOverABase, and tangent modules of a group scheme over a base in SchemeAndStackFoundations.

## Roadmaps this one depends on that are still pull requests

- DivisorClassesOnSurfacesOverFiniteFieldsPartII (§§1.1, 1.2, 2.3, 2.4 and 3.6), earlier in the merge order.
- DivisorClassesOnSurfacesOverFiniteFields (§§10.1 and 10.4; §§10.6 and 10.7 named in the provenance section only), earlier in the merge order.
- RankGapsOnThickCrosses, earlier in the merge order (entry 174 against 552): its pull request adds the section of SchemeAndStackFoundations Layer 0 "Frobenius on line bundles, thickenings and fibres" (§0.35 at that head), whose clause (a) `(F_X^e)^*L ≅ L^(⊗p^e)` §3.5 (b′) cites by layer and title. Main's SchemeAndStackFoundations has no such section; the citation follows the accepted package, which cites it this way because the id differs between that pull request's head and its board package. That pull request should merge first.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the rule: eight headline theorems (§1.2 `finrank_cohomology_one_eq_dim`; §2.4 `exists_dual`, `isUniversalPairing_swap`, `exists_polarisation`, `isUniversalPairing_of_baseChange`; §3.5 `exists_verschiebung_adjunction`, `exists_verschiebung_isogeny`; §3.7 `isClopen_dualityLocus`) and the five definitions they need (`IsBiadditive`, `pairingBaseChange`, `fibreAt`, `IsUniversalPairing`, `IsDualPair`), all with real bodies on pinned carriers. There is no sorry'd data, no `set_option`, no padding, and the imports are six modules of the pins. The docstring names §3.6 (e) (no carrier for biextensions or row extensions at the pins), §2.4 (comparison) and the last clause of §1.1 (e) (no dual abelian scheme at the pins) as not statable. The file is byte-identical to the package's. The Summary's four headlines were compared with it: the three statable ones are stated, and the fourth (extension criteria) is named as not statable.

Signature check: `#check @name` for all 13 declarations was appended temporarily, elaborated with the `lake build` above, read and removed. Every elaborated type carries the hypotheses of its README statement: `[Field k]`, `[Algebra k K]`, `[Fact p.Prime]`, `(p : Γ(S, ⊤)) = 0`, the two `IsCommMonObj` instances of the adjunction, `[SmoothOfRelativeDimension g A.toOver.hom]`, and `IsBiadditive P` wherever the README asks for it. Nothing was dropped by a section variable, and nothing changed.

## Edits of the port (README)

- **Summary.** Rewritten from the package's own statements, adding no claim and staying under the README's own wording. It was shortened from 685 to 594 words: the four headlines keep their hypotheses, and the neighbours paragraph and the guide to the layers were condensed. "The planned AbelianDualityAndLiftingPartII … the planned FunctionFieldLeadingTerms roadmaps" became "AbelianDualityAndLiftingPartII … the FunctionFieldLeadingTerms roadmaps" (timeless).
- **C01 of the accepted review** (§3.5 Checks): "`n = 0`: `F = V = 1`" → "`n = 0`: `F_c = c⁻¹`, `V_c = c` and `V_c ∘ F_c = 1 = [p⁰]`; for `c` the identity, `F = V = 1`", agreeing with the route.
- **C02 of the accepted review** (§3.5 opening): the claim that `F_c` is finite, surjective and universally injective for every `G` (separated, of finite type) was supported only by sources for smooth `G`. It now gives its support. `F_c` is the iterated relative Frobenius followed by the isomorphism of the twist with `H`, a universal homeomorphism (SchemeAndStackFoundations §0.29 for the one-fold map; Tau Ceti `AlgebraicGeometry.Scheme.Hom.isUniversalHomeomorphism_iterateRelativeFrobenius`, `Frobenius/UniversalHomeomorphism.lean:148`, for the `n`-fold one). It is hence surjective, universally injective and integral, and finite as it is locally of finite type (Mathlib `AlgebraicGeometry.IsFinite.iff_isIntegralHom_and_locallyOfFiniteType`, `Morphisms/Finite.lean:102`). The rank statement stays restricted to smooth `G`. The §3.5 *Needs:*, the Layer 3 Dependencies and the Mathlib, Tau Ceti and SchemeAndStackFoundations contracts name the three additions.
- **N01 of the accepted review** (Downstream consumers): "§§1.1, 1.1 (a) and (g), 2.4, 3.6 and 3.6 (c)" → "§§1.1, 2.4 and 3.6".
- **Timeless wording**: "Planned roadmaps of the same family" → "Later roadmaps of the same family" (Downstream consumers); "the planned roadmaps under Downstream consumers" → "the later roadmaps …" (scope). Several of them (NeronModelsAndHeights, AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartIII and PartIV) are now open pull requests. Their citations of this roadmap (§§1.1 (a), (b), (g), 2.3, 2.4, 3.5 (a)–(c), 3.6 (a), (d), (e)) all name ids this README has.
- **Supplier citations by id**: the eight supplier units are on this branch (commit `f6a3e90`) under the ids the package gave them: AbelianSchemesAndArithmeticModuli §§A1.10, A2.11, A2.12, A3.14, A7.10, GroupSchemesOverABase §5.6, SchemeAndStackFoundations §3.15 and ShimuraCompactifications §6.19, each heading checked. The *Needs:* lines of §§1.1, 2.3, 2.4, 3.5, 3.6 and 3.7 cited them as "<Roadmap> Layer X (its section §…, on …)"; they now cite the sections directly ("AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A2.3, A2.12, A3.5, A7.2 and A7.10"). This makes no layer-wide edge. The Dependencies paragraphs already cited them by id.
- `metadata.toml`: `topic = "math.AG"`, `core = true`, as the package and as AbelianSchemesAndArithmeticModuli on main. Algebraic geometry is a core area.

The README already had the required order (Summary, Conventions, Layers 1–3, Downstream consumers, a provenance section, Scope and ownership, Exact supplier contracts, References); no section was moved.

## Supplier replacements and duplication removals

- No restatement of a supplier was found to delete. The package already cites seven clauses of §2.3 and two of §2.4 to pinned Tau Ceti declarations or supplier sections. It also cites the module structure of tangent modules to SchemeAndStackFoundations §3.15, and (a) of §3.5 for `n ≥ 1` to ShimuraCompactifications §6.19.
- Pinned Tau Ceti (`f98bd9c`), grepped by object: no biextension, no dual abelian variety or Poincaré class (`PicardFunctor/PicZero` is the curve-degree Picard functor), no Verschiebung beyond elliptic curves, no statement of `h¹(A, O_A) = dim A`, and no isomorphism or duality locus of abelian schemes. Pinned Mathlib (`9a422c5`): none of these either.
- Roadmaps on main and the open roadmap pull requests, searched (`roadmaps grep`) for row extensions, dual pairs, the duality locus, biextensions, `h¹(A, O_A) = dim` and the Frobenius adjunction. The hits are other objects (Howe dual pairs in RiemannHypothesisForDirichletLFunctions and MetaplecticAutomorphicForms, extensions in RepresentationTheory and RankTestsAndBlockApproximation) or this roadmap's consumers and suppliers already cited (AbelianDualityOnToriPartII, AbelianSchemesAndArithmeticModuli §A2.12). The closest roadmaps of the overlap list were read for scope: DivisorClassesOnSurfacesOverFiniteFieldsPartII (the representing predicate, Picard representability and tangent spaces, cited), NeronModelsAndHeights (cites this roadmap as the owner of the class of the dual and of tangent modules), AbelianDualityOnToriPartII (a consumer), AbelianSchemesAndArithmeticModuli (the relative dual, Poincaré bundle and the five new sections, cited). On ownership against AbelianSchemesAndArithmeticModuli §A4.4, which has the exterior structure of `R^iπ_*O_A`, and §A4.2, which uses `Lie(A^∨) ≅ R¹π_*O_A` in a construction: neither states `h¹(A, O_A) = dim A` as a target. §1.2 keeps it and the README already names §A4.4 as the wider statement. No object has two owners. This roadmap owns §1.1 over a general base, §1.2, the new clauses of §2.3, §2.4 in its universal-pairing form, §3.5 (b′)–(d), the biextension coordinates and extension criteria of §3.6 and §3.7, as the Scope section says.
- Every library name in code font in the README (65 qualified names) was checked at the pins in the file the contracts give. All exist. The first grep reported `TauCeti.AlgebraicGeometry.AbelianVariety.toImage_imageι` missing; this was an artefact of the pattern on `ι`, and the name is at `AbelianVariety/Image.lean:116`. The citation resolver lists six cross-roadmap citations as found nowhere (§§A1.10, A2.11, A2.12, A3.14, A7.10, SchemeAndStackFoundations §3.15). It reads main without this branch's supplier commit; the headings are present on the branch.

## Unresolved

- The citation of the SchemeAndStackFoundations Layer 0 section on Frobenius on line bundles, thickenings and fibres depends on the open pull request that adds RankGapsOnThickCrosses (above). If that section moves or is retitled before merging, the citation in §3.5, the Layer 3 Dependencies, the scope and the SchemeAndStackFoundations contract follow it.
- SGA7VII (cited by AbelianSchemesAndArithmeticModuli §A2.12 through this README's references) could not be read by the review, as before. OAI26lib was not reopened in this port; the statuses rest on the review's reading of its specification files at the manifest's commit.

## Supplier citations checked (changed sections)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §3.15 | this branch (`f6a3e90`) | yes | kernel of reduction, `Hom_R(s^*ω_G, R)`, naturality, base change |
| 2.3 | GroupSchemesOverABase §5.6 | this branch | yes | `[n]` étale on a smooth commutative group scheme over any base, `n` invertible |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.11 | this branch | yes | classifying homomorphism an isomorphism over an open and closed locus |
| 3.5 | AbelianSchemesAndArithmeticModuli §A3.14 | this branch | yes | characters of the kernel of an isogeny |
| 3.5 | ShimuraCompactifications §6.19 | this branch | yes | `V_n F_n = [pⁿ] = F_n V_n`; rank `p^(ng)`, uniqueness for smooth `G` |
| 3.5 | SchemeAndStackFoundations §0.29 | main | yes | relative Frobenius a universal homeomorphism (`isUniversalHomeomorphism_relativeFrobenius`) |
| 3.5 | SchemeAndStackFoundations Layer 0 (section on Frobenius on line bundles, thickenings and fibres) | open head of the pull request adding RankGapsOnThickCrosses, §0.35 | yes | (a) `F^*L ≅ L^{⊗p^e}` for a scheme of characteristic `p` |
| 3.6 | AbelianSchemesAndArithmeticModuli §§A2.12 and A7.10 | this branch | yes | biextension laws, row operations, lifting criterion; boundary map, divisibility, splitting over `[n]` |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A1.10 and A2.11 | this branch | yes | isomorphism locus open and closed; duality locus |

## Adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `IsBiadditive` (1.1 (b)) | `P = 0` on `E × E`; `P = pr₁^*O(0)` | `0 = 0·0` in both identities; biadditivity forces `P(id, 0) = 0`, while `deg pr₁^*O(0)|_(E×0) = deg O(0) = 1` | `0` biadditive, `pr₁^*O(0)` not | none |
| `pairingBaseChange` | `u = id_S`; `S = ∅` | class transported along the canonical `G ×_S H ≅ G ×_S H`, equal to `P`; `Pic(∅) = 0` | source `Pic(G ×_S H)`, target `Pic(G_T ×_T H_T)` | none |
| `fibreAt` | `E/ℤ_(p)` at both points | elliptic curves over `ℚ` and `𝔽_p`, dimension `1, 1` | true | none |
| `IsUniversalPairing` (2.4) | Poincaré `P` on `E × E`; `2P`; `P + pr₁^*M`, `M ≠ 0` | `2P = (1 × g)^*…` needs `[2]g = 1`, `4·deg g = 1` impossible; for `Q = 0` the restriction to `A × 0` is `M ≠ 0` | excludes the isogenous and the non-normalised models | none |
| `IsDualPair` (1.1 (b)) | `S = ∅`; `A = D = S`, `P = 0` | no field point, `Pic(∅) = 0`; fibres `Spec K` with `P = 0`, universal | dual pairs | none |
| `finrank_cohomology_one_eq_dim` (1.2) | `Spec k`; `E`; `E₁ × E₂`; `E × α_p`; `𝔾_a` | `0 = 0`; `1 = 1`; `1·1 + 1·1 = 2 = 2`; `1·p + 1·0 = p > 1` (not smooth); `0 < 1` (not proper) | true; smoothness and properness needed | none |
| `exists_dual` | `Spec k`; `E` | `D = Spec k`, `P = 0`, `Q = Q(0, id_B) = 0`, unique `g`, `0 = 0`; `D = E`, Poincaré, `1 = 1` | true | none |
| `isUniversalPairing_swap` | `E`; `P = O(0)` on `Spec k × E` (no `hP`) | `P^t` Poincaré under biduality; for `B = E`, `Q` Poincaré, the only `g : E → Spec k` gives `pr₁^*O(0) ≠ Q` | true; `hP` needed | none |
| `exists_polarisation` | `E`, `L = O(0)`; `Spec k` | `t_a^*O(0) = O([−a])`, `f(a) = O([−a] − [0])`; `a ↦ O([a] − [0])` solves it for `−L` (degree `−1`); `0 = 0` | sign pinned | none |
| `isUniversalPairing_of_baseChange` | `K = k`; `2P` | identity; `P_K = 2P_K`, classifier `[2]` of degree `4`, hypothesis false | consistent | none |
| `exists_verschiebung_adjunction` (3.5 (b′)) | `n = 0`; `A = D = S`; general `n` | `V = F⁻¹`, both sides `P`; `P = P(0, 0) = 0`, both `0`; along `1 × F_D`: `(1 × [pⁿ])^*P = pⁿP` and the Frobenius pullback `pⁿP` | true | none |
| `exists_verschiebung_isogeny` (3.5 (c′)) | `g = 0`; `E/𝔽_p`, `n = 1, 2` | rank `1 = p⁰`; `deg V = p`, `p·p = p² = deg [p]`; `deg V = p²`, `p²·p² = p⁴ = deg [p²]` | true | none |
| `isClopen_dualityLocus` (3.7 (b)) | `E/ℤ_(p)` Poincaré; transported by `[p]`; two copies; `S = ∅`; `A = S`, `D = E`, `P = O(0)` (no `hP`) | `U = S`; degree `p²` on both fibres, `U = ∅`; first copy; `∅`; every fibre universal so `U = S`, yet `IsBiadditive` fails | open and closed; `hP` needed for the second clause | none |
| 1.1 (e) adjoint pairs | `([n], [n])`; `j : E[2] → E` | `P(x, ny) = nP(x, y) = P(nx, y)`; `(f × j)^*Q = P(x, 2jy) = P(x, 0) = 0` | true | none |
| 1.1 (g) tangent modules | `𝔾_m`; `μ_p` over an `𝔽_p`-algebra; `[2] + [3]` | `(1 + bε)(1 + b′ε) = 1 + (b + b′)ε`, `a·(1 + bε) = 1 + abε`; `(1 + bε)^p = 1 + pbε = 1`, `Tan = R`; `2b + 3b = 5b` | true | none |
| 2.3 criteria and degrees | `E → E²`; `E² → E`; `[2]`; `[2] ∘ [3]`; Frobenius of `E` | finite with `dim B = 2 > 1`; surjective with `dim A = 2 > 1`; `deg [2] = 4` in every characteristic; `36 = 4·9`; `[κ(x) : κ(Fx)] = p` | hypotheses needed | none |
| 2.3 (étale multiplication) | `[2]` on `𝔾_a/𝔽₂`; `𝔾_m/ℤ[1/n]`; constant `ℤ/2` over `ℤ[1/2]` | differential `0`; differential `n`, a unit; zero map between étale schemes, étale | true | none |
| 2.4 (diagonal), (cube) | `E`, `L = O(0)`; `L = O([a])`, `2a ≠ 0` | `[2]^*L = 3L + [−1]^*L`, degrees `4 = 3 + 1`, `[2]^*L − 2L` degree `2 = 1 + 1`; parallelogram law would need `O([−a]) = O([a])` | true; cube ≠ parallelogram | none |
| 2.4 (torsion) | `t ∈ E[2]`, characteristic `≠ 2` | `2([t] − [0])` principal, `y = t`, `2t = 0` | true | none |
| 2.4 universality without biadditivity | `Spec k × E`, `P = O(0)` | `g = 0`: class `0`; `g ≠ 0`: `g^*O(0) = O(ker g)`, effective nonzero, nontrivial as `Γ(B, O) = k` | universal, not a duality | none |
| 3.5 opening (C02) | `n = 0`; `𝔸¹/𝔽_p`, `n = 1`; `α_p` (not smooth) | `F_c = c⁻¹`, rank `1`; `t ↦ t^p`, finite of rank `p`; one-point space onto one-point space, finite, not flat | finite, surjective, universally injective for every `G`; rank only for smooth `G` | support cited |
| 3.5 Check `n = 0` (C01) | `c` an automorphism `≠ id` | `F_c = c⁻¹ ≠ 1`, `V_c = c`, `V_c ∘ F_c = 1 = [p⁰]` | Check agrees with the route | Check rewritten |
| 3.6 (e) signs | frames of `L`; `y` of order `3`; `n = 1`; `A = D = S` over `𝔽₃` | weight-one functions on frames are sections of `L⁻¹`, row at `y` is `E_(−y) ≠ E_y`; `A[1] = 0`, `z = y`; row extension `𝔾_m`, `#𝔾_m(𝔽₃) = 2 ≠ 1` | true | none |
| 3.7 closedness needs properness | `x ↦ px` on `𝔾_a/ℤ_(p)` | iso on the generic fibre, zero on the special fibre: locus `{η}` | open, not closed | none |
| Conventions (i), (iv) | `φ_(O(0))`; `frameTorsor` | `φ(a) = O([−a]) − O([0])`; action `φ ↦ φ ∘ g⁻¹` flips `E_(−y)` to `E_y` | pinned by the Checks of §§2.4, 3.6 | none |
| Summary headlines against the layers | the four bullets | field and abelian varieties (2.4); any `S`, abelian schemes, biadditive `P` (3.7 (b)); `p = 0`, biadditive `P`, relative dimension `g` (3.5 (b′), (c′)); dual-pair class, `n ≠ 0` (3.6 (e)) | same hypotheses | none |

## Filed text

| Filed section | Where in the roadmap | Result |
|---|---|---|
| Scope paragraph (two parts, headlines, layers) | Summary; Layers 1–3; Downstream consumers (AbelianDualityAndLiftingPartII) | reworded |
| Statuses (T1, T2) | Conventions, Statuses; each section's Status | reworded; statuses as filed |
| Instance arguments (Rig), (Pic), (Tan) | Conventions, Instance arguments | reworded; (Rig) over every base cited: AbelianSchemesAndArithmeticModuli §A0.3 (1), AlgebraicModuliForArithmeticGeometry §7.2 |
| Conventions | Conventions | reworded |
| §1 (a) | §1.1 (a), Conventions | reworded; coverage cited: Tau Ceti `AbelianVariety.ofGeometricallyIntegral`, `.isCommMonObj`, `.smooth`, JacobianChallenge §E.2 |
| §1 (b)–(f) | §1.1 (b)–(f) | reworded; `([n], [n])` for every integer, the filed `n ∈ ℕ` its case |
| §1 (g) | §1.1 (g) | reworded; module structure, functoriality, base change cited: SchemeAndStackFoundations §3.15 |
| §1 Check | §1.1 Checks | corrected: F01 (design review) — filed "every pairing 0" → "every biadditive pairing of `S` with `H` is `0`; a pairing need not be (`O(1)` on `ℙ¹_k`)" |
| §1 Addition 1 | cited: AbelianSchemesAndArithmeticModuli §A1.10 | moved to the supplier (applied on this branch); closedness added |
| §1 Addition 2 | cited: AbelianSchemesAndArithmeticModuli §A2.11 | moved; closedness added |
| §1 Addition 3 (i) | cited: AbelianSchemesAndArithmeticModuli §A3.14 | moved |
| §1 Addition 3 (ii) | §3.5 (d), cited: HodgeTateAndCanonicalSubgroups §0.27 | reworded |
| §1 Addition 4 | cited: ShimuraCompactifications §6.19 | moved |
| §1 Addition 5 | cited: AbelianSchemesAndArithmeticModuli §A7.10 | moved |
| §1 Addition 6 | cited: GroupSchemesOverABase §5.6 | moved |
| §1 Addition 7 | cited: AbelianSchemesAndArithmeticModuli §A2.12 | moved |
| §1 Addition 8 | cited: SchemeAndStackFoundations §3.15 | moved (a new section at the end of Layer 3 rather than a clause of §3.8) |
| §2 | §1.2 | reworded; both inequalities, both statuses |
| §3 | §2.3 | reworded; fourteen clauses; seven cited (pinned Tau Ceti; AbelianSchemesAndArithmeticModuli §A6.1; GroupSchemesOverABase §5.6); (étale multiplication) and (fibrewise criterion) over any base, the filed locally Noetherian forms their special cases |
| §4 | §2.4 | reworded; sixteen clauses; (split) cited: DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (b); (multiplication) cited: AbelianSchemesAndArithmeticModuli §A3.2 (1), over any base; the filed Comparison is (comparison) |
| §5 | §3.5 | reworded; (a) for `n ≥ 1` cited: ShimuraCompactifications §6.19; (b′), (c′), (d) added beside (b), (c) |
| §6 | §3.6 | reworded; over any `S`, the filed `Spec k` its case; Check corrected: F01 (package review) — filed "every group is `0`" → the kernels, characters and points are `0`, every row extension is `𝔾_m` |
| §7 | §3.7 (a) | reworded; (b) added beside it |
| The manuscript | Provenance, last paragraph | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |

Citations as filed, with the names the board gives the texts now: DIV-II §§1–4, 6 are DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1, 1.2, 2.3, 2.4 and 3.6. The top's §§1(a), 3(b), 5(b), 12(a) are DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.4, 10.6, 10.7. ResolutionInPositiveCharacteristic §3 is its §8.1. FunctionFieldLeadingTermsPartIV §§11, 12(e) is carried as the Downstream consumers entry for FunctionFieldLeadingTerms ("its fourth part states the formal library's comparisons"). Three filed citations are not in the accepted design and are not restored here:

- NeronModelsAndSemistableAbelianVarieties §1.11 and AbelianSchemesAndArithmeticModuli §A1.3, named in Addition 8 only as other users of SchemeAndStackFoundations §3.8 — NOT CARRIED: absent from the accepted design.
- Tau Ceti `AlgebraicGeometry.Scheme.Hom.flat_of_flat_pullback_fiberι` — the route of (fibrewise criterion) of §2.3 uses `TauCeti.AlgebraicGeometry.AbelianScheme.isIsogeny_iff_isFinite_and_surjective` instead, and the declaration is cited by AbelianSchemesAndArithmeticModuli §A1.10.

## Beyond the filed text

- §3.7 (b) and the closedness clauses of AbelianSchemesAndArithmeticModuli §§A1.10 and A2.11.
- §3.5 (b′), (c′), (d) over every base of characteristic `p`.
- §2.4 (characterisation) and (comparison), and the Lean predicates `IsUniversalPairing` and `IsDualPair` built on them.
- The arbitrary-base forms of (étale multiplication), (fibrewise criterion), (multiplication) and §3.6.
- The Checks that separate wrong models.
- The sources EGA4-4, Stacks and SGA7VII, cited for the supplier units.
- New in this port: the support of the opening of §3.5 (universal homeomorphism and finiteness of the iterated relative Frobenius for every `G` of finite type), citing SchemeAndStackFoundations §0.29, Tau Ceti `AlgebraicGeometry.Scheme.Hom.isUniversalHomeomorphism_iterateRelativeFrobenius` and Mathlib `AlgebraicGeometry.IsFinite.iff_isIntegralHom_and_locallyOfFiniteType`.

## Doubts about the filed text

- None new. The two filed Checks found false earlier (§1 "every pairing 0", §6 "every group is 0") stay as corrected (F01 of the design review and of the package review).
- OAI26lib, the named formal development, was not reopened in this port. The statuses stay as filed, on the accepted review's reading of its specification files at the manifest's commit.

## Suspicious text

None found in the package, the reports, the supplier units or the roadmaps read.


Pull request: #9810 (roadmap/abelian-duality-and-lifting at 71c17c1)

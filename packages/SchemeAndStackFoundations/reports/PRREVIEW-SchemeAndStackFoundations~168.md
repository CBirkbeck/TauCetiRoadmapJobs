# Review of SchemeAndStackFoundations (pull request #7685 at 2ce376f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 334 changed lines since `784cd2c`. I recomputed every statement and Check of the seven supplier sections (§§0.32–0.34 at the end of Layer 0, §§2.26–2.29 at the end of Layer 2) on explicit instances, read the five Stacks tags they cite, opened the Tau Ceti and Mathlib declarations they name at the pins, reran the dependency and section checks and elaborated the Lean file. Every statement holds as written, so there are no findings: accepted, with five small corrections (the new ids collide with four other open pull requests; §0.32's `ω_f` is §2.20's dualising module with no comparison; §2.29(b) carries a hypothesis it does not use; one sentence of §2.27 is ambiguous; §2.27 defines its functor for abelian sheaves and applies it to `GL`) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Four other open pull requests also add §§0.32–0.34 or §2.26 to this README, each on another subject

- #4629 adds §0.32 "G-rings under strict henselization", §0.33 "Universal injectivity tested at closed points" and §0.34 "Weakly normal and absolutely weakly normal rings".
- #7690 adds §0.32 "Flat monomorphisms induce isomorphisms of local rings".
- #7710 (RankGapsOnThickCrossesPartII) adds §0.32 "Monomial bases over R-th powers of the variables", §0.33 "Frames of finite locally free direct images" and §2.26 "The two-lattice sequence".
- #7673 adds §2.26 "The ℓ-adic Kummer sequence and the Tate module of the cohomological Brauer group".

Main has none of these ids. Whichever pull request merges second renumbers its addition and its citations; for this one that is about fifty citations in RankGapsOnThickCrosses (§2.27 alone is cited more than twenty times). The description's merge-order paragraph names these pull requests but not that their ids collide; one sentence there would warn whoever merges second. #7710 continues this very roadmap, so it would naturally be rebased on this pull request and take the next free ids.

## C02 — §0.32's `ω_f` is the dualising module §2.20 already constructs, and neither section says so

§2.20 defines `relativeDualizingModule f d hd hCM = H^{−d}(f^! O_Y)` for Noetherian `Y` (line 6285). A finite, flat, finitely presented `f` has `d = 0`, and for finite `f` the right adjoint of `f_*` is `RHom(f_*O_X, −)`; as `f_*O_X` is finite locally free, `f^!O_Y` is `Hom(f_*O_X, O_Y)` in degree 0, which is the `ω_f` of *finiteFlatDualizing*. §2.20's own Check (line 6325) computes the same example as §0.32's third Check: `Spec k[x, y]/(x, y)²`, `Hom_k(A, k)`, two generators. A reader meets two constructions of one module with no comparison.

Would add one sentence to §0.32, outside its *Needs:* line, for example: "For `Y` Noetherian, `ω_f` is §2.20's `relativeDualizingModule` in relative dimension 0; this section states the duality over any base and without the derived category."

## C03 — §2.29(b) assumes `dim X ≤ 1`, which neither its statement nor its route uses

For an injection `A → B` of coherent modules on `X` proper over `k` whose cokernel has finite support, `χ(B) − χ(A) = h⁰(B/A)` in every dimension, since a sheaf on finitely many closed points has no higher cohomology. On `ℙ²` with `I_p ⊂ O` the ideal of a point: `χ(O) − χ(I_p) = 1 − 0 = 1 = h⁰(k(p))`. The hypothesis narrows a supplier statement to its consumer's case.

Would drop "with `dim X ≤ 1`" from (b) (line 7006). (c) keeps it where it is needed: there it makes the support of the cokernel finite.

## C04 — "The four statements above" in *etaleGodement_pointSystem* follows five statements, and the fifth has no meaning for a general point system

The sentence is at line 6921. The four bullets nearest to it are acyclicity, cohomology, local triviality of 1-cocycles and strict functoriality; the last fails for an arbitrary `P′`, because `f ∘ q` need not lie in `P′`. With one point over the separable closure of each residue field and `f : Spec k(t^{1/3}) → Spec k`, `k = 𝔽₃(t)^sep`, the point `f ∘ q` has field `k(t^{1/3})^sep ≠ k`. The section's fourth Check says as much, so the intended reading is recoverable, but the sentence does not give it.

Would write "The first four statements (resolution, acyclicity, cohomology and local triviality of 1-cocycles) hold for `G′ = ∏_{p ∈ P′}`."

## C05 — §2.27 defines `G(F)` for abelian sheaves and then applies it to sheaves of groups

*etaleGodement* is defined "for an abelian sheaf `F`" (line 6903), while *etaleGodement_groups* speaks of "the Godement object of `𝒢`" for `𝒢 = GL_n(O_X)`, which is not abelian, and gives no cosimplicial group for it. The same product `∏_p p_*p^{−1}𝒢` works, and the route's extra codegeneracy does not use commutativity, so nothing is false; an implementer has to guess the object.

Would add to the definition: "the same formula defines `G(𝒢)` and its coface maps for a sheaf of sets or of groups", and say that a 1-cocycle is a section `g` of `G²(𝒢)` with `d⁰g · d²g = d¹g` (or the convention intended).

## N01 — `## Downstream consumers` (line 10380) does not name RankGapsOnThickCrosses, which uses all seven new sections

For example: "RankGapsOnThickCrosses uses §§0.32–0.34 and 2.26–2.29: direct images, Frobenius on thickenings, Godement cochains on the étale site and Euler characteristics on thickenings."

## N02 — `GL_I(O_X)` in *etaleGodement_groups* (line 6914) is notation this README defines nowhere

It is the consumer's index-set notation. `GL_n(O_X)`, or "the general linear group on a finite index set `I`", reads without the consumer.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.32 *pushforward_fibre* | `Spec ℤ[t] → Spec ℤ`, `M = O`, `y = (2)` | `ℤ[t] ⊗ 𝔽₂ = 𝔽₂[t] = Γ(Spec 𝔽₂[t], O)` | holds | none |
| §0.32 *affineProjectionFormula* | `G = ℤ/2` on `Spec ℤ`; `j : 𝔸² ∖ 0 → 𝔸²`, `G = O/(x)`; `G = 0` | `𝔽₂[t] = 𝔽₂[t]`; `k[y] → k[y, y⁻¹]` not onto; `0 = 0` | holds for affine `f`; affineness needed | none |
| §0.32 *rank_pushforward* | `t ↦ t^p`, `m = 2`; `Spec ℂ → Spec ℝ`, `m = 1`; `X = ∅` | `2p`; `2`; `0 = 0·m` | holds | none |
| §0.32 *finiteFlatDualizing* | `A = k[s,t]/(s,t)²`; `k[t]/(t²)`; `f = id` | `A^∨/𝔪A^∨` of dimension 2 (`s·s* = 1* = t·t*`), so `A^∨ ≇ A`; `t*` generates; `O_X` | holds | C02 |
| `ω_{g∘f} ≅ ω_f ⊗ f^*ω_g` | `k ⊂ k[u]/(u²) ⊂ k[t]/(t⁴)`, `u ↦ t²` | all three Gorenstein, both sides `≅ O_X` | holds | none |
| §0.33 diagonal | `t ↦ t^p`; `Spec k ⊔ Spec k → Spec k` | `k[t,u]/((u−t)^p)`, `(u−t)^{p−1} ≠ 0`; diagonal is 2 of 4 points | holds; universal injectivity needed | none |
| §0.33 section | `Spec k → Spec k[ε]/(ε²)` | ideal `(ε)`, `ε² = 0`, lengths 1 and 2 | holds | none |
| §0.34(a), (b) | `ℙ¹`, `p = 2`; `𝔸¹`, `x = t`, `m = 1, 2`, `e = 1`; `e = 0` | `F^*O(1) = O(2)`; `V(t²)`, `V(t⁴)`; identity | holds | none |
| §0.34(c) | `𝔸¹` at 0, `k` perfect; `k = 𝔽₂(s)` | `k[t]/(t^p)`, dimension `p`; `[k : k²]·2 = 4`, basis `1, s, t, st` | holds | none |
| §0.34(d), (e) | `e = 1`; smooth surface, curve; `n = 0` | `a^p ∈ 𝔪^p ⊆ 𝔪²`; `p^{2e}`, `p^e`; rank 1 | holds; perfectness needed (rank 4 over `𝔽₂(s)`) | none |
| §2.26 *integral_pushforward_exact* | Stacks 59.43.5 parts (1), (4) | surjections kept on sets and abelian sheaves; exact | holds | none |
| §2.26 *integral_geometricLifts* | `Spec ℂ → Spec ℝ`; `k(t^{1/3})/k` with `Ω = k̄`; `Spec k ⊔ Spec k` | 2 lifts (`ℂ ⊗_ℝ ℂ = ℂ²`); 1 lift; 2 lifts | holds | none |
| §2.26 *finite_pushforward_stalk* | `Spec ℂ → Spec ℝ`, `ℤ`; `k = 𝔽₃(t)^sep`, point `id` | `ℤ²`; empty sum `0` against stalk `ℤ` with field `k`, `ℤ` with `k̄` | holds for algebraically closed fields | none |
| §2.26 *integral_universallyInjective_pushforward* | Stacks 59.47.1; `Spec k ⊔ Spec k → Spec k`, `ℤ` | fully faithful, image as stated; counit `ℤ² → ℤ` not iso | holds | none |
| §2.27 resolution, cohomology | `Spec k`, `k` separably closed, `{id}`, `ℤ` | differentials `0, id, 0, …`; `H⁰ = ℤ`, `H¹ = ker id = 0`, `H² = ℤ/ℤ = 0` | holds | none |
| §2.27 *etaleGodement_acyclic* | étale `U → X` | `Γ(U, p_*A) = ∏_{lifts} A`, exact in `A`; a product of exact complexes on each `U` is exact | holds | none |
| §2.27 *etaleGodement_groups* | stalk at `p` | `p^{−1}G^{n+1} → p^{−1}p_*p^{−1}G^n → p^{−1}G^n` is an extra codegeneracy; germ of a coboundary extends to a neighbourhood | holds | C05 |
| §2.27 *etaleGodement_functorial*, *_pointSystem* | `q ∈ P(Y)`; one point per residue field with `f : Spec k(t^{1/3}) → Spec k` | `f ∘ q ∈ P(X)`; `f ∘ q ∉ P′` | holds for `P(X)`; first four statements for `P′` | C04 |
| §2.27 *etaleGodement_structureSheaf* | Stacks 59.33.1; `X = Spec ℂ` | `Γ(X, p_*A) = A`; `∏_p ℂ` | holds | none |
| §2.27 Checks 3, 4 | skyscraper at a missed closed point; `k = 𝔽₃(t)^sep` | all other stalks `0`, so `G′ = 0`; `−1 ≠ 1` pulls back to `1` | true | none |
| §2.28 *thickDivisor_filtration* | `ℙ²`, a line, `n = 2`; `a = 0` | `1 + 0 = 1 = χ(O) − χ(O(−2)) = 1 − 0`; sign error gives `1 + 2 = 3`; trivial sequence | holds | none |
| §2.28 *eulerChar_nilpotentIdeal* | `k[ε]/(ε²)`; `k[t]/(t³)`; `I = 0` | `2 = 1 + 1`; `3 = 1 + 1 + 1`; `χ = χ` | holds | none |
| §2.29(a) | `ℙ¹`, `O(−2) → O`; `e = 0` | `H¹(O(−2)) = k → H¹(O) = 0` onto; `H⁰` exact on a finite discrete space | holds | none |
| §2.29(b) | `ℙ¹`, `O(−2) ⊂ O`; `ℙ²`, `I_p ⊂ O` | `1 − (−1) = 2`; `1 − 0 = 1 = h⁰(k(p))` | holds, also in dimension 2 | C03 |
| §2.29(c) | `O(−2) → O`; `O → O(1)`; `r = 0`; `O ⊕ k(p) → O` | `1 ≥ 0`; `1 ≤ 2`; `A = 0`; `h⁰ = 2 > 1` (not a vector bundle) | holds; vector-bundle hypothesis needed | none |
| placement and ids | Layers 0 and 2 at the merge base | last units §0.31, §2.25, then Examples; 334 insertions, 0 deletions | correct | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.32 | §§0.2, 0.4 (own) | yes | yes: `relativeSpec_modulesEquiv`; quasi-coherence of direct images | no other roadmap cited |
| §0.33 | §§0.23, 0.32 (own) | yes | yes | |
| §0.34 | §§0.29, 0.32 (own) | yes | yes: iterated Frobenius on sections, rank of the relative Frobenius | |
| §2.26 | §§2.1, 2.2, 2.11 (own) | yes | yes: direct images, Leray, `finite_pushforward_exact` | |
| §2.27 | §§0.12, 2.1, 2.5, 2.15, 2.26 (own) | yes | yes: strict local rings at geometric points, Godement on spaces, sheaves over a field | |
| §2.28 | §§2.5, 2.6 (own) | yes | yes | |
| §2.29 | §§2.5, 2.6 (own) | yes | yes: `noetherianSpace_vanishing` | |

- Source locators: 5 checked against the text of the Stacks book (printed pp. 4800–4848): Definition 59.29.1 (03PO), Lemma 59.33.1 (04HX), Lemma 59.43.5 (04C2), Proposition 59.47.1 (04FZ), Proposition 59.55.2 (03QP). Each supports its statement; each is already given by this README (04HX) or by RankGapsOnThickCrosses (the other four).
- Library declarations opened at the pins: 19 in Tau Ceti (among them `tensorPushforwardHom` in `AlgebraicGeometry/Modules/Pullback/Basic.lean`, direction `M ⊗ f_*N → f_*(f^*M ⊗ N)` as the text says; `pushforwardTensorPullbackIso` and `isIso_tensorPushforwardHom` in `VectorBundle/ProjectionFormula.lean`; `rank_pushforward_unit_apply` in `VectorBundle/Pushforward.lean`; `eulerCharBelow_pullback_subschemeι_mul` in `EffectiveCartierDivisor/Cohomology.lean`; `finrank_relativeFrobenius_of_smoothOfRelativeDimension` in `Frobenius/Smooth.lean`) and 5 in Mathlib (`universallyInjective_eq_diagonal`, `pointSmallEtale`, `isConservative_pointSmallEtale`, `skyscraperSheafAdjunction`, `Scheme.Hom.finrank`). Names and namespaces match.
- Duplication by object at the pins: no general rank formula for `f_*M`, no affine projection formula for quasi-coherent coefficients, no étale Godement construction (Tau Ceti's is topological), no `F^*L ≅ L^{p^e}`, no integral direct-image statements. Inside this README, §2.20 overlaps `ω_f` (C02).
- Record: no layer or item removed or retitled; no fingerprint of an existing unit changes; no file outside the pull request's four folders changes.
- Automatic checks, rerun: `depcheck: 81 roadmaps, 314 edges, 0 problem(s)`; `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`. `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` elaborates with exit 0 and `sorry` warnings only; the change adds no declaration.
- Seeded sample: none of the 15 sampled targets lies in or is affected by the change. Earlier review (same head): no findings; its four corrections and two notes stand and are repeated here, with #7710 added to C01 and C05 new.
- Downstream use: RankGapsOnThickCrosses cochain rings `Γ(X, G^{i+1}(O_X))`, 6 clauses: Godement functor → §2.27 *etaleGodement*; `C⁰ = ∏ O^sh` → *_structureSheaf*; strict functoriality → *_functorial*; equaliser `Γ(X, O_X)` → *_resolution*; units compute `H^q(X, 𝔾_m)` → *_cohomology*; local triviality of `GL` cocycles → *_groups* (C05).
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, StackPointsAndResidualGerbes and FunctorOfPoints (main, their scope sections), and TannakaDualityForStacks, EtaleCohomologyFoundations and StableReduction (searched by object: projection formula, Godement, integral direct images, dualising module); the list by results was empty. The projection formula for affine morphisms: TannakaDualityForStacks Layer 0 states it for algebraic stacks and consumes this roadmap, which owns the scheme case (§0.32). The relative dualising sheaf of curves is StableReduction §2.3's; §0.32's `ω_f` is the finite flat case and this roadmap's own (§2.20, C02). Nothing else shared beyond the colliding ids (C01).

Source independence: 8 passages compared with 2 sources (Stacks chapter 59 at the five tags; Tau Ceti docstrings of `tensorPushforwardHom`, `rank_pushforward_unit_apply` and `eulerCharBelow_pullback_subschemeι_mul`), changed passages only, none shared beyond a six-word phrase the mathematics forces; largest share stacks-project, 5 of 5 locators of the change; arrangement not compared, no layer added, removed or reordered.

Research link: the sections are scheme and étale foundations (integral direct images, Godement resolutions, Frobenius on thickenings) that RankGapsOnThickCrosses uses for its cochain model of twisted bundles, which through a proposed continuation serves Tate's conjecture for divisors on surfaces over finite fields; rests on the consumer's README and this README's Summary.

Scope: mainstream mathematics — standard scheme theory and étale cohomology; Stacks tags 03PO, 04HX, 04C2, 04FZ, 03QP read in the Stacks project book, which follows EGA and SGA 4 (Springer LNM 269, 270, 305, 1972–73); no statement is the pull request author's own.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

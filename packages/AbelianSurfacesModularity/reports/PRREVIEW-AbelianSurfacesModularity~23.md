# Review of AbelianSurfacesModularity (pull request #4856 at e022175)

**Verdict:** accepted

**Summary.** An incremental re-review of the 77 lines changed since `088efe2`: the README now derives two of its former supplier contracts from sections on `main`, the truncated Barsotti–Tate model at 3 (§4.13, by Raynaud's theorem) and the level-three monodromy of its two genus-two families (§§8.1 and 9.1). Both derivations were recomputed and every newly cited section states what is used, so the folder is accepted with no finding. There is one small correction (seven supplier gaps inherited from `main`, down from nine) and one format note, both on untouched text and neither blocking; one scope fact is left for the human reviewers.

## C01 — Untouched text: README, seven supplier gaps inherited from `main`

The README still declares seven supplier gaps that it had on `main`, each as a "What … must provide" contract under `## Exact supplier contracts`: dyadic-selfdual-polarized-lift, surface-residual-endomorphisms, local-neighbourhoods, ordinary-spherical-attachment, all-place-surface-comparison, dyadic-weight-one-change and all-place-exterior-transfers. The routes of §§0.3, 4.13, 6.2, 6.3 and 9.3 still rely on them by name ("the local-neighbourhood contract", "the dyadic skew-self-duality contract"). This pull request introduces none and closes three. The repair for each, in a separate pull request, is the one used here: state it in the supplier as a new section at the end of the layer named in the contract and cite it, derive it from sections on `main`, or state it in this roadmap if it is special to it.

## N01 — Untouched text: README, Layers 7 to 9, the Mathlib and Tau Ceti contracts and the References, line-number locators

Twenty-two lines still cite a line of a text extraction (for example "BCGP25 §10.1, pp. 209–210, line 9714" in §8.1) or give a line number after a library file ("`Mathlib/LinearAlgebra/Matrix/Symmetric.lean` (line 33)"). A reader holding the arXiv version cannot resolve the first, and the second drifts with the next commit. Dropping the line numbers and keeping the theorem, page, declaration and file fixes both.

## Previous findings

The previous report has no finding (R). Its two remarks:

- C01 (nine inherited supplier gaps) — partly repaired: genus-two-level-three-monodromy and ordinary-polarized-three-model are now derived in §§4.13, 8.1 and 9.1 and their contracts removed; seven "must provide" contracts stand as on `main`. Written again as C01 above.
- N01 (line-number locators) — not repaired: the same 22 lines of the README carry one; untouched text, written again as N01 above.

The repairs introduced no new problem: no heading, layer or Lean declaration was removed, and the one heading added is the supplier subsection for ArithmeticStatisticsPartVIII.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.13 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.30 | yes, on `main` | yes | parts (i) and (ii): for `e < p − 1` at most one finite flat model; generic homomorphisms extend uniquely with flat kernel and cokernel. At ℤ₃, 1 < 2. |
| §4.13 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.20 | yes, on `main` | yes | schematic closure of a generic subgroup over a Dedekind base is finite flat with finite flat quotient. |
| §4.13 | AbelianSchemesAndArithmeticModuli A4.5a | yes, on `main` | yes | level one: finite locally free, killed by p, with `G₀ →F G₀^(p) →V G₀` exact over `V(p)`; this is the condition the route verifies. |
| §4.13 | AbelianSchemesAndArithmeticModuli A4.12–A4.14 | yes, on `main` | yes | A4.12 takes a height-four object of the A4.5a carrier with `λ₁^∨ = −λ₁` and an identification of its special fibre with `A₀[p]`; the route produces exactly this. |
| §4.13 | NeronModelsAndSemistableAbelianVarieties §§5.0a–5.0c; LocalGaloisDeformationRings | yes | unchanged | items of the *Needs:* line that the change did not touch; the local-neighbourhood contract is one of the inherited gaps of C01. |
| §8.1 | ArithmeticStatisticsPartVIII, Finite level monodromy of the polynomial family | yes, on `main` | yes | for ℓ odd, k algebraically closed with 2ℓ invertible, n = 2g + 1: image on `Jac[ℓ^m]` over `Conf_n(A¹)` is `Sp_{2g}(ℤ/ℓ^m)`; at g = 2, ℓ = 3, m = 1 over ℚ̄, 6 is invertible. |
| §8.1 | AbelianSchemesAndArithmeticModuli A3.7 | yes, on `main` | yes | the polarized Weil pairing is alternating and perfect for a principal polarization: the upper bound Sp₄(𝔽₃). |
| §8.1 | InverseGaloisAndArithmeticFundamentalGroups IG.2.4–IG.2.6 | yes, on `main` | yes | Hilbert irreducibility, thin sets with the count `O(H^(r−1/2) log H)`, full-group specialization. |
| §9.1 | ArithmeticStatisticsPartVIII, Mod l hyperelliptic monodromy is symplectic | yes, on `main` | yes | for ℓ odd and k algebraically closed with 2ℓ invertible, the labelled space `H̃_g ⊗ k` has mod-ℓ monodromy `Sp_{2g}(𝔽_ℓ)`, every g ≥ 1. |
| §9.1 | InverseGaloisAndArithmeticFundamentalGroups IG.5.7, Finite-cover criteria for full monodromy image | yes, on `main` | yes | for n = 2g + 1 ≥ 3 the torsor `PConf_n(A¹) → [PConf_n(A¹)/Ã_n]` and a dense open of a connected normal base preserve monodromy images; n = 5 here. |
| §9.1 | AbelianSchemesAndArithmeticModuli A3.7 and A3.12; IG.2.4–IG.2.5 | yes, on `main` | yes | as for §8.1; A3.12 is an untouched item. |
| §8.1 | HyperellipticCurves §0.3 | yes, on `main` | yes | untouched item: the discriminant `Δ` of a model `y² + h y = f` and smoothness of the model where it is a unit; this is the condition on the genus-two equations counted. |
| §8.1 | RelativeJacobiansAndIntegralCurveModels §§0.1–0.3, 2.2 and 2.4 | yes, on `main` | yes | untouched item: marked Dedekind models, sections of proper models, normalization of `P¹`; the rigidified relative Jacobian over a noetherian base; good-reduction specialization `J(K) → Pic⁰(X_s)`. |
| §8.1 | NeronModelsAndSemistableAbelianVarieties §5.1 | yes, on `main` | yes | untouched item: Néron–Ogg–Shafarevich over a henselian discrete valuation ring, ℓ ≠ residue characteristic; used at ℚ₂ and ℚ₃ with ℓ prime to the residue characteristic. |
| §9.1 | PolynomialGaloisGroups Layer 0 | yes, on `main` (completed roadmap) | yes | untouched item: the permutation representation of a separable polynomial on its roots; here the degree-6 `f` and its étale algebra `K`. |
| §9.1 | AlgebraicCurves Layers 5, 10 and 11 | yes, on `main` | yes | untouched item: consequences of Riemann–Roch, the hyperelliptic model class, and automorphisms (the hyperelliptic involution); these give the canonical degree-two map of a genus-two curve to `P¹`. |
| §9.3 | AbelianSchemesAndArithmeticModuli A4.8, A4.10, A4.12–A4.13 and A6.32–A6.33 | yes, on `main` | yes | effectivity of polarized formal lifts over a complete Noetherian local ring; ordinary Serre–Tate coordinates; A4.13 takes `G₁/O` of order 16 killed by 2 with `λ^∨ = −λ`, as the route supplies; Weil restriction of abelian schemes and its Tate module, for `Res_(𝔽₉/𝔽₃) E`. |
| §9.3 | InverseGaloisAndArithmeticFundamentalGroups IG.2.5 and IG.2.7 | yes, on `main` | yes | thin sets; Hilbert points with weak approximation on a smooth geometrically integral variety with weak approximation at every finite set of places, which the rational `Z⁺(ρ̄)` has over ℚ. |
| §9.3 | NeronModelsAndSemistableAbelianVarieties §§6.11–6.13 | yes, on `main` | yes | semistable ordinary reduction over `ℚ_p`, the isotropic filtration of an ordinary surface over ℚ₂, the residual-image export. The local-neighbourhood contract named beside them in words is one of the inherited gaps of C01. |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §4.13: uniqueness of the finite flat model over ℤ₃ | p = 3, e = 1; control p = 2 | 1 < p − 1 = 2 holds; at p = 2, 1 < 1 fails (μ₂ and ℤ/2 are two models), so the step is special to 3 as written | true | none |
| §4.13: the pairing extends to λ: G → G^D with λ^∨ = −λ | dual of ρ̄, multiplier ε̄ | pairing is μ₃-valued; G^D is a model of the dual generic fibre; R07.1.30(ii) extends the map, kernel and cokernel flat with trivial generic fibre, so an isomorphism; sign by uniqueness | true | none |
| §4.13: the rank-two ε̄-part M is isotropic | σ in inertia with ε̄(σ) = −1 | f: M → M^D equivariant, inertia −1 on M and +1 on M^D: f(m) = f(−m) = −f(m), 2f = 0, f = 0 in characteristic 3 | true | none |
| §4.13: G is a level-one truncated Barsotti–Tate group of height four | the two parts of the special fibre | multiplicative part: F = 0, V bijective, ker V = 0 = im F; étale part: F bijective, V = 0, ker V = all = im F; order 9·9 = 3⁴ | true | none |
| §8.1: the geometric mod-3 image of the coefficient family is Sp₄(𝔽₃) | h = 0, f monic of degree 5 | locally closed in the 11-dimensional coefficient space; image of a subfamily lies in the image of the family; lower bound Sp₄(𝔽₃), upper bound by the Weil pairing | true | none |
| §§8.1, 9.1: the arithmetic image over ℚ is GSp₄(𝔽₃) | multiplier ε̄₃ | onto 𝔽₃ˣ of order 2; extension of 𝔽₃ˣ by Sp₄(𝔽₃) of order 51840 gives order 103680 = &#124;GSp₄(𝔽₃)&#124; | true | none |
| §9.1: the substitution x = 1/X, y = Y/X³ on θ₆ = 0 | general; θ = (1,…,5), X = 1/7 | Y² = −c·θ₁⋯θ₅·∏(X − θ_i⁻¹), so c = −(θ₁⋯θ₅)⁻¹ gives the monic quintic; numerically both sides are −42/7⁶ | true | none |
| §9.1: the labelled (ordered) family already has full mod-3 image | image of the pure braid quotient | a normal subgroup of Sp₄(𝔽₃) with quotient a quotient of S₆ (order ≤ 720); normal subgroups are 1, ±1, all; 25920 > 720, so all. Agrees with the cited statement for `H̃_2` | true | none |
| §8.1 Check: the thin count is of density zero | r = 11 | H^(10.5) log H / H¹¹ → 0; 4 + 7 = 11 coefficients | true | none |
| Description: "closes 96 of these declarations", "README files (48) and seven Lean files" | `gap:` slugs per README, merge base `d2ef351` against this head | 97 slugs gone in 27 READMEs, 0 added; 48 `README.md`, 7 Lean files, nothing outside `TauCetiRoadmap/`; in this folder 10 → 7 | consistent | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `088efe2`.

- Source locators checked against the text: 1 in the changed passages (the sampled §4.13: BCGP25 Corollary 9.3.6, p. 202, and Lemma 9.3.7, pp. 202–203, at BCGP25 lines 9362–9400; hypotheses and conclusion agree). The source takes the unique finite flat model as given; the derivation of its truncated Barsotti–Tate structure is the README's own. No other sampled section lies in a changed passage; §9.4 cites §9.3, whose one changed clause now points at §9.1.
- Cross-roadmap citations resolved at this head: 11 rows above, in four suppliers, all on `main` and none changed by this pull request (ArithmeticStatisticsPartVIII, InverseGaloisAndArithmeticFundamentalGroups, FiniteFlatGroupsAndIntegralPadicHodgeTheory, AbelianSchemesAndArithmeticModuli). ArithmeticStatisticsPartVIII numbers no units, so the citation by title is the right form.
- Record against the merge base: 10 layers, none removed, retitled or added; headings 0 removed, 1 added; no Lean declaration removed or added.
- Supplier order: `depcheck: 28 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new supplier ArithmeticStatisticsPartVIII is on `main`.
- Automatic checks: all pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaboration of `Suggested.lean`: exit 0, no output; the file has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies.
- Overlaps: #4628 and #4629 conflict with this pull request in other folders only and #5417 merges cleanly; the description states the order. No id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids. None of the five ids that several pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17, ReductiveGroupsPartII §RG2.3.8, SmoothRepresentationsOfLocalGroups §SR.5.4) is cited by this README: the second to merge renumbers its addition and its citations.
- Pull request text: read from the live body (60,064 characters, live head `e022175`). Its paragraph "Two more gaps closed by deductions" names both slugs, the restriction to the monic quintic family, the cited sections, the *Needs:* lines of §§4.13, 8.1 and 9.1, the new fact of §9.1, the new supplier contract and "seven other contracts … stay declared"; each agrees with the head. No correction.

Downstream use: not repeated; this is an incremental re-review and no headline statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared. Hyperelliptic monodromy is owned by ArithmeticStatisticsPartVIII and cited, not restated: §§8.1 and 9.1 state only the level-three monodromy of their own two families.

Source independence: changed passages only; 3 passages compared with 1 source (the Raynaud route of §4.13 with BCGP25 Corollary 9.3.6 and its proof; the monodromy routes of §§8.1 and 9.1 with BCGP25 §10.1 and the proof of Lemma 10.3.6), none shared: the source asserts these steps in a clause each and the README's arguments are its own. Largest share BCGP25, 172 of 203 source-key mentions. No layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text. None lies in a changed passage.
- Raynaud (1974), cited by FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.20 and R07.1.30: not read; this README cites the supplier sections, not the source, and the sections were read.

## Source issues

- **Misprint** in BCGP25 at §1.8.22, p. 15: the source says the Galois representations of a non-general-type π are reducible for regular algebraic π; it should be for weights `k_v ≥ l_v ≥ 2`, as the cited BCGP21 Lemma 2.9.1 states and the paper's weight-two use needs; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with 172 of 203 source-key mentions, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.

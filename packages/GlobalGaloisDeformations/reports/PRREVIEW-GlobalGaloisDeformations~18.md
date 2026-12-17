# Review of GlobalGaloisDeformations (pull request #6704 at 9c74256)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 93 changed lines since `2eed295`. The folder is the same as at the head the previous review read, so I checked the new §3.6a again from the text: the representability of the rings of type `(𝒪, χ, ℳ)`, Wiles's tangent isomorphisms at `𝒪`-valued points with torsion coefficients, the three Checks, and the lines added to the guide to the build, the Layer R04.3 Dependencies, *Scope and ownership* and the references. The five DDT locators were read in the text, the nine supplier citations of the section were resolved on `main` and at the pin, and the elaboration and the dependency check were run. The mathematics is correct, including the trace-zero classes when `p ∣ n`. Accepted, with one small correction (carried over from the previous review, not yet applied) and no format notes; there is one question for the author and nothing for a human to decide.

## C01 — Two steps of §3.6a are already proved in the pinned Tau Ceti, and the section names neither

An implementer who follows the *Needs* line of 3.6a would prove these two facts again, because for them the line points only to suppliers stated over a field. This is the previous review's C01; the section is unchanged, so it stands.

The first is the remark after the Theorem 2.36 locator (lines 320–322), "for Schur `ρ̄` conjugacy of two lifts is conjugacy by `Γ̂ₙ(A)` up to a scalar". The pinned Tau Ceti proves it as `MonoidHom.IsSchur.exists_mem_ker_map_conj_eq`, for any coefficient ring whose units surject onto those of `k`, and as `TauCeti.Deformation.StrictClass.mk_eq_mk_iff_of_isSchur`, both in `TauCeti/RingTheory/Deformation/Schur.lean`. The second is the step of the proof sketch at coefficients `𝒪/λ^m` (lines 357–360): a dual-number lift has determinant `χ` exactly when its class in `H¹(G, End M)` is represented by a trace-zero cocycle. The pinned Tau Ceti proves this over every commutative ring as `TauCeti.DualNumberLift.hasConstDet_iff_exists_trace_eq_zero` and `TauCeti.DualNumberDeformation.hasConstDet_iff_equivH1_mem_range` in `TauCeti/RingTheory/Deformation/FirstOrder.lean`, whereas the determinant statements of ArithmeticGaloisDuality §D8.1 and SelmerIwasawaCohomology §2A.4 are for `End_k(V)` over a field `k`. That file uses the cohomology of an abstract group, so it gives the algebraic step only; the continuous comparison stays with `TauCeti.ContCohomology.H1`, which the line already cites. The repair is to add the four names to the *Needs* line of 3.6a.

## Questions for the author

- Is topological finite generation of `G` meant, rather than Mazur's condition `Φ_p`? LocalGaloisDeformationRings §F.2.9, which 3.6a cites, gives fixed-determinant representability under `Φ_p` for Schur `ρ̄`, and the groups `G_{F,S}` of this roadmap satisfy `Φ_p` but are not known to be topologically finitely generated, so a user of 3.6a must first pass to a quotient through which all lifts factor. I could not check the wider statement against a source: DDT states Theorem 2.36 for topologically finitely generated `G` only, and Ramakrishna's paper is not among the references.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.6a, representability of type `(𝒪, χ, ℳ)` | hypotheses against DDT p. 73; `n = 1` | DDT: `G` top. f.g., full subcategory closed under sub, quotient, product, contains `M_ρ̄`, `det = χ`. `n = 1`: only lift `χ_A` | same hypotheses as the source | none |
| 3.6a, Schur conjugacy remark | `gρg⁻¹ = ρ′` over `A`; `ρ̄ = 1 ⊕ 1` | `ḡ` centralises `ρ̄`, so `ḡ = c ∈ kˣ`; `ĉ⁻¹g ∈ Γ̂ₙ(A)`. For `1 ⊕ 1` the swap is non-scalar | true under Schur; proved at the pin | C01 |
| 3.6a, `H¹_ℳ(G, End⁰ M)` as intersection with the image of `H¹(End⁰)` | `p = 2`, `n = 2`, Schur, `m = 1` | `H⁰(ad) = k·Id`, `tr Id = 0`, `δ(1) ≠ 0`; image has dimension `h¹(ad⁰) − 1`, not `h¹(ad⁰)` | the README's reading is the tangent space | none |
| 3.6a, injectivity into `H¹(G, ad ρ ⊗ Frac(𝒪)/𝒪)` | `n = 2`, `𝒪 = ℤ₂`; level `𝒪/2` | trace `M₂(𝒪) → 𝒪` onto with saturated kernel, so the sequence stays exact after tensoring; scalars map by `x ↦ 2x`, onto `ℚ₂/ℤ₂`, zero on `ℤ/2` | injective at `Frac(𝒪)/𝒪` only; limit rightly taken inside `H¹(ad)` | none |
| 3.6a, isomorphism at level `m` | `R = 𝒪 ⊕ ℘`, `x = a + u`, `y = b + v` | `θ + εδ` multiplicative iff `δ(uv) = 0`, `δ(1) = 0`; centraliser of `ρ mod λ^m` is scalars, so classes over `θ` are lifts modulo `1 + εMₙ`; `det((1 + εc)ρ) = (1 + ε tr c)χ` | `Hom_𝒪(℘/℘², 𝒪/λ^m)` ↔ trace-zero classes with extension in `ℳ(m)` | none |
| 3.6a, passage to the limit | `λ^{−m}𝒪/𝒪 ⊂ λ^{−m−1}𝒪/𝒪` | filtered colimit of subgroups injects into `lim H¹(ad ⊗ λ^{−m}𝒪/𝒪) = H¹(ad ⊗ Frac(𝒪)/𝒪)`; `Hom(℘/℘², −)` commutes, `℘` finitely generated | second isomorphism follows | none |
| Check tangentTorsion_level_one | `m = 1` | `𝔪 = λ ⊕ ℘`, `(λ, 𝔪²) = λ𝒪 ⊕ (λ℘ + ℘²)`, quotient `℘/(λ℘ + ℘²)` | true | none |
| Check tangentTorsion_rank_one | `n = 1` | `R_ℳ` a quotient of `𝒪`; `θ` forces `R_ℳ = 𝒪`, `℘ = 0`, `ad⁰ = 0` | both sides `0` | none |
| Check tangentTorsion_trace_boundary | `p = 2`, `n = 2`, Schur | `tr(a·Id) = 2a = 0`, so `1 ∉ tr H⁰(ad)`, `δ(1) ≠ 0` in `H¹(ad⁰)`, `0` in `H¹(ad)` | true; agrees with LocalGaloisDeformationRings §8.6, sixth Check | none |
| DDT locators | Theorem 2.36, Lemmas 2.39, 2.40, credits, Schur note | printed pp. 73, 75, 76 (DDT lines 2747, 2810, 2825); credits p. 74 (lines 2753–2754, 2787); Schur note p. 73 (lines 2732–2733) | as cited | none |
| Headlines (4.10, 5.6 in Lean) | elaboration at this head | two `sorry` warnings, lines 50 and 65, nothing else; file unchanged from `main` | the diff touches no headline | none |

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.6a | ArithmeticGaloisDuality §D8.1, *First-order Galois cocycle comparison* | yes, on `main`; this pull request leaves §D8.1 as it is | yes | lifts ↔ cocycles and conjugation ↔ coboundaries for every ring; `det` ↔ `tr` for `End_k(V)` over a field (C01) |
| 3.6a | ArithmeticGaloisDuality §D8.1, *Trace-zero adjoint duality without division by n* | yes | yes | `tr` onto; `δ` injective when `char k ∣ n` and `H⁰(ad) = k·Id` |
| 3.6a | SelmerIwasawaCohomology §2A.4, *Determinant tangent fibres* | yes | yes | `det(1 + εX) = 1 + ε tr X`; trace sequence exact for `p ∣ n` |
| 3.6a | LocalGaloisDeformationRings §F.1.3 | yes | yes | strict classes `Lift/Γ̂ₙ(A)` |
| 3.6a | LocalGaloisDeformationRings §F.1.7 | yes | yes | pointwise `det ρ = χ_A`, every `p` |
| 3.6a | LocalGaloisDeformationRings §F.2.1 | yes | yes | topologically finitely generated groups satisfy `Φ_p` |
| 3.6a | LocalGaloisDeformationRings §F.2.9 | yes | yes | fixed-determinant representability under `Φ_p`, Schur case, no `p ∤ n` |
| 3.6a | LocalGaloisDeformationRings §8.6 and its Checks | yes | yes | category-cut local rings, tangent `L_S ∩ ker tr_*`; the `p = 2`, `d = 2` Check |
| 3.6a | Tau Ceti `TauCeti.ContCohomology.H1` | yes, at the pin | yes | `TauCeti/RepresentationTheory/Homological/ContCohomology/LowDegree.lean` |

- Source locators checked against the text: 5, all in DDT (Theorem 2.36, p. 73; Lemma 2.39, p. 75; Lemma 2.40 with its proof, p. 76; the credits, p. 74; the Schur remark, p. 73), printed pages read from the page feet.
- Library declarations opened at the pin: 5 (`TauCeti.ContCohomology.H1`; the two in `Deformation/Schur.lean` and the two in `Deformation/FirstOrder.lean` named in C01).
- Cross-roadmap citations resolved: 8 sections, all on `main`.
- Record: against the merge base one heading is added (3.6a); no layer, section or item is removed, retitled or renumbered; three old lines are extended and two references added.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 142 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else; its three signatures are those on `main`.
- Seeded sample: of the fifteen targets only 3.6a lies in the change; the other fourteen (3.4, 3.5, 4.4, 5.1, 5.2, 5.5, 5.6, 5.7, 6.3, 6.4, 7.1, 8.3, 8.4, 8.8) are untouched and neither cite 3.6a nor depend on it. The README flags no locator as unverified.
- Previous review (same folder text): no finding; its C01 is not applied and is repeated above. Overlaps: no id dropped or defined only by a revision; the parent pull request carries this folder with identical text, and the description orders this part first. The description's line on §3.6a agrees with the head.

Overlap check: read LocalGaloisDeformationRings, PotentialAutomorphyInfrastructurePartII, GL2ModularityLifting, ModularityAndLanglandsExtensionsPartII, AutomorphyLiftingBeyondTaylorWiles, OrdinaryAutomorphicFormsAndModularityLiftingPartII. One object shared: the deformation condition cut out by a category, owned for local Galois groups and finite-length modules by LocalGaloisDeformationRings §8.6, which 3.6a cites; the version for topologically finitely generated profinite groups with the `℘/℘²` comparison is owned here (*Scope and ownership*), and no other roadmap on `main` states that comparison.

Source independence: changed passages only; 6 passages compared with 1 source (DDT §2.6: the setup, Theorem 2.36, the definitions of `ℳ(m)` and `H¹_ℳ`, Lemma 2.40 with the limit, the proof sketch, the credits), none shared beyond the closure list "subobjects, quotients and direct products", which the mathematics forces; largest share of the README's source mentions ACC (38), then Gee (36) and KW final (35), DDT 8; contents not compared, since the change adds, removes or reorders no layer.

Research link: §3.6a is Wiles's identification of the cotangent module `℘/℘²` of a deformation ring at an `𝒪`-valued point with a Selmer group with `Frac(𝒪)/𝒪` coefficients (Wiles 1995, as in Darmon–Diamond–Taylor 1995, §2.6), the Galois side of the numerical criterion for `R = T`; rests on the README's references and DDT p. 74.

## Not verifiable

- Wiles (1995), credited for Lemma 2.40 without a locator: not read; every locator of the section is into DDT.
- The pagination of DDT in the published *Current Developments in Mathematics* volume: the README cites the authors' 2007 PDF by its own pages, and the volume was not read.

## Source issues

- **Error** in DDT at §2.6, the definition before Lemma 2.39, p. 75: the source says the trace-zero group is `H¹(G, End⁰ M)` intersected with `H¹_D(G, End M)`, as if the first were a subgroup of `H¹(G, End M)`, which fails when `ℓ` divides `d`; it should be the intersection with the image of `H¹(G, End⁰ M)`, else Lemma 2.39's right side is one dimension too large for Schur `ρ̄`; affects a stated result.

## For the human reviewers

- none

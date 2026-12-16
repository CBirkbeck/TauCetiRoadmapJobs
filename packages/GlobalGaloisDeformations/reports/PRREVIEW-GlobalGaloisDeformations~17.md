# Review of GlobalGaloisDeformations (pull request #6704 at 8118a5d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 93 changed lines since `2eed295`. I checked the new §3.6a (the representability of the rings of type `(𝒪, χ, ℳ)` and Wiles's tangent isomorphisms at `𝒪`-valued points with torsion coefficients), its three Checks and the lines that go with it in the guide to the build, the Layer R04.3 Dependencies, *Scope and ownership* and the references. All five DDT locators were read in the text, every supplier citation of the section was resolved, the elaboration and the dependency check were run, and the README was compared with `main` as a record. The mathematics is correct, including the corrected definition of the trace-zero classes when `p ∣ n`. The verdict is accepted, with one small correction and no format notes: two steps of §3.6a are already proved in the pinned Tau Ceti and the section does not name them. There is one question for the author and nothing for a human to decide.

## C01 — Two steps of §3.6a are already proved in the pinned Tau Ceti, and the section names neither

An implementer who follows the *Needs* line of 3.6a would prove these two facts again, because the line points only to field-coefficient suppliers.

The first is the remark after the Theorem 2.36 locator (lines 320–322) that "for Schur `ρ̄` conjugacy of two lifts is conjugacy by `Γ̂ₙ(A)` up to a scalar". The pinned Tau Ceti proves it as `MonoidHom.IsSchur.exists_mem_ker_map_conj_eq`, for any coefficient ring whose units surject onto those of `k`, and as `TauCeti.Deformation.StrictClass.mk_eq_mk_iff_of_isSchur` for objects of the Artinian coefficient category, both in `TauCeti/RingTheory/Deformation/Schur.lean`. The second is the step of the proof sketch at coefficients `𝒪/λ^m` (lines 357–360): a dual-number lift has determinant `χ` exactly when its cocycle has trace zero, and its class is a class of `H¹(G, End M)` coming from `H¹(G, End⁰ M)`. The pinned Tau Ceti proves this over every commutative ring as `TauCeti.DualNumberLift.hasConstDet_iff_exists_trace_eq_zero` and `TauCeti.DualNumberDeformation.hasConstDet_iff_equivH1_mem_range` in `TauCeti/RingTheory/Deformation/FirstOrder.lean`. By contrast, ArithmeticGaloisDuality §D8.1 and SelmerIwasawaCohomology §2A.4, which the *Needs* line cites, are stated over a field `k`. The Tau Ceti file works with the cohomology of an abstract group and imposes no continuity, so it gives the algebraic step only; the continuous comparison stays with `TauCeti.ContCohomology.H1`, which the line already cites. The repair is to add these four names to the *Needs* line of 3.6a.

## Questions for the author

- Is topological finite generation of `G` meant, rather than Mazur's condition `Φ_p`? LocalGaloisDeformationRings §F.2.9, which 3.6a cites, gives fixed-determinant representability under `Φ_p` for Schur `ρ̄`. The groups `G_{F,S}` this roadmap works with satisfy `Φ_p` but are not known in general to be topologically finitely generated. As 3.6a is stated, a user must first pass to the quotient through which all lifts factor. The argument I would expect (Schlessinger's conditions for the subfunctor cut out by `ℳ`) seems to work under `Φ_p`. I could not check this against a source: Ramakrishna's paper, which the section credits, is not in the references, and DDT states the theorem only for topologically finitely generated `G`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.6a, representability of type `(𝒪, χ, ℳ)` | hypotheses against DDT p. 73; `n = 1` | DDT: `G` top. f.g., full subcategory closed under sub/quotients/products containing `M_ρ̄`, `det = χ`. `n = 1`: functor is a point where `χ_A ∈ ℳ`, `R = 𝒪/λ^a` | same hypotheses; representable, nonempty at `k` because `χ̄ ∈ ℳ` | none |
| 3.6a, Schur conjugacy remark | `gρg⁻¹ = ρ′`, `g ∈ GLₙ(A)`; `ρ̄ = 1 ⊕ 1` | `ḡ` centralises `ρ̄`, so `ḡ = c ∈ kˣ`; lift `ĉ`; `ĉ⁻¹g ∈ Γ̂ₙ(A)`. For `1 ⊕ 1` the swap is a non-scalar `ḡ` | holds under Schur, as stated; proved at the pin | C01 |
| 3.6a, `H¹_ℳ(G, End⁰ M)` as intersection with the image | `p = 2`, `n = 2`, Schur `ρ̄`, `m = 1` | `H⁰(ad) = k·Id`, `tr Id = 0`, so `δ` injective; image of `H¹(ad⁰)` has dim `h¹(ad⁰) − 1`; reading inside `H¹(ad⁰)` gives `h¹(ad⁰)` | the README's reading is the tangent space | none (source issue below) |
| 3.6a, injectivity into `H¹(G, ad ρ ⊗ Frac(𝒪)/𝒪)` | `n = 2`, `𝒪 = ℤ₂`; level `𝒪/2` | trace of scalars is `x ↦ 2x` on `ℚ₂/ℤ₂`, onto (`2^{−j} = 2·2^{−j−1}`); on `ℤ/2` it is zero | injective only at `Frac(𝒪)/𝒪`; the limit is rightly formed inside `H¹(ad)` | none |
| 3.6a, isomorphism at level `m` | `R = 𝒪 ⊕ ℘`, `x = a + u`, `y = b + v` | `δ(xy) = aδ(v) + bδ(u) = θ(x)δ(y) + θ(y)δ(x)` iff `δ(1) = 0`, `δ(℘²) = 0`; `det((1 + εc)ρ_m) = (1 + ε tr c)χ` | maps over `θ` are `Hom_𝒪(℘/℘², 𝒪/λ^m)`; type means `tr c = 0` and `E_c ∈ ℳ(m)` | none |
| 3.6a, passage to the limit | transition `𝒪/λ^m → 𝒪/λ^{m+1}`, multiplication by `λ` | pushout of an `ℳ(m)` extension is a quotient of `M_{m+1} ⊕ E`, pullback a subobject of a product: in `ℳ(m+1)`; `℘` finitely generated | the second isomorphism follows | none |
| Check tangentTorsion_level_one | `m = 1` | `𝔪 = λ ⊕ ℘`, `(λ, 𝔪²) = λ𝒪 ⊕ (λ℘ + ℘²)`, quotient `℘/(λ℘ + ℘²)` | true; ties `m = 1` to Lemma 2.39 | none |
| Check tangentTorsion_rank_one | `n = 1` | only lift `χ_A`; `R = 𝒪/λ^a`, the point `θ` forces `R = 𝒪`, `℘ = 0`; `ad⁰ = 0` | both sides `0` for every `m` | none |
| Check tangentTorsion_trace_boundary | `p = 2`, `n = 2`, `X = diag(1, 0)` | `tr X = 1`; `g·X − X` has trace zero, is a coboundary in `ad`; `X − X′` invariant forces a scalar of trace `0 ≠ 1` | true; same as LocalGaloisDeformationRings §8.6 Check | none |
| DDT locators | Theorem 2.36, Lemmas 2.39, 2.40, credits | printed pp. 73, 75, 76 (DDT lines 2747, 2810, 2825); Mazur, Ramakrishna, Wiles p. 74 (lines 2752–2755, 2786–2787); Schur note p. 73 (2732–2733) | all as cited | none |
| Headlines 3.7–3.8, 4.10, 5.6, 8.7 | elaboration at this head | `Suggested.lean` unchanged; two `sorry` warnings (lines 50, 65), nothing else | the diff touches no headline | none |

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.6a | ArithmeticGaloisDuality §D8.1, *First-order Galois cocycle comparison* | yes (main; this pull request does not touch §D8.1) | yes | lifts ↔ cocycles, conjugation ↔ coboundaries, `det` ↔ `tr`; stated for algebras over a field, with the identities asserted for every ring |
| 3.6a | ArithmeticGaloisDuality §D8.1, *Trace-zero adjoint duality without division by n* | yes | yes | `tr` onto; `δ` injective when `char k ∣ n` and `H⁰(ad) = k·Id` (Check 3) |
| 3.6a | SelmerIwasawaCohomology §2A.4, *Determinant tangent fibres* | yes | yes | `det(1 + εX) = 1 + ε tr X`; trace sequence exact for `p ∣ n` |
| 3.6a | LocalGaloisDeformationRings §F.1.3 | yes | yes | strict classes `Lift/Γ̂ₙ(A)` |
| 3.6a | LocalGaloisDeformationRings §F.1.7 | yes | yes | pointwise `det ρ = χ_A`, every `p` |
| 3.6a | LocalGaloisDeformationRings §F.2.1 | yes | yes | topologically finitely generated groups satisfy `Φ_p` |
| 3.6a | LocalGaloisDeformationRings §F.2.9 | yes | yes | fixed-determinant representability under `Φ_p`, Schur case |
| 3.6a | LocalGaloisDeformationRings §8.6 and its Checks | yes | yes | local category-cut rings with fixed-determinant tangent `L_S ∩ ker tr_*`; the `p = 2`, `d = 2` Check |
| 3.6a | Tau Ceti `TauCeti.ContCohomology.H1` | yes, at the pin | yes | `Z¹/B¹` for any topological additive group with an action |

- Source locators checked against the text: 5 (DDT Theorem 2.36, p. 73; Lemma 2.39, p. 75; Lemma 2.40 with its proof, p. 76; the credits to Mazur, Ramakrishna and Wiles, p. 74; the Schur remark, p. 73). Printed pages were read from the page feet.
- Library declarations opened at the pin: `TauCeti.ContCohomology.Z1`, `H1`, `H1pi` (`TauCeti/RepresentationTheory/Homological/ContCohomology/LowDegree.lean`); `MonoidHom.IsSchur.exists_mem_ker_map_conj_eq`, `TauCeti.Deformation.StrictClass.mk_eq_mk_iff_of_isSchur` (`TauCeti/RingTheory/Deformation/Schur.lean`); `TauCeti.DualNumberDeformation.hasConstDet_iff_equivH1_mem_range`, `TauCeti.DualNumberLift.hasConstDet_iff_exists_trace_eq_zero` (`TauCeti/RingTheory/Deformation/FirstOrder.lean`).
- Cross-roadmap citations resolved: 8 sections (the table above), all on `main`. The pull request's edits to ArithmeticGaloisDuality, AutomorphicGaloisRepresentations, DeformationAndDerivedPatchingAlgebra and PadicHodgeTheory delete no line this roadmap cites.
- Record: compared with `main`, one heading is added (3.6a). No layer, section or item is removed, retitled or renumbered. Three old lines are extended (the guide to the build, the Layer R04.3 Dependencies, *Scope and ownership*), and two references are added.
- Automatic checks: all passed (a note on `import Mathlib`, which is no remark). Dependency check: `depcheck: 38 roadmaps, 149 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 50, 65) and nothing else. The file and its three signatures are unchanged from `main`, and §3.6a falls inside the docstring's range "§§3.6–3.8" of statements that are not statable.
- Seeded sample: none of the fifteen targets (3.4, 3.8, 4.1, 4.6, 4.8, 4.11, 5.2, 5.13, 5.14, 6.3, 6.4, 6.8, 7.1, 8.2, 8.7) is changed, cites 3.6a or depends on it. The README flags no locator as unverified.
- Previous review, of the same 93 lines in the parent pull request: no remark, so nothing to repair. Overlaps: no id is dropped or defined only by a revision; the parent pull request carries this folder's text unchanged, and the description orders this part first. Pull request text: the description's line on §3.6a and its sentences on sources and citations agree with the head.

Overlap check: I read the scopes of LocalGaloisDeformationRings, PotentialAutomorphyInfrastructurePartII (on `main` and at its open revisions), GL2ModularityLifting, ModularityAndLanglandsExtensionsPartII, AutomorphyLiftingBeyondTaylorWiles and OrdinaryAutomorphicFormsAndModularityLiftingPartII. One object is shared. The deformation condition cut out by a category is owned for local Galois groups and finite-length modules by LocalGaloisDeformationRings §8.6, which 3.6a cites. The general version for topologically finitely generated profinite groups, with Wiles's comparison, is owned here (*Scope and ownership*). No roadmap on `main` or at an open head, the sibling checkouts included, states the `℘/℘²` comparison, apart from this roadmap and its copy in the parent pull request.

Source independence: changed passages only. I compared 6 passages with 1 source, DDT §2.6: the setup of the category and the lifts; Theorem 2.36; the definitions of `ℳ(m)` and `H¹_ℳ`; Lemma 2.40 with the limit; the proof sketch against the proofs of Lemmas 2.39–2.40; the credits. The longest shared run is 6 words, the closure list "subobjects, quotients and direct products and", which the mathematics forces. The largest share of the README's locators is KW final, 35 citations, against 21 for Gee and 5 for DDT. Contents were not compared, because the change adds, removes or reorders no layer.

Research link: §3.6a is Wiles's identification of the cotangent module `℘/℘²` of a deformation ring at an `𝒪`-valued point with a Selmer group with `Frac(𝒪)/𝒪` coefficients (Wiles 1995, in the form of Darmon–Diamond–Taylor 1995, §2.6). This is the Galois side of Wiles's numerical criterion for `R = T`. This line rests on the README's references and on DDT p. 74.

## Not verifiable

- Wiles (1995), credited for Lemma 2.40 without a locator: not read. Every locator of the section is into DDT.
- The pagination and numbering of DDT in the published *Current Developments in Mathematics* volume: the README cites the authors' 2007 PDF by its own pages, and the published volume was not read.

## Source issues

- **Error** in DDT at §2.6, the definition before Lemma 2.39, p. 75: the source says the trace-zero group is `H¹(G, End⁰ M)` intersected with `H¹_D(G, End M)`, as though the first were a subgroup of `H¹(G, End M)`, which fails when `ℓ` divides `d`; it should be the intersection with the image of `H¹(G, End⁰ M)`, else Lemma 2.39's right side is one dimension too large for Schur `ρ̄`; affects a stated result.

## For the human reviewers

- none

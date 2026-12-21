# Review of GaloisParametersForLAlgebraicRepresentations (pull request #7670 at e3411f0)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the folder has no `Suggested.lean`, so the roadmap has no acceptance test and nothing of it was built. The mathematics of the README was recomputed against Buzzard–Gee, Adams–Vogan and Shin at the cited locators and no false statement was found; the sign and Frobenius conventions agree with the sources and with the suppliers. There is one small correction and one format note, and nothing is left for a human to decide.

## R01 (P2) — The roadmap folder has no `Suggested.lean`

The folder `TauCetiRoadmap/GaloisParametersForLAlgebraicRepresentations/` holds `README.md` and `metadata.toml` only. A roadmap's Lean file is its acceptance test: it states the headline theorems that are statable against the pinned Mathlib and Tau Ceti, and its module docstring names each headline that is not statable and the carrier it lacks. Without the file there is nothing to elaborate, an implementer cannot tell which of the targets of 6.1 and of Layer 7 can already be written, and the repository's checks on a roadmap folder do not run at this head.

The smallest change is to add `TauCetiRoadmap/GaloisParametersForLAlgebraicRepresentations/Suggested.lean` in the usual form: one module docstring ("… : target signatures", saying that the roadmap is the README), `namespace TauCetiRoadmap.GaloisParametersForLAlgebraicRepresentations`, imports of the Mathlib and Tau Ceti modules it uses, and each statable headline with `sorry`. A file that states nothing is correct when nothing is statable, provided the docstring says so headline by headline: the conjunction of the three local conditions (6.1) and the four comparisons (7.1–7.4), each with the carrier missing at the pins. A search of the pinned Tau Ceti found the crossed-cocycle declarations and the fixed-basis criterion that 1.1 and 5.1 name, and found no declaration of the L-group of a reductive group, of an automorphic representation of a general reductive group, or of the local L-algebraicity predicate; the docstring should record what the author finds for each headline. No stand-in, free `Prop`-valued predicate or sorried definition should replace a carrier that is missing.

## C01 — The routes of 5.1 and 7.4 use two theorems that their `*Needs:*` lines do not list

Section 5.1 constructs the test data "by linearity of affine algebraic groups", and 7.4 proves independence of the faithful representation by "generation by a faithful representation and its dual" (lines 146 and 230). Neither `*Needs:*` line names a provider, so the schedule read from those lines does not see the dependency and a reader cannot tell whether the two facts are to be proved here.

Both are in the pinned Tau Ceti: `TauCeti.AffineGroupSchemeCat.exists_isClosedImmersion_generalLinear` (`TauCeti/Algebra/AlgebraicGroup/Representation/Embedding.lean`) is the closed embedding of a finite-type affine group scheme over a field in some `GLₙ`, and `TauCeti.FGComoduleCat.exists_isTensorGenerator` (`TauCeti/Algebra/Coalgebra/Comodule/Finite/TensorGenerator.lean`) is the existence of a tensor generator for the finite comodules of a finitely generated Hopf algebra. Naming the first on the `*Needs:*` line of 5.1 and the second on that of 7.4 (or ReductiveGroups Layer 1, which records both) closes this.

## N01 — Two `*Needs:*`-adjacent phrases are conditional

The `*Needs:*` line of 5.1 ends "for the comparison when the regular-period-ring hypotheses are available", and 7.3 asks for a comparison with the real `GLₙ` correspondence "where available". A `*Needs:*` line holds prerequisites only, and a target is either stated or not: the remark of 5.1 would sit better in the prose above the line, and 7.3 could name AutomorphicFormsOnReductiveGroups §2.5 as the correspondence it compares with.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ReductiveGroups §7.2 | yes | yes | root datum and Weyl group of `(G,T)` |
| 1.1 | ReductiveGroupsPartII §§RG2.5.1, RG2.5.2 | yes | yes | dual group with pinned Galois action; L-group and finite forms |
| 1.1 | LanglandsParametersAndPacketsDictionary §3.3 | yes | yes | Galois parameters over a topological ring, up to dual conjugacy, no semisimplicity |
| 1.2 | ArithmeticGaloisRepresentations §§2.1, 4.1 | yes | yes | decomposition groups; `GaloisRep.IsComplexConjugation v c` |
| 1.2 | ReductiveGroupsPartII §§RG2.5.1, RG2.5.2 | yes | yes | as for 1.1 |
| 1.2 | LanglandsParametersAndPacketsDictionary §§0.1, 0.3 | yes | yes | local Weil datum; complex L-group and finite forms |
| 1.3 | ReductiveGroups §§4.3, 7.1, 7.2 | yes | yes | tori, Borel pairs, root datum |
| 1.3 | PadicPeriodRings §2.1 | yes | yes | completed algebraic closure with functoriality under valued embeddings |
| 2.1 | AutomorphicFormsOnReductiveGroups §§2.1, 3.2, 3.4 | yes | yes | admissible modules; `IsAutomorphicRepresentation`; restricted tensor with reference vectors |
| 2.1 | AdelicAlgebraicGroups §§1.1, 3.1 | yes | yes | integral models; compact subgroups hyperspecial outside a finite set |
| 2.1 | SmoothRepresentationsOfLocalGroups §SR.0.4 | yes | yes | admissibility |
| 2.1 | ArithmeticLocallySymmetricSpaces §ALS.F.6 | yes | yes | `LocallySymmetric.AutomorphicForm` |
| 2.2 | AutomorphicFormsOnReductiveGroups §§2.2, 5.1 | yes | yes | infinitesimal character as a Weyl orbit with ρ incorporated; `IsLAlgebraic` by `μ ∈ X*(T)` |
| 2.2 | ReductiveGroups §§4.3, 7.1, 7.2 | yes | yes | as for 1.3 |
| 3.1 | SmoothRepresentationsOfLocalGroups §§SR.0.4, SR.1.2 | yes | yes | admissibility; level algebras and double cosets |
| 3.1 | ReductiveGroupsPartII §§RG2.1.1, RG2.3.1, RG2.4.4 | yes | yes | rational tori; smooth models; Iwasawa decomposition at a special point |
| 3.1 | AdelicAlgebraicGroups §2.2 | yes | yes | modulus character of a parabolic |
| 3.2 | ArithmeticGaloisRepresentations §2.9 | yes | yes | ramification of L-parameters |
| 3.2 | LanglandsParametersAndPacketsDictionary §§0.1, 0.3 | yes | yes | as for 1.2 |
| 4.1 | AutomorphicFormsOnReductiveGroups §§2.2, 2.4 | yes | yes | infinitesimal characters; essential square-integrability modulo the full real split centre |
| 4.1 | ReductiveGroups §§4.3, 7.2 | yes | yes | tori, root datum |
| 4.1 | LanglandsParametersAndPacketsDictionary §§2.1, 3.1, 3.4 | yes (3.4 added by this pull request) | yes | Levi subgroups of the L-group; L-parameters; L-algebraic real parameter and its involution |
| 4.2 | LanglandsParametersAndPacketsDictionary §§2.1, 2.2, 2.3, 2.4, 3.1, 3.4 | yes | yes | standard Levi representatives and relevance; involution `α` |
| 4.2 | AutomorphicFormsOnReductiveGroups §§2.3, 2.4 | yes | yes | normalized real induction; the classification in 2.4 uses the open chamber, the closed-chamber quotient relation is this roadmap's own (7.3) |
| 4.2 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | L-group functoriality for Levi inclusions |
| 5.1 | ArithmeticGaloisRepresentations §1.5 | yes | yes | descent of coefficients from `ℚ̄_ℓ` |
| 5.1 | PadicPeriodRings §§2.1, 3.1 | yes | yes | `C_K`; `B_dR` with its Galois action |
| 5.1 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | finite form of the L-group |
| 5.2 | PadicPeriodRings §2.1 | yes | yes | as above |
| 5.2 | ArithmeticGaloisRepresentations §1.2 | yes | yes | Tate twists |
| 7.1 | AutomorphicFormsOnReductiveGroups §3.5 | yes | yes | spherical lines and Flath factorization |
| 7.2 | SmoothRepresentationsOfLocalGroups §§SR.3.1, SR.4.1, SR.4.2 | yes | yes | unramified characters; normalized Satake transform; pseudoroots and the spherical-line statement with value `q^{1/2}(X₁+X₂)` |
| 7.3 | AutomorphicFormsOnReductiveGroups §§2.4, 2.5 | yes | yes | discrete series; archimedean parameters, `recGL` |
| 7.3 | LanglandsParametersAndPacketsDictionary §§2.1, 2.2, 3.1 | yes | yes | as for 4.2 |
| 7.4 | PadicPeriodRings §7.3 | yes | yes | comparison-map predicates and coefficient independence |
| 7.4 | PadicHodgeTheory §§3.3, 4.6 | yes | yes | Hodge–Tate descent; `μ(t)=t^Θ` with `ℚ_p(1)` of weight `+1`, inverted in 7.4 as the README says |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 sections of `Ĝ(R) ⋊ Γ_F` | split `GLₙ`; norm-one torus of a quadratic extension | trivial action gives a homomorphism in the first coordinate; nontrivial element acts by `s ↦ s⁻¹` on `ℂˣ` | Checks true | none |
| 1.2 change of `e_v` to `e_v ∘ γ` | `d_v(τ) = e_v⁻¹ τ e_v` | new map `γ⁻¹ e_v⁻¹ τ e_v γ = γ⁻¹ d_v(τ) γ`; `Res_{E/F}𝔾_m`: swap at inert, trivial at split | agrees | none |
| 1.3 labels | BG Remark 3.2.3 (arXiv v3) | `b` gives `w`, `σ`, `v`, `j`; class descended to `F̄`, pushed to `F̄_v`: same recipe; complex place has two labels | agrees | none |
| 2.1 factored presentation | constants; `K`-finite vectors | trivial representation occurs; AutomorphicFormsOnReductiveGroups §3.2 says the same of the compact-finite carrier | agrees | none |
| 2.2 L-algebraicity | trivial of `GL₂(ℝ)`; `|det|^{1/2}`; `1`, `sgn` on `GL₁(ℝ)` | `(1/2,−1/2)` not integral; `(1,0)` integral; both weight `0`; BG §2.3 gives the same values | agrees | none |
| 3.1 spherical relation | `GL₂`, `g = diag(ϖ,1)`, upper triangular Borel | `q` cosets with `δ^{1/2}ν = q^{−1/2}t₁`, one with `q^{1/2}t₂`: total `√q(t₁+t₂)`; trivial rep: `q+1 = √q(q^{1/2}+q^{−1/2})`; `GL₁`: `t = χ(ϖ)` | agrees | none |
| 3.2 unramified match | two lifts of Frobenius; torus with inversion; ambiguity of `t` | inertia acts trivially on `Ĝ`, so `g(1,τ)g⁻¹ = (1,τ)`; `s(t,σ)s⁻¹ = (s²t,σ)`; kernel of restriction to `X_*(T)^Γ` is `(1−σ)T̂`, absorbed by conjugacy | sound, both directions | none |
| 4.1 relative discrete series relation | `GL₁(ℝ)`: `1`, `sgn` | same infinitesimal character `0`; `a(−1)` acts by `1`, `−1`; `â(u) = φ(j) = 1`, `−1`; AV Prop. 4.6 and its remark on signs of the split torus | agrees | none |
| 4.2 packet relation and involution | `|det|^{1/2}` of `GL₂(ℝ)` | quotient of normalized induction of `(|·|,1)` (subrepresentation needs `(1,|·|)`); exponent `(1,0)` pairs `1 ≥ 0`; `α = diag(i·i,1)·1 = diag(−1,1)`; AV Def. 4.10, 6.15 use closed chamber and quotients | agrees | none |
| LanglandsParametersAndPacketsDictionary §3.4 as used | general `A`, `J`; `GL₂` with `J = [[0,−1],[1,0]]` | `α² = A(i,i)²J² = A(−1,−1)² = 1`; `A(−1,1)αA(−1,1)⁻¹ = A(−i,−i)J`; `(iJ)² = I`; `diag(−1,1)J diag(−1,1) = −J` | agrees with BG Lemma 2.3.2 | none |
| 5.1 de Rham test | trivial representation; cocycle case | basis of fixed vectors iff `dim_k D_dR = dim V`; first coordinate alone is a cocycle, not a homomorphism | agrees | none |
| 5.2 graded spaces and sign | `V = ℚ_p(1)`, `λ = 1` | `γ(c⊗e) = γ(c)χ(γ)e = χ^{−m}c⊗e` forces `m = −1`; right side: `λ(t⁻¹) = t⁻¹ = t^m`, `m = −1`; `χ_cyc(Frob_geom) = q⁻¹ = |ϖ|` | consistent with 3.2 and Shin Conj. 3.1.2(ii) | none |
| 6.1 conjunction | finite set `S`; place over `p`; real place | match at `v` forces `π_v` unramified, so ramified places lie in the complement; enlarging `S` keeps the first condition only | equivalence holds both ways | none |
| 7.1 independence of presentation | rescaling reference vectors | restricted tensor unchanged up to isomorphism (supplier §3.4 `rescale`) | agrees | none |
| 7.2 normalized Satake | unramified twist `|ξ|^s` | `r_{π⊗χ}(Frob_geom) = ξ̂(q^{−s}) r_π(Frob_geom)`, BG Remark 2.2.1 | agrees | none |
| 7.3 real packets | `1`, `sgn`, `|·|` on `GL₁(ℝ)` | `A(i,i)J`: `1·1`, `1·(−1)`, `(i·i)·1`: `1, −1, −1` | agrees | none |
| 7.4 Hodge–Tate class | `ℚ_p ⊕ ℚ_p(1)`; finite image | supplier: `μ_Sen = diag(1,t)`; `μ_Sen(t⁻¹) = diag(1,t⁻¹)`, weight `−1` line is `D_{−1}`; `Θ = 0` gives trivial cocharacter | agrees | none |

- Downstream use: "ρ is associated to π" (Buzzard–Gee Conjecture 3.2.1, the statement the description names), 7 clauses: connected reductive `G/F` → ReductiveGroups, ReductiveGroupsPartII; factored automorphic π → 2.1; L-algebraic → 2.2 with AutomorphicFormsOnReductiveGroups §5.1; continuous section ρ over `ℚ̄_p` → 1.1 with LanglandsParametersAndPacketsDictionary §3.3; unramified match at cofinitely many places → 3.2; de Rham with labelled cocharacter at every `v | p` → 5.1, 5.2; involution at every real place → 4.2 with LanglandsParametersAndPacketsDictionary §3.4; conjunction → 6.1. Not in Lean: R01.
- Source locators checked against the text: 20 (BG §§2.1, 2.2, 2.3, 2.4, Def. 2.3.1, 3.1.1, Lemmas 2.3.2, 2.4.1, Conj. 3.2.1, Remarks 3.2.3, 3.2.5 in arXiv v3; AV Prop. 4.6, Def. 4.10, 6.6, 6.15, (6.12), Lemmas 6.13–6.14 in arXiv v3; Shin §1.4, Conj. 3.1.2, Remark 3.1.3).
- Library declarations opened at the pin: 5 (`TauCeti.CrossedCocycle.semidirectHomEquiv` and `continuousSubMulAction` in `TauCeti/GroupTheory/CrossedCocycle/`; `Representation.periodComparison_surjective_iff_exists_basis` in `TauCeti/RepresentationTheory/PeriodRing/FixedBasis.lean`; the two of C01).
- Cross-roadmap citations resolved on main: 46 section ids in 10 roadmaps, all present; §3.4 of LanglandsParametersAndPacketsDictionary at this pull request's head.
- Dependency check, run by hand: `depcheck: 66 roadmaps, 240 edges, 0 problem(s)`. Section check, run by hand: `sections: 0 finding(s)`. No elaboration: there is no Lean file (R01).
- Conventions against a neighbouring roadmap: AutomorphicGaloisRepresentationsPartII also sends uniformisers to geometric Frobenius and gives the cyclotomic character Hodge–Tate weight `−1`, as here.
- Overlap check: read AutomorphicFormsOnReductiveGroups, LanglandsParametersAndPacketsDictionary, AutomorphicGaloisRepresentationsPartII; nothing shared (the first owns the local algebraicity predicates, which are cited; the second owns parameters and, by this pull request, the real involution, cited; the third owns attached representations for `GLₙ` only).
- Filed text: none found.

Source independence: 7 passages compared with 3 sources, none shared; largest share BG, 14 of 20 locators; contents compared with BG: independent (Layer 2 precedes Layer 3 where BG has §2.2 before §3.1, Layer 4 rests on AV, Layer 7 has no counterpart; the order is forced by the `*Needs:*` lines of 3.1, 4.2 and 5.2).

Research link: The three conditions are those of Buzzard–Gee, Conjecture 3.2.1 (2014); Shin (2024) restates it as Conjecture 3.1.2 and proves cases for classical groups; the real packets are those of Adams–Vogan (arXiv 2015). Rests on the README's sources, each read.

Scope: mainstream mathematics — number theory; headline notions from Buzzard–Gee, LMS Lecture Note Ser. 414, Cambridge Univ. Press 2014, pp. 135–187 (venue read in Shin's bibliography; arXiv v3 read). The pull request's author is a coauthor of it; the statements rest on that refereed text. Shin's paper uses the conjecture.

## Filed text

Filed text: none found.

## Not verifiable

- The targeted build and the elaboration of the Lean file: there is no Lean file at this head.
- The repository's text scanners did not run at this head, for the same reason; the dependency check and the section check were run by hand and pass.
- The printed (Cambridge) text of Buzzard–Gee and the journal text of Adams–Vogan were not read; locators were checked in arXiv v3 of each, which is what the README links.

## Source issues

- none

## For the human reviewers

- none

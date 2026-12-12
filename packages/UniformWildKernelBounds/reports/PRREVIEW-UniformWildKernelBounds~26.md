# Review of UniformWildKernelBounds (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/UniformWildKernelBounds/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `f0da4ff`. Accepted, with no finding. All 50 lines arrived through the merge of main (the README at the merge base already has them): two supplier citations repointed, both correct, and the window statement (e₀) of 3.20 made a section of its own, 3.24, with the same text. The statement of 3.24 holds where it was computed and matches the formal proof's declarations. Two small corrections on 3.24 (it has no labels, and its `*Needs:*` line names no section), one on a supplier citation of 3.22 that names the wrong sections of PadicFamilies, and one carried format note, none blocking. The scope and licence of the formal proof remain for the human reviewers.

## C01 — Section 3.24 carries neither `*Origin:*` nor `*Method of the formal proof:*`, against the Labels paragraph and the description

The Labels paragraph of the Conventions says "Under each section heading, `*Origin:*` says where its statement comes from", and the description says "Each section that states something to prove now carries `*Origin:*`". Section 3.24 (line 2897), which main made out of clause (e₀) of 3.20 and which this branch received by merging main, states a theorem and has neither label, so a reader of 3.24 alone cannot tell that it is a theorem of [FormalProof] whose route is not given (3.20(e), line 2207, still says so, of "(e₀)"). The README has 59 `*Origin:*` lines and 56 method lines, as before the merge.

The smallest change: give 3.24 the two labels, as 3.23 has them. Its origin is an adaptation of a published result: the exponent bound for unitary generic representations (Jacquet–Shalika 1981 in the unramified case; Bernstein, Tadić), applied after the twist of `Π` to a unitary representation.

## C02 — The `*Needs:*` line of 3.24 names no section, although this pull request states the general theorem in AutomorphicLFunctionsAndLocalFactors §AL.3.3.8a

The line reads "*Needs:* the cited [FormalProof] development" (line 2913). A formal proof outside the library is a source, not something an implementer can build on, and the line names none of the carriers of the statement. The general theorem is in the library's roadmaps: AutomorphicLFunctionsAndLocalFactors §AL.3.3.8a, which this pull request adds, states that an irreducible unitary generic representation of `GL_n(F)` is an irreducible induction of twists `π_i|det|^{t_i}` of square-integrable representations with `|t_i| < 1/2`. When the cuspidal support of `Π_w` consists of characters with no ratio `|·|^{±1}`, each `π_i` is a unitary character, and `|ξ(ϖ_w)| = (Nw)^{t − t_i}` lies in the window; `t` is the exponent of the twist that makes `Π` unitary. The converse is the one-line computation in the table below.

The smallest change: replace the line by one that cites §AL.3.3.8a (with the sections that give the unitary twist of a cuspidal representation and the genericity of its local components, which §AL.3.3.8 imports "from the cuspidal realization"), and, if wished, add a `*Corollary of:*` line naming §AL.3.3.8a, as LocalFactorsOfTwistsAndTypes 6.3 does. The supplier contracts already have a paragraph for AutomorphicLFunctionsAndLocalFactors, which would then list §AL.3.3.8a beside AL.3.3.8.

## C03 — The `*Needs:*` line of 3.22 cites PadicFamilies §§1.7, 1.8, 1.8a, 1.9 for the Galois representation of the eigenform, which is in its §4.1

The route of 3.22(c) and of (b′) takes "the Galois representation of the eigenform and its ordinarity" from PadicFamilies §§1.7, 1.8, 1.8a, 1.9 (lines 2754 and 2760). Those four sections state congruence modules and congruence ideals of an augmentation (1.7, 1.8), ordinary witnesses for an irreducible residual representation (1.8a) and the reduced Hida algebra of an irreducible residual representation (1.9); the form of (c) is residually `1 ⊕ χ̄_ℓ^{2m}φ̄`, and none of the four attaches a Galois representation to an eigenform. PadicFamilies §4.1 states the representation of a branch of the ordinary Hecke algebra with its specialisations at arithmetic points, and §4.2 its ordinary filtration at the prime. The supplier contracts of this README already name §4.1 "in 3.22(b′)", and the needs line of 4.2 lists it; the needs line of 3.22 (line 2825) does not. The text is not part of this change and the statement of 3.22 is unaffected.

The smallest change: write "PadicFamilies §§1.7, 1.8, 1.8a, 1.9, 4.1" in the needs line of 3.22 and at the two places of its route, with §4.2 if the filtration is taken from there.

## N01 — 0.2 and 0.3 state results that [FormalProof] proves but carry no method label

Carried from the previous review: both ask for proofs, and the family index asks every section that states something to prove for a method label. A method line on each would align them, or the Labels paragraph could note the exception it makes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 3.24, the window (moved from 3.20(e₀)) | `n = 1`, `Π = χ·abs^s`, `χ` unitary | `abs ξ(ϖ) = (Nw)^{−Re s}`; `t = −Re s`; `(Nw)^{t−1/2} < (Nw)^t < (Nw)^{t+1/2}` | holds |
| 3.24, the hypothesis on ratios | `GL₂`, support `{ξ·abs^{1/2}, ξ·abs^{−1/2}}`, `ξ` unitary (Steinberg twist) | ratio has value `Nw` or `(Nw)^{−1}` at `ϖ`: excluded; values `(Nw)^{∓1/2}` sit on the boundary, so the strict window would fail | hypothesis needed, present |
| 3.24, the converse | two characters in one window | `abs(ξ/ξ′)(ϖ) < (Nw)^{(t+1/2)−(t−1/2)} = Nw`, so the ratio is not of value `Nw`; symmetric in `ξ, ξ′` | holds for any `t` |
| 3.24 against [FormalProof] | `WinOf`, `winOf`, `WinUnl`, `winUnl` | formal: `IsTotallyComplex K`, `1 ≤ n`, `∃ t, ∀ v`, support of characters and unlinked ⇒ window; converse `∀ t v`, window ⇒ unlinked; README: same quantifier order | matches |
| 3.24 against §AL.3.3.8a | support of characters, unlinked | segments of length 1: `π_i` unitary characters, `abs t_i < 1/2`; `abs ξ(ϖ) = q^{−t_i}` up to the global twist | corollary |
| 3.1 route (citation changed) | ALS.2.11 Check; `K = ℚ`, `n = 1` | each cell at level `K(3)` has `#(K(3)/K(3M))` lifts; for `ℚ`, `n = 1`: `φ(3M)/2 ≤ 3M = (3M)^{n²[K:ℚ]}` | consistent |
| 3.17 route (citation changed) | §F.6.3 | states `deRham_iff_potentiallySemistable` for every `p`-adic field, `p = 2` and all Hodge–Tate weights included | covers the use |

The rows for the untouched statements stand as in the previous review, of `f0da4ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | ArithmeticLocallySymmetricSpaces ALS.2.11 | yes, on main and at this head | yes | finite triangulation at a neat level; lifted cells freely permuted by `K/K′` (its third Check) |
| 3.1 | ArithmeticLocallySymmetricSpaces ALS.2.4 | yes | yes | now the cohomological clause only; its text hands the triangulation to ALS.2.11 |
| 3.1 | ArithmeticLocallySymmetricSpaces ALS.1.5 | yes | yes | `RΓ(X_K, V) ≅ ⊕ RΓ(Γ_i, V)` for every compact open `K` |
| 3.1 | ArithmeticLocallySymmetricSpaces ALS.5b.5 | yes | yes | cuspidal cohomology maps injectively and Hecke-equivariantly to `H^*(X_K, V)`, no hypothesis |
| 3.1 | ArithmeticLocallySymmetricSpaces ALS.5b.6 | yes | yes | `F` totally real or CM, `π_∞` regular `L`-algebraic; its twist by `abs^{(n+1)/2}` of `π·abs^{(1−n)/2}` is `π·abs`, as the route says |
| 3.1 | AutomorphicFormsOnReductiveGroups §5.2 | yes | yes | cohomology with a specified coefficient; twists by algebraic characters move the coefficient |
| 3.1 | AutomorphicFormsOnReductiveGroups §5.5 | yes | yes | algebraicity in Clozel's convention and purity of the infinity type for cuspidal `GL_n` |
| 3.1 | LieHighestWeight (in RepresentationTheory) Layer 6 | yes | yes | the Weyl character and dimension formulas |
| 3.1 | ClassicalGroups (in RepresentationTheory) Layer 5 | yes | yes | §5.1: the product form `∏ (λ_i − λ_j + j − i)/(j − i)` for `GL_n`, polynomial in the weight |
| 3.17 | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes | yes | names `deRham_iff_potentiallySemistable`; §F.6 is the parent heading |
| 3.17 | PadicHodgeTheory §3.6 | yes | yes | labelled ordinary flags and their graded characters, for `K`, `E` finite over `ℚ_p` |
| 3.17 | PadicHodgeTheory §5.1 | yes | yes | the differential lattice of a de Rham representation; itself takes §F.6.3 as its supplier |
| 3.17 | PadicHodgeTheory §5.3 | yes | yes | `D_pst`, nilpotent monodromy and the Weil–Deligne representation by Fontaine's recipe |
| 3.20 | 3.24 (this roadmap) | yes | yes | forward reference; 3.24 needs no section of Layer 3, so no cycle |
| 3.20 | IntegralIwasawaTheory §3.4 | yes | yes | `μ = 0` iff bounded class-group `p`-ranks; norm descent `r_p Cl(F_n) ≤ r_p Cl(F′F_n) + v_p([F′:F])` |
| 3.20 | IntegralIwasawaTheory §5.6 | yes | yes | Ferrero–Washington for every finite abelian field and every prime |
| 3.20 | ArithmeticGaloisDuality R02.5.1 | yes | yes | the Greenberg–Wiles formula for a finite module over a number field |
| 3.20 | ClassFieldTheory Layer 7 | yes | yes | local Artin map and conductors; named in the needs line only, no step of the route cites it |
| 3.20 | ClassFieldTheory Layer 11 | yes | yes | global Artin reciprocity, used for the algebraic Hecke character of `K′` |
| 3.20 | ClassFieldTheory Layer 13 | yes | yes | class fields and ray class towers; named in the needs line only |
| 3.20 | Chebotarev Layer 10 | yes (completed roadmap) | yes | Dirichlet-density Chebotarev, used to choose the auxiliary prime `w` |
| 3.20 | EndoscopicTransferAndUnitaryTraceComparison §6.26 | yes | yes | cyclic automorphic induction for `GL_n`, any cyclic degree, `π_E` induced from cuspidal |
| 3.20 | PotentialAutomorphyInfrastructurePartII §0.8 | yes | yes | automorphy invariant under algebraic twists, `F` CM or totally real |
| 3.20 | PotentialAutomorphyInfrastructurePartII §0.9 | yes | yes | soluble base change and descent with `r` irreducible on `G_M`; the route records that irreducibility |
| 3.20 | PotentialAutomorphyInfrastructurePartII §7.5 | yes | yes | restriction of pseudodeformation rings to a finite-index subgroup is finite, under `Φ_p` |
| 3.20 | HeckeIdealsAndTaylorWilesRelations §3.13a | yes | yes | clauses (b), (d), (e), (f), (g) and (w1), (w2) are there; (f) for `2 ≤ n ≤ 4`, used with `n = 4` |
| 3.20 | HeckeIdealsAndTaylorWilesRelations §4.2a | yes | yes | patching data at a reducible residual determinant for the ideal `J` of §3.13a |
| 3.20 | HeckeIdealsAndTaylorWilesRelations §9.9 | yes | yes | (d) and (d′) are there, `p` odd, `L` CM unramified over `L⁺`; (d′) rests on (d) |
| 3.20 | AutomorphicGaloisRepresentationsPartII AG2.5 | yes | yes | holds the unit *Temperedness of regular unitary-type cuspidal forms* |
| 3.20 | AutomorphicGaloisRepresentationsPartII AG2.6 | yes | yes | holds the unit *Polarized coefficient-prime domination* |
| 3.20 | ModularityAndLanglandsExtensions §2.43 | yes | yes | irreducibility for a density-one set of primes, CM field, extremely regular weight |
| 3.22 | 3.24 (this roadmap) | yes | yes | replaces `3.20(e₀)` at three places; same statement |
| 3.22 | ModularForms Layer 0 and Conventions | yes | yes | character Eisenstein series with their constant terms (§0.1); the Conventions section is there |
| 3.22 | AlgebraicModularFormsAndSerreWeights §§1.2, 2.15 | yes | yes | cusp forms and the cusp ideal; the cuspidal exact sequence with its Hecke action |
| 3.22 | AlgebraicModularFormsAndSerreWeights §§2.1, 2.5–2.8, 2.10 | yes | yes | q-expansion principle, integral Hecke operators, eigensequences, the integral cusp lattice, diamonds |
| 3.22 | AlgebraicModularFormsAndSerreWeights §5.10 | yes | yes | Deligne–Serre lifting for any commuting family on a finite free module over a DVR |
| 3.22 | GL2AutomorphicRepresentationsAndTransfer R16.1.6 | yes | yes | automorphic functions of a finite level `K_f` over a number field |
| 3.22 | NoncommutativeAndEquivariantIwasawa §F.5 | yes | yes | classical Hilbert modular forms of parallel weight `k ≥ 2`, level and character, any totally real field |
| 3.22 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | (i): finite dimension at a fixed level, `K_∞`-types and ideal of finite codimension |
| 3.22 | AdelicAlgebraicGroups §4.2 | yes | yes | strong approximation, used for `SL₂` |
| 3.22 | DirichletPadicLFunctions §0.4 | yes | yes | `L(χ, 1 − k) = −B_{k,χ}/k` for primitive `χ`, `k ≥ 1` |
| 3.22 | DirichletPadicLFunctions §§2.3, 2.4 | yes | yes | the tame kernel and the integral tame measure, `p ∤ D` |
| 3.22 | PadicFamilies §§1.7, 1.8, 1.8a, 1.9 | yes | partly | congruence modules, and witnesses and Hida algebras at an irreducible residual representation; no Galois representation of an eigenform: see C03 |
| 3.22 | PotentialAutomorphyInfrastructurePartII §§0.8, 0.9 | yes | yes | as for 3.20 |
| 3.22 | PotentialAutomorphyInfrastructurePartII §3.5 (1) | yes | yes | descent to the definite unitary group, `Π_v ≅ π_w ∘ ι_w` at split places; HeckeIdealsAndTaylorWilesRelations §3.13a cites it so |
| 3.22 | HeckeIdealsAndTaylorWilesRelations §3.13a | yes | yes | clause (f): the sense of "automorphic" that (b′) and (d₁) use |
| 3.22 | BaseChangeAndGaloisRepresentationsForUnitaryGroups §14.1 | yes | yes | Galois representations of regular algebraic polarized cuspidal representations over a CM field, away from `ℓ` |
| 3.22 | BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 | yes | yes | Galois representations of definite unitary groups, CM extension unramified at finite places |
| 3.22 | IntegralIwasawaTheory §9.3 | yes | yes | holds the unit *Level-one Hasse lift*, every totally real field, prime and precision |
| 3.22 | ClassFieldTheory Layer 11 | yes | yes | Artin reciprocity for the two characters of finite order |
| 3.22 | Chebotarev Layer 10 | yes (completed roadmap) | yes | density statement used with Artin reciprocity |
| supplier contracts | ArithmeticLocallySymmetricSpaces ALS.2.11, ALS.2.4 | yes | yes | descriptions agree with the two sections |
| 3.24 | no roadmap section | — | — | see C02 |

- Origin of the change: the 50 lines equal main's text; the pull request's own diff against its merge base touches none of them.
- [FormalProof] declarations opened: 4 (`WinOf`, `WinUnl` in `…/LeviSmoothLocalization/WinUpDown.lean`; `winOf` in `…/PrincipalSeriesMatching/NormAbsPowUnif.lean`; `winUnl` in `…/PrincipalSeriesMatching/WinUnl.lean`), read in a copy at a later commit than the one the References cite; paths and names as cited.
- Cross-roadmap citations resolved: every roadmap citation of the needs lines of 3.1, 3.17, 3.20 and 3.22 (49 rows above, 22 roadmaps), each opened at this head, which carries main; and §AL.3.3.8a, §AL.3.3.8 in the pull request's own copy of AutomorphicLFunctionsAndLocalFactors. One states less than is used (C03).
- References to the old clause: none left as a locator (`3.20(e₀)` is replaced by `3.24` in 3.22 at three places); no other roadmap cites 3.20(e₀); HeckeIdealsAndTaylorWilesRelations cites §3.20 (e), which stands.
- Seeded sample: none of its fifteen targets lies in a changed passage.
- Automatic checks: all passed on the folder. Dependency check: `depcheck: 38 roadmaps, 195 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, no messages; the file is unchanged and declares nothing, so there is nothing to `#check` or probe.
- Record: against the merge base the head removes and renames no heading; all 8 layers keep their ids and titles.

Overlap check: read HeckeIdealsAndTaylorWilesRelations, ReducibilityIdealsAndUltrafilterPatching, BernoulliBoundsForClassGroupEigenspaces (scope as in the earlier rounds); nothing shared. The exponent bound behind 3.24 is owned by AutomorphicLFunctionsAndLocalFactors §AL.3.3.8a, which 3.24 does not yet cite (C02).

Source independence: changed passages only; 1 passage (3.24) compared with 1 source ([FormalProof], Lean declarations, no prose), none shared. Largest share of the locators: [FormalProof], 236 file-and-declaration locators; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: the window theorem (7.4–7.6) bounds étale wild kernels of abelian fields uniformly; CongruenceModulesOfThetaLifts uses it in the family's route to the Riemann hypothesis for Dirichlet L-functions ([FormalProof], Alpöge). Its tools extend Skinner–Wiles (1999), Thorne (2015), Allen–Newton–Thorne (2020), with Ferrero–Washington (1979) and Soulé (2003). Rests on the README's Summary and References.

## Previous findings

- none: the previous review raised no finding. Its format note is written again as N01.

## Not verifiable

- Soulé (2003), Theorem 3 and Proposition 4 (1.6, 6.1, 7.4, References): as in the previous review, no legal copy reached; untouched by this change.
- [FormalProof] at the commit the References cite: only a copy at a later commit was at hand; the four declarations of 3.24 were read there.
- The description's count of 863 labelled sections over the family was not recounted in this round.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder lists the pull request's other roadmap folders, which are its own and have reviews of their own.

## Source issues

- none

## For the human reviewers

- Scope: the main source is [FormalProof], an announced, unrefereed Lean formalisation by one author, cited by 236 locators; 39 of the 59 labelled sections are "particular to this proof" (README, References).
- Licence: the licence of the [FormalProof] repository was not determined; the README cites file paths and declaration names only, no text.
- Neither decision of the human reviewers bears on this folder: it removes no section, and 1.1 and 5.1 stay, naming IntegralIwasawaTheory §10.5a and ExplicitNumberFields §5.3 as their general theorems.

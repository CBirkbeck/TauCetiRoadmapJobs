# Review of TensorFibreFunctorsAndReconstruction (pull request #4749 at b9c86c8)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons, none of which is a false theorem: every statement sampled agrees with its source at the locator, and the nondegeneracy requirement on the separability tensor in 4.1 is correct and necessary. The roadmap sits in two supply cycles with sibling roadmaps (QuasiHopfAlgebrasAndTwists and TensorMoritaAndCentres each consume it and are consumed by it), the folder has no `Suggested.lean`, and 0.2 plans again a comparison that NonsymmetricTannakaReconstruction §1.3 already states. There are six small corrections and two format notes; one point (the dated EGNO corrections, which could not be read) is left for the human reviewers.

## R01 (P2) — The roadmap is in two supply cycles: it consumes QuasiHopfAlgebrasAndTwists and TensorMoritaAndCentres, and each of them consumes it

No merge order exists while these citations stand, so none of the three roadmaps can be placed.

First cycle. Section 2.1 here needs QuasiHopfAlgebrasAndTwists "Layers 0–1" (line 130), 2.2 needs its twist equivalences, and the supplier contract (lines 305–310) consumes its Layers 0–2. At the head of #4748, QuasiHopfAlgebrasAndTwists §4.2 says "use TensorFibreFunctorsAndReconstruction to construct `D^ω(G)`", its *Needs:* line lists "quasi reconstruction", and it has a contract section "From TensorFibreFunctorsAndReconstruction and TensorMoritaAndCentres". The dependency check reports it: `CYCLE through open pull requests: TensorFibreFunctorsAndReconstruction (#4749) cites QuasiHopfAlgebrasAndTwists; QuasiHopfAlgebrasAndTwists (#4748) cites TensorFibreFunctorsAndReconstruction`.

Second cycle, which the mechanical check does not see because the citation is in prose. Sections 0.2 and 1.2 here consume the finite Deligne product of TensorMoritaAndCentres §2.1 (lines 79–82, 103–104, contract at 289–293). At the head of #4743, TensorMoritaAndCentres §3.1 proves its FP-dimension identities "using the projective-weighted finite-tensor Frobenius–Perron theory of TensorFibreFunctorsAndReconstruction §0.1".

Both are cycles between roadmaps only; the layers themselves are acyclic, so moving ownership breaks each. The smallest moves I can see: (a) the reconstruction of the twisted double from the centre of `Vec_G^ω` becomes a target here (a section of Layer 2, needing QuasiHopfAlgebrasAndTwists §§3.1 and 4.1 and the finite centre), and QuasiHopfAlgebrasAndTwists §4.2 keeps the explicit crossed-product presentation and withdraws its citation of this roadmap; (b) 0.1, which needs only FiniteTensorAndExactModuleCategories, moves to that roadmap (which both this roadmap and TensorMoritaAndCentres already consume), and is cited from here. Other splits work; what is required is one direction of supply, stated in both READMEs.

## R02 (P2) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test

The folder contains `README.md` and `metadata.toml` only; the description says so ("no Suggested.lean or implementation is included"). A roadmap folder carries a `Suggested.lean` even when nothing is statable: the file then consists of its module docstring, which names each headline theorem and the carrier it lacks at the pins.

Here the headlines are the quasi-Hopf reconstruction and integrality criterion of 2.2 and the weak Hopf reconstruction and criterion of 4.2. At the pins there is no quasi-bialgebra, no weak Hopf algebra and no tensor category of finite modules over either (a search of the pinned Mathlib and Tau Ceti for those structures finds nothing), and the quasi-Hopf carriers are planned by a roadmap that is still a pull request, so a docstring-only file saying exactly that is acceptable. The weak Hopf algebra of 3.1 would be a simple structure on Mathlib's `Algebra` and `Coalgebra`, so the Layer 3 results on the counital subalgebras and the Hopf criterion may be statable with one definition; I did not elaborate one, and whether to state them is the author's choice. Add the file with `import Mathlib`, the namespace `TauCetiRoadmap.TensorFibreFunctorsAndReconstruction`, and the docstring.

## R03 (P2) — Section 0.2 plans as new a comparison that NonsymmetricTannakaReconstruction §1.3 already states

In 0.2 (lines 76–79): "The new comparisons here identify finite-dimensional left modules over `End(F)` with those comodules and preserve the given fibre functor." At the head of #3786, NonsymmetricTannakaReconstruction §1.3 constructs `End(ω) ≅ Coend(ω)^∨`, the equivalence of `C` with finite-dimensional left `End(ω)`-modules, the equivalence `C ≃ End(ω)-mod_fd` in the finite case, and the identification of `End(ω)` with `End(P)ᵒᵖ` for the representing projective generator. That is the comparison this sentence announces, so two roadmaps would own it; the first sentence of 0.2 already consumes §1.3.

Replace the sentence by a citation of §1.3 for the module/comodule comparison, and keep as this roadmap's own only what §1.3 does not state (if anything remains, say what: for instance compatibility with a quasi-tensor comparison, which belongs to 2.1 anyway).

## C01 — `Functor.reconstructionEquivalence` is not in the Tau Ceti this roadmap is pinned to

Lines 75 and 277–279 call it "landed". It is absent from the pinned Tau Ceti (revision 2fd255d); it exists on Tau Ceti's main branch as `CategoryTheory.Functor.reconstructionEquivalence` in `TauCeti/CategoryTheory/Tannaka/Reconstruction/Equivalence.lean`, for an essentially small abelian `K`-linear category and a `K`-linear exact faithful functor to `ModuleCat K` with finite-dimensional values. Give the full name and say it is on Tau Ceti's main branch, or cite NonsymmetricTannakaReconstruction §1.1–1.2 for the statement.

## C02 — PivotalSpherical Layer 5 is not the fusion Frobenius–Perron API

The contract (lines 314–315) says "Layer 5 supplies the fusion Frobenius–Perron API". On main, PivotalSpherical Layer 5 has one section, 5.1 on primitive matrices; the Frobenius–Perron dimensions of a fusion category are used in its Layer 6, and the declarations themselves are in the pinned Tau Ceti: `TauCeti.SplitK0.frobeniusPerronChar` and `TauCeti.frobeniusPerronDim` in `TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`. Cite those declarations (and Layer 6 where a PivotalSpherical statement is meant). Layer 8 for `Vec^ω_G` is right.

## C03 — The *Needs:* line of 0.1 credits FiniteTensorAndExactModuleCategories with Grothendieck groups and Jordan–Hölder, which that roadmap does not state

Line 66–68. At the head of #4742 that README supplies projective covers (0.1) and exact tensoring (0.2) but mentions neither Grothendieck groups nor Jordan–Hölder multiplicities. The Grothendieck group of an abelian category is in the pinned Tau Ceti as `TauCeti.AbelianK0` (`TauCeti/CategoryTheory/GrothendieckGroup/Abelian.lean`). Repoint the group to that declaration, and say whether the basis of simple classes with the multiplicities `[X : S_i]` and the ring structure are built here in 0.1 or come from a named owner.

## C04 — "Regular" is used in two senses in 4.2 and the second is not defined

Lines 224–225: "use its regular semisimple module category and construct a regular weak Hopf model". The first is the category acting on itself; the second is EGNO's property (7.94), that the square of the antipode is the identity on the subalgebra generated by the two bases, which Exercise 7.23.14 derives from a symmetric `Δ(1)`. Layer 3 never defines it. Define it in 3.1 (with the minimal subalgebra it refers to) so that the claim in 4.2 has a meaning other than "the model built from the regular module category".

## C05 — [BNS] and [Sz] are cited without locators

In 3.1, 3.2, 4.1 and 4.2 the EGNO locators are mostly exercises, which carry no proof, and the two papers that do carry the proofs are cited bare (or as "§§2–3"). The places, read in the arXiv versions: antipode antimultiplicative, exchanging the two bases, invertible: [BNS] Theorem 2.10; separability of the bases with the idempotents `S(1₁)⊗1₂` and `1₁⊗S(1₂)`: [BNS] Proposition 2.11; separability structure `(δ, ψ)` on the base: [Sz] Definition 1.5; the splitting `v⊗_R w ↦ Σ v·e_i ⊗ f_i·w` and the lifted coproduct and counit: [Sz] (1.13)–(1.15); split monoidal functors and the reconstruction: [Sz] Definition 1.7 and Theorem 1.8.

## C06 — The description does not name QuasiHopfAlgebrasAndTwists as a supplier

Under "Validation and dependencies" the foundations listed are #4742–#4745, and #4748 appears only among the companion proposals, while the README consumes its Layers 0–2 (and, by R01, is consumed by it). #4744 is listed as a foundation, but this README does not cite BraidedFusionAndModularData. The dependency sentence should name the suppliers of this folder: FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, NonsymmetricTannakaReconstruction, QuasiHopfAlgebrasAndTwists and PivotalSpherical.

## N01 — Process words and a missing tag

"landed" (lines 75, 277) describes the state of a library at a date; a supplier contract states the declaration and where it is. The first reference lacks the tag `[EGNO]` that the text uses.

## N02 — A Check that would pin the dimension convention

The definition of `FPdim(C)` has an evident wrong variant, which the Conventions warn against. A computed Check would settle it: for Sweedler's four-dimensional Hopf algebra the two simples have dimension 1 and their projective covers dimension 2, so `FPdim(C) = 1·2 + 1·2 = 4 = dim H`, while the sum of squares gives 2. Similarly the regular weak Hopf model of the Fibonacci category has dimension `2² + 3² = 13`.

## Questions for the author

- The References cite EGNO "with the authors' corrections of November 8, 2026", and 4.1 cites Exercises 7.23.12–13 "with their nondegeneracy corrections". Which document is this, and at which item does it add the nondegeneracy condition? The authors' errata page refused the request, so I could not read it; the mathematics of the correction I checked independently (table below).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, `FPdim(C)=Σ FPdim(S_i)FPdim(P_i)` | Sweedler `H₄`; a fusion category | `H₄`: 1·2+1·2 = 4 = dim H; squares give 2. Fusion: `P_i=S_i`, formula is sum of squares | agrees with EGNO Def. 6.1.7, Ex. 6.1.9 | N02 |
| 0.1 `[X]R_C = FPdim(X)R_C = R_C[X]` | `H₄`, `X` simple sign module | `R_C=P₀+P₁`; `X⊗P₀=P₁`, `X⊗P₁=P₀`; sum unchanged, FPdim(X)=1 | agrees with EGNO Prop. 6.1.11 | none |
| 0.1 no unit-multiplicity axiom | `H₄`, `X=P₀` | `[P₀⊗P₀*:1]=2`, not 1 | sentence correct | none |
| 0.2 ordinary reconstruction comparisons | NonsymmetricTannakaReconstruction §1.3 at #3786 | §1.3 already has `C ≃ End(ω)-mod_fd` and `End(ω) ≅ Coend(ω)^∨` | duplicate | R03 |
| 1.1 quasi-fibre functor; normalisation | EGNO Defs 5.1.1, 5.12.1–2, Ex. 5.12.3 | source: exact faithful, `F(1)=k`, `J` natural iso, no equation; normalised `J_{1X}=J_{X1}=id` | agrees | none |
| 1.2 `F=Hom(⊕ d_i P_i,−)` | unit object; `Vec_{C₂}^ω`; Fibonacci | `dim F(1)=d_1=1`; `dim F(X)=Σ d_i[X:S_i]=FPdim X`; C₂: dims 1,1 integral; Fibonacci: `(1+√5)/2` not integral, no `F` | agrees with EGNO Prop. 6.1.14, 5.12.8 | none |
| 1.2 uniqueness is of the functor, not of coherent fibre functors | `Vec_G`, `ω=1` | fibre functors on `Vec_G` up to iso ↔ `H²(G,k×)`; underlying functor unique | sentence correct | none |
| 2.1 `Φ` from the two triple comparisons | EGNO (5.20), Prop. 5.12.4 | (5.21) from def of `Φ`, (5.22) from pentagon, (5.23)–(5.24) need normalised `J` | agrees; normalisation hypothesis present (line 119) | none |
| 2.2 bijection up to twist; `Φ=1` if coherent | EGNO Thms 5.12.7, 5.13.7, Cor. 6.1.15; `Vec_{C₂}^ω` | C₂ with nontrivial class: integral, quasi-Hopf model, no fibre functor (EGNO Ex. 5.1.3) | agrees; caveat on line 144 correct | none |
| 3.1 weak Hopf axioms; Hopf criterion | groupoid with 2 objects, identities only; one object | `A=k²`, `Δ(1)=e₁⊗e₁+e₂⊗e₂ ≠ 1⊗1` (4 terms); `ε(e₁e₂)=0≠ε(e₁)ε(e₂)=1`; one object: `Δ(1)=1⊗1` | agrees with EGNO Def. 7.23.1, Ex. 7.23.2; BNS Thm 2.10, Prop. 2.11 | C05 |
| 3.2 unit `H_t`, simple-unit criterion | same groupoid | `H_t=A`, `Z(H)∩H_t=k²≠k`; `Rep = Vec⊕Vec`, unit not simple | agrees with EGNO Ex. 7.23.5–7 | none |
| 4.1 nondegenerate separability tensor | `R=M_n(k)`, `e=Σ_i e_{i1}⊗e_{1i}`; `R=kⁿ` | `m(e)=1`, central, but contraction `R*→R` has rank `n < n²`; in a weak Hopf algebra the legs of `Δ(1)` span the bases (EGNO Ex. 7.23.4). `kⁿ`: `Σ e_i⊗e_i`, rank `n` | requirement necessary and correct | none |
| 4.1 splitting `v⊗_R w ↦ Σ v e_i⊗f_i w` | well-definedness; retraction | `Σ re_i⊗f_i = Σ e_i⊗f_i r` gives independence; back-projection `v(Σe_if_i)⊗w = v⊗w` | agrees with Sz Def. 1.5, (1.13) | C05 |
| 4.1 nondegenerate tensor exists for split `R` | `M₂(k)`, char 2 | `e=Σ e_{ij}h⊗e_{ji}`, `m(e)=tr(h)·1`; `h=[[1,1],[1,0]]` invertible with trace 1 | exists | none |
| 4.2 criterion; fusion case | Fibonacci; EGNO Ex. 7.23.16 | Fibonacci, `R=k²`: dim `= 2²+3² = 13`. `k[x,y,z]/(x^p,y^p,z^p)`: one simple, FPdim 1, integral, no faithful semisimple module category | agrees with EGNO Prop. 7.23.11, Ex. 7.23.14–16 | C04 |
| Worked example, super vector spaces | flip on odd⊗odd | forgetful functor sends the braiding `−τ` to `−τ ≠ τ` | strong monoidal, not symmetric | none |

- Downstream use: an integral finite tensor category is `Rep_fd(H)` for a finite-dimensional quasi-Hopf `H`, unique up to twist and isomorphism (README Summary; 2.2), 7 clauses: finite tensor category → FiniteTensorAndExactModuleCategories Layer 0; FPdim and integrality → 0.1; quasi-fibre functor → 1.1; existence → 1.2 (Deligne product from TensorMoritaAndCentres §2.1, see R01); quasi-Hopf algebra and `Rep_fd(H)` → QuasiHopfAlgebrasAndTwists Layers 0–1 (see R01); twist equivalence → its Layer 2; the bijection → 2.2.
- Downstream use: every fusion category is `Rep_fd(H)` for a regular weak Hopf algebra with commutative base (README Summary; 4.2), 6 clauses: fusion category → pinned Tau Ceti; weak Hopf algebra → 3.1; `Rep_fd(H)` as tensor category → 3.2; regular module category and action functor → FiniteTensorAndExactModuleCategories Layer 1; separability tensor on `kⁿ` and lift → 4.1; "regular" → no definition (C04).
- Not in Lean: no `Suggested.lean` (R02); no trial statement was elaborated, since no carrier of either statement exists at the pins.
- Source locators checked against the text: 21 (EGNO §§3.3, 4.5, Defs 5.1.1, 5.12.1–2, Prop. 5.12.4, Thm 5.12.7, Prop. 5.12.8, Thm 5.13.7, Defs 6.1.6–7, Prop. 6.1.11, Prop. 6.1.14, Cor. 6.1.15, Def. 7.23.1, Ex. 7.23.2–7, Prop. 7.23.11, Ex. 7.23.12–16; BNS Thm 2.10, Prop. 2.11; Sz Def. 1.5, Thm 1.8).
- Library declarations opened: `TauCeti.SplitK0.frobeniusPerronChar`, `TauCeti.frobeniusPerronDim` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`), `TauCeti.AbelianK0` (`TauCeti/CategoryTheory/GrothendieckGroup/Abelian.lean`) at the pin; `CategoryTheory.Functor.reconstructionEquivalence` on Tau Ceti main only.
- Cross-roadmap citations resolved: 7 (NonsymmetricTannakaReconstruction §§1.0–1.3, 2.0–2.4 at #3786; TensorMoritaAndCentres §2.1 at #4743; FiniteTensorAndExactModuleCategories Layers 0–1 at #4742; QuasiHopfAlgebrasAndTwists Layers 0–2 at #4748; PivotalSpherical Layers 5, 8 on main and at #4745; TannakianCategories at #3922).
- Dependency check output: `CYCLE through open pull requests: TensorFibreFunctorsAndReconstruction (#4749) cites QuasiHopfAlgebrasAndTwists; QuasiHopfAlgebrasAndTwists (#4748) cites TensorFibreFunctorsAndReconstruction (no merge order exists while all of these stand)`; `depcheck: 47 roadmaps, 200 edges, 1 problem(s)`.
- Automatic checks: one failure, the missing `Suggested.lean` (real, R02). No elaboration was possible: there is no Lean file. Nothing changes outside the folder.
- Overlap check: read QuasiHopfAlgebrasAndTwists, TensorMoritaAndCentres, ConcreteFusionCategories (citations only), TensorGroupActionsAndEquivariantization (citations only), HopfBraidingAndDoubles (citations only), NonsymmetricTannakaReconstruction, PivotalSpherical; shared: the `End(F)`-module/comodule comparison, owner NonsymmetricTannakaReconstruction §1.3 (R03); quasi-fibre functors, quasi-Hopf and weak Hopf reconstruction are declared out of scope by NonsymmetricTannakaReconstruction and assigned here by QuasiHopfAlgebrasAndTwists and HopfBraidingAndDoubles, owner this roadmap; quasi-bialgebras, antipodes and twists, owner QuasiHopfAlgebrasAndTwists. OcneanuRigidity and PresentationsOfMonoidalCategories were not read.
- Source independence: 12 passages compared with 3 sources (EGNO, BNS, Sz), none shared beyond formulas the mathematics forces; largest share EGNO, 10 of 15 locators; contents compared with EGNO: independent (§6.1 feeds Layers 0, 1 and 2; §7.23 is split over Layers 3 and 4; Layer 0 precedes the §5 material because 1.2 needs 0.1). The dated EGNO corrections could not be read.
- Research link: Layers 1–2 are the quasi-Hopf reconstruction and integrality theorem of Etingof–Ostrik (2004), as presented in Etingof–Gelaki–Nikshych–Ostrik (2015) §§5.12–5.13, 6.1; Layers 3–4 are the weak Hopf algebras of Böhm–Nill–Szlachányi (1999) and Szlachányi's (2001) reconstruction over a separable base. Rests on the README's sources and EGNO's bibliographical notes.

## Not verifiable

- The "authors' corrections of November 8, 2026" to EGNO, and the "nondegeneracy corrections" to Exercises 7.23.12–13 that 4.1 cites: the errata on the first author's page answered HTTP 403; no other legal copy was sought.
- The printed pages of [BNS] and [Sz]: only the arXiv versions (math/9805116v3, math/0011036v1) were read; theorem numbers are from those.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in EGNO at Exercise 7.23.12 (hint), printed p. 188: the source says any separability idempotent of the base, that is any bimodule splitting of its multiplication, lifts the coproduct to a weak Hopf one; it should be a nondegenerate one (a separable Frobenius structure), since for a matrix algebra of size at least 2 there are idempotents of rank below the dimension; affects the proof.

## For the human reviewers

- **Licence / not tested.** The README relies on EGNO "with the authors' corrections of November 8, 2026" (References, and 4.1). That document could not be read (the authors' page refused the request), so statements cited "with corrections" were checked mathematically, not against it.
- **Scope.** The pull request is one of seven companion roadmaps by one author that cite each other; this one and two companions (#4748, #4743) form supply cycles (R01). How the family is ordered or merged is a decision across pull requests.

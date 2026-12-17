# Review of GlobalGaloisDeformations (pull request #6704 at cdbdb5a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `9c74256`, together with the pull request's title and description. The change adds four Tau Ceti declarations to the *Needs* line of §3.6a, as the previous review's small correction asked; each exists at the pin under the name given and proves what the line says of it. The title and description agree with this head. Accepted, with no finding, no small correction and no format note; one question for the author is carried over, and nothing is left for a human to decide.

## Questions for the author

- Is topological finite generation of `G` meant in §3.6a, rather than Mazur's condition `Φ_p`? LocalGaloisDeformationRings §F.2.9, which 3.6a cites, gives fixed-determinant representability under `Φ_p` for Schur `ρ̄`, and the groups `G_{F,S}` of this roadmap satisfy `Φ_p` but are not known to be topologically finitely generated. I could not check the wider statement against a source: DDT state Theorem 2.36 for topologically finitely generated `G` only. (Carried from the previous review; the statement is unchanged.)

## Previous findings

The review of `9c74256` had no finding (no R item). Its one small correction:

- C01 — repaired: the *Needs* line of 3.6a now ends "Tau Ceti `MonoidHom.IsSchur.exists_mem_ker_map_conj_eq` and `TauCeti.Deformation.StrictClass.mk_eq_mk_iff_of_isSchur` … `TauCeti.DualNumberLift.hasConstDet_iff_exists_trace_eq_zero` and `TauCeti.DualNumberDeformation.hasConstDet_iff_equivH1_mem_range` …", with the abstract-group caveat.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.6a *Needs*: "lifts of a Schur `ρ̄` that are conjugate are strictly conjugate" | `gρg⁻¹ = ρ′` over `A`; `ρ̄ = 1 ⊕ 1`, rank 2 | `ḡ` centralises `ρ̄`, so `ḡ = c·Id`; lift `c` to a unit `u`, `b = u⁻¹g ≡ 1`, same conjugation. `1 ⊕ 1`: swap not scalar (`isSchur_one_iff`) | matches both declarations in `Deformation/Schur.lean`; needs units of `A` onto `kˣ`, true in `C_𝒪` | none |
| 3.6a *Needs*: constant determinant ⇔ class from `H¹(G, End⁰ M)`, "over any commutative ring" | `(1 + εQ)P`; `A = 𝒪/λ^m`; `p ∣ n` | `det = det P + ε tr(Q) det P`, `det P` a unit, so constant iff `tr Q = 0`; statement is membership in the range of `H¹(ad⁰) → H¹(ad)`, no injectivity claimed | matches both declarations in `Deformation/FirstOrder.lean` (`[CommRing A]`, no rank hypothesis) | none |
| 3.6a *Needs*: "cohomology of `G` as an abstract group, so the algebraic step only" | binders of `FirstOrder.lean` | `{A G G' n : Type u} [CommRing A] [Group G]`, no topology; `groupCohomology`, not continuous cochains | true; the continuous comparison stays with `TauCeti.ContCohomology.H1` | none |
| Headlines (4.10, 5.6 in Lean) | elaboration at this head | two `sorry` warnings, lines 50 and 65, nothing else | untouched by the diff | none |

The rows for the untouched statements stand as in the previous review, of `9c74256`.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.6a | ArithmeticGaloisDuality §D8.1, *First-order Galois cocycle comparison* | yes, on `main`; this pull request's change to that roadmap does not touch §D8.1 | yes | lifts ↔ cocycles, conjugation ↔ coboundaries |
| 3.6a | ArithmeticGaloisDuality §D8.1, *Trace-zero adjoint duality without division by n* | yes | yes | trace sequence when `char k ∣ n` |
| 3.6a | SelmerIwasawaCohomology §2A.4, *Determinant tangent fibres* | yes | yes | `det(1 + εX) = 1 + ε tr X` |
| 3.6a | LocalGaloisDeformationRings §F.1.3 | yes | yes | strict equivalence |
| 3.6a | LocalGaloisDeformationRings §F.1.7 | yes | yes | fixed determinant |
| 3.6a | LocalGaloisDeformationRings §F.2.1 | yes | yes | `Φ_p` for topologically finitely generated groups |
| 3.6a | LocalGaloisDeformationRings §F.2.9 | yes | yes | fixed-determinant representability |
| 3.6a | LocalGaloisDeformationRings §8.6 | yes | yes | category-cut conditions and their tangent space |
| 3.6a | Tau Ceti: the four declarations added, and `TauCeti.ContCohomology.H1` | yes, at the pin | yes | `TauCeti/RingTheory/Deformation/Schur.lean`, `TauCeti/RingTheory/Deformation/FirstOrder.lean`, `TauCeti/RepresentationTheory/Homological/ContCohomology/LowDegree.lean` |

- Source locators checked against the text: none new; the diff adds no locator, and the README flags none as unverified. The five DDT locators of 3.6a stand as read in the previous review.
- Library declarations opened at the pin: 4 (statements and binders read), plus `TauCeti.ContCohomology.H1`.
- Cross-roadmap citations resolved again on `main`: 8 sections, all present under their headings.
- Seeded sample: none of the fifteen targets (3.5, 3.8, 4.11, 5.1, 5.3, 6.1, 6.4, 6.6, 7.1, 7.2, 8.4–8.8) lies in the changed passage or cites it.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 133 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else; the file is unchanged.
- Title and description against this head: "19 sections in twelve roadmaps" (5 + 3 + 2 + 9 ones), "citations in three more", "two `Suggested.lean` docstrings" (two Lean files differ from `main`), "except in thirteen roadmaps" (thirteen are listed) and the sentence on the *Needs* line of §3.6a all hold; the live description is the one read, at this head. The folder differs from the parent pull request's head by exactly these 8 lines, as the description says. No file outside the pull request's own folders changes.
- Record: against the merge base one heading is added (3.6a); no layer, section or item is removed, retitled or renumbered.

Overlap check: the diff adds no object, section or target; the scopes of LocalGaloisDeformationRings, PotentialAutomorphyInfrastructurePartII, GL2ModularityLifting, ModularityAndLanglandsExtensionsPartII, AutomorphyLiftingBeyondTaylorWiles and OrdinaryAutomorphicFormsAndModularityLiftingPartII were read in the review of `9c74256`, and §8.6 of the first again now. One object shared: the deformation condition cut out by a category, owned for local Galois groups by LocalGaloisDeformationRings §8.6, which 3.6a cites; the `℘/℘²` comparison is owned here. The parent pull request adds the same §3.6a; the description orders this part first.

Source independence: changed passages only; the six added lines cite no source and were compared with the docstrings of the two Tau Ceti files they name (1 text), nothing shared beyond what the statement forces; largest share of the README's source mentions ACC (38), as in the previous review; contents not compared, since the change adds, removes or reorders no layer.

Research link: §3.6a is Wiles's identification of the cotangent module `℘/℘²` of a deformation ring at an `𝒪`-valued point with a Selmer group with `Frac(𝒪)/𝒪` coefficients (Wiles 1995, as in Darmon–Diamond–Taylor 1995, §2.6), the Galois side of the numerical criterion for `R = T`; rests on the README's references and DDT p. 74.

Scope: mainstream mathematics — the one section added, §3.6a, is stated in Wiles, Ann. of Math. (2) 141 (1995), and Darmon–Diamond–Taylor, Current Developments in Mathematics 1995 (International Press); theorem read in the authors' PDF, venues from the bibliographic record, not a publisher's page; no cited author is the pull request's author.

## Not verifiable

- Wiles (1995), credited for Lemma 2.40 without a locator: not read; every locator of the section is into DDT.
- The pagination of DDT in the published *Current Developments in Mathematics* volume: the README cites the authors' 2007 PDF by its own pages, and the volume was not read.

## Source issues

- **Error** in DDT at §2.6, the definition before Lemma 2.39, p. 75: the source says the trace-zero group is `H¹(G, End⁰ M)` intersected with `H¹_D(G, End M)`, as if the first were a subgroup of `H¹(G, End M)`, which fails when `ℓ` divides `d`; it should be the intersection with the image of `H¹(G, End⁰ M)`, else Lemma 2.39's right side is one dimension too large for Schur `ρ̄`; affects a stated result.

## For the human reviewers

- none

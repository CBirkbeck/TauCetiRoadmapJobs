# Review of LieSuperalgebras (pull request #10635 at 132f18e)
**Verdict:** accepted

**Summary.** Accepted: the previous report had no findings, and the 116 changed lines introduce none. The new §1.7 (Lie superalgebras as Lie algebra objects) is correct as stated: the two displayed laws, evaluated with the signed braiding, are the skew law and the Jacobi identity of §1.1, and its supplier section exists at the open head of MonoidalSupercategories and states what is used. Both small corrections of the previous report are repaired, and every claim of the new section on prior Lean developments was checked against the files at the cited commits. There are one small correction and three format notes, none blocking. For a human: the sources remain unread (no legal copy), and one licence fact is reported below.

## C01 — The contract for MonoidalSupercategories §0.1 says it supplies "the object given by an internally graded module", but that section gives it for a `DirectSum.Decomposition`, not for the `TauCeti.InternalGrading` this roadmap uses.

An implementer of §1.7 who reads the contract (under "From other roadmaps") expects to find the object `S(V)` ready for the carrier of §0.1 here. MonoidalSupercategories §0.1, at its open head, identifies a graded module "(a `DirectSum.Decomposition`)" with the graded object `i ↦ V_i`; `TauCeti.InternalGrading` carries `DirectSum.IsInternal piece` instead (`TauCeti/Algebra/Module/GradedModule/Internal.lean`). The two are equivalent and the passage is a few lines, so nothing stated is wrong; it would be accurate to say in the contract that the supplier gives the object for a decomposition and that `S(V)` for an internal grading is constructed in §1.7 from it (or directly from the pieces `V_0`, `V_1`, as the first paragraph of §1.7 already describes).

## N01 — The README still writes its mathematics in TeX between dollar signs throughout, the new §1.7 and the rewritten sentences of §3.5 and §4.1 included; the house style is Unicode, with ASCII in code spans and displays as indented code blocks.

## N02 — `Suggested.lean` still uses the namespace `LieSuperalgebras` where the roadmaps on main use `TauCetiRoadmap.LieSuperalgebras`, and its module docstring does not carry the title form "…: target signatures".

## N03 — §1.7 is marked "(Derived here.)" and names no source for the notion of a Lie algebra object in a symmetric monoidal category, which is the literature's and not this roadmap's; a reference for the definition (a text on tensor categories or on superalgebra) would let a reader check the form of the Jacobi law chosen.

## Previous findings

- none: the previous report (of `2eceec6`) was an acceptance with no finding R01, R02, ….
- Its C01 (the form of §3.5 on the even plane) — repaired: "with `(e_+,e_−)=(e_−,e_+)=1` and `(f_ī,f_i)=η_i` for all `i`, where all other products of basis vectors vanish" (§3.5). The repair introduces no new problem: `i ↦ ī` gives `(f_i,f_ī)=η_ī=−η_i`, the skew value the operators need.
- Its C02 (Weyl invariance and duals rebuilt by hand in §4.1) — repaired: §4.1 now says "Tau Ceti has the invariance under the Weyl group and the highest weight `−w₀λ` of the dual", and the contracts name the two declarations.
- Its N01 and N02 — not changed (N01 and N02 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.7 skew law `β∘(1+τ)=0` | homogeneous x, y; x=y=q odd | `[x,y]+(−1)^([x][y])[y,x]`; on `q⊗q`: `τ=−1`, value 0 | equals skew law of §1.1 | none |
| 1.7 Jacobi law `β∘(1⊗β)∘(1+σ+σ²)=0` | homogeneous x, y, z | `σ(x⊗y⊗z)=(−1)^([x]([y]+[z])) y⊗z⊗x`; `σ²` gives `(−1)^([z]([x]+[y])) z⊗x⊗y`; times `(−1)^([x][z])`: signs `xz, xy, yz` | the cyclic sum of §1.7 | none |
| 1.7 rewriting of the Jacobi identity of §1.1 | skew law applied to `[[x,y],z]` and `[y,[x,z]]` | `[x,[y,z]]+(−1)^(([x]+[y])[z])[z,[x,y]]+(−1)^([x][y]+[x][z])[y,[z,x]]=0`; uses no division | equivalent over any ring | none |
| 1.7 Check | `L=⟨z,q⟩`, `[q,q]=2z` | signed: `β(q⊗q−q⊗q)=0`; unsigned: `2[q,q]=4z≠0` as char ≠ 2; `[q,[q,q]]=2[q,z]=0` so L is a Lie superalgebra | true, tells the two braidings apart | none |
| 1.7 objects and tensor | object `(V_0,V_1)`; `S(V)⊗S(W)` | `V=V_0⊕V_1` recovers every object; degree 0 part `V_0⊗W_0⊕V_1⊗W_1`; braiding `(−1)^(ij)` on `V_i⊗W_j` = exchange of §0.3 | true | C01 (wording of contract) |
| 3.5 form (changed sentence) | `i ≤ n`, `i > n`; `X=ψ_i` | `(f_i,f_ī)=η_ī=−η_i`; condition `−η_i+η_i(e_−,e_+)=0` holds with value 1 | true | none |
| 4.1 duals and Weyl invariance (rewritten) | `sl_m⊕sl_n`, `sp_2n`, m or n = 1 | `−w₀(λ_1..λ_m)=(−λ_m..−λ_1)`; `w₀=−1` gives `(λ\|−ω)`; `sl_1=0` trivial; centre acts by negatives on the dual | true | none |

The rows of the previous review, of `2eceec6`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7 | MonoidalSupercategories §0.1 | yes, at the head of the open pull request that adds that roadmap ("0.1 Superspaces") | yes: `SuperModuleCat k` with Mathlib's monoidal structure on `GradedObject (ZMod 2) (ModuleCat k)`, the Koszul symmetric braiding, and the graded object of a graded module, over a commutative ring `k` | object given for a `DirectSum.Decomposition` (C01); that roadmap does not cite this one, so no cycle |

- Library declarations opened at the pin: `TauCeti.finrank_weightSpace_weylGroup_smul` (`TauCeti/Algebra/Lie/Weights/WeylInvariance.lean`) and `TauCeti.exists_isHighestWeightVector_dual` (`TauCeti/Algebra/Lie/HighestWeight/Dual.lean`, conclusion weight `-(longestElement … • lam)`, hypotheses: irreducible, finite-dimensional, triangularizable Cartan subalgebra); `TauCeti.InternalGrading` (`TauCeti/Algebra/Module/GradedModule/Internal.lean`). No `SuperModuleCat` at the pins, so the docstring's reason for not stating §1.7 holds.
- Prior formalization section: 10 files and 2 licence files read at the cited commits. Confirmed: both repositories Apache-2.0; the first repository's README says the formalizations are AI-generated and mistakes are expected; `LieSuperalgebra` class over `CommRing` with `DirectSum.Decomposition`, axioms grading, skew, Jacobi; `pbwUnifiedBasis` over `[Field K] [CharZero K]` with `[LinearOrder ι]`, the assumption used explicitly only for `(2 : K) ≠ 0` (ten places) and `3` (one); no associated graded algebra; induction from a character only; `quadraticCasimir_mem_center`; `gl`, `sl`, `ospSubalgebra`; Verma modules and `nonempty_lieSupermoduleEquiv_iff_eq`; no Kac modules or typical weights; `SVec` an object with the projection `odd`, hexagons in `SVecBraided`. MonoidalSupercategories names the second repository under its existing formalizations.
- Duplication: no general definition of a Lie algebra object in a symmetric monoidal category in the pinned Mathlib or Tau Ceti, on main or at an open head (DonaldsonThomasTheoryDictionary §8.1 and TannakianCategories use the notion in their own categories and do not define it in general).
- Dependency check: `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with MonoidalSupercategories read at the head of the open pull request that adds it. No change outside the roadmap folder. `metadata.toml`: `math.RT`, `core = true`.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` as the only warning (13); the diff changes only its module docstring, no declaration.
- Pull request's text: title and description agree with this head (new roadmap; §1.7 the only section that needs MonoidalSupercategories, which is listed as an open supplier; no existing roadmap changed).
- Overlap check: read UnitaryLieSuperalgebras, MonoidalSupercategories, RepresentationTheory/LieHighestWeight; the symmetric monoidal category of superspaces is MonoidalSupercategories §0.1's and §1.7 here cites it; nothing has two owners.
- Filed text: none found.

Source independence: changed passages only: 3 passages (§1.7, the rewritten paragraph of §4.1, the section on prior formalization) compared with MonoidalSupercategories §0.1 and the docstrings of the 10 cited Lean files, none shared; no cited paper could be read; largest share Kac 1977, 12 of 39 citation groups; no layer added, removed or reordered.
Research link: the classification and the typicality criterion are Kac's theorems (Kac 1977, 1978); the README's consumer UnitaryLieSuperalgebras uses them for the star representations of Gould and Zhang (1989, 1990). Rests on the README's references and its downstream section.
Scope: mainstream mathematics — Kac, Advances in Mathematics 26 (1977); Kac, Springer Lecture Notes in Mathematics 676 (1978); Scheunert, Springer Lecture Notes in Mathematics 716 (1979), venues verified by DOI in the previous review. The added §1.7 is the standard description of Lie superalgebras as Lie algebras in super vector spaces, no headline and not the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- Kac 1977, Kac 1978, Scheunert 1979, Gould 1989 and Zhang–Gould 1990: no legal copy readable, as in the previous review; the diff adds no locator into them, and the changed sentences of §3.5 and §4.1 were checked by recomputation.
- That refereed literature states §1.7 was checked only through search results (a paper on Lie superalgebras through tensor categories that defines a Lie superalgebra as a Lie algebra in super vector spaces); its venue was not verified from the source.

Automatic checks set aside as false positives: the scan for leftover work markers flagged three equal letters x in §2.2, which is the cube of a basis vector in the confluence argument and not a marker.

## Source issues

- none

## For the human reviewers

- Not tested: no cited source could be read, so locators, wording and arrangement were not compared with Kac 1977 (largest share, 12 of 39 citation groups) or any other source.
- The pull request's description offers an expert reader (an author of two cited papers) for the mathematics; he could confirm the locators into Gould 1989 and Zhang–Gould 1990, which are behind paywalls.
- Licence: the README now names two Apache-2.0 repositories as prior Lean work. `SuperBracket` in `Suggested.lean` has the same three axioms in the same shape as `LieSuperalgebra` in `PaperLib/Algebra/LieSuperalgebra/Basic.lean` of google-deepmind/formal-papers, under other names.

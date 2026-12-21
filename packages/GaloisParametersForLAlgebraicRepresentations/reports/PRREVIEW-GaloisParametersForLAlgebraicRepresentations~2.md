# Review of GaloisParametersForLAlgebraicRepresentations (pull request #7670 at 89a29d6)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the passages changed since `e3411f0` are correct. The new generation argument of 7.4 was recomputed and holds, the Tau Ceti declarations now named in 5.1 and 7.4 exist at the pin and state what is used, and `Suggested.lean` elaborates with no message. There is one small correction (the module docstring says the pin lacks Harish-Chandra modules, which it has) and no format note; nothing is left for a human to decide.

## C01 — The module docstring says the pin lacks Harish-Chandra modules, and it has them

In `Suggested.lean`, the bullet for §7.3 (line 31) reads "The pin lacks the Harish-Chandra modules and real parabolic induction of the packet relation". The pinned Tau Ceti declares `TauCeti.GKModule` and `TauCeti.GKModule.IsHarishChandraModule` (admissible and finitely generated over `𝔤`) in `TauCeti/RepresentationTheory/GKModule/Basic.lean`, with the compatibility predicate `TauCeti.GKModule.IsCompatible` beside it. An implementer who reads the docstring as the list of carriers to build would start with one that exists.

The headline of 7.3 stays not statable: a search of the pin found no real parabolic induction and no L-parameter of a reductive group with its L-group. The smallest change is to drop "the Harish-Chandra modules and" from that bullet, or to say that the pin has `TauCeti.GKModule.IsHarishChandraModule` and lacks the rest.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | ArithmeticGaloisRepresentations §1.5 | yes | yes | descent of coefficients from `ℚ̄_ℓ` |
| 5.1 | PadicPeriodRings §§2.1, 3.1 | yes | yes | the completed field; the de Rham completion with its Galois action |
| 5.1 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | the L-group and its finite forms |
| 7.3 | AutomorphicFormsOnReductiveGroups §§2.4, 2.5 | yes | yes | discrete series and Langlands quotients; §2.5 constructs `recGL` for `GL_n(ℝ)`, the explicit correspondence the new sentence names |
| 7.3 | LanglandsParametersAndPacketsDictionary §§2.1, 2.2, 3.1 | yes | yes | Levi subgroups of the L-group, standard representatives, L-parameters |
| 7.4 | PadicPeriodRings §7.3 | yes | yes | comparison-isomorphism predicates and coefficient independence |
| 7.4 | PadicHodgeTheory §§3.3, 4.6 | yes | yes | Hodge–Tate descent; the Hodge–Tate cocharacter of the image |

## Previous findings

- R01 — repaired: the folder now has `Suggested.lean`, with one module docstring that names §6.1 and §§7.1–7.4 as not statable and the carriers each lacks; it states nothing in their place and elaborates with no message.

The previous report's small correction is applied (the `*Needs:*` line of 5.1 names `TauCeti.AffineGroupSchemeCat.exists_isClosedImmersion_generalLinear`; that of 7.4 names the two matrix-coefficient lemmas, and the route now proves generation for the given closed immersion rather than citing the existence of some tensor generator). Its format note is applied (5.1 no longer hedges its `*Needs:*` line; 7.3 names AutomorphicFormsOnReductiveGroups §2.5).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.4 generation by a given closed immersion `s : H → GL_n` and its dual | `GL_n` itself; `𝔾_m ⊂ GL_1`; a finite constant group in `GL_n` | `O(GL_n) = k[x_ij, det⁻¹]`, `det⁻¹ = det(X⁻¹)`, entries of `X⁻¹` are coefficients of the dual; `𝔾_m`: words give `t^a·t^{−b}`, all of `k[t,t⁻¹]`; empty word gives `1`; surjection `O(GL_n) → O(H)` carries spans to spans | holds for every closed immersion, connected or not | none |
| 7.4 subquotient step from coefficients | `M` with `C(M) ≤ ⨆ C(words)` | pinned criterion: `C(M) ≤ ⨆ k, C(F k)` iff `M` is a quotient of a subobject of a finite direct sum of members of `F`; `C(M ⊗ N) = C(M)·C(N)` for `M` projective (automatic over a field) | the two named lemmas give exactly the step used | none |
| 5.1 fixed-basis condition and the comparison map | regular period ring `B`; trivial representation | pinned theorem: surjectivity of `periodComparison B E` iff a `B`-basis of `B ⊗ V` in the invariants; trivial representation: basis `1 ⊗ e_i`, comparison map the identity | new sentence agrees with the pinned statement, hypothesis "regular" kept | none |
| 5.1 test data by a closed immersion | finite-type affine group over a field | pinned theorem: every finite-type affine group scheme over a field has a closed immersion into some `GL_n`; `H` (finite constant group extended by `Ĝ`) is of finite type | provider covers the use | none |
| 7.3 agreement for real `GLₙ` | `n = 1`: `1`, `sgn`, `|·|` | supplier §2.5: `recGL` agrees with character theory at `n = 1`; involution values `1, −1, −1` as in the previous table | consistent | none |

The rows of the previous review for the statements this change does not touch stand as in that review, of `e3411f0`.

- Source locators in the changed passages (BG §2.4, Lemma 2.4.1, Remark 3.2.3; AV §§4 and 6): unchanged by the diff and checked against arXiv v3 of each in the previous review; the sample was not reread beyond them.
- Library declarations opened at the pin: 8 (`TauCeti.AffineGroupSchemeCat.exists_isClosedImmersion_generalLinear` in `TauCeti/Algebra/AlgebraicGroup/Representation/Embedding.lean`; `TauCeti.FGComoduleCat.matrixCoefficientSubmodule_tensorObj` and `matrixCoefficientSubmodule_le_iSup_iff_exists_mono_epi` in `TauCeti/Algebra/Coalgebra/Comodule/Finite/MatrixCoefficient.lean`; `exists_isTensorGenerator` in `.../Finite/TensorGenerator.lean`; `Representation.periodComparison_surjective_iff_exists_basis` in `TauCeti/RepresentationTheory/PeriodRing/FixedBasis.lean`; `TauCeti.CrossedCocycle.semidirectHomEquiv` and `continuousSubMulAction` in `TauCeti/GroupTheory/CrossedCocycle/`; `TauCeti.GKModule.IsHarishChandraModule` in `TauCeti/RepresentationTheory/GKModule/Basic.lean`).
- Docstring claims of what the pin lacks, checked by object: no dual group or L-group of a reductive group, no local L-algebraicity predicate, no automorphic representation of a general reductive group, no normalized Satake transform of a reductive local group, no real parabolic induction, no Sen cocharacter; Harish-Chandra modules are present (C01). The pin does have `IsHyperspecialSubgroup`, `WeilGroupReal` and restricted tensor products, none of which the docstring denies.
- Cross-roadmap citations of the changed sections resolved on main: 12 section ids in 6 roadmaps, all present; LanglandsParametersAndPacketsDictionary §3.4 at this pull request's head.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 66 roadmaps, 240 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Citation-sign check: `signs: 0 problem(s)`. Elaboration of `Suggested.lean`: no message (no declaration, no `sorry`). No file changed outside the two roadmap folders and the fingerprint record; `metadata.toml` has `core = true`.
- Headlines: 6.1 and 7.1–7.4, none statable at the pins, each named in the module docstring with its missing carriers; no stand-in, no padding (the file declares nothing).
- Title and description against this head: the paragraph on what was added after the first review matches the diff (the Lean file, the closed immersion in 5.1, the `GLₙ` comparison in 7.3, the matrix-coefficient argument in 7.4); no sentence contradicted.
- Overlap check: read AutomorphicFormsOnReductiveGroups, LanglandsParametersAndPacketsDictionary, AutomorphicGaloisRepresentationsPartII; nothing shared (as in the previous review; the diff adds no object).
- Filed text: none found.

Source independence: changed passages only; 3 passages compared with 1 source (BG §2.4 and Lemma 2.4.1 against the new sentences of 5.1 and 7.4), none shared; largest share BG, 14 of 20 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The three conditions are those of Buzzard–Gee, Conjecture 3.2.1 (2014); Shin (2024) restates it as Conjecture 3.1.2 and proves cases for classical groups; the real packets are those of Adams–Vogan (arXiv 2015). Rests on the README's sources, each read.

Scope: mainstream mathematics — number theory; headline notions from Buzzard–Gee, LMS Lecture Note Ser. 414, Cambridge Univ. Press 2014, pp. 135–187 (venue read in Shin's bibliography; arXiv v3 read). The pull request's author is a coauthor of it; the statements rest on that refereed text. Shin's paper uses the conjecture.

## Filed text

Filed text: none found.

## Not verifiable

- The printed (Cambridge) text of Buzzard–Gee and the journal text of Adams–Vogan were not read; locators were checked in arXiv v3 of each, which is what the README links.

## Source issues

- none

## For the human reviewers

- none

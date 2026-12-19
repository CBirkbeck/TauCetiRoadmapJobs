# Review of ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras (pull request #7016 at 9b64b99)
**Verdict:** accepted

**Summary.** Accepted: this head repairs all five findings of the previous review, and the full re-review found no new one. The classification object of 1.2 is now the right-module category over the normal-form algebra, and the six `C₂` cases of 4.1, the four families at `ℓ = 2`, the fibre-functor criterion of 2.3 and the Taft layer all agree with my computations and with [EO] §4. There are seven small corrections and four format notes, none blocking. Two facts are left for a human: the README replaces a definition of the published source that it shows to be wrong, and an open roadmap of the same author still claims the supergroup carrier.

## C01 — The open roadmap TriangularHopfClassification still says it owns the supergroup carrier and that this roadmap consumes it

The conventions here say that 0.2 "owns the supergroup carrier `k[G] ⋉ ΛW` and its superrepresentation category over `char(k) ≠ 2`" and that a roadmap needing characteristic zero cites 0.2. At its open head, TriangularHopfClassification says the reverse in its scope section (README lines 448–454): it "owns the general finite-G supergroup algebra and representation category of §§0.2 and 1.3", and this roadmap's §0.2 "consumes" them. Its §0.2 constructs `k[G]⋉ΛW` again. This README is consistent and, being the one the merge order lists, is the owner; nothing has to change here. The other text must change in its own pull request (cite this 0.2 and keep only what is special to characteristic zero), otherwise the carrier is planned twice once both merge.

## C02 — The characteristic-zero comparison of 2.3 is not yet a statement, and the input the source uses for it is not in the cited section

2.3 (second paragraph, lines 208–212) asks to "compare these fibre functors with the triangular Hopf algebras having the given representation category" without saying what is proved. In [EO] p. 24 the comparison is a bijection between equivalence classes of fibre functors and isomorphism classes of triangular Hopf algebras `A` with `Rep A = C`, deduced from the uniqueness of the symmetric fibre functor of `C` (Deligne). TannakianCategories §4.4, cited for it, defines super fibre functors and proves their existence in characteristic zero; it states uniqueness up to isomorphism only for the functor to `Ver_p` in characteristic `p`. Either state the target that needs no uniqueness (each fibre functor `F` gives the triangular Hopf algebra `End(F)` with `Rep ≃ C` as symmetric categories, by TensorFibreFunctorsAndReconstruction §0.2), or state the bijection and add the uniqueness of the super fibre functor on `Rep(G ⋉ W,u)` over an algebraically closed field of characteristic zero as a target of 2.3 with its locator.

## C03 — The last paragraph of 1.3 uses 1.2, which needs 1.3

The layer says the order is 1.1 → 1.3 → 1.2, and 1.2 lists 1.3 in its needs. But 1.3 (line 162) ends "After 1.2's realization comparison, identify this normal form with the internal End of a simple object", a target that stands on 1.2 and is not in the needs of 1.3. Move that sentence to 1.2, where the realization dictionary is stated; 1.3 then is the construction and right simplicity of the algebra alone.

## C04 — `odd_parity`, the only theorem with `sorry`, follows from two fields of the structure

`SupergroupModuleAlgebraData.odd_parity` (`Suggested.lean` line 87) is `odd_covariance` at `g = u` rewritten by `parity_action`; in a copy of the file `simp [S.odd_covariance, D.parity_action]` closes it. As a target it asks an implementer for nothing. Mark it as a sanity check on the covariance field, as `TaftRank.d_le` is marked, and prove it in that form, or move it to the README as a Check of 0.3. The module docstring would then say that the file states no target, which is correct while Theorems 4.5 and 4.10 are not statable.

## C05 — The description describes an earlier head

Three sentences are no longer true. "the characteristic-zero supergroup carrier and triangular classification from TriangularHopfClassification": the head cites that roadmap nowhere, and 0.2 owns the carrier. "five unresolved references to the separately open TriangularHopfClassification supplier": the section check reports none. "F01's general realization and F05's supplier coordination remain open": these labels are explained nowhere. Text that would be right: the supergroup carrier over `char(k) ≠ 2` is constructed in 0.2; the triangular and septuple classifications are outside the roadmap; every roadmap cited is on main; the general realization dictionary of 1.2 is a target, checked for `C₂` in 4.1.

## C06 — The conventions cite TensorMoritaAndCentres §§4.4–4.5, which main does not have

Line 44 says the finite-group lemma is "not attributed to TensorMoritaAndCentres §§4.4–4.5, which do not classify such algebras". On main that roadmap ends with Layer 3, so a reader finds no such sections, and the sentence is the only reason this pull request is listed as depending on the open revision that adds them. It denies a claim the text no longer makes: end the sentence at "is stated in 2.1".

## C07 — `metadata.toml` lacks `core = true`

The file has only `topic = "math.QA"`. The roadmap is algebra (tensor categories and Hopf algebras), and the roadmaps it builds on (FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres, HopfologicalAlgebra) all carry `core = true` after the topic.

## N01 — Three needs are named in words only

2.1 needs "finite filtrations and semisimple algebra blocks" (line 187), 3.2 "finite cyclic actions and idempotents" (line 243), 1.2 "Mathlib Clifford grading". The block step of 2.1 is Mathlib's `IsSimpleRing.exists_algEquiv_matrix_of_isAlgClosed` (`Mathlib/RingTheory/SimpleModule/IsAlgClosed.lean`); naming it and the Clifford file, as 0.1 does, lets the needs be read item by item.

## N02 — Several sentences answer an earlier state of the text

"the corrected right-module objects", "with the corrected carrier", "the corrected `C₂` controls", "with the source issue stated above", "not an assumed identification of incorrectly selected summands", "No second Taft or unspecified Nichols carrier is planned here" (lines 145, 197, 199, 231, 262, 291). A reader who never saw the earlier text needs one sentence, in 1.2, saying where the definition departs from [EO] p. 21 and why; the rest can go.

## N03 — The conventions call `G` finite and `W` finite-dimensional in `FiniteSupergroupDatum`; the structure has neither

Line 21. The docstring explains that finiteness is a hypothesis of the theorems; the README sentence could say the same.

## N04 — The fibre-functor paragraph of [EO] is on p. 24

2.3 gives "pp. 23–24" (line 216); the paragraph follows Example 4.7 at the top of p. 24 of arXiv v2.

## Verified sound

Previous findings (head 8b9b872): R01 repaired (1.2: "Define `M(Y,B,H,ψ) = RightMod_C(A(Y,B,H,V))`", table in 4.1); R02 repaired (0.3: "§§2.1–2.2, 3.1–3.2"); R03 repaired (2.1 states the ordinary core with [EO] Lemma 4.3; 3.1 names HopfologicalAlgebra §7.3 only); R04 repaired (0.1 consumes HopfologicalAlgebra §7.3 and Mathlib's Clifford grading); R05 repaired on this side (0.2 owns the carrier; the other roadmap's text is C01). C01–C06 and N01–N03 of that review: all applied.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 super carrier, Clifford adapters | pin: `CliffordAlgebra.evenOdd`, `gradedAlgebra`, `GradedTensorProduct` | all three exist in the cited files; `y² = B(y,y)` is Mathlib's `ι m * ι m = Q m` | sound | none |
| 0.2 `Rep(G ⋉ W,u)` | `W = 0`; `G = C₂`, `W = k` | `Rep(G)` with `u`-twisted symmetry; `Rep(W)`, 2 simples, projective cover of dimension 2, FPdim 4; action formula = EO line 926 | sound | C01 |
| 0.3 right-simple internal End, sign rules | `T_t(m) = (−1)^|m| m·t`, `t² = c`, `δt = 1` | `T_t² m = (−1)^(2|m|+1) c m = −c m`; `DT_t m + T_t D m = m` | sound | none |
| 1.1 raw `M₀` | `M₀(0,0,1,1)`; `M₀(W,b,C₂,1)` | `sVec`, `Π` swaps simples: indecomposable; `ε = u·parity` even, commutes with `∂`, is `1 ⊗ ε_Z` on `S ⊗ Z`: splits, each summand 1 simple | sound; "do not declare indecomposable" is right | none |
| 1.2 `M = RightMod_C(A)` | six `C₂` tuples | `dim A` = 2, 1, 2, 4, 2, 4 against `FPdim·d²/Σ dᵢpᵢ` = 4/2, 4/4, 4/2, 4/1, 4/2, 4/1 | agrees in all six | none |
| 1.2 [EO] parity rule fails | `(W,b≠0,C₂,1)`, `r = 1` | rule keeps `M₀`, which splits into two one-simple summands; the right-simple `k[x]/(x²−c)` has 2 simples | README's claim true | Source issues |
| 1.3 normal form | `Y=0`; `Y=W,B=0`; `Y=W,b≠0` | `X=W,q=0`: `A₀⊗Λ[x]`; `X=0`: `A₀`; `X=W`, `q≠0`: `A₀⊗k[x]/(x²−c)`; `∂(x²) = x − x = 0`; graded `∂`-stable ideals contain 1 | right-simple, matches EO line 956 | C03 |
| 2.1 ordinary core, filtration | `G=C₂`: `H=G`, `H=1` | `A₀ = k` (`V` a character, `H²(C₂,kˣ)=0`); `A₀ = k×k` swapped by `u` = `Cl₁`; four families `k`, `Cl₁`, `k[x]/(x²−c)`, product | sound, = Lemma 4.3 p. 20 | N01 |
| 2.2 classification | `G=C₂`, `W=k`; restriction to `Rep(G)` | six types pairwise distinguished by (simples, semisimple, `b`); restriction of `V⊗S` to `Rep(G)` is `Rep(H,ψ_V)⊗S`, so `(H,ψ_V)` is an invariant | consistent with normal-form convention | none |
| 2.3 fibre functors | general: `dim A` against FPdim | `[G:H](dim V)²2^(dim W−dim K)` = `|G|2^(dim W)` iff `K=0` and `(dim V)² = |H|`; `C₂`: rows `(1,0)`, `(1,W,b)` only | criterion true in the normal-form convention | C02, N04 |
| 3.1 Taft dictionary | supplier relations | supplier: `Kd = qdK`, `Δd = d⊗1 + K⊗d`, `Sd = −K⁻¹d`; here `gxg⁻¹ = ζx`, same; `xg = ζ⁻¹gx` gives `∂g = ζ⁻¹g∂` | dictionary `g=K, x=d, ζ=q, ℓ=N` correct | none |
| 3.2 normal forms | `∂(y^m)`, `m = 2, ℓ` | `(1+ζ⁻¹)y`; `(Σ ζ^(−i)) y^(ℓ−1) = 0`, so `y^ℓ ∈ A₀` central invariant = `λ·1` | sound, = EO lines 1107–1110 | N01 |
| 3.3 Taft classification | dimensions; `ℓ=2` | `dim A(d,λ) = ℓ²/d` = FPdim/`d`; `dim k[G/H] = ℓ/d = ℓ²·1/(d·ℓ)`; `ℓ=2`, `d=2`, `λ=0`: `sVec`, semisimple | sound, `d` simples in each | none |
| 4.1 table and bullets | six rows; `ℓ = 2` | `sVec` 2 ss; `Rep(W)` 2 non; ungraded `Cl` (`k×k`) 2 ss; `Vec` 1 ss; ungraded `Λ` 1 non; graded `Cl₁` 1 ss; Taft `(d, type)` ↔ `k`, `Cl₁`, `k[x]/(x²−c)`, product | all true | none |
| Theorem 4.5 (headline, 2.2) | as rows 1.2, 2.2 | see above | not statable at the pins; docstring says so | none |
| Theorem 4.10 (headline, 3.3) | as rows 3.2, 3.3 | see above | not statable at the pins; docstring says so | none |
| `SupergroupModuleAlgebraData`, `IsRightSimple` | EO (i)–(iv); `A = k×k`, trivial action | fields = automorphisms, linear odd derivations, anticommutation, covariance; `k×0` stable, so not right-simple | matches conventions | none |
| `odd_parity` | one-tactic probe | closes by `simp` with `odd_covariance`, `parity_action` | padding | C04 |
| `FiniteSupergroupDatum`, `TaftRank.d_le` | `W=0`; `ell=0` | `parity_action` vacuous; `d_le` needs `0 < ell`, proved, marked sanity check | sound | N03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | HopfologicalAlgebra §7.3 | yes (main) | yes | bicharacter category, super case named there |
| 0.2 | FiniteTensorAndExactModuleCategories §§0.1–0.4 | yes | yes | finite models, duality, adjoints, Deligne products |
| 0.2 | HopfologicalAlgebra §§2.1, 3.1, 7.3 | yes | yes | module category, smash product, super ambient |
| 0.3 | FiniteTensorAndExactModuleCategories §§2.1–2.2, 3.1–3.2 | yes | yes | exactness, internal End, reconstruction with both hypotheses |
| 0.3 | TensorMoritaAndCentres §3.3 | yes | yes | "a simple algebra object is exact" ([CSZ] Theorem 7.1) |
| 1.1 | InductionRestriction §§7.2–7.3 | yes (main, nested under RepresentationTheory) | yes | factor sets, twisted group algebra |
| 1.2 | InductionRestriction §7.3 | yes (main, nested under RepresentationTheory) | yes | twisted group algebra and its modules |
| 1.3 | InductionRestriction §§0.1, 7.2–7.3, 7.7 | yes (main, nested under RepresentationTheory) | yes | induction in stages; crossed-product coordinates; algebra structure on the induced object is built in 1.3 |
| 1.3, 3.3 | FiniteTensorAndExactModuleCategories §3.2 | yes | yes | `M ≌ RightMod_C([m,m])` |
| 2.3 | TensorFibreFunctorsAndReconstruction §0.2 | yes | yes | ordinary Hopf reconstruction, consumed there from NonsymmetricTannakaReconstruction |
| 2.3 | TannakianCategories §4.4 | yes | notion and existence; no uniqueness in characteristic zero | C02 |
| 3.1, 4.1 | HopfologicalAlgebra §§2.1, 3.1, 7.3 | yes | yes | Taft algebra with the same relations and module-algebra rule |
| conventions | TensorMoritaAndCentres §§4.4–4.5 (negated) | open revision only | — | C06 |

- Source locators: 14 read against [EO] arXiv v2 (EO lines 849–1123, printed pp. 19–25): Proposition 4.1, Lemmas 4.2, 4.3, §4.2 construction, the internal-End formula, Theorem 4.5 and proof, Example 4.7, fibre-functor paragraph, §4.3, Theorem 4.10 and proof, Example 4.9, Remark 4.11; EGNO §7.25.1 (printed p. 192) names the three classifications.
- Library declarations opened at the pin: `CliffordAlgebra.evenOdd`, `CliffordAlgebra.gradedAlgebra` (`Mathlib/LinearAlgebra/CliffordAlgebra/Grading.lean`), `GradedTensorProduct` (`Mathlib/LinearAlgebra/TensorProduct/Graded/Internal.lean`), `IsSimpleRing.exists_algEquiv_matrix_of_isAlgClosed`; no Taft algebra, exact module category or internal End of module categories in Tau Ceti at the pin.
- Cross-roadmap citations resolved: 13 rows above, all on main; TriangularHopfClassification read at its open head.
- Dependency check: `depcheck: 50 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Nothing changes outside the folder. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at `odd_parity`. The ten elaborated types were compared with the README: no binder lost.
- Downstream use: Theorem 4.5 (summary; README 2.2), 6 clauses: `Rep(G ⋉ W,u)` → 0.2; indecomposable exact module category → FiniteTensorAndExactModuleCategories §2.1; `A(Y,B,H,V)` → 1.3; `M = RightMod_C(A)` → 1.2 with FiniteTensorAndExactModuleCategories §3.2; multiplier class → InductionRestriction §7.2; conjugacy criterion → 2.1–2.2. Not statable in Lean at the pins (no exact module categories there).
- Downstream use: Theorem 4.10 (summary; README 3.3), 5 clauses: `H_ℓ` → HopfologicalAlgebra §7.3; module algebras → HopfologicalAlgebra §3.1; `A(d,λ)` → 3.2; exact, semisimple or not, `d` simples → 3.3 with FiniteTensorAndExactModuleCategories §2.1; independence of the simple object → 3.3 with FiniteTensorAndExactModuleCategories §3.2. Not statable in Lean at the pins.
- Overlap check: read TriangularHopfClassification, ExteriorBosonizationTensorCategories, ConcreteFusionCategories, TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction; `k[G]⋉ΛW` and its representations: owner this roadmap §0.2, still claimed by TriangularHopfClassification (C01); septuple classification: TriangularHopfClassification; super vector spaces and Taft algebra: HopfologicalAlgebra §7.3; nothing else shared.

Source independence: 10 passages compared with 1 source ([EO]: 0.3, 1.1, 1.3, 2.1, 2.2, 2.3, 3.1, 3.2, 3.3 and two docstrings), none shared beyond formulas; largest share EO, 13 of 13 source lines; contents compared with EO §4 (4.1 groups, 4.2 supergroups, 4.3 Taft): independent, Layers 0 and 4 are the roadmap's own and §4.2 is split over Layers 1–2.
Research link: Theorems 4.5 and 4.10 of Etingof–Ostrik (2004) are the first classifications of exact module categories over nonsemisimple finite tensor categories; EGNO §7.25.1 (2015) records them and their extension to pointed Hopf algebras by Mombelli and others; 4.5 recovers Etingof–Gelaki (2001). Rests on the sources read.
Scope: mainstream mathematics — P. Etingof, V. Ostrik, Finite tensor categories, Moscow Math. J. 4 (2004), 627–654, states both headline theorems; venue verified from the bibliography of EGNO (AMS, 2015) and the text read in arXiv v2. No cited author matches the pull request's author.

## Not verifiable

- [EG] (Math. Res. Lett. 8): not opened; cited in 2.3 for a classification the roadmap does not own.
- The realization dictionary of 1.2 beyond `G = C₂`, `W` a line: a target, computed only there.
- The "only if" of 2.2 for general `G`: the source's proof is two sentences; checked on `C₂` and through the restriction to `Rep(G)`.

## Source issues

- **Error** in EO at §4.2, the paragraph defining `M(Y,B,H,ψ)`, p. 21 of arXiv v2: the source says `M₀` is indecomposable when `dim(Y/Ker B)` is odd and a sum of two copies of the ungraded category when even; it should depend also on whether `u ∈ H` (for `G = C₂`: `H = 1`, `Y = 0` is indecomposable; `H = G`, `Y = W`, `B ≠ 0` splits); affects a stated result.

## For the human reviewers

- README 1.2 (line 140) and 4.1 say the definition of `M(Y,B,H,ψ)` printed in [EO] p. 21 is wrong and use right modules over the normal-form algebra instead; I confirmed the failure for `G = C₂`; no published erratum is cited.
- Open pull request #6876 (TriangularHopfClassification, same author) says at README lines 448–454 that it owns the supergroup carrier and that this roadmap consumes it; this README says 0.2 owns it.

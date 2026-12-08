# Review of PivotalSpherical (pull request #4745 at 4686573)

**Verdict:** accepted

**Summary.** An incremental re-review of the 86 lines changed since `907cfd9`. The one finding of the previous review is repaired: 11.6 now proves `FPdim Z(C) = FPdim(C)²` through the induction functor of 11.1 and the uniqueness of the Frobenius–Perron character, every input is a section of this roadmap or a declaration at the pin, and the statement is in `Suggested.lean` with the hypotheses the README gives. No finding remains; there are two small corrections and two format notes, none blocking, and one question of form for a human (an attribution paragraph inside 11.6).

## C01 — 11.6 attributes the centre's essential smallness to 11.3, which states none

The statement of 11.6 (README line 541) reads "the finiteness, Hom-finiteness, simple-unit and essential-smallness interfaces of 11.3", so an implementer expects 11.3 to provide `EssentiallySmall (Center C)`. 11.3 states finite semisimplicity and finiteness of the simple classes and says that Hom-finiteness and the simple unit are supplied; it has no statement about essential smallness, and the pinned Tau Ceti has no such instance for `CategoryTheory.Center` (none in `TauCeti/CategoryTheory/Monoidal/Center/`). The Lean statement takes `[EssentiallySmall.{w} (Center C)]` as a hypothesis, and its docstring says so. Either say in 11.6 that the essential smallness of the centre is a hypothesis of the statement (as `globalDim_center` already has it), or add to 11.3 the sentence that the centre of an essentially small category is essentially small.

## C02 — The description names a supplier the roadmap does not have, and describes eleven folders

The `depends-on` block of the description lists TensorMoritaAndCentres under "suppliers still open; they merge first". The prose above it says "Suppliers: Mathlib; Tau Ceti", 11.6 says that roadmap is "not a prerequisite of this fusion induction proof", the dependency check finds no edge to it, and TensorMoritaAndCentres itself lists PivotalSpherical among its suppliers; held to that block, this pull request would wait for a roadmap that waits for it. The block should be empty. The sentence of the Consumer paragraph "TensorMoritaAndCentres supplies a separate general finite-tensor statement" may be what reads as a supplier; "states" in place of "supplies" says the same.

The validation paragraph ("all 11 final source hashes", "Official topic checker passed for the 11 roadmap folders", "import-only files explain missing carriers") describes the family of pull requests: this one changes one folder, and its `Suggested.lean` is not import-only. A sentence for this change: it revises the roadmap PivotalSpherical on `main` by adding 11.6 and the declaration `frobeniusPerronGlobalDim_center`, and removes nothing.

## N01 — The attribution paragraph at the head of 11.6 is process text in a timeless README

"selected this amendment's scope and authorized publication", "author-side source/interface repair" and the account handle describe how the section came to be, which the repository's README asks roadmaps not to say. The credit already stands in the description; it would keep its place there, or in the README as a plain credit line without the narrative.

## N02 — Three pointers in 11.6

"the FP multiplicativity/duality of Layer 6" and "Layer 6 supplies the Frobenius–Perron character" (Dependencies) point at a layer with no such section: these are the Layer 6 entries of the supplier contracts (`TauCeti.frobeniusPerronDim_tensorObj`, `TauCeti.frobeniusPerronDim_rightDual`, `TauCeti.SplitK0.frobeniusPerronChar`). The regular-element identity itself is [EGNO] Theorem 6.2.1; Lemma 6.2.4 is its consequence for `FPdim(I(X))`, and `## References` lists neither. The route is in fact shorter than written: with the character comparison and 11.1, `FPdim(I(S)) = FPdim(C)·FPdim(S)`, and the adjunction `[F(Z):S] = [I(S):Z]` gives `F(R_{Z(C)}) = FPdim(C)·R_C` without dominance.

## Previous findings

- R01 — repaired: "*Needs:* 11.1, 11.3; `TauCeti.frobeniusPerronGlobalDim`, `TauCeti.SplitK0.eq_frobeniusPerronChar` … No module-dual FP invariance is used"; the route is the induction argument of ENO Proposition 8.12.
- C01 — repaired: `frobeniusPerronGlobalDim_center` is declared in the section `CenterFusion` with the three instance arguments on `Center C`; the residue on essential smallness is C01 above.
- C02 — partly repaired: the description now speaks of 11.6 and its sources, but still describes eleven folders and lists a supplier (C02 above).
- N01 — repaired: `C ⊠ C^rev` no longer occurs.
- N02 — repaired: citations read "11.3", "([EGNO] … p. 168)", `## References` lists §7.16, declarations carry `TauCeti.`; what remains is N02 above.
- N03 — repaired: the Checks compute Yang–Lee (`13.09` against `1.91`) and `Vec(C₂)` in characteristic two (`2` against `4`).

## Verified sound

| Statement | Instances | One side | Other side | Result | Change |
|---|---|---|---|---|---|
| 11.6 `FPdim Z(C) = FPdim(C)²` (README and Lean) | `Vec`; `Vec(C₂)`; `Vec(S₃)`; Yang–Lee | `1`; `4`; `6+18+12 = 36`; `1+2φ²+φ⁴ ≈ 13.09` | `1`; `2²`; `6²`; `(1+φ²)² ≈ 13.09` | Equal | None |
| 11.6 route: `F(R_{Z}) = (FPdim Z/FPdim C)·R_C` | `Vec(C₂)`; Yang–Lee (`Z = C ⊠ C`, `F`: `1, τ, τ, 1+τ`) | `2e+2g`; `(1+φ²)·1 + (2φ+φ²)·τ` | `2(e+g)`; `(1+φ²)(1+φτ)`, `φ+φ³ = 2φ+φ²` | Equal | None |
| 11.6 route: `FPdim I(1)` two ways | Yang–Lee | `Σ_Z [F Z:1] FPdim Z = 1 + φ²` | `FPdim(1 ⊕ τ⊗τ) = 1 + φ²` | Equal; `FPdim Z = (1+φ²)²` | None |
| 11.6 route input: character comparison `FPdim_Z = FPdim_C ∘ F` | pinned `TauCeti.SplitK0.eq_frobeniusPerronChar` | Needs a ring hom nonnegative on simple classes | `FPdim ∘ F`: `F` monoidal, `F(Z) ≠ 0` | Applies; no eigenvector uniqueness needed (N02) | None |
| 11.6 Check: Yang–Lee | `φ = 1.618` | FP square `3.618² = 13.09` | categorical square `1.382² = 1.910` | As stated | None |
| 11.6 Check: `Z(Vec(C₂))`, characteristic 2 | graded modules over `k[x]/x²` | two simples of dimension 1, projective covers of dimension 2: squares `2` | `Σ FPdim(S)FPdim(P_S) = 4` | As stated; not semisimple | None |
| 11.6 Lean signature against README | `#check @frobeniusPerronGlobalDim_center` | `Field`, `IsAlgClosed`, `CharZero`, fusion instances on `C`; three instances on `Center C` | README: fusion, algebraically closed, characteristic 0, no pivotal structure | Same generality; essential smallness of the centre a hypothesis | C01 |
| 11.6 sources | EGNO Lemma 6.2.4 (p. 123), Proposition 7.16.5(ii), Theorem 7.16.6 (p. 168); ENO Propositions 5.4, 8.8, 8.12 | Sources: finite tensor (EGNO), fusion (ENO), by induction and the regular object | README: fusion specialisation, same route | Supported | N02 |
| Consumer: BraidedFusionAndModularData 1.2 | its README at its open head, lines 95–98 | Consumes PivotalSpherical 11.6, non-pivotal, canonical centre | README Consumer paragraph | Same | None |

The rows of the previous review for untouched statements stand as in the previous review, of `907cfd9`.

- Source locators checked against the text: 7 (EGNO Theorem 6.2.1, Lemma 6.2.4, Proposition 7.16.5, Theorem 7.16.6, `egno` lines 6245–6283, 8381–8425; ENO Propositions 5.4, 8.8, 8.12, `eno` lines 937, 1381–1417). Of the seeded sample only 11.6 lies in changed text; 11.2 and 11.3 are cited by it and unchanged; the rest was not checked again.
- Library declarations opened at the pin: `TauCeti.frobeniusPerronGlobalDim`, `TauCeti.frobeniusPerronGlobalDim_def`, `TauCeti.SplitK0.frobeniusPerronChar`, `TauCeti.SplitK0.eq_frobeniusPerronChar`, `TauCeti.frobeniusPerronDim_tensorObj`, `TauCeti.frobeniusPerronDim_rightDual` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`).
- Cross-roadmap citations resolved: BraidedFusionAndModularData 1.2 and TensorMoritaAndCentres (both open, new roadmaps, neither a supplier here; TensorMoritaAndCentres proves the finite-tensor statement by the same EGNO route and cites this roadmap as a supplier).
- Dependency check: `depcheck: 49 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PivotalSpherical/Suggested.lean`: 20 `sorry` warnings, nothing else. One-tactic probe of `frobeniusPerronGlobalDim_center` (`simp`, `rfl`, `simp` with the defining formula): not closed. No `set_option`, no sorried data; no file changed outside the folder.
- Record against the README at the merge base: one heading added (11.6), none removed or retitled; one declaration added.
- Pull-request text read against the head: C02.

Overlap check: read BraidedFusionAndModularData, TensorMoritaAndCentres, OcneanuRigidity (searched with PresentationsOfMonoidalCategories and CategoricalOperatorAlgebras for the FP dimension of a centre: none); the FP dimension of the fusion centre is owned here and consumed by BraidedFusionAndModularData 1.2; the general finite-tensor statement is owned by TensorMoritaAndCentres, and 11.6 says it does not assert that case.

Source independence: changed passages only; 5 passages of 11.6 (statement, route, Needs, Checks, the docstring) compared with 2 sources (egno §6.2 and §7.16, eno §8.2), none shared; largest share egno; contents not compared again, since no layer was added, removed or reordered.

Research link: 11.6 is Etingof–Nikshych–Ostrik (2005, Proposition 8.12; EGNO 2015, Theorem 7.16.6); with Layer 6 (their Theorem 2.3) and 11.3–11.4 (Theorem 2.15) it feeds the factorizability criterion for braided fusion categories of Drinfeld–Gelaki–Nikshych–Ostrik (2010), planned in BraidedFusionAndModularData. README summary, 11.6 and `eno`, `egno`.

## Not verifiable

- `freyd-yetter`: settled as uncertified; no changed passage cites it.

## Source issues

- **Misprint** in egno at Theorem 7.16.6 (proof), printed page 168: the source says the equality of the FP dimension of `I(1)` with that of `C` is part (i) of Proposition 7.16.5; it should be part (ii); affects nothing.

## For the human reviewers

- README 11.6 (lines 534–538) opens with an attribution paragraph naming a person, an account handle and an AI tool; no other section of this README carries one. Whether credits belong in a roadmap README is yours to decide.

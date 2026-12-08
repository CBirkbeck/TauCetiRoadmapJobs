# Review of PivotalSpherical (pull request #4745 at 907cfd9)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 40 changed lines since `4fa5cbe`. The one new section, 11.6, was read against EGNO and ENO at their locators, against the pinned Tau Ceti and against the two roadmaps it names; the stated equality `FPdim Z(C) = FPdim(C)²` is true, correctly scoped to the fusion case in characteristic zero, and its Checks hold. One finding blocks: the inputs the section asks a proof to "reuse or supply" have no owner, one of them is a corollary of this very theorem in the cited sources, and the proof the sources give needs none of them, only 11.1 and 11.3 of this roadmap. There are two small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — The inputs 11.6 asks a proof to supply have no owner, one of them is deduced from 11.6 itself in the sources, and the sources' proof needs none of them

An implementer of 11.6 is sent to three results stated nowhere: its *Needs:* line reads "§11.3, the existing fusion FP APIs, and the explicit Deligne/dual-category comparisons used by the chosen proof", and the text names "the fusion Deligne FP-dimension product, the module-dual FP-dimension invariance in this setting, and the dual-category/centre equivalence" without a statement, a section or a declaration for any of them. No roadmap on `main` or at an open head states an FP-dimension formula for a Deligne product or for a dual category (6.4 here gives the simple classes of `C ⊠ D` and no FP statement). The one roadmap named, TensorMoritaAndCentres Layers 0–1, is not on `main`, so this roadmap cannot take it as a supplier; its Layers 0–1 (relative tensor products, the dual category, the double-dual comparison) contain no FP-dimension statement, its comparison of the dual of the regular `C ⊠ Cᵒᵖ`-module with the half-braiding centre is in its 3.1, and it lists PivotalSpherical among its own suppliers.

The second input is also circular as cited. In EGNO the invariance `FPdim(C) = FPdim(C*_M)` is Corollary 7.16.7, proved from Theorem 7.16.6 (`egno` lines 8426–8430); in ENO it is Corollary 8.14, proved from Proposition 8.12 (`eno` lines 1418–1421). A reader who follows the locator finds the invariance derived from the target.

Neither source proves the theorem that way. EGNO's proof of 7.16.6 (p. 168) and ENO's of Proposition 8.12 use the induction functor only: for the forgetful `F : Z(C) → C` with adjoint `I`, `FPdim I(𝟙) = FPdim Z(C) / FPdim C` (EGNO Lemma 6.2.4; ENO Proposition 8.8, by uniqueness of the positive eigenvector, `F` being surjective because `X` is the `𝟙`-summand of `F(I X)`), and `F(I 𝟙) = ⨁_S S ⊗ Sᘁ` has FP dimension `FPdim C` (ENO Proposition 5.4, which is 11.1 here). I checked this in the fusion setting: `FPdim ∘ F` is a ring homomorphism nonnegative on simple classes, hence the FP character of the centre by `TauCeti.SplitK0.eq_frobeniusPerronChar` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`), and for `Vec(C₂)` the two sides are `4/2 = 2` and `1 + 1 = 2`. No Deligne product, module category or dual category enters.

The smallest change: give that route (the regular-element identity `F(R_{Z(C)}) = (FPdim Z(C) / FPdim C) · R_C` as the one step to prove, with EGNO Lemma 6.2.4 or ENO Proposition 8.8 as its locator), and write "*Needs:* 11.1, 11.3; Tau Ceti `TauCeti.frobeniusPerronGlobalDim`, `TauCeti.SplitK0.eq_frobeniusPerronChar`". If the route through the regular module category is kept as an alternative, each of its three inputs needs its statement with hypotheses and a proof that does not pass through 7.16.6, and the sentence on TensorMoritaAndCentres should say that that roadmap may consume them, not supply them.

## C01 — 11.6 can be stated at the pins, and `Suggested.lean` states 11.3–11.5 but not it

The description says the change is prose only, and the docstring of `Suggested.lean` does not list 11.6 among the statements it leaves out, so a reader cannot tell whether the formal statement was omitted on purpose. It elaborates as it stands in the section `CenterFusion`, with the same instance arguments `globalDim_center` already carries:

```lean
theorem frobeniusPerronGlobalDim_center [IsFiniteSemisimpleCategory (Center C)]
    [Fintype (SimpleClasses (Center C))] [EssentiallySmall.{w} (Center C)] :
    frobeniusPerronGlobalDim.{w} k (Center C) = (frobeniusPerronGlobalDim.{w} k C) ^ 2 := sorry
```

The attempt shows one thing the prose hides: besides the finiteness of 11.3, the centre's essential smallness is an argument. Adding the statement, with a docstring, would make the formula BraidedFusionAndModularData 1.2 consumes part of the acceptance test.

## C02 — The description speaks of three new directories and of sources this change does not use

"Three new directories pass the repository metadata topic checker; each is math.QA" and "Finite module reconstruction and balanced products additionally use C. L. Douglas, C. Schommer-Pries and N. Snyder" describe the companion pull requests: this one changes a single file, `TauCetiRoadmap/PivotalSpherical/README.md`, adds no directory and cites EGNO alone. "Exact section/theorem locators appear in each milestone" should read "in 11.6", and the last link calls this pull request "PivotalSphericalCentreFPDim", which is no roadmap. A description for this change would say: it adds section 11.6 to the roadmap PivotalSpherical on `main`, changes nothing else, adds no declaration to `Suggested.lean`, and names BraidedFusionAndModularData 1.2 as the consumer.

## N01 — `C ⊠ C^rev` is written `C ⊠ Cᴹᵒᵖ` everywhere else in this README

6.5 fixes `Cᴹᵒᵖ` for the category with the opposite tensor product, and EGNO §7.16 writes `Cᵒᵖ`; `C^rev` is defined nowhere here and elsewhere usually means the reversed braiding. Use `Cᴹᵒᵖ`.

## N02 — House form of the new section

The section cites "§11.3", "§11.4" and "BraidedFusionAndModularData §1.2" where the README writes "11.3"; the source is given as "Source: EGNO, *Tensor Categories* (AMS 205, 2015), Theorem 7.16.6" where the README writes "([EGNO] Theorem 7.16.6, p. 168)", and `## References` does not list §7.16; `Semisimple/FrobeniusPerron.lean` lacks its path `TauCeti/CategoryTheory/` and the declarations their namespace (`TauCeti.frobeniusPerronGlobalDim`); "the existing fusion FP APIs" is a process word; the Dependencies line of Layer 11 does not mention the Frobenius–Perron dimension 11.6 uses.

## N03 — A Check that separates the two dimensions, and one for the characteristic

The third Check is an instruction, not a computed value, and `Vec_G` cannot tell FP dimension from the categorical one. Two that can: for the Yang–Lee category, `FPdim Z(C) = (1 + φ²)² ≈ 13.09`, while the square of the global dimension of 11.4 is `(1 + φ⁻²)² ≈ 1.91`; for `Vec(C₂)` in characteristic `2` the centre has two simple classes of FP dimension `1`, so the sum of squares is `2`, not `4`, which is why the statement carries characteristic zero.

## Verified sound

| Statement | Instances | One side | Other side | Result | Change |
|---|---|---|---|---|---|
| 11.6 `FPdim Z(C) = FPdim(C)²`, fusion, characteristic 0 | `Vec`; `Vec(C₂)`; `Vec(S₃)`; Fibonacci; Yang–Lee | `1`; `4`; `1²·6 + 3²·2 + 2²·3 = 36`; `1 + 2φ² + φ⁴ ≈ 13.09`; same `13.09` | `1²`; `2²`; `6²`; `(1+φ²)² ≈ 13.09`; `(1+φ²)²` | Equal in all five | None |
| 11.6 against 11.4 (not to be inferred from it) | Yang–Lee | `FPdim Z = 13.09` | `dim Z = (1+φ⁻²)² ≈ 1.91` | Differ, as the text says; equal for `Vec_G` | N03 |
| 11.6 hypothesis: characteristic zero | `Vec(C₂)` in characteristic 2 | Centre: graded modules over `k[x]/x²`, two simples, sum of squares `2` | `2² = 4` | Fails for the pinned sum-of-squares definition; hypothesis needed | N03 |
| 11.6 source: EGNO Theorem 7.16.6 | printed p. 168 (`egno` line 8420) | Source: every finite tensor category | README: fusion, "general finite-tensor statement specialized" | Supported; narrowing forced by the pinned carrier, and said | None |
| 11.6 route input: module-dual invariance | EGNO Corollary 7.16.7; ENO Corollary 8.14 | Sources: deduced from the target | README: an input of the route | Circular as cited | R01 |
| 11.6 route of the sources | `Vec(C₂)`; `Vec(S₃)` | `FPdim Z / FPdim C = 2`; `6` | `FPdim ⨁ S ⊗ Sᘁ = 2`; `6` | Equal; uses 11.1, 11.3 and Perron uniqueness only | R01 |
| 11.1 (affected: the route needs it) underlying object of `I` | ENO Proposition 5.4, §5.8, preprint p. 21 (`eno` line 937) | `⨁_Y Y ⊗ V ⊗ Y*` | README `⨁_S S ⊗ X ⊗ Sᘁ` | Same; no pivotal structure used | None |
| 11.3, 11.4 (affected: cited by 11.6) | ENO Theorem 2.15, preprint p. 6 (`eno` lines 273–276) | Centre fusion, `dim Z(C) = dim(C)²` | README 11.3, 11.4 | Same; 11.6 uses 11.3 only for the carrier | None |
| 11.6 in Lean (scratch statement) | section `CenterFusion` of `Suggested.lean` | Elaborates; needs `IsFiniteSemisimpleCategory`, `Fintype (SimpleClasses _)`, `EssentiallySmall` on `Center C` | README: "interfaces of §11.3" | Statable at the pins | C01 |
| Consumer: BraidedFusionAndModularData 1.2 | its README at its open head, lines 73–81 | Uses `FPdim Z(C) = FPdim(C)²` after full faithfulness to get an equivalence | README Consumer paragraph | Same; a consumer, not a supplier | None |

- Previous review: it read another pull request (#4733 at `9faea79`), whose text is not in this head: the transport paragraphs of 6.9 and the heading "From presentations of monoidal categories" that its R01 concerns do not occur here (0 matches), so there is nothing to repair; its C03 concerns an example line this change neither touches nor affects.
- Record against the README at `4fa5cbe`: the diff is 40 insertions and no deletion; 9 layers, none removed or retitled; 11.1–11.5 unchanged.
- Source locators checked against the text: 9 (EGNO Theorem 7.16.6, Proposition 7.16.5, Corollary 7.16.7, Lemma 6.2.4; ENO Proposition 8.12, Proposition 8.8, Corollary 8.14, Proposition 5.4, Theorem 2.15). Of the seeded sample, 11.6 is changed and 11.1, 11.4 are affected: checked. 2.1, 3.2, 6.3, 6.6, 6.7, 6.9, 7.1, 8.1, 8.3, 8.4, 10.1, 11.5 lie in untouched, unaffected text and were not checked again.
- Library declarations opened at the pin: `TauCeti.frobeniusPerronGlobalDim`, `TauCeti.frobeniusPerronDim`, `TauCeti.SplitK0.frobeniusPerronChar`, `TauCeti.SplitK0.eq_frobeniusPerronChar`, `TauCeti.frobeniusPerronDim_tensorObj` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`): a sum of squares over simple classes, requiring finite semisimplicity; the pin has no induction functor to the centre, as the docstring of `Suggested.lean` says.
- Cross-roadmap citations resolved: BraidedFusionAndModularData 1.2 (open, new roadmap; says what the Consumer paragraph says); TensorMoritaAndCentres Layers 0–1 (open, new roadmap; no FP-dimension statement: R01). Neither is on `main` or in the merge order.
- Dependency check: `depcheck: 46 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on the worker's run. Elaboration of `TauCetiRoadmap/PivotalSpherical/Suggested.lean` (unchanged by this pull request): `sorry` warnings only; with the scratch statement of C01 added, 20 `sorry` warnings and nothing else. No file changed outside the folder.
- Pull-request text read against the head: C02. The open pull requests #4355, #4396, #4628 and #4629 conflict with this one only in files of other roadmaps that this pull request does not change; #4733 merges cleanly with it. The downstream-use check belongs to a full review; the one consumer statement is the last row of the table.

Overlap check: read BraidedFusionAndModularData (scope, 0.2, 1.2, supplier contracts), TensorMoritaAndCentres (scope, Layers 0, 1, 3.1, supplier contracts), FiniteTensorAndExactModuleCategories (searched for FP dimensions: none), OcneanuRigidity, PresentationsOfMonoidalCategories and CategoricalOperatorAlgebras (searched for the FP dimension of a centre: none; CategoricalOperatorAlgebras cites the pinned `TauCeti.frobeniusPerronDim` only); the FP dimension of the fusion centre is owned here and consumed by BraidedFusionAndModularData 1.2; the general finite, nonsemisimple centre is owned by TensorMoritaAndCentres 3.1, and 11.6 says it does not assert that case.

Source independence: changed passages only; 6 passages of 11.6 compared with 2 sources (egno §7.16 and Lemma 6.2.4, eno §§5.8 and 8.2), none shared: the section is written as instructions and does not follow either proof; largest share egno, 18 of 39 citations; contents not compared again, since no layer was added, removed or reordered.

Research link: 11.6 is Etingof–Nikshych–Ostrik (2005, Proposition 8.12; EGNO 2015, Theorem 7.16.6); with Layer 6 (their Theorem 2.3) and 11.3–11.4 (Theorem 2.15) it feeds the factorizability criterion for braided fusion categories of Drinfeld–Gelaki–Nikshych–Ostrik (2010), planned in BraidedFusionAndModularData. README summary, 11.6 and `eno`, `egno`.

## Not verifiable

- `freyd-yetter`: settled as uncertified; no changed passage cites it.

## Source issues

- **Misprint** in egno at Theorem 7.16.6 (proof), printed page 168: the source says the equality of the FP dimension of `I(1)` with that of `C` is part (i) of Proposition 7.16.5; it should be part (ii); affects nothing.

## For the human reviewers

- none

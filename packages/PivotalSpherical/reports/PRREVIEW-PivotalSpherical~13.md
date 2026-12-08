# Review of PivotalSpherical (pull request #4745 at 32e5d50)

**Verdict:** accepted

**Summary.** An incremental re-review of the 56 README lines changed since `4686573`. Both small corrections and both format notes of the previous review are repaired: 11.6 now states the essential smallness of the centre as a hypothesis, its proof route is the direct one (character comparison, induction decomposition, adjunction coefficients), its pointers name pinned declarations, and the description names no supplier outside Mathlib and Tau Ceti. No finding, no small correction and no format note remains; one question of form (the credit line in 11.6) is left for a human.

## Previous findings

- C01 — repaired: "with the canonical centre and the finiteness, Hom-finiteness and simple-unit interfaces of 11.3, assume the essential smallness of the centre as in `globalDim_center`"; this is the Lean signature.
- C02 — repaired: the `depends-on` block is empty; the description says "There is no dependency on TensorMoritaAndCentres" and "changes only the existing PivotalSpherical README.md and Suggested.lean"; the README says that roadmap "states" the general statement.
- N01 — repaired: "**Credits for 11.6:** Jin-Cheng Guu; sol 6.1-assisted drafting; the EGNO and ENO textbook/paper sources cited below." The narrative is gone.
- N02 — repaired: Needs names `TauCeti.frobeniusPerronDim_tensorObj` and `TauCeti.frobeniusPerronDim_rightDual`; the route is "without a dominance premise"; `## References` lists Theorem 6.2.1 and Lemma 6.2.4.

## Verified sound

| Statement | Instances | One side | Other side | Result | Change |
|---|---|---|---|---|---|
| 11.6 route: `FPdim(F(Z)) = FPdim(Z)` | pinned `TauCeti.SplitK0.eq_frobeniusPerronChar`; Yang–Lee `Z = τ⊠τ` | `FPdim_C ∘ F` is a ring hom, `≥ 0` on simples; `FPdim(1+τ) = 1+φ = φ²` | `FPdim_Z(τ⊠τ) = φ²` | Applies; equal | None |
| 11.6 route: `FPdim(I(S)) = FPdim(C)·FPdim(S)` | `Vec(C₂)`, `S = e`; Yang–Lee, `S = τ` | `Σ_X FPdim(X)²·FPdim(S)`: `2`; `(1+φ²)φ ≈ 5.85` | `I(e) = (e,+)⊕(e,−)`: `2`; `I(τ) = τ⊠1 ⊕ 1⊠τ ⊕ τ⊠τ`: `2φ+φ² ≈ 5.85` | Equal | None |
| 11.6 route: `F(R_Z) = FPdim(C)·R_C` by `[F(Z):S] = [I(S):Z]` | Yang–Lee; `Vec(C₂)` | `(1+φ²)·1 + (2φ+φ²)·τ`; `2e+2g` | `(1+φ²)(1+φτ)`, `φ+φ³ = 2φ+φ²`; `2(e+g)` | Equal | None |
| 11.6 `FPdim Z(C) = FPdim(C)²` after applying the character | `Vec`; `Vec(C₂)`; `Vec(S₃)`; Yang–Lee | `1`; `4`; `6+18+12 = 36`; `1+2φ²+φ⁴ ≈ 13.09` | `1`; `2²`; `6²`; `(1+φ²)² ≈ 13.09` | Equal | None |
| 11.6 README hypotheses against Lean | `frobeniusPerronGlobalDim_center` as declared | `IsFiniteSemisimpleCategory`, `Fintype (SimpleClasses _)`, `EssentiallySmall` on `Center C` | README: 11.3 interfaces, essential smallness assumed | Same generality | None |

The rows of the previous review for untouched statements stand as in the previous review, of `4686573`.

- Source locators checked against the text: 4 (EGNO Theorem 6.2.1, Lemma 6.2.4, Proposition 7.16.5, Theorem 7.16.6: `egno` lines 6245, 6267, 8381, 8420). Of the seeded sample no target lies in changed text; 11.2 and 11.4 are untouched and 11.4's `globalDim_center` is cited by the new sentence (its signature carries `EssentiallySmall (Center C)`, as the sentence says).
- Library declarations opened at the pin: `TauCeti.SplitK0.frobeniusPerronChar`, `TauCeti.SplitK0.eq_frobeniusPerronChar`, `TauCeti.frobeniusPerronDim_tensorObj`, `TauCeti.frobeniusPerronDim_rightDual`, `TauCeti.frobeniusPerronGlobalDim` (all in `TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`).
- Cross-roadmap citations: BraidedFusionAndModularData 1.2 and TensorMoritaAndCentres, both consumers, as in the previous review; the changed sentence only replaces "supplies" by "states".
- Dependency check: `depcheck: 50 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PivotalSpherical/Suggested.lean`: 20 `sorry` warnings, nothing else; the file is unchanged since `4686573`. No `set_option`, no sorried data; no file changed outside the folder.
- Record against the README at the merge base: one heading added (11.6), none removed or retitled; one declaration added.
- Pull-request text read against the head: title and description agree with it.

Overlap check: read BraidedFusionAndModularData, OcneanuRigidity, PresentationsOfMonoidalCategories (and TensorMoritaAndCentres, as the previous review); the FP dimension of the fusion centre is owned here and consumed by BraidedFusionAndModularData 1.2; the general finite-tensor statement is TensorMoritaAndCentres's, which 11.6 does not assert.

Source independence: changed passages only; 3 passages of 11.6 (statement, route, Needs) compared with 2 sources (egno §6.2 and §7.16, eno §8.2), none shared: the route written here differs from the sources' (no dominance, coefficients by adjunction); largest share egno; contents not compared again, since no layer was added, removed or reordered.

Research link: 11.6 is Etingof–Nikshych–Ostrik (2005, Proposition 8.12; EGNO 2015, Theorem 7.16.6); with Layer 6 (their Theorem 2.3) and 11.3–11.4 (Theorem 2.15) it feeds the factorizability criterion for braided fusion categories of Drinfeld–Gelaki–Nikshych–Ostrik (2010), planned in BraidedFusionAndModularData. README summary, 11.6 and `eno`, `egno`.

## Not verifiable

- `freyd-yetter`: settled as uncertified; no changed passage cites it.

## Source issues

- **Misprint** in egno at Theorem 7.16.6 (proof), printed page 168: the source says the equality of the FP dimension of `I(1)` with that of `C` is part (i) of Proposition 7.16.5; it should be part (ii); affects nothing.

## For the human reviewers

- README 11.6 (lines 534–535) carries a credit line naming a person and an AI drafting tool; no other section of this README has one. Whether credits belong in a roadmap README is yours to decide.

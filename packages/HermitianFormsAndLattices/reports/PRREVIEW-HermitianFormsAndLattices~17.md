# Review of HermitianFormsAndLattices (pull request #4811 at ac43bb3)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `7d85c93`. The two rewritten passages (the Downstream consumers entry for EndoscopicTransferAndUnitaryTraceComparisonPartII and the matching clause of Scope and ownership) were checked against 2.1, 4.1 and 4.2 with their Kirschmer locators, and against the consumer's citations at this head; both are correct, and the consumer now derives its unit-vector transitivity from 4.2(a), as the description says. No finding. There are two small corrections and no format notes, none blocking: one on the description (it omits this README from the conflicts with #3027), one on untouched text for a separate pull request. Nothing is left for a human to decide.

## C01 — The description does not list this README among the conflicts with #3027, though both rewrite the same two passages

Whoever rebases needs to know how to merge them. At #3027's head the Downstream consumers entry still reads "EndoscopicTransferAndUnitaryTraceComparisonPartII names two statements proved here as gaps", and the last sentence of "Owned here." still reads "2.1(a) is the local classification that EndoscopicTransferAndUnitaryTraceComparisonPartII asks of GeometryOfNumbersAndQuadraticArithmetic", followed by a clause #3027 adds naming GeometryOfNumbersAndQuadraticArithmetic §2.9.4a (in characteristic zero) and §§2a.1, 2a.2. This pull request rewrites both passages (README lines 3389–3392 and 3426–3427). The description names #3027's conflict in GeometryOfNumbersAndQuadraticArithmetic only. Adding HermitianFormsAndLattices to that sentence would be enough, with the reconciliation: the merged text keeps this pull request's wording (the consumer takes 2.1(a), (b), 4.1(a), (b) and 4.2(a) from here and declares no gap for them) together with #3027's clause on §2.9.4a and §§2a.1, 2a.2.

## C02 — Untouched text: README, Scope and ownership, "Owned here." (lines 3428–3430): PELModuliPartII no longer asks AdelicAlgebraicGroups for 3.1–3.2

The sentence says that 3.1–3.2 are what "SelmerIwasawaCohomologyPartII and PELModuliPartII ask of AdelicAlgebraicGroups". PELModuliPartII on `main` cites HermitianFormsAndLattices §3.2 directly in its §8.3 (route and *Needs:* line) and §§3.1–3.2 in its §9 route, and has a supplier contract with this roadmap; it declares no gap for them. Only SelmerIwasawaCohomologyPartII still addresses `gap:hermitian-local-global` to AdelicAlgebraicGroups. For a separate pull request: "that SelmerIwasawaCohomologyPartII asks of AdelicAlgebraicGroups and PELModuliPartII takes from 3.1–3.2".

## Previous findings

- Previous C01 (the description said three gaps close through this roadmap, the consumer closed two): repaired. The consumer's §3.8 route now reads "HermitianFormsAndLattices §4.2(a) gives M an orthonormal basis m_2,…,m_n", its *Needs:* line lists §§4.1, 4.2 and no transitivity gap, and none of the three gap slugs occurs in any README at this head. This README's entry needs no addition: it already names 4.2(a) and the orthonormal basis, which is all the derivation uses.
- Previous C02 (the description omits this README from the conflicts with #3027): not repaired; it is C01 above.
- Previous C03 (untouched text on PELModuliPartII): untouched, as it should be in this pull request; it is C02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Downstream entry, 2.1(a) clause (changed) | `ℚ_3(i)/ℚ_3`; `ℚ_2(i)/ℚ_2`; dimension 1 | `ℚ_3`: `1²+1² ≡ −1 mod 3`, so `⟨1⟩ ≅ ⟨−1⟩`; `val 3` odd, `⟨1⟩ ≇ ⟨3⟩`. `ℚ_2(i)`: `5 = N(1+2i)`; `a²+b² ∈ {1,2} mod 4` with a unit, so `3` no norm | agrees with 2.1(a) | none |
| 2.1(b) clause, "both classes occurring" (changed) | `ℚ_2(i)`, `n = 1, 2`; `n = 0`; split `F × F` | `⟨1⟩, ⟨3⟩`; `⟨1,1⟩, ⟨1,3⟩`: two classes each. `n = 0`: one form, excluded by `n ≥ 1`. `F × F`: norm onto, one class, excluded by "field extension" | agrees | none |
| 4.1(a), (b) with 4.2(a): diagonal `ϖ^λ`, unique (changed) | `ℚ_3(i)`, Gram `[[2,1],[1,2]]` | `det = 3`; split `e₁` (length 2), complement length `3/2`; units are norms: `⟨1, 3⟩`, `λ = (0,1)`, `0+1 = val det` | agrees | none |
| 4.2(a): unimodular lattice has an orthonormal basis at an unramified place (changed) | `ℚ_2(ζ₃)`, hyperbolic plane; control `ℚ_2(i)` | `x = e − ζ₃f`: `h(x,x) = −Tr ζ₃ = 1`; complement `⟨−1⟩ ≅ ⟨1⟩`. `ℚ_2(i)`: `Tr O_E = 2ℤ_2`, lengths in `2ℤ_2`, no unit vector | agrees; "unramified" needed and stated | none |
| Scope: "2.1(a), (b) … takes from this roadmap" (changed) | consumer at this head | contract consumes §2.1(a), (b), §4.1(a), (b), §4.2(a); §2.1 in its 0.5, 1.1, 2.1, 3.1 *Needs:* lines; no gap slug left | agrees | none |
| Unit-vector transitivity from 4.2(a) (description; consumer §3.8) | `n = 1`; `n ≥ 2` | `n = 1`: `w` a unit of norm 1, multiplication by `w` is unitary. `n ≥ 2`: `det Λ = h(w,w)·det M`, `M` unimodular, orthonormal by 4.2(a) | description now agrees | none |
| 2.1 locators (cited by the change) | Kirschmer Thm 3.2.3, Cor 3.2.4 | Thm 3.2.3, printed p. 29 (Kirschmer line 995): type fixed by `m` and `d mod N(E^×)`; Cor 3.2.4, p. 30 (line 1009): isotropic iff `m ≥ 3`, or `m = 2` and `−d` a norm | agrees | none |
| 4.1 locators (cited by the change) | Kirschmer Thm 3.3.3; Prop 3.3.5 (3), (5) | Thm 3.3.3, p. 32 (line 1093): existence, same type; Prop 3.3.5 (3), (5), p. 32 (lines 1132–1136) | agrees | none |
| Headline: Landherr (3.1), unchanged | `ℚ(i)/ℚ`, `n = 1`: `(1)` against `(3)`, `(2)`, `(−1)`; `n = 0` | `(3)`: differs at `v = 3` and globally; `(2) = N(1+i)`: same both sides; `(−1)`: differs at `∞` and globally; `n = 0`: both true | agrees | none |

- Source locators checked against the text: 4 (Kirschmer Theorem 3.2.3, p. 29; Corollary 3.2.4, p. 30; Theorem 3.3.3, p. 32; Proposition 3.3.5, p. 32). No target of the seeded sample falls in the changed or affected passages.
- Library declarations: none opened anew; the change touches no Lean file and no library claim.
- Cross-roadmap citations resolved at this head: every mention of this roadmap in EndoscopicTransferAndUnitaryTraceComparisonPartII (§§2.1, 4.1, 4.2 only) and its contract; PELModuliPartII §§8.3, 9 on `main` (C02); SelmerIwasawaCohomologyPartII's contract with AdelicAlgebraicGroups; this README at #3027's head (C01).
- Record comparison with the merge base: no layer, heading or item removed, retitled or added; the diff touches only Downstream consumers and Scope and ownership.
- Changes outside the folder: all in folders that are the pull request's own; none elsewhere.
- Automatic checks: every check passed. Dependency check: `depcheck: 48 roadmaps, 183 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier: EndoscopicTransferAndUnitaryTraceComparisonPartII is named as a consumer only.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 65 and 112), nothing else. The file is unchanged, so the signatures and the one-tactic probe stand as before; the headline theorems are unchanged (Landherr's theorem stated, the others named in the module docstring).

Overlap check: read OrbitMeasuresOnAdelicGroups, GeometryOfNumbersAndQuadraticArithmetic (at this head and at #3027's head), ThetaLiftsForDefiniteUnitaryGroups. The objects the change touches (the local classification 2.1 in every residue characteristic; unramified Jordan splittings and unimodular lattices 4.1, 4.2) are owned here. GeometryOfNumbersAndQuadraticArithmetic §2.9 at this head is for odd residue characteristic and does not state them; at #3027's head its §2.9.4a states the classification in characteristic zero and #3027 makes 2.1(a) this roadmap's form of it (C01). OrbitMeasuresOnAdelicGroups and ThetaLiftsForDefiniteUnitaryGroups state neither and cite this roadmap.

Source independence: changed passages only; 2 changed passages compared with 2 sources (Kirschmer Theorems 3.2.3, 3.3.3, Corollary 3.2.4, Proposition 3.3.5; the consumer's contract text), no wording shared beyond standard terms; largest share Kirschmer; contents not compared, since the change adds, removes or reorders no layer.

Research link: Layers 2, 4 and 6 are the local classification, Jordan splittings and masses of Hermitian lattices (Landherr 1936; Jacobson 1940; Kirschmer 2016), used by the family's theta lifts on definite unitary groups and by the unitary fundamental lemma of EndoscopicTransferAndUnitaryTraceComparisonPartII; rests on the README's overview and references and the consumer's contract.

## Not verifiable

- Leslie25 (3.7), p. 26, Xiao18 §2.2, p. 5, and BP21 §2, Lemma 1, which the consumer's contract names for its use of 2.1, 4.1 and 4.2: not opened; they are the consumer's sources, not this roadmap's.

## Source issues

- **Misprint** in Kirschmer at Proposition 3.3.5 (3), printed p. 32: the source says the last diagonal entry is `det(L)` times a power of `p` with exponent `i(1−r)/2`, `r` undefined there; it should be `i(1−m)/2`, `m` the rank, as in item (1); affects nothing.

## For the human reviewers

- none

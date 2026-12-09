# Review of HermitianFormsAndLattices (pull request #4811 at 2defaf5)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `7d85c93`. The two rewritten passages (the Downstream consumers entry for EndoscopicTransferAndUnitaryTraceComparisonPartII and the matching clause of Scope and ownership) were checked against 2.1, 4.1 and 4.2 and their Kirschmer locators, and against the consumer's citations at this head. Both are correct. No finding. The review makes three small corrections and no format notes, none blocking: two concern the description (it says the consumer closes three gaps here, but it closes two, and it does not list this README among the conflicts with #3027), and one concerns untouched text and belongs in a separate pull request. Nothing is left for a human to decide.

## C01 — The description says EndoscopicTransferAndUnitaryTraceComparisonPartII closes three gaps through this roadmap; at this head it closes two

A reader of the description's paragraph on new dependencies ("closing the three gaps it had addressed to GeometryOfNumbersAndQuadraticArithmetic … the transitivity of the unitary group of `O_E^n` on its vectors of norm one, which its §3.8 derives from §4.2(a)") would expect 4.2(a) to be cited for that transitivity, and this README's Downstream consumers entry to say so. At this head the consumer's §3.8 still lists `gap:unramified-unit-vector-transitivity` in its *Needs:* line and route (its lines 566 and 568) and in the Layer 3 Dependencies (line 582). Its contract still asks GeometryOfNumbersAndQuadraticArithmetic for that statement (line 888). Its contract with this roadmap consumes only §2.1(a), (b), §4.1(a), (b) and §4.2(a). The derivation is available but not made: a norm-one `w` splits off, `Λ_n = O_E w ⊥ (Λ_n ∩ w^⊥)`, and the complement is unimodular, so 4.2(a) gives it an orthonormal basis. There are two ways to repair this. One is to say in the description that two of the three gaps close (the local classification and the unramified lattice orbits) and that the transitivity gap stays declared. The other is to make the consumer's §3.8 derive the transitivity from 4.2(a), and then add the transitivity to this README's entry.

## C02 — The description does not list this README among the conflicts with #3027, though both rewrite the same sentence of Scope and ownership

At #3027's head, the last sentence of "Owned here." still reads "2.1(a) is the local classification that EndoscopicTransferAndUnitaryTraceComparisonPartII asks of GeometryOfNumbersAndQuadraticArithmetic". It then adds a clause naming GeometryOfNumbersAndQuadraticArithmetic §2.9.4a (in characteristic zero) and §§2a.1, 2a.2. This pull request rewrites the same lines (README lines 3426–3427). The description names #3027's conflicts in GeometryOfNumbersAndQuadraticArithmetic and AnalyticNumberTheoryPartI only. Whoever rebases needs to know that the merged sentence must keep this pull request's attribution, since the consumer now takes 2.1(a), (b) from here, together with #3027's clause on §2.9.4a. Adding HermitianFormsAndLattices to the description's list of conflicts with #3027, with that reconciliation, would be enough.

## C03 — Untouched text: README, Scope and ownership, "Owned here." (lines 3428–3430): PELModuliPartII no longer asks AdelicAlgebraicGroups for 3.1–3.2

The sentence says that 3.1–3.2 are what "SelmerIwasawaCohomologyPartII and PELModuliPartII ask of AdelicAlgebraicGroups". PELModuliPartII on `main` cites HermitianFormsAndLattices §3.2 directly in its §8.3 (*Needs:* line and route) and declares no gap for it. Only SelmerIwasawaCohomologyPartII still addresses `gap:hermitian-local-global` to AdelicAlgebraicGroups. For a separate pull request: "that SelmerIwasawaCohomologyPartII asks of AdelicAlgebraicGroups and PELModuliPartII §8.3 takes from 3.2".

## Previous findings

- The previous review read another pull request's revision of this README (#3027). It had no finding and no small correction. Its one format note (the clause on the anisotropic case of 6.5 "as an identity of measures") and its question about the description concern text that exists only at #3027's head. Neither applies at this head, whose 6.5 is `main`'s.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Downstream entry, 2.1(a) clause (changed) | `ℚ_3(i)/ℚ_3` inert; `ℚ_2(i)/ℚ_2` dyadic ramified; dimension 1 | `ℚ_3`: `a²+b² = −1` solvable (`1+1 ≡ −1 mod 3`), `⟨1⟩ ≅ ⟨−1⟩`; `val 3` odd, `⟨1⟩ ≇ ⟨3⟩`. `ℚ_2(i)`: `5 = N(1+2i)`; `3` not a norm (`≢ a²+b² mod 4`) | agrees with 2.1(a) | none |
| 2.1(b) clause (changed) | `ℚ_2(i)/ℚ_2`, `n = 1, 2`; split `F × F` | `⟨1⟩, ⟨3⟩` and `⟨1,1⟩, ⟨1,3⟩` give both classes; over `F × F` norms are onto (one class), excluded by "field extension" in 2.1 | agrees | none |
| 4.1(a), (b) with 4.2(a): diagonal `ϖ^λ`, unique (changed) | `ℚ_3(i)`, Gram `[[2,1],[1,2]]` | split off `e₁` (`h = 2`); `h(e₂ − e₁/2) = 3/2`; units are norms, so `⟨1, 3⟩`, `λ = (0,1)`; `val det = 1 = 0+1`; type `{(1,0),(1,1)}` | agrees | none |
| 4.2(a), orthonormal basis, dyadic unramified (changed entry) | `ℚ_2(√−3)`, hyperbolic plane; control `ℚ_2(i)` | `x = e − ζ₃f`: `h(x,x) = −(ζ₃+ζ₃²) = 1`; complement `⟨−1⟩ ≅ ⟨1⟩`. `ℚ_2(i)`: `h(x,x) ∈ Tr O_E = 2ℤ_2`, no unit vector | agrees; "unramified" needed | none |
| Scope: "2.1(a), (b) … takes from this roadmap" (changed) | consumer at this head | §2.1 in its 0.5, 1.1, 2.1, 3.1 *Needs:* lines and three Dependencies paragraphs; contract consumes §2.1(a), (b), §4.1(a), (b), §4.2(a) | agrees | none |
| Unit-vector transitivity from 4.2(a) (description) | `n = 1`; `n ≥ 2` | `n = 1`: multiply by `w̄`; `n ≥ 2`: `Λ_n = O_E w ⊥ (Λ_n ∩ w^⊥)`, complement orthonormal by 4.2(a). Consumer still declares the gap | description overstates | C01 |
| 4.1 locators (seeded) | Kirschmer Thm 3.3.3; Prop 3.3.5 (3), (5) | Thm 3.3.3, p. 32 (Kirschmer line 1093): existence, same Jordan type; Prop 3.3.5 (3), (5), p. 32 (lines 1132–1136), proof p. 33 | agrees | none |
| 2.1 locators (cited by the change) | Kirschmer Thm 3.2.3, Cor 3.2.4 | Thm 3.2.3, p. 29 (line 995): type fixed by `m` and `d mod N(E^×)`; Cor 3.2.4, p. 30 (line 1009): isotropic iff `m ≥ 3` or `m = 2`, `−d` a norm | agrees (characteristic zero, as stated) | none |
| Headline: Landherr, `hermitian_congr_iff_forall_place` (unchanged) | `n = 0`; `ℚ(i)/ℚ`, `n = 1`, `H = (1)` against `(3)`, `(2)`, `(−1)` | `n = 0`: both sides true; `(3)`: fails at `v = 3` and globally; `(2) = N(1+i)`: both hold; `(−1)`: fails at `∞` and globally | agrees | none |

- Source locators checked against the text: 4 (Kirschmer Theorem 3.2.3, p. 29; Corollary 3.2.4, p. 30; Theorem 3.3.3, p. 32; Proposition 3.3.5, pp. 32–33).
- Library declarations: none opened anew; `Suggested.lean` is unchanged by the pull request.
- Cross-roadmap citations resolved at this head: every mention of this roadmap in EndoscopicTransferAndUnitaryTraceComparisonPartII (17 lines, all §§2.1, 4.1, 4.2); PELModuliPartII §8.3 (C03); SelmerIwasawaCohomologyPartII contract with AdelicAlgebraicGroups.
- Record comparison: no layer, heading or item removed, retitled or added; the diff touches only Downstream consumers and Scope and ownership.
- Changes outside the folder: all in folders that are the pull request's own; none elsewhere.
- Automatic checks: every check passed. Dependency check: `depcheck: 48 roadmaps, 183 edges, 0 problem(s)`. No cycle through the new consumer: of the roadmaps citing EndoscopicTransferAndUnitaryTraceComparisonPartII (LocalFactorsOfTwistsAndTypes, GrossZagierAndArithmeticHeightsPartII), neither is a supplier of this roadmap or of its family suppliers.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 65 and 112), nothing else.
- Headline theorems: unchanged; Landherr's theorem (3.1, 3.2) is stated, and the others are named in the module docstring with the carriers they lack.

Overlap check: read OrbitMeasuresOnAdelicGroups, GeometryOfNumbersAndQuadraticArithmetic (at this head and at #3027's head), ThetaLiftsForDefiniteUnitaryGroups. The objects the change touches (the local classification 2.1 in every residue characteristic, unramified Jordan splittings and unimodular lattices 4.1, 4.2) are owned here only. GeometryOfNumbersAndQuadraticArithmetic §2.9 at this head states signed Witt groups for odd residue characteristic, not this classification. At #3027's head its §2.9.4a states the classification in characteristic zero, and #3027 itself makes 2.1(a) this roadmap's form of it (C02). The other two state neither.

Source independence: changed passages only; the 2 changed passages were compared with 2 sources (Kirschmer Theorem 3.2.3, Corollary 3.2.4, Theorem 3.3.3, Proposition 3.3.5; the consumer's contract text); no wording shared beyond standard terms; largest share Kirschmer, 25 bracketed citations; contents not compared, because the change adds, removes or reorders no layer.

Research link: Layers 2, 4 and 6 are the local classification, Jordan splittings and masses of Hermitian lattices (Landherr 1936; Jacobson 1940; Shimura 1964; Gan–Yu 2000; Kirschmer 2016). These are used by the family's theta lifts on definite unitary groups and by the unitary fundamental lemma of EndoscopicTransferAndUnitaryTraceComparisonPartII (Leslie, Xiao). This rests on the README's overview and references and the consumer's contract.

## Not verifiable

- Leslie25 (3.7), p. 26, and Xiao18 §2.2, p. 5, which the consumer's contract names for its use of 4.1, 4.2 and 2.1: not opened. They are the consumer's sources, not this roadmap's.

## Source issues

- **Misprint** in Kirschmer at Proposition 3.3.5 (3), printed p. 32: the source says the last diagonal entry is `det(L)` times a power of `p` with exponent `i(1−r)/2`, `r` undefined there; it should be `i(1−m)/2`, `m` the rank, as in item (1); affects nothing.

## For the human reviewers

- none

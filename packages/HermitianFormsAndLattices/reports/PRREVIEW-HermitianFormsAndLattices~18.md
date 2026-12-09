# Review of HermitianFormsAndLattices (pull request #4811 at a1addea)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `ac43bb3`: five occurrences of Mathlib's `Submodule.IsLattice` became `Submodule.IsFullLattice`, which the branch took over from `main` with the new library pins. The rename is correct at the pinned Mathlib: `IsLattice` no longer asks a lattice to span, and the README's "finitely generated, spanning `V`" is `IsFullLattice`; 4.0(a) needs the spanning condition. No finding. Two small corrections carried from the previous review and no format notes, none blocking; nothing is left for a human to decide.

## C01 — The description does not list this README among the conflicts with #3027, though both rewrite the same two passages

Whoever rebases needs to know how to merge them. At #3027's head the Downstream consumers entry still reads "EndoscopicTransferAndUnitaryTraceComparisonPartII names two statements proved here as gaps", and the last sentence of "Owned here." still reads "EndoscopicTransferAndUnitaryTraceComparisonPartII asks of GeometryOfNumbersAndQuadraticArithmetic", followed by a clause that #3027 adds. This pull request rewrites both passages (README lines 3389–3392 and 3426–3427). The description names #3027's conflicts in AnalyticNumberTheoryPartI and DiophantineApproximationAndTranscendence and others, not this one. One sentence would do: HermitianFormsAndLattices also conflicts with #3027 in these two passages; the merged text keeps this pull request's wording (the consumer takes 2.1(a), (b), 4.1(a), (b) and 4.2(a) from here and declares no gap for them) together with #3027's added clause on GeometryOfNumbersAndQuadraticArithmetic.

## C02 — Untouched text: README, Scope and ownership, "Owned here." (lines 3428–3430): PELModuliPartII no longer asks AdelicAlgebraicGroups for 3.1–3.2

The sentence says that 3.1–3.2 are what "SelmerIwasawaCohomologyPartII and PELModuliPartII ask of AdelicAlgebraicGroups". PELModuliPartII on `main` cites HermitianFormsAndLattices §3.2 directly in its §8.3 (route and *Needs:* line) and §§3.1–3.2 in its §9 route and *Needs:* line; it declares no gap for them. Only SelmerIwasawaCohomologyPartII still addresses `gap:hermitian-local-global` to AdelicAlgebraicGroups. For a separate pull request: "that SelmerIwasawaCohomologyPartII asks of AdelicAlgebraicGroups and PELModuliPartII takes from 3.1–3.2".

## Previous findings

The previous review had no finding; its two small corrections:

- Previous C01 — not repaired: the description still names no conflict with #3027 in this README; it is C01 above.
- Previous C02 — not repaired (untouched text, for a separate pull request): "SelmerIwasawaCohomologyPartII and PELModuliPartII ask of AdelicAlgebraicGroups" still stands at lines 3428–3430; it is C02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions, "Lattices" (changed): `Submodule.IsFullLattice E L` is "finitely generated, spanning `V`" | Mathlib at the pin; `0 ⊂ ℚ` over `ℤ`; `𝓞 E ⊂ E` | `IsFullLattice` extends `IsLattice` (fields `fg`, `linearIndepOn`) by `span_eq_top`. `0`: `IsLattice ℚ` holds, `IsFullLattice ℚ` fails (span `⊥ ≠ ⊤`); both elaborated | agrees; the old name no longer implied spanning | none |
| 4.0(a) `(L^∨)^∨ = L`, `L^∨` a lattice (cites the changed carrier) | `ℚ(i)²`, `h = ⟨1,1⟩`: `L = ℤ[i]²`; `L = ℤ[i]e₁` (not spanning); `L = 0` | `ℤ[i]²`: `L^∨ = L`, bidual `L`. `ℤ[i]e₁`: `L^∨ = ℤ[i]e₁ ⊕ ℚ(i)e₂`, not finitely generated. `0`: `L^∨ = V` | true with `IsFullLattice`, false for a bare `IsLattice` | none |
| 4.0 *Needs:* line and Mathlib contract (changed) | names at the pin | `Submodule.IsFullLattice` in `Mathlib/Algebra/Module/Lattice/Full.lean`; signature `(A) … (M : Submodule R V) : Prop`, so `IsFullLattice E L` is well-formed for `L : Submodule (𝓞 E) V` | agrees | none |
| `Suggested.lean` module docstring: "Mathlib has `NumberField.dedekindZeta` … and `Submodule.IsFullLattice`; Tau Ceti has …" (changed) | `#check`; Tau Ceti at the pin | `NumberField.dedekindZeta : (K) → … → ℂ → ℂ`; `TauCeti.IntegralLattice.SameGenus`, `TauCeti.IntegralLattice.mass`, `Matrix.localDensity` (over `ℤ_[p]`) all declared | agrees | none |

The rows for the untouched statements stand as in the previous review, of `ac43bb3`.

- Source locators checked against the text: none anew; the change cites no source and no target of the seeded sample falls in the changed passages (4.0, Conventions, the Mathlib contract, the module docstring).
- Library declarations opened at the pin: `Submodule.IsFullLattice` (`Mathlib/Algebra/Module/Lattice/Full.lean`), `Submodule.IsLattice` and `Submodule.IsLattice.of_fg` (`Mathlib/Algebra/Module/Lattice/Basic.lean`); by `#check`: `NumberField.dedekindZeta`, `Submodule.exists_smith_normal_form_of_le`, `traceForm_nondegenerate`, `Module.length`, `NumberField.IsCMField`, `Algebra.IsQuadraticExtension`, `IsDedekindDomain.HeightOneSpectrum`; in Tau Ceti: `TauCeti.IntegralLattice.SameGenus`, `TauCeti.IntegralLattice.mass`, `Matrix.localDensity`.
- No occurrence of the bare `Submodule.IsLattice` is left in the README or `Suggested.lean` (5 occurrences of `Submodule.IsFullLattice`).
- Cross-roadmap citations resolved: PELModuliPartII §§8.3, 9 and SelmerIwasawaCohomologyPartII's contract on `main` (C02); this README at #3027's head (C01), where the same rename is already made.
- Record comparison with the merge base: the folder differs from `main` only in the 12 README lines of the previous review; this round's 10 lines are `main`'s own text. No layer, heading, item or Lean declaration removed, retitled or added.
- Changes outside the folder: one file under `.github` differs from the head read before, through the merge of `main` only; against the base the pull request does not change it.
- Automatic checks: every check passed. Dependency check: `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the new pins: two `sorry` warnings (lines 65 and 112), nothing else. No statement changed, so the signatures, the one-tactic probe and the headline list stand (Landherr's theorem stated; the others named in the module docstring).

Overlap check: read OrbitMeasuresOnAdelicGroups, GeometryOfNumbersAndQuadraticArithmetic (at this head and at #3027's head), ThetaLiftsForDefiniteUnitaryGroups; nothing shared is touched by the change. The lattice carrier is Mathlib's; the objects of 4.0 are owned here, as in the previous review.

Source independence: changed passages only; 5 changed lines compared, all a library identifier, with no source wording involved; largest share Kirschmer; contents not compared, since the change adds, removes or reorders no layer.

Research link: Layers 2, 4 and 6 are the local classification, Jordan splittings and masses of Hermitian lattices (Landherr 1936; Jacobson 1940; Kirschmer 2016), used by the family's theta lifts on definite unitary groups and by the unitary fundamental lemma of EndoscopicTransferAndUnitaryTraceComparisonPartII; rests on the README's overview and references and the consumer's contract.

## Not verifiable

- none in the changed passages.

## Source issues

- none

## For the human reviewers

- none

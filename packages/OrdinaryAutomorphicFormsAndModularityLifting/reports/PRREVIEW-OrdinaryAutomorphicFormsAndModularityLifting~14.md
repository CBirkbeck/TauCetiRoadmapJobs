# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #5162 at 1953052)

**Verdict:** accepted

**Summary.** An incremental re-review of the 47 lines changed since `bc4bcb9`, with the title and description read against this head. The one change to the roadmap's own text, the Downstream consumers sentence that now names Washington's distinct-prime class-group bound of §5.9, repairs the previous small correction and agrees with what GL2ModularityLifting cites on `main`; the remaining changed lines are the generated progress and status files as they stand on `main`. There is no finding and no small correction; three format notes in untouched text are carried from the previous review, none blocking, and nothing is left for a human to decide.

## N01 — Downstream consumers could say that §2.13 has a later reader

HilbertModularForms §6.7, at this head, takes the enumeration, count, admissibility and normalised constants of the `Γ₁(𝔫)` cusps from §2.13; the Downstream consumers section here does not mention that use.

## N02 — The Lean file's module docstring could name §2.15

It lists the Hilbert Eisenstein series of Layer 2 among the objects absent from the pins, which covers §2.14; the cuspidality criterion of §2.15 needs the form spaces `M_k(𝔫, E)`, also absent. One clause would say so.

## N03 — Untouched text: README, §6.15 (line 883) writes `geometricArtinMap` without its namespace

The pinned declaration is in the namespace `TauCeti.ClassFieldTheory`.

## Previous findings

The previous review (of `bc4bcb9`) had no finding. Its small correction and format notes:

- C01 — repaired: "the abelian preparation of §5.1a, Washington's distinct-prime class-group bound of §5.9, the conditional full-scope export of §5.8"; GL2ModularityLifting on `main` cites §§5.1a and 5.9 in §§10.8–10.9 and in its supplier contract.
- N01, N02, N03 — not repaired (untouched text): N01–N03 above.

## Verified sound

| Statement | Instance | Computed on each side | Result |
|---|---|---|---|
| Downstream consumers, the added clause, against §5.9 | heading and statement of §5.9 at this head | §5.9 is "The distinct-prime class-group bound in the abelian lifting route", citing Washington §1, Theorem, p. 87; the clause names the same result and section | ✓ |
| The added clause against its consumer | GL2ModularityLifting on `main` | needs lines of §§10.8, 10.9: "§§5.1a, 5.9"; contract: "Washington's distinct-prime class-group bound … (§5.9)"; the clause attributes §5.9 to that roadmap | ✓ |
| §5.9, injection of p-parts along a step of degree `ℓ ≠ p` | `ℓ = 2`, `p = 3`, class of order 3 | norm after extension is multiplication by 2; on `ℤ/3`: `1 ↦ 2`, `2 ↦ 1`, bijective, so orders are nondecreasing | ✓ |
| §5.9, hypothesis `ℓ ≠ p` (and the Lean `hpℓ : p ≠ ℓ`) | `K = ℚ(ζ₃₇)`, `ℓ = p = 37` | `λ = 1`, `μ = 0`: 37-part of the class number of `ℚ(ζ_{37^{n+1}})` is `37^{n+1}`, unbounded; so the bound fails without `ℓ ≠ p` | ✓ |
| §5.9, the `ℓ = 2` tower of its Check | `ℚ ⊂ ℚ(√−2) ⊂ ℚ(ζ₈)`, `p = 3` | degrees 1, 2, 4 `= 2ⁿ`; class numbers 1, 1, 1; 3-parts 1, 1, 1, bounded and constant | ✓ |

The rows for untouched statements stand as in the previous review, of `bc4bcb9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (changed sentence) | GL2ModularityLifting (as consumer of §§5.3, 5.1a, 5.9, 5.8, 5.10, 4.6a) | yes, on `main` | yes: its §§10.8–10.9 need §§5.1a and 5.9; its contract lists §§5.3, 5.8, 5.1a, 5.9 | a consumer, not a supplier; no needs line changed |

- The change since `bc4bcb9`: one README sentence (Downstream consumers); `PROGRESS.md` and `STATUS.md` are generated files and equal those of `main` at this head (the folder's diff against `main` is the README alone, 125 insertions and 7 deletions); `Suggested.lean` unchanged.
- The description against the head: three README files and no Lean file changed; three headings added here (2.13–2.15), none removed; the sentence "Its Downstream consumers paragraph adds Washington's distinct-prime class-group bound of §5.9 …" states the new change; pins `9a422c5` and `f98bd9c` equal the repository manifest. No sentence contradicted, no change left unstated.
- The record: six layers at the merge base and at the head, none removed or retitled.
- Cross-roadmap citations resolved: GL2ModularityLifting §§10.8, 10.9 and its contract for this roadmap; ClassicalSerreModularity §I.1 (Washington's theorem for the abelian fields its proof uses), all on `main`.
- Library declarations opened at the pin: `geometricArtinMap` (NumberTheory/ClassFieldTheory/Local/GeometricArtinMap); the Lean statement `cyclotomic_classGroup_primary_stabilizes` read against §5.9 (`p ≠ ℓ`, degrees `ℓⁿ`, bound and eventual constancy).
- Dependency check: `depcheck: 30 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: four `declaration uses sorry` warnings (lines 39, 50, 75, 105), no error. The change touches no declaration, so no signature or one-tactic probe was due.
- Seeded sample: of its targets only §5.9 is named by the changed passage; its text is unchanged and its locators (Washington §1, Theorem, p. 87; §§2–4, pp. 88–97) were read against the source in an earlier review. No source locator lies in the changed lines.
- Overlap check: read GL2ModularityLifting, ClassicalSerreModularity and PadicFamilies; Washington's bound in its general form is owned here (§5.9), ClassicalSerreModularity §I.1 proves only the instances its own proof uses, GL2ModularityLifting cites §5.9; nothing else shared with the changed passage.

Source independence: changed passages only; the one changed README sentence holds no passage taken from a source (a section number and the roadmap's own name for the result), so 0 passages were due for comparison; largest share in the sections this pull request adds: DK-CT, compared in an earlier review (12 passages, 3 sources, none shared). Arrangement not compared: the diff adds no layer.

Research link: Layers 4–5 are the commutative algebra and conditional lifting theorems of Skinner–Wiles (1999, 2001). The new §§2.13–2.15 are Dasgupta–Kakde's constant terms of Hilbert Eisenstein series at all cusps and ordinary cuspidality criterion (arXiv:2010.00650, 2020), used in their proof of the Brumer–Stark conjecture (arXiv:2010.00657). Rests on the README and DK-CT §5.

## Not verifiable

- The description's numerical tests of §2.14(d) over `ℚ` ("several hundred cases in weights 2 to 4"): not reproduced; the level-9 case at the cusp `1/3` was recomputed by hand in an earlier review.
- The description's counts from the umbrella generator (84 dependencies dropped, 29 components): not rerun; the dependency check of this roadmap shows no cycle.

## Source issues

- **Error** in DK-CT at Theorem 4.7, (45), p. 24: the source says the weight-`k ≥ 2` constant term is depleted only at the primes of `J_{a₁}`; it should be depleted also at primes dividing both conductors but not `cond(χψ⁻¹)`, as its Theorem 4.5(1) gives at `m = 1` (quadratic `χ = ψ` mod 3, `k = 2`, cusp `1/3`: `−i√3/9`, not `−i√3/8`); affects a stated result.
- **Misprint** in DK-CT at Definition 4.4, p. 17: the source says both `J_m` and `J^c_m` consist of the primes `q | m` with `[A]` in `C_0(q, n)`; it should be `[A]` not in `C_0(q, n)` for `J^c_m`, as the proof of Theorem 4.5(2) uses; affects nothing.

## For the human reviewers

- none

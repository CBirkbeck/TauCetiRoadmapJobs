# Review of ArithmeticGaloisRepresentations (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 53 lines changed in the folder since `34f1e05`. All of them lie in the generated `PROGRESS.md` and `STATUS.md`, which arrived by merging `main` and are identical to `main`'s copies; `README.md` and `Suggested.lean` are unchanged, and against the base the folder's change is the same as before. No finding and no small correction; one format note on untouched text, carried over and not blocking. Nothing is left for a human to decide.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 6167) lists only Ch. VII

§2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9, but the entry gives only "Ch. VII, §§7–8".

## Previous findings

- The previous review (at `34f1e05`) had no finding and no small correction. Its N01 is not repaired: the References entry still reads "J. Neukirch, *Algebraic Number Theory*, Grundlehren 322, Springer, 1999, Ch. VII, §§7–8."; it lies in untouched text and is repeated as N01.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §4.1 / `GaloisRep.isAbsolutelyIrreducible_of_isOddAt` (cited by the changed status text; statement unchanged) | `char k ≠ 2`: `ρ(c)² = 1`, `det = −1` give eigenvalues `1, −1`; any stable line over `k̄` is one of two `k`-rational eigenlines, contradicting irreducibility. | Holds |
| same, `char k = 2`, second disjunct `ρ(c) ≠ 1` | `S₃ = GL₂(F₂)`, `c = [[0,1],[1,0]]`: `(c−1)² = 0`, only fixed line `⟨e₁+e₂⟩`, not stable under the 3-cycle; irreducible over `F̄₂`. | Holds |
| same, negative control `ρ(c) = 1` | Cyclic image of order 3 in `GL₂(F₂)`: charpoly `X²+X+1` irreducible over `F₂`, roots `ω, ω²` in `F₄`, so it splits there; hypothesis `ρ c ≠ 1` excludes it. | Excluded as the README says |

The rows for the untouched statements stand as in the previous review, of `34f1e05`.

- What changed: `PROGRESS.md` (+9 lines, one dated report) and `STATUS.md` (44 lines), both generated blocks (`tauceti-progress`, `tauceti-status`, `tauceti-coverage`) and both byte-identical to `main`'s; `README.md` and `Suggested.lean` are identical to their state at `34f1e05`. Against the merge base the folder's change is still `README.md` and `Suggested.lean` only (37 insertions, 24 deletions): no layer, heading, item or declaration removed or retitled.
- The status text describes library work at a Tau Ceti commit later than the pin (the pinned Tau Ceti has no `NumberTheory/GaloisRepresentation/Odd.lean`), so no item of the README is proved at the pin by it and no `*In Tau Ceti:*` line is owed; the pins did not change since `34f1e05`.
- Seeded sample: none of the fifteen sampled targets (1.3, 1.6, 1.9, 1.11, 2.5, 3.3, 4.1, 5.1, 5.2, 5.10, 6.2, 6.4, 6.6, 7.7, 7.8) contains a changed passage; not re-verified. The change adds no source locator and no cross-roadmap citation, so the citation table has no row.
- Library declarations opened at the pins: 0 new (no changed passage of the README or the Lean file names one).
- Changes outside the folders the pull request owns: none.
- Pull request text: the title and the two sentences about this folder (the docstring sentence of `Suggested.lean`; the paragraph on ClassFieldTheory §7.1, the three §1.1 names and the SubspaceTheorem contract) agree with the folder's change against the base, which is unchanged.
- Dependency check: `depcheck: 33 roadmaps, 160 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean`: 20 `declaration uses sorry` warnings, nothing else. Automatic checks: all passed. The change touches no Lean statement, so no signature was re-compared and no one-tactic probe was run.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties; nothing shared (as in the previous review; the change touches no ownership). No open pull request drops an id this README cites, this pull request drops none, and the open pull requests that conflict with this one do so in other folders only.

Source independence: changed passages only; the changed passages are two generated files identical to `main`'s, compared with 0 sources (they add no locator and no roadmap prose), none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language (Frobenius polynomials, Weil–Deligne representations, conductors, image conditions) in which Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated; rests on the README's summary and its sources.

## Not verifiable

- That the conflicting open pull requests do not conflict inside this folder is taken from the computed overlap list, not from merging the heads by hand.
- The description was read as far as its quotation goes; the quotation is cut in places, and what lies beyond the cuts was not checked.
- The links of the generated status text point to library documentation at a commit later than the pin; they were not opened.

## Source issues

- none

## For the human reviewers

- none

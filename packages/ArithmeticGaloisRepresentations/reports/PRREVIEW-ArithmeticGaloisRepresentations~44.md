# Review of ArithmeticGaloisRepresentations (pull request #4811 at 34f1e05)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines of `README.md` changed since `fdb3467`, together with the pull request's title and description. The change restores, in the three hunks of §2.1, the text of `main`, which names the Tau Ceti declarations that realise the item; each name exists at the pins with hypotheses that cover the use, and the description agrees with the head. No finding and no small correction; one format note on untouched text, not blocking. Nothing is left for a human to decide.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 6167) lists only Ch. VII

§2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9 (lines 1175, 1202, 1227, 1319), but the entry gives only "Ch. VII, §§7–8".

## Previous findings

- The previous review (at `fdb3467`) had no finding. Its C01 is repaired: §2.1 reads again "(`AbsoluteValue.toValuation`, defined for every nonarchimedean real absolute value)" and "both statements are Tau Ceti's `NumberField.nonempty_setOf_liesOver_infinitePlace` and `NumberField.exists_smul_eq_of_liesOver_infinitePlace`"; against the merge base §2.1 has no difference left. Its N01 is not repaired; it lies in untouched text and is repeated as N01.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §2.1: a finite place is a valuation `L → ℝ≥0`, `AbsoluteValue.toValuation` | Pinned: `(hw : IsNonarchimedean w) : Valuation R ℝ≥0`, value `w x`. 2-adic on `ℚ`: `w(1+1) = 1/2 ≤ 1`. Real absolute value: `2 > 1`, no `hw`, excluded | Holds |
| §2.1: over an infinite place, existence is `NumberField.nonempty_setOf_liesOver_infinitePlace` | Pinned: `[Algebra.IsAlgebraic K F] (v : InfinitePlace K)`, the set of `w` with `w.LiesOver v.val` nonempty; no finiteness. `ℚ(2^(1/3))/ℚ`: two absolute values over `∞` (real, complex), nonempty | Holds |
| §2.1: conjugacy is `NumberField.exists_smul_eq_of_liesOver_infinitePlace` | Pinned: `[IsGalois K F]`, `∃ σ : F ≃ₐ[K] F, σ • w₁ = w₂`. `ℚ(√2)/ℚ`: two real places swapped by `√2 ↦ −√2`. `ℚ(2^(1/3))`: not Galois, trivial group, two places; excluded | Holds |
| §2.1 *Needs*: `AbsoluteValue.isNonarchimedean_iff_of_liesOver`, `NumberField.isInfinitePlace_iff_of_liesOver` | Both iff. `ℚ(i)` over 2: `w(2) = 1/2`, `v(2) = 1/2`, both nonarchimedean. Over `∞`: `w(2) = 2 = v(2)`, both infinite places | Both exist; hold |

The rows for the untouched statements stand as in the previous review, of `fdb3467`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.1 (*Needs* line, changed in its library names only) | SubspaceTheorem §§0.1 and 0.2 | yes, on `main`: "0.1 Absolute values above a place", "0.2 Conjugate absolute values" | yes | citation itself unchanged; this pull request does not change SubspaceTheorem |

- Seeded sample: none of the fifteen sampled targets (1.17, 2.4, 2.6, 3.3, 4.2, 4.4, 5.1, 5.5, 5.11, 6.3, 6.6, 6.7, 7.5, 7.7, 7.13) contains or depends on a changed passage; not re-verified. The changed passages add no source locator; the README flags none as unverified.
- Library declarations opened at the pins: 7, all Tau Ceti. `AbsoluteValue.toValuation` (`TauCeti/RingTheory/Valuation/AbsoluteValue.lean`), `NumberField.nonempty_setOf_liesOver_infinitePlace`, `NumberField.isInfinitePlace_iff_of_liesOver` (`TauCeti/NumberTheory/NumberField/PlacesOver/InfinitePlace/Basic.lean`), `NumberField.exists_smul_eq_of_liesOver_infinitePlace` (`TauCeti/NumberTheory/NumberField/PlacesOver/Galois.lean`), `AbsoluteValue.isNonarchimedean_iff_of_liesOver` (`TauCeti/Analysis/AbsoluteValue/Nonarchimedean.lean`), `NumberField.existsUnique_finitePlace_rpow_inv_eq_of_liesOver` (`TauCeti/NumberTheory/NumberField/PlacesOver/FinitePlace.lean`), `Valuation.toAbsoluteValue` (`TauCeti/RingTheory/Valuation/AbsoluteValue.lean`).
- Cross-roadmap citations resolved: 1 (SubspaceTheorem §§0.1–0.2, on `main`).
- Record: against the merge base no layer, heading, item or Lean declaration is removed or retitled; one heading is added (`### From TauCetiRoadmap.SubspaceTheorem`). The change touches no Lean statement, so no signature was re-compared and no one-tactic probe was run.
- Pull request text: the title, the sentence "One sentence of a module docstring in `ArithmeticGaloisRepresentations/Suggested.lean` replaces a gap token by the citation" and the paragraph "In ArithmeticGaloisRepresentations, besides the citations of ClassFieldTheory §7.1 …" agree with the folder's change against the base (the ClassFieldTheory §7.1 citations, the three §1.1 names, the SubspaceTheorem contract, one docstring sentence); the paragraph no longer speaks of changes to §2.1, and the head makes none. The two files changed outside the folder since `fdb3467` lie in folders the pull request owns, and the description states both changes.
- Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean`: 20 `declaration uses sorry` warnings, nothing else. Automatic checks: all passed.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties; nothing shared (as in the previous review; the change touches no ownership). No open pull request drops an id this README cites, this pull request drops none, and the open pull requests that conflict with this one do so in other folders only.

Source independence: changed passages only; 3 changed passages of §2.1 compared with the README at the merge base, with which they agree word for word, and with no source (they add no locator), none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language (Frobenius polynomials, Weil–Deligne representations, conductors, image conditions) in which Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated; rests on the README's summary and its sources.

## Not verifiable

- That the conflicting open pull requests do not conflict inside this folder is taken from the computed overlap list, not from merging the heads by hand.
- The description was read as far as its quotation goes; the quotation is cut inside the note on new dependencies between roadmaps, and what follows the cut was not checked.

## Source issues

- none

## For the human reviewers

- none

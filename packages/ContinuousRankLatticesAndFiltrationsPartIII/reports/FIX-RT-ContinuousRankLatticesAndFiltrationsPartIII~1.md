# FIX-RT-ContinuousRankLatticesAndFiltrationsPartIII~1

Both red-team passes (RT-ContinuousRankLatticesAndFiltrationsPartIII~1a and ~1b) accepted the package with no findings. They raised six small corrections and five format notes. Overlapping items are settled once below. Every item was checked against the sources and the pins. All were applied, two of them differently. None is disputed and none is marked not actionable.

## RT-ContinuousRankLatticesAndFiltrationsPartIII~1a/C01 (small correction) — applied

4.2, remark after (b). The attribution to ContinuousRankLatticesAndFiltrations §1.3(b) now covers every lattice of the section, not only continuous rank lattices. It opens "By 4.1 the lattices of this section are the real-valued lattices", includes the greatest lower bound of the dual form, and ends "(a) adds the convergence of the net".

## RT-ContinuousRankLatticesAndFiltrationsPartIII~1a/C02, RT-ContinuousRankLatticesAndFiltrationsPartIII~1b/N03 (small correction) — applied

2.2(d): "the defect … does not fall when a falls" → "under the hypothesis a ⊓ b ≤ c, replacing a by a smaller element can only enlarge the excess" of the triangle inequality. 1.1: "sorting two pairs …" → the ℓ^p distance "is not increased when each pair is replaced by its minimum and its maximum".

## RT-ContinuousRankLatticesAndFiltrationsPartIII~1a/C03, RT-ContinuousRankLatticesAndFiltrationsPartIII~1b/C03 (small correction) — applied

Conventions. Old: "Layers 5–7 take a continuous rank lattice with its complete-lattice structure …". New: "Layers 5 and 7 take … . Layer 6 takes continuous rank lattices with their bounded-lattice structure only." The docstring of `Suggested.lean` gains that sentence. The same pattern in Scope §1.3, "used in Layers 5–7", now reads "used in 4.3, 5.3 and 7.1".

## RT-ContinuousRankLatticesAndFiltrationsPartIII~1a/N01 (format note) — applied differently

Not on the Needs lines: putting 2.1 and 2.2 on the Needs line of 1.1 would make a CYCLE. Instead the Checks labels say it. 1.1: "The first and the last Check also use 2.2(e), and the last the pentagon of 2.1 …". 4.1: Check 2 uses 3.2. 5.2: Check 2 uses 2.2(f) and 3.1(a). 5.1 already says "by 4.2".

## RT-ContinuousRankLatticesAndFiltrationsPartIII~1a/N02 (format note) — applied

Supplier contracts. `SeparationQuotient` is moved to `Topology/Defs/Filter.lean`, its file at the pin (line 249). `SeparationQuotient.lift` stays under `Topology/Inseparable.lean`. Added `Besicovitch.instHasBesicovitchCovering` (`MeasureTheory/Covering/BesicovitchVectorSpace.lean`). Added `cauchySeq_tendsto_of_complete` (`Topology/UniformSpace/Cauchy.lean`, any preorder as index), now named in the route and the Needs line of 4.2.

## RT-ContinuousRankLatticesAndFiltrationsPartIII~1b/C01 (small correction) — applied

The reviewer is right: adding a constant leaves (i)–(iv) unchanged. 5.3(b) in Lean is now `… ∧ ∃ _ : BoundedOrder S, IsContinuousRankLattice (fun x : S => val x - val (sInf S))`. It is renamed `IsContinuousRankLattice.isContinuousRankLattice_of_isClosed`, in the README and the docstrings. For S = {ℓ₁}, the form without the constant is false.

## RT-ContinuousRankLatticesAndFiltrationsPartIII~1b/C02 (small correction) — applied

3.1, locator paragraph. Old: "Loc10, Lemma 4, part 2, states it for distributive lattices". New: "states it for isotone valuations on distributive lattices". Verified: Loc10 Lemma 4 opens "Let v be an isotone valuation on the distributive lattice L" (Loc10 line 141).

## RT-ContinuousRankLatticesAndFiltrationsPartIII~1b/N01 (format note) — applied

The Conventions bullet "Sorting inequality" gains the defining clause "Such a lattice is a sorting lattice of exponent p." The title of Layer 1 and the section comment of the Lean file keep their words. The layer title now uses a defined term.

## RT-ContinuousRankLatticesAndFiltrationsPartIII~1b/N02 (format note) — applied differently

The suggested clause "no legal copy … was read" is process narrative, which the README must not contain. Loc10 attributes to Birkhoff only the pseudometric and "metric iff positive" (Loc10 lines 137–146), not the quotient or completeness. 3.3 and 4.1 now read "The formulation [of the equivalence] is this roadmap's; no source cited here states it."

## Evidence

- **RT-ContinuousRankLatticesAndFiltrationsPartIII~1a/C01.** ContinuousRankLatticesAndFiltrations §1.3(b), at the head of its open pull request, opens with "In a real-valued lattice". It covers nonempty directed sets with val bounded above, and dually codirected sets. The range of an increasing net on a nonempty directed index is such a set. The route of 4.2 is unchanged and gains no need.
- **RT-ContinuousRankLatticesAndFiltrationsPartIII~1a/N01.** A script compared the section ids in each section's Checks with its Needs line. Its extra hits are 1.1 (2.1, 2.2), 2.1 (3.1, a "compare" pointer only), 3.2 and 3.3 (2.1, reached through 3.1 and 2.2), 4.1 (3.2) and 5.2 (2.2, 3.1). Only the uses a reader cannot reach through the Needs lines are marked.
- **RT-ContinuousRankLatticesAndFiltrationsPartIII~1b/C01.** With `pp.explicit`, the elaborated type shows the bound `BoundedOrder S` used as the instance: `@IsContinuousRankLattice ↥S (Sublattice.instLatticeCoe …) x (fun x => …)`. No global instance is picked up. Any `BoundedOrder` on S has ⊥ = sInf S, because sInf S ∈ S. So the existential pins the normalisation. No other roadmap or package cites the old name (`roadmaps grep`: no match).

## Checks

- **Elaboration.** `lake env lean packages/ContinuousRankLatticesAndFiltrationsPartIII/Suggested.lean`, run from the content checkout: 12 warnings "declaration uses `sorry`" (the 12 theorems), no error. No `TauCeti.*` module needed building.
- **Signatures.** One scratch file held `#check @name` for all 20 declarations, plus a `pp.explicit` check of the 5.3 statement; it elaborated with no error. I compared every type with its README statement. Only the 5.3 declaration changed: its third conjunct and its name, as above. Every binder is in the declaration's own signature (the file has no `variable`).
- **Dependency check:** `depcheck: 52 roadmaps, 179 edges, 0 problem(s)` (no UPWARD, no CYCLE).
- **Sections check:** `sections: 0 finding(s) against ea346210a7c7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Full gate**, on a scratch copy of the folder: `gate ContinuousRankLatticesAndFiltrationsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`. That copy has no section-check script, so the gate skipped its section check; the separate sections check above covers it.
- **Resolver** (`roadmaps resolve` on the README): no cross-roadmap citation and no Lean name found nowhere.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousRankLatticesAndFiltrations §1.1 | yes, at its open head | yes: conditions (i)–(iv), continuous rank lattices | text unchanged |
| Conventions | ContinuousRankLatticesAndFiltrations §1.3(d) | yes | yes: the complete-lattice structure with the given order, ⊔, ⊓, ⊥, ⊤ | text unchanged |
| 4.1 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes: §1.3(c), completeness of rd for a real-valued lattice | only the Checks label changed |
| 4.2 (remark) | ContinuousRankLatticesAndFiltrations §1.3(b) | yes | yes: in every real-valued lattice, a nonempty directed set with val bounded above has a least upper bound, and dually | a comparison, not a need |
| 5.3 | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes: §1.3(d), and §1.3(e) as the interval case | needs unchanged |
| Scope | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes: part (d) is used in 4.3, 5.3 and 7.1, as the contracts say | |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.3(b) Lean, ∃ `BoundedOrder S` and `IsContinuousRankLattice (val − val(sInf S))` | S = {ℓ₁} in the subspaces of K²; S = L; S = (1/3, 2/3] in [0, 1]; S = ∅ | {ℓ₁}: value at ⊥_S is 1 − 1 = 0, and 1 ≠ 0 without the constant; S = L: val − val(⊥) = val; (1/3, 2/3]: sInf = 1/3 ∉ S, so the first conjunct fails (closedness needed); ∅: sInf ∅ = ⊤ ∉ S (hne needed) | true as typed; the constant is now tested | restated, renamed |
| 5.3(b) Lean, uniqueness of the order | any `BoundedOrder` on S with sInf S ∈ S | ⊥_S ≤ sInf S as sInf S ∈ S; sInf S ≤ ⊥_S as ⊥_S ∈ S | ⊥_S = sInf S, so ∃ is not weaker than "for the order with these elements" | none |
| 2.2(d) remark | (a, b, c, a′) = (K², ℓ₂, K², 0); (K², ℓ₂, ℓ₁, ℓ₁) | excess 0 → 2; excess 2 → 0 with a ⊓ b = ℓ₂ ≰ ℓ₁ | the remark holds under its hypothesis and fails without it | reworded |
| 1.1 remark on ℝ | (x, x′, y, y′) = (0, 2, 1, 1) | before 2^p + 0; after 1 + 1 = 2 | not increased for p ≥ 1, increased for p < 1, as the text says | reworded |
| 3.1 locator | Loc10 Lemma 4 | hypothesis "isotone valuation on the distributive lattice L" | matches the new wording | reworded |
| 4.2 remark | range of an increasing net; ℕ with val(n) = n | range nonempty and directed, val ≤ C, so §1.3(b) applies; ℕ: val unbounded, so neither (a) nor §1.3(b) applies | consistent with 4.2(a) and its Checks | reworded |
| Conventions, Layer 6 | `IsValPreserving`, `existsUnique_isValPreserving_extension` | binders `[Lattice L] [BoundedOrder L]`, no `CompleteLattice` | matches the new sentence | edited |
| Scope §1.3(d) uses | 4.3 (⨆ of a family), 5.3 (sInf, sSup), 7.1 (meet of admissible elements); 5.1 and 5.2 take a generic complete lattice | three users | matches the contracts | edited |
| 1.1 / 4.1 / 5.2 Checks labels | each Check reread | 1.1: Check 1 cites 2.2(e), Check 3 the pentagon of 2.1 and 2.2(e), Check 2 nothing; 4.1: Check 2 cites 3.2; 5.2: Check 2 cites 2.2(f) and 3.1(a) | labels accurate | added |
| Contract names | `SeparationQuotient` (Topology/Defs/Filter.lean:249); `Besicovitch.instHasBesicovitchCovering` (BesicovitchVectorSpace.lean:500, `[NormedSpace ℝ E] [FiniteDimensional ℝ E]`); `cauchySeq_tendsto_of_complete` (Topology/UniformSpace/Cauchy.lean:430, `[Preorder β]`) | opened at the pin | all exist with these hypotheses | added |

## For the maintainer

- The one Lean name that changed: `IsContinuousRankLattice.isRealValuedLattice_of_isClosed` → `IsContinuousRankLattice.isContinuousRankLattice_of_isClosed`. No roadmap on main, no open pull request and no board package cites it.
- No supplier addition and no gap: `additions.json` stays `{"additions": []}`, and `plan.json`, `sources.toml` and `metadata.toml` are unchanged. No source was fetched and no text is requested.
- Ownership: the repairs add no new construction. The ownership search of the red-team passes (by object, on main and at the open heads) stands.
- The two passes' notes for the human reviewers (scope resting on LSABC26, licence of two definition bodies) are for the humans and were not acted on.

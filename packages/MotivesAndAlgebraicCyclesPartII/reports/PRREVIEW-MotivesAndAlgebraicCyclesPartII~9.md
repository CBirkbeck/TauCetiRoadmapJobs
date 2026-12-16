# Review of MotivesAndAlgebraicCyclesPartII (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed since `e08abbd`. It is accepted. The 46 lines are the generated `STATUS.md` and `PROGRESS.md`, which arrived by merging `main` and are byte-identical to `main`'s; the roadmap's own change against `main` is still the two lines of `README.md` that cite AdicCoefficientsAndComparisons §L5.1 in §9.1 and in the supplier contracts, and both still resolve at this head. There is one small correction and no format note, none blocking: the eleven supplier gaps inherited from `main` (untouched text), carried from the previous review. Nothing is left for a human to decide.

## C01 — Untouched text: eleven supplier gaps inherited from `main` are still declared, and one of them is already stated by its supplier

An implementer of the sections of Layers 1–7 whose `*Needs:*` lines name these gaps works against contracts that no roadmap states: the eleven "must provide" paragraphs of `## Exact supplier contracts`. This pull request does not touch them, so the remark is for a separate pull request.

One of the eleven needs only a citation. KTheoryFiniteLocalFields §6.15 on `main` proves that restriction `K(F; ℤ/n) → K(E; ℤ/n)` is an equivalence for separably closed fields `F ⊂ E` and `n` invertible in `F`, which includes every extension of algebraically closed fields, and its consumer list already names §7.6 of this roadmap. That is the `suslin-rigidity` contract used in §7.6: cite §6.15 there. For each of the other ten the repair is to state it in its supplier as a new section at the end of the layer the contract names and cite it, or, where the statement is special to this roadmap, to state it here:

- EnhancedDerivedSheaves: `compact-hausdorff-dimension`, `animated-group-completion`, `breen-deligne-resolution`, `augmentation-ideal-filtration`, `einfty-fracture-square`;
- SchemeKTheoryOperations: `kh-simplicial-model`, `kh-excision`, `kh-cdh-descent`, `valuation-ring-k-regularity`;
- KTheoryFiniteLocalFields: `padic-k-integers-oc` (its §6.5 treats the valuation ring of a local field, not `O_C`).

## Previous findings

- none: the previous report (of `e08abbd`) had no finding (no R item). Its one small correction, C01 on the inherited gaps, is not repaired and lies in untouched text; it is C01 here.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 `*Needs:*` (line 968) | AdicCoefficientsAndComparisons §L5.1 | yes, at this head (supplier line 1650) | yes: for any field, an alteration with smooth projective compactification over a finite extension | line moved from 1638 by the merge; text as before |
| §9.1 `*Needs:*` | EnhancedDerivedSheaves §E5:presentability.4 | yes (line 1754 at this head) | yes: dualizable, compactly assembled and rigid categories | unchanged citation |
| §9.1 `*Needs:*` | TropicalAndBerkovichArithmetic §§1.1–1.2 | yes (lines 765, 790) | yes: Gauss points and discs; the four types of points | unchanged citation |
| `STATUS.md` frontier, base change | TropicalAndBerkovichArithmetic §0.16 | yes (line 344, "Spectra and contractive colimits") | yes: contractive colimits, hence completed pushouts | generated text; same section README §§0.1, 0.2 cite |
| Supplier contracts (line 1488) | EnhancedDerivedSheaves §E2.9 | yes (line 2629 at this head and on `main`) | yes: Postnikov completeness for replete topoi, proposed name in italics there | the name is a proposed one in the supplier, not a library declaration |

| Statement | Instances tried | README / changed side | Source / computed side | Result |
|---|---|---|---|---|
| §0.3 universal property, converse half (cited by `STATUS.md`, "Necessity of the norm bounds") | contractive `φ` out of `A((T))_{1/2}`, `u = φ(T)`; `A = 0`; `A` with `‖1‖ = 1` | README: `φ(T)` is a unit with `|u| ≤ 1/2`, `|u⁻¹| ≤ 2`; `STATUS.md` adds the hypothesis `‖1‖ ≤ 1` | `|u| ≤ |T| = |1|·2⁻¹`, `|u⁻¹| ≤ |1|·2`; Conventions give `|−1| ≤ 1`, so `|1| ≤ |−1|² ≤ 1`; for `A = 0` both are 0 | agree: the README's convention supplies the hypothesis the status text names |
| §0.3 monomial norm (cited by `STATUS.md`) | `n = 0, 1, −1`, `a = 1` in nonzero `A` | `|a Tⁿ| = |a| 2^{−n}` | values `1, 1/2, 2`; product `|T|·|T⁻¹| = 1 = |1|` | consistent |
| §9.1 using §L5.1 (the roadmap's change against `main`) | `F = k` algebraically closed, `Z = ∅`, `X = 𝔾_m` | §L5.1: `F' = k`; `X̄₁ = ℙ¹_k`, boundary `{0, ∞}` | 2 disjoint smooth points, strict normal crossing | covered, as in the previous review |

The rows of the previous review for untouched statements stand as in that review, of `e08abbd`.

- Change since `e08abbd`: `STATUS.md` (34 lines) and `PROGRESS.md` (12 lines), both generated; their blobs equal those on `main` (`39316f88…`, `d77daf5f…`). `README.md` differs from `main` by 2 insertions and 2 deletions, the same as at `e08abbd`; `Suggested.lean` and `metadata.toml` equal `main`'s.
- Library at the pin: Tau Ceti `f98bd9c` has no `WeightedLaurentCompletion` (searched the pinned tree; `TauCeti/Analysis/Normed/Ring/` has no `WeightedLaurent.lean`), so the declarations `STATUS.md` reports are later than the pin and §0.3 owes no `*In Tau Ceti:*` line yet. `TauCeti.IsReplete` is at the pin (`TauCeti/CategoryTheory/Limits/Replete.lean`).
- Cross-roadmap citations resolved: 5 (table above). Source locators: none lies in a changed passage, none of the fifteen seeded targets is touched, and the README flags no locator as unverified.
- Record: 13 layers at the merge base and at the head; no heading and no Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 37 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. No supplier added or dropped.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file states nothing and its docstring names each headline with the carrier it lacks; nothing to probe for padding.
- Automatic checks: all passed. The inherited gaps are C01; the note on `import Mathlib` is about form and raised nowhere.
- Description (read in full from the pull request): "against `main` it changes 91 READMEs" is right at this head (104 files, 91 of them READMEs); "Citations elsewhere that name a single section's title or object now name that section" covers this folder's two lines. The other open pull request that changes this roadmap (the marking of core roadmaps) merges cleanly with this one.

Overlap check: read RationalAnalyticPrismatization, ArcTopologyAndDescent and DiamondEtaleCohomology (on `main`), with EnhancedDerivedSheaves; nothing shared. The change adds no object.

Source independence: changed passages only. The 46 added lines are generated status text that cites no source; 2 passages of it (the universal property and the base-change item) were compared with 1 source (Scholze, Example 3.4) and share nothing beyond the forced formula. Largest share Scholze, about 106 of 126 locators. No layer added, removed or reordered, so the contents were not compared again.

Research link: the headline targets are the main theorems of Scholze, *Berkovich motives* (2024): cancellation, motivic K-theory, rigidity at geometric points (§9.1, Proposition 10.1), the comparison with Cisinski–Déglise's étale motives (2013) and the monodromy equivalence. §9.1 takes de Jong's alterations through AdicCoefficientsAndComparisons §L5.1. Rests on the README Summary and Scholze pp. 6, 53.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

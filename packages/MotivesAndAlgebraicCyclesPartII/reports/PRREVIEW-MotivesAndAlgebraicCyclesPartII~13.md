# Review of MotivesAndAlgebraicCyclesPartII (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** Accepted: since the review of `5ec944d` the folder changed only in its generated progress and status files, which a merge of `main` brought in; `README.md` and `Suggested.lean` are line for line as reviewed, and the title and description still agree with the folder's change against the base. There are no findings, two small corrections on text this pull request does not change (the ten inherited supplier gaps, and one clause of the `Suggested.lean` docstring that the pinned Tau Ceti now contradicts) and no format notes. Nothing new is left for a human to decide.

## C01 — Untouched text: ten inherited supplier gaps remain in README.md, Exact supplier contracts

The ten contracts in `TauCetiRoadmap/MotivesAndAlgebraicCyclesPartII/README.md`, lines 1490–1520, still name prerequisites as “must provide”. They concern compact-Hausdorff cohomological dimension, animated group completion, the Breen–Deligne resolution, the augmentation filtration and the E∞ fracture square in EnhancedDerivedSheaves; the simplicial model, excision, cdh descent and valuation-ring regularity of KH in SchemeKTheoryOperations; and p-completed K-theory of `O_C` in KTheoryFiniteLocalFields. This pull request does not change these contracts. In a separate pull request, state each result in its supplier at the end of the appropriate layer and cite it, or state it here when special to this roadmap.

## C02 — Untouched text: the module docstring of Suggested.lean says the pinned libraries lack the Berkovich spectrum of a Banach ring, which the pinned Tau Ceti has

The docstring of `TauCetiRoadmap/MotivesAndAlgebraicCyclesPartII/Suggested.lean` (lines 14–20) lists “the Berkovich spectrum of a Banach ring” among the carriers the pinned libraries lack and ends “Tau Ceti adds none of them”. At the pin, `TauCeti.Spectrum` (the structure of multiplicative seminorms dominated by the norm, for any seminormed ring, in `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.lean`) is declared, with its compactness instance, and the README's own supplier contracts cite it through TropicalAndBerkovichArithmetic §0.1. A reader of the docstring would conclude that the lowest carrier is missing when it is not.

No headline becomes statable by this: each still needs the arc-site of Banach rings, the ∞-categories of motivic sheaves or the K-theory spectrum, as the docstring says. The pull request does not change this file; in a separate pull request, drop the Berkovich spectrum from the list of missing carriers and say that Tau Ceti has it (`TauCeti.Spectrum`) and none of the others.

## Previous findings

- None: the report at `5ec944d` had no R items. Its C01 is not repaired: the ten inherited contracts remain at lines 1490–1520 of the README, untouched by this pull request, and are carried as C01 above.

## Verified sound

| Statement | Instances tried | Source side computed | Target side computed | Result / change |
|---|---|---|---|---|
| §7.6 *Needs:* citing KTheoryFiniteLocalFields §6.15 (the statement the changed progress text sits beside) | `ℚ̄ ⊂ ℂ`, `n = 2, 3`; `𝔽̄_p ⊂ 𝔽̄_p(t)`-closure with `n = p`; excluded control `ℝ ⊂ ℂ`, `n = 2` | `K₀/n = ℤ/n`; `K₁(ℚ̄; ℤ/n) = 0`; `K₂(−; ℤ/n) = μ_n`, order `n`; control `K₁(ℝ; ℤ/2) ⊇ ℝˣ/(ℝˣ)² = ℤ/2` | `K₀/n = ℤ/n`; `K₁(ℂ; ℤ/n) = 0` (nth roots exist); `μ_n(ℂ)` of order `n`; `K₁(ℂ; ℤ/2) = 0` | Agree in the algebraically closed case; `n = p` falls outside “invertible in the smaller field”, as §7.6 words it; control fails and is excluded. No change. |

No statement changed since `5ec944d`; the rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.6 | KTheoryFiniteLocalFields §6.15 | yes, on main | yes | separably closed `F ⊂ E`, `n` invertible in `F`; says it includes every extension of algebraically closed fields |
| 7.6 | KTheoryFiniteLocalFields §2.1 | yes, on main | yes | henselian pairs, `m` invertible in `R`, connective K-theory |
| 7.6 | TropicalAndBerkovichArithmetic §§0.14, 0.25 | yes, on main | yes | unit criterion `x(a) > 0` on `M(A)`; idempotents ↔ clopen subsets |
| 9.1 | AdicCoefficientsAndComparisons §L5.1 | yes, at this head (this pull request sections Layer L5) | yes | heading “Smooth alteration pairs over finite field extensions”, target `smoothAlterationPair` |

- Changes since `5ec944d`: 37 lines, all in the folder's `PROGRESS.md` and `STATUS.md`; the folder's difference from `main` at this head is `README.md` alone (6 insertions, 8 deletions), so those 37 lines are `main`'s text, not the pull request's. 0 headings, layers or Lean declarations added or removed.
- Description against this head: “one of eleven” (10 contracts remain, 1 closed by §6.15) and the §7.6 citation hold; the totals 91 READMEs, 15 `Suggested.lean` files and 1 classification file were recomputed from the diff and agree. No supplier of this folder is added or dropped.
- Source locators: 0 new; none of the fifteen seeded targets changed, so their earlier checks stand.
- Cross-roadmap citations resolved: 4 (table above), on main at `74b10d4` and at this head.
- Library declarations opened: `TauCeti.Spectrum` and its `CompactSpace` instance, `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.lean` at the pin (for C02). `Suggested.lean` declares nothing, so there are no signatures or one-tactic probes; `metadata.toml` keeps `core = true`.
- Dependency output: `depcheck: 169 roadmaps, 1185 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head, the targeted build included, all passed in the worker's run; 0 new supplier gaps, 10 inherited. Direct elaboration of `Suggested.lean` exited 0 with no output; the worktree is clean.
- Filed text: none found.

Overlap check: read RationalAnalyticPrismatization, ArcTopologyAndDescent, DiamondEtaleCohomology; nothing shared. The diff adds no object; rigidity along field extensions stays with KTheoryFiniteLocalFields §6.15. No cited id is dropped or defined only by an open revision; the other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only; 0 changed passages compared with 0 sources (the change since `5ec944d` is generated progress text from `main`, with no source wording). Largest share remains Scholze, about 106 of 126 locators. No layer was added, removed or reordered, so the arrangement comparison stands.

Research link: the headline targets are the main theorems of Scholze, *Berkovich motives* (2024): cancellation, motivic K-theory, rigidity at geometric points, the comparison with Cisinski–Déglise's étale motives (2013) and the monodromy equivalence. §7.6 takes Suslin-type rigidity of K-theory with finite coefficients through KTheoryFiniteLocalFields §6.15. Rests on the README Summary and Scholze pp. 6, 47–49.

Scope: mainstream mathematics — algebraic geometry (motivic sheaves). Headlines are carried by Scholze, *Berkovich motives*, an arXiv preprint cited elsewhere as to appear in J. Amer. Math. Soc. (journal page not found), counted together with Cisinski–Déglise, Compositio Math. 152 (2016), verified at the publisher. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report could be made for this head, so the kinds the record file gives were not checked and not guessed.
- Carried from the earlier reviews: the journal volume and pages of the Scholze reference were not verified; its arXiv text was read. Nothing in this re-review bears on it.

## Source issues

- none

## For the human reviewers

- none

# Review of MotivesAndAlgebraicCyclesPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `70f8b4d`. It is accepted. The change closes one of the eleven supplier gaps the roadmap inherited from `main`: §7.6 now cites KTheoryFiniteLocalFields §6.15 for the invariance of `K(−; ℤ/n)` under extensions of algebraically closed fields, and that section states exactly what §7.6 uses. There is one small correction and no format note, none blocking: the ten remaining inherited gaps, in text this pull request does not touch. Nothing is left for a human to decide.

## C01 — Untouched text: ten supplier gaps inherited from `main` are still declared in `README.md`, `## Exact supplier contracts`

An implementer of the sections of Layers 1–7 whose `*Needs:*` lines name these gaps works against contracts that no roadmap states: the ten "must provide" paragraphs of `## Exact supplier contracts` (lines 1490–1520). This pull request does not write them, so the remark is for a separate pull request. For each, the repair is to state it in its supplier as a new section at the end of the layer the contract names and cite it, or, where the statement is special to this roadmap, to state it here:

- EnhancedDerivedSheaves: `compact-hausdorff-dimension`, `animated-group-completion`, `breen-deligne-resolution`, `augmentation-ideal-filtration`, `einfty-fracture-square`;
- SchemeKTheoryOperations: `kh-simplicial-model`, `kh-excision`, `kh-cdh-descent`, `valuation-ring-k-regularity`;
- KTheoryFiniteLocalFields: `padic-k-integers-oc` (its §6.5 treats the valuation ring of a local field, not `O_C`).

## Previous findings

- none: the previous report (of `70f8b4d`) had no finding (no R item). Its small correction C01, eleven inherited gaps, is partly repaired: `gap:suslin-rigidity` is gone from §7.6, the Layer 7 Dependencies and the contracts, replaced by "KTheoryFiniteLocalFields §2.1 and §6.15"; the other ten are C01 here.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.6 `*Needs:*` (line 866) | KTheoryFiniteLocalFields §6.15 | yes, on `main` and at this head (supplier line 1586; the two copies are identical) | yes: for separably closed `F ⊂ E` and `n ≥ 1` invertible in `F`, `K(F; ℤ/n) → K(E; ℤ/n)` is an equivalence; algebraically closed extensions are named as included | §7.6 uses `n` prime to the residue characteristic of `C`, hence invertible in `C`; the supplier's consumer list names §7.6 |
| §7.6 `*Needs:*` | KTheoryFiniteLocalFields §2.1 | yes (supplier line 374) | yes: henselian pairs, `m` invertible, connective K-theory with `ℤ/m` coefficients | unchanged citation; used for `(O_C, C_{<1})` |
| §7.6 `*Needs:*` | TropicalAndBerkovichArithmetic §§0.14, 0.25 | yes | yes (as in the review of `e08abbd`) | unchanged citation |
| Layer 7 Dependencies (line 888) | KTheoryFiniteLocalFields §§1.5, 2.1, 6.15 | yes | yes | list written with `§§`; every id carries the sign |

| Statement | Instances tried | README / changed side | Source / computed side | Result |
|---|---|---|---|---|
| §7.6 route, "`K(C; ℤ/n)` is invariant under extensions of algebraically closed fields", now resting on KTheoryFiniteLocalFields §6.15 | `ℚ̄ ⊂ ℂ`, any `n`; `ℂ_p ⊂ C′`, `n = ℓ ≠ p`; `C` of characteristic `p`, `n` prime to `p`; negative control: `E` a separable closure of `𝔽̄_p(t)`, `n = p` | §7.6 takes `n` prime to the residue characteristic; a field of characteristic `ℓ > 0` has residue characteristic `ℓ`, so `n` is invertible in `C` | `K₁(−; ℤ/n) = 0` and `K₂(−; ℤ/n) ≅ μ_n` of order `n` on both sides in the first three; in the control `K₁(E; ℤ/p) ⊇ Eˣ/(Eˣ)^p ≠ 0` against `K₁(𝔽̄_p; ℤ/p) = 0` | covered: the hypothesis of §6.15 holds in every use; the control needs an imperfect `E`, which an algebraically closed `C` is not |

The rows of the previous reviews for untouched statements stand as in the previous review, of `70f8b4d`.

- Change since `70f8b4d`: `README.md` 5 insertions and 5 deletions in four passages (the `*Needs:*` line of §7.6, the Layer 7 Dependencies, one bullet of Scope and ownership, the KTheoryFiniteLocalFields contract with the `suslin-rigidity` paragraph removed); `metadata.toml` gains `core = true`, which is `main`'s line and correct for a `math.AG` roadmap. Against `main` the folder differs by 6 insertions and 8 deletions of `README.md`; `Suggested.lean` equals `main`'s.
- No statement, heading or Lean declaration is added, removed or retitled; 13 layers at the merge base and at the head. No `suslin-rigidity` token is left in the README.
- Cross-roadmap citations resolved: 4 (table above). Source locators: none lies in a changed passage, none of the fifteen seeded targets is touched (the sample's 7.7 is unchanged), and the README flags no locator as unverified.
- Dependency check: `depcheck: 116 roadmaps, 542 edges, 0 problem(s)`; no UPWARD or CYCLE line. KTheoryFiniteLocalFields is on `main` and earlier in the merge order; it was already a supplier, so none is added or dropped.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file states nothing and its docstring names each headline with the carrier it lacks; nothing to probe for padding.
- Automatic checks: all passed. The ten inherited gaps are C01; the note on `import Mathlib` is about form and raised nowhere.
- Description: "MotivesAndAlgebraicCyclesPartII: one of eleven. §7.6 cites KTheoryFiniteLocalFields §6.15" is what the head shows; "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" agrees with the 107 files changed against `main`. The other open pull request that changes this roadmap merges cleanly with this one.
- Filed text: none found.

Overlap check: read RationalAnalyticPrismatization, ArcTopologyAndDescent and DiamondEtaleCohomology (on `main`), with KTheoryFiniteLocalFields; nothing shared. The change adds no object: rigidity along extensions of separably closed fields is owned by KTheoryFiniteLocalFields §6.15 and cited.

Source independence: changed passages only. 3 passages compared (the parenthesis of the §7.6 `*Needs:*` line, the Scope bullet, the §6.15 contract sentence) with 1 source (Scholze, Theorem 8.9 and its proof); none shared beyond the forced statement. Largest share Scholze, about 106 of 126 locators. No layer added, removed or reordered, so the contents were not compared again.

Research link: the headline targets are the main theorems of Scholze, *Berkovich motives* (2024): cancellation, motivic K-theory, rigidity at geometric points, the comparison with Cisinski–Déglise's étale motives (2013) and the monodromy equivalence. §7.6 takes Suslin-type rigidity of K-theory with finite coefficients through KTheoryFiniteLocalFields §6.15. Rests on the README Summary and Scholze pp. 6, 47–49.

Scope: mainstream mathematics — algebraic geometry (motivic sheaves). Headlines are carried by Scholze, *Berkovich motives*, an arXiv preprint cited elsewhere as to appear in J. Amer. Math. Soc. (journal page not found), counted together with Cisinski–Déglise, Compositio Math. 152 (2016), verified at the publisher. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds the pull request's fingerprint-change record gives for this roadmap: the worker's fingerprint report could not be made, so the record was not compared with the change.
- The README's reference line gives Scholze's paper as "J. Amer. Math. Soc. 39 (2026), 697–764" (untouched text): the journal's page was not found; only the arXiv versions and a third-party "to appear" were read.

## Source issues

- none

## For the human reviewers

- none

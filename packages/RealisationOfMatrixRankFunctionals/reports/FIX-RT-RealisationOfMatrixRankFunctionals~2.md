# FIX-RT-RealisationOfMatrixRankFunctionals~2

Reviews settled:

- `RT-RealisationOfMatrixRankFunctionals~2a`: accepted, no finding, two format notes (N01, N02).
- `RT-RealisationOfMatrixRankFunctionals~2b`: accepted, no finding, two small corrections (C01, C02) and one format note (N01).

Neither review lists a finding (R or F). 2a/N01 and 2b/N01 are the same remark and are settled once. No item is disputed. Each item still gets its own section below.

Files changed:

- `packages/RealisationOfMatrixRankFunctionals/README.md`;
- `packages/RealisationOfMatrixRankFunctionals/Suggested.lean`: one sentence of the module docstring (the reindexing citation). No declaration changed.

Unchanged: `metadata.toml`, `sources.toml`, `additions.json` (its one own-section record for 5.4), `additions/` and `design/plan.json`. No source was added. No Lean name was added, renamed or deleted.

## RT-RealisationOfMatrixRankFunctionals~2a/N01, RT-RealisationOfMatrixRankFunctionals~2b/N01 (format note) — applied

Old → new: each Dependencies paragraph of Layers 1, 2, 6, 7, 8 and 9 gains one closing sentence naming the sections used only by a Check or a remark. Layer 6, for example: "Some Checks use sections that the statements and routes do not need: the second Check of 6.1 uses 6.3, …". No Needs line changed.

Placement. Pass a proposed the Dependencies paragraphs; pass b proposed "(used by the Check only)" after the Needs lines. I used the Dependencies paragraphs for both. A Needs line lists what the statement and its route need. Three of these uses point forward (6.1 → 6.3, 6.6 → 8.4, 9.4 → 9.5), and a later section in a Needs line would read as a cycle.

Uses recorded:

| section | Check or remark | uses | named by |
|---|---|---|---|
| 1.1 | third Check | points ahead to 7.5 | this repair (scan) |
| 2.1 | first Check | 1.3 | this repair (scan) |
| 6.1 | second Check | 6.3 | both passes |
| 6.6 | second Check | points ahead to 8.4 | both passes |
| 6.7 | both Checks | 6.3, 6.4 | both passes |
| 7.1 | both Checks | 6.4(c), 6.7 | both passes |
| 7.3 | both Checks | 6.4, the second Check of 6.6 | both passes |
| 7.5 | second Check | 6.3, 7.3 | both passes |
| 8.4 | closing remark of the statement; first Check | 6.6; the second Check of 6.6 | this repair (scan) |
| 9.1 | first Check | 6.4(c) | pass a |
| 9.4 | last route step; second Check | 9.5 | both passes |

Pattern. Two scripts in scratch checked every `### k.n` section:

- The first compares the in-roadmap section numbers in its text and Checks with its Needs line. It found the reviews' items and three more: 1.1, 2.1 and 8.4. 5.4 names 6.6, 8.3 and 9.4 only to say why it is stated here; those are not uses.
- The second compares every ContinuousRankLatticesAndFiltrations citation in a section with its Needs line. It found no omission.

## RT-RealisationOfMatrixRankFunctionals~2a/N02 (format note) — applied

Old → new:

- Conventions: "every functional here is unchanged … (6.2, 7.2)" → "every one-sided, two-sided and shift-preorder functional is unchanged … (6.2, 7.2; for shift-preorder functionals, 9.2 on columns and (r6) …)".
- `Suggested.lean` docstring: "(README 6.2, 7.2, 9.2)".
- 3.2 Check: "rank 1 in M" → "rank 1 in M_i"; added "with F its principal filter".

Evidence:

- *Columns.* The second law of 9.2, with f a bijection (so onto), gives r_φ(v_f, l∘f) = r_φ(v, l).
- *Rows.* (r6) applied to a permutation matrix p and to p⁻¹ gives r_φ(pv, l) ≤ r_φ(v, l) = r_φ(p⁻¹pv, l) ≤ r_φ(pv, l).
- *Why the three kinds are named.* "Every functional here" also covered the labelled rank functionals with row labels of 6.7, and for those the claim fails. Their axioms constrain rk only on label-increasing triples, as 6.7 says. A bijective reindexing maps triples that are not label-increasing to triples that are not label-increasing, and on those rk is free. On T = {0 < 1}, set rk((0, 0), (1, 1), E_11) = 5 and rk((0, 0), (1, 1), E_21) = 7. Neither triple is label-increasing, so no axiom is violated, and the two triples differ by a row swap.
- *3.2.* With F = ⊥ every limit along F holds, so the Check needs F ≠ ⊥. On a point the only other filter is the principal one. The values are rank(W) = 1 in M_i and 2 in M′, and the constant 1 does not tend to 2.

## RT-RealisationOfMatrixRankFunctionals~2b/C01 (small correction) — applied

Old → new: Scope, `Matrix.BlockTriangular` bullet: "on a linear order the two conditions agree. On other preorders they differ: for two incomparable labels …" → "When any two labels are comparable, as on a total preorder, the two conditions agree. They differ as soon as two labels are incomparable: for b = (x, y) with x, y incomparable, …".

Evidence. At the pin, `Matrix.BlockTriangular` is `∀ ⦃i j⦄, b j < b i → M i j = 0` (`Mathlib/LinearAlgebra/Matrix/Block.lean`, line 66).

- Label-increasing from b to b says M i j ≠ 0 ⇒ b j ≤ b i.
- Block-triangular for the opposite order says M i j ≠ 0 ⇒ ¬(b i < b j), that is, ¬(b i ≤ b j) or b j ≤ b i.
- The two agree exactly when b i and b j are comparable.

Witnesses:

- Take x ≤ y ≤ x with x ≠ y. Every 2 × 2 matrix satisfies both conditions, although this preorder is not a linear order.
- Take x and y incomparable. J is block-triangular for both orders, but it is not label-increasing, since its (1, 2) entry needs y ≤ x.

No other sentence of the README makes a "linear order" claim (checked with grep).

## RT-RealisationOfMatrixRankFunctionals~2b/C02 (small correction) — applied

Old → new:

- 4.1, 4.2: locator "(AAC26, TFR/Reindex.lean, for κ = 1 over ℚ.)", then "The read maps [4.2: laws] for A and B in κ coordinates are this roadmap's", by 12.3 [4.2: by the route above].
- 7.2: the locator says the files reindex along b∘f and a∘e, and adds TFR/TagPreorder.lean (pull-back); the inequality form is this roadmap's.

Evidence, from the cached extractions of AAC26 at commit 91ea0fd:

- *4.1 and 4.2.* In TFR/Reindex.lean the read-map structure `SubReadSurjReadData` takes `A B : M.toSubmoduleSystem.Sub Unit` (AAC26 that file, line 44), and its existence theorem `primeLeIcc` is at line 62. M is a `CompleteMeasuredSubmoduleSystem.{0} ℚ` (line 42). So the file has one coordinate and works over ℚ. Its fields (lines 47–59) are the laws of 4.2.
- *The general form.* ContinuousRankLatticesAndFiltrations 12.3, read at its open head, states the sub-quotient for B ⊆ A in Sub(κ) in a strict complete M with rel(A, B) < ∞, with images ↔ tS + B^ι′ and preimages ↔ t⁻¹S′ ∩ A^ι. That gives the form in κ coordinates, and 4.1's Needs line already lists 12.3.
- *7.2.* `submatrixBound_6` (TFR/Reindex2.lean, lines 18–19) gives N(b∘f, a∘e, m.submatrix f e) ≤ N(b, a, m) for any maps. `reindexImpl` (lines 31–32, and TFR/Reindex.lean line 24) gives equality for equivalences. 7.2 assumes a′_i′ ≤ a_e(i′) and b_f(k′) ≤ b′_k′, and its route proves it. The pull-back is `PreorderMatrixColTagData.pull` along monotone maps (TFR/TagPreorder.lean, line 47), a file 7.2 did not cite.

Pattern:

- 6.2's locator described TFR/Reindex2.lean as "for reindexing … as in 7.2". It now reads "for reindexing along the labellings b∘f and a∘e".
- Round 1 compared every other locator with its file. This round I also compared two more, and both match:
  - 9.2 with TFR/Below.lean: `submatrixBound_3` takes l′ i ≤ l (f i) (line 24), and `submatrixIdentity_31` takes f surjective (line 35).
  - 7.4 with `dNeTendsto` (TFR/Reindex2.lean, line 83) and `existsTendstoFilter` (TFR/Reindex.lean, line 28). Their bound hypothesis is on N((d), (c), (1)).

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, reindexing invariance | one-sided: columns labelled 1 on {0 < 1}, t = [1 0] with a = (1, 0) against [0 1] with (0, 1); shift-preorder, example of 9.1: v = (1 0) with labels (x, y) against (0 1) with (y, x); a row permutation; 6.7 with rk free off label-increasing triples | rank 1 = 1; max(0, φ + x) on both sides; rank unchanged by row permutations; rk 5 ≠ 7 for E_11 and E_21 with b = (0, 0), a = (1, 1) | holds for the three kinds named; fails for 6.7 | sentence names the three kinds |
| 3.2, second Check | F = ⊥ and F principal on a point | along ⊥ every limit holds, so there is no counterexample; along the principal filter rank(W) is 1 against 2, so the limit fails | needs F principal | "with F its principal filter"; M → M_i |
| Scope, `BlockTriangular` | {0 < 1} with b = (0, 1) and M = [[1, 0], [1, 1]]; x ≤ y ≤ x; x and y incomparable | label-increasing, and block-triangular only for the opposite order; every 2 × 2 matrix satisfies both; J block-triangular, not label-increasing | agreement exactly for comparable labels | C01 wording |
| 4.1 and 4.2 locators | Reindex.lean lines 42, 44 and 62; CRLF 12.3 | `Sub Unit` and ℚ; 12.3 stated for Sub(κ) | the new sentences are true | C02 |
| 6.2 and 7.2 locators | Reindex2.lean lines 18–19 and 31–32; TagPreorder.lean line 47 | labels b∘f and a∘e; equivalences; `pull` along monotone maps | the new sentences are true | C02 |
| Dependencies sentences | each named Check, reread | 6.1: (6.3, …); 6.6: "8.4 realises N in relative form"; 6.7: (6.3), (6.4); 7.1: (6.4(c)), (6.7); 7.3: (6.6, Checks), 6.4; 7.5: (6.3, 7.3); 8.4: "6.6 gives K = 0", (6.6, Checks); 9.1: (6.4(c)); 9.4: (9.5) twice; 2.1: (1.3); 1.1: (7.5) | each sentence states what the Check cites | N01 |

## Supplier citations of the changed lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 (new locator sentence) | ContinuousRankLatticesAndFiltrations 12.3 | yes, at its open head | yes | B ⊆ A in Sub(κ), strict complete M, rel(A, B) < ∞, image and preimage correspondence |
| Conventions, Index types (changed sentence; the citation is old text) | ContinuousRankLatticesAndFiltrations, coordinate types of its submodule systems (9.1) | yes | yes | unchanged clause |
| Dependencies of Layers 1, 2, 6, 8, 9 (sentences appended; the citations are old text) | ContinuousRankLatticesAndFiltrations 9.1–9.4, 10.1, 10.2, 11.3, 11.5, 11.6 | yes | yes | unchanged; both passes checked them at this head |

No new cross-roadmap edge. No construction was added, so I made no new ownership search. The one new citation, 12.3, was read at the open head of ContinuousRankLatticesAndFiltrations.

## Checks

- *Elaboration.* `lake env lean packages/RealisationOfMatrixRankFunctionals/Suggested.lean`, run from the content checkout: exit 0, 0 errors, and 7 "declaration uses `sorry`" warnings (the seven theorems), in 1.3 s.
- *Signatures.* I built a scratch file from the edited `Suggested.lean` plus `#check @name` for all 16 declarations, and elaborated it once. I diffed its output against the same run on the reviewed head's file. The two outputs are identical (133 lines each), so every elaborated type is unchanged. No binder was dropped, and no type changed against its README statement.
- *Dependency check* (the brief's command):

```
depcheck: 39 roadmaps, 144 edges, 0 problem(s)
```

- *Scratch gate.* I ran `gate . RealisationOfMatrixRankFunctionals --base HEAD~1` on a scratch repository: the reviewed head's README.md, Suggested.lean and metadata.toml, then the edited ones.

```
gate RealisationOfMatrixRankFunctionals: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK
```

No gate failures were listed for this round.

## For the maintainer

- No name that another roadmap could cite changed. No section, layer or id was added, removed or renumbered.
- I changed nothing because of the "For the human reviewers" sections of the two passes (scope, licence and reuse of AAC26).
- Nothing in the reviews read as an instruction to run commands or work outside the job.

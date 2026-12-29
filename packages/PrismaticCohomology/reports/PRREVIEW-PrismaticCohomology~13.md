# Review of PrismaticCohomology (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ff00df2` (0 lines), so this round read the pull request's title and description against this head and ran the checks again. No sentence of the description is contradicted by the head: the sentence on this folder, the file counts and the fingerprint counts were each recomputed and agree. Accepted with one small correction, not blocking, on text the pull request does not touch (the Lurie locator for the vanishing of `P⁰`), and one question on a count in the description; no format notes, and nothing is left for a human to decide.

## C01 — Untouched text: README §2.24 attributes the vanishing of `P⁰` on positive homotopy to Lurie's Construction 2.2.6 and Warnings 2.2.8, 2.2.10, but it is Remark 2.2.7

In §2.24 the "Prerequisite API" paragraph (line 2528) and the proof route say that `P⁰` kills `π_n` for `n > 0` and is `x ↦ x^p` on discrete algebras, citing Lur11 Construction 2.2.6 and Warnings 2.2.8, 2.2.10. The construction only builds the map; the warnings say it is not `k`-linear and not a ring map on non-discrete algebras. Both properties used are proved in Remark 2.2.7 (same page), which is also what BS22 cites in its proof of Lemma 8.4. In the same section the locator at line 2524 gives "p. 63" twice, while the step of the proof that uses `P⁰` is on p. 64.

The repair is to add "Lur11 Remark 2.2.7" in both places and to write "BS22, Lemma 8.4 and its proof, pp. 63–64". The pull request does not touch this text, so it belongs to a separate pull request.

## Questions for the author

- The description opens with "Thirty-nine layers of more than 8,000 characters had no numbered sections", while its list **Layers divided** gives a section count ("layer → n") for 40 layers (6 + 2 + 3 + 3 + 4 + 1 + 4 + 1 + 1 + 1 + 1 + 1 + 5 + 1 + 6), beside IntegralLattices Layer B and the first two blocks of VectorBundlesAndIsocrystals Layer 5. Is one of the 40 a layer under 8,000 characters or one that already had sections, or should the number read forty? I did not measure the layers of the other folders at the merge base, so this is a question and not a correction.

## Previous findings

The previous review raised no findings; its one small correction is accounted for here.

- C01 — not repaired: untouched text of §2.24, "Lur11 Construction 2.2.6 and Warnings 2.2.8, 2.2.10, pp.34–35" (line 2528); written again as C01 above, for a separate pull request.

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result; change |
| --- | --- | --- | --- | --- |
| §2.24 *Needs:* (line 2526), cited by the description's sentence on this folder: AInfCohomology §AI.7.2, *Spectral Tate diagonal* | `p = 2`, `X = 𝕊`; `X = H𝔽_p`, `p` odd | unit (AInfCohomology line 3561) gives `X → (X^{⊗p})^{tC_p}` for every prime and spectrum; on `π₀(𝕊)` at `p = 2`: `ℤ → ℤ_2` | §2.24 composes with `k^{⊗p} → k`; on discrete `k = 𝔽_p`: `x ↦ x^p = x` in `Ĥ⁰(C_p; 𝔽_p) = 𝔽_p/(p) = 𝔽_p` | The unit states what §2.24 uses; none |
| Same line: §AI.7.2, *Circle actions, homotopy fixed points and Tate constructions* | `G = C_p`, `X = H𝔽_p` against `X = Hℤ` | `π₁(H𝔽_p^{tC_p}) = Ĥ^{−1}(C_p; 𝔽_p) = ker(p·) = 𝔽_p` | `Ĥ^{−1}(C_p; ℤ) = ker(p : ℤ → ℤ) = 0` | Tate construction for finite groups is in the unit (line 3529); none |
| Description: "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" | diff against the merge base `b25317f` | 107 files: 91 `README.md`, 15 `Suggested.lean`, 1 record file | 91 + 15 + 1 = 107 | Agrees; none |
| Description: "2469 sections in 86 roadmaps … 2421 editorial and 48 strengthened … 37 … the other eleven" | the record file, parsed | 85 roadmap entries summing to 2421 sections; 48 section entries; 86 distinct roadmaps | 37 entries whose note says the id named an item or label; 11 others, each marked **strengthened** in the description (11 marks) | Agrees; none |
| C01 | Lur11 locators for `P⁰` | Remark 2.2.7 proves `P⁰(η) = 0` for `n > 0` and Frobenius for `n = 0` (as read in the previous review) | README line 2528 unchanged at this head | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.24 (line 2526) | AInfCohomology §AI.7.2 | yes, at this head (heading at line 3527; units at lines 3529 and 3561) | yes: the Tate construction for finite groups and the natural map `X → (X^{⊗p})^{tC_p}` | the pull request's citation, by title |
| §2.24 | EnhancedDerivedSheaves §E5:presentability.2 | yes (line 1646) | yes: *spectra* | unchanged |
| §2.24 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes (line 1931), a section of this pull request's own revision of that folder | yes: the Eilenberg–Mac Lane ring and `Mod_{HR}(Sp) ≃ D(R)` | changed against `main` |
| §2.24 | EnhancedDerivedSheaves §E5:abstract.2 | yes (line 1457) | yes: operadic algebras and modules | unchanged |
| supplier row (line 2797) | AInfCohomology §AI.7.2; EnhancedDerivedSheaves §§E5:presentability.2, E5:spectra-comparison.1 | yes | yes, as above | agrees with the *Needs:* line |

- The change since `ff00df2`: 0 lines in the folder. Against the merge base the folder differs by 4 lines (2 README lines, 2526 and 2797), no heading, layer or Lean declaration (3 layers kept, 0 removed, 0 retitled). The three commits since `ff00df2` change 26 READMEs and one `Suggested.lean` of other folders and the record file; none of the changed files is a supplier section this roadmap's changed lines cite differently (the five citations of the table resolve at this head).
- Scope of what the diff adds: no section, target or source; the `Scope:` line is the previous report's.
- Source locators opened this round: none new; C01 rests on the reading of Lur11 Construction 2.2.6 to Warning 2.2.10 and BS22 Lemma 8.4 recorded in the previous review, and the README passage is unchanged. The seeded sample: none of the 15 targets lies in, or is affected by, a changed passage (there is none).
- Library declarations: the changed lines name none; `AInf.Trace.` occurs 0 times in the README.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1171 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. No new supplier gap.
- Elaboration: `lake env lean` of `Suggested.lean` gives four `sorry` warnings (lines 58, 70, 80, 129) and nothing else; the file is unchanged against `main`.
- The pull request's text: the title describes the pull request as a whole; "RefinedTraceMethods, RelativeFarguesFontaine and PrismaticCohomology: Lean-style names that no roadmap or library declares are replaced by the titles of the units meant" states this folder's change, and "Citations elsewhere of a single section's title or object name that section" covers its `§E5:spectra-comparison.1`. The sentence on EllipticCohomology ("1 → 6, 2 → 8, 5 → 6", E2.7–E2.8, E5.4–E5.6) agrees with that README's headings at this head. No sentence is contradicted; one count is asked about above.
- Filed text: none found.

Overlap check: read PrismaticCohomologyPartII, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV, DerivedDeRhamCohomology; nothing shared in the changed passages. The Tate construction and the spectral Tate diagonal are owned by AInfCohomology §AI.7.2 and only cited here. The other open pull request that changes this roadmap merges cleanly with this one; no id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids.

Source independence: changed passages only. No passage changed since `ff00df2`; the pull request's two lines are citations with no prose of a source; 0 passages shared. Largest share: BS22, about 260 of 380 locators. No layer added, removed or reordered, so contents were not compared.

Research link: The roadmap builds the relative prismatic cohomology of Bhatt–Scholze (BS22): δ-rings, prisms, the Hodge–Tate, crystalline and de Rham comparisons, perfectoidization and almost purity. Anschütz–Le Bras (ALB23) and Bhatt–Lurie (BL22, 2022) build on these. Rests on the README's overview and its sources.

Scope: mainstream mathematics — the headline targets are theorems of Bhatt–Scholze, Prisms and prismatic cohomology (Annals of Mathematics 196, 2022; read here in its arXiv version 4, whose text is the cited one; the journal reference is the bibliographic record's, not reopened in this re-review). The change adds no target, and no cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: no fingerprint report could be made for this head (it conflicts with the branch it merges into, so there is no merge to check), and the kinds recorded for this folder's units were not checked.
- The count "Thirty-nine layers" of the description: the lengths of the layers of the other folders at the merge base were not measured (asked above).

## Source issues

- none

## For the human reviewers

- none

# Review of AdelicAlgebraicGroups (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `49e29ba` (0 changed lines), and this round read the pull request's title and description against this head. Every sentence of the description about this roadmap agrees with the head: the archimedean condition added to §3.1 and the statement on `K ∩ M_R(𝔸)`, the three new units §2.8, §3.9 and §4.15, the citations of them by AutomorphicSpectralTheoryPartII and BorelRegulators, SelmerIwasawaCohomologyPartII no longer a consumer, and the note on #3027. Accepted, with one format note carried from the previous review, not blocking. Nothing is left for a human to decide.

## N01 — Unit 4.15 needs Mathlib `PontryaginDual` (its *Needs* line names it, line 5243), which neither the Dependencies of Layer 4 nor the contract *From Mathlib* lists; add it to both.

## Previous findings

The previous review had no findings; its format note at this head:

- N01 (`PontryaginDual` absent from the Layer 4 Dependencies and from *From Mathlib*) — not repaired: the name still occurs in the README only on the *Needs* line of 4.15 (line 5243); written again as N01.

## Verified sound

The folder's diff since `49e29ba` is empty, so no statement changed. One row for a statement that text changed elsewhere in the pull request cites (ShimuraData §§5.19–5.21 cite §4.3), and rows for the description's sentences on this roadmap.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.3, neat elements and their Checks | `diag(2, 1/2)`; `(0 −1; 1 −1)`; `2·(0 −1; 1 1)`; `√2 ∈ G_m(ℚ(√2))` against `Res` | eigenvalue group `⟨2⟩`, torsion-free; `x² + x + 1`, order 3; eigenvalues `2ζ_6^{±1}`, det 4, ratio `ζ_3`; `√2/(−√2) = −1` | Checks true; the citing lines of ShimuraData use §4.3 as it stands |
| Description: "§3.1 gains a condition at the archimedean places" and "`K ∩ M_R(𝔸)` is then admissible" | the diff against the merge base; `GL₂/ℚ`, `K_∞ = n(x)O(2)n(−x)` | 258 insertions, 1 deletion (the archimedean clause); `[[a, x(a−b)],[0,b]]` orthogonal only for `a = b = ±1` | sentence true (lines 2335–2376, 3859) |
| Description: table row "§2.8, §3.9, §4.15" and "no existing statement moved or renumbered" | headings at the merge base and at the head | 3 headings added (lines 2093, 3855, 5201), 0 removed; 6 layers, none retitled | true |
| Description: identifiers skip a number used inside a source locator | §2.8 after §2.5 | "[Rapinchuk], §2.6" (line 4433); "Proposition 2.7" of [BKT] and [Borel] (lines 2940–3478) | true |
| Description: AutomorphicSpectralTheoryPartII cites §3.9 and §4.15; BorelRegulators cites §2.8; SelmerIwasawaCohomologyPartII no longer a consumer | the three READMEs at this head | consumer rows at lines 5999–6001; 0 occurrences of this roadmap's name in SelmerIwasawaCohomologyPartII | true |
| Description: #3027 "inserts a §2.6 … at the end of Layer 2 …; the only conflict of an open pull request with this head in that README" | trial merges of #3027, #4186, #4189, #4349, #4628, #4629, #5417 with this head and with `main` | #3027: one conflict hunk, at the end of Layer 2, none with `main`; #4628, #4629: 2 hunks each, the same 2 with `main`; the others: none | true as the previous review read it (the description says separately that #4628 and #4629 conflict with `main`) |

The rows of the previous review for the statements of this folder stand as in the previous review, of `49e29ba`.

No section of this folder changed, so there is no supplier citation of a changed section to tabulate; the previous review's table (2.8 → ReductiveGroupsPartII RG2.0; 3.1 → RG2.3, RG2.4, RepresentationTheory/LieGroups layer 9) stands, and those suppliers' folders did not change since.

- Source locators checked against the text: none this round (no passage changed).
- Library declarations opened at the pin: none new; `PontryaginDual` as in the previous review.
- Cross-roadmap citations resolved, 6: the three consumer rows (AutomorphicSpectralTheoryPartII twice, BorelRegulators) against the consumers at this head; the citations of this roadmap in the six READMEs changed since `49e29ba` (§§0.1–0.3, 1.3–1.4, 2.1, 3.4, 3.6, 4.3), all existing sections with the cited subjects.
- The roadmap as a record: 3 headings added against the merge base, none removed or renumbered; no layer changed; `Suggested.lean` is `main`'s.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- No file outside the pull request's roadmap folders is changed.
- Title and description against this head: the title's count (113 = 95 citations + 18 statements of the consumer) agrees with the description's own lists; every sentence naming this roadmap was checked (rows above).
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared.

Source independence: 0 passages compared (changed passages only: the folder did not change since the previous review, which compared 7 passages with 3 sources, none shared); largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and with 4.15 feeds AutomorphicSpectralTheoryPartII; 2.8 feeds BorelRegulators. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §2.4.

## Not verifiable

- The sentences of the description about the other roadmap folders of the pull request were not checked here: each folder has a review of its own.
- The five declarations of `Suggested.lean` that may have lost a section binder were not compared with the README: the file is `main`'s and the change does not touch it.

## Source issues

- none

## For the human reviewers

- none

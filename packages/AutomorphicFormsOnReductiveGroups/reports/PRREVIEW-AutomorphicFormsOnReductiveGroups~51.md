# Review of AutomorphicFormsOnReductiveGroups (pull request #4629 at b02b7ee)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `6355df4` (0 lines), so this round checks the pull request's title and description against this head and re-resolves the supplier sections the folder's change against `main` cites. The description's entry for this roadmap agrees with the 5-line change against `main` clause by clause, and ReductiveGroups §5.1, which this pull request edits elsewhere, still states the central series that §4.1 uses. Accepted with one small correction (the two supplier gaps inherited from `main`, untouched) and no format note; nothing is left for a human to decide.

## C01 — Untouched text: §§2.1–2.2 and the supplier contracts still declare two supplier gaps inherited from `main`

`gap:banach-gfinite-density` (CompactGroups Layer 5; lines 25, 279–301, 510 and the "must provide" paragraph at line 1389) and `gap:reductive-enveloping-centers` (LieHighestWeight Layer 9; lines 23, 329 and the paragraph at line 1391) stand as on `main`; this pull request neither touches nor affects them. The repair is the one for a new gap: state each in its supplier as a new section at the end of the layer whose subject it is and cite that section, or cite the section that already states it, or state it here if it is special to this roadmap. For a separate pull request; not blocking.

## Previous findings

The previous report (of `6355df4`) had no finding; its small correction and its format note are accounted for here.

- C01 — not repaired: the two inherited gaps stand as on `main` (lines 23, 25, 279–301, 329, 510, 1389, 1391); written again as C01 above.
- N01 — repaired: in the description as quoted for this round, the entry "- AutomorphicFormsOnReductiveGroups: no layer is divided. …" ends at "in place of its layer AG2.0." and "- AutomorphicCongruences" opens its own line.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.1 *Needs:* (unchanged since `6355df4`; the folder's change against `main`): central-series quotients are subgroups of `𝔾_a`, in characteristic zero trivial or `𝔾_a` | `U₃` over `ℚ`; `α_p ⊂ 𝔾_a` over `𝔽_p` as control | `U₃ ⊃ U₁₃ ⊃ 1`: quotients `𝔾_a²`, `𝔾_a`. Char 0: a proper subgroup of `𝔾_a` is finite étale unipotent, so trivial. Char `p`: `α_p` proper and nontrivial | true as stated; the characteristic-zero restriction is needed |
| ReductiveGroups §5.1 at this head (that README changed since `6355df4`) | the section's text at this head, and the diff of that README since `6355df4` | still reads "a central normal series with quotients subgroups of `𝔾_a`, hence is nilpotent (Milne, Proposition 14.21, p. 284)"; no line of §5.1 is among the changed lines | states what §4.1 uses |
| Description, entry for this roadmap | diff of the folder against `main`: 3 insertions, 2 deletions, one file | line 630: "ReductiveGroups Layer 5" → "§5.1 … (Milne, Remark 14.24(a), p.285, and 14.63, p.299)"; line 1349: "AG2.0" → "§AG2.0.9"; line 1426: Milne entry added; 0 headings, 0 declarations changed | every clause agrees; "no layer is divided" true (8 layers on both sides) |
| Title, "Divide the remaining large layers into sections" | this folder's change | no layer of this roadmap is divided, and the entry says so in its first sentence | not contradicted for this folder |
| Headline `compactFinite_dense_locallyConvex` (file unchanged) | elaborated type | `CompactSpace K`, `T2Space K`, complete Hausdorff locally convex `E` and joint continuity all in the signature | as the README states |

The rows of the previous report for untouched statements stand as in the previous review, of `6355df4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | ReductiveGroups §5.1 (this pull request) | yes | yes | re-read at this head; unchanged since `6355df4` |
| Downstream consumers | AutomorphicGaloisRepresentationsPartII §AG2.0.9 | yes, on `main` | yes | heading "AG2.0.9 Rationality of the good Hecke polynomials"; consumer citation |

- Source locators checked against the text: none new (no passage changed); the three Milne locators of the change against `main` were read in the previous review. Seeded sample: none of its targets lies in a changed passage, since there is none.
- Cross-roadmap citations resolved again: 2 (the table); the other citations of §4.1 stand as in the previous review.
- Record check: no heading, layer or Lean declaration added, removed or retitled against the merge base `72435ad`; 8 layers on both sides.
- Changes outside the folder: every file the pull request changes against `main` lies in a roadmap folder the pull request owns (88 READMEs, 10 `Suggested.lean`); none elsewhere.
- Other open pull requests changing this pull request's files (#3027, #4856, #5417): their conflicts with this head are in other folders; none drops an id this README cites.
- Automatic checks: all passed (the bare `import Mathlib` note is not a remark). Dependency check: `depcheck: 30 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the single `sorry` warning (47:8); the file is unchanged since `main`, so no one-tactic probe was repeated.
- Pull request text: title and the description's general paragraphs and this roadmap's entry read against the head; the description has no summary block.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheoryPartII; nothing shared (no object added; no cited id is dropped by an open pull request and this pull request drops none here).

Source independence: changed passages only; none changed since `6355df4`, so 0 passages compared this round (the previous round compared 2 with `milne`, none shared); largest share Bernstein–Krötz, 22 of about 90 named locators (count carried from the earlier review); no layer added, removed or reordered, so contents not compared.

Research link: Layer 2's Casselman–Wallach globalization follows Bernstein–Krötz (2014); Flath factorization (§3.5) and Clozel's rationality theorem (1990, §5.7) feed the rationality argument of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, §7.1) that AutomorphicGaloisRepresentationsPartII §AG2.0.9 states. Rests on the README's references and §AG2.0.9 as read.

## Not verifiable

- Borel–Jacquet, §4.1, p. 194 (cited in §4.1, untouched): no readable copy, as in the previous review.
- The description's totals (UNRESOLVED 3188 → 3142, the cycle counts) were not recounted, and the description as quoted is cut after the entry for BaseChangeAndGaloisRepresentationsForUnitaryGroups; what follows was not read.

## Source issues

- none

## For the human reviewers

- none

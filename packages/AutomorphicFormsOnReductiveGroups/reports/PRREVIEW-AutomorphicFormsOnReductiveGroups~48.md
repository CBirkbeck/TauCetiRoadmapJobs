# Review of AutomorphicFormsOnReductiveGroups (pull request #4629 at 6355df4)

**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `0c812c7`, and a check of the pull request's title and description against this head. The change repairs the previous small correction on §4.1: the *Needs:* paragraph now states the characteristic-zero step (subgroups of `𝔾_a` are trivial or `𝔾_a`) with Milne's Remark 14.24(a) and 14.63, both read at their locators, and the reference list gains the Milne entry. The description's paragraph on this roadmap agrees with the change against `main` line for line. Accepted with one small correction (the two supplier gaps inherited from `main`, untouched) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: §§2.1–2.2 and the supplier contracts still declare two supplier gaps inherited from `main`

`gap:banach-gfinite-density` (CompactGroups Layer 5; lines 25, 279–301, 510 and the "must provide" paragraph at line 1389) and `gap:reductive-enveloping-centers` (LieHighestWeight Layer 9; lines 23, 329 and the paragraph at line 1391) stand as on `main`; the change neither touches nor affects them. The repair is the one for a new gap: state each in its supplier as a new section at the end of the layer whose subject it is and cite that section, or cite the section that already states it, or state it here if it is special to this roadmap. For a separate pull request; not blocking.

## N01 — In the description, the entry for this roadmap and the entry for AutomorphicCongruences run together on one line

The entry for AutomorphicFormsOnReductiveGroups ends "…in place of its layer AG2.0. - AutomorphicCongruences: no layer is divided…", so the second roadmap's entry reads as part of the first. A line break before "- AutomorphicCongruences" restores the list. Every sentence of the entry itself is right.

## Previous findings

The previous report (of `0c812c7`) had no finding; its two small corrections are accounted for here.

- C01 — repaired: "ReductiveGroups §5.1 for a central normal series of a unipotent group with quotients algebraic subgroups of `𝔾_a`, which in characteristic zero are trivial or `𝔾_a` (Milne, Remark 14.24(a), p.285, and 14.63, p.299)". No new problem introduced.
- C02 — not repaired: the two inherited gaps stand as on `main` (lines 23, 25, 279–301, 329, 510, 1389, 1391); written again as C01 above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.1 *Needs:* (changed): quotients of the central series are subgroups of `𝔾_a`, in characteristic zero trivial or `𝔾_a` | `U₃` over `ℚ`; `𝔾_a` over `𝔽_p` as control | `U₃ ⊃ U₁₃ ⊃ 1`: quotients `𝔾_a²`, `𝔾_a`. Char 0: proper subgroup of `𝔾_a` has dimension 0, étale, unipotent, so trivial. Char `p`: `α_p ⊂ 𝔾_a` proper, nontrivial | true as stated; the restriction to characteristic zero is needed |
| §4.1 body (unchanged, cited by the change): "Unipotent groups over `F` are split in characteristic zero" | `N_P` for `P` of type (2,1) in `GL₃` | `N_P ≅ 𝔾_a²`, series with quotients `𝔾_a`, `𝔾_a`; Milne 14.63 gives splitting for connected unipotent groups, and `N_P` is connected | supported by the new citation |
| Milne, Remark 14.24(a), p.285 | 2017 text, `milne` line 11884 | running head "b. Unipotent algebraic groups 285" at line 11851; the remark states the only algebraic subgroups of `𝔾_a` in characteristic zero | locator and statement agree |
| Milne, 14.63, p.299 | 2017 text, `milne` line 12417 | page marker 311, printed numbers offset by 12 (297 ↔ 285), so 299; states connected unipotent groups split in characteristic zero | locator and statement agree |
| ReductiveGroups §5.1 states the central series | README of ReductiveGroups at this head, lines 2463–2471 | "a central normal series with quotients subgroups of `𝔾_a`, hence is nilpotent (Milne, Proposition 14.21, p. 284)"; 14.21 at `milne` line 11847, printed p. 284 | states what §4.1 uses |
| Reference entry (added) | README line 1426 against the cached text's origin | same URL as the text read; locators as above; "used in §4.1" true | correct |
| Description, entry for this roadmap | diff of the folder against `main` (3 insertions, 2 deletions) | line 630: "Layer 5" → "§5.1 … (Milne …)"; consumer paragraph: "AG2.0" → "§AG2.0.9"; line 1426 added; no heading or declaration changed | every clause agrees |
| Headline `compactFinite_dense_locallyConvex` (file unchanged) | elaborated type | `CompactSpace K`, `T2Space K`, complete Hausdorff locally convex `E`, joint continuity all in the signature | as the README states |

The rows of the previous report for untouched statements stand as in the previous review, of `0c812c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | ReductiveGroups §5.1 (this pull request) | yes | yes | central normal series with quotients subgroups of `𝔾_a`; the characteristic-zero step is now cited to Milne |
| §4.1 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes, on `main` | yes | constant terms and cusp forms; unchanged since `0c812c7` |
| §4.1 | AdelicAlgebraicGroups §2.2 | yes | yes | quotient measures in stages; unchanged since `0c812c7` |
| §4.1 | AdelicAlgebraicGroups §3.1 | yes | yes | rational and minimal parabolics; unchanged |
| §4.1 | AdelicAlgebraicGroups §3.4 | yes | yes | compact unipotent adelic quotients; unchanged |
| §4.1 | AdelicAlgebraicGroups §3.5 | yes | yes | heights; unchanged |
| Downstream consumers | AutomorphicGaloisRepresentationsPartII §AG2.0.9 | yes | yes | "abbreviation for … §5.7's `rationalityField(π^∞)`"; consumer citation |

- Source locators checked against the text: 3 (Milne Remark 14.24(a), p. 285; 14.63, p. 299; Proposition 14.21, p. 284, for the cited supplier section). Seeded sample: none of its targets lies in a changed passage or in text citing one.
- Cross-roadmap citations resolved: the 7 of the table; ReductiveGroups, AutomorphicGaloisRepresentationsPartII, AdelicAlgebraicGroups and ArithmeticLocallySymmetricSpaces are unchanged between `0c812c7` and this head.
- Record check: no heading, layer or Lean declaration added, removed or retitled against the merge base; 8 layers on both sides.
- Other open pull requests changing this folder (#3027 at `b87a361`, #4856 at `4023b84`, #5417 at `0cf3975`): each merges with this head in this folder without conflict (trial merge); the description lists all three as "Also changed by" with no fixed order.
- Automatic checks: all passed (the bare `import Mathlib` note is not a remark). Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the single `sorry` warning (47:8); the file is unchanged since `main`, so no one-tactic probe was repeated. `#check`-level type read from the elaborated signature; nothing lost.
- Pull request text: title and description read in full from the live text (the description has no summary block); "against `main` it changes 87 READMEs" agrees with the diff (87 READMEs and 4 `Suggested.lean` files, the latter named in their folders' entries).

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheoryPartII; nothing shared (the change adds no object; no cited id is dropped by an open pull request and this pull request drops none here).

Source independence: changed passages only; 2 passages compared (the *Needs:* line of §4.1 and the reference entry) with 1 source (`milne`, at 14.21, 14.24 and 14.63), none shared beyond the standard terms "central normal series" and "algebraic subgroups of `𝔾_a`"; largest share Bernstein–Krötz, 22 of about 90 named locators (count carried from the earlier review); no layer added, removed or reordered, so contents not compared.

Research link: Layer 2's Casselman–Wallach globalization follows Bernstein–Krötz (2014); Flath factorization (§3.5) and Clozel's rationality theorem (1990, §5.7) feed the rationality argument of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, §7.1) that AutomorphicGaloisRepresentationsPartII §AG2.0.9 states. Rests on the README's references and §AG2.0.9 as read.

## Not verifiable

- Borel–Jacquet, §4.1, p. 194 (cited in §4.1, untouched): no readable copy, as in the previous review.
- Milne was read in the author's 2017 text, which the reference entry itself names as the version its pages refer to; the Cambridge printing was not compared.
- The description's totals (UNRESOLVED 3188 → 3142, the cycle counts) were not recounted.

## Source issues

- none

## For the human reviewers

- none

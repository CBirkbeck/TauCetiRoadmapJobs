# Review of AutomorphicFormsOnReductiveGroups (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. Both changed lines are citation pointers: §4.1 now cites ReductiveGroups §5.1 (cut from that roadmap's Layer 5 by this pull request) for unipotent groups, and the consumer paragraph cites AutomorphicGaloisRepresentationsPartII §AG2.0.9 for the specialization of §5.7's rationality field. Both sections exist at this head and state what the text says of them, the folder and both cited folders are unchanged since the head the previous review read, and the build and dependency check pass. Accepted with two small corrections, neither blocking: §4.1's characteristic-zero splitting step is not in the section it cites, and the two supplier gaps inherited from `main` remain. No format notes; nothing is left for a human to decide.

## C01 — §4.1 says unipotent groups split in characteristic zero, but ReductiveGroups §5.1 gives only a series whose quotients are subgroups of `𝔾_a`

In §4.1 (line 628) the text says "Unipotent groups over `F` are split in characteristic zero", and the changed *Needs:* line (line 630) cites ReductiveGroups §5.1 "for unipotent groups". §5.1 states the central normal series with quotients algebraic subgroups of `𝔾_a` (Milne, Proposition 14.21, p. 284). Passing to quotients isomorphic to `𝔾_a` needs the further fact that `𝔾_a` has no proper nontrivial algebraic subgroup in characteristic zero (Milne, 14.24 and 14.63, p. 299, read in the 2017 text); it fails in characteristic `p`, where `α_p ⊂ 𝔾_a`. No section §4.1 cites states it, and ReductiveGroups does not either. The former citation of the whole of Layer 5 had the same omission, so the change did not introduce it; narrowing the citation makes it visible.

One clause closes it, for example: "ReductiveGroups §5.1 for the central series of a unipotent group, whose quotients are `𝔾_a` in characteristic zero (Milne, 14.63)".

## C02 — Untouched text: README.md, §§2.1–2.2 and the supplier contracts still declare two supplier gaps inherited from `main`

`gap:banach-gfinite-density` (CompactGroups Layer 5; lines 25, 279–301, 510 and the "must provide" paragraph at line 1389) and `gap:reductive-enveloping-centers` (LieHighestWeight Layer 9; lines 23, 329 and the paragraph at line 1391) stand as on `main`; the change does not touch or affect them. The repair is the one for a new gap: state each in its supplier as a new section at the end of the layer whose subject it is and cite that section, or state it here if it is special to this roadmap. For a separate pull request; not blocking.

## Verified sound

Previous review (of this pull request at `233ef48`): no finding. Its C01 and C02 are not repaired at this head and are repeated above as C01 and C02; the folder, ReductiveGroups and AutomorphicGaloisRepresentationsPartII are byte-identical between `233ef48` and this head (`git diff --stat`: only AdicCoefficientsAndComparisons and EllipticCurveModularityTotallyReal changed).

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.1: unipotent groups over `F` split in characteristic zero | `U₃ ⊂ GL₃` over `ℚ`; characteristic `p` control | `U₃ ⊃ U₁₃ ⊃ 1`: quotients `𝔾_a²`, `𝔾_a`. Char 0: subgroups of `𝔾_a` are `0`, `𝔾_a`. Char `p`: `α_p ⊂ 𝔾_a` proper | true; step unsourced in §5.1 (C01) |
| Narrowing Layer 5 → §5.1 in §4.1's *Needs:* | §5.2 (radical descent), §5.3 (solvable groups) | §4.1 integrates over `N_P(F)\N_P(𝔸)` and a normal series only; no radical, torus or Lie–Kolchin input | nothing used is lost |
| §4.1 transitivity `(φ_P)_{Q∩M}` = `φ_Q` against the measure normalization | `U₃`, `Q = B ⊂ P` of type (2,1) | `N_Q = N_P ⋊ N_{Q∩M}`: masses `1·1 = 1` on `[N_Q]`; both sides integrate over `[N_Q]` with mass 1 | consistent |
| §4.1 locator: Beuzart-Plessis–Chaudouard–Zydor §2.5.10, p. 19 | arXiv v1 text | §2.5.10 opens on p. 19; defines `φ ↦ φ_Q` for `Q ⊂ P` by integration over `[N_Q]` | locator and statement agree |
| ReductiveGroups §5.1 locator: Milne Prop. 14.21, p. 284 | 2017 text | Prop. 14.21 on printed p. 284; 14.63 on printed p. 299 | correct |
| Consumer paragraph: §AG2.0.9 uses `fieldOfRationality` as the CM/totally real case of §5.7's `rationalityField` | §AG2.0.9 at this head | "abbreviation for … §5.7's `rationalityField(π^∞)`, specialized to `GL_n` over a CM or totally real field" | agrees |
| "imports scalar-conjugation compatibility and Clozel finiteness from §5.7" | §5.7 (lines 888–894) versus §AG2.0.9 | §5.7 defines `galoisTwist`, the stabilizer field and Clozel's theorem; §AG2.0.9 imports twist, its laws, `M_{σπ}=σ(M_π)`, Clozel finiteness | agrees |
| "coefficient comparison, trace consequences, compositum … later realization-field theorems are additional consumer results" | §AG2.0.9 body | coefficients of `P_v(π_v;X)` in `M_π`; traces in `ι⁻¹(M_π)`; common realization field left to AG2.6 | agrees |
| Headline `compactFinite_dense_locallyConvex` (file unchanged) | elaborated type | `CompactSpace K`, `T2Space K`, complete Hausdorff locally convex `E`, joint continuity all in the signature | as the README states |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | ReductiveGroups §5.1 (this pull request) | yes | yes, except the characteristic-zero step | central series with quotients subgroups of `𝔾_a`; C01 |
| §4.1 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes, on `main` | yes | constant terms and cusp forms |
| §4.1 | AdelicAlgebraicGroups §2.2 | yes | yes | homogeneous integration, quotient measures in stages |
| §4.1 | AdelicAlgebraicGroups §3.1 | yes | yes | rational and minimal parabolics |
| §4.1 | AdelicAlgebraicGroups §3.4 | yes | yes | compact unipotent adelic quotients within adelic reduction |
| §4.1 | AdelicAlgebraicGroups §3.5 | yes | yes | algebraic heights |
| Downstream consumers | AutomorphicGaloisRepresentationsPartII §AG2.0.9 | yes | yes | consumer citation |

- Source locators checked against the text: 3 (Beuzart-Plessis–Chaudouard–Zydor §2.5.10, p. 19, arXiv v1 line 866; Milne Prop. 14.21, p. 284, and 14.63, p. 299, iAG 2017 lines 11847 and 12417). Seeded sample: only §4.1 lies in a changed or affected passage; its Borel–Jacquet locator is under Not verifiable.
- Cross-roadmap citations resolved: the 7 of the table, at this head or on `main`.
- Record check: no heading, layer or Lean declaration added, removed or retitled since `66d1f26`; 8 layers on both sides.
- Other open pull requests changing this folder (#3027 at `a4ca767`, #4856 at `7ca2867`, #5417 at `0cf3975`): each merges with this head in this folder without conflict (`git merge-tree`); the conflicts of #3027 and #4856 with this pull request lie in other folders.
- Automatic checks: all passed (the bare `import Mathlib` note is not a remark). Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the single `sorry` warning (47:8); the file is unchanged since `main`, so no one-tactic probe was repeated.
- Pull request text: 87 files changed, all READMEs in the listed folders; the bullets "ReductiveGroups: 5 → 3" and "AutomorphicGaloisRepresentationsPartII … cites its sections by main's ids", with the general sentence on citations naming a single section, account for both changed lines here.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheoryPartII; nothing shared (the change adds no object; no cited id is dropped by an open pull request and this pull request drops none here).

Source independence: changed passages only; 2 passages compared (the two changed lines) with 2 sources (Milne iAG 2017, Beuzart-Plessis–Chaudouard–Zydor), none shared, both being citation pointers; largest share Bernstein–Krötz, 22 of about 90 named locators (count carried from the review at `233ef48`, README unchanged since); no layer added, removed or reordered, so contents not compared.

Research link: Layer 2's Casselman–Wallach globalization follows Bernstein–Krötz (2014); Flath factorization (§3.5) and Clozel's rationality theorem (1990, §5.7) feed the rationality argument of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, §7.1) that AutomorphicGaloisRepresentationsPartII §AG2.0.9 states. Rests on the README's references and §AG2.0.9 as read.

## Not verifiable

- Borel–Jacquet, §4.1, p. 194 (cited in §4.1): no readable copy; not in the sources cache, and the publisher's page for the Corvallis volume refuses the fetch (HTTP 403).
- Milne was read in the author's 2017 text, not the Cambridge printing; the numbering is assumed to agree.
- The description's totals (UNRESOLVED 3188 → 3142, the cycle counts) were not recounted.

## Source issues

- none

## For the human reviewers

- none

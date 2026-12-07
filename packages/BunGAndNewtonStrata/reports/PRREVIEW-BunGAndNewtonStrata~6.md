# Review of BunGAndNewtonStrata (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `f141f54`. The two changed lines in §1.41 and the one in the ReductiveGroupsPartII supplier contract replace §RG2.4.2 with §RG2.4.5. This follows the paragraph on rational surjectivity of the Kottwitz map, which this pull request moves word for word into ReductiveGroupsPartII RG2.4.5. No citation in this roadmap is left pointing at material that moved, and the dependency check, the elaboration and the automatic checks are clean. Accepted with no findings. There is one small correction, about untouched text, which does not block, and nothing is left for a human to decide beyond the usual note that the arrangement was not compared.

## C01 — Untouched text: the Kot97 entry in References links to a copy on a third party's course page

In `TauCetiRoadmap/BunGAndNewtonStrata/README.md`, References, line 1809, the link for Kottwitz's *Isocrystals with additional structure II* goes to a PDF in a teaching directory on another mathematician's page at unipi.it. That is not the author's or the publisher's copy, so a reader is sent to a copy that the project does not count as a legal source. ReductiveGroupsPartII already cites the same article by its journal data (Compositio Mathematica 109 (1997), 255–339, doi 10.1023/A:1000102604688). The entry could cite it the same way. This text is not part of this change, so the fix belongs in a separate pull request.

<details><summary>What was checked</summary>

- The previous review of this folder (of an earlier pull request) had no open findings, so there is nothing to carry over.
- The diff, read in full: §1.41 (the statement sentence and the first sentence of the proof outline) and the ReductiveGroupsPartII line under "From Tau Ceti roadmaps". Both now cite ReductiveGroupsPartII §RG2.4.5, *kottwitz-rational-surjectivity*. Its text at this head is the same as the text of RG2.4.2 at the merge base, apart from one *Needs:* label that lost its layer prefix because the cited paragraph moved into the same section.
- Passages affected by the change: every citation of ReductiveGroupsPartII in the README (31 lines) was checked against the seven paragraphs this pull request moves between RG2 sections (RG2.2.3→RG2.3.8, RG2.3.7→RG2.3.9 and RG2.4.5, RG2.4.2→RG2.4.5). The README cites none of the sections those paragraphs left. Its layer-level citations of RG2.3 (parahorics, Lang's theorem, still in RG2.3.7) and of RG2.4 (Iwahori–Weyl group, admissible sets, Cartan decomposition, and now RG2.4.5) still cover what they name. Its section citations RG2.0.4, RG2.1.5 and RG2.4.3 are unchanged in subject.
- Automatic checks on this head: all passed. The order of supply was checked across 51 roadmaps and 258 citations: every supplier this roadmap cites is on main, none comes later in the merge order, no two roadmaps cite each other, and the roadmap does not need to move in the order. `Suggested.lean` is unchanged and elaborates with `sorry` warnings only, at lines 102 and 131.
- Pull-request text: for this folder, the description's sentence on READMEs whose citation "follows the material it uses to its new number" and its ReductiveGroupsPartII entry for RG2.4.5 describe the change exactly. No heading, layer, statement or declaration is removed, and no supplier is added or dropped.
- Seeded sample: none of the 15 sampled sections is in the changed passages or affected by the change. The README flags no locator as unverified.
- Not verifiable: none of the changed passages carries a source locator.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §1.41: surjectivity `G(E) → (π₁(G)_I)^σ` is RG2 §RG2.4.5 | `G_m`; split `PGL_2`; `SL_2`; ramified norm-one torus, `p` odd | `G_m`: ℤ, `ord(ϖ)=1`. `PGL_2`: ℤ/2, `diag(ϖ,1)↦1`. `SL_2`: 0. Ramified `U(1)`: `(ℤ/2)^σ=ℤ/2`, `−1≢1 mod ϖ'` gives 1. RG2.4.5 first clause states it. | Pass; citation resolves at head (RG2 line 6308). |
| §1.41: the target differs from `π₁(G)_Γ` | unramified norm-one torus | `I` trivial, `σ=−1` on ℤ: `(π₁)_I^σ=0`, `π₁_Γ=ℤ/2`; `κ(T(E))=0`, `#B(T)=2` | Pass. |
| §1.41 proof outline: rational-point quotient from §RG2.4.5 | `GL_n`, `𝒢=GL_n(O)`; `PGL_2`, `PGL_2(O)` | `GL_n(E)/SL_n(E)GL_n(O) ≅ ℤ` by `ord det`, `π₁=ℤ`. `PGL_2`: quotient ℤ/2 by `ord det mod 2`, `π₁=ℤ/2`. Both equal RG2.4.5 second clause. | Pass. |
| Supplier contract (line 1783): RG2.4 includes the surjectivity "of §RG2.4.5" | base vs head of RG2 | base: label at RG2.4.2, line 5457; head: RG2.4.5, line 6308, inside Layer RG2.4; paragraph identical except one *Needs:* label prefix | Pass. |
| Affected citations of moved RG2 paragraphs | 7 moved labels; README citations of RG2.2.3, RG2.3.7, RG2.4.2 | citations of those three sections in README at head: 0, 0, 0. Lang's theorem RG2.3.7 (head line 4806); `X_*(T)_I`, `T(L)_0` in RG2.4.3 | Pass. |
| Headline `wittGL_isocrystal_classes` (unchanged) | `k=𝔽_p`, `n=1`, `V=(ℚ_p,p·)`, `b=p`; `c=p`, `c=p+p²`; `k=𝔽̄_p`, `c=up` | `𝔽_p`, `σ=id`: iso iff `c=p`; σ-conjugate iff `c=p`; `c=p+p²` false both sides. `𝔽̄_p`: `g/σ(g)=u` solvable, both true. | Pass. |
| Headline `wittGL_newton_classification` (unchanged) | `n=2`, `b=[[0,1],[p,0]]`; `n=1`, `s=(1/2)` | `Φe₁=pe₂`, `Φe₂=e₁`, `Φ²=p`: `r=2`, `a=(1,1)`, `s=(½,½)`, `den 2 ∣ 2`. `(½)`: `2∤1`, not a polygon. | Pass. |

- Source locators checked against text: 0 (the change touches none).
- Library declarations opened: none needed (`Suggested.lean` unchanged since the merge base; seven declarations, signatures unchanged).
- Cross-roadmap citations resolved at this head: ReductiveGroupsPartII §RG2.4.5 (twice), RG2.0.4, RG2.1.5 (its `kottwitz_surjective` is on `G(L)`, distinct from RG2.4.5 on `G(E)`), RG2.3.7, RG2.4.3; ReductiveGroupsPartII cites no section of this roadmap.
- Other open pull requests changing this roadmap (GRH goal, LMFDB goal, generated lists, citation ids, goal layers): each already has §RG2.4.5 at both changed places and merges cleanly with this head.
- Changes outside the folder: none beyond the folders named as this pull request's own.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, two `sorry` warnings (lines 102, 131).
- Dependency check output: `depcheck: 51 roadmaps, 258 edges, 0 problem(s)`.
- Overlap check: read IgusaVarietiesAndTorsionConcentration, HeckeStacksAndLocalShtukas, AdmissiblePairsAndPadicHodgeStructures (scope and ownership lines); the only object the change touches, rational surjectivity of `κ_G` on `G(E)`, is owned by ReductiveGroupsPartII RG2.4.5 and cited by EndoscopicTransferAndUnitaryTraceComparison and FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII without restatement; nothing shared.

Source independence: changed passages only; 3 changed lines compared, each a swap of a section id in a supplier citation, none a source locator or a paraphrase of a source; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the roadmap develops Kottwitz's B(G) and the Newton and Kottwitz invariants (Kottwitz 1997) toward the topology and stratification of Bun_G in Fargues–Scholze's geometrization of local Langlands; §1.41 is the centralizer surjectivity of Kisin 2017 and van Hoften 2024 used for mod p points of Shimura varieties. Rests on the README's overview and References.

## Not verifiable

- none in the changed passages (they carry no source locator).

## Source issues

- none

## For the human reviewers

- Not tested: this round compared only the changed passages; the layers were not compared with the contents of the most-cited source in this round nor in the previous one.

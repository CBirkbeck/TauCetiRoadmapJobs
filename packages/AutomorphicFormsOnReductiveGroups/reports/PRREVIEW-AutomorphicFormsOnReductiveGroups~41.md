# Review of AutomorphicFormsOnReductiveGroups (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The two changed lines are citation pointers. §4.1 now cites ReductiveGroups §5.1, the section this pull request cuts from that roadmap's Layer 5, which holds everything on unipotent groups that §4.1 uses. The consumer paragraph now cites AutomorphicGaloisRepresentationsPartII §AG2.0.9, the section on main that specializes §5.7's rationality field. Both resolve and say what the text claims. Accepted with two small corrections, neither blocking: one asks §4.1 to source the characteristic-zero splitting step, which the old Layer 5 citation also left unsourced, and one repeats the inherited supplier gaps. There are no format notes, and nothing is left for a human to decide.

## C01 — §4.1 says unipotent groups split in characteristic zero, but ReductiveGroups §5.1 gives only the series whose quotients are subgroups of `𝔾_a`

In §4.1 (line 628), §4.1 says "Unipotent groups over `F` are split in characteristic zero" and the *Needs:* line (line 630) cites ReductiveGroups §5.1 for it. §5.1 states the central normal series of a unipotent group whose quotients are algebraic subgroups of `𝔾_a` (Milne, Proposition 14.21, p. 284, read at the locator). The step from there to quotients isomorphic to `𝔾_a` uses the fact that `𝔾_a` has no proper nontrivial algebraic subgroup in characteristic zero (Milne, 14.24 and 14.63, p. 299). That fact appears in no section §4.1 cites, and nowhere in ReductiveGroups. In characteristic `p` it fails: `α_p ⊂ 𝔾_a`. The old citation of the whole of Layer 5 had the same omission, so this change did not introduce it.

One clause would close it, for example: "ReductiveGroups §5.1 for the central series of a unipotent group, whose quotients are `𝔾_a` in characteristic zero (Milne, 14.63)".

## C02 — Untouched text: the two supplier contracts inherited from `main` are still declared as gaps

This is untouched text (lines 23, 25, 279–301, 329, 510, and the two "must provide" paragraphs at lines 1389 and 1391). `gap:banach-gfinite-density` (CompactGroups Layer 5) and `gap:reductive-enveloping-centers` (LieHighestWeight Layer 9) stand as on `main`, and the change does not affect them. The repair is the same as for a new gap: state each in its supplier as a new section at the end of the layer whose subject it is and cite it, or state it here if it is special to this roadmap. LieHighestWeight §9.2, which line 329 already cites by its title, may already be that section for the second gap. For a separate pull request; not blocking.

## Verified sound

Previous review: the report read was of another pull request's head (#4856 at `53c2e8d`). It raised no finding. Its N01 concerns §4.8, a section this head does not contain. Its N02, the inherited gaps, is not repaired: it is untouched text and appears above as C02.

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.1: unipotent groups over `F` split in characteristic zero | upper unipotent `U₃ ⊂ GL₃` over `ℚ`; characteristic-`p` controls | `U₃ ⊃ U₁₃ ⊃ 1`, quotients `𝔾_a²`, `𝔾_a`: split. Char 0: subgroup of `𝔾_a` = zeros of an additive polynomial `cX`, so `0` or `𝔾_a`. Char `p`: `α_p ⊂ 𝔾_a` proper nontrivial | true; characteristic zero needed; step unsourced (C01) |
| ReductiveGroups §5.1 locator, Milne Prop. 14.21, p. 284 | iAG 2017 text | Prop. 14.21 on printed p. 284 (file page 296); 14.63 on printed p. 299 | locator correct |
| Narrowing ReductiveGroups Layer 5 → §5.1 in §4.1 | §5.2 (radical descent), §5.3 (solvable groups) | §4.1 integrates over `N_P(F)\N_P(𝔸)` only: no radical, torus or Lie–Kolchin step used | nothing used is lost |
| §4.1 Check 7 against the split series | `U₃(ℚ)\U₃(𝔸)` | fibres over `(ℚ\𝔸)²` (mass 1), fibre `ℚ\𝔸` (mass 1): total `1·1 = 1` | consistent |
| Consumer paragraph: §AG2.0.9 uses `fieldOfRationality` as the CM/totally real case of §5.7's `rationalityField` | §AG2.0.9 on `main` | "abbreviation for … §5.7's `rationalityField(π^∞)`, specialized to `GL_n` over a CM or totally real field" | agrees |
| Same, by Checks on both sides | trivial rank one; finite-order character of order `m` | §5.7: `ℚ`, `ℚ(ζ_m)`; §AG2.0.9: `ℚ`, `ℚ(ζ_m)` | agree |
| "imports scalar-conjugation compatibility and Clozel finiteness from §5.7" | §5.7 versus §AG2.0.9 | §5.7 owns `galoisTwist`, `twist_id`, `twist_comp` and Clozel's Théorème 3.13; §AG2.0.9 imports twist, laws, `M_{σπ}=σ(M_π)`, Clozel finiteness | agrees |
| "Its … coefficient comparison, trace consequences, compositum … later realization-field theorems" | §AG2.0.9 body | coefficients in `M_π`; traces in `ι⁻¹(M_π)`; compositum equality (Liu, Lemma 3.1.2); AG2.6 named as later | agrees |
| Headline `compactFinite_dense_locallyConvex` (file unchanged) | elaborated type | `CompactSpace K`, `T2Space K`, complete Hausdorff locally convex `E`, joint continuity all present | as the README states |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | ReductiveGroups §5.1 (this pull request) | yes | yes, except the characteristic-zero step | central series with quotients subgroups of `𝔾_a`, base change; C01 |
| §4.1 | ArithmeticLocallySymmetricSpaces ALS.F.6 | yes | yes | `f_P = ∫_{N(F)\N(𝔸)} f(ng)dn`, cuspidality, cusp forms |
| §4.1 | AdelicAlgebraicGroups §2.2 | yes | yes | quotient measures and their composition in stages |
| §4.1 | AdelicAlgebraicGroups §3.1 | yes | yes | minimal rational parabolic `P₀ = M₀N₀` and standard parabolics |
| §4.1 | AdelicAlgebraicGroups §3.4 | yes | yes | compactness of a unipotent adelic quotient, an owned input of its finite-volume target |
| §4.1 | AdelicAlgebraicGroups §3.5 | yes | yes | heights on Siegel sets |
| Downstream consumers | AutomorphicGaloisRepresentationsPartII §AG2.0.9 | yes, on `main` | yes | consumer citation |

- Source locators checked against the text: 2 (Milne, *Algebraic Groups*, Prop. 14.21, p. 284, and 14.63, p. 299; iAG 2017, lines 11847–11849 and 12417–12423). Seeded sample: none of the fifteen targets lies in a changed or affected passage. §5.7 is cited by a changed sentence and was compared with §AG2.0.9, not with its sources.
- Cross-roadmap citations resolved: the 7 of the table, plus this roadmap's citations into folders the pull request also changes. These are LieHighestWeight §§3.1, 7.1, 7.2, 9.2; NoncompactQuantumSymmetry M0 (Layer 3); ReductiveGroups Layers 1, 7. All resolve at this head.
- Record check: no heading, layer or Lean declaration added, removed or retitled since `66d1f26`.
- Other open pull requests changing this folder (#3027, #4856, #5417) keep `main`'s text on both changed lines. Their heads merge with this one in this folder without conflict (`git merge-tree`).
- Automatic checks: all passed (the bare `import Mathlib` note is not a remark). Dependency check: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the single `sorry` warning (47:8). The file is unchanged since `main`.
- Pull request text: 87 READMEs changed, as stated. The bullets "ReductiveGroups: 5 → 3" and "AutomorphicGaloisRepresentationsPartII … cites its sections by main's ids" account for both changed lines. No file outside the listed folders changes.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and AutomorphicSpectralTheoryPartII (scope and ownership, on `main`). The change adds no object. AutomorphicSpectralTheory cites §4.1 for disintegration, transitivity and conjugation, which §4.1 still states. Nothing is shared. No id this README cites is dropped by an open pull request, and this pull request drops none here.

Source independence: changed passages only; 2 passages compared (the two changed lines) with 1 source (Milne, iAG 2017), none shared, since both are citation pointers. Largest share Bernstein–Krötz, 22 of about 90 named locators. No layer added, removed or reordered, so contents not compared.

Research link: Bernstein–Krötz (2014) is the Casselman–Wallach globalization of Layer 2. Flath's factorization (§3.5) and Clozel's rationality theorem (1990, §5.7) are the inputs of the ACC+ (2023, §7.1) rationality argument that AutomorphicGaloisRepresentationsPartII §AG2.0.9 states on this roadmap's `rationalityField`. Rests on the README's sources and §AG2.0.9 as read.

## Not verifiable

- Milne was read in the author's 2017 version (iAG 2017), not the Cambridge printing; the numbering is assumed to agree.
- The description's totals (UNRESOLVED 3188 → 3142, cycles before and after) were not recounted.

## Source issues

- none

## For the human reviewers

- none

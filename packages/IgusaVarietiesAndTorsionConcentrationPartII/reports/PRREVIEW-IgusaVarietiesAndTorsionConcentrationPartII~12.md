# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `4276caa`: accepted, with no finding. The one changed line is the *Needs:* line of §11.4, which now cites AlgebraicModularFormsAndSerreWeights as "Layer 5, §5.10 «Deligne–Serre eigenvalue lifting»" where it had "R15.5, §5.10"; the change comes from `main`, the citation resolves, and §5.10 states what §11.4 uses. The out-of-date sentence of the description that the previous review raised is repaired. One small correction and two format notes remain, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — Three supplier gaps that the roadmap has on `main` stay declared

The README still asks its suppliers for three statements instead of citing sections that state them: base change and Galois representations for division-algebra unitary groups (AutomorphicGaloisRepresentationsPartII, Layer AG2.2), the discrete local comparison (Layer AG2.7), and parts (b) and (c) of the stable trace identity for `Res_{F⁺/ℚ}U(V) × T` (EndoscopicTransferAndUnitaryTraceComparison §§8.21, 6.25). All three are on `main` already and this pull request does not introduce them, so they do not block. The repair, here or in a later pull request, is the same as for a new gap: state each as a new section at the end of the supplier's layer and cite it, or state it in this roadmap if it is special to it.

## N01 — Untouched text: locators give line numbers of a text extraction

Many locators of the README carry line numbers of a text extraction that a reader of the published papers cannot resolve, for example "CS17 line 4244" in §11.4 and "Shin09 lines 570–575" in its route. Each already has its theorem or printed page beside it, so the line numbers can simply be dropped, in a separate pull request.

## N02 — The same supplier layer is cited in two forms

The *Needs:* line of §11.4 (line 524) now writes "AlgebraicModularFormsAndSerreWeights Layer 5, §5.10", while the route two lines above it (line 522), the Layer 11 dependencies (line 633) and the supplier contract (line 799) keep "R15.5, §5.10". Both resolve, since the supplier's Scope and ownership says that R15.5 names its Layer 5; one form throughout would spare a reader the lookup.

## Previous findings

The previous report (at `4276caa`) had no finding; its remarks at this head:

- C01 — repaired: the description now reads "Of the other open pull requests, only #4629 (below) conflicts with this one in that README; #4628, on `main`, changed a line there that this pull request also changes, and `main` is merged in."
- C02 — not repaired: three `gap:` slugs remain (5, 8 and 5 occurrences); on `main` already, written again as C01.
- N01 — not repaired: untouched text, written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §11.4 *Needs:* (line 524): AlgebraicModularFormsAndSerreWeights Layer 5, §5.10 «Deligne–Serre eigenvalue lifting» | supplier README at this head and on `main` | «Layer 5: Deligne–Serre eigenvalue lifting» and «5.10 Deligne–Serre eigenvalue lifting» both exist; Scope maps R15.1–R15.5 to Layers 1–5; this line equals `main`'s | citation resolves in both forms |
| §11.4(4), route: §5.10 applied to `O ⊗ H^{d_b}_c(…, ℤ_ℓ)_{𝔪^∨}` with `O` unramified, residue field `κ(𝔪^∨)` | hypotheses of §5.10; `κ(𝔪^∨) = 𝔽_{ℓ²}` | §5.10: DVR `O`, `M` finite free, arbitrary commuting family, eigenvalues `a_i ∈ κ`. Over `ℤ_ℓ`, `a_i ∈ 𝔽_{ℓ²}∖𝔽_ℓ` is no scalar of `𝔽_ℓ`; over `O` it is. Freeness from (2) | hypotheses met; the extension to `O` is needed, as the route says |
| §5.10's conclusion against what §11.4(4) claims | §5.11 of the supplier (`T = [[0,ϖ],[0,0]]`) | §5.10 lifts eigenvalues, not the eigenvector; §11.4(4) asks only for eigenvalues lifting `𝔪^∨ ∩ 𝕋^{S′_fin}` | no overclaim |

The rows for statements the change does not touch stand as in the previous review, of `4276caa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.4 | AlgebraicModularFormsAndSerreWeights Layer 5, §5.10 «Deligne–Serre eigenvalue lifting» | yes: «Layer 5: Deligne–Serre eigenvalue lifting», «5.10 Deligne–Serre eigenvalue lifting» | yes | eigenvalue lifting over a DVR for a commuting family on a finite free module; citation form changed by this head |
| §11.4 | IgusaVarietiesAndTorsionConcentration §§1.4, 1.6, 1.7, 1.8, 4.5 | yes: «1.4 Perfection of Mantovan’s tower», «1.6 Group actions, scalar kernel and stabilizers», «1.7 Igusa cohomology complexes», «1.8 Alternating cohomology and its `S`-unramified part», «4.5 Compact minimal-stratum concentration» | yes | §4.5 allows any subalgebra of `𝕋^S` and any finite `S ∋ p`, so `S ∪ {p}` and `𝕋^{S∪{p}}` are covered; untouched |
| §11.4 | EndoscopicTransferAndUnitaryTraceComparison §§6.3, 6.30 | yes: «6.3 A Hecke character extending the CM quadratic character», «6.30 Extensions of the CM quadratic character with minimal ramification» | yes | the `ϖ` of Case 2 and its ramification bound; untouched |
| §11.4 | IntegralHeckeAndGaloisDeterminants §§2.1–2.2 | yes: «2.1 Hecke images in the derived category», «2.2 Ghosts and local factors» | yes | finite Hecke image and local factors, giving the integral localization; untouched |
| §11.4 | ArithmeticLocallySymmetricSpaces ALS.4.9 | yes: «ALS.4.9 Localizing perfect Hecke complexes at a maximal ideal» | yes | the localized complex is a direct summand of a perfect complex; untouched |

- Change read: 1 line replaced in the README (the *Needs:* line of §11.4), identical to the line on `main`; `Suggested.lean` unchanged, so the one-tactic probes were not repeated.
- Record against the merge base: 36 changed lines, 0 headings removed or added, 4 layers kept, 0 Lean declarations changed.
- Cross-roadmap citations resolved at this head: 12 section headings in 5 roadmaps (table above).
- Seeded sample: of the 15 targets only §11.4 contains the changed line; it adds or changes no source locator, so none was re-opened.
- Dependency check: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head (one note about the bare `import Mathlib`, not a remark). Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 89, 104) and nothing else.
- Changes outside the folder: none outside the 51 roadmap folders the pull request names as its own.
- Description against the head: the bullet on this folder (§6.30 citations in §11.5 and Scope, AG2.3 kept, only #4629 conflicting, with a stated order) and "README files (51) and seven Lean files" agree with this folder.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; nothing shared anew. Deligne–Serre eigenvalue lifting is owned by AlgebraicModularFormsAndSerreWeights §5.10 and only cited here. No open pull request drops an id this README cites; #4629 conflicts with this README and the description orders the two; #5417 merges cleanly.

Source independence: changed passages only; the 1 changed line replaces a layer identifier and carries no wording from a source, so 0 passages needed comparing with the sources; largest share of locators CS17, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §11.9 is the genericity input of Liu–Tian–Xiao–Zhang–Zhu 2022 for Rankin–Selberg motives. Rests on the README's references and on CS17 as read.

## Not verifiable

- The proof of [Shin-BCU] Proposition 1.4, cited by part (c) of gap:unitary-torus-igusa-trace: not opened; part (c) is unchanged.
- The head of #4629 was not opened; that it conflicts with this README, and that #5417 does not, rests on the computed list of open pull requests that change this folder.
- The description's counts over the whole pull request (139 declarations, 106 units, 27 suppliers): they concern other folders and were not checked here.
- The pull request's branch has moved past `a3c0f35` since this head was taken; the later commits were not reviewed here.

## Source issues

- **Misprint** in CS17 at Theorem 5.5.7, p. 747: the source says base change away from `p` is applied to the `S`-unramified Igusa class; it should be base change away from `S`, as the proof uses; affects nothing.

## For the human reviewers

- none

# Review of GeometricSatakeAndFusion (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of 52 changed lines since `1fc077c`. The pull request's one new change in the folder is the *Needs:* line of §1.10, which now also cites AdicCoefficientsAndComparisons §L1.4, the section that constructs the comparison functor the text of §1.10 uses; this repairs the earlier small correction, and the cited section exists at this head and states what is used. The other changed lines are the generated progress and status files and the `core = true` key, all brought in by the merge of `main`. No finding. Accepted with one small correction and two format notes carried over (the correction and one note on text the pull request did not write), none blocking; one licence question for the human reviewers is carried over.

## C01 — Untouched text: README, Layer GS0, the two Dependencies paragraphs omit AdicCoefficientsAndComparisons, which §§0.1, 0.3, 0.6 and 0.28 cite

The Dependencies paragraphs of the two GS0 blocks (lines 426 and 960) do not name AdicCoefficientsAndComparisons, while the *Needs:* lines of §§0.1, 0.3, 0.6 and 0.28 cite its §L1.1. The layer-level record so misses an edge the section-level lines carry. It is so on `main` and the pull request does not affect it; a separate pull request could append "AdicCoefficientsAndComparisons §L1.1" to both paragraphs.

## N01 — The rewritten *Needs:* lines mix section ids with layer-plus-tag citations of other roadmaps

The lines the pull request rewrote cite AdicCoefficientsAndComparisons by section id, but still cite DiamondsAndVStacks as "D6, `pre-adic-topological-comparison`" and VStackSheavesAndLisseCategories as "VS1, `hyperbolic-localization`" (§VS1.4 at this head; "VS0, `artin-v-stack-definition`" is §VS0.1). Naming those sections by id would match the form the change adopts.

## N02 — Untouched text: README §1.3, line 1007, the shriek of `R(q⁻)^!` stands outside its code span

The second formula for the constant term reads `R(p⁻)_*R(q⁻)` followed by a bare "!", so the exceptional pullback of FS Corollary VI.3.5 displays as an ordinary pullback and an exclamation mark. Writing `R(p⁻)_*R(q⁻)^!` inside the span would fix it; it is so on `main`.

## Previous findings

- The previous review (of `1fc077c`) was an acceptance with no finding (no R01).
- Its C01 — repaired: the *Needs:* line of §1.10 now reads "…AdicCoefficientsAndComparisons §L1.1 (`char-p-scheme-diamond-and-comparison-functor`); AdicCoefficientsAndComparisons §L1.4; AdicCoefficientsAndComparisons §L3.5; …". The repair introduces no cycle and no new problem.
- Its C02 — not repaired, in text the pull request did not write: C01 above.
- Its N01 — not repaired: N01 above. Its N02 — not repaired, untouched text: N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.10 *Needs:* line, new item AdicCoefficientsAndComparisons §L1.4 | Heading and statement of §L1.4 at this head; `X=Spec k̄`, `Λ=ℤ/ℓ` | §L1.4 defines `c_X* : D̂(X_ét,Λ)→D_ét(X◇,Λ)`, torsion and adic; stalk of `c*Λ` at `Spd C→X◇` is `Λ` | The functor "the L1/L3 comparison" of §1.10 names | repairs earlier C01 |
| §1.10 statement (seeded), FS Corollary VI.6.7 | FS p. 214 read (FS line 8198); trivial group | FS: restrictions from `Spd O_C` to `Spd C` and `Spd k` are equivalences on `D^ULA`; trivial `G`: all three are `Perf(Λ)` | Supported; `k` algebraically closed since `C` is | — |
| §1.10 Check 3, trivial group over `Spd O_C` | `A=i_*Λ` on the closed point | generic restriction `0`, special restriction `Λ`; not locally constant, so not ULA by VI.6.5 | True; excluded from the equivalence | — |
| §1.10 Check 1, `G_m`, fixed weight | Weight-point section `[μ]` | `Λ` in degree 0 restricts to `Λ` on both fibres; perfect, locally constant | True | — |
| §1.10 locator "VI.7.4, pp. 217–219" | FS line 8284, between running heads 216 and 218 | Statement on printed p. 217: pullback in `S` perverse t-exact; `CT_B[deg]` t-exact for split `G` | Locator correct | — |
| No cycle through the new edge | *Needs:* of §L1.4 | §§2.1, 2.4, L1.1–L1.3, L0.1, L0.3, Mathlib, EnhancedDerivedSheaves, EtaleCohomologyFoundations, SchemeAndStackFoundations: none is this roadmap | Acyclic; dependency check 0 problems | — |
| Headlines: integral Satake equivalence, Zhu's rational Witt equivalence, trace comparison | Module docstring, unchanged | Each named not statable with its missing carriers; the file declares nothing | As at `1fc077c` | — |

The rows of the previous review for untouched statements stand as in that review, of `1fc077c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.10 | AdicCoefficientsAndComparisons §L1.1 | yes, at this head | yes: `X◇`, `X_perf◇≅X◇` | unchanged since `1fc077c` |
| §1.10 | AdicCoefficientsAndComparisons §L1.4 | yes, at this head ("The comparison functor") | yes: `c_X*` for torsion prime-to-`p` and adic coefficients, stalks, right adjoint | new item |
| §1.10 | AdicCoefficientsAndComparisons §L3.5 | yes | yes: proper support, perfections admitted | unchanged since `1fc077c` |
| §1.10 | AdicCoefficientsAndComparisons §L3.2 | yes | yes: full faithfulness of `c_X*` | unchanged |
| §1.10 | AdicCoefficientsAndComparisons §L3.1 | yes | yes: monoidality, pullback commutation | unchanged |
| §1.10 | EtaleDualityAndPerverseSheaves §2.2 | yes, at this head ("Exact functors and recollement") | yes: t-exactness and recollement | — |

- Change since `1fc077c`: `README.md` 1 line (§1.10 *Needs:*); `PROGRESS.md`, `STATUS.md` (generated, from `main`) and `metadata.toml` (`core = true`, from `main`; the roadmap is `math.NT`, a core area). Against the merge base the folder differs in 13 README lines only; no heading, layer or item removed, added or retitled.
- AdicCoefficientsAndComparisons since `1fc077c`: its changes lie in the opening text, the supplier table and Layer L2; §§L0.1–L0.4, L0.6, L1.1, L1.4, L3.1, L3.2, L3.5 are unchanged.
- Source locators read: 2 (FS Corollary VI.6.7, printed p. 214; Proposition VI.7.4, printed p. 217), with VI.6.5–VI.6.6 beside them. Of the seeded sample only §1.10 lies in the changed text.
- Dependency check: `depcheck: 114 roadmaps, 525 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Automatic checks: all passed.
- Elaboration of `TauCetiRoadmap/GeometricSatakeAndFusion/Suggested.lean`: exit 0, no message; the file is unchanged and declares nothing, so the `#check` inventory and the one-tactic probe have no candidates.
- The pull request's text: no sentence about this folder is contradicted. "In the other changed READMEs only citations change" covers the 13 lines; "91 READMEs and 15 `Suggested.lean` files and … the classification file" agrees with the diff against `main`; nothing outside the listed folders and that file is changed.
- Overlaps: no other open pull request changes this folder; no id cited here is dropped or defined only by an open revision; this pull request drops no id of this roadmap.
- Filed text: none found.

Overlap check: read HeckeStacksAndLocalShtukas, GeometricSatakeAndFusionPartII, SheafTheoreticSmithTheory; nothing shared. The change moves no ownership.

Source independence: changed passages only. The one changed passage is a list of roadmap citations and carries no source wording; the prose of §1.10 was set beside FS VI.6.5–VI.6.7 (1 passage, 1 source): none shared beyond standard terms. Largest share FS, 78 of 147 locators (as in the previous review). The diff adds, removes and reorders no layer, so the contents were not compared.

Research link: the headlines are the Fargues–Scholze geometric Satake equivalence over the Fargues–Fontaine curve (FS, 2021, Ch. VI) and Zhu's Witt-vector Satake equivalence (Zhu, 2014), with Bhatt–Scholze projectivity (BS, 2015) in GS0; IgusaVarietiesAndTorsionConcentration consumes them. Rests on the README summary and FS Ch. VI.

Scope: mainstream mathematics — headlines stated in Fargues–Scholze, Astérisque 466 (SMF, 2026), Zhu, Ann. of Math. 185 (2017), 403–492, and Bhatt–Scholze, Invent. Math. 209 (2017), 329–423; venues checked on the SMF sample, Project Euclid and the Stacks project bibliography. No cited author matches the pull request's author. The lowest rung (lattices, Demazure filtrations) is in Tau Ceti.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record for this folder's units: the fingerprint report could not be made at this head, so they were not compared.

## Source issues

- none

## For the human reviewers

- Licence (carried over, untouched by this change): the README's link for GL (References, Source GL) points to `rastrel.github.io/Lourenco/tubengbhd.pdf`; that host has not been confirmed as an author's page. An earlier review read the same text as arXiv:2204.05526v1.

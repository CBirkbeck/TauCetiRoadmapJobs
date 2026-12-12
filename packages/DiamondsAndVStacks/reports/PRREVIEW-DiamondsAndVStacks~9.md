# Review of DiamondsAndVStacks (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of 44 changed lines since `6f088b9`: the only files of the folder that changed are the generated `STATUS.md` and `PROGRESS.md`, which arrived with the merge of `main` and are identical to `main`'s; the README still differs from `main` in the *Needs:* line of D2.7 alone (it adds PerfectoidSpaces §P2.5), and `Suggested.lean` is `main`'s. That citation still resolves and still states what D2.7 uses, the supply is neither upward nor cyclic, and the file elaborates at the new pins. Accepted with no finding; one small correction and one format note, both on untouched text and neither blocking. Nothing is left for the human reviewers.

## C01 — Untouched text: `Suggested.lean` still states with `sorry` several theorems that the pinned Tau Ceti proves

The merge of `main` moved the Tau Ceti pin, and the folder's `STATUS.md` now records D0.5–D0.6, D0.8–D0.9, D0.11–D0.12, D0.20, D0.23 and parts of D1.2 and D1.7 as done. A reader of `TauCetiRoadmap/DiamondsAndVStacks/Suggested.lean` is told the opposite: `openCoversSplit_iff` (with `OpenCoversSplit`), `IsWLocalSpace.isHomeomorph_connectedComponentsMk`, `isFlasque_constantSheaf` and `exists_isCutoffCardinal_gt` are stated there with `sorry`, while the pin has `TauCeti.openCoversSplit_iff` and `TauCeti.IsWLocalSpace.isHomeomorph_connectedComponentsMk` (`TauCeti/Topology/Spectral/WLocal.lean`, the first with the same statement word for word), `TauCeti.Topology.isFlasque_constantSheaf` (`TauCeti/Topology/Sheaves/Flasque/ConstantSheaf.lean`, for a more general coefficient category) and `Cardinal.exists_isCutoff_gt` (`TauCeti/SetTheory/Cardinal/Cutoff.lean`, with `Cardinal.IsCutoff`). The pin also declares `spectralSpace_quotient`, `spectralSpace_inverseTopology`, `isSpectralSubmersion_limMap` and `t2Space_quotient_of_isClosed`; the README has no `*In Tau Ceti:*` line on any of these items.

The smallest repair keeps every README item with its statement, adds to each completed item a line `*In Tau Ceti:*` naming its declaration, and drops from `Suggested.lean` the statements the pin proves. This pull request changes one *Needs:* line of this roadmap and says so; the repair would equally fit a separate change, and the same text is on `main`.

## N01 — Untouched text: README, “How to read the build”, lines 66–72: many backticked names of this roadmap's own are declared nowhere

A reader who searches `TauCetiRoadmap/DiamondsAndVStacks/Suggested.lean` for `Geometry.O_isSheaf_v` (D2.7) or `Geometry.ORing` (D2.6) finds nothing; the paragraph at lines 66–72 makes this the rule (“a suggested name for a target specified in the README only”). In a separate pull request these names could be written in prose or without backticks. This pull request does not touch that text.

## Previous findings

- The previous review (at `6f088b9`) raised no finding and accepted; the README and `Suggested.lean` are identical at that head and at this one.
- Its format note N01 (own names in code font that no file declares) is not repaired; it lies in untouched text and is repeated above as N01.

## Verified sound

| Statement | Instances | Values computed on each side | Result | Change |
|---|---|---|---|---|
| D1.2 (i) ⇔ (ii), split covers iff a unique closed point per component, as `STATUS.md` now cites it | Sierpiński space; two-point discrete space; `Spec` of ℤ localised away from 2 and 3 | Sierpiński: one component, one closed point; the only open containing it is `X`, so every cover splits. Discrete: both sides true. Semilocal: cover `D(2), D(3)`, `X` connected, no member is `X`: no splitting; two closed points | ✓ both directions | — |
| D0.23 cutoff cardinals, as `STATUS.md` and `PROGRESS.md` cite them | `ℵ₀`; `ℶ_ω`; `κ` a beth fixed point of cofinality `ω₁` | `ℵ₀`: strong limit, cofinality `ℵ₀`, excluded. `ℶ_ω`: strong limit, cofinality `ℵ₀`, excluded (the non-example the text names). Fixed point: cofinality `ℵ₁ > ℵ₀`, strong limits `ℶ_{α+λ}` of cofinality `λ` below | ✓ | — |
| D2.7 separatedness through the §P2.5 maps (the pull request's one change to this README) | `R = K⟨T^{1/p^∞}⟩`, `f = T`; `R = 0`; `R = K[ε]/ε²` | `f ↦ 0` at `T^{1/p^n} ↦ 0`, `|f| = 1` at the Gauss point: not killed. `Spa = ∅`: `0 → 0`. Nonreduced: `ε ↦ 0`, injectivity fails; excluded since perfectoid rings are reduced | ✓ | — |
| §P2.5 as cited, on `main` after the merge | `(R, R⁺)` perfectoid Tate pair, no base field | §P2.5 still states the canonical morphism `(R, R⁺) → (k(x)^, k(x)^⁺)` for each `x`; the merge changed one *Needs:* line of PerfectoidSpaces §P6, not §P2.5 | ✓ | — |

The rows for untouched statements stand as in the previous review, of `6f088b9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D2.7 | PerfectoidSpaces §P2.5 | yes, on `main` (“P2.5 completed residue fields”) | yes: the morphism to the completed residue field of each point of a perfectoid Tate pair | the only supplier citation the pull request adds to this README |

- Change since `6f088b9`: `STATUS.md` and `PROGRESS.md` only (27 insertions, 17 deletions); both equal `main`'s files; the folder differs from `main` in 3 lines of the README.
- Library declarations opened at the Tau Ceti pin `f98bd9c` for the generated text and for C01: 4 compared statement by statement (`openCoversSplit_iff`, `IsWLocalSpace` and its homeomorphism, `isFlasque_constantSheaf`, `IsCutoff` with `exists_isCutoff_gt`), 6 more found by name in the modules the status file links.
- Citations resolved: PerfectoidSpaces §P2.5 on `main`; the six other places of this README that cite §P2.5 and its supplier contract row are unchanged.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DiamondsAndVStacks/Suggested.lean` exits 0 with 21 `declaration uses sorry` warnings and nothing else, at the new pins; no `set_option`, no `variable` block. No one-tactic probe: no declaration added or changed.
- Dependency check output: `depcheck: 37 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head.
- Pull request text: “DiamondsAndVStacks D2.7 (adds PerfectoidSpaces §P2.5)” and “PELModuli, DiamondsAndVStacks and ShimuraVarieties are changed in these lines only” agree with the folder's difference from `main`. Every file the pull request changes against `main` lies in a roadmap folder it owns or in a family index. One other open pull request changes this roadmap (the marking of the core roadmaps); the two heads merge cleanly.
- Seeded sample: its 15 targets lie outside the changed passages, so none was reopened; no source locator is added or changed. Record: no heading, layer, item or Lean declaration removed, renumbered or retitled.

Overlap check: read PerfectoidSpaces, PerfectoidTowers, DiamondsAndVStacksPartII, DiamondEtaleCohomology (main) and AdicSpacesPartII (open); the perfectoid completed residue field is owned by PerfectoidSpaces §P2.5 and cited here; nothing else shared by the changed passages.

Source independence: changed passages only; the change since `6f088b9` is generated status text and no source wording, so 0 passages compared with 0 sources; largest share [ECD], 318 of 408 bracketed locators; contents not compared (no layer added, removed or reordered).

Research link: D2.7 is the v-descent theorem of Scholze, Étale cohomology of diamonds (2017, Thm 1.2 and Thm 8.7); the diamond functor follows Scholze–Weinstein, Berkeley lectures (2020); DiamondEtaleCohomology builds on these. Rests on the README's summary and reference list.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

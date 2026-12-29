# Review of AbelianSchemesAndArithmeticModuli (pull request #9835 at 0cb9f20)
**Verdict:** accepted

**Summary.** An incremental re-review of the 66 lines changed since `6b51b47`: accepted, with no finding. All 66 lines come from the merge of `main` (the path of Tau Ceti's kernel module, now `GroupScheme/Kernel/Basic`, in seven places of the README, and the generated progress and status files); the pull request's own text in this folder, the 42 lines of A4.15 and its list entries, is line for line what the previous review read. The renamed path is right at the pin, and the dependency check, the section check and the elaboration pass. One small correction (a sentence of the description) and one format note remain, neither blocking; nothing is left for a human to decide beyond final approval.

## C01 — The description says the diff is confined to the roadmap and five supplier READMEs, but the pull request also adds a fingerprint-change record

The Validation paragraph of the description still ends “the diff is confined to this roadmap and the five supplier READMEs listed above”. At this head the pull request also adds `goals/fingerprint-changes/NeronModelsAndSemistableAbelianVarieties-148afb1f.toml`, which classifies, among others, the 18 units of Layer A4 of `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md` whose fingerprints move with the sentence added to the layer's Dependencies. A reader of the description does not learn that existing units are re-fingerprinted. The sentence would be right as: “the diff is confined to this roadmap, the five supplier READMEs listed above and the fingerprint-change record `goals/fingerprint-changes/NeronModelsAndSemistableAbelianVarieties-148afb1f.toml`, which classifies as editorial the units of the suppliers whose fingerprints the added list lines move”.

## N01 — Introduce the Frobenius roots in A4.15's first Check

In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, the first Check of A4.15 (line 2416) uses `α`, `ᾱ` and `qα⁻¹ = ᾱ` without saying what they are. Introduce them as the roots of `X² − aX + q`, with `a = q + 1 − #E(𝔽_q)`.

## Deferred findings

- D01 — stands

## Previous findings

The previous report has no finding (R); its small correction and format note are accounted for here.

- C01 — not repaired: the description still reads “the diff is confined to this roadmap and the five supplier READMEs listed above”; written again as C01.
- N01 — not repaired: the first Check of A4.15 still uses `α`, `ᾱ` unintroduced; written again as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A1.7 torsion restriction, which cites `TauCeti.GroupScheme.isPullback_kernel_left` in the renamed module `GroupScheme/Kernel/Basic` (README lines 617–621) | `n = 0`, `n = 1`, `n = −n` | Pinned theorem: kernel is the pullback of `f` along the identity section. `f = [0]`: fibre is `A`; `f = [1]`: fibre is the zero section `S`; `[−n] = [−1]∘[n]`, same fibre as `[n]`. | README's `A[0] = A`, `A[−n] = A[n]` agree with the declaration; path right | none |
| “Relative kernels use `kernelBaseChangeSchemeIso` and `isPullback_kernel_left` from `TauCeti.AlgebraicGeometry.GroupScheme.Kernel.Basic`, on `Grp (Over S)` over any scheme” (line 5148) | the declarations at the pin | Both declared in `TauCeti/AlgebraicGeometry/GroupScheme/Kernel/Basic.lean`, for `G H : Grp (Over S)`, `S T : Scheme`, no hypothesis on `S`; no file `GroupScheme/Kernel.lean` exists at the pin. | sentence true at the pin; the old path would point nowhere | none |
| A4.15 first Check (N01) | `E: y² = x³ − x` over `𝔽₃` | `#E = 4`, `a = 0`, roots `±i√3`, `αᾱ = 3 = q`, `qα⁻¹ = ᾱ`; untwisted eigenvalues of absolute value `3^(−1/2)`. | Check true; symbols unintroduced | N01 |

The rows of the previous reviews for the untouched statements, A4.15 and its list entries included, stand as in the previous review, of `6b51b47`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A4.15 | EtaleCohomologyFoundations §F.0.4 | yes, on main, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, heading at line 423 | yes | Unchanged since the previous review: étale topological invariance for every universal homeomorphism, with finite coefficients. |
| A3.1 | SchemeAndStackFoundations §1.15 | yes, on main and at this head, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, heading `### 1.15 Torsors, torsor classes and the multiplicative group` | yes | A3.1's line changed only by `main`'s module path `GroupScheme/Kernel/Basic`. §1.15 defines `IsTorsor G P` for fppf torsors under `G` flat and locally of finite presentation; `ker f` is finite locally free, so the use (`f` an fppf torsor under `ker f`) is covered. The pull request's additions to that README (§3.9 and list lines) do not touch §1.15. |
| A3.1 | SchemeAndStackFoundations §4.12 | yes, on main and at this head, same file, heading `### 4.12 Generic flatness, flattening, domination and Chow's lemma` | yes | `generic_flatness`: finite type over an integral base gives a dense open of flatness; A3.1 applies it to `f_{K̄}` with integral target `B_{K̄}`. Untouched by the pull request. |

- Change set: the folder's diff since `6b51b47` is 14 lines of `README.md` (seven replacements of the path `GroupScheme/Kernel` by `GroupScheme/Kernel/Basic`), 9 added lines of `PROGRESS.md` and the regenerated `STATUS.md`; all of it is `main`'s text. The pull request's own diff against the merge base `c622521` (42 added lines, none removed) is identical, line for line, to its diff against the earlier merge base at `6b51b47`.
- Library declarations opened: `TauCeti.GroupScheme.isPullback_kernel_left` and `TauCeti.GroupScheme.kernelBaseChangeSchemeIso`, both in `TauCeti/AlgebraicGeometry/GroupScheme/Kernel/Basic.lean` at the pin; the directory `GroupScheme/Kernel/` holds `Basic.lean` and `Finite.lean`.
- Sources: 0 source locators in the changed lines; none of the seeded targets falls in changed or affected text; no locator is flagged unverified in them.
- Citations: the six citations of A4.15 in `TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md` stand at lines 123, 577, 597, 624, 920 and 1131, and its §2.8 at line 564; EtaleCohomologyFoundations §F.0.4 is on main.
- Record: all 8 layers and every id stand; no heading removed, one added (A4.15); no Lean declaration added, removed or restated. `metadata.toml` has `core = true`.
- Fingerprints: the record file is unchanged since `6b51b47`; the 18 units of this folder (Layer A4, A4.1–A4.14 with A4.5a, A4.7a and A4.CR.7.2) are recorded and read as editorial, each moved only by the Dependencies sentence scoped to A4.15: editorial is right.
- Automatic checks: every worker check passed, the targeted build and the supplier-gap check included; none set aside. Dependency check, run again: `depcheck: 168 roadmaps, 1152 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with 21 `sorry` warnings and no other diagnostic; no declaration changed, so no signature or padding probe was owed. Changes outside the pull request's own folders and its fingerprint-change record: none.
- Filed text: none found.

Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory; nothing shared with the changed lines. The two additions numbered A4.15 (this pull request and #9836) are the deferred D01; the description states the order, and it also places this pull request after #9810 and before #9838 in this folder.

Source independence: changed passages only; the 7 changed README passages are module paths and carry no prose of a source, so 0 passages were comparable with 0 sources; the changed lines carry 0 source locators; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The README's degree-one realizations supply arithmetic Galois representations and abelian L-functions; Milne (1986/2022), §§15–16 and 19, gives the cohomology, pairing and zeta-function connection. A4.15 supplies NeronModelsAndHeightsPartII §2.8's local-factor comparison. This rests on the README's Summary, the consumer's statement and the source text.

Scope: mainstream mathematics — the added A4.15 is J. S. Milne, Abelian Varieties, Theorem 15.1 and Remark 15.5, in Cornell–Silverman (eds.), Arithmetic Geometry, Springer, 1986, pp. 103–150 (venue read in the author's 2022 revision, numbering unchanged); field algebraic geometry; no cited author matches the pull request's author; serves L-functions of abelian varieties.

## Not verifiable

- none within the changed and affected passages.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none

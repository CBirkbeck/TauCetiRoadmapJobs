# Review of AutomorphicLFunctionsAndLocalFactors (pull request #4856 at 4276caa)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 README lines changed since `e022175`: they come from a merge of `main` and are word for word `main`'s text, re-pointing AL.2.2.1 and two supplier-contract lines to AdelicAlgebraicGroups §§1.2, 1.5, 4.5, 5.2, 5.5 and AnalyticNumberTheoryPartI §§0.29a–0.29c. Every cited section exists at this head and states what AL.2.2.1 uses, so there is no finding. Three format notes are carried, none blocking, and no small correction. One point stays with the human reviewers: Rudnick–Sarnak 1996 could not be read.

## N01 — Two open pull requests add an §AL.3.9.7 to this README

This pull request adds §AL.3.9.7 as the Rankin–Selberg analytic card, and #3027 adds an §AL.3.9.7 for the local converse theorem for `GL(n)`. The second to merge renumbers its addition and its citations. The same holds for AlgebraicModuliForArithmeticGeometry §7.10.3 (with #5289) and SmoothRepresentationsOfLocalGroups §SR.5.4 (with #5277). (Carried.)

## N02 — The third Check of AL.3.1.4 restates the definition

For `k=1` the unit defines `ϑ(W,W′)=W(1)conj(W′(1))`, and the Check (line 1366) arrives at the same equation, so no wrong form of the Fourier identity fails it. The case `k=2` would: Fourier inversion for the self-dual measure gives `|t₁/t₂|⁻¹W(t)conj(W′(t))`, and a measure `ζ_F(1)da/|a|` on `F^×` would be off by `ζ_F(1)`. (Carried.)

## N03 — "Regular characters" is not defined in AL.3.1.4

The third API bullet (line 1360) speaks of "the open set of regular characters" of `N_ab`; a clause would fix the meaning (the characters nontrivial on every simple root group, that is, the `ψ_t`). (Carried.)

## Questions for the author

- The Source lines of AL.3.3.9 and AL.3.6.4 cite the published article of Rudnick–Sarnak with the locators "Appendix §5.2, (5.4)–(5.14), Lemma 5.1". Are these the numbers of the published version? The article is behind a paywall and I could not read it. (Carried.)

## Previous findings

The previous report (of `e022175`) had no finding and no small correction. Its remarks:

- N01, N02, N03 — not changed; carried above as format notes.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.2.2.1 | AdelicAlgebraicGroups Layers 0–1 | yes (Layer 0 restricted Haar products; Layer 1 adelic points, §1.1 integral models) | yes | restricted products and integral embeddings |
| AL.2.2.1 | AdelicAlgebraicGroups §1.2 | yes, "Restricted-product realization" | yes | product of coefficient rings, `S`-adele union |
| AL.2.2.1 | AdelicAlgebraicGroups §1.5 | yes, unit "Compact open subgroups and product levels" | yes | |
| AL.2.2.1 | AdelicAlgebraicGroups §5.2 | yes, unit *number-field-congruence-levels* | yes | defines `K₁(N)` by `c∈NÔ_F`, `d−1∈NÔ_F` for a nonzero ideal of any number field; compact open; over `ℚ`, `N=(n)` gives the natural-number levels |
| AL.2.2.1 | AdelicAlgebraicGroups §5.5 | yes, unit *local-congruence-levels* | yes | defines `ι_v` (identity away from `v`), local levels as comaps, proves the global level-one group is the product of the local ones, full at `v∤N` |
| AL.2.2.1 | AdelicAlgebraicGroups §4.5 | yes, "Degree of a Hecke correspondence" | yes | `UgU` as `[U:U∩gUg⁻¹]` cosets; Check gives `p+1` for `diag(p,1)` |
| AL.2.2.1 | LocalFieldsRamification layer 0 | yes (completed roadmap, "Layer 0: complements on the native carriers") | yes | line otherwise unchanged |
| owned-elsewhere list, AL.2.5.2 | AnalyticNumberTheoryPartI §§0.29a–0.29c | yes: pairing imaginary zeros, nonnegative coefficients, strict positivity of derivatives | yes | §0.29c is the third unit of the paired Hadamard theorem |
| supplier contracts, AdelicAlgebraicGroups entry | §§5.2, 5.5 | yes | yes | agrees with AL.2.2.1 |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.2.2.1 (changed): `U₁=∏_v K₁(P_v^{n_v})` is the supplier's `K₁(N)`, `N=∏P_v^{n_v}` | `K=ℚ`, `N=12`; `N=𝒪_K`; `v∤N` | `N𝒪_2=4ℤ₂`, `N𝒪_3=3ℤ₃`, `N𝒪_p=ℤ_p` otherwise: factors `K₁(4)`, `K₁(3)`, `GL₂(ℤ_p)`; unit ideal gives `GL₂(Ô)`; both sides agree with §5.5's entry description | true | none |
| AL.2.2.1 (changed): `ι_v` sends `localK1(K_v,n_v)` into `U₁` | `g=[[1,1],[0,1]]` at `v`; `g=[[1,0],[1,1]]`, `n_v=1` | upper unipotent: `c=0`, `d−1=0`, in; lower: `c=1∉P_v`, out; same as the Checks of §5.5 and of AL.2.2.1 | consistent in both roadmaps (last-row convention) | none |
| AL.2.2.1 (cited by changed text): `q+1` cosets of `U t_v U` | `q=2`; `K=ℚ`, `p` | `2+1=3` representatives; supplier §4.5 Check: index `p+1` | agree | none |
| AL.3.5.1, Check for the theta-Mellin formula (seeded sample) | `n=2`, `|det g|=3`, `θ₀=5`, `|a|=2`, `η=1`, `s=1` | with `|a|^(ns)`: `3·5·2²=60`; with `|a|^s`: `30` | Check true; source has `|a|^(ns)`, `Re(s)>1`, `η` unitary idele class character (CogdellColumbia lines 251–268, §1.1.3; continuation on the page with running head 5) | none |

The rows for the untouched statements of the folder stand as in the previous review, of `e022175`.

- Changed passages: 6 lines added, 4 removed, all in `README.md` (AL.2.2.1 body, Source and Needs lines; one owned-elsewhere bullet; one supplier-contract sentence). Each added line is identical to a line of `main`'s README: the change arrived by a merge of `main`, and the pull request's own change to the folder is still 282 insertions and 8 deletions. No Lean statement changed.
- Cross-roadmap citations resolved at this head: 9 (table above). Library declaration opened: `Matrix.GeneralLinearGroup.upperRightHom` (`Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/FinTwo.lean`), an `AddChar R (GL (Fin 2) R)`.
- Source locators checked against the text: 1 (the seeded sample); the README flags none as unverified.
- Dependency check: `depcheck: 37 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gave 14 `sorry` warnings and no error or other warning.
- Title and description against this head: the changed lines are `main`'s, so they are no change of this pull request and the description need not state them; no sentence about this roadmap is contradicted. No change outside `TauCetiRoadmap/`.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII as in the previous rounds (the change touches no ownership); nothing shared. The number-field levels `K₁(N)` and their local factors are owned by AdelicAlgebraicGroups §§5.2, 5.5 and cited here. No cited id is dropped by an open pull request and this one drops none; #2772 and #5417 merge cleanly.

Source independence: changed passages only; 3 changed passages compared (they cite no external source beyond the unchanged Bushnell–Henniart and Casselman locators) and 1 locator read (CogdellColumbia §1.1.3), with 1 source, none shared. The arrangement was not compared: no layer is added, removed or reordered.

Research link: AL.3's self-pair positivity (AL.3.6.4) and prime-twist functional equation (AL.3.3.10, AL.3.9.7) are the inputs Luo–Rudnick–Sarnak (1995, §2 and Lemma 2.1) use toward Selberg's eigenvalue conjecture, citing Rudnick–Sarnak (1996) for ramified primes. This rests on the source as read and on the README's Source lines.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika 1983, Theorem 3.1 (AL.3.3.10): paywalled and settled as cited by its locator alone.
- Rudnick–Sarnak 1996, Appendix §5.2, (5.4)–(5.14), Lemma 5.1 (AL.3.3.9, AL.3.6.4): no legal copy.
- Bushnell–Henniart §7.2 and Casselman pp.302–303 in the Source line of AL.2.2.1: the line changed only in its AdelicAlgebraicGroups citation; these two texts were not opened this round.
- The conflicts of this README with the heads of #3027, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 are taken from the computed overlap of the heads; none was opened this round.

## Source issues

- none

## For the human reviewers

- Not tested: Rudnick–Sarnak 1996 (README Source lines of AL.3.3.9 and AL.3.6.4, and the reference list) has no legal copy available here; those two units were not compared with its wording or its numbering.

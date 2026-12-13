# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 30 lines changed since `f9436a3`. Accepted, with no finding, no small correction and two format notes, which do not block. The change rewrites the supplier ids in fifteen `*Needs:*` lines to the form the suppliers' headings carry (it arrived with a merge of `main`, and the README still differs from `main` by the same 53 lines); every rewritten citation resolves to a heading at this head that states what the section uses, and no statement changed. Two points are left for the human reviewers, carried from the previous review.

## N01 — In §10.26a (line 4055), "the constituents of `V−(dim V)·1`" has no constituents when `V` is a sum of trivial characters

Carried unchanged. Read as a virtual representation, `V−(dim V)·1` is then zero, so "the largest break" is a maximum over nothing; with `V=1` and `χ` unramified the conclusion `(V⊗χ)^{I_F}=0` would fail. The *Hypotheses* paragraph and the first Check fix the intended reading. Wording such as "the largest break of the constituents of `V` and of the trivial character" would say it in the statement.

## N02 — The same supplier sections are now cited under two id styles

The fifteen rewritten `*Needs:*` lines cite `AutomorphicSpectralTheory` §6.10, `PerfectoidSpaces` Layers P1–P2 and §§P5.1–P5.12, and `DiamondsAndVStacks` §D6.9, while untouched lines keep the earlier forms: `AS.6.9`, `AS.6.18–AS.6.19`, `AS.6.10`, `AS.4`, `AS.6` (lines 589, 817, 966, 5459, 5461), `PerfectoidSpaces` Layers 1–2 and §§5.1–5.12 with `DiamondsAndVStacks` §6.9 (lines 4948, 5534). A reader can still find each section, but the supplier's headings read `6.9`, `P5.1`, `D6.9`; one form throughout would match them. (`ClassFieldTheory` §2.4 at lines 92, 565, 5498 and 5515 beside the new §C.4 at line 100 is covered by that roadmap's table of former section numbers, which sends §2.4 to C.4.)

## Previous findings

The previous review (of `f9436a3`) had no finding and no small correction; its format note is accounted for here.

- N01 (§10.26a, constituents of `V−(dim V)·1`) — not repaired: line 4055 unchanged; raised again as N01.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / supplier or source) | Result | Change |
|---|---|---|---|---|
| §1.2 Tate–Nakayama for a torus, `Ĥ^i(Γ,X_*(S)) ≅ Ĥ^{i+2}(Γ,S(E))`, whose *Needs:* now cites ClassFieldTheory §C.4 | `S=R¹_{E/F}G_m`, `Γ=ℤ/2`, `F` local; `S=R_{E/F}G_m` | Sign lattice: `N=1+σ=0`, `ker N=ℤ`, `(σ−1)ℤ=2ℤ`, `Ĥ⁻¹=ℤ/2`; right side `H¹(F,S)=F^×/NE^×≅ℤ/2`. Induced lattice `ℤ[Γ]`: `Ĥ^i=0`, `H¹=0` | agree; C.4 states the theorem for `M` with `Tor₁^ℤ(M,C)=0`, which a free `X_*(S)` satisfies | none |
| §§4.3b, 4.5a, 11.0b: weighted orbital integrals, now cited as AutomorphicSpectralTheory §6.10 | `M=G`; rank one | §6.10: `M=G` gives weight 1 and `J_G=|D|^{1/2}O_γ`; rank one `v_M(x)=r·vol`. README §4.3b Check for `H=M′`: `S^{M′}_{M′}=J^{M′}_{M′,M′}`, weight 1 | consistent: the cited section is the weighted integral the three sections extend | none |
| §§12.8, 12.13, 12.21: finite-stage descent, now cited as PerfectoidSpaces §§P5.1–P5.12 | heading range against the supplier | P5.1 "completed direct limit of a cofiltered system", P5.12 "finite-stage descent along cofiltered limits"; Layer P7 "tilde-limits and Frobenius-controlled towers" | range and gloss agree | none |
| §10.26a hypothesis (untouched) | `V=1`, `χ` unramified | `V−(dim V)·1=0`: no constituents; `(V⊗χ)^{I_F}=V≠0` | wording, fixed by the Hypotheses paragraph | N01 |

The diff changes no statement. The rows of the previous reviews for untouched statements stand as in the previous review, of `f9436a3`.

Supplier citations of the changed lines, each resolved at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | ClassFieldTheory §C.4 and Layer 0, item 4 | yes: "C.4 Tate's theorem and its Tate–Nakayama generalization"; the table of former numbers maps "Layer 0, item 4" to the bullet *The Tate–Nakayama theorem* | yes, with the `Tor₁` hypothesis, which a free `X_*(S)` meets | was §2.4 |
| §1.2 | ClassFieldTheory Layers 3, 6, 10, 11 | yes: "Layer 3: Tate's theorem for a class formation", "Layer 6: the local class formation and finite local reciprocity", "Layer 10: global carriers, the Brauer sequence, and the sum of local invariants", "Layer 11: the global class formation and global Artin reciprocity" | yes | unchanged in the line |
| §1.2 | ProfiniteCohomology Layers 9, 12 | yes: "Layer 9: the Galois interface: Hilbert 90 and Kummer theory", "Layer 12: the graded cup product in all degrees" | yes | unchanged in the line |
| §1.2 | ReductiveGroups Layer 4 | yes: "Layer 4: Jordan decomposition, diagonalizable groups, tori" | yes | unchanged in the line |
| §1.2 | ReductiveGroupsPartII §§RG2.5.1–RG2.5.2 | yes: "RG2.5.1 the dual group and its Galois action", "RG2.5.2 the L-group and its functoriality" | yes | unchanged in the line |
| §1.2 | ArithmeticGaloisDuality §R02.4.3 | yes: "R02.4.3 Poitou–Tate duality" | yes | unchanged in the line |
| §1.12 | ReductiveGroupsPartII §RG2.1.5, §RG2.3.7, §RG2.4.2, §RG2.4.5 | yes: "arithmetic invariants: π₁, z-extensions and the Kottwitz homomorphism", "Lang's theorem and lifting", RG2.4.2 holding *kottwitz-quotient*, RG2.4.5 holding *kottwitz-rational-surjectivity* | yes | only the roadmap's name was added before three ids |
| §4.3b | AutomorphicSpectralTheory §6.10 | yes: "6.10 Weighted orbital integrals" | yes | was `AS.6.10` |
| §4.5a | AutomorphicSpectralTheory §6.10 | yes | yes | was `AS.6.10` |
| §4.5a | ReductiveGroupsPartII §RG2.3.6 | yes: "RG2.3.6 Moy–Prasad filtrations" | yes | |
| §4.10a | AutomorphicSpectralTheory Layer 6 | yes: "Layer 6: Paley–Wiener theory and trace distributions" (§6.16 is the invariant trace formula) | yes | was `AS.6`; a seeded target, of which only this line changed |
| §4.10a | SmoothRepresentationsOfLocalGroups §SR.4.1 | yes: "SR.4.1 The Satake transform and isomorphism" | yes | unchanged in the line |
| §11.0b | AutomorphicSpectralTheory §6.10 and §6.15 | yes: "6.15 Invariantization by Levi recursion" | yes | |
| §11.0c | AutomorphicSpectralTheory §6.6 and §§6.12–6.16 | yes: "6.6 Coarse trace formula", "6.12 Fine geometric expansion" to "6.16 Invariant trace formula" | yes | |
| §11.0e | AutomorphicSpectralTheory Layer 4 | yes: "Layer 4: Automorphic spectral completeness" | yes | |
| §11.0f | AutomorphicSpectralTheory §§1.2–1.15a and Layer 4 | yes: "1.2 Eisenstein series in the convergence chamber" to "1.15a Fredholm continuation of Eisenstein series" | yes | |
| §11.0f | AutomorphicLFunctionsAndLocalFactors AL.3 and AL.3.9.5–AL.3.9.6 | yes: "Layer AL.3: Rankin–Selberg theory and function-field factors", "AL.3.9.5 The `GL(n)` converse theorem with twists through rank `n−1`", "AL.3.9.6 … through rank `n−2`" | yes | unchanged in the line |
| §11.0f | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes: "SR.2.2 Jacquet functors and parabolic induction" | yes: its item *parabolic-induction* defines `i_P^G σ = Ind_P^G(δ_P^{1/2} ⊗ infl σ)`, with `q^{1/2}` a choice in the coefficients | unchanged in the line |
| §11.0h | AutomorphicSpectralTheory Layer 4 and Layer 6 | yes | yes | |
| §11.0h | AutomorphicLFunctionsAndLocalFactors AL.3 and AL.3.9.5–AL.3.9.6 | yes, as for §11.0f | yes | unchanged in the line |
| §11.0h | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes: "R17.4.13 The Gelbart–Jacquet adjoint lift" | yes | unchanged in the line |
| §12.1 | PerfectoidSpaces Layers P1–P2, P5, P7 | yes: P1 "perfectoid Tate rings, tilts and untilts", P2, P5, P7 "tilde-limits and Frobenius-controlled towers" | yes | were Layers 1–2, 5, 7 |
| §12.1 | DiamondsAndVStacks §D6.9 | yes: "D6.9 Seminormal rigid full faithfulness" | yes | was §6.9 |
| §12.1 | PadicHodgeTheory §7.5 | yes: "7.5 Relative analytic periods and chartwise curves" | yes: relative period rings and the chartwise curve over the degree-`d` unramified extension of `ℚ_p` | unchanged in the line |
| §12.1 | AdicSpaces Layer 6 | yes, in the completed roadmap: "Layer 6: the adic Fargues–Fontaine curve" | yes | unchanged in the line |
| §12.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2 | yes: "Layer R07.2: Dieudonné theory" | yes | unchanged in the line |
| §12.8 | PerfectoidSpaces §§P5.1–P5.12 and Layer P7 | yes: P5.1 "completed direct limit of a cofiltered system" to P5.12 "finite-stage descent along cofiltered limits" | yes | |
| §12.9 | DiamondsAndVStacks §D6.9 | yes | yes | was §6.9 |
| §12.9 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2 | yes: "Layer R07.2: Dieudonné theory" | yes | unchanged in the line |
| §12.13 | PerfectoidSpaces §§P5.1–P5.12 and Layer P7 | yes | yes | |
| §12.13 | ClassicalAdicEtaleCohomology §4 | yes: "Layer 4: Formal specialization and semistable nearby cycles", the title the line gives | yes | unchanged in the line |
| §12.21 | PerfectoidSpaces §§P5.1–P5.12 and Layer P7 | yes | yes | |

- Change since `f9436a3`: 15 `*Needs:*` lines of the README, ids only; `Suggested.lean` unchanged. Against `main` the folder differs by the same 53 README lines as before, with no heading removed or retitled.
- Cross-roadmap citations resolved: every supplier citation of the 15 changed lines, 32 rows over 15 roadmaps (the rewritten ids and the ids the lines keep), every heading found at this head.
- Source locators checked against the text: 0 new. One seeded target, §4.10a, lies in a changed passage, but only its supplier line changed; no source locator did.
- Description read against this head: its one sentence on this roadmap (§10.26a over finite extensions of `ℚ_p`) agrees; the change is `main`'s own renaming of ids and leaves nothing unstated.
- Changes outside the folder against the merge base: all in the pull request's own roadmap folders or the two family index folders; nothing outside `TauCetiRoadmap/`.
- Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, ModularityAndLanglandsExtensions; nothing shared by the change. This README cites no id that an open pull request drops or that only an open revision defines, and the pull request drops no id of this roadmap; the two ids several pull requests add to other roadmaps are not cited here. The supplier-gap pull request still conflicts with this README, as recorded in the previous review.
- Automatic checks: the worker's run passed every check. Dependency check output: `depcheck: 35 roadmaps, 171 edges, 0 problem(s)`. Elaboration: `lake env lean` on `TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/Suggested.lean` gives no output; the file is unchanged and declares nothing, so there is nothing to `#check` or probe.

Source independence: changed passages only; 0 passages compared with 0 sources, since the 15 changed lines are supplier citations that quote no source. Largest share of the linked locators: Shin, *Galois representations arising from some compact Shimura varieties*, 29 of 455; contents not compared, since the change adds, removes and reorders no layer.

Research link: §10.26a is Deligne–Henniart's twist formula for local constants (1981). §10.27 uses it in Henniart's highly ramified argument, by which the trace-defined local Langlands correspondence for `GL_n` (Scholze, cited in §10.1) is shown to match pair `ε`-factors. Rests on README §§10.1 and 10.27 and on DeligneHenniart1981 lines 19–30.

## Not verifiable

- Jacquet–Shalika 1985, cited in an untouched paragraph of §10.27 (line 4083): the linked copy is on a personal web space whose owner the link does not establish as an author, so it was not opened.

## Source issues

- none

## For the human reviewers

- Record: §1.3 on `main` has the centralizer facts as its own targets; this head keeps the statements and consumes them from ReductiveGroups §7.5 (line 142). No recorded decision names this handover; the description states it. ReductiveGroupsPartIII §4.1 still cites §1.3 for the reductivity.
- Licence: the README links Jacquet–Shalika, *A lemma on highly ramified ε-factors* (§10.27, line 4083; References), to a Columbia mathematics web space under `~hj`; whether that is an author's page was not settled, and the copy was not read.

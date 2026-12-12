# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `61d121e`. Accepted, with no finding, no small correction and one format note, which does not block. The three changed lines replace abbreviated supplier ids by ids that resolve (AdelicAlgebraicGroups Layer 2 in §6.5 and in the scope paragraph; EtaleCohomologyFoundations §§0.8, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6 in §7.10); they are word for word `main`'s text, and every id resolves and states what is used. The description now states the handover of §1.3's centralizer facts and the order with the other pull request that rewrites this README, so both small corrections of the previous review are repaired. Two points are left for the human reviewers, carried from the previous review.

## N01 — In §10.26a (line 4055), "the constituents of `V−(dim V)·1`" has no constituents when `V` is a sum of trivial characters

Carried unchanged. Read as a virtual representation, `V−(dim V)·1` is then zero, so "the largest break" is a maximum over nothing; with `V=1` and `χ` unramified the conclusion `(V⊗χ)^{I_F}=0` would fail. The *Hypotheses* paragraph and the first Check fix the intended reading. Wording such as "the largest break of the constituents of `V` and of the trivial character" would say it in the statement.

## Previous findings

The previous review (of `61d121e`) had no finding; its two small corrections and its format note are accounted for here.

- C01 (description silent on §1.3's centralizer facts) — repaired: the description now says §1.3 "keeps its statements on centralisers of semisimple elements … but no longer has them as its own targets: it consumes them from ReductiveGroups §7.5 (a), (c), (d) and (e)", and names §§10.1 and 10.25 with ClassicalArithmeticCompletion §7.12b.
- C02 (no order stated with the other pull request changing this README) — repaired: the description now says both rewrite "its four lines that named `CohCorr` (in §§7.10a and 8.2 and a supplier contract) … whichever merges second is rebased onto the other"; a trial merge of the two heads gives exactly four conflict hunks.
- N01 (§10.26a, constituents of `V−(dim V)·1`) — not repaired: line 4055 unchanged; raised again as N01.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / supplier or source) | Result | Change |
|---|---|---|---|---|
| §6.5 Kottwitz's formula `τ(G)=|π₀(Z(Ĝ)^Γ)|/|ker¹(k,G)|`, whose *Hypotheses* line changed | `G_m`; `PGL₂`; norm-one torus of a quadratic `E/k`; `G_n⃗` with `r=1`, `n=1`, `d=1` | `G_m`: `Z(Ĝ)=ℂ^×`, `π₀=1`, `ker¹=1`, `τ=1` (AdelicAlgebraicGroups §3.4a gives 1). `PGL₂`: `Z(Ĝ)=μ₂`, `τ=2/1=2`, `τ(SL₂)=1`. Norm-one torus: `Γ` inverts `ℂ^×`, fixed points `{±1}`, `τ=2` (Ono). `G_(1)`: `2^(r−1)=1`, the torus is `Res_{F/ℚ}G_m`, `τ=1` | each value agrees | none |
| §6.5 *Hypotheses*: "Tamagawa measures and split-centre quotient of AdelicAlgebraicGroups Layer 2" | Layer 2 headings at this head | "Layer 2: characters, quotient measures and Tamagawa measures": §2.1 "Characters, logarithms and the split centre", §2.3 "Rational quotients", §2.4 "Gauge forms and Tamagawa normalization" | both objects are in the layer named | none |
| §7.10 *Needs:* ids of EtaleCohomologyFoundations | each id as a heading at this head | §0.8 "Algebraic proper supports and finite traces"; F.2.1–F.2.7 (seven headings, F.2.5 "Compact-support cohomology"); F.3.0; F.3; F.4.0–F.4.6 (seven headings, F.4.5 "Rational realization and finite-dimensional cohomology") | 17 of 17 ids resolve; the gloss "finite étale pullback/trace and rational compact supports" is §0.8, F.2.5 and F.4.5 | none |
| Scope paragraph: "AdelicAlgebraicGroups Layer 2 owns adelic and Tamagawa measures, quotient integration and continuous central-character extension" | against the supplier-contract bullet (line 5503) | bullet: §§2.1–2.4 for central-character extension, quotient integration, Tamagawa normalization; all four sections lie in Layer 2 | the two passages agree | none |
| §10.26a hypothesis (untouched) | `V=1`, `χ` unramified | `V−(dim V)·1=0`: no constituents; `(V⊗χ)^{I_F}=V≠0` | wording, fixed by the Hypotheses paragraph | N01 |

The rows of the previous review for untouched statements stand as in the previous review, of `61d121e`.

The table covers the two sections whose lines changed since `61d121e` (§§6.5, 7.10) and the seven sections this pull request changes against the merge base; rows marked "verified" were read this round, rows marked "exists" were resolved to their heading and stand as read in the earlier reviews.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.5 | AdelicAlgebraicGroups Layer 2 (in the *Hypotheses* line) and §2.4 | yes, "Layer 2: characters, quotient measures and Tamagawa measures"; "2.4 Gauge forms and Tamagawa normalization" | yes | verified; the split-centre quotient is §2.1 of that layer |
| §6.5 | ReductiveGroupsPartII §§RG2.1.5, RG2.5.1–RG2.5.2 | yes: "arithmetic invariants: π₁, z-extensions and the Kottwitz homomorphism", "the dual group and its Galois action", "the L-group and its functoriality" | yes | exists; unchanged line |
| §7.10 | EtaleCohomologyFoundations §§0.8, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6 | yes, all 17 headings | yes | verified; §0.8 states the canonical `Rf_!` and finite traces, F.2.5 `RΓc`, F.4.5 the rational realization |
| §7.10 | AbelianSchemesAndArithmeticModuli §A4.1 | yes, "A4.1 The integral Tate module" | yes | exists; unchanged part of the line |
| §1.3 | ReductiveGroups Layers 2, 4, 6, 7, 8 and §7.5 | yes, five layer headings and "7.5 Centralizers of semisimple elements" | yes | exists; §7.5 (a), (c), (d), (e) read in the previous review |
| §7.10a | EtaleDualityAndPerverseSheaves §§6.1–6.5 | yes: "Scheme correspondences and their fixed schemes" to "Contraction and Frobenius twisting" | yes | exists |
| §8.2 | SchemeAndStackFoundations §0.29 | yes, "0.29 Scheme Frobenius" | yes | exists |
| §10.1 | ArithmeticGaloisRepresentations §§2.5, 2.7 | yes, "2.5 Local factors", "2.7 Local constants" | yes | exists; §2.7 for the rank-one constant only, as the line says |
| §10.1 | ClassicalArithmeticCompletion §7.12b | yes, "7.12b Weil local constants" | yes | exists |
| §10.1 | GL2AutomorphicRepresentationsAndTransfer §R16.0.1 | yes, "R16.0.1 The finite-place local Langlands interface" | yes | exists |
| §10.1 | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.2.3, AL.1.3.1–AL.1.3.5 | yes, each heading | yes | exists |
| §10.1 | ClassFieldTheory Layers 7, 9 | yes, "the absolute local Artin map, its normalizations, and conductors", "the local Weil group" | yes | exists |
| §10.25 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes, "SR.5.2 Integral blocks, Whittaker projectives and families" | yes | exists |
| §10.25 | ArithmeticGaloisRepresentations §§2.5, 2.6, 2.7 | yes, with "2.6 Monodromy filtration and purity" | yes | exists |
| §10.25 | ClassicalArithmeticCompletion §7.12b | yes | yes | exists |
| §10.25 | GL2AutomorphicRepresentationsAndTransfer §R16.0.1 | yes | yes | exists |
| §10.26a | ClassicalArithmeticCompletion §7.12b | yes | yes | exists |
| §10.26a | ArithmeticGaloisRepresentations §2.7 and Layer 3 | yes, "Layer 3: Artin and Swan conductors" | yes | exists |
| §10.26a | ClassFieldTheory Layers 7, 9 | yes | yes | exists |
| §10.27 | ArithmeticGaloisDuality §R02.4.6 | yes, "R02.4.6 All-place kernels, Grunwald–Wang and character roots" | yes | exists |
| §10.27 | ClassFieldTheory Layer 11 | yes, "Layer 11: the global class formation and global Artin reciprocity" | yes | exists |
| §10.27 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1–AL.1.3.5, AL.1.6.1, AL.3.2.3, AL.3.3.2, AL.3.6.2, AL.3.7.1, **Representation prerequisites**, **Archimedean GLₙ parameters** | yes, each heading; "Archimedean GLₙ parameters" is the unit that roadmap's own *Needs:* lines cite under "Representation prerequisites" | yes | exists |

- Cross-roadmap citations resolved: 22 rows in 12 roadmaps; the three ids the change of this round writes (AdelicAlgebraicGroups Layer 2, twice; the 17 ids of EtaleCohomologyFoundations) were opened at this head.
- The three changed lines are identical to the same lines of `main`; against `main` the folder still differs by the 53 lines the previous reviews read, with no heading removed or retitled and §10.26a added.
- Source locators checked against the text: 0 new; no seeded target lies in a changed passage (the changed lines are a hypotheses sentence of §6.5, the *Needs:* line of §7.10 and a scope paragraph).
- Description read in full as it stands on the pull request: the sentences on §10.26a, §1.3, §§10.1/10.25 and the four `CohCorr` lines agree with this head (no line of the README names `CohCorr`).
- Trial merges of this README: with the supplier-gap pull request, four hunks (the description's four lines); with the two tree-wide pull requests on section ids and section division, one hunk each, at the *Needs:* line of §7.10, which is `main`'s line and not a change of this pull request.
- Changes outside the folder: 139 files, all in the pull request's own roadmap folders or family index files; nothing outside `TauCetiRoadmap/`.
- Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII; nothing shared by the change. The pull request drops no id of this roadmap and cites none that an open pull request drops or that only an open revision defines.
- Automatic checks: the worker's run passed every check. Dependency check output: `depcheck: 36 roadmaps, 173 edges, 0 problem(s)`. Elaboration: `lake env lean` on `TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/Suggested.lean` gives no output; the file is unchanged and declares nothing (its docstring names every headline as not statable), so there is nothing to `#check` or probe.

Source independence: changed passages only; 0 passages compared, since the three changed lines are section ids of other roadmaps and are `main`'s own text. Largest share of the linked locators: Shin, *Galois representations arising from some compact Shimura varieties*, 29 of 455; contents not compared, since the change adds, removes and reorders no layer.

Research link: §10.26a is Deligne–Henniart's twist formula for local constants (1981). §10.27 uses it in Henniart's highly ramified argument, by which the trace-defined local Langlands correspondence for `GL_n` (Scholze, cited in §10.1) is shown to match pair `ε`-factors. Rests on README §§10.1 and 10.27 and on DeligneHenniart1981 lines 19–30.

## Not verifiable

- Jacquet–Shalika 1985, cited in an untouched paragraph of §10.27 (line 4083): the linked copy is on a personal web space whose owner the link does not establish as an author, so it was not opened.

## Source issues

- none

## For the human reviewers

- Record: §1.3 on `main` has the centralizer facts as its own targets; this head keeps the statements and consumes them from ReductiveGroups §7.5 (line 142). No recorded decision names this handover; the description now states it. ReductiveGroupsPartIII §4.1 still cites §1.3 for the reductivity.
- Licence: the README links Jacquet–Shalika, *A lemma on highly ramified ε-factors* (§10.27, line 4083; References), to a Columbia mathematics web space under `~hj`; whether that is an author's page was not settled, and the copy was not read.

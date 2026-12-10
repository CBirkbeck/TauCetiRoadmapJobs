# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4811 at 30ce5e6)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder has not changed since `a1addea` (0 lines), so this round read the pull request's title and description against the head. Everything they say about this folder holds: §2.14 is the one new unit, at the end of Layer 2, nothing is moved or renumbered, and the new supplier, CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3, is listed. No finding and no small correction; four format notes are carried, none blocking, and nothing is left for the human reviewers to decide.

## N01 — Layer 2's Dependencies paragraph does not list §2.14's inputs

The paragraph that collects the inputs of Layer 2 (line 5392) lacks §1.3, EtaleCohomologyFoundations §§F.3 and F.4.5 and CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3, all of which §2.14's *Needs:* line (line 5372) names.

## N02 — "Tau Ceti continuous group cohomology" in §2.14's *Needs:* line names no declaration

§1.3 already names the carrier, `continuousCohomology`; the same name here would let a reader find it.

## N03 — Untouched text: code spans in §4.6, the Layer 2 preamble and the supplier contracts take in prose words

The spans "`subgroup H¹_g(G_F,V)`" and "`H¹_g at`" (§4.6, line 6703), "`subgroup H⊆U`" and "`subgroup Z≅𝔾_a`" (Layer 2 preamble, lines 4367 and 4371) and "`subgroup H¹_g`" (supplier contracts, line 9035) include the words "subgroup" and "at". Moving the words outside the backticks fixes them. For a separate pull request.

## N04 — §2.14(b) does not say which cohomology of the pronilpotent Lie algebra `u_x` is meant

With the suppliers cited, `Hⁱ(u_x)` can only be the colimit of `Hⁱ(Lie U_i)` over the finite-type quotients `U_i` of `U_x` (continuous cohomology); for an infinite-dimensional `u_x` the cohomology of the abstract Lie algebra is a different object. A clause after "for the pronilpotent Lie algebra `u_x=Lie(U_x)`" saying so would fix the reading.

## Previous findings

The previous review, of `a1addea`, had no finding (R) and no small correction. Its format notes:

- N01 — not repaired: line 5392 is unchanged and names neither CohomologyOfGroupSchemesAndCurrentAlgebras nor §F.4.5; carried as N01.
- N02 — not repaired: line 5372 still ends "Tau Ceti continuous group cohomology"; carried as N02.
- N03 — not repaired (untouched text): the five spans stand at lines 4367, 4371, 6703 and 9035; carried as N03.
- N04 — not repaired: §2.14(b) is unchanged; carried as N04.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.14(b), cited by the description's table row and dependency bullet: `Hⁱ(U_x,V)→Hⁱ_et(X,L)` iso for i=0,1, injective for i=2 | `𝔾_m`; elliptic curve; `ℙ²`; `𝔸¹` in characteristic p; all with `V=ℚ_ℓ` | `𝔾_m`: `U=𝔾_a`, H¹ 1=1, H² `Λ²(1-dim)=0→0`. Elliptic: H¹ 2=2, H² `Λ²=1→1`. `ℙ²`: `U=1`, H² `0→1`, not onto. `𝔸¹`: `H¹_et=0`, `U=1` | Holds on each; the `ℙ²` case shows "injective" cannot be "bijective" | none |
| The description's "§2.14 on CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3 (… colimit over its finite-type quotients, and Hochschild's comparison …)" | That README on `main` and in the pull request | "1.3 Cohomology commutes with filtered colimits of Hopf algebras" (line 204); "3.3 Unipotent groups" in Layer 3, Hochschild's comparison (line 585); files identical; 0 mentions of this roadmap | Sections exist with the stated subjects; no cycle | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `a1addea`.

- Source locators checked against the text: none; nothing changed, and §2.14 cites no published source (its route says so).
- Library declarations opened at the pin: none new; no changed passage names one.
- Cross-roadmap citations resolved: 3 (CohomologyOfGroupSchemesAndCurrentAlgebras §1.3 and §3.3 on `main`; EllAdicHomotopyTypesAndWeights, named as consumer, cites §2.14 in three *Needs:* lines and its supplier paragraph at this head).
- Dependency check: `depcheck: 34 roadmaps, 182 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed (the note on a bare `import Mathlib` is not raised). Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at 61:8.
- Record: against the merge base (`b1afaa5`) the folder has 30 insertions and no deletion, all in the README: §2.14, one Downstream-consumers sentence, one supplier-contract paragraph. No layer, heading, item or Lean declaration removed, retitled or renumbered.
- Changes outside the folder: all 46 changed files lie in the 44 roadmap folders the pull request owns (the three nested under RiemannHypothesisForDirichletLFunctions included).
- Pull request text, for this folder: the table of new units has 17 suppliers, as the prose says, with the row "§2.14"; "Each is a new unit at the end of its layer, with an identifier the README did not use" (§2.14 follows §2.13, before Layer 2's Examples); "No existing statement of a supplier is moved or renumbered"; the "only other added lines" sentence covers the supplier-contract paragraph and the consumer sentence; "Units without a source line derive their statement from the sections named in their `*Needs:*` line"; "No other Lean changes"; the bullet on new dependencies. Each holds at this head. Overlaps: no id this README cites is dropped or defined only by an open revision, this pull request drops none, and none of the listed conflicts with other open pull requests is in this folder.

Overlap check: read CohomologyOfGroupSchemesAndCurrentAlgebras for the objects §2.14 cites (the closest-roadmap lists name InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology and EffectiveDiophantineMethods; the list by results is empty; no passage changed, so none of their objects is touched). Owner of the colimit description of rational cohomology and of Hochschild's comparison: CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 (cited); nothing shared.

Source independence: changed passages only: 0 passages compared with 0 sources, the folder being unchanged since `a1addea`; largest share `kim2005`, 136 of 518 linked locators (as counted in the previous review); arrangement not compared, no layer being added, removed or reordered.

Research link: Layers 2 and 4–6 build the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). §2.14 feeds EllAdicHomotopyTypesAndWeights' comparison with 1-minimal models. Rests on the README's purpose and references and the consumer's §8.4.

## Not verifiable

- The description as supplied for this review breaks off inside the bullet on new dependencies of its "Notes for review"; what follows that point was not read. Everything it says about this folder before that point was read.
- Whether the current heads of the other open pull requests conflict with this folder's lines was taken from the computed overlap list, which names no conflict in this folder; no trial merge was made.
- The description's counts for the other roadmaps (49 gaps, 27 consumer roadmaps, four further roadmaps) were not recounted here: they concern folders with reviews of their own.

## Source issues

- none

## For the human reviewers

- none

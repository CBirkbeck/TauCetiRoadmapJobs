# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4811 at e2faae5)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 42 lines changed since `fac0236`. All 42 lie in the generated `STATUS.md` and `PROGRESS.md`, arrive through the merge of `main`, and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, so the pull request's change to this folder is still the 30 added README lines of §2.14, its consumer sentence and its supplier-contract paragraph. Its suppliers still state what §2.14 uses after the merge. No finding and no small correction; four format notes are carried, none blocking, and nothing is left for the human reviewers to decide.

## N01 — Layer 2's Dependencies paragraph does not list §2.14's inputs

The paragraph that collects the inputs of Layer 2 (line 5392) lacks §1.3, EtaleCohomologyFoundations §§F.3 and F.4.5 and CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3, all of which §2.14's *Needs:* line (line 5372) names.

## N02 — "Tau Ceti continuous group cohomology" in §2.14's *Needs:* line names no declaration

§1.3 already names the carrier, `continuousCohomology`; the same name here would let a reader find it.

## N03 — Untouched text: code spans in §4.6, the Layer 2 preamble and the supplier contracts take in prose words

The spans "`subgroup H¹_g(G_F,V)`" and "`H¹_g at`" (§4.6, line 6703), "`subgroup H⊆U`" and "`subgroup Z≅𝔾_a`" (Layer 2 preamble, lines 4367 and 4371) and "`subgroup H¹_g`" (supplier contracts, line 9035) include the words "subgroup" and "at". Moving the words outside the backticks fixes them. For a separate pull request.

## N04 — §2.14(b) does not say which cohomology of the pronilpotent Lie algebra `u_x` is meant

With the suppliers cited, `Hⁱ(u_x)` can only be the colimit of `Hⁱ(Lie U_i)` over the finite-type quotients `U_i` of `U_x` (continuous cohomology); for an infinite-dimensional `u_x` the cohomology of the abstract Lie algebra is a different object. A clause after "for the pronilpotent Lie algebra `u_x=Lie(U_x)`" saying so would fix the reading.

## Previous findings

The previous review, of `fac0236`, had no finding (R) and no small correction. Its format notes:

- N01 — not repaired: line 5392 is unchanged and names neither CohomologyOfGroupSchemesAndCurrentAlgebras nor §F.4.5; carried as N01.
- N02 — not repaired: line 5372 still ends "Tau Ceti continuous group cohomology"; carried as N02.
- N03 — not repaired (untouched text): the five spans stand at lines 4367, 4371, 6703 and 9035; carried as N03.
- N04 — not repaired: §2.14(b) is unchanged; carried as N04.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.19, first half (cited by the changed status text as now proved): for profinite G and discrete M, `H¹(G,M)` is the colimit of `H¹(G/U,M^U)` | `G=ℤ_p`, `M=ℤ/p` trivial action; control `M=ℤ_p` with its p-adic topology | Discrete: `Hom_cont(ℤ_p,ℤ/p)=ℤ/p`; levels `Hom(ℤ/pⁿ,ℤ/p)` are 0 (n=0), `ℤ/p` (n≥1), inflations injective; colimit `ℤ/p`. Control: `Hom_cont(ℤ_p,ℤ_p)=ℤ_p`, levels `Hom(ℤ/pⁿ,ℤ_p)=0`, colimit 0 | Equal for discrete M; fails for `ℤ_p`, so the README's discreteness hypothesis and its Check ("no discrete-coefficient theorem is invoked for Qp") are needed and right | none |
| §2.14(b): `Hⁱ(U_x,V)→Hⁱ_et(X,L)` iso for i=0,1, injective for i=2 (its suppliers re-read after the merge of `main`) | `X=ℙ²`, `X=𝔾_m`, `V=ℚ_ℓ` | `ℙ²`: `U_x=1`, H² 0→1, injective and not onto. `𝔾_m`: `U_x=𝔾_a`, H¹ 1=1, H² 0→0 | Holds on each; agrees with the section's own Checks | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `fac0236`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.14 | CohomologyOfGroupSchemesAndCurrentAlgebras §1.3 | yes, at this head (= `main`), line 204 | yes: filtered colimits of Hopf algebras | README unchanged by the merge |
| §2.14 | CohomologyOfGroupSchemesAndCurrentAlgebras §3.3 | yes, at this head (= `main`), line 585 | yes: unipotent groups, Hochschild's comparison | README unchanged by the merge |
| §2.14 | EtaleCohomologyFoundations §§F.0.2, F.3, F.4.5 | yes, lines 264, 1049, 1617 | yes: fundamental groupoid, finiteness, rational realization | README unchanged since `fac0236` |
| §2.14 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes, line 325 ("Local systems") | yes | README unchanged since `fac0236` |

- Change since `fac0236`: 24 insertions and 18 deletions, all in `STATUS.md` and `PROGRESS.md`; the diff of the folder between `main` and this head is the README's 30 insertions alone, so both generated files are `main`'s. `README.md`, `Suggested.lean` and the pins (Tau Ceti `f98bd9c`) are unchanged.
- Source locators checked against the text: none; no sampled target lies in a changed passage, and §2.14 cites no published source.
- Library declarations looked for at the pin: `isColimitForgetExplicitFiniteQuotientCocone1` and `NonabelianH1.mapEquiv`, which the status text names for Tau Ceti `2843bb3`; neither is in the pinned Tau Ceti, so §0.19 owes no *In Tau Ceti:* line at this pin.
- Cross-roadmap citations resolved: 7 (the six sections of the table; EllAdicHomotopyTypesAndWeights, named as consumer, cites §2.14 at lines 866, 868 and 1093 and no longer carries the gap token).
- Dependency check: `depcheck: 33 roadmaps, 176 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed (the note on a bare `import Mathlib` is not raised). Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at 61:8.
- Record: against the merge base (`5255483`) no layer, heading, item or Lean declaration is removed, retitled or renumbered; one heading added, §2.14.
- Changes outside the folder: every changed file lies in the roadmap folders the pull request owns; none at the repository's top level. Pull request text, for this folder: the table row "§2.14", "Each is a new unit at the end of its layer", "No existing statement of a supplier is moved or renumbered", and the EllAdicHomotopyTypesAndWeights paragraph (citations of §2.14 replace the gap) hold at this head. Overlaps: no id this README cites is dropped or defined only by an open revision, this pull request drops none, and none of the listed conflicts with other open pull requests is in this folder.

Overlap check: read CohomologyOfGroupSchemesAndCurrentAlgebras for the objects §2.14 cites (the closest-roadmap lists name InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology and EffectiveDiophantineMethods; the list by results is empty; no passage of the README changed, so none of their objects is touched). Owner of the colimit description of rational cohomology and of Hochschild's comparison: CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 (cited); nothing shared.

Source independence: changed passages only: 0 passages compared with 0 sources, the changed lines being generated status text that is `main`'s own; largest share `kim2005`, 136 of 518 linked locators (as counted in an earlier review); arrangement not compared, no layer being added, removed or reordered.

Research link: Layers 2 and 4–6 build the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). §2.14 feeds EllAdicHomotopyTypesAndWeights' comparison with 1-minimal models. Rests on the README's purpose and references and the consumer's §8.4.

## Not verifiable

- The description's title and counts (64 gaps, 21 supplier roadmaps) and its table rows for AbelianSchemesAndArithmeticModuli §A6.39 and ArithmeticGaloisDuality §R02.4.8 describe the branch's later tip (`2af33df`, where both headings are added), not `e2faae5`, where neither exists; that tip does not change this folder. They were not recounted here: they concern folders with reviews of their own.
- Whether the current heads of the other open pull requests conflict with this folder's lines was taken from the computed overlap list, which names no conflict in this folder; no trial merge was made.

## Source issues

- none

## For the human reviewers

- none

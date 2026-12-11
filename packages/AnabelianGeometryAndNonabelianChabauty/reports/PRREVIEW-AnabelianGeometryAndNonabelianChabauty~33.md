# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4811 at c8fbd94)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `e2faae5`, whose subject is the pull request's title and description. The folder's change against `main` is still the 30 added README lines of §2.14, its consumer sentence and its supplier-contract paragraph, and every sentence of the title and description that concerns this folder holds at this head. No finding and no small correction; four format notes are carried, none blocking, and nothing is left for the human reviewers to decide.

## N01 — Layer 2's Dependencies paragraph does not list §2.14's inputs

The paragraph that collects the inputs of Layer 2 (line 5392) lacks §1.3, EtaleCohomologyFoundations §§F.3 and F.4.5 and CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3, all of which §2.14's *Needs:* line (line 5372) names.

## N02 — "Tau Ceti continuous group cohomology" in §2.14's *Needs:* line names no declaration

§1.3 already names the carrier, `continuousCohomology`; the same name here would let a reader find it.

## N03 — Untouched text: code spans in §4.6, the Layer 2 preamble and the supplier contracts take in prose words

The spans "`subgroup H¹_g(G_F,V)`" and "`H¹_g at`" (§4.6, line 6703), "`subgroup H⊆U`" and "`subgroup Z≅𝔾_a`" (Layer 2 preamble, lines 4367 and 4371) and "`subgroup H¹_g`" (supplier contracts, line 9035) include the words "subgroup" and "at". Moving the words outside the backticks fixes them. For a separate pull request.

## N04 — §2.14(b) does not say which cohomology of the pronilpotent Lie algebra `u_x` is meant

With the suppliers cited, `Hⁱ(u_x)` can only be the colimit of `Hⁱ(Lie U_i)` over the finite-type quotients `U_i` of `U_x` (continuous cohomology); for an infinite-dimensional `u_x` the cohomology of the abstract Lie algebra is a different object. A clause after "for the pronilpotent Lie algebra `u_x=Lie(U_x)`" saying so would fix the reading.

## Previous findings

The previous review, of `e2faae5`, had no finding (R) and no small correction. Its format notes:

- N01 — not repaired: line 5392 is unchanged; carried as N01.
- N02 — not repaired: line 5372 still ends "Tau Ceti continuous group cohomology"; carried as N02.
- N03 — not repaired (untouched text): the five spans stand at lines 4367, 4371, 6703 and 9035; carried as N03.
- N04 — not repaired: §2.14(b) is unchanged; carried as N04.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.14(b), which the description's table row and its note on new dependencies cite: `Hⁱ(U_x,V)→Hⁱ_et(X,L)` iso for i=0,1, injective for i=2 | `X=𝔾_m²`; X a genus-2 curve; `X=𝔸¹` in characteristic p; `V=ℚ_ℓ` | `𝔾_m²`: `u_x` abelian of dim 2, H¹ 2=2, H² `Λ²`=1 → 1 (Künneth `H¹⊗H¹`). Genus 2: H¹ 4=4; one relation, H² 1 → 1. `𝔸¹`: `U_x=1`, 0=0, 0→0 | Holds on each; the genus-2 and torus cases are isomorphisms, and the section's own `ℙ²` Check (0→1) shows that injectivity is all one can ask | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `e2faae5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.14 | CohomologyOfGroupSchemesAndCurrentAlgebras §1.3 | yes, on `main` and at this head, line 204 | yes: filtered colimits of Hopf algebras | supplier README unchanged since `e2faae5` |
| §2.14 | CohomologyOfGroupSchemesAndCurrentAlgebras §3.3 | yes, line 585 | yes: unipotent groups, Hochschild's comparison | supplier README unchanged since `e2faae5` |
| §2.14 | EtaleCohomologyFoundations §§F.0.2, F.3, F.4.5 | yes, lines 264, 1049, 1617 | yes: fundamental groupoid, finiteness, rational realization | supplier README unchanged since `e2faae5` |
| §2.14 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes, line 325 ("Local systems") | yes | supplier README unchanged since `e2faae5` |

- Change since `e2faae5`: none in the folder (`README.md`, `Suggested.lean` and the generated files are identical); the pins are unchanged. Against the merge base (`8d192db`) the folder's change is the README's 30 insertions, no deletion: no layer, heading, item or Lean declaration removed, retitled or renumbered; one heading added, §2.14, after §2.13 and before Layer 2's Examples.
- The pull request's text, read in full (title, prose, the table under "New sections", the notes for review) against this folder: the table row "AnabelianGeometryAndNonabelianChabauty | §2.14" holds; "Each is a new unit at the end of its layer, with an identifier the README did not use" holds (§2.14 follows §2.13, and `main` has no 2.14); "No existing statement of a supplier is moved or renumbered, and … none is changed" holds (0 deletions); the other added lines are, as the text says, a consumer sentence (line 8961) and a supplier-contract paragraph (line 9061); the note "New dependencies … AnabelianGeometryAndNonabelianChabauty §2.14 on CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3" states the added supplier; the EllAdicHomotopyTypesAndWeights paragraph holds (that README cites §2.14 at lines 866, 870, 883 and 1093 and has no `gap:normal-variety-unipotent-category`); "Every cited roadmap is on `main`" holds for this folder's three suppliers; "No other Lean changes" holds here (`Suggested.lean` unchanged); the table has 27 rows, as "27 supplier roadmaps" says. The title's "analytic, explicit and Diophantine number theory" is narrower than this folder's subject, and the body's "chiefly" covers it.
- Source locators checked against the text: none; no sampled target lies in a changed passage, and §2.14 cites no published source.
- Cross-roadmap citations resolved: 7 (the six sections of the table and the consumer). One lead followed in untouched text: line 8973 cites AlgebraicVectorBundles "Layers 0A and 0B"; that roadmap's guide (its lines 57–85) maps the labels L0A and L0B to its Layers 1 and 2, so the citation resolves.
- Dependency check: `depcheck: 28 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed (the note on a bare `import Mathlib` is not raised). Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at 61:8.
- Changes outside the folder: every other changed file lies in the roadmap folders the pull request owns. Overlaps: no id this README cites is dropped or defined only by an open revision, this pull request drops none, and none of the listed conflicts with other open pull requests is in this folder; the two ids added twice (DiophantineApproximationAndTranscendence §5.8, PadicHodgeTheory §8.4) are in other folders.

Overlap check: read CohomologyOfGroupSchemesAndCurrentAlgebras for the objects §2.14 cites (the closest-roadmap lists name InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology and EffectiveDiophantineMethods; the list by results is empty; no passage of the README changed, so none of their objects is touched). Owner of the colimit description of rational cohomology and of Hochschild's comparison: CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 (cited); nothing shared.

Source independence: changed passages only: 0 passages compared with 0 sources, no line of the folder having changed; largest share `kim2005`, 136 of 518 linked locators (as counted in an earlier review); arrangement not compared, no layer being added, removed or reordered.

Research link: Layers 2 and 4–6 build the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). §2.14 feeds EllAdicHomotopyTypesAndWeights' comparison with 1-minimal models. Rests on the README's purpose and references and the consumer's §8.4.

## Not verifiable

- The description's counts for the whole pull request (78 gap declarations, 77 slugs, 28 consumer roadmaps, 56 citations) were not recounted: they concern folders with reviews of their own. The count of supplier roadmaps was checked against the table only.
- Whether the current heads of the other open pull requests conflict with this folder's lines was taken from the computed overlap list, which names no conflict in this folder; no trial merge was made.

## Source issues

- none

## For the human reviewers

- none

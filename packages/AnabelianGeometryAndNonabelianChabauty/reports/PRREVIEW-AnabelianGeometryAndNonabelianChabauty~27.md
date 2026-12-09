# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4811 at 953bb29)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 6 lines changed since `27d4498`, plus a check of the pull request's title and description against this head. The two small corrections of the previous review are repaired: §2.14 now names the owner of the comparison between the cohomology of `U_x` and of its Lie algebra (CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3, on `main`, whose statements carry the hypotheses the new contract paragraph gives them) and says that its route is the proof of (b). No finding. One small correction (the description does not list the supplier this repair adds) and four format notes remain, none blocking; nothing is left for the human reviewers to decide.

## C01 — The description's list of new dependencies omits the supplier this roadmap gains

A reader of the description learns of §2.14 only from the table of new sections, and the bullet "New dependencies between roadmaps introduced by the additions" does not mention this roadmap. At this head §2.14's *Needs:* line (README line 5372) and a new paragraph of the supplier contracts (line 9061) cite CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3; the README at the merge base does not name that roadmap anywhere, so it is a supplier added by this pull request. The description's sentence "In every other case the cited roadmap cites neither the new unit nor the roadmap that consumes it" stays true once the edge is listed: CohomologyOfGroupSchemesAndCurrentAlgebras does not name this roadmap, and of its own suppliers only MotivesAndAlgebraicCycles does, as a consumer of its §6.8.

The text that would be right adds to that bullet: "AnabelianGeometryAndNonabelianChabauty §2.14 on CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3 (the colimit description of the rational cohomology of a pro-unipotent group and Hochschild's comparison with Lie algebra cohomology)".

## N01 — Layer 2's Dependencies paragraph does not list §2.14's inputs

The paragraph that collects the inputs of Layer 2 (line 5392) lacks §1.3, EtaleCohomologyFoundations §§F.3 and F.4.5 and, since this change, CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3, all of which §2.14's *Needs:* line names.

## N02 — "Tau Ceti continuous group cohomology" in §2.14's *Needs:* line names no declaration

§1.3 already names the carrier, `continuousCohomology`; the same name here would let a reader find it.

## N03 — Untouched text: code spans in §4.6, the Layer 2 preamble and the supplier contracts take in prose words

The spans "`subgroup H¹_g(G_F,V)`" and "`H¹_g at`" (§4.6), "`subgroup H⊆U`" and "`subgroup Z≅𝔾_a`" (Layer 2 preamble) and "`subgroup H¹_g`" (supplier contracts) include the words "subgroup" and "at". Moving the words outside the backticks fixes them. For a separate pull request.

## N04 — §2.14(b) does not say which cohomology of the pronilpotent Lie algebra `u_x` is meant

With the suppliers now cited, `Hⁱ(u_x)` can only be the colimit of `Hⁱ(Lie U_i)` over the finite-type quotients `U_i` of `U_x` (continuous cohomology); for an infinite-dimensional `u_x` the cohomology of the abstract Lie algebra is a different object. A clause after "for the pronilpotent Lie algebra `u_x=Lie(U_x)`" saying so would fix the reading.

## Previous findings

The previous review, of `27d4498`, had no finding (R). Its small corrections and format notes:

- C01 — repaired: the *Needs:* line of §2.14 now lists the Layer 2 preamble "Unipotent groups and their homogeneous quotients in characteristic zero"(b) and "CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3"; a matching paragraph stands in the supplier contracts.
- C02 — repaired: the route of §2.14 now ends its argument for (b) with "These two comparisons are the proof of (b); no published statement is cited for it."
- N01 — not repaired: carried as N01, extended by the new supplier.
- N02 — not repaired: carried as N02.
- N03 — not repaired (untouched text): carried as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Supplier contract paragraph, §1.3 clause: rational cohomology of an affine group scheme over a field with finite-dimensional coefficients is the colimit over finite-type quotients | `U_x=𝔾_a` (`𝔾_m`); `U_x` free pro-unipotent on two generators (`ℙ¹` minus three points, char 0); constant system | `𝔾_a`: one stage, `H⁰,H¹,H²` = 1,1,0. Free: `H²(U⟨1⟩)=Λ²` dim 1, its image in `H²(U⟨2⟩)` (Heisenberg) is 0; colimit 0 = `H²_et`. Supplier §1.1 gives the finitely generated Hopf subalgebras, §1.3 the colimit | Agrees with the supplier as on `main` | none |
| Supplier contract paragraph, §3.3 clause: `Hⁿ(U,M)≅Hⁿ(Lie U,M)`, U smooth unipotent of finite type, characteristic zero | `𝔾_a²` (elliptic curve); Heisenberg `U₃`; `𝔾_a` in characteristic p | `𝔾_a²`: dims 1,2,1 on both sides (`Λ^*`). `U₃`: `H¹=k²`, `H²=k²` both sides. Char p: `H²(𝔾_a,𝔽_p)≠0`, Lie side 0; excluded, coefficients `ℚ_ℓ`. Unipotent in char 0 is smooth | Same hypotheses as the supplier's §3.3 | none |
| §2.14(b), last clause, through the two cited sections: `H¹(u_x)=H¹_et`, `H²(u_x)↪H²_et` | elliptic curve; `ℙ²`; `ℙ¹` minus three points | Elliptic: 2=2, 1→1. `ℙ²`: `U_x=1`, 0→1 injective. Three points: `H²(u_x)` = colimit = 0, `H²_et=0`; `H¹` 2=2 | Holds with `Hⁱ(u_x)` read as the colimit | N04 |
| §2.14(c) route, scheme-theoretic section, now from preamble (b) | `E` Heisenberg → `𝔾_a²`, `V` the centre; n=0, `E=V` | Preamble (b) with `H=V`: `E≅(E/V)×V`; section `(x,y)↦(x,y,0)`, 2-cocycle `xy′`, nonzero class in `Λ²`. n=0: section is the point | Preamble (b) provides what the route uses | none |
| New route sentence "These two comparisons are the proof of (b)" | the two steps of the route | Step 1: `Ext¹` equal, `Ext²` injective for the extension-closed unipotent subcategory; step 2: `ε⁰,ε¹` bijective, `ε²` injective, `lim¹=0`, ⊗ℚ exact. Composite: iso for i≤1, injective for i=2, which is (b) | True | none |

The diff changes no statement; the rows of the previous review for the untouched statements stand as in that review, of `27d4498`.

- Source locators checked against the text: none; the changed passages cite no published source, and none of the seeded sample's targets lies in them.
- Cross-roadmap citations resolved: CohomologyOfGroupSchemesAndCurrentAlgebras §1.1, §1.3 and §3.3, read on `main` (the pull request's copy of that README is identical to `main`'s); the anchor of the Layer 2 preamble and its part (b) (README line 4365); EllAdicHomotopyTypesAndWeights' citations of §2.14 at this head (its §§8.4, 8.5, Layer 8 Dependencies and supplier contract).
- Cycle check for the new edge: CohomologyOfGroupSchemesAndCurrentAlgebras and its suppliers ReductiveGroups, SpectralSequencesAndConvergencePartII, ArithmeticLocallySymmetricSpaces, AffineLieAlgebras, FormalConnectionsOpers, KacMoody and RationalHomotopyModels do not name this roadmap; MotivesAndAlgebraicCycles names it once, as a consumer of its §6.8.
- Dependency check: `depcheck: 36 roadmaps, 182 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed for the folder (the note on a bare `import Mathlib` is not raised); the files changed outside the folder all lie in the roadmap folders the pull request owns. Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at 61:8. `Suggested.lean` is unchanged since the merge base.
- Record: against the merge base the folder has 30 insertions and no deletion; one heading added (§2.14), no layer, heading, item or Lean declaration removed, retitled or renumbered.
- Pull request text, read in full (20,774 characters): for this folder the table row "§2.14", "No existing statement of a supplier is moved or renumbered", the list of the kinds of other added lines, "Units without a source line derive their statement from the sections named in their `*Needs:*` line" (now true of §2.14) and "Every cited roadmap is on `main`" hold; the list of new dependencies omits this roadmap's (C01).
- Overlaps: no id this README cites is dropped or defined only by an open revision, and this pull request drops none; none of the listed conflicts with other open pull requests is in this folder.

Overlap check: read CohomologyOfGroupSchemesAndCurrentAlgebras and EllAdicHomotopyTypesAndWeights for the objects of the changed passages (the closest-roadmap lists name InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology and EffectiveDiophantineMethods; the list by results is empty; the change touches none of their objects). Owners: the colimit description of rational cohomology and Hochschild's comparison, CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 (cited); the ℓ-adic unipotent completion of `π₁` of a normal variety, this roadmap §2.14 (the consumer hands it here).

Source independence: changed passages only: 3 passages (the new sentence of the route, the *Needs:* line, the supplier contract paragraph) compared with 0 published sources, since they cite none, and set beside CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3: own wording; largest share `kim2005`, 136 of 518 linked locators; arrangement not compared, the diff adding, removing or reordering no layer.

Research link: Layers 2 and 4–6 build the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). §2.14 feeds EllAdicHomotopyTypesAndWeights' comparison with 1-minimal models. Rests on the README's purpose and references and the consumer's §8.4.

## Not verifiable

- §2.14 cites no published source, by its own statement, so there was no locator of its own to check against a text.
- Whether the current heads of the other open pull requests conflict with this folder's lines was taken from the computed overlap list, which names no conflict in this folder; no trial merge was made.

## Source issues

- none

## For the human reviewers

- none

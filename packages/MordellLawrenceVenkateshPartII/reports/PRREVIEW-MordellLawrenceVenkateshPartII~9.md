# Review of MordellLawrenceVenkateshPartII (pull request #4811 at e2faae5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 26 lines changed since `ac43bb3`: the complete-reducibility gap of §2.3 is now a citation of LanglandsParameterStacks §2.16, which is on `main` and states what §2.3 uses, and the ownership paragraph now names all seven ClassicalArithmeticCompletion sections that Layer 8 consumes. There is no finding. Two small corrections, neither blocking: five supplier gaps inherited from `main` stay declared, and, in untouched text, 51 locators still give line numbers of a text extraction. Nothing is left for a human to decide.

## C01 — Five supplier contracts inherited from `main` are still declared as gaps

A reader of the supplier contracts cannot tell, for five statements, which section of the supplier owns them: the Griffiths residue description of the Hodge filtration (asked of ComplexComparisonPartII §C5.3), normality of the monodromy group in the derived Mumford–Tate group (ShimuraData §3.4), the Ax–Schanuel theorem for period maps (AbelianSchemesAndArithmeticModuliPartII Layer B3), the relative crystalline comparison (PadicHodgeTheory §8.1) and the Hodge–Tate cocharacter of the image (PadicHodgeTheory §4.4) are each worded "What … must provide" with a `gap:` token (contract lines 3451, 3463, 3470, 3540, 3541). This pull request did not introduce them. The repair is the one applied here to the Eulerian and complete-reducibility contracts: state each in its supplier as a new section at the end of the named layer and cite that section, or state it in this roadmap where it is special to it. This is for a separate change.

## C02 — Untouched text: 51 locators cite a line of a text extraction, which a reader holding the published source cannot resolve

Most stand beside a theorem and a printed page, where the line number can simply go, as the changed passages now do ("LS, Lemma 5.37, p. 56"). In §5.8 (line 1810) "(LS line 3572)" is the only locator for the step that makes `H¹(ℚ_p, P) → H¹(ℚ_p, L)` bijective; "LS, proof of Lemma 8.10, p. 78", which §2.11 gives for the same step (line 1121), would replace it. This is for a separate pull request.

## Previous findings

- The previous review raised no finding. Its small correction C01 (ownership paragraph naming three of seven sections) is repaired: "§§2.18, 2.39, 2.56 and 2.82–2.85 own Eulerian numbers, … the mean, variance and central limit theorem of the descent number". Its C02 (line-number locators) is partly repaired, 53 down to 51; C02 above.

## Verified sound

| Statement | Instances tried | Roadmap side | Supplier or independent side | Result |
|---|---|---|---|---|
| §2.3 criterion, characteristic zero: `H ⊂ G` is G-completely reducible iff `H°` is reductive (citation changed) | `H = 1`; `H = S₃ ⊂ GL₂`; `H` = upper unipotent of `SL₂`; `H` = Borel of `SL₂` | `H°` = 1, 1, `𝔾_a`, `B`: reductive, reductive, not, not | 1 and `S₃` (irreducible, in no proper parabolic) are completely reducible; `𝔾_a` and `B` lie in `B`, in no Levi (a torus has no unipotent ≠ 1) | holds, both directions |
| Same, disconnected `G` with all R-parabolics tested | `G = O₂` over `ℂ`, `H` any closed subgroup | `H°` is 1 or `SO₂`, both reductive | `λ(t)sλ(t)⁻¹ = λ(t)²s` has no limit, so `P_λ = L_λ = SO₂`; every `H` in `P_λ` is in `L_λ` | holds |
| Same, need for characteristic zero | `H = {[[1,a],[0,1]] : a ∈ 𝔽_p}` in `SL₂`, characteristic `p` | `H° = 1`, reductive | `H ⊂ B`, in no Levi: not completely reducible; so the hypothesis "characteristic zero" in §2.3 and §2.16 is needed | control fails as it should |
| Contract bullet for §2.16 against the supplier's statement | hypotheses side by side | `G` over a characteristic-zero field, `G°` reductive, all R-parabolics of §2.3 tested | §2.16: same `G`, R-parabolics `P_λ` for cocharacters of `G⁰`, tested over an algebraic closure; iff `H⁰` reductive | agree |
| Scope bullet on ClassicalArithmeticCompletion (previous C01) | sections cited by Layer 8 | scope: §§2.18, 2.39, 2.56, 2.82–2.85 | Layer 8 Dependencies and contract: the same seven | agree |

The rows of the previous review for untouched statements stand as in the previous review, of `ac43bb3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 (text and *Needs:*) | LanglandsParameterStacks §2.16 | yes, on `main`, "2.16 Complete reducibility in characteristic zero", end of Layer 2 | yes: iff with `H⁰` reductive, for `G⁰` reductive over a characteristic-zero field | its Downstream consumers names this roadmap's §2.3 |
| §2.3 (*Needs:*) | LanglandsParameterStacks §§2.3–2.4 | yes, on `main` | yes (unchanged citation) | — |
| §2.3 | ArithmeticGaloisRepresentations §1.11, *Complete reducibility and closed tuples* | yes, at this head of the pull request (its change to that folder does not touch the target) | yes: G-complete reducibility, the Zariski-closure convention for homomorphisms and the minimal-parabolic Levi projection, for connected reductive `G`; §2.3 cites it only as what LanglandsParameterStacks §§2.3–2.4 extend | unchanged citation |
| §2.3 | ReductiveGroups Layers 6, 6A | yes, on `main` (the pull request does not change that folder) | yes: Layer 6 states that a finite-type affine group in characteristic 0 is linearly reductive iff `G°` is reductive, which is the use after the criterion; Layer 6A states characteristic-zero Levi complements and their conjugacy under `U(k)` | Layer 6A is stated for connected `G`; unchanged citation, passed in the previous review |
| Layer 2 Dependencies | LanglandsParameterStacks §§2.3–2.4, 2.16 | yes | yes | — |
| Scope and ownership; supplier contracts | LanglandsParameterStacks §2.16 | yes | yes | contract bullet says "Consumed in §2.3", which is where it is used |
| Scope and ownership | ClassicalArithmeticCompletion §§2.18, 2.39, 2.56, 2.82–2.85 | yes; §§2.82–2.85 at this head of the pull request, the rest on `main` | yes (read in the previous review; headings confirmed again) | — |

- Changed passages reviewed: the criterion sentence and *Needs:* line of §2.3, the Layer 2 Dependencies, two Scope and ownership bullets, the ReductiveGroups contract sentence, the LanglandsParameterStacks contract bullet. No layer, heading or Lean declaration added or removed.
- Source locators checked against the text: 1 (LS, Lemma 5.37, printed p. 56; LS lines 2574–2577; its proof cites Bate–Martin–Röhrle).
- Cross-roadmap citations resolved: LanglandsParameterStacks §§2.3, 2.4, 2.16 and ReductiveGroups Layers 6, 6A on `main` (the pull request changes neither folder); ArithmeticGaloisRepresentations §1.11 and ClassicalArithmeticCompletion §§2.82–2.85 at this head.
- Dependency check output: `depcheck: 33 roadmaps, 174 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MordellLawrenceVenkateshPartII/Suggested.lean` gives one warning, `sorry` at line 94. The file is unchanged since the previous review; the elaborated type of `integralHypersurfaces_not_zariskiDense` was read again against §9.3 and agrees. No padding probe rerun on the unchanged file.
- Automatic checks: the worker's run on this head passed every check.
- Pull request text: the description's table row "ClassicalArithmeticCompletion | §§2.82–2.85" and "Every cited roadmap is on `main`" agree with this head. The citation of LanglandsParameterStacks §2.16 reached the branch from `main` and is no change of this pull request, so the description need not state it.
- The `gap:` tokens left in the README: 5 slugs, all inherited (C01); `gap:complete-reducibility-reductive-criterion` occurs nowhere.

Overlap check: read SheafConvolutionOnAbelianVarieties, MordellLawrenceVenkatesh, GaloisSectionsPadicPeriodMaps; nothing shared. The characteristic-zero complete-reducibility criterion has one owner, LanglandsParameterStacks §2.16, and this roadmap cites it.

Source independence: changed passages only; 3 passages (the §2.3 sentence, the §2.16 contract bullet, the scope bullet) compared with 1 source (LS, Definition 5.36 and Lemma 5.37, pp. 55–56), none shared beyond the forced statement; largest share LS (count not redone: the change adds no locator); contents not compared, the change adding, removing and reordering no layer.

Research link: Layers 0–6 and 10 carry the method and main theorems of Lawrence–Sawin (2025), Shafarevich finiteness for hypersurfaces in abelian varieties; Layers 7–9 extend Lawrence–Venkatesh (2020), whose §10 Eulerian estimates Layer 8 states. Rests on the README's overview and references and on the LS text read.

## Not verifiable

- The seeded-sample targets (§§0.6, 0.7, 1.1, 2.6, 2.11, 4.3, 4.4, 4.5, 5.3, 5.7, 6.1, 8.6, 9.1, 10.1, 10.7): none falls in a changed passage or is cited by one, so none was checked in this incremental re-review.
- Bate–Martin–Röhrle, the reference LS gives for Lemma 5.37: not in the sources held; the statement was checked on instances instead.
- Public formalisations outside the pinned libraries matching the `Suggested.lean` declarations: not searched; the file is unchanged.

## Source issues

- none

## For the human reviewers

- none

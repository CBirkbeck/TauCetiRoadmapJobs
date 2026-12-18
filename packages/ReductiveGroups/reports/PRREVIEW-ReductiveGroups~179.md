# Review of ReductiveGroups (pull request #6701 at e1411a3)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `11b3c3e`, so this round read the pull request's title and description against this head. Accepted: no finding. The description's ReductiveGroups bullet now states the two new layers, the two new `Suggested.lean` theorems and the new suppliers, and each of its sentences about this folder agrees with the head. There is one small correction (another open pull request gives the number 7.5 to a different section) and no format note. One deferred finding stands, which only a change outside this folder settles; nothing else is left for a human to decide.

## C01 — The number 7.5 is given to two different sections by two open pull requests, and the description does not say so

A reader of the description learns that #3027 carries the same §7a.6 and how that resolves, but not that #7144 adds to this README a section `### 7.5 Root spaces of the Lie algebra and the Lie algebras of standard parabolics`, while this pull request adds `### 7.5 Centralizers of semisimple elements`. The two are different sections under one number, both placed after §7.4, which is the last section of Layer 7 on `main`. The second of the two to merge renumbers its addition and its citations. For this pull request those are the eleven mentions of §7.5 in this README and DeligneLusztigTheory's citations of ReductiveGroups §7.5 (in its §§1.2 and 1.6, its *Needs:* lines and its supplier contracts), and the description's own mentions.

A sentence in the description would cover it, for instance: "#7144 adds a different section to ReductiveGroups under the number 7.5; whichever of the two merges second renumbers its section and the citations of it." (For §7a.6, shared with #3027 under the same title, the description already says what happens.)

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: the description's bullet now reads "The Harish-Chandra series and the Gelfand–Graev representations form two new layers, 7h and 7i … `Suggested.lean` gains two theorems of §7.5 … InductionRestriction and … SemisimpleAlgebras become suppliers".
- C02 — repaired: the description now says "#3027 adds §7a.6 under the same number and title with its earlier text, which merging `main` there replaces once this part is merged". The like case of §7.5 and #7144 is C01 above.
- R01 of the review before it — not repaired: deferred (D01)

## Verified sound

| statement | instances tried | value on the description's side | value at the head | result | change |
|---|---|---|---|---|---|
| Title: "45 sections in eight roadmaps" | sum of the bullets | 22+14+2+2+2+1+1+1 = 45; eight roadmaps with new sections | ten folders changed, two with no new section (GeometryOfNumbersAndQuadraticArithmetic, ReductiveGroupsPartII), as stated | holds | none |
| "ReductiveGroups (14)" | added units in the diff against `main` | 14 | 11 headings (7.5, 7a.4–7a.6, 7h.1–7h.3, 7i.1–7i.3, 9D.11) + 3 bold labels (7C.6, 7b.1, 7c.1) = 14 | holds | none |
| "two new layers, 7h and 7i, and Layer 9E, whose title now names them" | layer list at merge base and head | 2 added, 1 retitled | 25 layers kept, +7h, +7i; 9E title ends "7a–7f, 7h and 7i"; its text extends §§7a.4–7a.6, 7b.1, 7c.1 | holds | none |
| "`Suggested.lean` gains two theorems of §7.5" | declarations added | `reductive_identityComponent_centralizer`, `geometricallyConnected_centralizer_of_simplyConnected` | both present (file lines 373, 391), `[IsAlgClosed k]`; 0 removed | holds | none |
| New suppliers | contract headings added | InductionRestriction, SemisimpleAlgebras; §7a.6 cites SchemeAndStackFoundations §§1.1, 1.15 | three headings added; the third (EtaleCohomologyFoundations F.0.1–F.0.2) records a use `main` already has in Layer 9D | holds | none |
| §7a.6 as described against #3027 | the section at this head | SGA 1, Exp. II, Cor. 4.6; Dudas–Michel Thm 7.3 for surjectivity; commutative paragraph | all three present in §7a.6; #3027's head has §7a.6 under the same title | holds | none |
| "§9D.11 … (`main` has since given the number 9D.10 to another section)" | headings at head | 9D.10 other, 9D.11 unitary | `### 9D.10 Inner twists over an arbitrary field`, `### 9D.11 Unitary groups of Hermitian spaces` | holds | none |
| "15 files", "five `Suggested.lean` files" | diffstat against `main` | 15; 5 | 15 files; DeligneLusztigTheory, EtaleDualityAndPerverseSheaves, FiniteGroupInvariants, ReductiveGroups, ReductiveGroupsPartII | holds | none |
| §7.5 (cited by the description; no statement changed) | `GL₃`, `s = diag(a,a,b)`, `a ≠ b` | roots with `α(s) = 1`: `±(e₁−e₂)`; dim `3 + 2 = 5` | `C_G(s) = GL₂ × GL₁`, dim `4 + 1 = 5`, connected, reductive | holds | none |

The rows for every other statement stand as in the previous review, of `11b3c3e`: no statement of the folder changed.

- Folder diff since `11b3c3e`: empty (0 lines). No changed section, so no new supplier citation to tabulate.
- Changes outside the folder since `11b3c3e`: six files, all in folders that are the pull request's own (DeligneLusztigTheory, EtaleDualityAndPerverseSheaves, FiniteGroupInvariants, GeometryOfNumbersAndQuadraticArithmetic). The diff against `main` outside the ten own folders is empty.
- Overlaps resolved at the open heads: #3027 (`### 7.5 Centralizers of semisimple elements`, `### 7a.6 The Lang map as a finite étale torsor`, same titles as here); #7144 (`### 7.5 Root spaces of the Lie algebra …`, a different section). No id this README cites is dropped by an open pull request; this pull request drops no id.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 143 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 15 `sorry` warnings and nothing else; no `set_option`.

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, ReductiveGroupsPartIII, CohomologyOfGroupSchemesAndCurrentAlgebras and FiniteReductiveGroups as in the previous review; nothing changed in this folder since; FiniteReductiveGroups (with OrbitMeasuresOnAdelicGroups §4.1 and HermitianFormsAndLattices §0.2) shares the new sections, owner unsettled on `main` (D01, deferred).

Source independence: changed passages only; no passage of the folder changed since `11b3c3e`, so none was compared this round; largest share of the new locators Dudas–Michel 2015, about 15 of 30, as before; no layer added, removed or reordered since the previous comparison of contents (independent).

Research link: Layers 7a–7i are the finite-group inputs of Harish-Chandra theory (Howlett–Lehrer 1994; Dudas–Michel 2015, §§10–11) and of Deligne–Lusztig 1976, which DeligneLusztigTheory consumes; §7.5 and 7C.6 are Steinberg's 1965 theorems on regular elements. Rests on the README's references and the Steinberg and Dudas–Michel texts read.

Scope: mainstream mathematics — the added sections state theorems of Steinberg (Publ. Math. IHÉS 25, 1965, read on Numdam), Deligne–Lusztig (Ann. of Math. 103, 1976), Howlett–Lehrer (J. Algebra 165, 1994) and Digne–Michel (Cambridge University Press, 1991), the last three as the References give them; Dudas–Michel 2015 is lecture notes used for locators. No source is the author's own.

## Not verifiable

- Platonov–Rapinchuk–Rapinchuk 2023, §2.3.3 and Prop. 2.35 (3) (§9D.11): Cambridge University Press, no open copy.
- Steinberg 1968, Thm 8.1†; Humphreys 1995, §§2.2†, 2.11†; Borel, §9.1†; Deligne–Lusztig 1976, §1†; Digne–Michel 1991, Ch. 14†, and 2020†; Digne–Lehrer–Michel 1992, §2† and Thm 2.9†: paywalled or no legal copy found; the README marks them unchecked.
- The description's sentences comparing this head with #3027's version of the README, beyond the headings of §§7.5 and 7a.6: #3027's text was not compared line by line.

## Source issues

- none

## For the human reviewers

- none

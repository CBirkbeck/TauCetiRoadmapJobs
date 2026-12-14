# Review of GL2ModularityLifting (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 36 changed lines since `5a55bde`, which repair the previous small correction. §0.1 keeps its statement and names the two pinned Tau Ceti theorems that prove the odd-involution field descent, and `Suggested.lean` no longer restates it. There are no findings and no small corrections; the title and description agree with this head. One format note is carried, not blocking. Nothing is left for a human to decide beyond the two deferred findings already on record.

## N01 — In the needs lines of §§7.1 and 7.2 the quoted title belongs to a section, not to the layer cited

Carried from the previous two reviews; the lines are unchanged (now lines 1743 and 1765). They read "AlgebraicModularFormsAndSerreWeights Layer 7, “S-type and modularity predicates”". Layer 7 of that roadmap is titled "Residual modularity and the classical target"; "S-type and modularity predicates" is its §7.5, which is what the two propositions use. "AlgebraicModularFormsAndSerreWeights §7.5, “S-type and modularity predicates”" would match the heading.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- C01 — repaired: §0.1 (line 61) now ends "*In Tau Ceti:* `TauCeti.exists_continuous_isSemisimpleRepresentation_character_eq_of_odd_involution` (existence on `K²`, …), `Representation.nonempty_equiv_of_character_eq_of_odd_involution` (uniqueness …)"; `odd_involution_descent` has left `Suggested.lean`, whose docstring says why.
- N01 — not repaired: lines 1743 and 1765 still read "Layer 7, “S-type and modularity predicates”"; written again above as a format note.

The previous report raised no finding (R-numbered); the repair introduced no new problem: the README sentence that described `odd_involution_descent` went with the declaration, and no other line of the README names it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1 odd-involution field descent against the two declarations its new `*In Tau Ceti:*` line names | `g=h=k=1`, `T(1)=2`; `G=ℤ/2`, `diag(1,−1)`; `Q₈` over ℝ; `T≡3`; hypotheses of README vs pin | `2+2−4−4−4+8=0`; trace at `c` is 0, identity at `c,c,c`: `0+0−0−0−0+0=0`; `Q₈`: only involution `−1` has `T=−2≠0`, so no descent claimed (none exists, Schur index 2); `T≡3`: `3+3−27+27=6≠0` | README and pin agree: pin takes a topological monoid with continuous multiplication, `2≠0`, `T` continuous, `T(1)=2`, the three-variable identity, `c²=1`, `T(c)=0`; concludes semisimple ρ on `K²`, continuous entries, character `T`; uniqueness for `finrank = 2` on both sides | none |

The rows for the untouched statements stand as in the previous review, of `5a55bde`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | IntegralHeckeAndGaloisDeterminants §§0.5, 1.2–1.3 | yes, on main: §0.5 "Characteristic coefficients and trace comparisons", §1.2 "Field structure and semisimple reconstruction", §1.3 "Henselian lifting and generalized matrix algebras" | yes: trace/determinant comparison and semisimple reconstruction over a field | needs line unchanged by this round |
| §0.1 | ArithmeticGaloisRepresentations Layer 1 | yes, on main: "Layer 1: continuous representations and integral models" | yes: continuous representations of profinite groups | unchanged |
| §0.1 | LocalGaloisDeformationRings §F.2.11 | yes, at this head: "F.2.11 Continuous pseudodeformation rings" | yes: the representing pseudodeformation ring the item says it does not define again | unchanged |

- Changed passages: `README.md` 3 lines (one sentence of §0.1 removed, the `*In Tau Ceti:*` line added, on one line), `Suggested.lean` 33 lines (the docstring paragraph and the removal of `odd_involution_descent`). No layer, heading, locator or needs line changed.
- Library declarations opened at the pin: 2, both in `TauCeti/RepresentationTheory/Character/OddInvolution.lean`: `TauCeti.exists_continuous_isSemisimpleRepresentation_character_eq_of_odd_involution` and `Representation.nonempty_equiv_of_character_eq_of_odd_involution`; names, namespaces and the glosses in parentheses ("existence on `K²`, with continuous matrix entries"; "uniqueness up to isomorphism among two-dimensional semisimple representations") match their statements.
- Record of the roadmap: against the merge base no layer or item is removed or retitled; §0.1 keeps its full statement, and the four headings §§5.19–5.22 are the only ones added.
- Cross-roadmap citations resolved: 3 rows above.
- Seeded sample: none of the fifteen targets falls in a changed passage; no source locator was added or changed, so none was read again.
- Pull request text: title and description read against this head. The sentences on this folder hold: §§5.19–5.22 are added (table row), the citation of §5.19 replaces EllipticCurveModularityTotallyReal's gap token, `Suggested.lean` "no longer states `odd_involution_descent`", "README §0.1 keeps the statement and names the two theorems, and the file states no headline, its docstring saying why". The counts "README files (24) and eight Lean files" match the pull request's file list (24 and 8). The description as quoted is cut inside "Notes for review"; what follows the cut was not read.
- Dependency check: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No change of the pull request lies outside the roadmap folders it names as its own.
- The automatic checks all pass on this head. `lake env lean` on `Suggested.lean`: no error and no warning (the file declares nothing, so there is no `sorry`); there is no declaration for the signature comparison or the one-tactic probe.

Headline theorems: the one headline statable at the pins (§0.1) is proved at the pin and, by the rule for a roadmap on main, is not restated; the docstring names each other headline group and the carriers it lacks, unchanged from the previous review.

Overlap check: read ClassicalSerreModularity, SerreModularityByCompatibleSystems, CompletedCohomologyAndLocalGlobalCompatibility, PotentialModularityAndCompatibleSystems and PotentialAutomorphyInfrastructurePartII as in the previous reviews; nothing shared, the change naming library declarations only. The one other open pull request that changes this folder merges cleanly; no cited id is dropped by an open pull request and this one drops none.

Source independence: changed passages only: 2 passages (the `*In Tau Ceti:*` line and the docstring paragraph), which state library facts, cite no source and share no wording with one; no layer is added, removed or reordered, so the contents were not compared; the largest share of the locators is kw2, as in the earlier reviews.

Research link: Layers 1–6 are the lifting theorems of Khare–Wintenberger (2009) and Kisin (2009) behind Serre's conjecture. §§5.19–5.22 are Breuil–Diamond's (2014) weight-two theorem with Gee–Kisin's (2014) prescribed-component lifts, which Freitas–Le Hung–Siksek (2015) use for elliptic curves over real quadratic fields. Rests on the README and on the texts read.

## Not verifiable

- Kisin's *Moduli of finite flat group schemes, and modularity* ((3.1.1)–(3.4.11), cited by §5.20) is an author DVI file that the sources service cannot read; nothing read this round rests on it.
- The part of the pull request's description after the cut of the quoted text (inside "Notes for review") was not available and is outside this check.

## Source issues

- none

## For the human reviewers

- none

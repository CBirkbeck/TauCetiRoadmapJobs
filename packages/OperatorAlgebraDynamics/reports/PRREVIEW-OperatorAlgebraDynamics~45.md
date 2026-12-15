# Review of OperatorAlgebraDynamics (pull request #6303 at 6be1d50)

**Verdict:** accepted

**Summary.** An incremental re-review of the 57 lines changed since `98088af`, and of the title
and description against this head. The change adds source locators to D6, §D6.FullGroups and
§D6.AmenableActions, two References entries and a reworded Scope sentence; every added locator
was read at its place and supports the sentence it stands in, and no statement changed. Accepted
with one small correction (the description does not mention the two works the References gain)
and no format notes. Nothing is left for a human to decide.

## C01 — The description does not say that the References gain two works

The description's paragraph on OperatorAlgebraDynamics ends "The References entry of Sims's notes
adds the places in its Chapter 2 that D6 and §D6.FullGroups cite." At this head the References
also gain two entries, Nekrashevych (arXiv:1511.08241v2) and Buss–Echterhoff–Willett
(arXiv:2003.03469v7), and §D6.AmenableActions now identifies its definition with the latter's
quasi-central approximation property. For the other roadmaps the description lists such gains, so
a reader takes the list for this one as complete. A sentence that would be right, after the one
quoted: "The References gain Nekrashevych (arXiv:1511.08241v2), which §D6.FullGroups cites for
the topological full group, and Buss–Echterhoff–Willett (arXiv:2003.03469v7), which
§D6.AmenableActions cites for the quasi-central approximation property, its equivalence with
amenability and the commutative case."

## Previous findings

The previous report, of `98088af`, had no finding. Its three small corrections:

- C01 — repaired: D6 cites Sims, Definition 2.4.1, Lemmas 2.4.2 and 2.3.2; §D6.FullGroups cites
  Sims and Nekrashevych, Definition 2.3; §D6.AmenableActions cites Buss–Echterhoff–Willett, Remark
  4.2, Theorems 1.6 and 5.15; References have both new works.
- C02 — repaired: "Non-Hausdorff groupoids are outside this roadmap, except for the étale ones
  with locally compact Hausdorff unit space, their bisections and the topological full groups of
  the ample ones (§D6.FullGroups)".
- C03 — repaired: the first open point of the description now lists the targets of D6,
  §D6.FullGroups and §D6.AmenableActions; each item listed is a "Prove that" of the head.

## Verified sound

### Adversarial table

The diff changes no statement; the rows are the statements its added locators stand at and the
reworded Scope sentence.

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| 1 | D6: étale (r, s local homeomorphisms); `G⁰` open | Sims Definition 2.4.1, Lemma 2.4.2, printed p. 12 | source asks it of r only, as the README now says; inversion swaps r and s; lemma states `G⁰` open for étale G | holds, locator right | none |
| 2 | `G⁰` closed ⇔ G Hausdorff | Sims Lemma 2.3.2, p. 11; `X∪{γ}`, `X={0}∪{1/n}`, γ doubling 0 | source: locally compact G, Hausdorff `G⁰` (Definition 2.3.1, p. 10); étale over LCH `G⁰` is locally compact; example: `1/n→γ`, `G⁰` not closed, γ and 0 not separated | holds, hypotheses cover | none |
| 3 | `[[G]]` = compact open full bisections, compact `G⁰` | Nekrashevych Definitions 2.1 (p. 3), 2.3 (p. 4); one-unit groupoid H | source bisections are compact open, `s(F)=r(F)=G⁰`, Cantor unit space standing; H: `[[H]]=H`, homeomorphism group trivial, so sets of arrows ≠ homeomorphisms unless effective | holds, locator right | none |
| 4 | four conditions ⇔ quasi-central approximation property | Buss–Echterhoff–Willett Remark 4.2, p. 42; `G=ℤ/2`, `A=ℂ`, `ζ=(1,1)/√2` and `ζ=(1,0)` | source keeps `‖ξ‖₂≤1` and `‖ξa−aξ‖₂→0`, replaces the rest by `⟨ξ,λ_gξ⟩→1` strictly; `(1,1)/√2`: `⟨ζ,gζ⟩=1`, `‖ζ−gζ‖²=0`; `(1,0)`: 0 and 2; `‖ζ−gζ‖²=2−2Re⟨ζ,gζ⟩` | both forms agree | none |
| 5 | that property ⇔ amenability (Definition 1.3) | Theorem 1.6, p. 7 | (i) amenable ⇔ (iv) (QAP); heading credits Theorem 4.4 and Ozawa–Suzuki, as the README says | locator right | none |
| 6 | `C₀(X)`: amenable ⇔ topologically amenable | Theorem 5.15, pp. 56–57 | items (1) topologically amenable, (3) amenable, `(1)⇔(2)⇔(3)` for every locally compact G; discrete Γ is a case | locator right | none |
| 7 | Scope sentence | its readings | one reading: non-Hausdorff groupoids excluded except the étale ones of §D6.FullGroups with their bisections and full groups | unambiguous | none |

The rows of the other statements stand as in the previous review, of `98088af`.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §D6.FullGroups | LieGroupoidsPoisson §G0.0 | yes, main | yes: topological groupoids, restriction to a subset of objects | unchanged since main in this branch |
| §D6.FullGroups | VonNeumannAlgebras §11.15 | yes, main | yes: measured full group, named as a different object | not a need |
| §D6.AmenableActions | AmenableGroups §2.4 | yes, main | yes: discrete characterisation of amenability | Check only |
| §D6.AmenableActions | AmenableGroups §3.5 | yes, main | yes: free group on two generators not amenable | Check only |

- Source locators checked against the text: 10, all added by the change. sims-groupoids2017
  lines 456 (Definition 2.3.1, p. 10), 464 (Lemma 2.3.2, p. 11), 529 and 532 (Definition 2.4.1,
  Lemma 2.4.2, p. 12); nekrashevych2015 lines 134 (Definition 2.1, p. 3), 171–181 (Definition 2.3
  and the remark after it, p. 4); buss-echterhoff-willett2020 lines 160 (Definition 1.3, p. 6),
  205 (Theorem 1.6, p. 7), 1792–1798 (Remark 4.2, p. 42), 2430–2440 (Theorem 5.15, pp. 56–57).
  Pages are the printed ones, read from the running heads.
- Seeded sample: the three targets (the saddle flow, D5.Fields, the concrete Cuntz families) lie
  outside the changed passages and stand as in the previous review.
- Library declarations opened at the pins: none new; the change names no library declaration.
- Cross-roadmap citations resolved: 4, on main; the three supplier READMEs in this branch equal
  main's.
- Record: against the merge base the head adds two headings and removes none; no layer, item or id
  is removed or renumbered. Nothing outside the pull request's own folders changes.
- Dependency check: `depcheck: 31 roadmaps, 126 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:`
  line.
- Automatic checks: all passed at this head. `Suggested.lean` is unchanged; `lake env lean` exits
  0 with 18 `declaration uses sorry` warnings and nothing else.
- Title and description: "61 sections in eight roadmaps" equals the table's count (6, 10, 14, 10,
  2, 7, 1, 11); the paragraph on this roadmap and its open points agree with the head, except
  C01. The other open pull request touching this folder merges cleanly with this one.

Overlap check: read OperatorKTheory, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras and
HilbertModules; nothing shared. VonNeumannAlgebras §11.15 owns the measured full group `[R]`,
which §D6.FullGroups names as a different object.

Source independence: changed passages only; 6 passages compared with 3 sources
(sims-groupoids2017 Definitions 2.3.1, 2.4.1, Lemmas 2.3.2, 2.4.2; buss-echterhoff-willett2020
Remark 4.2, Theorems 1.6, 5.15; nekrashevych2015 Definition 2.3 and its remark), none shared
beyond forced formulas; largest share williams-cpcsa-draft31, about 34 of about 90 locators;
contents not compared, no layer being added, removed or reordered.

Research link: D5–D6 state the groupoid equivalence and étale ideal theory of Muhly–Williams
(2008), Sims–Williams (2012) and Takeishi (2014), the README's sources. The new sections define
the topological full groups of Nekrashevych (arXiv 2015) and the amenable actions that
Buss–Echterhoff–Willett (arXiv 2020) characterise. Rests on the README and the texts read.

## Not verifiable

- The seeded "Concrete Cuntz families" target cites Cuntz 1977, §1, recorded as uncertified and
  not readable; it is outside the changed passages and was checked by computation in the previous
  review.
- The description was read in full as it stands on the pull request; nothing in it was left
  unchecked for this folder.

## Source issues

- none

## For the human reviewers

- none

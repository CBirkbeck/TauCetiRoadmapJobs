# Review of ResolutionInPositiveCharacteristicPartII (pull request #9181 at 9dfa4a8)
**Verdict:** accepted

**Summary.** Accepted: the only change since the last review is the renumbering of every citation of the supplier section *p-bases of rings* from DerivedDeRhamCohomology §0.27 to §0.28, and each of the fourteen changed lines now points at the section that states what it uses. There is one small correction, to a sentence of the description, and no format note. The deferred numbering item stands, and the licence question recorded earlier remains for the human reviewers.

## C01 — The description still speaks of ResolutionInPositiveCharacteristicPartV's section as one a pull request adds

The fourth paragraph of the description says that *p-bases of rings* goes on from the section "that ResolutionInPositiveCharacteristicPartV's pull request (#7897), earlier still in the merge order, adds to the end of DerivedDeRhamCohomology Layer 0". That section is on main now, as DerivedDeRhamCohomology §0.27, and the next paragraph of the same description says so ("§0.27 is the section of #7897 (merged)"), so the two paragraphs disagree about whether a pull request still has to merge first. The text that would be right: "*p-bases of rings* also goes on from DerivedDeRhamCohomology §0.27, *p-bases of local rings and regularity over a perfect field*, on main: it cites that section by title for …".

## Deferred findings

- D01 — stands

## Previous findings

The previous report has no finding (R); its two small corrections are accounted for.

- C01 — repaired: the description now says "LocalFieldsRamificationPartII also names what its new section §5.7 uses in the Dependencies of its Layer 5 and in its supplier contracts, names this roadmap … among its downstream consumers, and adds Teissier 2003 to its references."
- C02 — repaired: the validation paragraph now reads "outside the roadmap folder, the only changes are the supplier additions, the edits to existing lines of SaturationAndQuantifierElimination §§1.3 and 2.2 and of its supplier contracts described above, and the fingerprint-change record".

## Verified sound

Incremental re-review of 28 changed lines since 2a39658 (14 lines of the README, each changed only in the id `§0.27` → `§0.28` of DerivedDeRhamCohomology's section *p-bases of rings*; `Suggested.lean` and `metadata.toml` unchanged). No section, target or source is added.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.3 route: a p-independent family is algebraically independent over a perfect subfield (DerivedDeRhamCohomology §0.28(a)) | K = F_p(t): x = (t) over F_p; x = (t^p); x = (t) over the subfield F_p(t) | (t): 1, …, t^(p−1) independent over F_p(t^p), t transcendental. (t^p): t^p·1 − 1·x = 0, not p-independent. Over F_p(t): t algebraic, subfield not perfect | holds; one direction only, and "perfect" is needed, as the cited clause states | none |
| 8.2 route, step 2: a p-basis among the generators has n entries (§0.28(a), (g), (f)) | A = k[t], q = 0, G = {t}; K = k(s, t), k perfect | {t} p-spans k[t] as k = k^p; p-rank k(t) = 1 = trdeg; [k(s,t) : k(s^p,t^p)] = p², p-rank 2 = trdeg | agrees with clause (f): p-rank(K) = p-rank(k) + trdeg, p-rank(k) = 0 | none |
| 4.5 route, q = 0: a shift by 0 is the constant map (§0.28(d)) | K = F_p(t), x = (t), Taylor shift t ↦ t + q·T at q = 0 | f(t + 0·T) = f(t): σ_0 = id, σ_j = 0 for j ≥ 1; the lift with t ↦ t is unique by (d) | holds | none |

Rows for untouched statements stand as in the previous review, of 2a39658.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | ResolutionInPositiveCharacteristicPartV §2.1 | yes, on main, `### 2.1 Cartier frames` | yes: Cartier coefficients as p-th roots of coordinates in `TauCeti.IsPBasis.fintypeBasis`, clause (a) (additive, C_e(a^p·f) = a·C_e(f), C_e(x^e′) = δ), Cartier frames, clause (d), and the API bullet on d·a | unchanged item; the paragraph that cites it gained only the sentence on §0.28 |
| 3.1 | ResolutionInPositiveCharacteristicPartIII §2.2 | yes, at the head of ResolutionInPositiveCharacteristicPartIII's pull request (0d7bd27), `### 2.2 Cartier frames and denominators`; not on main | yes: a denominator for (A, x) is d ∈ K with d·C_e(f) ∈ A for all f ∈ A and all e, for any k-subalgebra A ⊆ K | unchanged item |
| 3.3 | DefectOfValuedFields §2.7 | yes, `### 2.7 Valuation p-bases` at this head | yes: clause (a), valuation-independent p-monomials iff p-independent symbols | unchanged item |
| 3.3 | DerivedDeRhamCohomology §0.28 | yes, `### 0.28 p-bases of rings` at this head | yes: clause (a), algebraic independence over perfect subfields | renumbered from §0.27 |
| 3.3 | LocalFieldsRamificationPartII Layer 5 (section *The graded ring of a valuation and Gauss valuations*) | yes, at the head of ResolutionInPositiveCharacteristicPartIII's pull request (0d7bd27), label 5.7 | yes: clause (a), the graded domain | unchanged item; numbering is D01 |
| 4.5 | DerivedDeRhamCohomology §0.28 | yes | yes: clause (a), p^r-bases; clause (d), exactly one lift | renumbered |
| 8.2 | ResolutionInPositiveCharacteristic §3.3 | yes, on main | yes: smoothness off a subspace and regularity | unchanged item |
| 8.2 | ResolutionInPositiveCharacteristicPartV §1.3 | yes, on main | yes: centred valuations and domination | unchanged item |
| 8.2 | DerivedDeRhamCohomology §0.28 | yes | yes: clauses (a) localisation, (f) p-rank = trdeg over perfect k, (g) a p-spanning family of a regular local ring contains a p-basis | renumbered |

- Renumbering: all 17 occurrences of DerivedDeRhamCohomology §0.27 in the README became §0.28; none remains; `Suggested.lean` names neither id. On main and at this head §0.27 is *p-bases of local rings and regularity over a perfect field*, which the README cites by title only.
- Prose citations outside *Needs:* lines (the Summary's list, 3.1, the Dependencies of Layers 3, 4 and 8, Scope and ownership, the supplier contracts): each names *p-bases of rings* with §0.28, and §0.28 states the Cartier coefficients of rings that 3.1 attributes to it.
- Seeded sample: 3.1 and 8.2 fall in changed lines; their source locators (OAI26lib) are untouched and stand as checked before. No locator was added.
- Lean: `lake env lean` on `Suggested.lean` gives three `sorry` warnings and nothing else; the file is unchanged since 2a39658, so the binder and padding checks stand.
- Automatic checks: dependency check and section check pass (output below); no supplier gap; the diff outside the five declared folders and the fingerprint record is empty; `core = true` is present. Two reports are set aside below.
- Pull request text: title, summary block and prose read against the head. The description states the renumbering ("the section added here is §0.28 since the merge of main"); C01 is the one sentence left from before the merge.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: one changed citation compared (the filed section on p-bases of rings in board issue 40703 is carried as DerivedDeRhamCohomology §0.28, following the unit to the id it has now); departures: none.

```text
depcheck: 159 roadmaps, 1120 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartIII (#9170 at 0d7bd27)
sections: 0 finding(s) against fb0459e8f4e0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the previous audit of ResolutionInPositiveCharacteristicPartIII, ResolutionInPositiveCharacteristicPartV, ResolutionInPositiveCharacteristicPartVII, ResolutionInPositiveCharacteristicPartIV, ResolutionInPositiveCharacteristicPartVI and LocalUniformization stands; Part III's head was reopened: its DerivedDeRhamCohomology section is §0.29 there, so §0.28 has one adder; nothing newly shared. Two adders of one id remain for LocalFieldsRamificationPartII §5.7 and DefectOfValuedFields §8.5: the second to merge renumbers its addition and its citations (D01).

Source independence: changed passages only; 14 changed lines compared, each differing from the reviewed text in one section number, 0 sources newly compared, none shared. The previous comparison stands: OAI26lib has the largest share, 48 of 48 locators; no layer was added, removed or reordered.

Research link: the graded ring of a valuation and its transcendence-degree formula, used in 1.4 and 8.3, are tools of Teissier's valuative programme for local uniformization (Teissier 2003, §2.3 and Proposition 3.5; README References). GAR_k is the affine core of log resolution in positive characteristic (README Summary).

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the published, personal and importance tests: openai/math, lean/OAI at 25d68c0 (unrefereed, read at the repository), carries `affine_resolution`, `exists_finite_frame_cover`, `Weight.exists_of_multigrading` and the central notions. Field: algebraic geometry. No cited author matches CBirkbeck.

## Not verifiable

- none

Automatic checks set aside as false positives: the two reports that the README and the `Suggested.lean` of SaturationAndQuantifierElimination change existing lines and so are more than a supplier addition; that folder is one of the pull request's own, with a review of its own, the description names those edits, and nothing outside the declared folders and the fingerprint record changes.

## Source issues

- none

## For the human reviewers

- Licence: `Weight`, `MarkedAlgebra`, `ValuationFamily` and `ExtensionData` in `Suggested.lean` follow, field for field with new names, structures in openai/math (lean/OAI/AlgebraicGeometry/Resolution, commit 25d68c0, Apache-2.0). Whether a notice is needed remains for a human to decide.

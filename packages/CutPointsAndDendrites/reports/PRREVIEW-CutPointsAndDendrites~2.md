# Review of CutPointsAndDendrites (pull request #9923 at ae8dcea)
**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 20 lines added to the module docstring of `Suggested.lean` since 2d662b5, and both small corrections of the previous review are repaired with no new problem. Every declaration the new paragraph names exists with the section it is given, and what it says of the sanity checks was confirmed by elaboration. There are no findings, no small corrections and no format notes; the questions left to the human reviewers are those of the previous review, since the book sources still cannot be read.

## Previous findings

- C01 — repaired: the module docstring now lists eleven headline declarations by name and section, and marks `Set.Separates.symm`, `notMem_left`, `notMem_right`, `ne` and `HasMengerOrderLE.mono` as sanity checks of their definitions.
- C02 — repaired: the description now says the roadmap "takes §§0.1 and 2.1 of UnicoherentSpaces … and §§1.2, 4.1 and 4.2 of ArcwiseConnectedness … Both roadmaps are on `main`."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Docstring's list of headline theorems (11 names, §§1.1, 2.1, 3.2, 3.3, 4.1, 6.2, 6.3, 6.4) | each name searched as a declaration; its own docstring's section read | 11 of 11 declared; section labels agree; hypotheses agree with the README Summary (T₁ for arc and circle, compact connected metrizable in §6.4) | true | none |
| "only unfold a definition": `Set.Separates.symm`, `notMem_left`, `ne` (§0.1) | proofs written on a copy of the file against the real body of `Set.Separates` | `symm`: swap `u`, `v`, `union_comm`, both disjointness clauses reversed; `notMem_left`: `p ∈ u ⊆ sᶜ`; `ne`: `p ∈ closure u`, `q ∈ v`, disjoint. All elaborate | true | none |
| `HasMengerOrderLE.mono` (§6.1) | proof on a copy of the file | same neighbourhood `v`; `encard ≤ m ≤ n` by transitivity of the cast. Elaborates | true | none |
| `DendriteSpace.pathConnectedSpace` "follows at once from the instance before it" (§5.1) | proof on a copy of the file | `pathConnectedSpace_iff_connectedSpace.mpr inferInstance` elaborates, using the local path connectedness instance | true | none |

The rows for the statements the diff does not touch stand as in the previous review, of `2d662b5`.

No changed passage cites another roadmap, so no table of supplier citations is owed; the docstring's untouched paragraph on UnicoherentSpaces is as before.

- Names of the changed passage resolved in `TauCetiRoadmap/CutPointsAndDendrites/Suggested.lean`: 17 of 17 (11 headlines, 5 sanity checks, 1 instance).
- Elaboration: `Suggested.lean` elaborates at this head, `sorry` the only warning; a copy with the probe proofs appended elaborates too.
- Dependency check: `depcheck: 168 roadmaps, 1147 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Changes outside the folder: none. No section, target or source added, so no fingerprint, overlap or supplier question arises.
- Overlap check: read ArcwiseConnectedness, UnicoherentSpaces; nothing shared (as in the previous review; the change adds no object).
- Pull request's text against this head: the description's sentence that the docstring lists the headline theorems is now true, the suppliers are stated, and the checks are said to be run on this head; nothing contradicted.
- Filed text: none found.

Source independence: changed passages only; 1 passage (the added docstring paragraph) compared with 0 sources, since it cites none and is a list of this file's own names; largest share Nadler, about 29 of 79 locators, as before; contents not compared: the text and table of contents of Nadler could not be read. The change adds, removes and reorders no layer.

Research link: Dendrites and the cut-point characterisations of the arc and circle are the base of continuum theory (Nadler 1992; Illanes 2025) and are used for Peano continua, absolute retracts (the open AbsoluteRetractsAndExtensors cites dendrites) and boundary correspondence in Tau Ceti's Jordan-curve modules; rests on the README and the pinned library.

Scope: mainstream mathematics — general topology (continuum theory). Headlines are stated in Nadler (Dekker 1992), Kuratowski (Academic Press/PWN 1968), Hocking–Young (Addison-Wesley 1961), Whyburn (AMS Colloquium 28, 1942; DOI resolves to the AMS), Zarankiewicz (Fund. Math. 9, 1927; read at the journal's archive). No cited work is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- Nadler, Illanes, Kuratowski, Hocking–Young, Whyburn, Willard, Menger, Ważewski, McDowell–Wilder: no legal copy found in the previous review (publisher pages and open archives tried); the locators into them, including those of the sampled targets, remain unchecked. The change touches none of them.

Automatic checks set aside as false positives: the scan for `sorry` in the body of an instance flagged four instances of proposition-valued classes (`DendriteSpace unitInterval`, complete metrizability, local path connectedness and path connectedness of a dendrite); these are theorems, not data.

## Source issues

- none

## For the human reviewers

- Licence: the README's references list five public Lean developments (Apache 2.0) that prove many of these theorems; the description says nothing was taken from them. `Suggested.lean` was not compared with them.
- Not tested: Nadler, *Continuum Theory* carries the largest share of the locators (about 29 of 79) and could not be read; wording and arrangement were not checked against it.
- The arc and circle theorems for T₁ spaces, and §§1.5, 2.2, 2.3 in the stated generality, have no source at that generality (the README says so); their routes were checked in the previous review, not against a text.

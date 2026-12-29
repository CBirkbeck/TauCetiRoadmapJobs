# Review of MotivicEtaleKTheory (pull request #7211 at 77ffc65)
**Verdict:** accepted

**Summary.** Accepted: since the head of the previous review the folder changed only in its generated status and progress files, which a merge of main brought in; `README.md` and `Suggested.lean` are as that review read them, and no finding remains. The fingerprint classifications that review asked for are now recorded, and they are of the right kind. There is one small correction and two format notes, none blocking, and the small correction concerns text this pull request did not write. Nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean`, module docstring, the bullets for Layer 3.3 and Layers 4.1–4.2 say the Dolbeault carriers are missing, and the pinned Tau Ceti has them

A reader of the docstring concludes that nothing of §§3.3 and 4.1 can be written at the pins, and the README's record of those sections names no declaration. The bullet for Layer 3.3 (line 27) says the headline lacks "the real Dolbeault-complex carrier with its type projections and Deligne-model construction", and the bullet for Layers 4.1–4.2 (line 33) says real Dolbeault algebras and Deligne complexes are not available. At the pin, `TauCeti/Geometry/Hodge/DolbeaultComplex/Basic.lean` declares `TauCeti.Hodge.DolbeaultComplex`, `Deligne/Basic.lean` declares `deligneComplex`, `Deligne/Cone.lean` declares `deligneHomotopyEquivCone`, `Algebra.lean` declares `TauCeti.Hodge.DolbeaultAlgebra`, and `Deligne/Product.lean` declares `deligneMul` with `deligneDiff_deligneMul` and `deligneMul_comm`. The associativity homotopy of §4.2 is not at the pin.

This pull request changes neither passage, so the repair is for a separate pull request: reword the two bullets to say what is still missing (the geometric logarithmic algebra to which the abstract theory is applied, and the associativity homotopy), add an `*In Tau Ceti:*` line to the items of §§3.3 and 4.1 that these declarations realise, and consider stating the abstract associativity homotopy of §4.2 against `deligneMul`, which is statable now.

## N01 — The source parenthesis of §3.2 still carries extraction-line locators

In the route paragraph of §3.2 (line 299), which this pull request edits, the citation reads "Burgos94 Proposition 4.1, p.75, Burgos94 line 379–381; Theorem 2.1, p.67, Burgos94 line 181". A reader holding the article cannot find a line number of a text extraction. Keep the proposition, theorem and printed pages; drop the two line references. The new §§3.5–3.6 already cite by theorem and page alone.

## N02 — Untouched text: `README.md`, throughout the layers and the References preface, extraction-line locators

The same form ("Levine94 line 1210" after Theorem 3.1, p.276, in §2.2; 219 such references in all, with the sentence of the References preface that explains them) stands in text this pull request does not change. For a separate pull request: keep the published locators and remove the line references and their explanation.

## Deferred findings

- D01 — resolved: `goals/fingerprint-changes/ArithmeticKTheory-84f203c4.toml` now classifies Layer 3 and §§3.1–3.4 as editorial, and the content check reads all five so.

## Previous findings

The review of 09a534c had no R-numbered findings.

- C01 — repaired (D01): the pull request's record has an entry for MotivicEtaleKTheory, five sections, `kind = "editorial"`; what §§3.1–3.4 require is unchanged, so the kind is right.
- N01 — not repaired: §3.2 still reads "Burgos94 line 379–381", and §2.2 "Levine94 line 1210"; written again as N01 and N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2 local estimate, cited by the changed status text as proved in the library | f(z,w)=exp(−1/\|zw\|²) at (z,w)=(−2,1) | \|zw\|²=4, f=e⁻¹ᐟ⁴, log\|z\|²=log 4, zw̄=−2; quotient −(e⁻¹ᐟ⁴ log 4)/2 ≈ −0.540 | agrees with the Check of §3.2 | none |
| §3.5 relative Borel normalisation, cited by §3.2 | coefficients F_β = 1,1,2 at A={0} | β!·F_β = 1, 1, 4 | agrees with the Check | none |
| §3.3 critical differential, cited by the changed status text | p=1, real function f in degree 1 | conj(∂∂̄f)=∂̄∂f=−∂∂̄f, so −2∂∂̄f is imaginary of type (1,1): in A_ℝ²(1)∩F¹,¹ | lands in D² as stated | none |
| Fingerprint kind of §3.2 | merge base against head | base: Needs names two gap tokens for Whitney extension and the flat-ideal sum; head: Needs names §§3.5–3.6, which state the same two results; statement and Checks identical | editorial is right | none |
| Fingerprint kind of Layer 3, §§3.1, 3.3, 3.4 | merge base against head | only the Dependencies paragraph differs: two gap tokens replaced by "§3.2 also needs §§3.5–3.6, and §3.6 needs §3.5" | editorial is right | none |

The rows for the untouched statements stand as in the previous review, of 09a534c.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 | ComplexComparisonPartII §§C5.1, C5.3, C5.5–C5.6 | yes, main | yes | unchanged since 09a534c |
| §3.2 | EtaleCohomologyFoundations §§G.1–G.3 | yes, main | yes | unchanged since 09a534c |
| §3.2 | ResolutionOfSingularitiesCharacteristicZero §§5.1–5.6, 6.4 | yes, main | yes | unchanged since 09a534c |
| §3.2 | EnhancedDerivedSheaves §§0.1–0.4, E2.6 | yes, main | yes | unchanged since 09a534c |
| Scope and ownership | KTheoryFiniteLocalFields §§3.0, 3.0a, 3.0b | yes, this head (lines 462, 488, 527) | yes: Milnor symbols, the shared complexes, the norm-residue comparison on them | ownership sentence, no supply |
| Scope and ownership | NormResidueIsomorphism §§7.3–7.4 | yes, this head (lines 1161, 1205) | yes: the norm residue isomorphism and Beilinson–Lichtenbaum | ownership sentence, no supply |

- Change since 09a534c: 60 lines, all in the generated `STATUS.md` and `PROGRESS.md`, from a merge of main; `README.md` and `Suggested.lean` are byte-identical to that head. No section, target or source is added.
- Change against the merge base: `README.md` alone, 30 insertions and 21 deletions (§3.2's route sentence and Needs, new §§3.5–3.6, the Layer 3 Dependencies, one ownership sentence, the DifferentialGeometry contract). No layer or item removed or retitled; `core = true` present; nothing changed outside the folders the pull request owns.
- Library declarations opened at the pin: `DolbeaultComplex/Basic.lean:73` (`DolbeaultComplex`), `Algebra.lean:93` (`DolbeaultAlgebra`), `Deligne/Basic.lean:241` (`deligneComplex`), `Deligne/Cone.lean:901` (`deligneHomotopyEquivCone`), `Deligne/Product.lean:222, 244, 260` (`deligneMul`, `deligneDiff_deligneMul`, `deligneMul_comm`).
- Automatic checks: every check passed, the targeted build and the supplier-gap check included. Run again: `depcheck: 169 roadmaps, 1173 edges, 0 problem(s)`; `sections: 0 finding(s) against 0e80dd520642 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MotivicEtaleKTheory/Suggested.lean` exits 0 with no output; the file has no declaration, so there is nothing for the signature comparison or the one-tactic probe.
- Fingerprints: five units of this folder change, all recorded and read as editorial; 0 unclassified.
- Pull request's text: the paragraph on new §§3.5–3.6, the sentence on the ownership and contract sentences, and the paragraph on the fingerprint record (Layer 3 editorial, every changed section classified) all agree with this head.
- Filed text: none found.

Overlap check: read Polylogarithms, SchemeKTheoryOperations, MotivesAndAlgebraicCycles; nothing shared beyond the supplies recorded in the previous review (scheme K-theory from SchemeKTheoryOperations, motives from MotivesAndAlgebraicCycles, the universal regulator consumed by Polylogarithms). The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; the change since 09a534c adds no prose to `README.md` or `Suggested.lean`, so no passage was compared anew (the previous review compared six passages with Burgos94 §3, none shared). BF keeps the largest share of the locators, 74 of 219. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2 and 6–7 build the comparison of higher Chow groups with rational K-theory (Levine 1994, Theorem 3.1) and Beilinson's regulator on higher Chow groups (Burgos Gil–Feliu 2009; Burgos Gil–Feliu–Takeda 2009), consumed by Polylogarithms and BorelRegulators. Rests on the README summary and those sources.

Scope: mainstream mathematics — the added repair inputs are smooth analysis used in the logarithmic Dolbeault comparison: Burgos94, Compositio Mathematica 92 (1994), Theorems 3.1 and 3.3–3.5; venue verified from the Numdam cover. They connect directly to native smooth calculus and are not the contributor's own results.

## Filed text

Filed text: none found.

## Not verifiable

- Some displayed formulas of Burgos94 pp.72–74 are absent from the cached text extraction, as in the previous review; not reopened.
- Bloch86 §7 and Beilinson85 §§1–2 are uncertified and Levine98 is waived; cited by locator only, not reopened.

## Source issues

- none

## For the human reviewers

- none

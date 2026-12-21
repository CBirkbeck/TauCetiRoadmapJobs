# Review of ClassicalGroups (pull request #6060 at b831d87)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `4610b53`: the *Needs:* line of §4.4 now lists the four pinned declarations its statement names, which settles the earlier format note; all four exist at the pin, and nothing else in the folder changed. No finding, so the folder is accepted. One small correction is carried, not blocking: the description still states no order with #3027, whose head conflicts with this one in this README. Stanley's *Enumerative Combinatorics* vol. 2 remains unread, which is left to the human reviewers as before.

## C01 — Pull request #3027 changes the same README and its head conflicts with this one; no order is stated.

A reader of either pull request cannot tell which is rebased. A trial merge of #3027 (at `5181fd7`) into this head still reports a content conflict in `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/README.md`, and #3027 conflicts with `main` in the same file, so the rebase is #3027's whichever merges first and nothing in this folder needs to change. The description names #3550 and #3904 under "Outside this pull request" but not #3027. A sentence there would settle it: "#3027 also edits ClassicalGroups (§§6.6a–6.6b, now on `main`); it is rebased after this one".

## Previous findings

The previous report (of `4610b53`) had no finding; its two remarks:

- C01 — not repaired: the description has no sentence on #3027; the conflict in this README holds at this head. Carried as C01 above.
- N01 — repaired: "`Representation.exteriorPower`, `Representation.tensorPower`, `TauCeti.symPowerRep`, `TauCeti.extPowerRep`, `TauCeti.tensorPowerRep`; Mathlib `Representation.asGroupHom`" (§4.4 *Needs:*, lines 904–905). The repair introduced no problem.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| §4.4, the power representations as composites (the statement the changed *Needs:* line serves) | ρ = std of GL₂, b standard; W = Sym²(ℂ²), N = 3, d = 2 at diag(2,3); d = 0 | `ρ_b` = id, both sides `(stdRep).symmetricPower d`; weights 4, 6, 9: h₂(4,6,9) = 247 / h₂[h₂](2,3) = (19² + 133)/2 = 247; d = 0: both one-dimensional trivial | holds | none |

The rows for the untouched statements stand as in the previous review, of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.4 | SymmetricFunctions §4.4 | yes, on `main` and at this head | yes: `f[P]` for nonnegative multiplicities is the value at repeated letters, and the d-variable specialization of `f[g]` is `f[P]` for P the specialization of g | §§4.4–4.5 of SymmetricFunctions are unchanged since `4610b53` (its other edits lie outside them) |

- Library declarations opened at the pin, 4: `Representation.tensorPower` (`TauCeti/RepresentationTheory/Tensor/Power.lean`, the tensor product of d copies of ρ), `TauCeti.symPowerRep` (`TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Basic.lean`), `TauCeti.extPowerRep` (`TauCeti/RepresentationTheory/ClassicalGroups/ExteriorPower.lean`), `TauCeti.tensorPowerRep` (`TauCeti/RepresentationTheory/ClassicalGroups/TensorPower/Basic.lean`); the last three are the powers of `TauCeti.stdRep`, as §4.4 uses them. All four are Tau Ceti declarations and stand before "Mathlib" on the line, correctly.
- Cross-roadmap citations resolved: 1 (table). The Layer 4 Dependencies paragraph and the supplier list already name what the line now lists; neither needed a change.
- Dependency check output: `depcheck: 66 roadmaps, 233 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ef656da7170b`.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 25 `declaration uses sorry` warnings and nothing else; the file is unchanged since `4610b53`, so the one-tactic probe and the comparison of elaborated types stand.
- Record: against the README at the merge base (`ef656da`) no heading, layer or item is removed and no id changes (0 headings removed, 7 added; 0 Lean declarations removed). Changes outside the pull request's own folders: only its fingerprint record.
- Fingerprint record: §4.4 is new in this pull request and has no entry of its own; Layer 4 is classified `strengthened` ("the layer gains 4.4-4.8"), which the added *Needs:* items do not alter; the repository's check reports 0 problems with the record file.
- Pull request text: the bullet for this folder ("§3.6, §§4.4–4.8. §§4.4 and 4.8 consume SymmetricFunctions §§4.4–4.5 (a new supplier)") agrees with the head; the one omission is C01.
- Source locators checked against a text: 0; the change adds no locator and the seeded sample's §4.4 has no readable source (see Not verifiable).

Filed text: none found.

Overlap check: read SchurWeyl, LieHighestWeight, TensorProductCombinatorics; nothing shared. The change adds no object; plethysm and Littlewood's identities stay with SymmetricFunctions (Layer 4), cited.

Source independence: changed passages only; 1 passage compared (a list of declaration names, forced), with 0 sources, none shared; Molev has the largest share of the README's locators (26 of 60 lines citing a named source); Stanley's EC2 could not be read; no layer added, removed or reordered, so contents not compared.

Research link: the new sections state the character theory of `GLₙ(ℂ)` of Stanley (1999), Appendix 2 to Chapter 7: characters of composites as plethysm, which SymmetricFunctions §6.4 names for Schur positivity of plethysm, and the model `S(V ⊕ Λ²V)`. Rests on the README's References and on SymmetricFunctions' README.

Scope: mainstream mathematics — the added sections are stated in R. P. Stanley, *Enumerative Combinatorics* vol. 2, Cambridge University Press, 1999 (venue from the publisher's landing page of the book and the Axiom files' headers; text not read); Littlewood's identity in Macdonald's monograph via SymmetricFunctions. No cited author or repository owner matches the pull request's author; the lowest rung is pinned Tau Ceti.

## Filed text

Filed text: none found.

## Not verifiable

- Stanley, *Enumerative Combinatorics* vol. 2, Appendix 2 to Chapter 7 ((A2.159), Theorem A2.7, pp. 446–448), cited in §4.4: no legal copy; not in the sources cache, and the publisher's page is paywalled. The change adds no locator.

## Source issues

- none

## For the human reviewers

- Not tested: Stanley's EC2 carries every locator of §§3.6 and 4.4–4.8 and could not be read; their wording and locators were compared only with the docstrings of the Axiom files.
- Licence: the *Source:* lines and References cite file paths of `AxiomMath/EnumerativeCombinatorics` at `21382f1` (stated as Apache-2.0); the new Lean statements are on Tau Ceti carriers and none was found copied from it.

# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #4629 at ff00df2)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines that changed in this folder since `84083f4`. All of them come from a merge of `main` (7.2 now identifies its quadratic idele character with ClassFieldTheory §11.3 and lists that section among its needs); the pull request's own change to the folder is still the one citation in 9.1, "Layer AG2.0" replaced by "§AG2.0.4". Both were read against the cited sections at this head and hold. No findings and no small corrections; one format note on untouched text, not blocking. One fact about the roadmap's principal source, unchanged from `main`, is left to the human reviewers.

## N01 — Untouched text: two later mentions in the "In standard terms" paragraph of 9.1 still say "AG2.0"

In `README.md`, 9.1, lines 1945 and 1947, "`r_{ℓ,ι⁻¹}(χ_θ)` of AG2.0", "the `ι` of AG2.0" and "The Artin map of AG2.0" refer to the character, the isomorphism and the geometric normalisation of `Art_F` that §AG2.0.4 states. Writing §AG2.0.4 there would match the sentence this pull request edits. Optional, and for a separate pull request.

## Previous findings

- The previous report (of `84083f4`) had no finding (no R01) and no small correction. Its format note N01 — not repaired: lines 1945 and 1947 still read "of AG2.0"; untouched text, repeated above as N01.

<details><summary>What was checked</summary>

- The change since `84083f4`: 6 lines inserted and 4 deleted, all in 7.2, all `main`'s text brought in by a merge. The pull request's own change to the folder against its merge base is 1 line inserted and 1 deleted (9.1), as at the head the previous review read.
- The new sentence of 7.2 was read against ClassFieldTheory §11.3 at this head (that folder is not changed by this pull request): item 2 there gives the kernel of `η_{E/F}` on idele classes as the norm group, of index two, which on ideles is `E⁺ˣ·N(𝔸_Eˣ)`, the set `a·z·z̄` of 7.2. ClassFieldTheory §11.3 in turn describes 7.2 in the same words, in prose and not as a need; no cycle results.
- The *Needs:* paragraph of 7.2 was resolved: ClassFieldTheory §§6.1, 7.1, 10.1, 11.1, 11.3, 12.1, AdelicUnitaryGroupsAndAlgebraicModularForms §3.4 (a), WeilRepresentationsOnBanachSpacesOfData §3.1 (table below, kept on the board).
- The pull request's own sentence in 9.1 was resolved again: AutomorphicGaloisRepresentationsPartII §AG2.0.4 exists under the title the sentence gives; that folder is the same as on `main`.
- Automatic checks: all passed. The check of the direction of supply reported 125 roadmaps, 571 edges, 0 problems (no upward citation, no cycle). The check of the needs of sections reported 0 findings against the merge base. `Suggested.lean` elaborates with exit code 0 and no output; it is unchanged and declares nothing, so the comparison of elaborated types and the one-tactic probe had no subject.
- The README as a record: the same 11 layers at the merge base and at this head; no heading removed, added or retitled.
- The pull request's text: "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" agrees with this head (91, 15, and the one file under `goals/fingerprint-changes/`). The rule "Citations elsewhere of a single section's title or object name that section" describes this folder's change. The shared-folder list names the other open pull request that changes this roadmap and says which of the two is rebased.
- Outside the folder: every other changed file lies in a folder the pull request carries as its own, or is its fingerprint-change record; in `TauCetiRoadmap/ShortGRH/` only this README and that of GaloisRepresentationsOfUnitaryEigenforms change.
- None of the fifteen sampled targets lies in a changed passage, and the README flags no locator as unverified; no source locator was read.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 7.2 (new sentence): `η` of 7.2 is `η_{E/E⁺}` of ClassFieldTheory §11.3, kernel by item 2 | general `E/E⁺` | 7.2: `η = 1` on `E⁺ˣ·N(𝔸_Eˣ)`; §11.3 item 2: kernel on `C_F` is `N(C_E)`, index 2; preimage in ideles `Fˣ·N(𝔸_Eˣ)` | Agree | none |
| Same, `E = ℚ(i)`, `E⁺ = ℚ` | idele `−1` at `∞`, `1` elsewhere; idele `5` at `5`, `1` elsewhere | First: `∏η_v = η_∞(−1) = −1`, so outside the kernel `ℚˣ·N(𝔸_Eˣ)`: 7.2 gives `−1` too. Second: `5 = (2+i)(2−i)` a local norm, both give `1` | Agree | none |
| Same, plausible wrong model: trivial character | index of kernel | §11.3 item 2 gives index 2 (`surjective_globalArtinMap`); 7.2 (b) has `η = −1` at each `w = w̄`; trivial character excluded | Holds | none |
| 7.2 *Needs:* gains §11.3 and the gloss "the quadratic character of `E/E⁺`" | ClassFieldTheory §11.3 heading | "11.3 The quadratic character of a quadratic extension of number fields", `F` a number field, `E` quadratic étale | Holds | none |
| 9.1 (the pull request's sentence): §AG2.0.4 is the `l`-adic character of an algebraic Hecke character | AutomorphicGaloisRepresentationsPartII at this head | heading "AG2.0.4 The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character, its Hodge–Tate numbers and its weight" | Holds | none |

The rows of the previous review for untouched statements stand as in that review, of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2 | ClassFieldTheory §6.1 | yes | yes: local reciprocity (interface of the local layer) | untouched citation, heading and subject read |
| 7.2 | ClassFieldTheory §7.1 | yes | yes: the absolute local Artin map and its normalisations | untouched citation |
| 7.2 | ClassFieldTheory §10.1 | yes | yes: archimedean computations of the global layer | untouched citation, heading and prerequisites read |
| 7.2 | ClassFieldTheory §11.1 | yes | yes: `globalArtinMap_local` named there | untouched citation |
| 7.2 | ClassFieldTheory §11.3 | yes | yes: `η_{E/F}` on ideles, kernel the norm group of index 2 (item 2), CM case (item 5) | added since `84083f4`, `main`'s text |
| 7.2 | ClassFieldTheory §12.1 | yes | yes: `card_ideleClassNormQuotient` named there | untouched citation |
| 7.2 | AdelicUnitaryGroupsAndAlgebraicModularForms §3.4 (a) | yes | yes: "Every unit `u ∈ Ô` with `ū = u` is `ȳy`" under the 5040 condition | untouched citation |
| 7.2 | WeilRepresentationsOnBanachSpacesOfData §3.1 | yes | yes: Weil data with a splitting character | untouched citation |
| 9.1 (comparison paragraph) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes, as in the previous review | a comparison, not a prerequisite |

- Source locators checked against the text: 0 (no changed line carries one; no sampled target lies in a changed passage).
- Library declarations opened at the pin: 0 needed; `Suggested.lean` declares nothing.
- Cross-roadmap citations resolved at this head: 9 (the rows above).
- Direction of supply: 125 roadmaps, 571 edges, 0 problems; no UPWARD or CYCLE line.
- Needs of sections: 0 findings against the merge base; no CYCLE, UNRESOLVED or HELD line.
- Automatic checks: all passed; `lake env lean` on `Suggested.lean` exits 0 with no output.
- Record: 11 layers at the merge base and at the head; the pull request's change is 1 line inserted, 1 deleted.
- Filed text: none found.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, CongruencesOfTwistedThetaLifts and GaloisRepresentationsOfUnitaryEigenforms as in the previous review (each cites this roadmap and restates none of it), and ClassFieldTheory §11.3 for the changed passage. Shared object: the quadratic character of `E/E⁺`, owner ClassFieldTheory §11.3; 7.2 states the CM case by its kernel and cites the owner. The `ℓ`-adic character of an algebraic Hecke character: owner AutomorphicGaloisRepresentationsPartII §AG2.0.4, 9.1 keeps the route's form, as on `main`. The other open pull request that changes this roadmap is named, with the rebase rule, in the description's shared-folder list.

Source independence: changed passages only; 2 passages compared with 0 sources (neither carries a source locator) and with the text of ClassFieldTheory §11.3 and AutomorphicGaloisRepresentationsPartII §AG2.0.4, nothing shared beyond section titles and the formula `a·z·z̄`; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: The README states the number-field arithmetic of a formalised route to the Riemann hypothesis for Dirichlet `L`-functions (`[ShortProof]`); 9.1 is the theory of `ℓ`-adic characters of algebraic Hecke characters (Serre 1968), compared with the normalisation of BLGGT through AutomorphicGaloisRepresentationsPartII §AG2.0.4. Rests on the README's summary, origin lines and references.

Scope: mainstream mathematics — the pull request adds no section, target or source to this roadmap, which is on `main` (one citation narrowed), so the check of what it adds passes; headline sources as the README lists them (Milne 2006; Neukirch–Schmidt–Wingberg 2008; Serre 1968; Washington 1997), venues not re-verified.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: no fingerprint report was available for this head, so they were not checked and are not guessed here.
- The source locators of the sampled targets lie in untouched text and were not read in this re-review.

## Source issues

- none

## For the human reviewers

- **Principal source.** The README's principal source, `[ShortProof]`, is a public Lean repository at a fixed commit, not a refereed publication (first entry of the References section). Unchanged from `main`; this pull request does not touch it and adds no target resting on it.

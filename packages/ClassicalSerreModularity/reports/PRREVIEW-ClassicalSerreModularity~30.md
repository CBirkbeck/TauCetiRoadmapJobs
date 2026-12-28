# Review of ClassicalSerreModularity (pull request #7280 at 61292a5)
**Verdict:** accepted

**Summary.** Accepted: since the previous review the folder's README changed in one citation only, on two lines, where the merge of `main` brought in the sharper locator `AutomorphicLFunctionsAndLocalFactors §AL.3.7.2` for strong multiplicity one for isobaric sums; the section exists and states what the irreducibility argument uses, and the pull request's own layer signs on that line are kept. No findings; one small correction (a sentence of the description that the merge made out of date) and one carried format note, none blocking; nothing is left for a human to decide.

## C01 — The description still announces a conflict with #7284 that the merge has resolved

The description says: "#7284 changes another citation on the *Needs:* line of `R33.1/rank-two-unitary-irreducibility`, so the two pull requests conflict on that one line: the later to merge keeps both changes." #7284 is on `main` now and this head has merged it: line 603 of `TauCetiRoadmap/ClassicalSerreModularity/README.md` reads `AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.3 and AG2.6 …; AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 …`, with both changes, and nothing conflicts there. A reader is told of a conflict that no longer exists. Text that would be right: "The *Needs:* line of `R33.1/rank-two-unitary-irreducibility` also carries the citation `AutomorphicLFunctionsAndLocalFactors §AL.3.7.2` that `main` gained from #7284; this pull request changes only the layer signs on that line."

## N01 — The Grunwald–Wang citation could name the particular unit used

In `TauCetiRoadmap/ClassicalSerreModularity/README.md`, line 336, the citation of ArithmeticGaloisDuality §R02.4.6 could append "Grunwald–Wang with its exact dyadic obstruction", the supplier's bold unit title, to tell the character-prescription input from the other results of that section. The citation is valid as it stands.

## Previous findings

The review of `cc81feb` had no R findings. Its one advisory remark:

- N01 — not repaired: line 336 still cites ArithmeticGaloisDuality §R02.4.6 without the unit's title; carried above as an optional format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| R33.1 rank-two irreducibility, step citing §AL.3.7.2: `r ≅ χ₁ ⊕ χ₂` forces `Π ≅ ψ₁ ⊞ ψ₂` | `χ₁ ≠ χ₂`; the degenerate `χ₁ = χ₂` | Cuspidal support of `Π`: one constituent of rank 2. Of `ψ₁ ⊞ ψ₂`: two of rank 1 (multiplicity 2 when equal). Multisets differ: 1 ≠ 2 constituents. | §AL.3.7.2 determines the multiset with multiplicities and norm twists, so the contradiction with cuspidality holds in both cases. | none; citation sharpened from the layer to the section |

The rows for the untouched statements stand as in the previous review, of `cc81feb`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| R33.1/rank-two-unitary-irreducibility | AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.3 and AG2.6 | all three layers on main | yes | Attachment, normalisation, admissibility at the coefficient prime; unchanged since `cc81feb`. |
| R33.1/rank-two-unitary-irreducibility | AutomorphicGaloisRepresentations §3.13 | §3.13 on main | yes | Geometric characters are those of algebraic Hecke characters. |
| R33.1/rank-two-unitary-irreducibility | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | `#### AL.3.7.2 Strong multiplicity one for isobaric sums` on main | yes | Over a number field; almost-everywhere agreement determines the cuspidal constituents with multiplicities and norm twists. |
| R33.1/rank-two-unitary-irreducibility | ArithmeticGaloisRepresentations Layer 5 | Layer 5 on main | yes | Recognition by Frobenius polynomials. |

- Changed passages: README lines 603 and 697 (one citation, `AL.3` → `§AL.3.7.2`, from the merge of `main`); `PROGRESS.md` and `STATUS.md` are generated reports that `main` brought in. No statement, source, layer, section id or Lean declaration added, removed or restated; no seeded source locator lies in the change.
- Against the merge base the folder's change is still the README alone, 11 insertions and 8 deletions; no heading and no Lean declaration removed.
- Cross-roadmap citations resolved: 4 on the changed line, plus the contract row of line 697. The lead `AlgebraicModularFormsAndSerreWeights R15.3` (line 484) resolves through that roadmap's own table of identifiers (R15.1–R15.5 for Layers 1–5).
- Dependency check: `depcheck: 159 roadmaps, 1061 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Lean elaboration of `TauCetiRoadmap/ClassicalSerreModularity/Suggested.lean`: succeeds, `sorry` the only warning (lines 81 and 120); the file is unchanged since `cc81feb`, so the binder and padding checks stand.
- Fingerprints: seven units recorded editorial and read so; the change since `cc81feb` adds none (the `§AL.3.7.2` locator is `main`'s text). The classifications stand as checked before.
- `metadata.toml`: `math.NT`, `core = true`.
- Filed text: none found.

Overlap check: read SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems and GL2ModularityLifting; the change adds no owned object, nothing shared. AutomorphicLFunctionsAndLocalFactors owns strong multiplicity one for isobaric sums, and this roadmap cites it. No id this README cites is dropped by an open pull request; the other open pull request that touches this folder's pull request conflicts only in folders outside this one.

Source independence: changed passages only — one citation compared with one supplier README; no source prose or mathematical statement was added. Largest share [KW-II], 20 of 121 locators, carried from the earlier reviews; arrangement unchanged, so the contents comparison was not repeated.

Research link: Layer I states the Skinner–Wiles ordinary lifting theorems (1999), with the abelian-tower construction their proof uses, and Khare–Wintenberger's lifting inputs, which with SerreModularityByCompatibleSystems give Khare–Wintenberger's proof of Serre's conjecture (2009); rests on the README summary and [SW99] §4.6.

Scope: mainstream mathematics — the change is a correction and adds no section, target or source. Skinner–Wiles, Publ. Math. IHÉS 89 (1999), verified on Numdam with its printed pages; Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008), Numdam record; Khare–Wintenberger, Invent. Math. 178 (2009), as the README gives it.

## Not verifiable

- The description's historical counts for this folder (one blocking and three small points) cannot be reconstructed from the earlier reports; the changes themselves are described correctly, apart from C01.
- The Khare–Wintenberger publication venues remain as recorded in the earlier reviews; no changed passage introduces a source or locator.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders listed `goals/GRH-items.md` and `goals/LMFDB-items.md`; both are generated item lists that the merge of `main` refreshed, and at this head each is byte-identical to the file on `main` now (same blob), so the pull request changes neither.

## Source issues

- none

## For the human reviewers

- none

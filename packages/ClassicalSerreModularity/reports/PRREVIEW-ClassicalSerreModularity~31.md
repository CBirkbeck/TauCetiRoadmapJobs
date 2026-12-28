# Review of ClassicalSerreModularity (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and the one point that review raised on the description (a conflict with #7284 that no longer exists) is repaired. The description read against this head is accurate for this roadmap; it leaves two parts of the corrected route of `I.1/residually-reducible-ordinary-lifting` unstated. No findings; one small correction and one carried format note, none blocking; nothing is left for a human to decide.

## C01 — The description states one of the three changes to the route of the residually reducible lifting theorem

The description says of this roadmap's blocking correction that the construction "now asks for an extension unramified at those primes with residue degree sufficiently divisible", and of the *Needs:* lines that four of them write supplier layers with the layer sign. The change to `TauCetiRoadmap/ClassicalSerreModularity/README.md` does two further things that a reader of the description does not learn. In the route of `I.1/residually-reducible-ordinary-lifting` the totally real extension `F′/ℚ` was "abelian" and is now one "with soluble Galois closure" (which is what [SW99], §4.6, p. 76, asks of it), and the *Needs:* line of that target (line 336) gains `ArithmeticGaloisDuality §R02.4.6`, the dyadic obstruction that shows the inert field cannot exist. The References gain a note on [SW99], proof of Theorem A, recording the correction (line 650). Text that would be right, added to the bullet on `ClassicalSerreModularity`: "The route also takes `F′/ℚ` with soluble Galois closure instead of abelian; the *Needs:* line of `I.1/residually-reducible-ordinary-lifting` gains ArithmeticGaloisDuality §R02.4.6, and a note under References records the correction to [SW99], §4.6." ArithmeticGaloisDuality is a supplier of the roadmap on `main` already, so no supplier is added.

## N01 — The Grunwald–Wang citation could name the particular unit used

In `TauCetiRoadmap/ClassicalSerreModularity/README.md`, line 336, the citation of ArithmeticGaloisDuality §R02.4.6 could append "Grunwald–Wang with its exact dyadic obstruction", the supplier's bold unit title, to tell the input used from the other results of that section. The citation is valid as it stands.

## Previous findings

The review of `61292a5` had no R findings. Its two remarks:

- C01 — repaired: the description now says the line "also cites AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 …, as it does on `main`; on that line this pull request adds only the sign `Layers`"; no conflict is announced.
- N01 — not repaired: line 336 still cites ArithmeticGaloisDuality §R02.4.6 without the unit's title; carried above as an optional format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| I.1 abelian-tower construction and its References note: no cyclic extension of `ℚ` of degree divisible by 8 has 2 inert; `E′` unramified with divisible residue degree exists | Degree-8 subfield of `ℚ(ζ₁₇)`; prime 2 | `6² ≡ 2`, `2⁴ ≡ −1 (mod 17)`: order of 2 in `(ℤ/17)^×/{±1}` is 4, so residue degree 4, not 8. Source side asks residue degree 8 (inert). | The inert field fails on the instance, as the dyadic obstruction of ArithmeticGaloisDuality §R02.4.6 predicts; residue degree 4 at 2 is attained, so the corrected requirement is satisfiable. | none since `61292a5` |

The rows for the untouched statements stand as in the previous review, of `61292a5`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| I.1/residually-reducible-ordinary-lifting | ArithmeticGaloisDuality §R02.4.6 | `### R02.4.6 All-place kernels, Grunwald–Wang and character roots` on main | yes | The section carries Grunwald–Wang with its exact dyadic obstruction, nontrivial for the unramified extension of `ℚ₂` of degree eight. No section changed since `61292a5`; row given for the citation C01 names. |

- Changed passages since `61292a5`: none in the folder (0 lines). Outside it, the head changed `TauCetiRoadmap/Forcing/README.md` (the pull request's own folder, reviewed separately) and the pull request's fingerprint record; against the merge base the pull request changes nothing outside its roadmap folders but that record.
- Against the merge base the folder's change is the README alone, 11 insertions and 8 deletions; no heading, layer or Lean declaration removed, added or restated.
- Description against the head: 23 files changed (22 roadmap files and the record), 6 of them Lean files, as the description says; the four layer-sign lines are at README lines 293, 358, 603 and 615; `§§6.7–6.8` at line 358; `§AL.3.7.2` at lines 603 and 697.
- Source locator checked: [SW99], proof of Theorem A, §4.6, printed p. 76 (`SW99` lines 2522–2530): solvable Galois closure asked of the extension; the auxiliary real cyclic field with the primes below `Σ` inert.
- Dependency check: `depcheck: 157 roadmaps, 1101 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Lean elaboration of `TauCetiRoadmap/ClassicalSerreModularity/Suggested.lean`: succeeds, `sorry` the only warning (lines 81 and 120); the file is unchanged, so the binder and padding checks stand.
- Fingerprints: seven units of this folder recorded editorial and read so by the check; none changed since `61292a5`, and the classifications stand as checked before (the route correction of I.1 changes no stated result). `metadata.toml`: `math.NT`, `core = true`.
- Filed text: none found.

Overlap check: read SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems and GL2ModularityLifting; nothing changed since `61292a5` and no owned object added, nothing shared. No id this README cites is dropped by an open pull request; the other open pull request that touches this pull request's files conflicts only in folders outside this one.

Source independence: changed passages only — no passage changed since `61292a5`, so none compared; the one locator opened ([SW99] p. 76) shares no wording with the README. Largest share [KW-II], 20 of 121 locators, carried from the earlier reviews; arrangement unchanged, so the contents comparison was not repeated.

Research link: Layer I states the Skinner–Wiles ordinary lifting theorems (1999), with the abelian-tower construction their proof uses, and Khare–Wintenberger's lifting inputs, which with SerreModularityByCompatibleSystems give Khare–Wintenberger's proof of Serre's conjecture (2009); rests on the README summary and [SW99] §4.6.

Scope: mainstream mathematics — the change is a correction and adds no section, target or source. Skinner–Wiles, Publ. Math. IHÉS 89 (1999), verified on Numdam with its printed pages; Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008), Numdam record; Khare–Wintenberger, Invent. Math. 178 (2009), as the README gives it.

## Filed text

Filed text: none found.

## Not verifiable

- The description's counts of findings for this folder (one blocking and three small) cannot be reconstructed from the earlier reports; the changes themselves are described correctly, apart from C01.
- The description's statements about the fifteen other folders were not checked here; each has a review of its own.

## Source issues

- **Error** in SW99 at proof of Theorem A, §4.6, printed p. 76: the source says a suitable field is a real cyclic extension of the rationals of sufficiently divisible degree with every prime below the ramification set, other than p, inert; it should be unramified at those primes with sufficiently divisible residue degree, since no cyclic field of degree divisible by 8 has 2 inert; affects the proof.

## For the human reviewers

- none

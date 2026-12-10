# Review of SpectralSequencesAndConvergencePartII (pull request #5313 at 13f2ee2)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `cf484cd`, and the one commit since then changes a scope paragraph of CohomologyOfGroups that does not cite this roadmap. Accepted: no finding; the previous review had none, its remark on the title is repaired, and §4.5 still gives CohomologyOfGroups §5.1 what it cites it for. Two small corrections and two format notes on untouched text are carried over, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the *From Tau Ceti* entry for the Künneth sequence names a file the pin does not have, and calls the sequence ℕ-indexed

In `## Exact supplier contracts`, *From Tau Ceti*, the entry for `HomologicalComplex.homologyCross` and `HomologicalComplex.homologyKunnethShortComplex_shortExact` (line 2005) gives the file as `Kunneth/Sequence.lean`. At the pinned Tau Ceti that is a directory; the declaration is in `TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Basic.lean`, the file the entry for `homologyKunnethShortComplexMap` gives (line 2034), so two entries name different files for one module. The entry (line 2008) and the Tau Ceti paragraph of *Scope and ownership* (line 1807) also say the sequence is stated for `ℕ`-indexed chain complexes; the pinned declaration takes a general index type `I` (`(m : I)`), of which `ℕ` is an instance. The fix: correct the path, and say "indexed, for instance, by `ℕ`".

## C02 — Untouched text: 4.3 does not mention Tau Ceti's Künneth spectral sequence, which realises its ℕ-indexed case and the page-2 naturality that 4.5 uses

The pinned Tau Ceti has `HomologicalComplex.kunnethSpectralSequence` (`Kunneth/SpectralSequence.lean`) and its naturality in each variable (`Kunneth/Naturality.lean`). The README names neither. A Check of 4.3 comparing them, as its Check on `homologyKunnethShortComplex_shortExact` does, would keep the record and show an implementer of 4.5 where the page-2 naturality already exists in the `ℕ`-indexed case.

## N01 — The *Needs:* line of 4.5 lists a declaration that only a Check uses

The *Needs:* line of 4.5 (lines 1393–1394) lists Tau Ceti `HomologicalComplex.homologyKunnethShortComplexMap`, which only the second Check uses; "(for the second Check)" would say so. The line also writes this roadmap's own sections with a section sign ("§§1.2, 2.6, 4.3"), where the other *Needs:* lines write them without.

## N02 — The *Used in* lists of three supplier-contract entries do not name 4.5

The supplier-contract entries for SpectralSequencesAndConvergence §§1.2–1.4, §3.3 and §3.4 each end by saying where the section is used; none names 4.5, which uses all three.

## Previous findings

- The previous review (of `cf484cd`) had no finding (no R01). Its small corrections and format notes:
- C01 (title and opening sentence) — repaired: the title reads "Close 5 declared supplier gaps of algebraic K-theory and homological-algebra roadmaps", and the opening sentence names SpectralSequencesAndConvergencePartII among the homological-algebra roadmaps.
- C02 (file path and "ℕ-indexed") — not repaired: line 2005 still has `Kunneth/Sequence.lean`. Written again as C01.
- C03 (Tau Ceti's Künneth spectral sequence unnamed in 4.3) — not repaired: the README does not contain `kunnethSpectralSequence`. Written again as C02.
- N01, N02 — not repaired: lines 1393–1394 and the three *Used in* lists are unchanged. Written again.

## Verified sound

Sections refer to `TauCetiRoadmap/SpectralSequencesAndConvergencePartII/README.md` at `13f2ee2`. The folder's diff since `cf484cd` is empty, so no statement changed; the row is for 4.5, the statement the pull request's consumer (CohomologyOfGroups §5.1, line 989) cites.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.5, naturality of the two-column sequence | `R = ℤ`, `K = K′ = ℤ[0]`, `f = ×2`, `L = L′ = ℤ/2[0]`, `g = id` | `n = 0`: left map `2 ⊗ 1 = 0` on `ℤ ⊗ ℤ/2 = ℤ/2`; middle `H⁰(f ⊗ g) = ×2 = 0` on `ℤ/2`; `Tor₁(ℤ, ℤ/2) = 0`. Both squares commute. | holds | none |
| 4.5, zero map | `R = ℤ`, `K = K′ = L = L′ = ℤ/2[0]`, `f = 0`, `g = id` | `n = 0`: left `0`, middle `0`. `n = −1`: `Tor₁(0, id) = 0` on `ℤ/2`, middle `H⁻¹(0 ⊗^L id) = 0`. Squares commute. | holds | none |

The rows for the other statements stand as in the previous review, of `cf484cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | SpectralSequencesAndConvergence §1.3 | yes, on main | yes | heading "Stabilisation, regularity and degeneration" present; unchanged since the previous review |
| 4.5 | SpectralSequencesAndConvergence §1.4 | yes, on main | yes | "The limit page" |
| 4.5 | SpectralSequencesAndConvergence §3.3 | yes, on main | yes | "Morphisms of converging spectral sequences" |
| 4.5 | SpectralSequencesAndConvergence §3.4 | yes, on main | yes | "Finite filtrations" |
| 4.5 | DerivedModuleAlgebra §0.2 | yes, on main | yes | "Derived tensor products on module derived categories" |

- Change since `cf484cd`: 0 lines in the folder; outside it, one sentence added to the scope paragraph of `TauCetiRoadmap/CohomologyOfGroups/README.md` (on K3BlochGroups §5.9 and Swan's `r`-periods), which names no section of this roadmap. CohomologyOfGroups §5.1 still cites §4.3 and §4.5 as before (lines 987–989).
- Library declarations opened at the pinned Tau Ceti: `homologyKunnethShortComplex_shortExact` and `homologyKunnethShortComplexMap` in `Kunneth/Sequence/Basic.lean`, `kunnethSpectralSequence` in `Kunneth/SpectralSequence.lean`, the two naturality maps in `Kunneth/Naturality.lean`; `Kunneth/Sequence.lean` is absent (a directory).
- Cross-roadmap citations resolved: 5 (table above), against main at `5f57983`; the citation resolver lists none as found nowhere.
- Automatic checks: all of the worker's checks passed. Dependency check: `depcheck: 30 roadmaps, 143 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: 11 `sorry` warnings and nothing else.
- Pull request text against this head, for this folder: the table row "SpectralSequencesAndConvergencePartII | §4.5 | CohomologyOfGroups", "an identifier the README did not use", "No existing statement of a supplier is moved or renumbered" (57 insertions, 0 deletions, one heading added) and "Every cited roadmap is on `main`" hold. The description's sentences on DerivedModuleAlgebra §0.26 ("8 new units in 6 supplier roadmaps", "README files only (9)") describe the pull request's later commit `153219d`, which adds that unit and does not touch this folder; at `13f2ee2` there are 7 units in 5 suppliers and 8 READMEs. No remark: the text matches the live head.
- Base README against head: no layer or item removed, retitled or renumbered; one heading added (4.5).

Overlap check: read SpectralSequencesAndConvergence, CohomologyOfGroups and DerivedModuleAlgebra (on main; CohomologyOfGroups also at this head) and EnhancedDerivedSheaves (open); nothing shared. No open pull request changes this roadmap, drops an id it cites, or adds §4.5 too.

Source independence: changed passages only; the folder's diff since `cf484cd` is empty, so 0 passages were compared with 0 sources. Largest share as in the previous review: stacks-05QI, 17 of 87 source mentions in the layers. No layer was added, removed or reordered, so the contents were not compared again.

Research link: the roadmap builds the standard spectral sequences of Grothendieck (1957, §2.4) and Cartan–Eilenberg (1956) in the convergence language of SpectralSequencesAndConvergence. CohomologyOfGroups uses them for group hyperhomology, the extension spectral sequences and, through 4.5, the natural Künneth theorem of group homology (its §5.1). This rests on the README's Summary and *Downstream consumers*.

## Not verifiable

- weibel1994 and cartan-eilenberg1956, cited in 4.3 on which 4.5 rests, are settled as uncertified; no text was read. 4.5 cites neither.
- The seeded sample falls in no changed passage (there is none), so it was not re-read in this incremental re-review.

## Source issues

- none

## For the human reviewers

- none

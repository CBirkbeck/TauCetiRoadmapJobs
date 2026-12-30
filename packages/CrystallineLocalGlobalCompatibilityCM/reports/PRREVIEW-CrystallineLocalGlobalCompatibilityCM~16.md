# Review of CrystallineLocalGlobalCompatibilityCM (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** An incremental re-review of 45 changed lines since `5ec944d`: all 45 lie in the generated `PROGRESS.md` and `STATUS.md`, which a merge of `main` brought in, and the pull request's own change to this folder is the same 26 README lines as before (section-level supplier citations in §4.4a, §4.5, §7.7, the Dependencies of Layers 4 and 7, the scope paragraph and the supplier contracts). Every supplier section those lines cite still exists at this head and states what is used, the build, the dependency check and the section check pass, and the description's entry for this folder holds. Accepted with no finding, no small correction and no format note; the standing facts for a human are in the last section.

## Previous findings

- The previous review, of `5ec944d`, carried no finding (no R01), no small correction and no format note.

## Verified sound

| Statement (cited by the changed text) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §9.2 (cited by the new `PROGRESS.md` entry): if `(tr ρ(g))² = (1+det ρ(g))²` whenever `det ρ(g) ≠ 1`, the determinant kernel fixes a line, or `det` has order 3 with projective image `A₄` | `ρ=diag(1,χ)`; dihedral: `det=−1`, `tr=0`; tetrahedral: eigenvalues `a, aω`, `det=ω` and `det=ω²` | diag: `(1+χ)²` both sides, kernel fixes `e₁`. Dihedral: `0 = (1−1)²`, kernel is a torus, fixes a line. Tetrahedral: `a²=1`: `ω = (1+ω)² = ω⁴`; `a²=ω`: `ω² = (1+ω²)² = ω²` | Agrees: the hypothesis admits the tetrahedral case, so the exception is needed; none |
| §4.4a (the pull request's changed passage): `r_ι(π)=⊕_i⊕_{j<b_i} r_i⊗ε_p^{−n−j}` has rank `2n=Σ a_i b_i` | `n=1`: `(a,b)=(2,1)`, `(1,2)`, `(1,1)+(1,1)`; `n=2`: `(2,2)` | `2·1=2`; `1·2=2`; `1+1=2`; `2·2=4`: each equals `2n`; twists `−n−j`, `j<b_i`, distinct within a constituent | Agrees; none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of the README changed since `5ec944d`) | — | — | — | the rows below are the citations the pull request changed against its merge base, resolved again at this head, since both supplier READMEs changed since `5ec944d` |
| 4.4a | AutomorphicGaloisRepresentationsPartII §AG2.2.4 | yes, "Galois assembly for discrete unitary transfer" | yes: `DiscreteAssembly` with rank `Σ m_i n_i = 2n`, good polynomial, continuity, independence of representatives | — |
| 4.4a | AutomorphicGaloisRepresentationsPartII §AG2.3.1 | yes, "Arbitrary regular conjugate-self-dual existence" | yes | — |
| 4.4a, 4.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.3 | yes, "Polarized admissibility at the coefficient prime" | yes: target `polarizedCoefficientPrimeAdmissibility` | — |
| 4.4a (prose) | AutomorphicGaloisRepresentationsPartII §AG2.6.6 | yes, "The extremely regular irreducibility input" | yes: an input, not a theorem, as §4.4a says | — |
| 7.7 | AutomorphicGaloisRepresentationsPartII §AG2.4.1 | yes, "HLTT existence over arbitrary CM and totally real fields" | yes | — |
| Scope (prose) | AutomorphicGaloisRepresentationsPartII §AG2.6.26 | yes, "Nonselfdual spherical and Iwahori admissibility" | yes: target `allCMCrystallineIwahoriAdmissibility` | — |
| 4.4a | SmoothRepresentationsOfLocalGroups §SR.3.4 | yes, "The split Iwahori block and nonsplit components" | yes: the Iwahori block and the target *steinberg* lie in it | — |
| 4.4a | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes, "Integral blocks, Whittaker projectives and families" | yes: *segment-representations* and *stable-operator* lie in it | — |

- Change since `5ec944d`: `PROGRESS.md` (9 lines added) and `STATUS.md` (18 lines replaced), both generated and both from `main`; README and `Suggested.lean` unchanged. Against the merge base `47be388` the folder's change is the README alone, 26 lines (14 insertions, 12 deletions); 10 layers at the merge base, 10 at the head; no heading or Lean declaration removed or added.
- The pull request's text against this head. The entry "§4.4a cites SmoothRepresentationsOfLocalGroups §§SR.3.4 and SR.5.2 for the Steinberg and generalized Steinberg representations … one correction" holds. "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file": counted again, 91, 15 and one file under `goals/fingerprint-changes/`. No section, headline or declaration of this folder is removed and no supplier is added or dropped.
- Changes outside the folder: every path changed against `main` lies in a roadmap folder named as the pull request's own or is its fingerprint-change record.
- Library at the pin: the pinned Tau Ceti has `LinearAlgebra/Matrix/GeneralLinearGroup/ProjGenLinGroup/` but no `Tetrahedral.lean` and no `MonoidHom.hasInvariantLine_ker_det_or_tetrahedral` (searched by name), so the §9.2 statement of `Suggested.lean` is not yet a restatement of a pinned declaration.
- Core key: `topic = "math.NT"`, `core = true`; right for this roadmap.
- Sources: no locator changed; the seeded sample lies wholly in untouched text and was not rechecked.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CrystallineLocalGlobalCompatibilityCM/Suggested.lean` gives one warning, `declaration uses sorry` (line 64). Automatic checks: all passed; the note on a bare `import Mathlib` is form and no remark. Dependency check: `depcheck: 161 roadmaps, 1120 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Overlap check: read PotentialAutomorphyInfrastructure, PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadraticPartII where they name this roadmap or its subject; nothing shared in the passages the pull request changed. One other open pull request changes this folder and merges cleanly with this one; no id this README cites is dropped; the ids this pull request and others both add (AdicSpacesPartII §R0.23, ReductiveGroups §3A.8) are not cited by this folder.
- Filed text: none found.

Source independence: 0 passages compared with 0 sources, changed passages only (no line of the README or the Lean file changed; the changed files are generated), none shared; largest share CN, 97 of 98 locator paragraphs; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 0–7 give Caraiani–Newton's local–global compatibility at p over CM fields (CN, arXiv:2301.10509, Theorem 4.2.15 and Corollary 4.2.16), Layers 8–9 their potentially Barsotti–Tate lifting theorem, used by EllipticCurveModularityImaginaryQuadratic; rests on the README's summary and scope section.

Scope: mainstream mathematics — number theory. Headlines: Caraiani–Newton, arXiv:2301.10509 (preprint; no journal reference shown, v4 marked "accepted version"), counted with Allen et al., Annals of Mathematics 197 (2023), 897–1113, verified on the journal's page, which states the notions used. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record file gives were not checked.
- CN, ACC+, HLTT and the other sources were not reopened: no locator changed since the previous review.
- The description's entries for the other folders of this pull request were not checked here; each folder has a review of its own. The generated merge-order block was not checked.

## Source issues

- none

## For the human reviewers

- **Naming.** README line 1 titles this roadmap "potential automorphy over CM fields, Part II"; PotentialAutomorphyInfrastructurePartII, on main, is the Part II of PotentialAutomorphyInfrastructure.
- **Source status.** 97 of the 98 locator paragraphs cite one arXiv preprint (CN, arXiv:2301.10509). The README pins its numbering to v3; the arXiv page now shows a v4, marked "accepted version", with no journal reference.
- **Not tested.** The arrangement of the layers against CN's table of contents was not compared this round, because no layer changed.
- **Library ahead of the pin.** `PROGRESS.md` (from main) reports the §9.2 lemma proved in Tau Ceti; the pinned Tau Ceti lacks it, and `Suggested.lean` line 64 still states it with `sorry`.

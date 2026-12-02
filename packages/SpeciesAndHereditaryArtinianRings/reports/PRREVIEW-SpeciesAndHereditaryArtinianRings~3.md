# Review of SpeciesAndHereditaryArtinianRings (pull request #3433 at 7738e6d)
Folder: `TauCetiRoadmap/RepresentationTheory/SpeciesAndHereditaryArtinianRings/`
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 45 lines changed since `d4ae1c0`; the previous report had no finding, and its two small corrections and two format notes are all repaired. The new sentences that tie the prose to the Lean declarations (the Tits form, the tensor-ring relations, the two triangular rings, the dimension-sequence check, the class counts) were recomputed against `Suggested.lean` and are true. There is one format note and no small correction. The questions left to the human reviewers are unchanged: Dowbor–Ringel–Simson and Oppermann could not be read, and the uniform I₂(m) realization for m ≥ 7 rests on two preprints of November 2026.

## N01 — The nine relation names in §2.2 are written without their namespace
In §2.2 (lines 148–151) `coefficient_add`, `coefficient_mul`, `orthogonal`, `unit`, `arrow_add`, `left_action`, `right_action`, `left_zero` and `right_zero` are constructors of `Species.TensorRel`; a search for the bare name `unit` or `orthogonal` finds much else. Writing the first as `Species.TensorRel.coefficient_add` ("and likewise") would do.

## Previous findings

The previous report (of `d4ae1c0`) had no finding (no R-numbered point). Its small corrections and format notes at this head:

- C01 — repaired: the description now reads "Four theorem proofs are admitted as roadmap targets. The finite-type statement `realComplex_finiteType` follows from `realComplex_count`, and `schofield_exists` specializes `dihedral_exists` to m = 5."
- C02 — repaired: §1.2 cites "[Lemay, journal Definition 6.3, arXiv v1 Definition 5.3]" and the References say "journal §§3,4,6,7 are §§2,3,5,6"; crushed species are Definition 5.3 of the arXiv text (its line 853).
- N01 — repaired: the module docstring is headed "Species and hereditary artinian rings: target signatures".
- N02 — repaired: each of the eleven declarations is now named at its section (§1.4, §2.2, §7.1, §7.2, §7.3); every declaration except the two structures `Species` and `FieldSpecies` occurs in the README.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.4 "`FieldSpecies.titsForm` evaluates q on real vertex coordinates" | ℝ–ℂ, ℝ–ℍ one-arrow species; index convention | Lean: Σ finrank(Dᵢ)xᵢ² − Σᵢ,ⱼ finrank(M i j)xᵢxⱼ, M i j the arrow i → j; gives a² + 2b² − 2ab and a² + 4b² − 4ab | equals q of §1.4 and `complexForm`, `quaternionForm` |
| §2.2 constructors of `Species.TensorRel` | each of the nine relations; n = 0; wrong-vertex products | eᵢ = coefficient i 1: eᵢeⱼ = 0, Σeᵢ = 1, so the first four present ∏Dᵢ; e·m ↦ e • m, m·d ↦ op d • m; k ≠ j, k ≠ i products are 0 | the sentence describes the relations as declared (lines 72–88) |
| §7.1 "`RealComplexRing` … matrices (r,0;z,w) with r real" | carrier predicate; product of two elements | a 0 1 = 0 and a 0 0 ∈ range(ℝ → ℂ); (r,0;z,w)(r′,0;z′,w′) = (rr′,0; zr′+wz′, ww′) | T(ℝ,ℂ;ℂ) with left ℂ, right ℝ action |
| §7.2 `quaternionForm_square`, "(2,1) is isotropic" | (2,1), (1,0), (0,1) | (2−2)² = 0; values 1 and 4 at the simples | true; q positive semidefinite, not definite |
| §7.3 "`schofield_dimensionSequence` verifies the insertion criterion of §5.1" | the three insertions of the proof | (0,0) → (1,1,1) → (1,2,1,2) → (1,2,2,1,3), inserting at (0,0), (1,1), (1,2) | agrees with §5.1's rule (a,b) ↦ (a+1,1,b+1) |
| §7.3 "two simple classes (`SimpleClasses`) and m classes of finitely generated indecomposables (`IndecomposableClasses`)" | the statement of `dihedral_exists` | conjuncts `Nat.card (SimpleClasses A) = 2`, `Nat.card (IndecomposableClasses A) = m`; the second carrier requires `Module.Finite` | prose equals the Lean statement |
| §1.2 and References: Lemay numbering | arXiv contents list; Definition 5.3 | arXiv §§1–7 begin with valued quivers, journal numbering is one higher; crushed species at arXiv Definition 5.3 | shift consistent; journal text not read |

The rows for the statements the change does not touch stand as in the previous review, of `d4ae1c0`.

- Source locators checked against the text: 2 (Lemay, arXiv text: Definition 5.3 and the section numbering); the remaining sampled targets lie outside the changed passages.
- Library declarations: no library citation changed; the one `TauCeti` import is unchanged.
- Cross-roadmap citations: none added or changed; the citation resolver reports none unresolved.
- Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no upward or cyclic line. No change outside the folder.
- Elaboration of `Suggested.lean`: four `sorry` warnings (lines 118, 158, 167, 180) and nothing else; the diff changes one docstring line and no statement, so the elaborated signatures and the one-tactic probe stand as before.
- The automatic checks all passed on this head.
- The pull request's title and description were read against this head: no sentence is contradicted.
- Overlap check: read StratifiedAlgebras, BiserialAlgebras, QuiverRepresentations, ArtinAlgebras, ZigzagPreprojective; nothing shared.

Source independence: changed passages only; 6 added passages compared with 1 source (Lemay, arXiv text), none shared; largest share DRS, 13 of 45 locators, whose text and contents could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the README's sources place it in the classification of hereditary artinian rings of finite type (Dlab–Ringel 1976; Dowbor–Ringel–Simson 1980), Schofield's 1987 I₂(5) example and the dimension-sequence problem behind the pure semisimplicity conjecture (Šaroch 2021; Ren 2026; Generalov–Tursunbaev 2026); rests on the README and the texts read.

## Not verifiable

- Lemay's journal numbering: the journal's host is in no licence class the sources service knows, so "journal Definition 6.3" was checked only as arXiv Definition 5.3 with the stated shift of one section.
- Dowbor–Ringel–Simson, Oppermann, Dlab–Ringel 1976 and 1978, Schofield 1985 and 1987: not readable, as in the previous review; no changed passage cites a new locator in them.

## Source issues

- none

## For the human reviewers

- **Not tested.** DRS has the largest share of locators (13 of 45, README Layers 1, 3, 5, 6, 7.3); its text and contents could not be read, so wording and arrangement were not compared with it.
- **Not tested.** Oppermann (9 locators, README §§2.3, 3.1, 3.3, 5.1, 5.2, 6.2, 6.4, 7.3) could not be fetched from the linked page; an earlier review read it at an earlier head.
- **Scope.** §7.3 and `dihedral_exists` for m ≥ 7 rest on arXiv:2610.39883v2 (Ren, 12 November 2026, declares AI use) and arXiv:2611.11619v1 (8 November 2026); only the second has a journal record in the README.
- **Licence.** The README's supplier contracts name an external Lean repository on quantum chains as prior work; `Suggested.lean` has no quantum-chain declarations and was not compared with it.
- **Licence.** The README links DRS on a host the sources service could not classify (`noah.nrw`).

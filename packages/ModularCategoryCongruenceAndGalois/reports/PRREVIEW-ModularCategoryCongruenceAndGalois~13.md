# Review of ModularCategoryCongruenceAndGalois (pull request #7706 at 7e560b3)
**Verdict:** accepted

**Summary.** An incremental re-review of the 41 lines changed in the folder since `3461880`: all of them are the two generated files `STATUS.md` and `PROGRESS.md`, brought in by a merge of `main` and identical to `main`'s copies; `README.md` and `Suggested.lean` are unchanged. The supplier sections that Layer 6 cites read as they did, the fingerprint record now carries the right digest for this roadmap (the deferred point D01 is settled), and the pull request's title and description agree with this head. No finding, no small correction and no format note; nothing is left for a human to decide.

## Deferred findings

- D01 — resolved: the record's entry for this roadmap now has `digest = "c59f67d0f118…"`, and the fingerprint check reads all nine units as editorial with no problem.

## Previous findings

- The previous report (of `3461880`) had no finding R01, R02, …, no small correction and no format note of its own; it carried one deferred point.
- C01 (of the report before it, deferred as D01) — repaired: `goals/fingerprint-changes/PivotalSpherical-galois-conjugation.toml` now reads `digest = "c59f67d0f1182c729d3fdfc1e698d4fd6d7f2a22836b71b6ad80878ae7b02855"` for this roadmap.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.1 reflection ι(g) = jgj⁻¹ inverts s and t and fixes Γ(n) (cited by the new `STATUS.md` and `PROGRESS.md`) | s = [[0,−1],[1,0]], t = [[1,1],[0,1]], j = diag(1,−1) and diag(−1,1) | jsj⁻¹ = [[0,1],[−1,0]] = s⁻¹; jtj⁻¹ = [[1,−1],[0,1]] = t⁻¹; both j give the same map (they differ by −I); g ≡ I mod n gives jgj⁻¹ ≡ I | holds | none |
| Layer 4 diagonal word: value independent of the inverse b of a modulo n when Γ(n) is in the kernel (cited by the generated files) | n = 5, a = 2, b = 3 and b′ = 8 | diag(2,3)·diag(2,8)⁻¹ ≡ diag(1, 3·2) = diag(1,6) ≡ I mod 5, so the two words differ by an element of Γ(5) | holds | none |
| §6.1 Check, semion (a statement resting on the supplier sections re-read at this head) | θ = (1, i), γ(i) = −i | γ(θ) = (1, −i); S = (1/√2)[[1,1],[1,−1]] is real up to γ(√2) = ±√2, and the projective class and D-normalised matrix [[1,1],[1,−1]] are fixed | holds | none |

The rows for the untouched statements stand as in the previous review, of `3461880`.

No section of this roadmap changed, so no changed section cites another roadmap; the citations of Layer 6 were resolved again because the suppliers' files changed through the merge of `main`:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.1 | PivotalSpherical §§12.1–12.3 | this pull request | yes | text of each section identical to `3461880` |
| 6.1 | BraidedFusionAndModularData §3.3 | main | yes | section identical to `3461880` |
| 6.2 | PivotalSpherical §§12.1–12.2, 12.5–12.6 | this pull request | yes | identical to `3461880` |
| 6.2 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | main | yes | identical to `3461880` |
| 6.2 | TensorGroupActionsAndEquivariantization §0.3 | main | yes | identical to `3461880` |
| 6.3 | PivotalSpherical §§6.1–6.2, 6.4, 6.9, 11.4, 12.3, 12.5–12.6 | main and this pull request | yes | identical to `3461880` |
| 6.3 | BraidedFusionAndModularData §3.1 | main | yes | identical to `3461880` |

- Changed files in the folder: 2 (`STATUS.md`, 29 lines; `PROGRESS.md`, 12 lines), both byte-identical to `main`; against `main` the folder differs only in `README.md` (151 lines) and `Suggested.lean` (6 lines), as at `3461880`. The coverage block of `STATUS.md` lists Layers 0–5, the layers of `main`'s README; it is a generated block and is written again after the merge.
- Supplier at this head: `TauCetiRoadmap/PivotalSpherical/README.md` gained §9.2 and §11.7 and their list lines through the merge of `main` (none of it is in the pull request's diff against `main`); the ten sections Layer 6 cites were compared section by section with `3461880`: 10 of 10 unchanged. BraidedFusionAndModularData (5 sections) and TensorGroupActionsAndEquivariantization (1 section): unchanged, and BraidedFusionAndModularData equals `main`.
- The pull request's text against the head: title and 7 paragraphs read; Layer 12 and Layer 6 added, the new supplier, the further supplier sections, the unchanged Lean declarations and the fingerprint sentence ("every such change is editorial") all agree with the head; no section or declaration is removed.
- Dependency check: `depcheck: 163 roadmaps, 1085 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings and nothing else; the file is unchanged since `3461880`. Automatic checks: all passed, the supplier-gap check included.
- Fingerprints: 9 units of this folder change, all through the Summary sentence, recorded editorial and read editorial by the check; 0 problems with the record. No file outside the two roadmap folders and the record changes; `metadata.toml` has `core = true`.
- Overlaps: one other open pull request changes this roadmap (the revision "Specify CS5 braid computation and circuit fault-tolerance suppliers"); the heads merge cleanly; no cited id is dropped by an open pull request.
- Filed text: none found.

Overlap check: read BraidedFusionAndModularData (main and open revisions), QuantumGroupModularData and ConcreteFusionCategories; nothing shared beyond the product formula for the global dimension of a Deligne product, stated in §6.3 here and in PivotalSpherical §6.4 at the head of an open revision of PivotalSpherical; no owner on main, intended owner PivotalSpherical Layer 6, as §6.3 says.

Source independence: changed passages only; the diff adds no passage of the roadmap's own text (two generated files from `main`), so 0 passages were compared with 0 sources; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 0–5 are Theorem II of Dong–Lin–Ng (2015), built on Ng–Schauenburg (2007, 2010) and Sommerhäuser–Zhu (2008). §6.3 is the categorical dimension signature of Ng–Rowell–Wang–Zhang (2022, Definition 3.1, Lemma 3.3) and the central-charge identity in the proof of their Theorem 4.1, used there for Witt-group invariants. This rests on the README and NRWZ.

Scope: mainstream mathematics — Layer 6 rests on Ng–Rowell–Wang–Zhang, Advances in Mathematics 404 (2022), 108388, and Dong–Lin–Ng, Algebra & Number Theory 9 (2015), 2121–2166, both verified from their arXiv journal-reference fields; Galois conjugate fusion categories also appear in Etingof–Nikshych–Ostrik Remark 2.5; no cited author is the pull request's author.

## Not verifiable

- The Tau Ceti declarations that `STATUS.md` and `PROGRESS.md` name (the reflection lemmas for Γ(n) and the diagonal word) are not in the pinned Tau Ceti, which is older than the library commit `02914fb` those generated files describe; the mathematics they report was computed in the table above.
- [NRWZ] in its published form (Advances in Mathematics 404, 108388): locators were checked against arXiv v3 only, in an earlier review; the change touches none.
- The description's application to Lin–Zheng (arXiv 2612.20629): not read; the README does not rely on it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none

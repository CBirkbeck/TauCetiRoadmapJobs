# Review of LocalFieldsRamificationPartII (pull request #1813 at ec5c0ab)
**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `4936ba9`: the Serre locator for `cd_p(G_F) ≤ 1` in characteristic `p` is narrowed from "II §2.2, Proposition 3 and Corollary 1" to "II §2.2, Proposition 3" in the supplier contract and in the References, and `metadata.toml` now carries `core = true` as on `main`. The change is consistent with ProfiniteCohomology §11.9 at this head and touches no statement; no finding. Accepted; one small correction carried from the previous review (untouched text) and one format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: §2.1 and the SchemeAndStackFoundations contract still leave two statements to be provided by a supplier

The Needs line of §2.1 (`TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, line 593) and the two contract lines under "From TauCetiRoadmap.SchemeAndStackFoundations" (lines 1833 and 1837) ask SchemeAndStackFoundations for descent of finite presentation and of étaleness from the source of a faithfully flat morphism (EGA IV, 17.7.5(iv) and 17.7.7), which that roadmap does not state. These lines are as on `main` and this pull request is not asked to change them.

For a separate pull request, the repair is the one made here for §3.5: state the two results in SchemeAndStackFoundations as new sections at the end of its Layer 1, and cite them by their ids from §2.1 and the contract.

## N01 — The fingerprint record's note for this roadmap describes only part of the change it classifies

In `goals/fingerprint-changes/LocalFieldsRamificationPartII-92532961.toml`, the note of the LocalFieldsRamificationPartII entry names only the narrowed Serre citation; against `main` the entry also covers the replacement of the supplier-gap marker of §3.5 by the citation of ProfiniteCohomology §11.9. Both are editorial (the statement of §3.5 and what it must prove are unchanged), so the kind is right; the note would be complete with "§3.5 and its contract now cite ProfiniteCohomology §11.9" added.

## Previous findings

- none: the previous report (of `4936ba9`) had no finding; its one small correction is carried as C01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Contract line §11.9 (line 1902): `H²(G_F, ℤ/p) = 0` and `cd_p(G_F) ≤ 1`, char `p`; locator now "II §2.2, Proposition 3" | `F = 𝔽_p`; `F = 𝔽_2`, `p = 2`; `F` separably closed; `F = 𝔽_p((t))` at `ℓ ≠ p` | `H²(Ẑ, ℤ/p) = 0`, `cd_p Ẑ = 1 ≤ 1`; same at `p = 2`; `cd_p 1 = 0`; `cd_ℓ = 2`, so bound only at `p`, as stated | holds | none |
| Locator agreement for the bound on the full group `G_F` | the three places that cite it at this head | contract line 1904–1905, References line 1930–1931, ProfiniteCohomology §11.9 line 3179: all "II §2.2, Proposition 3"; no "Corollary 1" left in the folder | agree | none |
| What §3.5 uses against what the dropped locator would cover | §3.5 route: `cd_p(G_κ) ≤ 1`, full Galois group of the residue field | §3.5 uses `G_κ`, never the maximal pro-`p` quotient `G_κ(p)`; a corollary on `G_κ(p)` is not an input of the route | dropping it loses nothing | none |

The rows for untouched statements stand as in the previous review, of `4936ba9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From ProfiniteCohomology (line 1902) | ProfiniteCohomology §11.9 | yes, at this head (`### 11.9 Fields of characteristic p`, end of Layer 11) | yes: step 2 is `H²(G_K, ℤ/p) = 0`, the statement is `TauCeti.cohomologicalDimensionAt p (Field.absoluteGaloisGroup K) ≤ 1` | `main` has no §11.9 yet; the section arrives with this pull request |

- Source locators checked against the text: 0 (the one changed locator is in `serre-cg`, which cannot be read; below). None of the 15 seeded sample targets lies in a changed passage; the README flags no locator as unverified.
- Library declarations opened at the pin: none new; the changed lines name `TauCeti.cohomologicalDimensionAt` and `Field.absoluteGaloisGroup` only, as before. ProfiniteCohomology's `Suggested.lean` at this head states `cohomologicalDimensionAt_absoluteGaloisGroup_le_one_of_charP` with `[Fact p.Prime]`, `[Field K]`, `[CharP K p]`, matching the contract line.
- Cross-roadmap citations resolved: 1 (ProfiniteCohomology §11.9 at this head).
- Record against the merge base: 0 headings removed or added, 7 layers kept, 0 Lean declarations changed. `metadata.toml` at this head equals `main`'s (`topic = "math.NT"`, `core = true`; number theory is a core area).
- Dependency check: `depcheck: 52 roadmaps, 177 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 76eb366d317c`.
- Elaboration of `TauCetiRoadmap/LocalFieldsRamificationPartII/Suggested.lean` (unchanged): 9 `sorry` warnings, no error, no other warning.
- Fingerprint record: the repository's own check accepts the record file (0 problems with the record files); its one unclassified section is in SieveMethodsAndPrimePatterns, a roadmap this pull request does not touch.
- Pull request text: the sentences about this roadmap ("it resolves `gap:char-p-galois-h2-vanishing` …, which now cites it"; "the marker and its supplier contract now cite §11.9"; "[Serre, *Galois Cohomology*, II §2.2, Proposition 3]") agree with the head. Outside the six roadmap folders the pull request changes one file, the fingerprint record.

Overlap check: read DefectOfValuedFields, RamificationOfCompleteDiscretelyValuedFields, AdicCoefficientsAndComparisonsPartII; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 2 passages compared (the contract line and the References entry, each a bare locator) with ProfiniteCohomology §11.9, none shared; the arrangement was not compared, the change adding, removing and reordering no layer; `serre-cg` could not be read (below).

Research link: the roadmap proves the splitting `Kᵗ ⊗_K E ≅ Kᵃ` of Kuhlmann, Pank and Roquette (1986) and the tame-field theory Temkin (2017) uses for desingularization by `p`-alterations; DefectOfValuedFields uses §3.5 for its purely wild complements. Rests on the README's summary and on `kpr86` §2, `temkin17` p. 97.

Scope: mainstream mathematics — the change adds no section, target or source and passes without more; headline sources verified from their first pages: Kuhlmann–Pank–Roquette, Manuscripta Mathematica 55 (1986); Temkin, Annals of Mathematics 186 (2017), 97–126.

## Not verifiable

- Serre, *Galois Cohomology*, II §2.2, Proposition 3 (`serre-cg`): recorded as uncertified, no text to read, so the narrowed locator was not checked against the book. It was checked for consistency (the same locator in ProfiniteCohomology §11.9, which the pull request's description says was read in the French edition) and the statement as mathematics (the table above).

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the fingerprint record file under `goals/fingerprint-changes/`; the repository's contribution rules require that file in the same pull request whenever a section's fingerprint changes, so it is part of the change and not a stray edit.

## Source issues

- none

## For the human reviewers

- none

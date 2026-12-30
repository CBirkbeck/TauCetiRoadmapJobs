# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `47be388`. The folder's whole change is 12 README lines that narrow citations of EnhancedDerivedSheaves E5:spectra-comparison to its sections .1 and .2; each was read against the supplier's two sections at this head and names the section that states the object it uses. The build, the dependency check and the section check are clean, and the pull request's text is right for this folder. There are no findings and no small corrections; one format note remains, not blocking, and one licence fact is left for the human reviewers.

## N01 — Two *Needs:* lines of §6.1a (lines 1953 and 1964) still cite the whole layer E5:spectra-comparison

The paragraph of the first names only E5:spectra-comparison.1's Eilenberg–Mac Lane objects, so its line could read "E5:spectra-comparison.1". The second names one object of each section and would be clearer as ".2 / `symmetricSpectra_equiv_spectra` and .1 / `eilenbergMacLane`", though the layer citation reaches both.

## Previous findings

- The previous review (of this pull request at `5ec944d`) had no finding and no small correction.
- Its N01 (two *Needs:* lines citing the whole layer): not changed; the lines read "and E5:spectra-comparison; pointed-space suspension …" and "and E5:spectra-comparison / `symmetricSpectra_equiv_spectra`, `eilenbergMacLane`"; N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §6.8a perfect derived enhancement, citing E5:spectra-comparison.1 (`eilenbergMacLane`, `moduleSpectra_equiv_derived`) | R = ℤ, M = N = ℤ/p; R = ℤ | `ℤ →p ℤ` tensored with ℤ/p is `ℤ/p →0 ℤ/p`: H₀ = H₁ = ℤ/p; `π_n Hℤ` = ℤ for n = 0, else 0 | agrees with the supplier's Checks in .1 and with "unit `eilenbergMacLane R`" | none |
| §6.1a derived two-adic completion, citing E5:spectra-comparison.2 / `symmetricSpectra_towerComparison` | Hℤ; H(ℤ/3) | lim ℤ/2^a = ℤ₂, lim¹ = 0; 2^a invertible on ℤ/3, every cofibre 0, completion 0 | .2 states the tower comparison with projections, transitions and completion unit, as the line uses | none |
| 6.1.6 `groupCompletion_pi0`, citing E5:spectra-comparison.2 / `symmetricSpectra_equiv_spectra` | M = finite sets and bijections; M trivial | isomorphism classes ℕ, Grothendieck group ℤ = π₀ of the sphere; trivial monoid gives 0 | .2 states the equivalence `DK(SpΣ, W_st) ≃ Sp` with sphere unit and shifts, which the transport uses | none |

The diff changes no statement; these rows are for statements the changed lines cite.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1.6 (statement and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.2 / `symmetricSpectra_equiv_spectra` | yes | yes | concrete symmetric spectra to the abstract `Sp` |
| §6.1a Spectra paragraph (text) | EnhancedDerivedSheaves E5:spectra-comparison.1 | yes | yes: `eilenbergMacLane`, `eilenbergMacLane_homotopy` | its *Needs:* line keeps the layer citation (N01) |
| §6.1a two-adic completion (text and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.2 / `symmetricSpectra_towerComparison` | yes | yes | |
| §6.8a perfect derived enhancement (text and *Needs:*) | EnhancedDerivedSheaves E5:spectra-comparison.1 / `eilenbergMacLane`, `moduleSpectra_equiv_derived` | yes | yes, with `moduleSpectra_equiv_derived_unit` | |
| 6.1 | AlgebraicKTheory A0–A2, A5 and A6 | yes: Layers 0, 1, 2, 5 and 6 carry those labels | yes | finite projectives and matrix K₀, stable matrices, K₁, Steinberg groups and K₂, Milnor patching; untouched citation |
| 6.1 | GeneralAlgebraicKTheory §§1.1–1.4, 1.7, 2.1–2.6, 3.1–3.5, 3.12, 5.2–5.11, 8.4, 10.10–10.11, 11.5–11.16 and 12.10 | yes: every listed id and both ends of every range are headings | yes | §2.1 is Quillen's `Q(A)`, §§5.2–5.11 the S-construction through relative S-delooping, §§10.10–10.11 the Bass spectrum; untouched citations |
| 6.1 | GeneralizedCohomology G2.8 | yes: "2.8 Multiplicative infinite-loop construction (G2.8)" | yes | the Γ-space group-completion machine; untouched citation |
| 6.1 | GrothendieckEulerForms Layer 0 and Layers 1–2 | yes | yes | Layer 0: intrinsic exact structures and conflation-exact functors; Layers 1–2: Grothendieck groups; untouched citations |
| 6.1a | BordismFormalGroups F6.5 | yes: "6.5 Local group actions and completion comparisons (F6.5)" | yes | the norm/Tate package is F6.5's own; for functor quasicategories, Spaces and stable Ind the supplier's Scope maps the F6.5 identifiers to GeneralizedCohomology G2.11, which has those headings; untouched citations |
| 6.1a | GeneralizedCohomology G3.8–G3.9 / `spectrumDerivedPrimeCompletion` | yes: headings 3.8 (G3.8) and 3.9 (G3.9) | yes | G3.9 defines `spectrumDerivedPrimeCompletion E p` as `holim_(r≥1) E/p^r` using G3.8; untouched citation |
| 6.8a | BordismFormalGroups F6.5 | yes | yes | relative localization and stable quotients: the supplier's Scope maps these F6.5 identifiers to GeneralizedCohomology G2.11, under its coherent-model-diagrams heading; untouched citations |
| 6.8a | DGAInfinity Layers 1 and 5–7 | yes | yes | Layer 1 DG categories and modules, Layer 5 perfect envelopes, Layer 6 derived Morita theory, Layer 7 DG quotients and Verdier comparison; untouched citation |

- Lines changed in the folder against the merge base `47be388`: 24 (12 insertions, 12 deletions), README only; 0 headings, layers, items or declarations added, changed or removed. The supplier-contract paragraphs and the four table rows changed (lines 3147–3149, 3202–3205) attach each object name to the section that states it.
- Source locators checked against the text: 0; no seeded sample target has a statement or locator in changed or affected text.
- Library declarations opened at the pin: 0; no changed line names one.
- Cross-roadmap citations resolved at this head: 2 sections (E5:spectra-comparison.1 and .2) with the six object names the changed lines attach to them, all found in those sections of EnhancedDerivedSheaves.
- Elaboration: `lake env lean` on `Suggested.lean`: `sorry` warnings only.
- Automatic checks: all passed. Dependency check: `depcheck: 161 roadmaps, 1115 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Changes outside the pull request's own folders: none besides its fingerprint-change record. The head merges into `main` without conflict. `metadata.toml` has `core = true`.
- The pull request's text against the head, for this folder: the title holds; "In the other changed READMEs only citations change" holds (the 12 lines change an id each); "EnhancedDerivedSheaves: E5:spectra-comparison → 2" matches the supplier's two headings; "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" matches the diff against the merge base (91, 15, one file).

Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory, HermitianFormsAndLattices; nothing shared by the change, which adds no object. No id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap.

Filed text: none found.

Source independence: changed passages only; the 12 changed lines alter ids only, so 0 passages were compared with 0 sources; no layer was added, removed or reordered, so the contents were not compared.

Research link: Layer 4 states Margulis's theorem on the Oppenheim conjecture via Ratner-type rigidity (Dani–Margulis 1993; Margulis–Tomanov 1994) and Duke's equidistribution (Duke 1988); Layer 6 is Schlichting's hermitian K-theory of exact categories (Schlichting 2010), used by Berrick–Karoubi–Schlichting–Østvær 2015. Rests on the README's Summary and References.

Scope: mainstream mathematics — number theory and K-theory; the change adds no section, target or source. Venues read in cached texts: Gan–Hanke–Yu, Duke Math. J. 107 (2001), its own first page; Ratner, Duke Math. J. 63 (1991), and Schlichting, J. K-Theory 5 (2010), from bibliographies. Duke, Invent. Math. 92 (1988), as the README gives it. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the report of them could not be made at this head, so the kinds the pull request's record under `goals/fingerprint-changes/` gives for this folder, and the description's counts of fingerprints (2470 sections in 86 roadmaps, 2422 editorial, 48 strengthened), were not checked.
- The fifteen seeded sample targets have no statement or locator in changed or affected text and were not read again this round.
- The description's entries for the other folders were not checked here; each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- Licence: README line 1918 (untouched by this change) links Schlichting's *Negative K-theory of derived categories* to a copy on another mathematician's university page, not the author's or the publisher's.

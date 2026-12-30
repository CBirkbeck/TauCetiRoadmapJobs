# Review of ShoenfieldAbsoluteness (pull request #10161 at 47b5ba0)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no finding, and the pull request's title and description, read against this head, agree with it; the description now cites Mostowski 1959, which repairs the previous small correction. There are no small corrections and one format note (the imports of `Suggested.lean`), not blocking. One point is left for the human reviewers: no cited text could be read, so wording and arrangement were not compared with a source.

## N01 — Form of `Suggested.lean` (carried)

The header still imports all of Mathlib and the `Suggested` modules of TransitiveModelsAndAbsoluteness and SecondOrderArithmetic; the file is meant to import only the Mathlib modules it needs and Tau Ceti modules.

## Previous findings

- C01 — repaired: the description's Layer 2 bullet now reads "Mostowski's absoluteness theorem (Jech Theorem 25.4; Mostowski 1959)", as §2.1 and the reference list do.
- N01 — not repaired: the imports are unchanged (N01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.1 `shoenfield_forcing_extension_absoluteness` (named in the description) | one-element preorder; `φ = .exReal (.allReal (.arith θ))` with a witness only in the extension; `a i ∉ M` | One-element `P`: extension = `M`, both sides the same formula. New witness: right side has it, left gets one from the Shoenfield tree in `M` (equal ordinals). `a i ∉ M` excluded by `ha` | true as stated; README bullet = Lean signature (`[M ⊨ Theory.zfc]`, `PName.extension P.groundNames G`) | none |

The rows of the untouched statements stand as in the previous review, of `47b5ba0`.

The diff changes no section, so no supplier citation is owed a row; the description's "consuming `Forcing §§8.3, 8.5`" was resolved against Forcing on main (§8.3 "Cohen reals", §8.5 "Collapsing an ordinal to ℕ").

- Pull request text against the head: title (adds a roadmap) and every sentence of the description checked. `math.LO` and `core = true` in `metadata.toml`; the four supplier roadmaps are on main; the two roadmap imports and the Tau Ceti pin `9843f4fa` as stated; 17 `sorry` theorems and 49 declarations counted in `TauCetiRoadmap/ShoenfieldAbsoluteness/Suggested.lean`; each layer bullet matches the layer's headings and targets (README lines 22–68, 261, 376, 473–476, 507–512, 569, 610–634). No sentence contradicted, no change left unstated.
- Source locators checked against the text: 0 (nothing changed; no cited text readable legally, as before).
- Library declarations opened at the pin: none new; `ProjectiveFormula.RealizeV`, `RealizeC`, `RealizeM` and the forcing-invariance statement read in `Suggested.lean`.
- Cross-roadmap citations resolved: Forcing §§4.5, 5.6, 8.3, 8.5 headings on main.
- Elaboration: `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else.
- Automatic checks: dependency check `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; no supplier gap; no fingerprint change; no change outside the folder. The one form check that failed (imports) is N01.
- Overlap check: read TransitiveModelsAndAbsoluteness, Forcing, MeasurableCardinalsAndUltrapowers, ConstructibleUniverse, AdmissibleSets, FineStructureOfL (as in the previous review; nothing changed); nothing shared beyond what is cited.
- Filed text: none found.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder did not change; no cited text could be read); largest share Jech 2003, 13 of 29 locators; contents not compared: no layer added, removed or reordered.

Research link: Mostowski (1959), Shoenfield (1961) and Lévy (1965) absoluteness are the standard tools by which `Σ¹₂` statements are shown invariant under forcing and between inner models, as presented in Jech 2003, Chapter 25 and Kanamori 2009; this rests on the README's reference list, not on a text read.

Scope: mainstream mathematics — Shoenfield, Mostowski and Lévy absoluteness: Jech, *Set Theory* (Springer, 2003); Kanamori, *The Higher Infinite* (Springer, 2009); Lévy, Mem. Amer. Math. Soc. 57 (1965); Mostowski, Bull. Acad. Polon. Sci. 7 (1959), verified on the Journal of Symbolic Logic's review record. Texts not read. No source is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- Jech 2003, Kunen 1980, Lévy 1965, Mostowski 1959, Kanamori 2009: paywalled or no legal copy found, as in the previous review; no locator was checked against a text.

## Source issues

- none

## For the human reviewers

- Not tested: Jech 2003 carries the largest share of the locators (13 of 29) and neither its text nor its contents page could be read, so the wording and the arrangement of the README were not compared with any source.

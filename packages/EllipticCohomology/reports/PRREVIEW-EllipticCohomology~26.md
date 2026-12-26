# Review of EllipticCohomology (pull request #4629 at a634f00)

**Verdict:** accepted

**Summary.** The dependency-reference repair resolves the previous finding without changing the mathematics. There are no blocking findings, one carried small correction in untouched text, and no format notes. The existing source-access and licence questions remain for human reviewers.

## C01 — Untouched text: `TauCetiRoadmap/EllipticCohomology/README.md`, E5.6, cites the wrong layer for BP and the idempotent

The third *Needs:* paragraph of E5.6, line 2004, names “BordismFormalGroups Layer 4's BP and idempotent machinery”. That machinery is in BordismFormalGroups §3.1, beginning at line 1075; Layer 4 develops comodules and Adams–Novikov comparisons. This clause is unchanged from the merge base. A separate pull request should cite BordismFormalGroups §3.1 for this input, retaining Layer 4 for attaching systems.

## Previous findings

- R01 — repaired: E2.2 cites E2.3; E2.3 cites E2.1; E2.4 cites E2.1 and E2.3; E2.5 cites E2.1–E2.4; E2.8 cites E2.1–E2.5. These references name the existing headings and preserve the intended order.
- C01 — not repaired: E5.6 still attributes BP and the idempotent to BordismFormalGroups Layer 4; carried above as a nonblocking correction to untouched text.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| E2.2, the realization cited by the repaired reference | h=1,2; k=𝔽₂ | W(𝔽₂)[[u₁,…,u_(h−1)]] gives ℤ₂ and ℤ₂[[u₁]]; quotient by (2,u₁) at h=2 gives 𝔽₂ | matches the coefficient statement and Goerss Theorem 3.6 | reference only |
| E2.2 dependency reader | intended versus parsed internal needs | intended {E1.5,E2.3}; parsed {E1.5,E2.3} | equal | R01 repaired |
| E2.3 dependency reader | intended versus parsed internal needs | intended {E2.1}; parsed {E2.1} | equal | R01 repaired |
| E2.8 dependency reader | intended versus parsed internal needs | intended {E1.2,E2.1–E2.5,E2.7}; parsed {E1.2,E2.1–E2.5,E2.7} | equal | R01 repaired |
| E5.6 BP/idempotent citation | supplier section headings and statements | §3.1 constructs BP and splits its idempotent; Layer 4 has zero such construction targets | wrong layer | C01, separate change |

The rows for untouched statements stand as in the previous review of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | BordismFormalGroups Layer 5 | yes | yes | §5.5, Lubin–Tate deformations |
| 2.2 | BordismFormalGroups Layer 6 | yes | yes | §6.1, K(h)-localization |
| 2.3 | GeneralizedCohomology Layer 2 | yes | yes | stable spectral and commutative-ring models |
| 2.3 | BordismFormalGroups Layer 4 | yes | yes | §4.3, cooperations and resolutions |
| 2.3 | BordismFormalGroups Layer 6 | yes | yes | local categories and completion comparisons |
| 2.4 | BordismFormalGroups Layer 6 | yes | yes | §6.5, localized norm comparison |
| 2.4 | GeneralizedCohomology G3.8 | yes | yes | derived limits and completion comparisons |
| 2.5 | ModularCurves §5.2 | yes | yes | full ordered level cover, N invertible |
| 2.5 | BordismFormalGroups Layer 6 | yes | yes | §6.4, fracture squares |
| 2.5 | GeneralizedCohomology G3.8 | yes | yes | derived limits |
| Layer 3, changed Tate paragraph | GeneralizedCohomology G2.8 | yes | yes | commutative spectral localization |
| Layer 3, changed Tate paragraph | GeneralizedCohomology G3.8 | yes | yes | inverse limits |
| 5.5 | GeneralizedCohomology G5.5-ABS | yes | yes | bundle ABS orientation |
| 5.5 | ModularForms Layer 2(b) | yes | yes | earlier-label table maps Hecke theory to §§2.1–2.2 and pinned operators |
| 5.5 | PadicMeasuresIwasawaAlgebras §§1.6 and 2.1 | yes | yes | character integration and moments |

- Source sample: one unchanged target cited by a changed paragraph, E2.2; Goerss Theorem 3.6 and its preceding deformation-ring formula, §3.3, checked in the text. No new source locator or mathematical statement.
- Supplier audit: 15 citations in the changed paragraphs or their sections resolved; the five supplier READMEs agree with `origin/main`. E2.8 introduces no external supplier citation.
- Dependency check: `depcheck: 149 roadmaps, 761 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Independent `lake env lean` elaboration passed with only the two expected `sorry` warnings; four supplied elaborated signatures agree with the unchanged Lean file.
- Record and description: 16 changed lines, all dependency-reference substitutions; no section, target, source, supplier or Lean declaration added or removed. The title and EllipticCohomology description remain accurate; `core = true` is present.
- Outside changes belong to the folders separately assigned in this pull request; the only non-roadmap change is its authorized fingerprint record. No PR file was modified during this review.
- Overlaps: no cited id is reported dropped; #6810 merges cleanly with this folder. The new supplier-id collisions concern sections this folder does not cite and belong to those folders' reviews.
- Filed text: none found.

Overlap check: read BordismFormalGroups, StringOrientation and GeneralAlgebraicKTheoryPartII; formal-group deformation and chromatic infrastructure belong to BordismFormalGroups, geometric String structures to StringOrientation, and K-theoretic applications to GeneralAlgebraicKTheoryPartII; this change adds no overlapping ownership.

Source independence: changed passages only; eight changed reference lines inspected, one associated target compared with one source (Goerss Theorem 3.6), no copied expression added. Largest share remains Carrick–Davies–van Nigtevecht, 32 of about 120 source mentions as recorded previously; arrangement unchanged, so contents comparison not repeated.

Research link: Layer 1 is Deligne's computation of integral modular forms (Bauer 2008 §3; Goerss 2009 §1.3) with the Serre-type duality of Goerss §4.6; Layer 2 realizes Goerss–Hopkins–Miller; Layer 4 is the Carrick–Davies–van Nigtevecht Gap Theorem (2024); Layer 5 is the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

Scope: mainstream mathematics — algebraic topology; Douglas–Francis–Henriques–Hill, Topological Modular Forms (AMS Surveys 201, 2014) and Bauer (Geometry & Topology Monographs 13, 2008) state the headline targets; Goerss and Carrick–Davies–van Nigtevecht read as arXiv texts; venues as the README and arXiv headers give them, publisher pages not opened; no author is the pull request's author.

## Not verifiable

- The fingerprint report could not be made; classifications in `goals/fingerprint-changes/section-remaining-layers.toml` were not inferred or checked.
- DFHH Chapters 6–8 and 12 remain unavailable as a readable legal copy; their unchanged locators were not re-certified.
- The description's tree-wide counts were not recomputed in this single-folder review.

## Source issues

- none

## For the human reviewers

- The References entry for Douglas–Francis–Henriques–Hill links an AMS volume with many chapter authors to a copy on one editor's university page; the sources service classes that host in no licence class (`TauCetiRoadmap/EllipticCohomology/README.md`, References).
- The Ando–Hopkins–Rezk orientation of Layer 5 is cited to a 2010 preprint on an author's page; the refereed texts beside it are the AMS volume and Ando–Blumberg–Gepner–Hopkins–Rezk (`TauCetiRoadmap/EllipticCohomology/README.md`, References).

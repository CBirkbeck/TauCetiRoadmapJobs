# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4629 at a634f00)

**Verdict:** accepted

**Summary.** An incremental re-review: since `ff00df2` one sentence of the route of §12.3 changed, so that de Rhamness is now checked at one classical point and Liu–Zhu rigidity is applied as its Theorem 1.3 is stated; this answers the question of the previous review and is correct. There is no finding. Two small corrections (the new phrase "outside the cusps", and two counts in the description that are now one short) and two carried format notes do not block; one fact is put to the human reviewers.

## C01 — In §12.3, "a classical point outside the cusps" has good ordinary reduction only if the cuspidal residue discs are excluded, not just the cusps

The new clause of the route (README line 1937) reads "the fibre of V=Λ[1/p] at a classical point outside the cusps, and one such point is enough, is the rational Tate module of the étale quotient … of an elliptic curve with good ordinary reduction". HodgeTateAndCanonicalSubgroups §5.1, from which S is imported, includes boundary charts (its Check: at a cusp `H_m = μ_{p^m}`, `H_m^∨ = ℤ/p^m`). If S is the ordinary locus of the compactified curve, a classical point of a cuspidal disc other than the cusp is a Tate curve, with multiplicative and not good reduction; the clause is then true only with "the cusps" read as those discs. Nothing stated depends on it: Liu–Zhu Theorem 1.3 needs one classical point, and the fibre is unramified with Hodge–Tate weight zero at the Tate-curve points too.

The smallest change: "at a classical point of good reduction, and one such point is enough".

## C02 — The description's counts of sections are one short of the record at this head

The description says "The change alters the fingerprint of 2468 sections in 86 roadmaps … 2420 editorial and 48 strengthened". At this head `goals/fingerprint-changes/section-remaining-layers.toml` has 48 `strengthened` entries and editorial blocks whose `sections` sum to 2421 (one block went from 9 to 10 since `ff00df2`), so the figures would read 2469 and 2421. The sentences on this roadmap (§§2.7, 4.2 and 12.3 strengthened; IgusaVarietiesAndTorsionConcentration no longer a supplier) and "91 READMEs and 15 `Suggested.lean` files" agree with this head.

## N01 — Untouched text: sources are still cited by line numbers of a text extraction

"HKII line 2882" under §12.3, "HKII line 2577; HKI line 2167" under §3.3 and the like in `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/README.md` stand beside theorem and printed-page locators and can be deleted; a reader holding the arXiv text cannot use them.

## N02 — ReductiveGroups 3A.8 is added by two open pull requests

#2450 adds a different 3A.8 at the end of the same layer; the second to merge renumbers its addition and its citations (here: §5.2, Layer 5's Dependencies, Scope and ownership, the contract for ReductiveGroups). The description says so in its ReductiveGroups entry.

## Previous findings

The review of `ff00df2` had no finding (no R-numbered point) and no small correction. Its other remarks:

- N01 (extraction line numbers) — not repaired, untouched text: carried as N01.
- N02 (two adders of ReductiveGroups 3A.8) — unchanged: carried as N02.
- Question on §12.3 ("every classical fibre") — answered: "the fibre … at a classical point outside the cusps, and one such point is enough"; the remaining imprecision is C01.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §12.3 route: V=Λ[1/p] is de Rham with trivial Hodge filtration (the changed sentence) | good ordinary point; Tate-curve point of a cuspidal disc; the cusp | Good ordinary: fibre = `V_p` of étale quotient, unramified, weight 0. Tate curve: `H_m^∨ = ℤ/p^m`, trivial character, weight 0, but reduction multiplicative | Conclusion holds at all three; the clause "good ordinary reduction" fails at the second: C01 |
| LiuZhu Theorem 1.3 as applied | hypotheses: X geometrically connected over finite k/Q_p; one classical point de Rham | Source (LiuZhu line 89): de Rham at one classical point gives de Rham at all, same Hodge–Tate weights. README: S connected, descended to a finite extension, one point | Agrees: one point suffices; weights 0 everywhere, so the filtration is trivial |
| §12.3 Check: finite-level degrees | p=2, m=1,2,3; p=3, m=1,2 | `p^(m−1)(p−1)`: 1,2,4; 2,6. `#(Z/p^m)×`: 1,2,4; 2,6 | Agrees (unchanged text, recomputed since the changed route cites it) |

Rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §12.3 | HodgeTateAndCanonicalSubgroups §5.1 | yes, heading "5.1 Igusa torsors of the dual canonical subgroup and the ordinary inverse tower" | yes: `H_m^∨`, the `(𝒪_F/p^m)^×`-torsors, the inverse tower over `X(0)`, degree `p^{m−1}(p−1)` at F=Q | includes boundary charts; see C01 |
| §12.3 | AlgebraicModularFormsAndSerreWeights §3.5, The Igusa interpretation | as in the previous review; citation unchanged | as in the previous review | — |
| §12.3 | PadicHodgeTheory §§7.1–7.2; VectorBundlesAndIsocrystals §6.1 | as in the previous review; citations unchanged | as in the previous review | — |

- Change since `ff00df2`: one line of the README (the route of §12.3); `Suggested.lean` and `metadata.toml` unchanged. The fingerprint record's entry for §12.3 has a new `to_fp` and stays `strengthened`.
- Source locators checked against the text: 1 (LiuZhu Theorem 1.3, printed p. 2; LiuZhu line 89). Seeded sample: §12.3 lies in the changed passage and was checked as above; the other sampled targets are untouched and stand as in earlier reviews.
- Cross-roadmap citations resolved: 1 opened at this head (HodgeTateAndCanonicalSubgroups §5.1); the others of §12.3 are unchanged.
- Pull request text against this head: the entry for this roadmap, the ReductiveGroups and PadicHodgeTheory entries and the closing counts read again; 91 README files and 15 `Suggested.lean` files differ from the merge base; the section counts are C02.
- Against the merge base: 13 layers kept, none retitled; one heading removed (the contract for IgusaVarietiesAndTorsionConcentration, which the description states); `Suggested.lean` declares nothing.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 149 roadmaps, 780 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; it declares nothing, so there is no one-tactic probe and no `#check` comparison.
- Filed text: none found.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. One other open pull request (#6810) touches this folder and merges cleanly with this one.

Source independence: changed passages only; 1 passage compared with 1 source (the changed clause of §12.3 against LiuZhu Theorem 1.3), none shared; largest share of locators HKII; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Howe–Klevdal, Admissible pairs and p-adic Hodge structures I and II (2023): the two-lattice CM criterion and transcendence of the de Rham lattice (I), and the bi-analytic Ax–Lindemann theorem (II). Rests on the README's summary and its HKI and HKII citations.

Scope: mainstream mathematics — Howe–Klevdal I, Algebra & Number Theory 20 (2026), 971–1028, and II, Inventiones mathematicae 244 (2025), 455–530, state the headline targets; venues verified from the arXiv journal reference and DOI of I and the Crossref record of II's DOI. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made by the automatic checks, so the kinds the pull request's record file gives were not checked beyond the three entries for this roadmap that the description names.
- The description's entries for the other roadmap folders were read only where they name this roadmap; each has a review of its own.
- Whether S in §12.3 contains the cuspidal discs: the README does not say, and the supplier section allows both (C01).

## Source issues

- none

## For the human reviewers

- Two results are conditional on inputs no roadmap or cited source proves: the type theorem §6.4 and its consumers (Layers 11–12) on the arbitrary-field de Rham criterion of the Conventions; §12.4 on basic Hodge-type uniformization, attributed by HKII footnote 7 to Daniels–van Hoften–Kim–Zhang.

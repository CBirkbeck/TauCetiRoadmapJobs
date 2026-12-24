# Review of DiamondsAndVStacksPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 3 lines changed since `358c31c`, with no finding. The worked example on `Spf ℤ_p` now names the maps it means, the specialization `Spa(ℤ_p, ℤ_p) → Spf ℤ_p` and its section by trivial valuations, and cites AdicSpacesPartIII R2.15 (iv), which states exactly that agreement with R2.3 for noetherian rings; the previous small correction is repaired. There are no small corrections and no format notes; the two notes for a human on the References are unchanged.

## Previous findings

The previous report, of `358c31c`, had no finding (no R0n). Its one small correction:

- C01 — repaired: the worked example (line 1863) reads "since ℤ_p is noetherian, the specialization Spa(ℤ_p,ℤ_p) → Spf ℤ_p and its section by trivial valuations are R2.3's maps for t(Spf ℤ_p) = Spa(ℤ_p,ℤ_p) (AdicSpacesPartIII R2.15 (iv))".

## Verified sound

**Adversarial pass** (statement | instances | values on each side | result | change).

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| Worked example `Spf ℤ_p` (line 1863): sp and ι are R2.3's maps | A = ℤ_p, I = (p), noetherian | Spa(ℤ_p, ℤ_p) = {η: p-adic, s: trivial with support (p)}; sp(η) = {a : \|a\|_p < 1} = (p); sp(s) = (p); ι((p)) = s; η specializes to s = ι(sp(η)) | agrees with R2.15 (i), (iv) | none |
| Same, reduction | defining ideal (p) | ℤ_p/(p) = 𝔽_p reduced, so reduction Spec 𝔽_p, one point; Spf ℤ_p one point (p) | true | none |
| Same, hypothesis of R2.15 (iv) | noetherian A required; contrast A = O_C | ℤ_p noetherian: (iv) applies; O_C nonnoetherian: next bullet (line 1864) rightly cites R4.10 only, not R2.3 | consistent with neighbour | none |
| Same, trivial-valuation section lands in Spa | 𝔭 open prime of ℤ_p | open primes: (p) only ((0) is not open); trivial valuation with support (p) is continuous, ≤ 1 on ℤ_p | ι defined, one point | none |

The rows for untouched statements stand as in the previous review, of `358c31c`.

**Supplier citations of the changed passage.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Worked examples (line 1863) | AdicSpacesPartIII R2.15 (iv) *finite-ideal-spa-specialization* | yes, at this head (`TauCetiRoadmap/AdicSpacesPartIII/README.md`, heading R2.15) | yes: "for noetherian A, sp and ι are R2.3's π_X and ι_X for X = Spf A, where t(X) = Spa(A, A)" | citation added by the repair |
| Worked examples (line 1863) | AdicSpacesPartIII R2.3 (generic fibres) | yes, at this head | yes: the functor t on locally noetherian formal schemes with π_X, ι_X | unchanged citation |

- Source locators checked against the text: none in the changed passage; the changed sentence carries no source locator, and the targets of the seeded sample (D8.13, D9.3, D9.11, D11.4, D11.6 and the unnamed ones) lie outside it and were not reopened.
- Library declarations opened at the pin: none; the diff names none and `Suggested.lean` is unchanged (its two elaborated signatures, `reductionSpectrum` and `exists_tate_specialization`, are as at `358c31c`).
- Cross-roadmap citations resolved: 2 rows above. AdicSpacesPartIV R4.10, cited by the neighbouring bullet and by D9.7, is now in this branch's tree as well (`TauCetiRoadmap/AdicSpacesPartIV/README.md`, heading R4.10).
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form and is not raised. Dependency check output: `depcheck: 111 roadmaps, 512 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean`; the only message is the `sorry` warning of the theorem at line 74.
- `metadata.toml`: `topic = "math.AG"`, `core = true`; arithmetic geometry is a core area, so the key is right. The line comes from main (the folder's `metadata.toml` does not differ from main's).
- Pull request text: the title and description were read against this head. The paragraph on this roadmap (seven gaps closed by SchemeAndStackFoundations §§0.32–0.34, AdicSpacesPartII R0.23, AdicSpacesPartIII R2.15 and its own D7.12; "D9.7 takes `t(𝔛)` from AdicSpacesPartIV R4.10") agrees with the head; a reworded worked example needs no mention. Against the merge base the pull request changes 106 roadmap files and the record file, as the description counts (91 READMEs, 15 `Suggested.lean`).
- Changes outside the folder that are the pull request's own: only the other roadmap folders this pull request changes, each with its own review, and its record file; the other paths differing since `358c31c` come from the merge of main.

Filed text: none found.

Overlap check: read DiamondSixOperations, DiamondsAndVStacks, GeometricSatakeAndFusionPartII; nothing shared. The ids that this pull request and another open one both add to a supplier (SchemeAndStackFoundations §§0.32–0.34; ReductiveGroups §3A.8, which this roadmap does not cite) are named in the description: the second to merge renumbers its addition and its citations.

Source independence: changed passages only: 1 passage (the worked example on `Spf ℤ_p`) compared with 1 source (SW13 §2.2), none shared; largest share GLE, 52 of 75 locator paragraphs; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers D10–D11 state the integral-model and specialization theorems of Gleason (GLE, 2020) and Anschütz–Gleason–Lourenço–Richarz (AGLR, 2022), used by Kisin–Pappas–Zhou (KPZ, 2024) for local models and by Gleason–Lim–Xu (GLX, 2022) for connected components of affine Deligne–Lusztig varieties; rests on the README Summary and AGLR §2.2.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Scholze–Weinstein, Annals of Mathematics Studies 207, Princeton University Press 2020; Gleason, Mathematische Annalen 391 (2024); Anschütz–Gleason–Lourenço–Richarz, Annals of Mathematics 204 (2026); venues verified in Crossref's records; no cited author is the pull request's author; D7.12 specialises SW20 §10.2.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made at this head, so the record's entries for this roadmap were not checked against the change.

## Source issues

- none

## For the human reviewers

- Licence: LOU17 (arXiv:1711.06903) and BHA17 (lecture notes on the author's page) are cited from open copies with no journal reference recorded (`TauCetiRoadmap/DiamondsAndVStacksPartII/README.md`, References). This pull request does not change them.
- GLE and AGLR are cited in the References as arXiv preprints only; Crossref records them as Mathematische Annalen 391 (2024) and Annals of Mathematics 204 (2026). Whether the entries should carry the journal references is yours to decide.

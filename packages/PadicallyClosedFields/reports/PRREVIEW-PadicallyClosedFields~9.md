# Review of PadicallyClosedFields (pull request #7245 at 1b27fb0)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental review of the unchanged folder. The description now identifies all three README edits and the editorial fingerprint record, resolving the previous omission. Two carried small corrections and one format note remain, none blocking. Source verification and coordination with the overlapping pull request remain for human reviewers.

## C01 — Specify the valuation meant by “Eisenstein polynomial for `L`”

Carried from the previous C02, in untouched text. In `TauCetiRoadmap/PadicallyClosedFields/README.md`, §1.3, line 187, “Eisenstein polynomial for `L` with coefficients in `K`” leaves the valuation ambiguous. For `K = ℚ₃`, `L = ℚ₃(√3)`, the polynomial `X² − 3` is Eisenstein over `K`; with normalized valuation on `L`, its constant coefficient has value `2`, not `1`. Write “an Eisenstein polynomial over `K`, for the valuation of `K`”.

## C02 — The second Check of §1.5 shows inapplicability, not necessity

Carried from the previous C03, in untouched text. In `TauCetiRoadmap/PadicallyClosedFields/README.md`, lines 223–224, the pair offered after “The hypothesis on the p-rank is needed” does not disprove the equivalence without that hypothesis. For `p = 3`, `u = 2`, the fields `ℚ₃(√3)` and `ℚ₃(√6)` are not isomorphic over `ℚ₃`, and their intersections of squares with `ℚ₃` differ: `3` belongs to the first only. Both sides of the claimed equivalence are false. The smallest repair is to introduce the example as outside the corollary's hypotheses, without claiming it demonstrates necessity.

## N01 — Say that `L'` is p-adically closed

Carried from the previous N01. In `TauCetiRoadmap/PadicallyClosedFields/README.md`, Layer 2, line 251, replace “uses the p-adic closure of `L'`” with “uses that `L'` is p-adically closed”; the target already assumes this property of `L'`.

## Previous findings

The previous review of `1b27fb0` had no P1 or P2 findings. Its remarks are accounted for as follows:

- C01 — repaired: the description now names the overview, Downstream consumer entry, Scope boundary line, and the record of 23 editorial fingerprint changes.
- C02 — not repaired: §1.3, line 187, still says “Eisenstein polynomial for `L` with coefficients in `K`”; carried as C01.
- C03 — not repaired: §1.5, line 223, still introduces the quadratic extensions with “The hypothesis on the p-rank is needed”; carried as C02.
- N01 — not repaired: Layer 2, line 251, still says “uses the p-adic closure of `L'`”; carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: three editorial README edits and 23 fingerprint changes | Base-to-head diff and record | Described: 3 prose locations, 23 editorial transitions. Actual: 3 hunks, 23 editorial transitions; 0 changed headings or Lean declarations. | Agreement | Previous C01 repaired |
| Layer 7, cited by the description's easy direction | `p = 3`, `K = F = ℚ₃` | `d = 1`, `[F:ℚ₃] = 1`; `K ≡ ℚ₃` by identity, `G_K ≅ G_F` by identity. | Both conclusions hold | None |
| §1.3 Eisenstein wording | `X² − 3`, `K = ℚ₃`, `L = ℚ₃(√3)` | `v_K(3) = 1`; `v_L(√3) = 1`, `v_L(3) = 2`. Eisenstein over `K`: yes; over `L`: no. | Valuation must be specified | C01 |
| §1.5 second Check | `L = ℚ₃(√3)`, `L' = ℚ₃(√6)` | `3 ∈ L²`, `3 ∉ L'²`; `2 mod 3` is nonsquare. Equal power intersections: false; `K`-isomorphism: false. | No counterexample to the equivalence | C02 |

The other rows for untouched statements stand as in the previous review, of `1b27fb0`.

- Incremental diff: 0 changed lines; base-to-head diff: 12 insertions and 8 deletions, all in three prose locations; all 8 layers retained.
- Source locators newly checked: 0; the seeded sections 0.1–0.3, 1.1–1.5 and 3.1–3.4 are unchanged, with the previous source limitations retained.
- Library declarations newly opened: 0; no declaration or binder changed, so the previous signature review stands.
- Consumer citations checked: `TauCetiRoadmap/GaloisCharacterizationOfPadicallyClosedFields/README.md`, lines 719–726, 769–770, 804 and 856–861, agree on §§1.1, 3.3 and Layer 7; lines 843–846 exclude the finite-extension converse.
- Dependency check: `depcheck: 61 roadmaps, 217 edges, 0 problem(s)`; section check: `sections: 0 finding(s) against 328cbd6e9868 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; independent Lean elaboration: exit 0, thirteen `sorry` warnings, no errors.
- Outside-change check: no changes beyond the two declared roadmap folders and the named fingerprint record; the working tree remains clean.
- Title and description: the title names the new consumer roadmap; the description accurately identifies this folder as an editorial revision, the restricted converse, and the rebase order with #7234.

Overlap check: read the scope of AxKochenErshov, SaturationAndQuantifierElimination and DefectOfValuedFields on main, and GaloisCharacterizationOfPadicallyClosedFields at this head. The existing ownership division stands: valued-field language and AKE belong to AxKochenErshov; model-theoretic tools to SaturationAndQuantifierElimination; general defect theory to DefectOfValuedFields; p-valued specializations to PadicallyClosedFields; the converse for `ℚ_p` to GaloisCharacterizationOfPadicallyClosedFields. No object is added by this incremental change.

Source independence: changed passages only; 0 roadmap passages compared with 0 sources because the folder is unchanged. Largest share remains Prestel–Roquette, about 66 of about 72 locators. No layer was added, removed or reordered, so arrangement was not compared again; the previous inability to read its text and contents remains.

Research link: Layers 1–5 are Prestel–Roquette 1984 and Macintyre 1976; Layer 6 is Jarden–Roquette 1980 and Kochen 1969; Layer 7 is the direction that Efrat 1995 and Koenigsmann 1995 reverse and that the Efrat–Koenigsmann Main Theorem (Gitin–Koenigsmann–Stock 2026) uses as its easy half. Rests on the README's references and the consumer's README, not on a source read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Prestel–Roquette, *Formally p-adic fields*, Lecture Notes in Mathematics 1050, Springer 1984 (venue as the earlier review verified by its DOI record); Macintyre, J. Symbolic Logic 41 (1976), as the README gives it, not verified.

## Not verifiable

- Prestel–Roquette, *Formally p-adic fields*: sampled locators remain unverified; the previous review reports only a paywalled publisher copy and no locally held text. No source-dependent passage changed.
- Efrat 1995, Jarden–Ritter 1979, Macintyre 1976, Jarden–Roquette 1980 and Kochen 1969 remain unread, as in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: Prestel–Roquette carries about 66 of about 72 locators and could not be read; wording, locators and arrangement were not compared with it, in this review or the earlier ones.
- Merge order: #7234 and #7245 (same author) both edit the overview and Downstream consumers of `TauCetiRoadmap/PadicallyClosedFields/README.md` and their heads conflict; the description says the second to merge is rebased and then drops "planned" for the roadmap the first adds.

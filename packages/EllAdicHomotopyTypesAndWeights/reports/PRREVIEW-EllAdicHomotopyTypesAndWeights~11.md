# Review of EllAdicHomotopyTypesAndWeights (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `efa4dca`. The statement of §8.4 now names AnabelianGeometryAndNonabelianChabauty §2.14 as the supplier of the unipotent group of a normal variety, which repairs the previous small correction and agrees with §2.14 as it stands at this head; the other changed line follows a file move in Tau Ceti. No finding. There is one small correction (the supplier contract with Tau Ceti names commits and line numbers that are no longer the pinned ones; the same text is on `main`) and one format note carried over; neither blocks, and nothing is left for a human to decide.

## C01 — The supplier contract with the libraries names pins and line numbers that are not those of the lake manifest at this head

A reader who opens the cited places at the pins finds other declarations there. The contract says "Use the pins of the repository's lake manifest: Mathlib `1b1ccf4…`" (line 987) and "At pin `2fd255d…`" (lines 997 and 1001); the manifest at this head pins Mathlib `9a422c5…` and Tau Ceti `f98bd9c…`. The line changed since the last review now gives the right file for the cup product, `TauCeti/AlgebraicTopology/Cohomology/Cup/Basic.lean`, but keeps ":203" (line 999); at the pin `TopCat.singularCup` is declared on line 263 of that file. The other line numbers of the two paragraphs have drifted the same way: `TauCeti.IsDGAlgebra` is on line 155 of `Defs.lean` (text: 206), `TauCeti.IsDGAlgebra.Cohomology` on 172 (175), `TauCeti.algEquivCohomologyOfZero` on 247 (250), `TopCat.singularCochainComplex` on 114 and `TopCat.singularCohomology` on 150 of `Cohomology/Basic.lean` (94 and 129), `TauCeti.Hodge.MixedHodgeStructure` on 70 (72). Every declaration and file named does exist at the pins, so no stated fact about the library is false.

The smallest repair is to drop the commit hashes and the line numbers and keep each declaration's name and file, which do not drift. The text is the same on `main`, so this may equally be done in a separate change.

## N01 — Untouched text: the README cites sources by line numbers of a private text extraction

Over a hundred locators, for example "(weil-II line 3956)" and "(poids line 164)" in the statement of §8.4 (line 866), name a place a reader of the published paper cannot find. Each stands beside the source's own section and page number, so deleting the parentheticals is enough. This belongs in a separate pull request.

## Previous findings

- The previous report (accepted at `efa4dca`) had no finding.
- Its C01 — repaired: "the unipotent Tannakian fundamental group supplied by AnabelianGeometryAndNonabelianChabauty §2.14, which extends the étale category of §§2.2–2.3 to normal varieties" (line 866). The repair introduced no new problem.
- Its N01 — not repaired; carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §8.4 statement, line 866: the group is that of Anabelian §2.14, extending §§2.2–2.3 | §2.14 hypotheses and clauses (a)–(d) at this head | k alg. closed, ℓ invertible, X connected normal separated finite type; (a) uses "unipotent length" of §2.2, (d) towers "as in §2.3" | Agrees; C01 of the last review repaired |
| §8.4 comparison with §2.14 as supplier | 𝔾_m; 𝔸¹ over 𝔽̄_p; elliptic curve; ℙ² | 𝔾_m: M⁽¹⁾=Λ(a), u dim 1 = Lie 𝔾_a. 𝔸¹: H¹=0, u=0=Lie(1), π₁ ≠ 1. E: u abelian dim 2, H²(u) dim 1 = dim H²_ét. ℙ²: 0↪ℚ_ℓ(−1) | Consistent |
| §8.4 Needs (line 870), §8.5 Needs (883), Layer 8 Dependencies (898), contract (1093) against the statement | Sections named | All four name §§2.1–2.3 and 2.14; the statement now names §2.14 too; headings 2.1, 2.2, 2.3, 2.14 exist | Self-consistent |
| Tau Ceti contract, line 999: `TopCat.singularCup` in `Cup/Basic.lean` | File and declaration at the pin `f98bd9c` | File exists; `def singularCup` at line 263 (text: 203); a different `singularCup` at `Cup/Relative.lean` line 203 | File right, line number stale: C01 |
| Tau Ceti contract, pins named (lines 987, 997, 1001) | The lake manifest at this head | Text: Mathlib `1b1ccf4`, Tau Ceti `2fd255d`; manifest: `9a422c5`, `f98bd9c` | C01 |
| Description against this folder | Table of new sections; dependency paragraph | §2.14 row present; §2.14's dependence on CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 stated | No remark |

The rows of the previous review for untouched statements stand as in that review, of `efa4dca`.

- Sources: no source locator lies in the changed wording (the locators of line 866 are unchanged and were checked at the last review: weil-II line 3956, poids line 164). The seeded targets other than §8.4 lie outside the changed passages.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 8 — `TopCat.singularCup`, `TopCat.singularCochainComplex`, `TopCat.singularCohomology`, `TauCeti.IsDGAlgebra`, `TauCeti.DGAlgHom`, `TauCeti.IsDGAlgebra.Cohomology`, `TauCeti.algEquivCohomologyOfZero`, `TauCeti.Hodge.MixedHodgeStructure`; all exist in the files named.
- Cross-roadmap citations resolved: AnabelianGeometryAndNonabelianChabauty §§2.1, 2.2, 2.3, 2.14 at this head; §2.14 is unchanged since `efa4dca` and names this roadmap only as a consumer.
- Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line. Anabelian is at position 188 of the merge order, this roadmap at 319.
- Automatic checks: all passed on this head, including the targeted build.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EllAdicHomotopyTypesAndWeights/Suggested.lean` exited 0 with no output. The file states no declaration and is unchanged, so there was no `#check @` comparison or one-tactic probe to run.
- Record: against the merge base no layer, heading or item is removed or retitled, and no id is dropped; the open pull requests that conflict with this one do so in other folders.

Overlap check: read RationalHomotopyModels, EtaleHomotopyTypes, CompletedCohomologyPartII; nothing shared with the changed text. The unipotent étale category of normal varieties is owned by AnabelianGeometryAndNonabelianChabauty §2.14 and cited here.

Source independence: changed passages only; 2 changed passages compared with 2 sources (weil-II (5.3.8), poids §10), none shared: the changed text is supplier bookkeeping. Largest share weil-II, as at the last review. No layer was added, removed or reordered, so the contents were not compared.

Research link: §§8.4–8.5 are Morgan's presentation theorem for the fundamental group (Morgan 1978, Theorem 9.4) in Deligne's ℓ-adic form for normal varieties (Deligne, Weil II 1980, (5.3.8); Poids 1975, §10). Rests on the README's summary and on weil-II and poids as read.

## Not verifiable

- `sga5` and `miller` are settled as uncertified; neither is cited in the changed passages.

## Source issues

- none

## For the human reviewers

- none

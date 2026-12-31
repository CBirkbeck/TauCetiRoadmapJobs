# Review of TropicalAndBerkovichArithmetic (pull request #9165 at 9d8259e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 91 lines changed since `00fcf61`. All of them lie in the generated `PROGRESS.md` and `STATUS.md`, brought in by a merge of main; `README.md` and `Suggested.lean` are byte-identical to the head the previous review read, and so is the supplier section §0.33 cites. The libraries' pins moved with the merge, so the two library declarations §0.33 names were opened again at the new pins, and the file was elaborated again. No finding; one small correction on text the pull request does not touch and one format note, neither blocking; nothing is left for a human to decide.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by …”) meets the published, personal and fit tests for the added §0.33: submultiplicativity, (a) and (b) are openai/math `Analysis/Nonarchimedean/Tensor/Seminorm.lean` and `Tensor/Pushout.lean` at 25d68c0; (c) over a field base is `AR/BranchDistance.lean`, for ultrametric Banach rings Kedlaya–Liu Lemma 2.3.13. Field: mathematics; no cited author matches CBirkbeck.

## C01 — Untouched text: `TauCetiRoadmap/TropicalAndBerkovichArithmetic/README.md`, `## Exact supplier contracts` (line 2475), and `Suggested.lean`: the libraries are described as they were at earlier pins

The opening sentence of `## Exact supplier contracts` names Mathlib `1b1ccf4b…` and Tau Ceti `2fd255d9…`; `lake-manifest.json` now pins Mathlib `3b556f81…` and Tau Ceti `cfcbe3fb…`. At that Tau Ceti pin `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.lean` declares `TauCeti.Spectrum` with its compactness, Hausdorff, pullback and completion statements, so §§0.1, 0.3 and 0.7–0.9 are realised there, `Suggested.lean`'s `completion_comparison`, `compactSpace` and `nonempty` restate pinned results, and its docstring's “from AdicSpacesPartIII” is out of date. This is for a separate pull request, and a repair of this review leaves it alone: update the pin line, name the declarations on `*In Tau Ceti:*` lines of those sections (keeping their statements), and drop the restatements from `Suggested.lean`.

## N01 — In §0.33 the same letters name maps and elements

`a : B → X` and `b : C → X` in (a) share their letters with the elements `b_i` and `b ⊗ c`, and the coprojection `i` is also the summation index, so `|Σ_i a(b_i)b(c_i)|` in the route takes a second reading. Other letters for the two maps (say `φ`, `ψ`) and for the index would remove this.

## Previous findings

- The previous review (at `00fcf61`) had no finding.
- Its C01 (pins and realised sections) — not repaired; text the pull request does not touch, written again as C01 with the pins of this head.
- Its N01 (letters in §0.33) — not repaired; written again as N01.

## Verified sound

| Statement (the statement the changed text cites, at the new pins) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §0.33 opening: product seminorm submultiplicative on `B ⊗_A C`, `|1⊗1|≤1` | A=ℤ, B=ℚ_p, C=ℚ_q, p≠q | `1⊗1=p^k⊗p^-k`; cost `|p^k|_p·|p^-k|_q = p^-k·1 → 0`, so `P(1⊗1)=0 ≤ 1`; `P(xy)=0 ≤ P(x)P(y)` | Holds; — |
| Mathlib `isUltrametricDist_iff_forall_norm_natCast_le_one`, as §0.33 and line 2506 use it | ℚ usual; ℚ_p | Pin `3b556f81`: `[NormedDivisionRing R] : IsUltrametricDist R ↔ ∀ n : ℕ, ‖(n : R)‖ ≤ 1`. ℚ: `‖2‖=2`, `‖1+1‖=2>max(1,1)`, both false; ℚ_p: both true | Line agrees with the declaration at the new pin; — |
| Tau Ceti `TauCeti.Huber.BanachModule.productSeminorm`, line 2516 | A=V=W=ℤ usual | Pin `cfcbe3fb`: `AddGroupSeminorm (V ⊗[A] W)`, with `productSeminorm_add_le_max`; on ℤ: `n=1·n`, value ≤ `|n|`, ultrametric gives `|n|_π ≤ 1` vs ℓ¹ value `|n|` | Line agrees; — |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `00fcf61`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.33 | AdicSpacesPartII §R0.5 | yes, on main and at this head (heading `### R0.5 completed tensor products of Banach modules`) | yes: the product seminorm `inf max_i` on tensor products over a complete Tate base; the general commutative base comes from Tau Ceti `productSeminorm`, cited beside it and listed in the contracts | section and citation unchanged since `00fcf61`; `AdicSpacesPartII/README.md` unchanged since then |

- Changed passages: `PROGRESS.md` (9 lines added) and `STATUS.md` (82 lines), both as main has them after the merge; no line of `README.md` or `Suggested.lean` changed since `00fcf61`.
- Library at the pins (Mathlib `3b556f81`, Tau Ceti `cfcbe3fb`, both moved by the merge): `isUltrametricDist_iff_forall_norm_natCast_le_one` in `Mathlib/Analysis/Normed/Field/Ultra.lean`; `TauCeti.Huber.BanachModule.productSeminorm` in `TauCeti/RingTheory/Huber/BanachModule/ProductSeminorm.lean`; `TauCeti.Spectrum` in `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.lean`. All three opened; paths as the README gives them.
- Cross-roadmap citations resolved: 1 (AdicSpacesPartII §R0.5).
- Record: merge base to head, 65 insertions and 1 deletion in `README.md` alone; no heading removed or retitled; one heading added (§0.33). No unit changes fingerprint. No change outside the pull request's own six folders (the diff against main outside them is empty).
- Checks: the worker's checks all passed. Run here: dependency check `depcheck: 160 roadmaps, 1130 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line; section check `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` of `Suggested.lean` at the new pins gives six `sorry` warnings and nothing else.
- Pull request text: title and description read against this head. For this folder they state a new §0.33 at the end of a layer, the sentence on §R0.5 ending the AdicSpacesPartII entry and one new entry each for the Tau Ceti and Mathlib declarations, and that nothing else in the folder changes; all agree with the diff against the base (the generated status files are main's). Seeded sample: none of the 15 sampled targets lies in or is affected by the changed lines.
- Filed text: none found.

Overlap check: read ArakelovGeometryAndAbelianHeightsPartII, AdicSpacesPartV, ArithmeticDynamics and NormalizedLinksAndModelFunctions, as in the previous review, and by object AdicSpacesPartII; nothing shared: the change adds no object, and AdicSpacesPartII §R0.5 remains the owner of the product seminorm on Banach modules, cited and not restated. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; the change adds no prose of the roadmap (two generated files, as on main), so 0 passages were compared; no layer was added, removed or reordered, so the contents were not compared.

Research link: §0.33 is the ultrametric counterpart of §0.16 (Scholze, Berkovich Motives, 2025, Propositions 2.4 and 3.2). Kedlaya–Liu (2015), Definition 2.1.10 and Lemma 2.3.13, give the product-seminorm tensor product and the surjectivity of its spectrum, and ResolutionInPositiveCharacteristicPartVI 3.2 uses §0.33 for continuity of branch distances. Rests on the README and kedlaya-liu §§2.1–2.3.

## Filed text

Filed text: none found.

## Not verifiable

- The published venue of kedlaya-liu and the openai/math files named on the Scope line were not reopened in this round; the line is carried from the previous review, the change adding no section, target or source.

## Source issues

- none

## For the human reviewers

- none

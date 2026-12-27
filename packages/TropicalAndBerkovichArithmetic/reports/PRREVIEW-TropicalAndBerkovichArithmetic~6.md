# Review of TropicalAndBerkovichArithmetic (pull request #9165 at 00fcf61)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `3bb30fc`, and of the pull request's title and description. The change adds to `## Exact supplier contracts` the three inputs of §0.33 that the previous review asked for (AdicSpacesPartII §R0.5, Tau Ceti's product seminorm, the Mathlib ultrametricity criterion); each new line was checked against the supplier section and the declarations at the pins and is true, and the description's account of this folder agrees with the head. No finding; one small correction on text the pull request does not touch and one format note, neither blocking; nothing is left for a human to decide.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by …”) meets the published, personal and fit tests for the added §0.33: submultiplicativity, (a) and (b) are openai/math `Analysis/Nonarchimedean/Tensor/Seminorm.lean` and `Tensor/Pushout.lean` at 25d68c0; (c) over a field base is `AR/BranchDistance.lean`, for ultrametric Banach rings Kedlaya–Liu Lemma 2.3.13. Field: mathematics; no cited author matches CBirkbeck.

## C01 — Untouched text: `TauCetiRoadmap/TropicalAndBerkovichArithmetic/README.md`, `## Exact supplier contracts` (line 2475), and `Suggested.lean`: the libraries are described as they were before the current pins

The opening sentence of `## Exact supplier contracts` names Mathlib `1b1ccf4b…` and Tau Ceti `2fd255d9…`; `lake-manifest.json` pins Mathlib `9a422c5b…` and Tau Ceti `f98bd9c3…`. At that Tau Ceti pin `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.lean` declares `TauCeti.Spectrum` with its compactness, Hausdorff, pullback and completion statements, so §§0.1, 0.3 and 0.7–0.9 are realised there, `Suggested.lean`'s `completion_comparison`, `compactSpace` and `nonempty` restate pinned results, and its docstring's “from AdicSpacesPartIII” is out of date. This is for a separate pull request, and a repair of this review leaves it alone: update the pin line, name the declarations on `*In Tau Ceti:*` lines of those sections (keeping their statements), and drop the restatements from `Suggested.lean`.

## N01 — In §0.33 the same letters name maps and elements

`a : B → X` and `b : C → X` in (a) share their letters with the elements `b_i` and `b ⊗ c`, and the coprojection `i` is also the summation index, so `|Σ_i a(b_i)b(c_i)|` in the route takes a second reading. Other letters for the two maps (say `φ`, `ψ`) and for the index would remove this.

## Previous findings

- The previous review (at `3bb30fc`) had no finding. Its small correction C01 (contracts omit §0.33's inputs) — repaired: lines 2506, 2516 and 2536 now name the Mathlib lemma, `TauCeti.Huber.BanachModule.productSeminorm` and AdicSpacesPartII §R0.5; no new problem.
- Its C02 (pins and realised sections) — not repaired; text the pull request does not touch, written again as C01.
- Its N01 (letters in §0.33) — not repaired; written again as N01.

## Verified sound

| Statement (changed line, or the statement it cites) | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| New Mathlib entry: a normed division ring is ultrametric iff every natural has norm ≤ 1 | ℚ usual; ℚ_p | ℚ: `‖2‖=2>1` and `‖1+1‖=2>max(1,1)`, both sides false. ℚ_p: `‖n‖_p≤1`, ultrametric, both true. Pin: `[NormedDivisionRing R]`, iff over `n : ℕ` | Line agrees with the declaration; — |
| New Tau Ceti entry: `productSeminorm` on `V ⊗[A] W`, `A` a commutative ring, `V`, `W` seminormed additive groups and `A`-modules | A=V=W=ℤ usual | Pin binders: `[CommRing A] [SeminormedAddCommGroup V] [Module A V]` (same for W), value `sInf` of `max_i ‖v_i‖·‖w_i‖`; on ℤ: `|n|_π=1` for n≠0, vs ℓ¹ value `|n|` | Line agrees; “ultrametric” holds (`productSeminorm_add_le_max`); — |
| New sentence on AdicSpacesPartII §R0.5 | §R0.5 against §0.33's opening | §R0.5: `A` a complete Tate ring, seminorm `inf max_i |v_i|·|w_i|` on `V ⊗_A W`. §0.33: same formula, `A`, `B`, `C` commutative seminormed rings, no completeness asked | Sentence true on both halves; — |
| §0.33 opening (cited by the three lines): product seminorm submultiplicative, `|1⊗1|≤1` | A=ℤ, B=ℚ_p, C=ℚ_q, p≠q | `1⊗1=p^k⊗p^-k`, cost `p^-k·1→0`, so `P=0`; `0≤1` | Holds; — |

The rows of the previous review for the untouched statements of §0.33 stand as in the previous review, of `3bb30fc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.33 | AdicSpacesPartII §R0.5 | yes, on main and at this head (heading `### R0.5 completed tensor products of Banach modules`) | yes: the product seminorm `inf max_i` on tensor products over a complete Tate base; the general commutative base comes from Tau Ceti `productSeminorm`, cited beside it and now listed in the contracts | the `*Needs:*` line itself is unchanged |

- Changed passages: 3 list lines of `## Exact supplier contracts` (2 added, 1 extended at its end); each names only what §0.33's `*Needs:*` line cites; none carries a statement of this roadmap, a proof, an instruction, a gap or hidden characters.
- Library at the pins (Mathlib `9a422c5b`, Tau Ceti `f98bd9c3`): `isUltrametricDist_iff_forall_norm_natCast_le_one` in `Mathlib/Analysis/Normed/Field/Ultra.lean`; `TauCeti.Huber.BanachModule.productSeminorm` in `TauCeti/RingTheory/Huber/BanachModule/ProductSeminorm.lean`. Both opened; both paths as the README gives them.
- Cross-roadmap citations resolved: 1 (AdicSpacesPartII §R0.5, lines 2465–2494 of its README at this head; this pull request's addition to that folder is 50 inserted lines and changes no line of §R0.5).
- Record: merge base to head, 65 insertions and 1 deletion (the extended contract line, its old text kept as a prefix); no heading removed or retitled; one heading added (§0.33). No unit changes fingerprint. No change outside the pull request's own six folders.
- Checks: the worker's checks all passed. Run here: dependency check `depcheck: 165 roadmaps, 951 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line; section check `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` of `Suggested.lean` gives six `sorry` warnings and nothing else; the file is unchanged since `3bb30fc`.
- Pull request text: title and description read against the head. For this folder they state a new §0.33 at the end of a layer, the sentence on §R0.5 ending the AdicSpacesPartII entry and one new entry each for the Tau Ceti and Mathlib declarations, and that nothing else in the folder changes; all three agree with the diff against the base, and the diff outside the six named folders is empty as stated. Seeded sample: none of the 15 sampled targets lies in or is affected by the changed lines.
- Filed text: none found.

Overlap check: read ArakelovGeometryAndAbelianHeightsPartII, AdicSpacesPartV, ArithmeticDynamics (main) and NormalizedLinksAndModelFunctions (open), as in the previous review, and by object AdicSpacesPartII; nothing shared: the change adds no object, and AdicSpacesPartII §R0.5 remains the owner of the product seminorm on Banach modules, cited and not restated. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 3 passages (the three contract lines) compared with 2 texts, the module docstring of `ProductSeminorm.lean` and AdicSpacesPartII §R0.5; nothing shared beyond the defining formula and declaration names. No layer was added, removed or reordered, so the contents were not compared.

Research link: §0.33 is the ultrametric counterpart of §0.16 (Scholze, Berkovich Motives, 2025, Propositions 2.4 and 3.2). Kedlaya–Liu (2015), Definition 2.1.10 and Lemma 2.3.13, give the product-seminorm tensor product and the surjectivity of its spectrum, and ResolutionInPositiveCharacteristicPartVI 3.2 uses §0.33 for continuity of branch distances. Rests on the README and kedlaya-liu §§2.1–2.3.

## Filed text

Filed text: none found.

## Not verifiable

- The published venue of kedlaya-liu and the openai/math files named on the Scope line were not reopened in this round; the line is carried from the previous review, the change adding no section, target or source.

## Source issues

- none

## For the human reviewers

- none

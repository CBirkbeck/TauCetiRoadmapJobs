# Review of ArakelovGeometryAndAbelianHeightsPartII (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed since `7633b39`, with the pull request's title and description read against this head. The change is a merge of `main`: it brings the two generated files `STATUS.md` and `PROGRESS.md` into the folder, identical to those on `main`; `README.md` and `Suggested.lean` are unchanged, and the description now states §0.3a and the new supplier, which repairs the previous small correction. There is no finding. One small correction (four supplier contracts inherited from `main` are still worded as requests, two of them for statements the suppliers now make) and one format note carried from the previous review; neither blocks. Nothing is left for a human to decide.

## C01 — Four supplier contracts inherited from `main` still say what the supplier "must provide", and two of them are now supplied

Under `## Exact supplier contracts` the README has four paragraphs of the form "What X must provide" (lines 2127, 2143, 2161 and 2167), all already on `main` and untouched by this pull request. A reader cannot tell from them which statements exist. Two do: JacobianChallenge §E.1 states the theorem of the cube for proper geometrically integral `U`, `V` with rational points and a connected `W`, which covers the complete-varieties form asked for at line 2161 (and its consumer list names §10.9a of this roadmap); StableReductionPartII has §§4.8, 5.1, 5.2, 5.9, 5.19, 5.21, 6.21 and 6.22, the sections line 2167 itself lists as consumed. For these two the smallest change is to write the paragraph as a "Consume …" contract like its neighbours.

The other two are not stated by their suppliers: SchemeAndStackFoundations has no section with Seidenberg's theorem on geometrically normal hyperplane sections (line 2127 names §4.13 as its home), and ComplexComparisonPartII names no Bedford–Taylor product for locally bounded plurisubharmonic potentials on singular projective varieties (line 2143). The repair is the same as for a new request: state each in its supplier in a pull request, as a new section at the end of the layer named (SchemeAndStackFoundations Layer 4; ComplexComparisonPartII beside §C5.4), and cite it; or state it in this roadmap if it is special to it.

## N01 — In the remark on the hypothesis in §0.3a (line 124), "flat over an open subscheme of Spec ℤ" says less than is true

The closure in X of an integral curve of X_ℚ is integral and dominates Spec ℤ, hence is flat over all of Spec ℤ, and every prime gives a special fibre of the same degree. "Flat over Spec ℤ" would do.

## Previous findings

The previous review, of `7633b39`, had no finding (no R-numbered point). Its small correction and format note:

- C01 — repaired: the description now reads "ArakelovGeometryAndAbelianHeightsPartII gains §0.3a, Moriwaki's inequality `vol^(L̄) ≥ L̄^d` … with AlgebraicModuliForArithmeticGeometryPartII §1.7 (ii) and §3.8 (i) … as a new supplier; it loses or renumbers no section".
- N01 — not repaired: "flat over an open subscheme of Spec ℤ" stands at line 124; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.1 Check "(Spec ℤ/ℤ)^an is M(ℤ)", cited by the two new files | n ↦ \|n\|^t at t = 1/2, 1, 2; n ↦ c^(v_p(n)) at c = 0, 1/4, 1 with p = 2 | \|1+1\|^(1/2) = √2 ≤ 2; t = 2 gives 4 > 2, excluded; c = 0 has kernel (2); c = 1 and t = 0 both give the trivial point; c = 1/4 is \|·\|_2² | agrees with README line 365 and the Check of §2.4 (line 422) | none |
| The new files' claim that the library describes M(ℤ) | `TauCeti.Spectrum.Int.exists_eq_archimedean_or_exists_eq_padic`, `archimedean`, `padic`, `archimedean_eq_padic_iff`, `padic_eq_padic_iff`, `instPathConnectedSpace`, `padic_apply_eq_padicNorm_rpow`; `MulRingSeminorm.rpow` | all present at the pin in `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/Int.lean` and `TauCeti/Analysis/Normed/Unbundled/MulRingSeminorm/Rpow.lean`; branches parametrised by t, c ∈ [0, 1] | match | none |
| §0.3a against the description's new sentence | README lines 124–132, 2133 | fibre-nef case cited to Corollary 6.4, d = 2 on X_ℚ alone to Corollary 6.3; suppliers §1.7 (ii), §3.8 (i) | description and head agree | none |
| JacobianChallenge §E.1 against the contract at line 2161 | U = V = W = ℙ¹ with rational points; W connected, not proper | complete geometrically irreducible varieties with rational points are proper geometrically integral (reduced) and connected: the contract is the special case | supplied; C01 | C01 |

The rows for untouched statements stand as in the previous review, of `7633b39`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| `STATUS.md`, frontier (§2.1) | TropicalAndBerkovichArithmetic §§0.1, 0.12, 0.15, 0.22, 0.23 | yes, all five headings at the head | yes: spectra, Banach rings, completed residue fields, analytification, hybrid spaces | the same list as the *Needs:* line of §2.1 |
| `STATUS.md`, frontier (§0.1) | ArakelovGeometryAndAbelianHeights §§1.1–1.15 | yes | yes | the Dependencies line of Layer 0 |
| `STATUS.md`, frontier (§0.1) | HeightsRationalPointsAndObstructions §§5.17a–5.17f | yes, six headings | yes | the Dependencies line of Layer 0 |
| §0.3a (unchanged, cited by the description) | AlgebraicModuliForArithmeticGeometryPartII §1.7 (ii), §3.8 (i) | yes, at the head | yes, as in the previous review | none |

- The change: `git diff 7633b39 a918dfc` on the folder is `PROGRESS.md` (12 lines) and `STATUS.md` (34 lines), both new and both identical to `main`; against `main` the folder differs only in `README.md` (19 insertions, 1 deletion, as before).
- Seeded sample: none of its fifteen targets lies in the changed text (the README is unchanged); §2.1, which the new files cite, was recomputed as above. No source locator is new, so none was re-read.
- Library declarations opened at the pin: 8 (table row 2).
- Cross-roadmap citations resolved: 4 rows above, 13 sections; HeightsForLogSingularMetrics 4.3a still cites §0.3a (its line 103).
- Record: no layer or item removed; 14 layers at the merge base and at the head.
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (exit 0); the file is unchanged and declares nothing by name.
- Automatic checks: all passed; the four inherited supplier contracts they list are C01. Changes outside the folder: none outside the pull request's own roadmap folders. The other open pull request that changes this folder (the marking of the core roadmaps) merges cleanly with this one, and the description gives the order.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeights, HeightsRationalPointsAndObstructions (on `main` and in the open revisions listed); nothing shared: the change adds no object.

Source independence: changed passages only; the diff adds no roadmap prose (two generated files, 0 passages to compare with 0 sources), none shared; largest share yuan-2026, 85 keyed citations (next yuan-zhang-2025, 56); contents not compared, the diff adds no layer.

Research link: Layers 10–13 prove Yuan's bigness of the admissible canonical bundle and its comparison with the Faltings height (yuan-2026), on the adelic line bundles of Yuan–Zhang (yuan-zhang-2025); §0.3a is Moriwaki's bigness criterion (moriwaki-2009, Corollary 6.4). Rests on the README summary and moriwaki-2009 §6.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

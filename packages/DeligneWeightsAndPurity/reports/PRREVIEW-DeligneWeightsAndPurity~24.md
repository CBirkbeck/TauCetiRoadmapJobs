# Review of DeligneWeightsAndPurity (pull request #9893 at 0c284aa)
**Verdict:** accepted

**Summary.** Accepted: both previous dependency-list corrections are repaired, and the repairs introduce no mathematical or supplier defect. The title and description accurately describe this folder's addition and dependency updates. There are no findings, small corrections, format notes or outstanding questions for human reviewers.

## Previous findings

The previous review had no blocking findings and two small corrections.

- C01 — repaired: `TauCetiRoadmap/DeligneWeightsAndPurity/README.md`, line 1003, now names §4.3 and InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 as inputs to §4.8 in the layer dependency summary.
- C02 — repaired: `TauCetiRoadmap/DeligneWeightsAndPurity/README.md`, line 995, now explicitly cites §0.16 and EtaleCohomologyFoundations §F.4.5 for the pairing argument and rational realization.

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §0.16(i), newly explicit input to §4.8 | Dot pairing on ℚ²; F = diag(1/2,1/3), F′ = diag(1/3,1/2), c = 1/6 | FᵀF′ = diag(1/6,1/6) = cI; tr(F) = 5/6 = c·tr((F′)⁻¹) | pass | input cited |
| EtaleCohomologyFoundations §F.4.5, newly explicit rational realization | ℙ¹ over 𝔽₃, ℓ = 5, degree two | Integral cohomology ℤ₅(−1); tensoring gives ℚ₅(−1); geometric scalar and trace remain 3 = 3 | pass | input cited |
| §4.3, purity input cited by the changed lists | ℙ² over 𝔽₃, degree two | Geometric eigenvalue 3; modulus 3 = 3^(2/2) | pass | none |
| §4.8, trace input in the layer summary | ℙ² over 𝔽₃ | Arithmetic trace 1+1/3+1/9 = 13/9; #ℙ²(𝔽₃)/3² = 13/9 | pass | summary repaired |
| §4.8, disconnected trace compatibility | Two copies of ℙ¹ over 𝔽₃ | Arithmetic trace 2+2/3 = 8/3; point count divided by 3 is 8/3 | pass | none |

Rows for other untouched statements stand as in the previous review of `17cf8a3`.

All supplier locations below refer to their `TauCetiRoadmap/<name>/README.md` on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.8 | EtaleCohomologyFoundations §F.2.2 | yes, line 876 | yes | Separably closed field-extension invariance, preserving cup and twist maps. |
| 4.8 | EtaleCohomologyFoundations §F.4.5 | yes, line 1629 | yes | Rational realization, finite-dimensional cohomology and trace comparison; the constant sheaf has an integral model. |
| 4.8 | EtaleCohomologyFoundations §F.5 | yes, line 1922 | yes | Proper duality, including adic realization. |
| 4.8 | EtaleCohomologyFoundations §F.6 | yes, line 2004 | yes | Smooth purity and Poincaré duality, compatible with arbitrary base change. |
| 4.8 | EtaleCohomologyFoundations §F.10.2 | yes, line 1398 | yes | Absolute, geometric and arithmetic Frobenius comparisons with coefficient identifications. |
| 4.8 | EtaleCohomologyFoundations §F.10.2b | yes, line 1788 | yes | Realization of those comparisons with rational coefficients and twists. |
| 4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, line 196 | yes | Constant coefficients and r = 1 give the geometric trace formula; projectivity identifies compact and ordinary cohomology. |
| DWP.4 Dependencies, for 4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, line 196 | yes | The appended reference matches §4.8's proof and needs list. |

- Source sample: no sampled statement or source locator changed; re-opened WII Corollaire (3.3.9), printed p. 207, for the cited §4.3 purity input.
- Citations: all 7 external inputs of §4.8 and the added layer-summary citation resolved; internal §§0.16 and 4.3 supply the stated inputs. FunctionFieldLeadingTermsPartIV §3.8(a), arith, still consumes the same theorem.
- Fingerprints: all 6 editorial classifications checked against main `702c262`; §§4.3–4.7 and the layer's introduction and examples are unchanged; the appended dependency is expressly scoped to new §4.8.
- Scope of edits: 4 changed lines since `17cf8a3`; no target, source, layer or Lean declaration changed. No changes outside the three authorized roadmap folders and the fingerprint record; `core = true` remains present.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 168 roadmaps, 1157 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 10d011f5fe4c (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: original `Suggested.lean` and a copy with `#check @...` for all 10 declarations pass, with exactly 5 `sorry` warnings each. Theorem hypotheses remain present; the definition `primitivePiece` needs no finite-dimensionality binder. No signature changed.
- PR prose: the supplier-additions paragraph names §4.8 and its needs-list and layer-summary updates; no removal or renumbering is omitted. The other two folders' changes receive their own reviews.
- Filed text: none found.

Overlap check: re-read the main scopes of LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves and WeightsInEtaleCohomology. Pencils and nearby cycles belong to the first, perverse extensions to the second, arithmetic applications to the third, and general weights to DeligneWeightsAndPurity. No object is added by this repair; the previous open-head ownership audit stands. No dropped supplier id affects the changed citations.

Source independence: changed passages only; both dependency paragraphs inspected, with no source expression or reused material added. The cited §4.3 was compared with WII (1 mathematical passage, 1 source). WII retains the largest share, 147 of 222 linked source citations. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: Deligne's Weil I (1974), §§1–2, and Weil II (1980), (3.3.9), supply purity and the duality relation underlying §4.8. The consumer README uses its arithmetic form for FunctionFieldLeadingTermsPartIV §3.8's two main terms on the route to the function-field Birch–Swinnerton-Dyer formula. This rests on the sources and consumer text read here.

Scope: mainstream mathematics — §4.8 is the arithmetic-Frobenius form of Weil I (2.4)–(2.6) with §4.3 (Weil I (1.7), Weil II (3.3.9)); Weil I is Publ. Math. IHÉS 43 (1974), Weil II Publ. Math. IHÉS 52 (1980), verified from the Numdam texts; the pull request's author wrote neither.

## Filed text

Filed text: none found.

## Not verifiable

- none within the changed or affected passages.

## Source issues

- none

## For the human reviewers

- none

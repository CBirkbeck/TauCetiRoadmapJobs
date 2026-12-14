# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5277 at 5a55bde)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `3d2f4bb`: a paragraph added to the proof route of §2.6 (the integral coefficient map as the degree-one descent edge map, described by traces), its `*Needs:*` line, and one sentence of §4.7. All twelve lines are `main`'s text, brought in by the merge of `main`; against `main` the folder differs exactly as before (§§5.13–5.15 and their supplier entries). The new citations resolve and state what is used, and the description agrees with this head. No finding; one small correction and one carried format note, neither blocking. Nothing is left for a human to decide.

## C01 — The bare "§4.2" in the new paragraph of §2.6 reads as this roadmap's own §4.2

In the paragraph added to the proof route of §2.6 (line 980), "the relative Borel–Moore model of §4.2" follows "CompletedCohomologyPartII §6.3" on the line before. Everywhere else in this README a bare section sign is one of its own sections (§1.3 and §2.1 a few lines above), and its own §4.2 is the fibres of the away-from-p family, which has no chain model. The section meant is CompletedCohomologyPartII §4.2, which defines the completed chain complex and "its relative counterpart"; the `*Needs:*` line of §2.6 says so ("CompletedCohomologyPartII §§4.2 and 6.3"). Writing "the degree-one descent edge map of CompletedCohomologyPartII §6.3 on the relative Borel–Moore model of its §4.2" would remove the ambiguity.

## N01 — EP 2.16 is a definition, not a lemma

In §5.13 (the statement, line 2445, and the source line, line 2454), "the rationality Lemmas 2.14–2.17" and "2.14–2.17" include EP Definition 2.16. "Lemmas 2.14, 2.15 and 2.17, with Definition 2.16" would be exact.

## Previous findings

The previous review (of `3d2f4bb`) had no finding and no small correction. Its one remark:

- N01 — not repaired: "the rationality Lemmas 2.14–2.17" stands in §5.13, and its source line reads "EP, Lemmas 2.3, 2.5, 2.6, 2.8 with its proof, 2.9 and 2.14–2.17"; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §2.6, new route paragraph: the integral coefficient map equals the degree-one descent edge map of CompletedCohomologyPartII §6.3 on the relative model, described by traces | `W₀ = O` trivial, neat `U`; then a rank-one character χ | Edge map `E²_{0,1} = (H̃^{BM}_1)_U → H^{BM}_1(Y_U,O)` is the projection of the limit to level U; trace side: every level trivialises `O/ϖ^s`, the map is pushforward `H_1(Y_{U′}) → H_1(Y_U)`, whose limit is the same projection. For χ: untwisted at `U_s` with χ ≡ 1 mod `ϖ^s`, χ enters once, as §6.3's Check requires (not χ²) | agree | none |
| §2.6: "the integral map exists but is not claimed to be an isomorphism", beside the new edge-map description | terms of the descent spectral sequence `H_i(U, H̃^{BM}_j ⊗ W₀) ⇒ H^{BM}_{i+j}(Y_U, W₀)` in total degree 1 | `E²_{0,1}` is the source of the coefficient map; `E²_{1,0}` has `H̃^{BM}_0 = lim H_0(X,C) = 0` when every component has a cusp; the paragraph claims equality of maps only, no bijectivity | consistent with (b) being stated rationally | none |
| §2.6 `*Needs:*`: "CompletedCohomologyPartII §§4.2 and 6.3 (relative chain model and homological hyper-Tor descent)", formerly §6.3 alone | headings and text of the cited roadmap at this head | §4.2 "Completed equivariant chain complex": defines `𝒫_•(L)` "and its relative counterpart `𝒫^{BM}`"; §6.3 "Completed homological hyper-Tor descent": `O ⊗ᴸ_{O[[U]]}(𝒫(O) ⊗ W₀) ≅ C_•(Y_U, W₀)` and the spectral sequence, with `*Needs:* §4.2` | agree; §6.3 is written for `𝒫(O)`, and the README applies it to the relative complex of §4.2, which it now cites | none |
| §2.6: "KatoEulerSystems §2.3 uses this same trace description" | text of KatoEulerSystems §2.3 (Full-level zeta classes) at this head | §2.3: at each exponent s a deep level trivialises `W/p^s`; étale trace with coefficients to `Y(N)`; projection formula and reduction in s; "equivalently" the degree-one edge map from completed Borel–Moore homology on the relative chain model, then finite-level duality | agree, step for step | none |
| §4.7: "AutomorphicCongruences uses this source comparison", formerly "Kato and AutomorphicCongruences use the displayed source export" | citations of this roadmap in the two consumers at this head | AutomorphicCongruences §3.5 and its supplier list cite §4.7's `(1_Em)–(2_Em)` (three places); KatoEulerSystems names this roadmap nowhere in its README (0 occurrences) | agree: the sentence now names the one roadmap that cites §4.7 | none |
| Description: "#4355, #4396, #4628 and #5337 are on `main`, which is merged into this pull request" | the head's history and the folder's difference from `main` | the head merges `main` at `0d4c554`, which contains #5337; #5337 changed this folder by 10 insertions and 2 deletions, the same 12 lines as the change since `3d2f4bb` | agree | none |
| Description: "README files (24) and five Lean files" | files changed against the merge base | 29 files: 24 `README.md`, 5 `Suggested.lean`, in the 24 folders the pull request names as its own; none elsewhere | agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `3d2f4bb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6 | CompletedCohomologyPartII §4.2 | yes, on main and at this head | yes: the completed chain complex and its relative counterpart `𝒫^{BM}` | citation added this round |
| §2.6 | CompletedCohomologyPartII §6.3 | yes | yes: derived coinvariants of the twisted chain model and the homological descent spectral sequence, whose degree-one edge map is the map used | gloss changed this round |
| §2.6 | CompletedCohomologyPartII §§3.3, 3.7 | yes | yes ("Completed homology", with `H̃_n^{BM}` under proper pushforward; "Integral completed duality") | unchanged; headings resolved |
| §2.6 | ModularCurvesPartII §§14.1, 14.11 | yes | yes ("Geometric weight coefficient systems"; "Parabolic Poincaré pairing", perfect over `K`, integrally only with `r!` a unit, as §2.6's rational statement needs) | unchanged; headings resolved |
| §4.7 | CompletedCohomologyPartII §§3.8, 3.9 | yes | yes ("Completed modules at varying tame level"; "Tame-level Borel–Moore duality") | unchanged; headings resolved |
| §4.7 | SmoothRepresentationsOfLocalGroups §§SR.5.1–SR.5.3 | yes, at this head | yes (derivatives; integral blocks, Whittaker projectives and families; coefficient change, Ext and local blocks) | unchanged; headings resolved |

- Source locators checked against the text: 0. None of the fifteen sampled targets lies in a changed passage, and the changed passages carry no source locator; the README flags no locator as unverified.
- Library declarations opened: none; `Suggested.lean` is unchanged and states no theorem with `sorry`.
- Cross-roadmap citations resolved: 10 section ids of three roadmaps in the `*Needs:*` lines of §§2.6 and 4.7, each a heading at this head; the text of CompletedCohomologyPartII §§4.2 and 6.3, KatoEulerSystems §2.3 and the AutomorphicCongruences passages citing §4.7 was read.
- The twelve changed lines are identical to `main`'s: against the merge base the folder differs by the same 70 insertions and 5 deletions as before (§§5.13–5.15, two supplier-contract subsections, three sentences of §5.1).
- Record: 7 layers at the merge base and at the head; no layer or heading removed or retitled.
- Dependency check: `depcheck: 29 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. KatoEulerSystems and AutomorphicCongruences are named in the changed sentences as users of this roadmap, not as suppliers.
- Automatic checks: all passed at this head as the worker ran them. A rerun for this folder alone reports only the pull request's other folders as changes outside it; they are the pull request's own. Elaboration of `Suggested.lean`: exit 0, no output.
- Pull request text: title and the description's prose read on the live text (36,869 characters) at this head; it has no summary block.

Overlap check: the scopes of GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp and HilbertModularVarietiesAndShimuraCurvesPartII were read in the earlier reviews and the change touches no statement; nothing shared. The completed chain models and the homological descent are owned by CompletedCohomologyPartII and cited. #5417 also changes this folder and merges with this head without conflict. The second §SR.5.4, of #4856, concerns SmoothRepresentationsOfLocalGroups, and the description names it: the second to merge renumbers its addition and its citations.

Source independence: changed passages only: the added paragraph of §2.6 and the sentence of §4.7 cite roadmap sections and no source; the paragraph was compared with the one text it parallels, KatoEulerSystems §2.3 (another roadmap, not a source), so 0 passages were compared with sources this round and no new locator gives a share to report; arrangement not compared (no layer added, removed or reordered). NAK is not among the texts held here and was not reopened.

Research link: Layers 4–6 are Emerton's local–global compatibility (2011) and the patched-module support theorems of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016) and Emerton–Paškūnas (2020); §§5.14–5.15 are inputs of Böckle–Iyengar–Paškūnas's density of crystalline points (2023). Rests on the README's summary and on EP §§1–2, BIPD §§3–4.

## Not verifiable

- The description's claims about folders other than this one were not checked here beyond the file counts above; each folder has its own review.
- NAK (Lemmas 2.9–2.11, which the route of §2.6 cites in its unchanged steps) was not reopened: the added paragraph cites no source, and the earlier reviews read the unchanged steps against it.

Automatic checks set aside as false positives: the report, on a rerun for this folder alone, that the pull request's other roadmap folders are changes outside the folder; they are the folders this pull request names as its own.

## Source issues

- none

## For the human reviewers

- none

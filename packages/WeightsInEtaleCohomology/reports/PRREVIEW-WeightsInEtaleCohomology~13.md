# Review of WeightsInEtaleCohomology (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since `279a23c`: accepted, with no finding and no small correction. The line is `core = true` in `metadata.toml`, which arrives with the merge of `main`, is identical to `main`'s and is right for a number-theory roadmap; `README.md` and `Suggested.lean` are as last reviewed, and against `main` the folder still differs only by the three Hasse citations of EllipticCurves §3.4, which still resolve after that roadmap's README changed. One format note on untouched text is carried over. Nothing is left for a human to decide.

## N01 — Untouched text: Layer 2's Dependencies line still cites all of EllipticCurves Layer 3, although the only use is the Hasse bound now cited as §3.4

In the Dependencies of Layer 2 (`README.md`, line 296) the last item is still "EllipticCurves Layer 3", while §2.3, the scope paragraph and the supplier contracts cite §3.4. The layer citation is valid, and the pull request deliberately keeps bare layer citations. Naming §3.4 there as well would show that Layer 2 needs only the Hasse bound and not, for instance, the supersingular invariants of §3.6. This could be done in a later pull request.

## Previous findings

- none: the previous report (at `279a23c`) had no finding and no small correction. Its format note N01 is on untouched text and is written again above.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §2.3, line 268 (the folder's change against `main`): at `g = 1`, `|a_v| ≤ 2√q_v`, agreeing with EllipticCurves §3.4 | `y² = x³ + x + 1` over `𝔽₅` | `x = 0, 2, 3, 4` give two points each, `x = 1` none; 9 points with infinity; `a = 6 − 9 = −3`; §3.4: `a² = 9 ≤ 20`; `|a| = 3 ≤ 2√5 ≈ 4.47` | Agree: `a² ≤ 4q ⇔ |a| ≤ 2√q` |
| §6.1 / `newform_ramanujan` (headline, unchanged; the metadata describes the roadmap that states it) | `Δ`, `k = 12`, `N = 1`, `p = 3` | `X² − 252X + 177147`; discriminant `63504 − 708588 = −645084 < 0`; `|α|² = 3¹¹`, `|α| = 3^{11/2} ≈ 420.9`; `|τ(3)| = 252 ≤ 841.8` | Holds; elaborated binders `2 ≤ k`, `p` prime, `p` coprime to `N`, every `σ` match §6.1 |

The diff changes no statement. The rows of the previous review for the untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.3 (line 268) | EllipticCurves §3.4 | yes, at this head (`#### 3.4 The Hasse bound`) | yes: `a_q² ≤ 4q` for `a_q = q + 1 − #E(𝔽_q)`, with the real bound following | EllipticCurves' README changed since `279a23c` (merge of `main`); §3.4 keeps its id and statement |
| Scope and ownership (line 812) | EllipticCurves §3.4 | yes | yes: the Hasse theorem, not proved again here | as above |
| Supplier contracts (line 834) | EllipticCurves §3.4 | yes | yes: the existing Hasse bound | as above |

- The change since `279a23c`: `metadata.toml` gains `core = true` after `topic = "math.NT"`, through the merge of `main`; the file equals `main`'s. The roadmap builds arithmetic geometry and number theory (weights of Galois representations, the Ramanujan bound), a core area, so the key is right. `README.md` and `Suggested.lean` have no diff since `279a23c`; the diff against the merge base `b25317f` is 6 lines of `README.md` (3 insertions, 3 deletions).
- Source locators: none added or changed, and the README flags none as unverified; none of the fifteen sampled targets lies in a changed passage.
- Library at the pin: `lake-manifest.json` and `lean-toolchain` are unchanged since `279a23c`. No library declaration is newly cited.
- Record: 0 headings removed or added, 0 layers removed or retitled, 0 Lean declarations changed. Against `main` the pull request changes 107 files: 106 `README.md` and `Suggested.lean` files of roadmap folders that belong to it, and its fingerprint-change record.
- Dependency check with the merge order: `depcheck: 131 roadmaps, 641 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/WeightsInEtaleCohomology/Suggested.lean`: one warning, `declaration uses sorry` at line 55. The automatic checks all passed.
- The pull request's text against this head: "Citations elsewhere of a single section's title or object name that section; the rest stay layer citations" describes this folder's change; "EllipticCurves: 3 → 6" matches §§3.1–3.6. The other open pull request that changes this README merges cleanly with this one. The `core` key is `main`'s change and needs no mention.
- Filed text: none found.

Overlap check: read AutomorphicGaloisRepresentations, LefschetzPencilsAndVanishingCycles, HilbertModularVarietiesAndShimuraCurves. The first two consume this roadmap's R34.3, R34.5 or R34.6 exports or supply nearby cycles to it; the third cites the semistable-period comparison of R34.3 for quaternionic curves and is not cited here; none owns the same object, and the scored list of roadmaps naming the same results is empty. The change moves no ownership.

Source independence: changed passages only. The diff since `279a23c` changes no passage of the README or of `Suggested.lean` (one metadata line), so 0 passages were compared; no source locator was changed. Largest share of locators: WII, 13 of 68. The arrangement was not compared again, since no layer was added, removed or reordered.

Research link: Layer 6 states the Ramanujan bound for newforms (Deligne 1968/69, 1974, 1980) and Saito's local–global compatibility for Hilbert eigenforms (Saito 2006). Layers 1–2 are the good-reduction weights used by Lawrence–Venkatesh (2020) and FaltingsFinitenessAndIsogenyTheorems. This rests on the README's summary and references.

Scope: mainstream mathematics — Deligne, Publ. Math. IHÉS 43 (1974) and 52 (1980); Deligne, Séminaire Bourbaki exp. 355 (Springer, 1971); Saito, Compositio Math. 145 (2009). Venues read on the Numdam item pages and the arXiv journal reference; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds that the pull request's fingerprint-change record gives to this folder's sections: the fingerprint report for this head could not be made, so the kinds were not compared and are not guessed here.
- The journal reference of Lawrence–Venkatesh (Inventiones Mathematicae 221, 2020): its arXiv page shows none; it carries no headline target, so nothing rests on it.

## Source issues

- none

## For the human reviewers

- none

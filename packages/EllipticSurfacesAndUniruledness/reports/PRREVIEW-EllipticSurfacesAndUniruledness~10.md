# Review of EllipticSurfacesAndUniruledness (pull request #7139 at d8b9ce3)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `7db45d1`, with the pull request's title and description read against this head. Accepted: the one changed sentence, the Downstream-consumers bullet, now states the vanishing of §1.3 with its hypothesis m ≥ 1, which is what §1.3, Convention 4 and the Lean statement say; no finding. There are two small corrections (one on the description, one carried on untouched text) and one format note on untouched text, none blocking; nothing is left for a human to decide.

## C01 — The description says §5.2 cites §§1.3–1.4 "for the vanishing of P_m and q on rational surfaces", without the hypothesis m ≥ 1 that the head now writes everywhere.

A reader of the description alone gets the statement that the last commit of this pull request corrected in the README: P_0 = 1 on every variety (Convention 4; the last Check of §0.1). At this head the consumer bullet (line 973) reads "P_m = 0 for m ≥ 1 on rational surfaces", HilbertModularSurfaces §5.2 reads "`P_m = 0` for `m ≥ 1` and `q = 0`", and `plurigenus_eq_zero_of_isSeparablyUniruled` carries `1 ≤ m`. In the first paragraph of the description write "for the vanishing of P_m (m ≥ 1) and of q on rational surfaces". Every other sentence of the title and description holds at this head (below).

## C02 — Untouched text: README §0.4, lines 268–271, describes a request of CrystallineCohomologyPartII that that roadmap no longer makes.

Carried from the previous review, unchanged. The sentence points to a `gap:quasi-coherent-kunneth` in CrystallineCohomologyPartII's supplier contract "From TauCetiRoadmap.SchemeAndStackFoundations"; on main that roadmap's §6.8 cites "EllipticSurfacesAndUniruledness §0.4" instead and the token occurs nowhere in it. A separate pull request could replace the sentence by "CrystallineCohomologyPartII §6.8 consumes it, for A ×_k A with A an abelian variety". This pull request may leave it alone.

## N01 — Untouched text: Convention 5 (lines 124–125) could name Mathlib's `Scheme.IsRationalOver`.

Carried from the previous review: `Mathlib/AlgebraicGeometry/Birational/Birational.lean` declares `Scheme.IsRationalOver` beside `Scheme.BirationalOver`; a clause relating it to "birational over k to P²_k" would tie the convention to the library's predicate.

## Previous findings

- The previous review, of `7db45d1`, had no finding (no R-numbered point). Its small correction C01 is repaired: line 973 now reads "§1.3 (P_m = 0 for m ≥ 1 on rational surfaces)"; the repair introduces no problem. Its C02 and N01, on untouched text, stand as C02 and N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Consumer bullet, changed gloss of §1.3: "P_m = 0 for m ≥ 1 on rational surfaces" | P², P¹ × P¹; m = 0, 1, 2 | m = 0: P_0 = h⁰(O) = 1, excluded by m ≥ 1; m = 1, 2: h⁰(O(−3m)) = 0, h⁰(O(−2m, −2m)) = 0 | holds as now written | none |
| Same gloss against §1.3's surface corollary and the Lean statement | README line 398 ("P_n(S) = 0 for n ≥ 1"); `plurigenus_eq_zero_of_isSeparablyUniruled` (`hm : 1 ≤ m`) | hypotheses agree: m ≥ 1 on all three; Check of §0.1 (line 211) says m ≥ 1 is necessary | consistent | none |
| Description, "vanishing of P_m and q on rational surfaces" | P², m = 0 | P_0 = 1 ≠ 0; q = h¹(O_{P²}) = 0 | P_m part needs m ≥ 1 | C01 |

The rows for the untouched statements stand as in the previous review, of `7db45d1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers, changed bullet (line 971) | HilbertModularSurfaces §§5.1–5.2, at this head | yes | yes: §5.1 *Needs* §§1.2, 1.4; §5.2 *Needs* §§1.3–1.4 with "`P_m = 0` for `m ≥ 1` and `q = 0`"; Convention 10 reads Convention 4 and §0.3 | consumer citation; the bullet's hypothesis now matches the consumer's |

- The change: one sentence of the Downstream-consumers bullet, no section, target, source, locator or Lean statement added or changed; `Suggested.lean` is unchanged since the merge base.
- Passages opened for the changed sentence: README lines 211, 398, 971–974; `Suggested.lean` `plurigenus_eq_zero_of_isSeparablyUniruled`; HilbertModularSurfaces README Conventions 10–11, §§5.1–5.2 *Needs* lines, its supplier-table row and its supplier contract, at this head.
- The pull request's text against the head: the title holds; the description's statements hold at this head (§5.1 cites §§1.2 and 1.4 as the case n = 2, k = ℂ; §5.2 cites §§1.3–1.4; Convention 10 reads Convention 4 and §0.3 and names ComplexComparisonPartII §§C1.9 and C5.5, which main's HilbertModularSurfaces does not cite, with a table row and a contract sentence; Convention 11 reads κ = −1 as P_m = 0 for all m ≥ 1; this README's "Downstream consumers" and "Corollaries elsewhere" paragraphs describe the citation; no `.lean` file changes), except the omission of C01. It says that two roadmaps on main are revised and names the supplier added to HilbertModularSurfaces; this folder loses no heading, layer or declaration. The description has no summary block.
- Dependency check, run at this head: `depcheck: 45 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line. This README names HilbertModularSurfaces on no *Needs:* line.
- Automatic checks: all passed for this folder. Elaboration of `Suggested.lean` with `lake env lean`: 19 `declaration uses sorry` warnings and nothing else.
- The only change outside the folder is `TauCetiRoadmap/HilbertModularSurfaces/README.md`, the pull request's own second folder, which has its own review.
- Overlap check: read K3Surfaces, K3SurfacesAndSymplecticBoundedness and GenusOneCurvesAndJacobians, and HilbertModularSurfaces at this head. One object is shared, as before: the birational invariance of P_m, p_g, q and χ of complex surfaces, owned by this roadmap (§§1.2, 1.4) and cited by HilbertModularSurfaces §5.1. Nothing else shared.

Source independence: changed passages only. 1 passage (the changed sentence of the consumer bullet) compared with this README's §1.3 and HilbertModularSurfaces §5.2; it cites and paraphrases no source, none shared. No locator changed, so the shares were not recounted (previous count: Kollár and Cossec–Dolgachev–Liedtke largest, about 7 of about 50 each); no layer was added, removed or reordered, so the arrangement was not compared. Kollár's text could not be read.

Research link: Layer 2 states Kollár 1996, Corollary IV.1.11; §1.5 is Zariski 1958 as proved in Liedtke 2013; Layer 3 is the Weierstrass-model theory of Cossec–Dolgachev–Liedtke 2024 with Ogg 1967 and Saito 1988; Layer 1 now feeds the Enriques–Kodaira placement in HilbertModularSurfaces §§5.1–5.2. Rests on the README's References and that roadmap.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources: Kollár (Springer, Ergebnisse 32, 1996), Hartshorne (Springer, GTM 52, 1977), Zariski (Illinois J. Math. 2, 1958), Ogg (Amer. J. Math. 89, 1967); venues as the README records them, not re-fetched; no cited author is the pull request's author.

## Not verifiable

- Kollár, *Rational Curves on Algebraic Varieties*, Corollary IV.1.11 (the locator of §1.3, which the changed sentence cites): Springer, no legal open copy.

Automatic checks set aside as false positives: the two supplier gaps reported as inherited from main are not requests of this roadmap; each token stands in a sentence (§0.4, line 269; §1.3, line 400) naming a request another roadmap addresses to SchemeAndStackFoundations, and the section here proves the statement itself (the first sentence is out of date, C02). A rerun of the checks without the information that HilbertModularSurfaces is this pull request's own second folder reports its README as a change outside the folder; it is the pull request's own.

## Source issues

- none

## For the human reviewers

- none

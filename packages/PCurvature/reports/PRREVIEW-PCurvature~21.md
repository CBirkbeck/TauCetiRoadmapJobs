# Review of PCurvature (pull request #5711 at 5bfe8bd)

**Verdict:** accepted

**Summary.** An incremental re-review of the one sentence changed since `b7fc82d`: *Out of scope* now gives Katz 1970, Corollary 7.5 for the nilpotence of Gauss–Manin `p`-curvature, which is the theorem GaussManinAndKatzPCurvature states and what the source proves at that number. No finding; accepted, with one small correction carried over (the consumer list still omits K3Surfaces §0.2). Katz 1972 remains unread, which is noted for the human reviewers.

## C01 — *Downstream consumers* still does not name K3Surfaces §0.2, which is on `main` and uses §§0.1–0.3

The section (lines 638–640) names GaussManinAndKatzPCurvature alone, where the text on `main` also said that K3Surfaces §0.2 uses the restricted `p`-power of global derivations of 0.3. K3Surfaces is on `main` and its §0.2 cites PCurvature §§0.2–0.3 (lines 101–112 of its README); DiophantineApproximationAndTranscendence §5.8 and GroupSchemesOverABase cite this roadmap as well. A reader of the section would conclude that Layer 0 has no consumer. Keeping the K3Surfaces sentence without "Among open roadmap pull requests" would repair it; otherwise the description's second bullet should say that the sentence is removed.

## Previous findings

- none: the previous report had no finding. Its small correction C01 (Theorem 5.10 handed over) is repaired: "the nilpotence of their `p`-curvature (Katz 1970, Corollary 7.5)", and the description's second bullet now gives the same locator. Its C02 is not repaired: C01 above.

## Verified sound

| Statement | Instances | Values each side | Result | Change |
| --- | --- | --- | --- | --- |
| *Out of scope*, "nilpotence of their `p`-curvature (Katz 1970, Corollary 7.5) … are GaussManinAndKatzPCurvature's" | Katz 1970 Corollary 7.5 (Katz1970 lines 1054–1058); the other roadmap's §4.3 item 4 (lines 792–796) | source: `H^i_{dR}(X/S) ∈ Nilp^{h(i)}(S/T)`, `h(i)` = number of nonzero `E_2` terms of total degree `i`; roadmap: `Nilp^{h(m)}(S/T)`, same count, same locator | pointer and owner agree | none |
| Corollary 7.5 against the exponent convention of 1.5 (product of `n` values of `ψ` vanishes) | `m = 0`; elliptic curve, `m = 1` | `m = 0`: `h = 1`, and `ψ(D) = D^p − D^{[p]} = 0` on `(𝒪_S, d)`; `m = 1`: `h = 2`, `ψ` maps `ℋ¹` into the rank-one conjugate piece and kills it, so `ψ² = 0`, `ψ ≠ 0` allowed | consistent with 1.5 | none |

The rows of the previous review, of `b7fc82d`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Out of scope | GaussManinAndKatzPCurvature (no section; ownership pointer, not a supplier) | yes, in this pull request | yes: §4.3 item 4 states the Corollary 7.5 bound, §5.2 the formula | not a *Needs:* citation |

- Source locators checked against the text, 2: Katz 1970 Corollary 7.5 with Theorem 7.4 (its hypotheses (7.4.0)/(7.4.1)), Numdam copy. No target of the seeded sample lies in the changed sentence.
- Cross-roadmap citations resolved, 2: GaussManinAndKatzPCurvature §4.3 item 4 at this head; K3Surfaces §0.2 on `main`.
- Record: no heading, layer, item or Lean declaration removed, retitled or added against the merge base.
- Changes outside the folder: only `TauCetiRoadmap/GaussManinAndKatzPCurvature/`, the pull request's own new roadmap.
- Dependency check, run for this review: `depcheck: 24 roadmaps, 103 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PCurvature/Suggested.lean` (unchanged): 11 `sorry` warnings, nothing else.
- Description against the head: the second bullet matches the changed passages, apart from the omission in C01.
- Another open pull request (#5417, metadata marks) changes this folder and merges cleanly with this head.

Overlap check: read AlgebraicFoliations (the only entry of the three closest-roadmap lists, open); nothing shared: it cites PCurvature §§0.2–0.3 and owns no `p`-curvature object. GaussManinAndKatzPCurvature takes the scheme-level statements and leaves affine `p`-curvature, nilpotence and Cartier descent here; no object has two owners.

Source independence: changed passages only, 1 passage compared with 1 source (Katz 1970), none shared; arrangement not compared, since no layer is added, removed or reordered; Katz 1972 could not be read.

Research link: Layers 0–2 are the affine `p`-curvature and Cartier descent of Katz 1970, §5, used for the local monodromy theorem (Katz 1970, §14) and Katz's `p`-curvature formula (Katz 1972); Layer 4 is the rank-one Grothendieck–Katz case (Honda; Chudnovsky 1985). Rests on the README's Research context and on Katz 1970 as read.

## Not verifiable

- Katz 1972, Theorem 3.2 and Theorem 5.1: *Invent. Math.* 18 is behind the publisher's paywall and no legal copy was found.

## Source issues

- none

## For the human reviewers

- Not tested: the two locators into Katz 1972 (`TauCetiRoadmap/PCurvature/README.md` lines 730 and 733) were not read against the paywalled article.

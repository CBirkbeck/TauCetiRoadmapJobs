# Review of PCurvature (pull request #5711 at 5bfe8bd)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `5bfe8bd`; this round reads the pull request's title and description against the head. No finding; accepted. Two small corrections, neither blocking: the description says *Research context* hands two results to the new roadmap, which that section does not do, and the consumer list still omits K3Surfaces §0.2 (carried over). Katz 1972 remains unread, which is noted for the human reviewers.

## C01 — The description says *Research context* hands the Gauss–Manin results to the new roadmap; at this head that section names neither result nor the roadmap

The second bullet of **Roadmaps touched** reads "*Out of scope* / *Research context* hand the nilpotence of Gauss–Manin `p`-curvature (Katz 1970, Corollary 7.5) and Katz's `p`-curvature formula (Katz 1972, Theorem 3.2) to it". Only *Out of scope* does that (lines 732–734). In *Research context* the change is another one: the item "Katz's nilpotence of Gauss–Manin `p`-curvature and the monodromy theorem (Katz 1970, Theorem 5.10 and §§6–7)" is replaced by "Katz's local monodromy theorem (Katz 1970, §14)" (line 676), and GaussManinAndKatzPCurvature is not mentioned there. A reader of the description expects a hand-over sentence in that section and does not learn that a locator changed.

Text that would be right: "*Out of scope* hands the nilpotence of Gauss–Manin `p`-curvature (Katz 1970, Corollary 7.5) and Katz's `p`-curvature formula (Katz 1972, Theorem 3.2) to it; *Research context* no longer lists the nilpotence and cites the local monodromy theorem as Katz 1970, §14."

## C02 — *Downstream consumers* still does not name K3Surfaces §0.2, which is on `main` and uses §§0.1–0.3, and the description does not say the sentence was removed

The section (lines 636–640) names GaussManinAndKatzPCurvature alone, where the text on `main` also said that K3Surfaces §0.2 uses the restricted `p`-power of global derivations of 0.3. K3Surfaces is on `main` and its §0.2 cites PCurvature §§0.2–0.3 (lines 101–124 of its README, and its supplier table for §§0.1–0.3); the new roadmap itself also cites §§0.3 and 1.4 here (its §§0.4, 2.3 and 5.1), beyond the sections the sentence lists. A reader of the section would conclude that Layer 0 has no consumer. Keeping the K3Surfaces sentence without "Among open roadmap pull requests" would repair it; otherwise the description's second bullet, which says only that the section "now names this roadmap", should add that the K3Surfaces sentence is removed.

## Previous findings

- none: the previous report had no finding. Its small correction C01 (K3Surfaces §0.2 missing from *Downstream consumers*) is not repaired, the folder being unchanged: C02 above.

## Verified sound

| Statement | Instances | Values each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1, `ψ(D) = ∇(D)^p − ∇(D^{[p]})`, cited by *Downstream consumers* (1.1–1.3) | `(𝔽_p[x], d)`, `D = x·d/dx`; `p = 2, 3` | `D xⁿ = n xⁿ`, so `D^p xⁿ = n^p xⁿ = n xⁿ`; `D^{[p]} = D`; `ψ(D) = D − D = 0` | zero, as for any trivial connection | none |
| 1.4 rank one, `ψ(d/dx) = a^p + a^{(p−1)}` for `∇ = d + a dx` (cited by the new roadmap's §2.3) | `a = 1/x` over `𝔽_p[x, 1/x]`; `p = 2`, odd `p` | `a^{(p−1)} = (−1)^{p−1}(p−1)!·x^{−p} = −x^{−p}` (also `p = 2`: `−x^{−2}`); `a^p = x^{−p}`; sum `0`; horizontal section `1/x` exists | consistent with 2.1 | none |
| *Out of scope*, "Katz 1972, Theorem 5.1 stays listed there as research" (description) | lines 649 and 729–731 of the README | head: "Katz's proof of the conjecture for Picard–Fuchs equations (Katz 1972, Theorem 5.1)" among research consumers; *Research context* keeps "Gauss–Manin connections (Katz 1972)" | description sentence true | none |
| Description, "resolves all 23 sections" of the new roadmap | headings `### k.n` of its README | 5 + 3 + 4 + 4 + 4 + 3 = 23 | true | none |

The rows of the previous reviews, of `5bfe8bd` and before, stand for every untouched statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers / Out of scope (unchanged this round) | GaussManinAndKatzPCurvature (ownership pointer, not a supplier) | yes, in this pull request | yes: its *From PCurvature* contract lists §§1.1–1.3, 1.5, 2.0–2.2; its §§4.3 and 5.2 state the two results | not a *Needs:* citation |

- Folder change since `5bfe8bd`: 0 lines; no file changed outside the folder since then.
- Description read in full from the live pull request (it is not cut in the quoted copy) and compared with the 21-line change of the folder against the merge base: 3 sentences about this folder checked, 1 wrong (C01), 1 omission (C02).
- Cross-roadmap citations resolved, 3: K3Surfaces §0.2 on `main`; GaussManinAndKatzPCurvature *From PCurvature* and its §§0.4, 2.3, 5.1 at this head.
- Record: no heading, layer, item or Lean declaration removed, retitled or added against the merge base.
- Changes outside the folder: only `TauCetiRoadmap/GaussManinAndKatzPCurvature/` (README, `Suggested.lean`, `metadata.toml`), the pull request's own new roadmap.
- Dependency check, run for this review: `depcheck: 27 roadmaps, 116 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed in the worker's run. Elaboration of `TauCetiRoadmap/PCurvature/Suggested.lean` (unchanged): 11 `sorry` warnings, nothing else.
- Another open pull request (#5417, metadata marks) changes this folder and merges cleanly with this head.

Overlap check: read AlgebraicFoliations (the only entry of the three closest-roadmap lists, open); nothing shared: it cites PCurvature §§0.2–0.3 and owns no `p`-curvature object. GaussManinAndKatzPCurvature takes the scheme-level statements and leaves affine `p`-curvature, nilpotence and Cartier descent here; no object has two owners.

Source independence: changed passages only, 0 passages compared with 0 sources, since the folder did not change; arrangement not compared, since no layer is added, removed or reordered; Katz 1972 could not be read.

Research link: Layers 0–2 are the affine `p`-curvature and Cartier descent of Katz 1970, §5, used for the local monodromy theorem (Katz 1970, §14) and Katz's `p`-curvature formula (Katz 1972); Layer 4 is the rank-one Grothendieck–Katz case (Honda; Chudnovsky 1985). Rests on the README's Research context and on Katz 1970 as read.

## Not verifiable

- Katz 1972, Theorem 3.2 and Theorem 5.1: *Invent. Math.* 18 is behind the publisher's paywall and no legal copy was found.

Automatic checks set aside as false positives: a run of the checks without the list of the pull request's own folders reports the three files of the new roadmap GaussManinAndKatzPCurvature as changes outside the folder; they are this pull request's own roadmap.

## Source issues

- none

## For the human reviewers

- Not tested: the two locators into Katz 1972 (`TauCetiRoadmap/PCurvature/README.md` lines 730 and 733) were not read against the paywalled article.

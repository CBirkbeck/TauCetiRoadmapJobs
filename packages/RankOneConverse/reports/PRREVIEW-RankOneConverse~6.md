# Review of RankOneConverse (pull request #3403 at b0ef9fd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `ee5214c`. The change replaces the supplier request for the quadratic Weil-restriction comparison by a citation of SelmerIwasawaCohomology §2.12b, which this pull request adds; that section was read at this head and states everything the withdrawn request asked for, and Theorems B, A and E, whose `*Needs:*` lines change, were rechecked against Skinner's text and against §2.12b. Accepted with two small corrections and no format note, none blocking; one licence question remains for the human reviewers. The previous review had no findings to repair.

## C01 — Three untouched lines still send the reader to a "quadratic contract" of SelmerIwasawaCohomology that the change removes, and the supplier list omits §2.12b

The change deletes the paragraph "What SelmerIwasawaCohomology must provide (gap:quadratic-abelian-sha)" and repoints the `*Needs:*` lines of 3.1, 4.3 and 6.2 to §2.12b, but three other lines still name the deleted contract: the `*Needs:*` line of 5.3 ("SelmerIwasawaCohomology quadratic and ordinary-root-number parity contracts", line 377), the Dependencies of Layer 5 ("the local-torsion, quadratic and root-parity contracts", line 392) and the Dependencies of Layer 6 ("the full-forward, quadratic, parity and analytic-product supplier contracts", line 429). A reader who looks under "From TauCetiRoadmap.SelmerIwasawaCohomology" for a quadratic contract now finds none. The supplier list of "Scope and ownership" (line 451) likewise still reads "§§2.1–2.12a", although §2.12b is now consumed.

The smallest change: in the three lines write "SelmerIwasawaCohomology §2.12b" for the quadratic contract, as 3.1, 4.3 and 6.2 now do, and in line 451 write "§§2.1–2.12b".

## C02 — The description does not say that the pull request revises RankOneConverse, and its dependency sentence is out of date

The description presents the pull request as the RationalTwoTorsionTwoConverse roadmap only. It also revises RankOneConverse, a roadmap on `main`: the supplier request `gap:quadratic-abelian-sha` is withdrawn and 3.1, 4.3, 6.2 and the SelmerIwasawaCohomology contract now cite SelmerIwasawaCohomology §2.12b, which the same pull request adds. No section, layer or Lean declaration of RankOneConverse is removed or renumbered. The sentence "Depends on #1805 (RankOneConverse)." describes an earlier state: that pull request merged on 3 December 2026 and the roadmap is on `main`.

Text that would be right, in place of the dependency sentence: "RankOneConverse is on main; this pull request revises it by 10 lines: its request to SelmerIwasawaCohomology for the quadratic Weil-restriction comparison of points, Selmer groups and Sha is replaced by a citation of SelmerIwasawaCohomology §2.12b, added here. Nothing else in that roadmap changes."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract paragraph: §2.12b gives isogenies with composites [2], identifications, ± decompositions at odd p, finite 2-primary errors | α=[[1,1],[1,−1]] over K; E: y²=x³−x, K=ℚ(i) | α²=2·I, so β=α up to the twist and both composites are [2]; ker α on ℚ-points = {(P,−P): 2P=0}, order \|E(ℚ)[2]\|=4 | README sentence agrees with §2.12b at this head; errors at 2 are nonzero, as stated | none |
| Withdrawn request against §2.12b, clause by clause | 4 clauses of the old request | isogeny A×A^χ→R with kernel killed by 2 ✓; R(F)≅A(K), Sel_n, Sel_{p^∞}, Ш ✓; rational ± points and coranks, ± Selmer for odd p ✓; finite kernels/cokernels killed by 2 ✓ | nothing the request asked for is lost | none |
| 3.1 Theorem B (Needs line changed): rank and entire Sha over K | orders (1,0) and (0,1) for f, f⊗χ_D; d=1,2 | rank A_f(K)=rank A_f(ℚ)+rank A_f^D(ℚ)=d+0 or 0+d; Ш(A_f/K) finite iff both finite, every prime including 2 | §2.12b supplies both steps of the route; hypotheses (a)–(e) equal Skinner's | none |
| 4.3 Theorem A (Needs line changed) | twist of order 0, p≥5 | rank A_f(K)=d+0=d; Ш(A_f/K)[p^∞] ≅ Ш(A_f)[p^∞]⊕Ш(A_f^D)[p^∞] finite (p odd) gives B(e) via §1.2 | matches Skinner §3: finiteness for the twist gives rank d over K and finite p-part | none |
| 6.2 Theorem E (Needs line changed) | A_f(ℚ) finite, twist of order 1 | rank A_f(K)=0+d=d; orders 1=ord(f)+1 force ord₁L(f)=0 | matches Skinner's (iv)′ variant | none |
| 5.3 Theorem C (touched by C01) | E^D of analytic order 0 | rational Selmer of E over K = line ⊕ 0 by the ± decomposition at odd p | route sound; only the pointer in its Needs line is stale | C01 |
| Lean declarations (unchanged) | elaborated types of the 3 declarations | identical to those compared with §4.1 in the previous review; no binder lost | agree with README | none |

- Source locators checked against the text: 5 — skinner-2020 Theorem A (line 66, printed p.330), Theorem B (line 104, p.331), §2.9 (lines 762–782, pp.348–349), §3 (lines 848–901, pp.350–351), Theorem E and proof (lines 913–926, pp.351–352); the running heads give printed page = file page + 328.
- Library declarations opened at the pin: none needed; the change touches no library claim and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: SelmerIwasawaCohomology §2.12b at this head (README line 611, heading "Quadratic Weil restriction: points, Selmer groups and Sha"); its own inputs AbelianSchemesAndArithmeticModuli §A6.34 and ProfiniteCohomology Layer 7 exist on main. The withdrawn gap slug is cited by no other roadmap on main or at an open head.
- Record: README at the merge base against the head, 7 layers, none removed, retitled or added; no item removed; the only deleted paragraph is a supplier request now met by a supplier section.
- Dependency check: `depcheck: 50 roadmaps, 208 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/RankOneConverse/Suggested.lean`: exit 0, two `declaration uses sorry` warnings (lines 69, 84), nothing else. The padding judgement of the previous review stands, the file being unchanged.
- Changes outside the folder: only the four folders that are this pull request's own.
- Previous review: accepted with no finding, small correction or format note; nothing to repair.

Overlap check: read RankZeroOneBSDPartII, ModularIwasawaMainConjectures, CMRankZeroConverse; nothing shared (RankZeroOneBSDPartII consumes §4.1 here, which the change does not touch; the quadratic Weil-restriction comparison is owned by SelmerIwasawaCohomology §2.12b and only cited here).

Source independence: changed passages only; 2 passages compared with 1 source (skinner-2020 §3 and the proof of Theorem E), none shared; largest share skinner-2020, 24 of 39 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again. bfh-1990 could not be read.

Research link: the headline targets are Theorems A, A′, B, C and E of Skinner (2020), resting on Wan (2020), Bump–Friedberg–Hoffstein (1990) and Burungale–Skinner–Wan (2026); the quadratic comparison now cited is the step Skinner's §3 takes from the twist to A_f over K. Rests on skinner-2020 and the README's references.

## Not verifiable

- bfh-1990: settled as uncertified, text not read; the change does not touch §4.1.
- The sample targets 0.1, 1.1–1.4, 2.1, 2.2, 2.4, 4.1, 4.4, 5.1 and 5.3 lie outside the changed passages and were not reopened against their sources; their rows stand as in the earlier reviews.

## Source issues

- none

## For the human reviewers

- **Licence.** bsw-2026 (arXiv:2603.20886v2, 2026) is an unpublished preprint; §1.2 of `TauCetiRoadmap/RankOneConverse/README.md` rests the eigenlogarithm nonvanishing on its Theorems 1.1 and 2.3. The change does not touch that section.

# Review of FlatCohomologyOfHenselianAndCompleteRings (pull request #5331 at 38d5852)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `5797591`, and a check of the title and description against this head. Accepted, with no findings: the change places each CS24 locator of two supplier entries after the clause it supports, which repairs the earlier small correction, and both new locators were read in the source; the title and description agree with the head. One small correction is carried from the earlier review (a missing reduction in the unchanged route of §3.2) and there are no format notes; nothing is left for a human to decide.

## C01 — Untouched text: the square-zero step in the route of §3.2 needs one more reduction before the bounded exchange of totalization and colimit applies

Carried from the earlier review; the passage is unchanged, and the description of the pull request names it as existing text not changed here. In the route of §3.2 (line 331), "Use complete module descent and the cohomology deformation triangle to make the assertion invariant under square-zero extensions" has to descend the third term of the triangle with supports, `RΓ_I(M) ≃ Rlim_Δ RΓ_I(M⊗^L_A A^•)`, for the ideal M. The only tool the route lists for exchanging `colim_n RHom(K(a^n),−)` with the totalization is EnhancedDerivedSheaves E5:animation.3, used under a uniform bound; the ideal `A/^Lp` of `A/^Lp^n → A/^Lp^(n−1)` has none when A is unbounded, so an implementer following the route is stuck there.

The statement holds with the inputs already listed: for M with `π_i M = 0` for i>m the terms are bounded uniformly in n and j (flatness of `A^j/^L(a^n)`, PrismaticCohomologyPartIII §6.34), and for general connective M, `RΓ_I(M⊗A^j) ≃ Rlim_m RΓ_I(τ≤m M⊗A^j)` because `RΓ_I` is a finite limit of localizations. Test: for the empty tuple `RΓ_I` is the identity and the claim is fpqc hyperdescent for M. A sentence in the route would do: "for the term with supports, truncate the ideal, `RΓ_I(M) ≃ Rlim_m RΓ_I(τ≤m M)`, and apply the bounded exchange to each truncation".

## Previous findings

- The earlier review, of `5797591`, raised no finding (no R01).
- Its C01 (two supplier entries closed by a locator that supported part of them) — repaired: "by M and by π_(m+1)(T)[m+1] (CS24 Example 5.1.10 (2) and (3), pp.51–52) … (used in CS24 proof of Theorem 5.7.2, p.80)"; "give the amplitude; the rank is §0.26's own statement".
- Its C02 (route of §3.2) — not repaired; untouched text, carried as C01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Entry for PrismaticCohomologyPartIII §6.40 (line 457) | ℤ/9→𝔽₃ with 𝔾_m; ℤ/27→𝔽₃; empty tuple; a unit in the tuple | kernel 1+3ℤ/9 of order 3, units 6, quotient 2; kernel 3ℤ/27 has 3·3=9≠0, not an 𝔽₃-module; completion returns the extension; all three completions 0 | holds; first locator covers clauses (2), (3) only, second the completion clause | none |
| Entry for HodgeTateAndCanonicalSubgroups §0.26 (line 477) | α_p over 𝔽_p; constant ℤ/p; 𝔾_m (not finite) | `[(x^p)/(x^p)² → k·dx]`, d(x^p)=0: H⁰=H^(−1)=k, rank 1−1=0; ℓ=0, rank 0; ℓ=k in degree 0, rank 1 | amplitude [−1,0] and rank 0 need finiteness; CS24 §5.1.11 gives amplitude only | none |
| 3.2 descent with supports (route, line 331) | I=(1); empty tuple | V(1)=∅, 0≃0; `RΓ_I`=identity, fpqc hyperdescent of M | statement holds; route step in C01 | C01 |

The rows of the earlier review for the untouched statements stand as in that review, of `5797591`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, §6.40 entry | PrismaticCohomologyPartIII §6.40 | yes | yes | items 1–2 with the two steps taken from CS24 Example 5.1.10; naturality, linearity (squareZero_linear), base change (3) and completion (4) derived there, as the new sentence says |
| Exact supplier contracts, §0.26 entry | HodgeTateAndCanonicalSubgroups §0.26 | yes | yes | on main, unchanged by this pull request; first bullet: perfect of amplitude [−1,0] and rank zero for finite flat commutative G/S |

- Source locators checked against the text: 4, all in CS24 (arXiv:1912.10932v3). Example 5.1.10 (2) on printed p.51 and (3) on p.52 (CS24 lines 2137–2147): the square-zero surjection of ordinary rings and the Postnikov stage, nothing on base change or completion. Proof of Theorem 5.7.2, p.80 (CS24 lines 3355–3357): the completions form a square-zero extension by the completion of the ideal, referring to §5.1.9. §5.1.11, p.52 (CS24 lines 2159–2161): perfect amplitude [−1,0] for finite presentation, no rank. Proposition 5.1.12, p.52 (CS24 line 2165): base change of the corepresenting module.
- Cross-roadmap citations resolved: 2, the two entries the change touches, read at this head (table above). No `*Needs:*` line changed.
- Library declarations opened: none; the change names none and leaves `Suggested.lean` unchanged.
- Record: the folder differs from the merge base in `README.md` only (59 insertions, 62 deletions); no layer, heading, item or Lean declaration removed; one heading added (`### From TauCetiRoadmap.HodgeTateAndCanonicalSubgroups`).
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings, at lines 102 and 130.
- Dependency check: "depcheck: 28 roadmaps, 131 edges, 0 problem(s)"; no upward or cyclic supplier. Against `main` the pull request changes five README files, this folder's and those of its four supplier folders, and nothing else.
- Automatic checks: all passed; the one note, the whole-Mathlib import, is about form and is not raised.
- Pull request text, read against this head: 20 distinct requests removed from this README and none left; 21 new units in 4 suppliers (7+8+4+2), each found as a heading; 5 README files; §6.40 cited in §§1.3, 1.5, 1.6, 3.2, DerivedModuleAlgebra §1.13 in §3.1, §6.41 with §1.12 in §3.2; §2.25 and the dropped reference no longer named; the Tau Ceti table row named in the notes is at line 404 and in no Needs line; PurityForFlatCohomology keeps one request (the prismatic Dieudonné classification) and its two closed ones cite DerivedDeRhamCohomology §0.26 (on main) and the route of its §6.5 with PerfectoidSpaces §P7.17; the pull requests the notes call open (2450, 4787, 5319) are open. No sentence is contradicted and no change of the folder is left unstated.

Overlap check: read PurityForFlatCohomology, ArcTopologyAndDescent and PrismaticCohomologyPartIII; nothing shared beyond what the earlier review recorded (each owns its statements and is cited here, not restated). The one other open pull request that changes this roadmap marks core roadmaps and merges cleanly with this head; no open pull request drops an id cited here.

Source independence: changed passages only; 2 passages compared with 1 source (CS24), none shared; largest share CS24, as in the earlier review (51 of 76 source mentions); contents not compared, since the change adds, removes and reorders no layer.

Research link: the targets are the continuity formula, henselian invariance, algebraization and adic descent with supports of Česnavičius–Scholze, Purity for flat cohomology (arXiv 2019, v3 2023), §§5.6–5.7, with henselian-pair and algebraization inputs from Bouthier–Česnavičius (BC22 §2.1); rests on the README summary and CS24 §5.6.

## Not verifiable

- Lurie's SAG, Proposition 25.3.6.1, which PrismaticCohomologyPartIII §6.40 names as CS24 cites it, was not opened.
- The description of the pull request was read as quoted for this review; if the live text is longer than the quote, what follows the cut was not checked.

## Source issues

- **Gap** in CS24 at the proof of Theorem 5.7.2, square-zero step, p.80: the source says fpqc hyperdescent for modules gives M as the totalization of its derived tensor products with the terms, though the hypercover is faithfully flat only modulo I; it should be the completed tensor products, by descent modulo each power of the tuple and a limit, as on p.78; affects the proof.

## For the human reviewers

- none

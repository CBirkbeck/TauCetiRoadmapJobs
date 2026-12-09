# Review of RankOneConverse (pull request #4856 at 0bcebc6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `6efc72c`. The change replaces the supplier request for the local base-change root numbers of unramified Steinberg twists by citations of GL2AutomorphicRepresentationsAndTransfer R17.4.18, which this pull request adds; at this head that section states the three values the request asked for (and allows q = 2), and they agree with Skinner §2.1 (p.336) and with the sign computations of §§3.1, 4.2, 4.3 and 6.1. Accepted, with one small correction and no format note, not blocking: the description still does not say how this pull request and #3403, which rewrites the same three *Needs:* lines, are ordered. The previous review had no findings to repair; its one small correction is the one repeated here. One licence question about untouched text is left for the human reviewers.

## C01 — The description does not say that #3403 rewrites the same three *Needs:* lines of this README, or which of the two merges first

Whichever of the two merges second meets a conflict in `TauCetiRoadmap/RankOneConverse/README.md`, and a resolution that takes one side's line whole either brings back `gap:squarefree-base-change-signs` or drops SelmerIwasawaCohomology §2.12b. At the head of #3403 (RationalTwoTorsionTwoConverse) the *Needs:* lines of §§3.1, 4.3 and 6.1 add SelmerIwasawaCohomology §2.12b and still name `gap:squarefree-base-change-signs`, and that head keeps the gap in the proof paragraph of §3.1, in §4.2 and in the GL2AutomorphicRepresentationsAndTransfer contract. This pull request rewrites the same *Needs:* lines (lines 233, 313 and 402). The description sets out its conflicts with #4811, #4352, #4629, #4867, #4628 and #3027, but not this one, and nowhere names RankOneConverse.

Text that would be right, among the notes on other open pull requests: "RankOneConverse is also edited by #3403 (RationalTwoTorsionTwoConverse), on the *Needs:* lines of §§3.1, 4.3 and 6.1. Whichever merges second gets `main` merged in and keeps both changes on those lines: SelmerIwasawaCohomology §2.12b for the quadratic comparison and GL2AutomorphicRepresentationsAndTransfer R17.4.18 for the local signs; no `gap:squarefree-base-change-signs` remains."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract sentence (line 486) against R17.4.18 | q=3; μ=1, μ=ξ; K₃ = ℚ₃×ℚ₃, ℚ₃(i), ℚ₃(√3) | split (−μ(3))² = +1; unramified: (μ∘N)(3)=μ(3)²=1, so −1; ramified −μ(3): −1 for μ=1, +1 for μ=ξ | R17.4.18 states these three values; also allows q=2 | none |
| Independence of the additive character | ψ_a(x)=ψ(ax); central character (μ∘N)²=1 | ε(1/2,π,ψ_a)=ω(a)·ε(1/2,π,ψ) with ω(a)=1; split case a product of two such ±1 | holds for characters nontrivial on each factor, as R17.4.18 says | none |
| R17.4.18's input ε(s,St⊗χ,ψ_E)=−χ(ϖ)q^(1/2−s) | χ=1, q_E=5, s=1/2 and s=0 | Frobenius on V/ker N is 5^(1/2−s): ε(1/2)=−1, ε(0)=−√5 | matches det(−Φ) on V/ker N | none |
| Agreement with skinner-2020 §2.1, p.336 | σ and σ⊗ξ at split, inert, ramified ℓ | Skinner: split +1; σ: −1, −1; σ⊗ξ: −1 inert, +1 ramified. R17.4.18 with μ=1, ξ: the same six | agree | none |
| 3.1 Theorem B, global sign (*Needs:* changed) | Case I one ramified St⊗ξ; Case II two inert; one ramified St | −(+1)=−1; −(−1)(−1)=−1; −(−1)=+1, excluded by B(d) | hypotheses (a)–(e) as skinner-2020 Theorem B p.331 | none |
| 4.2 auxiliary field (*Needs:* changed) | alternative (ii) of Skinner §3; q′ of type St⊗ξ inert | w(f/K)=−1 and w(f)=−1 give ε(f⊗χ_D)=+1; inert St⊗ξ gives −1 as St does | supports "its type need not be untwisted St" | none |
| 4.3 Theorem A (*Needs:* changed) | twist order 0; d=2 | ord L(f/K)=1 gives ord L(f)=1−0=1; conjugates 1+1=2 | Skinner §3 p.351, same subtraction | none |
| 6.1 derivative twist (*Needs:* changed); 6.2 Theorem E | w(f)=+1, w(f/K)=−1 | ε(f⊗χ_D)=−1, derivative branch; ord L(f)=1−1=0 | Skinner §4 pp.351–352 with (iv)′ | none |
| Layer 3 and Layer 6 Dependencies (changed) | supplier lists against the *Needs:* lines | 3.1 and 6.1 cite R17.4.18; both Dependencies lines now name it | consistent | none |
| Lean declarations (unchanged) | elaborated types of the 3 declarations | identical to the merge base; no binder lost | agree with §4.1 | none |

- Source locators checked against the text: 4 in skinner-2020. §2.1, p.336 (lines 286–315); Theorem B, p.331 (lines 104–116); §3, pp.350–351 (lines 848–901); Theorem E and §4, pp.351–352 (lines 913–926). Printed page = file page + 328.
- Library declarations opened at the pin: none needed; the change touches no library claim and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: R17.4.18 at this head ("Root numbers of base-changed unramified Steinberg twists", unchanged since the previous review's head; its consumer list names §§3.1, 4.2, 4.3 and 6.1 here). No `gap:squarefree-base-change-signs` remains in the README (9 mentions of R17.4.18 instead).
- Record: 7 layers at the merge base and 7 at the head; no heading removed, retitled or added; the one replaced paragraph is a supplier request turned into a citation. `main`'s copy of the folder equals the merge base.
- Dependency check: `depcheck: 36 roadmaps, 170 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/RankOneConverse/Suggested.lean`: exit 0, two `declaration uses sorry` warnings (lines 69 and 84), nothing else.
- Changes outside the folder: 36 other READMEs, all in folders that are this pull request's own.
- Declared gaps: `gap:squarefree-base-change-signs` is closed by the citation; the other nine are unchanged.

Downstream use: w(f/K)=−1 in §§3.1, 4.2 and 6.1, 4 clauses: Steinberg local signs → GL2AutomorphicRepresentationsAndTransfer R17.4.18; split and unramified places and the product formula → GrossZagierAndArithmeticHeights §8.3 with §4.2; base-change versus Rankin–Selberg convention → GrossZagierAndArithmeticHeights §0.7; archimedean −1 → GL2AutomorphicRepresentationsAndTransfer R16.3.6 with R17.4.3.

Overlap check: read RankZeroOneBSDPartII, CMRankZeroConverse, AutomorphicCongruences and RationalTwoTorsionTwoConverse (#3403); nothing shared. The local base-change root numbers are owned by GL2AutomorphicRepresentationsAndTransfer R17.4.18 and only cited here; #3403 conflicts textually (C01).

Source independence: changed passages only; 3 passages compared with 1 source (skinner-2020 §2.1 p.336, §3, §4), none shared beyond forced terms; largest share skinner-2020; the diff adds, removes or reorders no layer, so the arrangement was not compared; bfh-1990 could not be read.

Research link: the headline targets are Theorems A, A′, B, C and E of Skinner (2020), resting on Wan (2020), Bump–Friedberg–Hoffstein (1990) and Burungale–Skinner–Wan (2026); the root numbers now cited are the sign computation of Skinner's §2.1 that fixes the Heegner hypothesis of Theorem B. Rests on skinner-2020 and the README's references.

## Not verifiable

- bfh-1990: settled as uncertified; its text was not read. The change does not touch §4.1.
- The sample targets 0.1, 1.1, 1.2, 1.4, 2.2, 2.3, 4.1, 4.4, 5.1, 5.2 and 5.3 lie outside the changed and affected passages and were not reopened against their sources.

## Source issues

- **Misprint** in skinner-2020 at §2.1, printed p.336: the source says the special representation twisted by the unramified quadratic extension has root number +1; it should be twisted by the unramified quadratic character; affects nothing.

## For the human reviewers

- **Licence.** bsw-2026 (arXiv preprint, 2026) is unpublished; §1.2 of `TauCetiRoadmap/RankOneConverse/README.md` rests the eigenlogarithm nonvanishing on its Theorems 1.1 and 2.3. The change does not touch that section.

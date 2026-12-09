# Review of RankOneConverse (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `6efc72c`. The change withdraws the supplier request for the local base-change root numbers of unramified Steinberg twists and cites GL2AutomorphicRepresentationsAndTransfer R17.4.18 instead. This pull request adds that section, and at this head it states everything the request asked for, plus the case q = 2. Its three values agree with Skinner §2.1 (p.336) and with the sign computations of §§3.1, 4.2, 4.3 and 6.1. Accepted, with one small correction and no format note, neither blocking: the description does not say how this pull request and #3403, which rewrites the same three *Needs:* lines, are to be ordered. One licence question about untouched text remains for the human reviewers. The previous review had no findings to repair.

## C01 — The description does not say that #3403 rewrites the same three *Needs:* lines of this README, or which of the two merges first

Whichever of the two merges second will hit a conflict in `TauCetiRoadmap/RankOneConverse/README.md`. A rebase that simply takes the other side's version of a line would either bring back `gap:squarefree-base-change-signs` or drop SelmerIwasawaCohomology §2.12b. At #3403's head (RationalTwoTorsionTwoConverse), the *Needs:* lines of §§3.1, 4.3 and 6.1 cite SelmerIwasawaCohomology §2.12b and still cite `gap:squarefree-base-change-signs`. That head also keeps the gap in the proof paragraph of §3.1, in §4.2 and in the GL2AutomorphicRepresentationsAndTransfer contract. This pull request rewrites those same *Needs:* lines (lines 233, 313 and 402 here). The description sets out its conflicts with #4811, #4352 and #4629, but not this one, and it never names RankOneConverse.

Text that would be right, added to the notes on other open pull requests: "RankOneConverse is also edited by #3403 (RationalTwoTorsionTwoConverse), on the *Needs:* lines of §§3.1, 4.3 and 6.1. Whichever merges second gets `main` merged in and keeps both changes on those lines: SelmerIwasawaCohomology §2.12b for the quadratic comparison, and GL2AutomorphicRepresentationsAndTransfer R17.4.18 for the local signs. No `gap:squarefree-base-change-signs` remains."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract sentence, line 486, against R17.4.18 | q=3; μ=1 and μ=ξ; K₃=ℚ₃×ℚ₃, ℚ₃(i), ℚ₃(√3) | split (±1)²=+1; unramified (μ∘N)(3)=μ(3)²=1, so −1; ramified −μ(3) = −1 (μ=1), +1 (μ=ξ) | R17.4.18 states exactly these three values, and also allows q=2 | none |
| Independence of the additive character | ψ_a(x)=ψ(ax), central character (μ∘N)² | ε(1/2,π,ψ_a)=ω(a)ε(1/2,π,ψ), with ω=1, so unchanged; split case is a product of two ψ-independent ±1 | holds; R17.4.18 needs a character nontrivial on each factor, implicit here | none |
| R17.4.18's input ε(s,St⊗χ,ψ_E)=−χ(ϖ)q^(1/2−s) | χ=1, q_E=5, s=1/2 and s=0 | L(s,St)=(1−5^(−1/2−s))⁻¹; Frobenius on V/ker N is 5^(1/2); ε(1/2)=−1, ε(0)=−√5 | monodromy factor det(−Φq^(−s)) on V/ker N matches | none |
| Agreement with skinner-2020 §2.1, p.336 | σ and σ⊗ξ at split, inert, ramified ℓ | Skinner: σ −1 (inert or ramified); σ⊗ξ −1 inert, +1 ramified; split +1. R17.4.18: same six values | agree | none |
| 3.1 Theorem B, global sign (*Needs:* changed) | Case I with one ramified St⊗ξ; Case II with two inert; ramified St | (−1)·(+1)=−1; (−1)·(−1)·(−1)=−1; (−1)·(−1)=+1, excluded by B(d) | matches GZAH §8.3 (11a1, ℚ(√−11): ε=+1) | none |
| 4.2 auxiliary field (*Needs:* changed) | alternative (i) ramified St⊗ξ; alternative (ii) with q′ of type St⊗ξ, inert | w(f/K)=−1, w(f)=−1, so ε(f⊗χ_D)=+1 (value branch); inert St⊗ξ gives −1, the same as St | supports "its type need not be untwisted St" | none |
| 4.3 Theorem A (*Needs:* changed) | twist of order 0 | ord L(f/K)=1 gives ord L(f)=1−0=1; for d=2, 1+1=2 | Skinner §3, p.351: same deduction | none |
| 6.1 derivative twist (*Needs:* changed); 6.2 Theorem E | w(f)=+1, w(f/K)=−1 | ε(f⊗χ_D)=−1, derivative branch; then 1−1=0 | Skinner p.352: same, with (iv)′ | none |
| Layer 3 and 6 Dependencies; Layer 4 Dependencies (untouched) | supplier lists against *Needs:* lines | 3.1 and 6.1 cite R17.4.18 and so do Layers 3 and 6; Layer 4's "R17.4" contains R17.4.18 | consistent | none |
| Lean declarations (unchanged) | elaborated types of the 3 declarations | unchanged from merge base; no binder lost | agree with §4.1 | none |

- Source locators checked against the text: 6 in skinner-2020. §2.1, p.336 (lines 293–315); Theorem A, p.330 (line 66); Theorem B, p.331 (lines 104–116, hypotheses (a)–(e) as in §3.1); §2.9, pp.348–349 (lines 762–782); §3, pp.350–351 (lines 848–901); Theorem E, pp.351–352 (lines 913–926). Printed page = file page + 328.
- Library declarations opened at the pin: none needed. The change touches no library claim, and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 4. GL2AutomorphicRepresentationsAndTransfer R17.4.18 at this head ("Root numbers of base-changed unramified Steinberg twists"), whose consumer list names §§3.1, 4.2, 4.3 and 6.1 here and which needs nothing from this roadmap. GrossZagierAndArithmeticHeights §§0.7, 4.2 and 8.3 on main.
- Record: 7 layers at the merge base and 7 at the head; none removed, retitled or added; no heading changed. The only replaced paragraph is a supplier request, now a citation.
- Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. GL2AutomorphicRepresentationsAndTransfer is on main, at merge-order position 109; RankOneConverse is at 411.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/RankOneConverse/Suggested.lean`: exit 0, with two `declaration uses sorry` warnings (lines 69 and 84) and nothing else.
- Changes outside the folder: none beyond the 36 folders that are this pull request's own.
- Declared gaps: `gap:squarefree-base-change-signs` is closed by the citation. The other nine gaps are unchanged.

Downstream use: w(f/K)=−1 in §§3.1, 4.2 and 6.1, 4 clauses: Steinberg local signs → GL2AutomorphicRepresentationsAndTransfer R17.4.18; unramified and split places, and the product formula → GrossZagierAndArithmeticHeights §8.3 with §4.2; base-change against Rankin–Selberg convention → GrossZagierAndArithmeticHeights §0.7; archimedean −1 → GL2AutomorphicRepresentationsAndTransfer R16.3.6 with R17.4.3.

Overlap check: read RankZeroOneBSDPartII, ModularIwasawaMainConjectures, CMRankZeroConverse and RationalTwoTorsionTwoConverse (#3403); nothing shared. RankZeroOneBSDPartII consumes §4.1 here, which the change does not touch. The local base-change root numbers are owned by GL2AutomorphicRepresentationsAndTransfer R17.4.18 and only cited here. #3403 conflicts textually (C01).

Source independence: changed passages only; 3 passages compared with 1 source (skinner-2020 §2.1 p.336, §2.9, §3), none shared beyond forced terms; largest share skinner-2020, 28 of 41 source citations in the body; the diff adds, removes or reorders no layer, so the arrangement was not compared again; bfh-1990 could not be read.

Research link: the headline targets are Theorems A, A′, B, C and E of Skinner (2020). They rest on Wan (2020), Bump–Friedberg–Hoffstein (1990) and Burungale–Skinner–Wan (2026). The local root numbers now cited are the sign computation of Skinner's §2.1, which fixes the Heegner hypothesis of Theorem B. This line rests on skinner-2020 and the README's references.

## Not verifiable

- bfh-1990: settled as uncertified, so its text was not read. The change does not touch §4.1.
- The sample targets 1.1–1.4, 2.1–2.3, 4.1, 4.4, 5.2 and 5.3 lie outside the changed passages and were not reopened against their sources.

## Source issues

- **Misprint** in skinner-2020 at §2.1, printed p.336: the source says it used that the special representation twisted by the unramified quadratic extension has root number +1; it should say twisted by the unramified quadratic character; affects nothing.

## For the human reviewers

- **Licence.** bsw-2026 (arXiv:2603.20886v2, 2026) is an unpublished preprint. §1.2 of `TauCetiRoadmap/RankOneConverse/README.md` rests the eigenlogarithm nonvanishing on its Theorems 1.1 and 2.3. The change does not touch that section.

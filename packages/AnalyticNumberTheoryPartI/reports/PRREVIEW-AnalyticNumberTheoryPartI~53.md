# Review of AnalyticNumberTheoryPartI (pull request #6696 at 7ef63cc)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since the review of `7ef63cc`, and this round reads the pull request's title and description against the head. Every sentence they make about this roadmap is true of the head: no section added, the sign of the norm power in §2.3a corrected, [99] and [117] cited by number, five sections of #3027 held back. The small correction of the previous review (a description written for an earlier head) is repaired. Accepted, with two format notes, neither blocking; one unread book is left to the human reviewers, as before.

## N01 — Untouched text: README, §0.7 *Needs* line (line 165) names ImaginaryQuadraticClassNumber's class-number section "§2.2", while lines 159, 179, 185 and 1340 call it "H2.2"

One label throughout would spare the reader the detour. Carried over from the previous review; nothing in the pull request touches it.

## N02 — The description's "cites Bombieri [99] and Iwaniec–Kowalski [117] by number in §§0.6 and 0.18" reads as if both sections cite both

§0.6 (line 150) cites [99] and [117]; §0.18 (line 481) cites [117] only. The change also widens the reference entry [99] (line 3576) with "§6 (Lemme de Landau–Page and Théorème 13, p. 39)", which the description does not mention. Would read exactly as: "it cites Bombieri [99] in §0.6 and Iwaniec–Kowalski [117] in §§0.6 and 0.18 by number, adds the §6 locators to the entry [99], and adds [117] to the references."

## Previous findings

The previous report has no finding (R); its other remarks are accounted for here.

- C01 — repaired: the description now reads "AnalyticNumberTheoryPartI adds no section. It corrects the sign of the norm power in §2.3a's idelic form of an algebraic Hecke character, `χ₀=χ₀,u|·|^(−σ)` …"; the sentence on dropped effectivity is gone.
- N01 — not repaired: line 165 still has "ImaginaryQuadraticClassNumber §2.2" against "H2.2" elsewhere; untouched text, N01 above.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §2.3a (line 1283), `χ₀=χ₀,u‖·‖^(−σ)`, as the description states it, against `χ(𝔭_v)=ω_v(ϖ_v)` | prime `𝔭`, `‖ϖ‖=N𝔭^(−1)` | `χ₀(𝔭)=χ₀,u(𝔭)N𝔭^σ`, so `L(s,χ₀)=L(s−σ,χ₀,u)`; completion at `s+t` is `Λ_H(χ₀,u,s+t−σ)`, as written | true |
| B | same, against LFunctions Convention 10 and §6.3 on `main` | `K=ℚ`, `χ₀=N^m` | LFunctions: `‖·‖^(−m)`, ideal-side shift `m`; here `χ₀,u=1`, `σ=m`, `L(s)=ζ(s−m)` on both sides | description's "matches the ideal-side shift of LFunctions Layer 6" holds |

The rows for the untouched statements stand as in the previous review, of `7ef63cc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.3a, the bullet the description names | LFunctions Layer 6, ideal-side shift | yes, on `main` (Convention 10, README line 141; §6.3) | yes: `χ=χ_u N^σ` on ideals, `‖·‖^(−m)` has ideal-side shift `m` | rows A–B |

- Description against the head, sentence by sentence for this roadmap: 9 claims checked. Folder diff against `main` is 9 lines of `README.md` (lines 150, 481, 1283, 3576, 3594), no heading and no Lean declaration added or removed; the pull request changes 9 files in five roadmap folders and none outside them; three roadmaps gain sections (2+1+1=4), matching the title.
- "RieszSumsOverPrimesAndExceptionalZeros and RiemannHypothesisStatementsAndConsequences own those statements on `main`": both are on `main` under `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/`, with 1.4g and 1.7b (README lines 177, 503) and §§9.4–9.5 (lines 677, 801).
- "The sections §§1.4e, 1.6a, 1.7a, 1.7b and 2.42a of #3027": the head of #3027 has those five headings in this roadmap's README; this head has none of them.
- Other open pull requests on this folder: #3027 conflicts in this README; the description states the order (this part first, then `main` merged into #3027). #5417 and #6714 merge cleanly. No id dropped on either side.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 63 warnings, each `declaration uses sorry`; no error.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is about form and is not raised. Dependency check: `depcheck: 42 roadmaps, 153 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Seeded sample: none of the fifteen targets lies in changed text (the folder did not change); not re-read.
- Source locators: none re-read this round; the five of the previous review stand.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, SieveMethodsAndPrimePatterns, ExplicitNumberFields; nothing shared by the change (it adds no statement; the estimate with the exceptional term and the repulsion stay with RieszSumsOverPrimesAndExceptionalZeros 1.4g and 1.7b, as on `main`).

Source independence: changed passages only; no passage changed since `7ef63cc`, so none compared this round. The previous review compared 4 passages with 2 sources (`bombieri1987`, `bennettsiksek2020`), none shared; largest share in the changed text Bombieri [99], 2 of 5 locators. Contents not compared: no layer is added, removed or reordered. Iwaniec–Kowalski [117] could not be read.

Research link: §§0.6 and 0.18 are the Landau–Page theorem and the character prime-number estimate in the forms Bennett–Siksek (2020) use, strengthened by the exclusion of Landau–Siegel zeros of [109]; §2.3a is Hecke's continuation for idele-class characters (Neukirch, Chapter VII), consumed by the roadmaps on automorphic and p-adic L-functions. Rests on the README and `bennettsiksek2020`.

## Not verifiable

- Iwaniec–Kowalski [117], Theorems 5.26 and 5.27: an AMS book, no legal text held; the locators rest on Bennett–Siksek's attribution (arXiv text of [47]).
- Neukirch [98], Chapter VII §§6–8, the source line of §2.3a: a Springer book, not held; untouched text.
- The description is quoted to the reviewer up to its generated merge-order block; its statements about the other four folders are for their own reviews and were not checked here.

## Source issues

- none

## For the human reviewers

- Not tested: Iwaniec–Kowalski [117], the one source this change adds to the references, is cited by theorem number with no text held (README line 3594); its two locators rest on Bennett–Siksek's attribution.

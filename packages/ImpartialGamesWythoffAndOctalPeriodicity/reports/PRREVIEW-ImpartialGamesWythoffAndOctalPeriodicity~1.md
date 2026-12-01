# Review of ImpartialGamesWythoffAndOctalPeriodicity (pull request #3374 at 2bc9a1d)

**Verdict:** accepted

**Summary.** Accepted: every stated theorem, Check and worked example was recomputed on an independent exact mirror of the Lean definitions and holds, the proof routes of 1.1–4.4 were read step by step and are complete, and the Lean statements say what the README says. There are no findings; one small correction (the link for Ferguson's notes goes to another person's course page) and two format notes, none blocking. Ferguson's notes, the source cited most, could not be read legally, so its six locators are unverified; that, the scope question and the outside formalisations are left to the human reviewers.

## C01 — The reference link for Ferguson's notes points to a copy on a third party's course page

In the References (first entry, lines 494–499) the PDF link for Ferguson's *Impartial Combinatorial Games* is a file under a Carnegie Mellon course directory (class 15-859, Fall 2001), not a page of the author or a publisher. A reader who follows it reads a copy whose right to be there the roadmap cannot vouch for, and the six locators into these notes (§2.5, §2.6 Exercise 7, §3.2, §4.2 Theorem 2, §4.4 items 1 and 2 with Table 4.1) then rest on that copy's numbering. The author's own UCLA address for the file no longer answers, so the smallest change is to keep the bibliographic entry and its section locators and drop the link, or to cite the published form of the notes (T. S. Ferguson, *A Course in Game Theory*, World Scientific, 2020, Part I) with its numbering if you can check it.

## N01 — Three works are cited by author and year only

Moore 1910 (2.2), Wythoff 1907 (3.1) and Dress, Flammenkamp and Pink 1999 (3.3) appear in the layers but not in the References, so a reader cannot find them. A line each would do; the third is A. Dress, A. Flammenkamp, N. Pink, Additive periodicity of the Sprague–Grundy function of certain Nim games, Adv. in Appl. Math. 22 (1999), 249–270 (as listed in *Wythoff visions*, reference [25]).

## N02 — The module docstring of `Suggested.lean` does not say what the file is

It would read more usefully with the usual sentences: that the roadmap is the README and this file states its headline theorems against the pinned libraries, and that all of them are statable at the pins (none is omitted). One line of the README's *Prior formalization* paragraph (the `pPositions_unique` sentence) also runs past 100 characters.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.1 Grundy and P-position characterization | route read; Nim plus `ω` Check; empty option set | `G.grundy x ≤ h x` so complement nonempty; at `ω` options take every `n`, no `f(ω) ∈ ℕ` works; terminal gives `sInf univ = 0` | holds |
| 1.2 heap Sprague–Grundy | Nim `{3,5,6}`; zeros in the multiset; octal and Lasker one-heap recursions used below | `3^5^6 = 0`; `g(0)=0` so empty heaps contribute `0`; `t^g(n) < g(n)` step checked on bits | holds |
| 2.1 misère Nim | all multisets of ≤ 4 heaps with sizes 0..6 (zeros included); `{1,1}`; empty and all-zero positions | recursion and right side agree on all; `{1,1}` not P, `{1,0}` P; terminal: false on both sides | holds |
| 2.2 Moore | 0..4 heaps, sizes < 6, `k = 0..4` (incl. `k = 0`, `k ≥` heaps, no heaps); `(1,1,1)`, `k = 2` | P-set by recursion equals column counts ≡ 0 mod `k+1` in every case; `(1,1,1)`: count 3, P | holds |
| 2.3 Lasker | `n ≤ 59` (`k ≤ 13`); position `2,5,7` | values `4k+1, 4k+2, 4k+4, 4k+3` throughout; `2^5^8 = 15`, after split `2^5^(1^6) = 0` | holds |
| 3.1 Wythoff | grid `x ≤ 300`, `y ≤ 12`; `n = 0` | zero set equals Beatty pairs and transposes; `(0,0)` from `n = 0`; `n ≤ 4`: (0,0),(1,2),(3,5),(4,7),(6,10) | holds |
| 3.2 row bounds | same grid; `G(1,1)`, `G(2,1)` | both bounds hold everywhere; `G(1,1) = 2 = 1+1`; `G(2,1) = 0`, `2 = 0+2` | holds; Landman lines 50–64 |
| 3.3 additive periodicity | rows `y ≤ 7` to `x = 300`; row 1, row 3 prefixes | periods 1, 3, 3, 6, 12, 24, 12, 24 from `x₀` = 0, 0, 0, 8, 9, 27, 37, 92; row 1 `1,2,0,4,5,3,…`; row 3 `3,4,5,6,2,0,1,9,10,12,8,7` | holds; route's state argument checked |
| 4.1 Guy–Smith | all 585 codes of length ≤ 3, `n₀ = 1..7`, `p = 0..8`, to `n = 240`; code `0.4`, `n₀ = 0` | no hypothesis-true, conclusion-false case with `n₀ ≥ 1`; `0.4`: `g = 0,0,0,1`, fails at `n₀ = 0` | holds; Siegel line 339 has `n₀ > 0`, `p > 0` |
| 4.2 no-split bound | all 341 codes with digits < 4, length ≤ 4 (incl. empty code); `[3,3,3]`; `[1]` | some `(n₀, p)` with `n₀ + p ≤ (k+1)^k + 1` in every case; `n mod 4`; `[1]`: `0,1,0,0,…` needs `n₀ + p = 3 = 2¹ + 1` | holds |
| 4.3 Kayles | `n ≤ 400` | period 12 on 71..380; `g(70) = 6`, `g(82) = 2`; block `7,4,1,2,8,1,4,7,2,1,8,2`; no `q ∈ {1,2,3,4,6}` with `g(71+q) = g(71)`; eventual periods 12, 24, 36 | holds |
| 4.4 Dawson's Kayles | `n ≤ 400` | period 34 on 53..360; `g(52) = 2`, `g(86) = 9`; `g(53), g(54), g(55), g(70) = 3, 3, 0, 1`; eventual periods 34, 68; prefix matches Siegel lines 313–315 | holds |
| `IsMisereP` definition | terminal position; wrong model "terminal is P" | terminal: no option, so false (player to move wins); the wrong model would make `{1}` non-P, contradicting 2.1 at one heap of size 1 | determined |
| `octal` move rule | Siegel Def. 2.3 (line 321); trailing zero digit; ordered pairs | bits 0, 1, 2 = whole heap, one heap left, two heaps left on both sides; digit 0 gives no `j`-move; `(a, 0)` only with `a > 0` | agrees |

- Source locators checked against the text: 9 (Siegel Def. 2.3, Thm 2.4, its proof, Figure 4, examples; Landman Lemmas 1, 2, §3; *Wythoff visions* Thm 2 and §6.1); 6 Ferguson locators not readable.
- Library declarations opened at the pin: `Irrational.beattySeq_symmDiff_beattySeq_pos` (`Mathlib/NumberTheory/Rayleigh.lean:177`), `Real.holderConjugate_iff` (`Mathlib/Basic/Real/ConjExponents.lean:181`), `Real.goldenRatio_sq`, `Real.one_lt_goldenRatio`, `Real.goldenRatio_irrational` (`Mathlib/NumberTheory/Real/GoldenRatio.lean:82, 95, 119`), both pigeonhole lemmas (`Mathlib/Data/Fintype/Pigeonhole.lean:47, 75`), `Nat.sInf_mem`, `Nat.sInf_le`, `WellFounded.fix_eq`, `Nat.gcd_rec` (by `#check`); all as the README states them.
- Cross-roadmap citations: none made. Pinned Mathlib (with Archive and Counterexamples) and Tau Ceti searched for Grundy, nimber, Sprague, Wythoff, Beatty: only `Mathlib/NumberTheory/Rayleigh.lean`.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (12). Signatures of all 22 declarations compared with the README: no lost binder, generality equal. One-tactic probe (`rfl`, `simp`, `simp_all`, `infer_instance`, `decide`): none of the 12 theorems closes.
- Headlines (Wythoff, row periodicity, Guy–Smith with Kayles and Dawson's Kayles, misère Nim, Moore; also Lasker, the no-split bound, and the foundations 1.1, 1.2): all stated; none forced through a stand-in.
- The pull request's title and description agree with the head (12 theorems, 10 definitions, no supplier roadmap).

Overlap check: the three closest-roadmap lists are empty; a search of main and the open heads for Grundy, Wythoff, nim-sum, octal and combinatorial games finds only SturmianWordsAndThreeDistances citing Mathlib's Beatty sequences; nothing shared.

Source independence: 7 passages compared with 3 sources (Siegel, Landman, Wythoff visions), none shared; largest share Ferguson's notes, 6 of 15 locators; contents not compared with Ferguson (text and table of contents unreadable); from the section numbers the README cites (§3.2, §4.2, then §2.5, §2.6, §4.4) the layer order is not that source's order.

Research link: Layer 4 is the periodicity theorem of Guy and Smith as stated in Siegel's misère-quotient lectures (2006); 3.3 is the theorem of Dress, Flammenkamp and Pink (1999) by Landman's route (2002), surveyed in Duchêne et al. (2017). Rests on the README's sources, read here.

## Not verifiable

- Ferguson's notes (§2.5, §2.6 Exercise 7, §3.2, §4.2 Theorem 2, §4.4 items 1–2 and Table 4.1): the author's UCLA address returns 404 and the linked copy is on a third party's page, so the locators for 1.1, 1.2, 2.1, 2.2, 2.3 and part of 4.3 were not read; the statements themselves were checked by computation and by reading the routes.
- Moore 1910, Wythoff 1907, Dress–Flammenkamp–Pink 1999: cited for attribution only; not read.
- The statements about outside Lean repositories in *Prior formalization* (declaration names, commits, what each covers): not checked; they are not pinned libraries.

## Source issues

- **Misprint** in Landman 2002 at Abstract and §3, pp. 383 and 385: the source says the machine has little-o of n² bits of state, built from little-o of n sets of little-o of n bits; it should be big-O in each place; affects nothing.

## For the human reviewers

- Scope: the subject is combinatorial game theory (Nim variants, Wythoff's game, Kayles). The source cited most is unpublished class notes (Ferguson, 6 of 15 locators); the Wythoff and octal results are stated in MSRI Publications volumes and Siegel's arXiv lectures.
- Licence: the README's link for Ferguson's notes (References, first entry) is a copy on a Carnegie Mellon course page, not the author's page; see C01.
- Not tested: Ferguson's notes could not be read, so the wording and arrangement checks were not made against the source with the largest share of locators.
- Licence: the README names five outside Lean developments (one under a notice restricting machine-learning use) and says nothing is taken from them; `Suggested.lean` was not compared with those repositories.

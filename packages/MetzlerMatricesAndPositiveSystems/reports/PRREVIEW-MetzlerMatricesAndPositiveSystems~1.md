# Review of MetzlerMatricesAndPositiveSystems (pull request #4784 at 74df76e)

**Verdict:** accepted

**Summary.** Accepted: no finding. All twelve theorems and the three definitions of Layer 5 were recomputed on degenerate and small instances and every route was re-derived; `Suggested.lean` elaborates with `sorry` as its only warning, and the supplier sections it cites exist as cited. There are three small corrections and three format notes, none blocking. One thing is left to the human reviewers: Bullo's book, which carries most of the locators, could not be read from a legal copy, so its theorem numbers, pages and the reported misprint are unchecked.

## C01 — The References give edition 1.6 of Bullo's book at an address that now serves edition 1.7

A reader who follows the reference to check a locator opens a different edition, and theorem numbers and pages of Chapter 10 need not agree. The author's page at the address in the References (line 720) announces "Edition 1.7, Apr 1, 2024" and offers that PDF; edition 1.6 appears there only in the revision history.

Either check the Chapter 10 numbering against edition 1.7 and cite that edition, or keep edition 1.6 and say in the reference that the page now serves a later edition whose numbering may differ.

## C02 — The comparison theorem of 4.1 carries the names Kamke and Müller, but no reference states it

The locator of 4.1 (lines 397–400) points to Angeli–Sontag for the quasimonotonicity condition and says the comparison itself "and its proof are written here". That is accurate: their Theorem 1 characterises monotone systems (solutions compared with solutions) through conditions (2)–(3), conditions (4) and (6) are its orthant form, and Proposition 3.3 is the derivative test; none of them compares a sub-solution with a super-solution. So the one theorem of Layer 4 has no source in which a reader can find it stated.

The route given is complete and I checked it step by step, so nothing is unsupported. A reference for the statement itself would still help: a textbook statement of the comparison theorem for quasimonotone fields with differential inequalities (Walter's *Differential and Integral Inequalities* and Smith's *Monotone Dynamical Systems* are the usual ones; I did not open either, so no locator is offered).

## C03 — The Dependencies paragraph of Layer 5 names Layers 1–2, which no target of the layer uses

An implementer reading "Layers 1–2 (through 5.2)" (line 547) would wait for the Metzler–Hurwitz theorem before starting the trap theorem. The `*Needs:*` lines of 5.1, 5.2 and 5.3 list none of 1.1–2.5, and the routes agree: 5.2 uses Gershgorin's theorem, ReducibleNonnegativeMatrices 4.1 and two Tau Ceti Perron–Frobenius lemmas; 5.3 uses 5.2 and ReducibleNonnegativeMatrices 3.1, 3.3 and 4.1.

Drop "Layers 1–2 (through 5.2)" from that paragraph, or say what is taken from them.

## N01 — A Conventions sentence describes Tau Ceti after the pinned commit

"Tau Ceti main (after the pinned commit) has `Matrix.IsMetzler` …" (lines 51–55) is true only on the day it was written and cannot be checked at the pin. What holds at the pin, and can be said timelessly, is that the pinned Tau Ceti has no Metzler, reachability, Hurwitz or Schur-stability declaration (I searched it), which is why the definitions are copied.

## N02 — Two slips in the routes

In 2.2 (lines 216–218) "listing `R` first, `−M` is block lower triangular" is right, but Mathlib's `Matrix.BlockTriangular M b` asks for `M i j = 0` when `b j < b i`, so the cited lemma applies with `R` given the larger label. In 4.1 (line 402) "`t ↦ max (s, 0)²`" should read `s ↦ max (s, 0)²`.

## N03 — Unused section variables and opens in `Suggested.lean`

The section copied from LinearSystemsAndControl declares `{K : Type*} [Field K]`, `m`, `p` and their instances (lines 57–58), and line 27 opens `Filter` and `Topology`; none is used in the file.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 dominant eigenvalue | `[[0,1],[0,0]]`; `[[a]]`; `[[0,−1],[1,0]]` | `r=0`, `v=(1,0)`, `w=(0,1)`; `r=a`; eigenvalues `±i`, none real | holds; strictness: `Re μ+γ ≤ ‖μ+γ‖ ≤ ρ`, equality forces `μ=r` |
| 1.2 irreducible case | `[[−1,1],[1,−1]]`; zero `2×2`; `[[a]]` | `r=0`, `v=w=(1,1)`, other root `−2`; double root `0`; `r=a` simple | holds; `B=M+γ1` irreducible in Mathlib's sense via loops |
| 2.1 seven conditions | `[[−1,1],[0,−1]]`; `[[0,1],[1,0]]`; `[[1,−2],[−2,1]]`; empty | `−M⁻¹=[[1,1],[0,1]]`, `Mξ=ηᵀM=(−1,−1)`, `−S=[[1,−1/2],[−1/2,4]]`, det `15/4`; (ii),(vii) fail; `−M⁻¹=(1/3)[[1,2],[2,1]]`, eigenvalue `3`; all seven true | holds; (vi) in Lean matches |
| 2.2 sign pattern | `[[−1,1],[0,−1]]`; `[[−2,1],[1,−2]]`; `i=j` | entries `(0,1)=1`, `(1,0)=0`; `(1/3)[[2,1],[1,2]]`; diagonal `≥ γ⁻¹` | holds; direction `i→j` is `M a b>0`, as `LeadsTo` |
| 2.3 discrete time | `[[0,1],[1/4,0]]`; `[[1/2,1],[0,1]]`; `[[−2]]` | eigenvalues `±1/2`, `Aξ=(1,1/2)<(2,1)`; `(Aξ)₂=ξ₂`; `(1−A)⁻¹=1/3`, modulus `2` | holds; agrees with Rantzer (2.1)–(2.4) |
| 2.4 Schur complement | `[[−1,2],[2,−1]]`; `[[−3,2],[2,−3]]`; `D` singular; empty `p` | `−1+4=3`, eigenvalues `1,−3`; `−3+4/3=−5/3`, eigenvalues `−1,−5`; both sides false; `B D⁻¹ C=0` | holds, junk inverse included |
| 2.5 leading minors | `[[−1,2],[2,−1]]`; `[[−1,4],[−1,1]]`; `k=0,1` | minors `1,1,−3`; trace `0`, det `3`, eigenvalues `±i√3`, minors `1,1,3`; empty det `1`; `−a>0` | holds; negative control valid |
| 3.1 positive systems | `M=[[0,−1],[0,0]]`, `x₀=(0,1)`; `M=0,B=(−1),u=1`; `m` or `n` empty | `x=(−t,1)`; `x=−t`; both sides true | holds; test solutions exist on `[0,∞)` |
| 3.2 static gain | `A=(−1)`; `[[−1,1],[0,−1]]`, `s=i`; `D=(−1)` | `1/‖s+1‖≤1`; moduli `1/√2,1/2,0,1/√2` vs `1,1,0,1`; `G(0)=0`, `‖G(i)‖=1/√2` | holds; `(−A)‖R‖≤1` then multiply by `−A⁻¹≥0` |
| 4.1 comparison | `f=(−a₂,0)`; linear `M a`; `T≤0`; `f` discontinuous in `t` | `y=(−t,1)`, `y₁<x₁`; quasimonotone iff Metzler; vacuous or `x 0≤y 0`; route never uses continuity in `t` | holds; `E'≤2L√(card n)·E`, `E(0)=0` |
| 5.1 definitions | `[[−1,0],[1,0]]`; `[[−2,1],[1,−1]]`; order on classes at the pin | column sums `0,0`, `{2}` final; sums `−1,0`, one class; `mk a ≤ mk b` iff path `a→b` | `IsMax` is "final"; arrows of `Cᵀ` are flows |
| 5.2 stability | same two; closed system; empty | eigenvalues `−1,0`; `(−3±√5)/2`; `1ᵀC=0`; all three conditions true | holds; disc `‖μ+c‖≤c` gives `Re μ≤0`, equality only at `0` |
| 5.3 traps | `[[−1,0],[1,0]]`; `0` on two; `[[−1,0,0],[1,0,0],[0,0,0]]`; `[[0,1],[0,−1]]`; empty | `X(X+1)`, 1 trap; `X²`, 2; `X²(X+1)`, 2; `X(X+1)`, 1, `ker=⟨(1,0)⟩`; charpoly `1`, 0 | holds; basic class iff simple trap, traps incomparable so index 1 |

- Source locators checked against the text: 9 (Rantzer: Proposition 1 (1.1)–(1.5) at Rantzer2014 line 126, Proposition 2 at line 259 on printed p. 3, proof of Theorem 3 at line 313, proof of Theorem 4 at line 430, §VI definition at line 842; Angeli–Sontag: Theorem 1 at AngeliSontag2003 line 209, §3.1 (4) and (6) at lines 223 and 228, Proposition 3.3 at line 245, Corollary 3.4 at line 312).
- Library declarations opened at the pins: 36 (25 Mathlib, 11 Tau Ceti), each in the file the supplier contracts name; `Quiver.StronglyConnectedComponent.mk_le_mk` confirms the direction of the order; the pinned Tau Ceti has no `IsMetzler`, `LeadsTo`, `IsHurwitz` or `IsSchurStable`.
- Cross-roadmap citations resolved: ContinuousTimeMarkovChains 1.1, 1.2, 4.2; LinearSystemsAndControl 5.1, 5.2; RegularSplittingsAndMMatrices 1.3, 2.3; FiniteDifferenceStabilityAndMethodOfLines 1.3; ConesOfRankKAndMonotoneFlows 4.2 (all on main); ReducibleNonnegativeMatrices Conventions, 3.1, 3.3, 4.1 and VonNeumannExpandingEconomy, RouthHurwitzAndStablePolynomials (open, new roadmaps). The eight copied definitions agree with their owners' bodies.
- Elaboration: `Suggested.lean` exits 0 with 12 warnings, all `sorry`. One-tactic probe (`simp`, `rfl`, `infer_instance`, `simp` with the definitions unfolded) on a copy: none of the 12 theorems closes. `#check` of all 22 signatures compared with the README: the dropped binders are `Fintype`/`DecidableEq` instances the definitions do not use; no hypothesis is lost.
- Dependency check: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`. The automatic checks all passed.
- Headline theorems: all of 1.1–5.3 are stated in `Suggested.lean`; none is declared not statable. No padding found.
- Downstream use: Metzler–Hurwitz theorem (Summary), 4 clauses: Metzler → `IsMetzler` (ContinuousTimeMarkovChains 1.1); Hurwitz → `IsHurwitz` (LinearSystemsAndControl 5.1); inverse → Mathlib `Matrix.inv`; positive definite → Mathlib `Matrix.PosDef`.
- Downstream use: positivity of `x' = M x + B u` (Summary; ContinuousTimeMarkovChains 1.2 names positive linear systems as its consumer), 4 clauses: solution on `[0, ∞)` → Mathlib `HasDerivWithinAt`; continuous input → `Continuous`; Metzler → `IsMetzler`; `B ≥ 0` → entrywise. Downstream use: trap theorem (Summary), 4 clauses: compartmental → 5.1; classes and final → ReducibleNonnegativeMatrices Conventions with `IsMax`; multiplicity → `Polynomial.rootMultiplicity`; semisimple → `Module.End.maxGenEigenspace`.

Overlap check: read ReducibleNonnegativeMatrices, VonNeumannExpandingEconomy, RouthHurwitzAndStablePolynomials, LinearSystemsAndControl, HartmanGrobmanTheorem, ContinuousTimeMarkovChains, RegularSplittingsAndMMatrices, BrauerOvalsAndMinimalGersgorinSets; shared objects and owners: Metzler matrices, `LeadsTo` and the sign of the exponential (ContinuousTimeMarkovChains), Hurwitz and Schur stable matrices and the Lyapunov inequality (LinearSystemsAndControl), the Neumann criterion (RegularSplittingsAndMMatrices), classes and the multiplicity and index of the spectral radius (ReducibleNonnegativeMatrices); each is cited here, none restated. No other roadmap states compartmental matrices, the Kamke condition or the leading-minor test.

Source independence: 10 passages compared with 2 sources (Rantzer, Angeli–Sontag), none shared beyond formulas the mathematics forces; largest share Bullo2022, 12 of 17 locators; contents compared with Bullo2022: not read (no legal copy), by the theorem numbers the README cites Layer 2 draws on Theorems 10.3 and 10.14 and Lemmas 10.17–10.18 together and Layer 4 on another source, so no one-to-one run.

Research link: Layer 2 and 3.2 are the stability characterisations and positive dominance of Rantzer (2014), Propositions 1–2 and §VI; Layer 4 is the cooperativity condition of Angeli and Sontag (2003), §3.1; Layer 5 is the trap theorem attributed in the README to Jacquez and Simon (1993). Rests on the two papers read and the README's References.

## Not verifiable

- Bullo, *Lectures on Network Systems*, Chapter 10 (Theorems 10.2, 10.3, 10.6, 10.11, 10.14, Definition 10.9, Lemmas 10.17, 10.18, pp. 169–181): the locators of 1.1, 1.2, 2.2, 2.4, 2.5, 3.1, 5.1, 5.2, 5.3 and part of 2.1. The author's page is readable but links the PDF only through a file-sharing link that is not an author's page; no other legal copy was found. The statements themselves were checked independently of the book.
- The misprint the README reports in Bullo's Lemma 10.17 (`A − d b cᵀ` for `A − d⁻¹ b cᵀ`): same reason. The corrected formula is the right one (`−3 + 4/3 = −5/3` in the Check of 2.4).
- Jacquez and Simon, SIAM Review 35 (1993): cited in the References without a locator; not opened.
- What Tau Ceti contains after the pinned commit (Conventions, lines 51–55; the pull request's description): outside the pin.
- The PaperLib and MCMC credits beyond the four PaperLib files opened at the cited commit (`MetzlerStability.lean`, `MetzlerSpectral.lean`, `QuasimonotoneComparison.lean`, `MMatrixMinor.lean`, in which the eight declarations named for them are present).

## Source issues

- **Gap** in Rantzer2014 at the proof of Proposition 2, printed p. 3: the source says the first step of its chain, `Bᵀ P B ξ < Bᵀ P ξ`, is strict; it should be `≤` (for `B = 0` both sides vanish), strictness entering at the next step `Bᵀ z < z`; affects nothing.

## For the human reviewers

- **Not tested.** Bullo's book carries 12 of the README's 17 source locators and 9 of the 13 sampled targets; no legal copy could be read, so wording and arrangement were not compared with it (`TauCetiRoadmap/MetzlerMatricesAndPositiveSystems/README.md`, References).
- **Licence.** The README (lines 577–646) says the roadmap restates results proved in PaperLib (google-deepmind/formal-papers, Apache-2.0, commit `91adefe`) and credits or4nge19/MCMC; in the four PaperLib files opened, names, binders and statement shapes differ from `Suggested.lean`.
- **Scope.** The main source is a self-published textbook (Bullo, Kindle Direct Publishing); the refereed sources are Rantzer (2014), Angeli–Sontag (2003) and Jacquez–Simon (1993). Subject: positive linear systems, classified `math.OC`.
- **Licence.** Bullo's page states a CC BY-SA 4.0 licence for the book's figures archive; the licence of the book text was not read.

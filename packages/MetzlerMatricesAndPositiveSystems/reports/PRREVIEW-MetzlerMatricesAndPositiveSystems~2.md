# Review of MetzlerMatricesAndPositiveSystems (pull request #4784 at 5358b9c)

**Verdict:** accepted

**Summary.** Accepted: no finding. The move to Tau Ceti's own `Matrix.IsMetzler`, `Matrix.LeadsTo` and `Matrix.IsIrreducibleGenerator` leaves every statement true: all twelve theorems were recomputed on small and degenerate instances and on 7000 random exact matrices, `Suggested.lean` elaborates at the new pins with `sorry` as its only warning, and every cited library declaration and supplier section exists and says what is used. There is one small correction and one format note, neither blocking. Left to the human reviewers, as before: Bullo's book, which carries most of the locators, could not be read from a host the project recognises.

## C01 — Two route steps prove by hand what the pinned Tau Ceti already states

An implementer following the routes of 1.1, 1.2 and 2.1 would re-prove the passage from a Metzler matrix to a nonnegative one, although the file the roadmap now imports has it. In the route of 1.2 (lines 109–112) the irreducibility of `B = M + γ 1` is argued from chains and loops; at the pin, `Matrix.isIrreducible_iff_isIrreducibleGenerator` and `Matrix.IsMetzler.isIrreducible_one_add_inv_smul_iff` (`LinearAlgebra/Matrix/Communication.lean`, both for an index type with at least two elements) give exactly this equivalence, and `Matrix.one_add_inv_smul_nonneg_iff` in the same file and `Matrix.isMetzler_iff_exists_add_smul_one_nonneg` (`LinearAlgebra/Matrix/Metzler.lean`) give the nonnegativity of the shifted matrix used in 1.1, 2.1, 2.2 and 5.2.

Naming these declarations in the routes and in the list "From Tau Ceti" would be enough; the one-index case of 1.2, which the two irreducibility lemmas exclude, stays as the route has it.

## N01 — Unused section variables in `Suggested.lean`

The section holding `IsHurwitz` and `IsSchurStable` still declares `{K : Type*} [Field K]`, `m`, `p` and their `Fintype` instances (line 39); nothing in the file uses them.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 dominant eigenvalue | `[[0,1],[0,0]]`; `[[0,−1],[1,0]]`; `[[a]]` | `r=0`, `v=(1,0)`, `w=(0,1)`; charpoly `X²+1`, roots `±i`; `r=a` | holds; `Re μ+γ ≤ ‖μ+γ‖ ≤ ρ`, equality forces `μ=r` |
| 1.2 irreducible case | `[[−1,1],[1,−1]]`; zero `2×2`; one index | roots `0,−2`, `v=w=(1,1)`; double root `0`, not a generator; `LeadsTo` reflexive so generator | holds |
| 2.1 seven conditions | `[[−1,1],[0,−1]]`; `[[0,1],[1,0]]`; `[[1,−2],[−2,1]]`; empty; 4000 random | `−M⁻¹=[[1,1],[0,1]]`, `Mξ=ηᵀM=(−1,−1)`; `−M⁻¹=[[0,−1],[−1,0]]`; `(1/3)[[1,2],[2,1]]`; all seven true; (i)⇔(ii) 0 failures | holds |
| 2.2 sign pattern | `[[−1,1],[0,−1]]`; `[[−2,1],[1,−2]]`; 2581 random Hurwitz Metzler | entry `(0,1)=1`, `(1,0)=0`, `M 0 1>0`; `(1/3)[[2,1],[1,2]]`; pattern equals closure of `a≠b, M a b>0`, 0 failures | holds; direction matches `Matrix.LeadsTo` |
| 2.3 discrete time | `[[0,1],[1/4,0]]`; `[[1/2,1],[0,1]]`; `[[−2]]`; `A=0` | roots `±1/2`, `Aξ=(1,1/2)<(2,1)`; `(Aξ)₂=ξ₂`; `(1−A)⁻¹=1/3`, modulus `2`; `d` arbitrary | holds; route uses `≤` where Rantzer's chain is strict |
| 2.4 Schur complement | `[[−1,2],[2,−1]]`; `[[−3,2],[2,−3]]`; every split of 4000 matrices, empty blocks, singular `D` | `−1+4=3`; `−3+4/3=−5/3`; both sides agree, 0 failures (junk inverse `0`) | holds |
| 2.5 leading minors | `[[−1,2],[2,−1]]`; `[[−1,4],[−1,1]]`; `k=0`; 4000 random | minors `1,1,−3`; charpoly `X²+3`, minors `1,1,3`; empty det `1`; 0 failures | holds; negative control valid |
| 3.1 positive systems | `M=[[0,−1],[0,0]]`, `x₀=(0,1)`; `M=0`, `B=(−1)`, `u=1`; `m` empty | `x=(−t,1)`; `x=−t`; `B≥0` vacuous, statement reduces to `B=0` case | holds |
| 3.2 static gain | `A=(−1)`; `[[−1,1],[0,−1]]`, `s=i`; `D=(−1)` | `1/‖s+1‖≤1`; moduli `1/√2,1/2,0,1/√2` vs `1,1,0,1`; `G(0)=0`, `‖G(i)‖=1/√2` | holds; `(−A)‖R‖≤1`, multiply by `−A⁻¹≥0` |
| 4.1 comparison | `f=(−a₂,0)`; linear `M a`; `T≤0` | `y=(−t,1)`, `y₁<x₁`; quasimonotone iff Metzler; interval empty or `{0}` | holds; `E'≤2L√(card n)·E`, `E(0)=0` |
| 5.1 definitions | `[[−1,0],[1,0]]`; `[[−2,1],[1,−1]]` | column sums `0,0`, `Cᵀ 0 1=1` so `0→1`, `{2}` final; sums `−1,0`, one class | arrows of `Cᵀ` are flows; `IsMax` is final |
| 5.2 stability | same two; closed system; 3000 random, sizes 0–5 | charpoly `X²+X`; `X²+3X+1`, roots `(−3±√5)/2`; `1ᵀC=0`; three conditions agree, nonzero roots stable, 0 failures | holds |
| 5.3 traps | `[[−1,0],[1,0]]`; `0` on two; `[[−1,0,0],[1,0,0],[0,0,0]]`; `[[0,1],[0,−1]]`; empty; 3000 random | `X²+X`, 1 trap; `X²`, 2; `X³+X²`, 2; `X²+X`, 1; charpoly `1`, 0; multiplicity = traps = nullity, 0 failures | holds |

Earlier remarks at `74df76e` (no findings; three small corrections, three format notes). The edition of Bullo's book: repaired ("which serves a later edition, whose numbering may differ"). A reference stating the sub/super-solution comparison of 4.1: not added; the locator says accurately that it "and its proof are written here", so it is not raised again. Layers 1–2 in the Dependencies of Layer 5: repaired (the paragraph now lists ReducibleNonnegativeMatrices and Tau Ceti only). The sentence about Tau Ceti after the pin: repaired (the Conventions cite the pinned declarations). The two slips in the routes of 2.2 and 4.1: repaired ("with `R` given the larger label", "`s ↦ max (s, 0)²`"). Unused variables: the `open` line is gone, the variables remain (N01).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousTimeMarkovChains 1.1 | yes, on main | yes | same three notions as the pinned `Matrix.IsMetzler`, `Matrix.LeadsTo`, `Matrix.IsIrreducibleGenerator` |
| Conventions, 2.1, 2.3 | LinearSystemsAndControl 5.1 | yes, on main | yes | `IsHurwitz`, `IsSchurStable` bodies identical to the copies |
| 2.1 | LinearSystemsAndControl 5.2 | yes, on main | yes | `isHurwitz_iff_exists_posDef (A)`, no further hypothesis |
| Conventions, 5.1 | ReducibleNonnegativeMatrices, Conventions | yes, open new roadmap | yes | `Class`, its order, `classOf` identical to the copies; final is `IsMax` there too |
| 5.2 | ReducibleNonnegativeMatrices 4.1 | yes | yes | `A ≥ 0`, row sums `≤ 1`; applied to `1 + γ⁻¹Cᵀ` |
| 5.3 | ReducibleNonnegativeMatrices 3.1 | yes | yes | `A ≥ 0`; multiplicity of `radius A` = number of basic classes |
| 5.3 | ReducibleNonnegativeMatrices 3.3 | yes | yes | index = longest chain of basic classes; `Fin 0` chain covers the Hurwitz case |
| 5.3 | ReducibleNonnegativeMatrices 4.1 | yes | yes | applied to the block `γ⁻¹A_K`, row sums `≤ 1` |

- Source locators checked against the text: 9 (Rantzer: Proposition 1 at Rantzer2014 line 126 and its proof at line 151, Proposition 2 at line 259 and its proof at line 269, proof of Theorem 3 at line 311, proof of Theorem 4 at line 430, §VI definition at line 842; Angeli–Sontag: Theorem 1 at AngeliSontag2003 line 209, (4) and (6) at lines 223 and 228, Proposition 3.3 at line 245).
- Library declarations opened at the pins: 22 Mathlib and 23 Tau Ceti, each in the file the supplier contracts name; statements of `Matrix.charpoly_sub_scalar`, `Polynomial.rootMultiplicity_eq_rootMultiplicity`, `Matrix.det_fromBlocks₁₁`, `eigenvalue_mem_ball`, `Matrix.BlockTriangular`, the Neumann criterion and `Matrix.exp_smul_nonneg_iff_isMetzler` compared with the README's wording.
- Duplication at the pin: no declaration of the pinned Tau Ceti or Mathlib states any of 1.1–5.3 (searched for Metzler, Hurwitz and Schur stability, compartmental matrices, quasimonotone comparison, leading minors; `MMatrix.lean`, `ZMatrix.lean`, `IrreduciblyDiagDominant.lean` and the Perron–Frobenius files read).
- Elaboration: `Suggested.lean` exits with 12 warnings, all `sorry`. One-tactic probe on a copy (`simp` with the roadmap's definitions unfolded; `rfl`, `infer_instance`, `exact?`): none of the 12 theorems closes. Elaborated signatures compared with the README: the only binders dropped are unused `Fintype`/`DecidableEq` instances on the definitions.
- Dependency check: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`. The automatic checks all passed. Nothing changes outside the folder.
- Headline theorems: 1.1–5.3 are all stated in `Suggested.lean`; none is declared not statable; no padding.
- Downstream use: Metzler–Hurwitz theorem (Summary), 4 clauses: Metzler → Tau Ceti `Matrix.IsMetzler`; Hurwitz → `IsHurwitz` (LinearSystemsAndControl 5.1); inverse → Mathlib `Matrix.inv`; positive definite → Mathlib `Matrix.PosDef`.
- Downstream use: positivity of `x' = M x + B u` (Summary; ContinuousTimeMarkovChains 1.2 names positive linear systems as its consumer), 4 clauses: solution on `[0, ∞)` → Mathlib `HasDerivWithinAt`; continuous input → `Continuous`; Metzler → `Matrix.IsMetzler`; `B ≥ 0` → entrywise. Downstream use: trap theorem (Summary), 4 clauses: compartmental → 5.1; classes and final → ReducibleNonnegativeMatrices Conventions with `IsMax`; multiplicity → `Polynomial.rootMultiplicity`; semisimple → `Module.End.maxGenEigenspace`.

Overlap check: read ReducibleNonnegativeMatrices, ContinuousTimeMarkovChains, VonNeumannExpandingEconomy, RegularSplittingsAndMMatrices, RouthHurwitzAndStablePolynomials, PeriodicNonnegativeMatrices, LinearSystemsAndControl; shared objects and owners: Metzler matrices, "leads to" and the sign of the exponential (ContinuousTimeMarkovChains, realised in Tau Ceti), Hurwitz and Schur stable matrices and the Lyapunov inequality (LinearSystemsAndControl), the Neumann criterion (Tau Ceti), classes and the multiplicity and index of the spectral radius (ReducibleNonnegativeMatrices); each is cited here, none restated. VonNeumannExpandingEconomy says it leaves the Hawkins–Simon theorem out, as the Scope reports. The closed case of 5.3 (zero column sums) is, after the shift `Cᵀ + γ 1`, the stochastic case of ReducibleNonnegativeMatrices 4.2; 5.3 with outflow is not stated there, and the route uses its 3.1, 3.3 and 4.1 directly. RouthHurwitzAndStablePolynomials owns stability tests through the characteristic polynomial, none for a sign pattern. No roadmap on main or open states compartmental matrices, the Kamke condition or the leading-minor test for Metzler matrices.

Source independence: 9 passages compared with 2 sources (Rantzer, Angeli–Sontag), none shared beyond formulas the mathematics forces; largest share Bullo2022, 12 of 17 locators; contents compared with Bullo2022: not read (no copy on a recognised host); by the theorem numbers the README cites, Layer 2 draws on Theorems 10.3 and 10.14 and Lemmas 10.17–10.18 together and Layers 3–4 on other sources, so no one-to-one run.

Research link: Layer 2 and 3.2 are the stability characterisations and positive dominance of Rantzer (2014), Propositions 1–2 and §VI; Layer 4 is the cooperativity condition of Angeli and Sontag (2003), §3.1; Layer 5 is the trap theorem the README attributes to Jacquez and Simon (1993). Rests on the two papers read and the README's References.

## Not verifiable

- Bullo, *Lectures on Network Systems*, Chapter 10 (Theorems 10.2, 10.3, 10.6, 10.11, 10.14, Definition 10.9, Lemmas 10.17, 10.18, pp. 169–181): the locators of 1.1, 1.2, 2.2, 2.4, 2.5, 3.1, 5.1, 5.2, 5.3 and part of 2.1. The author's page is readable but links the PDF only through a file-sharing host the project's source service does not classify. The statements themselves were checked independently of the book.
- The misprint the README reports in Bullo's Lemma 10.17 (`A − d b cᵀ` for `A − d⁻¹ b cᵀ`): same reason. The corrected formula is the right one (`−3 + 4/3 = −5/3` in the Check of 2.4, and 0 failures over every block split of 4000 matrices).
- Jacquez and Simon, SIAM Review 35 (1993): cited in the References without a locator; not opened.
- The PaperLib and MCMC credits of the "Prior formalization" paragraphs: outside repositories, not reopened this round.

## Source issues

- **Gap** in Rantzer2014 at the proof of Proposition 2, printed p. 3: the source says the first step of its chain, `Bᵀ P B ξ < Bᵀ P ξ`, is strict; it should be `≤` (for `B = 0` both sides vanish), strictness entering at the next step `Bᵀ z < z`; affects nothing.

## For the human reviewers

- **Not tested.** Bullo's book carries 12 of the README's 17 source locators and 9 of the 13 sampled targets; no copy on a recognised host could be read, so wording and arrangement were not compared with it (`TauCetiRoadmap/MetzlerMatricesAndPositiveSystems/README.md`, References).
- **Licence.** The README (lines 584–653) says the roadmap restates results proved in PaperLib (google-deepmind/formal-papers, Apache-2.0, commit `91adefe`) and credits or4nge19/MCMC; whether `Suggested.lean` is adapted from them is yours to read.
- **Scope.** The main source is a self-published textbook (Bullo, Kindle Direct Publishing); the refereed sources are Rantzer (2014), Angeli–Sontag (2003) and Jacquez–Simon (1993). Subject: positive linear systems, classified `math.OC`.
- **Licence.** Bullo's page states a CC BY-SA 4.0 licence for the book's figures archive; the licence of the book text was not read.

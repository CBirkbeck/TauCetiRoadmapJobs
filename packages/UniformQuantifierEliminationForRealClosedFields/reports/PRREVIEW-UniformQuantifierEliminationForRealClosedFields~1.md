# Review of UniformQuantifierEliminationForRealClosedFields (pull request #4759 at 08b519a)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or proof route was found false, and `Suggested.lean` elaborates at the pins with `sorry` as its only warning; none of the eleven admitted targets closes in one tactic. There are three small corrections (the Lean file is a catalogue of proved API beside its eleven targets; one citation supports only the strict case of 1.2; the Summary's transfer bullet leaves `R` without its real closed hypothesis) and no format note, none blocking. Three of the four sources are paywalled and their locators could not be read, and the relation to K3BlochGroups §5.8, which owns the first-order theorems that four targets are forms of, is left for a human to decide.

## C01 — `Suggested.lean` carries 35 proved statements beside its eleven targets, and says of itself that it is not the acceptance test

An implementer who reads the Lean file for what the roadmap asks finds 46 theorems, of which only eleven are open; the others are API with proofs, several of them one-term instances of another (`IsUniformlySemialgebraic.not`, `.and`, `.or`, `.iInter`, `.iUnion` are each `IsUniformlySemialgebraic.combine` applied once; `isUniformlySemialgebraic_const` and `IsUniformlySemialgebraic.congr` are an anonymous constructor each). The module docstring (lines 17–20) says the file "is not an exhaustive checklist" and states every statement of the README "that carr[ies] a Lean name", and the description repeats that it "is not an exhaustive acceptance test". The project's rule is the reverse: the Lean file is the acceptance test and holds the headline theorems with the few definitions they need, while API lists stay in the README as prose.

The eleven admitted theorems and the three definitions are already the right content. The smallest repair is to say in the docstring that those eleven are what the finished roadmap is tested against, and to mark the proved statements as sanity checks of the definitions; the one-term Boolean instances would lose nothing as README prose without Lean names. The description's sentence would then read that the file states the roadmap's headline theorems.

## C02 — Cohen–Mahboubi §6.2.1 supports the strict case of realizability on the line only

In 1.2 (README line 147–148) the citation reads "adapted from Basu–Pollack–Roy, Lemma 2.75, p. 67, which treats strict sign conditions with `C` the product of all members; Cohen–Mahboubi, §6.2.1, p. 31". A reader can take the second citation as a source for the statement as written. Cohen–Mahboubi, §6.2.1, p. 31, treats a conjunction of strict inequalities `Qᵢ > 0` and finds the witness at `+∞`, at `−∞` or at a root of the derivative of the product of the `Qᵢ`; it has no zero members, no equalities and no polynomial `C C′`. Say that the statement is adapted from both, for instance "…; Cohen–Mahboubi, §6.2.1, p. 31, also for strict conditions".

## C03 — The Summary's transfer bullet does not say that `R` is real closed

The bullet (README lines 35–38) reads "a finite system of polynomial sign conditions with coefficients in `R` is solvable in `R` exactly when it is solvable in a real closed field `R′` receiving `R` by a ring homomorphism", and `R` is introduced nowhere before it. Read with `R = ℚ` and `R′ = ℝ` it fails for `t² = 2`, which is the negative control of 6.1 itself. Section 6.1 and the Lean statement `exists_sign_eval_map_iff` both have `R` real closed. Write "with coefficients in an ordered real closed field `R`".

## Source issues

- **Misprint** in cohen-mahboubi-2012 at §5.2, printed page 23 (first line): the source says the polynomial R is defined by the change of variable giving the monic polynomial; it should be that S, the monic polynomial of (5.2), is defined by it; affects nothing.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 signs beyond roots | `Q=(X,X−1)` at `b=2`, `b=−1`; `Q=(0,3)`; `Q=(X²−2)`, `b=0` | `(+,+)`=lc signs; `(−,−)`=lc·(−1)¹; `(0,+)` both ends; `−` vs lc `+` (hypothesis fails) | true; proved in file | none |
| 1.2 `exists_sign_eval_eq_iff` | `J=∅`; `Q=(0)`; `Q=(X)`; `Q=(3)`; `Q=(X²−2)`; `Q=(X,X−1)`; `Q=(0,X)` | `J=∅`: LHS true, `+∞` clause vacuous true. `(0)`: `C=1`, `CC′=0`, τ=0 both true, τ=+ both false. `(X,X−1)`: roots 0,1,½ give `(0,−),(+,0),(+,−)`; ends `(+,+),(−,−)`: 5=5 | true both directions | none |
| 1.2 Tarski-query form | `(X²+1, X³−X)` | `C=X⁵−X`, `C′=5X⁴−1`; roots −1,0,1 → `(+,0)`×3; ±5^(−1/4) → `(+,−)`,`(+,+)`: counts 3,1,1 | matches Check; proof elaborates | none |
| 2.1 definition, negative control | `∃n:ℕ, |x|≤n` | true on ℝ; fails at infinite `t`; a description would make `∃x ¬Φ` unsolvable in ℝ hence everywhere (6.2): contradiction | not uniform, as claimed | none |
| 2.1 quadratic Check | `(a,b,c)=(0,0,1)`, `(0,0,0)`, `(0,1,c)`, `(1,0,1)` | unsolvable/false; solvable/true; solvable/true; `b²−4ac=−4`, unsolvable/false | true | none |
| 2.2 operations | `x>0 ⇔ x³>0`; `√2↦−√2` on `ℚ(√2)` | constant true; sign of `x` at `√2` flips `+→−`, source not real closed | true; proved in file | none |
| 2.3 parametric families | `aX²+X`, `aX` | degree 2/1 as `a≠0`/`a=0`; sign at `−∞`: `sign a` / `−`; `aX` zero iff `a=0`, degree 0 | true; proved in file | none |
| 3.1 normalization | `P=2X−2,Q=X`; `P=2X−3,Q=X−2` | TaQ `+1`; normalized `X−2`, `2·scaleRoots=2X`, at 2: `+`. Second: TaQ `−1`; `X−3`; `2X−8` at 3: `−2`; unrescaled `+1` | true; `a^{deg Q}·scaleRoots(Q,a)(az)=a^{2 deg Q}Q(z)` | none |
| 3.2 uniform Tarski queries | `TaQ(1,aX²+X)`, `TaQ(X,aX²+X)`, `P_x=0` | 2 (`a≠0`), 1 (`a=0`); roots 0, −1/a give `0+(−sign a)`; `0` | true | none |
| 4.1 Tarski–Seidenberg principle | `t²=x`; `x²+t²=1`; `xt=1`; `0t²+0t+1=0` | `x≥0`; `−1≤x≤1`; `x≠0`; discriminant `0≥0` but unsolvable | true; strata needed | none |
| 4.2 projection of uniform families | `κ=∅`; `∃t u, t²+u²=x`; `t²+u²+1=0` | renaming case of 2.2; `x≥0`; false | true | none |
| 5.1 integer models | `√2·X₀+1`; `p=0`; `𝔽₂`, `X₀²−X₀` | `Y_{√2}X₀+Y₁`; `0`; values 0,0 but image `X₀²−X₀≠0` | true; proved in file | none |
| 5.2 projection theorem, instance | circle; hyperbola; `ℚ`, `t²=x` | `[−1,1]`; `x≠0`; rational squares: infinite, contains no `ℚ∩`interval | true; class is `Prop`-valued (Basic.lean) | none |
| 5.3 closure | `(0,1)`; `x≠0`; branch of `xy=1`; `σ=∅` | `[0,1]`; `R`; itself; trivial | true; order and Pi topology in scope | none |
| 5.4 conditional theorems | probe statements over a real closed `R` | `isSemialgebraic_iff_definable` and `IsSemialgebraicOn.isSemialgebraic_image` elaborate under the instance | usable | none |
| 6.1 transfer | `ℚ→ℝ`, `t²=2`; `ℚ̄∩ℝ→ℝ`, `t²+1=0` | solvable in ℝ, not ℚ (source not real closed); unsolvable both | true; `ι` finite needed | C03 (Summary only) |
| 6.2 integer systems | `t²=2,t>0`; `t²=−1` | solvable in both; unsolvable in ordered fields, solvable in ℂ | true | none |
| 6.3 extension | non-semialgebraic `s`; `[0,4]` over `ℚ̄∩ℝ`; `σ` infinite, one point | `∅` both sides of composition; extension `[0,4]∋π`; point not semialgebraic | true; derived statements elaborate | none |
| 6.4 extension and projection | circle over `ℚ̄∩ℝ` | extension of projection `[−1,1]` = projection of extension; image would be `[−1,1]∩ℚ̄` | true | none |


Downstream use: every ordered real closed field has semialgebraic projections, 3 clauses: ordered real closed field → Mathlib `IsRealClosed` with `IsStrictOrderedRing`; semialgebraic set and `Fin.tail` → Tau Ceti `TauCeti.IsSemialgebraic`; the class → Tau Ceti `TauCeti.HasSemialgebraicProjections`, target 5.2.

Downstream use: transfer of polynomial systems along `f : R →+* R′`, 4 clauses: two real closed fields in universes `u`, `v` → binders of 6.1; finite system → `ι → MvPolynomial κ R` with `Finite`; mapped coefficients → `MvPolynomial.map`; solvability → sign condition `Φ`, target 6.1.

Downstream use: extension of a semialgebraic set commutes with projection, 3 clauses: extension → `semialgebraicExtension` (real body, 6.3); independence → target 6.3; projection → target 6.4.
- Source locators checked against the text: 2 (Cohen–Mahboubi §5.2, printed pp. 22–23, cohen-mahboubi-2012 lines 994–1011; §6.2.1, printed p. 31, lines 1354–1369); the other 42 citations are to three texts that could not be read.
- Library declarations opened at the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d): 21, among them `TauCeti.HasSemialgebraicProjections` (Semialgebraic/Basic.lean), its only instance, for `ℝ` (CAD/Existence.lean), `TauCeti.isSemialgebraic_setOf_tarskiQuery_map_eval` and the two private reductions (Semialgebraic/Thom.lean), `TauCeti.isSemialgebraic_iff_definable`, `TauCeti.exists_isQF_realize_iff`, `IsQF.exists_realize_iff_sign`, `Polynomial.roots_map_of_isRealClosed`, `RingHom.strictMono_of_isRealClosed`, `TauCeti.RealClosure.exists_realClosure`, `IsRealClosed` (Mathlib FieldTheory/IsRealClosed/Basic.lean). No pinned instance of the class for a general real closed field exists.
- Cross-roadmap citations resolved on main: 13 (K3BlochGroups §5.8, SaturationAndQuantifierElimination §2.1 and Layer 2, Completed/RealAlgebraicGeometry Layers 1–3 and 6, ShimuraVarieties §3.4b, MotivesAndAlgebraicCycles §7.6a, AffineMorseLefschetz Layer 5, QuadraticFormInvariantsPartII §6.0, RealSurfacePeriodIndex §0.5a step 3, PadicallyClosedFields Layer 4, and the four roadmaps named without a section).
- Dependency check output: `depcheck: 45 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else; `#check @name` compared for the 50 declarations, none lost a binder. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `decide`) on a probe copy of the file: 11 of 11 targets stay open.

Overlap check: read RealRootCountingAndIsolation, PolynomialRemainderSequencesAndResultants, RealAlgebraicGeometry, LogicAndDefinabilityInNumberTheory, SaturationAndQuantifierElimination, and K3BlochGroups §5.8; the Tarski query, signed subresultants and sign determination are RealAlgebraicGeometry's and are cited here through Tau Ceti; first-order quantifier elimination, completeness and model completeness for real closed fields are K3BlochGroups §5.8's and are cited; nothing else shared.

Source independence: 2 passages compared with 1 source (cohen-mahboubi-2012), none shared; largest share Bochnak–Coste–Roy, 18 of 44 citations, whose text and table of contents could not be read; by the section numbers the README itself cites, Layer 4 ↔ §1.4, Layer 5 ↔ §2.2, Layer 6 ↔ §4.1 with §5.1–5.2, Layers 1–3 no counterpart: not one to one, and the order 6.1 → 6.3 → 6.4 is forced by the dependency lines of Layer 6.

Research link: the headline targets are the Tarski–Seidenberg and transfer theorems of Bochnak–Coste–Roy 1998 and Basu–Pollack–Roy 2006, by the monic reduction of Cohen–Mahboubi 2012 (read); the README's consumers are semialgebraic cohomology over real closed fields (MotivesAndAlgebraicCycles §7.6a, after Benoist–Wittenberg). Rests on the README and that one text.

## Not verifiable

- Bochnak–Coste–Roy, *Real Algebraic Geometry* (all its locators: 2.1, 4.1, 5.2, 5.3, 6.1, 6.3, 6.4): paywalled, recorded as uncertified; no legal copy found.
- Basu–Pollack–Roy, *Algorithms in Real Algebraic Geometry*, printed second edition (locators of 1.2, 4.1, 5.2, 5.4, 6.1, 6.2, 6.3, 6.4): paywalled, recorded as uncertified; the copy on an author's page timed out and its numbering is not that of the printed edition.
- Marker, *Model Theory: An Introduction* (locators of 5.2, 5.3, 5.4): paywalled; the sources service failed on it with a network error.
- The sampled targets 1.1, 2.2, 2.3 and 5.1 carry no source locator; they are proved in the Lean file.
- The description's sentence that every locator was checked against the printed page in local copies.

Automatic checks set aside as false positives: one name the README was said to present as its own undeclared declaration is Mathlib's evaluation lemma for `MvPolynomial.finSuccEquiv`, whose name ends in a prime; the README lists it under Mathlib and the Lean file pins it with `#check`.

## For the human reviewers

- **Scope.** Targets 4.2, 5.2, 6.1 and 6.2 are, as the README says (Scope and ownership), forms or corollaries of the first-order theorems K3BlochGroups §5.8 owns on main; this roadmap plans a second, algebraic proof of them.
- **Licence.** The README (Prior formalization) names the author's own repository lean-POLY at commit ee86ee8 as proving most of Layers 1–6; its licence was not read and the Lean statements were not compared with it.
- **Not tested.** Bochnak–Coste–Roy has the largest share of the citations (18 of 44); its text and table of contents could not be read, so wording and arrangement were not compared with it. The same holds for Basu–Pollack–Roy (17) and Marker (6).

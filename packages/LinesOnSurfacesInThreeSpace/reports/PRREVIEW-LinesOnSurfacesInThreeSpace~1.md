# Review of LinesOnSurfacesInThreeSpace (pull request #7221 at 6876234)
**Verdict:** needs changes

**Summary.** The theorems of the roadmap hold under the hypotheses stated, and their routes check out. It needs changes for three P2 findings:
- A Check in §5.2 makes a false claim of necessity.
- The headline "from a point to a line" of §3.2 can be stated at the pins but is missing from `Suggested.lean`.
- The count of lines of a plane inside a zero set is planned both here and in PolynomialPartitioningAndIncidences §2.4, and each roadmap's scope hands it to the other. The bound for a line meeting a zero set is duplicated in the same way.

There are also five small corrections and three format notes. None of them blocks. Nothing is left for a human to decide.

## R01 (P2) — The last sentence of the second Check of §5.2 is false: its own example satisfies case 2, and no line in a non-rational plane component ever needs to be exceptional

A reader will take this sentence as the reason the second bullet of the §5.2 route (and its §5.3 counterpart) must stay in the statement. It need not stay.

Take the Check's example, `P = x₁² + x₂²` over `ℝ`. `Z(P) ∩ ℝ³` is the `x₃`-axis alone, so no point of the axis lies on two further real lines of `Z(P)`. Case 2 therefore holds with `S = ∅`. (The axis also lies in both conjugate planes `x₁ ± i x₂ = 0`, so the first bullet of the route already puts it in `𝓔`.)

The same holds in general. Let `ℓ` be a line of `k³` in `Z(P_t)`, where `P_t` has degree 1 and is not defined over `k`. By §5.1 it is the only line of `k³` in `Z(P_t)`. So every further line through a point of `ℓ` lies in some `Z(P_s)` with `s ≠ t`, and it meets `ℓ` in at most `d − 1` points in all. Hence case 2 of §5.2, and case 3 of §5.3, hold for `ℓ` automatically.

The sentence is "A statement without exceptional lines for nonreal factors would be false" (README line 722). It could become: "Case 2 also holds for the axis, since no other real line lies in `Z(P)`; putting such lines into `𝓔` only shortens the route."

## R02 (P2) — The headline "from a point to a line" (§3.2) can be stated at the pins, but `Suggested.lean` neither states it nor names it as not statable

The overview lists this theorem among its headline theorems. Without it, the acceptance test lets the roadmap be completed without its central local-to-global step. Its conclusion is also exactly the hypothesis `h` of `totalDegree_eq_two_of_two_asymptotic_lines`, so the chain §3.2 → §4.2 → §4.3 is not tested.

The module docstring says only that "the asymptotic forms of higher order of 3.1" are not restated. Stating the theorem needs two definitions with real bodies. The statement below, appended to a copy of the file under its imports, elaborates at the pins with only the `sorry` warning:

```lean
def taylorForm (P : MvPolynomial (Fin 3) K) (s : ℕ) : MvPolynomial (Fin 3) (MvPolynomial (Fin 3) K) :=
  (aeval (fun i => Polynomial.C (MvPolynomial.C (X i)) + Polynomial.C (X i) * Polynomial.X) P).coeff s
def asymptoticForm (P : MvPolynomial (Fin 3) K) (i : Fin 3) (s : ℕ) :
    MvPolynomial (Fin 2) (MvPolynomial (Fin 3) K) :=
  aeval (fun m => MvPolynomial.C (tangentFrame P (otherIndices i).1 m) * X 0 +
    MvPolynomial.C (tangentFrame P (otherIndices i).2 m) * X 1) (taylorForm P s)
theorem asymptotic_lines_subset_zeroLocus [CharZero K] {P : MvPolynomial (Fin 3) K}
    (hP : Irreducible P) (i : Fin 3) (hnd : ¬ P ∣ grad P i * asymptoticDiscriminant P i)
    (hflec : ∃ e h₀ h₁ : MvPolynomial (Fin 3) K, ¬ P ∣ e ∧ ∀ m, P ∣
      (MvPolynomial.C e * asymptoticForm P i 3 - MvPolynomial.C 2 * asymptoticForm P i 2 *
        (MvPolynomial.C h₀ * X 0 + MvPolynomial.C h₁ * X 1)).coeff m) :
    ∀ p ∈ zeroLocus P, eval p (grad P i * asymptoticDiscriminant P i) ≠ 0 →
      ∀ v, IsAsymptotic P p v → ∀ t : K, p + t • v ∈ zeroLocus P := by sorry
```

The smallest repair is to add these definitions and the theorem, under the README's name `asymptotic_lines_subset_zeroLocus`.

## R03 (P2) — The count of lines of a plane inside a zero set has two owners in this pull request, and each roadmap's scope hands it to the other; the line–zero-set bound is duplicated the same way

With two plans of one theorem, both proved by Kaplan–Matoušek–Sharir, Lemma 2.2, an implementer cannot tell which to build and which to cite.

**This README.**
- §1.2 (line 115) states `card_lines_in_plane_le` over any infinite field.
- Line 776 says this roadmap owns "the counts of lines in a plane section".
- Lines 804–805 say that PolynomialPartitioningAndIncidences owns "sign classes and the plane counts for lines and circles in a real zero set".

**PolynomialPartitioningAndIncidences, as added by this pull request.**
- Its README §2.4 (line 300) states `card_lines_subset_zeroSet_le` for `ℝ²`.
- Its scope (lines 522–523) says that its §2.4 "treats only the plane".

**The line–zero-set bound.** §1.1's `card_line_inter_zeroLocus_le` (line 91) and the other roadmap's `line_subset_zeroSet_or_card_le` (its line 293) are both the contrapositive of Tau Ceti's `MvPolynomial.eval_eq_zero_of_eval_eq_zero_on_line`. This README's own scope (lines 788–791) lists that lemma as already in the library and not a target.

**Repair.** Make this roadmap the owner of the general plane count. It needs the count over an algebraically closed field in §4.2, Step 2, and DistinctDistances §2.3 uses it over `ℝ`. Then:
- Line 804–805 would read "the plane counts for circles".
- PolynomialPartitioningAndIncidences §2.4 would cite LinesOnSurfacesInThreeSpace §1.2 for lines, taking `P(x₁, x₂, x₃) = f(x₁, x₂)` on the plane `x₃ = 0`. This makes no cycle, since this roadmap cites no other roadmap.
- For the line bound, both roadmaps would cite the Tau Ceti lemma instead of stating it.

## C01 — The overview states the §3.2 headline for every regular point with a nondegenerate second fundamental form; §3.2 proves it only at points where `Nᵢ Δᵢ ≠ 0` in the fixed chart `i`

The overview (lines 16–19) says "at every regular point of `Z(P)` with nondegenerate second fundamental form". A regular point with `Nᵢ(p) = 0` is not covered by §3.2 as written.

The stronger statement is true. The hypotheses carry over to any chart `i'` with `Nᵢ' ∉ (P)`, because the two tangent frames differ by an invertible matrix over `Frac(K[x]/(P))`. But no layer states it. Either say "at every point of `Z(P)` where `Nᵢ Δᵢ` does not vanish", or add the change of chart to §3.2.

## C02 — Two locators credit a source with more than it contains

- **§2.4 (line 329).** It cites "Guth–Katz, Lemmas 4.14 to 4.16" for the fact that an irreducible `P` of degree at least 2 cannot divide all its flatness polynomials. Those lemmas (GK10, p. 28) only introduce the flatness polynomials and show that a line with more than `d` critical, or more than `3d` flat, points is critical or flat. Guth–Katz takes the count from Elekes–Kaplan–Sharir through its Lemma 4.21 (p. 30). The case is treated in Guth's lecture "Special points and lines of algebraic surfaces", proof of Proposition 4.3, which the README also cites. Drop the Guth–Katz lemmas here, or cite Lemma 4.21.
- **§4.3 (lines 601–602).** It says the corresponding step "is carried out" in Theorem 1.1 of the lecture "The regulus detection lemma". That theorem is stated on p. 5 and called straightforward, with no proof. Write "stated, as a consequence of the regulus detection lemma and the lecture 'Application to incidence theory of lines in space'".

## C03 — Two docstrings of `Suggested.lean` point to the wrong README section

- The docstring of `flatnessVector_eval_eq_zero_of_three_lines` (line 87) labels it "2.1", but the README states it in §2.2 (line 261). It also says the point "is critical or all flatness polynomials vanish there", while the theorem concludes that all nine vanish.
- `IsAsymptotic` (line 130) is labelled "3.1", but asymptotic vectors are defined in §2.1 (line 213).

Relabel both docstrings, and state the conclusion as it is.

## C04 — `line_subset_zeroLocus_iff` in `Suggested.lean` states two of the four equivalent conditions the README gives under that name

README line 86 lists four equivalent conditions: the line lies in `Z(P)`; the restriction is `0`; all Taylor coefficients vanish; `P` vanishes at more than `deg P` points of the line. The Lean statement (line 44) has only the first two.

Either state the other two, or have the README say that the Lean form is the first equivalence.

## C05 — Two supplier contracts describe Mathlib declarations differently from the pin

- `IsAlgClosure.isGalois` (line 836) is described as being about "an algebraic closure of a perfect field". At the pin, `Mathlib/FieldTheory/Galois/Basic.lean` assumes `[CharZero k]`.
- The "extension of a derivation to algebraic extensions in `Mathlib/FieldTheory/Differential/Basic.lean`" (lines 833–834) is, at the pin, `differentialFiniteDimensional`. It is for finite-dimensional extensions of a characteristic-zero differential field, and `Differential` itself is in `Mathlib/RingTheory/Derivation/DifferentialRing.lean`.

Both still cover the uses, which are in characteristic zero and in a quadratic extension. The descriptions should match the pin.

## N01 — Many names of this roadmap's own are in code font but are not declared in `Suggested.lean`

Examples are `taylorForm_zero`, `plane_subset_zeroLocus_iff_dvd`, `tangentDerivation`, `mulMap`, `regulusMinors_eval_eq_zero_of_two_lines`, and, inside routes, `isAsymptotic_of_line_subset`, `asymptoticDiscriminant_eq_zero_of_pderiv_eq_zero` and `flatnessVector_eval_eq_zero_iff`. A reader cannot tell a proposed name from a declared one. One sentence in Conventions marking them as proposed names would do.

## N02 — `zeroLocus` shares its name with Mathlib's `MvPolynomial.zeroLocus`

The file's `zeroLocus` (line 27) has the same name as Mathlib's `MvPolynomial.zeroLocus` of an ideal. The file opens that namespace, and §4.2 uses Mathlib's version for the Nullstellensatz. A different name, or a Check that `zeroLocus P` is `MvPolynomial.zeroLocus K (Ideal.span {P})`, would keep the two apart.

## N03 — A suggested Check for §1.1

Tau Ceti has the Taylor shift `MvPolynomial.taylor` (`TauCeti/RingTheory/MvPolynomial/OrderAt.lean`). A Check that `taylorCoeff P s p v = eval v (homogeneousComponent s (taylor p P))` would tie §1.1 to it.

## Verified sound

| statement | instances tried | values computed (one side / other side) | result |
|---|---|---|---|
| 1.1 line in `Z(P)` iff restriction `0` | `x₁x₂ − x₃`, `p=(a,0,0)`, `v=(0,1,a)`; `v=(1,1,0)`; `v=0`; `𝔽_q` | Taylor 1: `a−a=0`, Taylor 2: `0`; restriction `t²`; `v=0`: both sides `P(p)=0`; `t^q−t≠0` | holds; one `simp` fails, two-line proof works |
| 1.2 plane count, quadric through 3 lines | `x₁x₂x₃` on `Σxᵢ=1`; rulings of `x₁x₂−x₃`; axes | 3 lines = deg 3; `(0,b,0),(1,b,b),(−1,b,−b)` on `Z`; `x₁x₂+x₂x₃+x₁x₃` is `3` on `(1,1,1)` | holds; disjointness needed |
| 1.3 Bézout for lines | `x₁x₂−x₃, x₃`; `x₁²−x₂², x₃(x₃−1)`; `x₁x₂, x₁x₃`; `P=0, Q` unit | `2≤2`; `4=4`; common factor gives ∞ lines; `Z(Q)=∅`, `0≤0` | holds; `DEm+c` against `L(m−L)` |
| 2.1 three lines ⇒ critical or flat | cone at `0`; `x₁x₂−x₃` at `0`; `x₃−x₁²` at `0` | `N(0)=0`; `II=2v₁v₂`, directions `e₁,e₂`; `II=−2v₁²`, direction `e₂` | holds (GK10 Lemma 4.12) |
| 2.2 flatness polynomials | `x₁x₂−x₃`, `j=1,2,3`; degree 1 | `(0,1,x₁)`, `(1,0,x₂)`, `(x₁,x₂,2x₁x₂)`, first and third machine-checked; `H=0` gives `0` | holds; degree `2 = 3·2−4` |
| 2.3 constants | `P=x₃`; `x₁x₂−x₃`, `f=x₃`, `g=x₁x₂`; `ℝ`, `x₁²+1` | `D₃₁=∂₁`; `gDf−fDg = x₁x₂D(−P)+P·D(x₁x₂)`; all `D_ab x₁=0`, `x₁−c∉(P)` | holds; algebraic closure needed |
| 2.4 flat ⇒ plane; `≤ d(3d−4)` | `x₃−x₁³`; complex cone; `x₃(x₃−1)` | 1 special line `≤15`; no flat point (`diag(2,2,−2)` has no isotropic plane); flatness vector `0` | holds |
| 3.1 asymptotic forms | `x₁x₂−x₃`, `i=3`; `x₃−x₁²`; cone | `a=c=0, b=−1, Δ₃=1`; `a=b=0, c=−2, Δ=0`; `Δ₃=64x₃²P` machine-checked | holds |
| 3.2 point to line | `x₁x₂−x₃`; sphere over `ℂ`/`ℝ`; `x₃−x₁x₂−x₁³` at `0` | `g₃=0`, `e=1`, `h=0`; `q(p)` definite at real points; restriction to `Ke₁` is `−t³` | holds; `δh_s = h_{s+1}+sλh_s` checked |
| 4.1 multiplication matrix | `(v₃,v₁v₂,v₁³)`, `(v₃,v₁v₂,v₁²v₂)`, `(v₃,v₁²,v₁²v₂)`; minors | ranks 9, 8, 8; minor degree `9d−12`, `9d−13`, `9d−14` by dropped column | holds |
| 4.2 doubly ruled ⇒ degree 2 | `x₁x₂−x₃`, `a` = `x₁`-axis; degree 1; `x₃−x₁x₂−x₁³` | `ρ_a=−y₂(0,y₂,y₃)` on `Z`, parallel to `(0,1,y₁)`; `Δ=0`, so `hnd` fails; one line per point | holds; Steps 1–3 checked |
| 4.3 `≤ d(9d−12)` lines | `x₁x₂−x₃` (`d=2`); smooth cubic; `x₃−x₁x₂−x₁³` | ∞ lines, all points doubled; `≤10` points per line, under 16; disjoint family, count 0 | holds; `d≥3` needed |
| 5.1 descent | `x₁+ix₂` over `ℝ`; `x₁x₂−√2x₃` over `ℚ` | `R'=x₁−ix₂`, one real line; `R'=x₁x₂+√2x₃`, two rational axes `≤4` | holds |
| 5.2 triple structure | `x₁x₂x₃`/`ℚ`; `x₁²+x₂²`/`ℝ`; `x₁x₂−x₃`; `d=0` | all case 1; axis: 0 points on two further lines, case 2 holds; `0≤6`; `𝓔=∅` | theorem holds; Check sentence false (R01) |
| 5.3 double structure | `x₁x₂−x₃`; `(x₁x₂−x₃)x₃`; arithmetic | case 3 fails (∞ points), case 2 needed; `2≤117`; `d²/2+3d+9d² ≤ 13d²` for `d≥1` | holds |
| overview, §3.2 headline | regular `p` with `Nᵢ(p)=0` | outside §3.2's chart-`i` statement; true by change of frame over `Frac(K[x]/(P))` | C01 |
| Lean, §3.2 statable | copy of the file with `taylorForm`, `asymptoticForm` | elaborates at the pins, `sorry` warning only | R02 |
| §1.2 against the other roadmap's §2.4 | KMS11 Lemma 2.2 | same statement and proof in both | R03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | PolynomialMethodInCombinatorics §3.3 | yes, on main, "Vanishing along a line" | yes | named as implemented by Tau Ceti's line lemmas; no `*Needs:*` line cites another roadmap |

Downstream use: DistinctDistances §3.3 `card_richPoints_two_le` through §5.3, 6 clauses:
- nonzero `P` over `ℝ` → DistinctDistances §3.2;
- `CharZero ℝ` → Mathlib;
- lines → `IsLine`, same body in both files;
- `#𝓔 ≤ 13d²` → §5.3;
- planes `Z(L)`, at most `d` → Mathlib `UniqueFactorizationMonoid.normalizedFactors` and linear algebra;
- irreducible quadrics and case 3 → the same predicates (`Irreducible`, `totalDegree = 2`) and `OnSecondLine`.

Downstream use: DistinctDistances §3.3 `card_richPoints_three_le` through §5.2, 5 clauses: as above, with case 2 of §5.2 matching its `P₃` points.

Downstream use: §4.2 headline, 5 clauses:
- irreducible → Mathlib `Irreducible`;
- `Nᵢ Δᵢ` → `grad`, `asymptoticDiscriminant`;
- asymptotic vector → `IsAsymptotic`;
- zero set → `zeroLocus`;
- degree → `MvPolynomial.totalDegree`.

Overlap check: read PolynomialMethodInCombinatorics (main and its open revision), GroebnerEliminationAndBezout (main), MultivariateResultantsAndDiscriminants (open), and this pull request's PolynomialPartitioningAndIncidences and DistinctDistances.
- The plane line count and the line–zero-set bound are shared with PolynomialPartitioningAndIncidences, with no single owner (R03).
- Vanishing along a line is owned by PolynomialMethodInCombinatorics §3.3 and realised in Tau Ceti.
- Nothing else is shared.

- Locators read in the texts:
  - GK10: Lemma 3.1 (line 453), Corollary 3.6 (591), Lemmas 4.12 (989), 4.14–4.16 (1021–1040) and 4.21 (1090).
  - KMS11: Lemma 2.2 (line 150).
  - Guth12L13: Lemma 1.5, Theorem 4.1, Lemma 4.2 (lines 93, 163, 202).
  - Guth12L14: Propositions 4.2 and 4.3 (lines 140, 159).
  - Guth12L15: Lemma 1.1 (line 72).
  - Guth12L23: Proposition 0.2 (line 45).
  - Guth12L24: Lemmas 0.1–0.4 and 0.6–0.8, Theorem 1.1 (lines 25–165).
  - Kat14: §2 (line 107). Kol14: §8 (line 1187).
- Library declarations opened at the pins:
  - Mathlib `Mathlib/RingTheory/Nullstellensatz.lean`: `zeroLocus` (40) and `vanishingIdeal_zeroLocus_eq_radical` (172).
  - Mathlib `Mathlib/Combinatorics/Pigeonhole.lean` (234).
  - Mathlib Galois: `Mathlib/FieldTheory/Galois/Basic.lean` (623) and `Mathlib/FieldTheory/Galois/Infinite.lean` (106).
  - Mathlib differential fields: `Mathlib/FieldTheory/Differential/Basic.lean` (138) and `Mathlib/RingTheory/Derivation/DifferentialRing.lean` (24).
  - Mathlib: `ker_ne_bot_of_finrank_lt`, `MvPolynomial.funext`, `mkDerivation`, `crossProduct`, `Lagrange.interpolate`, `restrictTotalDegree`, `homogeneousSubmodule`, `IsRelPrime`, `normalizedFactors`.
  - Tau Ceti: `LineRestriction.lean` (235, 245), `Finrank.lean` (134, 141), `OrderAt.lean` `taylor` (125).
- Cross-roadmap citations resolved:
  - PolynomialMethodInCombinatorics §3.3 on main.
  - Consumers: DistinctDistances §§2.3, 3.3, 3.4 cite §§1.1–1.3, 2.1, 5.2 and 5.3, all present.
- Automatic checks: the three undeclared names flagged are real and are taken as N01. The import of all of Mathlib is not remarked. The dependency check printed "depcheck: 44 roadmaps, 150 edges, 0 problem(s)", with no UPWARD or CYCLE line.
- Elaboration:
  - `Suggested.lean` elaborates at the pins with ten `sorry` warnings and nothing else.
  - `#check @name` of all 24 declarations agrees with the README statements; no binder is lost.
  - The R02 statement elaborates.
  - The flatness vectors of `x₁x₂ − x₃` (j = 1, 3) and `Δ₃` of the cone were machine-checked.
- Venues verified: Guth–Katz in Ann. of Math. 181 (2015) 155–190 (journal listing). Kollár in Adv. Math. 271 (2015) 30–61 (publisher DOI).

Source independence: 9 passages compared with 5 sources (Guth's lecture notes, Guth–Katz, Kaplan–Matoušek–Sharir, Katz, Kollár). None is shared beyond forced phrases; the longest common run is 5 words, between the §1.3 lower bound and the proof of Lemma 4.2 in "Bezout theorem". Largest share: Guth's lecture notes, 12 of 24 locators. Contents compared with Guth's list of lectures: Layers 1–4 follow lectures 13, 14, 23 and 24 in order, but that order is forced by the `*Needs:*` lines (§2.4 needs §1.3, §3.2 needs §§2.1 and 2.3, §4.3 needs §§2.4 and 4.2, §5.3 needs §4.3). The scope of each layer is the roadmap's own (§2.3, §3.1 and Layer 5 have no lecture counterpart): independent.

Research link: Layers 2–5 are the algebraic-geometry inputs that Guth and Katz (2015) use for their incidence theorems for lines in `ℝ³` (Theorems 2.10, 2.11), which give the distinct distances bound. §3.2 is the local step of the Monge–Salmon–Cayley theorem (Kollár 2015, §8). This rests on the README and on GK10 §§3–4 and Kol14 §8.

Scope: mainstream mathematics — the headline targets are stated in Guth–Katz, Ann. of Math. 181 (2015) 155–190 (Lemmas 3.1, 4.12, 4.14, 4.21; Theorem 2.10), with the flecnode argument in Kollár, Adv. Math. 271 (2015) 30–61. Both venues were verified on the journal listing and the publisher DOI. No cited author matches the pull request's author.

## Not verifiable

- Elekes–Kaplan–Sharir, Proposition 8: not opened. The README cites it only as quoted in Guth–Katz, Lemma 4.21, which was read.
- The numbering of the published Annals version of Guth–Katz: not opened. The README states arXiv numbering, which was checked against arXiv v3.

## Source issues

- none

## For the human reviewers

- none

# Review of StablePopulationTheory (pull request #4772 at 98b7f88)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of Layers 1–3 was recomputed (by hand, and the Leslie identities and the limit of 3.6 in exact and floating-point arithmetic on 244 random matrices, reducible ones and periods above one included), every Check holds, the three sources support the statements at their locators, and both suppliers state what is cited. There are three small corrections (a wrong section number for Li–Schneider, an unstated identification of two gcds, an attribution to BDM (3.28) that is off by a factor `ρ`) and two format notes, none blocking. Two facts are left for the human reviewers (an unpublished set of lecture notes among the sources, and the credited outside Lean libraries).

## C01 — The periodic limits of Li–Schneider are on p. 10 of their §5, not §4

A reader who opens §4 of [LS] for the periodic statement cited in 3.6 finds the refined comparison theorem and no limit along residues. In arXiv:math/0109008v1, §4 ("The refined stability and comparison theorem") begins on p. 7 and §5 ("Demographic interpretations") on p. 9; the passage on an irreducible projection matrix whose `d`-th power is a direct sum of primitive matrices, with limits along `kd + i`, is the first paragraph of p. 10, inside §5. The body of 3.6 (line 436) gives only "p. 10", which is right; the References entry (line 591) says "§4, p. 10". Replace it by "§5, p. 10". The pull request description has the same "§4, p. 10" in its Sources list.

## C02 — 3.4 and 3.6 take the gcd of two different sets, and nothing says that they agree under the hypotheses of 3.4

Someone who combines 3.4 with 3.6 to get the strong ergodic theorem for a primitive Leslie matrix (the case the Summary's last sentence announces: "irreducible of period `d`, so it is primitive exactly when `d = 1`") is left with a goal no target provides. In 3.4 the period is `Nat.setGcd {a | 0 < a ∧ a ≤ n ∧ 0 < f (a − 1)}`; in 3.2 and 3.6, `d` is `Nat.setGcd {a | 0 < leslieMaternity n f s a}`. I wrote that corollary against `Suggested.lean` (from `period_leslie`, `reproductiveValue_vecMul_leslie` and `tendsto_leslie_pow_mulVec`): it elaborates, and what remains after applying the three theorems is exactly `Nat.setGcd {a | 0 < leslieMaternity n f s a} = 1` from `Nat.setGcd {a | 0 < a ∧ a ≤ n ∧ 0 < f (a − 1)} = 1`. The two sets are equal when `s a > 0` for `a + 1 < n` and `f ≥ 0`, because then `ℓ (a − 1) > 0`; with a zero survival probability they differ (`n = 2`, `f = (0, 1)`, `s 0 = 0`: the first is `{2}`, the second is empty).

The smallest change is one sentence in 3.4: under its hypotheses the survivorship is positive, so the set of fertile ages is the support of the net maternity of `L` and this gcd is the `d` of 3.2 and 3.6. Stating the conclusion of 3.4 with the support of `leslieMaternity n f s` would do the same.

## C03 — BDM's sentence after (3.28) does not say that the denominator is the discounted mean age, and the denominator is `ρ μ`

The locator in 3.3 (line 344) cites BDM "for the denominator of (3.28) as the discounted mean age of the parent of a newborn". BDM (p. 15) calls that denominator `ρ⁻¹` times the expected discounted age; computing it, `U (I − ρ⁻¹T)⁻² V = ∑_s s ρ^(−(s−1)) k(s) = ρ μ` (and the denominator of (3.27) is `ρ⁻¹ μ`). The roadmap's own identity `v ⬝ w = μ`, with the normalisation `v 0 = 1`, `w 0 = 1`, is correct: I checked it exactly on 244 random Leslie matrices and in the Check of 3.3 (`1 + 1/2 = 3/2`). Only the attribution needs a word: "for the denominator of (3.28), which is `ρ` times the discounted mean age of the parent of a newborn" (BDM normalise `Ψ Φ = 1` and `‖Φ‖ = 1` instead).

## N01 — "The open roadmap ReducibleNonnegativeMatrices" in Scope and ownership dates the text

Line 479: the word "open" describes the state of that roadmap on one day. "The roadmap ReducibleNonnegativeMatrices (its §3.1)" says the same and stays true.

## N02 — `μ` names two things, and "the term is zero for `μ = ∞`" does not say which term

In the Summary `μ` is the mean age of childbearing in the Lotka bullet and an eigenvalue in the Leslie bullet two lines before `μ` is the mean again ("the `μ` with `μᵈ = ρᵈ`", then "pairing … is `μ`"); the layers use `λ` for the eigenvalue. In the Lotka bullet, "the term is zero for `μ = ∞`" would read more easily as "the subtracted sum is zero for `μ = ∞`".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `existsUnique_eulerLotka_root` | `k = (1, 2)`; `k 0 = 1`; `k(s) = 1/(2 s² 2ˢ)` | `z² − z − 2 = 0` gives `ρ = 2`; `k 0 = 1`: `F ≡ 1`, every `z` a root; third: `F(1/2) = π²/12 ≈ 0.822 < 1`, divergent below `1/2` | holds; both negative controls real | none |
| 1.2 `eulerLotka_root_compare` | `k = (1, 2)`; `k(1) = c` only; `R₀ ∉ D` branch | `R₀ = 3`, `1 < 2 < 3`; `ρ = c = R₀`; `F(R₀) < ∑ k R₀⁻¹ = 1` strict at `s₀ ≥ 2`; `D` upward closed gives `ρ > R₀` | holds; strictness needs `s ≥ 2` as stated | none |
| 1.3 `eulerLotka_complex_roots` | `k = (1, 2)`; `k(2) = 4`; `z = 0`; `k 0 = 1` | roots `2, −1`, `d = 1`; roots `±2`, `d = 2`; `z = 0`: sum `0 ≠ 1`; `k 0 = 1`: `setGcd {0} = 0`, all `z` roots | holds; `d ≥ 1` from `k 0 = 0` and a fertile age | none |
| 2.1 `renewalSeq`, `tendsto_renewalSeq` | `p = (1/2, 1/2)` on `{1, 2}`; on `{2, 4}`; `p(0) = p(1) = 1/2` | `u = 1, 1/2, 3/4, 5/8, 11/16`, limit `2/3 = 1/(3/2)`; `u(2n)` the same, `d/μ = 2/3` (gcd 1 would give `1/3`); `u = 2⁻ⁿ → 0` against `d/μ = 2` | holds; `p 0 = 0` needed | none |
| 2.1 route against the supplier | span maximality; step 3 | span `b`: `d = (∑ cᵢ n_{sᵢ}) b ≥ b`; `m(d(n+1)) − m(dn) = U((dn, d(n+1)]) = u(d(n+1))` | matches `tendsto_renewalFunction_lattice` as stated on main (probability measure, maximal span, `a · (∫⁻ x)⁻¹.toReal`) | none |
| 2.2 `tendsto_lotka` | `k = (1, 2)`, `g = δ₀`; `k(2) = 4`, `g = δ₀`; `t = 0` | `b = 1, 1, 3, 5, 11, 21`, `2⁻ᵗ b → 2/3 = r`; `b(2m) = 4ᵐ`, `d r = 1`, difference `≡ 0`; `b 0 = g 0` | holds; bound `|u − d r 1| ≤ 1` | none |
| 3.1 `charpoly_leslie` | `n = 0, 1, 2, 3` | `1 = 1`; `X − f 0`; `X² − f 0 X − f 1 s 0`; `X³ − f 0 X² − f 1 s 0 X − f 2 s 0 s 1`; minor `(−1)ʲ ℓ j X^(n−1−j)` | holds | none |
| 3.2 `leslie_peripheral_spectrum` | `[[1,2],[1,0]]`; `[[0,4],[1,0]]`; `f = (0,4,0)`, `s = (1,1)`; `ρ = −2`; `n = 0` | `L w = (2, 1) = 2w`; `±2` simple, `d = 2`; `X³ − 4X`, column 2 zero; `4/(−2)² = 1`; `n = 0`: hypothesis `0 = 1` | holds; `λ P′(λ) = λⁿ μ ≠ 0` recomputed | none |
| 3.3 `reproductiveValue_vecMul_leslie` | `[[1,2],[1,0]]`, `ρ = 2`; `ρ = 0`; 244 random matrices, zero survivals included | `v = (1, 1)`, `vL = (2, 2)`, `v ⬝ w = 3/2`; `ρ = 0` makes the sum `0 ≠ 1`; all four identities exact | holds without positivity or `ρ > 0` | C03 (attribution) |
| 3.4 `period`, `period_leslie` | `n = 1`; `f = (0,1,0,1)`; `f = (0,0,1,1)`; `[[1,0],[1,0]]` | loop, period 1, primitive; gcd `{2,4} = 2`; gcd `{3,4} = 1`; column 1 zero, `L² = L` | holds; `period` is the supplier's definition character for character | C02 |
| 3.5 `leslieForcing`, `leslie_births_renewal` | `[[1,2],[1,0]]`, `x = (1,0)`; `t = 0, 1`; 244 random cases, `t ≤ 19` | `Lᵗx = (1,0),(1,1),(3,1),(5,3),(11,5)`; `b(1) = f 0 x 0 + ∑_{a≥1} f a x a`; all three clauses exact | holds for every real `f, s, x` | none |
| 3.6 `tendsto_leslie_pow_mulVec` | both `2 × 2` Checks; 244 random matrices (`n ≤ 6`, 30 with `d > 1`, reducible and zero-survival cases), `t = 4000` | `(11/16, 5/16)` at `t = 4`, limit `(2/3, 1/3)`; alternation `(1,0), (0,1/2)` equals the periodic term; largest error `5 · 10⁻¹³` | holds | C02 |
| Summary, Leslie bullet | existence of `ρ` | finite sum tends to `∞` at `0⁺` and to `0` at `∞` when some `f a ℓ a > 0` | holds | N02 |
| Scope: ReducibleNonnegativeMatrices §3.1 gives simplicity of `ρ` | classes of a Leslie matrix with `ρ > 0` | the class of index 0 is the only basic one, the others have radius 0 | holds | N01 |

- Downstream use: strong ergodic theorem for a primitive Leslie matrix (Summary, last sentence of the Leslie bullet; [LS] Theorem 2.4), 6 clauses: matrix → `leslie`; positivity hypotheses → 3.4; primitive ⟺ gcd one → 3.4 with PeriodicNonnegativeMatrices §1.4; root `ρ` → 1.1 or hypothesis; limit `((v ⬝ x)/μ) w` → 3.6 with 3.3; the gcd of 3.4 equals the `d` of 3.6 → no stated provider (C02). Written against the Lean file; it elaborates.
- Downstream use: the discrete Lotka theorem 2.2, 6 clauses: maternity and root → Conventions, 1.1; `d` → Mathlib `Nat.setGcd`; `μ ∈ (0, ∞]` → Conventions (`ℝ≥0∞`); renewal equation → hypothesis; renewal sequence limit → 2.1 from MarkovChainsAndRenewal §5.3; dominated convergence → Mathlib `tendsto_tsum_of_dominated_convergence`.
- Source locators checked against the text: 14 (BDM 9, LS 3, Als 2); 13 agree, 1 wrong section (C01).
- Library declarations opened at the pin: 31 Mathlib names (among them `Nat.setGcd_eq_zero_iff`, `Nat.span_singleton_setGcd` in `Mathlib/NumberTheory/FrobeniusNumber.lean`; `Matrix.IsIrreducible`, `Matrix.IsPrimitive`, `Matrix.toQuiver` in `Mathlib/LinearAlgebra/Matrix/Irreducible/Defs.lean`; `Polynomial.one_lt_rootMultiplicity_iff_isRoot` in `Mathlib/Algebra/Polynomial/FieldDivision.lean`; `hasSum_lt`, `hasSum_zero_iff_of_nonneg`, `MeasureTheory.Measure.dirac_conv`, `conv_comm` exist as additive versions of `hasProd_lt`, `hasProd_one_iff_of_one_le`, `dirac_mconv`, `mconv_comm`) and 6 Tau Ceti names in `TauCeti/Probability/Renewal/Measure.lean` and `TauCeti/MeasureTheory/Group/Convolution/Power.lean`; all present with the stated hypotheses. Nothing on Leslie matrices, the Euler–Lotka equation, renewal sequences or the lattice renewal theorem is in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: MarkovChainsAndRenewal §5.3 (`IsLatticeSpan`, `tendsto_renewalFunction_lattice`) and §6.3; PeriodicNonnegativeMatrices §1.1, §1.2, §1.4, §2.2; ClassicalErgodicTheory §8.6 item 1; ReducibleNonnegativeMatrices §3.1; PopulationDynamics. All say what is cited. The open revision of MarkovChainsAndRenewal keeps §5.3 and §6.3 under their ids.
- Dependency check: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both suppliers are on main.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: 11 `sorry` warnings, nothing else; no `set_option`, single `import Mathlib`, seven definitions with real bodies. No declaration has section variables to lose except `period`, whose type mentions all of its binders.
- One-tactic probe: each of the 11 theorems tried with `rfl`, `simp`, and `simp` with the roadmap's definitions unfolded; none closes.
- Overlap check: read MarkovChainsAndRenewal (main and its open revision), PeriodicNonnegativeMatrices, MaxPlusSpectralTheory, ReducibleNonnegativeMatrices; nothing shared. The lattice renewal theorem for measures is MarkovChainsAndRenewal's and is cited; the sequence form 2.1 is stated nowhere else. The period of a matrix is PeriodicNonnegativeMatrices' and is copied only as the definition `period_leslie` needs.
- Source independence: 19 passages compared with 3 sources, none shared; largest share BDM, 9 of 14 locators; contents compared with BDM (§2.1 scalar equation, §2.2 systems, §3.1 one state-at-birth, §3.2 several, §4, §5): independent. Layers 1 and 2 draw on part of its §2.1 and Layer 3 on part of its §3.1 together with material it does not contain (3.2 clauses 2–4, 3.4, 3.6 for every period).
- Research link: The headline targets are Feller's renewal theorem for the discrete Lotka equation as stated in Boldin–Diekmann–Metz (2023), the fundamental theorem of demography and the `R₀` comparison of Li–Schneider (2002), and the lattice Blackwell theorem (Erdős–Feller–Pollard, 1949, as named in Alsmeyer's notes). Rests on the README's sources, which were read.

## Not verifiable

- W. Feller, vol. I, §XIII.10: not opened; the README cites it only as the source BDM give for their Theorem 2.1, and no route uses it.
- The declarations credited to facebookresearch/atlas-lean and or4nge19/MCMC under "Prior formalization": only the front page of the first repository was opened; the file paths and declaration names were not checked.
- The statements of the pull request description about Tau Ceti after the pin (the lattice Blackwell theorem, the countdown-chain limit, primitive Perron–Frobenius convergence): outside the pinned library; none is at the pin, which is what the roadmap relies on.

## Source issues

- **Misprint** in BDM at the sentence after (3.28), printed page 15: the source says the denominator of (3.28) is `ρ⁻¹` times the expected discounted age of the parent of a newborn; it should be `ρ` times it (`ρ⁻¹` times is the denominator of (3.27)); affects nothing.

## For the human reviewers

- Scope: the subject is mathematical demography (topic `math.PR`). BDM (J. Difference Equ. Appl., 2023) and Li–Schneider (J. Math. Biol., 2002) are refereed; [Als] is a set of unpublished lecture notes (2010) read from its author's page, cited for the classical lattice Blackwell theorem in 2.1.
- Licence: the README credits three outside Lean libraries, with no licence named for facebookresearch/atlas-lean (its front page states Apache-2.0 outside `v1/`). Against google-deepmind/formal-papers-2026 `LeslieFramework.lean`, the definitions and statements here differ in indexing and form; the names are similar (`existsUnique_eulerLotka_pos` there, `existsUnique_eulerLotka_root` here). The other two libraries' files were not opened.

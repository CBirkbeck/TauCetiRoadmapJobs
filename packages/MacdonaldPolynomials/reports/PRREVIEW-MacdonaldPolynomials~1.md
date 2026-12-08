# Review of MacdonaldPolynomials (pull request #4803 at 8ad9b82)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The existence and uniqueness of `P_λ`, the theorem the roadmap is built for, is statable in N variables at the pins but `Suggested.lean` omits it, and its docstring wrongly says the carriers come from the dependencies. The q=0 comparison of §2.3 compares `Q_λ` with a Hall–Littlewood `Q` that no roadmap owns, and names no supplier section. Every formula and example I recomputed is correct. There are three small corrections and four format notes, none blocking. For the humans: Macdonald's book, which carries nearly all the locators, could not be read legally, so no locator into it was checked.

## R01 (P2) — The existence and uniqueness of `P_λ` is statable in N variables at the pins, but `Suggested.lean` does not state it

The file states only pole cancellation and commutation of the operators. The theorem that DoubleAffineHeckeAlgebras §2.2 consumes from §1.2 (for `ℓ(λ) ≤ N`, a unique symmetric polynomial `m_λ + (dominance-lower terms)` that is a joint eigenfunction of every `D_N^r`) is absent, so the acceptance test does not test the roadmap's main object. The module docstring's reason, that the P, Q and Jack carriers "are supplied by the roadmap's dependencies", is not right: SchurWeyl §7.5 and SymmetricFunctions §§1.1–1.5 supply the stable ring; `P_λ`, `Q_λ` and the Jack functions are this roadmap's own targets (SymmetricFunctions lists all three as outside its scope).

Every carrier of the finite-variable statement exists at the pins: `MvPolynomial.msymm` (Mathlib, `Mathlib/RingTheory/MvPolynomial/Symmetric/Defs.lean`), `Nat.Partition.Dominates` (Tau Ceti, `TauCeti/Combinatorics/Enumerative/Partition/Dominance.lean`) and the file's own `difference`. The following elaborates against the file's definitions with `sorry` as the only warning, after adding the import `TauCeti.Combinatorics.Enumerative.Partition.Dominance`:

```lean
theorem exists_unique_macdonald [Algebra ℚ k] (q t : k)
    (hqt : AlgebraicIndependent ℚ ![q, t]) {n : ℕ} (μ : n.Partition)
    (hμ : μ.parts.card ≤ N) :
    ∃! P : Poly k N,
      (∃ c : n.Partition → k, c μ = 1 ∧ (∀ ν, c ν ≠ 0 → μ.Dominates ν) ∧
        P = ∑ ν, c ν • MvPolynomial.msymm (Fin N) k ν) ∧
      ∀ r, ∃ e : k, difference q t r P = algebraMap k (Rat k N) e * algebraMap _ _ P := by
  sorry
```

Smallest change: state this theorem (in this or the author's preferred form; the eigenvalue `e_r(q^{λ_1}t^{N-1}, …, q^{λ_N})` of §1.1 can replace `∃ e`), and reword the docstring to say that the stable `P_λ`, `Q_λ`, the Cauchy identity and the stable Jack functions are this roadmap's targets and are not statable because the stable ring `Λ` of SchurWeyl §7.5 is not in the pinned Tau Ceti.

## R02 (P2) — §2.3 compares `Q_λ` at q=0 with a Hall–Littlewood `Q` that no roadmap owns, and its `*Needs:*` line names no supplier section

§2.3 says "at q=0 compare P,Q with the already owned Hall–Littlewood functions" and needs "the Hall–Littlewood supplier". An implementer cannot find the object to compare `Q` with. SmoothRepresentationsOfLocalGroups §SR.4.3 defines only the monic `P_λ(X; t)` in n variables (the symmetrised expression divided by `v_λ(t)`); it has no `Q_λ(X; t)`, no `b_λ(t)` and no stable Hall–Littlewood function. HallAlgebraOfFiniteAbelianPGroups, the other roadmap named, says in its scope section that SmoothRepresentationsOfLocalGroups owns `P_λ(X; t)` and lists the link between the Hall algebra and Hall–Littlewood polynomials as not treated. So neither roadmap holds "finite-field Hall algebra formulas" for these functions.

Smallest change: write the supplier as SmoothRepresentationsOfLocalGroups §SR.4.3 in the `*Needs:*` line, state the `P` comparison in N variables for `ℓ(λ) ≤ N` against that polynomial, and make the `Q` statement this roadmap's own: `Q_λ(x; 0, t) = b_λ(0, t) · P_λ(x; t)`, with `b_λ(0, t)` computed from this roadmap's form at q=0. The closed value `∏_i ∏_{k=1}^{m_i(λ)} (1 − t^k)` should not be asserted in §2.3 unless it is proved there, since the hook formula for `b_λ` is owned downstream in DoubleAffineHeckeAlgebras §3.2.

## C01 — The Lean theorems hold for every field and all q, t, but the README states and plans them only over Q(q,t)

The Conventions work over `F = Q(q,t)` and §1.2 proves commutation by simultaneous diagonalisation, which needs generic parameters. The Lean theorems quantify over an arbitrary field `k` and arbitrary `q t : k`, including `q = 0`, roots of unity and characteristic 2. They are true at that generality: `a_δ · D_N(X) m_λ` is an alternating polynomial over `ℤ[q,t,X]`, so `D_N^r m_λ` lies in `ℤ[q,t][x]`, and both statements specialise. I checked N=2, r=1 in characteristic 2: `D(1) = t+1` and `D(x_1+x_2) = (qt+1)(x_1+x_2)`. No README target says this, though. Adding one sentence to §1.1 would close the gap: `D_N^r m_λ` has coefficients in `ℤ[q,t]`, hence pole cancellation and commutation hold after every specialisation of q and t in every field.

## C02 — The caution in §2.3 names q=1 where the preceding sentence concerns t=1

"Prove the t=1 specialization … Do not substitute q=1 directly into the generic scalar-product formula." The form `z_λ ∏ (1−q^{λ_i})/(1−t^{λ_i})` has its pole at t=1; at q=1 it is identically zero. As written, the caution does not protect the t=1 statement it follows. Either write t=1, or say both: the form is singular at t=1 and degenerate at q=1.

## C03 — The `*Needs:*` line of §3.1 names no supplier

"stable ring and Hall-form suppliers" leaves the reader to guess the sections. From the rest of the README these are SchurWeyl §7.5 (the ring `Λ` over `Q(α)` and the power-sum presentation) and §7.9, with the α-form defined in §3.1 itself. Likewise "formal-series coefficients" in §3.2 is Mathlib's `LaurentSeries`/`PowerSeries`. Name them.

## N01 — Process text and pull-request numbers in the README

"(open #3344)" and "open #4778" in §2.3 should be the roadmap names alone. These sentences describe the drafting rather than the mathematics and will date: "These future stable carriers are not fabricated as already implemented Lean declarations"; the commit hashes and "Elaboration is checked on OD only, with the exact receipt recorded in the PR description" under "Supplier baseline and native statements"; "The owner's copy and the second-edition cover/contents were inspected". The credit lines can stay.

## N02 — TeX-style sub- and superscripts outside code spans

About seventeen places (for example `⟨p_λ,p_μ⟩_{q,t}`, `q^{λ_i}`, `ω_{q,t}`, `P_{λ/μ}` in the Conventions, §§2.1, 2.2, 3.1). Put each formula in a code span.

## N03 — Form of `Suggested.lean`

- The six definitions have no docstrings.
- No Lean name appears in the README, so a prose statement cannot be matched to its formal one.
- Inside the namespace, `Rat` shadows Lean's rational numbers and `Poly` duplicates the name of Mathlib's `Poly`; names such as `RatFun` would avoid surprises.
- The module docstring does not say that the README is the roadmap.

## N04 — A Check that pins the orientation of the coefficient

The two operator examples (`D_1^1 f(x) = f(qx)`, `D_2^2(1) = t`) do not separate `(t x_i − x_j)` from the plausible wrong variant `(x_i − t x_j)`: both give `D_2^1(1) = 1 + t`. `D_2^1(x_1 + x_2) = (qt + 1)(x_1 + x_2)` does; the variant gives `(q + t)(x_1 + x_2)`.

## Questions for the author

- §3.1 cites Stanley, Theorem 1.1, "for the normalization statement". As I recall the paper, Theorem 1.1 normalises `J_λ` by the coefficient `n!` of `m_(1^n)`, and the product `∏(α a(s) + l(s) + 1)` as the coefficient of `m_λ` is a later theorem (5.6). Is 1.1 the intended locator for `J_λ = c_λ(α) P_λ`? I had no legal copy to check.
- §1.2 cites VI.4 (4.7)–(4.13) for the commutation of the `D_N^r`. Is commutation inside that range, or is it stated a little later in VI.4? Same obstacle.
- The docstring of `difference_preserves` cites VI.3 (3.5)–(3.6) and §1.1 cites (3.1)–(3.10) for the same statement. Which is meant?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 operator `D_N^r`, diagonal `e_r(q^{λ_i}t^{N−i})` | N=1 r=1; N=2 r=2 on 1; N=2 r=1 on 1 and on `x_1+x_2`; r=0; r>N | `f(qx)`; `t = e_2(t,1)`; `1+t = e_1(t,1)`; `(qt+1)m_1 = e_1(qt,1)m_1`; id; empty sum 0 | consistent | N04 |
| `difference` (Lean) against 1.1 | r=0 exponent `0*(0−1)/2` in ℕ; denominators `x_i − x_j`, i∈I, j∉I | exponent 0; `r(r−1)` even so division exact; denominators nonzero in the fraction field | matches README formula | none |
| `difference_preserves` | char 2, N=2, r=1; q=0; arbitrary k | `D(1)=t+1`, `D(x_1+x_2)=(qt+1)(x_1+x_2)`; integrality over `ℤ[q,t]` | true at stated generality | C01 |
| `difference_commutes` | generic by diagonalisation; arbitrary q,t by specialisation from `ℤ[q,t]` | both sides `e_r e_s`-eigen on `P_λ`; polynomial identity specialises | true | C01 |
| 1.2 existence, examples | `P_(1)`, `P_(1,1)`, `P_(2)` at q=t, t=1, q=0 | coefficient of `m_11` in `P_(2)`: 1 (Schur), 0 (monomial), `1−t` (Hall–Littlewood) | consistent with 2.3 | R01 |
| Conventions: form, `b_λ` | sign of `(1−q^r)/(1−t^r)` on (0,1); t=1; q=1 | positive; pole; zero | positivity claim true | C02 |
| 2.1 Cauchy kernel, `ω_{q,t}`, inversion | `(1−q^{−r})/(1−t^{−r})` | `(t/q)^r (1−q^r)/(1−t^r)`, so degree d scales by `(t/q)^d` | correct | none |
| 2.2 skew functions | adjoint with respect to the deformed form versus SymmetricFunctions §2.1 (standard form) | different forms; §2.2 defines its own adjoints, coproduct from SchurWeyl §7.7 | sound | none |
| 2.3 boundaries | q=t, t=1, q=0; `b_λ(0,t)` | `s_λ`, `m_λ`, monic HL `P`; `∏_i ∏_{k≤m_i}(1−t^k)` from arm-0 cells | P side sound; Q unowned | R02, C02 |
| 3.1 Jack, `c_λ(α)` | λ=(2), (1,1) | `c_(2)=α+1`, `c_(1,1)=2`; `J_(2)=(α+1)m_2+2m_11=p_1²+αp_2`; `J_(1,1)=2m_11=p_1²−p_2` | examples correct | C03 |
| 3.2 degeneration | `P_(2)` with q=t^α, t→1; power-sum ratio | `2(1−t)/(1−t^{α+1}) → 2/(α+1)`; ratio → α, form → `z_λ α^{ℓ(λ)}` | agrees with 3.1 | none |

- Downstream use: finite-variable `P_λ` (DoubleAffineHeckeAlgebras §2.2), 7 clauses: field with q,t independent → Mathlib `AlgebraicIndependent`; partition → `Nat.Partition`; `ℓ(λ) ≤ N` → Mathlib; `m_λ` → `MvPolynomial.msymm`; dominance → Tau Ceti `Nat.Partition.Dominates`; `D_N^r` → §1.1; uniqueness → §1.2. Statable, absent: R01.
- Downstream use: Jack basis at α=2 (FiniteGelfandPairsAndZonalPolynomials §3.2), 6 clauses: `Λ` over `Q(α)` → SchurWeyl §7.5; `p_λ` basis → SchurWeyl §§7.5, 7.9; `z_λ` → Tau Ceti `zPart`; α-form, `P^(α)`, `c_λ` → §3.1; regularity at α=2 → §3.1 (real α>0). Not statable at the pins (no stable ring).
- Downstream use: Cauchy identity (§2.1), 4 clauses: completion → SymmetricFunctions §1.4; two-alphabet kernel → SymmetricFunctions §1.5; `P`, `Q` → §1.2; exponential of power sums → SchurWeyl §7.5. Not statable at the pins.
- Source locators checked against the text: 0 of 9 (see Not verifiable).
- Library declarations opened at the pin: `MvPolynomial.msymm` (Mathlib, Symmetric/Defs), `Nat.Partition.Dominates`, `TauCeti.msymmBasis`, `TauCeti.hallInner`, `TauCeti.zPart`; no Macdonald, Jack or stable symmetric-function declaration in either library.
- Cross-roadmap citations resolved: SchurWeyl §§7.3, 7.5, 7.7, 7.9 and SymmetricFunctions §§1.1–1.5, 2.1 exist on main with the cited subjects; SmoothRepresentationsOfLocalGroups §SR.4.3 holds `P_λ(X; t)` only; DoubleAffineHeckeAlgebras §3.2 and FiniteGelfandPairsAndZonalPolynomials §3.2 read at their open heads.
- Dependency check: `depcheck: 49 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: two `sorry` warnings only. `#check @name` on all eight declarations: no binder lost. One-tactic probe (`simp` with the definitions, `rfl`, `aesop`): neither theorem closes; no padding.
- Automatic checks: the two that failed (TeX-style syntax, pull-request numbers) are real and are N02 and N01. The pull request changes nothing outside the folder. Title and description are consistent with the head.

Overlap check: read DoubleAffineHeckeAlgebras, FiniteGelfandPairsAndZonalPolynomials, AffineHeckePolynomialRepresentations, PSHAlgebras, SymmetricPolynomialsAndBinaryForms, HallAlgebraOfFiniteAbelianPGroups, SymmetricFunctions, SchurWeyl; `P_λ(q,t)`, `Q_λ`, Jack functions: this roadmap (SymmetricFunctions excludes them, the two consumers cite §§1–3); evaluation, Pieri and norm formulas: DoubleAffineHeckeAlgebras §3.2; Hall–Littlewood `P_λ(X;t)`: SmoothRepresentationsOfLocalGroups §SR.4.3; Hall–Littlewood `Q`: no owner (R02).

Source independence: 0 passages compared with 0 sources (neither cited text could be read); largest share Macdonald1995, 8 of 9 locators; contents not compared with Macdonald1995 (unread). By the README's own locators the sections map to VI.3, VI.3–4, VI.2/4–5, VI.7, VI.4/III.2, VI.3–4 examples/VI.10, VI.10: not one to one, and the order is forced by §1.1 → §1.2 → §2.1 → §2.2 and §§1.2, 3.1 → §3.2.

Research link: Layers 1–2 are the symmetric-function theory of Macdonald (1995, Ch. VI) and Layer 3 the Jack functions of Stanley (1989); they feed the double affine Hecke comparison (Macdonald 2003; Ram–Yip) and the zonal polynomials of (S_2n, H_n). Rests on the README and the two consuming roadmaps.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed. (all locators of §§1.1, 1.2, 2.1, 2.2, 2.3, 3.1, 3.2 and of the `difference_preserves` docstring): no legal copy; the publisher's page refused access. The statements were checked by computation, the equation numbers and pages were not.
- Stanley, *Some combinatorial properties of Jack symmetric functions*, Theorem 1.1, pp. 77–78: paywalled at the publisher; recorded as cited by its locator without the text.
- §3.2's sentence that the textbook's route is by tableaux and Pieri formulas: same obstacle.

## Source issues

- none

## For the human reviewers

- **Not tested.** Macdonald 1995 carries 8 of the 9 locators and could not be read legally: wording and arrangement were not compared with it, and no equation number or page was checked.
- **Licence.** Stanley 1989 is cited by locator only (publisher paywall); a copy exists on a page the sources service could not confirm as the author's own.

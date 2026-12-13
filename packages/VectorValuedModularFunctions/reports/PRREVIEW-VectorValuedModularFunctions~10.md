# Review of VectorValuedModularFunctions (pull request #5705 at cceb3ba)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 130 changed lines since `568cd66`. The two added sections, §1.5 (coefficient growth and lower-weight vanishing) and §3.3 (nonnegative-coefficient rigidity), were recomputed step by step and every inequality and statement in them holds; no layer or item of the README on `main` is removed or renumbered. One finding: both new results are statable at the pins and neither is in `Suggested.lean` or named in its docstring. There is one format note. The Knopp–Mason 2003 text could not be read (the publisher's host was down), so its locators are unverified and a human should know the wording was not compared with it.

## R01 (P2) — The two results this change adds are statable at the pins, but `Suggested.lean` states neither and its docstring does not mention them

The change makes the Knopp–Mason coefficient theorem (§1.5) and the nonnegative-coefficient rigidity (§3.3) targets of the roadmap, and the Summary now lists them beside the two results the Lean file does state. An implementer who takes `Suggested.lean` as the acceptance test would finish without proving either. The section "Mathematical interfaces" (line 348) still says the file states two theorems and "the remaining proposed interfaces are described below in prose", and its table has no row for §1.5 or §3.3; the module docstring names only the augmented principal part as not statable.

Both are statable with the carriers `compare_via_scalar_sturm` already uses. The following elaborates against the pinned Mathlib with `sorry` as the only warning (imports `Mathlib.NumberTheory.ModularForms.Basic`, `Mathlib.Analysis.Asymptotics.Defs`, `Mathlib.Analysis.SpecialFunctions.Pow.Real`):

```lean
theorem nonneg_cuspidal_vanishes {d : ℕ} (k : ℤ) (ρ : SL(2, ℤ) →* GL (Fin d) ℂ)
    (F : ℍ → Fin d → ℂ) (hol : ∀ j, MDiff fun τ => F τ j)
    (haut : ∀ (γ : SL(2, ℤ)) (τ : ℍ) (j : Fin d),
      SlashAction.map k γ (fun z => F z j) τ = (ρ γ).1.mulVec (F τ) j)
    (N : Fin d → ℕ) (hN : ∀ j, 0 < N j) (a : Fin d → ℕ → ℝ) (ha : ∀ j n, 0 ≤ a j n)
    (hexp : ∀ (j : Fin d) (τ : ℍ), HasSum
      (fun n : ℕ => (a j n : ℂ) * Complex.exp (2 * π * Complex.I * n * τ / N j)) (F τ j))
    (h0 : ∀ j, a j 0 = 0) : F = 0 := sorry
```

The growth theorem elaborates in the same way as `∃ A : ℝ, 0 ≤ A ∧ ∀ k F, … → (∀ j, (fun n => a j n) =O[atTop] fun n : ℕ => (n : ℝ) ^ ((k : ℝ) + 2 * A)) ∧ ((k : ℝ) < -2 * A → F = 0)`, with the same holomorphy, automorphy and `HasSum` hypotheses and complex `a`. The smallest change: add these statements (the growth bound with its cuspidal and lower-weight clauses, the cuspidal vanishing and the weight-zero constancy) to `Suggested.lean`, and add their two rows to the interface table.

## N01 — Missing spaces in the added text

"Section1.5", "Sections1.5 and3.3", "Lemma4.1", "Lemma4.2", "Knopp–Mason2003", "Acta Arithmetica110.2 (2003),117–124" and "pp.123–124" (lines 281–282, 375, 401) run a word into a number.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.5 S-factor count ≤ `1+log|c|/log 2` | c=0; \|c\|=1; \|c\|=2 with tie; induction \|c'\|≤\|c\|/2 | c=0: 0 factors; \|c\|=1: 1 = 1+0; \|c\|≥2: 1+(1+log₂(\|c\|/2)) = 1+log₂\|c\| | holds | none |
| §1.5 new bottom entry of `S T^(−q)γ` | γ=[[a,b],[c,d]], S=[[0,−1],[1,0]] | product = [[−c,−d],[a−qc,b−qd]]; bottom-left a−qc, modulus ≤ \|c\|/2 | holds | none |
| §1.5 `‖ρ(γ)|U‖≤C_- L μ^A`, `A=log L/(2 log 2)` | L=1 (trivial ρ); general L | L^(1+log₂\|c\|) = L·\|c\|^(2A) ≤ L·μ^A since c²≤μ; L=1 gives A=0, bound C_- | holds | none |
| §1.5 `μ(M)≤(9/4)(c²+d²)` | nearest-multiple top row | a²+b² ≤ (c²+d²)/4 + 1/(c²+d²); total ≤ (5/4)s+1/s ≤ (9/4)s for s≥1 | holds | none |
| §1.5 `c²+d²≤2|cz+d|²` on the domain | \|x\|≤1/2, \|z\|≥1 | \|cz+d\|² ≥ c²+d²−\|cd\| ≥ (c²+d²)/2 | holds | none |
| §1.5 `v≤y+1/y` | c=0; c≠0 | c=0: y=v; c≠0: \|cz+d\|²≥v², so y≤1/v | holds | none |
| §1.5 U⊆W and T unitary on U | periods N_j, N=lcm | F(τ+N)=F(τ) gives R^N=1 on U; x^N−1 separable, so U lies in ordinary root-of-unity eigenspaces | holds | none |
| §1.5 growth exponents | σ=k/2+A≥0 at y=1/n; cusp case; σ<0 | (1+n²)^σ ≍ n^(k+2A); cusp: v^σ·exp(−cv) bounded gives n^σ; σ<0: \|a(n)\|≤C·y^(−σ)·exp(2πny/N)→0 | holds | none |
| §1.5 Check E₄, Δ with A=0 | trivial ρ | entire bound n⁴ (true order n³); cusp bound n⁶ (Hecke) | true | none |
| §1.5 negative control | F=(τ,1), standard ρ, k=−1 | automorphic but ρ(T) unipotent on U, no periodic expansion: excluded by the hypothesis | consistent | none |
| §3.3 cuspidal vanishing | S at iy; monotonicity | F(iy)=(iy)^(−k)ρ(S)⁻¹F(i/y)→0; 0≤F_j(iy₀)≤F_j(iy) for y<y₀ | holds | none |
| §3.3 weight zero | derivative | F′(γτ)(cτ+d)^(−2)=ρ(γ)F′(τ); coefficients (n/N_j)a_j(n)≥0, constant term 0 | holds | none |
| §3.3 Checks | E₄; constant 1; j | E₄=1+240q+…, a(0)=1≠0, weight 4; constant allowed at k=0; j has a pole | true | none |
| R01 probe statements | elaborated at the pins | two declarations, `sorry` the only warning | statable | add to `Suggested.lean` |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Summary | QSeriesPartitionsAndMockModularForms §8.1 | yes, on main | yes | automorphic spaces |
| Summary | QSeriesPartitionsAndMockModularForms §8.4a | yes, on main | yes | fixed-cusp expansions |
| 3.3 | QSeriesPartitionsAndMockModularForms §8.4a | yes, on main | yes | finite-order diagonal case; cited "wherever its hypotheses apply", expansions otherwise supplied |

- Source locators checked against the text: 0 of the 4 Knopp–Mason 2003 locators (unreadable); page range 117–124 confirmed from the DOI's Crossref record; arXiv:0910.3976v1 lines 22–25, 79–83, 444–445, 1037–1042 confirm that the 2003 paper proves polynomial bounds for entire forms, the halved cuspidal exponent and vanishing below a weight.
- Library declarations opened at the pin: `ModularGroup.exists_smul_mem_fd`, `ModularGroup.three_le_four_mul_im_sq_of_mem_fd` (`Mathlib/NumberTheory/Modular.lean`), `ModularGroup.exists_bound_fundamental_domain_of_isBigO` (seminormed target, continuous f) and `UpperHalfPlane.qExpansion_coeff_eq_exp_mul_fourierCoeffOn` (`Mathlib/NumberTheory/ModularForms/Bounds.lean`): 4 of 4 exist and take the inputs §1.5 gives them.
- Cross-roadmap citations resolved: 3 of 3. Of the seeded sample only §1.5 and §3.3 fall in the change; the other ten targets are untouched and unaffected.
- Merge base against head: 4 layers kept, 0 removed or retitled, 2 headings added; no file outside the folder changed; the description's sentences agree with the head.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else; its two signatures are unchanged by this pull request.
- Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`.
- Downstream use: §1.5 growth bound, 6 clauses: carrier and automorphy → §1.1; U stable → §1.2; unitarity of T on W → §1.3 and pinned finite-group unitarization; domain bound → the four Mathlib declarations above; expansions → hypothesis; SL₂ decomposition → §1.5 itself. §3.3, 4 clauses: carrier → §1.1; expansions → hypothesis (§8.4a where applicable); differentiation and identity theorem → Mathlib; weight-two transfer → §3.3 itself.
- Overlap check: read PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations, ModularFormsPartII; nothing shared (none states a coefficient growth bound, a lower-weight vanishing or a nonnegative-coefficient rigidity; the first two consume §§1.1–1.2 and 2.1 here, which are unchanged). The one other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 3 passages (the statement and the route of §1.5, the statement of §3.3) compared with 1 source (arXiv:0910.3976v1 §4), none shared; the source the change cites, Knopp–Mason 2003, could not be read, so nothing was compared with it; arrangement not compared (no layer added, removed or reordered).

Research link: §1.5 and §3.3 specialise Knopp–Mason (2003); Knopp–Mason (2009, arXiv:0910.3976v1, introduction and Theorem 4.1) extend those bounds to logarithmic forms and report applications to rational vertex operator algebras. Rests on the README's references and that text.

## Not verifiable

- Knopp–Mason, Acta Arith. 110.2 (2003): the coefficient theorem (p.118), its proof (pp.121–123), Lemma 4.1 (p.123), Lemma 4.2 (pp.123–124) and the form of the expansions (pp.117–118). The DOI's publisher host answered HTTP 502 on four attempts; no arXiv version exists; the 2004 sequel on Project Euclid offered no PDF. The statements were verified by direct computation instead.

## Source issues

- **Misprint** in Knopp–Mason, *Logarithmic vector-valued modular forms* (arXiv:0910.3976v1) at References, entry [KM1], p.21: the source says the 2003 Acta Arithmetica paper occupies pages 117-122; it should be 117–124, as the DOI's record gives; affects nothing.

## For the human reviewers

- Not tested: Knopp–Mason 2003 (DOI 10.4064/aa110-2-2), the only source the change cites, could not be read; the wording of §§1.5 and 3.3 and its four locators were not compared with it.

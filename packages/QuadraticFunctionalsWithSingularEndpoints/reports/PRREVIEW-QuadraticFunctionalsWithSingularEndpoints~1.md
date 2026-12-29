# Review of QuadraticFunctionalsWithSingularEndpoints (pull request #10000 at eb49fc9)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the thirteen sections was recomputed (the identities, the Riccati equation of 2.3, the limits and the jump of Layer 4, and every number in the Checks), and each `Suggested.lean` signature agrees with its README statement. There are two small corrections and one format note, none blocking. None of the five cited books could be read legally, so their page locators and the wording against them are unchecked; that and the relation to the author's own Lean repository are left to the human reviewers.

## C01 — The main theorem of 3.2 and the notion of a principal solution carry no locator, although the literature has both

A reader of 3.2 cannot tell whether "principal at `a`", with the divergence of `∫ dx/(fv²)`, and the existence and uniqueness target are the literature's or this roadmap's own; the only locators of the section are the two physics texts for the case `α = 2`. The same holds for 2.2, 2.3, 3.1, 3.3 and 4.2–4.4, which cite nothing for their general statements.

The definition and the first target of 3.2 are in Gesztesy, Littlejohn and Nichols, *On self-adjoint boundary conditions for singular Sturm–Liouville operators bounded from below*, arXiv:1910.13117v2: Theorem 4.2 (iii) with (4.4)–(4.5), Definition 4.3 and Lemma 4.4 (i)–(ii) (`GLN` lines 517–582, read), under weaker hypotheses on the coefficients; they name Leighton–Morse and Hartman, *Ordinary Differential Equations*, Chapter XI, as the origin (line 504–506; Hartman not opened). Adding these locators at the definition and at the first target of 3.2 would be enough; for the sections whose general statement is proved here and not taken from a text, one sentence saying so would tell the reader where the proof route is the only support. I checked each of those routes (table below) and found no gap.

## C02 — Section 2.2 stands under Layer 2's limits in the README, and without them in Lean

The sentence that opens Layer 2 (line 168) puts every section of the layer under `f/x^α → A` and `g/x^{α−2} → −C`. The target of 2.2 (line 206) and `exists_isNonneg_near_of_critical` use only the two lower bounds, with no limit and no upper bound, and the route needs no more. A reader matching the two would look for the missing hypotheses. A clause in 2.2 such as "only these lower bounds are assumed" would settle it.

## N01 — Twenty docstrings in `Suggested.lean` are a section number only

`/-- §1.1 -/`, `/-- §2.1 -/` and the like do not state the mathematics; one sentence each (as `IsSmall`, `IsPrincipal` and `IsOuterSolution` already have) would let the file be read without the README beside it.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 completing the square | expand; `w=−tan x`, `f=1,g=−1`; `u=sin(πx/4)` on `[0,4]` | integrand difference `=(wu²)'`; `w'+w²=−1`; energy `2(π²/16−1)=−0.7663` | true | none |
| 1.1 Wronskian | `f=1+|x|`, `u=1`, `v=sign(x)log(1+|x|)` | derivative of `u(fv')−(fu')v` is `0`; constant `1` | true | none |
| 1.1 approximation | `c=d` (then `w=0`); general | `w'=0` a.e. off `[c,d]`, `∫w'=0`; sup bound `(d'−c')^{1/2}‖ψ−w'‖₂` | true | none |
| 1.2 Jacobi | `f=1,g=−1`, `v=sin x`; `b=π`; `b=4` | nonneg iff `π²/b²≥1`; zero at end allowed; corner term `2ε(fv')(c)ψ(c)` | true both directions | none |
| 1.3 positive solution, Riccati | `g=−1/(4x²)`, `v=√x`; `(0,4)` | `v''=−x^{−3/2}/4=gv`; every `sin(x+s)` has a zero | true | none |
| 2.1 both targets | model powers; `α=2`: `C=1/2`, `3/16`; `α=1` | form `∫Aφ'²+((α−1)²A/4−C)φ²`; exponents `−1/2±i/2`, `−1/4,−3/4`; `e^{2π}=535.49` | true | none |
| 2.1 Hardy inputs | `p=2`, `ε=α/2` in both Tau Ceti inequalities | constant `(1/2−α/2)^{−2}=4/(α−1)²`, weights `x^{α−2}`, `x^α`; `ε<1/2` ⇔ `α<1` | matches | none |
| 2.2 critical case | `u=x^{(1−α)/2}φ`; `g=−1/4−k/log²x`; `α=1,σ=1` | main part `A∫xφ'²`; error `≤ const·δ^σ∫xφ'²` via `4/σ²`; `φ''=−kφ/t²` oscillates iff `k>1/4` | true | C02 |
| 2.3 three targets | Riccati in `t=log x`; `g=0`, `−x²`, `1/log x`, `−1/4` with `f=x²` | `dr/dt=(1−α)r+x^{2−α}g−(x^α/f)r²` → `−(r−Ap₁)(r−Ap₂)/A`; `p₂` attracts as `t→−∞`; `−log x`: `xv'/v=1/log x→0` | true | none |
| 3.1 density, energy inequality | cutoff on `(ε,2ε)`; `u=x^{−1/4}−1`; `u=cos(πx/2)` | `fχ'²u²≤4Mx^{α−2}u²`; `fu'²=x^{−1/2}/16`; energy `π²/8−c/2<0` with `x^{−2}u²` not integrable | true; Check excludes the wrong class | none |
| 3.2 existence, uniqueness, criterion, small solutions | `f=x²`: `v=1`, `1/x`, `sin κx/x`, `x^{−1/2}J₀`; `cos x` | `∫dx/x²=∞`; `fv²=1`; `1/(xJ₀²)~1/x`; `(w/v)'=−k/(fv²)` forces `k>0`; `(∫dx/x)²≤∫x^{α−2}v²∫x^{−α}v^{−2}` | true both directions | C01 |
| 3.3 separation | log cutoff; `f=1` on `(−1,1)`; `f=|x|^β`, `β<1` | cost `≤MK²‖u‖²∞/log(1/η)`; halves `c≤π²`, whole `c≤π²/4`; `∫fu'²≥1−β` | true; bound sharp | none |
| 4.1 limits, data | `z=y'−cy log x`; `y''=y/x` | `z'=(r−c²log²x)y−c(log x)z`; `y'−log x` = 1.099762, 1.153426, 1.154417; `2γ=1.154431` | true | none |
| 4.2 outer solution | `q=0`; `q=1/x`, `L=1`; `q=−π²/L²` | `D=−1/L₁−1/L₂`; `y₁⁺=0.978569`, `y₁⁻=−1.737467`, `D=−0.758899`; no outer solution | true | none |
| 4.3 energy and minimum | integration by parts; `u=1−x²`; `q=1/x` | energy `=−y(δ)y'(δ)+y(−δ)y'(−δ)→−D`; `8/3≥2`; outer energy 0.584050, 0.700996, 0.746938 → 0.7589 | true | none |
| 4.4 derivative of the jump | `q=0`, `L→∞`; `k²−2/cosh²x`; `q=−c` | `D(κ')−D(κ)=−(κ'−κ)∫y_κy_κ'`; `1/√κ`; quadrature 10.0000, 2.0000, 0.6250; pole at `c'=π²` | true | none |
| `isSolution_iff_isJacobi` | proved in the file | closes by `simp`; stated as the identification of the two equations, not a target | sanity check | none |
| Lean vs README, all 25 sorried theorems | signature against prose, one by one | same hypotheses and conclusions except 2.2 (Lean has no limits) | agree | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none) | no `*Needs:*` line cites another roadmap | — | — | suppliers are Mathlib and Tau Ceti only |

- Downstream use: criterion of 3.2, 5 clauses: `f>0`, `g` continuous → hypotheses; solution → `IsJacobi`; principal → `IsPrincipal`; nonnegative → `IsNonneg`/`IsTrial`/`energy`; no zero → stated. Stated as `isNonneg_iff_principal_ne_zero`.
- Downstream use: positivity near a power-type point (2.1, 2.2), 4 clauses: limits of `f/x^α`, `g/x^{α−2}` → hypotheses; threshold → stated; `IsNonneg` → definition; Hardy → Tau Ceti `hardy_rpow_weight_le`, `hardy_tail_rpow_weight_le`. Stated.
- Downstream use: the jump as minimal energy (4.3), 5 clauses: `q=c/x+r` → hypotheses; outer solution and `D` → `IsOuterSolution`; class of `u` → hypotheses `hu'`, `hu`; symmetric limit → `outerEnergy`; sidewise nonnegativity → `IsNonneg`. Stated.
- Source locators checked against the text: 0 of 11 (five books, none readable legally). Read instead: arXiv:1910.13117v2 §4 for the notion of 3.2.
- Library declarations opened at the pin: Tau Ceti `hardy_rpow_weight_le`, `hardy_tail_rpow_weight_le` (`MeasureTheory/Integral/Hardy`), `hardy_integrableOn_Ioc_div_sq` (`Analysis/Inequalities/Hardy/Interval`), the three Carathéodory theorems (`Analysis/ODE/Caratheodory`), `mul_wronskian_eq_of_sturmLiouville`, `scalarIndex`, `hasDerivAt_jacobi_logDeriv`, `radialHardy_weighted_remainder`, `exists_radialHardy_weighted_lt`; Mathlib's three by `#check`. All exist and say what the README says of them. No Tau Ceti or Mathlib declaration states a target (searched Jacobi, Riccati, conjugate points, nonoscillation, principal solutions).
- Cross-roadmap citations resolved on main: RegularSturmLiouvilleProblems §§1.1–1.4, 2.1–2.4; OperatorTheory/UnboundedOperators §§4.7, 4.8, 4.10; HardyHilbertAndCarlemanInequalities §§2.2, 2.3; RiemannianGeometry (index forms, R3); VariationalMethods. All exist and are described correctly.
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. All automatic checks passed.
- Elaboration: `Suggested.lean` elaborates with 25 `sorry` warnings and nothing else. One-tactic probe (`simp`, `simp_all`, `rfl`) on a copy: none of the 25 closes. No section hypothesis variables exist, so no binder can be lost.
- Pull request text: counts (25 sorried, 1 proved, 4 prose targets), suppliers and pins (Lean 4.37.0-rc1, Mathlib `9a422c5`, Tau Ceti `9843f4f`) agree with the head. `metadata.toml`: `math.CA`, `core = true`, correct.
- Filed text: none found.
- Overlap check: read RegularSturmLiouvilleProblems, HardyAndRellichInequalitiesInSeveralVariables, TransportTheoremsForMovingDomainsAndLevelSets, HalfPlaneZerosAndCauchyIntegrals, PeriodAndActionIntegralsOfPotentialWells; nothing shared. OperatorTheory/UnboundedOperators §4.8 uses the principal-solution boundary condition without defining principal solutions; the definition and the criteria are owned here only.

Source independence: 3 passages (the definition and the two first targets of 3.2) compared with 1 source read (arXiv:1910.13117v2 §4), none shared; the five cited books could not be read, so no passage was compared with them; largest share Biskamp, 4 of 11 locators; its contents not compared (text not readable). The layers are not ordered as any one cited book: Layers 1–3 and Layer 4 draw on different texts.

Research link: Layers 2–3 are the oscillation theory of principal solutions (Leighton–Morse, Hartman) that Gesztesy–Littlejohn–Nichols (arXiv 2020, §4, read) use for semibounded singular Sturm–Liouville operators; the README names Suydam's and Newcomb's criteria (Freidberg 2014) and tearing modes (Biskamp 2000). Rests on both.

Scope: mainstream mathematics — classical analysis of second-order equations. Carriers: Giaquinta–Hildebrandt and van Brunt (Springer, by DOI prefix only), Freidberg, Goedbloed et al. and Biskamp (Cambridge University Press, DOI landing pages resolved); principal solutions verified in arXiv:1910.13117v2 §4, citing Hartman. No statement rests on the author's repository.

## Filed text

Filed text: none found.

## Not verifiable

- Giaquinta–Hildebrandt, Chapter 5, §§2.1–2.2, pp. 279–284 (1.1, 1.2): paywalled; no legal copy found.
- Van Brunt, Theorems 10.4.3 and 10.4.6, pp. 236–237 (1.2): paywalled.
- Freidberg, §§11.5.2–11.5.3, pp. 465–475 (2.1, 3.2): publisher page only, no open text.
- Goedbloed et al., (9.110)–(9.112), p. 350, and §7.5.3, p. 289 (2.1, 3.2): publisher page only.
- Biskamp, (4.17)–(4.19), (4.22)–(4.23), (4.30), pp. 86–89 (4.1–4.3): publisher page only.
- The statement of the pull request's description and of the README's last section about what lean-plasma proves at `800389f`: the repository was not opened.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" names lean-plasma (Braams, Apache 2.0), the pull request author's own repository; `Suggested.lean` was not compared with it.
- Not tested: none of the five cited books was readable legally, so the wording and the arrangement were not compared with them (largest share Biskamp, 4 of 11 locators).

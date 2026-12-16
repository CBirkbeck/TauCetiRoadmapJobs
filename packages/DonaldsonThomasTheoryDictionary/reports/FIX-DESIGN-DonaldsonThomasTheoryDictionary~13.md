# FIX-DESIGN-DonaldsonThomasTheoryDictionary~13

This round repairs review REV-DESIGN-DonaldsonThomasTheoryDictionary~12: the finding F01 (P2), which
the review's table also calls R01, and the four small corrections C01–C04. All are applied. Files
changed, relative to `packages/DonaldsonThomasTheoryDictionary/`: `design/README.md` and
`design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

3.2, second Check: "with n ≥ 1 … acts by (−1)ⁿ on the reduced cohomology H̃^(n−1), the stalk of
PV at the origin; for n ≥ 2 this is H^(n−1) (BBDJS15 (2.11))". For n = 1 the swap has eigenvalues
±1 on H⁰ = ℚ² and is −1 on H̃⁰; n = 0 is the f = 0 Check. Plan test synced.

## C01 (small correction) — applied

1.1 "Properties (cited)": the Milnor-fibre formula now reads "For f regular on a smooth complex
scheme U … at every complex point x of Crit(f) (BEH09 eq. (4) …; JS12 Theorem 4.7 … with
Proposition 4.2 (c) …)". The last Check of 3.2, which uses the formula, now says "For U a smooth
complex scheme this is ν_X(x)".

## C02 (small correction) — applied

10.1, local regularity: "the k-points of countably many schemes S_i" now reads "the sets S_i(k̄) of
points over an algebraic closure k̄ of k of countably many schemes S_i". The two occurrences in the
plan's 10.1 entry (statement and the `indConstructibleCategories` API statement) were regenerated
from the README.

## C03 (small correction) — applied

"PT09 §1, p. 3" now reads "PT09 §0, p. 3" in 5.1 and 11.1. In plan.json this covers the 5.1
statement and `locator.where`, and the 11.1 statement and `locator.where`, so all three plan
occurrences the review counted are fixed. PT09's `cited_for` (5.1, 11.1) is unchanged.

## C04 (small correction) — applied

4.5 "Atlases": after "(EtaleHomotopyTypes §5.4)" a new passage explains how that section, stated
for schemes, passes to 𝔛. Colimits of prestacks are universal and the realisation preserves them.
Over each point Spec A → 𝔛, an étale cover that lifts to U lets §5.4 identify the realisations. The
plan's `atlases` API and statement follow.

## Evidence

**F01.**
- BBDJS15 Example 2.14 (pp. 13–14; BBDJS15 lines 576–603) is stated "for n > 1". It identifies PV
  with H^(n−1) of the Milnor fibre (2.11), takes the monodromy to be d(−1) on T*S^(n−1), and
  multiplies by (−1)ⁿ. Line 603 says that (2.12)–(2.13) "also hold for n = 0, 1, though (2.11) does
  not".
- The reduced cohomology is the right group: PV = pφ_f(ℚ[n]) = φ_f(ℚ)[n − 1], and the stalk of
  φ_f(ℚ) at 0 is H̃^*(MF). So the stalk of PV is H̃^(n−1)(MF) in degree 0. The x³ Check of 3.2
  already says this ("the reduced cohomology H̃⁰, of rank 2").
- Recomputed:
  - n = 1: MF = {±√δ}. The swap acts on H̃⁰ = ℚ·([+] − [−]) by −1 = (−1)¹, and τ = (−1)¹·(−1) = 1.
  - n = 2: MF ≃ S¹, and the antipodal map has degree +1.
  - n = 3: the antipodal map of S² has degree −1.
  - n = 0: f = 0 on a point, PV = ℚ and M = 1 = (−1)⁰.
- Pattern sweep. I grepped for `H^(n−1)`, `S^(n−1)`, "Milnor fibre", `z₁²` and "reduced cohomology".
  - The overview headline and the first Example of Layer 3 state only the conclusion, which holds
    for every n ≥ 0.
  - The 3.3 Check on (pt, ℂ, z²) uses n = 1 and only the conclusion τ = id.
  - The 0.3 Check "x^k has k points" makes no monodromy claim.
  - None of these needed a change.

**C01.**
- BEH09 eq. (4) (pp. 8–9; BEH09 lines 334–341) is stated for a regular function on a smooth
  scheme, at C-valued points.
- JS12 Theorem 4.7 (p. 38; JS12 lines 1836–1839) is about complex manifolds, using the analytic
  Behrend function of JS12 Proposition 4.2 (b).
- Proposition 4.2 (c) (p. 37; lines 1770–1773) makes the algebraic and analytic functions agree on
  X^an. So JS12 Theorem 4.7 covers the restricted algebraic statement.
- I chose to restrict the formula rather than define an analytic Behrend function. The roadmap
  never uses ν on a non-algebraic space: 1.1, 3.3 and 6.4 apply ν to schemes and stacks of finite
  type. Defining it would have needed MacPherson's analytic Euler obstruction, which no supplier
  owns.
- Pattern sweep. I grepped for `ν_` and "Milnor-fibre formula":
  - the 1.1 Check (x³ on 𝔸¹) and the 3.3 Check (Spec ℂ[x]/(x²)) are algebraic;
  - the last Check of 3.2 was the one analytic use, and it is now restricted.

**C02.**
- KS08 Definition 6 (p. 45; KS08 lines 1712–1721) takes a constructible set over k to be a subset of
  S(k̄), with X(k′) = X ∩ S(k′) for k ⊂ k′ ⊂ k̄.
- KS08 Definition 8 A3 (p. 47; lines 1782–1787) identifies the objects with ⊔ S_i(k̄). The
  extraction drops the bars, but "X(k) = X" at line 1721 only makes sense for k̄.
- Pattern sweep: the other "K-points" in the README are at algebraically closed K (Conventions, 0.1),
  and 4.2 already writes k̄-points.

**C03.** PT09 (arXiv v5): the contents page (PT09 lines 27–34) puts §0 Introduction at p. 2 and
§1 Definitions at p. 6. The two stability conditions are on p. 3 (lines 105–113), which is in §0, and
§1.1 starts at line 238 under the p. 6 marker. The running heads (for example "… 7" at line 262)
match the page markers.

**C04.** Here is the argument behind the new passage.
- P = colim U_• is the colimit of the Čech nerve, and P_A = P ×_𝔛 Spec A. By universality,
  P = colim_A P_A, and realisation preserves colimits. So it suffices that P_A^top → (Spec A)^an is
  an equivalence for each A.
- Let Q = colim Spec A′_• be the Čech nerve of an étale cover over which the point lifts to U. The
  map Spec A′_n → Spec A′ → U lifts it, so U ×_𝔛 Spec A′_n = (U ×_𝔛 U) ×_U Spec A′_n is a scheme.
- §5.4 then gives the two identifications:
  - for U ×_𝔛 Spec A′_n → Spec A′_n, row by row: (P_A ×_A Q)^top ≃ colim_n (Spec A′_n)^an ≃
    (Spec A)^an;
  - for the étale covers Spec(B ⊗_A A′) → Spec B, column by column: (P_A ×_A Q)^top ≃ P_A^top.
- Two-out-of-three finishes the argument.
- Probes:
  - B𝔾_m with U = pt gives B(ℂ^×) ≃ ℂP^∞, which is the first Check of 4.5.
  - [S/G] is covered because G-torsors are étale-locally trivial in characteristic 0.
  - The "general Artin stack" sentence is unchanged.

**Question for the author** (not a finding). The review asked whether MixedHodgeModulesAndIrregularHodgeTheory
§1.2 covers non-reduced schemes. On main its Conventions say "Varieties are separated schemes of
finite type over ℂ", and §1.2 builds D^b_c(X, Λ) on X^an. So I added one clause to our Conventions
("Perverse sheaves"): its varieties are separated complex schemes of finite type, not necessarily
reduced, and X and X_red carry the same complexes. This agrees with the 4.5 Check that
Spec ℂ[x]/(x²) realises to a point.

## Checks

- **Dependency check**, run after the last edit:

  ```
  candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
  depcheck: 37 roadmaps, 155 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line. A scratch copy of the unedited README gives the same counts, and
  so does the review.
- **Citations.** `roadmaps resolve` on the edited README (main 8cfa2e6, 350 open heads) reports no
  cross-roadmap citation and no Lean name that is found nowhere. The edits add no backticked name and
  no new supplier citation.
- **plan.json.**
  - The scratch section parser first reproduced the 1.1, 3.2, 4.5, 5.1, 10.1 and 11.1 statements,
    API statements and tests from the unedited README exactly. It then regenerated:
    - the six statements;
    - the API statements `propertiesCited` (1.1), `atlases` (4.5) and `indConstructibleCategories`
      (10.1);
    - the tests `f_z_z_n_milnor` and `stalk_euler_characteristic_pv_u` (3.2);
    - `locator.where` of 5.1 and 11.1.
  - No hypotheses, prerequisites, gaps, names or kinds changed.
  - The file keeps its format (indent 1, no trailing newline; round trip identical).
  - `validate_plan` returns `[]`. `design_summary`: 12 layers, 39 targets, 184 tests, 5 gaps (5 for
    suppliers).
- **sources.toml.**
  - No change. JS12 already lists 1.1, BBDJS15 lists 3.2, KS08 lists 10.1, and PT09 lists 5.1
    and 11.1.
  - No source was fetched, and no `needs-references.toml` was written.
- **Lean.** There is no `Suggested.lean` at the design stage, so nothing was elaborated and no
  `#check` comparison applies.
- **Form.**
  - No added line is over 100 characters, and no added line starts with a list marker, `+ ` or `> `.
  - No LaTeX, machine path, extraction line number, gap token or process wording was added.
  - No section id, layer id, heading, section tag or API name changed.

## Adversarial pass on the new text

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| 3.2 quadratic Check | n = 1 | MF = 2 points; H⁰ = ℚ², swap eigenvalues 1, −1; H̃⁰ = ℚ, swap = −1 | M = (−1)¹, τ = 1 | F01 |
| 3.2 quadratic Check | n = 2; n = 3 | antipodal on S¹ degree +1; on S² degree −1 | (−1)ⁿ | none |
| 3.2 quadratic Check | n = 0 | ℂ⁰, f = 0: PV = ℚ, M = 1, τ = (−1)⁰ = 1 | first Check | F01 |
| 3.2 stalk = H̃^(n−1) | n = 1, f = z² | φ_f(ℚ)[0] at 0 = H̃⁰(S⁰) = ℚ | rank 1 | none |
| 1.1 Milnor formula, algebraic | x³ on 𝔸¹ | Crit = Spec ℂ[x]/(x²), χ(MF) = 3, (−1)(1 − 3) = 2 = ν | agrees | C01 |
| 1.1 Milnor formula, algebraic | f = 0 on smooth U; xy on 𝔸² | MF = ∅: (−1)^(dim U); MF ≃ ℂ^×, χ = 0: ν = 1, reduced point | agrees | none |
| 3.2 last Check | x³; f = 0 | stalk χ of φ_f(ℚ)[n−1] = (−1)^(n−1)(χ(MF) − 1): 2; (−1)^(dim U) | agrees | C01 |
| 10.1 local regularity | k = ℝ, S = Spec ℂ | S(ℝ) = ∅, S(ℂ) = 2 points | k̄-points needed | C02 |
| 10.1 local regularity | k = k̄ | S_i(k̄) = S_i(k) | old reading recovered | none |
| 10.1 vs stack of objects | k′ = k̄ | Y_i(k̄)/GL(N_i, k̄) matches objects over k̄ | consistent | none |
| 5.1, 11.1 PT09 locator | contents, p. 3 | §0 pp. 2–5, §1 from p. 6; conditions (i)–(ii) on p. 3 | §0 | C03 |
| 4.5 atlas route | B𝔾_m, U = pt | nerve 𝔾_m^n, realisation B(ℂ^×) ≃ ℂP^∞ | first Check | C04 |
| 4.5 atlas route | [S/G], U = S | torsor étale-locally trivial; U ×_𝔛 Spec A′ = G × Spec A′ | scheme, applies | C04 |
| 4.5 atlas route | scheme X, Zariski cover U | nerve of opens; realisation X^an | Check "variety S" | none |
| Conventions clause | X = Spec ℂ[x]/(x²) | X^an = point; D^b_c(X) = D^b_c(pt) | same as X_red | question |

## Supplier citations of the changed sections

The changed sections are the Conventions, 1.1, 3.2, 4.5, 5.1, 10.1 and 11.1. No Needs line changed.
The rows cover the supplier citations that the new text relies on.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 | yes (main) | yes, read: varieties are separated schemes of finite type over ℂ; D^b_c(X, Λ) on X^an | clause added |
| 3.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.4 | yes (main) | yes (pφ_f = Rφ_f[−1] and monodromy) | unchanged |
| 4.5 | EtaleHomotopyTypes §5.4 | planned addition, free id (Layer 5 ends at §5.3b on main) | yes: plan gap, smooth surjection of complex schemes locally of finite type | the new passage applies it to étale covers of affines and to base changes of the atlas |
| 4.5 | EtaleHomotopyTypes §5.2 | yes (main) | yes (Betti realisation) | unchanged |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | earlier in ORDER | yes (prestacks and their points) | unchanged |

## Notes for the maintainer

- **No names change for other roadmaps.** No section id, layer id, supplier addition, API name,
  test name or Lean name changed.
- **Planned §5.4.** EtaleHomotopyTypes §5.4 still carries the statement the plan's gap gives. The 4.5
  route uses it only for smooth surjections of schemes locally of finite type, so the planned
  addition needs no change.
- **Ownership.** The edits add no construction or carrier. Ownership against open pull requests was
  checked through `roadmaps resolve` and the gate, as in earlier rounds.
- **Source issues.** The review lists source issues (JOY15 Theorem 2.1 (a), REI05 Definition 1.1,
  KS08 Proposition 7, DHSMB §6.4.3). None is a finding of this round. The README already states the
  corrected forms (2.1 in characteristic 0, 4.3 with the nonemptiness condition, 10.1 with W₂/2,
  8.2).
- **Human-review questions.** Nothing was changed for the scope and licence questions in the
  review's section for human reviewers.

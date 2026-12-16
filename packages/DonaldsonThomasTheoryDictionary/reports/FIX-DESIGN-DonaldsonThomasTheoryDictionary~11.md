# FIX-DESIGN-DonaldsonThomasTheoryDictionary~11

This round repairs review REV-DESIGN-DonaldsonThomasTheoryDictionary~10: F01 (P2) and the small
correction C01. The review's body calls F01 "R01" in places; it is the same finding. Files changed,
relative to `packages/DonaldsonThomasTheoryDictionary/`: `design/README.md`, `design/plan.json` and
`sources.toml`.

## F01 (P2) — applied differently

2.5 "L-charts": the symplectomorphism now restricts on L ∩ V to the zero-section embedding, as
asked. f must also vanish on X ∩ V, which the review's repair lacks: df fixes f only up to a
constant. Two new Checks: the review's Ψ, and x³/3 − x. The first Check gains
f|_(Crit(f)_red) = 0. plan.json follows.

## C01 (small correction) — applied

0.2 now cites "BEH09 §1.2, eq. (3), p. 8, over ℂ; JS12 Definition 4.1, p. 36, over every such K, by
Kennedy's algebraic definition", and the isomorphism claim cites both. The 0.2 locator in plan.json
and its two statements follow. JS12's `cited_for` in `sources.toml` gains 0.2.

## Evidence

**F01, the review's part.**
- **The defect is real.** Ψ(x, y) = (2x, y/2): Ψ^*(du ∧ dv) = 2 · ½ dx ∧ dy = dx ∧ dy. Ψ({y = 0}) =
  {v = 0}, and Ψ(x, x²) = (2x, x²/2) = (u, u²/8), so v = f′(u) with f = u³/24. Crit(x³/24) =
  Spec ℂ[x]/(x²) = X. Taken with the inclusion, (X, ℂ, x³/24, inclusion) gives x³/24 + (x⁴). The
  identity gives x³/3 + (x⁴). S⁰_X(X) = ℂ·x³ (2.1, first Check), so these are two sections.
- **Where it went wrong.** With the embedding Ψ|_X (x ↦ 2x), u³/24 pulls back to (2x)³/24 = x³/3,
  the same section. The error is to take "inclusion" as the embedding while the symplectomorphism
  moves L. The new clause makes the two agree. The new Check records both readings.
- **BUS19 agrees.** BUS19 §2 (p. 14; BUS19 lines 692–713) induces an L-chart from a polarization
  π : S′ → E transverse to L and M, with E = L = U. The identification with T^*U makes π the
  projection. So L ↦ zero section is the zero-section embedding: π|_L is the identification of L
  with E. Conversely, for a repaired L-chart φ, the map p = (T^*L → L) ∘ φ is a polarization:
  - its fibres are φ-preimages of cotangent fibres, which are Lagrangian;
  - p|_(L∩V) is the identity, so p is transverse to L;
  - φ(M ∩ V) is open in graph(df), which projects isomorphically to L, so p is transverse to M.
  For a given p, φ is unique: two candidates differ by a fibre-preserving symplectomorphism of T^*L
  over the identity, which is translation by a closed 1-form. It fixes the zero section, so the
  1-form is 0. So the repaired L-charts are exactly BUS19's L-charts (a), and BUS19 Theorem 3.1
  with §3.2 (pp. 25, 27–28; lines 1388–1391, 1490–1511) applies.

**F01, what the review's repair misses.**
- The graph of df determines f only up to a locally constant function. A critical chart of 2.2
  needs s ∈ H⁰(S⁰_X) with s|_R = i⁻¹(f) + I². Since S⁰_X = ker(S_X → O_(X_red)) (2.1), this forces
  f|_(R_red) = 0. JOY15 Remark 2.6 (a) (p. 11; JOY15 lines 460–471) says the same: s ∈ S⁰ remembers
  f₀ with f₀|_(X_red) = 0.
- **Witness.** In T^*ℂ take L the zero section and M = graph of (x² − 1)dx. Then X = {±1} is reduced
  and smooth, so S⁰_X = 0 and s_(L,M) = 0. The identity is the identity on L and carries M to the
  graph of df, f = x³/3 − x. So with the review's clause alone, (X, ℂ, f, inclusion) is an L-chart.
  But f(1) = −2/3 and f(−1) = 2/3. In O/I² at 1, f ≡ −2/3 mod (x − 1)². So f + I² ∉ S⁰_X, and no
  d-critical structure makes this chart critical.
- **A simpler witness.** f = x³/3 + 1 with M = graph of x²dx: f + I² maps to 1 in O_(X_red).
- **So the structure "for which every L-chart is critical" still does not exist** with the review's
  repair alone. With the vanishing clause, f is fixed on every component of L ∩ V that meets X ∩ V,
  so s|_(X∩V) = f + I² is fixed. Near ±1 the charts carry f ± 2/3. Near 1 this is
  (x − 1)²(x + 2)/3 ∈ I², and near −1 it is (x + 1)²(x − 2)/3 ∈ I², both giving s = 0.
- **The charts still cover X.** f|_(X_red) is locally constant (0.3). Take a small V around a point
  with X ∩ V connected, and subtract that constant.
- BUS19 §3.2 (p. 27; line 1501) says each L-chart "determines a d-critical structure s_P", which
  takes this normalisation for granted.

**The same pattern elsewhere.**
- The first Check of 2.5 ("S = T^*U, L the zero section, M the graph of df: s_(L,M) = f + I²") was
  false without f|_(Crit(f)_red) = 0. Witness: f = 1, where M = L, s = 0 but f + I² = 1. Repaired.
- Every other chart in the README already carries the normalisation or does not need it:
  - 2.2 Checks (line "For f on a smooth U with f|_(Crit(f)_red) = 0" and the x³/3 chart);
  - 2.3 Checks (the G-invariant f "with f|_(Crit(f)_red) = 0");
  - 2.4 Checks (x³/3);
  - the 2.5 Checks for L = M (f = 0) and for M = graph d(x³/3);
  - the 2.5 sign Check, whose two symplectomorphisms, the identity and (x, y) ↦ (x, −y), are both
    the identity on L.
- A symplectomorphism to a cotangent bundle occurs in 2.5 only (grep for "zero section",
  "symplectomorph" and "graph of d"). The zero-section occurrence in 3.3 is an embedding of
  critical charts U → U × ℂⁿ, another notion.

**C01.**
- BEH09 works over ℂ throughout (Conventions, p. 5; BEH09 line 201).
- JS12 Definition 4.1 (p. 36, printed foot "35" at the end of the previous page; JS12 lines
  1715–1741) works over an algebraically closed field of characteristic zero and a finite-type
  scheme. It calls Eu a group isomorphism Z_*(X) → CF_ℤ(X) and gives the Nash blow-up formula with
  T̃ the dual of the universal quotient bundle, by Kennedy's definition. That is 0.2's formula, with
  T̃ = L^∨.
- 0.2's "separated" is a restriction of JS12's hypotheses, so the citation covers it. The étale
  pullback sentence keeps its BEH09 basis.

## Checks

- **Dependency check**, run after the last edit:

  ```
  candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
  depcheck: 37 roadmaps, 155 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line, and the counts are those the review saw.
- **Citations.** `roadmaps resolve` on the README (main 8cfa2e6, 344 open heads): no cross-roadmap
  citation and no Lean name found nowhere. The edits add no backticked name and no supplier
  citation.
- **plan.json.** By hand, in place:
  - 2.5: the section statement and the `lCharts` API statement take the new L-chart sentences; the
    test `s_t_u_l_zero` takes the new first Check. Two tests are added:
    `identification_of_l_with_zero_section_matters` and `vanishing_of_f_on_x_matters`.
  - 0.2: the statement, the `eulerObstructionMap` statement and the locator `where` take the JS12
    citation.
  - `validate_plan` returns `[]`: 12 layers, 39 targets, 182 tests (180 before).
- **sources.toml.** No source was added or fetched. JS12's `cited_for` gains "0.2". The JOY15
  Remark 2.6 locator is evidence for this report only and is not cited in the README. No
  `needs-references.toml` was written.
- **Lean.** There is no `Suggested.lean` at the design stage, so nothing was elaborated and no
  `#check` comparison applies.
- **Form.**
  - No added line is longer than 100 characters. The longer lines the README has are older.
  - The added lines have no LaTeX, machine path, extraction line number, gap token or process
    wording.
  - No section id, layer id, heading, section tag or supplier addition changed.

## Adversarial pass on the new text

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| L-chart, review's Ψ | ℂ², ω = dx∧dy, L = {y=0}, M = {y=x²}, Ψ = (2x, y/2) | Ψ^*(du∧dv) = dx∧dy; Ψ(M) = {v = u²/8}; f = u³/24; Ψ\|_L = (x ↦ 2x) | excluded by new clause | F01 |
| L-chart, identity | same | Ψ = id: f = x³/3, s = x³/3 + (x⁴); f(0) = 0 | admitted | none |
| L-chart, Ψ read with Ψ\|_X | same | (2x)³/24 = 8x³/24 = x³/3 | same section | Check |
| L-chart, two critical values | M = graph (x²−1)dx | X = {±1}; f(±1) = ∓2/3; S⁰_X = 0 | f + I² ∉ S⁰: excluded | F01 (vanishing clause) |
| repaired charts at ±1 | f + 2/3, f − 2/3 | (x³−3x+2)/3 = (x−1)²(x+2)/3; (x³−3x−2)/3 = (x+1)²(x−2)/3 | both in I², s = 0 | Check |
| constant shift | M = graph x²dx, f = x³/3 + 1 | f + I² ↦ 1 in O_(X_red) | excluded | none |
| first Check, f = 1 | U = ℂ, M = graph d1 = L | X = U, s_(L,M) = 0, f + I² = 1 | false before, true with hypothesis | pattern repair |
| first Check, f = x³/3 | U = ℂ | f(0) = 0; s = x³/3 + (x⁴) | holds | none |
| L = M Check | f locally constant, vanishing on X = L∩V | f = 0, s = 0 | holds | none |
| transverse Check | x³/3 − x at ±1 | f″(±1) = ±2 ≠ 0; slopes 0 against ±2 | Morse, transverse | none |
| sign Check against new clause | id, (x, y) ↦ (x, −y) | both restrict to id on L; f = ±x³/3 | stays valid | none |
| polarization from φ | p = proj∘φ | fibres Lagrangian; p\|_L = id; p\|_(M∩V) iso onto open of L | transverse to L, M | none |
| uniqueness of φ for given p | φ, φ′ | φ′φ⁻¹ = translation by closed α; fixes zero section ⇒ α = 0 | unique | none |
| charts cover X | small V, X ∩ V connected | f\|_(X_red) constant c; use f − c | cover | none |
| 0.2 field | K = ℂ against K = ℚ̄ | BEH09 over ℂ only; JS12 Def 4.1 any alg. closed char 0 | covered | C01 |
| 0.2 Checks | cusp, node, smooth | μ⁻¹(0) = Spec K[t]/(t²) gives 2; 1 + 1 = 2; indicator | unchanged | none |

## Supplier citations of the changed sections

The changed sections are 0.2 and 2.5. Their Needs lines did not change; headings checked on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NashBlowups §§2.1–2.2 | yes | yes (Nash blow-up, Nash cotangent bundle, properness) | unchanged |
| 0.2 | SchemeAndStackFoundations §5.2, §5.4 | yes | yes (degree; Chern classes) | unchanged |
| 0.2 | SchemeAndStackFoundations §5.14 | planned addition (Segre classes of closed subschemes) | as contracted | unchanged |
| 2.5 | ComplexManifolds §§7.1–7.5 | yes | yes (holomorphic cotangent and canonical bundles) | unchanged |
| 2.5 | ComplexKahlerGeometry §1.3, §2.5 | yes | yes (d of type forms and pullback; sheaves Ω^p) | unchanged |
| 2.5 | ComplexComparisonPartII §C-1.1 | yes | yes (analytic local models) | unchanged |

## Notes for the maintainer

- **The review's repair of F01 is necessary but not enough.** The L-chart also needs f to vanish on
  X ∩ V. Without it, M = graph of (x² − 1)dx gives an admissible chart that is critical for no
  d-critical structure. Both clauses are now in 2.5, each with its own Check.
- **No names change for other roadmaps.** No section id, layer id, supplier addition, API name or
  Lean name changed. plan.json gains two test names.
- **Ownership.** The edits add no construction, carrier or supplier citation, so no ownership
  question arises. Ownership against open pull requests was checked as in earlier rounds, through
  `roadmaps resolve` and the gate.
- **The review's question on 4.5 (atlases and Blanc's colimit)** is listed for the author, not as a
  finding, so this round changes nothing for it.
- **Human-review questions.** Nothing was changed for the scope and licence questions in the
  review's section for human reviewers.

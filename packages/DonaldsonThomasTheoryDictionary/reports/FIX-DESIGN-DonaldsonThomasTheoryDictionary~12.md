# FIX-DESIGN-DonaldsonThomasTheoryDictionary~12

This round repairs review REV-DESIGN-DonaldsonThomasTheoryDictionary~11: F01 (P2), F02 (P2) and the
small correction C01. In its tables the review also calls F01 "R01" and F02 "R02"; they are the same
findings. Files changed, relative to `packages/DonaldsonThomasTheoryDictionary/`: `design/README.md`,
`design/plan.json` and `sources.toml`.

## F01 (P2) — applied

4.3 "Moduli": the stable locus is nonempty exactly when d = 0, or n ≥ 1 and (m ≥ 1 or d ≤ n);
smoothness, irreducibility and the dimension are stated then, emptiness otherwise. The dimension
Check is restricted; a new Check gives (1, 0, 1), (0, 1, 2) and the Grassmannian. plan.json and
REI05's `version_note` follow.

## F02 (P2) — applied

9.2: the data list names the weight isomorphisms (JOY21 (4.5)–(4.6)); "Instances and pairs"
takes E• = Ext^∨ (JOY21 (7.38); BLM24 Definition 4.1 (2)), says why, and takes the dual for pairs.
New Check: c₁ = 2(h₁ − h₂) for the dual against −2(h₁ − h₂) for Ext. plan.json follows.

## C01 (small correction) — applied

5.3 now reads "(BM14 §5, p. 18, over ℂ; over every such K the statements below follow from
χ(O_S) = 2 of K3Surfaces §0.1 and Riemann–Roch, SchemeAndStackFoundations §§5.8, 5.10)". The
plan.json statement and locator follow.

## Evidence

**F01.**
- **The source.** REI05 p. 2 (REI05 lines 52–71) defines X = Hom(V, W) ⊕ End(W)^m, stability as
  k⟨φ⟩f(V) = W, and H = X^s/GL(W). Right after Definition 1.1 it calls H smooth and irreducible of
  dimension nd + (m − 1)d². It puts no condition on m, n, d. Lemma 1.2 (2) (p. 3, line 79; proof lines
  84–86) says a tuple is stable exactly when the A-linear map p_f : A ⊗ V → W is onto.
- **The criterion.** X^s is nonempty exactly when Aⁿ has an A-module quotient of dimension d.
  - d = 0: X is a point and is stable.
  - n = 0: Aⁿ = 0, so only d = 0 works.
  - m = 0: Aⁿ = kⁿ, so exactly d ≤ n works.
  - m, n ≥ 1: x₁ ↦ t, x_i ↦ 0 (i ≥ 2) gives A ↠ k[t]/(t^d), which is the nilpotent Jordan block with
    cyclic vector 1. Every d works.
- **The nonempty case.** X^s is then a nonempty open subset of an affine space of dimension
  nd + md². So it is smooth and irreducible. The free GL_d-action with principal-bundle quotient
  gives a smooth irreducible quotient of dimension nd + md² − d².
- **The review's witnesses, recomputed.**
  - (1, 0, 1): f = 0, so k⟨φ⟩·0 = 0 ≠ k. The quotient is empty, but the formula gives 0.
  - (0, 1, 2): f : k → k² is never onto. The formula gives 2 − 4 = −2.
  - (0, n, d ≤ n): Gr of d-dimensional quotients of kⁿ, of dimension d(n − d) = nd − d², which agrees.
- **Pattern sweep.** I grepped for `NHilb`, `H^(m)`, `(m − 1)d` and `framed`.
  - The other statements are true as written: H^(m)_(0,n) is a point, NHilb_(m,1) = 𝔸^m (also for
    m = 0), and NHilb_(1,d) = 𝔸^d.
  - The Examples line "NHilb_(1,d) = 𝔸^d, and NHilb_(m,1) = 𝔸^m" is also true.
  - Scope keeps quasi-projectivity, which is also true of the empty scheme.
  - Only the dimension Check needed a restriction. NHilb_(m,d) = H^(m)_(d,1) is empty exactly for
    m = 0 and d ≥ 2. This is now in the new Check.

**F02.**
- **JOY21.**
  - Remark 1.7 (p. 10; JOY21 lines 416–418): given an Ext complex with fibres Ext^*(E, F), the
    natural choice is E• = (Ext•)^∨.
  - (7.36) (p. 142; lines 6547–6552) defines Ext• = (Π₂₃)_*[Π₁₂^*(U•)^∨ ⊗ Π₁₃^*(U•)] on the stack of
    perfect complexes, with fibre RHom(F•, G•). This is the Ext of 4.4.
  - (7.38) (p. 143; lines 6559–6564) sets E• = (Ext•)^∨, and says (4.5)–(4.6) follow from (7.35),
    (7.36) and (7.38).
  - Assumption 4.4 (f) (p. 70; lines 3100–3111) requires (Ψ × id)^*(E•) ≅ Π₁^*(L) ⊗ Π₂₃^*(E•), with
    L of weight 1.
- **BLM24.**
  - Definition 4.1 (2) (p. 43; BLM24 lines 2029–2038) sets Θ = Ext^∨ ⊕ σ^*Ext. With E• = Ext^∨ this
    is E•_(α,β) ⊕ σ^*(E•_(β,α))^∨, the complex in 9.2's formula.
  - Definition 4.4 (2) (p. 45; lines 2120–2127) sets Θ^pa = (Ext^pa)^∨ ⊕ (σ^pa)^*Ext^pa, so the pair
    variant takes the dual too.
- **Weight.** By 4.4, (ρ × id)^*𝒢 ≅ 𝒬 ⊠ 𝒢. So (ρ × id)^*Ext = π_*((𝒬 ⊗ 𝒢₁)^∨ ⊗ 𝒢₂) = 𝒬^∨ ⊠ Ext,
  of weight −1. At X = pt and E = F = ℂ, the restriction to B𝔾_m is 𝒬^∨, and 𝒬^∨ ≇ 𝒬 (c₁ = ∓h).
  So Ext fails (4.5) and Ext^∨ satisfies it. In the second variable, (4.6) asks for weight −1, and Ext^∨
  has it.
- **Computed Check.**
  - At X = pt on BGL₁ × BGL₁: E•_(1,1) = L₁ ⊗ L₂^∨, and σ^*(E•_(1,1))^∨ = σ^*(RHom(F, E)) = L₂^∨ ⊗ L₁.
    So the sum has c₁ = 2(h₁ − h₂). With Ext it has c₁ = −2(h₁ − h₂).
  - For u = [pt] and ⟨h₂, v⟩ = 1: (u ⊠ v) ∩ (h₁ − h₂) = (u ∩ h₁) ⊠ v − u ⊠ (v ∩ h₂) = 0 − [pt ⊠ pt].
  - The i = 1, j = 0 term pushes forward to ∓2(−1)^χ(1,1) times the point class of H₀ of the
    class-2 component, which is nonzero.
  - The other four Checks of 9.2 see only the rank and the zero object, and both choices pass them.
- **Pattern sweep.** I grepped for `E•`, "Ext complex" and `Θ`.
  - 4.4 only defines Ext and the pair Ext complex, which is correct and unchanged.
  - 9.2 is the one place that instantiates E•.
  - No other section uses Joyce's complex. 11.3 cites 9.2 for Chern-character operators only.
- **Not settled by me.** The review's second question asks whether the Ext variant fails an axiom.
  The repair does not depend on it.

**C01.** BM14 works over ℂ (its conventions; BM14 line 307). Each statement still holds over every
algebraically closed K:
- K3Surfaces §0.1 (main, line 55) proves χ(O) = 2 and c₂ = 24 in every characteristic. So
  td(S) = 1 + (c₁² + c₂)/12 = 1 + 2[pt], and √td = (1, 0, 1).
- HRR is SchemeAndStackFoundations §5.8, for X smooth projective.
- Riemann–Roch on surfaces is §5.10. It gives χ(L) = L²/2 + 2 ∈ ℤ, so c₁² is even.

## Checks

- **Dependency check**, run after the last edit:

  ```
  candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
  depcheck: 37 roadmaps, 155 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line, and the counts are those the review saw.
- **Citations.** `roadmaps resolve` on the README (main 8cfa2e6, 346 open heads) finds no
  cross-roadmap citation and no Lean name that exists nowhere. The edits add no backticked name. The
  only supplier sections the new text names (K3Surfaces §0.1, SchemeAndStackFoundations §§5.8, 5.10
  in 5.3) were already in 5.3's Needs line.
- **plan.json.**
  - A scratch parser reproduced the 4.3, 5.3, 9.2, 4.4 and 9.1 statements and tests from the
    unedited README exactly. I then used it to regenerate the changed fields:
    - 4.3: statement, `moduli` API statement and test `dim_h_m_d_n`. New test
      `stable_locus_can_be_empty` (non-example).
    - 9.2: statement, `locator.where`, `instancesAndPairs` API statement, a new hypothesis (E• =
      Ext^∨ for M_X) and a new test `complex_is_dual_of_ext` (non-example).
    - 5.3: statement and `locator.where`.
  - The file keeps its format (indent 1, no trailing newline; round trip identical).
  - `validate_plan` returns `[]`. `design_summary`: 12 layers, 39 targets, 184 tests (182 before),
    5 gaps (5 for suppliers).
- **sources.toml.**
  - REI05's `version_note` records the unstated nonemptiness condition (Definition 1.1, p. 2) and that
    4.3 states the facts in the nonempty case.
  - No source was added or fetched, and no `cited_for` changed: JOY21 and BLM24 already list 9.2,
    REI05 lists 4.3, and BM14 lists 5.3.
  - No `needs-references.toml` was written.
- **Lean.** There is no `Suggested.lean` at the design stage, so nothing was elaborated and no
  `#check` comparison applies.
- **Form.**
  - No added line is longer than 100 characters.
  - The added text has no LaTeX, machine path, extraction line number, gap token or process wording.
  - No section id, layer id, heading, section tag, API name or supplier addition changed.

## Adversarial pass on the new text

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| 4.3 nonemptiness | (0,0,0); (m,n,0) | X = point, stable; formula 0 | point, ok | F01 |
| 4.3 nonemptiness | (1,0,1); (2,0,3) | Aⁿ = 0, no d-dim quotient; formula 0, 9 | empty, excluded | F01 |
| 4.3 nonemptiness | (0,1,2); (0,2,3) | k → k² and k² → k³ never onto; formula −2, −3 | empty, excluded | F01 |
| 4.3 Grassmannian | (0,2,1); (0,4,2) | ℙ¹, dim 1 = 2 − 1; Gr(2,4), dim 4 = 8 − 4 | agrees | Check |
| 4.3 m, n ≥ 1 | (1,1,d); (2,1,2) | NHilb_(1,d) = 𝔸^d, formula d; dim X = 10, minus 4 = 6 | agrees | none |
| 4.3 Jordan witness | m = 1, n = 1, φ₁ = J_d, f(v₁) cyclic | k[φ₁]·f(v₁) = k^d | stable | F01 |
| NHilb emptiness | (0,1,d), d ≥ 2 | k has no left ideal of codimension ≥ 2 | empty, consistent | Check |
| 4.3 first Check | (m,0,0); (m,1,1) | point; f ≠ 0, 𝔸^m (m = 0: point) | unchanged | none |
| 9.2 weight of Ext | X = pt, E = F = ℂ | (ρ×id)^*Ext ↦ 𝒬^∨ on B𝔾_m; c₁(𝒬^∨) = −c₁(𝒬) ≠ c₁(𝒬) | Ext fails (4.5) | F02 |
| 9.2 weight of Ext^∨ | same; second variable | 𝒬 (weight 1); in the 2nd variable 𝒬^∨ (weight −1, as (4.6) asks) | holds | F02 |
| 9.2 c₁ of the symmetrised complex | BGL₁ × BGL₁ | dual: (L₁⊗L₂^∨)^⊕2, c₁ = 2(h₁−h₂); Ext: (L₁^∨⊗L₂)^⊕2, c₁ = −2(h₁−h₂) | differ | Check |
| 9.2 nonvanishing term | u = [pt], ⟨h₂,v⟩ = 1 | (u⊠v) ∩ (h₁−h₂) = −[pt⊠pt]; i = 1, j = 0 term ∓2(−1)^1 [pt] in H₀ | nonzero, opposite | Check |
| 9.2 rank Check | both choices | rank χ(α,β) both; zero at 0 both | not separating | noted in Check |
| 9.2 pair variant | BLM24 Def 4.4 (2) | Θ^pa = (Ext^pa)^∨ ⊕ σ^*Ext^pa | dual | F02 |
| 9.2 vacuum Check | E• = Ext^∨ at {0} × 𝔐_β | Ext^∨(0, F) = 0 | still holds | none |
| 5.3 √td | K of char p, K3 | c₁ = 0, c₂ = 24, χ(O) = 2: td = 1 + 2[pt], √td = 1 + [pt] | holds | C01 |
| 5.3 c₁² even | char p | χ(L) = L²/2 + 2 ∈ ℤ | even | C01 |
| 5.3 Checks | O_S, k(x) | (1,0,1)² = −2 = −χ(O,O); −1; 0 = −(1 − 2 + 1) | unchanged | none |

## Supplier citations of the changed sections

The changed sections are 4.3, 5.3 and 9.2. None of their Needs lines changed. I checked the cited
sections on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | SchemeAndStackFoundations §1.17 | yes | yes (categorical and geometric quotients) | unchanged |
| 4.3 | SchemeAndStackFoundations §4.14 | yes | yes (Hilbert and Quot schemes) | unchanged |
| 5.3 | K3Surfaces §0.1 | yes | yes, read: χ(O) = 2 and c₂ = 24 over every algebraically closed field | now also cited in the header |
| 5.3 | SchemeAndStackFoundations §5.8 | yes | yes, read: HRR for X smooth projective, E locally free | now also cited in the header |
| 5.3 | SchemeAndStackFoundations §5.10 | yes | yes (Riemann–Roch on surfaces) | now also cited in the header |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes | yes (Néron–Severi groups) | unchanged |
| 9.2 | CharacteristicClasses C3.2 | yes | yes (Chern classes) | unchanged |

## Notes for the maintainer

- **No names change for other roadmaps.** No section id, layer id, supplier addition, API name or
  Lean name changed. plan.json gains two test names and one 9.2 hypothesis.
- **Ownership.** The edits add no construction, carrier or supplier citation, so no ownership
  question arises. Ownership against open pull requests was checked as in earlier rounds, through
  `roadmaps resolve` and the gate.
- **Source issue.** REI05 Definition 1.1 states smoothness, irreducibility and dimension without
  the nonemptiness condition. This is recorded in its `version_note`.
- **Questions for the author.** The review's question on 4.5 (the passage from schemes to stacks in
  the planned EtaleHomotopyTypes §5.4) is asked of the author and is not a finding, so this round
  changes nothing for it. Its second question (does the Ext variant fail an axiom) is answered
  in the Evidence only as far as the repair needs: the variant is not the cited construction.
- **Human-review questions.** Nothing was changed for the scope and licence questions in the
  review's section for human reviewers.

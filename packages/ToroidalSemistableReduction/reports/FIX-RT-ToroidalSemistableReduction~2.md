# FIX-RT-ToroidalSemistableReduction~2

Repair round on red-team passes RT-ToroidalSemistableReduction~2a and ~2b of `packages/ToroidalSemistableReduction`.

Neither review raises a P1 or P2 finding (pass a: "Findings: None"; pass b: "one small correction and one format
note, none blocking"). That leaves three items: pass a C01, pass b C01 and pass b N01. Each was checked against the
sources and the supplier roadmaps and then applied. None is disputed, and each has a section below.

Pass b's "Questions for the author" (a Check on two simplicial cones glued along two faces for 2.3) is not a
correction, and the text is unchanged. The answer: every operation 2.3 uses is defined on each cell and restricted
along its face maps. This covers star subdivision at a ray (ConeComplexesAndSubdivisions §3.3), the product
subdivisions of 1.2 and the modified barycentric subdivision. On a complex where two cells σ, τ share two faces, each
shared face gets the same subdivision from σ and from τ, because both restrict the face's own subdivision. So no
intersection of σ and τ is ever formed. A Check would mirror the sentence already in the route ("Every step is
cellwise …"), so none was added.

Both "For the human reviewers" sections were read and nothing was changed because of them. Neither review contains
suspicious instructions.

## RT-ToroidalSemistableReduction~2a/C01 (small correction) — applied

3.3: "V′ need not be log regular" → "need not be reduced or log regular". A new Check gives the reviewer's instance:
in characteristic p, with `V(x)`, `V(y^p + x)` and `m = (p, p)`, `(s_2 − y − s_1)^p = 0` and the reduction is
`V[s_1]/(s_1^p − x)`. 8.2 step (5) now closes the reduction of each cover. Step (6) factors `S′ → S_1` through that
reduction.

## RT-ToroidalSemistableReduction~2b/C01 (small correction) — applied

7.1 locator: "(Kawamata, Theorem 17, printed p. 262, over ℂ; Abramovich–Karu, …)" → "(Kawamata, Theorem 17, printed
p. 262, over ℂ, where `m_i` is only said to divide the multiplicities of the components of `p^* D_i`; the equality and
the toroidal statements are Abramovich–Karu, Lemma 5.6 and Proposition 5.9 (ii), …)". Sources: kawamata1981 lines
376–377 (condition (3), `m_i ∣ m_ij`), abramovich-karu2000 lines 615–623 and 731–732.

## RT-ToroidalSemistableReduction~2b/N01 (format note) — applied

"Trait" is now kept for complete discrete valuation rings, as the Conventions say. Layer 3 Examples: "root covers of a
trait" → "of a discrete valuation ring". Ownership bullet: "local forms over traits (§4.8)" → "local forms of log
smooth morphisms to a field or a regular one-dimensional base (§4.8)". The same occurrence was repaired in the 5.3
route ("over a trait" → "over a regular one-dimensional base").

## Pattern searches

- **Non-reduced Kummer covers.** Every place that takes a cover of 3.3 or a root cover was checked:
  - 8.2 is the only route that dominates the covers by an alteration in positive characteristic.
  - 8.3 is over ℚ, and Layer 7 is in characteristic 0 with normalized covers.
  - The root covers `R[s]/(s^e − π)` of 6.1 and the Layer 3 Examples are discrete valuation rings for every e
    (Eisenstein), so they are reduced even when p divides e.
  - Step (4) of 8.2 already reads "even where V′ is not regular" and uses only the base change statement of 4.1,
    which allows any fine saturated base with free characteristic monoids. It needs no change.
  - AdicCoefficientsAndComparisonsPartII §0.3 allows non-reduced alterations (`X_red → X` is one), and §0.9 says
    every resolution factors through the reduction. The old step (5) was therefore not false, only unclear about what
    is closed.
- **Kawamata, Theorem 17.** It is cited only in 7.1. 8.5 uses 7.1 by number and gives no Kawamata locator. The
  manifest locator ("Theorem 17 (printed p. 262)") stays correct, and the manifest's abramovich-karu2000 locator
  already lists Lemma 5.6 and Proposition 5.9.
- **"Trait".** Three other occurrences remain: 5.2 route, 5.2 Checks and the SchemeAndStackFoundations ownership
  bullet. All use the word in the Conventions' sense, for SchemeAndStackFoundations' complete discrete valuation rings
  (its §4.20 `IsTrait`), and stay. `Suggested.lean` does not use the word.

## Elaboration

`lake env lean packages/ToroidalSemistableReduction/Suggested.lean` was run from the content checkout at the pins. The
imported Tau Ceti object files were present, so nothing was built. The output is only
`Suggested.lean:99:8: warning: declaration uses 'sorry'` and `Suggested.lean:128:8: warning: declaration uses 'sorry'`.
`Suggested.lean` was not changed in this round.

`#check @` was run in a scratch copy on `HasSemistableCoordinatesAt`, `semistableReduction_curve` and
`semistableReduction_relDim_le_three`. The elaborated types are identical to the recorded signatures, binder for
binder, and agree with README 4.4, 6.4 and 8.5. No binder was lost or changed.

## Dependency check

    depcheck: 49 roadmaps, 193 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

Other checks:

- `roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found nowhere. The six
  `Formal.*` names in the worker's citations file are SchemeAndStackFoundations' own declarations, not library
  names. Each is declared in its `Suggested.lean` on main (`Formal.DeJong.IsSVariety`, `.IsStrictlySemistable`,
  `.IsStrictSemistablePair`, `.SemistableConditions`, `Formal.IsStrictNormalCrossings`, `Formal.SNCData`).
- Full gate on a scratch copy of README, `Suggested.lean` and `metadata.toml`: every check is 0 except `git=1`. That
  failure comes only from the copy not being a git repository.
- The worker's `design.validate_plan`: `[]`, with "9 layers, 32 targets, 61 tests, 2 gaps (2 for suppliers)". The
  plan was not changed.
- The supplier text the repairs rely on was read on main:
  - AdicCoefficientsAndComparisonsPartII §4.8: (i) a field; (ii) a regular one-dimensional S′ with W′ a finite set of
    closed points.
  - §§0.3 and 0.9 there: alterations of noetherian schemes, and universal resolvability through the reduction.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.3, "V′ need not be reduced" | k of characteristic p (also p = 2); `V = Spec k[x, y][1/y]`; `t_1 = x`, `t_2 = y^p + x`; `m = (p, p)` | `V(x) ∩ V(y^p + x)` on V needs `y^p = 0`, so it is empty; both are graphs, so regular. `s_2^p − y^p − s_1^p = (s_2 − y − s_1)^p` (for p = 2 the cross term `2(…)` vanishes). With `w = s_2 − y − s_1`, `V′ ≅ V[s_1, w]/(s_1^p − x, w^p)`. Basis `s_1^a s_2^b`, `a, b < p`; w has coefficient 1 on `s_2`, so `w ≠ 0`. Reduction `k[s_1, y][1/y]`, a domain | V′ non-reduced; at a point of `V(x)`, `I = {1}`, `ℕ → ℕ`, `e ↦ p e`, free, as 3.3 says | statement word, new Check |
| 3.3, invertible case unaffected | `m = (1, 2)`, 2 invertible (the existing Check) | V′ = `V[s_2]/(s_2² − y² − x)`, regular; `s_1 = 0` gives `s_2 = ±y` | no conflict with "if every `m_i` is invertible, V′ is regular" | none |
| 8.2 step (5) | the instance above as one affine of step (4); all `m_ρ` invertible; characteristic 0 | The reduction of V′ is regular, its closure over S_1 is an alteration (§0.3: proper, surjective onto the components met, maximal points over maximal points since V′ → V is flat, finite over generic points). With invertible `m_ρ` the reduction is V′ itself, so the old text is recovered | the closure of the reduction is a reduced alteration; the domination is well-defined | wording |
| 8.2 step (6) | same instance | S′ reduced, so `S′ → V′` factors through `V′_red`. There `s_1 ↦ s_1` and `s_2 ↦ y + s_1`. `s_2` vanishes only over `V(y^p + x)`, so it is a section of the boundary log structure of the normal S′. The chart map `ℕ² → M_{S′}` exists | factorization holds | "through its reduction" |
| 7.1, multiplicity locator | Kawamata Theorem 17 (3); Abramovich–Karu Lemma 5.6; the P¹ Check | Kawamata: `p^*D_i = Σ m_ij D̃_j` with `m_i ∣ m_ij`. AK: `z_{i1}^{m_i} = x_i`, so `p^*D_i = m_i·V(z_{i1})`. P¹ with `m = 2`: `p^*D = 2D′` | equality is AK's, not Kawamata's | locator sentence |
| 5.3 route, §4.8 (ii) | `Spec R`, R a non-complete discrete valuation ring (`ℤ_(p)`), `xy = π` | §4.8 (ii) needs S′ regular of dimension 1 and W′ the closed point. Both hold for `ℤ_(p)`, and the local form has `a = (1, 1)`, cokernel ℤ | "regular one-dimensional base" is the supplier's generality | wording |
| Layer 3 Examples, root covers | `ℤ_(3) → ℤ_(3)[√3]`; `R[s]/(s^p − π)` in residue characteristic p | Eisenstein, so a DVR with `e = 2` resp. `e = p`, and no completeness is used | "discrete valuation ring" is right | wording |
| Ownership bullet, §4.8 | the two parts of §4.8 | (i) over a field with `W′ = ∅`; (ii) over a regular one-dimensional scheme | the bullet now names both | wording |

## For the maintainer

- No name changed. The three Lean declarations, every section id and the two declared gaps are as before, so no
  other roadmap's citation is affected.
- The repairs introduce no new construction and no new supplier. Ownership against the open pull requests was not
  re-examined beyond `roadmaps resolve` and the supplier sections read on main (AdicCoefficientsAndComparisonsPartII
  §§0.2, 0.3, 0.9, 4.8; SchemeAndStackFoundations §4.20).

# Review of NoncommutativeAndEquivariantIwasawa (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `ffd6ddd`. The change replaces six citations of PadicPeriodRings by its new section numbers (five times `§§1.5, 4.1–4.3` → `§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4`, once `§1.4` → `§§1.7–1.9`); each was resolved against PadicPeriodRings at this head and against its README at the merge base, and each new range contains what the citing sentence takes from it. Accepted: no finding, no small correction, one format note; nothing is left for a human to decide.

## N01 — The new range `§§5.1–5.6` includes the maximal period rings, which this roadmap never uses

The four citations in §F.6 (the opening sentence, the generic period-realization paragraph and the `*Needs:*` line), the supplier-contract heading and the `Roadmaps used` line translate the old `§4.1` faithfully to `§§5.1–5.6`. PadicPeriodRings §§5.2–5.4 are the maximal carriers, Frobenius injectivity on them and their ramified tensor embeddings; this README mentions no maximal period ring anywhere. Since the renumbering exists so that consumers can name only what they use, the `*Needs:*` line of §F.6 (line 3994) could read `§§3.1–3.3, 5.1, 5.5–5.6, 6.1–6.3, 7.1–7.4`. An offer only: the wider range is not wrong.

## Previous findings

- The previous review (of `45811bd`) was an acceptance and left no finding open; its two repaired findings (the coefficient transfer of §7.15, the Brauer-induction and inductivity inputs of §§5.5 and 6.4) lie in text this change does not touch.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §F.6 Check, reverse-Tate extension (line 3925), now citing PadicPeriodRings §§1.7–1.9 | `K=L=ℚ_p`, nonsplit `0→ℚ_p→V→ℚ_p(1)→0` | Euler characteristic of `ℚ_p(−1)`: `0−h¹+0=−1`, so `h¹=1`. `H¹_f=0` (tangent space 0), `D_cris(ℚ_p(2))^{φ=1}=0` since `φ=p⁻²`, so `H¹_g=0`. | Agrees with the Check; `D_dR(V)=Fil⁰=ℚ_p`, `exp_V=0`. |
| Same Check, the step the cited sections supply | `W₁⊗V`: `0→ℂ_p(−1)→W₁⊗V→ℂ_p→0` | `H⁰(ℂ_p(−1))=0`, `H¹(ℂ_p(−1))=0` (PadicPeriodRings §1.9, case `i≠0`), so invariants `≅H⁰(ℂ_p)=ℚ_p` | The cited range states exactly the two vanishings used. |
| `§1.4` → `§§1.7–1.9` | Merge-base §1.4 against head §§1.7, 1.8, 1.9 | Old §1.4 held finite-cochain control, the cocycle limit and Tate's `H⁰/H¹`; head has them as 1.7, 1.8, 1.9 in that order | Correct translation; 1.9 alone carries the statement, 1.7–1.8 its route. |
| `§1.5` → `§§3.1–3.3` | Merge-base §1.5 against head Layer 3 | Old: `B_dR^+`, `B_dR`, topology, `t`. Head: 3.1 completion and action, 3.2 topology and filtered multiplication, 3.3 `t`, `grⁱ≃C_K(i)` | Correct. |
| `§§4.1–4.3` → `§§5.1–5.6, 6.1–6.3, 7.1–7.4` | Each object the citing sentences name | `B_cris`: 5.1; `B_st`, `N_pφ=pφN_p`: 5.5; topologies: 5.6; `D_cris`, `D_st`, `D_dR`, comparison maps, coefficient action: 6.1–6.2; tensor/dual maps: 6.2; regularity: 7.2; fundamental sequence: 7.4 | Every named object is in the cited range. |
| §F.6 fundamental sequence as cited | `V=ℚ_p`; kernel of `B_cris^{φ=1}→B_dR/B_dR^+` | Head §7.4 states `0→ℚ_p→B_cris^{φ=1}→B_dR/Fil⁰B_dR→0`, kernel `ℚ_p` not `K₀`; §F.6 writes the same sequence with `B_dR/B_dR^+` | Same sequence (`Fil⁰=B_dR^+`); §7.4 leaves sections and boundaries to the consumer, which §F.6 constructs. |
| §F.6 relation `r(w)N_pr(w)⁻¹=q_K^{deg w}N_p` against supplier §5.5 | `w` = arithmetic Frobenius, `f_K=1` | `r=φ⁻¹`; from `N_pφ=pφN_p`: `φ⁻¹N_pφ=pN_p`, i.e. `rN_pr⁻¹=pN_p=q^1N_p` | Supplier relation at head gives the cited sign. |

- Cross-roadmap citations resolved: 6 changed citations, 17 PadicPeriodRings sections opened at this head (3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4, 1.7–1.9) and 3 at the merge base (1.4, 1.5, 4.1–4.3 headings).
- Untouched citations affected by the renumbering: one further mention of PadicPeriodRings (Scope, line 4419) names no section; `Suggested.lean` does not name it. None left on the old numbering.
- Record: no layer, item, heading or Lean declaration added, removed or renumbered; `Suggested.lean` unchanged from the merge base.
- Source locators: none added or changed; the seeded sample's 15 targets lie in untouched text and were not re-read.
- Library declarations opened: none (no statement or declaration changed).
- Automatic checks: all passed. Dependency check output: `depcheck: 51 roadmaps, 238 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings precedes this roadmap in the merge order and is revised by this same pull request.
- Elaboration of `Suggested.lean`: exactly seven `sorry` warnings, nothing else. Signatures of the 13 declarations are those of the merge base; the two flagged for a dropped binder are in the unchanged file and were not re-opened.
- Pull request text: the title and description are of the PadicPeriodRings reorganisation and state that affected citations across the roadmaps are updated; that is what this folder's change is. All files changed outside the folder lie in the pull request's other roadmap folders.

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory, IntegralIwasawaTheoryPartII (scope sections on main); the change moves no object between roadmaps; the period rings, invariant functors and fundamental sequence stay with PadicPeriodRings, the continuous sections, boundaries and period-to-Weil–Deligne functor with §F.6 here; nothing newly shared. The four other open pull requests that overlap this one conflict in other folders only, not in this one.

Source independence: changed passages only; 6 passages compared with 0 sources: each is a list of section numbers of another roadmap and carries no source wording. No layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap builds the algebra of noncommutative main conjectures: Brumer's global dimensions, the Coates–Fukaya–Kato–Sujatha–Venjakob canonical Ore set and characteristic elements, Fukaya–Kato's local ε-conjecture and Loeffler–Venjakob–Zerbes (2013) local ε-isomorphisms, via Bloch–Kato's exponential; rests on the README's summary and references.

## Not verifiable

- Bloch–Kato and Brinon–Conrad locators in the two changed sentences (unchanged by this pull request): not re-read; the mathematics of the Check was recomputed instead.

## Source issues

- none

## For the human reviewers

- none

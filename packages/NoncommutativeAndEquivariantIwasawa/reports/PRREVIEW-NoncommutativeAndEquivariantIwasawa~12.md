# Review of NoncommutativeAndEquivariantIwasawa (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `18b4017`: the folder is unchanged, and this round read the pull request's title and description against it and re-resolved the folder's six citations of PadicPeriodRings against that roadmap as it stands at this head (it changed by about 280 lines since `18b4017`). Every cited section still states what is cited, and the title and description describe this folder's change correctly. Accepted: no finding, no small correction, no format note; nothing new is left for a human to decide.

## Previous findings

- The previous review (of `18b4017`) was an acceptance with no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §F.6 citation `§§3.1–3.3, 5.1, 5.5–5.6, 6.1–6.3, 7.1–7.4` (lines 3913, 3975, 3994, 4472, 4569) | Each object the supplier contract (line 4474) names, against PadicPeriodRings at this head | `B_dR`, topology, `t`: 3.1–3.3. `B_cris`, `φ`: 5.1. `B_st`, `N_p`, branch: 5.5. Topologies: 5.6. `D_cris`, `D_st`, `D_dR`: 6.1–6.3. Regularity, sequence: 7.2, 7.4. | All inside the cited range after the supplier's latest changes; no section renumbered or retitled since `18b4017`. |
| `N_pφ=pφN_p` taken from supplier §5.5 (used for `r(w)N_pr(w)⁻¹=q_K^{deg w}N_p`) | Generator `u` with `N_p(u)=−1`, `φ(u)=pu`; wrong model `φ(u)=u` | `N_pφ(u)=N_p(pu)=−p`; `pφN_p(u)=pφ(−1)=−p`. Wrong model: `N_pφ(u)=−1≠−p`. | Holds; §5.5 still states both values and the relation. |
| Reverse-Tate Check, citation `PadicPeriodRings §§1.7–1.9` (line 3925) | `V` nonsplit in `0→ℚ_p→V→ℚ_p(1)→0`, `W₁≃ℂ_p(−1)`; supplier §1.9 at `i=−1` and `i=0` | `0→ℂ_p(−1)→W₁⊗V→ℂ_p→0`: `H⁰(ℂ_p(−1))=0`, `H¹(ℂ_p(−1))=0`, `H⁰(ℂ_p)=ℚ_p`, so invariants `≃ℚ_p`. | Agrees with the Check; §1.9 states the `H⁰`/`H¹` values, §§1.7–1.8 are its proof inputs. |
| Semistable tensor embedding, moved inside the supplier into §5.5 since `18b4017` | Whether §F.6's comparison of `D_st,E` with de Rham periods now needs a section outside the cited range | Supplier: `K⊗_{K₀}B_st→B_dR` injective is in §5.5 (cited); its crystalline input §5.4 is §5.5's own prerequisite, not consumed here. | No citation needs widening. |
| Description's migration table against this folder's change | The three old ids this folder cited on main: `§1.4`, `§1.5`, `§§4.1–4.3` | Table: `§1.4→§1.9` (proof §§1.7–1.8); `§1.5→§§3.1–3.3`; `§4.1–4.3→§§5.x, 6.1–6.3, 7.1–7.4`. Folder: `§§1.7–1.9`; `§§3.1–3.3, 5.1, 5.5–5.6, 6.1–6.3, 7.1–7.4`. | Consistent; the narrowing to 5.1, 5.5–5.6 is what the description's "narrowed where the consumed input is clear" says. |

The rows of the previous review for untouched statements stand as in the previous review, of `18b4017`.

- Cross-roadmap citations resolved: 6 (five of §F.6's range, one of §§1.7–1.9), each read in PadicPeriodRings at this head (§§1.9, 5.5, 5.6, 6.1–6.3, 7.2, 7.4 in full).
- Record: against the merge base the folder differs by 12 lines, all section numbers of PadicPeriodRings; no layer, item or Lean declaration added, removed or renumbered. `Suggested.lean` is unchanged and names no PadicPeriodRings section. The renumbering followed is the one the human reviewers decided on.
- Pull request text: the title and description are of the PadicPeriodRings reorganisation. Checked against the head: eight layers and 42 numbered sections (counted: 6+9+8+3+3+6+3+4); the migration table rows this folder depends on; "§5.6 includes Colmez's non-embedding example"; "§7.3 owns the implications"; "§7.2 unifies the period-line classification"; "the semistable embedding takes `c∈K`" (§5.5); the sentence that SelmerLengthBoundsAndLocalLifting attributes the companion period sequence to §F.6 here (its dependency line says so, and §F.6 states that sequence). The folder's `Suggested.lean` is untouched, as the description says of Lean content. No file outside `TauCetiRoadmap/` roadmap folders is changed by the pull request.
- Source locators: none added or changed; the 15 targets of the seeded sample lie in untouched text that earlier full reviews read, and were not re-read.
- Library declarations opened: none (no statement or declaration changed).
- Automatic checks: all passed. Dependency check: `depcheck: 46 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: seven `sorry` warnings, nothing else.

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory, IntegralIwasawaTheoryPartII (as in the previous review; nothing in the folder changed); nothing newly shared: period rings, invariant functors and the fundamental sequence stay with PadicPeriodRings, the sections, boundaries and period-to-Weil–Deligne functor with §F.6 here. The seven other open pull requests that conflict with this one conflict in other folders only; none drops an id this README cites.

Source independence: changed passages only; 0 passages changed, so 0 compared with 0 sources. No layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap builds the algebra of noncommutative main conjectures: Brumer's global dimensions, the Coates–Fukaya–Kato–Sujatha–Venjakob canonical Ore set and characteristic elements, Fukaya–Kato's local ε-conjecture and Loeffler–Venjakob–Zerbes (2013) local ε-isomorphisms, via Bloch–Kato's exponential; rests on the README's summary and references.

## Not verifiable

- Bloch–Kato, Brinon–Conrad, Berger and Fontaine locators in the paragraphs that cite PadicPeriodRings: unchanged and not re-read; the mathematics the citations bear on was recomputed instead.
- The description's sentence "This repair changes two READMEs" names no commit, so it could not be checked against a definite change; it concerns other folders.

## Source issues

- none

## For the human reviewers

- The decision on PadicPeriodRings' new layer and section numbers was applied: this folder's citations were checked by subject under the new numbering, and no main-branch number was asked to be restored.

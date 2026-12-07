# Review of NoncommutativeAndEquivariantIwasawa (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of 10 changed lines since `a7a9df2`: the five citations of PadicPeriodRings `§§5.1–5.6` in §F.6, its `*Needs:*` line, the supplier-contract heading and the `Roadmaps used` line now read `§§5.1, 5.5–5.6`, which is the narrowing the previous review offered. The three sections dropped (the maximal period rings, Frobenius injectivity on them, the ramified tensor embeddings) are used by no statement of this roadmap, and every period-ring object §F.6 names is still inside the cited range at this head. Accepted: no finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

- The previous review (of `a7a9df2`) was an acceptance with no finding. Its one format note, N01 (the range `§§5.1–5.6` included the maximal period rings), is applied: all five occurrences now read “PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.6, 6.1–6.3, 7.1–7.4”.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §F.6 citation `§§5.1, 5.5–5.6` (lines 3913, 3975, 3994, 4472, 4569) | Each period-ring object §F.6 names, against PadicPeriodRings at this head | `B_cris`, `φ`, map to `B_dR`: 5.1. `B_st`, `N_p`, logarithm branch, `N=eN_p`: 5.5. Topologies, joint continuity of actions: 5.6. | All inside the narrowed range. |
| What the dropped `§§5.2–5.4` state | Search of this README for maximal rings and for `K⊗_{K₀}`-tensor embeddings into `B_dR` | 5.2: `A_max`, `B_max`; 5.3: `φ` injective on `B_max`; 5.4: `K⊗_{K₀}B_max⁺→B_dR⁺` injective. This README: no `B_max`; no injectivity claim for `E⊗_{E₀}D_st,E→D_dR,E`. | Nothing consumed from 5.2–5.4; supplier §6.1's own Needs are also `§§3.1–3.3, 5.1, 5.5`. |
| Relation `N_pφ=pφN_p` taken from supplier §5.5 (used for `r(w)N_pr(w)⁻¹=q_K^{deg w}N_p`) | On the generator `u`: `N_p(u)=−1`, `φ(u)=pu`; wrong model `φ(u)=u` | `N_pφ(u)=N_p(pu)=−p`; `pφN_p(u)=pφ(−1)=−p`. Wrong model: `−1≠−p`. | Holds; supplier §5.6 Check excludes the wrong model. |
| §F.6 companion sequence `0→ℚ_p→B_cris⊕B_dR^+→B_cris⊕B_dR→0`, maps `a↦(a,a)`, `(x,y)↦((1−φ)x,x−y)` | Kernel and surjectivity, from supplier §7.4 | Kernel: `x=y∈B_cris^{φ=1}∩B_dR^+=ℚ_p`. Image: solve `(1−φ)x=a`, then `x−b∈B_dR=B_cris^{φ=1}+B_dR^+` gives `y`. | Exact, given §7.4 and surjectivity of `1−φ` on `B_cris`; consistent with the sibling citation of §F.6 for this sequence. |

The rows of the previous review for untouched statements stand as in the previous review, of `a7a9df2`.

- Cross-roadmap citations resolved: 5 changed citations; PadicPeriodRings §§5.1–5.6, 6.1–6.3, 7.1–7.4 read at this head (headings and Needs lines), including the supplier's own change since `a7a9df2` (carrier naming in §§4.1–5.2; no section renumbered or retitled).
- Record: against the merge base the folder differs by 12 lines, all section numbers of PadicPeriodRings; no layer, item or Lean declaration added, removed or renumbered. `Suggested.lean` is unchanged and names no PadicPeriodRings section.
- Source locators: none added or changed; the 15 targets of the seeded sample lie in untouched text and were not re-read.
- Library declarations opened: none (no statement or declaration changed).
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 228 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings is earlier in the merge order and is revised by this same pull request.
- Elaboration of `Suggested.lean`: seven `sorry` warnings, nothing else.
- Pull request text: title and description are of the PadicPeriodRings reorganisation and say that consumer citations were updated and narrowed to the sections consumed; that is this folder's whole change. Its sentence that SelmerLengthBoundsAndLocalLifting attributes the companion period sequence to §F.6 here agrees with §F.6 (row 4). No file changes outside the pull request's roadmap folders.

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory, IntegralIwasawaTheoryPartII (as in the previous review; the change moves no object between roadmaps); nothing newly shared: period rings, invariant functors and the fundamental sequence stay with PadicPeriodRings, the sections, boundaries and period-to-Weil–Deligne functor with §F.6 here. The four other open pull requests that overlap this one conflict in other folders only.

Source independence: changed passages only; 5 passages compared with 0 sources: each is a list of section numbers of another roadmap and carries no source wording. No layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap builds the algebra of noncommutative main conjectures: Brumer's global dimensions, the Coates–Fukaya–Kato–Sujatha–Venjakob canonical Ore set and characteristic elements, Fukaya–Kato's local ε-conjecture and Loeffler–Venjakob–Zerbes (2013) local ε-isomorphisms, via Bloch–Kato's exponential; rests on the README's summary and references.

## Not verifiable

- Bloch–Kato, Berger and Fontaine locators in the changed paragraphs (themselves unchanged): not re-read; the mathematics the changed citations bear on was recomputed instead.

## Source issues

- none

## For the human reviewers

- none

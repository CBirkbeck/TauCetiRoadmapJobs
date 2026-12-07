# Review of FaltingsFinitenessAndIsogenyTheorems (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `a7a9df2`. Accepted: no finding. The six citations of the Tate–Sen character criterion now all read "PadicPeriodRings §2.8", which at this head is the section that states `tateSen_character` under hypotheses the three consuming targets (R28.2.5, R28.2.7, R28.2.9) meet; this repairs the one small correction of the previous review, and no statement, layer or Lean declaration of this folder changes. There is one format note, not blocking, and nothing new for a human to decide beyond the two points carried over.

## N01 — The supplier contract backticks `tateSen`, which PadicPeriodRings does not declare

In the Exact supplier contracts, the PadicPeriodRings bullet (line 2546) reads "§2.8 `tateSen` and `tateSen_character`". At this head PadicPeriodRings §2.8 uses "tateSen" as a prose name for the theorem, and its `Suggested.lean` declares `tateSen_H0`, `tateSen_H1` and `tateSen_character` only, so a reader who searches for a declaration `tateSen` finds none. Writing "the Tate–Sen theorem (`tateSen_H0`, `tateSen_H1`) and `tateSen_character`" would match the supplier.

## Previous findings

- The previous report (of `a7a9df2`) had no finding (no R-numbered remark).
- C01 (small correction) — repaired: line 2546 now reads "*PadicPeriodRings*: §2.8 `tateSen` and `tateSen_character`", and lines 659, 712, 767, 792 and 2383 read "PadicPeriodRings §2.8"; all six agree. The repair introduced no problem beyond N01, whose backticked name predates it.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Citation "PadicPeriodRings §2.8 `tateSen_character`" (Needs of R28.2.5, R28.2.7, R28.2.9; Dependencies of R28.2; scope; contract) | supplier README and `Suggested.lean` at this head | heading "2.8 Tate–Sen cohomology and the character criterion"; part 3 states the criterion; `tateSen_character` declared in the supplier's Lean file with docstring "§2.8" | resolves; 6 of 6 agree |
| Hypothesis of the criterion against its use in R28.2.7, R28.2.9 | characters `D → ℤ_l^×`, `l` odd and `l = 2`; `K_{v_i}` finite over `ℚ_l` | supplier asks image finite or with an open subgroup `≅ ℤ_p`; a closed subgroup of `ℤ_l^× = μ × (1+qℤ_l)` is finite or has an open copy of `ℤ_l`; residue field finite, so perfect | hypothesis met |
| Direction used in R28.2.9 | `η = χ_0` on `G_{ℚ_l}`; unramified `η` with `η(Frob) = 1 + l` | `η(I)` = `ℤ_l^×`, infinite: `H⁰(C(η)) = 0`; `η(I)` trivial: `H⁰` one-dimensional (the supplier's own third Check) | both directions as §2.8 part 3 states them |
| "Finite image becomes trivial after `⊗ C_i`" (route of R28.2.5), now cited to §2.8 alone | `U` with `D_i` acting through a finite quotient `Gal(L/K_i)` | §2.8 part 1 gives `C^{G_L} = L`; finite Galois descent from `L` to `K_i` gives `U ⊗ C_i ≅ C_i^{h−h_i}`; nothing of §§2.1–2.7 is cited directly | supplied by §2.8 |
| Contract bullet "`tateSen`" | supplier Lean file | declarations: `tateSen_H0`, `tateSen_H1`, `tateSen_character`; no `tateSen` | N01 |
| Record of the roadmap | merge base against head | 6 layers, 0 removed, 0 retitled, 0 added; 0 Lean declarations changed | kept |

The rows for the untouched statements stand as in the previous review, of `a7a9df2`.

- Cross-roadmap citations resolved: the six changed ones, against PadicPeriodRings at this head (README §2.8 and its `Suggested.lean`). §2.8's own Needs line lists §§2.1–2.7, so narrowing the citation loses no prerequisite.
- Seeded sample (arithmetic closed-orbit adapter, integral idempotents, canonical polarization without a curve point): all in R28.5.12 and R28.5.14, outside the changed passages and not citing them; not re-checked. The diff changes no source locator.
- Dependency check: `depcheck: 53 roadmaps, 250 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 10 warnings, all `sorry` on the 10 theorems; no error. The file is unchanged since the merge base.
- Automatic checks: all passed. Every file the pull request changes lies in a roadmap folder it owns; none elsewhere.
- Pull request text against the head: the description's paragraph on consumer-review repairs ("narrowed dependencies to the sections actually consumed") covers this folder's change; no sentence is contradicted by this folder at this head.
- Overlaps: the four open pull requests listed as overlapping conflict in other folders of this pull request, not in this one; no id cited here is dropped by an open pull request.

Overlap check: read ArakelovGeometryAndAbelianHeights, NeronModelsAndSemistableAbelianVarieties, AbelianSchemesAndArithmeticModuli; the change moves no object; the height package (stable and relative heights, isogeny formula, finiteness over `K̄`) is owned by ArakelovGeometryAndAbelianHeights and cited here; the descent to `K`, the determinant argument and the Tate and Shafarevich theorems are owned here.

Source independence: changed passages only: 6 passages compared, all section references to another roadmap with no prose from any source, none shared; no layer added, removed or reordered, so the arrangement was not compared again (largest share of locators faltings-1983, as in the earlier review).

Research link: The headline targets are the theorems of Faltings 1983 (with the 1984 erratum) as presented by Deligne 1985 and Milne 2008; the README's consumers use them for modularity of elliptic curves and GL₂-type abelian varieties and for the Lawrence–Venkatesh method. Rests on the README's references and consumer list.

## Not verifiable

- Milne's *Abelian varieties* (the source of the three sampled targets) is not among the texts available this round; the sample lies in untouched text and was not re-checked.
- Ownership against the open pull requests was checked only for the Tate–Sen criterion (one owner, PadicPeriodRings).

## Source issues

- none

## For the human reviewers

- Arrangement (untouched, carried from the earlier review): the layers run in the order of Faltings 1983 §§2–6, not one to one; the earlier review judged the order forced by the proofs.
- Licence (untouched): the README's Provenance section describes the Apache-2.0 formalization AxiomMath/Mordell and says nothing is taken from it; that repository was not opened.

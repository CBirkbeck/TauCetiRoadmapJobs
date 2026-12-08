# Review of FaltingsFinitenessAndIsogenyTheorems (pull request #4656 at 30a5c54)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `18b4017`. Accepted: no finding, no small correction and no format note. The one changed line, the PadicPeriodRings bullet of the Exact supplier contracts, now names the three declarations the supplier actually has (`tateSen_H0`, `tateSen_H1`, `tateSen_character`), which repairs the format note of the previous review; no statement, layer or Lean declaration of this folder changes. Nothing new is left for a human to decide beyond the two points carried over.

## Previous findings

- The previous report (of `18b4017`) had no finding (no R-numbered remark).
- N01 (format note) — repaired: line 2546 reads "*PadicPeriodRings*: §2.8, the Tate–Sen theorem (`tateSen_H0`, `tateSen_H1`) and `tateSen_character`"; all three are declared in the supplier's `Suggested.lean` at this head. The repair introduced no problem.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Contract bullet: PadicPeriodRings §2.8 supplies `tateSen_H0`, `tateSen_H1`, `tateSen_character` | supplier README §2.8 and `Suggested.lean` at this head | heading "2.8 Tate–Sen cohomology and the character criterion"; three theorems of those names declared, each with docstring "§2.8"; no bare `tateSen` remains backticked here | resolves, 3 of 3 |
| Bullet's gloss "`C(ψ) ≅ C` exactly when `ψ` has finite image on inertia" against §2.8 part 3 | `ψ = χ` cyclotomic; `ψ` unramified; `ψ` of finite order | `χ(I)` infinite: `H⁰(C(χ)) = 0`, so no invariant unit; `ψ(I)` trivial or finite: `H⁰` one-dimensional over `K`, a nonzero invariant gives `C ≃ C(ψ)` | agrees in both directions |
| Supplier's hypothesis on the image (finite, or an open subgroup `≅ ℤ_p`) against the consumers R28.2.5, R28.2.7, R28.2.9 | characters into `ℤ_l^×`, `l` odd and `l = 2`, `K_v` finite over `ℚ_l` | closed subgroups of `μ × (1 + qℤ_l)` are finite or contain an open copy of `ℤ_l`; `ℤ_l^× ⊂ 𝒪_{K_v}^×`; residue field finite, hence perfect | hypothesis met at this head of the supplier |
| Record of the roadmap | previous head against this head | 1 line changed, in the supplier contracts; 0 layers, items or Lean declarations added, removed or retitled | kept |

The rows for the untouched statements stand as in the previous review, of `18b4017`.

- Cross-roadmap citations resolved: the changed bullet and the five other citations of "PadicPeriodRings §2.8 `tateSen_character`" (README lines 659, 712, 767, 792 and 2383), against PadicPeriodRings as this pull request has it; §2.8 was read again because the supplier's README changed since `18b4017`, and part 3 still states the criterion with the same hypotheses.
- Seeded sample (arithmetic closed-orbit adapter, integral idempotents, canonical polarization without a curve point): all outside the changed passage and not citing it; not re-checked. The diff changes no source locator.
- Dependency check: `depcheck: 45 roadmaps, 208 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 10 warnings, all `sorry` on the 10 theorems; no error. The file is unchanged.
- Automatic checks: all passed. Every file the pull request changes against its merge base lies in a roadmap folder it owns.
- Pull request text against the head: the description's paragraph on consumer repairs ("supplier tables, bare prose and backtick-qualified citations") covers this folder's change; no sentence is contradicted by this folder at this head.
- Overlaps: the four open pull requests listed as overlapping conflict in other folders of this pull request, not in this one; no id cited here is dropped by an open pull request, and none is defined only by an open revision.

Overlap check: read ArakelovGeometryAndAbelianHeights, NeronModelsAndSemistableAbelianVarieties, AbelianSchemesAndArithmeticModuli; the change moves no object; the height package (stable and relative heights, isogeny formula, finiteness over `K̄`) is owned by ArakelovGeometryAndAbelianHeights and cited here; the descent to `K`, the determinant argument and the Tate and Shafarevich theorems are owned here.

Source independence: changed passages only: 1 passage compared, a list of declaration names of another roadmap with no prose from any source, none shared; no layer added, removed or reordered, so the arrangement was not compared again (largest share of locators faltings-1983, as in the earlier review).

Research link: The headline targets are the theorems of Faltings 1983 (with the 1984 erratum) as presented by Deligne 1985 and Milne 2008; the README's consumers use them for modularity of elliptic curves and GL₂-type abelian varieties and for the Lawrence–Venkatesh method. Rests on the README's references and consumer list.

## Not verifiable

- Milne's *Abelian varieties* (the source of the three sampled targets) is not among the texts available this round; the sample lies in untouched text and was not re-checked.
- Ownership against the open pull requests was checked only for the Tate–Sen criterion (one owner, PadicPeriodRings).

## Source issues

- none

## For the human reviewers

- Arrangement (untouched, carried from the earlier review): the layers run in the order of Faltings 1983 §§2–6, not one to one; the earlier review judged the order forced by the proofs.
- Licence (untouched): the README's Provenance section describes the Apache-2.0 formalization AxiomMath/Mordell and says nothing is taken from it; that repository was not opened.

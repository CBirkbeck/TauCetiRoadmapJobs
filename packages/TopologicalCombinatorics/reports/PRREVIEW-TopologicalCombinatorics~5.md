# Review of TopologicalCombinatorics (pull request #7221 at 6876234)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f50dae0`. Accepted, with no findings. The added scope bullet (PolynomialPartitioningAndIncidences, Layer 1, owns the polynomial ham sandwich theorem of Stone and Tukey and derives it from 5.1 through the Veronese map) is true as written. Checks behind that:
- the citation resolves at this head;
- the Veronese derivation was recomputed on degenerate and small cases;
- the interface of `ham_sandwich` was elaborated in the form the other roadmap uses;
- the attribution is confirmed in a source this README already cites.

There is one small correction, to the pull request's description, and two format notes, one of them on untouched text. Nothing is left for a human to decide.

## C01 — The description says the polynomial ham sandwich theorem is proved from this roadmap's Borsuk–Ulam theorem, but it is proved from its ham sandwich theorem 5.1

A reader of the description would take 4.1 to be the section this roadmap supplies, but the head supplies 5.1. The description says PolynomialPartitioningAndIncidences "proves the polynomial ham sandwich theorem for finite measures and finite sets from the Borsuk–Ulam theorem of `TopologicalCombinatorics`". The added line here says the derivation is "from 5.1 through the Veronese map". PolynomialPartitioningAndIncidences §1.3 cites only "TopologicalCombinatorics §5.1" on its *Needs:* line and under "From TopologicalCombinatorics". It never cites 4.1. Suggested text: "… from the ham sandwich theorem for hyperplanes (5.1) of `TopologicalCombinatorics`, through the Veronese map, …".

## N01 — Untouched text: `README.md`, Conventions, "Dimensions" (line 92), says "rank" where `finrank` is meant

"Mathlib sets the rank of an infinite-dimensional space to `0`" is true of `Module.finrank` only. `Module.rank` of such a space is an infinite cardinal. It would read "Mathlib sets `finrank` of an infinite-dimensional space to `0`". This pull request did not write the sentence, so the fix belongs in a separate change.

## N02 — Stone and Tukey are named in the scope but not in the References

The References already record the people the text names without a locator (Lovász, Dol'nikov, Kuhn). The new bullet names Stone and Tukey and adds no entry. One clause in the last bullet of the References would cover it. A locator is at hand in a source already listed: Roldán-Pensado–Soberón, Theorem 4.3.1 (p. 26), which attributes the polynomial version to Stone and Tukey (Duke Math. J. 9 (1942)) and sketches the Veronese route.

## Verified sound

Earlier remarks against this head. The previous review of this folder (of another pull request's head) raised no finding. Its one format note, "rank" for `finrank` in Conventions, is not repaired: the sentence stands unchanged at line 92, in text this pull request does not touch or affect. It is repeated above as N01, not blocking.

The README at the merge base against the head: two lines added inside "Left to other roadmaps". Layers 1–5 keep their ids, titles and items line for line: 0 headings removed or added, 0 Lean declarations removed, added or restated.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| New bullet: PolynomialPartitioningAndIncidences Layer 1 owns the polynomial ham sandwich theorem | its §§1.3–1.4 at this head; its scope; all roadmaps on main and at open heads | §1.3 measure form, §1.4 inequality form and finite-set form; its scope says "owned here"; no other roadmap states it | holds | none |
| New bullet: "derives it from 5.1 through the Veronese map" | `n=2, D=2`; `n=1, D=1`; `D=0`; `n=0` | `M = C(4,2)−1 = 5`, `v=(x,y,x²,xy,y²)`, hyperplane pulls back to the nonzero conic `a·v−b`; `M=1`, `v=id`, median; `C(n,n)=1` gives `M=0`, 5.1 not invoked, `f=1` | holds | none |
| Interface of 5.1 as §1.3 uses it | `E = EuclideanSpace ℝ (Fin M)`, `M` measures, scratch probe | elaborates via `finrank_euclideanSpace_fin` and `Fin.cast`; `IsFiniteMeasure (μ.map v)` by `infer_instance` | fits | none |
| 5.1 `ham_sandwich` (cited by the change) | on `ℝ`: `2δ₀+δ₁`; all `μᵢ = 0`; `d = 0`; Lebesgue on `[0,1]` | masses below/above `b`: `(0,3),(0,1),(2,1),(2,0),(3,0)`, none equal; `0 = 0` for every `a ≠ 0`; no `a ≠ 0`; `b = 1/2` gives `1/2 = 1/2` | holds, hypotheses needed | none |
| 5.1 locator | roldan-soberon Theorem 1.2.2, remark before it, proof | p. 4: absolutely continuous finite measures in `ℝᵈ`, closed half-spaces; p. 4: `μ(H) = 0` suffices; p. 5: Borsuk–Ulam proof | as cited | none |
| "of Stone and Tukey" | roldan-soberon Theorem 4.3.1 and bibliography [ST42]; Crossref | p. 26, `m = C(d+r,r)−1` measures; for `d=r=2`, `5 = C(4,2)−1` = PolynomialPartitioningAndIncidences bound; Duke Math. J. 9 (1942) 356–359 | holds | N02 only |
| "it is not stated here" | searched README and `Suggested.lean` for "polynomial", "Veronese" | only the added line | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, added bullet | PolynomialPartitioningAndIncidences Layer 1 (§§1.3–1.4) | yes, at this head (same pull request) | yes: §1.3 states the polynomial ham sandwich theorem from TopologicalCombinatorics §5.1 via the Veronese map | the cited roadmap is a consumer, not a supplier; its edge to §5.1 points down the order |

- Source locators checked against the text: 3 into roldan-soberon (arXiv:2010.00478v3): Theorem 1.2.2 with the remark before it (p. 4), its proof (p. 5) and Theorem 4.3.1 (p. 26). Printed pages were read from the running heads (roldan-soberon lines 152, 188, 1225).
- Library declarations checked: `finrank_euclideanSpace_fin`, `Fin.cast`, and the `IsFiniteMeasure` instance on `Measure.map`, all elaborated at the pin in a scratch probe.
- Cross-roadmap citations resolved: PolynomialPartitioningAndIncidences §1.3 *Needs:*, its Layer 1 Dependencies, its scope and its "From TopologicalCombinatorics" contract all cite 5.1 and describe it correctly. PolynomialMethodInCombinatorics' new scope bullet is consistent with this one.
- Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with nine `sorry` warnings and nothing else. The change touches no Lean declaration.
- Automatic checks: all passed on this head in the worker's run.
- Overlaps: #5417 and #6610 also change this folder, and both merge cleanly with this head. No id this README cites is dropped by an open pull request, and no id is dropped here.

Downstream use: PolynomialPartitioningAndIncidences §1.3 applying 5.1, 4 clauses:
- the space → `EuclideanSpace ℝ (Fin M)` with Mathlib's Borel instances;
- `0 < finrank` → `finrank_euclideanSpace_fin` and `M ≥ 1`;
- the `M` finite measures → `Measure.map` along the continuous Veronese map, plus zero measures;
- hyperplane-null → the preimage is `zeroSet g`, by that roadmap's hypothesis.

Overlap check: read FairDivision, GraphColouring, LovaszThetaFunction. FairDivision consumes 1.3 (owner: this roadmap), LovaszThetaFunction cites 3.1 (owner: this roadmap), GraphColouring shares nothing. The polynomial ham sandwich theorem is owned by PolynomialPartitioningAndIncidences alone.

Source independence: changed passages only; 1 passage (the added bullet) compared with 1 source (roldan-soberon §4.3, Theorem 4.3.1 and the paragraph after it); none shared beyond the names "Stone", "Tukey" and "Veronese map". The change carries no locator. Across the README the largest share is Ziegler, 11 of 34 source mentions. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layer 5's ham sandwich theorem is the input to the polynomial ham sandwich theorem of Stone–Tukey (1942), the basis of the Guth–Katz polynomial partitioning (Roldán-Pensado–Soberón, §4.3 and Theorem 3.3.6). Layers 2–4 are the Tucker, Kneser and Borsuk–Ulam results of Ziegler (2002), Matoušek (2004) and Prescott–Su (2005). Rests on the README's sources, roldan-soberon read.

Scope: mainstream mathematics — the change adds no target. The headline targets are stated in Prescott–Su, J. Combin. Theory Ser. A 111 (2005), from the arXiv journal-ref; Ziegler, Invent. Math. 147 (2002), and Roldán-Pensado–Soberón, Bull. Amer. Math. Soc. 59 (2022), both from Crossref; and Matoušek, Combinatorica 24 (2004), as the README gives it. No author matches kim-em.

## Not verifiable

- Stone and Tukey, *Generalized "sandwich" theorems*, Duke Math. J. 9 (1942): the venue was confirmed through Crossref, but the text was not opened. The attribution rests on roldan-soberon Theorem 4.3.1.

Automatic checks set aside as false positives: the change-outside-the-folder check, run by hand, flags the files of DistinctDistances, LinesOnSurfacesInThreeSpace, PolynomialMethodInCombinatorics and PolynomialPartitioningAndIncidences. These are folders this pull request adds or revises as its own. The worker's run did not flag them.

## Source issues

- **Gap** in roldan-soberon at the proof of Theorem 1.2.2, p. 5: the source says a zero of its test map can never be one of the two poles; it should treat the case where every measure vanishes, in which both poles are zeros; affects the proof (the README's 5.1 handles that case).
- **Misprint** in roldan-soberon at Theorem 4.3.1, p. 26: the source says some polynomial of degree at most `r` gives equal sides; it should ask that the polynomial be nonzero, since the zero polynomial makes both sides everything; affects nothing.

## For the human reviewers

- none

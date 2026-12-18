# Review of NeronModelsAndSemistableAbelianVarieties (pull request #7026 at f86d71a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `4bedce6`, together with the pull request's title and description. Accepted with no finding: the previous review had no finding, and both of its small corrections are repaired. The contracts now give the pins the manifest has, the two relocated Tau Ceti files hold the declarations named, and the contract with AbelianSchemesAndArithmeticModuli lists A1.6. The description agrees with this head. There is one small correction, not blocking, on the form of a supplier citation in untouched text. Nothing is left for a human to decide.

## C01 — The *Needs:* line of 6.5 lists two sections of AbelianSchemesAndArithmeticModuli without a section sign

The line (line 3719) reads "AbelianSchemesAndArithmeticModuli A0.1 (abelian schemes), A1.6 (relative elliptic equivalence)". The second id stands after a comma with neither the roadmap's name nor a sign of its own, so a reader of the line alone, and the repository's tools, must infer whose section A1.6 is; this roadmap has no section of that id today, and the supplier edge is found (the dependency check reports no problem), so nothing is lost at this head. Writing "AbelianSchemesAndArithmeticModuli §§A0.1 (abelian schemes) and A1.6 (relative elliptic equivalence)" would make the citation unambiguous. The line is not among those changed since the previous review.

## Previous findings

The previous report had no finding (R01, …); its two small corrections are accounted for here.

- C01 (previous) — repaired: "The library pins are Mathlib `9a422c5b` and Tau Ceti `f98bd9c3`." These are the revisions of `lake-manifest.json`; `AbelianScheme/Basic.lean` exists at `f98bd9c3` and is absent at `2fd255d9`.
- C02 (previous) — repaired: "A1 supplies products and rigidity, and its A1.6 the equivalence between abelian schemes of relative dimension one and elliptic curves over a base, used in 6.5". This is what A1.6 states on `main`.

## Verified sound

| Statement | Instances tried | Values, this README | Values, library or supplier at the pin | Result |
|---|---|---|---|---|
| Contracts' pin line (changed) | the two revisions against the manifest | Mathlib `9a422c5b`, Tau Ceti `f98bd9c3` | manifest: mathlib `9a422c5b432b…`, TauCeti `f98bd9c3c208…`; checked-out packages at the same commits | equal |
| Rigidity supplier path (changed) | where `isMonHom_of_one_hom` is declared | `TauCeti.AlgebraicGeometry.isMonHom_of_one_hom` in `Rigidity/GroupScheme.lean` | declared once, in `TauCeti/AlgebraicGeometry/Rigidity/GroupScheme.lean`, namespace `TauCeti.AlgebraicGeometry`; hypotheses proper, geometrically integral source over a field | name, namespace and file agree; one file of that relative path |
| Rank-one discriminant path and value (changed) | `a = 2m` at `m = 2`, `k = l = 1`; `a = 5` | file `…/IntegralLattice/RankOne/Discriminant.lean`; value `kl/(2m)`, `1/4` at `m = 2`; `rankOne 5` gives `1/5` | `discriminantPairing_zsmul_rankOneClass`: `kl/a` in `AddCircle 1`; `a = 4`: `1/4`; `a = 5`: `1/5`; both names in namespace `TauCeti.IntegralLattice` in that file | agree |
| `discriminantPairing`, `discriminantPairing_mk` (same sentence, unchanged) | the file named | `…/IntegralLattice/Discriminant/Bilinear.lean` | both declared there | agree |
| Contract clause on A1.6 (changed); 6.5 `EquationGoodComparison` cites it | relative dimension 0 and 1; `y² + y = x³ − x`, `Δ = 37` | "abelian schemes of relative dimension one ≃ elliptic curves over a base, used in 6.5"; 6.5 *Needs:* names A1.6 | A1.6: dimension-one abelian schemes equivalent to ModularCurves' elliptic curves over `S`; the dimension-0 identity scheme excluded there; `p ≠ 37`: `ord Δ = 0`, smooth model of relative dimension 1 | clause states what A1.6 states and what 6.5 uses |
| All full Tau Ceti and Mathlib file paths in the contracts (the pin line now governs them) | every backticked path beginning `TauCeti/` or `Mathlib/` in the contracts section | as written | each exists at the pinned commits | none missing |

The rows of the previous review for untouched statements stand as in the previous review, of `4bedce6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts (changed clause; used by 6.5) | AbelianSchemesAndArithmeticModuli A1.6 | yes (`main`, and in this pull request's tree, where that folder is unchanged) | yes: equivalence of relative-dimension-one abelian schemes with elliptic curves over a base, preserving zero section and group law | the clause the change adds |
| 6.5 (unchanged *Needs:*) | AbelianSchemesAndArithmeticModuli A0.1, A1.6 | yes | yes, as in the previous review | form of the citation: C01 |

- Source locators checked against the text: none; the 9 changed lines carry no source locator and no seeded target falls in them.
- Library declarations opened at the pin: `TauCeti.AlgebraicGeometry.isMonHom_of_one_hom` (`TauCeti/AlgebraicGeometry/Rigidity/GroupScheme.lean`); `TauCeti.IntegralLattice.rankOneClass`, `discriminantPairing_zsmul_rankOneClass` (`TauCeti/LinearAlgebra/IntegralLattice/RankOne/Discriminant.lean`); `discriminantPairing`, `discriminantPairing_mk` (`…/Discriminant/Bilinear.lean`).
- Cross-roadmap citations resolved: 2 (rows above); none of the README is unresolved.
- Record: against the merge base no layer, heading or Lean declaration is removed, retitled or added; the folder differs from `main` by 16 lines of `README.md`.
- Changes outside the folder: only the nine other roadmap folders the pull request carries as its own; nothing else.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` warnings only (lines 68, 83, 112, 124). Dependency check: `depcheck: 42 roadmaps, 148 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Pull-request text against this head: the title; the table row for this roadmap ("names the pinned `AbelianScheme` carrier; a *Needs* line cites AbelianSchemesAndArithmeticModuli A0.1 and A1.6"); and the paragraph on this roadmap (pins `9a422c5b` and `f98bd9c3` as in `lake-manifest.json`; `main` has Tau Ceti `2fd255d9`, which lacks `AbelianScheme/Basic.lean`; the two relocated files; A1.6 in the contract; the conflict with #6719 in this README) were each checked and hold. No section, headline theorem, declaration or supplier is removed or added, and the text claims none.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations; AbelianSchemesAndArithmeticModuli (on `main`) owns abelian schemes over a base (A0.1) and the relative elliptic equivalence (A1.6), which this roadmap cites and does not restate; nothing else shared. The open revision of AbelianSchemesAndArithmeticModuli that also edits this README conflicts with this head in the rigidity line; the description says so.

Source independence: changed passages only; the 9 changed lines are two commit abbreviations, two file paths and one clause describing a supplier section, with no source prose, so 0 passages compared with 0 sources; no layer added, removed or reordered, so the contents were not compared.

Research link: the roadmap builds the reduction theory of Bosch–Lütkebohmert–Raynaud, *Néron Models* (1990), and SGA 7 I, Exposé IX (Grothendieck, 1972): Néron models, semistable reduction and the monodromy pairing; FaltingsFinitenessAndIsogenyTheorems consumes it. Rests on the README's summary, references and downstream consumers.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are in Bosch–Lütkebohmert–Raynaud, *Néron Models*, Ergebnisse der Mathematik 21, Springer, 1990, and SGA 7 I, Exposé IX, Lecture Notes in Mathematics 288, Springer, 1972 (DOI 10.1007/bfb0068694). Venues are as the README and the manifest give them; publisher pages were not opened.

## Not verifiable

- The fifteen seeded targets (1.5, 1.9, 2.1, 2.5, 2.8, 3.10, 5.0a, 5.1a, 5.3e, 5.3g, 5.4, 5.6, 5.7, 6.4a, 6.4b) lie outside the changed and affected passages and were not re-read in this incremental round. The README flags no locator as unverified.

## Source issues

- none

## For the human reviewers

- none

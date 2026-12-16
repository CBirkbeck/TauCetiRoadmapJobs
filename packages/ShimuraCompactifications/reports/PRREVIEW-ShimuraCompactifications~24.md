# Review of ShimuraCompactifications (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** An incremental re-review of the 37 lines changed since `4276caa`. They are the generated `STATUS.md` and `PROGRESS.md`, which arrive through the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, so no statement, locator or supplier citation of the roadmap changed. No finding; two small corrections (one carried over, one new: a conflict with another open pull request that the description does not mention) and one format note, none blocking, and nothing is left for a human to decide.

## C01 — §7.35 is the Siegel case of the multichain PEL moduli that PELModuliPartII on `main` asks of this roadmap

Carried over unchanged from the previous reviews. PELModuliPartII on `main` still declares `gap:bad-prime-projectivity` on ShimuraCompactifications for PEL moduli with polarized lattice multichains at bad primes, and the route of §7.35 does not use that the order is `ℤ`. Stated for a PEL datum with a self-dual periodic multichain of `O_B`-lattices, with the Siegel statement as its first Check, the unit would serve both consumers. Offered, not required.

## C02 — The description does not say that this head conflicts with #6292 in this roadmap's supplier contracts, nor which of the two merges first

A reader of the description learns of the conflicts with #3027, #4629, #4352, #3403 and #6510, but not of this one, so whoever merges second has no stated resolution. Merging this head with the head of #6292 (`3f8e358`) conflicts in `TauCetiRoadmap/ShimuraCompactifications/README.md` in one hunk of `## Exact supplier contracts`, at the end of the ShimuraVarieties entry and in the AbelianSchemesAndArithmeticModuli entry (lines 4923–4927): this pull request appends to each a sentence on what §§7.35–7.36 use (ShimuraVarieties §§5.0, 5.13, 8.1–8.2 and 7.0i; AbelianSchemesAndArithmeticModuli A1.2 and A4.CR.7.2), while #6292 rewrites the AbelianSchemesAndArithmeticModuli entry to add A1.6a, A7.1–A7.3, A7.8 and A7.9. The two changes are compatible. A sentence in the description would settle it, for instance: "#6292 conflicts with this one in ShimuraCompactifications in the supplier contracts for ShimuraVarieties and AbelianSchemesAndArithmeticModuli; the second to merge keeps both, #6292's list of A-sections followed by this one's sentence on A1.2 and A4.CR.7.2."

## N01 — The *Needs:* line of 7.3 lists its SchemeAndStackFoundations sections out of order

Carried over. In the *Needs:* line of 7.3 (line 2351) the list reads "§§1.14a, 1.6, 1.20, 1.21 and 1.22"; "§§1.6, 1.14a, 1.20, 1.21 and 1.22 (étale quotients, descent of algebraic spaces, …)" would read in the supplier's order.

## Previous findings

- The previous report had no finding (R).
- C01 (multichain generality of §7.35) — not repaired; stands as C01 above (not blocking).
- N01 (order of sections in the *Needs:* line of 7.3) — not repaired; stands as N01 above (not blocking).

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.5 Koecher support (the changed status text cites it and its Tau Ceti declaration) | `F=ℚ(√2)`, `ε=1+√2`, `ξ=−1`, weight `(1,1)`; and `F=ℚ` | `Tr(ε^{2n}·(−1)) = −(ε^{2n}+ε^{−2n})`: −6, −34, −198, … unbounded below, so `−1` is excluded. `F=ℚ`: unit squares trivial, support `{−1}` bounded: degree > 1 needed | statement and its hypothesis stand; `TauCeti.HilbertCusp.bounded_cusp_support_is_positive` is at the pin (Hilbert/Koecher.lean) | none |
| 8.55 (the one Lean statement; file untouched) | elaboration at this head; `S=T=Spec k`, `X=Spec(k×k)` | one `sorry` warning, line 42. `k×k`: global functions have rank 2 ≠ 1, excluded by geometric connectedness | unchanged | none |
| Supplier-contract entries for ShimuraVarieties and AbelianSchemesAndArithmeticModuli (C02) | three-way merge of this head with #6292's head `3f8e358` | 1 conflict hunk in this README (5 lines on this side, 9 on the other); each side's additions name disjoint sections | compatible; order unstated | C02 |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `4276caa`.

- The change since `4276caa` in the folder: `STATUS.md` (32 lines) and `PROGRESS.md` (5 lines), both byte-identical to `main`'s; against `main` the folder still differs only in `README.md` (229 insertions, 7 deletions: §§7.35–7.36 and their list entries), as at `4276caa`.
- Record: no heading, layer or item removed or retitled; the sections 0.1–0.5, 0.16, 0.20, 8.56 and 8.58 that the regenerated status names all exist under those ids.
- The regenerated status calls the Koecher theorem "the theorem of `Suggested.lean`", whereas `Suggested.lean` states 8.55 and says that 8.5 is proved in Tau Ceti and not restated. The sentence is `main`'s generated text (the status block), not this pull request's change, so no remark is raised.
- The pull request's text: read in full as it stands now; its sentence on ShimuraCompactifications §7.36 and MP19's locators agrees with the head; one change left unstated (C02).
- Changes outside the folder against `main`: none outside the fifty other roadmap folders the pull request owns.
- Library declarations opened: 1 (`TauCeti.HilbertCusp.bounded_cusp_support_is_positive`, `TauCeti/NumberTheory/ModularForms/Hilbert/Koecher.lean`). Source locators checked: none new; the diff adds no source locator, and none of the fifteen seeded targets lies in a changed passage.
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 38 roadmaps, 160 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Elaboration of `Suggested.lean`: one `sorry` warning (line 42), nothing else.
- Deferred D01: ShimuraVarietiesPartII's contract paragraph on §7.36 (line 1486) still writes the bijections over `O_(F,w)`.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties and HodgeTateAndCanonicalSubgroups (scope, as in the previous review); nothing shared by the changed passages. No id this README cites is dropped by an open pull request and none is defined only by an open revision. Of the two other open pull requests that change this folder, #5417 merges cleanly and #6292 conflicts in one hunk of the supplier contracts (C02).

Source independence: changed passages only; the 37 changed lines are generated progress and status text taken from `main`, with no prose of the roadmap's README and none from a source (0 passages to compare, 0 shared). Largest share of the README's locators: Pink; contents not compared, since the change adds, removes and reorders no layer.

Research link: §7.35 is the chain-level Siegel moduli scheme in which Kisin–Pappas–Zhou (2026, Theorem 7.1.8) form parahoric Hodge-type models; §7.36 is Madapusi Pera's (2019) compactification of normalized Hodge-type models, with its local theorem and component corollary, used by ShimuraVarietiesPartII for irreducible special fibres. Rests on the README and on MP19 pp. 3, 57–63 and 73.

## Not verifiable

- The fifteen targets of the seeded sample lie in untouched text; none falls in the changed passages, and their locators were not opened in this review of the change.

## Source issues

- **Misprint** in MP19 at Proposition 1.3.5(1), p. 14: the source says the weight-one step of the log Dieudonné crystal is the Dieudonné crystal of the semi-abelian part; it should be that the quotient by the weight-zero step is, as A.1.10 uses it; affects nothing.

## For the human reviewers

- none

# Review of EtaleCohomologyFoundations (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 58 lines changed since `382c87f`. Accepted: the only change to the roadmap's own text is in the two pin labels of the supplier table, which now name the commits of `lake-manifest.json`, and every declaration the two rows list was found at those pins; no statement changed and there is no finding. One format note is carried over (the list of consumer roadmaps does not name DeligneLusztigTheory), not blocking. One fact about the source of §F.2.5a is left for the human reviewers, as before.

## N01 — The list of consumer roadmaps does not name DeligneLusztigTheory, which the bullet below it does

The sentence "The consumer roadmaps include …" (`README.md`, line 2343) omits DeligneLusztigTheory, although the bullet a few lines below (line 2351) gives its Layer 1 as a consumer of §F.2.5a. The list says "include", so nothing is false; adding the name keeps the two in step.

## Previous findings

- The previous report (of `382c87f`) had no finding.
- C01 (small correction) — repaired: the rows read "Mathlib, pinned at `9a422c5…`" and "Tau Ceti, pinned at `f98bd9c…`", the two commits of `lake-manifest.json`; the clause naming a second commit beside `Glued/` is gone.
- N01 (format note) — not repaired: line 2343 still omits DeligneLusztigTheory. Written again as N01.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, rows Mathlib and Tau Ceti (the only changed passages) | no roadmap: the pinned Mathlib and Tau Ceti | yes, at the pins of `lake-manifest.json` | yes | 99 backticked names of the Mathlib row and 153 of the Tau Ceti row each occur in the pinned sources; no cross-roadmap citation was added or changed |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Tau Ceti row: the affine invariant-quotient projection is finite for `A` of finite type over an invariant base (`TauCeti.AffineInvariantQuotient.isFinite_projection_of_finiteType`) | `ℤ/2` on `k[x]`, `x ↦ −x`, `char k ≠ 2`; trivial group | `A^G = k[t]`, `t = x²`; `x² − t = 0`, so `A` free of rank 2 over `A^G`; trivial group: `A^G = A`, rank 1 | finite in both; agrees with the declaration at the pin, whose hypotheses are `Algebra.FiniteType R A` and `SMulCommClass G R A` | none |
| Pin labels of the supplier table | the two labels against `lake-manifest.json` and the checked-out packages | Mathlib: label `9a422c5b…`, manifest `9a422c5b…`, package head `9a422c5b…`; Tau Ceti: `f98bd9c3…` in all three | equal | none |

The diff changes no statement; the rows for the statements of the roadmap stand as in the previous review, of `382c87f`.

- Source locators checked against the text: 0 new; the change adds or alters no source locator.
- Library declarations opened at the pin: `TauCeti.AffineInvariantQuotient.isFinite_projection_of_finiteType` in `TauCeti/AlgebraicGeometry/Quotient/FiniteGroup/Affine.lean`; `Glued/Basic.lean` and `Glued/Fppf.lean` are present at `f98bd9c`; every backticked name of the two changed rows (99 and 153) was searched in the pinned sources and found.
- Cross-roadmap citations resolved: none added or changed; no citation of this README is unresolved on main or at the open heads; no id it cites is dropped by an open pull request and it drops no id that others cite.
- Seeded sample (§§0.5–0.11): none of its targets lies in the changed passages; not read again.
- Record against the merge base: `README.md` differs from the merge base by 114 insertions and 7 deletions; 0 headings removed, 2 added (§§F.2.5a, F.10.4a); no layer or item removed or renumbered. `STATUS.md` and `PROGRESS.md` at this head are main's generated files, taken in by the merge. `Suggested.lean` unchanged.
- Changes outside the folder: every file the pull request changes against its merge base lies under `TauCetiRoadmap/`, in a roadmap folder the pull request lists as its own.
- Automatic checks: all passed for this folder. Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings and nothing else.
- The pull request's text: its sentence on this roadmap (§F.2.5a over every algebraically closed field with the proof in the section; §F.10.4a for quasi-projective schemes rather than separated algebraic spaces of finite type) matches the head; the change of the two pin labels alters nothing the description states.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves, LefschetzPencilsAndVanishingCycles; nothing shared. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 0 passages compared with 0 sources, as the change holds two commit hashes and one deleted clause and no prose taken from or citing a source; the arrangement was not compared, as no layer was added, removed or reordered.

Research link: §§F.2.5a and F.10.4a are cohomological inputs of Deligne–Lusztig character theory (Deligne–Lusztig 1976, as presented in Dudas–Michel 2015, §13); §F.10.4a is Theorem 3.2 (b) of Illusie–Zheng (2013). The roadmap as a whole builds the foundations of SGA 4, SGA 4½ and Bhatt–Scholze (2015). Rests on the README's references and the two texts read.

## Not verifiable

- The published version of Illusie–Zheng (Int. Math. Res. Not. 2013) is behind a paywall; the arXiv version the README links was read in an earlier review, and its numbering could not be compared with the printed one.
- SGA 4½ [Th. finitude], the locator of §F.3's finiteness that §F.10.4a uses through §F.3: no text held (untouched by this change).

## Source issues

- none

## For the human reviewers

- §F.2.5a's cohomological clause is stated over every algebraically closed field. Its one locator, Dudas–Michel's 2015 lecture notes (dudas-michel-2015, an author's page, not refereed), covers only `𝔽̄_q`; the general case rests on the section's own route.
- The two recorded decisions concern roadmaps of the RiemannHypothesisForDirichletLFunctions family and name nothing in this folder; §§F.2.5a and F.10.4a, which FiniteReductiveGroups cites, do state what it cites.

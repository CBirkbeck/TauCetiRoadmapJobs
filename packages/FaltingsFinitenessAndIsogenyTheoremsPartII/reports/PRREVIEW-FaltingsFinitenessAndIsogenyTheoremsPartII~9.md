# Review of FaltingsFinitenessAndIsogenyTheoremsPartII (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 39 lines changed since `a1addea`. The change is a merge of `main`: it brings only the two generated files `PROGRESS.md` and `STATUS.md` into the folder, and `README.md` and `Suggested.lean` are identical to the head reviewed before. The suppliers that the merge rewrote (RepresentationTheory/SemisimpleAlgebras, ClassFieldTheory, ArithmeticGaloisRepresentations) still state what this roadmap cites. Accepted with no findings; one small correction and one format note, both about untouched text and neither blocking. Nothing is left for a human to decide.

## C01 — Four supplier contracts are still written as requests ("must provide") instead of as sections of the supplier

These are in the README as it is on `main`, not added by this pull request, so they do not block. Under the supplier contracts, the paragraphs for AbelianSchemesAndArithmeticModuli (Hom specialization with torsion-free cokernel), ArakelovGeometryAndAbelianHeights (the cubist model for every symmetric ample line), ClassFieldTheory (a cyclic maximal subfield of degree the index) and AutomorphicBundles (the fixed Siegel cusp family with its decay) each end in a sentence of the form "What X must provide (gap:…)". A reader of the supplier finds no such section there, so the sections that consume them (§3.4 for the cyclic maximal subfield, for instance) rest on statements nobody states. The repair in each case is to state the statement in the supplier as a new section at the end of the layer named (ClassFieldTheory Layer 10, the layer of ArakelovGeometryAndAbelianHeights §5.8, and the layers of AutomorphicBundles and AbelianSchemesAndArithmeticModuli that the contract names) and cite it, or to state it in this roadmap if it is special to it.

## N01 — Untouched text: locators given as extraction line numbers, and library declarations given with file line numbers

Not repaired. Fifteen paragraphs of the README still carry locators of the form "bost95 lines 381–389" or "mw94-preprint lines 433–438", and 13 library declarations are followed by a file line number (for example "`TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`, line 95" under From Tau Ceti). A reader cannot resolve the first kind and the second goes stale with the next commit; each already carries the theorem and printed page, or the declaration's name and file, so the line numbers can simply be dropped.

## Previous findings

The previous report had no finding (R) and no small correction; its format note is accounted for.

- N01 — not repaired: repeated above ("bost95 lines 381–389"; "`Basic.lean`, line 95").

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §3.5 class-index bound i_e(O) ≤ \|disc O\|^(e/2) (`class_index_bound`), as the merged status text cites it | O=ℤ, e=1,2; O=ℤ[i], e=1; O=ℤ[√−5], e=1, lattice (2, 1+√−5) | disc 1: index 1 ≤ 1; disc −4: index 1 ≤ 2; disc −20: free sublattice 2O has index 4/2=2 ≤ √20≈4.47 | Holds; nontrivial at class number 2 |
| Status text: rank-one estimate 2^m √\|disc O\|/p(D) with p(D) ≥ 2^m gives i₁ ≤ √\|disc O\|, and rank reduction gives the e/2 exponent | m=1 (D=ℚ); general e | 2·1/p ≤ 1 iff p ≥ 2=2^1; (√\|disc\|)^e = \|disc\|^(e/2) | Consistent with README §§3.4–3.5 |
| `class_index_bound`, elaborated type | binders read after elaboration | `DivisionRing D`, `Algebra ℚ D`, `FiniteDimensional ℚ D`, full span of O and of M, `0 < e`, `Module.Finite ℤ M` all present; index ≠ 0 excludes the junk value 0 | Matches README §3.5; no binder lost |

The rows of the previous reviews for untouched statements stand as in the previous review, of `a1addea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts; §§3.2–3.4 | RepresentationTheory/SemisimpleAlgebras Layers 2–3, 6 | yes, at this head (rewritten by the merge) | yes | Layer 2 Artin–Wedderburn with block dictionary (§2.2); Layer 3 density (§3.1); Layer 6 division representatives (§6.1), maximal subfields and splitting (§6.2), index (§6.3) |
| Supplier contracts; §3.4 | ClassFieldTheory Layer 10 | yes | yes, for the Brauer sequence | the merge changed only two declaration names in Layer 14 and the scope list; the cyclic maximal subfield is C01 |
| §§7.4, 8.x; supplier contracts | ArithmeticGaloisRepresentations §§5.8, 6.4a, 7.6 | yes | yes | §5.8 keeps its unit "Compact subgroup charts"; §6.4a Frattini detection; §7.6 Zariski closures |

- Folder change since `a1addea`: `PROGRESS.md` (+7) and `STATUS.md` (16 lines replaced), both generated and identical to `main`'s; `README.md` and `Suggested.lean` unchanged (empty diff). Against the merge base the folder differs in `README.md` only (11 lines replaced).
- Record against the merge-base README: 8 layers, none removed or retitled; no Lean declaration removed or added.
- Cross-roadmap citations re-resolved at this head: 3 suppliers the merge rewrote (table above). The other cited suppliers have no README change since `a1addea` (only the generated status files moved), and the library pins are unchanged.
- Dependency check: `depcheck: 33 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 47, 68), nothing else.
- Automatic checks: the worker's run passed all of them; the bare `import Mathlib` note is not raised. Run again by hand without the list of the pull request's own folders, the same tool reports those folders as changes outside this one; the pull request owns them and each has its own review, and nothing else outside this folder is changed.
- Pull request's text: the paragraph on this roadmap (five slope and tangent-metric gaps closed, SlopesOfHermitianVectorBundles §§1.3, 1.3a, 1.7, 2.1, 2.2, 2.4, 3.5, 4.5 and ArakelovGeometryAndAbelianHeights §3.7) still describes the folder's 11-line README change; the merge changes nothing it states.
- Overlap check: read ArakelovGeometryAndAbelianHeights, SlopesOfHermitianVectorBundles, FaltingsFinitenessAndIsogenyTheorems. Maximal slope, slope inequality, rescaling and the symmetric-power slope bound: owner SlopesOfHermitianVectorBundles §§2.1–2.4, 4.5, cited. Semistable Hermitian tangent bundle: owner ArakelovGeometryAndAbelianHeights §3.7, cited. FaltingsFinitenessAndIsogenyTheorems shares no slope object. The two open pull requests that conflict with this one do so in other folders, not in this roadmap's; this README does not cite DiophantineApproximationAndTranscendence §5.8.

Source independence: changed passages only; the diff adds no roadmap prose (two generated status files), so 0 passages were compared; largest share mw95, 40 citations by source id; contents not compared (no layer added, removed or reordered).

Research link: Layer 2 is Bost's proof (bost95, 1996) of the Masser–Wüstholz period theorem; later layers are the Masser–Wüstholz isogeny and endomorphism estimates (mw93-isog-preprint, mw94-preprint, mw95), used by Richard–Yafaev (ry25, 2025) through the uniform integral Tate bounds of Layers 7–8. Rests on the README's summary and references.

## Not verifiable

- mw93-periods and mw95-refine (waived), igusa and fw84 (uncertified): no changed passage adds a locator into them.
- The seeded sample targets all lie in untouched text the change does not affect and were not re-read this round.

Automatic checks set aside as false positives: the overlap report that SuccessiveMinima §1.5 is defined only by an open revision (on `main`, 1.5 is a numbered item of Layer 1 without its own heading, so the citation resolves); the citation report that AutomorphicBundles has no B4.2 (that README maps B4 to Layer 11, so the old id is kept); the report that the name `ScalarFourierJacobi.torsorDescription` is found nowhere (it is the name AutomorphicBundles' README gives its own target B5.1a, cited here as that supplier's).

## Source issues

- none

## For the human reviewers

- none

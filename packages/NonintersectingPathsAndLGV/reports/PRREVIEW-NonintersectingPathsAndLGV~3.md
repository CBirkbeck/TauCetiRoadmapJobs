# Review of NonintersectingPathsAndLGV (pull request #6060 at b831d87)
**Verdict:** accepted

**Summary.** Accepted: the carrier replacements preserve the statements, and the newly specified enumeration Checks reproduce exactly. No blocking finding remains; one earlier small correction and one earlier format note remain, neither blocking. The two previously recorded source and licence questions remain for human reviewers.

## C01 — The original items still omit the declarations that realise them

The earlier C02 remains in untouched text: `TauCetiRoadmap/NonintersectingPathsAndLGV/README.md`, §1.1, lines 82–111, and the crossing step, lines 201–211, do not identify their implementations. The new supplier entry at lines 662–664 identifies the carriers for §§2.4–2.5 but does not add the record at the original items. Add an *In Tau Ceti:* line there naming `TauCeti.Quiver.pathMatrix`, `TauCeti.Quiver.IsVertexDisjoint`, `TauCeti.Quiver.disjointWeight`, and, at the crossing step, `TauCeti.LatticePath.exists_common_vertex_of_crossing`. These are in `TauCeti/Combinatorics/NonintersectingPaths/Basic.lean` and `TauCeti/Combinatorics/LatticePath/Crossing.lean`; keep the mathematical statements.

## N01 — Earlier Checks and attributions still lack reproducible instances or exact locators

The earlier N05 remains: in `TauCetiRoadmap/NonintersectingPathsAndLGV/README.md`, Checks at lines 179, 447 and 542 do not specify their complete input families, and the attributions at lines 218 and 244 lack theorem numbers. Specifying families, as the repaired §2.5 now does, would make those Checks reproducible; exact locators would clarify the attributions.

## Previous findings

The previous report had no R-numbered findings.

- C01 — repaired: `Suggested.lean`, lines 147–162, now states both affected theorems using `TauCeti.Quiver.IsVertexDisjoint` and `TauCeti.Quiver.disjointWeight`; the new import and supplier entry resolve them.
- C02 — not repaired: §1.1 and the original crossing step still lack their implementation record; carried as C01 above.
- N01 — repaired: §2.3 points to Conventions, and the `latticePathCount` docstring says it is used from §2.3 onward.
- N02 — repaired: §2.5 specifies polynomial identities on the monotone families and all sets of at most three points in `[0,3]²`, with `r,s ≤ 2`.
- N03 — repaired: the opening now says paths from `(0,r)` to `(s,0)`.
- N04 — repaired: both long lines were wrapped.
- N05 — not repaired: the earlier Checks and attributions are unchanged; carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.4 monotone endpoints on Tau Ceti's predicate | All monotone quadruples, `n=2`, values ≤3; `n=3`, values ≤2 | Disjoint nonidentity families: 0 in all 60,000 cases; target predicts 0 | agrees | carrier replaced |
| §2.5 determinant on Tau Ceti's weight | Same 20,000 endpoint quadruples, coefficientwise polynomials | Family polynomial minus determinant: zero in all 20,000 cases | agrees | carrier replaced |
| §2.5 polynomial Check | `α=(2,3)`, `β=(1,1)`, `γ=(2,3)`, `δ=(0,1)` | Both sides: `x₃(x₀x₁+x₀x₂+x₀x₃+x₁x₂+x₁x₃+x₂x₃)`; six families | agrees | reproducible family specified |
| §2.5 avoidance Check and opening | Every `S⊆[0,3]²`, size ≤3; `r,s≤2` | All 6,273 differences zero; `r=s=2,S={(1,1)}` gives `2=6−4`; excluded endpoint gives `0=0` | agrees | inputs specified |
| §2.3 count pointer and docstring | `(1,2)→(3,1)`; equal endpoints; upward endpoint | Counts `3,1,0`; formula `C(3,2)=3`, `C(0,0)=1`, guarded `0` | agrees | pointer clarified |
| Carrier agreement, §§1.1, 2.4–2.5 | Shared endpoint versus two distinct nil paths; empty family | Both predicates: false versus true; both empty-family weights `1`; subtype and conditional sums agree | agrees | library definitions used |

Untouched statements and their adversarial rows stand as in the previous review of `4610b53`.

- Sources: two existing locators reread, KrLPE Corollary 10.13.2, p. 52, and Theorem 10.13.3 with its preceding bijection, pp. 52–53; no new source or locator. Other seeded targets are untouched.
- Pinned definitions opened: `TauCeti.Quiver.pathMatrix`, `.IsVertexDisjoint`, `.disjointWeight`, `TauCeti/Combinatorics/NonintersectingPaths/Basic.lean`, lines 43, 70, 130; Mathlib's subtype/conditional finsum identity, `Mathlib/Algebra/BigOperators/Finprod.lean`, line 966.
- Lean bridge probes prove predicate agreement by `Iff.rfl` and equality of the two weights by `finsum_subtype_eq_finsum_cond`. Both changed elaborated signatures retain all four monotonicity hypotheses or the nonidentity-family exclusion, respectively; the commutative-ring binder remains. Neither changed theorem closes with `rfl`, `simp` or `infer_instance` on a probe copy.
- Automatic checks: every worker check passed, including targeted build and supplier-gap check; independent elaboration passes with only 13 `sorry` warnings. No check was set aside.
- Dependency output: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Supplier changes: two library constants resolved; no changed section cites another roadmap. The complete diff against the merge base contains no unlisted outside change. Fingerprints: 18 editorial units preserve their requirements; Layer 2 is strengthened by §§2.3–2.5. `core = true` is present.
- PR text: its existing-roadmap entry correctly names §§2.3–2.5; no section or declaration was removed or renumbered, and no roadmap supplier changed in this update.
- Filed text: none found.

Overlap check: the previous scope audit of TotalNonnegativityAndBidiagonalFactorization, SymmetricFunctions, SchurWeyl and DifferentialPosets stands; the update changes no ownership. LGV belongs here, Jacobi–Trudi to SchurWeyl/SymmetricFunctions, and the imported path carriers to Tau Ceti. The open-roadmap search for the changed carriers and statements found only this folder.

Source independence: changed passages only; two mathematical descriptions compared with one source (KrLPE §10.13), and the carrier descriptions with the pinned definitions; no borrowed prose or reused source material found. No new locators; the previous largest share for the added material remains StanleyEC1, 5 of 8. No layer was added, removed or reordered, so arrangement was not rechecked.

Research link: Sections 2.3–2.5 are Theorem 2.7.1 and Example 2.7.2 of Stanley (2012), the lattice-path form of the lemma of Lindström (1973) and Gessel–Viennot (1985) that Stanley uses for the Jacobi–Trudi identity; Corollary 10.13.2 of Krattenthaler (2015) is the same case. Rests on StanleyEC1 and KrLPE as read.

Scope: mainstream mathematics — the added targets are Theorem 2.7.1, (2.36) and Example 2.7.2 of Stanley, Enumerative Combinatorics 1, 2nd ed. (Cambridge University Press, 2012, as the README gives it; read in the author's copy of 15 July 2011) and Corollary 10.13.2 of Krattenthaler's chapter (arXiv:1503.05930v3, read; CRC Handbook, 2015).

## Not verifiable

- GesselViennot1985 remains uncertified (paywalled); its unchanged attribution was not reopened.
- The previous limitations on the complete Axiom repository and Stanley edition verification remain; this update adds no claim about either.

## Source issues

- none

## For the human reviewers

- Licence: the README's new "Provenance" section and three *Source* lines point to github.com/AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1). Its three files were read: declaration names and carriers differ from `Suggested.lean` (point sequences there, quiver paths here).
- Licence: Stanley's EC1 is read and paginated from the author's copy on his MIT page; that copy's title page names no publisher, so the edition and publisher are as the README gives them.

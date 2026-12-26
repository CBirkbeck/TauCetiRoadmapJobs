# Review of MeasurableCardinalsAndUltrapowers (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** Accepted: no mathematical statement or Lean signature has changed since the previous accepted review. All 51 added lines are generated progress and status text inherited from `main`, and all automatic checks pass. There are no findings or small corrections; the two earlier format notes remain, neither blocking. The earlier limitation on access to source texts remains for human review.

## N01 — Two inputs remain absent from the sections' dependency lists

In `TauCetiRoadmap/MeasurableCardinalsAndUltrapowers/README.md`, the Check of §2.2, lines 316–318, uses §1.1, which its Needs line omits; adding that reference creates no cycle. The generated-filter formulation in §6.3, lines 806–807, names `Filter.cardinalGenerate` and `Filter.NeBot`, which its Needs line and Mathlib contracts could also name.

## N02 — The name `U.embedding` still does not match the declared target

In `TauCetiRoadmap/MeasurableCardinalsAndUltrapowers/README.md`, §2.2, lines 290–291, `U.embedding` appears as a declaration name, but `Suggested.lean`, line 184, declares `exists_embedding`. Writing “the elementary embedding `j_U` (`exists_embedding`) sending `x` to `U.mk fun _ => x`” would match the file.

## Previous findings

- None: the review of `e36dd50` had no findings.
- N01 — not repaired: the §2.2 Check still invokes §1.1 without listing it, and §6.3 still names the two filter notions outside its dependency lists; retained above as a format note.
- N02 — not repaired: README §2.2 still names `U.embedding`; the Lean target remains `exists_embedding`; retained above as a format note.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 completeness, cited by the added status text | Nonprincipal ultrafilter on ℕ; tails Aₙ = {m : n ≤ m} | Every finite intersection is a tail in U; ⋂ₙ Aₙ = ∅ ∉ U; hence completeness = ℵ₀ = #ℕ. | κ-complete exactly for κ ≤ ℵ₀ | none |
| §1.1 nonprincipality restriction | U = pure 0 on Fin 2 | Every intersection of members contains 0; {0} ∈ U has cardinal 1 < ℵ₀; no failure cardinal exists. | Nonprincipality is necessary | none |

The rows for untouched statements stand as in the previous review, of `e36dd50`.

- Change accounting: README and Suggested.lean are byte-identical to `e36dd50`; the 14-line PROGRESS.md and 37-line STATUS.md additions are identical to the merge base `a13636c`.
- Outside-folder check: every path in the merge-base diff belongs to a folder explicitly included in this pull request or its named fingerprint record; no unauthorized path remains.
- Source sample: 0 changed source locators or theorem statements; the previous sample stands. Pinned declarations opened: `CardinalInterFilter`, `Filter.cardinalInterFilter_aleph0`, `Filter.cardinalInterFilter_aleph_one_iff`, `Filter.cardinalGenerate` in `Mathlib/Order/Filter/CardinalInter.lean`, lines 47, 59, 77, 312.
- Dependency check: `depcheck: 143 roadmaps, 709 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`.
- All worker checks passed, including the targeted build and supplier-gap check. Independent Lean elaboration passed with 36 `sorry` warnings only; all 58 declarations also passed a scratch `#check @name` run. The previously reviewed embedding signatures retain smallness and countable completeness; no signature changed.
- Fingerprints: 10 classified units, six editorial and four strengthened; the editorial comparisons preserve statements. No layer or section id is removed or retitled; `metadata.toml` retains `core = true`.
- Pull-request text: the passages describing this folder still match the 125-line merge-base change, including the representation route, `exists_embedding`, the two restated consumers and four repeated definitions; no new omission or contradiction.
- Filed text: none found.

No changed specification section adds or changes a cross-roadmap citation, so there are no new supplier-citation rows.

Overlap check: read ZeroSharpAndTheCoveringLemma, WeaklyCompactCardinals, ConstructibleUniverse, FineStructureOfL, TransitiveModelsAndAbsoluteness, HanfNumbers and Forcing. MeasurableCardinalsAndUltrapowers owns measures, Mahlo/Ramsey cardinals and ordinary ultrapowers; the first three consume these. FineStructureOfL owns fine ultrapowers; TransitiveModelsAndAbsoluteness owns transitive classes, inner models and collapse; HanfNumbers owns partition calculus; Forcing owns forcing semantics. No changed ownership or competing construction was introduced.

Source independence: changed passages only; 0 source passages compared because no source-derived specification passage changed. The inherited generated reports add no roadmap targets. Largest share remains Kanamori–Magidor, 20 of about 54 locators, as recorded previously; its text remains unavailable. Arrangement was not compared again: no layer was added, removed or reordered.

Research link: Layer 4 is Kunen's (1970) theory of iterated ultrapowers by ultrafilters over a model, the base of `L[U]` and of the inner-model theory the open ZeroSharpAndTheCoveringLemma roadmap consumes; Layer 5 is Kunen's (1971) bound on elementary embeddings. Rests on the README and its references.

Scope: mainstream mathematics — the headlines are in Kanamori–Magidor (Springer LNM 669, 1978), Kunen (Ann. Math. Logic 1, 1970), Kunen (J. Symbolic Logic 36, 1971), Jech (Springer, 2003) and Kanamori (Springer, 2009). The article venues were verified by DOI resolution. The change adds one statement, a repair (§4.2); the PR author is not among the sources' authors.

## Filed text

Filed text: none found.

## Not verifiable

- Kanamori–Magidor, Kunen 1970, Kunen 1971, Jech, Kanamori and Schindler: the previous review's legal-access limitation remains; this update introduces no locator requiring a fresh source check.

## Source issues

- none

## For the human reviewers

- Not tested: Kanamori–Magidor, the source with the largest share of the locators (20 of about 54), could not be read legally; wording and the locators of the changed passages were not checked against it.

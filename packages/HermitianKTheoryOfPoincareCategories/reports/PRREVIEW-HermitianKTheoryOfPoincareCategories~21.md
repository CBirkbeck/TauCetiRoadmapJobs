# Review of HermitianKTheoryOfPoincareCategories (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of an unchanged folder. The title and description agree with its three citation refinements against the merge base. One previous small correction on untouched main text and one format note remain, neither blocking; no question requires a human decision beyond final approval.

## C01 — Untouched text: `TauCetiRoadmap/HermitianKTheoryOfPoincareCategories/README.md`, §8.3 lists two supplier sections after a singular sign

At line 1261, “GeometryOfNumbersAndQuadraticArithmetic §6.10b, 6.10.6” leaves the second id liable to be read as local if this roadmap later acquires that number. Write “GeometryOfNumbersAndQuadraticArithmetic §§6.10b and 6.10.6”. This line is unchanged from the merge base; its correction belongs in a separate pull request.

## N01 — The supplier’s proposed names look like existing declarations

At `TauCetiRoadmap/HermitianKTheoryOfPoincareCategories/README.md` line 1340, `eilenbergMacLane`, `moduleSpectra_equiv_derived` and `ClassicalDerived.enhancedCategory` are in code font. EnhancedDerivedSheaves §§E5:spectra-comparison.1 and 0.1 present these as proposed names in italics; matching that notation would distinguish proposals from available declarations.

## Previous findings

- No R-numbered findings were present at `ff00df2`.
- C01 — not repaired: §8.3, line 1261, still uses the singular section sign. It remains the nonblocking untouched-text correction above.
- N01 — not repaired: line 1340 still uses code font for the supplier’s proposed names. It remains the format note above.

## Verified sound

| Statement | Instances tried | Spectral values | Algebraic values | Result; change |
|---|---|---|---|---|
| §5.1a’s spectrum-model supplier, EnhancedDerivedSheaves §E5:spectra-comparison.2: completion-tower comparison | E = H𝔽₂, p = 2, r ≥ 1 | 2ʳ = 0; cofibre π₀ = π₁ = 𝔽₂; transitions (id, 0); limit H𝔽₂; unit id | Koszul differential 0; H⁰ = H⁻¹ = 𝔽₂; transitions (id, 0); derived limit 𝔽₂[0]; unit id | agrees; no change |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1a | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, PR head | yes: concrete spectra, towers and completion | README lines 1947–1975 |
| Supplier contract, line 1340 | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes, PR head | yes: commutative-ring module equivalence and unit | README lines 1931–1945 |
| Supplier contract, line 1342 | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes, PR head | yes: symmetric monoidal concrete-to-abstract comparison | README lines 1947–1961 |

- Incremental diff: 0 lines since `ff00df2`; base diff: three citation refinements, no changed headings, targets, sources or Lean declarations; `core = true` remains present.
- PR text: “In the other changed READMEs only citations change” and the sentence naming this roadmap’s retention of main’s sections agree with the diff; the stated 91 README and 15 Lean-file counts agree with Git. No supplier is added or dropped here.
- Sources: 0 new or changed locators; no seeded target changed, so their source checks were not repeated. Library search confirms the two comparison/enhancement names remain proposals; no Lean target needs a signature or one-tactic probe.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; none set aside. Independent elaboration of `Suggested.lean`: exit 0, no warnings, 0 declarations.
- Dependency rerun: `depcheck: 167 roadmaps, 1134 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section rerun: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Outside-folder diff: no path beyond the authorized folders and fingerprint record. The three changed supplier citations resolve at this PR’s head; no cited id is reported dropped by another open PR.
- PR #6810’s copy of this README equals main verbatim; it introduces no competing change to the three citation lines. No new object is owned by this revision.
- Filed text: none found.

Overlap check: reread the scopes of GeometryOfNumbersAndQuadraticArithmetic, GeometryOfNumbersAndQuadraticArithmeticPartII and KTheoryFiniteLocalFields; no ownership changes since `ff00df2`. GeometryOfNumbersAndQuadraticArithmetic owns the Poincaré foundations and GW/L spectra; this roadmap owns their surgery and flavour comparisons. EnhancedDerivedSheaves owns the module and spectrum-model comparisons consumed by the three refined citations.

Source independence: changed passages only; 0 passages compared with sources because the incremental diff is empty. The previous report records paper-iii as largest share, 91 named references. No layer was added, removed or reordered, so the arrangement comparison was not repeated.

Research link: Layers 4, 7 and 8 state the main theorems of Calmès, Dotto, Harpaz, Hebestreit, Land, Moi, Nardin, Nikolaus and Steimle, *Hermitian K-theory for stable ∞-categories III* (2026): Ranicki's short-complex comparison, the classical GW fibre sequence, the genuine-to-symmetric ranges. §5.1a's Segal–Lin input is cited from Nikolaus–Scholze. Rests on the README summary and references.

Scope: mainstream mathematics — hermitian K-theory (math.KT). Headlines are the theorems of Calmès et al., Hermitian K-theory for stable ∞-categories III, Ann. of Math. (2) 204(1) (2026), 119–220, verified in Crossref by its DOI; Ranicki, Proc. London Math. Soc. 40 (1980), as the README gives it. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the head conflicts with its merge target, so no merged fingerprint report could be made; the record’s kinds were not assessed.

## Source issues

- none

## For the human reviewers

- none

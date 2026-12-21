# Review of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII (pull request #7648 at 7024a11)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails for headline 15.1, the estimate 0.32·L³ ≤ log₂ H(N) ≤ 2·(L + 3)³ of Tau Ceti's explicit Hermite count: the README gives it no source, its constants are the roadmap's own, and I found no refereed statement of it. Maintainers' decision 1 ("Roadmaps whose headline targets…") does not cover it: the Alpöge–Anonymous–Claude release carries the Malle bound of 17.2, not a count H(N) or its size. The headline count of 15.2 rests on 15.1.

Field: number theory. Sources of the headlines, venues as verified:

- 14.1: Serre, Publ. Math. IHÉS 54 (1981), §1.3 (venue read on the scan's cover); the floored wild term is, by the README's own words, the roadmap's.
- 16.2, 17.3: Malle's invariants from Klüners, C. R. Math. 340 (2005), 411–414 (the DOI's Crossref record); the equivalence 17.3 itself has no source.
- 17.2: the release named by decision 1 (its project 11, MalleUpperWith); LSABC26 is an unrefereed rewriting of it.
- 18.3: the classical count, through ArithmeticStatisticsPartV §3.3.
- 15.1, 15.2: no source. EffectiveBounds, named as the home of 15.1, cites Neukirch, Cohen and Narkiewicz for the count, not for its size; a search of the release for a Hermite count of fields found none.

Authors and owners cited: Sernau, Alpöge and coauthors, Sutherland, Serre, Klüners; none is the pull request's author. Line of research: Malle's conjecture and Serre's discriminant bounds; 15.1 serves only 15.2 and 15.3. Lowest rung: Mathlib's Hermite theorem and Tau Ceti's `NumberField.hermiteCountBound`, both formalised.

## For the human reviewers

- Does a roadmap belong in the project whose headline 15.1 is a two-sided size estimate, with its own constants and no refereed source, of Tau Ceti's explicit Hermite count (README line 120; `Suggested.lean` line 257), with the count of 15.2 resting on it?

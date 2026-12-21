# Review of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII (pull request #7648 at 7024a11)
**Verdict:** scope check
Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails for the headline theorem 15.1, 0.32·L³ ≤ log₂ H(N) ≤ 2·(L + 3)³ for Tau Ceti's explicit Hermite count H(N). The README cites no source for it, and I know of no refereed text that states it. Maintainers' decision 1 does not cover it: the Alpöge–Anonymous–Claude release carries the Malle bound of 17.2 and the counted objects of 15.2, but not Tau Ceti's H(N) or its size. The other headline theorems are number theory with refereed or decision-1 sources.
Field: number theory. Sources of the headline theorems, with venues as verified:
- 14.1 sharpens Serre, Publ. Math. IHÉS 54 (1981), §1.3; the venue was read from the cover of the text, and the floor on the wild term is immediate.
- Malle's invariants (16.2, 17.3) are Klüners', C. R. Math. Acad. Sci. Paris 340 (2005) 411–414; the venue was verified through Crossref, DOI 10.1016/j.crma.2005.02.010.
- 18.3 is the classical count that ArithmeticStatisticsPartV §3.3 cites.
- 17.2, and the counted objects of 15.2, are carried by the release's project 11 (ClassGroupsAndFieldsProved: MalleUpperWith, UnramifiedOutsideWith). LSABC26, an unrefereed rewriting of the release, gives their forms.
- 15.1 has no source. The README places it with Layer 2 of the completed roadmap EffectiveBounds, whose references (Neukirch; Cohen) give Hermite–Minkowski and the explicit count but not its size. The release file I read has no Hermite count.

Authors and owners cited: Sernau (LSABC26), Alpöge and coauthors, Sutherland (edition), Serre and Klüners. None matches the pull request's author. Line of research: Malle's conjecture (Klüners 2005) and Serre's discriminant bounds; 15.1 serves 15.2 and 15.3. Lowest rung: Mathlib's Hermite theorem and Tau Ceti's `NumberField.hermiteCountBound`, both formalised.
## For the human reviewers
- Should 15.1 stand as a headline theorem? It is a two-sided estimate of Tau Ceti's explicit Hermite count, with constants of the roadmap's own and no refereed source (README line 120; `Suggested.lean` line 257).

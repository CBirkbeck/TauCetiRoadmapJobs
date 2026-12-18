# Review of SemisimpleAlgebras (pull request #7101 at 20dcf4c)
Folder: `TauCetiRoadmap/RepresentationTheory/SemisimpleAlgebras/`

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since the head the previous review read (`6b972dc`); the one commit since then touches only `TauCetiRoadmap/FusionCategoriesOverArbitraryFields/Suggested.lean`. Both findings of the previous review therefore stand and were verified again at this head: the theorem of §6.5 (period divides index, same prime divisors) is already a target of RealSurfacePeriodIndex §0.12 on main, which itself consumes Layer 6 of this roadmap, so the result has two owners; and §6.5 has no locator to a source that states the theorem and names no input that proves it. The two small corrections stand as well, none blocking, and nothing is left for a human to decide.

## R01 (P2) — The theorem of §6.5 is already a target of RealSurfacePeriodIndex §0.12, so the change gives it a second owner

An implementer finds the same theorem planned in two roadmaps on main, with two different routes, and the consumer is pointed at the one that has no route. RealSurfacePeriodIndex §0.12 ("Period and index of a Brauer class", README line 365) is stated for any field K and any α ∈ Br(K), on the same carriers (`TauCeti.Algebra.index`, the order in Tau Ceti's group structure on `BrauerGroup`); its statement and API list include "per(α) | ind(α)" and "per(α) and ind(α) have the same prime divisors" (lines 369, 386–387), with a proof route (corestriction from a splitting field of degree ind(α) for the divisibility, a Sylow subgroup of a Galois splitting field for the prime divisors) and its supplier sections. §6.5, lines 698–700, states the same two facts again. RealSurfacePeriodIndex §0.12 lists "SemisimpleAlgebras Layer 6" on its needs line (line 398), so §6.5 cannot cite it without a cycle through Layer 6.

The smallest change: withdraw §6.5, the two declarations `prime_dvd_orderOf_iff_prime_dvd_index` and `index_eq_two_pow_of_orderOf_dvd_two`, the consumer line for FusionCategoriesOverArbitraryFields (line 759) and the sentences at lines 8–9, 20, 729–730 and 820–821 that announce the section, and let FusionCategoriesOverArbitraryFields §4.1 cite RealSurfacePeriodIndex §0.12, stating the two-power consequence there (if every prime divisor of the index divides a period dividing 2, the index is a power of 2). If the author would rather have the general theorem owned here, the same pull request has to move it: RealSurfacePeriodIndex §0.12 then cites §6.5 for these two facts instead of stating them, and §6.5 needs a route of its own (R02).

## R02 (P2) — §6.5 gives no locator to a source that states the theorem, and its needs line names no input that proves it

This applies if §6.5 stays (it falls away with the first repair of R01). The source line, line 711, reads "Source: Brauer's prime-divisor theorem; [EG] Theorem 4.3(iii) uses precisely this consequence". That names a theorem without a place where it is stated, and cites an article for using it. In the article (arXiv:1102.0657v2), Theorem 4.3(iii) is the statement m = 4ⁿ; the prime-divisor statement itself is its Theorem 4.4, given there without proof and with a reference to Gille–Szamuely. The divisibility of the index by the period and the primary decomposition have no locator at all.

The needs line, line 710, lists §§4.1–4.3 and 6.1–6.3 and "primary decomposition of finite-dimensional central simple algebras". None of the cited sections kills a Brauer class by its index or relates the index over K to the index over an extension of degree prime to p: the pinned index API stops at `TauCeti.Algebra.index_dvd_deg`, `TauCeti.Algebra.exists_isSplittingField_finrank_eq_index` and `TauCeti.Algebra.IsSplittingField.index_dvd_finrank`, and the pinned Tau Ceti has no corestriction of Brauer classes. The primary decomposition is not an input either: it is the "equivalent" form the same section asks to prove, and the Dependencies paragraph (line 729) calls it "the stated primary decomposition target". So the section's only named prerequisite is itself.

The smallest change: cite the theorem where it is stated (the article's Theorem 4.4 for the prime divisors, and a locator in a text the author has read for the divisibility and for the decomposition), and name the inputs of the route on the needs line, each as a target here or a pinned declaration: a map or argument giving ind(α)·α = 0, the behaviour of the index under a finite extension, and a Galois splitting field (`TauCeti.Algebra.exists_finiteGalois_splittingField` is at the pin).

## C01 — The primary decomposition in §6.5 is a further theorem, not an equivalent form of the first sentence

Lines 700–703 introduce the decomposition of D into division algebras of prime-power degree with "Equivalently". The decomposition gives the equality of prime divisors, but it does not give that the period divides the index (it says nothing on the period of a factor of degree pᵐ beyond its being a power of p), and in the usual order of proof it is deduced from the first two facts. "Consequently" or "Moreover", with the decomposition stated as a target of its own, would say what is meant.

## C02 — `Suggested.lean` states one of the three facts of §6.5

§6.5 asks for three things: the period divides the index, the two have the same prime divisors, and the primary decomposition. The file states the second (`prime_dvd_orderOf_iff_prime_dvd_index`) and its corollary for period dividing 2. The first is statable on the same carriers in one line, `orderOf (TauCeti.BrauerGroup.mk A) ∣ TauCeti.Algebra.index K A`. If §6.5 stays, add it, or say in the module docstring that only the prime-divisor form is stated.

## Previous findings

- R01 — not repaired: the folder is unchanged; §6.5 (line 696) still states "the period divides the index and that they have exactly the same prime divisors", as RealSurfacePeriodIndex §0.12 on main does. Raised again as R01.
- R02 — not repaired: line 711 still reads "Source: Brauer's prime-divisor theorem; [EG] Theorem 4.3(iii) uses precisely this consequence", and line 710 still names only the primary decomposition. Raised again as R02.
- C01 — not repaired: line 700 still has "Equivalently, for every prime p, …". Carried as C01.
- C02 — not repaired: `Suggested.lean` still states the prime-divisor form and its corollary only. Carried as C02.

## Verified sound

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| 1 | §6.5 / `prime_dvd_orderOf_iff_prime_dvd_index` | A = K; ℍ/ℝ; M₂(ℍ)/ℝ; biquaternion division algebra; cyclic of degree 6 over ℚ | (per, ind) = (1,1); (2,2); (2,2), degree 4; (2,4); (6,6): prime sets ∅, {2}, {2}, {2}, {2,3} on both sides | true; `orderOf` ≠ 0 as Br(K) is torsion | R01, R02 |
| 2 | §6.5, "period divides the index" | same | 1∣1, 2∣2, 2∣2, 2∣4, 6∣6 | true; not in the Lean file | C02 |
| 3 | `index_eq_two_pow_of_orderOf_dvd_two` | A = K; ℍ; biquaternion | index 1 = 2⁰; 2 = 2¹; 4 = 2² | true | R01 |
| 4 | §6.5, "Equivalently … primary decomposition" | D of degree pᵐ | decomposition gives per a power of p, per ≠ 1; does not give per ∣ pᵐ | not an equivalence as written | C01 |
| 5 | Duplication: RealSurfacePeriodIndex §0.12 on main | its statement, route step 4 and API bullets | "per(α) | ind(α)", "same prime divisors", any field, `TauCeti.Algebra.index`; needs line cites SemisimpleAlgebras Layer 6 | same object, two owners | R01 |

The rows of the previous review for untouched statements (the index convention against `TauCeti.Algebra.index`, the three Checks of §6.5, the remark on local and global fields) stand as in the previous review, of `6b972dc`.

- Change since `6b972dc`: 0 lines in this folder; one line outside it (`open scoped BigOperators Classical` in `TauCetiRoadmap/FusionCategoriesOverArbitraryFields/Suggested.lean`), which belongs to that roadmap's own review and bears on no statement here. No change outside the two folders of the pull request.
- Source locators checked against the text: 2 (etingof-gelaki-descent line 560, Theorem 4.3 for perfect K of characteristic ≠ 2, with (iii) m = 4ⁿ at line 570; lines 591–593, Theorem 4.4, "see [GS]", no proof). The seeded sample falls in the changed text of the pull request only at §6.5.
- Library declarations opened at the pin: 3 again (`TauCeti.Algebra.index_dvd_deg` and `exists_isSplittingField_finrank_eq_index` in `Algebra/CentralSimple/Index.lean`; `exists_finiteGalois_splittingField` in `Algebra/CentralSimple/FiniteGalois.lean`); a search of `Algebra/BrauerGroup` and `Algebra/CentralSimple` finds no corestriction and no statement relating `orderOf` of a class to the index.
- Cross-roadmap citations: §6.5 cites no other roadmap on its needs line, so the table of supplier citations has no row. RealSurfacePeriodIndex §0.12 read on main (identical in this branch); FusionCategoriesOverArbitraryFields §4.1 at this head cites §6.5.
- Record: no layer, section or item of the README at the merge base is removed or retitled; one heading and two declarations added.
- Automatic checks: all passed. Dependency check output: `depcheck: 45 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Elaboration of `Suggested.lean`: three warnings, each `declaration uses sorry` (lines 45, 55, 60); elaborated types as in the file.
- Pull request text: title and description read against this head; the description states that the folder is extended with §6.5 and its signatures; no sentence about this folder is contradicted.
- Overlap check: read RealSurfacePeriodIndex, CommutativityTheoremsForRings, CommutingMatricesAndSchursBound, ModularCharactersAndBlocks; the period, the index, their divisibility and common prime divisors over an arbitrary field are owned by RealSurfacePeriodIndex §0.12 (R01); nothing shared with the other three.
- Source independence: changed passages only: no passage changed since `6b972dc`; the previous comparison stands (6 passages compared with 1 source, etingof-gelaki-descent lines 570 and 590–593, at most 4 consecutive words shared, forced terms); largest share stacks-brauer, unchanged; contents not compared (no layer added, removed or reordered).
- Research link: §6.5 is Brauer's theorem as Etingof–Gelaki (2012) use it, Theorem 4.4, to show that the rank-two ring R_m is categorifiable only for m = 4ⁿ; it also underlies the period-index results of Benoist (2019) planned in RealSurfacePeriodIndex. Rests on the article read and the README on main.
- Scope: mainstream mathematics — the added statement is Brauer's theorem, stated in Etingof–Gelaki, Theorem 4.4 (arXiv:1102.0657v2, read), which cites Gille–Szamuely, Cambridge University Press 2006, as its bibliography gives it; the author of the pull request is not an author of either. The journal data of the article were not checked at the publisher.

## Not verifiable

- The journal reference the README gives for Etingof–Gelaki (International Mathematics Research Notices 2012, no. 9, 2063–2088): only the arXiv version was read.
- Gille–Szamuely's statement and proof of the theorem and of the primary decomposition: the book was not read, so no locator into it is proposed.

## Source issues

- none

## For the human reviewers

- none

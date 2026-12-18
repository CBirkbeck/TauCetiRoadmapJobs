# Review of SemisimpleAlgebras (pull request #7101 at 6b972dc)
Folder: `TauCetiRoadmap/RepresentationTheory/SemisimpleAlgebras/`

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 67 changed lines since `81c55ec`. The change is the new §6.5 (period and index of a Brauer class have the same prime divisors), its two Lean declarations, and the sentences that announce it; each was checked against the pinned libraries, the cited article and the roadmaps on main. Changes are needed: the theorem of §6.5 is already a target of RealSurfacePeriodIndex §0.12 on main, which itself consumes Layer 6 of this roadmap, so the result gets a second owner; and §6.5 as written has no locator to a source that states the theorem and names no input from which it can be proved. There are two small corrections, none blocking, and nothing is left for a human to decide.

## R01 (P2) — The theorem of §6.5 is already a target of RealSurfacePeriodIndex §0.12, so the change gives it a second owner

An implementer now finds the same theorem planned in two roadmaps on main, with two different routes, and the consumer is pointed at the one that has no route. RealSurfacePeriodIndex §0.12 ("Period and index of a Brauer class", README line 365) is stated for any field K and any α ∈ Br(K), on the same carriers (`TauCeti.Algebra.index`, the order in Tau Ceti's group structure on `BrauerGroup`), and its statement and API list include "per(α) | ind(α)" and "per(α) and ind(α) have the same prime divisors" (lines 369, 386–387), with a proof route (corestriction from a splitting field of degree ind(α) for the divisibility, a Sylow subgroup of a Galois splitting field for the prime divisors) and its supplier sections. §6.5, lines 698–700, states the same two facts again. RealSurfacePeriodIndex §0.12 lists "SemisimpleAlgebras Layer 6" on its needs line (line 398), so §6.5 cannot cite it without a cycle through Layer 6.

The smallest change: withdraw §6.5, the two declarations `prime_dvd_orderOf_iff_prime_dvd_index` and `index_eq_two_pow_of_orderOf_dvd_two`, the consumer line for FusionCategoriesOverArbitraryFields (line 759) and the sentences at lines 4–9, 18–20, 728–730 and 819–821 that announce the section, and let FusionCategoriesOverArbitraryFields §4.1 cite RealSurfacePeriodIndex §0.12, stating the two-power consequence there (if every prime divisor of the index divides a period dividing 2, the index is a power of 2). If the author would rather have the general theorem owned here, the same pull request has to move it: RealSurfacePeriodIndex §0.12 then cites §6.5 for these two facts instead of stating them, and §6.5 needs a route of its own (R02).

## R02 (P2) — §6.5 gives no locator to a source that states the theorem, and its needs line names no input that proves it

This applies if §6.5 stays (it falls away with the first repair of R01). The source line, line 711, reads "Source: Brauer's prime-divisor theorem; [EG] Theorem 4.3(iii) uses precisely this consequence". That names a theorem without a place where it is stated, and cites an article for using it. In the article (arXiv:1102.0657v2), Theorem 4.3(iii) is the statement m = 4ⁿ; the prime-divisor statement itself is its Theorem 4.4, given there without proof and with a reference to Gille–Szamuely. The divisibility of the index by the period and the primary decomposition have no locator at all.

The needs line, line 710, lists §§4.1–4.3 and 6.1–6.3 and "primary decomposition of finite-dimensional central simple algebras". None of the cited sections kills a Brauer class by its index or relates the index over K to the index over an extension of degree prime to p: the pinned index API stops at `TauCeti.Algebra.index_dvd_deg`, `TauCeti.Algebra.exists_isSplittingField_finrank_eq_index` and `TauCeti.Algebra.IsSplittingField.index_dvd_finrank`, and the pinned Tau Ceti has no corestriction of Brauer classes. The primary decomposition is not an input either: it is the "equivalent" form the same section asks to prove, and the Dependencies paragraph (line 729) calls it "the stated primary decomposition target". So the section's only named prerequisite is itself.

The smallest change: cite the theorem where it is stated (the article's Theorem 4.4 for the prime divisors, and a locator in a text the author has read for the divisibility and for the decomposition), and name the inputs of the route on the needs line, each as a target here or a pinned declaration: a map or argument giving ind(α)·α = 0, the behaviour of the index under a finite extension, and a Galois splitting field (`TauCeti.Algebra.exists_finiteGalois_splittingField` is at the pin).

## C01 — The primary decomposition in §6.5 is a further theorem, not an equivalent form of the first sentence

Lines 700–703 introduce the decomposition of D into division algebras of prime-power degree with "Equivalently". The decomposition does give the equality of prime divisors, but it does not give that the period divides the index (it says nothing on the period of a factor of degree pᵐ beyond its being a power of p), and in the usual order of proof it is deduced from the first two facts. "Consequently" or "Moreover", with the decomposition stated as a target of its own, would say what is meant.

## C02 — `Suggested.lean` states one of the three facts of §6.5

§6.5 asks for three things: the period divides the index, the two have the same prime divisors, and the primary decomposition. The file states the second (`prime_dvd_orderOf_iff_prime_dvd_index`) and its corollary for period dividing 2. The first is statable on the same carriers in one line, `orderOf (TauCeti.BrauerGroup.mk A) ∣ TauCeti.Algebra.index K A`, and the docstring's "Brauer's prime-divisor theorem" would then cover what the README proves. If §6.5 stays, add it, or say in the module docstring that only the prime-divisor form is stated.

## Verified sound

Previous review: the report supplied as the previous one is of another revision of this folder (pull request #989 at `7a39a1d`) and is an acceptance with no finding, so there is nothing to check as repaired. Its remarks on untouched text (the letter K for k at one clause; names another roadmap cites; the "through this module" sentence) lie in text this change does not touch and are not raised again.

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| 1 | §6.5 / `prime_dvd_orderOf_iff_prime_dvd_index` | A = K; ℍ/ℝ; M₂(ℍ)/ℝ; biquaternion division algebra; cyclic of degree 6 over ℚ with invariants of order 6 | (per, ind) = (1,1); (2,2); (2,2), degree 4; (2,4); (6,6): prime sets ∅, {2}, {2}, {2}, {2,3} on both sides | true; `orderOf` ≠ 0 since Br(K) is torsion, so no junk value | R01, R02 |
| 2 | §6.5, "period divides the index" | same | 1∣1, 2∣2, 2∣2, 2∣4, 6∣6 | true; not in the Lean file | C02 |
| 3 | `index_eq_two_pow_of_orderOf_dvd_two` | A = K (order 1); ℍ; biquaternion | index 1 = 2⁰; 2 = 2¹; 4 = 2² | true; degree 2ᵐ gives dimension 4ᵐ as the README says | R01 |
| 4 | §6.5, index defined as `TauCeti.Algebra.deg K D` for division D against `TauCeti.Algebra.index K A` in Lean | D = ℍ; A = M₂(ℍ) | deg ℍ = 2 = index; index M₂(ℍ) = 2, deg 4; `TauCeti.Algebra.index_eq_deg_of_divisionRing` at the pin | README and Lean agree on division algebras; Lean is the general form | none |
| 5 | §6.5, "Equivalently … primary decomposition" | D of degree pᵐ | decomposition gives per a power of p and per ≠ 1; does not give per ∣ pᵐ | not an equivalence as written | C01 |
| 6 | §6.5 Checks | ℍ/ℝ; (−1,−1)⊗(x,y) over ℝ(x,y); Mₙ(K) | (2,2); (2,4), supports {2}, {2}; class trivial, index 1, degree n | all three true and each tests the statement | none |
| 7 | §6.5, "holds for local and global fields but fails in general" | ℚ_p, number fields; row 6's biquaternion algebra | per = ind; 2 ≠ 4 | true | none |
| 8 | Duplication: RealSurfacePeriodIndex §0.12 | its statement and API bullets | "per(α) | ind(α)", "same prime divisors", any field, `TauCeti.Algebra.index`; needs line cites SemisimpleAlgebras Layer 6 | same object, two owners | R01 |

- Source locators checked against the text: 1 (etingof-gelaki-descent lines 560–593: Theorem 4.3 for perfect K of characteristic ≠ 2, (iii) m = 4ⁿ at line 570; Theorem 4.4 at lines 591–593, "see [GS]", no proof). The seeded sample falls in the change only at §6.5.
- Library declarations opened at the pin: 9 (`TauCeti.Algebra.index`, `index_eq_deg_of_divisionRing`, `index_dvd_deg`, `exists_isSplittingField_finrank_eq_index`, `IsSplittingField.index_dvd_finrank` in `Algebra/CentralSimple/Index.lean`; `BrauerGroup.index`, `BrauerGroup.index_mk` in `Algebra/BrauerGroup/Index.lean`; `TauCeti.BrauerGroup.orderOf_mk_dvd_two` in `Algebra/BrauerGroup/Group.lean`; `exists_finiteGalois_splittingField` in `Algebra/CentralSimple/FiniteGalois.lean`). No pinned declaration states period ∣ index or the prime-divisor theorem; no corestriction of Brauer classes in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations: §6.5 cites no other roadmap on its needs line, so the table of supplier citations has no row. The new consumer line resolves: FusionCategoriesOverArbitraryFields §4.1 at this head cites §6.5.
- Record: no layer, section or item of the README at the merge base is removed or retitled; one heading and two declarations added.
- Automatic checks: all passed. Dependency check output: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Elaboration of `Suggested.lean`: three warnings, each `declaration uses sorry` (lines 45, 55, 60); elaborated types match the file. One-tactic probe decided by reading: neither new theorem follows from a pinned lemma, since the pin has no relation between `orderOf (mk A)` and the index.
- Pull request text: title and description read against the head; the description states that the folder is extended with §6.5 and its signatures; no sentence about this folder is contradicted.
- Downstream use: "a division algebra with Brauer class of order dividing 2 has dimension 4ᵐ" (FusionCategoriesOverArbitraryFields §4.1), 3 clauses: order of the class → `orderOf (TauCeti.BrauerGroup.mk A)`; index → `TauCeti.Algebra.index`; same prime divisors → RealSurfacePeriodIndex §0.12 on main (and, again, §6.5 here: R01).
- Overlap check: read RealSurfacePeriodIndex, BorelRegulators, CommutativityTheoremsForRings, ModularCharactersAndBlocks; the period, the index, their divisibility and common prime divisors over an arbitrary field are owned by RealSurfacePeriodIndex §0.12 (R01); BorelRegulators §3.1 owns period equals index over global fields only; nothing shared with the other two.
- Source independence: changed passages only: 6 passages compared with 1 source (etingof-gelaki-descent lines 590–593 and 570), at most 4 consecutive words shared (forced terms); largest share stacks-brauer, unchanged by this diff; contents not compared (no layer added, removed or reordered).
- Research link: §6.5 is Brauer's theorem as Etingof–Gelaki (2012) use it, Theorem 4.4, to show that the rank-two ring R_m is categorifiable only for m = 4ⁿ; it also underlies the period-index results of Benoist (2019) planned in RealSurfacePeriodIndex. Rests on the article read and the README on main.
- Scope: mainstream mathematics — the added statement is Brauer's theorem, stated in Etingof–Gelaki, Theorem 4.4 (arXiv:1102.0657v2, read), which cites Gille–Szamuely, Cambridge University Press 2006, as its bibliography gives it; the author of the pull request is not an author of either. The journal data of the article were not checked at the publisher.

## Not verifiable

- The journal reference the README gives for Etingof–Gelaki (International Mathematics Research Notices 2012, no. 9, 2063–2088): only the arXiv version was read.
- Gille–Szamuely's statement and proof of the theorem and of the primary decomposition: the book was not read, so no locator into it is proposed.

## Source issues

- none

## For the human reviewers

- none

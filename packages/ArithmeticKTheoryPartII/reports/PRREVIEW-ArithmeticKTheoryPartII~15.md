# Review of ArithmeticKTheoryPartII (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a7e3662` (0 lines), so this round read the pull request's title and description against this head and against the folder's change from the base. Every sentence of the description about this roadmap agrees with the head, and no change of the folder is left unstated. No finding remains and the two deferred findings stand as recorded. There is one format note, carried over and not blocking; nothing is left for a human to decide.

## N01 — SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request (§SR.5.4, inertial types and their K-types) and #4856 (§SR.5.4, unitary principal series of GL_k) each add a unit numbered §SR.5.4 to SmoothRepresentationsOfLocalGroups: the second to merge renumbers its addition and its citations. This roadmap does not cite that section.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- N01 — not repaired: this pull request and #4856 still each add a unit §SR.5.4 to SmoothRepresentationsOfLocalGroups; written again as N01.
- R01 of the earlier report (§8.7 also stated by #5314) — not repaired: deferred (D01).
- C01 of the earlier report (seven general sections) — not repaired: deferred (D02).

## Verified sound

The diff changes no statement; the rows are for statements the description's paragraph on this roadmap cites.

| Statement | Instances | This roadmap's side | Other side (computed) | Result |
|---|---|---|---|---|
| §7.10, the example the description says shows the hypothesis on ℓ is needed | p=3, k=1, ℓ=19 | target ℤ₃/(19²−1)=ℤ/9, larger than π^s_3⊗ℤ₃=ℤ/3 | 19²−1=360=2³·3²·5, 3-part 9; π^s_3=ℤ/24, 3-part 3; 19≡1 mod 9, so 19 does not generate ℤ₃× | example true; hypothesis excluded as claimed |
| §8.8, the example the description says shows the bound is needed | A=ℤ/p^k, n=1, degrees 2j−1 (j<p), 2p−2, 2p−1 | algebra has ℤ/p^(k+1) in degree 2p−1; K(ℤ/p^k,1) has ℤ/p^k | ∂(y^j)=j·p^k·x·y^(j−1): j a unit for j<p gives ℤ/p^k; degree 2p−2 gives 0 on both sides; j=p gives ℤ/p^(k+1) | iso through degree 2p−2, fails at 2p−1: bound sharp |
| §8.7 against the contract at the merge base ("drops the contract's finiteness hypothesis") | base contract; head §8.7 | head: "spaces, with no finiteness condition on their homology" | base: "spaces X,Y with finitely generated integral homology" | description's sentence exact |
| §0.6 against ArithmeticKTheory §6.11 ("a field that can be smaller than K_q") | q=9, twist i+1 with i=6 | §0.6: full cover K_9/ℚ, every twist t | μ_9^(⊗6) is fixed by an index-6 subgroup of (ℤ/9)×: ℚ(μ_9^(⊗6)) = ℚ, of degree 1 < 6 | description's parenthesis true |

The rows for all other statements stand as in the previous review, of `a7e3662`: the folder's two files are byte for byte the same.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) | — | — | — | the supplier sections the description names for this roadmap were resolved again: see the counts |

- The change since `a7e3662`: none in `TauCetiRoadmap/ArithmeticKTheoryPartII/` (0 insertions, 0 deletions). Outside it, the branch merged `main` and repaired AnticyclotomicLocalUnits; neither touches a section this roadmap cites.
- The description against this head, counts recomputed: 12 gap tokens at the merge base (`72435ad`), 0 at the head, 0 "must provide" lines; ten are the added sections §§0.6, 0.7, 4.6, 4.7, 5.5, 7.8, 7.9, 7.10, 8.7, 8.8 (the ten added unit headings), one is the citation of SchemeKTheoryOperations §6.14 in §0.4, one of IntegralIwasawaTheory §12.7 (a unit this pull request adds; cited in §§3.5, 8.6). The ten were declared on nine roadmaps (ArithmeticGaloisDuality twice), as stated. 45 = 25 + 2 + 1 + 17, and 17 = 3 + 1 + 2 + 1 + 10. The table of new units sums to 35 units in 16 roadmaps. 24 README files and eight Lean files in the diff against `main`, as stated.
- The three new supplier headings (CohomologyOfGroups, SelmerIwasawaCohomology, InverseGaloisAndArithmeticFundamentalGroups) are each named as a new supplier. The three Lean declarations removed (`conjugateFractionalIdeal`, `IsSkewCMLine`, `exists_cm_lines_with_ideal_product`) are each named with the reason and the library theorem. 97 line-number locators into source extractions at the merge base, 0 at the head, as the description's last sentence on this roadmap says. No heading or layer is removed or retitled.
- Cross-roadmap citations resolved at this head: CohomologyOfGroups §6.3, SelmerIwasawaCohomology §3.15, ArithmeticGaloisDuality §R02.4.4, InverseGaloisAndArithmeticFundamentalGroups §IG.0.3, ArithmeticKTheory §6.11, AlgebraicTopology §5.1, SchemeKTheoryOperations §6.14, IntegralIwasawaTheory §12.7: each heading exists; the citation search finds none unresolved.
- Source locators: none added or changed; the seeded sample falls in no changed passage. Library declarations: none newly cited.
- Automatic checks: all passed. Dependency check: `depcheck: 25 roadmaps, 121 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticKTheoryPartII/Suggested.lean` gives three `sorry` warnings (lines 62, 97, 120) and nothing else; 4 declarations (three theorems and `pHilbertClassField`, which has a real body), no binder lost.
- Overlaps: #5417 changes this folder and merges cleanly with this head; no id cited here is dropped by an open pull request, and none this pull request drops is cited elsewhere. #5314 still states the theorem of §8.7 as AlgebraicTopology §5.9, as the description says (D01).

Overlap check: read ArithmeticKTheory, KTheoryFiniteLocalFields, StableHomotopyKTheory (on main; the third list is empty); nothing shared with them. The Bockstein–Künneth theorem of §8.7 is shared with AlgebraicTopology §5.9 of #5314 (D01, on the record).

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources this round; largest share FGV, 99 of 105 locators, as before; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headline theorems are the main results of Feng–Galatius–Venkatesh, The Galois action on symplectic K-theory (2022), Theorems 7.8, 7.10 and 8.1, resting on Borel (1974), Mirzaii–van der Kallen (2002) and the Mazur–Wiles Bernoulli criterion cited from IntegralIwasawaTheory §12.7; from the README Summary and FGV §1.1.

## Not verifiable

- charney1987, Corollary 4.5 (§8.4): recorded as uncertified; untouched by this change.
- Quillen's letter to Milnor (1976), on which FGV §7.7 rests for the surjectivity of §7.10: not among the recorded sources and not read; untouched by this change.
- The part of the pull request's description after the cut of the quoted text (inside the paragraph following the table of declarations that are not closed): outside this check.
- The description's sentences about the other folders of the pull request were not checked here beyond the totals above: each folder has a review of its own.

## Source issues

- **Error** in FGV at Theorem 6.6(i), equation (6.3), p. 36: the source says the image of the translating line X under its arithmetic Artin map (2.11) is the class of the sum over Φ of w_(στ)⁻¹σw_τ; it should be the inverse class, since for ℚ(√−23), identity type and σ restricting to Frobenius at 𝔭 over 2, the conjugate of ℂ/O is ℂ/𝔭⁻¹; affects a stated result.
- **Error** in FGV at §7.3, the formula after (7.19), p. 42: the source says the cocycle α(σ,x) is the class of σ⊗x; it should be minus that class once (6.3) carries its inverse, by the source's own relation (7.17); affects the proof.
- **Gap** in FGV at Theorem 8.1 and its proof, p. 48: the source allows p = max n_j and says p ≥ n_i makes ch_(n_i) p-integral; it should require p > max n_j, since ch_p of a line bundle is c₁^p/p!; affects a stated result.

## For the human reviewers

- none

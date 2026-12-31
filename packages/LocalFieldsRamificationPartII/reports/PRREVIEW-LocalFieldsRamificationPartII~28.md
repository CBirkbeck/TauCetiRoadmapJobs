# Review of LocalFieldsRamificationPartII (pull request #9170 at c21305b)
**Verdict:** accepted

**Summary.** Accepted: the revised citations correctly identify the existing weighted Gauss extension and its uniqueness, and the value-group target is unchanged. The pull request's description accurately records this folder's changes. One small correction carries forward two supplier gaps in untouched text; there are no blocking findings or format notes, and no new question for human reviewers.

## C01 — Untouched text: README §2.1 and the SchemeAndStackFoundations contract retain two inherited supplier gaps

The contracts still leave the two descent inputs unassigned to supplier sections. In `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, lines 593, 2005 and 2009 retain `gap:source-side-fpqc-descent` and `gap:source-side-etale-descent`, already present on the merge base. A separate pull request should state the two results in SchemeAndStackFoundations Layer 1 and cite them, or state them here. This pull request leaves that text alone.

## Deferred findings

- D02 — stands

## Previous findings

The previous report contained no findings (R). Its two small corrections are accounted for below.

- C01 — repaired: §5.7(e), its Needs line, the Tau Ceti contract and the Lean docstring now cite `Valuation.gaussRatFunc` and `Valuation.eq_gaussRatFunc_iff`; the contract no longer says the extension is absent.
- C02 — not repaired: the two SchemeAndStackFoundations descent gaps remain in unchanged §2.1 and its supplier contract; carried here as C01 for a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.7(e) and Lean docstring: unique extension from polynomials | Trivial valuation on 𝔽₂; r = 1/2 and r = 1; g = (1 + X)/X | r = 1/2: every extension gives g value 1/(1/2) = 2; r = 1: every extension gives 1/1 = 1 | Polynomial restrictions determine quotient values; agrees with the cited uniqueness theorem | Citation repaired |
| Tau Ceti contract: values on polynomials, constants and X | Trivial valuation on 𝔽₃; r = 2; f = 1 + X², a = 2, X, 0 | f: max(1,4) = 4; a: 1 = u(2); X: 2 = r; zero: 0 = 0 | All four agree with the pinned declarations | Citation repaired |
| §5.7(e), `valueGroup_eq_sup_zpowers_of_gauss` | Trivial u, r = 1/2; 3-adic u, r = 3^(−1/2); arbitrary u, r = 1 | 2^ℤ = ⟨1,1/2⟩; 3^(ℤ/2) = ⟨3^ℤ,3^(−1/2)⟩; Γ_u = Γ_u ∨ {1} | Both subgroup inclusions hold; constants and X supply the generators | Statement unchanged |

The rows for untouched statements stand as in the previous review, of `0d7bd27`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | ClassicalAdicEtaleCohomology §5.3 | yes, on main, README line 3091 | yes: arbitrary-value-group Gauss extension, multiplicativity, unchanged value group and residue field κ(T) | Only the weight-one comparison is consumed |

- Sources: 2 locators reopened, kkv16 definition (8), preprint p. 6, and Corollary 2.2, p. 7. They support arbitrary weights; the seeded sample does not intersect the changed passages.
- Pinned declarations: 5 in `TauCeti/RingTheory/Polynomial/Gauss/Valuation/RatFunc.lean`, lines 77, 84, 97, 107 and 112, including the extension's real body and uniqueness proof; `MonoidWithZeroHom.valueGroup` in `Mathlib/Algebra/GroupWithZero/Range.lean`, line 99. Neither Gauss valuation file states the value-group result.
- Citations: the one external Needs citation above resolves; internal §§5.1 and 5.3 retain the composition and Abhyankar inputs. ResolutionInPositiveCharacteristicPartIII continues to consume §5.7.
- Elaboration: `Suggested.lean` succeeds, with twelve `sorry` warnings only. A scratch copy with `#check @name` for all 19 declarations succeeds; the affected theorem retains its field, ordered group, unit radius and polynomial-restriction hypothesis. No signature changed; the previous padding check stands.
- Automatic checks: the worker's targeted build and supplier-gap check passed, with two inherited gaps. Independent reruns give `depcheck: 160 roadmaps, 1122 edges, 0 problem(s)` and `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: all 8 editorial transitions checked against the receiving branch `82d02ce`: Layer 5 and §§5.1–5.6 gain only the dependency sentence scoped to new §5.7; kkv16 gains two locators. No existing hypothesis, conclusion or prerequisite is lost.
- Pull request text: the supplier-additions paragraph accurately states the section, declaration, import, contracts, Dependencies and reference changes. All seven existing layers retain their ids and subjects; no declaration is removed. The outside-folder diff, excluding the four named folders and their record, is empty; `core = true` is present.
- Filed text: none found.

Overlap check: read the scopes of DefectOfValuedFields, GaloisCharacterizationOfPadicallyClosedFields and RamificationOfCompleteDiscretelyValuedFields; no new overlap introduced. The polynomial and rational-function weighted Gauss valuations belong to Tau Ceti; ClassicalAdicEtaleCohomology §5.3 supplies the weight-one comparison; this §5.7 retains the graded-ring and weighted value-group targets. The shared-id collision remains D02.

Source independence: changed passages only; 3 passages compared with kkv16 and the pinned Gauss rational-function module (clause (e), the Lean docstring and the supplier contract), no copied expression found. Largest locator share remains temkin17, as in the previous review; arrangement not rechecked because no layer was added, removed or reordered.

Research link: the tameness theorem and separable export are the inputs of Temkin's tame distillation (Temkin 2017, Theorem 2.6.6 and §3). §5.7(e) is Kuhlmann–Kuhlmann–Vişan 2016, Corollary 2.2, and §5.7 serves the refinement steps of ResolutionInPositiveCharacteristicPartIII. Rests on the README and on temkin17 and kkv16 as read.

Scope: mainstream mathematics — valuation theory. The headline tameness theorem is Temkin, Ann. of Math. 186 (2017), read on the cached print; §5.7(e) is Kuhlmann–Kuhlmann–Vişan, J. Algebra 464 (2016), Cor. 2.2 (Crossref); (a)–(d) are the classical graded algebra of a valuation. No cited author matches the pull request's author.

## Not verifiable

- The Journal of Algebra print pagination of kkv16 was not checked; the README explicitly cites the authors' preprint pagination, which was checked.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder flagged DerivedDeRhamCohomology's README and Suggested.lean because its addition is numbered 0.29 rather than 0.28; that folder is expressly part of this pull request and has its own review, and the excluded-folder diff is empty.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none

# Review of BraidedFusionAndModularData (pull request #7707 at 5c4a7a8)
**Verdict:** accepted

**Summary.** Accepted: the added sphericity theorem matches the existing headline and retains its hypotheses; no finding remains. This incremental re-review checked the nine changed lines and the pull request's title and description. There are no small corrections and two remaining format notes, neither blocking; no question requires a human decision.

## N01 — The module docstring still omits the `Invertible` block

In `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean`, lines 14–16 describe the numerical and `GeneralField` blocks but omit the block for §1.5. A clause naming `Invertible` and its pivotal-structure results would make the description cover the added material.

## N02 — The four Lean names for §1.5 are absent from the README

In `TauCetiRoadmap/BraidedFusionAndModularData/README.md`, §1.5, lines 175–234, a line naming `Invertible.exists_doubleBraiding_eq`, `Invertible.subsingleton_pivotalCategory`, `Invertible.sphericalCategory_of_nondegenerate` and `Invertible.sphericalCategory_of_center` would connect the prose to its signatures.

## Previous findings

The review of `5dd7727` had no blocking finding. Its four remarks are accounted for here:

- C01 — repaired: the description now identifies the overview and reference-list conflicts with #6418, without claiming a conflict in `Suggested.lean`; the latter merges cleanly in a three-way file comparison.
- C02 — repaired: `Invertible.sphericalCategory_of_nondegenerate`, lines 284–291, directly states sphericity under the nondegeneracy and invertible-object hypotheses of the overview.
- N01 — not repaired: the module docstring, lines 14–16, still describes only the numerical and `GeneralField` blocks; repeated as N01.
- N02 — not repaired: README §1.5 still names none of its Lean counterparts; repeated as N02, including the newly added fourth theorem.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Added sphericity theorem | Vec_k; endomorphism λ of the unit | leftTrace(λ) = λ; rightTrace(λ) = λ; Inv and Aut_⊗ both have order 1 | Both hypotheses hold; traces agree | C02 repaired |
| Added sphericity theorem, without positivity | Fibonacci and Yang–Lee, nontrivial simple τ | Fibonacci: d_L = d_R = (1+√5)/2. Yang–Lee: d_L = d_R = (1−√5)/2 | Each has one invertible class; negative dimension does not obstruct sphericity | none |
| Added sphericity theorem, negative control | Pointed C₃, braiding ζ^(ab), pivotal character ζ^a; ζ primitive cubic | Monodromy ζ^(2ab) is nondegenerate; Inv has order 3; d_L(g)=ζ, d_R(g)=ζ²≠ζ | Non-spherical pivotal structure excluded by hinv | none |

The rows for untouched statements stand as in the previous review of `5dd7727`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5 | PivotalSpherical §6.1 | yes, main | yes: simple double-dual traces are nonzero and compare with pivotal dimensions | Permits cancellation in the dimension ratio |
| §1.5 | PivotalSpherical §6.7 | yes, main | yes: canonical Radford trace characterization and the monoidal automorphism s_j | Trivial Aut_⊗ forces s_j = id |
| §1.5 | PivotalSpherical §10.1 | yes, main | yes: spherical-to-ribbon implication | Supports the accompanying ribbon conclusion |
| §1.5 | FiniteTensorAndExactModuleCategories §0.4 | yes, main | yes: simples of the Deligne product are pairs | Used by the preceding surjectivity argument |

- Sources reopened: 5 locators supporting §1.5 and the new signature: DGNO Lemma 3.31, printed p. 28; EGNO Exercise 4.7.16, p. 75, Theorem 7.21.7 and Corollary 7.21.8, p. 180, and Lemma 8.22.9, p. 249. Other seeded targets are unchanged.
- Pinned definitions opened: `TauCeti.PivotalCategory`, `TauCeti/CategoryTheory/Monoidal/Pivotal/Basic.lean:76`; `TauCeti.SphericalCategory`, `Spherical.lean:75`; `TauCeti.sphericalCategory_iff_leftDim_eq_rightDim`, `Semisimple.lean:100`. Sphericity is equality of all endomorphism traces, with the simple-dimension criterion supplying the extension.
- Elaboration: the actual file passes `lake env lean` with exactly 19 `sorry` warnings. A separate copy's `#check @Invertible.sphericalCategory_of_nondegenerate` retains every required binder, including k, algebraic closure, characteristic zero, finite-dimensional Hom spaces, finite simple classes and simple unit. Probes with `infer_instance`, `rfl` and `simp_all` do not close the new theorem.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Rerun dependency output: `depcheck: 169 roadmaps, 1168 edges, 0 problem(s)`. Rerun section output: `sections: 0 finding(s) against a9661a85789d (CYCLE, UNRESOLVED and HELD block)`. No failed check was set aside.
- Change boundaries: only nine Lean lines changed since `5dd7727`; no README statement, supplier citation or layer changed. All 17 existing fingerprint transitions remain correctly editorial. No changes outside the folder except its own fingerprint record; `core = true` remains present.
- PR text: title and mathematical description agree with §1.5 and all four new sorried signatures. The base comparison preserves the existing layers and declarations. The #6418 comparison confirms the corrected conflict claim; the description states the rebase order for shared folders.
- Cross-roadmap citations resolved: the four rows above; the added theorem uses the existing §1.5 route and introduces no supplier.
- Filed text: none found.

Overlap check: read PivotalSpherical and ModularCategoryCongruenceAndGalois on main, and BraidedFusionAndModularData at #6418. The Radford construction belongs to PivotalSpherical §6.7; general invertible-object duality and its sphericity deduction belong to §1.5 here; #6418 §4.6 retains the pseudo-unitary S-matrix comparison, with the shared-folder order stated in the description. No new ownership conflict arises from the added signature.

Source independence: changed passages only; one added docstring compared with two sources (DGNO Lemma 3.31 and EGNO's pivotal/Radford results), with no copied expression. EGNO has the largest share: 23 of 30 keyed source mentions, including bibliography entries. No layer was added, removed or reordered; the earlier arrangement check stands.

Research link: §1.5 is the duality between invertible objects and the universal grading of a nondegenerate braided fusion category, Drinfeld–Gelaki–Nikshych–Ostrik (2010) Lemma 3.31 and Etingof–Gelaki–Nikshych–Ostrik (2015) Lemma 8.22.9, used in the structure theory of braided fusion categories (DGNO §3.3) and, with the Radford isomorphism, for pivotal structures of Galois conjugates such as Yang–Lee. Rests on the README and DGNO §3.3.

Scope: mainstream mathematics — §1.5's headline is Lemma 3.31(iii) of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue checked in the Crossref record by the previous review), also Lemma 8.22.9 of Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015), where the pivotal deductions' inputs also appear. No cited author matches the pull request's author.

## Not verifiable

- The exact conflict hunks with #6845 and #6762 asserted in the description: their relevant README passages were read and the reported conflicting files agree, but a three-way comparison against their individual merge bases was unavailable.

## Source issues

- **Misprint** in DGNO at the proof of Lemma 3.31, printed p. 28: the source says Lemma 3.27 gives the centralizer identity; it should be Corollary 3.27; affects nothing.
- **Misprint** in EGNO at the proof of Lemma 8.22.9, printed p. 249: the source says Lemma 8.22.8 gives the centralizer identity; it should be Corollary 8.22.8; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none

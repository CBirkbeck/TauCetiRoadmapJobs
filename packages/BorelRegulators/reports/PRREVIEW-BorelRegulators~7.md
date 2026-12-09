# Review of BorelRegulators (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `a0d9a08`. The change replaces the declared gap for cyclic extensions with full local degrees by a citation of the new ArithmeticGaloisDuality §R02.4.7. That section states every clause the gap asked for (number field, a≥1, finite set S of finite places, real places R with R empty for odd a, local degree a at every place above S, R complex, local extensions free), and the rewritten contract describes both it and Poonen's use of it (Theorem 1.5.36(iii), p.26) correctly. The dependency check reports no problem and `Suggested.lean` (unchanged) elaborates with only `sorry` warnings. There is no finding and no small correction. There are three format notes, one of them on untouched text, none blocking. One manifest question is left for the human reviewers.

## N01 — The rewritten ArithmeticGaloisDuality contract (line 815) still points to Poonen's proof by an extraction line ("proof at poonen2017 line 1435–1444")

A reader holding the book cannot resolve that reference. "Theorem 1.5.36(iii), p.26" in the same parenthesis already locates the proof, so the "line" clause can be dropped.

## N02 — The Layer 3 Dependencies paragraph (line 329), which this change edits, leaves out AdelicAlgebraicGroups §1.2

The *Needs:* line of §3.5 (line 300) cites §1.2, but the paragraph lists only §§1.4, 2.2–2.5, 3.4 and 4.2. Adding §1.2 would make the paragraph agree with the items.

## N03 — Untouched text: README, throughout: locators also give line numbers of a text extraction or of a library file

Forty-nine further lines carry extraction line numbers, for example "borel1977 line 165–195" in §3.2 (line 217). The Mathlib contract also gives `Ideal.nonempty_primesOver` as "GoingUp.lean:358" (line 748), and that line number will drift. The theorem, section and printed page already given suffice, as do the declaration's name and file. This could go in a separate pull request.

## Verified sound

| Statement | Instances | Computed (left) | Computed (right) | Result |
|---|---|---|---|---|
| Contract, line 815 (changed): what §R02.4.7 supplies | clause by clause against §R02.4.7 at this head | gap asked: F, a≥1, finite S of finite places, R real (∅ if a odd), cyclic degree a, [L_w:F_v]=a ∀w\|v∈S, R complex, locals free | §R02.4.7 states all eight clauses, same quantifiers | gap closed in full, not narrowed |
| same, fixed unramified prescription | F=ℚ, a=8, S={2}, χ₂ unramified of order 8 | χ₂(16)=χ₂(2)⁴=−1: obstructed (§R02.4.6) | L=ℚ(ζ₃₂)⁺: (ℤ/32)ˣ/{±1}=⟨5⟩, 5⁴=17≠±1, order 8; e₂=8 | statement holds because locals vary |
| same, with R={∞} (§3.1 Check) | fixed field of {1,15} in ℚ(ζ₃₂) | 15²=225≡1; 3 has order 8 and 3^k∉{1,15} for k<8 (3⁴=17) | 31∉{1,15}: imaginary; total ramification gives local degree 8 at 2 | true |
| same, parity hypothesis | a=3, R={∞} | complex place needs an order-2 decomposition group | C₃ has no element of order 2 | R=∅ for odd a is needed; stated in both texts |
| same, degenerate | a=1, S={2} | L=F, [L_w:F_v]=1 | a=1 | true; S=∅ vacuous |
| "the consequence used in Poonen's proof" (changed) | poonen2017 Thm 1.5.36(iii) proof, p.26 | Poonen: degree n cyclic L, local degree n at nonarchimedean v∈S, 2 at real v∈S (Artin–Tate X.5) | contract: local degree a on S, chosen real places complex when a even | agrees; Poonen's global field restricted to number fields |
| Line 813 (changed): §§R02.4.5b–R02.4.6 used through §R02.4.7 | *Needs:* of the supplier units | §R02.4.7 needs §R02.4.6, ClassFieldTheory 5, 11, 12 | §R02.4.6 Grunwald–Wang needs §R02.4.5b | chain holds; §3.1 also lists §R02.4.6 directly, used by its dyadic Check |
| §3.1 period=index (its *Needs:* changed) | Hamilton (−1,−1)/ℚ: inv ½ at 2, ∞ | a=2, S={2}, R={∞}: L=ℚ(i), [ℚ₂(i):ℚ₂]=2, complex at ∞ | restricted invariants 2·½=0 ⇒ split; index ≤ 2 = period | route closes with §R02.4.7 |
| §3.1 Checks | invariants ½,½; ⅓,−⅓; zero class | lcm 2, dim 4; lcm 3, dim 9 | period 1, index 1, M_a(F) of dim a² | true |
| `period_eq_index` (headline; provider of its route changed) | A=F; A=(−1,−1)/ℚ | orderOf 1=1; order 2 | index 1; index 2 | equal; signature ∀ F number field, A : CSA F, same generality as §3.1 |
| Layer 3 Dependencies (changed) | union of the *Needs:* of §§3.1–3.6 | ArithmeticGaloisDuality R02.4.6–R02.4.7; AdelicAlgebraicGroups 1.2, 2.2–2.5, 3.4, 4.2 | paragraph: R02.4.5b–R02.4.7; 1.4, 2.2–2.5, 3.4, 4.2 | Galois part covers; §1.2 missing (N02) |

- Changed text: 4 passages (the §3.1 *Needs:* line, the Layer 3 Dependencies, two sentences of the ArithmeticGaloisDuality contract), each read against ArithmeticGaloisDuality §§R02.4.5b–R02.4.7 at this head. The README at the merge base and at this head both have 6 layers; none is removed, renumbered or retitled, and no heading or Lean declaration changed.
- Cross-roadmap citations resolved: ArithmeticGaloisDuality §§R02.4.5b, R02.4.6 and R02.4.7 at this head. §R02.4.7 is added by this pull request, its consumer list names BorelRegulators §3.1, and the id occurs nowhere else on main or at any open head. In the merge order ArithmeticGaloisDuality is line 68 and BorelRegulators line 329.
- Library declarations opened at the pin (5, those named on the changed *Needs:* line): `TauCeti.Algebra.index` and `TauCeti.Algebra.exists_isSplittingField_finrank_eq_index` (TauCeti/Algebra/CentralSimple/Index.lean); `TauCeti.brauerCohomologyEquiv` (TauCeti/Algebra/CrossedProduct/Comparison.lean); `TauCeti.BrauerGroup.exists_eq_mk_centralDivisionRing` (TauCeti/Algebra/BrauerGroup/Division.lean); `TauCeti.BrauerGroup.mk_matrix` (TauCeti/Algebra/BrauerGroup/Group.lean).
- Source locators checked: 1. poonen2017 Theorem 1.5.36: the heading is on printed p.25, and items (i)–(iv) and the proof are on p.26 (poonen2017 lines 1396–1446). It supports §3.1 as stated and the contract's description of the route.
- Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all pass for the folder; the only note is the bare `import Mathlib`.
- Elaboration of TauCetiRoadmap/BorelRegulators/Suggested.lean: four `declaration uses sorry` warnings (lines 51, 77, 89, 105) and nothing else. The file is unchanged since the merge base, and its four elaborated signatures were read with no binder lost.
- Outside the folder: 30 files changed, all README files of the roadmap folders this pull request names as its own; `git diff --stat` excluding them is empty, and the head merges with `main` without conflict.
- Previous review: it reviewed the other open pull request's head and had no finding. Its C01 concerns a sentence that does not exist at this head. Its two format notes apply to text identical here and are repeated as N02 and N03.
- Pull request text against this folder: "README files only", "no Lean file changes", "Every cited roadmap is on `main`" and the table entry ArithmeticGaloisDuality §R02.4.7 all hold. The other pull request that edits this README is named, with the rule that the later of the two merges `main` in.

Downstream use: §3.1 (`period_eq_index`), 7 clauses: F number field → Mathlib `NumberField`; A → Mathlib `CSA`; Brauer class → Tau Ceti `TauCeti.BrauerGroup.mk`; period → Mathlib `orderOf`; index → `TauCeti.Algebra.index`; route: Brauer–Hasse–Noether and local degree formula → ClassFieldTheory Layers 5, 10; cyclic splitting field with full local degrees → ArithmeticGaloisDuality §R02.4.7; index divides splitting degree → SemisimpleAlgebras gap:splitting-degree-index.

Overlap check: read Polylogarithms, MotivicEtaleKTheory and PeriodsAndSpecialValues (the vocabulary lists; the results list is empty), and ArithmeticGaloisDuality §R02.4.7 for the object the change cites; nothing shared. Cyclic extensions with full local degrees: owner ArithmeticGaloisDuality §R02.4.7, cited here and stated by no other roadmap on main or at an open head. The other open pull request that changes this README conflicts with this head only in the Layer 3 Dependencies paragraph (line 329), where each edits a different supplier. The description names that pull request and the order of resolution.

Source independence: changed passages only; 4 passages compared with 1 source (poonen2017, Theorem 1.5.36 and its proof, p.26) and with the supplier section they describe; none shared (longest common run three words, "local degree a"); largest share burgos2002, 19 of 46 parenthesised locators (borel1977 18); contents not compared: no layer added, removed or reordered.

Research link: the headline targets are Borel's regulator and zeta-covolume theorems (Borel 1974, 1977) and the Borel–Beilinson comparison (Burgos 2002; Beilinson 1985). The changed §3.1 is the period–index input (Poonen 2017, Theorem 1.5.36) for Borel's division-algebra volume computation. This rests on the README's summary, its Layer 3 and its references.

## Not verifiable

- weil1961 (waived) and beilinson1985 (uncertified) are cited by locator only, as the manifest settles; the change touches neither.
- Of the seeded sample of 15 targets, only §3.1 lies in a passage the change affects, and it was checked. The other 14 are untouched and unaffected and were not re-checked in this review of the change.

Automatic checks set aside as false positives: the check that a pull request changes no file outside the roadmap folder under review (so that a change nobody reviews cannot ride along) flagged, when the checks were run by hand without the pull request's list of its own folders, the 30 other roadmap folders this pull request also changes; each is the pull request's own and has a review of its own, so none is an outside change.

## Source issues

- none

## For the human reviewers

- **Licence.** borel1980 (Borel's Errata-Corrigé to borel1977) is cited in TauCetiRoadmap/BorelRegulators/README.md (four parenthesised locators, and the reference list) but has no entry in packages/BorelRegulators/sources.toml; this pull request carries no manifest.

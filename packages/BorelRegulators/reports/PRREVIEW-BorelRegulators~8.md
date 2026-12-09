# Review of BorelRegulators (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `a0d9a08`. The four changed passages replace the declared gap for cyclic extensions with full local degrees by citations of ArithmeticGaloisDuality §R02.4.7, which this pull request adds; that section states every clause the gap asked for, and the rewritten contract describes it and Poonen's use of it (Theorem 1.5.36(iii), p.26) correctly. The head is the one the previous review read, which had no finding; the dependency check again reports no problem and `Suggested.lean` (unchanged) elaborates with only `sorry` warnings. There is no finding and no small correction; there are four format notes, two of them on untouched text, none blocking. Two bookkeeping questions are left for the human reviewers.

## N01 — The rewritten ArithmeticGaloisDuality contract (line 815) still locates Poonen's proof by an extraction line ("proof at poonen2017 line 1435–1444")

A reader holding the book cannot resolve it. "Theorem 1.5.36(iii), p.26" in the same parenthesis already locates the proof, so the "line" clause can go.

## N02 — The Layer 3 Dependencies paragraph (line 329), which this change edits, leaves out AdelicAlgebraicGroups §1.2

The *Needs:* line of §3.5 (line 300) cites §1.2, while the paragraph lists §§1.4, 2.2–2.5, 3.4 and 4.2. Adding §1.2 would make the paragraph agree with the items.

## N03 — Untouched text: README, throughout: locators also carry line numbers of a text extraction or of a library file

Forty-four further lines do so, for example "borel1977 line 165–195" in §3.2 (line 217); the Mathlib contract gives `Ideal.nonempty_primesOver` as "GoingUp.lean:358" (line 748), which drifts. The theorem, section and printed page, and the declaration's name and file, suffice. For a separate pull request.

## N04 — Untouched text: STATUS.md, generated block `tauceti-status`, Layer 3 entry (line 34) still names "the roadmap's gap:cyclic-local-degrees"

After this change the README declares no such gap; the entry would read "ArithmeticGaloisDuality §R02.4.7" when the file is next generated.

## Verified sound

| Statement | Instances | Computed (left) | Computed (right) | Result |
|---|---|---|---|---|
| Contract, line 815 (changed): what §R02.4.7 supplies | clause by clause against §R02.4.7 at this head | contract: F number field, a≥1, finite S of finite places, R real (∅ for odd a), cyclic degree a, [L_w:F_v]=a on S, R complex, locals free | §R02.4.7 states the same eight clauses with the same quantifiers | the former gap is met in full |
| same, fixed unramified prescription | F=ℚ, a=8, S={2} | unramified χ₂ of order 8: χ₂(16)=χ₂(2)⁴=−1, obstructed | ℚ(ζ₃₂)⁺: (ℤ/32)ˣ/{±1}=⟨5⟩, 5⁴=625≡17≠±1, order 8; e₂=8 | true because locals vary |
| same, R={∞} (§3.1 Check) | fixed field of {1,15} in ℚ(ζ₃₂) | 15²=225≡1; ⟨3⟩={1,3,9,27,17,19,25,11}, 15∉⟨3⟩, 3⁸=6561≡1 | quotient cyclic of order 8; 31∉{1,15}: imaginary; local degree 8 at 2 | true |
| same, Frobenius remark of §3.1 | p=31 in ℚ(ζ₃₂)⁺ | 31≡−1 mod 32 | −1 trivial on the real subfield: local degree 1 | true; condition only on S |
| same, parity hypothesis | a=3, R={∞} | complex place needs decomposition group of order 2 | C₃ has no element of order 2 | R=∅ for odd a needed; in both texts |
| same, degenerate | a=1; S=∅ | L=F, local degree 1 | a=1; empty condition | true |
| "the consequence used in Poonen's proof" (changed) | poonen2017 Thm 1.5.36(iii), proof, p.26 | Poonen: cyclic degree n, local degree n at finite v∈S, 2 at real v∈S | contract: local degree a on S, chosen real places complex, a even | agrees (real invariant ½ forces n even) |
| Line 813 (changed): §§R02.4.5b–R02.4.6 used through §R02.4.7 | supplier's *Needs:* | §R02.4.7 needs §R02.4.6, ClassFieldTheory Layers 5, 11, 12 | §3.1 lists §§R02.4.6–R02.4.7; §R02.4.6 serves its dyadic Check | consistent |
| §3.1 period=index (its *Needs:* changed) | Hamilton algebra over ℚ: inv ½ at 2, ∞ | a=2, S={2}, R={∞}: L=ℚ(i), [ℚ₂(i):ℚ₂]=2, complex at ∞ | restricted invariants 2·½=0: split; index ≤ 2 = period | route closes with §R02.4.7 |
| §3.1 Checks | invariants ½,½; ⅓,−⅓; ⅓ alone | sums 0, 0, ⅓; lcm 2, 3 | dimension 4, 9; no global class | true |
| `period_eq_index` (headline; route's provider changed) | A=F; Hamilton algebra | order of class 1; 2 | index 1; 2 | equal; Lean generality equals §3.1 |
| Layer 3 Dependencies (changed) | union of *Needs:* of §§3.1–3.6 | Galois: R02.4.6–R02.4.7; Adelic: 1.2, 2.2–2.5, 3.4, 4.2 | paragraph: R02.4.5b–R02.4.7; 1.4, 2.2–2.5, 3.4, 4.2 | Galois part covers; §1.2 missing (N02) |

- Changed text: 4 passages (the §3.1 *Needs:* line, the Layer 3 Dependencies, two sentences of the ArithmeticGaloisDuality contract), each read against ArithmeticGaloisDuality §§R02.4.6–R02.4.7 at this head. No heading, layer or Lean declaration is removed, renumbered or retitled; the token gap:cyclic-local-degrees no longer occurs in the README.
- Cross-roadmap citations resolved: 3 (ArithmeticGaloisDuality §§R02.4.5b, R02.4.6, R02.4.7 at this head; §R02.4.7's consumer list names BorelRegulators §3.1). Merge order: ArithmeticGaloisDuality line 68, BorelRegulators line 329; the supplier is on `main` and the cited unit is this pull request's own.
- Source locators checked: 1. poonen2017 Theorem 1.5.36(iii)–(iv) and proof, printed p.26 (poonen2017 lines 1427–1446): supports §3.1 and the contract's description.
- Library declarations: none new on the changed lines; the five named on the §3.1 *Needs:* line are unchanged from `main`.
- Dependency check: `depcheck: 47 roadmaps, 188 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all pass; the only note is the bare `import Mathlib`.
- Elaboration of TauCetiRoadmap/BorelRegulators/Suggested.lean: four `declaration uses sorry` warnings (lines 51, 77, 89, 105), nothing else. File unchanged since the merge base; the four elaborated signatures read, no binder lost; no one-tactic probe needed as no declaration changed.
- Outside the folder: 30 other README files, each in a roadmap folder the pull request names as its own; the diff excluding `TauCetiRoadmap/` is empty.
- Previous review (same head): no finding to repair; its three format notes stand as N01–N03. Pull request text against this folder: "README files only", "no Lean file changes", "Every cited roadmap is on `main`" and the table entry ArithmeticGaloisDuality §R02.4.7 all hold; the other open pull request editing this README is named with the order of resolution.

Downstream use: §3.1 (`period_eq_index`), 7 clauses: F number field → Mathlib `NumberField`; A central simple → Mathlib; Brauer class → Tau Ceti `TauCeti.BrauerGroup`; period → Mathlib `orderOf`; index → `TauCeti.Algebra.index`; Brauer–Hasse–Noether and local degrees → ClassFieldTheory Layers 5, 10; cyclic splitting field with full local degrees → ArithmeticGaloisDuality §R02.4.7; index divides splitting degree → SemisimpleAlgebras gap:splitting-degree-index.

Overlap check: read Polylogarithms, MotivicEtaleKTheory, PeriodsAndSpecialValues (the vocabulary lists; the results list is empty) and ArithmeticGaloisDuality §R02.4.7; nothing shared. Cyclic extensions with full local degrees: owner ArithmeticGaloisDuality §R02.4.7, cited here. The other open pull request changing this README (the automorphic-forms batch of gap closures) meets this change only in the Layer 3 Dependencies paragraph (line 329), each editing a different supplier there; the description states the order.

Source independence: changed passages only; 4 passages compared with 1 source (poonen2017, Theorem 1.5.36 and proof, p.26) and with the supplier section they describe; none shared (longest common run three words); largest share burgos2002, 19 of 46 parenthesised locators (borel1977 18); contents not compared: no layer added, removed or reordered.

Research link: the headline targets are Borel's regulator and zeta-covolume theorems (Borel 1974, 1977) and the Borel–Beilinson comparison (Burgos 2002; Beilinson 1985); the changed §3.1 is the period–index input (Poonen 2017, Theorem 1.5.36) to Borel's division-algebra volume computation. Rests on the README's summary, Layer 3 and references.

## Not verifiable

- weil1961 (waived) and beilinson1985 (uncertified) are cited by locator only, as the manifest settles; the change touches neither.
- Of the seeded sample of 15 targets, none lies in a passage the change adds, alters or affects (§3.1, the affected statement, was checked instead); the 15 are untouched and were not re-checked in this review of the change.
- The proof sketch and lemma of ArithmeticGaloisDuality §R02.4.7 belong to that folder's own review; here only its statement and Checks were computed.

## Source issues

- none

## For the human reviewers

- **Licence.** borel1980 (Borel's errata to borel1977) is cited six times in TauCetiRoadmap/BorelRegulators/README.md but has no entry in packages/BorelRegulators/sources.toml; this pull request carries no manifest.
- **Not tested.** packages/BorelRegulators/design/plan.json still lists the gap `cyclic-local-degrees` (supplier ArithmeticGaloisDuality §R02.4.6); the README at this head no longer declares it, citing §R02.4.7 instead.

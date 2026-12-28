# FIX-PKG-FunctionFieldLeadingTermsPartIII~5

This round answers the review REV-PKG-FunctionFieldLeadingTermsPartIII~4. That review has one finding,
F01 (P2), and two small corrections, C01 and C02, both addressed to the port. It has no format notes.
Its section for the human reviewers lists no finding, and its "Questions for the author" are not
findings; nothing was changed for either (one question is answered under the notes below).

Only `README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`,
`additions.json` and `additions/` are unchanged.

## F01 (P2) — applied

**What changed.** 3.12(b), (c) take the class of cells (FunctionFieldLeadingTerms §2.7(e)) as a
hypothesis; before, they claimed its instance was proved at its home. (b) is retitled "From the
crystalline trace identity and the class of cells". "3.10 follows from (c)" now reads "from (a)". The
Summary, the guide, Downstream consumers, Scope and the contract say the same.

**The finding is right.** FunctionFieldLeadingTerms is at content PR #9842, head 8ed44a0, the head the
section check also reads. There:
- §2.7(e) states the class of cells as a class: for all primes `p ≠ ℓ`, cells for `(p, ℓ)` exist.
- §2.7's Status paragraph says the instance is a known theorem, reached by the route through §2.25, and
  "not a target of this roadmap". It adds that no section states that the cells of a cut are cells for
  `(p, ℓ)`.
- §5.20(c) says "The class of cells alone gives the class of the twisted length test". Its status is
  T1, and its route uses the tame class (AbelianDualityOnTori §1.3(d)) and the Frobenius-polynomial
  hypothesis (NeronModelsAndHeightsPartII §1.6).
- Its Scope says "The class of cells is stated and applied".

So no supplier section proves the hypothesis that §5.20(c) needs, and 3.12(b), (c) overclaimed.

**Why this repair.** The review offered two repairs. One is to keep the class of cells as a hypothesis.
The other is to state the instance here, since FunctionFieldLeadingTerms is still a pull request and
cannot take an addition. I chose the hypothesis, for three reasons:
- 3.12 is not in the filed text.
- 3.10, the filed statement, is untouched.
- The instance is a substantial étale-cohomological theorem on FunctionFieldLeadingTerms' own subject.
  That roadmap chose not to make it a target, so restating it here would plan another roadmap's work.

The result is no gap. The hypothesis is a stated class of a named supplier, cited by section, just as
the crystalline trace identity and the class of the sign stay hypotheses of 3.12.

**A consequence the review did not raise.** 3.12(c) used to end "3.10 follows from (c)". That was true
when (c)'s hypotheses followed from 3.10's twelve classes. The class of cells is not among the twelve,
so it is no longer true. 3.10 does follow from (a): (a) assumes 11 of the 12 classes, and the twelfth,
the class of the sign, gives `a > 0`, hence `a = |a|`. The statement and the route of (c) now say so.
The Conventions sentence "3.12 is a general form beside 3.10, which follows from it" stays true, through
(a).

**Every occurrence repaired** (README):
- *Summary, fourth headline.* "only the crystalline trace identity … and the class of the sign remain"
  → "three hypotheses remain: the crystalline trace identity …, the class of cells (from which its owner
  derives the class of the twisted length test) and the class of the sign".
- *How to read the build.* "the two that remain once their homes have proved the others" → "the three
  hypotheses that remain …", with the three named.
- *3.12(b) statement.* The class of cells is added to the hypotheses. "§5.20(c) with the instance of the
  class of cells that … §2.7 proves through … §2.25" → "§5.20(c), applied to the class of cells".
- *3.12(c).* The class of cells is added to the hypotheses. "3.10 follows from (c)" → "3.10 follows
  from (a), the class of the sign giving `a > 0`".
- *3.12 route (b).* The ten classes are theorems of their homes, "the class of the twisted length test
  given the class of cells". The class of cells "stays a hypothesis". FunctionFieldLeadingTerms states
  it as a class and gives a route to its instance through FunctionFieldLeadingTerms §2.25, "as a known
  theorem and not as one of its targets".
- *3.12 route (c).* Adds "the same step turns (a) into 3.10".
- *3.12 status.* "neither is discharged here" → "none of the three is discharged here", with the class
  of cells named.
- *3.12 Needs line and Layer 3 Dependencies.* `FunctionFieldLeadingTerms §§1.3, 2.7, 2.25, 4.23 and
  5.20` → `FunctionFieldLeadingTerms §§1.3, 2.7, 4.23 and 5.20`. §2.25 was needed only by the claimed
  proof of the instance, which neither the statement nor the route now uses. The section is still named
  in the route's prose. The edge to FunctionFieldLeadingTerms is kept by its other sections.
- *Downstream consumers.* "with only the crystalline trace identity and the class of the sign, which it
  plans to prove" → "… the crystalline trace identity, the class of cells and the class of the sign, the
  last of which it plans to prove". FunctionFieldLeadingTermsPartIV's accepted design
  (`packages/FunctionFieldLeadingTermsPartIV/design/README.md`) plans the class of the sign. It plans
  neither the class of cells nor the crystalline trace identity.
- *Scope, FunctionFieldLeadingTerms bullet.* "the class of cells and its instance (§§2.7, 2.25)" → "the
  class of cells (§2.7)". "the class of the twisted length test and its proof (§5.20)" → "… and its
  derivation from the class of cells (§5.20)". The words "its proof" carried the same overclaim.
- *Contract, From TauCetiRoadmap.FunctionFieldLeadingTerms.* The phrase "the class of cells with its
  instance in the route of §2.7(e)" and the clause on §2.25 are replaced. They now read: the class of
  cells, "stated there as a class and taken as a hypothesis of 3.12(b), (c)".

**Searched and left as they are:**
- The Provenance paragraph and the 3.10 paragraph on the formal library. They describe the library's
  assembly file, which closes `CellTheory` by its own term. That is true of the library and is not a
  claim about a roadmap.
- Scope's "under the classes its suppliers leave (3.12)". This is true, and the class of cells is one
  of those classes.
- `Suggested.lean`'s module docstring. It names 3.12 only as a form of the input over the torus, which
  is not statable at the pins.

**Other homes re-read.** The class of cells is the only home that does not prove what 3.12 used.
FunctionFieldLeadingTerms §4.23(d) states that the class of rationality holds "with no hypothesis", and
its Scope says 4.23 does so without the class of cells. That is 3.12's citation for rationality, so it
stays. The other eight homes are unchanged since the review's reading, which found that each states its
theorem.

## C01 (small correction) — not actionable in this package: §RD.6.100 enters the supplier's README only when the worker applies the unit at the port

The review keeps this for the port and does not reopen it, and the reason holds. Main's
`TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/README.md` has no occurrence of `RD.6.100`
(grep count 0). So `PadicDifferentialEquationsAndRigidCohomology §RD.6.100` on 2.6's Needs line would
read as `UNRESOLVED`, as the previous round showed. The line keeps the layer form. At the port, once
the unit is applied, it should read `PadicDifferentialEquationsAndRigidCohomology §RD.6.100`.

## C02 (small correction) — not actionable in this package: AbelianDualityAndLiftingPartII has no roadmap pull request, so its signed ids are refused

`roadmaps show AbelianDualityAndLiftingPartII` still answers "no roadmap AbelianDualityAndLiftingPartII
on main or in an open roadmap pull request". It is not among the open roadmap pull requests listed for
this job. The signed form gives `UNRESOLVED … no roadmap has that name`, as the review reproduced. The
bare form keeps the roadmap-level edge. At the port, once that roadmap has a pull request in the roadmap
repository:
- write `AbelianDualityAndLiftingPartII §§1.2 and 3.5` on the 3.10 Needs line;
- write `AbelianDualityAndLiftingPartII §§1.2 and 3.9` on the 3.12 Needs line;
- write both forms in the Layer 3 Dependencies;
- delete the second sentence of the Conventions bullet "Citations on the lines of needs".

## Checks

**Elaboration.** `lake env lean` on `Suggested.lean`, run from the content checkout, exits 0 with two
warnings, both `declaration uses 'sorry'`, at 59:8 and 90:8, and nothing else. The file is unchanged
this round.

**`#check @name`.** I appended `#check @` for `windowMatrix`, `dwork_trace_formula_window`, `Readout` and
`readouts_at_every_prime` to a scratch copy of the file and elaborated it once. The elaborated types are
unchanged:
- `windowMatrix` and `dwork_trace_formula_window` keep `[CommRing S]`, `[CommRing R]`, `[Fintype I]`,
  `[DecidableEq I]` and `[Fintype ι]`, with `1 < q`, `c < M`, `0 < d`, the support bound and the
  power-sum hypothesis.
- `Readout` and `readouts_at_every_prime` keep `[AddGroup.FG X]`, `[AddGroup.FG Y]`, `IsAddTorsion S`,
  the finite `ℓ₀`-primary part, `0 < a`, `0 < d`, `0 < ν` and the eventual readout.

They agree with README 2.6(a), 3.9(b) and 3.9(e). Nothing changed.

**Dependency check** (`gate --depcheck … --movable`), on the final README:

```text
depcheck: 167 roadmaps, 1146 edges, 0 problem(s)
```

It shows no UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections`), on the final README:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); FunctionFieldLeadingTerms (#9842 at 8ed44a0); NeronModelsAndHeightsPartII (#9835 at 37595dd); CrystalsAndSyntomicWindows (#9840 at aac8f86); AbelianDualityOnTori (#9832 at 149600b); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 513efd4); NeronModelsAndHeights (#9780 at 5ba7b08); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartVII (#9849 at 01b9836); FunctionFieldLeadingTermsPartII (#9869 at ccd0601); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173)
sections: 0 finding(s) against 926a13f75660 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Residue scan of the added lines.** None of the added lines contains "now", "removed", "so far",
"current", "round", "review", a `#` number or a machine path.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.12 | FunctionFieldLeadingTerms §2.7 | yes, PR #9842 at 8ed44a0 | yes | (e): the class of cells, stated as a class; here a hypothesis of (b), (c) |
| 3.12 | FunctionFieldLeadingTerms §5.20 | yes, PR #9842 | yes | (c): "The class of cells alone gives the class of the twisted length test", T1 |
| 3.12 | FunctionFieldLeadingTerms §4.23 | yes, PR #9842 | yes | (d): `IsL(p, A, L(𝕋_p, A))` for every abelian scheme over `𝕋_p`; rationality "with no hypothesis" |
| 3.12 | FunctionFieldLeadingTerms §1.3 | yes, PR #9842 | yes | (a): leads exist, with a nonzero value; unchanged |
| 3.12 (route prose only) | FunctionFieldLeadingTerms §2.25 | yes, PR #9842 | not used | the cells of a cut, named as the route of the instance; dropped from the Needs line |

The other citations on the 3.12 Needs line are unchanged, and the section check read them at the heads
listed above.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.12(b), what remains | the 12 classes of 3.10 minus the sign and the crystalline trace identity | 10 left: crystal, syntomic window comparison, deep tails, (UV), (Mod), arithmetic package, depth package, twisted length test, rationality, `Ш`. Nine are theorems with no hypothesis; the twisted length test is §5.20(c) from the class of cells | hypotheses of (b): 2 (trace identity, cells), not 1 | (b) restated |
| 3.12(c), what remains | (b) plus the sign | 3 hypotheses: trace identity, cells, sign | the Summary's "three" agrees | (c) restated |
| "3.10 follows from (c)" | hypotheses of 3.10 (12 classes) against those of (c) | the class of cells is in (c), not among the 12; nothing in the 12 gives it | the implication fails | changed to "from (a)" |
| "3.10 follows from (a)" | hypotheses of (a) = 11 of the 12; the sign gives `a > 0` | constant curve over `𝔽_p`: (a) gives `|a| = 1·1·(#E²/p)/#E² = 1/p`, and the sign excludes `a = −1/p`, so `a = 1/p`, 3.10's value | holds | none |
| §5.20(c) used at its strength | its route: (b) needs the tame class, cells and the Frobenius-polynomial hypothesis; (c) supplies AbelianDualityOnTori §1.3(d) and NeronModelsAndHeightsPartII §1.6 | net hypothesis: the class of cells, one | "applied to the class of cells" is exact | none |
| §4.23(d) does not need cells | its Needs line: §§1.1, 1.2, 1.5, 1.26, 1.27, plus DeligneWeightsAndPurity, EtaleCohomologyFoundations, AbelianSchemesAndArithmeticModuli, WeightsInEtaleCohomology, NeronModelsAndHeightsPartII, AbelianDualityAndLifting | no §2.7, no §2.25 | rationality stays a theorem | none |
| Needs without §2.25 | what the statement and route of 3.12 use | §2.7 (the class), §5.20(c), §4.23(d), §1.3(a); §2.25 only as the place of a route the roadmap does not take | prerequisite list exact; section check 0 findings | §2.25 dropped from the Needs line and Dependencies |
| Downstream sentence | FunctionFieldLeadingTermsPartIV's design: Summary and its §1.5(b) proof | it proves the sign (given (R₀)); it cites only §3.10 of this roadmap; its provenance list names CellTheory at FunctionFieldLeadingTerms §2.7 | "the last of which it plans to prove" is true; "the class of cells" is not claimed for it | restated |
| Check of 3.12 ("what the readouts cannot see") | lead `(0, ±1/p)` | readouts equal (`v_ℓ(1/p) = v_ℓ(−1/p)` at every `ℓ`); only the sign separates them | unaffected by the new hypothesis | none |

## Notes for the maintainer

- **No name or id changed.** The ids are 3.12(a)–(c) as before, and no Lean name changed. Only the title
  of 3.12(b) changed. FunctionFieldLeadingTermsPartIV's accepted design cites only §3.10 of this roadmap.
- **Design file not changed.** `design/plan.json` still records 3.12b and 3.12c with the old reading,
  as does the plan summary: "under the crystalline trace identity and the class of the sign only". The
  brief allows only the removal of a gap entry in the plan, so it is unchanged. The README is the text.
- **The review's question for the author.** It asked whether the class of the twisted length test can
  be had without the class of cells. FunctionFieldLeadingTerms §5.24(b) gives the étale length identity
  on every smooth affine curve with no class. I do not check this chain further here. Joined to the
  frame side, it looks like a route to FunctionFieldLeadingTerms §5.20(a) with no class of cells:
  - its §5.19 identifies frame cohomology with the compact cohomology of the geometric pocket;
  - its §2.25(d) identifies that with `H^j_c(𝕋_k̄, ·)`, with Frobenius;
  - its §4.23(d) and §1.26(b) give cross-equality of L-fractions;
  - AbelianDualityOnTori §1.3(d) gives tameness.

  No section of FunctionFieldLeadingTerms makes that link. If one is added there, 3.12(b), (c) can drop
  the class of cells by citing it. Stating it in this roadmap would be a new target on
  FunctionFieldLeadingTerms' subject, beyond what F01 needs, so I did not add it.
- **At the port.** C01 and C02 above say what to change.
- Ownership was not re-examined beyond the class of cells, because no other statement changed.

## Beyond the filed text

- None new. 3.12 was already beyond the filed text. This round adds the class of cells as a hypothesis
  of 3.12(b), (c), and ties 3.10 to 3.12(a).

## Filed text

None touched. Filed §10 is 3.10, whose statement, route and Needs line are unchanged; it remains
`corrected: F01, F02` of FIX-PKG~2, carried as corrected. 3.12 is not a filed section.

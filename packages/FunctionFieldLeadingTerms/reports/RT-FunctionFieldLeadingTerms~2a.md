<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48368#issuecomment-8152094740 -->
Red team round 2 pass a (claude) of 88c3750

Verdict: needs_changes

**Source independence:** the whole README and the whole Lean file compared, by runs of eight or more words, with 3 sources (1,032 cached extractions of files of OAI26lib under `FunctionFieldBSD` and of `LinearAlgebra/DeterminantDerivative.lean`, the manuscript OAI26TCD, and Deligne's Weil I), and 6 passages read side by side (the route of 4.23(b) against Weil I (1.14.1)–(1.14.3); the Provenance paragraph and the Statuses of 1.5, 2.7, 5.20 against the assembly file's closed terms; the Status of 2.25 against `skeleton` of BuildSkeleton.lean; the chart condition of 2.7(g) against `Coast`; the Status of 3.22 against Twist.lean); none shared beyond titles and what the mathematics forces (longest run nine words, "for every abelian variety over a global function field"); largest share OAI26lib, 25 of 27 locator groups; contents compared with the folder and file list of OAI26lib: independent (Layer 1 gathers the folder LFunctions with DualAbelianFamily.lean; IntegralCellularCohomology feeds Layers 2, 3, 4 and 5 and LeadingCoefficient Layers 3 and 5; the order of the layers is forced by the needs 1.1 → 1.2, 1.3 → 3.10 → 3.11 → 3.22 and 2.6 → 2.7 → 3.9 → 4.12 → 4.13 → 4.14 → 5.20).

**Research link:** the headline targets are steps of the route from finiteness of one primary part of Ш to the Birch and Swinnerton-Dyer formula over global function fields, a reduction that OAI26TCD §1.2 (p. 2) attributes to Kato and Trihan and states in full as its Theorem 1.2. Rests on the README's Summary and on OAI26TCD pp. 2 and 70.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: fractions, leads, cells, the twisted length test and the classes are in the OpenAI collection's Lean files, which I read; 4.23 is its general form through DeligneWeightsAndPurity §1.10. Field: arithmetic geometry. Personal mathematics: no author match. Fit: Layers 1 and 3 state against the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The five *Needs:* lines that cite AbelianDualityAndLifting use a form the repository's tools do not read, although that roadmap is now an open pull request

   An implementer, and the section check that follows renumberings, see no dependency of 1.26, 1.27,
   1.5, 4.13 and 4.23 on AbelianDualityAndLifting: if that roadmap renumbers §1.1 or §2.3 before it
   merges, nothing reports it here. This is the defect of round 1 (1a/F01, 1b/C01) for a second
   supplier. The repair kept the parenthetical form for five suppliers because none of them had a README
   that the check could read; that was true then. AbelianDualityAndLifting has since been opened as a
   roadmap pull request (9810, head 71c17c1, opened after the repair was written), so the reason no
   longer covers it.

   How I know. The citations are on lines 359–360 ("AbelianDualityAndLifting (its section §1.1, with the
   commutative groups and Cartesian arrows of its Conventions)"), 410–411 ("(its section §1.1, clauses
   (a3) and (b), …)"), 444 ("(its section §1.1)"), 1147 ("(its section §2.3, the clause on étale
   multiplication)") and 1317 ("(its section §1.1, clause (a3))"). On the README as it stands the
   section check names only DivisorClassesOnSurfacesOverFiniteFieldsPartIII and NeronModelsAndHeights
   as read at an open head. On a copy in which those five citations are written
   `AbelianDualityAndLifting §1.1 (…)` and `AbelianDualityAndLifting §2.3 (…)`, with one control id
   `AbelianDualityAndLifting §99.9` added on line 444, the check reads AbelianDualityAndLifting at 71c17c1
   and reports the control alone:

       UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTerms/README.md:444: AbelianDualityAndLifting §99.9: not in the README
       sections: citations of roadmaps not on main read against the head of the open pull request that adds each: AbelianDualityAndLifting (pull request 9810 at 71c17c1); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3); NeronModelsAndHeights (pull request 9780 at f376c6a)

   So the signed form passes for §1.1 and §2.3, and the present form is passed over in silence. Nothing
   is wrong in the mathematics: I opened that head, and its Conventions (commutative groups, Cartesian
   arrows, good groups, abelian schemes), §1.1 (a3) and (b), and the clause (étale multiplication) of
   §2.3 state what the five sections use.

   The smallest repair: write the five citations as `AbelianDualityAndLifting §1.1 (with the commutative
   groups and Cartesian arrows of its Conventions)`, `AbelianDualityAndLifting §1.1 (clauses (a3) and
   (b), with the Cartesian arrows of its Conventions)`, `AbelianDualityAndLifting §1.1`,
   `AbelianDualityAndLifting §2.3 (the clause on étale multiplication)` and `AbelianDualityAndLifting
   §1.1 (clause (a3))`, and take AbelianDualityAndLifting out of the list in the Conventions bullet
   "Citations" (line 72). The other four suppliers of that bullet (NeronModelsAndHeightsPartII,
   CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori) are still
   readable nowhere but on the board, and keep the form for the reason the repair gave.

**Summary.** One finding (P2), one small correction, one format note. Every finding of round 1 is
repaired at this head, and no repair introduced an error. No stated result was found false: the
statements, Checks and worked examples I recomputed hold, and the two Lean theorems are true as typed.
The one finding comes from a change outside the package after the repair: AbelianDualityAndLifting
became an open roadmap pull request, so its five citations on the *Needs:* lines, still in the
parenthetical form, are now the same defect that round 1 raised for NeronModelsAndHeights.

Source independence: the whole README and the whole Lean file compared, by runs of eight or more words, with 3 sources (1,032 cached extractions of files of OAI26lib under `FunctionFieldBSD` and of `LinearAlgebra/DeterminantDerivative.lean`, the manuscript OAI26TCD, and Deligne's Weil I), and 6 passages read side by side (the route of 4.23(b) against Weil I (1.14.1)–(1.14.3); the Provenance paragraph and the Statuses of 1.5, 2.7, 5.20 against the assembly file's closed terms; the Status of 2.25 against `skeleton` of BuildSkeleton.lean; the chart condition of 2.7(g) against `Coast`; the Status of 3.22 against Twist.lean); none shared beyond titles and what the mathematics forces (longest run nine words, "for every abelian variety over a global function field"); largest share OAI26lib, 25 of 27 locator groups; contents compared with the folder and file list of OAI26lib: independent (Layer 1 gathers the folder LFunctions with DualAbelianFamily.lean; IntegralCellularCohomology feeds Layers 2, 3, 4 and 5 and LeadingCoefficient Layers 3 and 5; the order of the layers is forced by the needs 1.1 → 1.2, 1.3 → 3.10 → 3.11 → 3.22 and 2.6 → 2.7 → 3.9 → 4.12 → 4.13 → 4.14 → 5.20).

Research link: the headline targets are steps of the route from finiteness of one primary part of Ш to the Birch and Swinnerton-Dyer formula over global function fields, a reduction that OAI26TCD §1.2 (p. 2) attributes to Kato and Trihan and states in full as its Theorem 1.2. Rests on the README's Summary and on OAI26TCD pp. 2 and 70.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test: fractions, leads, cells, the twisted length test and the classes are in the OpenAI collection's Lean files, which I read; 4.23 is its general form through DeligneWeightsAndPurity §1.10. Field: arithmetic geometry. Personal mathematics: no author match. Fit: Layers 1 and 3 state against the pins.

## The findings of round 1 at this head

- **1a/F01 and 1b/C01** (the citations of NeronModelsAndHeights in a form the section check does not
  read): repaired. The *Needs:* lines now read "NeronModelsAndHeights §1.1 (clause (b)) and
  NeronModelsAndHeights §2.2 (clause (a))" (1.27, line 411), "NeronModelsAndHeights §1.1" (1.5, line
  443) and "NeronModelsAndHeights §1.1 (clause (b))" (2.25, line 793), and the Conventions bullet
  "Citations" (lines 71–75) no longer names that roadmap. The section check now reads it at the head
  of its open pull request (output below). For the five suppliers that were readable nowhere, the
  repair's reason for keeping the parenthetical form held when it was written; it no longer holds for
  one of them (S01).
- **1a/F02 and 1b/F01** (the route of 2.25(d)): repaired. The route now reads "compact support on
  `𝕋_k̄` is, naturally in the torsion sheaf `B_U`, the fibre of the restriction from `RΓ(𝕋_k̄, B_U)` to
  `RΓ(Spec K^h_v, B_U)` … (EtaleCohomologyFoundations Layer EC.5, the section on compact support on a
  curve as a fibre over the henselian local fields that AbelianDualityOnTori adds, for the field `k_p`,
  `X = ℙ¹_k̄` and the two ends)" and "the étale cohomology of a field is the continuous cohomology of
  its absolute Galois group … (SchemeAndStackFoundations §2.15, its comparison with Galois
  cohomology)" (lines 769–783); both are on the *Needs:* line of 2.25, in Layer 2's Dependencies and in
  the two contracts. I read the added unit in the AbelianDualityOnTori package as it now stands on the
  board's main branch (unit F.9 at the end of Layer EC.5: any field `k`, a proper `X`, closed points
  with discrete valuation local rings, torsion stalks) and SchemeAndStackFoundations §2.15 on main
  (`etale_galois_comparison` for every field, `gabber_affine_proper_base_change`,
  `etale_cohomology_limits`): the instance `k = k_p`, `X = ℙ¹`, the points `0`, `∞` satisfies the
  hypotheses. The remark on the bridge class of 2.7(g) was repaired differently, and correctly: the
  class's `P` is not assumed proper, so the proper-curve statement does not apply and the local inputs
  are cited instead (lines 637–645); I recomputed the repair's witness (`P = 𝔸¹`, `U = 𝔸¹ ∖ {0, 1}`,
  `R = ℤ/ℓ`: both sides of clause 3 are `ℤ/ℓ` in degree `1`, while `H¹_c(U) = (ℤ/ℓ)²`).
- **1a/C01** (Part IV named as the place where the class of the sign is proved): the repair disputed
  it, and its reason is right. On the board's main branch the merge order has
  FunctionFieldLeadingTermsPartIV directly after this roadmap, and Parts II and III after it, each
  with an accepted design; Parts II and IV now also have submitted packages. Settled.
- **1a/C02** (the instance of the class of cells): repaired. The Status of 2.7 now says "its instance
  a known theorem, by the route above through 2.25, and not a target of this roadmap: no section
  states that the cells of a cut are cells for `(p, ℓ)`" (lines 647–649).
- **1a/N01** (a published locator for 4.23): repaired. The route of 4.23(b) cites "Deligne, *La
  conjecture de Weil. I*, (1.14.1)–(1.14.3), p. 279" (line 1298). I opened the text
  (deligne-weil-i lines 230–240): (1.14.1) defines the product over closed points for a `ℚ_ℓ`-sheaf,
  (1.14.2) is its logarithmic derivative and (1.14.3) the alternating product over `H^i_c`; the
  running head prints 279. The manifest entry has no local path.
- **1a/N02** (bases and windows): repaired. "Bases and their function fields are those of the
  Conventions of DivisorClassesOnSurfacesOverFiniteFieldsPartIII, and windows those of its §1.1,
  clause (c)" (lines 82–84).
- **1a/N03** (the rank on a disconnected base): repaired. "The relative dimension `g` of `A` is
  locally constant on `X`, and over each of the finitely many open and closed parts of `X` where it is
  constant `A[ℓ^n]` is finite étale of rank `ℓ^(2gn)`" (lines 1286–1288). The sentence of 4.15(b)(ii)
  that keeps one `g` (line 1210) is about `𝕋_p`, which is connected.
- **1b/C02** (the consumer entries): repaired against the consumers' designs as they stood (lines
  1610–1621). Two of those consumers have since submitted packages; see C01.
- **1b/N01** (1.3(b) called a headline): repaired. The bullet "Acceptance test" now says "the last
  equality of the third headline (5.24(c)), the `ℓ`-adic reading `v_ℓ(a) + r·m` of a lead (1.3(b) …)"
  (lines 136–138).

## C01 — Two entries of "Downstream consumers" no longer match what those consumers say they use

The repair of round 1 aligned the entries with the consumers' designs. Two of the consumers have
since submitted packages, whose contracts with this roadmap name more. The package of
FunctionFieldLeadingTermsPartII lists §1.27, clauses (a) and (b) (families over the window of the
line, their Néron models and the generic triple), beside §5.17(b) and §5.18(b)–(d); the entry at
lines 1608–1609 names only the last two. The package of FunctionFieldLeadingTermsPartIV lists §1.26
(trace sums and `IsL`) and §1.27 beside §1.1, §1.2, §1.3(a) and §1.5(b); the entry at lines 1617–1621
names neither (the repair removed 1.26 to follow the design). Both are submitted packages, not
accepted text, so this is for the port: align the two entries with the consumers as they then stand.

## N01 — Clause (d) of 4.23 concludes the class of 1.5(a) ("Hence the class of rationality on the torus (1.5(a)) holds with no hypothesis", line 1269), and the *Needs:* line of 4.23 (line 1314) lists 1.26 and 1.27 but not 1.5; adding §1.5 creates no cycle (1.5 needs 1.3, 1.26 and 1.27 only).

## Supplier citations of the *Needs:* lines

Read this round, as they stand now: AbelianDualityOnTori, NeronModelsAndHeightsPartII and
CrystalsAndSyntomicWindowsPartVI in their packages on the board's main branch (the last merged there
after round 1); CrystalsAndSyntomicWindows at the head of its open package submission;
AbelianDualityAndLifting, NeronModelsAndHeights and DivisorClassesOnSurfacesOverFiniteFieldsPartIII
at the heads of their open roadmap pull requests; the others on main, where the section check
resolves every cited id and I confirmed each heading. "read" in the note means I read the statement
this round; the other rows on main were read in round 1 and their headings confirmed now.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | RepresentationTheory/SchurWeyl §7.8 | yes, main | yes | heading "Matrix trace specialisation of Newton's identities" |
| 1.4 | PadicDifferentialEquationsAndRigidCohomology §RD.6.24 | yes, main | yes | heading "Rationality of a power series descends along field extensions" |
| 1.26 | NeronModelsAndHeightsPartII (its section §1.1, clause (a)) | yes, board package | yes | read: trace is minus the next coefficient, `0` in degree `0` |
| 1.26 | AbelianDualityAndLifting (its section §1.1, with its Conventions) | yes, open head | yes | read; form: S01 |
| 1.26 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes, open head | yes | read: clause (c), points with values in a finite local ring |
| 1.27 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes, open head | yes | read: windows in clause (c) |
| 1.27 | AbelianDualityAndLifting (its section §1.1, clauses (a3) and (b)) | yes, open head | yes | read; form: S01 |
| 1.27 | NeronModelsAndHeights §1.1 (clause (b)) | yes, open head | yes | read: `Line_p` with `X = ℙ¹` over `𝔽_p` |
| 1.27 | NeronModelsAndHeights §2.2 (clause (a)) | yes, open head | yes | heading "Néron models over a base", clause (a) definitions |
| 1.5 | NeronModelsAndHeights §1.1 | yes, open head | yes | |
| 1.5 | NeronModelsAndHeightsPartII (its section §1.1) | yes, board package | yes | read |
| 1.5 | AbelianDualityAndLifting (its section §1.1) | yes, open head | yes | form: S01 |
| 2.6 | AbelianDualityOnTori (its section §1.2, clause (a)) | yes, board package | yes | read: finite locally constant underlying sheaf of sets |
| 2.7 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (e)) | yes, board package | yes | read: banks, cospans, pockets, `C` the fibre |
| 2.7 | CrystalsAndSyntomicWindows (its section §1.1, clause (a)) | yes, package head | yes | read: `k`, `a`, `φ = a⁻¹`, returning series |
| 2.7 | AbelianDualityOnTori (its sections §§1.1, 1.3 and 1.13) | yes, board package | yes | read 1.3 and 1.13; 1.13 is over `𝔽_p`, as the README says |
| 2.7 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2 | yes, main | yes | |
| 2.7 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3.0 and F.3 | yes, main | yes | |
| 2.7 | EtaleDualityAndPerverseSheaves §0.6 | yes, main | yes | |
| 2.7 | SchemeAndStackFoundations §§2.11 and 2.15 | yes, main | yes | read 2.15: limits, Gabber, fields |
| 2.7 | DefectOfValuedFields §4.1 | yes, main | yes | |
| 2.8 | CrystalsAndSyntomicWindows (its section §1.1, clause (a)) | yes, package head | yes | |
| 2.8 | EtaleCohomologyFoundations §F.10.1 | yes, main | yes | |
| 2.25 | NeronModelsAndHeights §1.1 (clause (b)) | yes, open head | yes | |
| 2.25 | CrystalsAndSyntomicWindows (its section §1.1, clause (a)) | yes, package head | yes | |
| 2.25 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (e)) | yes, board package | yes | read |
| 2.25 | AbelianDualityOnTori (its sections §§1.3 and 1.13) | yes, board package | yes | read |
| 2.25 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3, F.6 and F.10.2 | yes, main | yes | |
| 2.25 | EtaleCohomologyFoundations Layer EC.5 (its section on compact support on a curve as a fibre over the henselian local fields) | the layer on main; the section in the AbelianDualityOnTori package, unit F.9 | yes | read: any field, proper `X`, discrete valuation local rings, torsion stalks |
| 2.25 | DefectOfValuedFields §4.1 | yes, main | yes | |
| 2.25 | SchemeAndStackFoundations §2.15 | yes, main | yes | read: `etale_galois_comparison` for every field |
| 3.9 | AbelianDualityOnTori (its section §1.2, clause (a)) | yes, board package | yes | read |
| 3.9 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes, main | yes | remark only |
| 3.9 | EtaleCohomologyFoundations §F.4.1 | yes, main | yes | remark only |
| 4.12 | AbelianDualityOnTori (its sections §§1.1, 1.3 and 2.7) | yes, board package | yes | read: 1.3 (b)–(e), 2.7 (b) |
| 4.12 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (f)) | yes, board package | yes | read: the pocket and the geometric pocket, `φ∘c = c` |
| 4.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | heading confirmed |
| 4.12 | AbelianSchemesAndArithmeticModuli §A0.1 | yes, main | yes | |
| 4.13 | NeronModelsAndHeightsPartII (its sections §§1.1 and 1.6) | yes, board package | yes | read: (b)(iv) with `σ(x)^q = x`; 1.6 for every good group |
| 4.13 | AbelianDualityAndLifting (its section §2.3, the clause on étale multiplication) | yes, open head | yes | read: every `S`, smooth commutative `G`, `n` invertible; form: S01 |
| 4.13 | AbelianDualityOnTori (its sections §§1.3 and 2.7) | yes, board package | yes | read |
| 4.13 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | |
| 4.14 | NeronModelsAndHeightsPartII (its section §1.6) | yes, board package | yes | read |
| 4.15 | FunctionFieldArithmetic §§5.1 and 5.7 | yes, main | yes | remark |
| 4.15 | NeronModelsAndHeightsPartII (its section §1.1) | yes, board package | yes | |
| 4.15 | DeligneWeightsAndPurity §1.10 | yes, main | yes | read: the coefficient form |
| 4.15 | EtaleCohomologyFoundations §§F.4.1, F.4.2, F.4.4, F.4.5 and F.10.2b | yes, main | yes | remark |
| 4.15 | AbelianSchemesAndArithmeticModuli §A3.2 | yes, main | yes | |
| 4.23 | DeligneWeightsAndPurity §§0.10 and 1.10 | yes, main | yes | |
| 4.23 | EtaleCohomologyFoundations §§F.4.1, F.4.5, F.10.1 and F.10.2b | yes, main | yes | |
| 4.23 | AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1 and A6.11 | yes, main | yes | |
| 4.23 | WeightsInEtaleCohomology §2.1 | yes, main | yes | |
| 4.23 | NeronModelsAndHeightsPartII (its sections §§1.1 and 1.6) | yes, board package | yes | |
| 4.23 | AbelianDualityAndLifting (its section §1.1, clause (a3)) | yes, open head | yes | form: S01 |
| 5.16 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (a)) | yes, board package | yes | read: frames, `X ⫽ n` the fibre of `n` |
| 5.17 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clauses (a) and (c)) | yes, board package | yes | read: the two cases of goodness |
| 5.18 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clauses (c)–(i)) | yes, board package | yes | read: point-frame criterion (d), soundness (g) |
| 5.19 | AbelianDualityOnTori (its section §2.7, clause (b)) | yes, board package | yes | read |
| 5.19 | CrystalsAndSyntomicWindowsPartVI (its section §1.1) | yes, board package | yes | |
| 5.20 | CrystalsAndSyntomicWindowsPartVI (its section §1.1) | yes, board package | yes | |
| 5.20 | AbelianDualityOnTori (its section §1.3) | yes, board package | yes | read: clause (d) proves the tame class |
| 5.20 | NeronModelsAndHeightsPartII (its section §1.6) | yes, board package | yes | |
| 5.24 | EtaleCohomologyFoundations §§F.2.5, F.3, F.3.0, F.4.4, F.4.5, F.10.2, F.10.2b and F.10.3 | yes, main | yes | |
| 5.24 | EtaleDualityAndPerverseSheaves §0.6 | yes, main | yes | |
| 5.24 | AbelianSchemesAndArithmeticModuli §§A0.1 and A3.2 | yes, main | yes | |
| 5.24 | DeligneWeightsAndPurity §0.8 | yes, main | yes | |

## The declarations of `Suggested.lean`

The file is unchanged since round 1. I read all 122 lines again and compared each elaborated type
supplied with the package with its README statement; every binder is in the declaration's own
signature.

| declaration | context | README | instances and values | result |
|---|---|---|---|---|
| `Fraction` | `(R : Type*) [CommRing R]` | 1.1(a) | `(1, 1 − X)`: both constant terms `1` | agrees |
| `Fraction.eval` | `{K} [Field K]` | 1.1(a) | `(1, 1 − X)` at `1`: `1/0 = 0`; at `2`: `−1` | agrees |
| `Fraction.IsLead` | `{K} [Field K]` | 1.3(a) | `(1 + X²/3, 1 + 3X²)` over `ℚ`: `m = n = 0`, `P(1)/Q(1) = (4/3)/4`, lead `(0, 1/3)`; `(1, 1 − X)`: `(−1, 1)` | agrees |
| `Fraction.IsLead.valuation_eval_probe` | `{ℓ} [Fact ℓ.Prime]`, `L : Fraction ℚ_[ℓ]` | 1.3(b) | `(1 − 3X, 1)`, `ℓ = 2`: valuation `3` at `m = 1`, `1` for `m ≥ 2`; the fraction of the Check of 5.24 at `ℓ = 2`: `2 − 2 = 0 = v₂(1/3) + 0·m` for `m ≥ 2` | true as typed |
| `ellLength` | `(ℓ : ℕ) (H : Type*)` | Conventions | infinite `H`: `0`; `S₃`: `1` at `2` and at `3` | agrees |
| `ellLength_twoTerm` | `{ℓ} [Fact ℓ.Prime] {ι κ}` with `Fintype`, `DecidableEq`; `m₀` before `d` | 3.22 | `ι` one point, `κ` empty, `F₁ = (1)`: `m − 0 = v(−ℓ^m) − v(1)`; `d = id`, `F₁ = F₂`: `0 = 0`; in general, with `Q^i` the cokernel of `1 − zF_i` (of length `v_i = v_ℓ(det(1 − zF_i))`, killed by `ℓ^n` once `n ≥ v_i`), the fibre of `1 − zF` on the complex modulo `ℓ^n` is `Q ⊕ Q[−1]`, so the two kernels have lengths `len ker(Q¹ → Q²)` and `len coker(Q¹ → Q²)`, of difference `v₁ − v₂`; the bound `v_i ≤ C·m` depends on `F₁`, `F₂` only | true as typed |

Headline theorems of the README: 4.23 (not statable), 3.22 (stated), 5.24 (not statable; its last
equality 1.3(b) stated), 4.15(a) with 5.20(b) (not statable); the module docstring names each with
what the pins lack. Neither theorem follows from one library lemma, and the four definitions are
those the two statements need: no padding.

## The adversarial pass

Statements whose text the repair changed, and the statements I recomputed afresh this round.

| statement | instances | values on each side | result | change |
|---|---|---|---|---|
| 2.25(d), the end fields | `E_v = L_p^g` | an element of `k_p((T))` algebraic over `k_p(T)` has finitely many conjugates under the coefficientwise Frobenius, so its coefficients lie in one finite field: `K^h_v ⊂ L_p^g`; `k_p[T, T⁻¹]` is dense in both | `K^h_v` is a dense henselian subfield of the henselian `E_v`, as the route says | none |
| 2.25(d), constant pocket | `ℤ/ℓ^k` on `𝔾_m ⊗ k_p` | `H⁰`: kernel of the diagonal `= 0`; `H¹`: cokernel of the diagonal `ℤ/ℓ^k`, the Kummer class of `T` restricting to a class of order `ℓ^k` at each end | `0`, `ℤ/ℓ^k` = `H⁰_c`, `H¹_c` | none |
| 2.25 Check, two cuts | `p = 2`, `Z = {1} ∪ {T² + T + 1 = 0}` | ranks `(3, 3)` (Euler characteristic `(2 − 3) − 2 = −3`); `tr(φ, C₂) = 2 + 0`, `tr(φ², C₂) = 4 + 4 + 4`; `−tr C₁ + tr C₂ = 2^r − 1 = 1, 3` | holds | none |
| 2.25(c) | `M[ℓ] = ℓ^(k−1)M` from exactness on `0 → ℓA → A → ℓ^(k−1)A → 0` and `0 → ℓ^(k−1)A → A → ℓA → 0` | fails for `ℤ/ℓ ⊕ ℤ/ℓ²` at `k = 2` (`M[ℓ]` of order `ℓ²`, `ℓM` of order `ℓ`), holds for free modules | the criterion separates | none |
| 2.7(g) remark | `P = 𝔸¹`, `U = 𝔸¹ ∖ {0, 1}`, `R = ℤ/ℓ` | pocket `H¹ = coker(ℤ/ℓ → (ℤ/ℓ)²) = ℤ/ℓ` (restriction of `H¹(U)` injective); target `H¹ = ℤ/ℓ`; `H¹_c(U) = (ℤ/ℓ)²` | the proper-curve form does not apply; the local inputs do | none |
| 2.7(g) chart Check | characteristic `3`, disks `T ↦ X²`, `R = ℤ/2` | `4` against `2`; a regular `g` with `g(X²) = X` cannot exist (even series) | holds | none |
| 3.10(b) | `A = (ℓ)`, `B = (1)`, `u = ℓ`, `v = id`, `n ≥ 2` | `1 − 0 = 1 − 0`; the identity `u∘a = b∘v` rederived from `ϖ^t u(A′x) = ϖ^t B′v(x)` | holds | none |
| 3.22 | `ℤ_ℓ → 0`; `d = id` | `m = m`; `0 = 0`; `2Cm ≤ m²` for `m ≥ 2C` | holds | none |
| 4.23(b), Weil I (1.14.3) | `X = Spec 𝔽_q`, `V_ℓE` | `det(1 − Tσ)⁻¹ = (1 − (a/q)T + T²/q)⁻¹`, sign `(−1)^(0+1)` | agrees with the Check "A point" | none |
| 4.23, the variable | a closed point of degree `d`, `T = p^(1−s)` | `T^d/q_x = p^(d(1−s))/p^d = q_x^(−s)` | the Euler factor is the classical one | none |
| 4.23(b), rank | `X = Spec k ⊔ Spec k`, `A = E ⊔ E × E` | ranks `ℓ^(2n)` and `ℓ^(4n)` | the repaired sentence covers it | none |
| 5.16 Check | `geo = ℤ` in degree `0`, then `1`; `m = 0` | `H¹ = ℤ/ℓ^(m²)`, twist `−ℓ^m`, value `m`; then `−m`; `0` | holds | none |
| 5.17 Check | `ar = geo = ℤ`, `res = Φ = id` | `W = ℤ → ℤ` with zero differential; `H²(W ⫽ n) = ℤ/n`, `H²(ar ⫽ n) = 0` | not good, as stated | none |
| 5.18(d) Check | `U = 0`, `L_v = D_v = ℤ` | `H¹(C) = ℤ²`, the total complex acyclic | `i ≥ 2` needed | none |
| 5.24 Check | `𝔽₃`, `y² = x³ − x`, `ℓ = 2` | four points, `a = 0`; `1 + z²/3 = 4(1 + 2^(m−1) + 2^(2m−2))/3`, `1 + 3z² = 4(1 + 3·2^(m−1) + 3·2^(2m−2))`, both of valuation `2` for `m ≥ 2`; value `0` | holds; lead `(0, 1/3)` | none |
| 5.24 route (3), (4) | universal coefficients at `i = 0, 3` | `H⁰(T ⊗ 𝔽_ℓ) = 0` gives `H¹(T)[ℓ] = 0`; `P¹/im d⁰` torsion-free | holds | none |
| 1.5(b), plausibility | constant `E` | values `#E(𝔽_p)/p` and `#E(𝔽_p)` at `1`, lead `(0, 1/p)` | positive | none |
| Conventions, trace of a fibre | `E` over `𝔽_q` against NeronModelsAndHeightsPartII §1.1(a), (b)(iv) | roots `α⁻¹`, `β⁻¹` of the monic polynomial, trace `a/q` | agrees | none |

## Dependency and section checks

    depcheck: 158 roadmaps, 1048 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3); NeronModelsAndHeights (pull request 9780 at f376c6a)
    sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The section check is clean because it does not read the citations of S01.

## Verified sound

- Declarations read: 6 of 6. Targets read: all 26 sections with every clause, Check and Example, the
  Conventions, the consumers, Provenance, Scope and the contracts (all 1910 lines). Checks tested: 62
  read, those of the table above recomputed this round, none false or vacuous.
- Locators verified this round: Weil I (1.14.1)–(1.14.3) with the printed page 279; in the cached
  files of OAI26lib, the closed terms `GmSign.functionBSD` (from five classes: `Mu.Weil`,
  `FFPoly.Available`, `PicCore.PicVar`, `Finiteness`, `Resolution.Available`), `GmRational.functionBSD`,
  `CellTheory.functionBSD`, `TwistTheory.functionBSD`, `BridgeTheory.functionBSD`,
  `BoundsTheory.functionBSD`, `SkeletonTrace.functionBSD` of the assembly file, `skeleton` of
  BuildSkeleton.lean, `Coast` of Coast.lean, and `estimate`, `cost`, `ratio_value`, `instTwistTheory`
  of Twist.lean. Each is where the README says and states what it says.
- Sibling citations checked: 66 rows above; none missing, none written as if supplied.
- Ownership: the open heads of AbelianDualityAndLifting, AbelianDualityOnToriPartII,
  NeronModelsAndHeights, CrystalsAndSyntomicWindowsPartIII and PartIV and
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII, and the submitted packages of Parts II and IV of
  this family, state none of this roadmap's objects (ghost components, cross-equality, inversion
  cost, trace sums and `IsL`, functors with an operator, the twisted length test); they cite this
  roadmap for them.
- Policy: the pull request changes only the package's folder; `additions.json` is empty and no gap is
  declared; no `set_option`, no `lemma`, no pull-request number, source line number or machine path
  in the README, the Lean file or the manifest; every section has a locator and a *Needs:* line.
- Filed text: 21 sections compared (and the Scope, statuses, Owned elsewhere and Notation paragraphs); departures: none. The route of section 7(e) of the filed text (board issue 45410) through 2.25 is the row `corrected: F04` of the design's repair, kept; the notions the filed text recalls from TransferToTheTorus are stated here as 1.1(a), 1.3(a), 1.26 and 1.27, that roadmap having no design and no place in the merge order. Two parenthetical remarks of filed routes (in section 13, that the formal library also proves multiplication by `ℓ` finite; in section 15(b)(ii), a gloss of "finite-model") are not in the README or the accepted design; neither is a statement of a numbered section, and 4.23(b) says which properties of `V_ℓA` it uses.

## Not verifiable

- The statements of the cited sections of the roadmaps on main other than
  SchemeAndStackFoundations §2.15 and DeligneWeightsAndPurity §1.10 were not read again this round:
  their headings were confirmed and the section check resolves them; round 1 read them on an earlier
  main.
- The proofs of the formal library were not built; its statements were read as text.
- `Suggested.lean` was not elaborated in this pass (no Lean is run here); the elaborated types
  supplied with the package were compared with the README.
- The truth of the class of the sign (1.5(b)) beyond the constant case: it is a class here, proved in
  FunctionFieldLeadingTermsPartIV, whose package is a submission I did not review.

## Source issues

- none

## For the human reviewers

- **Licence.** `Fraction`, `Fraction.eval`, `Fraction.IsLead`, `Fraction.IsLead.valuation_eval_probe` and `ellLength` of `Suggested.lean` agree in body and binder names with `PolyFrac`, `eval`, `IsLead` (LFunctions/Defs.lean), `IsLead.padic` (LFunctions/Padic.lean) and `len` of github.com/openai/math, Apache-2.0.
- **Licence.** OAI26TCD and OAI26lib are unrefereed and machine-written, as the README's References say; maintainers' decision 1 is what places the roadmap in scope.
- **Order.** Four suppliers (NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori) exist only on the board; the section check cannot read their citations until they reach the roadmap repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "88c375031fecd37b150d6bd31a4ea505b5e17982", "job": "RT-FunctionFieldLeadingTerms~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

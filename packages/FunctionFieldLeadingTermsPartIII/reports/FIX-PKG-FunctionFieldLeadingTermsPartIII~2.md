# FIX-PKG-FunctionFieldLeadingTermsPartIII~2

Repair of the package after the review REV-PKG-FunctionFieldLeadingTermsPartIII (round 2). The
review has one blocking P1 finding (F01), two P2 findings (F02, F03), four small corrections (C01–C04)
and two format notes (N01, N02). The review calls F01–F03 "R01–R03" in places; the ids below are its
F-ids. Files changed: `README.md` and this report. `Suggested.lean`, `metadata.toml`, `sources.toml`,
`design/plan.json`, `additions.json` and `additions/` are unchanged.

## F01 (P1) — applied

Old → new: each citation of FunctionFieldLeadingTermsPartII §1.26 now cites FunctionFieldLeadingTerms
§1.27: clause (a) for the family and clause (b) for the generic arrows and the duality by `P_η`. This
covers the Summary, the Conventions (twice), the Names paragraph, the opening and closing paragraphs of
3.10, 3.10's line of needs, the Layer 3 Dependencies, the Scope and the contracts. The contract
paragraph moves to the FunctionFieldLeadingTerms subsection. The Summary now says that Part II
supplies the arithmetic and depth packages.

Evidence. The FunctionFieldLeadingTerms package (board PR #48368 at c99fcde) has "1.27 Families over
windows":
- clause (a): families over a window of any base and over the window of the line;
- clause (b): the unique cartesian arrows `a_η`, `d_η` and the duality by `P_η`;
- Checks: the zero family and `E × 𝕋_p`.

The FunctionFieldLeadingTermsPartII package head (#48502 at a6e2542) has 1.1–1.5 and 1.23 in Layer 1
and no 1.26. Its Conventions define "a family over the torus window" as a family in the sense of
FunctionFieldLeadingTerms §1.27, clause (a).

Pattern repair. 1.27(a) gives `A_η`, `D_η` as commutative groups over `K`. So 3.10's opening no longer
says "abelian varieties `A_η`, `D_η`" as data. It now says that, by clause (b), they are the generic
fibres of `A` and `D`, abelian varieties in duality by `P_η`.

## F02 (P2) — applied

Old → new:
- 3.10(a) no longer defines L-fractions. It recalls `IsL(p, A, L)` of FunctionFieldLeadingTerms §1.26(a)
  for the scheme `𝕋_p`, says that the points are the morphisms `Spec 𝔽_(p^n) → 𝕋_p`, and adds the
  cross-equality of two L-fractions from §1.26(b).
- Conventions: "L-fractions are those of FunctionFieldLeadingTerms §1.26(a), recalled in 3.10(a)".
- "L-fractions" is deleted from the owned list, and "families over a window of any base, L-fractions"
  from the two TransferToTheTorus sentences.
- §§1.26 and 1.27 are added to the Layer 3 Dependencies and to the FunctionFieldLeadingTerms contract.
  The line of needs of 3.10 reaches them through its pointer (F03).
- `IsL(p, A, L)` is listed in the Names paragraph as notation.

`KT(f)` and the torus class stay stated in 3.10(b), (c).

## F03 (P2) — applied differently

What changed:
- Every citation of a supplier that the section check can read now carries its sign, on every line of
  needs and in the three Dependencies paragraphs. These suppliers are CrystalsAndSyntomicWindows (which
  has had content PR #9840 since the review), CrystalsAndSyntomicWindowsPartIII, IV, V and VI,
  NeronModelsAndHeights, NeronModelsAndHeightsPartII, AbelianDualityOnTori and
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII.
- Four suppliers are board packages only: FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII,
  CrystalsAndSyntomicWindowsPartVII and AbelianDualityAndLiftingPartII. Their sections are cited with
  the sign, section by section, in the layer's Dependencies paragraph. On the line of needs they appear
  only through a pointer that names the roadmaps: "and the sections of … that the Dependencies of this
  layer list for this section".
- A new Conventions bullet, "Citations on the lines of needs", states this form.

Why not the sign everywhere. A scratch copy that also signs those four suppliers on the lines of needs
gives `sections: 34 finding(s)`:
- 33 lines of `UNRESOLVED: … no roadmap has that name`: FunctionFieldLeadingTerms 22,
  FunctionFieldLeadingTermsPartII 4, CrystalsAndSyntomicWindowsPartVII 3, AbelianDualityAndLiftingPartII 4;
- one line for `§RD.6.100` (C01).

The brief makes each such line a blocking defect. The final form gives 0 findings. It is read against
the heads of 9 roadmaps (the review's run read 4). The Dependencies paragraphs carry the signed
sections of all 14 suppliers. The worker's `depgraph.supplier_edges` finds the same 14 supplier
roadmaps in the README before and after the change.

## C01 (small correction) — applied differently

The Layer 2 Dependencies now cite PadicDifferentialEquationsAndRigidCohomology §RD.6.100. On 2.6's line
of needs the id gave `UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartIII/README.md:660:
PadicDifferentialEquationsAndRigidCohomology §RD.6.100: not in the README`, because the section check
applies no supplier additions. That line therefore keeps "Layer RD.6 (its section on Dwork's trace
formula for Laurent polynomials on windows)". The route and the contract keep §RD.6.100. The port
applies the unit; the id can replace the layer form on that line then.

## C02 (small correction) — applied in part

Applied:
- 3.10's closing paragraph now says that the statement over a window of any base with its class, and
  the transfer to every base, are outside this roadmap and that TransferToTheTorus plans them (it has
  only a triage, which lists them in its Layer 1).
- The Scope entry says "TransferToTheTorus plans …".

Not applied: "until it exists nobody states them". That is a claim about the whole repository, which
the README rules exclude: it is false the day another roadmap states them, and a reader cannot check
it.

## Small corrections and notes applied without dispute

- **C04.** The two comparisons of 2.5 move from (a) and (b) into its Counterparts paragraph: `θ` is a
  Dwork operator (§RD.6.6) and `fred` is the Fredholm determinant (§RD.6.5). They are marked as used by
  no statement of the layer. The contract now reads "as counterparts in 2.5". This is the review's
  second option. It matches the filed §5, whose Needs is "§4" alone, and it keeps 2.5 independent of
  Layer RD.6.
- **C03.** The Conventions and the Tau Ceti contract now say that `relativeCoordinates` gives the
  coordinates for complexes of modules over a ring, here `ℤ`-modules, as CrystalsAndSyntomicWindowsPartVI
  §0.8(a) does. At the pin, `relativeCoordinates` takes
  `K L : CochainComplex (ModuleCat R) ℤ` (TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/Relative.lean:49–55).
  `mapOfHomotopy` and `acyclic_mappingCocone_id` are stated for preadditive and abelian categories and
  need no change.
- **N01.** "filed `§§…`" became "the family's `§§…`", and "The filing's citations" became "The family's
  citations". "(written `X/n` in the filing)" is deleted.
- **N02.** The locator now reads "fiber.Triple.left, fiber.Triple.right, fiber.Triple.seq,
  fiber.triple". `fiber.Triple` is a namespace (OAI26lib Cart.lean at 25d68c0, extraction lines 546–572).
  The lemma `triple` is at extraction line 575.

## Question for the author (from the review)

The AbelianDualityAndLiftingPartII package head (#48255 at 01471a9) keeps the ids and statements used
here:
- §1.2(e), "Existence", with the class (UV);
- §3.5(e), "(H2): models", with the class (Mod);
- §3.9, "Models over henselian pairs `(R, pR)`".

## Checks

- **Elaboration.** `lake env lean` on Suggested.lean, run from the content checkout, gives two
  warnings, both `declaration uses 'sorry'` (lines 59 and 90), and nothing else. The file is unchanged.
- **`#check @name`.** A scratch copy with `#check @` for `windowMatrix`, `dwork_trace_formula_window`,
  `Readout` and `readouts_at_every_prime` elaborates. Every binder and hypothesis is explicit, and the
  types agree with README 2.6(a), 3.9(b) and 3.9(e). Nothing changed.
- **Section check** (`gate --sections`):
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartVI (#9837 at 9fd16aa); NeronModelsAndHeightsPartII (#9835 at ec8eeec); CrystalsAndSyntomicWindows (#9840 at fb184d9); AbelianDualityOnTori (#9832 at 3f6cbd8); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); CrystalsAndSyntomicWindowsPartV (#9838 at 2fbda04); NeronModelsAndHeights (#9780 at 2acd001); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173)
  sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 164 roadmaps, 1103 edges, 0
  problem(s)`. There is no UPWARD, CYCLE or moved line.
- **`roadmaps resolve`.** It lists the same 5 leads as before. Four are the board packages
  FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindowsPartVII and
  AbelianDualityAndLiftingPartII, which I opened at their package heads. The fifth is §RD.6.100, this
  package's addition. Lean names found nowhere: none.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.10 | FunctionFieldLeadingTerms §1.27 | yes (package, c99fcde) | yes | (a) families over a window, of the line over `𝔽_p` with open `𝕋_p`; (b) `a_η`, `d_η`, duality by `P_η` |
| 3.10 | FunctionFieldLeadingTerms §1.26 | yes (package, c99fcde) | yes | (a) `IsL(p, A, L)` for a commutative group over any scheme; (b) cross-equality |
| 2.5 (counterparts) | PadicDifferentialEquationsAndRigidCohomology §§RD.6.5 and RD.6.6 | yes (main) | yes | Fredholm determinants of nuclear operators; Dwork operators |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology §RD.6.100 (Dependencies) | as this package's unit | yes | the case `n = 1` |
| 2.5–2.8, 3.10 | CrystalsAndSyntomicWindows §1.1 | yes (now PR #9840 at fb184d9) | yes | clauses (b)–(f), (j)–(l) present at that head |

The other signed citations are the review's table rows with the sign added. The section check read
them against the heads listed above and resolved every one.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.10 opening (family via FunctionFieldLeadingTerms §1.27) | zero family; `E × 𝕋_p` | zero: `A = D = 𝕋_p`, `A_η = D_η = Spec K`, `N = M = ℙ¹`, generic fibre of the zero scheme is the zero variety, self-dual; `E × 𝕋_p`: `N = E × ℙ¹`, `A_η = E ⊗ K` | both are families with abelian generic fibres in duality; agrees with the Checks of 3.10 and of §1.27 | `A_η`, `D_η` given as commutative groups, abelian by (b) |
| 3.10(a) (`IsL` recalled) | `p = 2`, `y² + xy = x³ + x² + 1`, `n = 1`; `n = 2`; zero scheme | `𝕋₂(𝔽₂) = {T = 1}`: trace sum `a/p = 1/2`; `gh₁(1 − X/2 + X²/2, 1 − X + 2X²) = −1/2 − (−1) = 1/2`; `n = 2`: 3 morphisms `Spec 𝔽₄ → 𝕋₂` against 2 closed points of degree dividing 2; zero: every `gh_n = 0`, so `L ~ 1` | morphisms, not closed points; lead `(0, 1)` for zero | added "(the morphisms …)" and §1.26(b) |
| 3.10 closing paragraph | the TransferToTheTorus triage; FunctionFieldLeadingTerms §§1.26, 1.27 | TransferToTheTorus Layer 1 lists `KT(f)`, the torus and transfer classes; §1.26 is over any scheme `U`; §1.27 is over any window of any base | true | rewritten (F01, F02, C02) |
| Conventions, fibre coordinates (C03) | `X = ℤ` in degree 0; `fib(0 → ℤ)` | `d(x) = (0, n·x)`, so `H¹(X ⫽ n) = ℤ/n`; `δ(1) = (0, −1) = −1` | witness unchanged; `AddCommGrpCat ≃ ModuleCat ℤ` | wording only |
| Conventions, L-fractions | `L = (1, 1 − aX)` | `X·L′/L = aX/(1 − aX)`, so `gh_d = a^d` | witness holds | citation |
| 2.5(a), (b) with the comparisons moved | `p = 2`, `V = T`, `M = 2` | window `{−1, 0, 1}`; entries at `(1, 0)` and `(−1, −1)`; `det(1 − X·W) = 1 − X` | definitions unchanged; Check holds | moved (C04) |
| Lines of needs, 3.10 and 3.12 | section-by-section union against the old lines | 3.10: 4 own, 9 signed roadmaps, 4 by pointer (FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16, 5.20; FunctionFieldLeadingTermsPartII §§3.9, 4.13; CrystalsAndSyntomicWindowsPartVII §§1.1, 3.7; AbelianDualityAndLiftingPartII §§1.2, 3.5); 3.12: every old item present | nothing dropped; §1.26 added | form (F03) |
| Lines of needs, 1.2–3.9 | old against new item lists | 1.2: FunctionFieldLeadingTerms §5.16; 2.4: §§1.1, 3.10; 2.5, 2.7, 3.9: §3.10; 2.6: §§1.1, 1.2; 2.8: §1.3, all listed in the Dependencies | nothing dropped | form (F03) |

## Notes for the maintainer

- At the port, 2.6's line of needs can cite PadicDifferentialEquationsAndRigidCohomology §RD.6.100 in
  place of the layer form.
- When FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindowsPartVII
  and AbelianDualityAndLiftingPartII gain roadmap pull requests, sign their sections on the lines of
  needs (from the Dependencies paragraphs) and drop the Conventions bullet "Citations on the lines of
  needs".
- The FunctionFieldLeadingTerms package's Downstream consumers entry for this roadmap does not name
  §§1.26 and 1.27, which this roadmap now uses. Align it at that roadmap's port.
- No id of this roadmap changed, and no name another roadmap cites was changed or removed.

## Beyond the filed text

- The Conventions bullet on the form of citations on the lines of needs.
- In 3.10(a), the cross-equality of two L-fractions (FunctionFieldLeadingTerms §1.26(b)).
- In 3.10's opening, the identification of `A_η`, `D_η` with the generic fibres (FunctionFieldLeadingTerms
  §1.27(b)).

## Filed text

| Filed section (board issue #45412) | In the roadmap | Row |
| --- | --- | --- |
| §10, its citations TransferToTheTorus §1(a), (c) (families, L-fractions) | 3.10 opening and 3.10(a); Conventions | cited: FunctionFieldLeadingTerms §§1.27(a) and 1.26(a). The board placed that text there: FunctionFieldLeadingTerms states the fractions, trace sums and families that the filed text recalls from TransferToTheTorus, because that roadmap is later. The citation follows the text to its name (F01, F02) |
| §10, its citations TransferToTheTorus §1(d), (e) (`KT(f)`, the torus class) | 3.10(b), (c) | same as the package (stated here for the window of the line); the closing sentence now says that TransferToTheTorus plans the general forms |
| §10, "TransferToTheTorus §1(f)" (the transfer) | 3.10's closing paragraph, Scope | reworded: outside this roadmap, planned by TransferToTheTorus |
| §5(a), (b), the parentheticals on PDERC §§RD.6.6 and RD.6.5 | 2.5, Counterparts paragraph | moved (C04); content unchanged, a remark as the filed Needs of §5 treats it |
| Conventions (fibres; the name `X/n`) | Conventions | reworded (C03, N01); the objects are unchanged |

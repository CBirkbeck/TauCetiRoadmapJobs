<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48656#issuecomment-8154739421 -->
Review (claude) of 7306c5d

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources (eleven sampled sections against the statements and docstrings of OAI26lib, four passages of OAI26TCD, one of Dwo62), none shared beyond forced terms (longest shared run six words, "the rank and leading coefficient formulas"); largest share OAI26lib, 11 of 12 locator blocks of the numbered sections; contents compared with OAI26lib's module list (it has no table of contents): independent, LeadingCoefficient is split between Layers 1 and 3, DworkTrace is Layer 2, and the needs 1.2→1.1, 2.5→2.4, 2.6→2.5, 2.7→1.2 and 2.5, 2.8→2.4–2.7, 3.9→Layer 1, 3.10→1.2, 2.6, 2.8, 3.9 force the order. KT03 was not read (uncertified in the manifest).

**Research link:** 3.10 is the torus input to the function-field Birch–Swinnerton-Dyer formula of OpenAI (2026), OAI26TCD §§1.1, 13.2, 13.4, carried by OAI26lib's assembly; Kato–Trihan (2003) is the published conditional theorem named there; Dwork (1962), §2, is the background of the window Fredholm polynomials. Rests on the texts opened and on the README's provenance section.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry, feeding BSD. Dwork's venue, Publications Mathématiques IHÉS 12 (1962), was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was verified in OAI26TCD. The lowest ingredients are native finite-group, matrix and p-adic algebra.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The families of 3.10 are cited from FunctionFieldLeadingTermsPartII §1.26, a section that roadmap's package does not have

   Everything in 3.10 and 3.12 is a statement about "a family over the torus window", and the README takes that notion from FunctionFieldLeadingTermsPartII §1.26 in ten places: the Summary's sentence on what Part II supplies (line 41), the Conventions (lines 70 and 80), the Names paragraph (line 147), the opening and the closing paragraph of 3.10 (lines 925 and 951), the `*Needs:*` line of 3.10 (line 1014), the Dependencies of Layer 3 (line 1108), the scope list (line 1196) and the supplier contract (lines 1284–1286). An implementer who opens Part II finds no such section, so the object the two headline statements of Layer 3 quantify over has no source.

   How I know. The package of FunctionFieldLeadingTermsPartII on the board (its package commit and the repair after it, both earlier than this package) has, in Layer 1, the sections 1.1–1.5 and 1.23 and no 1.26. Its Conventions say that a family over the torus window "is a family over the window of the line over `𝔽_p` in the sense of FunctionFieldLeadingTerms §1.27, clause (a)", with the generic arrows and the duality of `A_η`, `D_η` by `P_η` from clause (b) of the same section. Section 1.26 exists only in Part II's design, which is the text this package was written against. In the package of FunctionFieldLeadingTerms the section is there: "1.27 Families over windows", clause (a) the families over a window of any base and over the window of the line, clause (b) the unique Cartesian arrows `a_η`, `d_η` and the generic triple. This is also a departure from the filed text (board issue 45412, §10), whose citation of TransferToTheTorus §1(a) follows that text to the name the board gave it, FunctionFieldLeadingTerms §1.27, and not to another roadmap.

   The smallest change: replace each citation of FunctionFieldLeadingTermsPartII §1.26 by FunctionFieldLeadingTerms §1.27 (clause (a) for the family, clause (b) for the generic arrows and the duality by `P_η`), move the contract paragraph for families from the Part II subsection to the FunctionFieldLeadingTerms subsection of the supplier contracts, and correct the Summary's clause on what Part II supplies (the arithmetic and depth packages; the families come from Part I). I checked the replacement on the uses: the zero family and the constant elliptic curve of the Checks of 3.10 are the two Checks of FunctionFieldLeadingTerms §1.27.

2. **F02** (P2) L-fractions are defined and owned here, but FunctionFieldLeadingTerms §1.26 already states them, for every scheme

   3.10(a) defines an L-fraction of `A`; the Conventions say "L-fractions are defined in 3.10" (line 121); the scope section lists L-fractions among what "this roadmap owns" (lines 1178–1179); and both 3.10 (lines 948–951) and the scope list (lines 1187–1189) say that families over a window of any base and L-fractions "belong in TransferToTheTorus". A reader concludes that no roadmap before this one states these notions in general. That is not so, and the same predicate then has two owners in one family of roadmaps.

   How I know. FunctionFieldLeadingTerms, earlier in the merge order, has "1.26 Trace sums and L-fractions": for a scheme `U`, a commutative group `A` over `U` and a prime `p`, a fraction `L` over `ℚ` is an L-fraction of `A` for `p`, written `IsL(p, A, L)`, if `gh_n(L)` is the trace sum of `A` over the field with `p^n` elements for every `n > 0`; clause (b) proves that two L-fractions are cross-equal. At `U = 𝕋_p` this is word for word the predicate of 3.10(a), and it is the predicate in which FunctionFieldLeadingTerms §1.5(a), §1.5(b) and §5.20(a), all cited by 3.10, are stated. Families over a window of any base are its §1.27 (R01). So of the five things the README hands to TransferToTheTorus, two are already stated by a supplier, in the generality the README says is missing.

   The smallest change: in 3.10(a), recall the L-fraction as that of FunctionFieldLeadingTerms §1.26(a) instead of defining it (the sentence on the incomplete L-function can stay as the reading of it); in the Conventions write "L-fractions are those of FunctionFieldLeadingTerms §1.26"; delete "L-fractions" from the owned list and "families over a window of any base, L-fractions" from the two TransferToTheTorus sentences; add §§1.26 and 1.27 to the `*Needs:*` line of 3.10, to the Dependencies of Layer 3 and to the FunctionFieldLeadingTerms contract. `KT(f)` and the torus class, which no supplier states, stay in 3.10(b), (c). Tested on the Check of 3.10: the fraction `(1 − (a/p)X + X²/p, 1 − aX + pX²)` of the constant curve is the one the Checks of FunctionFieldLeadingTerms §§1.26 and 1.5 compute, with the same lead `(0, 1/p)`.

3. **F03** (P2) The `*Needs:*` lines and the Dependencies paragraphs write 114 supplier sections without a section sign, and the tools read none of them

   The project schedules work and builds the merge order from these lines. Here most supplier sections are written as a roadmap's name and a bare number ("FunctionFieldLeadingTerms 5.16", "CrystalsAndSyntomicWindowsPartVI 0.8", "AbelianDualityOnTori 2.6"), while a few carry the sign ("CrystalsAndSyntomicWindowsPartIV §3.4", "NeronModelsAndHeights §§1.1 and 3.4"). Only the signed ones are read, so the clean result of the two mechanical checks below says nothing about the others: R01 is one of the citations they never saw.

   How I know. I ran both checks on the README as it stands and on a copy in which the only change was the sign added before each bare number (58 on the `*Needs:*` lines, 56 in the Dependencies paragraphs). As it stands, the section check reads the citations of four roadmaps (CrystalsAndSyntomicWindowsPartIII, PartIV, NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII), exactly the four written with a sign, and the dependency check counts 162 roadmaps and 1089 edges. With the signs, the section check reads eight roadmaps (CrystalsAndSyntomicWindowsPartV and PartVI, NeronModelsAndHeightsPartII and AbelianDualityOnTori are added, and their cited sections resolve), and the dependency check counts 163 roadmaps and 1097 edges: eight supplier edges and one supplier were invisible. The same copy also shows what the form was hiding: the section check then reports 37 citations of FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVII and AbelianDualityAndLiftingPartII as naming no roadmap, because those five are packages on the board and not yet pull requests. That is the state of the suppliers, which the port orders; it is not a reason to write the citations so that nothing reads them.

   The smallest change: on every `*Needs:*` line and in the three Dependencies paragraphs write each supplier section with the roadmap's full name and the sign, `FunctionFieldLeadingTerms §§1.1 and 3.10`, `CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1`, and so on (lines 264, 299, 337–338, 395, 488, 557, 647–648, 724–725, 782–783, 908–909, 1014–1022, 1084–1088, and the paragraphs at 421–426, 810–821 and 1105–1125).

**Summary.** The package needs changes, on its supplier citations and not on its mathematics: every statement, Check and worked example I recomputed is correct, the Lean file elaborates with `sorry` as its only warning, and the sampled locators hold. Three findings block: the families of 3.10 are cited from a section of FunctionFieldLeadingTermsPartII that its package does not have (they are FunctionFieldLeadingTerms §1.27); L-fractions are defined and owned here although FunctionFieldLeadingTerms §1.26 states them; and the `*Needs:*` lines write most supplier sections without a section sign, a form in which the tools read none of them. There are four small corrections and two format notes, none blocking.

Source independence: 16 passages compared with 3 sources (eleven sampled sections against the statements and docstrings of OAI26lib, four passages of OAI26TCD, one of Dwo62), none shared beyond forced terms (longest shared run six words, "the rank and leading coefficient formulas"); largest share OAI26lib, 11 of 12 locator blocks of the numbered sections; contents compared with OAI26lib's module list (it has no table of contents): independent, LeadingCoefficient is split between Layers 1 and 3, DworkTrace is Layer 2, and the needs 1.2→1.1, 2.5→2.4, 2.6→2.5, 2.7→1.2 and 2.5, 2.8→2.4–2.7, 3.9→Layer 1, 3.10→1.2, 2.6, 2.8, 3.9 force the order. KT03 was not read (uncertified in the manifest).

Research link: 3.10 is the torus input to the function-field Birch–Swinnerton-Dyer formula of OpenAI (2026), OAI26TCD §§1.1, 13.2, 13.4, carried by OAI26lib's assembly; Kato–Trihan (2003) is the published conditional theorem named there; Dwork (1962), §2, is the background of the window Fredholm polynomials. Rests on the texts opened and on the README's provenance section.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry, feeding BSD. Dwork's venue, Publications Mathématiques IHÉS 12 (1962), was read; Kato–Trihan's Inventiones Mathematicae 153 (2003) citation was verified in OAI26TCD. The lowest ingredients are native finite-group, matrix and p-adic algebra.

## C01 — The `*Needs:*` line of 2.6 cites a whole layer of the supplier where the route cites one section

The route of 2.6(a) uses PadicDifferentialEquationsAndRigidCohomology §RD.6.100, the section this package adds, and the supplier contract names it by that id; but the `*Needs:*` line (line 648) and the Dependencies of Layer 2 (line 816) say "Layer RD.6 (its section on Dwork's trace formula for Laurent polynomials)". Read mechanically, 2.6 then waits on all of Layer RD.6, ninety-nine sections of rigid cohomology, of which it uses one statement about Laurent polynomials over a ring. Write `PadicDifferentialEquationsAndRigidCohomology §RD.6.100` in both places, as the route and the contract do.

## C02 — TransferToTheTorus is named as the owner of the general statements, but it is a target on the board with no design

After R02, three things remain handed to TransferToTheTorus (3.10, lines 948–951; scope, lines 1187–1189): the statement over a window of any base, the torus class in general and the transfer to every base. The README says they "belong in" that roadmap and lists it among the "named roadmaps" it leaves things to. TransferToTheTorus is neither on main, nor an open pull request, nor a package: the board holds only its triage, and it is not in the merge order. Say that these are outside this roadmap and planned for TransferToTheTorus, and that until it exists nobody states them; the Summary's "through TransferToTheTorus" is the filed end goal and can stay.

## C03 — The Conventions read the fibre "in the relative coordinates of" a Tau Ceti declaration that is stated for complexes of modules, not for the complexes the Conventions fix

The Conventions (lines 92–96) fix complexes as `CochainComplex AddCommGrpCat ℤ` and read the fibre in the coordinates of `CochainComplex.mappingCocone.relativeCoordinates`. At the pin that declaration (TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/Relative.lean) is a linear equivalence `(mappingCocone f).X p ≃ₗ[R] K.X p × L.X q` for `K L : CochainComplex (ModuleCat R) ℤ`; it does not apply to a complex in `AddCommGrpCat` as written. The mathematics is unaffected (the formula `d(x, y) = (dx, f x − dy)` is the one I recomputed in 1.1(d) and 1.1(g)). Say "the coordinates that Tau Ceti's `relativeCoordinates` gives for complexes of modules, here for `ℤ`-modules", as CrystalsAndSyntomicWindowsPartVI §0.8(a) does.

## C04 — 2.5 uses two sections of PadicDifferentialEquationsAndRigidCohomology that its `*Needs:*` line does not list

2.5(a) says that for an overconvergent `V` the operator `θ = ψ∘U` is a Dwork operator in the sense of §RD.6.6, and 2.5(b) that `fred` is the Fredholm determinant of §RD.6.5 for a finite matrix; the `*Needs:*` line (line 557) and the Dependencies of Layer 2 name neither. I checked both claims (the identity `θ(σ(a)w) = aθ(w)` and the finite-dimensional Check of §RD.6.5), so only the list is incomplete. Either add `PadicDifferentialEquationsAndRigidCohomology §§RD.6.5 and RD.6.6`, or move the two comparisons to the "Counterparts" paragraph that already follows the section, where they are remarks and not needs.

## N01 — The Conventions speak of "the filing"

"written `X/n` in the filing" (line 99), "filed `§§1–3, …`" (lines 69–76), "The filing's citations of the first section of TransferToTheTorus" (line 77): a reader a year from now has no filing. The numbering paragraph can say "the other parts cite this part as `§N(x)`" without it.

## N02 — One locator names a namespace as a declaration

In 1.1(d)–(f), "Cart.lean: fiber.Triple, fiber.triple": the file has the lemma `triple` and a namespace `Triple`; there is no declaration `fiber.Triple`.

## Questions for the author

- The package of AbelianDualityAndLiftingPartII could not be opened here (only its accepted design is in the checkout I had). Do §§1.2(e), 3.5(e) and 3.9 keep their ids and statements in its package? In the design they state what 3.10 and 3.12 use.

## Supplier citations

Read at: FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartV, CrystalsAndSyntomicWindowsPartVII at their packages on the board; CrystalsAndSyntomicWindowsPartIII, PartIV, PartVI, NeronModelsAndHeights, NeronModelsAndHeightsPartII, AbelianDualityOnTori, DivisorClassesOnSurfacesOverFiniteFieldsPartIII at the heads of their open pull requests; AbelianDualityAndLiftingPartII at its accepted design; PadicDifferentialEquationsAndRigidCohomology on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(d)–(f) | CrystalsAndSyntomicWindowsPartVI 0.8 | yes | yes | (a) fibres, sign of `δ`, maps of fibres |
| 1.1(g) | CrystalsAndSyntomicWindowsPartVI 0.8 | yes | yes | (a), (b) |
| 1.1(g) | CrystalsAndSyntomicWindowsPartVI 1.1 | yes | yes | (a) frames, (b) `cupMod`, `cup` |
| 1.2 | FunctionFieldLeadingTerms 5.16 | yes | yes | tame, twist, probe `1 + ℓ^m`, the test; the quoted formula agrees |
| 1.2 | CrystalsAndSyntomicWindowsPartVI 0.8 | yes | yes | exchange of the two fibres |
| 1.2 | CrystalsAndSyntomicWindowsPartVI 1.1 | yes | yes | frames |
| 1.3 | NeronModelsAndHeightsPartII 3.3 | yes | yes | (d) bases modulo torsion |
| 2.4 | FunctionFieldLeadingTerms 1.1 | yes | yes | (b) Newton's recurrence `(n+1)s_(n+1) = Σ gh_(i+1) s_j` |
| 2.4 | FunctionFieldLeadingTerms 3.10 | yes | yes | (a) inversion cost |
| 2.5 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (k) window `−j < i < j` |
| 2.5 | FunctionFieldLeadingTerms 3.10 | yes | yes | inversion cost |
| 2.6 | FunctionFieldLeadingTerms 1.1 | yes | yes | (b) ghosts add, change sign under inverses |
| 2.6 | FunctionFieldLeadingTerms 1.2 | yes | yes | `gh_n(Det(A)) = −tr(A^n)` |
| 2.6 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (c), (d), (e), (j) |
| 2.6 | PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (its section on Dwork's trace formula for Laurent polynomials) | yes, as the unit this package adds (RD.6.100, the next id after RD.6.99 on main) | yes | C01: cite the section |
| 2.7 | FunctionFieldLeadingTerms 3.10 | yes | yes | (b) the length of a square |
| 2.7 | CrystalsAndSyntomicWindowsPartVI 2.3 | yes | yes | (b) squares |
| 2.7 | CrystalsAndSyntomicWindowsPartVI 3.6 | yes | yes | (d) the window comparison relation |
| 2.7 | CrystalsAndSyntomicWindowsPartVI 0.8 | yes | yes | fibres |
| 2.7 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (f)(iv)–(vi); (vi) asks `m ≥ 1`, as 2.7(c) does |
| 2.8 | FunctionFieldLeadingTerms 1.3 | yes | yes | (c) the growth bound `v ≤ C·m` |
| 2.8 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (j) common support, (l) `E = diag(1, p)` |
| 2.8 | CrystalsAndSyntomicWindowsPartVI 3.6 | yes | yes | (d) |
| 3.9 | FunctionFieldLeadingTerms 3.10 | yes | yes | (a) `len ker(A mod ℓ^n) = v_ℓ(det A)` |
| 3.9 | CrystalsAndSyntomicWindowsPartVI 1.1 | yes | yes | (a), (b) |
| 3.9 | AbelianDualityOnTori 2.6 | yes | yes | (b) `Splits`, with the two clauses used |
| 3.10 | FunctionFieldLeadingTermsPartII 1.26 | **no** | — | R01: it is FunctionFieldLeadingTerms §1.27 |
| 3.10 | FunctionFieldLeadingTerms 1.1 | yes | yes | fractions |
| 3.10 | FunctionFieldLeadingTerms 1.3 | yes | yes | (a) leads, (b) `v_ℓ(L(1+ℓ^m)) = v_ℓ(a) + r·m` |
| 3.10 | FunctionFieldLeadingTerms 1.5 | yes | yes | (a), (b); stated with `IsL` of its §1.26 (R02) |
| 3.10 | FunctionFieldLeadingTerms 3.10 | yes | yes | |
| 3.10 | FunctionFieldLeadingTerms 5.16 | yes | yes | |
| 3.10 | FunctionFieldLeadingTerms 5.20 | yes | yes | (a) |
| 3.10 | FunctionFieldLeadingTermsPartII 3.9 | yes | yes | (a), (b) |
| 3.10 | FunctionFieldLeadingTermsPartII 4.13 | yes | yes | (a) `Good`, `#Q`, (b) the depth package |
| 3.10 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (b) principal ideal domain |
| 3.10 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (g), (h) |
| 3.10 | CrystalsAndSyntomicWindowsPartV 2.2 | yes | yes | (e), "given the six inputs" |
| 3.10 | CrystalsAndSyntomicWindowsPartVI 1.1 | yes | yes | (h) the frame of a condition |
| 3.10 | CrystalsAndSyntomicWindowsPartVI 3.6 | yes | yes | (d) |
| 3.10 | CrystalsAndSyntomicWindowsPartVI 3.7 | yes | yes | (e) |
| 3.10 | CrystalsAndSyntomicWindowsPartVII 1.1 | yes | yes | (h) `deep_b(j)` |
| 3.10 | CrystalsAndSyntomicWindowsPartVII 3.7 | yes | yes | (e) |
| 3.10 | AbelianDualityAndLiftingPartII 1.2 | yes (design) | yes | (e), (UV) |
| 3.10 | AbelianDualityAndLiftingPartII 3.5 | yes (design) | yes | (e) models |
| 3.10 | AbelianDualityOnTori 2.6 | yes | yes | (b) |
| 3.10 | NeronModelsAndHeights §§1.1 and 3.4 | yes | yes | 1.1(b) the line; 3.4(c) volumes, Check `16/3` |
| 3.10 | NeronModelsAndHeightsPartII 1.1 | yes | yes | the trace of the geometric Frobenius polynomial |
| 3.10 | NeronModelsAndHeightsPartII 3.3 | yes | yes | (b) heights, (d) regulators |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 | yes | yes | `Ш`; 2.3(a)–(c), Check of the constant curve |
| 3.12 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | weak universality, instance with no class argument |
| 3.12 | CrystalsAndSyntomicWindowsPartIV §3.4 | yes | yes | (h) |
| 3.12 | CrystalsAndSyntomicWindowsPartV 2.2 | yes | yes | (e) |
| 3.12 | CrystalsAndSyntomicWindowsPartVI 3.7 | yes | yes | (g), `C = a + 2b + 2` |
| 3.12 | CrystalsAndSyntomicWindowsPartVII 3.7 | yes | yes | (e) |
| 3.12 | AbelianDualityAndLiftingPartII 1.2 | yes (design) | yes | (e): "no class argument is used" |
| 3.12 | AbelianDualityAndLiftingPartII 3.9 | yes (design) | yes | (Mod) "with no named class" |
| 3.12 | FunctionFieldLeadingTermsPartII 3.12 | yes | yes | (b) |
| 3.12 | FunctionFieldLeadingTermsPartII 4.21 | yes | yes | (b) |
| 3.12 | FunctionFieldLeadingTerms 1.3 | yes | yes | (a): `a ≠ 0` |
| 3.12 | FunctionFieldLeadingTerms 2.7 | yes | yes | (e) and its route |
| 3.12 | FunctionFieldLeadingTerms 2.25 | yes | yes | cells of a cut of the torus |
| 3.12 | FunctionFieldLeadingTerms 4.23 | yes | yes | (d) |
| 3.12 | FunctionFieldLeadingTerms 5.20 | yes | yes | (c) |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | yes | yes | (a) |
| RD.6.100 (the addition) | PadicDifferentialEquationsAndRigidCohomology §RD.6.6 | yes | yes | the identity `θ(σ(a)v) = a·θ(v)` |

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b) probe length | `m = 5`, `t = 1`, `G = ℤ/ℓ⁶`; the pair `(ι, id)`; `(m, t) = (3, 1)`, `(2, 1)` | `A ≅ ℤ/ℓ⁵`, `ker β = ℓ⁴A = A ∩ ℓ⁵G`, `len ker M = 1`, `5 + 1 = 6 = len G`; with `β = id`: `5 ≠ 6`; `5 < 6` and `5 ≥ 5`; `4 < 4` false | true; the Check separates | none |
| 1.1(c) reduction | `G = ℤ/ℓ³`, `m = 2` | `len A = 2 = m`, `len G = 3` | hypothesis `len A < m` needed | none |
| 1.1(d) Kummer levels | `X = ℤ`; `a = b = 2` in degree 0; `b = 1` | `up∘d = (dx, b(ax − dy)) = (dx, cx − d(by))`; `up′∘down(x, y) = (ax, ay)`; `0 → ℤ/a → ℤ/c → ℤ/b → 0`; degreewise `ℤ →(1) ℤ →(2) ℤ` has image `ℤ`, kernel `0` | true; chain maps as stated | none |
| 1.1(e) probes from levels | `X = ℤ`, `n = 2m` and `n = m + 1 < 2m` | `ι = ℓ^(n−m)`, `β = 0`; `ι(1) = ℓ^(n−m) ∈ ℓ^m·ℤ/ℓ^n` iff `n ≥ 2m`; at `n = m + 1`, `ι(1) = ℓ ∉ ℓ^m G` | `2m ≤ n` needed and sufficient here | none |
| 1.1(g) shear | general degree; the sign `+Φy₁` | last coordinate `n(x₂ − Φy₁) − g′y₁ + dy₂ = nx₂ − gy₁ + dy₂` with `g′ = g − nΦ`; second coordinate `g′x₁ − dx₂ + dΦy₁ = gx₁ − dx₂ − Φ(nx₁ − dy₁)`; with `+Φy₁` one needs `g′ = g + nΦ` | chain isomorphism; twist `1 + n` forced | none |
| 1.2(a), (c) scores | frame `ar = 0`, `geo = ℤ`, `Φ = id` | `W_(z_m) = fib(−ℓ^m)`, `H¹(R_k)`, `H²(R_k)` of length `min(m, k)`, `H³ = 0`; net `min(m, k)`; at `k = m²`: `m`; test value `m − 0` | (c) holds; level `k < m` would read `k` | none |
| 1.3(a) stabilisation | `T = S = ℤ/ℓ^a`; `ℚ_ℓ/ℤ_ℓ`; `ℓ = 2`, `Q = T = ℤ/3` | `a = 0 − 0 + a`; `len T[ℓ^m] = m > t`; `len₂ T[2] = 0 = 0 − 0 + 0` | true; trigger needed | none |
| 1.3(c), (d) bases | `X = ℤ`, `B = ℓℤ`; `X = ℤ ⊕ ℤ/2`, `h = 2ac`; `r = 0` | `δ = 1 ≤ 1`, `D = ℓ`; `D = 2` for both bases; `δ = len X − len X = 0` | true | none |
| 2.4(b) Gauss bounds | `p = 2`, `4X − 4`; `4X² − 2X` | valuations `(2, 2)`: bound `1` (needs `1, 2`), not `2` (needs `2, 3`); `Q(y/2) = y(y − 1)` even, best bound `0` | true; the disc statement has no converse | none |
| 2.4(c) integration | `(1 − p⁵X, 1)`, `d = 2`; `(1 − pX, 1)`, `d = 2`; `d = 0` | `5j ≥ 6 − j`, value `−p⁵`, `5 ≥ 2`; `−p`: `1 < 2`, and `gh₁`: `1 < 5`; trivial | true | none |
| 2.4(d), (e) weighted | `A = (0)`, `w = 1`; `A = (p²)`; general cofactor | `det = 1`, bound `0 ≠ 1`; cost `2`, not `1`; cofactor precision `Σw − (w_i + t_i − t_j) ≥ Σw − r` | true; `w ≤ 0` and the cap used | none |
| 2.5(c) Fredholm bound | `p = 2`, `V = T`, `M = 2`; general estimate | entries `1` at `(1, 0)`, `(−1, −1)`; `fred = 1 − X`, `1 − X/2`, bounds `−1`, `−2 ≥ −60`; `|a − pb′| > b(2π(b′) − π(a) − 1)`; `π − 3 ≥ δ` in both cases | true | none |
| 2.5(d), (e) columns, cost | `P = 1` on two blocks, `u = p⁻¹`, `u = 1` | `e = (1, 0)`, `diag = (p, 1)`; `1 = p^(e₂+1)` has no solution; `H = (1 − z·fro)·diag(p^e)`, `det H = fred(z)·p^weight` | true; agrees with 2.8(b) | none |
| 2.6(a) Dwork on windows | `q = 2`, `V = T`, `M = 2`, `d = 2`, `R = ℤ[ω]`; general `V`; `ι = ∅`; zero ring | `tr(A²) = 1`, `Σ t³ = 3 = 3·1`; `Σ k_r q^r = a₀(1 − q^d)`, `|a_r| ≤ c/(q − 1) < M`, `a_r − q·a_(r+1) = k_r`; `0 = 0` | true; order of the product and transpose as stated | none |
| 2.6(b), (c) moments, matching | `V = 1`; `M = 0`; `𝔽₄` | trace `p^d − 1`, `gh_d = 1 − p^(−d)`, `tr(W^d) = 1`, discrepancy `0`; at `M = 0`: `1 − p^d`, valuation `0`; power sums `3`, `0` | true | none |
| 2.6(d) cross estimate | the identity | coefficient of `g`: `p^d − p^(2d)` on both sides; `v(p^d(p^d − 1)) = d`, `v₃(72) = 2` | true | none |
| 2.7(b) square | `A = (p)`, `C = (1)`, `u = p`, `v = 1`, `k ≥ 2` | `v∘A = C∘u = p`; `len H⁰(D) = 1`, `H²(D) = 0`; net `1 = v(p) − v(1)` | true | none |
| 2.8(a) horizon | `V = 1`, `P = 1`, `e = 1`, `diag = p`, `L = (1 − X/p, 1 − X)`; `m = 8` | `det A = (p − z)p^(2M−2)`, `det B = 1 − z`, horizon `2M − 2 − m`; claimed `(−1 − m) + (2M − 1)`; `β = 1`: `21 > 5`, `32 ≥ 7` | equal | none |
| 2.8(b) determinant theorem | `g = 0`; `H = m = g = 1` | `L` cross-equal to `1`, value valuation `0`, score `0`; weight `1` | consistent | none |
| 3.9(b), (d), (e) | `X = Y = S = 0`; `m = 1, 2`; `r = 1`, `n = 25`; `S = ⊕_ℓ ℤ/ℓ` | `v_ℓ(a) − v_ℓ(ν) + m(R − r) = v_ℓ(d)`, so `R = r`, `a = dν`; no `t`; `600 < 625`; no rational with `v_ℓ = 1` for all `ℓ` | true, not vacuous for large `m` | none |
| 3.10 input over the torus | constant curve; `y² = x³ − x` over `𝔽₃`; zero family; step (6) | `gh_n = (p^n − 1)(α^n + β^n)/p^n`; `L(1) = (#E/p)/#E = 1/p`; predicted `(0, 1·1·(#E²/p)/#E²) = (0, 1/p)`; `4` points, `vol = 3·(4/3)² = 16/3`; `1 = 1`; the two `(2Hm² − 1)g` cancel | Checks true; the geometric normalisation is the one used throughout | R01, R02 (citations) |
| 3.12(a) | sign | `v_ℓ(−a) = v_ℓ(a)`; lead `(0, −1/p)` gives the same readouts | true | none |
| RD.6.100 (the addition) | `n = 1, q = 2, d = 2, U = T, M = 2`; `M = 1 = c`; `n = 2`, `U = 1` | `tr(θ²) = 1`, `3 = 3·1`; left `0`, right `1`; `1 = 1`; `q|a| ≤ c + M − 1 < qM` | true; window condition sharp | none |
| Lean `dwork_trace_formula_window`, `readouts_at_every_prime` | elaborated types against 2.6(a), 3.9(e); one-tactic probes | binders `hq hcM hd hV ht` all explicit; `simp`, `rfl`, `infer_instance`, `decide` fail on both | same generality as the README; no padding | none |

## Verified sound

- Elaboration: `lake env lean` on the Lean file, run from the content repository, gives two warnings, both "declaration uses `sorry`", and nothing else. No `set_option`, no sorried data; two definitions with real bodies, two theorems. `#check` of the four declarations: no binder lost.
- Padding: the four one-tactic probes fail on both theorems. Headline theorems: four in the Summary; two stated, two named in the module docstring as not statable. I checked the docstring's reasons at the pin: Tau Ceti has `TauCeti.Dagger.weakCompletion` and no frames, scores, window comparison, Laurent coefficients or Teichmüller evaluation on the weak completion.
- Sources, the seeded sample (all eleven sections): every one of the 89 OAI26lib declaration names the README gives exists in its file at the commit of the references (one, N02, is a namespace), and the statements of `Probes.length`, `length_reduction`, `Kummer.probes`, `Kummer.reduction`, `compare`, `Score`, `run_shift`, `tame_score`, `stabilize`, `len_layer_tor`, `deep_basis`, `integrate`, `char_bound`, `weighted_inv`, `fred_bound`, `hor_cost`, `trace_formula`, `TeichMoment`, `match_teich`, `Match`, `cross`, `LangSES`, `profile_square`, `Horizon`, `win_score`, `horizon`, `dwork`, `level`, `Readout`, `readScore`, `single_prime`, `conclude`, `Family.KT`, `GmKT`, `IsL` and the instance with its twelve class arguments agree with the README, hypothesis by hypothesis. OAI26TCD: §1.1, p. 2 (OAI26TCD line 50), §13.2, p. 63 (OAI26TCD line 3134), §13.4, pp. 69–70 (OAI26TCD lines 3447 and 3467), reference [39] (OAI26TCD line 3845); no occurrence of "window", "Fredholm" or "Bockstein". Dwo62: §2, the characteristic series, printed pp. 19–20 (Dwo62 lines 602–614).
- Library names: 27 Mathlib and 6 Tau Ceti declarations opened at the pins (among them `Polynomial.gaussNorm` in Mathlib/RingTheory/Polynomial/GaussNorm.lean, `Matrix.adjugate_apply`, `Submodule.natAbs_det_basis_change`, `AddSubgroup.index_range_nsmul`, `HomotopyCategory.mappingConeCompTriangleh_distinguished`, `LaurentPolynomial.eval₂`, `FiniteField.sum_pow_units`, `Padic.valuation_ratCast`; `Matrix.eval_charpolyRev_eq_det_one_sub_smul`, `CochainComplex.mappingCocone.acyclic_mappingCocone_id`, `CochainComplex.bockstein`). All exist with the meaning the README gives; C03 is the one mismatch of carrier.
- The addition: its three Checks recomputed; it is general (any commutative ring, `n` variables), stands at the end of Layer RD.6 with the next free id, follows the supplier's form (Theorem, Hypotheses, Proof sketch, Needs, Checks), cites no source and derives its statement in its sketch; the supplier states no finite trace formula of this kind; the supplier's Lean file has no signatures for Layer RD.6, so none is owed.
- Dependency check: `depcheck: 162 roadmaps, 1089 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with citations read against the open heads of CrystalsAndSyntomicWindowsPartIV, NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII and CrystalsAndSyntomicWindowsPartIII only. R03 says why neither result covers the unsigned citations.

Overlap check: read CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartIV, AbelianDualityOnTori (the open list; the lists for main and for results are empty) and, beyond the lists, FunctionFieldLeadingTerms and FunctionFieldLeadingTermsPartII; L-fractions and families over windows: owner FunctionFieldLeadingTerms §§1.26 and 1.27 (R01, R02); frames, cup products, squares and the window comparison: owner CrystalsAndSyntomicWindowsPartVI, cited; nothing else shared (no other roadmap has Bocksteins of Kummer complexes, scores, Gauss bounds or a trace formula on windows).

Downstream use: the input over the torus (3.10(c), from the filed end goal), 9 clauses: family over the torus window → FunctionFieldLeadingTerms §1.27 (cited from a section that is not there, R01); duality of `A_η`, `D_η` → the same, clause (b); `Ш(A_η)` → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; one finite primary part → Mathlib `AddCommGroup.primaryComponent`; heights and regulators, with `A_η(K)` → NeronModelsAndHeightsPartII §3.3(b), (d); L-fraction → FunctionFieldLeadingTerms §1.26 (restated here, R02); lead → FunctionFieldLeadingTerms §1.3(a); `vol` → NeronModelsAndHeights §3.4(c); the twelve classes → the twelve cited sections, all resolved.

Downstream use: Dwork's trace formula on windows (2.6(a)), 6 clauses: Laurent polynomials, evaluation at a unit, window, trace → Mathlib; the window matrix → `windowMatrix`; the proof → the addition RD.6.100. Stated in Lean.

Downstream use: readouts at every prime (3.9(e)), 5 clauses: finitely generated groups, torsion, primary parts, valuations → Mathlib; the readout → `Readout`. Stated in Lean.

Filed text: 11 sections compared (§§1–11 of board issue 45412, with its scope, conventions and classes paragraphs); departures: R01, R02. Statements, hypotheses, constants and statuses of §§1–9 and of the theorem of §10 are carried as filed; 3.12 and the Checks are additions, and 3.10 stays a target beside 3.12.

## Not verifiable

- KT03 (Kato–Trihan): paywalled, recorded as uncertified; cited by its locator as OAI26TCD prints it, and nothing in the roadmap rests on its text.
- AbelianDualityAndLiftingPartII: only its accepted design could be opened; its three citations are resolved against that text.
- The formal library was read as text; nothing was built, so "proved in the collection's Lean development" is the repository's own account, as the README says.
- Automatic checks set aside as false positives: the seven cross-roadmap citations listed as found nowhere; six name packages on the board, which I opened, and the seventh is the section this package adds.

## Source issues

- none

## For the human reviewers

- Licence: `Readout` and `readouts_at_every_prime` agree in binder names and statement with `Readout` (LeadingCoefficient/ReadScore.lean) and `conclude` (LeadingCoefficient/BirchSwinnertonDyer.lean) of github.com/openai/math, and `dwork_trace_formula_window` with `trace_formula` (DworkTrace/Affine.lean); that repository is Apache-2.0.
- Not tested: KT03 was not read (paywalled); it carries no locator of the numbered sections.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7306c5dca00ae89a5e0ed3c6826ec346a702fffe", "job": "REV-PKG-FunctionFieldLeadingTermsPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

# Review of SheafConvolutionOnAbelianVarieties (pull request #5304 at 2c3a763)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `88b1f7a`. The change replaces two supplier gaps by citations of MotivesAndAlgebraicCycles §6.15 (the kernel criterion, used in §2.2) and JacobianChallengePartII §2.8 (the pointed Albanese property over a base, used in §9.2). Both sections exist at this head and state what the citing sections use, with hypotheses that cover the use, so no statement changes and there is no finding. There are three small corrections (the scope paragraph and one sentence of the supplier contracts that the change leaves out of date, and, on untouched text, the 15 supplier gaps inherited from `main`) and one format note on untouched text; none blocks, and nothing is left for a human to decide.

## C01 — The scope paragraph still lists only MotivesAndAlgebraicCycles §§6.1–6.3 and 6.8, although §2.2 now consumes that roadmap's §6.15 as well

A reader who looks in `## Scope and ownership` for the owner of the kernel criterion behind the arithmetic–geometric exact sequence does not find it. Line 1304 reads "MotivesAndAlgebraicCycles §§6.1–6.3 and 6.8 owns abstract neutral reconstruction and tensor-isomorphism torsors", while the route of §2.2 (line 426), its *Needs:* line (434), the Layer 2 Dependencies (474) and the supplier contracts (1358) now take the criterion from §6.15. This was raised on the previous head and the sentence is unchanged.

Suggested repair: append to that sentence "and §6.15 the kernel criterion for a closed immersion followed by a faithfully flat map, which §2.2 applies".

## C02 — The sentence after the JacobianChallengePartII paragraph still speaks of a relative requirement "retained explicitly", which §2.8 now supplies

Line 1460 reads "the relative and polarized requirements are retained explicitly". On `main` this referred to the two contracts above it. At this head the relative statement is JacobianChallengePartII §2.8 (line 1458), and only the polarized integral Jacobian contract (line 1456) remains a requirement, so the sentence describes the earlier state of the text.

Suggested repair: "the relative statement is JacobianChallengePartII §2.8, and the polarized requirement is retained explicitly", or a wording of the author's choice to the same effect.

## C03 — Untouched text: README, `## Exact supplier contracts`: 15 contracts of the form "What X must provide", each with a gap token, remain from `main`

The change closes two of the gaps this roadmap had on `main`; fifteen stand as before (lines 1336–1456): two to EtaleCohomologyFoundations, two to EtaleDualityAndPerverseSheaves, three to AbelianSchemesAndArithmeticModuli, two to ComplexComparisonPartII, and one each to SchemeAndStackFoundations, SpringerResolutionAndCharacteristicCycles, DiophantineApproximationAndTranscendence, PadicHodgeTheory, LieHighestWeightPartII and StableReductionPartII. For these a reader cannot tell which roadmap states the statement.

The repair, for a separate pull request, is the one made here for §6.15 and §2.8: state each statement in its supplier as a new section at the end of the layer whose subject it is, and cite that section; a statement special to this roadmap is stated here instead.

## N01 — Untouched text: README, throughout: locators of the form "<source id> line N" point into text extractions that no reader holds

There are 116 of them, for example "EHS line 781" at line 1360, directly after the changed MotivesAndAlgebraicCycles paragraph. The theorem number and printed page beside each is the real citation; the line numbers could be dropped in a separate pull request.

## Verified sound

| statement | instances tried | values computed (this README / supplier or source) | result |
|---|---|---|---|
| §2.2 via MotivesAndAlgebraicCycles §6.15, degenerate base | A=Spec k | G_geo=1; cond. 1: every V is p*U (p iso); cond. 2: V₀=V; cond. 3: W trivial ⊂ q*(trivial); kernel 1 | agrees with §2.2 Check 1 |
| §2.2 via §6.15, k algebraically closed | Gal_k^alg=1 | Q trivial, L=G: q*V trivial ⇔ V trivial; V₀=V^G; W=q*W; kernel G=G_geo=G_ar | agrees with §2.2 Check 2 |
| §2.2 route, conditions 1–2 | δ₀⊗V, V nonsplit unipotent 2-dim Galois rep | q*V=F² trivial, V=p*V; largest trivial subobject of q*V is all of it, V₀=V | conditions hold; trivial quotient group would fail (Check 3) |
| §6.15 Check, non-normal L | SL₂ ⊃ upper unipotent U, Q trivial | U-invariants on defining rep: line of e₁, not SL₂-stable; cond. 2 fails; kernel is SL₂≠U | criterion detects non-kernel |
| §6.15 condition 3, subobject vs quotient | SL₂ ⊃ Borel B, char 0 | B-stable lines in V(n): highest weight n≥0 only; weight −1 is quotient V(1)/e₁, not a subobject | "embeds" form is the right one, as EHS A.1(iii)(c) |
| §6.15 hypotheses vs §2.2 use | G_ar, G_geo, Gal^alg over F | §6.15: affine group schemes over any field, no finite type; §2.2: proalgebraic over F of char 0 | covered |
| §9.2 via JacobianChallengePartII §2.8 | φ=i; constant map b≠0; T=Spec k⊔Spec k | h=κ⁻¹(u⁻¹u)^∨κ=id; h(0)=0≠b, no factorization; h=(h₁,h₂) a T-homomorphism | supplier Checks hold |
| §2.8 coverage of §9.2's parameter T | T a reduced connected component of a fibre | §2.8: every k-scheme T; §9.2 needs T reduced connected; genus g=1+d≥2≥1 | covered; constancy of h from §§A1.2, A6.25 as cited |
| §9.2 numbers | type (1,d) on an abelian surface, d=1,2 | L²=2d, g=1+L²/2=1+d: 2, 3; deg φ_L=d²: 1, 4 | README values agree |
| §2.2 and §9.2 locators | EHS Thm A.1; LS Lemma 2.8; JV Prop 6.1 | EHS line 781, (iii)(a)–(c) at lines 788–800, pages 20–21; LS line 804; JV line 941 | locators correct |
| Headlines (file unchanged) | `exceptionalPair_classification` at j=0,1,2 | (1,5): 1−20+25=6=1+5; (5,20): 25−400+400=25=5+20; (20,76): 400−6080+5776=96=20+76 | true on samples |
| C01: scope line 1304 | sections consumed vs sections listed | consumed §§6.1–6.3, 6.8, 6.15; listed §§6.1–6.3, 6.8 | §6.15 missing |
| C02: line 1460 | requirements still open after the change | relative: §2.8 (line 1458); polarized: contract at line 1456 | sentence out of date for "relative" |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 route (line 426) | MotivesAndAlgebraicCycles §6.15 | yes, at this head (its README line 1354) | yes: q closed immersion, p faithfully flat over a field; conditions 1–3 are those the route verifies | supplier addition of this pull request |
| §2.2 *Needs:* (434) | MotivesAndAlgebraicCycles §6.15 | yes | yes | — |
| §2.2 *Needs:* (434), unchanged items | MotivesAndAlgebraicCycles §§6.1–6.3, 6.8 | yes | yes: §6.3 carries the faithful-flatness and closed-immersion criteria | unchanged since the merge base |
| Layer 2 Dependencies (474) | MotivesAndAlgebraicCycles §6.15 | yes | yes | — |
| §9.2 *Needs:* (1235) | JacobianChallengePartII §2.8 | yes, at this head (its README, `### 2.8`) | yes: for every k-scheme T a pointed C_T→A_T factors uniquely through a T-homomorphism J(C)_T→A_T, g≥1, base change | consumer has g=1+d≥2 |
| §9.2 *Needs:* (1235), unchanged items | AbelianSchemesAndArithmeticModuli §A2.4, §A5, §§A1.2, A6.25; StableReductionPartII §§4.8, 6.3, 6.6, 6.12, 6.14; JacobianChallenge Layer F; JacobianChallengePartII §§2.1–2.4 | yes | yes, as on the previous head (statements of these sections unchanged since) | — |
| Layer 9 Dependencies (1290) | JacobianChallengePartII §2.8 | yes | yes | — |
| Supplier contracts (1358) | MotivesAndAlgebraicCycles §6.15 | yes | restates its three conditions faithfully | the supplier's consumer list names §2.2 |
| Supplier contracts (1458) | JacobianChallengePartII §2.8 | yes | restates its field case for reduced connected T, a special case | the supplier's consumer list names this roadmap |

- Previous review (no finding): its C01 (scope line 1304) is not repaired, carried as C01; its C02 (15 inherited gaps) and N01 (line locators) lie in untouched text and are carried as C03 and N01. The folder is unchanged since the head that review read; MotivesAndAlgebraicCycles changed since (a sentence of its Tau Ceti contracts now names the declarations §6.15 uses; §6.15 itself is as before).
- Diff: README only, 7 lines replaced; no heading, layer, statement, Check or Lean declaration added, removed or renumbered; all 10 layers of the merge base kept. No remaining mention of the two closed contracts by their old names.
- Source locators checked against the text: 3 (EHS Theorem A.1, LS Lemma 2.8, JV Proposition 6.1). Seeded sample: none of the 15 targets is a changed statement; §9.2 and §2.2, the sections the change touches, were checked instead.
- Library declarations opened at the Tau Ceti pin: `TauCeti.CommHopfAlgCat.IsShortExact` (Algebra/AlgebraicGroup/HopfIdeal/Quotient/Kernel/Exact), `…IsShortExact.fixedSubcomodule` and `…IsShortExact.existsUnique_comoduleFactor` (Algebra/AlgebraicGroup/Representation/Normal/ShortExact).
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since the merge base): four "declaration uses `sorry`" warnings (lines 78, 86, 98, 115), nothing else; 8 signatures, none having lost a binder.
- Files changed outside the folder: only the other roadmap folders that are the pull request's own; MotivesAndAlgebraicCycles and JacobianChallengePartII are supplier additions, both on `main`. The other open pull requests listed as overlapping conflict in other folders, not in this one.
- Pull request text: its table of new units names §6.15 and §2.8 for this roadmap, and no sentence contradicts this folder's change.

Downstream use: §2.2 exact sequence, 4 clauses: G_geo→G_ar closed immersion → MotivesAndAlgebraicCycles §6.3 with §2.1; G_ar→Gal_k^alg faithfully flat → §6.3 with §2.1's full origin embedding; kernel identification → MotivesAndAlgebraicCycles §6.15; conditions 1–3 → §2.1 and the route. §9.2 factorization step, 3 clauses: pointed map over T → translation by the image of c₀; unique T-homomorphism → JacobianChallengePartII §2.8; constancy on connected T → AbelianSchemesAndArithmeticModuli §§A1.2, A6.25.

Overlap check: read MordellLawrenceVenkateshPartII, MixedHodgeModulesAndIrregularHodgeTheory, SpringerResolutionAndCharacteristicCycles (the list by results is empty); nothing shared. The kernel criterion has the single owner MotivesAndAlgebraicCycles §6.15 and the Albanese property over a base the single owner JacobianChallengePartII §2.8; no other open pull request adds either id.

Source independence: changed passages only; 3 passages (the §2.2 route sentence, the paragraphs at lines 1358 and 1458) compared with 3 sources (EHS, LS, JV); at most 5 consecutive words shared ("affine group schemes over a field"), forced by the mathematics. No layer added, removed or reordered, so the arrangement was not compared; largest share of locators: LS.

Research link: §2.2 is Lawrence–Sawin (2020), Lemma 2.8, proved through Esnault–Hai–Sun (2007), Theorem A.1; §9.2 is the surface case of their Proposition 4.11 via Torelli (Milne, Jacobian Varieties, Theorem 12.1). Layers 1–8 build the Krämer–Weissauer convolution monodromy that Lawrence–Sawin use for the Shafarevich conjecture for hypersurfaces. Rests on the README's sources.

## Not verifiable

- none.

## Source issues

- none

## For the human reviewers

- none

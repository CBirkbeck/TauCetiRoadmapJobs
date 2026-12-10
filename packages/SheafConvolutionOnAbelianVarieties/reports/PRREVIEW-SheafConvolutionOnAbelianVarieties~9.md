# Review of SheafConvolutionOnAbelianVarieties (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `88b1f7a`. The change turns two supplier gaps into citations: MotivesAndAlgebraicCycles §6.15 (the kernel criterion, used in §2.2) and JacobianChallengePartII §2.8 (the pointed Albanese property over a base, used in §9.2). Both new sections exist at this head, and each states what the citing section uses, with hypotheses that cover the use: §6.15 is EHS Theorem A.1(iii) over any field, and §2.8 holds for every parameter scheme. So no statement changes and there is no finding. There are two small corrections (one on the scope paragraph this change leaves incomplete, and one, on untouched text, about the 15 supplier gaps inherited from `main`) and one format note on untouched text. None of them blocks, and nothing is left for a human to decide.

## C01 — The scope paragraph still lists only MotivesAndAlgebraicCycles §§6.1–6.3 and 6.8, although §2.2 now consumes that roadmap's §6.15 as well

A reader who looks up in `## Scope and ownership` who owns the kernel criterion behind the arithmetic–geometric exact sequence will not find it there. Line 1304 reads "MotivesAndAlgebraicCycles §§6.1–6.3 and 6.8 owns abstract neutral reconstruction and tensor-isomorphism torsors". However, §2.2 (line 426), its *Needs:* line (434), the Layer 2 Dependencies (474) and the supplier contracts (1358) now take the criterion from MotivesAndAlgebraicCycles §6.15. The Albanese citation needs no such change, since the same section already gives "JacobianChallengePartII §2" as the owner of the Abel–Jacobi morphisms, and §2.8 lies in that layer.

Suggested repair: append "and §6.15 the kernel criterion for a closed immersion followed by a faithfully flat map, which §2.2 applies" to the sentence at line 1304.

## C02 — Untouched text: README, `## Exact supplier contracts`: 15 contracts of the form "What X must provide", each with a gap token, remain from `main`

This change closes two of the gaps this roadmap had on `main`. Fifteen others are unchanged (lines 1336–1456):

- two to EtaleCohomologyFoundations;
- two to EtaleDualityAndPerverseSheaves;
- three to AbelianSchemesAndArithmeticModuli;
- two to ComplexComparisonPartII;
- one each to SchemeAndStackFoundations, SpringerResolutionAndCharacteristicCycles, DiophantineApproximationAndTranscendence, PadicHodgeTheory, LieHighestWeightPartII and StableReductionPartII.

From these lines a reader cannot tell which roadmap states each statement. The repair, for a separate pull request, is the one made here for MotivesAndAlgebraicCycles and JacobianChallengePartII: state each statement in its supplier as a new section at the end of the layer whose subject it is, and cite that section. A statement that is special to this roadmap would instead be stated here.

## N01 — Untouched text: README, throughout: locators of the form "<source id> line N" point into text extractions that no reader holds

There are 136 such locators, the same number as at the merge base. One example is "EHS line 781" at line 1360, directly after the changed MotivesAndAlgebraicCycles paragraph. The theorem and printed page beside each one are the actual citation, so the line numbers could be dropped in a separate pull request.

## Verified sound

| statement | instances tried | values computed (this README / supplier or source) | result |
|---|---|---|---|
| §2.2 via MotivesAndAlgebraicCycles §6.15, degenerate base | A=Spec k | G_geo=1, q trivial; cond. 1: every V is p*V (p iso); cond. 2: V₀=V; cond. 3: W⊂trivial rep of dim W ⇒ kernel 1=G_geo | agrees with §2.2 Check 1 |
| §2.2 via §6.15, k algebraically closed | Gal_k^alg=1 | §6.15 with Q trivial, L=G: V₀=V^G; W⊂q*W; kernel G=G_geo=G_ar | agrees with §2.2 Check 2 |
| §2.2 route, condition 1 and 2 | δ₀⊗V, V the nonsplit unipotent 2-dim Galois rep | q*V=F² trivial ⇒ V≅p*U with U=V; maximal trivial subobject of q*V is q*V itself, V₀=V | conditions hold; route's check matches |
| §6.15 condition 3, subobject vs quotient (as §2.2 uses "embeds") | SL₂⊃Borel B, char 0 | weight −1: quotient of V(1), not a subobject; weight +1: subobject, not a quotient; universal forms equivalent via duals | matches EHS A.1(iii)(c) "embeddable in (hence, by duals, a quotient of)" |
| §6.15 hypotheses vs §2.2 use | G_ar, G_geo, Gal^alg over F=Q̄_ℓ | §6.15: affine group schemes over any field, no finite type; §2.2: proalgebraic over F | covered |
| §9.2 via JacobianChallengePartII §2.8 | d=1, A=J(C₀), g=2 | M=point (h⁰(L)=1); pointed C→A factors through h:J(C)→A an isomorphism; §2.8 at φ=i gives h=id | consistent |
| §2.8 coverage of §9.2's parameter T | T reduced connected component, any T | §2.8: every k-scheme T, reduced or not, connected or not; constancy of h then from rigidity (§A6.25, cited) | covered |
| §2.8 pointedness and disconnected T | constant map b≠0; T=Spec k⊔Spec k | h(0)=0≠b: no factorization; on T disconnected h=(h₁,h₂), not one map J→A | supplier Checks hold |
| §9.2 genus and Picard-fixed translates (seeded) | type (1,d) on abelian surface | L²=2χ(L)=2d, g=1+L²/2=1+d; d=2: g=3, deg φ_L=d²=4 | README values agree |
| §9.2 locators (seeded) | JV Prop 6.1; JV Thm 12.1; LS Prop 4.11 | JV line 941 (p.19, proof to p.20); JV line 1713 (p.38); LS line 1698 (pp.37–38) | locators correct |
| §2.2 locators | LS Lemma 2.8; EHS Thm A.1 | LS line 804, p.18, proof checks EHS (a)–(c); EHS lines 781–800, pp.20–21 | locators correct |
| Headlines (file unchanged) | `exceptionalPair_classification` at j=0,1,2 | (1,5): 1−20+25=6=1+5; (5,20): 25−400+400=25; (20,76): 400−6080+5776=96 | true on samples |
| Headlines (file unchanged) | `exceptionalDegree 1` | C(25,5)=53130, /6=8855 exactly | integer, as normalized |
| C01: scope line 1304 | owners of consumed sections | line 1304: §§6.1–6.3, 6.8 only; consumed: §§6.1–6.3, 6.8, 6.15 | §6.15 missing |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 route (line 426) | MotivesAndAlgebraicCycles §6.15 | yes, at this head (its README line 1354) | yes: q closed immersion, p faithfully flat over a field; conditions 1–3 are the three the route checks | supplier addition of this pull request |
| §2.2 *Needs:* (434) | MotivesAndAlgebraicCycles §6.15 | yes | yes | — |
| §2.2 *Needs:* (434), unchanged items | MotivesAndAlgebraicCycles §§6.1–6.3, 6.8 | yes (lines 1165, 1179, 1198, 1278) | yes: §6.3 carries the faithful-flatness and closed-immersion criteria (EHS A.1(i)–(ii)) | — |
| Layer 2 Dependencies (474) | MotivesAndAlgebraicCycles §6.15 | yes | yes | — |
| §9.2 *Needs:* (1235) | JacobianChallengePartII §2.8 | yes, at this head (its README line 358) | yes: for every k-scheme T a pointed C_T→A_T factors uniquely through a T-homomorphism J(C)_T→A_T; genus g>0 | consumer has g=1+d≥2 |
| §9.2 *Needs:* (1235), unchanged items | AbelianSchemesAndArithmeticModuli §A2.4; §A5; §§A1.2 and A6.25 | yes, on `main`, unchanged by this pull request (its README lines 712, 2102, 314, 3067) | yes: A2.4 deg φ_L=χ(L)²>0, so ker φ_L finite; A5.5 polarized Hodge equivalence; A1.2, A6.25(1) unramified Hom, embedded in one fibre's Hom over connected T | constancy of h on connected T as §9.2's route uses it |
| §9.2 *Needs:* (1235), unchanged items | JacobianChallenge Layer F | yes, on `main`, unchanged (its README line 1081, F.1) | yes: over a field every pointed (X,x₀)→(A,0) factors uniquely through a homomorphism Jac X→A | the field case of the factorization step; §2.8 extends it over T |
| §9.2 *Needs:* (1235), unchanged items | StableReductionPartII §§4.8, 6.3, 6.6, 6.12, 6.14 | yes, on `main` and at this head (its README lines 5972, 6530, 6595, 6671, 6713); statements unchanged here | yes: fine M_g[N] (g≥2, N≥3) finite étale over M_g; τ_N via relative Jacobian; geometric fibres ≤2 points, so quasi-finite | this pull request changes only the strong-Torelli citations in the routes of §§6.6, 6.14 |
| Layer 9 Dependencies (1290) | JacobianChallengePartII §2.8 | yes | yes | — |
| Supplier contracts (1358) | MotivesAndAlgebraicCycles §6.15 | yes | restates §6.15's three conditions faithfully | supplier's consumer list names §2.2 |
| Supplier contracts (1458) | JacobianChallengePartII §2.8 | yes | restates its field case for reduced connected T, a special case | supplier's consumer list names this roadmap |

- Previous review: no finding. Its C01 (§9.3 route (c) lacked ComplexComparisonPartII §C4.5) is repaired: the merge base already lists §C4.5 in §9.3's *Needs:* (line 1268) and in the Layer 9 Dependencies. Its C02 is partly repaired (this change closes 2 of the 17; 15 carried as C02). Its N01 is not repaired and is carried.
- Diff: README only, 7 lines replaced; no heading, layer, statement, Check or Lean declaration added, removed or renumbered; 10 layers at the merge base, all kept with their titles. No remaining mention of "Tannaka kernel exactness" or "relative pointed Albanese" contract.
- Seeded sample: of 15 targets, §9.2 lies in changed text (its *Needs:* line); its 3 locators checked. Also checked: LS Lemma 2.8, EHS Theorem A.1 (§2.2) and LS Lemma 2.9 (§2.3, pp.18–19, LS line 842).
- Library declarations opened at the Tau Ceti pin (named by §6.15, for the citation table): `TauCeti.CommHopfAlgCat.IsShortExact` (Algebra/AlgebraicGroup/HopfIdeal/Quotient/Kernel/Exact.lean), `…IsShortExact.fixedSubcomodule` and `…IsShortExact.existsUnique_comoduleFactor` (Algebra/AlgebraicGroup/Representation/Normal/ShortExact.lean).
- Automatic checks: all passed (one note on the bare Mathlib import, not a remark). Dependency check: `depcheck: 30 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: four "declaration uses `sorry`" warnings (lines 78, 86, 98, 115), nothing else. The file is unchanged since the merge base; its 8 elaborated signatures are as in the worker's list, none having lost a binder; the docstring's "not statable" list (Tannaka exactness lacks the perverse categories) is still accurate after §6.15.
- Files changed outside the folder: only the 36 other roadmap folders that are the pull request's own; the two this folder cites (MotivesAndAlgebraicCycles, JacobianChallengePartII) are supplier additions, both on `main` and earlier in the merge order. The other open pull requests that touch this README (#4628, #4629) change only lines 655 and 689, so they do not conflict with this change.
- Pull request text: its table of new units names §6.15 and §2.8 for this roadmap, and the table of contracts not closed lists the polarized integral Jacobian contract, which the head keeps; no sentence contradicts this folder's change.

Downstream use: §2.2 exact sequence, 4 clauses: G_geo→G_ar closed immersion → MotivesAndAlgebraicCycles §6.3 with §2.1's summand API; G_ar→Gal_k^alg faithfully flat → §6.3 with §2.1's full origin embedding; kernel identification → MotivesAndAlgebraicCycles §6.15; conditions 1–3 → §2.1 API and the route. §9.2 factorization step, 3 clauses: pointed map over T → translation by the image of c₀; unique T-homomorphism → JacobianChallengePartII §2.8; constancy on connected T → AbelianSchemesAndArithmeticModuli §§A1.2, A6.25.

Overlap check: read MordellLawrenceVenkateshPartII, MixedHodgeModulesAndIrregularHodgeTheory, SpringerResolutionAndCharacteristicCycles (the list by results is empty); nothing shared. The two changed objects have one owner each: the kernel criterion is MotivesAndAlgebraicCycles §6.15, and no other roadmap on `main` or at an open head states it; the Albanese property over a base is JacobianChallengePartII §2.8 (MordellLawrenceVenkateshPartII cites only JacobianChallenge Layer F's field case). No other open pull request adds §6.15 or §2.8 to these suppliers.

Source independence: changed passages only; 3 passages (the §2.2 route sentence, the MotivesAndAlgebraicCycles paragraph at line 1358 and the JacobianChallengePartII paragraph at line 1458) compared with 3 sources (EHS lines 769–800, LS lines 804–835, JV lines 941–944). At most 5 consecutive words are shared ("affine group schemes over a field"), and the mathematics forces that phrase. No layer is added, removed or reordered, so the arrangement was not compared; the largest share is LS, about 134 of 273 locator mentions.

Research link: §9.4 is Lawrence–Sawin (2020), Proposition 4.11, on quasi-finiteness of the isogeny-pullback period map, and §9.2 is its surface case by Torelli (Milne, Jacobian Varieties, Thm 12.1). Layers 1–8 are the Krämer–Weissauer convolution monodromy LS use for their Shafarevich theorem, and §2.2 is LS Lemma 2.8, proved via Esnault–Hai–Sun (2007), Thm A.1. This rests on the README's sources.

## Not verifiable

- none.

## Source issues

- none

## For the human reviewers

- none

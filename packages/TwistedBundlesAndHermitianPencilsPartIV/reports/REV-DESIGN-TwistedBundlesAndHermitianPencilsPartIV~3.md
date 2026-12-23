<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42316#issuecomment-7973820553 -->
Review (claude) of 506968a

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources, none shared; largest share OAI26lib, 43 of 57 locators; contents compared with OAI26TCD (the formal library has modules, no table of contents): independent.

**Research link:** The README and OpenAI (2026), OAI26TCD §1.3 and Theorem 3.11, connect twisted-bundle compression to a proposed exclusion proof of the Tate conjecture for surfaces over finite fields and function-field BSD; OAI26lib Assembly/TateSurface.lean takes the compression statement as an input. This reports the documented programme, not a validation of those end theorems.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection's cochain, code and compression programme despite its unrefereed status. The subject is algebraic geometry; the classical extensions use the named gerbe and Brauer suppliers. The source and README connect the work to Tate/BSD; pinned sheaves, cohomology and line bundles provide its lower interfaces.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the second round are repaired, the repaired passages survive recomputation, and neither repaired pattern occurs elsewhere in the text. The fifteen sampled targets agree with the formal library at their locators, and the supplier citations of the changed sections hold at the suppliers' current heads. There are three small corrections and one format note, none blocking; two matters of ordering are left to the human reviewers, as in the last round.

## Repair of the second round, finding by finding

| finding | repaired passage (design README) | result |
|---|---|---|
| F01 Frobenius rank in the Check of 2.3 | "… smooth of relative dimension 2 over its base curve, over a perfect field k (as in 2.4, where k is algebraically closed): the total space is then smooth of dimension 3 over k, so F_q is finite and flat of rank p^(3q) … Perfectness is needed: over 𝔽̄₂ the rank of F_1 is 2³ = 8, while over k = 𝔽₂(s), where [k : k²] = 2, it is 2³·2 = 16 on such a total space." | repaired; recomputed below |
| F02 "its Layer 0" in the Dependencies of Layer 1 | "3.1 uses … SchemeAndStackFoundations §0.29 with the section of SchemeAndStackFoundations Layer 0 on Frobenius on line bundles, thickenings and fibres. 3.2 uses … SchemeAndStackFoundations §3.3 and the section of SchemeAndStackFoundations Layer 0 on Frobenius on line bundles, thickenings and fibres." | repaired |
| C01 locator of 5.1 | "Locator: OAI26lib, JetCompression/PanelCode.lean (Supports)." | applied; the structure is there (OAI26lib, PanelCode.lean lines 30–37) |
| C02 ids of the supplier units | no edit, with the reason that the ids are the next free ones on main | settled; see C03 |
| C03 acceptance statement | Conventions (ix): "The acceptance test states no theorem … The parameter statement 11.1, arithmetic of natural numbers, is no headline" | applied |
| C04 Layer 2 examples | both open "Given Extract(k)"; the second adds "a panel supporting (q, c) with O_(D_m) good (c, 1)" | applied |
| C05 Check of 10.4 | "so for r ≥ 1 no neutral E of index of size r·p² = 4r has it as vector bundle …; for r = 0 both sizes are 0" | applied |
| C06 route of 9.2 | "G′ has neutral restriction to C_(j p^e, m p^e), as sampling asks: G is calm, … and the pullback of a neutral bundle is neutral, with module the pullback of its module (RankGapsOnThickCrosses §2.3)", with that section added to the needs line and the Dependencies | applied |
| N01 Check of 0.5 | "For an object T with an automorphism ζ₃ of order 3 … ζ₃ acting by ζ₃⁻¹ = ζ₃² ≠ ζ₃" | applied |

**The repaired patterns in the rest of the text.** Frobenius ranks: every other place that states a rank p^(2q) or p^(3q) either says "over a perfect field" (the Checks of 3.1 and 10.3, the statement of 10.5), is the imperfect counterexample itself (the Check of 10.4), or stands under "k algebraically closed" (7.1, 9.1, 9.2, 9.4). Layer shorthands: every needs line and every Dependencies paragraph that names a layer of another roadmap writes that roadmap's full name directly before `Layer` (I read all forty-six needs lines and the five Dependencies paragraphs); "its Layer 2/3/7/EC.3" occurs only in prose after the roadmap's name (0.5, 0.6, 1.1, 5.2, 7.5 and Scope and ownership), and "§4.4 there" only in a Check of 12.2.

## C01 — Statement 0.4 calls X "a smooth integral k-scheme", while its route and its formal counterpart need X of finite type.

A reader who takes Conventions (i) at its word ("Schemes are arbitrary") reads 0.4 for every smooth integral scheme over k, and an implementer who states it with Mathlib's `AlgebraicGeometry.Smooth`, which does not include quasi-compactness, cannot run the route: it deduces the statement from 0.7, which asks for X noetherian, through the sentence "a smooth k-scheme of finite type is noetherian" (0.4, route). The affine line with infinitely many origins is smooth and integral over k and not noetherian. The formal statement at the locator is for a scheme of finite type over k (OAI26lib, Gerbes/GenericClass.lean, `br_zero_generic`, on `SchFT k`). TwistedBundlesAndHermitianPencils fixes "k-scheme" to mean separated and of finite type in its Conventions (ii), but this roadmap's Conventions import only its Conventions (iii).

Write "X a smooth integral k-scheme of finite type" in 0.4, or import that convention in Conventions (i). On the line with infinitely many origins the statement then makes no claim.

## C02 — The sentence that the provenance paragraph of DivisorClassesOnSurfacesOverFiniteFields names the folder JetCompression does not hold at that roadmap's head.

In "Relation to DivisorClassesOnSurfacesOverFiniteFields" (Scope and ownership) the text says that roadmap's "provenance paragraph names the folder JetCompression among the formal counterparts". At the head of the open pull request that adds that roadmap, its paragraph "Provenance of the formal statements" speaks of the planar statement, the resolution statement and the two joints of its §10.7, and the word JetCompression occurs nowhere in its README (the only roadmap at any head that names that folder is RankGapsOnThickCrossesPartII, in the locator of its §15.2). A reader who follows the pointer finds nothing.

Drop the clause, or say what is there: that roadmap states the manuscript's joint statement on twisted bundles from a non-algebraic class as its J7 (its §8.4) and records the formal library's route in its §§10.6–10.8. The rest of the paragraph (the formal exclusion term takes 12.1 among its inputs; the counterpart is not the joint as written) does not depend on it.

## C03 — Two units this design adds take ids that RankGapsOnThickCrosses also adds; the second to merge renumbers its addition and its citations.

SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30 are free on main, and at the head of the pull request that adds RankGapsOnThickCrosses they are "Étale direct images along integral morphisms" and the direct images of twisted modules (which its §2.7(ii) cites). The same contract paragraph of this design that numbers its own unit §2.26 also cites "§2.28 of the same roadmap, which RankGapsOnThickCrosses adds", an id that exists only at that head, so the paragraph mixes the two numberings. RankGapsOnThickCrosses is a supplier and merges first; the units of this design then take the next free ids. Unchanged since the last round; it asks for no edit now.

## N01 — Scope and ownership says "No roadmap on main or in an open pull request states …" (the paragraph on ownership against open work): the sentence dates the text. "No other roadmap states …" says the same without it.

## Questions for the author

- 0.4 has the status "proved in the collection's Lean development". The declaration at its locator takes the library's generic-point interface as a class hypothesis (`[Fld.Generic]` in Gerbes/GenericClass.lean). Is that class closed by a term in the library, as the three endpoint classes are in Assembly/TateSurface.lean? I did not open the file that would show it; if it is not, "given the generic-point interface" would describe the status.
- The library's readout (Gerbes/Carries.lean) has no inverse: a cocycle c with readout equal to g. The design writes ζ(c) = g⁻¹. Both make the curvature of an n-th root of the twisted line of L carry c₁(L) (`HasClass.of_curv`; the Check of 0.1), and a relation of this shape is fixed by that property, so the two agree if the library's cochain map carries the inverse. I did not open its definition. Is that where the inverse sits?

## Verified sound

**Method.** I read the design README whole (2115 lines), the plan (5 layers, 46 targets, 5 planned supplier units), the filed text of board issue 40792, the second review and its repair report, and the diff of the repair (59 changed lines of the README, the plan's matching entries, one manifest note). Elaboration: not available (this lane does not elaborate); a design has no Lean file, so there was no one-tactic probe and no `#check` pass.

**The seeded sample.** Each target was read in OAI26lib at commit 25d68c0, fetched through the sources service (the manifest is unchanged; the author flagged no locator as unverified).

| target | file and declarations read | agreement |
|---|---|---|
| 0.1 | Gerbes/AbsClass.lean (HasClass, exists_hasClass, exists_class, unique, killed, one, mul, zpow, pull); Gerbes/Carries.lean | existence, existence for g^n = 1, uniqueness, g^n = 1, products, integer powers, pullback: as stated |
| 0.2 | Gerbes/AbsClass.lean (br_zero_iff, zero_iff, of_curv, c1_iff, c1_iff_iso) | (a), (b) with T^n = 1, (c) in both forms |
| 0.3 | Gerbes/HasClass.lean (HasPairClass, exists_hasPairClass, hasClass, killed, unique, mul, zpow, pull, boundary, of_zero) | five clauses as stated; the boundary clause is for every morphism with range in the boundary |
| 0.7 | no formal counterpart; the case 0.4 in Gerbes/GenericClass.lean (br_zero_generic) | finite type, smooth, integral, n ≠ 0 in k; C01 |
| 5.1 | JetCompression/PanelCode.lean (Supports) | small with bound r·(d(s − j) + q.c); lift with Σ l ≤ d(s − j) − q.c in naturals |
| 5.3 | JetCompression/PanelCode.lean (Good.basis_mark, Good.corner_size, Good.code) | suitable and good of rank r, given the extraction class and Supports |
| 6.1 | JetCompression/EndpointCode.lean (Strong) | suitable twist by H^s and good code of rank r |
| 7.3 | JetCompression/Packet.lean (Packet, Packet.GU) | 0 < n, n prime to p, travel from (A, path, cost), 0 < r, pointed, charge, killed, admissible at every σ_s |
| 8.1 | JetCompression/SheafCodes/Base.lean (moving, slice, deliver), Square.lean (slice_sq, slice_push) | cartesian square; M quasi-coherent; the isomorphism as stated |
| 8.3 | JetCompression/SheafCodes/Interpolate.lean (padding, jetLength, long, short, route, Ready, interpolate, app) | padding (2m + B)·cost + 2; agreement at rank long·r; error v + 1/N + 1/N |
| 9.1 | JetCompression/Boundary.lean (pushed_good, iter), Synthesis.lean (Stable, stable) | ranks r·p^(2e) and j·r·p^(3e), Iter with j·p^e copies, one threshold for all j |
| 9.4 | JetCompression/Synthesis.lean (reach) | four supports, templates on the jet of length J, sampling at every σ_s, error 9/N |
| 10.2 | JetCompression/Reify.lean (SectionTransition) | H spans at the W-marks, V at the Y-marks, zero for a + b < h, the expansion modulo t^l at (Y, i) |
| 10.4 | JetCompression/Spec.lean (HitsCarrier, Compressed), Output.lean (output) | #M = r·p^(2e), any neutral E, error 1/N, e + a; no neutrality binder on G (the row `corrected: F02`) |
| 12.2 | JetCompression/Proof.lean (Request, target, setup, polynomial, compressed, compression) | A before n and the packet; four classes; 9/(9N) = 1/N |

**Adversarial table** (the changed passages, the sampled targets the last round gave no computed row, and the headlines):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.3, Check on the multiplicity (repaired) | k = 𝔽̄₂, q = 1; k = 𝔽₂(s), q = 1; q = 0; the product path | base curve smooth of dimension 1 (TwistedBundlesAndHermitianPencilsPartIII §20.1), so the total space has dimension 3: rank 2³ = 8. 𝔽₂(s): 2³·[k : k²] = 16 ≠ 8. q = 0: F_0 = id, multiplicity #I. Fr_(q,j,m) is a base change of F_q (inverse image of {t^j = 0} is {t^(j p^q) = 0}, then of {x^m = 0}), so the same rank | true as repaired | none |
| 2.3, remark on neutrality | g\|_D = 1, n prime to p; g\|_D ≠ 1 | (L2) of RankGapsOnThickCrosses §2.8 on the surjective closed immersion D → C_(j p^q, m p^q): g′^n = 1 and g′\|_D = 1 give g′ = 1 on C. If g\|_D ≠ 1 the charge of G′\|_C is not 1 (a nonempty index fixes the charge), so no G′ qualifies | holds | none |
| Layer 1 Dependencies (repaired) | the two sentences against the needs lines of 3.1 and 3.2 | the same three supplier sections on both sides | consistent | none |
| 9.2 route (repaired) | e = 0; n = 1; r = 0 | preimage of D_(m p^e) under ι_(j p^e) is {x^(m p^e) = 0} in the jet, since ι^*F is the jet's flag; pullback of charge 1 is charge f^*1 = 1. e = 0: C_(j,m) into D_m. n = 1: every e qualifies. r = 0 is excluded by 9.1 (sampling asks a nonempty index) | holds | none |
| Layer 2 examples (repaired) | conic panel, d = 4, χ(O_D) = 1 | O_D fit (3, 1): χ = 1 ≤ 12, H¹(O(4n)) = 0 for n ≥ 3; cost(3) = 3·4 + 2 = 14. Product path: O_(C_(j,m)) filtered by τ^a with j layers O_(D_m) | true given Extract(k) | none |
| 10.4 Check (repaired) | r = 0, 1, 2 over K(s), p = 2, e = 1 | ρ_1 = 2²·2 = 8 (RankGapsOnThickCrossesPartII §15.2, Checks); 8r against 4r: 8 ≠ 4, 16 ≠ 8, 0 = 0 | true | none |
| 0.5 Check (repaired) | ζ₃ of order 3 | ζ₃² ≠ ζ₃ as ζ₃ ≠ 1 | true | none |
| 0.1–0.3 (headline) | n = 1; Z = ∅; Z = X; ℙ¹, n ≥ 3 | n = 1: only g = 1. Z = X: j_! of the empty scheme is 0, g = ζ(0)⁻¹ = 1. ℙ¹: [curv S] = −1 mod n (RankGapsOnThickCrosses §2.7, Checks), so its inverse has class +1 = c₁^ζ(O(1)); with the other sign −1 ≠ +1 for n ≥ 3 | holds | none |
| 0.3 | Z = ∅; Z = X; h with image in Z; a panel, Z = D | Z = ∅: the whole complex. h⁻¹(j_!j^*ℤ/n) has zero stalks at every geometric point of Y, so its Godement complex is 0 and h^*g = ζ(0)⁻¹ = 1. D_m has the underlying space of D | holds | none |
| 0.4, 0.7 | Spec ℝ, n = 2; n = 1; the line with infinitely many origins | ℝ: class of the quaternions nonzero in H²(ℝ, 𝔾_m), X its own generic point, no generic line. n = 1: x = 0. The non-noetherian line is outside 0.7 and outside the supplier's §3.1 | 0.7 holds; 0.4 as its route and locator read it | C01 |
| 5.1, 5.3 (headline) | least setup for d = 2; m = 2, B = 3, r = 1 | s − j > 6P and d ≥ 2 give d(s − j) > 12P ≥ q.c (RankTestsAndBlockApproximationPartII §3.1). Corner k[x, t]/(x², t³) of dimension 6 = r·m·B | holds given Extract(k)(i) | none |
| 7.3 | n = 1; the API | one carrier of charge g_0 with g_0¹ = 1; flags pull back along ν and ι_φ and neutral bundles restrict to neutral ones, so carriers are calm | holds | none |
| 7.5 (headline) | empty family; rank sets 2ℕ and 3ℕ; a non-torsion class | r = 1; r = 6; determinant gives r·[g] = 0 | holds given the two added units | none |
| 8.1 | e = 0; j = 1; a second trivialisation | Fr_(0,·) = id: the hypothesis itself. j = 1: C_(1,m) is the D_m of the fibre. A unit of O_(C,c)/𝔪^j multiplies sections and stalks, commutes with x and t, is k-linear: an automorphism of the code | holds | none |
| 8.2, 8.3 | κ = 0, ε = 1; deg Δ = 0 | padding = short = 2; route = ℓ_φ^(long − short + 1) (the library's φline·(ℓ_φ^short)⁻¹·ℓ_φ); short·Σ_(j<m)(d(s − j) + q.c) ≤ short·m·(ds + q.c) ≤ long | holds | none |
| 9.1 | e = 0; j = 1 | ranks r and j·r, the tame case of 6.2; j·p^e·r·p^(2e) = j·r·p^(3e) | holds | none |
| 9.4 | the budget | 5 + 2 + 1 + 1 = 9 steps of 1/N | holds | none |
| 10.2 Check | h = 1, 2 with l ≥ h | positions (a, b) with a + b < h: 1 and 3, that is h(h + 1)/2; a request has l ≥ d(h + 6) > h | true | none |
| 11.1 Checks | d = 2, c = 0, (1, 14, 1), p = 2, 3 | target 2·29·9 = 522; 2⁹ = 512 ≤ 522 < 1024; 3⁵ = 243 ≤ 522 < 729; 729² = 531441 | true | none |
| 12.1, 12.2 (headline) | n = 1; N = 2 | one calm bundle of charge 1; q.N = 18 and 9/18 = 1/2 | holds given the four statements | none |

The rows of the last round for the text no repair touched (1.2, 2.2, 3.1, 4.2, 4.3, 5.2, 6.1–6.3, 7.1, 7.2, 7.4, 8.4, 9.5, 10.1, 10.3, 10.5 and the unit added to HeightsRationalPointsAndObstructions) carry computed values and are relied on.

**Library declarations opened at the pins**: Tau Ceti `isRegularLocalRing_stalk_of_smooth` (AlgebraicGeometry/Morphisms/Smooth/Regular.lean; it asks the base locally noetherian with regular local rings), `isIso_pushforwardBaseChange_app_of_isAffineHom` (AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean), `cohomologyPushforwardIsoOfIsAffineHom` (AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean), `pushforwardTensorPullbackIso` (AlgebraicGeometry/VectorBundle/ProjectionFormula.lean), `IsAmple` (AlgebraicGeometry/LineBundle/Ample.lean); Mathlib `Submodule.le_of_le_smul_of_le_jacobson_bot` (RingTheory/Nakayama.lean), `Nat.ModEq.pow_totient` (FieldTheory/Finite/Basic.lean), `iterateFrobeniusEquiv` (FieldTheory/Perfect.lean), `Nat.pow_log_le_self` (Data/Nat/Log.lean). All exist as cited. `SchemeBrauerGroup.toCohomologicalBrauer` is a name of SchemeAndStackFoundations §2.22 on main, not a pinned declaration, and the design cites it as such.

**Supplier citations of the changed sections.** "main" is the supplier's README on main; a pull request is that README at its open head; "design" is the supplier's design README on the board.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 (Check) | SchemeAndStackFoundations Layer 0, the section on Frobenius on line bundles, thickenings and fibres, (e) | pull request 7685: §0.34 | yes: smooth of pure relative dimension n over a perfect field, rank p^(ne) | the Check now has the hypothesis |
| 2.3 (Check) | TwistedBundlesAndHermitianPencilsPartIII §20.1 | design | yes: the base is smooth of relative dimension 1 | |
| Layer 1 Dependencies (3.1) | SchemeAndStackFoundations §0.29 | main | yes | scheme Frobenius |
| Layer 1 Dependencies (3.1, 3.2) | SchemeAndStackFoundations Layer 0, the same section | pull request 7685: §0.34 | yes: (a), (b), (e) | |
| Layer 1 Dependencies (3.2) | SchemeAndStackFoundations §3.3 | main | yes | degrees on curves |
| Layer 1 Dependencies (3.1, 3.2) | RankGapsOnThickCrosses §§1.1 and 1.2 | pull request 7685 | yes | flags, panels |
| Layer 1 Dependencies (3.1, 3.2) | TwistedBundlesAndHermitianPencilsPartIII §§20.1 and 20.2 | design | yes | paths, dilated families |
| 9.2 | RankGapsOnThickCrosses §2.3 | pull request 7685 | yes: pull-back of charge f^*g; (i) V compatible with pull-backs | |
| 9.2 | TwistedBundlesAndHermitianPencilsPartIII §20.3 | design | yes: ι_j^*F is the flag of the jet, ι_j equals ι on the closed fibre | |
| Layer 2 examples | RankGapsOnThickCrosses §1.2 (the conic panel) | pull request 7685 | yes: three conics, four marks a side | |
| 10.4 (Check) | RankGapsOnThickCrossesPartII §15.2 | pull request 7710 | yes: ρ_e = p^(2e)·[k : k^p]^e, ρ_1 = 8 in its Checks | |
| 5.1 | RankTestsAndBlockApproximationPartII §3.1 | design, board pull request 40743 | yes: d(s − j) > 12P ≥ c | |
| 12.2 (unchanged, sampled) | RankTestsAndBlockApproximationPartII §6.4 | the same design | yes: an extractor for #k ≥ 2d, in particular k infinite | |
| 0.7 (unchanged, sampled) | TwistedBundlesAndHermitianPencils §3.1; RankGapsOnThickCrosses §2.7 | pull requests 7673, 7685 | yes: noetherian integral regular; (iii) the generic-line criterion for every scheme | |

The other supplier sections the design cites were resolved in the last round; I confirmed that each still exists under its id at the present heads (RankGapsOnThickCrosses §§1.1, 1.2, 2.1–2.3, 2.7, 2.8; RankGapsOnThickCrossesPartII §§15.1–15.3; TwistedBundlesAndHermitianPencils Conventions (iii), §§1.1, 3.1, 4.3–4.5; RankTestsAndBlockApproximationPartII §§2.1, 3.1–3.5, 4.1–4.4, 6.4, 6.5).

**The dependency check**, whole:

```text
candidate: TwistedBundlesAndHermitianPencilsPartIV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 85 roadmaps, 347 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

**The section check**: 56 lines `UNRESOLVED: … no roadmap has that name`, 31 for RankTestsAndBlockApproximationPartII and 25 for TwistedBundlesAndHermitianPencilsPartIII; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Its closing lines:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at 8de18a3)
sections: 56 finding(s) against 1707d8fc3336 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Duplication and ownership.** No second copy of this roadmap is on main. A search of main and the open heads for x-flatness to an order, pair classes carried by cochain gerbes, jet templates and compression through modules finds no other owner. The three hand-overs still stand at the present heads: TwistedBundlesAndHermitianPencils places carried classes and pair classes in "Part IV, a planned continuation"; RankGapsOnThickCrosses names this roadmap for the readout through a root of unity and the common rank; RankGapsOnThickCrossesPartII names it for compressed families from deformation data. The overlap leads list no dropped id and no conflicting head; the ids only an open head defines are C03.

Overlap check: read RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils, TwistedBundlesAndHermitianPencilsPartII, DivisorClassesOnSurfacesOverFiniteFields; nothing shared: panels, the cochain model, calm bundles and the μ_n bridge are RankGapsOnThickCrosses'; frames, letters, hits and compressed families RankGapsOnThickCrossesPartII's; root data, pairs and curve-zero classes TwistedBundlesAndHermitianPencils'; line bundles trivial along D TwistedBundlesAndHermitianPencilsPartII's; the manuscript's joint statements DivisorClassesOnSurfacesOverFiniteFields' (C02 concerns a sentence about it, not an object).

**Headlines.** From the Summary: carried classes (0.1–0.3), codes of good modules (5.2 with 5.3), common rank (7.5), compression (12.1, 12.2). Each is a statement the layers make with the same hypotheses, and the Summary's first two sentences name the end goal and the chain through Part V. None is statable at the pins, and Conventions (ix) now says that the acceptance test states no theorem.

Downstream use: the compression statement Comp(k) (12.1; the filed §12(a)), 11 clauses: k algebraically closed of characteristic p → Mathlib; panel U → RankGapsOnThickCrosses §1.2; deformation data and sufficiency → TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2; root datum z → TwistedBundlesAndHermitianPencils Conventions (iii); curve-zero α → its §§4.3, 4.4; g carrying c_D·α → 0.3; G_i of index [r] and charge g^i → RankGapsOnThickCrosses §2.3 with 7.4, 7.5; compressed through modules → 10.4; the geometric form → 10.5 with RankGapsOnThickCrossesPartII §15.2; Avail, PushGood, DilateVanish → 2.4, 3.1, 3.2; Extract(k) → Conventions (v), over RankTestsAndBlockApproximationPartII §§2.1, 3.1–3.5.

Downstream use: goodness of the code of a good module (5.3), 6 clauses: panel and marks → RankGapsOnThickCrosses §1.2; setup → RankTestsAndBlockApproximationPartII §3.1; good (c, r) → 1.1; support → 5.1 and 5.2; the code → 4.1, 4.3; good of rank r → RankTestsAndBlockApproximationPartII §3.2 through clause (i).

Downstream use: twisted bundles of one rank (7.5), 4 clauses: ample invertible sheaf → Tau Ceti `LineBundleClass.IsAmple`; torsion g_i → RankGapsOnThickCrosses §2.2; the 𝔾_m-gerbe and its modules → 0.5 with the unit added to HeightsRationalPointsAndObstructions; one rank → the unit added to PurityForFlatCohomology, from its §7.10.

**Filed text.** Compared section by section with the filed text of board issue 40792: Conventions and §§1–13. §§1, 3–9 and 11 are carried with their statements, statuses and citations; §2(c) and §§10(d), 12 carry the rows `corrected: F11` and `corrected: F02` of the first repair, which I checked against the present 2.3 and 10.4, 10.5, 12.1; §7(b′) is 0.5 and §7(b) is 7.2 beside the added 7.5; §13 is the table of thirteen rows in Scope and ownership. The filed citations of RankTestsAndBlockApproximationPartII follow that text to its present numbering (its §§4.3 and 4.4 for the filed §6(b)(iv) and (iii)), and the filed "Part I §4(e)" to §§4.4 and 4.5 of TwistedBundlesAndHermitianPencils. The filed citations of DivisorClassesOnSurfacesOverFiniteFields §§7 and 11 are carried without section numbers, that roadmap's layers having other numbers at its head (C02). This round's repair changed no filed statement.

Filed text: 13 sections compared; departures: none (two rows `corrected: F02` and `corrected: F11`, each checked against its finding).

**Copyright.** Wording: the sixteen library files read this round are Lean code with docstrings of one or two lines; I set the design's prose for the fifteen sampled targets and for six further passages (Conventions (iii) and (v), the routes of 5.2 and 8.3, the Check of 2.3, the unit added to SchemeAndStackFoundations Layer 3) beside them, and no sentence is shared (the longest common run is three words, "any neutral coordinatization" against the design's "any neutral coordinates"). The manuscript is cited only in the comparison table, in the design's own words. Arrangement: the library has modules and no table of contents; the manuscript's contents were compared in the last round, and the layers (classes; modules and endpoint statements; codes; carriers and synthesis; output) do not follow a run of its sections; their order is forced by 5.3 → 6.2 → 6.3, 7.1 and 8.1 → 9.1, 9.4 → 9.5, and 9.5, 10.4, 11.1 → 12.2. Reuse: no table, figure or data is taken over.

Source independence: 21 passages compared with 2 sources, none shared; largest share OAI26lib, 43 of 57 locators; contents compared with OAI26TCD (the formal library has modules, no table of contents): independent.

Research link: The README and OpenAI (2026), OAI26TCD §1.3 and Theorem 3.11, connect twisted-bundle compression to a proposed exclusion proof of the Tate conjecture for surfaces over finite fields and function-field BSD; OAI26lib Assembly/TateSurface.lean takes the compression statement as an input. This reports the documented programme, not a validation of those end theorems.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection's cochain, code and compression programme despite its unrefereed status. The subject is algebraic geometry; the classical extensions use the named gerbe and Brauer suppliers. The source and README connect the work to Tate/BSD; pinned sheaves, cohomology and line bundles provide its lower interfaces.

## Not verifiable

- No Lean was elaborated. "Proved in the collection's Lean development" was checked as the presence of a declaration with a proof term at the locator, not rebuilt.
- The five supplier units exist as text in the contracts and the plan; their files belong to the package stage, so their placement and numbering in the suppliers could not be checked beyond C03.
- Of OAI26lib I read the sixteen files of the sample table and three more of the folder Gerbes while looking for the sign of the readout (second question above); the locators outside the sample rest on the earlier rounds.
- RankTestsAndBlockApproximationPartII was read as a design on the board; it is not accepted, so its numbering can still move.

Automatic checks set aside as false positives: the 56 unresolved-citation lines, in what they say ("no roadmap has that name"): both roadmaps are designs on the board, and every cited section is in them with the statement used. That RankTestsAndBlockApproximationPartII is not yet in the merge order is a fact for the human reviewers below, not a defect this text can repair. Also set aside: the leads on PurityForFlatCohomology §7.16 and EtaleCohomologyFoundations §F.9 (units this design adds) and on `SchemeBrauerGroup.toCohomologicalBrauer` (a name of SchemeAndStackFoundations §2.22).

## Source issues

- none

## For the human reviewers

- RankTestsAndBlockApproximationPartII, which defines the codes, setups and extractors used throughout, is a board design under review and absent from the merge order; this roadmap can be placed only after it.
- Two supplier units carry ids (SchemeAndStackFoundations §2.26, HeightsRationalPointsAndObstructions §2.30) that the pull request adding RankGapsOnThickCrosses also takes; the later merge renumbers (C03).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "506968a272df26664ed92fa2f060ae160ec258ab", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartIV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

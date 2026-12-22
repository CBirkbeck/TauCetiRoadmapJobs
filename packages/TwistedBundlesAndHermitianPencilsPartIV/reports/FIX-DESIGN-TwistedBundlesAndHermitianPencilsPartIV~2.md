# Repair report: FIX-DESIGN-TwistedBundlesAndHermitianPencilsPartIV~2

Review answered: REV-DESIGN-TwistedBundlesAndHermitianPencilsPartIV. It has eleven findings (F01–F11), two small corrections (C01, C02) and no format notes. The review's body also calls the findings R01–R11. Files changed:

- `packages/TwistedBundlesAndHermitianPencilsPartIV/design/README.md`
- `packages/TwistedBundlesAndHermitianPencilsPartIV/design/plan.json`
- `packages/TwistedBundlesAndHermitianPencilsPartIV/sources.toml`: four more files of the formal library, read through the sources service, are recorded in the version note.

A design has no `Suggested.lean`. So no Lean was run and there was no `#check` pass.

## F01 (P1) — applied

The finding is right. Take X = Spec k, Y = Spec k[ε]/(ε²), M = O_X, M′ = O_Y and x = t = 0. Then f^*M → M′ is the identity, but the corner map is k → k[ε]/(ε²), from dimension 1 to dimension 2. The formal library's `Node.Change.hom` takes a map of module sheaves over f whose stalk maps M_(f(p)) → M′_p are bijective (OAI26lib, the worker's extraction of `JetCompression/CornerCodes/Code.lean`, line 101–105). The filed §4(b)(iii) asks the same.

- 4.2(iii), old: "f^*M → M′ bijective on the stalks".
- 4.2(iii), new: u : M → f_*M′ whose stalk maps M_(p^X) → M′_(p^Y), semilinear along the local homomorphism, are bijective at every site.

The route now explains why such a bijection passes to the quotients by t^B. Two more changes:

- The dual-number example is a new Check.
- Code.lean is added to the locator.

The same pattern appears in two other places:

- 9.3's route now derives the semilinear bijectivity from ν being bijective on local rings at the marks (TwistedBundlesAndHermitianPencilsPartIII §24.1).
- 4.1's API and 6.3's B → model_i use f = id, where the two hypotheses coincide.

## F02 (P1) — applied

The finding is right. RankGapsOnThickCrossesPartII §15.2 defines pushes along F_e, hits and compression only for panels with π smooth, over k with [k : k^p] finite, and for calm G. Its caution sets aside the formal library's module form.

The formal library's `HitsCarrier`, `Compressed` and `Compression` have no smoothness binder. `HitsCarrier` quantifies over every neutral E of index M (#M = r·p^(2e)) whose sheaf is isomorphic to the Frobenius push of G's sheaf (OAI26lib, the worker's extraction of `JetCompression/Spec.lean`, line 43–73). `Panel.output` takes any G (the extraction of `JetCompression/Output.lean`, line 101–107).

I applied the review's first option: the filed form is kept, the smooth form stays beside it, and a new section compares them.

- **10.4.** It now defines *hits through modules* and *compression through modules* on every panel. These are the formal library's notions, read for bundles with neutral restriction. 10.4 proves the output for every panel, for G with neutral restriction to D_(mp^e). The hypotheses "U.X smooth" and "G calm" are gone.
- **New 10.5.** On a perfect k with U.X smooth and G calm, hit through modules ⇔ hit (§15.2), and the same for compressed families. The two quantifications run over the same bundles: a neutral E with V(E) ≅ pushed(G, e, h) has the class of a push (RankGapsOnThickCrosses §2.3(i); RankGapsOnThickCrossesPartII Conventions, §§15.1(iii), 15.2).
- **12.1.** Comp(k) is restated as filed, for every panel, with compression through modules. Its geometric form, for U.X smooth with compression in the sense of §15.2, follows by 10.5.
- **12.2.** It now covers every panel, plus the smooth clause.
- **10.3(iii).** Now stated for every module on D_(mp^e), which covers every G. The old text restricted it to calm G.
- **7.1.** pushed(G, e, m) is now defined whenever G|_(D_(mp^e)) is neutral.

Other places updated for the same pattern: the Summary, Conventions (iv), the Layer 4 introduction, Dependencies, Scope and ownership, Downstream consumers and the contracts.

Two new Checks:

- 10.4: over a non-perfect field the size #M = r·p^(2e) makes hits through modules vacuous (ρ_1 = 8 against 4r).
- 10.5: smoothness is needed for §15.2's notion.

## F03 (P1) — applied

The finding is right. RankTestsAndBlockApproximationPartII is not on main, has no open pull request and is not in the merge order. Its design is still under review on the board: the round-14 review asks for changes, at head 585946f.

The filed status is "given the extraction statement".

- **Old Conventions (v):** extraction was discharged by "cited theorems, never hypotheses".
- **New Conventions (v):** it defines the extraction statement Extract(k) with clauses (i)–(v). These are RankTestsAndBlockApproximationPartII §§4.1, 4.2, 4.3, 4.4 and 6.4 read over k.
- **Conventions (vi):** Extract(k) is now a fourth named statement. It is a hypothesis of 5.3, 6.2, 6.3, 8.3(ii), 9.1, 9.4, 9.5, 12.1 and 12.2.

Routes, statuses, the Summary, the contracts, Downstream consumers and the 12.2 Check ("Uses of the extraction statement") follow. Nothing of extraction is restated here.

The rest of the finding asks to make RankTestsAndBlockApproximationPartII an earlier supplier. That is the intake's merge-order decision, outside this package. Its definitions (corners, setups, codes) are still cited by section, as the review asks.

## F04 (P2) — applied differently

The finding is right that the five units had no ids. I placed each at the next free id on main, by the rule for additions:

| Unit | Supplier and layer | Id | Why this id |
|---|---|---|---|
| Twisted modules on 𝔾_m-banded gerbes | HeightsRationalPointsAndObstructions Layer 2 | §2.30 | last unit is 2.29 |
| Common rank of twisted sheaves | PurityForFlatCohomology Layer 7 | §7.16 | last unit is 7.15 |
| Layers of modules flat along a multiple divisor | SchemeAndStackFoundations Layer 2 | §2.26 | last unit is 2.25 |
| Riemann–Roch along a divisor | SchemeAndStackFoundations Layer 3 | §3.9 | last unit is 3.8 |
| Gerbes neutralised along a closed subscheme | EtaleCohomologyFoundations Layer EC.3 | §F.9 | last unit is F.1; F.2 and F.4 are cited after a bare § in that README, and F.3, F.5–F.8 are headings |

Changes in the README:

- Every prose citation and every status line now names the id: 0.5, 0.6, 1.1, 5.2, 7.5, 8.3, Scope and Downstream consumers.
- Each contract entry is headed by its id.

Changes in the plan:

- Each `gaps[].detail` now holds the whole unit as the package writes it into the supplier: heading, statement, route, a needs line in the supplier's form, and Checks.

Not done, with the evidence:

1. **No `additions/` files.** This lane may edit only `design/README.md`, `design/plan.json` and `sources.toml`. The brief lists these five plan gaps as "the statements the design planned for suppliers", which is the design-stage record from which the package writes `additions/`. The TwistedBundlesAndHermitianPencilsPartIII design was accepted with the same treatment (its second review: "repaired as far as a design can").
2. **Needs lines and Dependencies stay in layer form**, for example "SchemeAndStackFoundations Layer 2 (its section on …)". An id that main lacks would add blocking UNRESOLVED lines. The package replaces them by the ids once it writes the units.
3. **The plan keeps its `gap:` prerequisites**, which point to these records.

None of the five belongs to a completed roadmap or to one still in a pull request. All are active on main, so stating them here instead would depart from the filed text, which files them as additions.

Id collisions at open heads:

- SchemeAndStackFoundations §2.26 is also added by #7685, #7673 and #7710.
- HeightsRationalPointsAndObstructions §2.30 is also added by #7685.

The second to merge renumbers its unit and its citations. Those pull requests are earlier in the order, so ours will move at the port. The worker does this.

## F05 (P2) — applied

The finding is right. In 0.1, carrying means z(c) = g⁻¹. Then (z∘u)(u⁻¹c) = z(c), so the class carried along z∘u is u⁻¹x.

- 7.4 Check, old: u·c_D·α.
- 7.4 Check, new: u⁻¹·c_D·α, with the witness n = 5, u = 2: x becomes 3x, as 2·3 = 1 mod 5.

This agrees with c₁^(ζ∘u) = u⁻¹·c₁^ζ in TwistedBundlesAndHermitianPencilsPartIII §24.2, Checks. A test was added to the plan. No other place states a root change.

## F06 (P2) — applied

The finding is right. A unit t gives t^B·M_p = M_p, so the corner is 0.

- 4.3 Check, old: "would not cut the corner down to finite dimension".
- 4.3 Check, new: "the unit axis kills the corner, giving dimension 0 instead of r·m·B (0 instead of 6 for m = 2, B = 3, r = 1)".

The plan test was changed the same way.

## F07 (P2) — applied

The finding is right: at r = 0 all three terms are 0.

- 8.2 Check, old: the last step was strict (<).
- 8.2 Check, new: ≤ long·r, strict exactly when r ≥ 1.

Strictness for r ≥ 1 holds because short = ε·padding ≥ 2: a travel has ε ≥ 1 (TwistedBundlesAndHermitianPencilsPartIII §20.4). 8.3's route already used the weak form. The plan test was updated.

## F08 (P2) — applied

The finding is right: with M = J = 0 the zero map is a channel and is k-linear for every σ.

- 10.1 Check, new: "a channel to a corner J ≠ 0 is not k-linear unless σ = id". The argument: surjectivity gives read(v) ≠ 0, and then read(c·v) = σ(c)·read(v) ≠ c·read(v).
- The 𝔽_4 example is kept.
- The M = J = 0 case is added.

The plan test was updated.

## F09 (P2) — applied

The finding is right. On ℙ¹ with E = O ⊕ O(2), End(E) = O² ⊕ O(2) ⊕ O(−2) has h⁰ = 5, while Mat₂(O) has h⁰ = 4.

- HeightsRationalPointsAndObstructions §2.30 Check, old: "End the matrix algebra".
- New: End(E) is an Azumaya algebra of trivial class that is locally, not globally, a matrix algebra, with the ℙ¹ witness; End(E) = Mat_r(O_X) when E = O_X^r.

The README contract and the plan unit were both changed. No other text claims a global matrix algebra.

## F10 (P2) — applied

The finding is right. With F = ⊕_(i≥0) O on Spec k[t], the sections of Hom(F, O) on X are ∏ k[t] and on D(t) are ∏ k[t, t⁻¹]. The tuple (t⁻ⁱ)_i is not in (∏ k[t])[1/t].

HeightsRationalPointsAndObstructions §2.30, old: "duals negate them; Hom … has weight w − v", with no finiteness. New:

- Duals of finite locally free modules negate weights.
- Hom(F, E) has weight w − v. It is quasi-coherent when F is of finite presentation: locally it is the kernel of E^b → E^a. These are the cases every use here needs.
- The counterexample is a Check.

## F11 (P2) — applied

The finding is right. The design had defined sampling only for g with g|_D = 1 and n prime to p. The filed §2(c) and `Samples` (the extraction of `HermitianEndpoint/Spec.lean`, line 53–64) define it for every g and n, through the formal library's sheaf of sections. The filed Conventions (i) leave the module of a non-neutral restriction unspecified, and this roadmap attaches modules to neutral bundles only.

2.3 now defines sampling for every n ∈ ℕ and every g ∈ Gerb(X). It quantifies over the G′ whose restriction to C_(jp^q, mp^q) is neutral.

- When g|_D = 1 and n is prime to p, every G′ is neutral there, by RankGapsOnThickCrosses §2.8 (L2). This proof is kept.
- When g|_D ≠ 1 or g^n ≠ 1 the condition is empty.

A new Check records both. This corrects the filed definition (see the Filed text table). Conventions (iv) explains the difference from the formal library's total construction.

## Small corrections

- **C01, applied.** The 9.1 locator now names JetCompression/Synthesis.lean (Stable, stable) beside Boundary.lean, in the README and the plan.
- **C02, applied.** The Layer 4 example now reads "For d = 2, c = 0 and the request (1, 14, 1)": target 522, b = 729, P = 531441.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2(iii) | dual numbers; f = id; ν of 9.3; B ≥ 1 | dual numbers: stalk map k → k[ε]/ε² is not onto; corners 1 → 2. f = id: it is 4.1's API. ν: O_(A,ν(p)) ≅ O_(U,p) gives a bijection modulo x^(mp^e). Semilinear u maps t^B·M onto t^B·M′ | holds | hypothesis restored; Check added |
| 4.3 Check | m = 2, B = 3, r = 1 | correct axis gives 6 monomials; unit axis gives 0 | true | rewritten |
| 7.4 Check | n = 5, u = 2, x = 1; n = 1 | u⁻¹ = 3, 2·3 = 6 ≡ 1; the old 2x gives 2·2 = 4 ≢ 1; n = 1 has only u = 1 | true | u → u⁻¹ |
| 8.2 Check | r = 0; r = 1, κ = 0, ε = 1, m = 1, d = 2, s = 7, q.c = 0 | r = 0: 0 ≤ 0 ≤ 0. r = 1: 28 ≤ 28 < 30 = 2·15 | weak always, strict for r ≥ 1 | rewritten |
| 10.1 Check | 𝔽_4, ω; M = J = 0 | ω² ≠ ω as ω ∉ 𝔽_2; the zero map has kernel 0 = t^l·0 and is linear | true | J ≠ 0 added |
| 2.3 sampling | g = 1, n = 1; n = 0; p ∣ n > 1; g|_D ≠ 1; g^n ≠ 1; admissible g | n = 1: g′ = 1 and G′ is neutral. n = 0: p^q = 1 forces q = 0, vacuous. p ∣ n: p^q ≢ 1 for q ≥ 1, vacuous. g|_D ≠ 1: G′|_C has charge restricting to g|_D ≠ 1, so none is neutral. g^n ≠ 1: (g′|_X)^n = 1 is impossible. Admissible g: (L2) gives g′|_C = 1 | defined for every g; agrees with the design's old definition on admissible g | corrected: F11 |
| 7.1 definition | G calm; G with neutral restriction only to D_(mp^e) | calm: defined for all e, m; otherwise defined at that (e, m) only | holds | domain widened |
| 10.3(iii) | a = 0; e = 0 | Fr_(0,h) = id with m = h; Fr_(0,m) = id: both sides equal | holds for every module | stated for every module |
| 10.4 definitions | r = 0; k = K(s), char 2, U.X smooth; U.X singular | r = 0: M = ∅ and E = 0 ≅ pushed = 0. k = K(s): the direct image has rank 8r against #M = 4r, so there is no E and the hit is vacuous. Singular U.X: if the direct image is not locally free there is no E | defined; vacuity recorded | Check added |
| 10.4 output | P = p^a, #M = r·p^(2(e+a)) | dim τ = r·p^(2e)·P² = #M; D_(mp^e) = D_(hp^(e+a)) as m = h·p^a; no step uses smoothness or calmness | holds on every panel | U.X smooth and calm removed |
| 10.5 | k perfect, U.X smooth, G calm; e = 0 | ρ_e = p^(2e), so #M agrees; e = 0: F_0 = id and both sides are G|_(D_h) re-indexed. Pushes ⊆ module-form E, and module-form E ≅ push by §2.3(i) | equivalence | new section |
| 12.1 / 12.2 | n = 1; singular panel; smooth panel | n = 1: one calm bundle, compressed through modules. Singular panel: the route uses no smoothness of U (5.2, 7.1 via PushGood(k), 9.3 via D). Smooth panel: 10.5 gives the geometric form | holds | every panel, plus geometric form; Extract(k) a hypothesis |
| Extract(k) hypotheses | 5.3 with M = 0; 6.2 with a = 1 | M = 0: the zero code is good of rank 0 by clause (i). a = 1: Iter of one copy is an isomorphism, rank r by clause (iv) | statements unchanged | hypothesis added |
| HRPO §2.30 Hom / dual | F = ⊕_(i≥0) O; F finitely presented | (t⁻ⁱ)_i is not in (∏k[t])[1/t]; F = coker(O^a → O^b) gives Hom = ker(E^b → E^a), quasi-coherent | restricted correctly | F10 |
| HRPO §2.30 End Check | ℙ¹, O ⊕ O(2); O^r | h⁰ = 1 + 1 + 3 + 0 = 5 against 4; End(O^r) = Mat_r(O) | true | F09 |
| PFC §7.16 | m = 0; Spec ℝ quaternions | r = 1 serves; R = {2, 4, …} | true | id and Check added |

## Checks

**Dependency check** (output, whole):

```text
candidate: TwistedBundlesAndHermitianPencilsPartIV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 274 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

**Section check.** 58 lines of output: 56 UNRESOLVED lines and the two summary lines below. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at 8de18a3)
sections: 56 finding(s) against dafb15fc54d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every UNRESOLVED line reads "no roadmap has that name", for one of two suppliers that exist only as board designs:

- RankTestsAndBlockApproximationPartII: 31 citations, of §§2.1, 3.1–3.5, 4.1, 4.3, 4.4, 6.4 and 6.5.
- TwistedBundlesAndHermitianPencilsPartIII: 25 citations, of §§20.1–20.4, 24.1 and 24.2.

These are the same 56 citations as before the repair, at shifted line numbers. The new sections (10.4's new Needs, 10.5) add none. Their citations of RankGapsOnThickCrossesPartII §§15.1–15.2 and RankGapsOnThickCrosses §2.3 resolve at #7710 and #7685.

The TwistedBundlesAndHermitianPencilsPartIII lines are not a defect of this README. That roadmap is in the merge order as an accepted design, and the checker reads only main and content pull requests. The RankTestsAndBlockApproximationPartII lines are the F03 dependency.

**Other checks.**

- `sources check sources.toml`: 0 problem(s).
- Gate failure "`sources.toml`: source 2 (OAI26lib): `version_note` is 1492 characters". The note is now 876 characters, under the gate's limit of 1000. It names the same files, commit and sections as before. Each of the six extra files keeps the first 12 characters of its sha256, and the glosses of the declarations were dropped. The manifest-text check now returns no problem, and the sources check still gives 0 problem(s). Nothing else changed.
- Plan validator `validate_plan`: `[]`. The plan now has 46 targets (10.5 is new), 51 tests and 5 gap records.
- `roadmaps resolve` on the README gives four leads:
  - RankTestsAndBlockApproximationPartII §3.1 and TwistedBundlesAndHermitianPencilsPartIII §§20.1: as above.
  - EtaleCohomologyFoundations §F.9 and PurityForFlatCohomology §7.16: the units of F04, written at the package stage.
  - No Lean name is found nowhere.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.4 | RankGapsOnThickCrossesPartII §15.2 | #7710 | yes | letters, frames, framing for any panel |
| 10.4, 10.5 | RankGapsOnThickCrosses §2.3 | #7685 | yes | neutral bundles, V(A); (i) full faithfulness |
| 10.5 | RankGapsOnThickCrossesPartII §15.1 | #7710 | yes | (iii) V(push) = direct image |
| 10.5 | RankGapsOnThickCrossesPartII §15.2 | #7710 | yes | Frobenius rank route, pushes of every index M, hits and compression for π smooth |
| 10.4 | RankTestsAndBlockApproximation §§1.1, 1.3 | #7661 | yes | tuples, approximability |
| 7.4 Check | TwistedBundlesAndHermitianPencilsPartIII §24.2 | board design | yes | c₁^(ζ∘u) = u⁻¹·c₁^ζ |
| 8.2 Check | TwistedBundlesAndHermitianPencilsPartIII §20.4 | board design | yes | travel has e ≥ 1 |
| Conventions (v) | RankTestsAndBlockApproximationPartII §§4.1–4.4, 6.4 | board design at 585946f only | yes at that head | F03; not on main, in no open pull request and not in the order |

## Ownership against open work

The new notions are the hits and compression through modules (10.4). They are the formal library's form of RankGapsOnThickCrossesPartII §15.2, which that roadmap's caution explicitly declines. I searched for "through modules", HitsCarrier and every-panel compression in the open roadmaps and found no other owner. Scope and ownership says why they are stated here.

## For the maintainer

- **RankTestsAndBlockApproximationPartII.** It is still a board design (round 14, needs changes) and is not in the merge order. This roadmap cites its §§2.1, 3.1–3.5, 4.1–4.4 and 6.4–6.5 at that design's numbering. The intake must place it before this roadmap, or this design waits for it.
- **12.1 changed shape.** Comp(k) is now the filed every-panel statement with compression through modules, and its geometric form (U.X smooth, §15.2's compression) is a separate clause. Part V and RankGapsOnThickCrossesPartII §15.3 use the geometric form. No other roadmap cites a changed id of this design.
- **Supplier ids at the package stage.** The package writes the five units from `plan.json` `gaps[].detail`, at §2.30, §7.16, §2.26, §3.9 and §F.9, and then replaces the layer-form citations on the Needs lines and in Dependencies by those ids. Two of the ids collide with open pull requests (F04).

## Beyond the filed text

- 10.5, the comparison of hits through modules with §15.2's hits on smooth panels.
- The definitions of hits and compression through modules (10.4).
- The geometric form of Comp(k) (12.1) and the smooth clause of 12.2.
- Extract(k) written out with its five clauses (Conventions (v)).
- New Checks in 2.3, 4.2, 4.3 and 10.4.
- The supplier-addition ids, and the full unit texts in the plan.

## Doubts about the filed text

None new. The filed Conventions (i) leave the module of a non-neutral twisted bundle unspecified. That is behind the corrections to §2(c) and §10(d) below.

## Filed text

| filed section | where | row |
|---|---|---|
| Conventions (i) | Conventions (iv) | reworded: modules of neutral restrictions only; the formal library's total sheaf of sections is named, and where its statements quantify over every bundle (2.3, 10.4) the form here is said |
| §2(c) | 2.3 | corrected: F11. Filed: sampling for every g, covering the pushes of "the module of G′|_C" for every G′, a module the filing leaves unspecified when G′|_C is not neutral. Now: for every n and g, over the G′ with neutral restriction to C, which is every G′ when g|_D = 1 and n is prime to p |
| §4(b)(iii) | 4.2(iii) | same: the filed semilinear stalk hypothesis restored (F01) |
| §4(c) | 4.3 | same (Check corrected, F06) |
| §5(c) | 5.3 | same: "given the extraction statement" restored (F03) |
| §6(b), §6(c) | 6.2, 6.3 | same: given the extraction statement (F03) |
| §7(a) | 7.1 | reworded: pushed(G, e, m) is defined where G|_(D_(mp^e)) is neutral, for instance for pointed (calm) G; the filing's module of a non-neutral restriction is unspecified; the statement, for pointed G, is unchanged |
| §7(d) | 7.4 | same (Check corrected, F05) |
| §8(b) | 8.2 | same (Check corrected, F07) |
| §8(c) | 8.3 | same: the second clause given the extraction statement (F03) |
| §9(a), §9(d), §9(e) | 9.1, 9.4, 9.5 | same: given the extraction statement (F03) |
| §9(c) | 9.3 | same (route only, F01) |
| §10(a) | 10.1 | same (Check corrected, F08) |
| §10(c) | 10.3 | same: (iii) for every module on D_(mp^e), hence every G; the calm restriction removed (F02) |
| §10(d) | 10.4 | corrected: F02. Filed: "G a twisted bundle …, then G is hit (RGTC II §15(b))" on every panel. Now: every panel, G with neutral restriction to D_(mp^e) (the filed module of a non-neutral restriction is unspecified), concluding "hit through modules", the formal library's notion; for U.X smooth and G calm, hit in §15.2's sense (10.5) |
| §12(a) | 12.1 | reworded: every panel as filed, with "compressed" read as compression through modules (10.4), which is §15.2's compression where that is defined (10.5); given the four inputs, as filed (F02, F03); geometric form added |
| §12(b) | 12.2 | same as filed (every panel, given the four inputs), with compression through modules, and §15.2's on smooth panels (F02, F03) |
| §12 uses of the extraction statement | 12.2, Checks | same: the clauses named (F03) |
| §§5, 7 Needs (the additions) | contracts; plan gaps | reworded: the units carry the ids §2.26, §3.9 (SchemeAndStackFoundations), §7.16 (PurityForFlatCohomology), §2.30 (HeightsRationalPointsAndObstructions), with F09 and F10 applied to the last (F04) |

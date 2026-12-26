# Review of TateShafarevichFiniteness (pull request #9248 at a0e4521)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 46 changed lines since `bd054d8`. Accepted with no finding: the new sections 2.5 and 3.6 describe the OpenAI collection's Lean route accurately (all 53 files they name exist at openai/math 25d68c0, and 52 were read at the declarations, class arguments, universe levels and bounds the text gives), and the Mathlib and Tau Ceti names and supplier sections they cite exist at the pins and on main. Three small corrections (the two sections are scheduled units that plan no work; the description calls (i) of 2.1 "the period bound"; 3.6 points to a Scope entry that does not exist) and three format notes remain, none blocking; nothing new is left for a human beyond the licence question carried from earlier reviews.

## C01 — Sections 2.5 and 3.6 are scheduled as units of work but ask for none

A section is the unit the project cites, schedules and marks done. A goal that assigns 2.5 or 3.6 therefore hands an implementer nothing to prove. 2.5 says "The model, the classes named below and the deductions are the collection's and are not planned here" (line 202), and 3.6 says the same of its statements (line 334). What the two sections contain is an accurate map of OAI26lib's route. When a roadmap describes existing formal work, the repository's README (Porting existing work) asks for such a file-by-file map to sit in a clearly secondary provenance section.

The author could choose either of two repairs. One is to state in each section what Tau Ceti is to prove: in 2.5 at least the comparison of (e), that (LF+) is (i) of 2.1 in the lowest universe, and the deductions (J) ⇒ (B) ⇒ (LF+), with their hypotheses stated rather than named (SAV.PV.CubeLaw is only named). The other is to move the two descriptions to an unnumbered section after the layers, beside Downstream consumers. No citation would need to follow: no roadmap on main or in an open pull request cites TateShafarevichFiniteness §2.5 or §3.6.

## C02 — The description calls (i) of 2.1 "the period bound" and says the roadmap follows the formal development

The description's first bullet reads "The formal development that the roadmap follows reaches the period bound, (i) of 2.1, through predicates stated on its own model". That names the wrong predicate. (i) of 2.1 is the finiteness of every Ш (README line 122) and the period bound is (iii) (line 124); 2.5 says the development reaches (i) through a bound on periods (line 202). Nor does the README follow the development: its routes are its own (2.2, line 154). The bullet could open: "The collection's formal development (OAI26lib) reaches (i) of 2.1, in the lowest universe, through period predicates stated on its own model of a complex abelian variety in a projective embedding."

## C03 — 3.6 sends the reader to Scope and ownership for what is not planned, but the list there does not name 3.6's statements

3.6 says (line 334): "Like those of 2.5, the statements are the collection's and are not planned here (Scope and ownership)". The list "Not planned here" (lines 377–382) names:
- the ambient formulation, with SAV.NoSimpleBad, SAV.NoBad, SAV.afterBaseChange and SAV.main;
- the statements on zeros of zeta functions;
- the manuscript's applications;
- the manuscript's own objects and last step.

It does not name the collection's elliptic route (MainStatement with its two joints), the classes EdgeCollision and EdgeCollisionV, or the detection theorems. One bullet there would close the gap, for instance: "The collection's elliptic route to its statement over ℚ, and its digit with the collision classes EdgeCollision and EdgeCollisionV and the detection theorems (3.6)."

## N01 — The quantifier in the twist's smoothness condition can be misread

In 2.5(a), line 204, "the point 0 is fixed under ∗ by every element of Aut(ℂ/F) that fixes some number field in ℂ pointwise, the field depending on the twist" can be read with "some" inside the relative clause. On that reading every automorphism qualifies, since every automorphism fixes ℚ, so every cocycle would vanish. The following says what `smooth_zero` of SAV.Twist says: "for some number field K ⊂ ℂ, depending on the twist, every element of Aut(ℂ/F) that fixes K pointwise fixes 0 under ∗".

## N02 — The OAI26lib entry names no commit, though the change adds about sixty locators into its files

All of those locators hold at openai/math 25d68c0, the head of the repository since 20 December 2026. Naming that commit in the References entry would keep them resolvable when files move.

## N03 — Untouched text: README, the *Needs:* lines of 1.2 (line 67), 2.1 (line 132) and 3.2 (line 267)

The Checks at lines 72, 139 and 271 use 1.1, 2.4 and 3.1, and 3.2(a) uses `TauCeti.AddCommGroup.maxDivisible`. These could be added to those lines, the first three marked as used by a Check only. This note is carried over from the previous review.

## Previous findings

The previous report (of pull request #7619, whose text is now on main) had no R-findings.

- C01 — repaired: 3.4 now reads "MilneADT, Remark I.6.7, p. 77, shows that Sel_(p^∞)(A/K) and Ш(A/K)[p^∞] each have a subgroup of finite index isomorphic to a finite power of ℚ_p/ℤ_p" (line 301).
- N01 — not repaired, in untouched text: written again above as N03.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.5(a): twist, cocycle g ↦ g∗0, period | the one-point ambient X; the twist from the Reichardt–Lind class of 1.1 | one point: cocycle 0, period 1. Reichardt–Lind: class of order 2 in Ш(E/ℚ)[2]; inflation injective, so a twist of period 2 | agrees | none |
| 2.5(a): "0 fixed by every element fixing some number field" | literal reading against intended one, on the Reichardt–Lind twist | literal: every g fixes ℚ, so g∗0 = 0 for all g, period 1. Intended (K = ℚ(√2)): period 2 | readings differ; the appositive selects the intended one | N01 |
| 2.5 Check 2: not unbounded ⇔ some m divisible by every period | periods {1, 2, 4}; periods {2^n : n ≥ 0} | m = 4 works; no m is divisible by every 2^n, so unbounded | agrees with SAV.GAction.not_unbounded_iff | none |
| 2.5 Check 3: period ≤ [K : ℚ] for a point fixed over K | Reichardt–Lind twist, point at infinity over ℚ(√2) | period 2 ≤ [ℚ(√2) : ℚ] = 2 | agrees, sharp | none |
| 2.5(d): period ≤ [F′ : ℚ] · period of the restriction | Reichardt–Lind class, F′ = ℚ(√2) | restriction is 0, of period 1; 2 ≤ 2 · 1 | agrees with Twist.period_le_rest, sharp | none |
| 2.5(d) outline: fewest 2-torsion points ⇒ simple | X = E × E′, H = E × 0 | X has 16 points killed by 2, H has 4; complement K = 0 × E′; unboundedness passes to H or K | agrees with simple_min | none |
| 2.5(e): (LF+) ⇔ (i) of 2.1 in `Type` | k = ℚ, K = ℚ(√2), A the Reichardt–Lind Jacobian | Ш_loc(A/ℚ) = Ш(A/ℚ) contains the class; Ш_loc(A/K) = Ш(A_K/K), where it dies; SAV.AbVar and Tau Ceti's AbelianVariety have the same four fields | K = k gives (i); (i) for A_K gives (LF+) | none |
| 2.5 Check 4: centres at primes only | the real place of ℚ | a twist asks nothing at ∞; Ш_loc's condition at ∞ is unused, and the map to twist classes is still defined | agrees | none |
| 3.6(c): 1/P⁴ < 1/(10^50·P), elliptic | Param with t = ⌈e^(10^100)⌉ | P = 2^(100t), so P³ = 2^(300t) > 10^50 (needs 300t > 167) | holds | none |
| 3.6(c): 1/P⁴ < 1/(Y^20·P), abelian | ParamV: Y ≤ t^(10^−8), P = X^(100(1+dim)) | Y^20 ≤ t^(2·10^−7) < 2^(600t) ≤ P³ | holds | none |
| 3.6 Check 1: collision at some edge, detection at every edge | collision at e₁, detection only at e₂ ≠ e₁ | \|digit(e₁)\| ≤ P^−4 and digit(e₂) ≥ bound are compatible; with detection at every edge, contradiction at e₁ | agrees | none |
| 3.6 Check 3: coefficient Y^−20 in the abelian bound | Y = e^(10^100), and Y → ∞ along largeV g | coefficient e^(−2·10^101), tending to 0; not c/P with a fixed c > 0 | agrees | none |
| description: "the period bound, (i) of 2.1" | E × E′ over ℚ | (iii) says nothing of E × E′, which is not geometrically simple; (i) asserts Ш(E × E′/ℚ) finite | different predicates | C02 |

Rows for the untouched statements stand as in the earlier reviews.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | SelmerIwasawaCohomology §2.12a | yes, on main | yes | the local H¹ comparison that makes Ш_loc(A/K) the Ш of the Conventions (2.5(e)) |
| 2.5 (comparison, not on *Needs:*) | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | simplicity, compared with SAV.AV.Simple |
| 2.5 (comparison, not on *Needs:*) | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | Poincaré reducibility, compared with the model's complement |
| 2.5 (comparison, not on *Needs:*) | RiemannHypothesisStatementsAndConsequences §9.9 | yes, nested under RiemannHypothesisForDirichletLFunctions on main | yes | ψ_K(x) = x + O(x^σ log² x) when zero-free right of σ; σ = 1/2 gives the error order of PNT.Effective |

Downstream use: 2.2, the equivalence of (i)–(v). Its clauses and providers are unchanged from the earlier reviews (1.1–1.4, 2.1, 2.3, 2.4, SatoTateGroups §§8.2–8.3, AbelianSchemesAndArithmeticModuli §§A2.3, A2.5). 2.5 and 3.6 provide none of its clauses and use none of them.

- OAI26lib locators: all 53 files the change names exist at openai/math 25d68c0 (the repository's head); 52 were read at the declarations named (all but ShaAV/PV/Product.lean), including class arguments, universe levels and numerical bounds. No discrepancy was found.
- Library declarations opened at the pins: `TauCeti.complexProjectiveZeroLocus` (TauCeti/LinearAlgebra/Projectivization/ZeroLocus.lean), `TauCeti.IsSemilinearTorsor` (TauCeti/Topology/Algebra/Torsor/Semilinear.lean), `TauCeti.ContCohomology.H1` (…/ContCohomology/LowDegree.lean), `NumberField.ExtendedRiemannHypothesis` (…/RiemannHypotheses/HalfPlane.lean), `TauCeti.AlgebraicGeometry.AbelianVariety` (Basic.lean); Mathlib `IntermediateField.fixingSubgroup` (FieldTheory/Galois/Basic.lean), `NumberField.finite_of_discr_bdd` (NumberField/Discriminant/Basic.lean), `WeierstrassCurve.Affine.Point` (EllipticCurve/Affine/Point.lean).
- Cross-roadmap citations of the changed text resolved on main: the 4 in the table.
- Automatic checks: all passed at this head. Rerun gate: every count 0, OK. Dependency check: `depcheck: 155 roadmaps, 803 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged by the change): exit 0; the only warnings are four `declaration uses sorry`, at lines 161, 234, 244 and 289.
- Fingerprints: the 11 units recorded `editorial` each change only by the new sentence of a layer introduction or the new line of a layer's Dependencies (the diff has 0 deletions). No statement of 2.1–2.4 or 3.1–3.5 changes, so `editorial` holds.
- Title and description read against the head: one sentence wrong (C02). Outside the folder, nothing changes but the record file; `metadata.toml` has `core = true`. No open pull request changes this roadmap or drops an id it cites.
- Filed text: none found.

Overlap check: I read PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and DivisorClassesOnSurfacesOverFiniteFields (open) for the objects of 2.5 and 3.6. I also searched every roadmap for the collection's classes and for "collision bound", "detection bound" and "pairing increment". Nothing is shared: no other roadmap states the ambient model, (J), (B), (LF+), EdgeCollision or the detection bounds. The earlier audit of EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AbelianVarietiesOverFiniteFields and SelmerIwasawaCohomology stands.

Source independence: changed passages only. I compared 10 passages of 2.5 and 3.6 with the docstrings and statements of OAI26lib (Twist, Twist.Hard, PV.Full, AV.Standard, Slack, MetricKit, Poincare/Reduction, Twist/Class, TensorModel.digit, EdgeCollisionV). No wording is shared beyond terms of two or three words ("extra digit"). All locators of the changed passages are OAI26lib, about sixty. No layer is added, removed or reordered, so the contents were not compared.

Research link: Layer 2 is the reduction (Lemma 1.3) on which OAI26TSF (2026) rests its claimed proof of the Tate–Shafarevich conjecture (Tate 1966, p. 420). The new 2.5 and 3.6 record how OAI26lib's Lean reaches that theorem and its elliptic case over ℚ. This rests on the README, Tate66 as read in earlier reviews, and the OAI26lib files read here.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance: the new 2.5 and 3.6 state OAI26lib's period predicates, deductions and digit bounds (openai/math, read at 25d68c0); the headlines stay OAI26TSF Theorem 1.1, Lemma 1.3, Corollaries 1.8 and 30.1. Field: number theory. No author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- The definitions of sites (positive weights of sum 1), registers and tapes in 3.6(b): the OAI26lib file that defines Site (HeckeWeil folder) was not located, since the repository's tree listing is truncated and the file is not cached. The digit, packet, tag, edge and bill types were read.
- The last sentence of 2.5(e) (the field L from the torus count, inertia and Hermite's theorem): the lemmas behind LevelFinite were not traced.
- Carried from earlier reviews, in untouched passages: LangTate58 (JSTOR only) and Mumford66 (paywalled) were not read. OAI26TSF was not re-read; the change adds no locator into it.

## Source issues

- none

## For the human reviewers

- Licence (carried, `Suggested.lean` unchanged): `specClosure`, `specGalois`, `GeometricPoints` and its Galois action are adapted, renamed, from openai/math `lean/ComparatorChallenges/ShaAV.lean`, whose header is Apache-2.0; a docstring credits it.

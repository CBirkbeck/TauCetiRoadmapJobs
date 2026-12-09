# Review of EllipticCurves (pull request #4811 at dbb3079)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 199 changed lines since `7d85c93`. All 199 lines are insertions: five new units in Layers 2 to 5, two consumer lines and a reference. Every statement and Check in the new units was recomputed and holds, and the BKO21 locators hold. One finding blocks: the mass identity and the j = 0, 1728 criteria in the new Layer 3 unit are already a target of ModularCurvesPartII §12.1 on `main`, so that theorem now has two owners. There are also three small corrections (a missing "elliptic", layer Dependencies paragraphs that miss the new edges, and the description's claim that the additions conflict with nothing) and four format notes, two of them on untouched text. The humans have only the questions carried from the previous review: an unread main source, chapter-numbered headings, and an unpublished port source.

## R01 (P2) — The Layer 3 unit restates the Eichler–Deuring mass identity and the j = 0, 1728 criteria, which ModularCurvesPartII §12.1 on `main` already owns

As a result one theorem is planned twice. AnticyclotomicLocalUnits §5.4 at this head already takes d, e and the identity from ModularCurvesPartII §12.1 (`gammaZeroPrime_mass`) and the remaining facts from this unit. A formaliser would therefore meet the same identity under two owners.

How I know: on `main`, ModularCurvesPartII §12.1 (its README, line 3073) gives each geometric supersingular j-invariant of characteristic p ≥ 5 the thickness h_E = 1, 2 or 3 (generic, j = 1728, j = 0). It says the two exceptional edges occur exactly when p ≡ 3 mod 4 and p ≡ 2 mod 3, and asks to prove Σ_E 1/h_E = (p − 1)/12. With s_p edges, multiplying by 12 gives 12(s_p − d − e) + 6e + 4d = p − 1. That is the identity of (iii) in "Supersingular invariants and the Frobenius over `𝔽_(p²)`" (Layer 3, lines 925–928), together with the same two criteria. The gap this unit closes, as AnticyclotomicLocalUnits states it on `main`, asked for rationality over `𝔽_(p²)` and the counts N(t), not for the mass identity.

Smallest repair: give the identity one owner. Two options:

- (a) In (iii), cite ModularCurvesPartII §12.1 for `p − 1 = 12(s_p − d − e) + 4d + 6e` and the two criteria, and keep the Legendre-symbol form of s_p as this unit's own. With that citation added to the unit's *Needs:* line, the dependency check still reports no problem. The cost is that Layer 3 then waits on the dual graph of X₀(p).
- (b) Keep (iii) here, and have ModularCurvesPartII §12.1 cite EllipticCurves Layer 3 for the identity and the criteria, keeping `gammaZeroPrime_mass` as its reading on the dual graph. This changes a roadmap the pull request does not yet touch.

Either way, AnticyclotomicLocalUnits §5.4 then cites the single owner.

## C01 — Statement (ii) of the Layer 3 unit drops "elliptic", and the supersingularity predicate the README names also holds for a nodal cubic, where (ii) fails

An implementer who writes (ii) against Tau Ceti's `WeierstrassCurve.IsSupersingular` will leave out `[W.IsElliptic]`. At the pin (`AlgebraicGeometry/EllipticCurve/Supersingular.lean`) that predicate only asks that the nonsingular points over an algebraic closure have no nonzero p-torsion, with no ellipticity hypothesis. Take the split nodal cubic `y² = x³ + x²` over `𝔽_(p²)`. Its nonsingular points form `𝔾_m`, which has no p-torsion in characteristic p, so the predicate holds. Its point count is p², so `frobeniusTrace` is 1, which is not in `{0, ±p, ±2p}`; Layer 3's Checks give the same trace 1 over `𝔽₅`. Statement (i) says "elliptic and supersingular", but (ii) (lines 919–920) says only "`W` supersingular over `F`". Writing "`W` elliptic and supersingular over `F`" in (ii) would close the gap. The prose is not false: Layer 3 defines supersingularity only for elliptic curves (line 805).

## C02 — The Dependencies paragraphs of Layers 3, 4 and 5 do not list what the new units need

"How to read the build" tells the reader that each layer's Dependencies say what the layer needs.

- Layer 5's paragraph (lines 1713–1716) names Layers 0.5 and 1, the nonabelian H¹ lane and Mathlib's reduction predicates. Its two new units also need Layer 3 (supersingular invariants), Layer 2 (the characters) and Layer 4 (the subgroup of order p at a good odd prime).
- Layer 4's paragraph (lines 1201–1203) cites Layer 2 only for the Tate module, not for the characters.
- Layer 3's paragraph (lines 969–971) lacks Mathlib `legendreSym` and Layer 1's factorisation theorem and automorphisms.

The units' own *Needs:* lines are correct and no edge points upward. Adding these items to the three paragraphs would make them agree with the units.

## C03 — The description says the additions sit away from existing text, but in this README they conflict with three open pull requests, and no order is stated

The description says "The additions sit at the ends of layers, away from existing text." Pull requests #4396, #4628 and #4629 each merge cleanly with `main`, but each conflicts with this head in `TauCetiRoadmap/EllipticCurves/README.md`:

- all three add a closing *Needs:* line to the Tate-curve item at the end of Layer 4;
- #4629 also adds one to the zeta-function item at the end of Layer 3.

Those are exactly the places where the new units are inserted. A sentence that would be right: "In EllipticCurves the new units of Layers 3 and 4 conflict with #4396, #4628 and #4629, which add closing *Needs:* lines at the same places; whichever merges second is rebased, keeping those lines before the new units."

## N01 — Three of the five new units carry no source locator

The characters (Layer 2), the subgroup of order p at a good odd prime (Layer 4) and the quadratic twists of such a subgroup (Layer 5) are derived in full from their *Needs:* lines. If locators are wanted, the consumer's source CGLS has two of the facts: the ordinarity of Eisenstein primes (p. 519, attributed to Fontaine), and the quadratic twist that arranges φ|G_p ≠ 1, ω (proof of Corollary 5.2.3, p. 575). The torsion-freeness of `E₁(ℚ_p)` for odd p, used in (iii) of the Layer 4 unit, is Tau Ceti's `WeierstrassCurve.eq_zero_of_mem_kerReduction_of_nsmul_eq_zero_of_forall_prime_dvd`, which could be named.

## N02 — The two new "Downstream consumers" lines list fewer layers than the consumers cite

RankZeroOneBSDPartII also cites Layers 1 and 7 (its README, "EllipticCurves Layers 1, 7"). AnticyclotomicLocalUnits cites Layers 1 and 3–5. "Layers 1, 2, 4, 5 and 7" and "Layers 1 and 3–5" would match the section's "by the layer they cite" (lines 2205–2206).

## N03 — Untouched text: `README.md`, Layer 1, line 441

The trace of `y² = x³ − x` over `𝔽₃` is still written `a₃ = 0`, against Layer 3's rule that the trace is `a_q` and never `a₃`, which is a Weierstrass coefficient. Writing `a_3` would remove the ambiguity. Carried from the previous review.

## N04 — Untouched text: "Exact supplier contracts" has no subsection for ProfiniteCohomology

Layer 7 consumes ProfiniteCohomology Layers 2, 3, 4 and 10 (lines 1840 and 1954), but the supplier contracts have subsections only for Mathlib, Tau Ceti and AlgebraicCurves. Carried from the previous review.

## Questions for the author

- Statements (i) and (ii) of the Layer 4 unit read the reduction of `[p](T)` through the formal-group maps that relative Frobenius (`T ↦ T^p`) and an isomorphism induce. Layer 1's formal-group item lists only `[m]` on `Ê` and `Ê(𝔪) ≅ E₁(K)`. Is the formal-group homomorphism that an isogeny induces meant to belong to that item? I found it in neither the item nor Tau Ceti's `FormalGroup/Height.lean`, which proves the height-one criterion only in characteristics 2 and 3. I did not search all of the pinned Tau Ceti.

## Previous review

The previous review (of pull request #2483 at `5e4170e`, since merged) had no finding.

- C01–C03 concerned that pull request's description and closed with its merge.
- N01: not repaired; line 441 still reads `a₃ = 0`. Carried here as N03.
- N02: not repaired; there is still no ProfiniteCohomology contract. Carried here as N04.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 2 unit: `φ_C·ψ_C = ω_p` | basis P, Q; 11.a3 at 5; E/ℚ, p = 3, conjugation c; p = 2 | e(φP, ψQ+cP) = e(P,Q)^(φψ); 11.a3: φ = 1, ψ = ω₅ ≠ 1; ω₃(c) = −1 forces exactly one −1; (ZMod 2)ˣ = 1 | holds | none |
| Layer 2 unit: `ker ι̂` has characters (ψ_C, φ_C) | deg ι = p with (p : K) ≠ 0 | ι separable, so #ker ι = p; ι(E[p]) ⊆ ker ι̂, both of order p | holds | none |
| Layer 3 unit (i)–(ii): π_F = [p]∘u, trace p·tr(u) | y² = x³ − x over 𝔽₇, 𝔽₄₉; y² + y = x³ over 𝔽₄; j = 0 over 𝔽₂₅; split node | 8 points, a = 0; t₂ = −14; 9 points, −4, fixed points E[3]; tr u = ±1 ↔ order 6, 3; node: trace 1 | holds for elliptic W only | C01 |
| Layer 3 unit (iii): s_p, d, e, identity, Legendre form | p = 5, 7, 11, 13, 47 | s_p = 1, 1, 2, 1, 5; 12(s−d−e)+4d+6e = 4, 6, 10, 12, 46; Legendre numerators 12, 12, 24, 12, 60 | holds; equals 12·Σ1/h_E of ModularCurvesPartII §12.1 | R01 |
| Layer 4 unit (i): supersingular reduction excluded | p = 3 on y² = x³ − x | [p](T) = pT·a + T^(p²)·b gives v(z) = 1/8; product over p − 1 points has valuation 1/4 ∉ ℤ | holds | none |
| Layer 4 unit (ii)–(iii): φ_C ∈ {1, ω_p} iff a_p ≡ 1 | 11.a3 at 5; p = 2 | #W̃(𝔽₅) = 5, a₅ = 1, φ = 1, étale; #W̃(𝔽_p) ≡ 1 − a_p; ω₂ = 1 unramified, so odd p needed | holds | none |
| Layer 5 unit: N(t) | p = 5, 7, 11, 13 | traces p·tr(w): j = 0 gives ±2p, p, p, −p, −p; j = 1728 gives ±2p, 0, 0; N = (1,2,0), (1,0,2), (2,2,2), (1,0,0) | holds; matches BKO21 p. 957 | none |
| Layer 5 unit: twist dictionary, p = 3 | `quadraticTwistOf W 0 (−d)`; d = 3 on y² = x³ − x; φ ∈ {1, η, ω, ωη} | D = 4d; v(Δ) = 6, v(c₄) ≥ 2; y² = x³ − 9x: Δ = 2⁶3⁶, c₄ = 2⁴3³; admissible class 2, 1, 2, 1 | holds | none |
| Layer 5 Check: χ₂ = χ₋₁ over ℚ₃ | d = 2, −1 | ratio −2 ≡ 1 mod 3, a square in ℚ₃ | holds | none |
| `Suggested.lean`, four headline theorems | elaboration at this head | file unchanged since the merge base; four `sorry` warnings (lines 44, 66, 85, 98), nothing else | elaborates | none |

- Source locators checked against a text: four, BKO21 Lemma 5.1(i)–(ii) (printed p. 956) and the proof of Lemma 5.2(ii)–(iii) (p. 957), each cited twice, with pages read from the running heads. CGLS pp. 519 and 574–575 were read for N01.
- Library declarations opened at the pin:
  - Tau Ceti `WeierstrassCurve.quadraticTwistOf`, `quadraticTwist` and `quadraticTwistPointEquiv` (`QuadraticTwist/Basic.lean`), where t = 0, n = −d gives D = 4d;
  - Tau Ceti `IsSupersingular` (`Supersingular.lean`), `frobeniusTrace` (`PointCount.lean`), and the kernel-of-reduction torsion theorems (`FormalGroup/Point/Torsion/Free.lean`);
  - Mathlib `minimal`, `HasGoodReduction` and `reduction` (`AlgebraicGeometry/EllipticCurve/Reduction.lean`), and `legendreSym`.
- Cross-roadmap citations resolved:
  - ModularCurvesPartII §12.1 on `main`;
  - RankZeroOneBSDPartII §§0.1, 4.1, 4.2 and 5.2 and its EllipticCurves contract, at this head; the contract's three requests (characters, ordinarity and vanishing, the p = 3 twist dictionary) are met by the Layer 2, 4 and 5 units;
  - AnticyclotomicLocalUnits §§5.1 and 5.4 and its contract, at this head.
- The record: 12 layers at the merge base and at the head, none removed or retitled; 0 lines deleted; no heading changed.
- The seeded sample (No schemes, Out of scope, Complex uniformisation, Already in Tau Ceti, Pinned sources) lies in untouched text the change does not affect. The passages were read: the new units use no scheme and no complex uniformisation, and add no claim about Tau Ceti to them.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`. With a citation of ModularCurvesPartII §12.1 added to the Layer 3 unit's *Needs:* line: 177 edges, 0 problems.
- Automatic checks at this head: all passed. No file outside the pull request's own folders changes.
- Merge tests: #4396 and #4628 conflict with this head at the end of Layer 4, and #4629 at the ends of Layers 3 and 4; each merges cleanly with `main`. #4770 merges cleanly.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations and HyperellipticCurves (open and on `main`) and EffectiveDiophantineMethods (`main`). The first mentions in passing that supersingular points of X₀(N) are defined over `𝔽_(q²)` and owns no statement of the new units; the other two share nothing. Outside these lists, ModularCurvesPartII §12.1 shares the mass identity, and its owner is unsettled (R01).

Source independence: changed passages only: 7 passages (the five new units' statements and routes; two set beside their BKO21 locators, three beside CGLS pp. 519 and 574–575) compared with 2 sources, nothing shared beyond formulas; largest share AEC, about 51 of 74 locators, text not read; no layer added, removed or reordered, so the contents were not compared.

Research link: the Layer 2, 4 and 5 units are the local dictionary of a rational p-isogeny that Castella–Grossi–Lee–Skinner (2022, Theorem 5.2.1, Corollary 5.2.3) use for rank 0 and 1 at Eisenstein primes. The Layer 3 and 5 units are the supersingular counts of Burungale–Kobayashi–Ota (2021, Lemmas 5.1–5.2). Rests on CGLS pp. 574–575 and BKO21 pp. 956–957, read.

## Not verifiable

- AEC and ATAEC (Silverman): not in the sources cache; the changed passages cite neither. The AEC facts the routes use (the Legendre form and its Hasse polynomial, the map λ ↦ j) were checked only by computation.
- The items the previous review could not verify (Tate 1995, Roquette 1970, the LMFDB labels of Layer 4's Examples, the branches of the pinned revisions) are untouched and stand as there.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds about 51 of 74 locators and could not be read; the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7, and two section comments of `Suggested.lean`, carry AEC chapter numbers (untouched by this change).
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision or stated licence (untouched by this change).

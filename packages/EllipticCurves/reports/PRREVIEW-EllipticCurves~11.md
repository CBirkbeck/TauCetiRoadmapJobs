# Review of EllipticCurves (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 228 changed lines since `7d85c93`. The five new units of Layers 2 to 5, the extended formal-group item of Layer 1, the three Dependencies paragraphs, the two consumer lines and the new reference were recomputed statement by statement and hold; the BKO21 locators hold; the previous round's small corrections are repaired and its one finding is deferred to a change outside this folder. No finding remains: accepted, with two format notes on untouched text, neither blocking. The humans have the three questions carried from earlier rounds (an unread main source, chapter-numbered headings, an unpublished port source).

## N01 — Untouched text: `README.md`, Layer 1, line 441

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, against Layer 3's rule that the trace is `a_q` and `a₃` is a Weierstrass coefficient. `a_3` would remove the ambiguity. Carried from the previous review; for a separate pull request.

## N02 — Untouched text: `README.md`, "Exact supplier contracts" has no subsection for ProfiniteCohomology

Layer 7 consumes ProfiniteCohomology Layers 2, 3, 4 and 10, but the contracts have subsections only for Mathlib, Tau Ceti and AlgebraicCurves. Carried from the previous review; for a separate pull request.

## Deferred findings

- D01 — stands

## Previous review

The previous review read `dbb3079`.

- R01 — not repaired: deferred (D01)
- C01 — repaired: statement (ii) of the Layer 3 unit now reads "`W` elliptic and supersingular over `F`" (line 924).
- C02 — repaired: the Dependencies paragraphs of Layer 3 (lines 976–978), Layer 4 (lines 1216–1219) and Layer 5 (lines 1732–1735) now name the factorisation theorem, `Aut (E, O)`, `legendreSym`, the characters of Layer 2, and the Layer 3 and Layer 4 units the new units use.
- C03 — repaired: the description now says that the new Layer 4 unit conflicts with #4396, #4628 and #4629 and the Layer 3 unit with #4629, and that whichever merges second is rebased, the closing *Needs:* lines staying before the new units.
- N01 — partly repaired: the torsion-freeness of `E₁(ℚ_p)` now names the Tau Ceti theorem (lines 1164–1166); the three units without a source line still derive their statements from their *Needs:* lines, which is acceptable and is not raised again.
- N02 — repaired: the consumer lines read "Layers 1 and 3–5" and "Layers 1, 2, 4, 5 and 7" (lines 2224–2227), as the consumers cite.
- N03, N04 — not repaired; untouched text, carried as N01 and N02 above.
- The question on the formal-group homomorphism an isogeny induces is answered: Layer 1's formal-group item now states it (lines 622–626), and the Layer 4 unit's *Needs:* line lists it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 1 formal-group item: homomorphism induced by an isogeny | relative Frobenius, p odd and p = 2; `[m]`; separable vs inseparable | `−x^p/y^p = (−x/y)^p` for odd p, and in char 2 since −1 = 1; linear coefficient is the scalar of `φ^*ω`, zero iff inseparable | holds | none |
| Layer 2 unit: `φ_C·ψ_C = ω_p`; dual exchanges the characters | 11.a3 at 5; E/ℚ, p = 3, complex conjugation; p = 2 | φ = 1, ψ = ω₅ ≠ 1; ω₃(c) = −1 so exactly one value −1; `(ZMod 2)ˣ` trivial | holds | none |
| Layer 3 unit (i)–(ii): `π_F = [p]∘u`, trace `p·tr(u)` | y² = x³ − x over 𝔽₇, 𝔽₄₉; y² + y = x³ over 𝔽₄; j = 0 over 𝔽₂₅ | 8 points, a = 0; t₂ = 0 − 14 = −14 = 2·(−7); 9 points, trace −4; tr u = 1 ↔ u² − u + 1 = 0, order 6; tr u = −1 ↔ order 3 | holds | none |
| Layer 3 unit (iii): `s_p`, d, e, mass identity, Legendre form | p = 5, 7, 13, 47 | (5+6+4−3)/12 = 1; (7+6−4+3)/12 = 1; (13+6−4−3)/12 = 1; (47+6+4+3)/12 = 5; 12·3+4+6 = 46 | holds; BKO21 has 4δ for j = 0 and 6ε for j = 1728, as here | none (D01) |
| Layer 4 unit (i): supersingular reduction excluded | general odd p; p = 3 | `1 + v = p²v` gives v = 1/(p²−1); product over p − 1 points (p−1)/(p²−1) = 1/(p+1); p = 3: 1/8 and 1/4 | holds | none |
| Layer 4 unit (ii): `α(Frob_p) ≡ a_p`, `#W[p]⁰ = p` | ordinary case | π̂∘π = [p] and π bijective on `W̃[p](𝔽̄_p)`, so π̂ kills it and π acts as a_p; reduction of `[p](T)` is `g(T^p)`, g′(0) ≠ 0, Weierstrass degree p | holds | none |
| Layer 4 unit (iii): `φ_C ∈ {1, ω_p}` iff `a_p ≡ 1` | étale φ = α; connected φ = ω_p α⁻¹; 11.a3 at 5 | α unramified, ω_p ramified for odd p: both cases force α = 1; `#W̃(𝔽_p) = p + 1 − a_p ≡ 1 − a_p`; 11.a3: a₅ = 1, 5 points | holds | none |
| Layer 5 unit: N(t) | p = 5, 7, 11, 13 | μ₆ traces 2, −2, 1, 1, −1, −1; μ₄ traces 2, −2, 0, 0; N(±2p), N(±p), N(0) = (1,2,0), (1,0,2), (2,2,2), (1,0,0) | holds; equals BKO21 p. 957 | none |
| Layer 5 unit: twists, p = 3 | φ ∈ {1, η, ω₃, ω₃η}, d ∈ {1, 2}; d = 3 on y² = x³ − x; d = 2 vs −1 | −3 ~ 6 mod squares, ω₃ = χ₆; admissible class 2, 1, 2, 1; y² = x³ − 9x: Δ = 64·729 = 2⁶3⁶, c₄ = 432 = 2⁴3³; −2 ≡ 1 mod 3 | holds | none |
| `quadraticTwistOf W 0 (−d)` has discriminant parameter 4d | t = 0, n = −d | `t² − 4n = 4d` in the definition's coefficients; docstring gives the same | holds | none |
| Torsion-freeness of `E₁(ℚ_p)` by the named Tau Ceti theorem | A = ℤ, u = (p), p odd | hypothesis `(p : A) ∉ u^(p−1)`: p ∉ (p)^(p−1) since p − 1 ≥ 2; fails at p = 2, as the unit's "odd" requires | applies | none |
| `Suggested.lean`, four headline theorems | elaboration at this head | four `sorry` warnings (lines 44, 66, 85, 98), nothing else; file unchanged since the merge base | elaborates | none |

- Source locators checked against the text: four, BKO21 Lemma 5.1(i)–(ii) (printed p. 956, BKO21 line 509) and the proof of Lemma 5.2(ii)–(iii) (printed p. 957, BKO21 lines 550–580), each cited twice; pages read from the running heads.
- Library declarations opened at the pin: Tau Ceti `WeierstrassCurve.eq_zero_of_mem_kerReduction_of_nsmul_eq_zero_of_forall_prime_dvd` (`AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Torsion/Free.lean`), `WeierstrassCurve.quadraticTwistOf`, `quadraticTwist`, `quadraticTwistPointEquiv` (`QuadraticTwist/Basic.lean`), `IsSupersingular` (`Supersingular.lean`), `frobeniusTrace` (`PointCount.lean`); Mathlib `legendreSym`.
- Cross-roadmap citations resolved at this head: RankZeroOneBSDPartII §§0.1, 4.1, 4.2, 5.2 and AnticyclotomicLocalUnits §5.4 and its contract cite the new units by their titles, which exist; ModularCurvesPartII §12.1 read on `main` for D01.
- The record: 12 layers at the merge base and at the head, none removed or retitled; no heading changed; the 4 deleted lines are each replaced by a longer version of the same sentence.
- The seeded sample (No schemes, Out of scope, Complex uniformisation, Already in Tau Ceti, Pinned sources) lies in untouched text; the passages were read, 13 of the declarations "Already in Tau Ceti" lists were found at the pin, and the new units use no scheme or complex uniformisation.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`.
- Automatic checks at this head: all passed. No file outside the pull request's own folders changes.
- The downstream-use check and the one-tactic probe belong to a full review; `Suggested.lean` is unchanged by this pull request.

Overlap check: read EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves and EffectiveDiophantineMethods; nothing shared with the changed units. Outside these lists, AbelianVarietiesOverFiniteFields §4.6 (Waterhouse's list) owns which traces occur as isogeny classes, a different statement from the isomorphism-class counts here; ModularCurvesPartII §12.1 shares the mass identity (D01).

Source independence: changed passages only: 6 passages (the five new units and the Layer 1 addition) compared with 1 source, BKO21, at its two locators; nothing shared beyond formulas; largest share AEC, 49 of about 60 locators, text not read; no layer added, removed or reordered, so the contents were not compared.

Research link: the Layer 3 and 5 units are the supersingular counts of Burungale–Kobayashi–Ota (2021, Lemmas 5.1–5.2), read; the Layer 2, 4 and 5 units are the local dictionary of a rational p-isogeny that RankZeroOneBSDPartII takes for rank 0 and 1 at Eisenstein primes (Castella–Grossi–Lee–Skinner 2022, per that roadmap's README).

## Not verifiable

- AEC and ATAEC (Silverman): not in the sources cache. The Layer 1 addition sits in an item citing AEC IV.1; its claims (composition, `[m]`, Frobenius, the separability criterion) were checked by computation only.
- The merge conflicts with #4396, #4628 and #4629 that the description states were not re-run this round; the overlap listing reports conflicts in this README with those three and with #4172, #4186, #4189, #4349 and #4355, for which the description's general sentence gives the order.

## Source issues

- none

## For the human reviewers

- Not tested: AEC holds most of the README's locators (49 of about 60) and could not be read; the wording and contents comparisons were not made against its text.
- Scope: the headings of Layers 1 to 7, and two section comments of `Suggested.lean`, carry AEC chapter numbers (untouched by this change).
- Licence: the provenance section takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision or stated licence (untouched by this change).

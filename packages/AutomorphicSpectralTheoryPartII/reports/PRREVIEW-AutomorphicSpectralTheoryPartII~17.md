# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at edc08cd)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 30 lines changed since `6844336`: the new §0.11 (pullback of sharp symbols) and §5.8 (isolation for a product of general linear groups), and one sentence of Downstream consumers. Changes are needed for one finding: §0.11 asserts that pullback along a linear map keeps symbols sharp under a hypothesis it does not define, by a route that never treats the finite-support condition, and with a locator whose text speaks of moderate symbols only. There are four small corrections and two carried format notes, none blocking; nothing is left for the human reviewers.

## R01 (P2) — §0.11 claims that pullback preserves sharp symbols, but the hypothesis that would make this true is not stated, the route omits the support condition, and the cited proof concerns moderate symbols only

Sharpness (§0.7) is the vanishing of `α ↦ μ(α+ϖ)` on `h*ϑ,ℂ` for all but finitely many `ϖ ∈ Yϑ`. Whether `μ∘ι` inherits it depends entirely on how `ι` relates the involutions and the shifted lattices of the two sides, and the statement (line 314) says only that `ι` is "compatible with the real structures and lattice strips", which the README defines nowhere. An implementer cannot write the hypothesis, and a consumer cannot check it for a given map.

Both halves of the missing condition are needed, each with every other stated hypothesis in force (injective, defined over ℝ, trivial Weyl groups). The identity `ℂ → ℂ` from the datum of U(1) (`ϑ=−1`, `Y=ℤ`) to that of split G_m (`ϑ=1`, `Y={0}`): the constant 1 is sharp on the target and not on the source, by the first two Checks of §0.7. The map `z ↦ z/2` from U(1) to U(1): the damped `sin(πz)/(πz)` of §0.7 is sharp, and its pullback has the values `sin(π(n+½))/(π(n+½))` times the damping, with `sin(π(n+½)) = (−1)ⁿ ≠ 0`, at every odd integer `2n+1`, so it is not sharp. The route (line 316) compares strip seminorms and Weyl invariance and does not mention the support of restrictions. The locator, BPLZZ §4.3, proof of Lemma 4.12, p. 37 (bplzz lines 1820–1831), says that restriction and the splitting carry `M(·)^W` to `M(·)^W`, and obtains sharpness from the module property of Remark 2.9(3); it does not assert that either map preserves `M♯θ`.

The smallest change: state the hypothesis, for instance "for each `ϑ₁ ∈ θ₁` there is `ϑ₂ ∈ θ₂` with `ι∘ϑ₁ = ϑ₂∘ι` and `ι(Y_{ϑ₁}) ⊂ Y_{ϑ₂}`, and `ι` commutes with complex conjugation"; add the step to the route (if `μ∘ι` is nonzero on `h*ϑ₁,ℂ + ϖ` then `μ` is nonzero on `h*ϑ₂,ℂ + ι(ϖ)`, so `ι(ϖ)` lies in a finite set, and `ι` is injective); and attach the BPLZZ locator to the moderate clause only. Under that hypothesis the claim holds: I checked the seminorm comparison and the support step. Alternatively, reduce §0.11 to what the proof of Lemma 4.12 uses, the moderate pullback of §0.5 with `M·M♯θ ⊂ M♯θ` of §0.7.

## C01 — The second clause of §0.11, on "a linear section κ of ι on its image", says nothing, and is not the map its consumer uses

A section of `ι` on its image is `ι⁻¹`, so "composition with κ sends sharp symbols on `h₁*` to functions on the image of `ι` with the same estimates" (line 314) is transport of structure. GanGrossPrasadUnitaryGroups §6.3a(iii) uses `cb_h(μ_h²)` as a symbol on all of the larger space, that is, composition with a linear retraction `ℓ : h₂* → h₁*` (`ℓ∘ι = id`) sending `W₂`-orbits into `W₁`-orbits, as in BPLZZ p. 37. That composition is moderate and invariant, which the pullback bullet of §0.5 already states, and it is not sharp in general: for U(1) × U(1) and `ℓ(a,b) = (a+b)/2`, the damped `sin(πz)/(πz)` composed with `ℓ` has value 1 at every lattice point `(n,−n)`. Either drop the clause or state it for a retraction with the conclusion "moderate and Weyl-invariant on `h₂*`", pointing to §0.5.

## C02 — §5.8 gives BPLZZ Theorem 1.3 as the locator of the product statement, which that theorem does not make

Theorem 1.3 (pp. 2–3, bplzz lines 88–97) is stated for `G = Res_{F′/F} GL_n` only. The product case is the roadmap's own deduction, and the route given for it is sound (Levi subgroups, parameters `(a_M^G)*`, Hecke algebras and centres of enveloping algebras of a product are products, so occurrence is factor by factor). Write the locator as "for one factor, BPLZZ Theorem 1.3, pp. 2–3; the product case by the route below".

## C03 — Two sentences that restrict strong multiplicity one to §5.6 are now out of date

The Layer 5 Dependencies (line 1569) read "AutomorphicLFunctionsAndLocalFactors AL.R.4 and AL.3.7.2 only for §5.6", and the supplier contract for that roadmap says the theorem "identifies the inducing multiset in §5.6". §5.8 now uses AL.3.7.2 too: write "for §§5.6 and 5.8" in both.

## C04 — The second Check of §5.8 holds whatever the theorem says

For `GL₁ × GL₁` over `ℚ` the central torus `Z` is all of `G`, so the fixed `ω` leaves exactly one datum, `σ = ω` (first Check of §2.15a), and the pair twisted by `|·|^{it}` in one factor has another central character and is not in `D(G,ω)` at all. The occurrence set is a single class with or without multiplicity one. A Check that could fail: for `GL₂ × GL₂` with both Levi factors the diagonal tori and fixed central characters, the pairs with Satake values `{2,3}` and `{1,6}` in the second factor give `(1−2T)(1−3T) = 1−5T+6T²` and `(1−T)(1−6T) = 1−7T+6T²`, so they are different classes with the same central value 6, while swapping the two characters in one factor gives the same class.

## N01 — Untouched text: the Summary (line 3) and the route of §2.1 (line 507) say the roadmap follows a source

"it follows Beuzart-Plessis, Chaudouard and Zydor" and "Follow Lemma 2.4.3.1". Possible rewordings: "uses the weighted spaces of Beuzart-Plessis, Chaudouard and Zydor" and "Use the argument of Lemma 2.4.3.1".

## N02 — Untouched text: Scope and ownership (line 1591) gives ModularCurvesPartII §1.4a the bold title **Lattice sigma function**

At this head that section is headed "Sigma, quasi-periods and the oriented Legendre relation". Use that title or drop the bold.

## Previous findings

The review of `6844336` had no finding (no R-numbered point). Its other remarks:

- N01, N02 — not repaired (those lines are unchanged); written again above.
- C03 of an earlier review (seven contracts inherited from `main`) — not repaired: deferred (D01).

## Deferred findings

- D01 — stands

## Verified sound

**Adversarial table.**

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.11, sharp pullback, as written | identity from U(1) (`ϑ=−1`, `Y=ℤ`) to G_m (`ϑ=1`, `Y={0}`); `z↦z/2` on U(1) | constant 1: sharp on target, not on source; pullback of damped sinc at `2n+1`: `(−1)ⁿ/(π(n+½))`·damping ≠ 0 for all n | fails unless involutions intertwine and `ι(Y₁)⊂Y₂` | R01 |
| §0.11 under `ι∘ϑ₁=ϑ₂∘ι`, `ι(Y_{ϑ₁})⊂Y_{ϑ₂}`, ι real and injective | general argument; `z↦2z` on U(1) | support: nonzero at `ϖ` forces `ι(ϖ)` in a finite set, ι injective; `s(2n)=0` for `n≠0`; seminorms comparable by `c‖α‖≤‖ια‖≤C‖α‖` | holds | hypothesis to be stated (R01) |
| §0.11 Check 1 (diagonal, `W₂=W×W`) | `μ₁⊗μ₂` on `(ϑ,ϑ′)` with `Y=Y_ϑ×Y_ϑ′` | nonzero only for `ϖ`, `ϖ′` in two finite sets; pullback `μ₁μ₂`, product in the subalgebra `M♯θ` | true | none |
| §0.11 Check 2 (zero map) | sharp seed with `μ(0)≠0` (§0.8), U(1) source | pullback is the constant `μ(0)≠0`, nonzero at every `n∈ℤ` | true | none |
| §0.11 second clause, read as a retraction | U(1)×U(1), `ℓ(a,b)=(a+b)/2`, damped sinc | value `s(0)=1` at every `(n,−n)`: not sharp; moderate on `{1}`-strips | clause as written is tautological | C01 |
| §5.8, product case | `G₁×G₂`: `Z=Z₁×Z₂`, `(a_M^G)*=⊕(a_{M_i}^{G_i})*`, `H^T=H₁^T⊗H₂^T` | one parameter `s=(s₁,s₂)`; occurrence in `(M,σ)` iff in each `(M_i,σ_i)`; AL.3.7.2 per factor gives one class | holds by the route; not in BPLZZ Thm 1.3 | C02 |
| §5.8 Check 1 | one factor | statement reduces word for word to §5.6 | true | none |
| §5.8 Check 2 | `GL₁×GL₁/ℚ`, `Z=G` | `D(G,ω)={ω}`; `p^{it}=1` for two primes would force `log p/log q∈ℚ` | true, tests nothing | C04 |

The rows for untouched statements stand as in the previous review, of `6844336`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.8 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes, heading "AL.3.7.2 Strong multiplicity one for isobaric sums" | yes: almost-everywhere unramified components determine the multiset of cuspidal constituents with multiplicities and norm twists | on `main`; that folder's change since `6844336` does not touch AL.3.7.2 |
| Downstream consumers | GanGrossPrasadUnitaryGroups §§6.3a, 6.4 | yes, both headings | consumer mention, not a supplier: both *Needs:* lines name §§0.5, 0.11, 4.3, 5.3 and 5.8 | §0.11 has no cross-roadmap citation |

- Source locators checked against the text: 2 (BPLZZ Theorem 1.3 at printed pp. 2–3, bplzz lines 88–97 and 1436–1437; Lemma 4.12 and its proof at printed p. 37, bplzz lines 1811–1831); BPLZZ Definitions 3.9 and 3.16 reread for the product argument (bplzz lines 1162–1169, 1352–1358).
- Seeded sample: of its targets only §5.8 lies in a changed passage; checked as above (C02). §0.7, also sampled, is unchanged and is used here only through its definition and Checks.
- Cross-roadmap citations resolved: 1 supplier section and 2 consumer sections, as in the table.
- Placement of the two sections: §0.11 after §0.10 and §5.8 after §5.7, each the next free id at the end of its layer; no existing line of the layers changed; neither carries a record line; both locators are ones the README already gave (§§0.5 and 5.6).
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: three `declaration uses sorry` warnings (lines 95, 108, 118), nothing else. The file is unchanged; neither new section has carriers at the pins, like §5.6.
- Against `main`: 126 lines of the README (65 insertions, 61 deletions); two headings added, none removed; no layer removed or retitled; no Lean declaration changed.
- Title and description, read in full as they stand on the pull request: the table of new units lists this roadmap with §0.11 and §5.8, and the paragraph on GanGrossPrasadUnitaryGroups names them as new; the paragraph on this roadmap (nine contracts cited, seven declared) still holds. No sentence about this folder is contradicted by the head.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups; nothing shared. The pullback of moderate symbols is this roadmap's own §0.5 and the isolation for one factor its own §5.6; GanGrossPrasadUnitaryGroups §§6.3a and 6.4 cite §§0.11 and 5.8 and state neither. #4628 and #4629 change this roadmap; the description names the order. The ids that several pull requests add to one supplier (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 2 passages compared with 1 source (bplzz), none shared; largest share bplzz, 49 of 93 locators (the earlier count with the two added); contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

## Not verifiable

- Whether the base-change embedding of Cartan duals that GanGrossPrasadUnitaryGroups §6.3a uses satisfies the hypothesis proposed in R01 at every involution of the real-form set was not computed; that section needs only the moderate clause.
- The description's counts for the whole pull request (106 units, 27 suppliers, 28 consumers) were not recounted here.

## Source issues

- none

## For the human reviewers

- none

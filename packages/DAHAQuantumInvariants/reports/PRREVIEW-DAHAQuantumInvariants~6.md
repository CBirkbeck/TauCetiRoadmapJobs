# Review of DAHAQuantumInvariants (pull request #4845 at 2df0a3a)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the closed form now given for the printed Gorsky–Neguț factor on `T(2,1)`, `q(uqt+u−t)/t = −q+uq(qt+1)/t`, agrees with exact arithmetic at six rational points. The citation of TypeAHeckeAlgebras §4.7 added to §2.3 describes that section as it is on main, and the authorship line no longer narrates. There is one small correction (the coefficient-field and module-model comparison that the repair introduces has no stated form and its second supplier is not on the Needs line) and no format note; two points are left for a human.

## C01 — The comparison with TypeAHeckeAlgebras §4.7 that §2.3 now asks for is not stated, and its other end is not on the Needs line

In the bridge paragraph of 2.3 (lines 278–280): "construct that coefficient-field and module-model comparison explicitly". An implementer is told that a comparison exists between the fractional-power extension of `ℚ(z)` with GenericQuantumGroupTensorCategories' modules and ℂ at real `Q` with QuantumEnvelopingAlgebras' modules, but not what it says: which map of fields (TypeAHeckeAlgebras §4.7 takes `U_Q(sl_r)` at the parameter `√Q`, and 2.3 sets `z=Q^(−1/2)`, so presumably `z ↦ Q^(−1/2)` at a real transcendental `Q`), and that the base change of the fundamental module and its checked braiding along it is the §4.7 one. The comparison also consumes QuantumEnvelopingAlgebras' module model directly (its Layer 1 and §2.3, as TypeAHeckeAlgebras §4.7 itself does, on main), and the Needs line of 2.3 (lines 344–351) names only TypeAHeckeAlgebras §4.7.

The stated targets of 2.3 (the generic decomposition, commutant identification and `im(p_λ) ≅ V_λ`) do not depend on this route, so nothing stated is affected. The paragraph would be complete with one sentence giving the field embedding and the module isomorphism to be proved, and "QuantumEnvelopingAlgebras Layer 1 and §2.3 for the module model of the comparison" on the Needs line.

## Previous findings

- R01 — repaired: "Keeping the printed (1−uχ) instead gives P₂₁/P₁₁=q(uqt+u−t)/t=−q+uq(qt+1)/t, which depends on u for an unknot." Both forms agree with the computed values (table below).
- C01 — repaired: "Its §4.7 owns tensor-power complete reducibility and the fundamental checked-R algebra/quantum-group commutant equality over ℂ at real Q>0, Q≠1"; §4.7 is on the Needs line of 2.3. The comparison it adds is unstated (C01 above).
- N01 — repaired: headline 4 reads "which differs from the printed GN Theorem 1.1/(39)–(41) by the character/duality correction of §3.2"; the last line is "Authorship: **Jin-Cheng Guu**. Original drafting assistance: **sol 6.1**."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Check: printed `(1−uχ)` on `T(2,1)` | `(q,t,u)` = `(3,5,7)`, `(3,5,11)`, `(2,7,11)`, `(11,3,−2)`, `(5/3,−7/2,13/5)`, `(7/4,3/11,−9/5)` | tableau sum: `321/5, 513/5, 316/7, −781/3, 272/63, −301/16`; `q(uqt+u−t)/t`: the same six | true | none |
| Check: the two closed forms agree | algebra; the six points | `q(uqt+u−t)/t = uq²+uq/t−q = −q+uq(qt+1)/t`; equal at all six | true | none |
| Check: superseded form `q(uqt+t−q)/t` | same six | `321/5, 501/5, 318/7, −814/3, 610/63, −1799/120`; agrees only where `u−t = t−q` | correctly replaced | none |
| Headline 4, corrected sum (sentence reworded, formula untouched) | same six | `P₂₁/P₁₁ = −3, −3, −2, −11, −5/3, −7/4 = −q`; `P₂₃/P₁₁ = 57/5, 117/5, 124/7, −440/3, 128/63, −3031/240 = −q(q+1/t−u)` | true | none |
| Check: "depends on u for an unknot" | `(3,5,7)` against `(3,5,11)` | `321/5 ≠ 513/5`; coefficient of `u` is `q(qt+1)/t`, nonzero in `ℚ(q,t)` | true | none |
| 2.3: description of TypeAHeckeAlgebras §4.7 | §4.7 read on main | `r ≥ 2`, `Q>0`, `Q≠1`, over ℂ at parameter `√Q`; constructs tensor-power complete reducibility; checked-R algebra equals `End_(U_Q(sl_r))(V^(⊗n))` at every finite stage; modules from QuantumEnvelopingAlgebras Layer 1, §2.3 | described correctly | C01 |

The rows for the statements this change does not touch stand as in the previous review, of `24eba49`.

- Source locators checked against the text: none new; the change adds no locator and alters none (Lin–Zheng (4.6)–(4.7) in the rewrapped sentence is as read before).
- Library declarations opened at the pin: none new; the change names no library declaration.
- Cross-roadmap citations resolved: TypeAHeckeAlgebras §4.7 (main: "4.7 Finite positive colours from the fundamental quantum model"); QuantumEnvelopingAlgebras (main) as the module model that section consumes.
- Dependency check: `depcheck: 37 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else; the file is unchanged since the previous review, so the signatures and the one-tactic probe stand. No change outside the folder.
- Pull-request text: the head `2df0a3a`, the file list, the pins (Tau Ceti `2fd255d`, Mathlib `1b1ccf4`), the supplier paragraph with its §4.7 sentence, the new closed form and "Suggested.lean and metadata.toml are byte-identical to the preceding head" agree with this head; no sentence contradicted.
- Overlap check: read MacdonaldPolynomials, DoubleAffineHeckeAlgebras, TypeAHeckeAlgebras, GeometricTopology, DiagrammaticCoherence; the principal evaluation and Hall norm are DoubleAffineHeckeAlgebras §3.2 (cited); the Hecke algebra, characters and Jimbo action are TypeAHeckeAlgebras §§1.2, 1.7, 2.4 (cited); the real-parameter commutant equality is TypeAHeckeAlgebras §4.7 (now cited); the generic-parameter bridge, minimal-idempotent image and cabling-projection rule are stated nowhere else (owner: this roadmap).
- Source independence: changed passages only; 4 passages compared (headline 4's sentence, the bridge paragraph and Needs line of 2.3, the Check); they describe a roadmap section and a computed formula and take no wording from a source, none shared; largest share Gorsky–Neguț, about 20 of about 100 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.
- Research link: The headlines are Cherednik's DAHA–Jones construction (2011, 2014), its stabilization and tableau formula by Gorsky–Neguț (2013), the skein and cabling comparisons of Morton–Samuelson (2014) and Samuelson (2014), and the Lin–Zheng torus formula (2006); rests on the README's references and the texts read.

## Not verifiable

- The description's external arithmetic job, its "69 finite rational checks", receipts and hashes refer to records outside the repository; the closed form itself was recomputed here.
- The Gorsky–Neguț text was not reopened in this round: the printed factor `(1−uχ_i)` is taken as the previous review read it at Theorem 1.1, formula (1).

## Source issues

- none

## For the human reviewers

- **Licence.** `TauCetiRoadmap/DAHAQuantumInvariants/README.md` line 555 credits "Original drafting assistance: **sol 6.1**" beside a person. Whether that credit stays in the folder is yours to decide.
- **Scope.** Headline 4 and §3.2 depart from the printed Theorem 1.1 of Gorsky–Neguț (factor `(1−u/χ_i)` for `(1−uχ_i)`); the support is the unknot and symmetry computations, no published correction was found. The README states the DAHA comparison as its own proof obligation.

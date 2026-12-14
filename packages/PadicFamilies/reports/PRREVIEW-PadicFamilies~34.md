# Review of PadicFamilies (pull request #3027 at ff48142)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `9b33c79`. All 65 are main's own text, taken in by the merge of main: main now cites KatoEulerSystems for the finite-level modular zeta classes, reciprocity and single-form bounds that §4.0 used to state, and rewrites three supplier citations. Against the merge base the pull request still changes this folder only by §1.7a and one clause of the scope paragraph, as the previous review read them. Every citation in the changed passages resolves to a section that states what is used, so there is no finding: the change is accepted, with no small correction and one format note (carried over); nothing is left for the human reviewers beyond the line recording that their decision was applied.

## N01 — The same section of ModularForms is cited under two labels

The Dependencies paragraph of Layer 0 (line 975) cites "`ModularForms`, Layer 4 and §8.2", while the closing lines of §§0.14 and 0.16, the scope paragraphs (lines 2957, 2973) and the supplier contract (line 3039) say "Layer 8G". Both resolve (ModularForms lists Layer 8G as the former label of its §8.2); using §8.2 throughout would spare a reader the lookup. This is main's text, not this pull request's.

## Previous findings

The previous report had no finding and no small correction.

- N01 (format note) — not repaired: line 975 has "`ModularForms`, Layer 4 and §8.2"; lines 907, 2957, 2973, 3039 still say "Layer 8G". Written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §4.0.3 Check: the family bound excludes a CM family | image inside the normaliser of a torus (induced from a character) | torus elements are semisimple, so a unipotent one is `1`; the other coset has trace `0`; `(1 P_τ; 0 1)` has trace `2 ≠ 0` in `B` of characteristic zero | no `τ` with `P_τ ≠ 0` exists; the Check is true | none |
| §4.0.3 Check: the single-form CM bound holds "with its separate elliptic-unit hypotheses" | KatoEulerSystems §4.4a, CM clause | §4.4a assumes the degree-two vanishing of its §4.4, the elliptic-unit bound and the comparison of spans; the Check claims no more | agrees | none |
| §4.0.3 Check: quotient of a height-one DVR by `ϖⁿ` and by `0` | `n = 0, 1`; the zero element | `length(R/ϖⁿ) = n` (`0`, `1`); `R/0 = R`, torsion-free of rank one, infinite length | agrees | none |
| §4.0.3 family bound `(P_τ^k) char_B(H¹/Bz(1)) ⊆ char_B(X²_S)` (text unchanged; the single-form paragraphs before it left) | `z(1)` torsion; `k = 0` | `z(1) = 0`: `H¹/Bz(1)` non-torsion, excluded by hypothesis; `k = 0`: `X² = 0`, `char = B`, inclusion holds trivially | consistent | none |
| §4.0.1 → KatoEulerSystems §0.0 | divisor of the theta unit; the two conductor cases | §0.0: divisor `c²[0] − [c]⁎[0]`; norm factor `1 − ℓ^(−r)A_ℓ + ℓ^(k−1−2r)B_ℓ` for `ℓ ∤ N`, `1 − ℓ^(−r)A_ℓ` for `ℓ ∣ N`: the formulas §4.0.1 had before | same statement at the supplier | none |
| §4.0.2 → KatoEulerSystems §3a.3 | the three cases at `p` | §3a.3: factor `1` (`p ∣ M`), linear (`p ∤ M`, `p ∣ N`), quadratic (`p ∤ MN`), with `1 ≤ r, r′ ≤ k−1`, one of them `k−1`: as §4.0.2 had | same statement at the supplier | none |
| §4.6 Check: `L_M` for `M` finite free is Perrin-Riou's regulator, PadicHodgeRegulators §8.8 | `M = ℤ_p` trivial | §4.6: `D(M) = ℤ_p`, `φ = 1`; §8.8: `L_V = (Mellin⁻¹ ⊗ 1)∘(1 − φ)∘h_Iw⁻¹` on a crystalline `V`; unramified finite free `M` is crystalline | the citation covers the use | none |

The rows of the previous review, of `9b33c79`, stand for every untouched statement.

Supplier citations of the changed passages, each resolved at this head (and on main, where both new suppliers stand):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.0 | AlgebraicModularFormsAndSerreWeights §6.2 | yes, "6.2 Classical eigenforms of weight at least two" | yes: `ρ_{f,λ}` with arithmetic Frobenius polynomial, the Eisenstein sum of characters | the former R15.5A.2 |
| 4.0.1 | KatoEulerSystems §0.0 | yes, "0.0 Geometric classes, moments and norm relations" | yes: theta and Siegel units, ordered Beilinson symbol, Chern class, moment and norm relations | |
| 4.0.2 | KatoEulerSystems §§3a.3–3a.4 | yes, "3a.3 The two-index reciprocity law and the three Euler operators", "3a.4 Labelled classes and the eigenform formula" | yes | |
| 4.0.3 | KatoEulerSystems §§4.2b, 4.4–4.4a, 7.3a | yes, all four headings | yes: non-torsion, rational and lattice module structure, the height-one bound with its CM hypotheses, the ordinary Selmer bound with good periods | |
| 4.0.3 | EulerSystemsAndKolyvaginSystems §§2.5, 8.2, 8.6–8.7 | yes, all four headings | yes: twists of Euler systems, Rubin's hypotheses with the element `τ`, the index of divisibility | |
| 4.0.3 | SelmerIwasawaCohomology §§3.1–3.2 | yes, "3.1 Iwasawa cohomology", "3.2 Shapiro's lemma for Iwasawa cohomology" | yes | |
| 4.6 (Check) | PadicHodgeRegulators §8.8 | yes, "8.8 Crystalline Perrin–Riou regulator" | yes | |
| supplier contracts | KatoEulerSystems §§3.1, 3a.1–3a.4 | yes, "3.1 The modular filtration and dual exponential", 3a.1–3a.4 | yes: the modular dual exponential and the reciprocity formula | |
| supplier contracts | AlgebraicModularFormsAndSerreWeights R15.5 | yes: its README names R15.1–R15.5 as Layers 1–5; Layer 5 is "Deligne–Serre eigenvalue lifting" | yes | |

- Cross-roadmap citations resolved: 9 rows above, 22 section ids; KatoEulerSystems and PadicHodgeRegulators are both on main, and KatoEulerSystems names PadicFamilies only as a consumer (its downstream paragraph and scope), so no cycle.
- Internal references to the reduced sections (§§4.3, 4.5, 4.7, 4.8, 4.9 cite §§4.0.1–4.0.3) still resolve: the three sub-headings stand, each pointing at the supplier section; the old heading anchor of §4.0 is kept on its own line before the retitled heading.
- Record: against the merge base the folder changes by 29 lines (28 insertions, 1 deletion), §1.7a and one clause of the scope paragraph, as at `9b33c79`. The reduction of §4.0 is main's own, already in the merge base; this pull request removes no layer, item or heading. `Suggested.lean` is unchanged.
- Source locators: the changed lines add none; the seeded sample does not fall in the changed passages (§4.3 cites §4.0.3 only for Kato's single-form theorem, now at KatoEulerSystems §§4.4 and 7.3a) and was not re-read.
- Outside roadmap folders the pull request changes nothing; every other folder it changes is its own.
- Automatic checks: one form check flagged (set aside below); the rest passed. Dependency check output: `depcheck: 24 roadmaps, 122 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
- Elaboration: `lake env lean TauCetiRoadmap/PadicFamilies/Suggested.lean` gives three `declaration uses sorry` warnings (lines 58, 94, 120) and nothing else; no `set_option`, no sorried data.
- Other open pull requests that change this roadmap: two, both merging cleanly with this head. The two ids that this pull request and another both add (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7) are not cited by this folder; the second to merge renumbers its addition and its citations.
- Pull request text: the description's account of this folder (§1.7a, any commutative algebra finite and free over a discrete valuation ring) still matches the head; the merge of main changes nothing it describes.

Overlap check: read LengthBoundsInPadicFamilies and CongruenceModulesOfThetaLifts (this pull request), ModularSymbolsPadicLFunctions, AutomorphicGaloisRepresentations and OrdinaryAutomorphicFormsAndModularityLifting (main), as in the previous review, and KatoEulerSystems (main) for the changed passages. Finite-level modular zeta classes, reciprocity and single-form bounds: owner KatoEulerSystems, cited here; family classes and the family Euler-system bound: owner PadicFamilies, as KatoEulerSystems' scope says. Unchanged: LengthBoundsInPadicFamilies §1.7a owns the module form, PadicFamilies §1.7a the published algebra case.

Source independence: 9 passages compared with 0 sources (changed passages only): the changed lines are citation lines and two Checks in the roadmap's own words, with no new source locator; largest share of the changed passages' locators: none; the arrangement was not compared again, as no layer is added, removed or reordered.

Research link: §1.7a is the module of congruences of Hida (1986), the finite-level object that his Λ-adic congruence modules (§1.10) interpolate; the roadmap's headlines are Hida's control theorem and the family p-adic L-functions of Emerton–Pollack–Weston (2006) and Bellaïche (2012). Rests on the README's summary and references and on hida pp. 232 and 254.

## Not verifiable

- none

Automatic checks set aside as false positives: the anchor line before the heading of §4.0 was flagged as process residue; it is the old anchor of a heading main retitled, kept on its own line before the heading so that existing links still land, which is what the rule for renamed headings asks for.

## Source issues

- none

## For the human reviewers

- Your decision that published theorems live in the general roadmaps was applied: LengthBoundsInPadicFamilies §1.7a keeps its module form and names PadicFamilies §1.7a for the published algebra case, which §1.7a (README lines 1143–1168) does state.

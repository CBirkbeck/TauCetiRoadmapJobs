# Review of GaloisParametersForLAlgebraicRepresentations (pull request #7670 at 9a25a96)
**Verdict:** accepted

**Summary.** Accepted: the change of sign convention (the cyclotomic character now has Hodge–Tate weight +1, and §5.2 requires `μ_j = λ_σ`) is carried through the Conventions, §5.2, §7.4, the supplier contracts and the Lean file without a contradiction, and it agrees with Buzzard–Gee §2.4, with the Remark 3.2.3 of their arXiv v3, with PadicHodgeTheory §4.6 and with the jump index of the pinned Tau Ceti. The small correction of the previous review is repaired. There is no finding and no small correction, one format note, and nothing is left for a human to decide.

## N01 — The first Check of §5.2 points at the Lean examples

The first Check of §5.2 (README line 186) says what "the Lean examples in `Suggested.lean` prove". A Check states the mathematics computed; the Lean counterpart is better named only in the supplier contracts, where it already is. The Check would read the same without its opening clause: on `ℂ_p(r)` the weight-`m` eigencondition has a nonzero solution exactly when `m = r`, and on `ℤ_p(1)` the multiplicity at jump `−m` is one for `m = 1` and zero otherwise. The two proved examples test conventions of the library, not definitions the file keeps; they are marked as sign checks, which is enough.

## Previous findings

- none: the previous review, of `89a29d6`, had no finding. Its small correction C01 is repaired: the §7.3 bullet of the module docstring now reads "The pin supplies `TauCeti.GKModule.IsHarishChandraModule`. The packet relation still needs real parabolic induction and the real L-parameter".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, Hodge–Tate weights: `χ_cyc` has weight +1, weight `m` is `gr^(−m) D_dR` | `V = ℚ_p(1)` | `γ(1⊗v) = χ(γ)(1⊗v)`, so `m = 1`; `t⁻¹⊗v` is invariant and lies in `Fil^(−1)`, graded degree `−1 = −m` | agrees | none |
| 5.2 eigencondition `γx = χ_cyc(γ)^m x` and the matching `s(hλ(t)h⁻¹)x = t^m x` | adelic norm on `GL₁`; its inverse | norm: `λ_σ = 1`; `χ_cyc(Frob_geom) = q⁻¹ = π_v(ϖ)`; `D_m ≠ 0` only for `m = 1`; `λ(t) = t = t^m`. Inverse: `λ = −1`, `D_m ≠ 0` only for `m = −1`, `t⁻¹ = t^m` | both sides agree; `μ_j = λ_σ` | none |
| 5.2 against Buzzard–Gee | §2.4 and Remark 3.2.3 of arXiv v3; Shin, Remark 3.1.3 | BG line 702: the cyclotomic character gives the identity cocharacter; BG line 917: `λ_σ` is `ν_j`; Shin lines 967–969: `μ = −ζ` because weight is −1 there, +1 in BG | README matches BG; the comparison with Shin is a negation, as stated | none |
| 7.4: `μ_j(t) = μ_Sen(t) = t^Θ`, weight-`m` space is `D_m(i)` | `ℚ_p ⊕ ℚ_p(1)`; PadicHodgeTheory §4.6 | §4.6: `t^i` on the `i`-eigenspace of `Θ`, weight-`i` space the `C(i)`-isotypic part; `Θ = diag(0,1)`, `μ_Sen = diag(1,t)`; `D_0`, `D_1` are the two lines, so `μ_j = diag(1,t)` | agrees with the Check of 7.4 and with §4.6's own Checks | none |
| First Lean example: nonzero solution on `ℂ_p(r)` iff `m = r` | `m = r`; `m ≠ r` | `m = r`: `x = 1`, `χ^r·γ(1) = χ^r`. `m ≠ r`: `χ^(r−m) γ(x) = x` forces `x = 0` by `PadicComplex.eq_zero_of_forall_cyclotomicCharacter_zpow_mul_smul_eq` | proved, elaborates | none |
| Second Lean example: `hodgeTateJump` at `−m` on `ℤ_p(1)` is 1 iff `m = 1` | `u = −1`; `u ≠ −1` | pin: `f(ρ g x) = χ^(−u)·g(f x)`; here `f(ρ g x) = χ(g) f(x)`, `f(x) ∈ ℚ_p` fixed, so `u = −1 = −m` gives `m = 1` | proved, elaborates; docstring reading of the index is the pin's | none |

The rows of the previous review for every other statement stand as in that review, of `89a29d6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | PadicPeriodRings §2.1 | yes, on main | yes | completed algebraic closure `C_k` with its Galois action |
| 5.2 | ArithmeticGaloisRepresentations §1.2 | yes, on main | yes | Tate twists and coefficient extension |
| 7.4 | PadicPeriodRings §7.3 | yes, on main | yes | comparison-isomorphism predicates |
| 7.4 | PadicHodgeTheory §3.3 | yes, on main | yes | Fontaine's functors and Hodge–Tate descent |
| 7.4 | PadicHodgeTheory §4.6 | yes, on main | yes | `μ(t) = t^Θ`, weight `1` on `ℚ_p(1)`; now used without inversion, as §4.6 states it |

- Source locators checked against the text: 4 (BG §2.4, printed p. 15; BG Remark 3.2.3 and Remark 3.2.5 in arXiv v3; Shin Remark 3.1.3 with its §1.4 sentence on the weight −1).
- Library declarations opened at the pin: 7 (`PadicComplex.hodgeTateMaps`, `PadicComplex.hodgeTateJump` in `TauCeti/NumberTheory/Padics/Complex/HodgeTate/Jump.lean`; `PadicComplex.hasHodgeTateJumps_of_cyclotomic` in `.../HodgeTate/Twist.lean`; `PadicComplex.twist`, `PadicComplex.eq_zero_of_forall_cyclotomicCharacter_zpow_mul_smul_eq`, `TauCeti.padicComplexTateTwistContinuousRep` in `TauCeti/NumberTheory/Padics/Complex/TateTwist.lean`; `TauCeti.ContinuousRep.cyclotomicLine` in `TauCeti/NumberTheory/GaloisRepresentation/TateTwist.lean`). Each name the README gives carries the namespace the pin has.
- Cross-roadmap citations of the changed sections resolved: 5, all on main (table above).
- Automatic checks at this head: all passed. Dependency check: `depcheck: 69 roadmaps, 258 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Citation-sign check: `signs: 0 problem(s)`. Elaboration of `Suggested.lean`: no message (two proved examples, no `sorry`, no `set_option`).
- Title and description against this head: the convention paragraph (geometric Frobenius, weight +1, `μ_j = λ_σ`, the two Lean examples, multiplicity 1 at jump `−m` exactly for `m = 1`) is what the files say; no sentence contradicted, no change left unstated.
- No file changed outside the two roadmap folders and the fingerprint record; `metadata.toml` has `core = true`. No unit of this folder changes a fingerprint.
- Headlines: 6.1 and 7.1–7.4, none statable at the pins, each named in the module docstring; the file declares nothing, so there was no sorried theorem to probe. No text of the old convention (`−λ_σ`, `λ(t⁻¹)`, weight −1 for `χ_cyc`) remains in the README or the Lean file.
- Overlap check: read AutomorphicFormsOnReductiveGroups, LanglandsParametersAndPacketsDictionary, AutomorphicGaloisRepresentationsPartII; nothing shared (as in the previous review; the change adds no object). No open pull request changes this roadmap or drops an id it cites.
- Filed text: none found.

Source independence: changed passages only; 6 passages compared with 2 sources (BG, Shin), none shared; largest share BG, 14 of 20 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The three conditions are those of Buzzard–Gee, Conjecture 3.2.1 (2014); Shin (2024) restates it as Conjecture 3.1.2 and proves cases for classical groups; the real packets are those of Adams–Vogan (arXiv 2015). Rests on the README's sources, each read.

Scope: mainstream mathematics — number theory; headline notions from Buzzard–Gee, LMS Lecture Note Ser. 414, Cambridge Univ. Press 2014, pp. 135–187 (venue read in Shin's bibliography; arXiv v3 read). The pull request's author is a coauthor of it; the statements rest on that refereed text. Shin's paper uses the conjecture.

## Filed text

Filed text: none found.

## Not verifiable

- The printed (Cambridge) text of Buzzard–Gee was not read; §2.4 and Remark 3.2.3 were checked in arXiv v3, which is the version the README cites and whose Remark 3.2.3 the README calls corrected.

## Source issues

- none

## For the human reviewers

- none

# Review of AutomorphicSpectralTheory (pull request #4856 at 1b6e971)

**Verdict:** accepted

**Summary.** An incremental re-review of the 30 lines changed since `c55486b`. The three findings of the previous review are repaired, and so are its two small corrections and two format notes; the repairs introduce no new problem. No finding remains; one format note, not blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

"… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here" (Scope and ownership, line 3794). The roadmap meant is on `main`: SmoothRepresentationsOfLocalGroupsPartII §2.6 states the theorem and its *Needs:* lines cite §7.0b. Naming it there, as an owner and not as a supplier, would let a reader of §0.52 find the theorem that discharges the finite-place hypothesis.

## Previous findings

- R01 — repaired: "When `F` is nonarchimedean, assume moreover that `π^∞` is admissible: `dim H^K<∞` for every compact open subgroup `K`"; SR.3a.1 is no longer cited anywhere; §2.26 carries the same hypothesis.
- R02 — repaired: "In the same case the trivial representation of `PGL₂(k)` … is not tempered. For `GL₁`, by contrast, `P_min=G` and `Ξ_G=1`, so the trivial character of the noncompact `k^×` is tempered".
- R03 — repaired: "with `𝔞_M^w=𝔞_G` (`w` fixes no nonzero vector of `𝔞_M/𝔞_G`)".

The other remarks of that review: C01 repaired (the seminorms `sup_g H(g)^r|L(u)R(v)f(g)|` are now written on `G(F)`, with the height of a faithful representation); C02 repaired (the locator says the Schwartz-algebra case "is derived here" and gives the derivation); N01 repaired (the route and the *Needs:* line of §4.22 name `isOpenMap_smul_of_sigmaCompact`); N02 repaired (the Layer 4 Dependencies name PseudodifferentialOperators §§5.2, 5.3, 6.2 and 7.1).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.52 trace class, with admissibility assumed at finite places | bi-`K`-invariant `T`; trivial action on `ℓ²` | `T=e_KTe_K`, rank `≤dim H^K<∞`; identity on `ℓ²`: `H^K=ℓ²`, hypothesis fails, trace `Σ1=∞` | true; Check agrees | none |
| §0.52 fourth item, Schwartz case | `ℝ_{>0}`, `H(t)=max(t,t⁻¹)`, unitary `χ` | `∫H^{−r}dt/t=2/r`; `‖π(f)‖≤‖f‖_{L¹}≤(2/r)·sup H^r|f|`; `π(u)π(f)π(v)=π(L(u′)R(v′)f)`, same bound | true | none |
| §2.26 temperedness and Check 4 | `PGL₂`, `a_n`; `GL₁` | `Ξ(a_n)=q^{−n/2}(1+n(q−1)/(q+1))→0`, constant `1` not `≪Ξ`; `GL₁`: `Ξ=1`, `1≤Ξ`, tempered, agreeing with §2.27's `GL₁` Check | true | none |
| §2.27 elliptic condition | `SL₂`, `M=T`, `w≠1`; `w=1` on proper `M` | `𝔞_M=ℝ`, `w=−1`, fixed space `0=𝔞_G`, `det(1−w)=2`; `w=1`: fixed space `𝔞_M≠𝔞_G`, excluded | true; `D₁⁺−D₁⁻` now elliptic | none |
| §4.22 orbit homeomorphism | hypotheses of the Mathlib theorem; `H=ℝ(1,√2)` on the torus | `H` closed in a Lie group: σ-compact; `[H]` closed in compact Hausdorff `X`: Baire, `T₂`; transitive. Dense orbit: not closed, not Baire-applicable, `Γ_H\H=ℝ` not compact | route sound | none |
| Scope sentence on Bernstein's theorem | [BP15] §2.2; the consuming roadmap on `main` | source p.46 recalls `dim H_π(ρ)<∞` for irreducible unitary `π`; SmoothRepresentationsOfLocalGroupsPartII §2.6 states it and cites §7.0b | true | N01 |

The rows for the untouched statements stand as in the previous review, of `c55486b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.52 | NoncommutativeGeometry N1 | yes | yes: completed projective tensors | on `main`, unchanged |
| §0.52 | AutomorphicFormsOnReductiveGroups §0.3 | yes | yes: the seminorms `sup_g H(g)^r|L(u)R(v)f(g)|` and `integrable_height_rpow_neg`, proved by `KAK` on the real group | |
| §0.52 | AutomorphicFormsOnReductiveGroups §2.2 | yes | yes: analytic admissibility of irreducible unitary representations of real groups | |
| §2.26 | SmoothRepresentationsOfLocalGroups SR.3.3 | yes | yes: tempered by exponents, for admissible smooth representations | hypothesis now matches |
| §2.26 | AutomorphicFormsOnReductiveGroups §§2.4, 2.24 | yes | yes | unchanged |
| §2.26 | ReductiveGroupsPartII RG2.4.4 | yes | yes: Cartan decomposition | unchanged |
| §2.27 | SmoothRepresentationsOfLocalGroups SR.3.3; AutomorphicFormsOnReductiveGroups §2.4 | yes | yes | unchanged |
| Layer 4 Dependencies | PseudodifferentialOperators §§5.2, 5.3, 6.2, 7.1 | yes, on `main` | yes: endpoint embeddings, `H^k=W^(k,2)`, regularity, powers and Sobolev domains, as §4.21's *Needs:* line already cites | |

- Source locators checked: 1, [BP15] §2.2, printed p.46 (BP15 lines 1771–1792), for the admissibility recalled in the scope sentence. The seeded sample has no target in the changed passages.
- Library declarations opened: `isOpenMap_smul_of_sigmaCompact`, `Mathlib/Topology/Algebra/Group/OpenMapping.lean`: `[IsTopologicalGroup G] [SigmaCompactSpace G] [BaireSpace X] [T2Space X] [ContinuousSMul G X] [IsPretransitive G X]`, conclusion `IsOpenMap (fun g ↦ g • x)`; it is a left action, hence "for the opposite group" in the route.
- Cross-roadmap citations resolved: 9 (table above); the consumer GanGrossPrasadUnitaryGroups uses smooth admissible representations at finite places, so the new hypothesis of §0.52 is met where it is used.
- Dependency check: `depcheck: 31 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` (unchanged since `c55486b`): two `sorry` warnings (lines 42 and 84), nothing else.
- Description: its bullet on §0.52 already reads "with admissible smooth vectors at finite places"; the New units row "§0.52, §2.26, §2.27, §4.21, §4.22" equals the five added headings; no sentence about this roadmap is contradicted by this head.
- Record: 0 headings removed, 0 layers changed, 0 Lean declarations changed against the merge base.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared with the changed passages. SmoothRepresentationsOfLocalGroupsPartII §2.6 owns the admissibility of irreducible unitary representations at finite places, which this roadmap now assumes and does not state. Other open pull requests change this README (among them #3027, with its §4.5a); the heads conflict textually and one is rebased on the other at merge, as the previous review recorded.

Source independence: changed passages only; 3 passages compared with 1 source ([BP15] §2.2), none shared beyond standard names; largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The description's statements about the other 37 folders: each has a review of its own; not recounted here.
- [Art05] §21, p.135, the locator of the untouched §2.2: not reopened this round.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none

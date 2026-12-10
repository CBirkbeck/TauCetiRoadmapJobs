# Review of ShimuraVarieties (pull request #5059 at 89b57a9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 84 changed lines since `b1afaa5`. I checked the three new units (§§3.17, 3.20 and 8.24), the code spans added in §P.4 and §§8.14, 8.20 and 8.21, the sentences added to Downstream consumers, Layer 8's Dependencies, the new Tau Ceti supplier contract and the new References entry, against the two cited sources, the suppliers on `main`, the pinned Tau Ceti and the consuming roadmaps at this head. The earlier finding (§3.20 required the exceptional set to be definable) and the earlier small correction (the attribution in §3.17) are repaired, and no finding remains. There is one format note, and nothing is left for a human to decide.

## N01 — §8.24's *Needs:* line labels AdelicAlgebraicGroups §4.2 "strong approximation for semisimple groups"; the supplier states it for simply connected, absolutely almost simple groups

AdelicAlgebraicGroups §4.2 (*strong-approximation-sufficiency*) assumes `G` connected, absolutely almost simple and simply connected with `G_S` noncompact. `Sp_{2g}` over `ℚ` with `S={∞}` satisfies this, so the use in §8.24 is covered. The label at line 3214 would read "strong approximation for simply connected absolutely almost simple groups".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §3.20 statement, `E` any closed analytic subset | Peterzil–Starchenko Theorem 4.4; `E=S^an`; `𝔸¹`, `E={0}`, `A=ℂ∖{0}` | source: `E` analytic of arbitrary dimension, only `A` in the category; `A=∅`, closure `∅`; closure `ℂ` | holds; earlier finding repaired |
| §3.20 new Check, `E={z=0}∪{(n,5)}` | trace of `E` on `w=5`; `{w=0}∩E`; closure of `A` | `{(n,5) : n∈ℤ}`, infinite discrete, so `E` not definable; `{(0,0)}`, so `A={w=0}∖{(0,0)}`; closure `{w=0}` | holds |
| §3.20 Check, `w=exp(1/z)` | trace of closure on `w=1` | `(0,1)` and `(1/(2πik),1)`, `k≠0`, accumulating at `(0,1)`: not discrete, not the line | holds |
| §3.20 Check, open disc with `E=∅` | closure in `ℂ` | closed disc: infinite, not discrete, not `ℂ` | holds |
| §3.17 definition and (1) | `ℝ⁰`; graph of `exp`; `x\|x\|`; `\|x\|` | dim 0; analytic cell of dim 1; second derivative −2 then 2 at 0; pieces `−x`, `0`, `x` | holds |
| §3.17 (2) and its attribution | van den Dries–Miller, *Geometric categories*, §4.2, p.12, and its bibliography | source: `S(R_an,exp)` has analytic decomposition, "see [7] and [19]"; [7] is the Israel J. Math. 85 paper | holds; earlier correction repaired |
| §8.24 first assertion | `ν(K(N))`; `a_u=diag(I_g,uI_g)`; `N=3` | `ℤ̂^×∩(1+Nℤ̂)`; multiplier `u`; `π₀≅(ℤ/N)^×`, 2 elements at `N=3` | holds |
| §8.24 second assertion | `g=1,N=3,ℓ=2`; `g=2,N=3,ℓ=2`; thickening `ℤ/ℓ^{k+1}→ℤ/ℓ^k` | `\|SL₂(𝔽₂)\|=6`; `\|Sp₄(𝔽₂)\|=16·3·15=720`; kernel squares to zero iff `2k≥k+1`, i.e. `k≥1` | holds |
| §8.24 smoothness input | pinned instance, ring `ℤ` | `Algebra.Smooth R (coordinateHopfAlgebra R m)` for every commutative `R`; formal smoothness gives the successive lifts | holds |
| §8.24 third assertion | `N∣N′` | `e_N((N′/N)P,(N′/N)Q)=e_{N′}(P,Q)^{N′/N}`, pairing value `ξ^{N′/N}` | holds |
| §8.24 Checks on `ζ′` and `ℓ∣N` | `ℓ=3`, `ℓ=2`; `N=6`, `ℓ=2`, `g=2` | `[GSp:Sp]=ℓ−1`: 2 and 1; `x↦η(3x̃)` has pairing `ζ³=−1`, torsor trivial, 720 copies | holds |
| Code spans of §P.4, §§8.14, 8.20, 8.21 | each changed line against the merge base | same characters inside the added backticks; `N=5`: `diag(1,2)` has `a≡1`, `diag(2,1)` has `d≡1` | wording unchanged |
| Downstream consumers sentences | AbelianSurfacesModularity §4.8; LogicAndDefinabilityInNumberTheory §§6.3, 6.8, 6.10 at this head | §4.8 *Needs:* lists §8.24; §§6.3 and 6.10 list §3.17; §6.8 lists §3.20 with definable `E`, a special case | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.24 | AdelicAlgebraicGroups §4.2 | yes, on `main` | yes | *strong-approximation-sufficiency*: simply connected, absolutely almost simple, `G_S` noncompact; covers `Sp_{2g}`, `S={∞}` (N01 on the label) |
| §8.24 | AbelianSchemesAndArithmeticModuli §A3.5 | yes, on `main` | yes | `e_n` compatible with the transition maps for `n∣m` |
| §8.24 | AbelianSchemesAndArithmeticModuli §A3.7 | yes, on `main` | yes | `e_{λ,n}` strongly alternating, perfect when `gcd(n,deg λ)=1`; base-change compatible |
| §8.24 | ComplexComparisonPartII §C4.5 | yes, on `main` | yes | `analyticConnectednessComparison`: `π₀(X^an)→π₀(X)` bijective for `X` locally of finite type over `ℂ` |
| §P.4 | AdelicAlgebraicGroups §5.2 | yes, on `main` | not re-read | the change in §P.4 is code spans only |
| §P.4 | ModularCurvesPartII §3.8 | yes, at this head | not re-read | as above |
| §8.14 | ModularForms §10D | yes, on `main` | not re-read | as above |
| §8.20 | ModularCurvesPartII §§6.1–6.2, 4.8, 8.3–8.5, 4.1–4.8, 5.11, 6.3 | yes, at this head | not re-read | as above |
| §8.21 | ModularCurvesPartII §§7.1a, 7.3–7.4, 9.1–9.3 | yes, at this head | not re-read | as above |

- Earlier findings: R01 repaired ("of any dimension and not required to be definable", with the new Check); C01 repaired (statement (2) credited to van den Dries–Miller, Israel J. Math. 85, and no van den Dries–Macintyre–Marker entry added); N01–N04 applied (§8.12 in the *Needs:* line, the three suppliers in Layer 8's Dependencies, the Tau Ceti instance in place of ReductiveGroups §9B.5, the journal reference, the code spans).
- Downstream use: LogicAndDefinabilityInNumberTheory §6.8, 5 clauses: o-minimal expansion of R_an → §§3.4b, 3.5a; `S^an` and its definable sets → §3.5d; `E` closed analytic → hypothesis of §3.20; `A` definable, closed analytic in the complement → hypothesis of §3.20; analytic, definable closure → §3.20 with §3.4b.
- Downstream use: AbelianSurfacesModularity §4.8 (`g=2`, `N=3`, `ℓ=2`), 4 clauses: fine chart → §5.0; fixed-pairing fibre → §8.24 first assertion; connected `Sp₄(𝔽₂)`-torsor → §8.24 second assertion; level change → §8.24 third assertion.
- Source locators checked against the text: 2 of 2 in the changed passages (van den Dries–Miller §4.2, p.12, vdd-miller-geocat lines 481–510 and 1597; Peterzil–Starchenko Theorem 4.4, authors' copy p.12, lines 596–605). The seeded sample of 15 targets lies in untouched, unaffected text and was not rechecked.
- Library declarations opened at the pin: `TauCeti.Symplectic.instSmoothCoordinateHopfAlgebra` (`TauCeti/Algebra/AlgebraicGroup/Symplectic/Smooth.lean`); `TauCeti.Symplectic.groupScheme` (`TauCeti/Algebra/AlgebraicGroup/Symplectic/Basic.lean`).
- Record: 9 layers at the merge base and at the head; no heading removed or retitled, three added (3.17, 3.20, 8.24), each at the end of its layer; `Suggested.lean` unchanged.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 168 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Nothing changes outside the pull request's 23 roadmap folders.
- Elaboration: `lake env lean` of `TauCetiRoadmap/ShimuraVarieties/Suggested.lean` exits 0 with 27 `sorry` warnings and no other message.
- Overlap check: read ShimuraCompactifications, PerfectoidShimuraVarieties, ShimuraData; nothing shared (the list by results is empty). LogicAndDefinabilityInNumberTheory and AbelianSurfacesModularity consume the new units, which ShimuraVarieties owns. The open revisions that also change this roadmap conflict with this pull request only in other folders; the SchemeAndStackFoundations anchor they rename is cited in untouched text only.

Source independence: changed passages only; 4 passages compared with 2 sources (the cell definition and §4.2 of van den Dries–Miller; Theorem 4.4 of Peterzil–Starchenko and the remark before it), none shared beyond what the hypotheses force; largest share milne-svi, 85 of 230 linked source citations; contents not compared, since no layer is added, removed or reordered.

Research link: §§3.17 and 3.20 state analytic cell decomposition of R_an,exp (van den Dries–Miller 1994) and the definable Remmert–Stein theorem (Peterzil–Starchenko 2009), inputs to o-minimal Ax–Lindemann arguments; §8.24 is the monodromy input AbelianSurfacesModularity takes for Boxer–Calegari–Gee–Pilloni's argument. Rests on the README and its consumers' READMEs.

## Not verifiable

- Peterzil–Starchenko as published (J. reine angew. Math. 626, 2009): paywalled; Theorem 4.4 was read in the authors' copy on Peterzil's page, and agreement of the published numbering was not checked.
- Van den Dries–Miller, Israel J. Math. 85 (1994): paywalled, cited by locator only; that it proves analytic decomposition rests on the citation in *Geometric categories* §4.2.

## Source issues

- **Misprint** in Peterzil–Starchenko (authors' copy) at the proof of Theorem 4.4, p.12: the source says Theorem 3.2 is applied with the component and A as the two sets; it should be the component and E; affects nothing.
- **Misprint** in Peterzil–Starchenko (authors' copy) at the statement of Theorem 4.4 in the introduction, p.2: the source says E is "a complex analytic of" M, with no noun; it should be a complex analytic subset of M; affects nothing.

## For the human reviewers

- none

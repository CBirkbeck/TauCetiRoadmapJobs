# Review of ShimuraVarieties (pull request #5059 at 55cb48f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 62 changed lines since `b1afaa5`. I checked the three new units (§§3.17, 3.20 and 8.24), the sentences added to Downstream consumers, and the new supplier-contract and References entries. They were checked against their two sources (the authors' copies of van den Dries–Miller and Peterzil–Starchenko), against the suppliers on `main` and against the consuming roadmaps at this head. The folder elaborates with `sorry` warnings only, and the dependency check reports no problem. One finding blocks: §3.20 assumes that the exceptional set E is definable, but Peterzil–Starchenko Theorem 4.4, on which it rests, does not need this. There is also one small correction (§3.17 credits analytic cell decomposition to a paper that the passage it cites does not credit) and four format notes, one of them on untouched text. Nothing is left for a human to decide.

## R01 (P2) — §3.20 assumes the exceptional set is definable, but the theorem it rests on does not need that hypothesis

§3.20 is the library's statement of definable Remmert–Stein. With the extra hypothesis it cannot be applied when the removed set is analytic but not definable, although the cited theorem covers that case at no extra cost. The text (line 1074) reads "Let `E⊆S^an` be a closed complex analytic subset that is definable, and `A⊆S^an∖E` a closed complex analytic subset of `S^an∖E` that is definable". Peterzil–Starchenko, Theorem 4.4 (authors' copy of 22 July 2005, p.12), allows E to be any complex analytic subset of the manifold, of any dimension. Only A is required to lie in the analytic-geometric category. Its proof uses E only as the second set in Theorem 3.2 (p.10), and that set is only required to be locally analytic.

Here is an instance that the source covers and §3.20 excludes. Take `S=𝔸²` and `E={z=0}∪(ℤ×{5})`. This E is closed and analytic but not definable, since its trace on the line `w=5` is infinite and discrete. Take `A={(z,0) : z≠0}`, which is definable and closed analytic in `S^an∖E`. Theorem 4.4 gives the closure `{w=0}`, but §3.20 does not apply. The pull request's description says the narrowing was chosen to match the only consumer, LogicAndDefinabilityInNumberTheory §6.8. That consumer has a definable E, so it remains a special case. The smallest change is to drop "that is definable" from the clause on E and keep it on A. You could add the instance above as a Check. The description's sentence that §3.20 "states it with a definable one, which is what the only use has" would then need updating.

## C01 — §3.17 credits analytic cell decomposition of R_an,exp to van den Dries–Macintyre–Marker "as cited by van den Dries–Miller", but the cited passage credits a different paper

A reader looking for the proof of statement (2) is sent to the wrong paper. In van den Dries–Miller, *Geometric categories and o-minimal structures* (revised authors' copy), §4.2, p.12, the analytic decomposition of `S(R_an,exp)` is referred to its references [7] and [19]. [7] is van den Dries–Miller, *On the real exponential field with restricted analytic functions*, Israel J. Math. 85 (1994), and [19] is Miller, *Expansions of the real field with power functions* (bibliography, p.40). Van den Dries–Macintyre–Marker is their reference [5], and §4.2 does not cite it.

The fix is in line 1061. "the analytic cell decomposition theorem of van den Dries, Macintyre and Marker for `R_an,exp`, as cited by van den Dries–Miller" should become "the analytic cell decomposition theorem for `R_an,exp` of van den Dries–Miller (Israel J. Math. 85 (1994)), as cited in their *Geometric categories* §4.2, p.12". That paper is already listed in References at line 3387. The new References entry for van den Dries–Macintyre–Marker (line 3422) repeats the claim. Either delete it, or keep it with a locator inside that paper.

## N01 — §8.24's *Needs:* line omits §8.12, and Layer 8's Dependencies paragraph omits the suppliers that §8.24 adds

The first assertion of §8.24 (line 3201) identifies `Y_N^ζ` at `g=1` with the curve `Y(N,ζ)` of §8.12, but the *Needs:* line (line 3213) does not list §8.12. Layer 8's Dependencies paragraph (line 3228) does not mention AdelicAlgebraicGroups §4.2, ReductiveGroups §9B.5 or AbelianSchemesAndArithmeticModuli §§A3.5 and A3.7.

## N02 — The smoothness of `Sp_{2g}` over `ℤ` is a pinned Tau Ceti instance, and ReductiveGroups §9B.5 only consumes it

ReductiveGroups §9B.5 says that the smoothness of the pinned carrier "is consumed". The declaration is `TauCeti.Symplectic.instSmoothCoordinateHopfAlgebra` in `TauCeti/Algebra/AlgebraicGroup/Symplectic/Smooth.lean`. You could cite it under From Tau Ceti, either beside or instead of the new ReductiveGroups §9B.5 entry (line 3373).

## N03 — The new References entry for van den Dries–Miller (line 3421) names a file rather than the publication

The linked text is the 2001 revision of Duke Math. J. 84 (1996), 497–540, as its own title-page footnote says. The entry would give that journal reference and say that the page numbers are those of the revised authors' copy, instead of "Revised author copy newg.pdf, forty-one pages".

## N04 — Untouched text: the TeX superscript braces of `K₁^{pt}` stand outside code spans

This occurs in §P.4 (lines 143–150 and 158), §8.14 (line 2913), §8.20 (line 3100) and §8.21 (lines 3124 and 3128). Put them in code spans or write `K₁ᵖᵗ`. This is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §3.17 definition of analytic cells | `ℝ⁰`; graph of `exp`; graph of `x\|x\|`; graph of `\|x\|` | `ℝ⁰`: cell of dim 0; `Γ(exp)`: analytic cell of dim 1; `x\|x\|`: §3.4c cell, `f''` is −2 then 2, not analytic; `\|x\|`: pieces `−x, 0, x` | holds |
| §3.17 (1) | graph and band over an analytic cell D of dim d | graph ≅ D via `Fin.tail`; band open in `ℝ×D`, ≅ `D×(0,1)`, dim d+1; so ≅ `(0,1)^d`, connected | holds |
| §3.17 (2) | van den Dries–Miller 4.2 with p=ω, p.12 | source: `S(R_an,exp)` has analytic decomposition, citing [7] and [19], not [5] | holds; attribution C01 |
| §3.17 Check on `x\|x\|` | interval cell containing 0 | the graph over it would be one graph cell of `x\|x\|`, which is not analytic at 0, so `{0}` is forced as a base cell | holds |
| §3.20 statement | `𝔸¹`, `E={0}`, `A=ℂ*`; `𝔸²`, `E={z=0}∪ℤ×{5}`, `A={w=0, z≠0}`; `E=S^an` | closure `ℂ`; closure `{w=0}` by PS 4.4, outside §3.20; `A=∅` | holds; narrower than source (R01) |
| §3.20 Check, `w=exp(1/z)` | trace on the line `w=1` | `(0,1)` together with `(1/(2πik),1)` for `k≠0`, accumulating at `(0,1)`; A's trace is infinite and discrete, so A is not definable | holds |
| §3.20 Check, open disc | `E=∅` | closure is the closed disc, neither discrete nor `ℂ`, so not analytic | holds |
| §8.24 first assertion | `ν(K(N))`; `a_u=diag(I,uI)`; N=3 | `ν(K(N))=1+Nℤ̂` in `ℤ̂^×`; `ψ(a_ux,a_uy)=uψ(x,y)`; `π₀=(ℤ/N)^×`, giving 2 at N=3 | holds |
| §8.24 second assertion | g=1, N=3, ℓ=2; g=2, N=3, ℓ=2 | `Γ(3)/Γ(6)≅SL₂(𝔽₂)`, order 6; `\|Sp₄(𝔽₂)\|=16·3·15=720`; ℓ-component of `Sp(ℤ̂)∩K(N)` is `Sp(ℤ_ℓ)` | holds |
| §8.24 third assertion | `N∣N′` | `(N′/N)x̃` is well defined mod N′; `e_N((N′/N)P,(N′/N)Q)=e_{N′}(P,Q)^{N′/N}`, so the pairing value is `ξ^{N′/N}` | holds |
| §8.24 Check, fixing `ζ′` | ℓ=3, ℓ=2 | `GSp(𝔽_ℓ)`-torsor is the union over ℓ−1 primitive roots: 2 at ℓ=3; 1 at ℓ=2, where `GSp=Sp` | holds |
| §8.24 Check, `ℓ∣N` | N=6, ℓ=2, g=2 | `x↦η(3x̃)` has pairing `ζ³=−1`, so the torsor is trivial: 720 copies | holds |
| Downstream consumers sentences | AbelianSurfacesModularity §4.8; LogicAndDefinabilityInNumberTheory §§6.3, 6.8, 6.10 at this head | each consumer cites the unit it is said to use, at the generality stated there | holds |

- Downstream use: LogicAndDefinabilityInNumberTheory §6.10 (finite subunion), 4 clauses: R_an,exp → §3.5a; cells → §3.4c; analytic decomposition of finitely many sets → §3.17(2); connected analytic cells → §3.17(1).
- Downstream use: LogicAndDefinabilityInNumberTheory §6.8 (singular ambient), 5 clauses: o-minimal expansion of R_an → §§3.4b, 3.5a; `S^an` → ComplexComparisonPartII §C−1.1; definable E and A → hypotheses, a special case of §3.20; analytic closure → §3.20; definable closure → §3.4b.
- Downstream use: AbelianSurfacesModularity §4.8 (g=2, N=3, ℓ=2), 4 clauses: fine chart → §5.0; fixed-pairing fibre → §8.24(a); `Sp₄(𝔽₂)`-torsor, geometrically connected → §8.24(b) with AdelicAlgebraicGroups §4.2 and ComplexComparisonPartII §C4.5; level change → §8.24(c).
- Source locators checked against the text: 2 of 2 in the diff (van den Dries–Miller §4.2, p.12, with its cell definition and bibliography; Peterzil–Starchenko Theorem 4.4, p.12, with Theorems 3.2 and 4.1, p.10). The seeded sample of 15 targets lies outside the changed and affected passages and was not rechecked.
- Library declarations opened at the pin: `TauCeti.Symplectic.instSmoothCoordinateHopfAlgebra` (`TauCeti/Algebra/AlgebraicGroup/Symplectic/Smooth.lean`); `TauCeti.SpStd.instSmoothCoordinateHopfAlgebra` (`TauCeti/Algebra/Lie/Symplectic/StandardCarrier/Symplectic/Pinning.lean`).
- Cross-roadmap citations resolved on `main` (5c3e8ac): AdelicAlgebraicGroups §4.2; ReductiveGroups §9B.5; AbelianSchemesAndArithmeticModuli §§A3.5 and A3.7; ComplexComparisonPartII §C4.5 (`analyticConnectednessComparison`). The consumers were resolved at this head. The internal sections §§0.5, 0.6, 3.4b, 3.4c, 3.5a, 3.5d, 5.0 and 8.12 were all read.
- Record: the README at the merge base has 9 layers, and the head removes or retitles none. The old Downstream consumers paragraph is kept verbatim, with the new sentences appended.
- Automatic checks: 12 TeX hits, all in untouched text (N04). Dependency check: `depcheck: 34 roadmaps, 168 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` of `Suggested.lean` (unchanged by the pull request) exits 0, with 27 `sorry` warnings and no other message.
- Overlap check: read ShimuraCompactifications, PerfectoidShimuraVarieties and LogicAndDefinabilityInNumberTheory (the list by results is empty); nothing shared. LogicAndDefinabilityInNumberTheory consumes §§3.17 and 3.20 (owner ShimuraVarieties) and owns only the singular quasi-projective extension (its §6.8). ArithmeticStatisticsPartVIII's `Sp_{2g}(ℤ_ℓ)` monodromy concerns hyperelliptic families, not Siegel charts. Eight open revisions rename the SchemeAndStackFoundations §1.17 heading anchor. That anchor is cited only in untouched text, and the id 1.17 stays at those heads.

Source independence: changed passages only; 6 passages compared with 2 sources (van den Dries–Miller §4.2 and the cell definition on p.12; Peterzil–Starchenko Theorem 4.4 and the counterexample after Theorem 4.1). The only shared wording is what the hypotheses of Theorem 4.4 force. The largest share is milne-svi, with 85 of 229 linked source citations. Contents were not compared, because no layer was added, removed or reordered.

Research link: §§3.17 and 3.20 are the analytic cell decomposition of R_an,exp (van den Dries–Miller 1994) and definable Remmert–Stein (Peterzil–Starchenko 2009). These are used in Pila–Tsimerman's finiteness lemma for Ax–Lindemann on A_g. §8.24 feeds the abelian-surface modularity argument of Boxer–Calegari–Gee–Pilloni. This rests on the README and its consumers' READMEs.

## Not verifiable

- Peterzil–Starchenko as published (Crelle 626, 2009): paywalled. I checked Theorem 4.4 in the authors' copy of 22 July 2005 on Peterzil's page; that the published numbering agrees was not checked.
- Van den Dries–Macintyre–Marker, Ann. of Math. 140 (1994): not in the cache and paywalled. Whether it contains analytic cell decomposition was not checked; C01 rests on the van den Dries–Miller passage alone.
- Van den Dries–Miller, Israel J. Math. 85 (1994): paywalled (recorded as uncertified).

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder, run by hand, counts this pull request's 22 other roadmap folders as outside changes; those folders belong to this pull request and each has its own review, and the diff outside all 23 folders is empty.

## Source issues

- **Misprint** in Peterzil–Starchenko (authors' copy, 22 July 2005) at Theorem 3.2, p.10: the source says the second set is locally analytic in a manifold N, which is never introduced; it should be the manifold M of the first set; affects nothing.
- **Misprint** in Peterzil–Starchenko (authors' copy, 22 July 2005) at the proof of Theorem 4.4, p.12: the source says Theorem 3.2 is applied with A as the second set and bounds the closure of the intersection with E; it should apply it with E and bound the closure of the component intersected with E; affects nothing.
- **Misprint** in Peterzil–Starchenko (authors' copy, 22 July 2005) at the statement of Theorem 4.4 in the introduction, p.2: the source says E is "a complex analytic of M", without a noun; it should say a complex analytic subset of M; affects nothing.
- **Misprint** in van den Dries–Miller, *Geometric categories* (revised authors' copy, 2001) at 4.6, p.13: the source says the index of the pieces runs over "1 = 1,…,l"; it should say i = 1,…,l; affects nothing.

## For the human reviewers

- none

# Review of LogicAndDefinabilityInNumberTheory (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `b1afaa5`. I checked the three supplier contracts that replace declared gaps (analytic cells of R_an,exp, definable Remmert–Stein closure, block covering) against ShimuraVarieties §§3.17 and 3.20 and AbelianSchemesAndArithmeticModuliPartII B2.25 at this head and against Pila 2009, Peterzil–Starchenko and van den Dries–Miller at their locators, recomputed the routes of §§6.8, 6.10 and 6.14–6.16 that now use those units, and ran the dependency check and the elaboration. There is no finding: every cited unit exists and states what its consumer here uses. There are three small corrections, none blocking: the ownership sentences for the block covering describe the division before B2.25 existed, one citation is misattributed, and one gap inherited from `main` is still declared. Nothing is left for a human to decide beyond that inherited gap.

## C01 — The scope bullet, the supplier contract and the route of §6.14 still give B2.6 what §§6.14–6.16 now take from B2.25

A reader who wants to know which unit of AbelianSchemesAndArithmeticModuliPartII the counting theorems rest on is told two things. The routes of §6.14 (line 1646), §6.15 (line 1660) and §6.16 (line 1674) apply B2.25, and their *Needs:* lines list it. The scope bullet (line 1842) lists "B2.6, B2.7, B2.14, B2.15 and B2.18" and calls §§6.14–6.16 "corollaries of B2.6"; the first sentence of the contract "From TauCetiRoadmap.AbelianSchemesAndArithmeticModuliPartII" (line 1930) says the same; and §6.14 ends "The parametrization and determinant arguments are inputs of B2.6" (line 1646), as does the scope paragraph at line 1839 ("machinery belongs to … B2.6, whose covering statement is … B2.25"). At this head B2.25 is a unit of its own, resting on Pila 2009, Theorem 3.5, and B2.6 is unchanged. The later commits of this branch go further: the supplier's ownership bullet there gives B2.25 "the rational block covering of definable families, with the Pila–Wilkie parametrization and determinant arguments of its proof" and makes B2.6 a consequence of B2.25, so these four sentences then contradict the supplier.

Add B2.25 to the list of the scope bullet, write "corollaries of B2.25" in the bullet and in the contract, and say in lines 1646 and 1839 that the parametrization and determinant arguments are inputs of B2.25.

## C02 — Van den Dries–Miller §4.2 credits analytic decomposition to van den Dries–Miller (Israel J. Math. 1994) and Miller (1994), not to van den Dries–Macintyre–Marker

The contract taken from ShimuraVarieties §3.17 (line 1920) ends "van den Dries–Miller §4.2, p.12, citing van den Dries–Macintyre–Marker", which sends a reader to the wrong primary source. At §4.2, p.12, van den Dries–Miller refer to their [7] and [19] for analytic decomposition of R_an and R_an,exp (`geometric_categories_and_o_minimal_structures` line 510). Their reference list (lines 1594–1620) gives [7] as van den Dries–Miller, *On the real exponential field with restricted analytic functions*, Israel J. Math. 85 (1994), and [19] as Miller, *Expansions of the real field with power functions* (1994). Van den Dries–Macintyre–Marker is their [5], cited for analytic decomposition, with [7] and [19], only at 5.1(3), pp.16–17 (lines 676–679).

Either name [7] and [19] at the §4.2 locator, or keep the attribution and move the locator to 5.1(3), pp.16–17. The References entry at line 2005 (untouched) carries the same attribution and would be corrected with it.

## C03 — Untouched text: §2.10 and the contract "From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties" still declare the gap on perfectness of Grothendieck's pairing

README lines 474 and 1890 keep `gap:neron-pairing-perfect-finite-residue`, inherited from `main`: perfectness of Grothendieck's Galois-equivariant pairing on geometric component groups over a nonarchimedean local field with finite residue field, without semistability. NeronModelsAndSemistableAbelianVarieties §4.6 at this head does not state it. This change does not touch it and is not asked to. In a separate pull request, state it in NeronModelsAndSemistableAbelianVarieties as a new section at the end of Layer 4 (after §4.14) and cite that section from §2.10, as this change does for the other three.

## Verified sound

| Statement | Instances tried | Left side / computed value | Right side / required value | Result; change |
| --- | --- | --- | --- | --- |
| §6.3: analytic cell decomposition of R_an,exp is ShimuraVarieties §3.17 | `|x|`; `x|x|`; ℝ⁰; graph of exp | cells (−∞,0),{0},(0,∞) with −x,0,x; second derivative of `x|x|` jumps −2→2, so {0} is a cell; {ℝ⁰}; exp graph one cell | §3.17 (1),(2); vdD–Miller §4.2 p.12: S(R_an,exp) has analytic decomposition, cells connected | True; none |
| §6.8 route through §3.20 | node Y={xy=0}⊂W=ℂ², E={0}, A={(x,0):x≠0}; E=Y; E=∅ | A closed in W∖E, closure {y=0}⊂Y; E=Y forces A=∅, closure ∅; E=∅ gives cl(A)=A | §3.20: closure in W analytic; in Y since Y closed in W | True; none |
| Contract §3.20 against Peterzil–Starchenko Thm 4.4 | E definable vs arbitrary; A=graph of exp(1/z), E={z=0} | README: E, A both definable; exp(1/z) graph meets {w=1} at 1/(2πik)→(0,1), not definable | P–S p.12: E any analytic subset, A in C(M); MPT Thm 2.1: E definable | Narrower than P–S, equal to MPT and to the use in §6.8; none |
| §6.10 route with §3.17 | X=V₁ one point; cell U with U∩Vᵢ having interior | polynomial vanishing on an open part of connected analytic U vanishes on U | §3.17 (1): cells are connected real analytic submanifolds | True; none |
| Contract B2.25, basic block | U=(0,1)×{0} in A={xy=0}; exp graph on (0,1); a point | README needs A regular everywhere: take A∖{0}⊇U; exp graph in no 1-dimensional semialgebraic set; point is a block | Pila Def. 3.2 p.5: U regular in U, A and U∩A; a point is a basic block | Same blocks; none |
| Contract B2.25, covering | Z_t=(0,1); empty fibre; points 1/b, 2≤b≤T | one fibre covers; 0 fibres; ⌊T⌋−1 points exceed cT^ε for ε<1, so not all blocks are points | Pila Thm 3.5(1),(2) p.6: O_{Z,ε}(T^ε) fibres of the W_j, each inside Z_t | True; none |
| §6.14 route (`pila_wilkie`) with B2.25 | X_t=graph of 2^x on (0,3); n=0, X_t={()} | rational points (1,2),(2,4); X_alg=∅; 2 point blocks; n=0: count 1 | ≤C·T^ε with C≥2 (resp. 1); positive-dimensional blocks in X_alg by Pila Prop. 3.4(1) | True; none |
| §6.15 (sampled): integral points and image blocks | a∈ℤ, |a|≤T, T≥1; constant map on (0,1); identity | height max(|a|,1)≤T; image one point, dimension 0; image (0,1) in X_alg | Pila Thm 3.5 and Prop. 3.4(2), pp.5–6; Def. 3.2(2) for images | True; none |
| §6.16 route (`bounded_degree_counting`) with B2.25, exponent ε′<ε/k | k=2, x=√2, T=2; k=2, X=(0,∞), z²−1 | vector (−2,0,1), height 2 ≤ 2²·2²=16; c(2^kT^k)^{ε′}=c·2^{kε′}T^{kε′}; smaller root −1∉X | ≤C·T^ε for T≥1; covering applied branch by branch | True; none |
| §6.13 changed sentence | (0,1) in A=(0,1); a point | basic blocks of dimension 1 and 0 | Pila Def. 3.2 p.5; B2.25 uses the same notion | True; none |
| Scope: which ShimuraVarieties section is used where | *Needs:* lines of §§6.2, 6.3, 6.6, 6.8, 6.9, 6.10 | 6.2, 6.6: §3.5a; 6.3: §3.5a, §3.17; 6.8: §3.20; 6.9: §3.5d; 6.10: §3.17 | scope sentence lists the same pairs | True; none |
| Scope bullet and contract for AbelianSchemesAndArithmeticModuliPartII | units applied by §§6.14–6.16 | B2.25 in the routes; B2.6 and B2.25 in *Needs:* | bullet lists B2.6, B2.7, B2.14, B2.15, B2.18; "corollaries of B2.6" | Out of date: C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.3 | ShimuraVarieties §3.17 | yes, `TauCetiRoadmap/ShimuraVarieties/README.md` line 1054 | yes: statements (1) and (2) | anchor matches the heading |
| §6.3 | ShimuraVarieties §3.5a | yes, line 882 | yes: o-minimality, finite cell decomposition, dimension | unchanged citation |
| §6.8 | ShimuraVarieties §3.20 | yes, line 1072 | yes: E and A definable, S smooth; §6.8 applies it with S=W | anchor matches the heading |
| §6.10 | ShimuraVarieties §3.17 | yes, line 1054 | yes: connected real analytic cells partitioning a definable set | |
| §6.13 | ShimuraVarieties §3.4d | yes, `TauCetiRoadmap/ShimuraVarieties/README.md` line 821 | yes: o-minimal dimension with values in `WithBot ℕ∞`, its agreement with `TauCeti.semialgebraicDim` on ℝ, and dimension 0 for nonempty finite sets, which is what the dimension of a block and "positive-dimensional" use | unchanged citation in a section whose text the change edits |
| §6.14 | AbelianSchemesAndArithmeticModuliPartII B2.25 | yes, `TauCetiRoadmap/AbelianSchemesAndArithmeticModuliPartII/README.md` line 1470 | yes: covering uniform in t and T≥1, fibres basic blocks in Z_t | |
| §6.14 | AbelianSchemesAndArithmeticModuliPartII B2.6 | yes, line 1095 | not applied by the route | C01 |
| §6.15 | AbelianSchemesAndArithmeticModuliPartII B2.25 | yes, line 1470 | yes | |
| §6.15 | AbelianSchemesAndArithmeticModuliPartII B2.6 | yes, line 1095 | not applied by the route | C01 |
| §6.16 | AbelianSchemesAndArithmeticModuliPartII B2.25 | yes, line 1470 | yes: applied to the family {(ξ,t)} for each branch | |
| §6.16 | AbelianSchemesAndArithmeticModuliPartII B2.6 | yes, line 1095 | not applied by the route | C01 |
| §6.16 | DiophantineApproximationAndTranscendence §0.2 | yes, on `main` | yes: height comparison (unchanged citation) | |
| Layer 6 Dependencies | ShimuraVarieties §§3.17, 3.20; AbelianSchemesAndArithmeticModuliPartII B2.25 | yes | yes | |

- Source locators checked against the text: 9. Pila 2009 Def. 3.2 and Prop. 3.4, p.5, Thm 3.5, p.6 (`on_the_algebraic_points_of_a_definable_set` lines 220–283); Peterzil–Starchenko Thm 4.4 and Cor. 4.5, p.12 (`peterzil_starchenko_agc` lines 592–608); van den Dries–Miller §4.2, p.12, 5.1(3), pp.16–17, references [5], [7], [19] (`geometric_categories_and_o_minimal_structures` lines 502–510, 676–679, 1594–1620); Mok–Pila–Tsimerman §2.2, Thms 2.1 and 2.2, p.5 (`ax_schanuel_for_shimura_varieties` lines 170–199).
- Seeded sample: §6.15 is changed and was checked in full. §6.9 is untouched; its Peterzil–Starchenko and Mok–Pila–Tsimerman locators were read, its BKT locator was not. The other sampled targets lie in text the change neither touches nor affects.
- Cross-roadmap citations resolved at this head: 5 units (ShimuraVarieties §§3.5a, 3.17, 3.20, 3.5d; AbelianSchemesAndArithmeticModuliPartII B2.6, B2.25). Both suppliers are on `main` and earlier in the merge order; neither new unit cites this roadmap as a supplier.
- Record: nineteen lines replaced in place; no layer, heading, item or Check removed or renumbered; `Suggested.lean` unchanged since `b1afaa5`.
- Dependency check, my run: `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration of `TauCetiRoadmap/LogicAndDefinabilityInNumberTheory/Suggested.lean` with `lake env lean`: exit 0, eleven `sorry` warnings and nothing else. `pila_wilkie` and `bounded_degree_counting` were read against the new routes.
- Previous review (same head): no finding. Its two small corrections are not repaired, since the head has not changed, and are C01 and C02 here; C03 was its note to the human reviewers.
- Pull request text: for this folder, "26 gap declarations become ordinary citations" (three of them here), "Every cited roadmap is on `main`", "no Lean file changes" and the note on #4811 hold. The description's sentences about B2.6 gaining a derivation from B2.25 describe later commits of the branch (tip `25b3017`), not this head, where B2.6 is unchanged; those commits do not touch this folder.

Downstream use: `pila_wilkie` (§6.14), 6 clauses: o-minimal expansion → `IsOMinimalExpansion`, §6.1, ShimuraVarieties §3.4b; definable family and fibre → `Set.Definable`; rational height ≤T → §6.12, Mathlib `Height.mulHeight₁`; algebraic part → §6.11 `algebraicPart`; covering uniform in t and T → AbelianSchemesAndArithmeticModuliPartII B2.25; positive-dimensional blocks in X_alg, point blocks → §6.13 (Pila Prop. 3.4(1), Def. 3.2).

Overlap check: read SaturationAndQuantifierElimination, AxKochenErshov and ShimuraVarieties, and ComplexComparisonPartII for Remmert–Stein. ShimuraVarieties owns analytic cell decomposition of R_an,exp (§3.17) and the definable Remmert–Stein closure on smooth varieties (§3.20); AbelianSchemesAndArithmeticModuliPartII B2.25 owns the block covering; ComplexComparisonPartII C4.1 owns the classical Remmert–Stein theorem, not used here. This roadmap cites each and keeps only the singular case (§6.8). The first two roadmaps state none of these objects. Nothing is shared.

Source independence: changed passages only; 7 passages (the §6.3 sentence, the §6.8 route, the §6.13 sentence, the §6.14 and §6.15 routes, the contracts for §3.20 and B2.25) compared with 4 sources (Pila 2009, Peterzil–Starchenko, van den Dries–Miller, Mok–Pila–Tsimerman), none shared beyond the name of the defined notion and hypotheses the definition forces; largest share `cluckers_loeser_2008`, as the previous review counted, 19 of 115 linked citations; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 6 states Pila–Wilkie counting (2006), Pila's block refinement and bounded-degree count (2009) and definable Remmert–Stein and Chow (Peterzil–Starchenko 2005; Mok–Pila–Tsimerman 2017), the o-minimal inputs of Pila–Tsimerman's Ax–Lindemann for A_g (2014) and Tsimerman's André–Oort for A_g (2018). Rests on README §§6.8–6.17 and the sources read.

## Not verifiable

- Selecta pagination of Pila 2009 (pp.157–158 in §6.13, untouched): only the author copy was read; the changed text cites the author-copy pages 5 and 6, which agree with it.
- Van den Dries–Macintyre–Marker (settled as waived): not read; C02 rests on what van den Dries–Miller cite, not on what that paper proves.
- BKT Theorem 4.13, p.18 (§6.9, untouched and unaffected): not opened in this review.

Automatic checks set aside as false positives: the citation lookup's lead that `Diophantine.mrdp` (README §4.15) occurs nowhere; `Suggested.lean` declares `mrdp` inside `namespace Diophantine`, and the file elaborates.

## Source issues

- **Misprint** in `on_the_algebraic_points_of_a_definable_set` at Proposition 3.4, proof of part 1, p.5: the source says the piece of A near x is regular of dimension κ in X; it should be regular of dimension κ in A; affects nothing.
- **Misprint** in `on_the_algebraic_points_of_a_definable_set` at Proposition 3.4, proof of part 2, p.6: the source says the preimages P, Q of the two points are taken in the block U; it should be in the basic block V whose image U is; affects nothing.
- **Misprint** in `ax_schanuel_for_shimura_varieties` at Theorem 2.1, p.5: the source says the definable Remmert–Stein theorem is Theorem 65.3 of Peterzil–Starchenko; it should be their Theorem 4.4 (author copy numbering); affects nothing.

## For the human reviewers

- One supplier gap inherited from `main` stays declared: `gap:neron-pairing-perfect-finite-residue` (README lines 474 and 1890, supplier NeronModelsAndSemistableAbelianVarieties §4.6). This change closes the other three; C03 offers the repair for a separate pull request.

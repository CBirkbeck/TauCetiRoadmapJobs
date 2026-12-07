# Review of ReductiveGroups (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 174 changed lines since `f141f54`. The change moves Layer 7's Borel and root-datum items, word for word, into new sections §7.1 and §7.2. It numbers the elementary-subgroup block §9B.9 and moves §9B's split-reductivity target into §9B.1. No layer, item or statement is lost, no stated result becomes false, and the cycles it targets are gone (the dependency check finds no problem). There are no findings. There are five small corrections: a too-broad *Needs:* in §7.1, two Dependencies paragraphs that leave out an edge, §7.2 stating no hypothesis on `G`, a §7.1 id that clashes with open pull request #3027, and the description of the change. There is one format note. Nothing is left for a human to decide.

## C01 — §7.1's new *Needs:* line makes it wait on the complex comparison of §3A.5, which it does not use

The new wording "the pinned orbit theorems of §§3A.1–3A.5" (line 3081) treats all of §3A.5 as pinned orbit theory. An implementer of §7.1 would therefore see it blocked behind §§3A.5b–3A.5f. Those are the complex-point topology, the smooth charts and the Lie group `G(ℂ)`: they are targets, not pinned, and a statement over every algebraically closed field does not use them. Layer 3A's own introduction (line 1807) says the pinned orbit library is §§3A.1–3A.4. The only pinned part of §3A.5 is the proper orbits of §3A.5a (`TauCeti.SchemeAction.isProper_orbitToBase_iff`, `TauCeti.SchemeAction.exists_isProper_orbit_subset_orbitClosure`, in `AlgebraicGeometry/GroupAction/Orbit/Proper.lean`), which the Borel fixed-point route can use. Would "the pinned orbit theorems of §§3A.1–3A.4 and the proper orbits of §3A.5a" say what is meant?

## C02 — The rewritten Dependencies paragraph of Layer 7C leaves §7C.5 unaccounted for

Line 3237 now says what §7C.1 uses and what §§7C.2–7C.4 use, but says nothing about §7C.5 (stabilizers, cell coordinates and the covering, line 3195) or about the unnumbered opening paragraphs on the early root maps. The base text, "Layers 2–5, 5P, §§3A.1–3A.5 … and 7", covered the whole layer. A reader of the paragraph cannot tell what §7C.5 stands on, although its *Needs:* line (line 3202) lists the same inputs as §§7C.2–7C.4. Writing "§§7C.2–7C.5 and the opening root-map construction use …" would make it complete. In the same way, the Layer 9 paragraph (line 5425) does not say that §9B.4's field comparison uses §9B.9 (line 4843). One clause would cover it.

## C03 — §7.2, now a section of its own, states no hypothesis on `G`

The section opens with the root datum "of `(G, T)`" (line 3087) and never says that `G` is connected reductive. On `main` the same words sat in a bullet list next to items that did state it. As a numbered section that other roadmaps will cite on its own, it now reads as a claim about any `(G, T)`, and for a non-reductive group it is false. For the Borel subgroup `B` of `SL₂` with its diagonal torus, the nonzero weights on `Lie(B)` are `{α}` alone. That set is not stable under `α ↦ −α`, so it is not a root datum. The cited Milne Theorem 21.11 (p. 428) assumes a split reductive group. Opening the section with "For a connected reductive group `G` over a field `k` and a maximal torus `T` of `G`" would fix it.

## C04 — Open pull request #3027 also creates a ReductiveGroups §7.1, with a different subject, and no order between the two is stated

At its head, #3027 adds "### 7.1 Centralizers of semisimple elements" to the end of Layer 7 of this README, with items (a)–(e). Four roadmaps at that head cite it as "ReductiveGroups §7.1" for centralizers: DeligneLusztigTheory (README lines 73, 150, 154), EndoscopicTransferAndUnitaryTraceComparison (lines 142, 5492), FiniteReductiveGroups (lines 260, 263, 280, 285) and OrbitMeasuresOnAdelicGroups (lines 564, 598). A three-way merge of the two READMEs conflicts in Layer 7, where both heads add a `### 7.1`, and in Layer 9E's *Needs:* (line 5724). Whichever pull request merges second either takes over the other's §7.1 or renumbers its own section and every citation of it. The description should say which pull request is rebased on the other. Two orders work. In one, #3027's centralizer section becomes §7.3, and its own route already cites "the Borel subgroups … root datum … above", which would then be §§7.1–7.2. In the other, this pull request's Borel and root-datum sections take ids that #3027 leaves free.

## C05 — The description's ReductiveGroups paragraph misstates one dependency and leaves out two changes

The paragraph says the §9B.9 items "stand on §§9B.1–9B.2". The head says "§9B.9 follows §§9B.1–9B.3" (line 5425), and its diagram-automorphism item applies §9B.3. The paragraph also says the Bruhat item "uses §7C.5", but the head cites Layer 7C as a whole. Two changes are not mentioned:

- §9B's split-reductivity target ("for a Chevalley system and a full admissible lattice whose weights generate `X`, … split reductive … with root datum `Ψ`") now stands in §9B.1, and §9B's opening *Needs:* no longer lists §9B.1.
- §§7.1–7.2 now come after the parabolic and Bruhat items.

Text that would be right: "§§7.1–7.2 number Layer 7's Borel and root-datum items and place them after the Bruhat item; Layer 7C uses them, and the Bruhat item uses Layer 7C's cell coordinates. §9B.9 numbers the elementary subgroups, diagram automorphisms, special isogenies and explicit carriers, which stand on §§9B.1–9B.3. §9B's split-reductivity target is now stated in §9B.1, whose charts prove it, and §9B's opening *Needs:* drops §9B.1."

## N01 — §§7.1–7.2 are printed after the items that use them

Layer 7's opening (line 2943) says §§7.1–7.2 "come first", but they appear after the parabolic and Bruhat items, which cite them. Moving the two sections to the top of the layer would make the printed order match the build order. Alternatively, "are first in the build order" would say what is meant.

## Questions for the author

- Two bullets at the head of §9B use the pinning of the constructed group: *Base change* ("the compatibility of the pinning with it", line 4550) and *Root subgroup maps* ("the equations pinning them against the pinning", line 4553). §9B.1 is where the charts "extract the root datum and the generator pinning", and §9B's opening *Needs:* (line 4577) no longer lists §9B.1. Is "the pinning" in these two bullets the construction's Chevalley-basis data, so that §9B.1 is not needed? Or is it the §8.2 pinning, which exists only once §9B.1 has shown the group split reductive, so that these bullets need §9B.1? I could not settle which is meant: the bullets carry no *Needs:* line of their own.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §7.1 text kept in the move (line 3043 ff.) | word diff of the base bullet against the head section | only changes: heading; "bullet … below" → "item … of this layer"; "of §§3A.1–3A.5" added; *Needs:* clauses reordered | no statement lost | C01 for the added citation |
| §7.2 text kept in the move (line 3085 ff.) | word diff | only changes: heading; "§7.1's Borel subgroups and maximal tori" added to *Needs:* | no statement lost | none |
| §7.1 Borel definition (Milne Def. 17.6, p. 353) | `SL₂` over `k̄`; constant `ℤ/2`; `μ_p` in char `p`; `ℝ` | upper triangular `B`, dim 2, maximal; trivial Borel; trivial Borel; `IsAlgClosed ℝ` false, so predicate fails | matches the Checks | none |
| §7.1 Borel conjugacy (pinned; Milne Thm 17.9(b), p. 354) | `SL₂`, `w=[[0,1],[−1,0]]` | `w[[a,b],[0,d]]w⁻¹ = [[d,0],[−b,a]]`; `wt` also works, so the point is not unique | holds | none |
| §7.1 `G/B` complete (Thm 17.9(a)) | `SL₂`; `𝔾_m`; constant `ℤ/2` | `ℙ¹`; a point; two points (finite) | all complete | none |
| §7.1 two Borels share a maximal torus | `GL₂` upper/lower; `B` with itself | intersection is the diagonal torus, dim 2 = rank; `B ⊇ T` | holds | none |
| §7.1 maximal tori conjugate (`exists_conjugate_eq_of_isMaximalTorus`) | `GL₂×μ_p`; constant `S₃`; `SL₂/ℝ` (negative); `V₄ ⊂ PGL₂` | tori `T×1`, conjugate by `GL₂(k̄)`; only the trivial torus; split vs `SO₂`, points `ℝˣ` vs `S¹`, not conjugate; `V₄` dim 0, not a torus | holds; `IsAlgClosed` needed | none |
| Pinned torus conjugacy is weaker (`Torus/Conjugation.lean`) | read the signature at the pin | extra hypotheses: every torus conjugates into a fixed `D` | target not yet in Tau Ceti | none |
| §7.2 reduced root datum (Milne Thm 21.11, Cor. 21.12) | `SL₂`; `PGL₂`; Borel of `SL₂` (negative) | `α=2e`, `α∨=id`, `⟨α,α∨⟩=2`; `α` generates `X*`, `α∨` twice a generator; weights `{α}` not closed under negation | holds only for reductive `G` | C03 |
| §7.2 Borels ⊇ `T` ↔ positive systems (Thm 21.32) | `SL₂`; `GL₃`; `𝔾_m` | 2 ↔ `{α},{−α}`; 6 = `|W(A₂)|`; 1 ↔ empty system | bijection holds | none |
| §7.2 `N/T` generated by the `s_α` (Thm 21.37) | `SL₂`; constant `ℤ/3` | `|N(k)/T(k)|=2`, generated by `s_α`; `ℤ/3` not generated by involutions | holds for connected `G` | covered by C03 |
| Section-level order of Layer 7 and 7C | *Needs:* graph | §7.1 → Layers 3–5, 3A; §7.2 → §7.1, 2, 4; 7C → §§7.1–7.2; Bruhat → §§7.1–7.2, 7C | acyclic; depcheck 0 problems | none |
| §9B.1 headline (moved from §9B's opening) | `X=ℤ`; simply connected `A₁`; sc datum with adjoint lattice (negative) | `ℤ[t,t⁻¹]=𝔾_m`, datum `(ℤ,∅,ℤ,∅)`; `SL₂`, dim `3 = 1+2`; weights `0,±2ϖ` give index 2, so `PGL₂ ≠ Ψ` | weight-generation hypothesis needed and present | none |
| §9B.9 `E_G`, `GE_G` | `𝔾_m/ℚ`; `SL₂(ℤ/4)`; `SL₂(ℚ)→PGL₂(ℚ)` | `E=1`, `GE=ℚˣ`; `x_α(1)x_(−α)(−1)x_α(1)=[[0,1],[3,0]] ∈ D(c)∖D(a)`; `diag(2,1)` det class `2 ∉ ℚˣ²` | Checks true | none |
| §9B.9 special isogeny laws | `B₂`; `G₂` with `a=α`, `b=2α+β` | `τ*α=β`, `τ*β=2α`, `(τ*)²=2`; string `β, α+β, b, 3α+β`, so `N=±3` | Checks true | none |
| Seeded 1.1 (Jantzen 1985) | §2.10(1)–(2); §2.8 | fixed points `M^G` and the kernel of `Δ_M − id⊗1` on printed p. 41; comodule map begins p. 36 | locators match | none |
| Seeded 8.1, 8.2 (Conrad, RGS) | Def. 5.1.1; Def. 6.1.1, Rem. 6.1.2 | split: torus `D_S(M)`, constant roots and coroots, free root spaces, p. 136; pinning = `Φ⁺` and root-line generators, Borel only for connected `S`, pp. 186–187 | match | none |

Downstream use: §9B.1's headline (the toral closure is split reductive with root datum `Ψ`), 5 clauses: Chevalley system → §9A.1c; full admissible lattice with weights generating `X` → §9A.5; the constructed group scheme → §9B.0 and the pinned `TauCeti.UniversalEnvelopingAlgebra.kostantToralGroupScheme`; split reductive → §8.1 with `TauCeti.SplitMaximalTorus`; root datum `Ψ` → §8.1's root datum and the §9B.1 chart extraction. The module docstring names Layer 9's pinned model with its extracted root datum as not statable at the pins.

- Source locators checked against the text: 11 in §§7.1–7.2 (Milne 2017: Def. 17.6 p. 353; Thms 17.9, 17.10 p. 354; Cor. 1.39 p. 18; Thm 16.33(d) pp. 335–336; Thm 21.11 p. 428; Cor. 21.12 and 21.17–21.18 pp. 430–431; Thm 21.32 pp. 434–435; Thm 21.37 p. 435; Conrad–Feng §§12.1–12.3), plus 5 seeded locators in 1.1, 8.1, 8.2.
- Library declarations opened at the pin: 15, among them `TauCeti.HopfIdeal.IsBorel`, `IsBorelOverAlgClosed` (`Borel/Basic.lean`), `IsBorelOverAlgClosed.exists_conjugate_eq` (`Borel/Conjugacy/Existence.lean`), `exists_conjugate_eq_of_isMaximalTorus` (`Torus/Conjugation.lean`), `IsMaximalTorus.exists_isBorelOverAlgClosed_le`, `exists_le_conjugate_of_isBorelCandidate`, the Lie–Kolchin theorem, the two proper-orbit theorems, `kostantToralGroupScheme`, `isTorsionFree_kostantToralCoordinateHopfAlgebra`, and the `G₂`/`F₄` `specialIsogenyHom_comp_self`.
- Cross-roadmap citations resolved: the §9B.9 and §9B.1 citations the pull request adds in ChevalleyGroups, CFSGStatement and GroupSchemesOverABase; FlagVarieties' declared gap on complete `G/B` (now §7.1); ElementarySubgroupsOfChevalleyGroups' citations of §9B for `E_G` and `GE_G`. No roadmap links to the old anchor of the renamed §9B.9 heading.
- Record check: the base README's 25 layers are all present with the same titles. No item or Check was removed. The Borel, root-datum and §9B split-reductivity statements keep their full text.
- Headline theorems: the 13 `sorry`'d theorems of `Suggested.lean` are unchanged. The only Lean change is one module-docstring citation, Layer 9B → §9B.9, which is correct.
- Automatic checks: all passed on this head. Rerun by hand, every check was zero except the check for changes outside the roadmap folder (below). Dependency check: `depcheck: 51 roadmaps, 265 edges, 0 problem(s)`.
- Elaboration: `lake env lean TauCetiRoadmap/ReductiveGroups/Suggested.lean` exits 0 with 13 `sorry` warnings and nothing else. A copy of the file with `#check @` for all 24 declarations also elaborates and shows no lost binder; I changed nothing. The statements the change touches match their README text (`exists_conjugate_eq_of_isMaximalTorus`: `[IsAlgClosed k]`, two `IsMaximalTorus` hypotheses, a rational conjugating point).
- No changes outside the folders this pull request owns.

Overlap check: read GroupSchemesOverABase, ClassicalGroupsPartII, FlagVarieties, ChevalleyGroups, CohomologyOfGroupSchemesAndCurrentAlgebras and ElementarySubgroupsOfChevalleyGroups. Shared objects and their owners: complete `G/B` and conjugacy of maximal tori, owned by ReductiveGroups §7.1 (FlagVarieties consumes it through its declared gap, GroupSchemesOverABase cites Layer 7); `E_G(A)` and `GE_G(A)`, owned by ReductiveGroups §9B.9 (ChevalleyGroups C6 and ElementarySubgroupsOfChevalleyGroups consume them); the integral open cell, owned by ReductiveGroups §9B.1 (ChevalleyGroups consumes it). No object has two owners. The id clash with #3027 is C04.

Source independence: changed passages only; 16 passages compared with 4 sources (milne, conrad-feng, conrad-rgs, jantzen-1985). The only shared runs are forced statement phrases of at most four words ("any two maximal tori", "is generated by"), and the new bookkeeping prose follows no source. Largest share: milne, at least 62 of about 190 paged locators. Contents not compared: the diff adds, removes and reorders no layer.

Research link: Layers 7–9 (Borel–Chevalley structure theory, split groups and pinnings, Chevalley–Demazure groups over `ℤ`, after Milne 2017 and Conrad's *Reductive Group Schemes*) are prerequisites of p-adic representation theory, the Langlands programme and the finite groups of Lie type. This rests on the README's motivation and Downstream consumers.

## Not verifiable

- none

Automatic checks set aside as false positives: the check for changes outside the roadmap folder, rerun by hand without this pull request's list of its own folders, flagged the 40 other roadmap folders the pull request changes. Those folders belong to this pull request, and nothing changes outside them.

## Source issues

- none

## For the human reviewers

- none

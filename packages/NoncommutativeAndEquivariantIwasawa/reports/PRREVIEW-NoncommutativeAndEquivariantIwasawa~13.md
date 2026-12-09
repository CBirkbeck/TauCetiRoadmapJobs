# Review of NoncommutativeAndEquivariantIwasawa (pull request #4880 at e0cd262)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 75 changed lines since `a7c9b7b`. The change widens §F.6 from finite `K/ℚ_p` to complete discretely valued fields with perfect residue field, splits its differential branch into §§F.6.1–F.6.4, hands the dual exponential and the annihilator theorem to PadicHodgeRegulators, and adds five suppliers; every changed statement was recomputed on the general base (residue field `𝔽̄_p` against `𝔽_p`), every new citation was read in the cited roadmap at this head, and Berger's base field and reduction step were read in the source. Accepted: no finding; seven small corrections and one format note, none blocking. Two points of design (two-way supply with three roadmaps, and the move of ownership of the dual exponential) are left for the human reviewers.

## Previous findings

- The previous review (of another pull request, at `dbc05b1`) was an acceptance with no finding, no small correction and no format note; there is nothing to account for.

## C01 — The reworded Check on imperfect residue fields attributes the fixed-field hypotheses to the wrong theorem

In the Checks of §F.6.1 (line 3971) the new sentence reads "The finite-coefficient fixed-basis argument has its stated fixed-field hypotheses". The body of §F.6.1 states the opposite split: Frobenius-fixed bases and finite-level descent are proved "for every compatible valuation-preserving coefficient Frobenius" with no fixed-field condition, and the hypotheses on `C₀=C^{σ_C=1}` (residue field `𝔽_q`, same value group) belong to the representation equivalence over `C₀`. The last Check of §F.6.2 says the same ("stage 1's fixed-basis input does not require the extra fixed-field hypotheses"), with the witness `C=ℚ_p(π)`, `σ_C(π)=−π`. A reader of the new sentence would add those hypotheses to the fixed-basis theorem and lose that example.

Smallest change: "The Frobenius-fixed-basis theorem here is for finite coefficient fields; the fixed-field hypotheses belong to the representation equivalence over `C₀`."

## C02 — `H¹_f` is now named and defined here by the same kernel that SelmerIwasawaCohomology §4.9 defines, with no sentence relating the two

The finite-complex paragraph of §F.6 (line 3941) now says "name the subspace `blochKatoF K V` as the kernel of `H¹(K,V)→H¹(K,B_cris⊗V)`" for every p-adic field `K`. SelmerIwasawaCohomology §4.9 on main opens "For finite `K/ℚ_p` define `H¹_f(K,V)=ker[H¹(K,V)→H¹(K,V⊗B_cris)]`", and PadicHodgeRegulators at this head says both that §F.6 here supplies the kernels `H¹_e`, `H¹_f` (its §1.1) and that SelmerIwasawaCohomology §4.9 "owns the finite Bloch–Kato condition on representations". On finite `K` these are one subspace with two definitions on two cochain carriers, and §F.6's list of receivers (PhiGammaModulesAndIwasawaCohomology §5.7, FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.P3) does not mention the third.

Smallest change: one clause in that paragraph saying how the two differ, for example that §F.6 defines the kernel on rational representations over the general base and that SelmerIwasawaCohomology §4.9 is its receiver on finite `K`, adding the lattice and discrete-quotient conditions.

## C03 — Four untouched sentences still describe §F.6.3 as using only earlier inputs, and still speak of "stages" and of one Needs clause

§F.6.3 now needs PadicDifferentialEquationsAndRigidCohomology §RD.2.33 for the perfect-residue logarithmic monodromy theorem, and the table directly below lists RD.2.31–RD.2.33 as a consumer of these sections. Left unchanged around it: "Stages 1–3 use only the earlier inputs in the Needs clause" (line 4000; there are now four Needs lines, and one of them names a listed consumer); "the listed later presentations consume them" (line 3992); "The shared constructions precede their receiving presentations" in Ownership comparisons (line 4407); and "stage 1", "stages 1–3" throughout §§F.6.2–F.6.3, whose numbered labels the change replaced by the headings F.6.1–F.6.3.

Smallest change: say in those sentences that §§F.6.1–F.6.2 precede the receivers, that §F.6.3 takes the perfect-residue monodromy theorem back from §RD.2.33 (which itself needs only §F.6.2), and replace "stage n" by "§F.6.n".

## C04 — The supplier contracts and the Dependencies of Layer 7 do not name the suppliers this change adds

The new Needs lines cite FieldOfNorms §§0.7, 1.5, 2.2–2.3, 5.1–5.2, PadicDifferentialEquationsAndRigidCohomology §RD.2.33, PadicHodgeRegulators §1.6 (from §7.15), ArithmeticGaloisDuality §R02.1.2, PerfectoidTowers §P9.0 and PadicPeriodRings §§0.6, 2.5, 2.8. `## Exact supplier contracts` has no entry for the first five, its PadicPeriodRings heading still lists `§§3.1–3.3, 5.1, 5.5–5.6, 6.1–6.3, 7.1–7.4` only, and its sentence "Section F.6 constructs the finite-field continuous-cohomology comparison" (line 4507) is now narrower than §F.6. The `### Dependencies` of Layer 7 (line 4324) gained §F.6.4 but not PadicHodgeRegulators §1.6, which §7.15 needs.

Smallest change: one contract line per new supplier saying what is assumed of it (for §RD.2.33: a horizontal basis over the logarithmic extension after a finite separable residue cover, for perfect `k`), the three PadicPeriodRings sections added to that heading, and PadicHodgeRegulators §1.6 added to the Dependencies line.

## C05 — Cherbonnier–Colmez is cited for overconvergence without a theorem number and without an entry in the References

§F.6.1 (line 3959) adds "Cherbonnier–Colmez, *Représentations p-adiques surconvergentes*, Introduction and the overconvergence theorem". "The overconvergence theorem" is not a locator a reader can open, and `## References` has no entry for the paper. The statement itself is supported on the general base: Berger, *Représentations p-adiques et équations différentielles*, §0.1 fixes `k` perfect and Théorème 1.3 states that every representation of `G_K` is overconvergent, attributing it to this paper.

Smallest change: give the theorem or corollary number of the published paper (Invent. Math. 133 (1998)) and add the bibliographic entry; Berger's Théorème 1.3 can be cited beside it.

## C06 — Untouched text: the Check on cancelling determinant copies (README, §F.6, line 3948) is only right for `K=ℚ_p`

"Cancelling the two determinant copies of `D_cris` is independent of whether `1−φ` is invertible. For the trivial representation it is zero". For `V=ℚ_p` the map `1−φ` on `D_cris(V)=K₀` is `1−σ`, which is zero only when `K₀=ℚ_p`: on `K₀=ℚ_{p²}` it has kernel `ℚ_p` and rank one over `ℚ_p`, and on `K₀=W(𝔽̄_p)[1/p]` it is surjective with kernel `ℚ_p`, while `K₀` has no `ℚ_p`-determinant at all. The neighbouring Checks say "For `K=ℚ_p`"; this one does not, and the change makes the complex range over infinite residue fields. Adding "For `K=ℚ_p`" (the only case §7.15 uses) makes it true. This text was not written by the pull request; it is a remark for a separate change.

## C07 — The description does not state what the pull request does to this roadmap's suppliers and items

The description says the ordinary exponential stays in §F.6 and that PadicHodgeRegulators §1.4 defines the dual exponential. It leaves out, for this folder: (a) §F.6 no longer constructs a dual exponential "through the connecting maps and local trace" and no longer states the adjunction or the exact-annihilator theorem, which it now cites from PadicHodgeRegulators §§1.4 and 1.6; (b) suppliers added: FieldOfNorms, PadicDifferentialEquationsAndRigidCohomology §RD.2.33, PadicHodgeRegulators §1.6, ArithmeticGaloisDuality §R02.1.2, PerfectoidTowers §P9.0; supplier dropped: PerfectoidSpaces (§§P1.10, P1.16–P1.18, P3.8); (c) the three numbered stages and the period-realization paragraph of §F.6 become the subsections F.6.1–F.6.4.

Text that would be right, added to the second paragraph: "§F.6 no longer constructs a dual exponential or states the adjunction and annihilator theorems; it cites PadicHodgeRegulators §§1.4 and 1.6 for them. Its differential branch becomes §§F.6.1–F.6.4; it now takes the cyclotomic field of norms from FieldOfNorms instead of PerfectoidSpaces §P3.8 and the perfect-residue monodromy theorem from PadicDifferentialEquationsAndRigidCohomology §RD.2.33."

## N01 — `blochKatoF K V` is in code font but is declared nowhere

In the finite-complex paragraph of §F.6 (line 3941) the new name stands in backticks, which in this README marks a declaration of `Suggested.lean`; the file has none of that name, and the neighbouring proposed names (blochKatoHe, blochKatoExp) are written in prose. Write it without backticks.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| Pullback sequence `0→ℚ_p→B_e⊕B_dR^+→B_dR→0`, last map `x−y`, "by pulling back along `B_dR→B_dR/B_dR^+`" | Fibre product of `B_e` and `B_dR` over `B_dR/B_dR^+`; kernel; the map `y−x` | Fibre product `{(x,z):x≡z}`≅`B_e⊕B_dR^+` by `(x,x−z)`; kernel `B_e∩B_dR^+=ℚ_p` diagonal; surjective since `B_e+B_dR^+=B_dR`. | Holds on any base: the rings depend on `C_K` only. |
| Companion `0→ℚ_p→B_cris⊕B_dR^+→B_cris⊕B_dR→0`, "surjectivity of `1−φ` and correct the second component" | Target `(a,b)`; kernel; class at `(0,z)` | Take `(1−φ)x₀=a`; solve `e−y=b−x₀` with `e∈B_e`, `y∈B_dR^+` by the pullback. Kernel: `x∈B_e`, `y=x∈B_dR^+`, so `ℚ_p`. At `(0,z)` the lift is the pullback lift. | Holds; same exponential class as the Check says. |
| `ι_V` an isomorphism for de Rham `V` over a p-adic field | `V=ℚ_p(r)`, `k=𝔽̄_p`; invariants of `B_dR/t^kB_dR^+` | `(B_dR/t^kB_dR^+)^{G_K}=K` if `k>0`, `0` if `k≤0` (Tate: `H⁰(K,C(i))=0`, `i≠0`, perfect `k`); matches `D_dR/Fil⁰`. | Holds on the general base; needs PadicPeriodRings §2.8, which the new Needs line lists. |
| Check `V=ℚ_p`: `H¹_e=0`, `H¹_f≠0` "for finite `K/ℚ_p`" | `K=ℚ_p`; `K=W(𝔽̄_p)[1/p]` | `Q_V=(B_dR/B_dR^+)^{G_K}=0`, so `H¹_e=0` on both. `H¹_f=Hom(G_k,ℚ_p)`: dimension 1 for `k=𝔽_p`, `0` for `k=𝔽̄_p`. | The added restriction is needed and correct. |
| `H¹` of the finite complex `=ker(H¹(K,V)→H¹(K,B_cris⊗V))` for de Rham `V` | Long exact sequence of the companion; `V=ℚ_p`, `ℚ_p(1)` at `K=ℚ_p` | Cokernel `=ker(H¹(V)→H¹(B_cris⊗V)⊕H¹(B_dR^+⊗V))`; second map redundant as `H¹(B_dR^+⊗V)→H¹(B_dR⊗V)` is injective (from `ι_V`). Dimensions 1 and 1. | Holds; `H⁰_f=D_cris^{φ=1}∩Fil⁰=H⁰`. |
| Determinant-cancellation Check, "for the trivial representation it is zero" | `K₀=ℚ_p`, `ℚ_{p²}`, `W(𝔽̄_p)[1/p]` | `1−σ`: zero; kernel `ℚ_p`, rank 1; surjective with kernel `ℚ_p`, no `ℚ_p`-determinant. | True at `K=ℚ_p` only: C06. |
| New Check: norm field of `K=W(𝔽̄_p)[1/p]` has residue field `𝔽̄_p` | FieldOfNorms §0.7 at this head | §0.7: residue field of the norm field is that of the tower, a finite extension of `k`; here `k=𝔽̄_p`. | Holds. |
| `deRham_iff_potentiallySemistable` over every p-adic field, via §RD.2.33 and reduction to `k` algebraically closed | Berger §0.1, proof of Théorème 5.19; RD.2.33's statement | Berger: `k` perfect throughout (berger-ede line 57); reduces to `k` algebraically closed by restriction to inertia (line 2320); Lie algebra of `Γ_L` trivial, then an open subgroup (lines 2331–2334). RD.2.33: "any `k`", finite separable cover for perfect `k`. | Supported at the stated generality. |
| Section-level order of the new supplier edges | F.6.3→RD.2.33; 7.15→PadicHodgeRegulators §1.6; F.6→ArithmeticGaloisDuality §R02.1.2 | RD.2.33 needs §F.6.2 only; §1.6 needs §F.6 only; §R02.1.2 needs §F.3 only. Chains `F.6.2→RD.2.33→F.6.3`, `F.6→1.6→7.15`, `F.3→R02.1.2→F.6`. | No cycle between sections; the roadmaps supply each other (for the human reviewers). |
| Fixed-field hypotheses in the F.6.1 Check | Body of §F.6.1; last Check of §F.6.2 (`σ_C(π)=−π`, `q=p²`) | Body: fixed bases for every compatible Frobenius; hypotheses on `C₀` for the representation equivalence. Check of F.6.2: fixed-basis input needs none. | New sentence disagrees: C01. |
| `D_pst` on the general base, `N_p^d=0`; Weil–Deligne functor on finite residue only | `k=𝔽̄_p`; `d=1,2` (Tate curve) | `D_st,E` has rank `≤d` over `E₀⊗L`, `N_p` linear nilpotent, so `N_p^d=0`; Tate curve `N_p≠0`, `N_p²=0`. `r(w)=w_D∘φ^{−f_K deg w}` needs `q_K` finite. | Holds; the finite-residue restriction is placed where it is needed. |
| §7.15 after the change | Its base field; its new Needs | `K=ℚ_p` throughout; annihilators from PadicHodgeRegulators §1.6 ("Here `K/ℚ_p` is finite"), which states `H¹_f(V^*(1))=H¹_f(V)^⊥`. | Domain matches; no use of a dual exponential anywhere else in the README. |

- Record against the merge base: no layer removed, retitled or added; four `####` headings added. One clause of §F.6 on main (dual exponential through connecting maps and local trace, adjunction, exact annihilators) is replaced by a citation of PadicHodgeRegulators §§1.4 and 1.6, which state these on main at the merge base (§1.4 "Kato's dual exponential", §1.6 "Local duality of the Bloch–Kato conditions"); treated as citing an owner, not as a removed item, and reported to the human reviewers.
- Cross-roadmap citations resolved at this head: 17 sections (FieldOfNorms 0.7, 1.5, 2.2, 2.3, 5.1, 5.2; PadicPeriodRings 0.6, 2.5, 2.8, 7.3 and its definition of a p-adic field; PadicDifferentialEquationsAndRigidCohomology RD.2.33; PadicHodgeRegulators 1.4, 1.6; ArithmeticGaloisDuality R02.1.2; PerfectoidTowers P9.0; PadicHodgeTheory 5.1; SelmerIwasawaCohomology 4.9). All exist and state what is cited.
- Source locators checked against the text: 3, in Berger (arXiv math/0102179v3): §0.1 (`k` perfect), Théorème 1.3 (overconvergence), proof of Théorème 5.19 (reduction and Lie-algebra step). The 15 targets of the seeded sample lie in untouched, unaffected text and were not re-read.
- Library declarations opened: none; `Suggested.lean` is unchanged and names nothing of §F.6. Headline theorems: unchanged; no statement of §F.6 is statable at the pins (no period rings there).
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line (every supplier named is on main).
- Elaboration of `Suggested.lean`: seven `sorry` warnings, nothing else.
- Pull request text: title and description read against this folder's change; the sentences on §F.6 and PadicHodgeRegulators §1.4 agree with the head; what they omit is C07. No file outside the roadmap folders is changed.

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory, EulerSystemsAndKolyvaginSystems. Shared: the subspace `H¹_f(K,V)` on finite `K`, defined in SelmerIwasawaCohomology §4.9 and now named in §F.6 here on the general base (C02; PadicHodgeRegulators takes the kernel from §F.6 and the lattice and discrete conditions from §4.9). IntegralIwasawaTheory names no period ring; EulerSystemsAndKolyvaginSystems' `H¹_f` is the unramified condition away from `p`. No open pull request drops an id this README cites; the seven conflicting open pull requests conflict in other folders.

Source independence: changed passages only; 5 passages compared with 1 source (Berger, arXiv math/0102179v3: the new sentences of §F.6.3 against the proof of Théorème 5.19, the base-field sentence against §0.1), none shared; the README gives the route in its own words, condensed to three sentences. No layer added, removed or reordered, so the arrangement was not compared. Bloch–Kato, Fontaine, Cherbonnier–Colmez and Kedlaya were not read this round.

Research link: the roadmap builds the algebra of noncommutative main conjectures (Coates–Fukaya–Kato–Sujatha–Venjakob's Ore set and characteristic elements, Kakde's and Ritter–Weiss's theorem, Fukaya–Kato's local ε-conjecture); the changed §F.6 states Bloch–Kato's exponential (1990) and Berger's de Rham-implies-potentially-semistable theorem (2002) over perfect residue fields; rests on the README's summary and Berger's text.

## Not verifiable

- Cherbonnier–Colmez, *Représentations p-adiques surconvergentes*: not read (no number to open, and no legal copy was looked for beyond Berger's restatement, Théorème 1.3).
- Bloch–Kato, Fontaine (Astérisque 223), Kedlaya and Nekovář locators in the changed paragraphs: unchanged by the diff and not re-read; the statements they support were recomputed on the general base instead.
- Berger's page numbers "pp. 45–52 in the author preprint": the copy read is the arXiv version, whose pagination differs; the locators are unchanged by the diff.

## Source issues

- none

## For the human reviewers

- This change makes the roadmap need PadicDifferentialEquationsAndRigidCohomology §RD.2.33, PadicHodgeRegulators §1.6 and ArithmeticGaloisDuality §R02.1.2 (README lines 4002, 4068, 3950); each of those sections needs §F.6.2, §F.6 or §F.3 here. No section cycle; the roadmaps now supply each other.
- §F.6 on main constructed a dual exponential and stated the adjunction and annihilator theorems; the head cites PadicHodgeRegulators §§1.4, 1.6 instead (README line 3941). Both stated them on main; the later roadmap in the merge order becomes the owner.
- The pull request declares AI assistance (OpenAI Codex) in its description.

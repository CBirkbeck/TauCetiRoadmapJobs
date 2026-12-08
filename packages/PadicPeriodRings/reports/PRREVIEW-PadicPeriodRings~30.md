# Review of PadicPeriodRings (pull request #4656 at 2a76a4a)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 47 lines changed since `5ae1938`. The new target in §5.5 repairs the missing injectivity of `K⊗_{K₀}B_st→B_dR`: its statement, proof route, normalisations and Checks were recomputed and are correct, and PadicHodgeTheory §0.5 now imports it. Two findings of the previous review are untouched and still block: the embedding of the divided-power presentation into `A[1/p]` is no longer a target, and section and layer ids of `main` are reused for other subjects. There are nine small corrections (two of them new, on the changed passage) and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P1) — The embedding of the divided-power presentation into `A[1/p]` is no longer a target

(R02 of the previous review; §4.1 is unchanged.) The README on `main` asks, in its §3: "Prove that the presentation embeds into `A[1/p]` by the regular-sequence argument, with image `D`, that `D` has no `p`-torsion", after constructing the principal PD structure and imposing `x=ξ`. At the head, §4.1 (lines 462–466) defines `D(I)` directly as a subalgebra of `A[1/p]` and §4.2 keeps the universal property, but neither sentence is there. This is the step that gives existence in the universal property: uniqueness of a divided-power map out of `D(I)` is clear from the generators `ξⁿ/n!`, while existence needs the quotient of the divided-power algebra by `x=ξ` to map isomorphically onto `D(I)`. Restore the two sentences in §4.1, next to "Consume the augmentation API of DerivedModuleAlgebra §0.DP.3".

## R02 (P1) — Section and layer ids of `main` are reused for other subjects

(R03 of the previous review; the headings are unchanged.) On `main`, §1.3 is the normalized traces, §1.4 Tate cohomology, §1.5 the de Rham rings, §1.6 the logarithm, inertia and tower definitions, §2 Tate–Sen over a general `p`-adic field, §3 the divided-power envelope, §4 the general-base period rings with §4.1 carriers, §4.2 functors, §4.3 fixed fields. At the head, §1.3 is reciprocity, §1.4 trace ideals, §1.5 algebraic descent, §1.6 normalized traces, Layer 2 presentation comparisons, Layer 3 the de Rham rings, Layer 4 the envelope, and §§4.1–4.3 are parts of the envelope. A citation by id written against `main` now resolves, silently, to a different statement. The roadmaps in this pull request were updated, but others cannot be found by a missing id: the open LocalAnabelianGeometry roadmap cites "PadicPeriodRings §1.4" for `tateSen_H0` and the class of `log χ`, which is §1.9 at this head, and the open RationalAnalyticPrismatization roadmap cites §§1.3 and 1.4.

The finer division can be kept without moving any id: leave each subject of `main` under its id and number the new divisions below it or after it. For instance §1.3 keeps the trace material with the head's §§1.3–1.6 as its numbered parts, §1.4 keeps the head's §§1.7–1.9, §§1.5 and 1.6 keep the de Rham rings and the definitions, Layer 3 keeps the envelope with the head's §§4.1–4.3 as §§3.1–3.3, §§4.1, 4.2, 4.3 keep carriers, functors and fixed fields with the head's Layers 5, 6, 7 as their parts, and the layers that are new get ids `main` does not use. The new tensor-embedding target then moves with the semistable ring it sits beside; PadicHodgeTheory and BreuilKisinModules cite it by whatever id that section carries.

## C01 — The Fontaine–Ouyang locators of the new §5.5 target are not in the edition the README links

The source line of the semistable tensor embedding (§5.5, line 613) cites "Fontaine–Ouyang, Proposition 6.11, Lemma 6.12 and Theorem 6.14(2), pp.119–121". In the text the References link (whose printed pagination the README says it uses, and in which §1.2's "Proposition 4.3, p. 89" is correct), Proposition 6.11 is the surjectivity of `θ` (p. 140), Proposition 6.12 the generator of its kernel and 6.14 a lemma on `B_dR⁺`. The results meant are Proposition 7.14 and Lemma 7.15, pp. 161–162 (transcendence of `u` over `Frac(B_cris)` and `u∉Frac(B_cris)`), and Theorem 8.4(1), pp. 193–194 (injectivity of `K⊗_{K₀}B_st→B_dR`; part (2) is the fixed field `K₀`). The other two locators are right: Brinon–Conrad, Theorem 9.2.10, p. 143, and Fontaine, §§4.3.2–4.3.3 (pp. 87–89; the statement itself is Théorème 4.2.4, p. 86, which would be worth naming). The same three Fontaine–Ouyang numbers stand in PadicHodgeTheory §0.5.

## C02 — "Injective associated-graded maps" for the pulled-back filtration holds by definition

§5.5 (line 606) asks, "with the subspace filtration pulled back from `B_dR`", to prove "the filtered embeddings and their injective associated-graded maps". When `Fil^i` on `K⊗_{K₀}B_st` is the preimage of `Fil^i B_dR` under an injection, `gr^i→gr^i B_dR` is injective for every such map, so this asks an implementer for nothing. Either mark it as a remark, or state what is to be proved about the graded pieces (for instance their image in `C_K(i)`).

## C03 — Declarations and files called "existing" are not in the pinned Tau Ceti

(C01 of the previous review, unchanged.) Sections 4.1, 4.3, 5.1 and 5.2 ask to "retain the existing" `TauCeti.periodPDEnvelope` with `xiIdeal` and `pdIdeal`, `TauCeti.periodPDEnvelopeCompletion`, `TauCeti.Perfectoid.AMaxPre`, `AMax`, `BMaxPlus`, `toAMaxPre` and the Frobenius maps to `ACris` and `BCrisPlus`. At the pinned Tau Ceti commit, `AMaxPre`, `toAMaxPre`, `ACris`, `BCris` and `BCrisPlus` occur in no file, and the links go to the library's moving `main` branch. Cite them at a commit where they exist, or describe them as constructions the canonical carriers must be compared with, without "existing".

## C04 — §1.2 is stated for every `K`, but its supplier is still the local-field one

(C02 of the previous review, unchanged.) §1.2 proves Ax–Sen–Tate for every `K` of the Conventions, while its *Needs:* (line 144) gives "LocalFieldsRamification Layer 3 (valuation estimates)", which the supplier table describes as on nonarchimedean local fields with finite residue field. Say that the Ax–Sen estimate is proved here at the stated generality (Fontaine–Ouyang, Proposition 4.3, p. 89, assumes no finite residue field), and keep the local-field supplier for the specialization only.

## C05 — The Check "the same carriers as §1" compares Layer 3 with a layer that has no de Rham rings

(C03 of the previous review, unchanged.) The first Check of §3.2 (line 441), repeated in §5.6 (line 645), says that `K=ℚ_p` gives "the same Mathlib PadicComplex, BDeRhamPlus and BDeRham as §1". At the head Layer 1 has no de Rham rings. State what is compared: the carriers obtained through the identification of §2.1 are Mathlib's.

## C06 — §§2.2 and 2.3 ask for "compatibility" without saying what is to be proved

(C04 of the previous review, unchanged.) §2.2 (line 294) asks to prove compatibility of the trace-ideal formula with valued isomorphisms and completed maximal unramified base change, and §2.3 (line 300) the same for the upper breaks, but neither gives the statement. For a finite `L/F` with a residue extension, `L⊗_F F̂^un` is a product of fields. The intended statements seem to be: for each factor `L′`, `e(L′/F̂^un)=e(L/F)` and `d(L′/F̂^un)=d(L/F)`; and the breaks `y_m` of a totally ramified `ℤ_p`-extension are unchanged by passing to `F̂^un`. Write these out.

## C07 — The sources given for the implications of §7.3 are described inaccurately

(C05 of the previous review, unchanged.) The source line of §7.3 (line 770) cites Fontaine, Représentations `p`-adiques semi-stables, "§§5.1–5.2" for the implications and Brinon–Conrad "for the finite-base presentation". In Fontaine they are in §5.1.7, p. 157, with the theorem on p. 158; §5.2 is about the dependence on the valuation and the logarithm, which belongs with §5.5. Brinon–Conrad (Proposition 9.1.9, p. 133; Lemmas 9.2.12 and 9.2.13, p. 145) work over an arbitrary perfect residue field, not a finite base.

## C08 — The page for the open image of the cyclotomic character is 8, not 9

(C06 of the previous review, unchanged.) §0.4 (line 76) and §0.6 (line 104) cite Brinon–Conrad "§1.3, p. 9" for the images `pℤ_p` and `4ℤ₂` and the openness of the cyclotomic image. The passage is on printed p. 8; p. 9 begins after it.

## C09 — The description does not say that ids of `main` change subject or that an item of `main` is dropped

(The second half of C07 of the previous review; the first half is repaired, the sentence that the implication proof consumes the tensor theorem being gone.) The description says the roadmap is reorganised "into eight layers with 42 numbered sections" without saying that §§1.3–1.6 and Layers 2–4 of `main` change subject and that the regular-sequence embedding of `main`'s §3 is not carried over. If any of the new numbering stays, add the correspondence between the numbering of `main` and the head, so that authors of open roadmaps can update their citations. The two closing paragraphs on the semistable embedding agree with the head.

## N01 — Code-maintenance instructions in §§4.3, 5.1 and 5.2

(Unchanged.) Sentences such as "Refactor every in-repository period-ring use to these names" and "update all in-repository uses together without compatibility-only aliases" describe how to edit the library as it is today, not what is to be proved. The mathematical content is already stated beside them.

## N02 — Proposed names in code font that `Suggested.lean` does not declare

(Unchanged.) `crystalline_isSemistable`, `semistable_isDeRham`, `crystalline_isDeRham`, `IsCrystalline`, `PadicFieldCompletion`, `TauCeti.Perfectoid.ACris`, `BCrisPlus` and `BCris` are in code font, which elsewhere in this README marks a declared name. They are proposals; write them in prose.

## Previous findings

- R01 — repaired: §5.5 now has "construct and prove injective the `K`-algebra maps `K⊗_{K₀}B_st⁺→B_dR⁺` and `K⊗_{K₀}B_st→B_dR`", with route, sources and *Needs:* §§5.1–5.4; the repair's locator slip is C01.
- R02 — not repaired: §4.1 still defines `D(I)` as a subalgebra of `A[1/p]` with no presentation-embedding target. Raised again as R01.
- R03 — not repaired: headings unchanged (§1.3 "Reciprocity and upper-break spacing", Layer 3 "De Rham period rings", Layer 4 the envelope). Raised again as R02.
- C01–C06 — not repaired: the passages are unchanged; written again as C03–C08.
- C07 — partly repaired: the sentence on the implication proof is gone; the unstated change of ids remains, as C09.
- N01, N02 — not repaired: written again under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.5 series for `ℓ_p` and Check 1 | `n=1,2`; `p=2` | `log(1+ξ/p)`: `n=1` term `ξ/p`, `n=2` term `−ξ²/(2p²)∈Fil²`; converges in `Fil¹B_dR⁺` for every `p` | true, plus sign | none |
| §5.5 `u∉Frac(B_cris)` ⇒ transcendence | `d=1`; `d≥2`; `p=2` | coefficient of `X^(d−1)`: `g(c)+dη(g)t=c`; `c+du∈B_dR^{G_{K₀}}=K₀⊂B_cris`; `d` invertible in characteristic 0 | true over `K₀`; matches Fontaine 4.3.3 | none |
| §5.5 passage from `K₀` to `K` | `e=1`; `e>1`; infinite `k` | `K⊗_{K₀}B_cris` domain by §5.4, integral over `B_cris`, degree ≤ `e`; transcendence persists | true | none |
| §5.5 evaluation is not automatically injective | wrong value `u↦0`; `u↦t` | both give `K`-algebra maps with kernel; `g(t)=χ(g)t≠t+η(g)t` excludes `t` | target is not vacuous | none |
| §5.5 `N_p(u_π)=−1/e_K` | `e=1`, `π=p`; `e>1` | `p^♭=(π^♭)^e·v`, `u_p=e·u_π+log[v]`, `log[v]∈B_cris⁺`; `N_p(u_π)=−1/e`; `N=eN_p` gives `−1` | agrees with first paragraph of §5.5 | none |
| §5.5 change of branch (Check 4) | `c′−c∈K₀`; `c′−c∈K∖K₀` | image of `u` moves by `c′−c∈K⊂Frac(K⊗B_cris)`; image of `K⊗B_st` unchanged, image of `B_st` alone changes in second case | true | none |
| §5.5 associated-graded injectivity | any injection with preimage filtration | `Fil^i=ι⁻¹(Fil^i B_dR)` gives `gr^i↪gr^i B_dR` by definition | true, tests nothing | C02 |
| §7.1 `B_st^{G_K}=K₀` from the new target | ramified `K` | `K⊗_{K₀}Frac(B_st)^{G_K}↪B_dR^{G_K}=K`, so dimension 1 over `K₀` | now has a target to cite | none |
| §5.5 Fontaine–Ouyang locators | linked edition | 6.11 = `θ` surjective, p. 140; statement is 7.14, 7.15 (pp. 161–162), 8.4(1) (pp. 193–194) | wrong numbers | C01 |
| §4.1–4.2 universal property, existence | presentation `A⟨x⟩/(x−ξ)` | uniqueness from generators; existence needs presentation ≅ `D(I)`, on `main` line 381, absent at head | item removed | R01 |
| Ids of `main` against head | §§1.3–1.6, Layers 2–4 | `main` §1.4 Tate cohomology ↔ head §1.4 trace ideals; `main` §3 envelope ↔ head Layer 3 de Rham rings | subjects changed | R02 |

The rows for the statements not listed here stand as in the previous review, of `5ae1938`.

- Change since `5ae1938`: 47 lines in the folder (§5.5, one sentence of §7.1, one clause of the scope paragraph); outside it, 3 passages of the PadicHodgeTheory README, a roadmap of this pull request, which now import §5.5 instead of proving the embedding.
- Source locators checked against the text: 3 (Fontaine, Le corps des périodes, §§4.2.4, 4.3.1–4.3.3; Brinon–Conrad, Theorem 9.2.10, p. 143; Fontaine–Ouyang at the linked edition); 2 correct, 1 wrong (C01). None of the seeded sample falls in the changed passages.
- Cross-roadmap citations resolved at this head: PadicHodgeTheory §0.5 (exists, imports the result at lines 215 and 223 and in its supplier contract), BreuilKisinModules (cites §§5.4–5.5 for the embedding and uses the branch `log_K(π)=0`, as §5.5 says), §7.3 *Needs:* §§5.4–5.5. No second owner of the logarithmic transcendence in any README of this head.
- Dependency check: `depcheck: 47 roadmaps, 202 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else; the file is unchanged since `5ae1938`, so no one-tactic probe and no signature comparison was rerun.
- Pull request text: 42 sections counted at the head (6+9+8+3+3+6+3+4); the two closing paragraphs match the head; C09 remains.

Overlap check: read PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules; the field period rings, invariant functors, comparison predicates, crystalline ⇒ semistable ⇒ de Rham and now the semistable tensor embedding are owned here (§§5–7) and imported there; the abstract regular-ring theorem and relative period sheaves are PadicHodgeTheory's. Nothing has two owners. Eight other open pull requests change this README and conflict with this head; the description states the order (this one first, the others rebased).

Source independence: changed passages only; 3 passages compared with 3 sources (Fontaine §4.3, Brinon–Conrad proof of 9.2.10, Fontaine–Ouyang 7.14–8.4), none shared beyond the formula for the series; largest share Brinon–Conrad, 24 of 58 source mentions; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The layers build Fontaine's period rings and Tate's and Sen's calculation of `H^i(G_K, C_K(η))` (Tate 1967; Fontaine 1994; Colmez 1998), the base of the crystalline, semistable and de Rham classification used throughout `p`-adic Hodge theory (Colmez–Fontaine 2000); README sources and the texts read.

## Not verifiable

- Serre, Local Fields, III §3, Proposition 7 (§1.4) and I §7, IV §4 (§§0.5, 0.6): no legal copy available; cited by locator only.
- Tate 1967, §3.3, and Ax 1970 (§§1.2, 1.9, 2.8): not read; the statements were checked in Brinon–Conrad and Fontaine–Ouyang in an earlier review.
- Whether an older edition of Fontaine–Ouyang carries the numbers 6.11, 6.12, 6.14 for these results: only the edition the README links was read.
- Whether the declarations of C03 exist on a later commit of Tau Ceti: only the pinned commit was opened.

Automatic checks set aside as false positives: the word "catalogue" in the DerivedModuleAlgebra row of the supplier table is a verb describing what that roadmap's supplier contracts list, not a process word about this roadmap.

## Source issues

- **Misprint** in Brinon–Conrad at Theorem 9.2.10, proof, p. 143: the source says the displayed logarithm, and the sentence after it, are of the Teichmüller lift of the uniformizer symbol divided by p; it should be the Teichmüller lift of the chosen compatible system of roots of p, as two lines earlier; affects nothing.

## For the human reviewers

- none

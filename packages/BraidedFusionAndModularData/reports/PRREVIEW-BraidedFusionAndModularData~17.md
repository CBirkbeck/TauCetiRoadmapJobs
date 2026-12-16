# Review of BraidedFusionAndModularData (pull request #6418 at 0ea6730)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 89 lines changed since `44006b4`. The three findings of the previous review are repaired: §4.2 now states the dichotomy of EGNO Lemma 9.15.1 with the `Z(Rep(S₃))` Check, the pseudo-unitarity of weakly integral categories is a target with its locator, and the acceptance file states Vafa's theorem and the dichotomy. One finding remains, introduced by the repair of §3.2: the presentation of `SL₂(ℤ)`, an item of the README on main that two other roadmaps cite, is reduced to a declaration name. Three small corrections and two format notes do not block. Nothing is left for a human beyond the facts listed at the end.

## R01 (P1) — §3.2 no longer states the presentation of `SL₂(ℤ)`; the item of the README on main is reduced to a declaration name

The README on main has, in §3.2, the target "prove here the presentation `SL₂(ℤ)=⟨s,t | (st)³=s², s⁴=1⟩` of [EGNO] (8.63)", called there "a definite target". At this head §3.2 (lines 171–175) says only "Use the native Tau Ceti presentation and lift of SL₂(ℤ)" and names `ModularGroup.slPresentation` and `ModularGroup.slLift`; the group, its generators and its two relations are written nowhere in the README. The roadmap is also the record of what the library contains, and this item is cited from outside: ModularDataClassificationCertificates §3.3 (its *Needs:* line, "BraidedFusionAndModularData §3.2 for the SL₂(ℤ) presentation") and the reference list of ModularRepresentationCertificates ("equation (8.63), as specified by BraidedFusionAndModularData §3.2, for the full modular-group presentation"). A reader sent to §3.2 by either finds no statement, and "Verify the presentation relations on these matrices" refers to relations the text no longer gives.

The pinned library does prove the item (`TauCeti.ModularGroup.slPresentation : PresentedGroup slRelators ≃* SL(2, ℤ)` and `slLift`, which takes `a, b` with `a⁴ = 1` and `a² = b³`, in `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`), so nothing needs proving again; the statement stays and names what realises it. The smallest change, in §3.2: "The presentation `SL₂(ℤ)=⟨s,t | (st)³=s², s⁴=1⟩` ([EGNO] (8.63)), with `s ↦ S`, `st ↦ R`. *In Tau Ceti:* `TauCeti.ModularGroup.slPresentation`, `TauCeti.ModularGroup.slLift`." The proof route through the `PSL₂` quotient and a central extension may go, as it has.

## C01 — The supplier contract for FuchsianOrbifolds describes §3.2 as it was

Under "From FuchsianOrbifolds" (lines 278–282): "Section 3.2 here constructs the `SL₂(ℤ)` presentation and its central-extension comparison." §3.2 at this head constructs neither and no longer lists FuchsianOrbifolds Layer 2 in its *Needs:*; no other section uses it. Say what is now the case (the presentation is the pinned `TauCeti.ModularGroup.slPresentation`, and FuchsianOrbifolds is not a supplier of §3.2), and name the two declarations under "From Mathlib and Tau Ceti", which still says only "group-presentation APIs".

## C02 — §1.1 cites PivotalSpherical §6.9 for a statement that §6.1 makes

"using simple-dimension nonvanishing from PivotalSpherical §6.9" (line 88): §6.9 proves `normGlobalDim ≠ 0` without a pivotal structure and takes the nonvanishing on simples from §6.1 ("nonvanishing of the simple squared norms from 6.1"). What §1.1 uses, `d_j ≠ 0` for a simple in a spherical category, is §6.1 (the double-dual trace of a simple is a unit and equals `leftDim ≫ rightDim` for a pivotal structure), realised at the pin by `TauCeti.leftDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`). Cite §6.1, and list it in the *Needs:* line of §1.1, which names no PivotalSpherical section.

## C03 — The description names another head and does not say that §3.2 lost a supplier

"Revision head: 8990049142e8d2e07abf64bc1409a2634e3f4a84" is not this head (`0ea6730`). For this folder the description says the contracts name "the existing modular-group presentation" but not that §3.2 thereby drops FuchsianOrbifolds Layer 2 as a supplier and the presentation and central-extension comparison as targets of its own. One sentence saying so, and the current head, would make it right.

## N01 — One *Needs:* line in §4.2 still covers results with different needs

§§3.1–3.2 are gone from the line (line 195), but the pivot-free dimension formulas of the first paragraph still wait for §§2.1–2.3 and 4.1, which only the coprime dichotomy uses. Two lines, one per paragraph, would do.

## N02 — Library names without namespace or code font; the Lean statement of §4.1 is the complex spherical case

`ModularGroup.slPresentation` and `ModularGroup.slLift` (line 175) are `TauCeti.ModularGroup.…`; `TauCeti.drinfeldNatIso` (line 203) is not in code font. The docstring of `twist_pow_eq_one` could say that it states §4.1 over `ℂ` for the twist of the spherical structure, where the README has any ribbon fusion category in characteristic zero.

## Previous findings

- R01 — repaired: "prove the dichotomy: X,Y projectively centralize or s_XY=0"; Source line now "Lemma 9.15.1"; the `Z(Rep(S₃))` Check is added (line 197).
- R02 — repaired: "Over ℂ prove that a weakly integral fusion category is pseudo-unitary (EGNO Proposition 9.6.5 and Corollary 9.6.6). Use PivotalSpherical §6.3 for its canonical spherical structure".
- R03 — repaired: `ProjectivelyCentralize`, `twist_pow_eq_one`, `projectivelyCentralize_or_sMatrix_eq_zero` are stated; the module docstring names what of Layer 4 is not stated.
- C01 — repaired: Theorem 8.18.1 and Corollary 8.18.2(i); DGNO Theorems 3.10, 3.14, Lemma 3.15, Definitions 3.18–3.19, Propositions 3.22, 3.25; all read at their locators.
- C02 — repaired: Vafa has a reference entry; the [EGNO] entry lists §§8.18–8.22 and 9.15, [DGNO] §3.
- C03 — repaired: the overview has a sentence on Layer 4 and its base fields (line 18).
- C04 — repaired: the paragraph at line 209 gives a route (signed lifts in the pivotalization); computed below, it gives `T = N₊ − N₋`.
- C05 — repaired: "Use TauCeti.drinfeldNatIso for the right double dual".
- C06 — partly repaired: the nonexistent declaration is gone; the replacement cites §6.9 where §6.1 states what is used. C02 above.
- C07 — repaired, with a new problem: the declarations are named and the docstring corrected, but the presentation's statement was removed. R01 above; C01 for the contract left behind.
- N01 — partly repaired: §§3.1–3.2 removed from the line; still one line. N01 above.
- N02 — repaired: "Write L²(X)=Xᘁᘁ for the double left dual" in Conventions.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2 relations and lift (R01) | semion: `S=[[1,1],[1,−1]]`, `T=diag(1,−i)`, `τ₋=1−i`, `dim=2` | `(ST)³=(2−2i)I=τ₋S²`; `S⁴=4I`; with `a=S/√2`, `b=aT`: `a⁴=1`, `b³=e^(−iπ/4)I ≡ a²` in PGL only | true; matches `slLift`'s hypotheses `a⁴=1`, `a²=b³` projectively | R01: restore the stated presentation |
| §4.1, `twist_pow_eq_one` | semion; super vector spaces (S singular) | `T_ii=(1,−i)`, `N=4`; `T_ii=(1,−1)`, `N=2`, `det S=0` | true without modularity; not closed by `simp`, `aesop`, `N=1` | none |
| §4.2 dichotomy, `projectivelyCentralize_or_sMatrix_eq_zero` | `Z(Rep(S₃))`, `X=(e,ρ)`, `Y=(τ,1)`; semion pair `(σ,σ)` | FPdim 2, 3; `s_XY=(6/(6·2))·3·χ_ρ(τ)·… = 0`, not scalar (trace would be `6λ`); semion `s=−1`, double braiding `−1` | right branch, resp. left branch | none |
| §4.2 `|s_XY|=d_Xd_Y` iff scalar | same two pairs | `0≠6`, not scalar; `|−1|=1·1`, scalar `−1` | both directions agree | none |
| §4.2 weakly integral ⇒ pseudo-unitary | Ising; Galois conjugate of Fibonacci (not weakly integral) | Ising: `dim=1+1+2=4=FPdim`; conjugate: `dim=(5−√5)/2 ≠ FPdim=(5+√5)/2` | hypothesis needed, as EGNO Prop. 9.6.5 has it | none |
| §4.3 integer `T` route | `ψ_X=f_X` a chosen lift; `g:(W,±f_W)→(Y,f_Y)⊗(Z,f_Z)`; `Rep(C₂)` with `ψ_σ↦2ψ_σ` | `a·g=ψ⁻¹Fg=ψ⁻¹g**(±f_W)=±g`, so `T=N₊−N₋∈ℤ`; rescaled: `T=4≠N=1` | route proves the claim; agrees with the Check | none |

The rows for the untouched statements stand as in the previous review, of `44006b4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | PivotalSpherical §6.9 | yes, on main | partly | §6.9 takes simple nonvanishing from §6.1 (C02) |
| §4.1 | PivotalSpherical §10.1 | yes, on main | yes | spherical ⇒ ribbon twist |
| §4.2 | FiniteTensorAndExactModuleCategories §0.5 | yes, on main and at this head | yes | FP-dimension product |
| §4.2 | PivotalSpherical §6.3 | yes, on main | yes | pseudo-unitary ⇒ unique spherical structure with `leftDim = FPdim` |
| §4.2 | PivotalSpherical §6.8 | yes, on main | yes | pivotalization |
| §4.2 | PivotalSpherical §6.9 | yes, on main | yes | positivity and algebraicity of squared norms |
| §4.3 | PivotalSpherical §6.1 | yes, on main | yes | double-dual traces |
| §4.3 | PivotalSpherical §6.8 | yes, on main | yes | two signed lifts of each simple; tautological structure spherical |
| §4.3 | PivotalSpherical §6.9 | yes, on main | yes | nonzero simple squared norms |

- Source locators read at the text: 20 (EGNO (8.63), Theorems 8.16.1, 8.18.1, 8.21.1, 8.21.5, Corollaries 8.18.2, 8.21.7, 8.22.7, Lemmas 8.22.1, 9.15.1, Propositions 8.22.5, 8.22.6, 9.6.5, Corollary 9.6.6, Remark 8.19.4; DGNO Theorems 3.10, 3.14, Lemma 3.15, Definitions 3.18–3.19, Propositions 3.22, 3.25). The seeded targets 0.3, 1.1, 3.2, 4.1–4.3 fall in changed text and were read; 0.1, 0.2, 1.2, 2.1–2.3, 3.1 are unchanged.
- Library declarations opened at the pin: `TauCeti.ModularGroup.slPresentation`, `slLift` (`NumberTheory/Modular/SpecialLinearPresentation.lean`), `TauCeti.drinfeldNatIso` (`CategoryTheory/Monoidal/Rigid/Drinfeld.lean`), `TauCeti.leftDim_ne_zero_of_surjective`, `TauCeti.frobeniusPerronDim` (real-valued). No pinned declaration states Vafa's theorem or projective centralization.
- Cross-roadmap citations resolved: 9 (table). Citations of this roadmap from the pull request's other folders (§§0.1–0.3, 1.1–1.2, 2.1–2.3, 3.1–3.2, 4.1–4.2) all exist at this head.
- Dependency check: `depcheck: 34 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 9 `sorry` warnings, nothing else. One-tactic probe on the two new theorems (`simp`, `aesop`, `N = 1`, a first-combinator): none closes. Elaborated types of the three new declarations compared with the README: the theorems keep every section binder; the reported dropped binders are universe names.
- Record: Layers 0–3 of the merge-base README are at this head with their ids; the one item reduced is R01. No file changes outside the eight folders of the pull request; the head merges with main without conflict.
- Description against the head: C03; its other sentences about this folder agree with the head.

Overlap check: read QuantumGroupModularData, ConcreteFusionCategories, PivotalSpherical, TensorGroupActionsAndEquivariantization, and ModularRepresentationCertificates and ModularDataClassificationCertificates for §3.2; the `SL₂(ℤ)` presentation is the pinned library's, cited by this roadmap (R01), nothing else shared. The other open pull request that adds §3.3 to Layer 3 conflicts in this README and `Suggested.lean`; the second to merge is rebased on the first, both sets of sections kept.

Source independence: changed passages only: 8 passages compared with 2 sources (EGNO, DGNO), none shared beyond formulas and standard names; largest share EGNO, 20 of 24 locators; no layer added, removed or reordered since the previous review, so the contents were not compared again (there: independent).

Research link: Layer 4 states Vafa's finite-order theorem (Vafa 1988, Anderson–Moore; EGNO §8.18), the centralizer dimension formulas and projective centralizers of Drinfeld–Gelaki–Nikshych–Ostrik 2010, and the coprime-dimension lemma behind the Burnside theorem for fusion categories of EGNO §9.15, which FusionArithmeticAndLifting uses. Rests on the README and on EGNO and DGNO as read.

## Not verifiable

- Vafa, "Toward classification of conformal theories", Physics Letters B 206 (1988): not read; §4.1 was checked against EGNO §8.18 only.
- The equivalence `|s_XY| = d_X d_Y` iff scalar double braiding of §4.2 is not a numbered result of EGNO or DGNO; it appears inside the proof of EGNO Lemma 9.15.1 and was checked on instances only.
- Open pull requests other than those named in the overlap line were not read.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** 20 of the README's 24 source locators are to one textbook (EGNO 2015), read from an author's page; three are to DGNO (arXiv:0906.0620v3); one is to Vafa 1988, not read.
- **Authorship.** The README (lines 20–23) states that drafting was AI-assisted; the description says its validation is "source checks, not complete mathematical or original-source review" and that no Lean was run locally.

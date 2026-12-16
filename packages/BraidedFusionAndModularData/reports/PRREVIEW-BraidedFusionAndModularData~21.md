# Review of BraidedFusionAndModularData (pull request #6418 at 0508984)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 134 changed lines since `5ab20c2`. Checked: every added or changed passage (§0.3, §1.1, §3.2, Layer 4, the supplier contracts, the three new Lean declarations) against EGNO and DGNO at their locators, against the cited supplier sections and the pinned library, with computed instances. The mathematics of the added sections is sound and the small correction of the previous review is repaired. One finding blocks: in merging `main`, §3.2 lost a target that the README on `main` states and owns, the comparison of the `SL₂(ℤ)` presentation's central extension with the `PSL₂(ℤ)` quotient of FuchsianOrbifolds Layer 2. One format note; nothing for a human beyond the facts listed at the end.

## R01 (P1) — §3.2 drops the comparison with the `PSL₂(ℤ)` quotient, a target the README on `main` states and owns

The README on `main` has in §3.2: "Consume the existing presentation, with the second presented generator `r=st`; compare its central extension with the FuchsianOrbifolds Layer 2 PSL₂ quotient", and its contract under "From FuchsianOrbifolds" says that §3.2 "owns its categorical-generator action and the comparison with that quotient". At this head §3.2 (line 174) keeps the presentation, the generators and the projective relations but states no comparison, and the contract (lines 378–382) now reads "It is a related comparison, not a supplier of §3.2 … rather than reconstructing the presentation or a central-extension proof". So a target of the roadmap on `main` is gone, and nothing owns it; the roadmap is also the record of what is planned, and an item of it is not removed by a revision. The description's sentence "Both sets of README targets and Suggested interfaces are preserved" is not true of this one.

The statement itself is unproblematic and compatible with everything the head says: the centre `{±1} = ⟨s²⟩` of `SL₂(ℤ)=⟨s,r | s⁴, s²r⁻³⟩` gives the quotient `⟨s,r | s², r³⟩`, which is the presentation `⟨S, T | S², (ST)³⟩` of FuchsianOrbifolds Layer 2 (its line 556) under `r = st`; computed: `R = ST = [[0,−1],[1,1]]`, `R³ = −I = S²`. Reusing the pinned presentation does not remove it. The smallest change: restore the sentence in §3.2 ("compare the central extension `1 → {±1} → SL₂(ℤ) → PSL₂(ℤ) → 1` of this presentation with the FuchsianOrbifolds Layer 2 quotient"), list FuchsianOrbifolds Layer 2 in the *Needs:* line as used by that comparison only, and let the contract say again that §3.2 owns the comparison. The pinned library carries the argument inside its proof of the presentation (`TauCeti/NumberTheory/Modular/Amalgam.lean`, through `TauCeti.ModularGroup.modularEquiv`); if the author regards the item as realised there, the repair is to keep the sentence and name the declaration, not to delete it.

## N01 — `ProjectivelyCentralize` is the literature's notion only on simple objects

§0.3 defines projective centralization for simple `X, Y`; the Lean predicate takes arbitrary objects and asks for one scalar. On non-simple objects that is stricter than EGNO Definition 8.22.3 (componentwise): in the semion category `𝟙 ⊕ σ` and `σ` have double braiding `diag(1, −1)`. The one theorem that uses it applies it to simples, so nothing is false; the docstring could say "for simple `X`, `Y`".

## Previous findings

- C01 (the description states no order against the other pull request changing this roadmap) — repaired: that pull request has merged, and the description's "Overlap and merge order" paragraph says this head merges `main` at `5ab20c2` and keeps §3.3 before the new Layer 4. Its claim that every target is preserved is R01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2 relations, presentation in two forms | `S=[[0,−1],[1,0]]`, `T=[[1,1],[0,1]]`; semion `S=[[1,1],[1,−1]]`, `T=diag(1,−i)` | `R=ST`, `R³=−I=S²`, `S⁴=I`; semion `(ST)³=(2−2i)I`, `τ₋S²=(1−i)·2I` | relations hold; `slLift` hypotheses `a⁴=1`, `a²=b³` hold projectively | R01 (dropped comparison) |
| §0.3 projective centralizer of `D` is `(D_ad)′` | semion, `D=C`; `Z(Rep(S₃))`, `D=C` | semion: `D_ad=Vec`, `(Vec)′=C`, all pairs scalar; `Z(Rep S₃)`: `(C_ad)′=C_pt`, FPdim 2, `(e,ρ)` excluded since `s=0` with `(τ,1)` | both sides agree | none |
| §0.3 Check (pointed) | semion `(σ,σ)`; `Rep(C₂)` | double braiding `−1` (projective, not ordinary); `+1` | true | none |
| §1.1 `d_j ≠ 0` | semion; Fibonacci | `d=(1,±1)`; `d=(1,φ)`, `φ≈1.618` | `S_ij/d_j` defined | none |
| §4.1, `twist_pow_eq_one` | rank one; semion; super vector spaces | `N=1`; `T_ii=(1,−i)`, `N=4`; `T_ii=(1,−1)`, `N=2`, `det S=0` | true without modularity | none |
| §4.2 FP formulas | semion `D=C`, `D=Vec`; sVec `D=C`; `Rep(S₃)`, `D=Rep(C₂)` | `2·1=2`, `1·2=2`; `2·2=2·2`; `2·6=6·2` | hold; nondegenerate case is `D∩C′=Vec` | none |
| §4.2 `|s_XY|=d_Xd_Y` iff scalar | `Z(Rep S₃)`: `(e,ρ),(τ,1)`; `(e,ρ),(c,1)`; `(e,ρ),(e,sgn)` | `s=0≠6`; `s=−2`, `|s|=2≠4`, twists `ω,ω²` differ; `s=2=2·1`, braiding `1` | both directions agree | none |
| §4.2 dichotomy, `projectivelyCentralize_or_sMatrix_eq_zero` | same three pairs | dims `(2,3)`: `s=0`; dims `(2,1)`: scalar; dims `(2,2)` not coprime: `s=−2`, neither branch | true; coprimality needed | none |
| §4.2 Check | `Z(Rep S₃)`, `X=(e,ρ)`, `Y=(τ,1)` | FPdim 2, 3; `s=(6/(6·2))·6·χ_ρ(τ)=0`; scalar would give `6λ≠0` | true | none |
| §4.3 `s̃`, `Ñ`, transformation factor | `Rep(C₂)`, `ψ_σ↦2ψ_σ` | `T^𝟙_σσ: 1↦4`, `d₊(σ)↦2`, `Ñ=1·4/(2·2)=1`; `s̃≡1`; Verlinde `1·1=1·1` | `Ñ`, `s̃` invariant; `T≠N` as the Check says | none |
| §4.3 integer `T` | `ψ_X=f_X` a chosen lift in the pivotalization | on `Hom((W,±f_W),(Y,f_Y)⊗(Z,f_Z))`: `a·g=±g`, `T=N₊−N₋` | integer | none |
| `ProjectivelyCentralize` | semion: `(σ,σ)`; `(𝟙⊕σ, σ)` | `c=−1`; `diag(1,−1)`, no scalar | agrees with §0.3 on simples only | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | PivotalSpherical §6.1 | yes, on main | yes | double-dual trace of a simple is a unit, equal to `leftDim ≫ rightDim` for a pivotal structure |
| §4.1 | PivotalSpherical §10.1 | yes, on main | yes | braided spherical finite semisimple ⇒ the twist is ribbon |
| §4.2 | FiniteTensorAndExactModuleCategories §0.5 | yes, on main and at this head | yes | FP dimension, product and surjective-functor statements |
| §4.2 | PivotalSpherical §6.3 | yes, on main | yes | pseudo-unitary ⇒ unique pivotal structure with `leftDim = FPdim`, spherical |
| §4.2 | PivotalSpherical §6.8 | yes, on main | yes | pivotalization |
| §4.2 | PivotalSpherical §6.9 | yes, on main | yes | squared norms algebraic, nonnegative under every embedding |
| §4.3 | PivotalSpherical §6.1 | yes, on main | yes | `doubleDualTrace`, squared norm independent of the chosen isomorphism |
| §4.3 | PivotalSpherical §6.8 | yes, on main | yes | each simple has exactly two lifts `(S, ±f_S)`; tautological structure spherical |
| §4.3 | PivotalSpherical §6.9 | yes, on main | yes | nonzero simple squared norms in characteristic zero |
| From FuchsianOrbifolds | FuchsianOrbifolds Layer 2 | yes, on main | yes | `⟨S, T | S², (ST)³⟩` for `PSL(2,ℤ)`; the comparison with it is R01 |

- Source locators read at the text: 24. EGNO (8.63), Theorem 8.16.1 (EGNO line 11559, line 11568); Theorem 8.18.1, Corollary 8.18.2(i) (line 11711, line 11722); (8.67)–(8.72), Definitions 8.19.1–8.19.2, Remark 8.19.4, Lemma 8.19.5 (lines 11922–11977); Theorems 8.21.1, 8.21.5, Corollary 8.21.7 (line 12291, line 12358, line 12416); Lemma 8.22.1, Propositions 8.22.5–8.22.6, Corollary 8.22.7 (lines 12421–12476); Proposition 9.6.5, Corollary 9.6.6 (line 14415, line 14435); Lemma 9.15.1 (line 15998). DGNO Theorems 3.10, 3.14, Lemma 3.15, Propositions 3.22, 3.25 (DGNO line 1059, line 1097, line 1103, line 1175, line 1226). Seeded targets 0.3, 1.1, 3.2, 4.1–4.3 lie in changed text and were read; the others are untouched.
- Library declarations opened at the pin: `TauCeti.ModularGroup.slPresentation`, `slLift` (`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`), `TauCeti.ModularGroup.R`, `TauCeti.ModularGroup.modularEquiv` (`TauCeti/NumberTheory/Modular/Amalgam.lean`), `TauCeti.leftDim_ne_zero_of_surjective`, `TauCeti.drinfeldNatIso`, `TauCeti.frobeniusPerronDim`. No pinned declaration states Vafa's theorem or projective centralization.
- Cross-roadmap citations resolved: 10 (table). Citations of §§0.3, 4.1, 4.2 from the pull request's other folders exist at this head.
- Dependency check: `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 17 `sorry` warnings, nothing else. One-tactic probe on the two new theorems (`simp`, `aesop`, `tauto`, `N = 1`): none closes. `#check` of the three new declarations: the theorems keep every section binder; the predicate keeps the category, braiding and linear structure its body uses.
- Record: Layers 0–3 and §3.3 of the merge-base README are at this head with their ids; the one item removed is R01. No file changes outside the nine folders of the pull request.
- Description against the head: its sentences about this folder agree with the head except the one quoted in R01.
- Downstream use: the coprime dichotomy (FusionArithmeticAndLifting cites §§0.3, 4.2), 5 clauses: integral braided fusion over ℂ → native carriers; canonical positive structure → PivotalSpherical §6.3 and the pseudo-unitarity target of §4.2; coprime FP dimensions → `TauCeti.frobeniusPerronDim`; projective centralization → §0.3; S-entry → §1.1.

Overlap check: read PivotalSpherical, ConcreteFusionCategories, ModularCategoryCongruenceAndGalois, TensorMoritaAndCentres, TensorGroupActionsAndEquivariantization; nothing shared: ModularCategoryCongruenceAndGalois owns the congruence results and the forward-twist adapter, this roadmap the matrix identities, Vafa's theorem and projective centralizers. The other open pull request that touches this folder merges cleanly with this head. No cited id is dropped by an open pull request and none is defined only by an open revision.

Source independence: changed passages only: 9 passages compared with 2 sources (EGNO, DGNO), none shared beyond formulas and standard names; largest share EGNO, 25 of 31 locators; contents compared with EGNO for the added layer: independent (4.1 ↔ §8.18, 4.2 ↔ §§8.21–8.22, 9.6 and 9.15, 4.3 ↔ §8.19, with §8.22's definitions in Layer 0; neither the order nor the scope of a run of sections).

Research link: Layer 4 states the Anderson–Moore–Vafa finite-order theorem (Vafa 1988; EGNO §8.18), the centralizer dimension formulas and projective centralizers of Drinfeld–Gelaki–Nikshych–Ostrik (2010), and the coprime-dimension lemma behind the Burnside-type theorem of EGNO §9.15, which FusionArithmeticAndLifting uses. Rests on the README and on EGNO and DGNO as read.

## Not verifiable

- Vafa, "Toward classification of conformal theories", Physics Letters B 206 (1988): not read; §4.1 was checked against EGNO §8.18 only.
- The equivalence `|s_XY| = d_X d_Y` iff scalar double braiding of §4.2 is not a numbered result of EGNO or DGNO (it is inside the proof of EGNO Lemma 9.15.1); checked by the argument through twists of the summands and on three instances.
- Ownership against open pull requests was checked by search of their READMEs for Vafa's theorem and projective centralizers only.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** 25 of the README's 31 source locators are to one textbook (EGNO 2015), read from an author's page; four are to DGNO (arXiv:0906.0620v3); Vafa 1988 is cited and was not read.
- **Authorship.** The README (lines 22–25) states that drafting was AI-assisted; the description says that no Lean, Lake or Python was run locally for this head.

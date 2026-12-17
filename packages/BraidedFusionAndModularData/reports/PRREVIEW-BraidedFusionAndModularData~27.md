# Review of BraidedFusionAndModularData (pull request #6418 at 55505f6)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 94 lines added since `0508984`: the complex refinement of §4.1, the new §§4.4–4.6 and the reference [GN]. Their mathematics was checked against Gelaki–Nikshych and EGNO §8.18 and on computed instances and is sound. Two findings block: the finding of the previous review stands unrepaired (§3.2 still lacks the comparison with the `PSL₂(ℤ)` quotient that the README on `main` states), and the new §§4.4–4.6 take BasedRingsAndFusionGradings as a supplier while that roadmap's §4.2 takes this one, so the two roadmaps now supply each other. Six small corrections and two format notes, none blocking; nothing for a human beyond the facts listed at the end.

## R01 (P1) — §3.2 still drops the comparison with the `PSL₂(ℤ)` quotient, a target the README on `main` states and owns

Nothing in §3.2 or in the contract "From FuchsianOrbifolds" changed since the previous review. The README on `main` has in §3.2 "compare its central extension with the FuchsianOrbifolds Layer 2 PSL₂ quotient", and its contract says that §3.2 "owns its categorical-generator action and the comparison with that quotient". At this head §3.2 (line 174) states no comparison, and the contract (lines 468–472) reads "It is a related comparison, not a supplier of §3.2 … rather than reconstructing the presentation or a central-extension proof". An item of the roadmap on `main` is gone and nothing owns it; the roadmap is also the record of what is planned, and a revision does not remove an item of it.

The statement is compatible with everything the head says: the centre `{±1} = ⟨s²⟩` of `SL₂(ℤ)=⟨s,r | s⁴, s²r⁻³⟩` gives the quotient `⟨s,r | s², r³⟩`, the presentation `⟨S, T | S², (ST)³⟩` of FuchsianOrbifolds Layer 2 under `r = st`; computed: `R = ST = [[0,−1],[1,1]]`, `R³ = −I = S²`. The smallest change: restore the sentence in §3.2 ("compare the central extension `1 → {±1} → SL₂(ℤ) → PSL₂(ℤ) → 1` of this presentation with the FuchsianOrbifolds Layer 2 quotient"), list FuchsianOrbifolds Layer 2 in the *Needs:* line as used by that comparison only, and let the contract say again that §3.2 owns the comparison. If the author regards the item as realised by the pinned library (`TauCeti.ModularGroup.modularEquiv` in `TauCeti/NumberTheory/Modular/Amalgam.lean`), the repair is to keep the sentence and name the declaration, not to delete it.

## R02 (P2) — The new §§4.4–4.6 make this roadmap and BasedRingsAndFusionGradings suppliers of each other

A roadmap has one direction of supply; with these sections neither roadmap can be placed before the other. The *Needs:* lines of §4.4 (line 375), §4.5 (line 384) and §4.6 (line 397) cite BasedRingsAndFusionGradings §§1.2, 3.1–3.2 and 3.4. In the same pull request BasedRingsAndFusionGradings §4.2 has "*Needs:* §4.1; PivotalSpherical §§6.8, 11.1–11.5; BraidedFusionAndModularData §§1.1–1.2, 2.1–2.3, 3.1–3.2, 4.1–4.2" (its README, line 157) and a contract "From BraidedFusionAndModularData" (line 178). At the head the previous review read, this README did not name BasedRingsAndFusionGradings, so the back edge is new. No section depends on itself (the sections cited here, BasedRingsAndFusionGradings §§1.2, 3.1, 3.2, 3.4, need nothing from this roadmap), so the repair is a move of ownership, not a change of mathematics.

The smallest change: only one item of BasedRingsAndFusionGradings uses this roadmap, the categorical cyclotomic character theorem in the second paragraph of its §4.2 (EGNO Theorem 9.3.11, through the centre and its modular data). State that theorem in a roadmap that comes after both (here, as a section of Layer 4 citing BasedRingsAndFusionGradings §§4.1–4.2 for the characters and formal codegrees, or in FusionArithmeticAndLifting), and drop the citation of this roadmap from BasedRingsAndFusionGradings §4.2 and its contract. The based-ring formal codegrees of that section's first paragraph need nothing from here and stay.

## C01 — [GN] is cited by the labels of its TeX source, which a reader of the paper cannot find

§§4.4–4.6 cite "Lemmas `inequality`, `lemma1` and Proposition `key step`", "Theorem `low = centralizer up`", "`long remark`", "Theorem `Schneider's iso`" and so on. These names are in the TeX file only. In arXiv:math/0610726v2, which is the version read for this review, the statements are: Lemma 6.5 (both inequalities), Lemma 6.6, Proposition 6.7 for §4.4; Theorem 6.8, Corollaries 6.9 and 6.10, Theorem 4.16 and Remark 4.7(6) for §4.5; Lemma 6.1, Lemma 6.2, Theorem 6.3 and equations (16)–(17) for §4.6. Cite those numbers (and check them against v1 if v1 stays the cited version). The reference entry gives "§§4 and 6.2", while §4.6 uses §6.1.

## C02 — The refinement of §4.1 is stated over ℂ although nothing in it uses ℂ

The first paragraph of §4.1 proves the finite order of the twists over any algebraically closed field of characteristic zero, and PivotalSpherical §6.8 gives the braided spherical pivotalization in characteristic not two. The new consequences (the common exponent kills every double braiding, in every arity, and in an arbitrary braided fusion category) follow by the same argument over that field; EGNO's proof of Corollary 8.18.2(i) is written for a general `k×`. State them over the field of §4.1, or say what restricts them to ℂ.

## C03 — The "positive eigenvector" step is not part of the EGNO argument it is attributed to

The refinement asks for the rank statement "by the finite fusion-matrix argument of [EGNO] §8.18, including the positive eigenvector and duality steps of that argument". EGNO's proof of Corollary 8.18.2(i) (EGNO line 11728) weights the Anderson–Moore–Vafa equations by the categorical dimensions `d_i` and sums three times, ending in `D² d_m ⊗ t_m = 0`; it uses no positive eigenvector. The Frobenius–Perron dimensions work equally (the same three sums, with `Σ_r N_ij^r d_r = d_i d_j`, `d_(i*) = d_i` and `Σ d_i² > 0`), and then the rank statement holds; say that this is a variant of the argument, or use the categorical dimensions with `dim C ≠ 0`.

## C04 — The identification `Aut_⊗(Id_C) ≃ U(C)∨` of §4.6 is in the pinned library and is not named

§4.6 says "Through the universal-grading character description identify Aut_⊗(Id_C)≃U(C)∨" and its *Needs:* line says only "Tau Ceti universal gradings and monoidal natural automorphisms". The pinned Tau Ceti has exactly this as `TauCeti.monoidalAutCharacterEquiv` in `TauCeti/CategoryTheory/Monoidal/Grading/Classification.lean`, a group isomorphism `Aut (LaxMonoidalFunctor.of (𝟭 C)) ≃* (universalGradingGroup C →* kˣ)` for a finite semisimple linear monoidal category with simple unit over an algebraically closed field. Name it in the *Needs:* line and in the supplier contract, so that an implementer does not build it again.

## C05 — The description does not state the additions of this head to this roadmap

For this folder the description names "the finite-order, centralizer and normalized-trace extensions". It leaves out the three sections added since: the positive modular adjoint/commutator comparison (§4.4), the modular central series and the symmetric terms of a nilpotent modular category (§4.5), and the duality between the universal grading group and the group of invertible objects (§4.6); and it does not say that this roadmap now takes BasedRingsAndFusionGradings as a supplier or cites Gelaki–Nikshych. A sentence for each would make it right.

## C06 — The description states no order against the two open pull requests whose heads conflict with this one

Pull requests #6762 (G2TensorCategoryReconstruction) and #6845 (HopfCentralQuotients) also change this README and conflict with this head in it; the description names only #6773. Say which is rebased on which.

## N01 — `ProjectivelyCentralize` is the literature's notion only on simple objects

Carried from the previous review, the Lean file being unchanged: the predicate takes arbitrary objects and asks for one scalar, which on non-simple objects is stricter than EGNO Definition 8.22.3 (in the semion category `𝟙 ⊕ σ` and `σ` have double braiding `diag(1, −1)`). The docstring could say "for simple `X`, `Y`".

## N02 — Two loose ends of form in the refinement of §4.1

"The geometric braided-functor root-stack construction" (line 323) names no roadmap and uses a term defined nowhere here; name the consuming roadmap or drop the sentence. The refinement's prerequisites are given in a sentence "Additional prerequisites for this complex refinement: …" and not on a *Needs:* line.

## Previous findings

- R01 — not repaired: §3.2 (line 174) and the contract "It is a related comparison, not a supplier of §3.2" (lines 468–472) are as before; raised again as R01.
- N01 — not repaired: `Suggested.lean` is unchanged; carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.2 presentation and quotient | `S=[[0,−1],[1,0]]`, `T=[[1,1],[0,1]]` | `R=ST=[[0,−1],[1,1]]`, `R³=−I=S²`, `S⁴=I` | quotient by `⟨s²⟩` is `⟨s,r | s², r³⟩` | R01 |
| §4.1 Vafa equation | general, from balancing; Fibonacci `(τ,τ,τ;τ)`; pointed | `θ_l^m=(θ_iθ_jθ_k)^(−m)∏θ_r^(…)`; `m=2`, `θ_τ⁸=θ_τ³`; `m=1`, cube identity of `q` | equation and both Checks true | none |
| §4.1 rank and exponent | weights `d_i` (FP or categorical), three sums | `D²d_m·t_m=0` for each `m`; a rational vector orthogonal to all rows is 0; `adj(M)M=Δ·I` | full rank; `θ^|Δ|=1` | C03 |
| §4.1 double braidings, arbitrary braided fusion | semion `(σ,σ)`; lift to the pivotalization | eigenvalue `θ_𝟙/θ_σ²=−1`, order 2 divides `N=4`; faithful braided forgetful functor carries `(c²)^N=1` down | true | C02 |
| §4.4 inequalities | semion `(σ,σ)`; Fibonacci `(τ,τ)` | `|−1|≤1`, `Re(1+1)=2>0`; `|−1|≤φ²≈2.618` | hold; equality only at `S=dd` | none |
| §4.4 `|S_XY|=d_Xd_Y` iff `X` centralizes constituents of `Y⊗Y*` | `Z(Rep S₃)`, `Y=(τ,1)`, `Y⊗Y*=(e,1)+(e,ρ)+(c,1)+(c,ω)+(c,ω²)`; `X=(e,sgn)`, `X=(e,ρ)` | `X=(e,sgn)`: `S_XY=−3`, `|S|=3=1·3`; `S` with `(e,ρ)`, `(c,χ)` is `2=1·2`. `X=(e,ρ)`: `S_XY=0`, `S_(X,(c,1))=−2≠4` | both directions agree | none |
| §4.5 `(C^(n))′=C_(n)`, symmetric terms | Ising (class 2); pointed modular; Vec | `C^(1)={𝟙,ψ}`, `C_(1)=C_pt={𝟙,ψ}`, `S_ψσ=−√2≠√2` so `(C^(1))′=C_(1)`; `C_(2)=C`; `C^(1)` is sVec, symmetric, `2·1≥2` | true; `Vec^co=C_pt` agrees with [GN] | none |
| §4.6 `U(C)≃G(C)∨` | semion; `Z(Rep S₃)`; `Rep(C₂)` | `S_σσ/(1·1)=−1`; invertibles `(e,1),(e,sgn)`, `36/2=18`, pairing of `(τ,1)` with `(e,sgn)` is `−3/3=−1`; all pairings 1 | Checks true; nondegeneracy needed | C04 |
| §4.6 column norm | `Σ_X|S_XY|²=D` and `|S_XY|=d_Xd_Y` | `D=d_Y²·D`, `d_Y=1` since `d_Y>0` | `Y` invertible by BasedRingsAndFusionGradings §1.2 | none |

The rows of the previous review for untouched statements stand as in that review, of `0508984`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 (refinement) | PivotalSpherical §2.1 | yes | yes | scalar endomorphisms and traces on simple objects |
| §4.1 (refinement) | PivotalSpherical §6.8 | yes, at this head | yes | braiding on the pivotalization, faithful braided forgetful functor, ribbon twist, comparison of double braidings; characteristic not two |
| §4.4 | BasedRingsAndFusionGradings §3.4 | yes, at this head | yes | commutator span is a based subring; `(S^co)_ad⊆S⊆(S_ad)^co`; transfer to braided fusion categories; R02 |
| §4.4 | PivotalSpherical §6.3 | yes | yes | canonical spherical structure with `d=FPdim` |
| §4.4 | PivotalSpherical §10.1 | yes | yes | spherical braided ⇒ ribbon |
| §4.5 | BasedRingsAndFusionGradings §3.1 | yes, at this head | yes | `FPdim(A)=|G|·FPdim(A_e)` for a faithful grading |
| §4.5 | BasedRingsAndFusionGradings §3.2 | yes, at this head | yes | adjoint subring, upper series, nilpotence, commutator |
| §4.5 | BasedRingsAndFusionGradings §3.4 | yes, at this head | yes | lower series from `ℤ𝟙`, `R_(1)=R_pt`, `R^(j)⊆R_(c−j)` for `0≤j≤c` |
| §4.5 | PivotalSpherical §6.3 | yes | yes | as above |
| §4.6 | BasedRingsAndFusionGradings §1.2 | yes, at this head | yes | `χ(b)=1` iff `b` has a basis inverse |
| §4.6 | BasedRingsAndFusionGradings §3.2 | yes, at this head | yes | universal grading and its comparison with the categorical one |
| §4.6 | PivotalSpherical §6.3 | yes | yes | as above |

- Source locators read at the text: 14. GN (arXiv v2) Definitions 4.2, 4.4, 4.10, 4.13, Lemma 4.15, Theorem 4.16, Remark 4.7(6) (GN lines 384–500); equations (13)–(15), Lemmas 6.1, 6.2, Theorem 6.3 (GN lines 599–663); Lemmas 6.5, 6.6, Proposition 6.7, Theorem 6.8, Corollaries 6.9, 6.10 (GN lines 684–755). EGNO Theorem 8.18.1 and Corollary 8.18.2(i) with its proof (EGNO lines 11711–11766); Definition 4.14.14 (EGNO line 4573). Seeded targets 4.1, 4.4, 4.5, 4.6 lie in the changed text and were read; the others are untouched.
- Library declarations opened at the pin: `TauCeti.monoidalAutCharacterEquiv`, `TauCeti.universalGradingGroup` (`TauCeti/CategoryTheory/Monoidal/Grading/Classification.lean`, `Universal.lean`).
- Cross-roadmap citations resolved: 12 (table). FiniteGroupDoubleSubcategories, named in the Check of §4.5 as owner of the group-specific formulas, is an open new roadmap and is not cited as a supplier.
- Dependency check: `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. The mutual citation of R02 is at the level of roadmaps and was read in the two READMEs.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 17 `sorry` warnings, nothing else; the file is unchanged since the previous review, so the one-tactic probe and the `#check` comparison of that review stand.
- Record: the diff since `0508984` only adds lines; no heading, layer or item of the merge-base README is removed by it. The one item missing against the merge base is R01. No file changes outside the ten folders of the pull request.
- Overlaps: no cited id is dropped by an open pull request and none is defined only by an open revision; two open pull requests conflict with this head (C06).

Overlap check: read PivotalSpherical, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, BasedRingsAndFusionGradings; commutators and the based-ring central series are owned by BasedRingsAndFusionGradings §§3.2, 3.4 and cited here, the modular comparison `(C^(n))′=C_(n)` and `U(C)≃G(C)∨` are owned here; nothing has two owners. The supply between this roadmap and BasedRingsAndFusionGradings runs both ways (R02).

Source independence: changed passages only: 8 passages compared with 2 sources (GN, EGNO), none shared beyond formulas and standard names; largest share EGNO, 27 of about 46 locators; the diff adds no layer, so the arrangement was not compared again (the added §§4.4, 4.5, 4.6 correspond to GN §6.2, §§4 and 6.2, §6.1, not a run in its order).

Research link: Layer 4 states the Anderson–Moore–Vafa finite-order theorem (Vafa 1988; EGNO §8.18), the centralizer formulas and projective centralizers of Drinfeld–Gelaki–Nikshych–Ostrik (2010), and the central series, nilpotent modular categories and `U(C)≅Ĝ(C)` of Gelaki–Nikshych (arXiv 2006), used by FusionArithmeticAndLifting. Rests on the README and on EGNO, DGNO and GN as read.

## Not verifiable

- Vafa, "Toward classification of conformal theories", Physics Letters B 206 (1988): not read; §4.1 was checked against EGNO §8.18 only.
- Gelaki–Nikshych arXiv:math/0610726v1, the version the README cites, and its TeX labels: the text read is v2, where the statements were matched by content; whether v1 carries the same numbers was not checked.
- Ownership against open pull requests was checked by search of their READMEs for Vafa's theorem, the lower central series and the universal grading duality only.

## Source issues

- **Misprint** in GN at equation (13), §6, printed p. 13 (arXiv v2): the source says the fusion coefficient equals the sum over k of the triple product of unnormalized S-entries divided by `d_k`; it should be that sum divided by the categorical dimension `D` (semion: the sum is 2, the coefficient 1); affects nothing.

## For the human reviewers

- **Scope / sources.** About 27 of the README's 46 source locators are to one textbook (EGNO 2015), read from an author's page; the new §§4.4–4.6 rest on Gelaki–Nikshych, cited as arXiv:math/0610726v1 by TeX labels; Vafa 1988 is cited and was not read.
- **Authorship.** The README (lines 22–25) states that drafting was AI-assisted; the description says that no Lean, Lake or Python was run locally.

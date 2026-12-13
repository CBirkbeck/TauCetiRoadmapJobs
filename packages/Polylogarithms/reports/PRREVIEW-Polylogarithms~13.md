# Review of Polylogarithms (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 54 lines changed since `010f360`. All of them arrived by the merge of `main`: in the README, five passages where a citation now names its roadmap (§3.2: "K3BlochGroups §3.6's identities and K3BlochGroups §4.21's specialization") or a *Needs:* sentence moves to the end of its paragraph (§§3.5, 3.6, 6.2 and the Chow-family construction of Layer 5), and the generated progress and status files. The folder now differs from `main` only by this pull request's own §3.9, one consumer sentence and one scope sentence, which are unchanged since the previous review. No statement changed and the citations resolve; there are no findings. Two format notes are carried from the previous review; neither blocks, and nothing is left for a human to decide.

## N01 — §3.9's first Check relies on §3.4, which its *Needs:* line does not list

The Check identifies the case `k=1` with genericVectorConfig and `C_m(N)` of §3.4, and the closing sentence of §3.9 refers to §§3.4 and 3.7; the *Needs:* line (line 508) lists only Mathlib. "§3.4 (used by the Checks only)" would record the edge.

## N02 — The Mathlib declarations §3.9 introduces are absent from the supplier contracts

`MvPolynomial.funext`, `CochainComplex.isKProjective_of_projective`, `CochainComplex.IsKProjective.Qh_map_bijective`, `CategoryTheory.ProjectiveResolution` and `groupHomology` are not named under "From Mathlib and Tau Ceti" (line 1534). One sentence there would keep that list complete.

## Previous findings

The previous review (at `010f360`) had no finding (no R item). Its small correction and format notes:

- C01 — repaired: the description now says "#4811 is on `main`, which is merged into this pull request" and that ZagierConjecturePolylogarithms keeps its token "only because #4856, still open, edits that README".
- N01 — not repaired: the *Needs:* line of §3.9 still lists Mathlib only; repeated above as N01.
- N02 — not repaired: the five Mathlib names are still absent from the supplier contracts; repeated above as N02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.2 coordinateRelation, `L₃(R(a,b,c))=0` (its *Needs:* sentence changed) | `(a,b,c)=(0.37,−1.9,2.3)`; `(0.5+0.3i, 1.4−0.2i, −0.7+1.1i)`; `L₃(1)=ζ(3)`, inversion for arguments outside the disc | sum of the 25 terms: `−2.0·10⁻¹⁵` and `7.4·10⁻¹⁵` | true at both points | none |
| §3.2 *Needs:*, K3BlochGroups §3.6 identities | K3BlochGroups §3.6 on main | §3.6: `c=[x]+[1−x]` constant, `⟨x⟩=[x]+[x⁻¹]` a homomorphism of exponent two, so both vanish rationally | supplies the inversion and reflection identities used | none |
| §3.2 *Needs:*, K3BlochGroups §4.21 specialization | K3BlochGroups §4.21 on main | §4.21: `sp₁α−sp₀α` for boundary-zero `α` over `F(t)` spans the reduced relations; `R(tx,ty)` at `t=1,0` | supplies the specialization used by coordinateRelation_specialize | none |
| §6.2 differential of `L₃` (its closing sentence changed by a semicolon) | `z=0.3+0.4i`; `v=1, i, 0.6−0.8i`; central difference `h=10⁻⁵` | numeric `1.5461215970, −1.0043779427, 1.7311753121`; formula `1.5461215970, −1.0043779427, 1.7311753124` | true to ten digits | none |
| §3.5, "the deletion squares use only the inputs listed below" | the paragraph at line 405 | the *Needs:* sentence now closes the paragraph and lists §§3.1, 3.4, the geometric presentation and Plücker identities | the pointer is correct after the move | none |
| §3.6 configurationChainComparison, sentence order | line 437 | "This completes the chain comparison before it enters §3.7" precedes the *Needs:* sentence, which is unchanged | same content | none |

The rows of the previous review for untouched statements stand as in the previous review, of `010f360`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | K3BlochGroups §3.6 | yes, on main | yes | for fields with at least four elements, `[x]+[1-x]` is the constant `c` and `c`, `⟨x⟩` are torsion, so both sums vanish rationally |
| §3.1 | K3BlochGroups §4.21 | yes, on main | yes | `preBloch_rationalSpecialization` over a DVR with residue field of at least four elements, used at degenerate admissible values |
| §5.3 | AlgebraicModuliForArithmeticGeometry §1.6 | yes, on main | yes | projective Chow coefficient scheme over an algebraically closed characteristic-zero field, with closed universal support; no flat family asserted, as §5.3 says |
| §5.3 | MotivesAndAlgebraicCycles §4.8a | yes, on main | yes | relative cycles over a Noetherian base, specialization multiplicities, arbitrary base pullback, admissible Cartier intersection |
| §5.3 | MotivesAndAlgebraicCycles §4.14 | yes, on main | yes | equidimensional cycles `z_equi(T,r)` and transfers |
| §3.2 | K3BlochGroups §3.6 | yes, on main | yes | universal torsion and inversion symbols |
| §3.2 | K3BlochGroups §4.21 | yes, on main | yes | rational-curve presentation by specialization |
| §3.2 | PolylogarithmFunctions (`L₃`, inversion, continuity) | yes, on main | yes | §4.8 |
| §6.2 | PolylogarithmFunctions §§4.5, 4.8, 5.2, 5.4 | yes, on main | yes | general differential, trilogarithm, `L₂=D`, Bloch–Wigner one-form |
| Layer 5 Chow-family construction (sentence order only) | SchemeAndStackFoundations §§5.2–5.3 | yes, on main | yes | §5.2 constructs `Chow.properPushforward`; §5.3 the first Chern class |

- Source locators checked: none new; the changed sentences carry no source locator, and no locator of the seeded sample falls in a changed passage.
- Library declarations opened at the pin: none; the change names no library declaration. `Chow.properPushforward` (line 920) is a name of SchemeAndStackFoundations §5.2, not of a pinned library.
- Cross-roadmap citations resolved: 12 section citations (K3BlochGroups §§3.6, 4.21; AlgebraicModuliForArithmeticGeometry §1.6; MotivesAndAlgebraicCycles §§4.8a, 4.14; PolylogarithmFunctions §§4.5, 4.8, 5.2, 5.4; SchemeAndStackFoundations §§5.2, 5.3; PolylogarithmFunctions §7.2 in the contracts), all on main.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/Polylogarithms/Suggested.lean` (unchanged since `010f360`) gives 8 `sorry` warnings and nothing else.
- Record: against `main` the folder differs by §3.9, one consumer sentence and one scope sentence (27 lines of README); no layer, item or heading removed or retitled; the progress and status files are `main`'s.
- Overlaps: no id this README cites is dropped by an open pull request; the two open pull requests that change this folder merge cleanly with it. The shared new id SmoothRepresentationsOfLocalGroups §SR.5.4 is in another folder, and the description states the renumbering rule.
- Pull request text: the sentences on this folder (the new-units row, the scope sentence under Notes for review, the kept token of ZagierConjecturePolylogarithms) agree with this head.

Overlap check: read ZagierConjecturePolylogarithms, MotivicEtaleKTheory and BorelRegulators (all on main). Decorated flags with their generic complexes and comparison maps: owner Polylogarithms §3.9, ZagierConjecturePolylogarithms owning only the maps from them. The real regulator and its rational injectivity on `K₃`: owner BorelRegulators §2.3, cited by §2.6. Nothing has two owners.

Source independence: changed passages only; 5 passages compared (the changed sentences of §§3.2, 3.5, 3.6, 6.2 and the Chow-family paragraph) with 0 sources, since none carries or changes a source locator and each is bookkeeping in the roadmap's own words; none shared. Largest share G95, 35 of 189 bracketed citations; arrangement not compared, since no layer is added, removed or reordered.

Research link: §3.9 states the generic decorated-flag complexes that Goncharov–Rudenko (2026, §7.1, Theorem 7.1) map to the Bigrassmannian in their proof of Zagier's conjecture on `ζ_F(4)`; the roadmap's headline is Goncharov's weight-three theorem ([G95]). Rests on the README summary and GR §7.1.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

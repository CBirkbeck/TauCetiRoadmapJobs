# Review of LanglandsParametersAndPacketsDictionary (pull request #6318 at 695983c)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The one finding of the previous review (the principal parameter of `GLₙ` called not supercuspidal for every n) is repaired by restricting the sentence to `n ≥ 2`, and the description and the two format notes were taken up; the new agreement Check of §6.2 with GanGrossPrasadUnitaryGroups §3.1 was recomputed and read against that section and holds. There are no small corrections and no format notes; two points remain for the human reviewers, as before.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §4.1 now reads "For `n ≥ 2` the principal parameter is discrete, its centralizer being the centre, but not supercuspidal (for `n = 1` it is the trivial character, which is supercuspidal)".
- C01 — repaired: the description now says that §6.2 and §AL.4.2.5 of #4856 give the same definition of the sign, and that the second to merge adds to §6.2 a sentence citing §AL.4.2.5.
- N01 — repaired: the *Needs:* line of §6.2 now lists "§0.1 (the Artin map, through which `χ_κ` is read on `W_E`)"; §0.1 states the Artin map in every characteristic.
- N02 — repaired: GanGrossPrasadUnitaryGroups §3.1 stands under "Narrower forms" in the Scope section, in the supplier contracts as an agreement Check, and as a Check of §6.2.

## Verified sound

| target | README claim | other side (computed, or text read) | verdict |
|---|---|---|---|
| §4.1, Check on `GLₙ` (changed; R01) | principal parameter not supercuspidal for `n ≥ 2`; supercuspidal for `n = 1` | `n = 1`: trivial on `W_F` and `ν₁` trivial, so trivial character, irreducible 1-dimensional: supercuspidal. `n = 2`: `ν₂` nontrivial on `SL₂(ℂ)`, centralizer the scalars: discrete, not supercuspidal | agrees |
| §6.2, *Needs:* (changed) | `χ_κ` read on `W_E` through the Artin map of §0.1 | §0.1: `‖Art(x)‖ = \|x\|⁻¹` in characteristic 0, and in every characteristic through the Weil–Artin map of Tau Ceti; a character of `Eˣ` gives one of `W_E^ab` | agrees |
| §6.2, new Check (identification) | `C_φ = S_φ`, `A_φ = π₀(S_φ)`, `A_φ/⟨z_φ⟩ = S̄_φ`, sign `(−1)^{N−1}` | GanGrossPrasadUnitaryGroups §3.1 on main: centralizer in the dual `GL_m`, equivalently form-preserving; `A_φ = π₀(C_φ)`, `z_φ = [−Id]`; signs `(−1)^{dim−1}`; `Z(Ĝ)^Γ = {±1}`, so `π₀(S_φ/{±1}) = π₀(S_φ)/⟨[−1]⟩` | agrees |
| §6.2, new Check (`φ_E = M ⊕ M`) | `S_φ = O(2, ℂ)`, `−1 ∈ SO(2, ℂ)`, `S̄_φ` of order 2; with `Σ a_i` trivial | `m₁ = 2`: `det(−1) = (−1)² = 1`; `π₀ = ℤ/2·a₁`, `Σ m_i a_i = 2a₁ = 0`, quotient of order 2; by `a₁`: order 1. Supplier's Check: `C_φ = O₂(ℂ)`, `z_φ = 0`, quotient of order 2 | agrees |
| §6.2, decomposition the Check rests on | `S_ψ ≅ ∏O(m_i) × ∏Sp(2n_j) × ∏GL(p_k)`, basis `a_i` | ggp §4, pp. 13–14 (ggp lines 505–525): same three factors, `A ≅ (ℤ/2)^k`, `a_i` a simple reflection in `O(m_i)` | agrees |
| Scope, "Narrower forms" (changed) | GanGrossPrasadUnitaryGroups §3.1: tempered parameters of unitary groups over local fields of characteristic 0 | that section: E/F quadratic extension of nonarchimedean characteristic-zero local fields or ℂ/ℝ, tempered `φ_V`, `φ_W` | agrees |

The rows for the untouched statements stand as in the previous review, of `a1be041`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5 | on main | yes: closed subgroups, quotients, identity component and component group | citations unchanged; headings read |
| 4.1 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*, *dual-isogenies-and-products*) | on main | yes | unchanged |
| 6.2 | ReductiveGroups §9B.6 | on main | yes: orthogonal groups | unchanged |
| 6.2 | ReductiveGroupsPartII §RG2.5.1 (*galois-action-on-dual-group*, *galoisAction_unitary*) | on main | yes | unchanged |
| 6.2 (Check), Scope, supplier contracts | GanGrossPrasadUnitaryGroups §3.1 | on main | yes: form-preserving centralizer, `A_φ`, `z_φ = [−Id]`, the quotient, the `O₂(ℂ)` Check | new; text read; on main, does not cite this roadmap |

- Source locators checked against the text this round: 1 (ggp §4, pp. 13–14, behind the new Check); the diff adds no source locator. The seeded sample falls in the changed passages at §6.2 only.
- Library declarations: none added or changed by the diff; the Artin-map names of §0.1 stand as verified in the previous review.
- Cross-roadmap citations resolved: the five rows above, at main 05dde72.
- Lean: `Suggested.lean` is unchanged and elaborates with no error and no warning; it declares nothing, so there is nothing for the one-tactic probe or the signature comparison.
- Dependency check: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: run again at this head, all passed; outside the folder the pull request changes only the two supplier READMEs (22 and 69 added lines), unchanged since the previous review.
- Description read against the head: the folder's three files, the two supplier additions, the Lean file declaring nothing and the sentence on §6.2 and §AL.4.2.5 agree with the head; the new agreement Check is covered by the summary's sentence on narrower notions checked against the definitions.

Overlap check: read LocalLanglandsCorrespondenceForG2, EndoscopicTransferAndUnitaryTraceComparison, TwistedAutomorphicDescents and GanGrossPrasadUnitaryGroups on main, as in the previous review; the change bears on GanGrossPrasadUnitaryGroups §3.1 only, which uses the unitary centralizer for tempered parameters in characteristic 0 and is now cited as a narrower form; the general definition is this roadmap's. The sign of a conjugate self-dual representation is shared with §AL.4.2.5 of #4856 (not on main), as the description now states. Nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source (the new Check and the decomposition of §6.2 with ggp §4, pp. 13–14) and with GanGrossPrasadUnitaryGroups §3.1, none shared; largest share kaletha-rigid, about 42 of 165 source mentions; contents compared with kaletha-rigid in the previous review: independent (the diff adds, removes and reorders no layer).

Research link: the vocabulary is that of Kaletha's rigid inner forms (2016) and rigid inner forms vs isocrystals (2018), Kottwitz's B(G) (2014), Gan–Gross–Prasad (2012) and the endoscopic classifications of Arthur (2013) and Mok (2015); the README names Hansen–Kaletha–Weinstein (2022), Lust–Stevens (2020) and Jiang–Zhang (2020) as results later roadmaps would state with it. Rests on the README and the sources read.

## Not verifiable

- Borel, *Automorphic L-functions*: cited by section, no text available (as in the previous review; untouched by this change).
- Arthur, *The endoscopic classification*, §1.4 of the monograph: not read; the locators into the outline were (untouched by this change).
- #3027: its §9D.10 was not read again; the two adders of that id are as recorded (D01).

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the left kernel of the pairing on H¹(u→W, Z→G) is trivial for every local field; it should be trivial for p-adic F or tori, and over ℝ equal to the image of H¹(ℝ, G_sc), as for SU(2) with Z = 1; affects a stated result.
- **Error** in kaletha-rigid-isocrystals at §4, p. 13: the source says the quotient of S_φ by the image of [S_φ ∩ Ĝ_sc]° differs from S_φ/[S_φ ∩ Ĝ_der]° when Z(G) is disconnected; it should be that they coincide, the two identity components having the same image; affects nothing.

## For the human reviewers

- ReductiveGroups §9D.10 (added here) states over any field what EndoscopicTransferAndUnitaryTraceComparison §1.6 on main states in characteristic 0 (classes in `H¹(F, G_ad)`, the quasi-split inner form); this README's Scope section calls §1.6 a special case.
- §6.2 here and §AL.4.2.5 of the open #4856 both define the sign of a conjugate self-dual representation (same conditions, after Gan–Gross–Prasad §3); which text keeps the definition after both merge is a decision between the two pull requests.

# Review of ArithmeticGaloisDuality (pull request #9832 at 149600b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 216 changed lines since `8c4420f`. Possibly out of scope: §R02.4.10 is stated by no source in this form (an existence statement beside Milne's Proposition II.2.6); a maintainer has already ruled the pull request in scope. The four findings of the previous review are repaired: §R02.4.10 now holds for every open curve, with the divisor term in the degree, in this roadmap's fibre convention; its clause (a) is derived from the Frobenius fibre sequence it cites; the étale Godement cochains are cited; the false Check is corrected. I recomputed the cochain identity of (b), the degree on `H¹(C̄)` and every Check, and found no error. Accepted, with one small correction and two format notes, none blocking; the scope question stays with a human.

## C01 — The description says nothing else changes in this folder, but the change also adds list lines

The description reads "new sections at the end of a layer, cited from this roadmap; … nothing else in those folders changes". In `TauCetiRoadmap/ArithmeticGaloisDuality/README.md` the change also adds two bullets to Layer R02.4's Dependencies (lines 4713–4718), one entry under `### From Tau Ceti (pinned)` (lines 8248–8255) and two under `### From further roadmaps` (lines 8361–8373). A reader of the description would not expect the supplier contracts to have grown. Text that would be right: "new sections at the end of a layer, with the entries for their inputs in the layer's Dependencies and in the supplier contracts".

## N01 — Two supplier sections of §R02.4.10 are cited by layer and description, not by id

The `*Needs:*` line of §R02.4.10 (lines 4644–4647), the Dependencies bullet (lines 4715–4718) and the contract entry (lines 8361–8368) cite "GaloisActionOnEtaleCohomology Layer 2 (its section on the Frobenius fibre sequence over a finite field)" and "SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site)". Both sections exist only at the heads of open revisions (§2.7 in #8864, §2.28 in #7685), which the description's dependency list and merge order name, so the wording is the workable one today. Once they are on main, the ids would let a reader and the schedule find the one section instead of the whole layer.

## N02 — Untouched text: the tower comparison names still omit their namespace

In `TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, lines 4820–4821, 4843, 8055–8056 and 8306, `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` are declared under `TauCeti.CompactCoefficients` (`TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`). Inherited; it belongs to a separate change.

## Verified sound

Previous findings, at this head:
- R01 (§R02.4.10 restricted to `ℙ¹` minus points, consumer's sign): repaired. The hypothesis `H¹(U_k̄, 𝔾_m) = 0` is gone (line 4558: "Let `X` be a smooth, projective, geometrically connected curve"); `deg̅(D, v) = ord(v) − deg D` (line 4615) handles `Pic(U_k̄) ≠ 0`; the fibre is "those of the Conventions (*Compact support*)" (line 4562). The statement still asserts existence only (line 4592); that is the scope question below, not an error.
- R02 (clause (a) a second statement of the Frobenius fibre sequence): repaired. (a) is now "`h/n` is a quasi-isomorphism" (line 4580), derived by the five lemma from the cited section.
- R03 (Godement complexes unowned): repaired; line 4571 and the `*Needs:*` line cite the section, which exists at the head of #7685.
- R04 (false Check): repaired; line 4666 reads "(b) excludes it: … `tr(cup_3(∂u)) = 1/3`, where `tr′` gives `−1/3 = 2/3`".
- C01 repaired (lines 4500–4504 state Milne's generality); C02 repaired (§R02.4.9 left the `*Needs:*` line); C03 repaired (the list lines of this review's C01); C04 repaired (line 4652: "`T = (1/T)⁻¹` at `∞`, of order `−1`"); C05 moot (the section is now general); N01 not repaired, untouched text, carried as N02.

| Statement | Instances tried | Computed: one side | Computed: other side | Result | Change |
|---|---|---|---|---|---|
| R02.4.10, `h` is a chain map | fibre `(dx, −f(x) − dy)`, `f = 1 − φ` | `d(x_k̄, 0) = (dx_k̄, −(1 − φ)x_k̄)` | `φ x_k̄ = x_k̄`, so `(dx_k̄, 0) = h(dx)` | holds | none |
| R02.4.10, `H²(C̄) = 0` and `H¹(C̄)` | divisor complex `K̄^× → Div(U_k̄)` | `d(f) = (div f, f⁻¹)`; `H¹ = (Div ⊕ ∏ units)/(div f, f⁻¹)` | `Pic(U_k̄) → ⊕H¹ = 0 → H²(C̄) → H²(U_k̄, 𝔾_m) = 0` | as stated | none |
| R02.4.10, `deg̅` well defined | relation `(div_U f, f⁻¹)` | `ord(f⁻¹) − deg div_U f = −deg div_X f` | `0` | holds | none |
| R02.4.10, `deg̅` on local units | `u_i ∈ K̂_i^×`, `deg(x_i)` geometric points | `ord(u_k̄) = Σ deg(x_i)·ord_i(u_i)` | formula of (b) | agree | none |
| R02.4.10 (b), cochain identity | `a = (a₁, a₂)`, `d(u₁, u₂) = (du₁, −n u₁ − du₂)` | `n(a₁, −u₁) + (0, z) = (n a₁, z − n u₁)` | `d(−a₂, −u₂) = (n a₁, h(a₂) + du₂) = (n a₁, z − n u₁)` | `δ_h[z] = −n t`, `w(t) = deg[z]/n` | none |
| R02.4.10 (b), `deg` kills `H²_c` | Hochschild–Serre for `H²(U, 𝔾_m)` | pieces `E^{2,0}` quotient, `E^{1,1}` subgroup, `E^{0,2} = 0`; all torsion | target `ℤ` torsion-free | vanishes | none |
| R02.4.10 (b), `n = 1` and `n = p` | any `u` | `cup_1 = 0`, value `0 mod ℤ` | (a) uses only that reduction mod `n` is torsion | consistent; no condition on `p` | none |
| R02.4.10 (c) and second Check | degrees 2, 3; orders `−1`, `1` | `2·(−1) + 3·1 = 1` | `tr = 1/n` on a class with `n·cup_n = 0` | holds | none |
| R02.4.10 first Check | `𝔾_m`, `(T, T)` and `(T, 1)`, `n = 6` | `1 + (−1) = 0`, `∂ = 0` | `(T, 1)`: total `1`, trace `1/6` | holds | none |
| R02.4.10 elliptic Check | `E ∖ {O}`, `P` of order `m`, `div f = m[P] − m[O]` | orders alone: `ord_O(f⁻¹) = m` | `deg̅ = m − m = 0`; `deg̅([P], 1) = −1`; `[P] ↦ P − O ≠ 0` in `Pic(U_k̄)` | Check true | none |
| R02.4.10 last Check | `𝔾_m`, `n = 3`, `u = (T, 1)` | (b) asks `1/3` | `+deg` extension gives `−1/3 = 2/3` | (b) excludes it | none |
| R02.4.10 convention remark | `Φ(x, y) = (x, −y)` | `Φ(dx, −fx − dy) = (dx, fx + dy)` | `d′(x, −y) = (dx, fx + dy)`; `(0, y) ↦ (0, −y)` | isomorphism, as stated | none |
| R02.4.9 (text unchanged but for the source sentence) | `𝔾_m/𝔽_3`, `ℓ = 2`; `𝔾_m/𝔽_5`, `ℓ = 3` | `(ℤ/2(−1))_φ = ℤ/2`; `(ℤ/3)/(1 − 2) = 0` | `μ_2(𝔽_3) = {±1}`; `μ_3(𝔽_5) = 1` | orders agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R02.4.9 | EtaleCohomologyFoundations §0.11 | yes | yes | curve duality, finite Tor amplitude |
| R02.4.9 | EtaleCohomologyFoundations §F.0.1 | yes | yes | finite locally constant sheaves |
| R02.4.9 | EtaleCohomologyFoundations §F.2.5 | yes | yes | compact support, field-extension exchange |
| R02.4.9 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness, `affineArtinVanishing` |
| R02.4.9 | EtaleCohomologyFoundations §F.3.0 | yes | yes | vanishing above `2 dim` |
| R02.4.9 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_galois_comparison`, `hochschildSerre_galois_covering` |
| R02.4.10 | GaloisActionOnEtaleCohomology Layer 2 (Frobenius fibre sequence) | at the head of #8864 (§2.7), not on main | yes | (a): every abelian sheaf after derived reduction mod `m`, qcqs over a finite field; declared dependency |
| R02.4.10 | SchemeAndStackFoundations Layer 2 (Godement cochains on the small étale site) | at the head of #7685 (§2.28), not on main | yes | strict functoriality stated; degreewise exactness from sections being products of stalks; named in the merge order |
| R02.4.10 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` |
| R02.4.10 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_cohomology_limits`, `hochschildSerre_galois_covering` |
| R02.4.10 | SchemeAndStackFoundations §2.16 | yes | yes | `curve_Gm_cohomology`, degree sequence, Stacks 59.68.1–59.68.4 |

- Source locators checked: Stacks Theorem 59.68.1 (03RI), Lemmas 59.68.3 (03RK), 59.68.4 (03RL) (`StacksProject` lines 5064, 5109, 5114), Lemma 59.57.6 (0DV3, line 4191); Milne *ADT* II Proposition 2.6, Theorem 3.1, Corollary 3.3 (`MilneADT` lines 6257, 6539, 6564). The Stacks locators of line 4610 are those SchemeAndStackFoundations §2.16 already gives.
- Library declarations opened at the Tau Ceti pin: `galoisGroupEquivZHat` (`TauCeti/FieldTheory/Finite/GaloisZHat.lean`), `h1AddEquivCoinvariants`, `cohomologicalDimension_eq_one`, `subsingleton_continuousCohomology_two_of_isAddTorsion` (`.../Profinite/ZHat/`), `isAddTorsion_continuousCohomology` (`.../ContCohomology/Torsion.lean`).
- Added list lines read: 4713–4718, 8248–8255, 8361–8373; each names only inputs of the two new sections and matches their `*Needs:*` lines; no statement, instruction or gap.
- Dependency check, my run: `depcheck: 168 roadmaps, 1159 edges, 0 problem(s)`. Section check, my run: `sections: 0 finding(s) against 8c4420fa5c26`. Neither GaloisActionOnEtaleCohomology nor SchemeAndStackFoundations, on main or at those heads, cites this roadmap.
- `Suggested.lean` and `metadata.toml` are identical to the merge base (`core = true`); the worker's targeted build passed at this head; I did not elaborate again. No headline is added, so the Lean file owes nothing new.
- Fingerprints: 16 units of Layer R02.4 recorded `editorial`; each changes only through the two new Dependencies bullets, which concern the new sections alone. Correct.
- Record: 216 insertions, 0 deletions; no layer or item removed or renumbered. Outside the folder only the pull request's own folders and its record file. Seeded sample: none of its targets lies in the changed text.
- Downstream use: AbelianDualityOnTori §2.14 uses §R02.4.9 for `U_p`, 5 clauses, all provided as tabled; its §3.11 (e) uses §R02.4.10 for `U = U_p` (points `0`, `∞` of degree 1 → hypothesis `r ≥ 1`; cochains → SchemeAndStackFoundations Godement section; fibre sequence → GaloisActionOnEtaleCohomology).
- Filed text: none found.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, InverseGaloisAndArithmeticFundamentalGroups; nothing shared with the added sections. #3027 also edits this README with a textual conflict; the description states the rebase rule.

Source independence: changed passages only; 6 passages compared with 2 sources (Milne *ADT* II §§2–3; Stacks §§59.57, 59.68), none shared; no layer added, removed or reordered.

Research link: §R02.4.9 is the function-field case of Milne's duality for curves over finite fields (*ADT* II, Theorem 3.1, Corollary 3.3); §R02.4.10 is a trace on Milne's `H³_c(U, 𝔾_m)` (II, Proposition 2.6). AbelianDualityOnTori uses both toward Birch–Swinnerton-Dyer over function fields. Rests on the README and Milne's text.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test is in doubt for one added target. §R02.4.10 (an additive trace on `H³_c(U, 𝔾_m)` with prescribed values on cup products of local units) is stated in this form by no source; the README says it asserts existence only, beside Milne, *ADT* (Academic Press 1986; second edition BookSurge 2006), II, Proposition 2.6. §R02.4.9 is Milne II, 3.1 and 3.3. No source is by `CBirkbeck`. A maintainer has ruled this pull request in scope.

## Not verifiable

- none: every locator of the changed text was read.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- Scope: §R02.4.10 (`TauCetiRoadmap/ArithmeticGaloisDuality/README.md`, lines 4556–4667) is an existence statement no source states in this form; Milne *ADT* II, Proposition 2.6 proves `H³_c(U, 𝔾_m) ≅ ℚ/ℤ`. The pull request is already ruled in scope.
- Order: §R02.4.10 rests on sections that exist only at the heads of #8864 and #7685; this folder should merge after both.

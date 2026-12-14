# Review of AlgebraicModuliForArithmeticGeometryPartII (pull request #3027 at 96d16ca)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 README lines changed since `9b33c79`: the three statements that were still asked of suppliers are now derived in this roadmap (finite-point detection of relative numerical triviality in §1.3, the nef-and-big criterion on projective schemes in §1.6 from §§1.7 (ii) and 1.7a, independence of exceptional divisors in §5.9 from the negativity lemma), and the Picard citation follows the supplier's section to §7.10.6. Each new route was recomputed and its locators read (Kleiman Theorem 6.3 (g), Stacks 054R and 04KT, BMP23 Lemma 2.16, DW22 Lemma 2.15); §1.6 now rests on §1.7, and §1.7 no longer on §1.6, so there is no cycle. Accepted; two small corrections (a description sentence the head contradicts; the negativity lemma is used but not set out as a statement) and two format notes, none blocking; one question of placement remains for the human reviewers.

## C01 — The description still says three supplier contracts are those of `main`

The description's paragraph on this roadmap ends "its three other supplier contracts are those of `main`". At this head `## Exact supplier contracts` has none of them: the three paragraphs are removed and their statements are in §§1.3, 1.6 and 5.9. A reader of the description would look for contracts that are no longer there, and is not told that three sections gained statements.

Text that would be right: "Its §1.6 derives the nef-and-big criterion on projective integral schemes from §§1.7 (ii) and 1.7a and the comparison of section growth along a proper birational morphism from the first part's §§1.5 and 2.3; §1.3 proves that finitely many points detect relative numerical triviality, and §5.9 the independence of exceptional divisors from the negativity lemma. `main` has a supplier contract for each of the four; none remains."

## C02 — §5.9 uses the negativity lemma without stating it, and its *Needs:* line omits the surface input of that lemma

The new sentence of §5.9 (line 1125) proves the independence of exceptional divisors by "the negativity lemma" with two locators, and no roadmap on main or in this pull request states that lemma. An implementer of §5.9 therefore has to prove it inside this target, and the `*Needs:*` line (line 1137) does not show what that costs: both cited proofs reduce to surfaces by hypersurface sections and conclude there (BMP23 line 723, by the surface case; DW22 lines 319–321, by the Hodge index theorem on excellent surfaces), which is the negative definiteness of SchemeAndStackFoundations §5.9; the line cites only §§4.9–4.12 and 5.2 of that roadmap, although the Layer 5 Dependencies still list §5.9.

The smallest change: set the lemma out in §5.9 as a statement with its hypotheses ("for a projective birational morphism π : X → Y of normal integral schemes of finite type over a field and a ℚ-Cartier ℚ-divisor Γ on X with −Γ π-nef, Γ is effective if and only if π_*Γ is"), and add SchemeAndStackFoundations §5.9 to the `*Needs:*` line for its surface case.

## N01 — The proper case of the §1.6 route still takes a degree bound from an ample A

The projective case is now written with a very ample A and with Serre vanishing for the section on H. In the dévissage step further down the same paragraph (line 319), "for A ample on W′" is followed by a growth bound from `hilbertPolynomial`, which AlgebraicModuliForArithmeticGeometry §1.5 states for very ample sheaves. Would "A very ample" there be worth the word?

## N02 — Locators that are line numbers of a text extraction

"BMP23 line 825" in §1.3 (line 236) and "WIT22 line 319", "KEE99 line 46" in §1.6 (line 308), in paragraphs this change touches, and some eighty more through the README, name places a reader of the published texts cannot find. The new citations of this change give theorem numbers and printed pages only; the same form would serve for the others.

## Previous findings

- The previous report (of `9b33c79`) had no finding (no R-numbered point).
- Its C01 — repaired: `## Exact supplier contracts` has no contract left; the statements are in §1.3 (line 236), §1.6 (lines 308 and 319) and §5.9 (line 1125). See C02 for the lemma §5.9 now uses.
- Its C02 — repaired: the section is §7.10.6 at this head, after main's §7.10.3; the six citations here follow it, and the description names the remaining conflict with #4856 at §§7.10.4–7.10.5.
- Its N01 — partly repaired: the projective case has "a very ample A" and cites §2.6 for the section on H; the dévissage step is unchanged (N01 above).
- Its N02 — not repaired: lines 236 and 308 keep the extraction line numbers (N02 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.3: finitely many points s₁, …, s_n detect L ≡_f 0 by curve degrees | Two disjoint lines over k, L = (1, −1); P¹_R over a DVR; blow-up of P¹_R at a closed point of the special fibre, L = O(E) | Lines: degree 1 on a curve, not ≡ 0, though χ(L^p(n)) = 2n + 2 = χ(O(n)). P¹_R: V′ = S, η alone, degree d on both fibres. Blow-up: degree 0 on X_η, −1 on E; U = {η}, second point s needed | holds; the induction step and the component-wise test are both used | none |
| §1.3 route: χ(L^p(n)) = χ(O(n)) on each `Z_{i,ū}` | Z integral projective over an algebraically closed field (KLE05 Theorem 6.3 (g) requires X irreducible) | `Z_{i,ū}` geometrically integral by the choice of K′ (Stacks 054R, 04KT) and spreading; the reducible fibre is never tested as a whole | hypothesis of 6.3 (g) met | none |
| §1.6, projective case: nef L is big iff (L^n·V) > 0 | P¹×P¹ with A = O(1,1): L = O(1,0), L = O(1,1); P¹ with L = O(d), A = O(1); n = 0 | O(1,0): P(q) = 2(q + 1), q²-coefficient 0 = (L²); h⁰(L^m) = m + 1, not big. O(1,1): P(q) = 2(q + 1)², c = 1 gives (L²) = 2 ≥ c·2!. P¹: dkq + 1 ≥ (dq + 1)k + 1 − k, equality with C = 1. n = 0: both sides hold | holds in both directions | none |
| §1.6 route: Σ_j h⁰(H, (L^{kq} ⊗ A^j)|_H) ≤ C·k^n·q^{n−1} | general n, b fixed by L | k terms, each ≤ C₀·(bkq + k)^{n−1}; sum ≤ C₀(b + 1)^{n−1}·k^n·q^{n−1}; b independent of k and q | holds | none |
| §1.6 ↔ §1.7 order | *Needs:* lines 321 and 375 | §1.6 needs §1.7 (ii) and §1.7a; §1.7 needs §§0.2, 0.7, 1.1, 1.3–1.5 and no §1.6; §1.7a needs no section of this roadmap | no cycle | none |
| §5.9: exceptional ℚ-combination E with (E·C) = 0 on all contracted curves is 0 | Bl_p P², E = a·e; minimal resolution of an A₂ point; a fibre of P¹×P¹ → P¹ (not birational) | Blow-up: (E·e) = −a, so a = 0. A₂: matrix [[−2, 1], [1, −2]], determinant 3, only the zero combination. Fibre: degree 0 on contracted curves, nonzero, so birationality is used | holds; BMP23 Lemma 2.16 applied to E and −E with π_*E = 0 | C02 |
| §§2.1, 2.5: AlgebraicModuliForArithmeticGeometry §7.10.6 | nodal cubic over P¹ as in the previous review | the section's text is that of the former §7.10.3, under the new number; P = G_m × ℤ | holds | none |

The rows for the untouched statements stand as in the previous review, of `9b33c79`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | SchemeAndStackFoundations §4.12 | yes, on main | yes: `chow_lemma` (X′ projective over Noetherian S for proper X) and `generic_flatness` | |
| §1.3 | SchemeAndStackFoundations §0.8 | yes, on main | yes: `generic_fibre_spreading`, geometrically integral generic fibre over an integral base gives the same over a dense open | finite presentation holds, S Noetherian |
| §1.3 | AlgebraicModuliForArithmeticGeometry §1.5 (`familyHilbertPolynomials`) | yes, on main and at this head | yes: for S-flat F the Hilbert polynomial is locally constant on S | applied to L^p on Z_i over V′ |
| §1.6 | SchemeAndStackFoundations §5.3 | yes, on main | yes: `inter_additive`, `inter_comm`, `proper_pushforward` give the binomial expansion of P(q) | |
| §1.6 | SchemeAndStackFoundations §2.6 (`ample_serre_vanishing`) | yes, on main | yes: a section of `(A^b ⊗ L⁻¹)|_H` nonzero at one closed point in the closure of each associated point | works over finite fields |
| §1.6 | AlgebraicModuliForArithmeticGeometry §1.5 (`hilbertPolynomial`), §2.3; SchemeAndStackFoundations §§4.12, 5.2 | yes, on main | yes | citations unchanged |
| §1.6 | CyclotomicClassGroupsAndStickelberger §4.3 (through §1.7a) | yes, on main, earlier in the merge order | yes: numerical intersection and positivity for ample sheaves | |
| §1.7 | SchemeAndStackFoundations §§5.2–5.3 | yes, on main | yes: the degree of c₁(L₁) ∩ ⋯ ∩ c₁(L_d) ∩ [V], which replaces "as in §1.6" | |
| §5.9 | SchemeAndStackFoundations §§4.9–4.12 and 5.2 | yes, on main | yes for degrees and Chow's lemma; the surface case of the negativity lemma is §5.9 there, not listed | C02 |
| §1.6 | JacobianChallenge Layer B | yes, on main (§§B.1–B.4) | yes: coherent cohomology of a proper scheme over a field and finite-dimensional h⁰, used for the growth of sections | citation unchanged |
| §1.7 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, on main, earlier in the merge order | yes: the numerical intersection of L₁, …, L_d along a closed Z of dimension ≤ d on a proper k-scheme, as an Euler-polynomial coefficient | citation unchanged |
| §1.7 | StableReduction Layer 2 | yes, on main (§§2.5–2.7) | yes: relative ampleness (§2.5) and openness of the fibrewise ample locus on a proper finitely presented family (§2.7) | citation unchanged |
| §1.7 | SchemeAndStackFoundations §§4.12 and 4.15 | yes, on main | yes: Chow's lemma; `spaceNakaiMoishezon` on proper algebraic spaces over an algebraically closed field, which (i) extends | citation unchanged |
| §2.1 | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1–7.6.1a and 7.10.6 | yes; §§7.3–7.6.1a on main, §7.10.6 at this head | yes: Picard stack carriers, relative classes and rigidified representatives, representability of the relative Picard sheaf | §7.10.6 renumbered from §7.10.3 |
| §2.1 | JacobianChallenge Layer D | yes, on main (§§D.1–D.4) | yes: the fppf Picard sheaf (§D.1) and projective Picard representability (§D.4) | citation unchanged |
| §2.1 | SchemeAndStackFoundations §§4.9–4.12, 1.1–1.11 and 1.14a | yes, on main | yes: Stein factorisation, Chow's lemma, descent and algebraic spaces, Artin's bootstrap | citation unchanged |
| §2.1 | ComplexComparisonPartII §§C3.2d.2–C3.2e | yes, on main and at this head | yes: representability of the relative Picard sheaf in the flat case, separatedness, torsion components | citation unchanged |
| §2.5 | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1–7.6.1a and 7.10.6 | yes; §7.10.6 at this head | yes, as for §2.1 | §7.10.6 renumbered from §7.10.3 |
| §2.5 | ComplexComparisonPartII §§C3.2d.2–C3.2e | yes, on main and at this head | yes: §C3.2e `picardTorsionComponent`, Pic^τ open and closed of finite type for projective flat families with geometrically integral fibres | citation unchanged; the proper case over a field is proved in §2.5 |
| §5.5 | SchemeAndStackFoundations §§5.2–5.3, 5.9–5.10 | yes, on main | yes: proper pushforward, first Chern class and its multilinearity; the surface pairing and Hodge index | citation unchanged |
| §5.9 | ResolutionOfSingularitiesCharacteristicZero §7.8 | yes, on main | yes: projective birational regular resolutions of generically reduced finite-type schemes over a characteristic-zero field, giving common smooth dominations | citation unchanged; complex route only |
| Layer 1 Dependencies | SchemeAndStackFoundations §§0.8, 2.1–2.2, 2.6, 2.11, 2.15, 4.12, 4.15 and 5.2–5.3 | yes, on main | yes: each heading present with the subject used; §0.8 is the new entry, for §1.3 | |
| Layer 1 Dependencies | EtaleCohomologyFoundations §F.3 | yes, on main and at this head | yes: finiteness of étale cohomology, which bounds `H²_ét(X, μ_ℓ)` in §1.2 | citation unchanged |
| Layer 1 Dependencies | AlgebraicModuliForArithmeticGeometry §§1.5, 1.6 and 2.3 | yes, on main and at this head | yes: Hilbert polynomials, numerical boundedness, coherent dévissage | |
| Layer 1 Dependencies | CyclotomicClassGroupsAndStickelberger §4.3; StableReduction Layer 2 | yes, on main | yes, as for §1.7 | |
| Layer 2 Dependencies | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6 and 7.10.6 | yes; §7.10.6 at this head | yes, as for §2.1 | §7.10.6 renumbered from §7.10.3 |
| Layer 2 Dependencies | JacobianChallenge Layer D; ComplexComparisonPartII §§C3.2d–C3.2f; AlgebraicVectorBundles L0A–L0C and L1A–L1B; SchemeAndStackFoundations §§2.1–2.2, 2.10–2.11, 2.15, 2.22, 3.5 and 4.9 | yes, on main (AlgebraicVectorBundles resolves the labels L0A–L2B in its README) | yes | citations unchanged |
| Layer 5 Dependencies | StableReduction Layer 2; AlgebraicModuliForArithmeticGeometry §§7.3 and 1.6; SchemeAndStackFoundations §§4.10, 4.12, 5.2–5.3 and 5.9; ResolutionOfSingularitiesCharacteristicZero §7.8 | yes, on main | yes: openness of fibrewise ampleness, infinitesimal lifting, Grothendieck existence, Chow's lemma, degrees, the surface pairing, resolutions | "its exceptional-degree extension" removed |

- Folder against `9b33c79`: `README.md` only, 22 insertions and 28 deletions; `Suggested.lean` unchanged; no heading, id or Lean declaration removed; no `gap:` or "must provide" left in the README.
- Source locators checked against the text: 5 (KLE05 Theorem 6.3 (g), pp. 52–53, KLE05 lines 2498–2510; Stacks Lemma 33.8.16, tag 054R, STACKS line 868; Lemma 33.6.11, tag 04KT, STACKS line 333; BMP23 Lemma 2.16, p. 16, BMP23 line 717; DW22 Lemma 2.15, p. 8, DW22 line 315). CT20 Lemma 2.6 (CT20 line 394) read for nefness over closed points. No target of the seeded sample lies in a changed passage; §0.6, which the new route of §1.3 uses, states the pullback equivalence over a Noetherian base.
- Library declarations opened at the pin: none new; the change cites no library declaration that the previous review had not opened.
- Cross-roadmap citations resolved: 28 (the table above).
- Automatic checks: all passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 24 roadmaps, 106 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 19 `sorry` warnings and nothing else; no `set_option`; the file did not change, so the 33 elaborated signatures stand.
- Outside the folder: every file the pull request changes lies under `TauCetiRoadmap/`, in the folders and family indexes that are its own; the head merges with main without conflict.
- Title and description, read in full on the pull request: one sentence contradicted (C01); the sentences on §7.10.6, §§1.6a and 1.7a, and "None of Part II's sections is removed or renumbered" agree with this head.

Overlap check: read MultiplierIdealsOfPairsAndPointSeparation (this head), DynamicalDegreesOfRationalMaps and LogCalabiYauPairs (main); nothing shared. The first two cite §1.6 here for the nef-and-big criterion, whose statement is unchanged; no roadmap on main states the negativity lemma or the finite-point detection.

Source independence: changed passages only; 3 passages (the routes of §§1.3, 1.6 and the new sentences of §5.9) compared with 4 sources (KLE05 §6, STACKS, BMP23 §2.3, DW22 §2.4), none shared beyond the statements' forced terms; largest share KOL97 in Layer 6 (SCH23 over the whole README), as in the previous review; no layer was added, removed or reordered since `9b33c79`, so the arrangement was not compared again.

Research link: Layer 6 states Kollár's algebraic form (KOL97, 1997, §§5–7) of the Angehrn–Siu theorem (AS95, 1995) on separation of points by adjoint bundles, an effective result toward Fujita's conjecture; Layers 2–4 give Schröer's descent (SCH23, 2023); Layers 1 and 5 feed the mixed-characteristic MMP (BMP23, HW23). Rests on the README and AS95 line 60.

## Not verifiable

- Tanaka's surface lemma and Kollár's Hodge index theorem for excellent surfaces, on which the two cited proofs of the negativity lemma end (BMP23 line 723; DW22 line 319): not held; only the statements of BMP23 Lemma 2.16 and DW22 Lemma 2.15 and the shape of their proofs were read.
- Stacks Proposition 99.9.4 (0D01) and Remark 99.7.10 (0CZV), cited in §4.7 (unchanged text): not read in this round.
- LAZ04-II 9.4.17, cited beside KOL97 in §6.3: settled as uncertified, not read.

## Source issues

- none

## For the human reviewers

- Layer 6 (pairs, multiplier ideals of pairs, Angehrn–Siu over ℂ; README from line 1154) joins a roadmap titled for numerical Picard groups and contraction descent; the family roadmap that held this material now cites it here. Whether it belongs here or in a further Part is yours to decide.
- The two recorded decisions for this pull request name no section of this folder; nothing here was settled by them.
- The pull request's branch has moved to `3359c94` since this head; this folder and AlgebraicModuliForArithmeticGeometry are identical at the two heads.

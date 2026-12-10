# Review of AutomorphicCongruences (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `e63e000`. The change closes the `p = 3` Paškūnas freeness gap by citing the new section PadicLocalLanglandsForGL2Qp §6.12. I checked §6.12 against Paškūnas 2016 §2.3, Nakamura's Theorem 4.7 and Fouquet–Wan's remark after their Theorem 3.6, and checked that (N3) and (N4), and the Fouquet–Wan local hypotheses with (N3), imply its residual hypothesis at `p = 3`. There are no findings. There are three small corrections: two sentences identify the fixed-determinant statement of §6.12 with Nakamura's free-determinant theorem; one supplier sentence calls `M(Θ)` a patched module; and twenty supplier gaps inherited from `main` are still declared. There are no format notes and nothing is left for the human reviewers to decide.

## C01 — Sections 3.5 and 3.8 say that §6.12 is the freeness of Nakamura's Theorem 4.7, but §6.12 states it only with the determinant fixed

A reader implementing §3.8 at `p = 3` will look in §6.12 for the module over the full local deformation ring `R_ρ̄` that Nakamura's Corollary 4.8 uses. They will find only the module over `R^ψ_ρ̄`, the quotient with determinant `ψε`.

Nakamura's Theorem 4.7 (p. 67) is stated over `R_p`, the deformation ring of `ρ̄_p` with no condition on the determinant. Its proof says that Paškūnas 2015 Corollary 6.5 is the fixed-determinant case, and that the general case follows from it by a twisting argument. PadicLocalLanglandsForGL2Qp §6.12 is stated over `R^ψ_ρ̄`, with `P̃` in `C_{G,ψ}(O)`, so its type rings have Krull dimension 2. Nakamura's free-determinant type ring has dimension 3: for odd `p` the trivial character of `G_{ℚ_p}` deforms over `O[[x, y]]`, the type fixes only the inertial variable, and so `R^⋄_p(k, τ) ≅ R^{ψ,⋄}(k, τ) ⊗̂ O[[y]]`. The step between the two statements is the determinant splitting of PadicLocalLanglandsForGL2Qp §5.8(iii), which that section proves at `p = 3` as well, and §3.7 already cites it.

The smallest change: in §3.8, line 1299, write "At p = 3 the fixed-determinant input of Nakamura Theorem 4.7 (Paškūnas 2015 Corollary 6.5 when p ≥ 5) is PadicLocalLanglandsForGL2Qp §6.12, and the passage to the ring with free determinant uses the splitting of §5.8(iii)". Add §5.8 to the `*Needs:*` line of §3.8 (line 1311), and qualify the same way the sentence in §3.5 (line 1214) and the words "as used in Nakamura Theorem 4.7" in the import paragraph (line 2349).

## C02 — The import paragraph calls `M(Θ)` "the patched module", but the `M(Θ)` of §6.12 is built from the projective envelope

The supplier keeps the name "patched module" for the module `M_∞` of the arithmetic-action deductions (its §§6.3 and 6.5), which carries global hypotheses. The sentence therefore points a reader at the wrong input. In the import paragraph of the supplier contracts (line 2349), "the freeness of the patched module M(Θ)" describes §6.12, which defines `M(Θ) = Hom^cont_{O[[K]]}(P̃, Θ^d)^d` from Paškūnas's projective envelope, as Paškūnas 2016 does on p. 20. Write "the module `M(Θ) = Hom^cont_{O[[K]]}(P̃, Θ^d)^d` of §6.12" instead.

## C03 — Twenty supplier gaps inherited from `main` are still declared

Each one leaves a statement that this roadmap uses with no owner. The gaps are `gap:divisorial-char-ideal`, `gap:unitary-ordinary-igusa`, `gap:unitary-galois-imaginary-quadratic`, `gap:katz-ht93-normalization`, `gap:hecke-l-values-mod-p`, `gap:hida-rankin-selberg-cm`, `gap:cm-congruence-katz-integral`, `gap:anticyclotomic-rankin-selberg`, `gap:anticyclotomic-nonvanishing-mod-p`, `gap:vatsal-theta-mu`, `gap:hilbert-cm-unit-congruence`, `gap:bianchi-p-irregular-l-functions`, `gap:hilbert-hida-odd-degree`, `gap:msd-neron-periods`, `gap:kato-neron-saturated-comparison`, `gap:rubin-imaginary-quadratic`, `gap:fujiwara-minimal`, `gap:minimal-lift-base-change`, `gap:fw-zeta-local-descent` and `gap:gl2-essential-vectors`. Their contracts are in the supplier contracts at lines 2247–2353. This change adds none and removes one. For each, the repair is the same: state it in the named supplier as a new section at the end of the layer the contract names, and cite that section; or state it in this roadmap if it is special to it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| PadicLocalLanglandsForGL2Qp §6.12, as cited by §3.7 at `p = 3` | nonsplit `(μ ∗; 0 1)` over 𝔽₃, `μ` unramified quadratic | `H¹(G_ℚ₃, μ)` has dimension 1 (H⁰ = H² = 0); End = 𝔽₃; ratio `μ ∉ {1, ω}`; (N3), (N4) and §6.12 all hold | covered | none |
| same | nonsplit `(ω ∗; 0 1)` at `p = 3` | ratio `ω = ω⁻¹` = `χ̄_cyc`: (N4) fails, A2.1 fails, §6.12's hypothesis fails | the exclusions agree | none |
| same | split `μ ⊕ 1` | End = 𝔽₃ × 𝔽₃: (N3) fails, §6.12 fails; the case goes to `gap:fw-zeta-local-descent` | consistent | none |
| §6.12 against Nakamura Thm 4.7 (§§3.5, 3.8) | fixed against free determinant, `p = 3` | Krull dimension 2 for `R^ψ(w,τ)`; 3 for `R^⋄_p(k,τ) ≅ R^{ψ,⋄}(k,τ) ⊗̂ O[[y]]` | the identification is loose | C01 |
| §6.12(iv) local freeness | `A ⊕ A` over a local ring; the type `τ = χ ⊕ χ` | `A ⊕ A` is faithful with fibre dimension 2; at crystalline points `Hom_K(st⊗χ, π)` is 1-dimensional, so the fibre is 1 | rank one follows from fibre dimension 1 | none |
| §3.1 pairing of Paškūnas 2016 Props 2.13 and 2.33 | Nakamura B.24 (Pas13 Prop 6.3), Thm 4.7 (Pas15 Cor 6.5) | Prop 2.13 (p. 10): universal deformation of `Q`; Prop 2.33 (p. 22): `R^ψ/a` reduced | the pairing is correct | none |
| Layer 3 Examples parity line | `p = 3`, `p = 5`, `k` even | `2a ≡ k−1 (mod 2)` and `2a ≡ 1 (mod 4)` have no solution | true | none |
| §§4.3 and 4.5 (FW headlines) at `p = 3`, N3 branch | T5.1 with `χ̄_cyc = ω` | `ss ≠ χ ⊕ χω` excludes twists of `(ε ∗; 0 1)`, and N3 gives End = k, so §6.12 applies | the inputs are supplied | none |
| Contract at line 2349 | the term "patched" | the supplier's `M_∞` (§§6.3, 6.5) is not §6.12's `Hom(P̃, Θ^d)^d` | misnamed | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | PadicLocalLanglandsForGL2Qp §6.12 | yes (added in this pull request) | yes: (iii) is Paškūnas 2016 Prop 2.33 | `p = 3`, End = k |
| §3.1 | LocalGaloisDeformationRings §F.2.5 | yes (on `main`, unchanged here) | yes: under Φ_p and Schur the unframed functor is representable, otherwise only a hull; hence N3 is kept apart from A2.1 | citation unchanged |
| §3.1 | GL2ModularityLifting §§7.8 and 12.1 | yes (on `main`, unchanged here) | yes: §7.8 lists the odd-prime local exclusions at p (Paškūnas `p ≥ 5`, scalar End; Tung at `p = 3`); §12.1 equates absolute irreducibility over ℚ(√p*) and ℚ(ζ_p), A2.1 and N2 | citation unchanged |
| §3.5 | PadicLocalLanglandsForGL2Qp §6.12 | yes | yes, with fixed determinant | C01 |
| §3.5 | CompletedCohomologyAndLocalGlobalCompatibility §§4.1, 4.4, 4.5 and 4.7 | yes (on `main`, unchanged here) | yes: §4.7 exports (1_Em)–(2_Em) for `p ≥ 3`, End = k, ρ̄_p not `χ ⊗ (1 ∗; 0 ε)`; Assumption 3.3.1 and p-distinguishedness of §§4.1, 4.4 follow from (N4) and (N3) | citation unchanged |
| §3.5 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes (on `main`, unchanged here) | in part: co-Whittaker families, scalar endomorphisms, domination and minimal-prime reconstruction (Helm Def. 6.1, Prop. 6.2, Thm 6.3, Lemma 6.4); FW Prop. 6.9 essential vectors are the inherited gap | C03 |
| §3.7 | PadicLocalLanglandsForGL2Qp §§5.8, 5.9, 6.12 | yes | yes; §5.8(iii) splits the determinant at `p ≥ 3` | — |
| §3.7 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes (unchanged) | — |
| §3.7 | SelmerIwasawaCohomology §3.1 | yes | yes (unchanged) | — |
| §3.7 | CompletedCohomologyAndLocalGlobalCompatibility (gap:fw-zeta-local-descent) | inherited gap | — | C03 |
| §3.8 | KatoEulerSystems §§5.1, 5.4 | yes | yes (unchanged) | — |
| §3.8 | LocalGaloisDeformationRings §3.4 | yes | yes: unframed type rings | — |
| §3.8 | PadicLocalLanglandsForGL2Qp §§5.7, 5.11, 6.1, 6.6 | yes | yes (unchanged, `p ≥ 5`) | — |
| §3.8 | PadicLocalLanglandsForGL2Qp §6.12 | yes | fixed-determinant input only | C01 |
| §3.8 | CompletedCohomologyAndLocalGlobalCompatibility (gap:fw-zeta-local-descent) | inherited gap | — | C03 |

- Source locators checked against the text: 15. FW, remark after Thm 3.6 (p. 24) and Prop 5.5 (p. 70). NAK, Thm 4.7 (p. 67), Thm B.24 (p. 101), (77) (p. 78), Thm 5.7 (p. 79), Thm 5.13 and Cor 5.14 (p. 80), Thm 1.4 (p. 6). Paskunas2016, Prop 2.13 (p. 10), §2.3 (p. 19), Props 2.27–2.30 (pp. 19–21), Cors 2.31–2.32 and Prop 2.33 (p. 22).
- Seeded sample: none of the 15 targets lies in the changed lines. §§4.1, 4.8 and 4.10 use §§3.7–3.8, so I read them and checked their locators: they agree. The other twelve were not re-read.
- Cross-roadmap citations resolved: 20, on `main` and at this head (PadicLocalLanglandsForGL2Qp §§5.7, 5.8, 5.9, 5.11, 6.1, 6.4, 6.6, 6.12; SmoothRepresentationsOfLocalGroups §SR.5.2; SelmerIwasawaCohomology §3.1; KatoEulerSystems §§5.1, 5.4; LocalGaloisDeformationRings §§3.4, F.2.5; GL2ModularityLifting §§7.8, 12.1; CompletedCohomologyAndLocalGlobalCompatibility §§4.1, 4.4, 4.5, 4.7). The slug `paskunas-p3-freeness` is no longer used anywhere at this head.
- Record: the README at the merge base and at this head have the same 9 layers and the same headings; no item was removed or renumbered. `Suggested.lean` is unchanged, declares nothing, and its module docstring names the headlines that cannot be stated. With no declarations, the `#check @name` probe has nothing to check.
- Library declarations opened: none (the change touches no Lean).
- Automatic checks: the gate passes for this folder apart from one form note set aside below. The dependency check reported `depcheck: 30 roadmaps, 172 edges, 0 problem(s)`. Elaboration with `lake env lean` exited 0 with no messages. Nothing outside the pull request's named folders changed.
- Overlap check: read ModularIwasawaMainConjectures, BeilinsonFlach, ModularIwasawaMainConjecturesPartII (on `main` and at #4629) and KatoEulerSystems. The objects shared with this change are the `p = 3` type-module freeness, owned by PadicLocalLanglandsForGL2Qp §6.12, and Nakamura's universal zeta morphism, owned by this roadmap's §3.7 and consumed by ModularIwasawaMainConjectures. #4629 edits other lines of this README, and the description sets the order (this pull request first).
- Downstream use (incremental review): FW pointwise main conjecture at `p = 3`, N3 branch (§4.5), 5 clauses: residual T5.1 → §3.1; universal zeta morphism → §3.7 (PadicLocalLanglandsForGL2Qp §§5.8–5.9, 6.12); classical specialization → §3.8 (§6.12 with §5.8(iii)); family isomorphism → §4.3; pointwise descent → §4.4.

Source independence: changed passages only; the 10 changed lines were compared with 3 sources (FW remark p. 24; NAK Thms 4.7 and B.24; Paskunas2016 §2.3, Props 2.13 and 2.33) and share no wording beyond standard terms. FW has the largest share of the README's linked locators, 44 of 178. The table of contents was not compared, because no layer was added, removed or reordered.

Research link: Layer 3 is Nakamura's (2020) universal zeta morphism, which Fouquet–Wan (2021) use for their universal-family and pointwise main conjectures (§§4.3, 4.5). The change supplies its `p = 3` case through Paškūnas (2016) Proposition 2.33, as FW's remark after Theorem 3.6 says. This rests on README §§3.1 and 3.7 and on FW p. 24.

## Not verifiable

- CEGGPS Proposition 6.12, the twisting step that Nakamura's proof of Theorem 4.7 cites, is not in the sources cache. C01 relies only on Nakamura's own statement of that step.

Automatic checks set aside as false positives: the anchor line before the heading of §2.15. It keeps the former heading's anchor, which the house rules allow, and this change does not touch it.

## Source issues

- **Misprint** in NAK at Theorem 4.7, p. 67: the freeness assertion writes the type rings as `R^cr_p(k, t)` and `R^st_p(k, t)`, with `t` in place of the inertial type; it should be `R^cr_p(k, τ)` and `R^st_p(k, τ)`; affects nothing.

## For the human reviewers

- none

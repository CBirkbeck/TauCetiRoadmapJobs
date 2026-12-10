# Review of AutomorphicCongruences (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `e63e000`. The change replaces the declared `p = 3` Paškūnas freeness gap by citations of the new section PadicLocalLanglandsForGL2Qp §6.12; I read §6.12 against Paškūnas 2016 §2.3, Nakamura's Theorem 4.7 and Fouquet–Wan's remark after their Theorem 3.6, checked that (N3) and (N4) give its residual hypothesis at `p = 3`, and checked the locators of §3.8, the one sampled section the change touches. The previous review had no findings and the head has not moved; its three small corrections still apply and I confirm them: the fixed-determinant statement of §6.12 is identified with Nakamura's free-determinant theorem, one sentence calls `M(Θ)` a patched module, and twenty supplier gaps inherited from `main` remain declared. No findings, no format notes, nothing for a human to decide.

## C01 — Sections 3.5 and 3.8 call §6.12 "the freeness of Nakamura Theorem 4.7", but §6.12 is the fixed-determinant statement and Nakamura's theorem has no determinant condition

An implementer of §3.8 at `p = 3` who opens §6.12 finds modules and type rings over `R^ψ_ρ̄` (determinant `ψε`), whereas Nakamura's Corollary 4.8 and Proposition 4.9, which §3.8's route uses, work over the full local ring `R_p`.

Nakamura's Theorem 4.7 (p. 67) is stated for quotients of `R_p`, and its proof says that Paškūnas's corollary is proved with fixed determinant and that the general case follows by a twisting argument (NAK lines 3011–3015). §6.12 fixes `ψ` throughout, so its type rings have Krull dimension 2, one less than Nakamura's `R^⋄_p(k, τ)`. The step between the two is the splitting `R_ρ̄ ≅ R^ψ ⊗̂ Λ`, `P̃ ≅ P̃^ψ ⊗̂ (1^univ ∘ det⁻¹)` of PadicLocalLanglandsForGL2Qp §5.8(iii), which holds at `p = 3`.

The smallest change: in §3.8 (line 1299) write that at `p = 3` the fixed-determinant input of Nakamura Theorem 4.7 is PadicLocalLanglandsForGL2Qp §6.12 and that the passage to the ring without determinant condition uses the splitting of §5.8(iii); add §5.8 to the `*Needs:*` line of §3.8 (line 1311); qualify in the same way the sentence of §3.5 (line 1214) and "as used in Nakamura Theorem 4.7" in the import paragraph (line 2349).

## C02 — The import paragraph calls `M(Θ)` "the patched module", but the `M(Θ)` of §6.12 is built from the projective envelope

In the supplier, "patched module" is the module `M_∞` of the arithmetic-action deductions (its §§6.3 and 6.5), which carries global patching data; a reader is sent to the wrong input. In the import paragraph of the supplier contracts (line 2349), "the freeness of the patched module M(Θ)" describes §6.12, where `M(Θ) = Hom^cont_{O[[K]]}(P̃, Θ^d)^d` with `P̃` Paškūnas's projective envelope (Paškūnas 2016, §2.3). Write "the module `M(Θ)` of §6.12" instead.

## C03 — Twenty supplier gaps inherited from `main` are still declared

Each leaves a statement this roadmap uses with no owner: `gap:divisorial-char-ideal`, `gap:unitary-ordinary-igusa`, `gap:unitary-galois-imaginary-quadratic`, `gap:katz-ht93-normalization`, `gap:hecke-l-values-mod-p`, `gap:hida-rankin-selberg-cm`, `gap:cm-congruence-katz-integral`, `gap:anticyclotomic-rankin-selberg`, `gap:anticyclotomic-nonvanishing-mod-p`, `gap:vatsal-theta-mu`, `gap:hilbert-cm-unit-congruence`, `gap:bianchi-p-irregular-l-functions`, `gap:hilbert-hida-odd-degree`, `gap:msd-neron-periods`, `gap:kato-neron-saturated-comparison`, `gap:rubin-imaginary-quadratic`, `gap:fujiwara-minimal`, `gap:minimal-lift-base-change`, `gap:fw-zeta-local-descent` and `gap:gl2-essential-vectors`. This change adds none and closes one. The repair for each is the same: state it in the named supplier as a new section at the end of the layer its contract names and cite that section, or state it in this roadmap if it is special to it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.7 at `p = 3` via PadicLocalLanglandsForGL2Qp §6.12 | nonsplit `(μ ∗; 0 1)` over 𝔽₃, `μ` unramified quadratic | `H⁰ = H² = 0`, so `dim H¹(G_ℚ₃, μ) = 1`; End = 𝔽₃; ratio `μ ∉ {1, ω}`: (N3), (N4), §6.12 all hold | covered | none |
| same | nonsplit `(ω ∗; 0 1)`, `p = 3` | `ω = ω⁻¹ = χ̄_cyc`: (N4) and FW Assumption 3.5 fail; §6.12's exclusion fails too | exclusions agree | none |
| same | split `μ ⊕ 1`; irreducible, not absolutely irreducible | End = 𝔽₃ × 𝔽₃, resp. 𝔽₉: (N3) fails, §6.12 not claimed; text sends these to `gap:fw-zeta-local-descent` | consistent | none |
| §§3.5, 3.8: "§6.12 is the freeness of Nakamura Thm 4.7" | fixed against free determinant | §6.12: `R^ψ`, type ring of Krull dimension 2; NAK 4.7: `R_p`, dimension 3, proof passes from fixed determinant by twisting | loose identification | C01 |
| §3.8 statement (sampled) | `Σ_0 = ∅`; `Σ_0 = {ℓ}`, `f` Steinberg at `ℓ` | factor 1; `P_(f,ℓ) = 1 − a_ℓ u` of degree one (NAK p. 65: `l ∈ Σ_f`) | agrees with NAK Thm 4.3 | none |
| §3.1: pairing of Paškūnas 2016 Props 2.13 and 2.33 with NAK B.24 and 4.7 | FW remark, p. 24 | FW: `p ≥ 5` enters at Thm 4.7 and Thm B.24; both generalized by Props 2.13, 2.33; Prop 2.13 is the universal deformation, 2.33 reducedness | pairing correct | none |
| Layer 3 Examples, parity sentence | `p = 3`, `p = 5`, `k` even | `2a ≡ k−1` has no solution mod 2, nor mod 4 | true; §6.12 named as separate input | none |
| Contract import, line 2349 | the word "patched" | supplier's patched `M_∞` (§§6.3, 6.5) is not `Hom(P̃, Θ^d)^d` | misnamed | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 (text) | PadicLocalLanglandsForGL2Qp §§5.8–5.9, 6.12 | yes; §6.12 added by this pull request | yes: §5.8 for `p ≥ 3`; §6.12(iii) is Paškūnas 2016 Prop 2.33 | — |
| §3.1 | LocalGaloisDeformationRings §F.2.5 | yes (on `main`, unchanged citation) | yes: the universal deformation ring under `Φ_p` and the Schur hypothesis, a hull only without Schur; this is where `End = 𝔽` (N3) enters | — |
| §3.1 | GL2ModularityLifting §§7.8, 12.1 | yes (on `main`, unchanged citations) | yes: §7.8 tabulates the local exclusions at odd `p` (twists of extensions of 1 by `ω`, `p = 3` by Tung); §12.1 has `ρ̄` absolutely irreducible over `ℚ(√p*)`, equivalently over `ℚ(ζ_p)`, the first clause of A2.1 and N2 | — |
| §3.5 (text) | PadicLocalLanglandsForGL2Qp §6.12 | yes | fixed determinant only | C01 |
| §3.5 | CompletedCohomologyAndLocalGlobalCompatibility §4.7; SmoothRepresentationsOfLocalGroups §SR.5.2 | yes (on `main`, unchanged citations) | yes; essential vectors remain the inherited gap | C03 |
| §3.7 | PadicLocalLanglandsForGL2Qp §§5.8, 5.9, 6.12 | yes | yes: §5.8 hypotheses `p ≥ 3`, End = 𝔽, both cyclotomic exclusions; §5.9 under §5.8's hypotheses | — |
| §3.7 | SmoothRepresentationsOfLocalGroups §SR.5.2; SelmerIwasawaCohomology §3.1 | yes | yes (unchanged citations) | — |
| §3.7 | CompletedCohomologyAndLocalGlobalCompatibility (gap:fw-zeta-local-descent) | inherited gap | — | C03 |
| §3.8 | KatoEulerSystems §§5.1, 5.4; LocalGaloisDeformationRings §3.4 | yes | yes (unchanged citations) | — |
| §3.8 | PadicLocalLanglandsForGL2Qp §§5.7, 5.11, 6.1, 6.6 | yes | yes (unchanged; §§5.11, 6.1 for `p ≥ 5`) | — |
| §3.8 | PadicLocalLanglandsForGL2Qp §6.12 | yes | fixed-determinant input only | C01 |
| §3.8 | CompletedCohomologyAndLocalGlobalCompatibility (gap:fw-zeta-local-descent) | inherited gap | — | C03 |

- Previous review: no findings to repair; head unchanged since it was read; its C01–C03 are re-verified above and kept.
- Source locators checked against the text: 19. FW Assumption 3.5, Thm 3.6 and the remark after it (p. 24), footnote 5 (p. 28); NAK Lemma 4.1 (p. 63), Cor. 4.2 and (55) (p. 65), Thm 4.3, Remark 4.4 and Thm 4.5 (p. 66), Thm 4.7 and its proof (pp. 67–68), §4.4 (p. 68), Cor. 4.8 (p. 69), Prop. 4.9 (p. 70), (68) (p. 71), (76) (p. 74); Paskunas2016 Prop 2.13 (p. 10), §2.3 (p. 19), Cors 2.31–2.32 and Prop 2.33 (p. 22).
- Seeded sample: §3.8 lies in the changed lines and all its locators agree with the texts. The other fourteen targets lie in untouched text whose cited statements the change does not alter; they were not re-read.
- Cross-roadmap citations resolved at this head: 16 sections (PadicLocalLanglandsForGL2Qp §§5.7, 5.8, 5.9, 5.11, 6.1, 6.6, 6.12; SmoothRepresentationsOfLocalGroups §SR.5.2; SelmerIwasawaCohomology §3.1; KatoEulerSystems §§5.1, 5.4; LocalGaloisDeformationRings §3.4; CompletedCohomologyAndLocalGlobalCompatibility §4.7; ModularIwasawaMainConjectures' uses of §§3.7–3.9). The slug of the closed gap occurs nowhere at this head.
- Record: the headings of the README at the merge base and at this head are identical (9 layers); nothing removed or renumbered. `Suggested.lean` is unchanged and declares nothing, its docstring naming each headline and the carrier it lacks; there is no declaration for a `#check` or one-tactic probe.
- Library declarations opened: none (the change touches no Lean and names no library declaration).
- Automatic checks: `depcheck: 28 roadmaps, 155 edges, 0 problem(s)`; `lake env lean` on `Suggested.lean` exits 0 with no messages; no file changes outside the pull request's named folders; the head merges with `main` without conflict.
- Overlap check: read ModularIwasawaMainConjectures, BeilinsonFlach, ModularIwasawaMainConjecturesPartII; shared objects: the `p = 3` type-module freeness, owner PadicLocalLanglandsForGL2Qp §6.12; Nakamura's universal zeta morphism, owner this roadmap §3.7 (ModularIwasawaMainConjectures cites it). The open revision that divides layers into sections conflicts in this README; the description states the order (this pull request first).
- Downstream use (review of a change): FW pointwise main conjecture at `p = 3` with (N3) (§4.5), 5 clauses: residual hypotheses → §3.1; universal zeta morphism → §3.7 (PadicLocalLanglandsForGL2Qp §§5.8–5.9, 6.12); classical specialization → §3.8 (§6.12, with §5.8(iii), C01); family statement → §4.3; pointwise descent → §4.4.
- Pull request text: its statements about this folder (§6.12 added to PadicLocalLanglandsForGL2Qp and cited here; README only; order against the other open revision) agree with the head.

Source independence: changed passages only; 10 changed lines compared with 3 sources (FW p. 24, NAK Thms 4.3 and 4.7, Paskunas2016 §2.3 and Props 2.13, 2.33), none shared beyond standard terms; largest share FW, 44 of 178 linked locators; contents not compared (no layer added, removed or reordered).

Research link: Layer 3 is Nakamura's (2020) universal zeta morphism, used by Fouquet–Wan (2021) for their universal-family and pointwise main conjectures (§§4.3, 4.5); the change supplies its `p = 3` input through Paškūnas (2016) Proposition 2.33, as FW's remark after Theorem 3.6 says. Rests on README §§3.1, 3.7 and FW p. 24.

## Not verifiable

- The twisting proposition of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin that Nakamura's proof of Theorem 4.7 cites is not among the cached texts; C01 rests on Nakamura's own description of that step.

Automatic checks set aside as false positives: the anchor line standing before the heading of §2.15, which keeps a former heading's anchor as the house rules allow and lies in text this change does not touch.

## Source issues

- **Misprint** in NAK at Theorem 4.7, p. 67: the freeness assertion writes the type rings with `t` in place of the inertial type; it should be `R^cr_p(k, τ)` and `R^st_p(k, τ)`; affects nothing.

## For the human reviewers

- none

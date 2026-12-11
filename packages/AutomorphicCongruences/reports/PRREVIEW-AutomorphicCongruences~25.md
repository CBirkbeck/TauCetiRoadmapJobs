# Review of AutomorphicCongruences (pull request #5289 at 70e695e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `e8a2a56`, and a check of the pull request's title and description against this head. The two small corrections of the previous review that concerned the mathematics are repaired: §§3.5 and 3.8 and the import paragraph now say that PadicLocalLanglandsForGL2Qp §6.12 is the fixed-determinant input of Nakamura's Theorem 4.7 and that the determinant splitting of §5.8(iii) carries it to the ring without determinant condition, and `M(Θ)` is named as the module built from the projective envelope; I read both supplier sections at this head and they state what is used. No findings; two small corrections (the twenty supplier gaps inherited from `main`, and a kept anchor line of `main` that this head removes without the description saying so), no format notes, nothing for a human to decide.

## C01 — Twenty supplier gaps inherited from `main` are still declared

Each leaves a statement this roadmap uses with no owner: `gap:divisorial-char-ideal`, `gap:unitary-ordinary-igusa`, `gap:unitary-galois-imaginary-quadratic`, `gap:katz-ht93-normalization`, `gap:hecke-l-values-mod-p`, `gap:hida-rankin-selberg-cm`, `gap:cm-congruence-katz-integral`, `gap:anticyclotomic-rankin-selberg`, `gap:anticyclotomic-nonvanishing-mod-p`, `gap:vatsal-theta-mu`, `gap:hilbert-cm-unit-congruence`, `gap:bianchi-p-irregular-l-functions`, `gap:hilbert-hida-odd-degree`, `gap:msd-neron-periods`, `gap:kato-neron-saturated-comparison`, `gap:rubin-imaginary-quadratic`, `gap:fujiwara-minimal`, `gap:minimal-lift-base-change`, `gap:fw-zeta-local-descent` and `gap:gl2-essential-vectors`. This pull request adds none and closes one (the `p = 3` freeness, now PadicLocalLanglandsForGL2Qp §6.12). The repair for each is the same: state it in the named supplier as a new section at the end of the layer its contract names and cite that section, or state it in this roadmap if it is special to it.

## C02 — The head removes the anchor line that `main` keeps before the heading of §2.15, and the description does not say so

The README on `main` has, before `### 2.15 CM specialization and integral normalization of Beilinson–Flach classes`, the line `<a id="215-λ-adic-beilinsonflach-classes-for-a-hida-family-and-the-cm-family"></a>`: the anchor of that section's former heading, kept so that an old link still lands on §2.15. The diff of this folder against `main` deletes it (line 885 of the README on `main`); the description lists for this roadmap only the citation of §6.12.

I searched every roadmap on `main` and at the open heads for that anchor: no README links to it, so no link breaks today; a link from outside the repository would. Either restore the line (the anchor is the house form for a heading whose words changed), or add to the description: "AutomorphicCongruences: the anchor line of the former heading of §2.15, which no roadmap links to, is removed."

## Previous findings

The previous review, of `e8a2a56`, had no findings (no R-numbered point). Its small corrections:

- C01 (earlier) — repaired: §3.8 now reads "the fixed-determinant input of Nakamura Theorem 4.7 is PadicLocalLanglandsForGL2Qp §6.12, and the passage to Nakamura's local deformation ring without determinant condition … uses the determinant splitting of … §5.8(iii)"; §5.8 added to its needs.
- C02 (earlier) — repaired: the import paragraph now reads "the module M(Θ) = Hom^cont_(O[[K_0]])(P̃, Θ^d)^d of §6.12, built from the projective envelope P̃".
- C03 (earlier) — not repaired: the twenty inherited gap declarations stand; written again as C01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.8, `p = 3`: §6.12 with §5.8(iii) gives Nakamura's Theorem 4.7 | fixed against free determinant | §6.12(i): `M(Θ)` Cohen–Macaulay of dimension 2 over `R^ψ`; §5.8(iii): `R_ρ̄ ≅ R^{ψε⁻¹} ⊗̂ Λ`, `P̃ ≅ P̃^ψ ⊗̂ (1^univ∘det⁻¹)`; one unramified-twist variable gives dimension 3 | consistent | none |
| same, hypotheses | `p = 3`, `End = 𝔽`, not a twist of `(ε ∗; 0 1)` | `ω² = 1`, so the second exclusion of §5.8 follows; §5.8(iii) is stated for `p ≥ 3` and its text says the argument holds at `p = 3` | §5.8 applies | none |
| §3.5 sentence on freeness at `p = 3` | split `μ ⊕ 1` | `End = 𝔽₃ × 𝔽₃`: (N3) fails, neither §5.8 nor §6.12 claimed; the paragraph assumes (N3), (N4) | consistent | none |
| Import paragraph: `M(Θ)` | §6.12's definition | `Hom^cont_{O[[K]]}(P̃, Θ^d)^d` for `N = P̃`, `K = GL₂(ℤ_p)` (the README writes `K_0`, as its §3.8 does); free of rank one at generic points of `Spec R_V`, §6.12(iv) | agrees | none |
| Anchor line before §2.15 | links to it in any roadmap | 0 links on `main`, 0 at the open heads; the line exists on `main` only | removal harmless today | C02 |

The rows of the previous review for untouched statements stand as in that review, of `e8a2a56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.5 (text) | PadicLocalLanglandsForGL2Qp §6.12 | yes (added by this pull request) | yes: freeness at generic points with fixed determinant, (iv) | — |
| §3.5 (text) | PadicLocalLanglandsForGL2Qp §5.8(iii) | yes | yes: the splitting of the determinant variation, odd `p` | §5.8 is in the needs of §3.5 |
| §3.5 (text) | CompletedCohomologyAndLocalGlobalCompatibility §4.7; PadicLocalLanglandsForGL2Qp §§5.8–5.9; SmoothRepresentationsOfLocalGroups §SR.5.2 | yes (unchanged citations) | yes, as in the previous review; essential vectors remain an inherited gap | C01 |
| §3.8 | PadicLocalLanglandsForGL2Qp §5.8 | yes | yes: (iii) | new in the needs line |
| §3.8 | PadicLocalLanglandsForGL2Qp §6.12 | yes | yes: fixed-determinant input | — |
| §3.8 | PadicLocalLanglandsForGL2Qp §§5.7, 5.11, 6.1, 6.6 | yes (headings present at this head) | yes, as in the previous review | unchanged |
| §3.8 | KatoEulerSystems §§5.1, 5.4; LocalGaloisDeformationRings §3.4 | yes (headings present at this head) | yes, as in the previous review | unchanged |
| §3.8 | CompletedCohomologyAndLocalGlobalCompatibility (gap:fw-zeta-local-descent) | inherited gap | — | C01 |
| Import paragraph | PadicLocalLanglandsForGL2Qp §§6.12, 5.8(iii), 5.11, 6.1 | yes | yes | — |

- Seeded sample: of the fifteen targets only §3.8 lies in the changed lines; its statement and source line are unchanged, and the changed sentence about Nakamura's Theorem 4.7 (fixed determinant, twisting in the proof) agrees with what the previous review read at NAK lines 3011–3015. No new locator was added.
- Supplier text read at this head: PadicLocalLanglandsForGL2Qp §5.8 (all of it) and §6.12 (all of it); the supplier's changes since `e8a2a56` touch §6.12 in one line and do not alter (i)–(iv).
- Cross-roadmap citations resolved at this head: 12 sections (PadicLocalLanglandsForGL2Qp §§5.7, 5.8, 5.9, 5.11, 6.1, 6.6, 6.12; KatoEulerSystems §§5.1, 5.4; LocalGaloisDeformationRings §3.4; CompletedCohomologyAndLocalGlobalCompatibility §4.7; SmoothRepresentationsOfLocalGroups §SR.5.2).
- Record: against the merge base the folder changes 22 lines of the README, no heading removed or added, 9 layers unchanged; `Suggested.lean` is unchanged, declares nothing and names each headline with the carrier it lacks, so there is no declaration for a `#check` or a one-tactic probe.
- Library declarations opened: none (the change names none).
- Automatic checks: all passed at this head; `depcheck: 28 roadmaps, 155 edges, 0 problem(s)`; `lake env lean` on `Suggested.lean` exits 0 with no message; no file changes outside the folders the pull request names as its own.
- Pull request text: the title's 32 is the description's 30 citations plus 2 statements in the consumer; "24 README files" and two `Suggested.lean` files agree with the 26 files changed; the row "PadicLocalLanglandsForGL2Qp §6.12 … AutomorphicCongruences" agrees with the head. Left unstated: C02. The quoted description is cut after the notes for review; what follows was not read.
- Overlap check: read ModularIwasawaMainConjectures, BeilinsonFlach, ModularIwasawaMainConjecturesPartII; shared objects: the `p = 3` type-module freeness, owner PadicLocalLanglandsForGL2Qp §6.12; Nakamura's universal zeta morphism, owner this roadmap §3.7. The open revision that divides layers into sections conflicts in this README, as the previous review recorded.

Source independence: changed passages only; 4 changed sentences compared with 2 sources (NAK Theorem 4.7 and its proof, Paskunas2016 §2.3 and Proposition 2.33), none shared beyond standard terms; largest share FW, 44 of 178 linked locators; contents not compared (no layer added, removed or reordered).

Research link: Layer 3 is Nakamura's (2020) universal zeta morphism, used by Fouquet–Wan (2021) for their universal-family and pointwise main conjectures (§§4.3, 4.5); the change supplies its `p = 3` input through Paškūnas (2016) Proposition 2.33, as FW's remark after Theorem 3.6 says. Rests on README §§3.1, 3.7 and FW p. 24.

## Not verifiable

- The twisting proposition of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin that Nakamura's proof of Theorem 4.7 cites is not among the cached texts; the passage from fixed to free determinant was checked against PadicLocalLanglandsForGL2Qp §5.8(iii) and Nakamura's own description of the step.
- The part of the description after the cut of the quoted text.

## Source issues

- **Misprint** in NAK at Theorem 4.7, p. 67: the freeness assertion writes the type rings with `t` in place of the inertial type; it should be `R^cr_p(k, τ)` and `R^st_p(k, τ)`; affects nothing.

## For the human reviewers

- none

# Review of AutomorphyLiftingBeyondTaylorWiles (pull request #4856 at cb1d41f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 103 lines changed since `70e094a`. All of them come from merging `main` into the branch: the new §3.9 (condition (5) of Conjecture B for n = 2 from the residual clause alone) and the citations of LocalGaloisDeformationRings §2.33, ArithmeticGaloisRepresentations §7.14 and CompletedCohomologyPartII §6.8 that replace two declared gaps and narrow a third. Each was read against the cited section and, for §3.9, against CG18 Lemma 9.6, and the computations were redone; nothing is wrong. There are no findings and no small corrections; one format note, carried over, does not block. The previous small correction (the unannounced conflict with #4867) is settled. Nothing is left for a human to decide beyond the final approval.

## N01 — Line-number locators remain throughout the README, and §3.9 adds one

Carried over from the previous review. The README gives locators of the form "CG18 line N" beside the theorem and printed page in 46 places, now including the locator of the new §3.9 ("CG18 line 4782", line 951). They point at lines of a text extraction a reader does not have; the lemma number and the printed pages next to each suffice. The text is the one on `main`, so this is for a separate pull request.

## Previous findings

- none: the previous report (at `70e094a`) had no finding.
- C01 of that report — repaired: #4867 is merged; this head contains `main`, the Layer 2 dependencies line (line 769) carries both "2.21 and 2.33" and "ALS.6.5", and the description's notes for review now say so.
- N01 of that report — not repaired: written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §3.9: Gram determinant congruence | general α, β with αβ ≡ N(x) ≡ 1; p=7, N=29, roots 2,4; roots 1,1; 𝔽₉, α=i | (N+1)²−T² ≡ 4αβ−(α+β)² = −(α−β)²; 2²−6² = −32 ≡ 3 = −(2−4)² in 𝔽₇; 4−4 = 0; −(2i)² = 4 = 1 in 𝔽₉ | holds; degenerate case excluded by hypothesis |
| §3.9: α_x ≢ ±1 and `U_{x^2}` − 1 a unit | αβ=1, α≠β; p=7, α=2; p=3 | α²=1 would give β=α; 2²−1=3 ≠ 0; in 𝔽₃ no pair with αβ=1, α≠β (1·1, 2·2), so roots lie in a larger k | holds |
| §3.9: other ideals m′ above m^abs | old roots γ, γ⁻¹ at m′ | T_x differs, so γ+γ⁻¹ ≢ α+α⁻¹, hence γ ∉ {α, α⁻¹} | as in §3.5 |
| §3.9 against CG18 Lemma 9.6 (seeded sample; also §3.5) | CG18 line 4782–4874 | file pp. 120–122 = printed 416–418; proof uses T_x, N(x), U_x only modulo m: splitting by the 2×2 matrix, Lyndon sequence, `U_{x^2}` acts by 1 | source supports the statement with clause (i) alone |
| §3.9 Check on §0.6 | ψ=1, R=R(r̄) | §0.6 asks Galois type with r̄_m ≅ r̄ ⊗ k(m) at level K_∅(R(r̄)): clause (i) of §2.1, no lift | true |
| §1.4–§1.6, §2.2 citing LocalGaloisDeformationRings §2.33 | 𝔽₇, Φ=diag(4,J₂(3)), n=3; rank one | det=4·9=36≡1; 4 simple (3≠4); p=7>3; §2.33 needs p>d≥2, gives θη^{d−1}=1, θ^{q−1}=η^{q−1}=1, dim L−h⁰=1, augmentation = unramified (items 1–5) | contract sentence matches; rank one correctly excluded |
| §1.6, §5.6 citing ArithmeticGaloisRepresentations §7.14 | (B1)–(B3), items (2), (3) | no p-power quotient; H⁰=H¹=0 on ad⁰; trace detector for simple roots in k on simple submodules of M_n(k); stable under k′/k; some h has a simple eigenvalue | contract sentence matches |
| §§3.6–3.7 citing CompletedCohomologyPartII §6.8 | items 1–3 of §6.8; N(x)≡1 mod p | spectral sequence for every open U ⊆ U_x⁰, stabilisers retained, natural in V at fixed R=O/ϖˢ, Hecke away from x with localisation; Hecke at x excluded by item 2; ∣PGLₙ(k_x)∣ divisible by N(x)²−1 | matches; the remaining gap asks only what §6.8 does not state |
| gap:tame-place-fixed-exponent-descent (narrowed) | parts (1)–(3) against §6.8 | (1) Hecke at x: outside §6.8(2); (2) maps between exponents b: §6.8 fixes R; (3) K∞⁰ quotients: §6.8 uses the quotients of ALS | precise, not already provided |

Rows for untouched statements stand as in the previous review, of `70e094a`.

- Seeded sample: §3.9 (new) and §§3.5, 3.6, 1.5 (touched by a citation or cited by §3.9) checked; the other eleven sampled sections are untouched and not affected.
- Source locators checked against the text: 1 (CG18 Lemma 9.6 and proof, printed pp. 416–418).
- Cross-roadmap citations resolved at this head: LocalGaloisDeformationRings §§2.16, 2.33; ArithmeticGaloisRepresentations §§7.7–7.12, 7.14; CompletedCohomologyPartII §§6.2, 6.8; ArithmeticLocallySymmetricSpaces ALS.3.14, ALS.0.4, ALS.6.5; GL2ModularityLiftingPartII §5.2 (cites §3.9, as the Downstream consumers sentence says).
- Declared gaps: eight slugs remain in the README, each with its contract; `nonsemisimple-two-scalar-taylor-wiles`, `cht-big-image` and `congruence-character-localized-h1` no longer occur and are citations (the board's plan still lists them).
- Record: against `main` the folder's change is still the 14 lines that cite ALS.6.5; no heading, layer, item or declaration removed. The diff outside the pull request's 37 folders is empty.
- Dependency check: `depcheck: 34 roadmaps, 171 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head. `lake env lean` on `Suggested.lean`: exit 0, no output; the file is unchanged and declares nothing, so no `#check @name` comparison and no one-tactic probe applied.
- Pull-request text: read at the live head; the notes for review state that #4867 is on `main`, that `main` is merged and that both edits to the Layer 2 dependencies line are kept. No sentence is contradicted by this folder.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure and GlobalGaloisDeformations as in the previous review (untouched by the change), and for the changed passages LocalGaloisDeformationRings §2.33, ArithmeticGaloisRepresentations §7.14 and CompletedCohomologyPartII §6.8; shared objects: the two-scalar condition without semisimplicity (owner LocalGaloisDeformationRings §2.33), big subgroups (owner ArithmeticGaloisRepresentations §7.14), tame-place fixed-exponent descent (owner CompletedCohomologyPartII §6.8), each cited and not restated. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 4 passages (the statement, the route and two Checks of §3.9) compared with 1 source (CG18 Lemma 9.6 and its proof), none shared beyond three consecutive words; largest share CG18; contents not compared, since the change adds a section and no layer.

Research link: the roadmap's headline targets are the conditional modularity-lifting theorems of Calegari–Geraghty (2018), §9 and Theorem 9.19, used by Calegari–Geraghty–Harris (2020); §3.9 is their Lemma 9.6 under the residual hypothesis alone. Rests on the README and on CG18 as read.

## Not verifiable

- none

## Source issues

- **Misprint** in CG18 at Lemma 9.6 (proof), published p. 416: the source says the composite of the two degeneracy maps has determinant T_x² − (1 + N(x))²; it should be (N(x) + 1)² − T_x², the determinant of the displayed matrix; affects nothing.

## For the human reviewers

- none

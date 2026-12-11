# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #4856 at 90c0e11)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `d2ef351`. It checked the repaired §2.16 against BCGP25's proof of Lemma 8.3.1, its four supplier citations on `main`, its consumer AbelianSurfacesModularity §3.1, the five added list lines, the pull request's description, the dependency check and the elaboration of `Suggested.lean`. Accepted: the two repairs hold. §2.16 now takes the weight-one attachment as a hypothesis at geometric Frobenius elements, and proves the base change cuspidal without a residual condition; both were recomputed. There is no finding, no small correction and no format note. The deferred point about the owner of the 2-adic Hilbert Hida families stands and does not count here; nothing is left for a human to decide.

## Earlier findings

- R01 — not repaired: deferred (D01)
- R02 — repaired. The statement (line 425) now reads "Let `r_f : G_F → GL₂(ℂ)` be a continuous representation, unramified at every finite place `v ∤ 𝔫`, whose characteristic polynomial at a geometric Frobenius element at `v` is the Hecke polynomial `X² − c(v, f)X + χ_f(v)`". The attachment is a hypothesis, the level is prime to 2, and no supplier of a weight-one Hilbert representation is needed. The route (line 429) derives ordinarity from it: finite image, so roots of unity at the places above 2.
- C01 — repaired. Line 425 now says "the base change `π′` of `π` is cuspidal and ordinary", and line 429 gives the argument from GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11, both now in the *Needs:* line.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.16 hypothesis: Hecke polynomial at geometric Frobenius | eigenvalues `1, ζ₃` | `(X−1)(X−ζ₃) = X² − (1+ζ₃)X + ζ₃ = X² + ζ₃²X + ζ₃` | matches Check 3 | none |
| §2.16 Check 3: the arithmetic reading | `r_f^∨(g) = r_f(g⁻¹)ᵀ` | at arithmetic Frobenius `1, ζ₃`; at geometric `1, ζ₃²`; `r ⊗ det⁻¹`: `ζ₃⁻¹·{1, ζ₃} = {ζ₃², 1}` | true; excludes the wrong convention unless `det r̄_f = 1` | none |
| §2.16 convention against the Conventions | weight `k`, classical `det = χε^{k−1}`, dualized | geometric Frobenius: trace `a_v`, determinant `χ(v)N(v)^{k−1}`; `k = 1`: `χ_f(v)`; `k = 2`: `det r_π = ε⁻¹ψ` | consistent with line 39 and AGR §3.11's `X² − tX + qs` | none |
| §2.16: 2-stabilizations ordinary | `F = ℚ`, `f = η(z)η(23z)`, character `(−23/·)` | `−23 ≡ 1 mod 8`, `χ(2) = 1`, `a₂ = −1`; `X² + X + 1`, roots `ζ₃^{±1}`, 2-adic units | holds | none |
| same, finite image | continuous `G_F → GL₂(ℂ)` | no small subgroups in `GL₂(ℂ)`, so the image is finite and Frobenius eigenvalues are roots of unity | holds | none |
| §2.16: `ψ` totally even, `F′` totally real | complex conjugation `c` | `det r_π(c) = −1`, `ε⁻¹(c) = −1`, `ψ(c) = +1`; `ψ|G_{F′} = 1`, `det r_{π′} = ε⁻¹` | holds | none |
| §2.16: `π′` cuspidal | level 23 family, `ψ = χ₉₂`, `F′ = ℚ(√23)` | noncuspidal iff `π ≅ AI_{ℚ(√23)/ℚ}θ`; real component then a sum of two characters of `ℝˣ`, not `D₂` | cuspidal, no residual condition | none |
| same, tower step | prime-cyclic step of degree `ℓ` | `ℓ > 2`: block rank `2/ℓ` not integral; `ℓ = 2`: `θ ⊞ θ^σ` over a totally real field, real places split, component `D₂` | contradiction as written | none |
| Check 1 | `Sym³` | `{0,0} → {0,0,0,0}`; `{0,1} → {0,1,2,3}` | true | none |
| Check 2 | `det r̄_f = 1` | `ε̄ = 1` mod 2, so `ψ̄ = det r̄_π = 1`; a root of unity reducing to 1 has 2-power order; `SL₂(𝔽₄) ≅ A₅` perfect | true | none |
| BCGP25 locator | proof of Lemma 8.3.1 | lemma on printed p. 184; weight-one form, Hida family, weight-two specialization of weight 0 on p. 185 (BCGP25 lines 8508–8544) | supports; source assumes triviality above 2, the text needs only level prime to 2 | none |
| list lines 445, 925, 992, 1014, 1045 | §2.16's *Needs:*, its consumer, R17.4.5 and R17.4.11, §0.18, the arXiv record | each names only a section §2.16 cites or the roadmap that uses it; no statement or instruction | true | none |
| §4.3 headline (unchanged) | `k[[x,y,z,w]]`, `I = (xz, yw)` | `V(x,y) ∩ V(z,w)` is the closed point; `V(x,y) ∩ V(x,w)` has dimension 1 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.16 | PadicFamilies §0.18 | yes, `main` | over ℚ yes: dyadic ordinary tower with classical control, `k ≥ 2`; over `F` it is §2.16's own target | D01 |
| §2.16 | GL2AutomorphicRepresentationsAndTransfer R17.4.5 | yes, `main` | yes: a noncuspidal prime-cyclic output forces `ℓ = 2` and is a pair of conjugate Hecke characters | none |
| §2.16 | GL2AutomorphicRepresentationsAndTransfer R17.4.11 | yes, `main` | yes: solvable normal base change, `BC(π)_w ≅ π_v` at completely split places, cuspidality checked step by step | none |
| §2.16 | AutomorphicGaloisRepresentations §§3.11–3.14 | yes, `main` | yes, for `r_π` and `r_{π′}`: geometric convention, determinant, total oddness; `r_f` is now a hypothesis | none |
| line 925 | AbelianSurfacesModularity §3.1 | yes, this head | its *Needs:* cites §2.16; its form comes from odd Artin modularity, trivial above 2, so the hypothesis is met | none |

- Downstream use: AbelianSurfacesModularity §3.1's GL₂ seed, 5 clauses: weight-one `f` with its Artin representation → the consumer's own suppliers, now §2.16's hypothesis; level prime to 2 → the consumer's solvable base change; Hida family at 2 over a totally real field → §2.16 (D01); weight-two `π` with matching residual representation → §2.16 with AutomorphicGaloisRepresentations §§3.11–3.14; trivial central character and cuspidal `π′` → §2.16 with R17.4.5 and R17.4.11.
- Source locators checked: 1 (BCGP25, proof of Lemma 8.3.1, pp. 184–185), the only target of the seeded sample in changed or affected text.
- Cross-roadmap citations resolved: 9 (PadicFamilies §0.18 and §§5.10–5.14 on `main`; GL2AutomorphicRepresentationsAndTransfer R17.4.5, R17.4.11; AutomorphicGaloisRepresentations §3.11; NoncommutativeAndEquivariantIwasawa §F.5; AbelianSurfacesModularity §3.1 at this head). The citation scan of the README lists none as unresolved.
- Library declarations opened: none (`Suggested.lean` is unchanged by the diff).
- Dependency check: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`.
- Elaboration (`lake env lean`): four `declaration uses sorry` warnings, at lines 39, 50, 75 and 105, and nothing else. The automatic checks all passed.
- Record against the merge base: no layer or heading removed or retitled; one heading added (§2.16), after the last unit of Layer 2 with the next free id. The description states the addition, its source and the overlap with #5277; nothing in it contradicts this head.
- Overlap check: read ClassicalSerreModularity (main), GL2ModularityLifting (main) and PadicFamilies (main, #5277, #5337); one object shared: 2-adic Hilbert Hida families, no owner on `main`, §2.16 here and #5277's PadicFamilies §5.15 (D01, deferred).
- Source independence: changed passages only; 6 passages (the §2.16 statement, its route, its cuspidality argument, its three Checks) compared with 1 source (BCGP25, proof of Lemma 8.3.1), none shared beyond the standard phrase "ordinary cuspidal automorphic representation … of weight 0"; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the README's headlines are Skinner–Wiles' conditional Theorem B, de Smit–Rubin–Schoof's criterion and Washington's theorem (README Summary). §2.16 is the dyadic Hida step in Boxer–Calegari–Gee–Pilloni (2025), proof of Lemma 8.3.1, used for their Theorem 8.3.2; rests on the README and BCGP25 p. 185.

## Not verifiable

- The pull request's branch has moved past this head; the two later commits change only GSp4NonregularModularityLifting and ShimuraVarietiesPartII, so the description was read at the later head and this folder at `90c0e11`.

## Source issues

- none

## For the human reviewers

- none

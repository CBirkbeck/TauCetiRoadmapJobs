# Review of EllipticCurveModularityImaginaryQuadratic (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The change narrows two citations of AutomorphicGaloisRepresentationsPartII from layer to section: `solvable_preparation` in §0.3 now needs §AG2.7.9 instead of layer AG2.7, and the supplier-contract row for the CM comparison of §8.6 cites §AG2.0.4 instead of layer AG2.0. On `main`, §AG2.7.9 is "Infinitely many decomposed generic primes" and §AG2.0.4 holds `AlgHeckeChar.galoisChar`, with its Hodge–Tate numbers and its local compatibility away from ℓ. Each states what the citing text uses, and no other section of those layers supplies anything the two passages need. Every id this README cites in the other suppliers this pull request re-sections keeps its heading and subject. The build, the dependency check and the automatic checks pass. The one finding of the previous review (TeX braces in §5.1) is repaired. There are no findings, small corrections or format notes. The human reviewers have two factual points on the main source's status and licence.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §AG2.7.9 as used by §0.3 `solvable_preparation` (witness q>5) | F=ℚ(i), k=𝔽₃, r=1⊕1; avoid {2,3,5} | witness ⇔ q≡1 mod 4 and q≢1 mod 3: 5, 17, 29,…; 13 fails (ratio 1=q mod 3); first >5 is 17 | finite avoidance gives q>5; AG2.7.6–7.7 reached through its own Needs | none |
| §AG2.0.4 as used for §8.6 (row 2399) | E: y²=x³−x, K=M=ℚ(i) | ψ has a=(0,1), wt 1; ψψᶜ has a=(1,1), wt 2=wt(‖·‖⁻¹), avatar ε_ℓ⁻¹=det H¹(E) (openai §9.4 p.28) | HT and determinant agree; sum branch | none |
| §8.6 Checks, CM branches | K=ℚ(i): y²=x³−x; y²=x³+1 | End ℤ[i], M=K → isobaric sum; End ℤ[ζ₃], M=ℚ(√−3)⊄K → induction from KM=ℚ(ζ₁₂), [KM:K]=2 | agrees with openai §9.4 pp.27–28 | none |
| `imaginary_quadratic_modularity` (not statable; named in the docstring) | hypotheses against openai Theorem 1.1 p.1 | README: K imaginary quadratic, E/K elliptic only; source line 20 the same; cuspidal iff non-CM, as in source line 31 | same hypotheses and conclusion | none |
| `cm_discriminant_descent` (l.45) | K=ℚ(i), n=2, a=1+i; and n=1 | a/ā=i, L=ℚ(ζ₈) CM, Gal ℤ/2; b=1+ζ₈, b²=(1+√2)(1+i), z=√2−1∈ℚ(√2)=L⁺. n=1: L=K, b=a, z=1 | conclusion holds | none |
| `discriminant_coupling` (l.73) | A=E=37a1 over ℚ(i), E[3] irreducible (image ⊇ SL₂(𝔽₃)) | C=A: Δ_C/Δ_A=1=1⁶; identity torsion maps preserve the pairings at 2 and 3 | conclusion holds | none |
| `nonCM_elliptic_large_residual_primes` (l.88) | 11a1 over ℚ; CM control y²=x³−x | 11a1: rational 5-torsion, Borel mod 5, so N≥5; N=5 suffices. CM: i∉ℤ, hypothesis false; image ≤2(p²−1)<p(p²−1) | hypothesis needed and sufficient here | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 `solvable_preparation` | AutomorphicGaloisRepresentationsPartII §AG2.7.9 | yes, on main and at the merge base | yes: infinitely many decomposed-generic witnesses avoiding any finite set | the changed item; was layer AG2.7 |
| §0.3 `solvable_preparation` | GlobalNumberFields Layer 1 | yes (completed roadmap) | yes: weak approximation with independent finite-place targets | unchanged item |
| §0.3 `solvable_preparation` | InverseGaloisAndArithmeticFundamentalGroups IG.2.4 | yes | yes: Hilbert subsets, finite avoidance | unchanged item |
| §0.3 `solvable_preparation` | InverseGaloisAndArithmeticFundamentalGroups IG.2.7 | yes | yes: Hilbert points under weak approximation with local open conditions | unchanged item |
| §0.3 `solvable_preparation` | ArithmeticGaloisRepresentations §§4.2–4.7 | yes | yes: §4.7 keeps residual image under linear disjointness | unchanged item |
| §0.3 `solvable_preparation` | EllipticCurves Layer 4 | yes, heading unchanged at this head | yes: local reduction types and the Tate curve | this pull request sections Layers 3, 4.5a, 4.5b and 8 there, not 4 |
| §0.3 `seed_modular` | GL2AutomorphicRepresentationsAndTransfer Layer R17.4 | yes, on main; folder identical at this head | yes: prime-cyclic descent (R17.4.4) and tower descent with twist choices (R17.4.10) | unchanged item |
| §0.3 `seed_modular`; fixed-pairing contract | ModularCurvesPartII §5.14 | yes, "Compactified twisted curves X(ρ)"; identical at this head | yes over ℚ: Y(ρ), X(ρ), frame isomorphism; §0.2 `fixed_pairing_twist` owns number fields | unchanged; `seed_modular`'s Needs names §5.14 twice |
| §0.3 `modular_elliptic_all_coefficients` | GL2AutomorphicRepresentationsAndTransfer R16.3–R16.6 and R17.4 | yes, on main; identical at this head | yes: R16.3.2 Steinberg parameter, R16.4.3–R16.4.4 (strong) multiplicity one | R16.6 is classical and Hilbert weights, unused over a CM base |
| §0.3 `modular_elliptic_all_coefficients` | NeronModelsAndSemistableAbelianVarieties §6.10 | yes, on main; identical at this head | yes: Λ^i H¹ of an abelian variety over a number field, strictly compatible, pure of weight i | unchanged item |
| §0.3 `modular_elliptic_all_coefficients` | FaltingsFinitenessAndIsogenyTheorems Layer R28.4 | yes, on main; identical at this head | yes: R28.4.5, V_ℓ(A) semisimple over a number field, every ℓ, for Brauer–Nesbitt | unchanged item |
| §0.3 `switch_five`, `switch_three`, `auxiliary_local_types` | ShimuraVarieties §5.6 `TauCeti.Shimura.cm_potential_good_reduction` | yes, on main; the name is §5.6's proposed name, declared at neither pin | yes: full-CM abelian variety over a number field has potentially good reduction everywhere | unchanged item |
| Exact supplier contracts, row for §8.6 | AutomorphicGaloisRepresentations §3.13 | yes, heading unchanged | yes: a geometric rank-one character is an algebraic Hecke-character avatar; §3.13 itself needs §AG2.0.4 | unchanged item |
| Exact supplier contracts, row for §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4, `AlgHeckeChar.galoisChar` | yes, on main | yes: the avatar, HT_τ={a_ιτ}, compatibility at v∤ℓ; no other AG2.0 section concerns characters | the changed item; was layer AG2.0 |

- Previous review (one finding, TeX braces in §5.1): repaired; lines 1381–1382 now read "`𝔽_p^×` has projective order p−1, … a generator of `𝔽_(p²)^×` has image of order (p²−1)/(p−1)=p+1".
- Source locators checked against the text: 2, both in §8.6: openai §9.4 on printed pp.27–28 (`openai` lines 1192–1225) and Theorem 1.1 on p.1 (line 20). The other seeded targets lie outside the changed and affected text and were not re-read.
- Cross-roadmap citations resolved: the 14 of the table, plus 36 further ids that this README cites in suppliers the pull request also changes, compared between the merge base and this head. AdelicImagesAndModularCurves §4.3; AutomorphicGaloisRepresentations §7.1; ModularityAndLanglandsExtensions §§2.18, 2.29; PotentialAutomorphyInfrastructure §§2.3, 2.5, 2.26; PotentialModularityAndCompatibleSystems §§1.1–1.4, 2.12–2.16. CrystallineLocalGlobalCompatibilityCM §§7.5–7.6, 8.7, 9.1–9.12 (all 15 present; no heading changed, only *Needs:* lines). EllipticCurves Layers 1, 2, 3, 4.5a and 5. All keep their headings and subjects.
- Elaboration of `Suggested.lean` (unchanged by the pull request): three `declaration uses sorry` warnings (lines 45, 73, 88), nothing else. No library declaration was opened anew: the diff touches no Lean statement.
- Dependency check: `depcheck: 35 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. The only note is the form note on `import Mathlib`, which is not raised.
- Files outside this folder: 87 roadmap folders change in total, all named as the pull request's own, and every changed file is a `README.md`.
- Open pull request #5417 also changes this README, in other lines (citation prose at lines 904, 1149, 1411, 1765, 2005, 2274). The two merge cleanly.

Overlap check: read EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityTotallyReal, PotentialModularityAndCompatibleSystems, AbelianSurfacesModularity; nothing shared with the changed text: Part II and TotallyReal cite AG2.7 and AG2.0 or this roadmap by layer, and AbelianSurfacesModularity owns the genus-two 2–3 switch.

Source independence: changed passages only; the two changed lines are citation lists with no source prose. §8.6 was also compared with `openai` §9.4: the longest shared run is "use the isobaric sum of the two characters" (8 words), a short statement the mathematics forces. Largest share `openai`, about 43 of about 91 locators. Contents were not compared again, because the diff adds, removes and reorders no layer.

Research link: the headline `imaginary_quadratic_modularity` is Theorem 1.1 of the OpenAI preprint (2026). It builds on Allen–Khare–Thorne (arXiv 2022), Caraiani–Newton (arXiv 2025) and ACC+ (Annals 2023), all of which the README cites; the line rests on the README and on `openai` §9.

## Not verifiable

- The algebraic Hecke-character notes cited in §8.6 (second Lemma 1, pp.9–10) were not opened: they lie outside the change, and the README names their host but not their author.

## Source issues

- none

## For the human reviewers

- Scope: the source holding the largest share of the locators, and the headline `imaginary_quadratic_modularity`, is a preprint dated 4 October 2026. It is held in a GitHub repository (first entry of README References), with no journal reference.
- Licence: that preprint is read from `github.com/openai/math` at a fixed revision; the repository's licence was not read in this review.

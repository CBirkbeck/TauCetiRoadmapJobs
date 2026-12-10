# Review of AnticyclotomicLocalUnits (pull request #4811 at e2faae5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 64 lines changed since `fac0236`. They are the closures of the seven remaining gap declarations, which came in with the merge of `main`; each new citation resolves to a section on `main` that states what is used, with hypotheses that cover the use, and the two passages where the merge had to combine both sides keep both sets of replacements. Accepted, with no finding, two small corrections (the description still describes a conflict with a pull request that has merged; one supplier citation of §0.2, in untouched text, names the wrong layer) and two format notes carried over; nothing is left for a human to decide.

## C01 — The description still announces a conflict with #5059, which has merged and is now part of this branch

A reader of the description is told that this README has two conflicts awaiting a merge order, when there is none left to settle. The description says: “In AnticyclotomicLocalUnits the change conflicts with #5059 in two passages: the Layer 5 Dependencies paragraph, … and Scope and ownership … Whichever merges second keeps both sets of replacements and both rewritten bullets.” #5059 is on `main`, this head has merged it, and both passages now carry both sides: the Layer 5 Dependencies paragraph (line 783) has the EllipticCurves Layer 3 and Layer 5 titles and AbelianVarietiesOverFiniteFields §4.6 beside GrossZagierAndArithmeticHeights §3.7 and ModularCurvesPartII §5.22, and Scope and ownership (lines 1077–1078) has both rewritten bullets.

The text that would be right: drop those two sentences, or replace them by “In AnticyclotomicLocalUnits the branch has merged `main`'s closures of the other seven gaps; the Layer 5 Dependencies paragraph and Scope and ownership keep both sets of replacements.” The sentence on #4628 and #4629 that follows stays as it is.

## C02 — Untouched text: §0.2 cites “LocalFieldsRamification Layer 1” for facts that roadmap states elsewhere

A reader who follows the *Needs:* line of §0.2 (line 94) lands on a layer about the lower breaks of cyclic `p`-power extensions, which says nothing of what the route uses: that norms preserve the principal-unit filtration and that the principal units are pro-`p`. In LocalFieldsRamification the first is §0.2 (“The unshifted norm inclusion”) and the second is among its Tau Ceti contracts (`TauCeti.unitFiltration_one_isProP`); the contract paragraph (line 1102) also speaks of “Layers 0–3”, and that roadmap has Layers 0–2. Citing “§0.2 and the Tau Ceti contract” in both places would make the pointer land. The statement of §0.2 is unaffected.

## N01 — §4.1 calls one supplier section by two labels

The route of §4.1 (line 538) and the contract (line 1172) cite ImaginaryQuadraticClassNumber “§2.3”, while the *Needs:* line (line 547) and the Layer 4 Dependencies line (line 623) say “H1.3, H2.1–H2.3”. Both resolve through that roadmap's “Former numbering” item; its present numbers in all four places would read as one citation.

## N02 — Untouched text: README, throughout: locators into a text extraction

Locators of the form “BKO21 line 339” (58 lines of the README carry one; in the passages changed here, “Win80 line 301; Win80 line 321” in the route of §0.3) stand beside the theorem and printed-page locators. A reader holding the published article cannot resolve them; the theorem and page locators already there suffice.

## Previous findings

- The previous review, of `fac0236`, had no finding (no R01) and no small correction.
- N01 — not repaired: lines 538, 547 and 623 are unchanged; written again above.
- N02 — not repaired: 58 lines still carry a `line N` locator; written again above.
- N03 — repaired: the README has no `gap:` token and no “must provide” contract left; the seven are now citations of PadicMeasuresIwasawaAlgebras §5.3, SelmerIwasawaCohomology §§3.22, 4.30 and four more sections (table below).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 finite-level freeness, now over SelmerIwasawaCohomology §4.30 (ii) | K=Φ, d=2, p=5, n=0,1; trivial ψ, cyclotomic tower | A_ψ-rank d·p^(2n): 2, 50; trivial component: cokernel of Z∞→Z(K_0) is ℤ_p, so (ii) rightly excludes it | agrees with §4.30 and its Checks | none |
| §0.2 coefficient extension of the unit limit, PadicMeasuresIwasawaAlgebras §5.3 | A=ℤ_p, W=O of rank 2; A=O, W unramified of rank e | W⊗lim M_i ≅ (lim M_i)^2 ≅ lim(M_i^2); both compact Hausdorff when the M_i are | covered | none |
| §0.5 coordinates, SelmerIwasawaCohomology §3.22 | d=2, quotient by γ₁−1; p=5, u=6 | X₁=0 leaves O[[X₂]], X₂↦γ̄₂−1; (1+X)^6−1 has linear coefficient 6, a unit, as §0.5's value 1+p=6 | agrees | none |
| §5.2 c_E∈ℤ_p×, GrossZagierAndArithmeticHeights §3.7 | p≥5, p∤N; nonoptimal 11a3 at p=5 | p>2 ✓, good reduction ⇒ semistable ✓, optimal ✓ ⇒ p∤c; 11a3: c=5, 5∤11, so optimality cannot be dropped | covered; README chooses the optimal curve | none |
| §5.8 fine mixed level, ModularCurvesPartII §5.22 | (N,M,p)=(27,6,5), (27,12,11), (32,8,7) | lcm 54, 108, 32, none divisible by p; M≥4 ✓; 9∣27 and 3≡3 mod 4; 4∣32 and 2≡2 mod 3, so Aut(E,C)={±1} everywhere | covered | none |
| §§6.3–6.4 Hecke on points, ModularCurvesPartII §17.11 (1), (3), (4) | p=5, s=1; a_p(E)=0 | p+1=6 subgroups = 5 outward + 1 inward; a_p∈ℤ ✓, p∤N ✓; Σ_D φ(z_D)=0 gives Tr x_2=−x_0, as §6.4 | agrees | none |
| §5.9 number-field models, LubinTateFormalModulesAndQuasiCanonicalLifts §0.4 | Φ=ℚ_(p²), r=1 | a quadratic field with p inert completes to Φ; towers by the stated induction | covered | none |

The rows of the previous review for the untouched statements stand as in that review, of `fac0236`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | PadicMeasuresIwasawaAlgebras §§4.2–4.5, 5.2, 5.3 | yes, on main | yes: §5.3 gives W⊗_A lim M_i ≅ lim(W⊗_A M_i), a homeomorphism, equivariant; §5.2 compact inverse systems; §§4.2–4.5 Λ-module structure, projectors and components | cases ℤ_p→O and O→W named in §5.3 |
| §0.2 | LocalFieldsRamification Layer 1 | yes, on main (completed) | not in Layer 1, which is on lower breaks of cyclic p-power extensions; the facts used are that roadmap's §0.2 (norm inclusion) and its Tau Ceti contract (pro-p of U(K,1)) | C02; untouched text |
| §0.2 | ProfiniteArithmetic §1.3 | yes, on main (completed) | yes: the continuous ℤ_ℓ-power on a pro-ℓ group, `TauCeti.IsProP.padicPow` | used at ℓ=p on principal units |
| §0.3 | ClassFieldTheory Layers 6, 8 | yes, on main | yes: Layer 6 the local class formation and finite local reciprocity; Layer 8 local existence and the class-field correspondence | — |
| §0.3 | PadicMeasuresIwasawaAlgebras §§4.2–4.5, 5.2 | yes, on main | yes: §5.2 topological Nakayama for the passage to the limit; §§4.2–4.5 as above | — |
| §0.3 | SelmerIwasawaCohomology §4.30 | yes, on main | yes: kernel (σ−1)Z(F′), cokernel ℤ_p, σ−1 injective; ψ≠1: kernel I_n | any r≥1, K/ℚ_p finite |
| §0.5 | PadicMeasuresIwasawaAlgebras §§4.2–4.5, 5.2 | yes, on main | yes: §4.5 the Iwasawa coordinate; §5.2 as above | — |
| §0.5 | SelmerIwasawaCohomology §§3.0, 3.22 | yes, on main | yes: coefficient change, basis change, X₁=0 specialization to §4.5's coordinate | finite free needed for the tensor form; unramified is |
| §1.2 | PadicMeasuresIwasawaAlgebras §§1.7, 5.2–5.3 | yes, on main | yes: §1.7 comparison with the completed group algebra; §5.3 coefficient extension of the limit | — |
| §1.2 | LubinTateFormalModulesAndQuasiCanonicalLifts LT.0 | yes, on main (Layer 0) | yes: formal modules, adic points, the normalized logarithm and its convergence | — |
| §2.3 | ClassFieldTheory Layers 6, 8 | yes, on main | yes: reciprocity and its compatibility along finite towers | — |
| §2.3 | ArithmeticGaloisDuality §§R02.1.2–R02.1.3 | yes, on main | yes: §R02.1.2 the sequence 0→lim¹H^(i−1)→Hⁱ(G,T)→lim Hⁱ(G,T_n)→0; §R02.1.3 lattice, rational and torsion coefficients | — |
| §2.3 | CompletedCohomologyPartII §§3.1–3.2 | yes, on main | yes: §3.1 the duals D_t, D_O with their topologies; §3.2 biduality for compact limits of finite modules and discrete torsion modules | no O-dual biduality with torsion, as the README uses it |
| §2.3 | PadicMeasuresIwasawaAlgebras §§1.7, 5.2–5.3 | yes, on main | yes, as in the row of §1.2 | — |
| §2.4 | ArithmeticGaloisDuality §§R02.1.2–R02.1.3 | yes, on main | yes, as in the row of §2.3 | — |
| §2.4 | CompletedCohomologyPartII §§3.1–3.2 | yes, on main | yes, as in the row of §2.3 | — |
| §2.4 | PadicMeasuresIwasawaAlgebras §§1.7, 5.2–5.3 | yes, on main | yes, as in the row of §1.2 | — |
| §5.2 | EllipticCurveModularity R29.5 | yes, on main (Layer R29.5) | yes: the parametrisation X₀(N_E)→E sending ∞ to O, through the modular quotient | — |
| §5.2 | ModularCurvesPartII §§5.2–5.3, 9.9–9.11, 13.2, 13.7, 16.5 | yes, on main | yes: integral coarse curves and base change; Hecke correspondences and trace; Jacobian Hecke operators; integral weight-two differentials; the quotient of J₀(N) | — |
| §5.2 | ModularCurves Layer 9 | yes, on main | yes: `[Γ₀(N)]` and cyclicity | — |
| §5.2 | GrossZagierAndArithmeticHeights §3.7 | yes, on main | yes: optimal, p>2 semistable ⇒ p∤c | on main, earlier in the merge order |
| §5.8 | ModularCurves Layers 5, 8, 9 | yes, on main | yes: fine affine curves after inverting N; `[Γ₁(N)]`; `[Γ₀(N)]` | — |
| §5.8 | ModularCurvesPartII §§3.2, 3.9, 5.2–5.3, 5.22 | yes, on main | yes: §5.22 items 1, 3, 4; §§3.2, 3.9 integral level stacks; §§5.2–5.3 coarse curves | M≥4, p∤lcm(N,M) |
| §5.9 | LubinTateFormalModulesAndQuasiCanonicalLifts LT.4, §0.4 | yes, on main | yes: §4.4 the supersingular elliptic comparison, Frobenius [sp] on 𝔽_(p²); §0.4 transports `WeierstrassCurve.formalPointHomAdicCompletion` | — |
| §6.3 | ModularCurvesPartII §§9.9–9.11, 13.2, 16.5, 17.11 | yes, on main | yes: §17.11 (1)–(4); the others as in the row of §5.2 | characteristic-zero points; README applies it to generic points |
| §6.3 | ModularCurves Layer 8 | yes, on main | yes, as in the row of §5.8 | — |
| §6.3 | LubinTateFormalModulesAndQuasiCanonicalLifts LT.7/lattice-neighbors | yes, on main (§7.6) | yes: p+1 neighbours, one of level s−1 and p of level s+1 for s≥1, stabilizer transitive on the outward ones | — |
| §6.4 | ModularCurvesPartII §§9.11, 17.11 | yes, on main | yes: §17.11 (1)–(4) | — |

- Provenance of the change: `main` has not changed this folder since the merge base, and the folder differs from the merge base by the same 24 lines as at `fac0236`; the 64 lines are `main`'s. No conflict marker; the two combined passages (Layer 5 Dependencies, Scope and ownership) hold both sides.
- Source locators checked in the changed passages: 3. Win80 Lemma 5.2 (Win80 line 192, printed pp. 93–94) and the Proposition of §4, part (i) (Win80 line 141, printed p. 92); AU96 Theorem A (AU96 line 49, the article's first page, 269); BKO21 Theorem 5.5(ii) and its proof (BKO21 line 746). Seeded sample: §§0.2, 0.3, 5.2, 5.8, 6.3 fall in the change and are the rows above.
- Cross-roadmap citations resolved: 28 rows, one for each roadmap cited by the *Needs:* line of each changed section, every cited section opened on `main`; 7 are newly cited and none is changed by this pull request (its change to PadicMeasuresIwasawaAlgebras adds §2.13 only). One label does not land on what is used (C02).
- Pull request text: the live title and description were read against this head. One stale passage (C01). “Every cited roadmap is on `main`” holds; the sentence on #4628 and #4629 concerns the 24 lines, which are unchanged, and stands as verified in the previous review. Five later commits on the pull request touch no file of this folder.
- Record: no layer or item of the README at the merge base is removed or retitled; one contract heading gains a second supplier's name, as before.
- Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII; nothing shared. The change adds citations only and no owned object; no cited id is dropped by an open pull request.
- Dependency check, run as prescribed: `depcheck: 33 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all pass (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` the only warning (line 62, `exists_auxiliaryQuadraticField`, unchanged).

Source independence: changed passages only; 4 passages compared with 3 sources (Win80, AU96, BKO21), none shared; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap's end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); InertAnticyclotomicCMMainConjecture on main builds on it. Rests on the README's Summary and BKO21 §§3, 5.

## Not verifiable

- Wiles78 and Kato93: settled as uncertified; no changed passage cites them.
- The description's account of the conflicts with #4628 and #4629 was not recomputed against their present heads; it stands on the previous review's trial merges and on the 24 lines being unchanged.

## Source issues

- none

## For the human reviewers

- none

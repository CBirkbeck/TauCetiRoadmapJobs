# Review of PrismaticCohomologyPartIII (pull request #5331 at 5797591)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 183 changed lines since `1345a6e`. The eight sections added at the end of Layer 6 (§§6.34–6.41) and the five list lines were checked in full. Every Check and degenerate case was recomputed, the 17 source locators were read in CS, BG80 and the Stacks project, every supplier citation was resolved against EnhancedDerivedSheaves, DerivedModuleAlgebra and SchemeAndStackFoundations, and the 20 cited Mathlib and Tau Ceti names elaborate at the pins; there is no finding. The verdict is accepted with two small corrections and two format notes, none blocking. The first correction: §6.39 attributes the case of a nonzero ideal to locators that give only the zero ideal. The second is in untouched text: §6.0 could now cite §§6.35–6.37. Nothing is left for the human reviewers to decide.

## C01 — §6.39 says its statement is that of the sources, but the cited locators only give the case `J = 0`

A reader who opens the locators to see why every quotient `B̃/J` splits its faithfully flat étale algebras will not find it there. The case `J ≠ 0` is the one the consumer relies on. CS Lemma 5.3.1 with Remark 5.3.2 (p.58) gives an ind-étale `B̃` with no nonsplit étale covers, which is the case `J = 0`. Stacks Tag 04D1 (Lemma 10.143.10) lifts an étale `B̃/J`-algebra `E` to an étale `B̃`-algebra `S` with `S/JS ≅ E`, but that lift need not be faithfully flat over `B̃`. CS draws the quotient case in one line, also from Tag 04D1, in the proof of Theorem 5.6.6 (p.75). The statement is true, and the missing step is short. The image of `Spec S` is open and contains `V(J)`, so finitely many `f₁, …, f_k ∈ J` have `D(f_i)` covering its complement. Then `S × ∏ B̃_(f_i)` is faithfully flat and étale with reduction `E` modulo `J`, and a section of it reduces to a section of `E`.

The smallest repair is to replace "The statement is that of the sources and is not derived in this section" (line 710) by that sentence. Alternatively, add "CS, proof of Theorem 5.6.6, p.75" to the locators (the consumer's README already cites Theorem 5.6.6, p.75) and say that the case `J ≠ 0` is drawn there.

## C02 — Untouched text: §6.0 (lines 56 and 64) still constructs animated flat cohomology and the deformation fibre sequence in its own proof route, without citing §§6.35–6.37, which now state them

§6.37 says that the proof routes of §6.0 use it. Yet §6.0's second Needs line (line 56) lists none of §§6.35–6.37, and the first sentences of its proof route (line 64) still construct the same objects. An implementer therefore meets one construction described in two places. A separate pull request could add §§6.35–6.37 to that Needs line and shorten those sentences of the route to the citation. This creates no cycle, since §§6.35–6.37 do not need §6.0. A supplier addition may not edit these lines, so this does not concern the present change.

## N01 — The new list lines record EnhancedDerivedSheaves §E5:cotangent-export.1 for §§6.35–6.38 and §6.37 only, although §6.40 also uses it

This applies to the sentence appended to Layer 6's Dependencies (line 850) and to the EnhancedDerivedSheaves row of the supplier contracts (line 1637). §6.40 uses *cotangentComplex_ordinary* and *cotangentComplex_corepresents* from that section, and its Needs line lists it. Adding §6.40 to both lines would make the record complete.

## N02 — The downstream paragraph added at line 1579 names only FlatCohomologyOfHenselianAndCompleteRings

The same pull request makes PurityForFlatCohomology cite §6.34 in its §3.8 and §6.35 in its §§3.8–3.9. One sentence would record that.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.34 flatness over animated rings (sample) | `T = 𝔽_p ⊗ᴸ_(𝔽_p[x]) 𝔽_p`, `M = π₀T`; discrete `T` | `π₁T ⊗ π₀M = 𝔽_p` but `π₁M = 0`, so not flat; discrete `T` forces `π_iM = 0` for `i > 0`; CS §5.2.1, p.53, same definition | holds | none |
| §6.34 tensor formula | `T = ℤ`, `M = N = ℤ/p`; flat `M = ℚ` | non-flat: `Tor₁ = ℤ/p` against `π₁N ⊗ π₀M = 0`; flat: `π_i(N ⊗ ℚ) = π_iN ⊗ ℚ`; `ℚ ⊗ 𝔽_p = 0`, not faithful | holds; Checks true | none |
| §6.34 nilpotent detection | `ℤ → 𝔽_p` with `ℓ ≠ p`; `T → π₀T`, `T` as above | `𝔽_p ⊗ᴸ ℤ/ℓ = 0` flat, `ℤ/ℓ` not; `𝔽_p ⊗_T 𝔽_p` has `π_(2k) = 𝔽_p`, non-flat on both sides; CS Lemma 5.2.2, pp.53–54 | holds | none |
| §6.35 descent in degrees `≤ 0` | `B = 𝔽_p`, `T = 𝔽_p ⊕ 𝔽_p[1]`, `G = 𝔾_a`; `T = 0` | `H⁻¹ = π₁T = 𝔽_p`, `H⁰ = 𝔽_p`; the empty family covers `0`, so `RΓ = 0`; CS (5.2.5.1), p.55 | holds | none |
| §6.35 fppf against étale | `G = α_p`, `T = 𝔽_p[t]` | Frobenius sequence gives `H¹_fppf = 𝔽_p[t]/𝔽_p[t^p] ∋ t ≠ 0`; étale algebras are reduced, so `RΓ_ét = 0`; CS §5.2.5 | holds | none |
| §6.36 Bégueri resolution | `G = μ_n`; trivial `G`; constant `f = 2` over `𝔽_5` | `ker d`: `f(i) = f(1)^i`, `f(1)^n = 1`, giving `μ_n`; trivial: `Q = 𝔾_m`, `d = id`; `d(2) = 2`, opposite convention `3`; BG80 Prop. 2.2.1, p.25 | holds | none |
| §6.36 proof route | law `(x,χ)(y,ψ) = (xy·c(χ,ψ), χψ)` | associativity is the stated cocycle identity; a section is homomorphic iff `c = s(χψ)/(s(χ)s(ψ)) = d(s⁻¹)`; unit `(c(e,e)⁻¹, e)` | holds | none |
| §6.37 deformation sequence (sample) | `𝔾_m` with `T′ = T ⊕ M` discrete; `μ_p` with `𝔽_p ⊕ 𝔽_p[1] → 𝔽_p` | fibre `M`, `H¹ = H² = 0`, so Pic is bijective; `e^*L = 𝔽_p[1] ⊕ 𝔽_p`, `H⁰ = 𝔽_p ≠ μ_p(𝔽_p) = 0`; CS Theorem 5.2.8, p.57 | holds | none |
| §6.38 `π₀` of a derived completion | `T = ℤ`, `a = p`; `a^N`-bounded torsion; unit `a` | `π₁ = 0`, `π₀ = ℤ_p`; transitions `×a` on `T[aⁿ]`, `N`-fold zero, so `lim¹ = 0`; all zero; CS Lemma 5.3.4, pp.58–59 | holds | none |
| §6.39 split ind-étale covers | `B = ℚ`; `E = 0`; `J = B̃` | `x² − 2` étale (discriminant 8), so `√2 ∈ B̃`; `0` maps to no nonzero ring; zero quotient; locators give `J = 0` and étale lifting only | holds | C01 |
| §6.40 (1) square-zero surjections (sample) | `ℤ/p² → 𝔽_p`, `G = 𝔾_m`; `ℤ/p³ → 𝔽_p` | no ring map `𝔽_p → ℤ/p²`, so `d ≠ 0`; orders `p`, `p(p−1)`, `p−1`; `p·p = p² ≠ 0` in kernel; CS Example 5.1.10 (2), p.51 | holds | none |
| §6.40 (2) Postnikov stages | `C = ℤ/p²`, `c = p`, `m = 0`, `G = 𝔾_m` | `H⁻¹(T, 𝔾_m) ≅ π₁T = pℤ/p² ≅ 𝔽_p`, while `H⁻¹(𝔽_p, 𝔾_m) = 0`; `τ_(≤m+2)L = π_(m+1)[m+2]`; CS Example 5.1.10 (3), p.52 | holds | none |
| §6.40 (3) base change | `ℤ/p² → 𝔽_p` along `S′ = 𝔽_p`; `S′ = 0`; `C/ᴸpⁿ → C/ᴸpⁿ⁻¹` | `π_iS = Tor_i^(ℤ/p²)(𝔽_p, 𝔽_p) = 𝔽_p`; fibre has `π_i = 𝔽_p = π_iM_S`; `0 → 0`; ideal `C/ᴸp` | holds | none |
| §6.40 (4) derived completion | `ℤ ⊕ V → ℤ`, `V = ⊕ℤ`, `a = (p)`; empty tuple; unit | ideal `V^∧ ∋ (pⁿ)ₙ ∉ ⊕ℤ_p`; `π₋₁M^∧ = lim¹` of surjections, `= 0`; identity; all zero | holds | none |
| §6.41 descent (sample) | `A = ℤ_p`, `a = p`; constant `A^k = ℤ_p × ℚ_p`, `𝔽_p`, `ℚ_p` | `Ā^k = 𝔽_p`, completed Tot `ℤ_p`, uncompleted `ℤ_p × ℚ_p`; `π₁Ā⁰ = 𝔽_p` non-flat, Tot `𝔽_p`; `L₀ → 0` not faithful | holds; Checks true | none |
| §6.41 proof route | `π₀A/(aⁿ) → π₀A/I`; `π_iM = 0` for `i < −s` | kernel has `r` generators with `n`-th powers `0`, nilpotent of order `≤ r(n−1)+1`; `M/ᴸ(aⁿ)[s]` connective; CS pp.55, 78, 80 | holds | none |
| Headline theorems §§6.3, 6.7, 6.27 | `Suggested.lean`, unchanged by the change | three `sorry` warnings only; no declaration added, removed or restated | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.34 | EnhancedDerivedSheaves §E5:animation.1 | yes | yes | `AnimAlg_R`, animated pushouts |
| §6.34 | EnhancedDerivedSheaves §E5:animation.4 | yes | yes | `Mod_B`, base change `− ⊗ᴸ_A B` |
| §6.35 | EnhancedDerivedSheaves §§E5:animation.1, E5:animation.4 | yes | yes | animated algebras and modules |
| §6.35 | EnhancedDerivedSheaves Layer E2 | yes | yes | sheaves of spaces on sites (§E2.7, HTT 6.2.2), hypercovers (§E2.6) |
| §6.35 | SchemeAndStackFoundations §2.9a | yes, on main | yes | `H^i_fppf` on the big fppf site |
| §6.35 | SchemeAndStackFoundations §§2.1–2.6 | yes | yes | small étale sites |
| §6.36 | SchemeAndStackFoundations §2.25 | yes, added by this pull request | yes | *extGm_locallySplit* for every `S`-scheme `T`; Tau Ceti's finite locally free category is such a `GrpObj` |
| §6.37 | DerivedModuleAlgebra §0.4 | yes | yes | `Algebra.CotangentComplex` |
| §6.37 | EnhancedDerivedSheaves §E5:cotangent-export.1 | yes | yes | *squareZeroExtension*, *derivedDerivations* |
| §6.38 | DerivedModuleAlgebra §§1.1, 1.4, 1.6 | yes | yes | derived limits, Koszul tower, completion over `ℤ[x]` |
| §6.38 | EnhancedDerivedSheaves §E2:towers.1 | yes | yes | *derivedTowerLimit*; *derivedLimitFiltration* with `I = ℕ`, `d = 1`, `(F¹)² = 0` |
| §6.38 | EnhancedDerivedSheaves §§E5:animation.1, E5:animation.4 | yes | yes | *animatedToCAlg* |
| §6.40 | DerivedModuleAlgebra §§0.4, 0.6, 0.7, 0.10 | yes | yes | §0.6 in its Exal form; `Hom(J/J², M)` comes from §0.7's two-term model |
| §6.40 | DerivedModuleAlgebra §§1.1, 1.3, 1.4, 1.6 | yes | yes | completion of modules and algebras |
| §6.40 | EnhancedDerivedSheaves §E5:cotangent-export.1 | yes | yes | *cotangentComplex_ordinary*, *cotangentComplex_corepresents*, compatible with base squares |
| §6.40 | EnhancedDerivedSheaves §§E5:animation.1, E5:animation.4 | yes | yes | limits on anima, underlying modules |
| §6.41 | DerivedModuleAlgebra §0.2 | yes | yes | extension–restriction adjunction |
| §6.41 | DerivedModuleAlgebra §§1.2, 1.3, 1.4 | yes | yes | completeness, tested on each `H^j` (§1.2) |
| §6.41 | EnhancedDerivedSheaves §§E5:animation.1, E5:animation.4 | yes | yes | animated algebras and modules |

- Source locators read against the text: 17 in the changed passages. In CS (arXiv v3): §5.1.11, p.52; §5.2.1 and Lemma 5.2.2, pp.53–54; §5.2.3, p.54; §5.2.5 and (5.2.5.1), p.55; Theorem 5.2.8, p.57; Example 5.1.10 (2)–(3), pp.51–52; Lemma 5.3.1 and Remark 5.3.2, p.58; Lemma 5.3.4, pp.58–59; the proof of Lemma 5.7.1, p.78; the proof of Theorem 5.7.2, p.80. Also BG80 Proposition 2.2.1, pp.25–27, and Stacks Tag 04D1 (Lemma 10.143.10). The proof of CS Theorem 5.6.6 (p.75) was read for C01. All agree (CS lines 2134–2147, 2200–2300, 2356–2363, 2408–2443, 3150–3159, 3261–3297, 3352–3361; BG80 lines 724–797; Stacks algebra line 18048).
- Library names: 20 cited names were elaborated with `#check` at the pins, all with the stated types:
  - Mathlib: `Module.Flat`, `Module.FaithfullyFlat`, `Algebra.Etale`, `CommHopfAlgCat`.
  - Tau Ceti: `TauCeti/AlgebraicGeometry/AffineGroupScheme/CartierDuality/FiniteLocallyFree.lean` 122, 378; `…/CartierDuality/BaseChange.lean` 172; `…/AffineGroupScheme/Points.lean` 36; `TauCeti/RingTheory/WeilRestriction/Basic.lean` 244, 481; `…/WeilRestriction/Smooth.lean` 58; `TauCeti/Algebra/AlgebraicGroup/MultiplicativeGroup/WeilRestriction/Basic.lean` 75; `TauCeti/Algebra/Polynomial/Laurent/Smooth.lean` 35; `TauCeti/Algebra/AlgebraicGroup/Fppf/Basic.lean` 80; `TauCeti/Algebra/Category/CommAlgCat/Fppf.lean` 89; `TauCeti/Algebra/Category/ModuleCat/Tower/Milnor/Basic.lean` 526, 543, 557; `TauCeti/RingTheory/Etale/IndEtale.lean` 86.
- Cross-roadmap citations: the 19 supplier citations of the changed sections were resolved (table above). The downstream line at 1579 was checked against the 20 citations of §§6.34–6.41 in FlatCohomologyOfHenselianAndCompleteRings (its §§1.1–1.6, 2.0, 3.1 and 3.2), with an exact match. The added contract rows (lines 1637–1638) and the BG80 entry (line 1709, Numdam) are true.
- Record against `1345a6e`: no heading or id is removed or retitled; one old line (Layer 6 Dependencies) is grown at its end; §6.34 follows §6.33; no other open pull request adds these ids.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`. `Suggested.lean` (unchanged) elaborates with three `sorry` warnings only.
- Seeded sample: §§6.34, 6.37, 6.40 and 6.41 lie in the change and were read at their locators. §§6.1, 6.2, 6.3, 6.5, 6.15, 6.16, 6.19, 6.21, 6.27, 7.11 and 7.16 lie in untouched, unaffected text and were not re-read.
- Pull request text: the title and description were read against the head. Their table row, the notes on §§6.37, 6.40 and 6.41 and the source issue agree with it, and the description leaves no change to this folder unstated.

Downstream use: FlatCohomologyOfHenselianAndCompleteRings §3.2, square-zero step, 5 clauses: animated `RΓ_fppf` → §6.35; fibre sequence → §6.37; square-zero surjections and Postnikov stages → §6.40 (1)–(2); base change and completion keep the extension, with ideal `M ⊗̂ A^k` → §6.40 (3)–(4); `M ≃ Rlim_Δ(M ⊗̂ A^•)` for a bounded-below complete `M` → §6.41.

Downstream use: FlatCohomologyOfHenselianAndCompleteRings §1.5, 3 clauses: split ind-étale covers of all quotients → §6.39; `π₀` of a principal derived completion → §6.38; Bégueri resolution with smooth `H` and `Q` → §6.36.

Overlap check: read PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIV and BreuilKisinModules (on main) and AInfCohomology (open). None of them states flatness over animated rings, animated flat cohomology, the Bégueri resolution, the deformation sequence, animated square-zero extensions, `π₀` of a derived completion, split ind-étale covers or complete-module hyperdescent. PurityForFlatCohomology and FlatCohomologyOfHenselianAndCompleteRings cite these from this roadmap, which owns them; PurityForFlatCohomology on main already assigns their construction to §6.0. LanglandsParameterStacks §1.7 (Čech descent of module categories) is narrower than §6.41. DerivedModuleAlgebra §1.12 (ordinary rings, `I`-completely flat terms) is also narrower, and §6.41 names it. EnhancedDerivedSheaves E5:animation defines no flatness. The open pull requests were searched by object, with no second owner found.

Source independence: 24 passages compared with 3 sources (changed passages only); none is shared beyond forced statements, the longest common run being six words of a hypothesis list (CS Theorem 5.2.8); largest share CS, 15 of 17 locators in the changed passages; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 6 states Bhatt–Scholze's étale comparison (Prisms, 2022) and the syntomic complexes of Bhatt–Morrow–Scholze (2019) and Bhatt–Mathew (2023); Layer 7 states Bhatt–Scholze's F-crystal theorem (2023). §§6.34–6.41 are the animated flat-cohomology inputs of Česnavičius–Scholze, Purity for flat cohomology, §§5.1–5.7. Rests on the README's summary and references and on CS as read.

## Not verifiable

- none: every text the changed passages cite was read (CS arXiv v3, BG80 from Numdam, the Stacks project).

## Source issues

- **Misprint** in CS at the proof of Theorem 5.7.2, p.80: the source says that fpqc hyperdescent for modules gives `M` as the totalization of the uncompleted derived tensor products with the terms `A^•`; it should be the completed tensor products, as in the proof of Lemma 5.7.1, p.78, since `A → A^•` is faithfully flat only modulo `I`; affects nothing.
- **Gap** in CS at the proof of Theorem 5.6.6, p.75: the source deduces from Stacks Lemma 04D1 that each `A/ᴸaⁿ` has no nonsplit étale covers; 04D1 lifts an étale algebra without preserving faithful flatness, so a localisation step at elements of the ideal is needed; affects nothing.

## For the human reviewers

- none

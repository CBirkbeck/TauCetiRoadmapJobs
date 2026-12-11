# Review of PrismaticCohomologyPartIII (pull request #5331 at 5797591)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 183 changed lines since `1345a6e`. The eight sections added at the end of Layer 6 (§§6.34–6.41) and the five added list lines were checked in full: every Check and degenerate case was recomputed, the 17 source locators were read in CS, BG80 and the Stacks project, the supplier citations were resolved against EnhancedDerivedSheaves, DerivedModuleAlgebra and SchemeAndStackFoundations, and the 20 cited Mathlib and Tau Ceti names elaborate at the pins. There is no finding, so the verdict is accepted, with two small corrections and two format notes, none blocking. The head is the one the previous review read, which had no finding to repair; its four remarks still apply and are repeated below. Nothing is left for the human reviewers to decide.

## C01 — §6.39 says its statement is that of the sources, but the cited locators give only the case `J = 0` and the lifting of étale algebras

A reader who opens the locators to see why every quotient `B̃/J` splits its faithfully flat étale algebras does not find that there, and the case `J ≠ 0` is the one the consumer uses. CS Lemma 5.3.1 with Remark 5.3.2 (p.58) gives an ind-étale `B̃` without nonsplit étale covers, the case `J = 0`. Stacks Tag 04D1 (Lemma 10.143.10) lifts an étale `B̃/J`-algebra `E` to an étale `B̃`-algebra `S` with `S/JS ≅ E`, but `S` need not be faithfully flat over `B̃`. CS draws the quotient case in one line in the proof of Theorem 5.6.6 (p.75), also from Tag 04D1. The statement is true, by a short step: the image of `Spec S` is open and contains `V(J)`, so its complement is `V(K)` with `K + J = B̃`; writing `1 = k + j` with `j ∈ J` gives `V(K) ⊂ D(j)`, so `S × B̃_j` is faithfully flat and étale over `B̃` with reduction `E` modulo `J`, and a section of it reduces to a section of `E`.

The smallest repair is to replace "The statement is that of the sources and is not derived in this section" (line 710) by that step. Alternatively add "CS, proof of Theorem 5.6.6, p.75" to the locators (the consumer's README already gives that locator) and say that the case `J ≠ 0` is drawn there.

## C02 — Untouched text: §6.0 (README lines 56 and 64) still constructs animated flat cohomology and the deformation fibre sequence inside its proof route, without citing §§6.35–6.37, which now state them

§6.37 says that the proof routes of §6.0 use it, but the second Needs line of §6.0 (line 56) lists none of §§6.35–6.37, and the first sentences of its proof route (line 64) still describe the same constructions. An implementer meets one construction in two places. A separate pull request could add §§6.35–6.37 to that Needs line and shorten those sentences to the citation; no cycle arises, since §§6.35–6.37 do not need §6.0. A supplier addition may not edit those lines, so this is not asked of the present change.

## N01 — The added list lines record EnhancedDerivedSheaves §E5:cotangent-export.1 for §§6.35–6.38 and for §6.37, although §6.40 uses it too

This concerns the sentence appended to Layer 6's Dependencies (line 850) and the EnhancedDerivedSheaves row of the supplier contracts (line 1637). §6.40 uses the comparison with the ordinary cotangent complex and the universal property of derivations from that section, and its Needs line lists it. Naming §6.40 in both lines would complete the record.

## N02 — The downstream sentence added at line 1579 names only FlatCohomologyOfHenselianAndCompleteRings

In the same pull request PurityForFlatCohomology cites §6.34 and §6.35 in its §§3.8–3.9. One more sentence would record that.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.34 flatness over animated rings | `T = 𝔽_p ⊗ᴸ_(𝔽_p[x]) 𝔽_p`, `M = π₀T`; discrete `T` | `π₁T ⊗ π₀M = 𝔽_p`, `π₁M = 0`: not flat; discrete `T` forces `π_iM = 0`, `i > 0`; CS §5.2.1, p.53 same definition | holds | none |
| §6.34 tensor formula, nilpotent detection | `ℤ`, `M = N = ℤ/p`; `ℤ → 𝔽_p`, `ℤ/ℓ`; connective `M` with `T′ ⊗ᴸ M = 0` | `Tor₁ = ℤ/p` against `0`; `𝔽_p ⊗ᴸ ℤ/ℓ = 0` flat, `ℤ/ℓ` not; `π₀M = Jπ₀M` gives `π₀M = 0`, then inductively `M = 0`; CS Lemma 5.2.2 | holds | none |
| §6.35 points and descent | `T = 𝔽_p ⊕ 𝔽_p[1]`, `𝔾_a`; `T = 0`; `α_p` on `𝔽_p[t]` | `H⁻¹ = π₁T = 𝔽_p`; empty cover gives `0`; `H¹_fppf = 𝔽_p[t]/𝔽_p[t^p] ∋ t ≠ 0`, étale presheaf `0`; CS (5.2.5.1), p.55 | holds | none |
| §6.36 Bégueri resolution | `μ_n`; trivial group; `f = 2` over `𝔽_5`; section `s` of `E_c` | `f(i) = f(1)^i`, `f(1)^n = 1`; `d = id`; `d(f) = 2`, opposite sign `2·4⁻¹ = 3`; `s` homomorphic iff `c = s(χψ)/(s(χ)s(ψ)) = d(s⁻¹)`; BG80 Prop. 2.2.1 with `X = G^*` | holds | none |
| §6.37 deformation sequence | `𝔾_m`, `T ⊕ M` discrete; `μ_p`, `𝔽_p ⊕ 𝔽_p[1] → 𝔽_p`; `M = 0` | fibre `M`, `H¹(M) = H²(M) = 0`, Pic bijective; `e^*L = 𝔽_p[1] ⊕ 𝔽_p`, fibre `𝔽_p ⊕ 𝔽_p[1]`, `H⁰ = 0 ⊕ 𝔽_p`; identity; CS Theorem 5.2.8, p.57 | holds | none |
| §6.38 `π₀` of a derived completion | `ℤ`, `p`; bounded `a`-torsion; unit `a` | `π₁ = 0`, `π₀ = ℤ_p`; Koszul transition is `×a` on `T[aⁿ]`, `N` steps give `0`, `lim¹ = 0`; zero ring; CS Lemma 5.3.4, pp.58–59 | holds | none |
| §6.39 split ind-étale covers (sample) | `B = ℚ`; `E = 0`; `J = B̃`; `J ≠ 0` general | discriminant of `x² − 2` is `8`, unit: `√2 ∈ B̃`; no map `0 →` nonzero ring; zero quotient; `S × B̃_j` reduces to `E × 0` | holds | C01 |
| §6.40 (1) square-zero surjections | `ℤ/p² → 𝔽_p`, `𝔾_m`; `ℤ/p³ → 𝔽_p`; `ℤ/pⁿ → ℤ/pⁿ⁻¹` | `H⁻¹L = J/J² = M`, `H⁰L = 0`; orders `p`, `p(p−1)`, `p−1`; `p·p ≠ 0`; `2n − 2 ≥ n` iff `n ≥ 2`; CS Example 5.1.10 (2), p.51 | holds | none |
| §6.40 (2) Postnikov stages | `C = ℤ/p²`, `c = p`, `m = 0` | fibre `(m+1)`-connective, so `π_(m+2)L = π_(m+1)T`; `π₁T = pℤ/p² ≅ 𝔽_p = H⁻¹(T, 𝔾_m)`, `H⁻¹(𝔽_p, 𝔾_m) = 0`; CS Example 5.1.10 (3), p.52 | holds | none |
| §6.40 (3)–(4) base change, completion | `S′ = 𝔽_p` over `ℤ/p²`; `C/ᴸpⁿ`; `ℤ ⊕ V → ℤ`, `V = ⊕ℤ`; empty tuple; unit | `S′ ⊗ M = M ⊗_T S`; `π_i` fibre `= π_(i+1)S = 𝔽_p = π_iM_S`; ideal `C/ᴸp`; `(pⁿ)ₙ ∈ V^∧ ∖ ⊕ℤ_p`; identity; zero | holds | none |
| §6.40 *squareZero_linear* | homotopies `h`, `k = p(h)` | `p` carries `(d∘k)⁻¹` then `h` to `k⁻¹` then `k`, the identity of `f` | holds | none |
| §6.41 descent (sample) | `ℤ_p`, `a = p`; constant `A^k = ℤ_p × ℚ_p`, `𝔽_p`, `ℚ_p`; empty tuple; unit | `Ā = 𝔽_p`, completed Tot `ℤ_p`, uncompleted `ℤ_p × ℚ_p`; `π₁Ā⁰ = 𝔽_p`, Tot `𝔽_p ≠ ℤ_p`; `𝔽_p → 0` not faithful; plain hyperdescent; both sides `0` | holds | none |
| §6.41 proof route | `A_n → A/ᴸ(a)`; `π_iM = 0`, `i < −s` | kernel on `π₀` generated by `r` elements with `n`-th power `0`; `A_n^m ⊗ L_m = Ā^m`; `M/ᴸ(aⁿ)[s]` connective; limits over `n` and `Δ` commute; CS pp.55, 78, 80 | holds | none |
| Headline theorems of §§6.3, 6.7, 6.27 | `Suggested.lean`, not changed | elaborates with three `sorry` warnings and no other message; no declaration added, removed or restated | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.34 | EnhancedDerivedSheaves §§E5:animation.1, E5:animation.4 | yes | yes | animated algebras, pushouts, `Mod_T`, base change |
| §6.35 | EnhancedDerivedSheaves §§E5:animation.1, E5:animation.4 | yes | yes | animated `B`-algebras as `PΣ`; modules |
| §6.35 | EnhancedDerivedSheaves Layer E2 | yes | yes | sheaves of spaces on sites, hypercover descent |
| §6.35 | SchemeAndStackFoundations §2.9a | yes | yes | fppf cohomology on the big fppf site |
| §6.35 | SchemeAndStackFoundations §§2.1–2.6 | yes | yes | sheaf cohomology on sites, used for the small étale site |
| §6.36 | SchemeAndStackFoundations §2.25 | yes, added by this pull request | yes | *extGm_locallySplit* for every `S`-scheme `T`, finite locally free commutative `X` |
| §6.37 | DerivedModuleAlgebra §0.4 | yes | yes | `Algebra.CotangentComplex` |
| §6.37 | EnhancedDerivedSheaves §E5:cotangent-export.1 | yes | yes | *squareZeroExtension*, *derivedDerivations* |
| §6.38 | DerivedModuleAlgebra §§1.1, 1.4, 1.6 | yes | yes | derived limits, Koszul tower, algebra completion |
| §6.38 | EnhancedDerivedSheaves §E2:towers.1 | yes | yes | *derivedTowerLimit*; *derivedLimitFiltration* gives `F^(d+1) = 0`, `F^s·F^t ⊆ F^(s+t)`, so `(F¹)² = 0` for `d = 1` |
| §6.38 | EnhancedDerivedSheaves §§E5:animation.1, E5:animation.4 | yes | yes | *animatedToCAlg* |
| §6.40 | DerivedModuleAlgebra §§0.4, 0.6, 0.7, 0.10 | yes | yes | §0.6 gives the `Exal` form; the two-term model `[J/J² → Ω ⊗ B]` is §0.7 |
| §6.40 | DerivedModuleAlgebra §§1.1, 1.3, 1.4, 1.6 | yes | yes | Milnor sequence, completion of modules and algebras |
| §6.40 | EnhancedDerivedSheaves §E5:cotangent-export.1 | yes | yes | *cotangentComplex_ordinary*, *cotangentComplex_corepresents*, compatible with base squares |
| §6.40 | EnhancedDerivedSheaves §§E5:animation.1, E5:animation.4 | yes | yes | limits on underlying anima, underlying modules |
| §6.41 | DerivedModuleAlgebra §0.2 | yes | yes | derived tensor and extension–restriction |
| §6.41 | DerivedModuleAlgebra §§1.2, 1.3, 1.4 | yes | yes | derived completeness, completion, Koszul tower |
| §6.41 | EnhancedDerivedSheaves §§E5:animation.1, E5:animation.4 | yes | yes | animated algebras and modules |

- Source locators read against the text: 17, all in the changed passages. CS (arXiv v3): §5.1.11, p.52; §5.2.1 and Lemma 5.2.2, pp.53–54; §5.2.3, p.54; §5.2.5 and (5.2.5.1), p.55; Theorem 5.2.8, p.57; Example 5.1.10 (2)–(3), pp.51–52; Lemma 5.3.1 and Remark 5.3.2, p.58; Lemma 5.3.4, pp.58–59; proof of Lemma 5.7.1, p.78; proof of Theorem 5.7.2, p.80 (CS lines 2134–2147, 2149–2164, 2200–2254, 2279–2307, 2356–2363, 2408–2443, 3261–3287, 3352–3361). BG80 Proposition 2.2.1 and proof, printed pp.25–27, §2.1 from p.22 (BG80 lines 632, 724–793). Stacks Lemma 10.143.10, Tag 04D1. The proof of CS Theorem 5.6.6, p.75 (line 3159), was read for C01. All agree.
- Library names: the 20 names cited by the added sections were elaborated with `#check` at the pins and have the stated types (Mathlib `Module.Flat`, `Module.FaithfullyFlat`, `Algebra.Etale`, `CommHopfAlgCat`; the 16 Tau Ceti names of §§6.35, 6.36, 6.38 and 6.39, among them `TauCeti.HopfAlgebra.pointsFppfSheaf`, valued in groups on `TauCeti.CommAlgCat.fppfTopology`, and `TauCeti.Algebra.IndEtale`, a filtered colimit of étale algebras).
- Cross-roadmap citations: the supplier citations of the added sections were resolved at this head (table above). The downstream sentence at line 1579 was compared with every citation of §§6.34–6.41 in the layers of FlatCohomologyOfHenselianAndCompleteRings, and matches section by section. The two contract rows (lines 1637–1638) and the BG80 reference (line 1709) are true. Every source locator of the added sections occurs in the consumer's README at this head.
- Record against `1345a6e`: no heading or id removed or retitled; one old line (Layer 6 Dependencies) grown at its end by one sentence; §6.34 follows §6.33 and the units stand before the layer's Examples; no record line on a new unit; no other open pull request adds these ids.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`. The pull request changes nothing outside its five roadmap folders.
- Seeded sample: §§6.39 and 6.41 lie in the change and were read at their locators. §§6.1, 6.2, 6.5, 6.11, 6.17, 6.29, 6.30, 6.33, 7.3, 7.9, 7.21, 7.24 and 7.26 lie in untouched text that the change does not affect and were not re-read. The README flags no locator as unverified.
- Pull request text: the title and description were read against the head. The table row for this roadmap, the notes on §§6.36, 6.37, 6.40 and 6.41 and the reported source issue agree with it; no change to this folder is left unstated.

Downstream use: FlatCohomologyOfHenselianAndCompleteRings §3.2, square-zero step, 5 clauses: animated `RΓ_fppf` → §6.35; fibre sequence → §6.37; square-zero surjections and Postnikov stages → §6.40 (1)–(2); base change and completion with ideal the completed module → §6.40 (3)–(4); descent of a bounded-below derived complete module → §6.41.

Downstream use: FlatCohomologyOfHenselianAndCompleteRings §1.5, 3 clauses: ind-étale covers splitting the étale covers of all quotients → §6.39; `π₀` of a principal derived completion → §6.38; Bégueri resolution with smooth `H` and `Q` → §6.36.

Overlap check: read PrismaticCohomology, PrismaticCohomologyPartII and PrismaticCohomologyPartIV, and searched every roadmap on main by object; nothing shared. Only PurityForFlatCohomology and FlatCohomologyOfHenselianAndCompleteRings mention the Bégueri resolution, flatness over animated rings and animated flat cohomology, and both cite this roadmap for them (PurityForFlatCohomology already assigns them to §6.0 on main). DerivedModuleAlgebra §§1.12–1.13 treat ordinary rings and are named by §6.41. The seven open pull requests that also change this folder merge cleanly with this head.

Source independence: 20 passages compared with 3 sources (changed passages only), none shared beyond statements the mathematics forces; largest share CS, 15 of 17 locators in the changed passages; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 6 states Bhatt–Scholze's étale comparison (Prisms and prismatic cohomology, 2022) and the syntomic complexes of Bhatt–Morrow–Scholze (2019) and Bhatt–Lurie; §§6.34–6.41 are the animated flat-cohomology inputs of Česnavičius–Scholze, Purity for flat cohomology, §§5.1–5.7. Rests on the README's summary and references and on CS as read.

## Not verifiable

- none: every text the changed passages cite was read (CS arXiv v3, BG80 from Numdam, the Stacks project).

## Source issues

- **Misprint** in CS at the proof of Theorem 5.7.2, p.80: the source says that fpqc hyperdescent for modules gives `M` as the totalization of its uncompleted derived tensor products with the terms of the hypercover; it should be the completed tensor products, as in the proof of Lemma 5.7.1, p.78, since the hypercover is faithfully flat only modulo the ideal; affects nothing.
- **Gap** in CS at the proof of Theorem 5.6.6, p.75: the source deduces from Stacks Lemma 04D1 that each derived quotient has no nonsplit étale covers; it should add a localisation at an element of the ideal, since the lifted étale algebra need not be faithfully flat; affects nothing.

## For the human reviewers

- none

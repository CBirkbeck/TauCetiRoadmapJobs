# Review of SelmerLengthBoundsAndLocalLifting (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SelmerLengthBoundsAndLocalLifting/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `3bddf73`: the folder is accepted, with no finding. The repairs are correct: the range of fields of Kisin–Ren now agrees with Pham's §4.5, the even-rank form of 3.24 (4c) is named as this roadmap's own, the ten new source locators that could be read resolve to the statements they are cited for, and the corrected citations of PadicPeriodRings and the new one of NoncommutativeAndEquivariantIwasawa §F.6 state what 4.9c, 4.9d, 4.10c, 4.10e and 4.10f use. Two small corrections and two format notes remain, none blocking; the licence of the formal proof's repository is left to the humans.

## C01 — Three sources that the labels cite still carry no locator

A provenance label that cannot be checked at a theorem or a section tells a reader less than intended. Still without one, in the label and in the References: Mazur and Rubin 2005 (3.22, line 49 and the References entry), Kurihara 2014 (3.25, line 377) and Tate 1967 (4.9d, line 1084).

For Tate 1967, PadicPeriodRings §1.9 cites the same vanishing as §3.3, Theorem 2 of that paper; I read that locator in the supplier's README, not in Tate's text, which could not be opened. The other two would each take a theorem or section number.

## C02 — The label of 4.10e calls Min's Theorem 1.1 the nearest published result without saying that it is conditional

A reader would take the congruence of first syntomic cohomology groups as established for every finite `K/ℚ_p`. Theorem 1.1 of Min 2026 (arXiv:2605.09987v1, line 53) assumes a conjecture of Bhatt and Lurie for `O_K`, which the paper says is proved for `O_K = ℤ_p` (line 58); Theorem 1.10 (line 254) is unconditional. The text is also an arXiv preprint.

The smallest repair is a clause in the label (line 1732) and in the References entry: "Theorem 1.1 (conditional, for `O_K ≠ ℤ_p`, on a conjecture of Bhatt and Lurie), with Theorem 1.10".

## N01 — The *Needs:* line of 4.10b lists PadicHodgeRegulators §1.6, which its route does not use

The route takes the annihilator from SelmerIwasawaCohomology §2.17 (line 1247); the entry, kept for the *Corollary of:* line, puts an implementer of that route behind §1.6. Unchanged since the previous review.

## N02 — The References entry "Abhinandan 2024b" gives no title

Its title is *Prismatic F-crystals and Wach modules* (arXiv:2405.18245). Unchanged since the previous review.

## Questions for the author

- The new sentence of the Origin label of 3.24 (line 247) calls the form of (4c) for every even `r` this roadmap's own, while the Method label (line 253) says the formal proof uses odd rank only when `T̄ ≅ T̄ ⊗ χ̄_cyc^t`. Is the formal proof's statement restricted to odd `r` also when `T̄ ≇ T̄ ⊗ χ̄_cyc^t`? If not, "for even `r` when `T̄ ≅ T̄ ⊗ χ̄_cyc^t`" would be the exact wording. The formal proof's files could not be opened, so this is not checked.

## Previous findings

- The previous review (at `3bddf73`) raised no finding (no R01). Its small corrections and format notes at this head:
- C01 of that review (range of fields of Kisin–Ren) — repaired: "for `K₀ ⊆ K ⊆ K₀(μ_{p^n})` for some `n`", in the label of 4.10e and in the References.
- C02 of that review (3.24 (4c), even rank) — repaired: "The form of (4c) for even `r` is this roadmap's own formulation", and `3.24 (4c)` is in the list of the Labels paragraph; see the question above.
- C03 of that review (locators) — partly repaired: ten locators added; Mazur–Rubin 2005, Kurihara 2014 and Tate 1967 still have none (C01 above).
- N01 and N02 of that review — not repaired: N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.10f route: `φ − 1` maps `Fil⁰ B_cris` onto `B_cris` (PadicPeriodRings §7.4 with the companion sequence of §F.6) | `(b, 0)` in `B_cris ⊕ B_dR`; `b = t` | preimage `(x, y)`: `x − y = 0`, so `x ∈ B_cris ∩ B_dR^+`, `(1 − φ)x = b`; `x = t/(1 − p)` as `φ(t) = pt`; kernel `ℚ_p` | holds | none |
| 4.9c, 4.9d: Tate's theorems as PadicPeriodRings §§1.6–1.9 | `j = 0`, `j = 1`, `K = K₀(μ_{p^m})` | §1.9: `H⁰(G_K, C_K(j)) = K` at `j = 0`, `0` at `j ≠ 0`, for every `K` of its Conventions; §§1.3–1.5 (former citation) are reciprocity and trace ideals | holds | none |
| 4.10e Origin, range of Kisin–Ren | cubic subfield of `ℚ_7(μ_7)`, `K₀ = ℚ_7` | inside `K₀(μ_7)`, so in the label's range now; it was outside "unramified over some `ℚ_p(μ_{p^n})`" | holds | none |
| 3.24 Origin, (4c) | `r` even, `r` odd; `T̄ ≅` or `≇ T̄ ⊗ χ̄_cyc^t` | Origin: even `r` own; Method: odd rank used when `T̄ ≅ T̄ ⊗ χ̄_cyc^t`; statement for every `r ≥ 1` | consistent; exact extent not checkable | question |
| 3.22 Origin vs Nekovář 2006 | §6.1, 7.8.6 | §6.1 defines Selmer complexes (line 5237); 7.8.6 is the Euler–Poincaré characteristic (line 6993) | holds | none |
| 3.24 Origin vs Bertolini–Darmon 1994 | Lemma 2.21, Def. 2.22, Lemma 2.23 | infinitely many admissible primes with `⟨s⟩` injecting locally, by Chebotarev (lines 325–346); admissible sets exist (347–352) | holds | none |
| 4.9c Origin vs Iovita–Marmora 2015, Benois–Nguyen Quang Do 2002 | Thm 4.1.6, Cor. 4.1.12; Thm 2.1 | weights in `[0, r]`, `r ≤ p − 2`, `e(r_max − 1) ≤ p − 1`: `H¹_f(K, T)/p^n ≅ H¹_f(K, T/p^n)` (lines 818–821, 942–949); `Tam⁰_K(ℤ(m))` for abelian `K`, `m ≥ 2` (line 354) | holds | none |
| 4.10a Origin vs Gee–Liu–Savitt 2015, Chang–Diamond 2011 | proof of 5.4.1; Thms 7.8, 7.12, 7.15 | image of `H¹_f` of dimension `d`, or `d + 1` if `χ = χ′`, "as in" Lemma 9.3 (line 1804); `V_J = L_J` generic, `f = 2` (lines 2269, 2594, 2648) | holds | none |
| 4.10e Origin vs Min 2026, Abhinandan 2024b | Thm 1.1, Thm 1.10; Thm 1.2 | 1.1 conditional on a conjecture, proved for `ℤ_p` (lines 53–58); 1.10 full faithfulness mod `p^n` (line 254); 1.2 = 5.5 (line 102) | label omits the condition | C02 |
| 4.10g Origin vs Fontaine–Laffaille 1982 | Thm 3.3, Thm 6.1 | 3.3: `U_S` exact, faithful, preserves length (lines 612–616); 6.1 on the subcategories of `MF` (line 1298) | holds | none |

The rows of the previous review for the untouched statements stand as in that review, of `3bddf73`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.9c | PadicPeriodRings §§1.6–1.9, 3.1–3.3 | yes, on main | yes: normalized traces (1.6), Tate's `H⁰`, `H¹` of `C_K(i)` (1.9), `B_dR^+` (3.1–3.3) | general `K` of its Conventions |
| 4.9d | PadicPeriodRings §§1.6–1.9, 3.1–3.3 | yes, on main | yes, as for 4.9c | |
| 4.10c | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on main | yes: `B_cris` with Frobenius and de Rham embedding (5.1), period functors (6), fundamental sequence (7.4) | |
| 4.10e | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on main | yes, as for 4.10c | |
| 4.10f | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on main | yes; §7.4 states `0 → ℚ_p → B_cris^{φ=1} → B_dR/Fil⁰ → 0` | |
| 4.10f | NoncommutativeAndEquivariantIwasawa §F.6 | yes, on main | yes: `0 → ℚ_p → B_cris ⊕ B_dR^+ → B_cris ⊕ B_dR → 0`, last map `((1−φ)x, x−y)` | earlier in the merge order |
| 3.22 | SelmerIwasawaCohomology §§2.6, 2.13, 2.19, 2.21, 2.22, 3.0 | yes, on main | yes: propagated conditions and saturation (2.6), dual Selmer structures (2.13), Poitou–Tate for Selmer groups (2.19), the Selmer complex as a mapping fibre (2.21), the `H⁰` correction (2.22), Iwasawa algebras of `ℤ_p^d × Δ`, `d ≥ 0` (3.0) | `d = 0` gives the finite group rings |
| 3.22 | ArithmeticGaloisDuality §§R02.4.2–R02.4.4, R02.5.1, D7.7.4 | yes, at this head | yes: local Tate pairing and unramified annihilators (R02.4.2), Poitou–Tate (R02.4.3), Tate's global Euler characteristic (R02.4.4), Greenberg–Wiles (R02.5.1), duality for a mapping fibre with local conditions (D7.7.4) | the cited sections stand as on main |
| 3.22 | ClassFieldTheory Layers 5, 13 | yes, on main | yes: local duality, local Euler characteristic and the invariant (Layer 5); ray class fields (Layer 13, §§13.1–13.2) | |
| 3.22 | PadicMeasuresIwasawaAlgebras §§6.3, 6.5 | yes, on main | yes: `Fitt_R(N) = (det φ)` for a quadratic presentation (6.3); higher Fitting ideals from the minors of any presentation (6.5) | |
| 3.24 | SelmerIwasawaCohomology §§2.13, 2.19 | yes, on main | yes: dual Selmer structures; Poitou–Tate for Selmer groups, with orthogonal conditions above `p` as its hypothesis | |
| 3.24 | ArithmeticGaloisDuality §§R02.4.2, R02.4.3, R02.5.1 | yes, at this head | yes: "Unramified classes are exact annihilators" for `M` of order prime to the residue characteristic (R02.4.2); nine-term sequence (R02.4.3); Greenberg–Wiles for finite `M` (R02.5.1) | |
| 3.24 | ClassFieldTheory Layer 5 | yes, on main | yes: Tate duality, the local Euler characteristic and the invariant | |
| 3.24 | ProfiniteCohomology §§2.4, 5.4 | yes, on main | yes: inner automorphisms act trivially on `Hⁱ(G, M)` (2.4); `0 → H¹(G/N, M^N) → H¹(G, M) → H¹(N, M)` (5.4) | discrete coefficients, as used |
| 3.24 | Chebotarev (Completed) Layers 10, 14 | yes, on main | yes: Dirichlet-density (10) and natural-density (14) Chebotarev for Frobenius classes | |
| 3.24 | ArithmeticDirichletSeries (Completed) §5.3 | yes, on main | yes: primes of residue degree above one have density zero | |
| 4.9c | SelmerIwasawaCohomology §4.9 | yes, on main | yes: `H¹_f(K, V)` as the kernel to `V ⊗ B_cris`, the `T`-condition by preimage, the `W`-condition by image, for finite `K/ℚ_p` | |
| 4.9c | ClassFieldTheory Layer 5 | yes, on main | yes: local duality and the invariant | |
| 4.9c | ProfiniteCohomology §5.4 | yes, on main | yes: inflation–restriction in degree 1 | |
| 4.9c | ArithmeticGaloisDuality §R02.2.3 | yes, at this head | yes: `cor ∘ res = n` for an open subgroup of index `n`, also for lattices and rational coefficients | |
| 4.9c | PadicHodgeRegulators §§1.1, 1.4, 1.8 | yes, on main | yes: restriction and corestriction preserve `H¹_f` (1.1); the dual exponential with kernel `H¹_g` (1.4); the conditions for `ℚ_p(r)` (1.8) | |
| 4.9d | SelmerIwasawaCohomology §4.9 | yes, on main | yes, as for 4.9c | |
| 4.10a | SelmerIwasawaCohomology §§2.6, 4.9, 4.10 | yes, on main | yes: saturation (2.6); the Bloch–Kato condition (4.9); the integral finite preimage for `p > 2`, unramified `K`, width `≤ p − 2` (4.10) | 4.10 serves the Fontaine–Laffaille comparison only |
| 4.10a | WachLatticesOverTheCyclotomicTower §§6.4–6.9 | yes, at this head (same family) | yes: reduction of Wach lattices (6.4), Sen weights modulo `p` (6.5), lattice families and Herr pairs (6.6, 6.7), the counting theorem (6.8), the residual bound for admissible classes (6.9) | |
| 4.10a | PhiGammaModulesAndIwasawaCohomology §§3.4, 3.6 | yes, at this head | yes: finite torsion conventions with the comparison `RΓ_cont(G_K, T) ≃ C_{φ,Γ_K}(D(T))` for finite `p`-primary `T` (3.4, 3.4.1), used by 3.6 | |
| 4.10a | ArithmeticGaloisDuality §R02.4.2 | yes, at this head | yes: the local Tate pairing on `H¹` for finite `M` | |
| 4.10a | ClassFieldTheory Layer 5 | yes, on main | yes: local duality and the Euler characteristic | |
| 4.10c | SelmerIwasawaCohomology §4.9 | yes, on main | yes: the condition, and for crystalline `V` the exact sequence ending in `H¹_f(K, V)` | |
| 4.10c | PhiGammaModulesAndIwasawaCohomology §§3.6, 6.0 | yes, at this head | yes: the Herr comparison (3.6); Wach modules `N_F(T) = N_F(V) ∩ D(T)` over unramified `F`, uniqueness and twist laws (6.0) | |
| 4.10c | WachLatticesOverTheCyclotomicTower §§6.4, 6.5(4), 6.10 | yes, at this head | yes: items (2), (3), (5) of 6.4; the Sen clause 6.5 (4); the annihilator of the cokernel and the truncated Herr complex (6.10) | |
| 4.10c | ArithmeticGaloisDuality §R02.1.3 | yes, at this head | yes: `V^G → W^G → H¹(G, T)_tors → 0` for finite free `T` | |
| 4.10e | SelmerIwasawaCohomology §§2.17, 4.9 | yes, on main | yes: `H¹_f(K, T)` and `H¹_f(K, W^*)` exact annihilators given orthogonal conditions on `V`, `V^*` (2.17); 4.9 gives that orthogonality for de Rham `V` | |
| 4.10e | PhiGammaModulesAndIwasawaCohomology §§1.0, 6.0 | yes, at this head | yes: cyclotomic norm fields and their field realization (1.0); Wach modules (6.0) | |
| 4.10e | WachLatticesOverTheCyclotomicTower §§6.4(8), 6.10 | yes, at this head | yes: the crystallinity criterion of 6.4 (8); 6.10 as for 4.10c | |
| 4.10e | PrismaticCohomology §§0.61, 0.77 | yes, on main | yes: `δ`-functoriality of distinguished elements, with `[p]_q` (0.61); the `q`-de Rham prism (0.77) | |
| 4.10e | PrismaticCohomologyPartIII §§7.10, 7.12, 7.13, 7.14, 7.22 | yes, on main | yes: crystalline realisation (7.10); the prisms covering `Spf(O_K)` (7.12); values on `A_inf` (7.13); crystalline representations from `F`-crystals (7.14); the equivalence with lattices (7.22) | |
| 4.10e | ArithmeticGaloisDuality §R02.2.3 | yes, at this head | yes: `cor ∘ res = [K′ : K]` | |
| 4.10e | ClassFieldTheory Layer 5 | yes, on main | yes: local duality | |
| 4.10e | PadicHodgeRegulators §1.1 | yes, on main | yes: restriction and corestriction preserve `H¹_f` for finite `L/K` | |
| 4.10f | SelmerIwasawaCohomology §4.9 | yes, on main | yes, as for 4.9c | |
| 4.10f | PrismaticCohomology §0.76 | yes, on main | yes: the Breuil–Kisin prism | |
| 4.10f | PrismaticCohomologyPartIII §§7.12, 7.22 | yes, on main | yes: the Breuil–Kisin prism as an object of the prismatic site of `O_K` (7.12); the equivalence (7.22) | |
| 4.10g | SelmerIwasawaCohomology §4.9 | yes, on main | yes, as for 4.9c | |
| 4.10g | PadicHodgeRegulators §1.5 | yes, on main | yes: `dim H¹_f(K, V) = dim D_dR(V)/Fil⁰ + dim H⁰(K, V)` for finite `K/ℚ_p`, `V` de Rham | |
| 4.10g | ArithmeticGaloisDuality §R02.1.3 | yes, at this head | yes: the torsion of `H¹(G, T)` is the image of `W^G` | |
| 4.10g | ClassFieldTheory Layer 5 | yes, on main | yes: local duality | |

- Source locators checked against the text: 14, in 9 sources (Nekovář 2006 §6.1, 7.8.6; Bertolini–Darmon 1994 2.21–2.23; Iovita–Marmora 2015 4.1.6, 4.1.12; Benois–Nguyen Quang Do 2002 2.1; Gee–Liu–Savitt 2015 5.4.1; Chang–Diamond 2011 7.8, 7.12, 7.15; Min 2026 1.1, 1.10; Fontaine–Laffaille 1982 3.3, 6.1; Abhinandan 2024b 1.2).
- Cross-roadmap citations resolved at this head: 46 (the table above, one row for each roadmap cited by the *Needs:* line of a changed section); the READMEs of PadicPeriodRings and NoncommutativeAndEquivariantIwasawa are identical to main's, and in ArithmeticGaloisDuality and PhiGammaModulesAndIwasawaCohomology the pull request adds sections and sentences at the ends of existing lines; the statements of the cited sections stand as on main.
- Record: no heading, layer or section removed or renamed; the diff touches labels, *Needs:* lines, the Dependencies of Layer 4, the supplier contracts and the References only. `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 37 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check passed.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output; the file declares nothing (its docstring says no headline is statable at the pins), so there is no signature to compare and no one-tactic probe to run.
- Pull request's text: against main the folder's change is still the labels of part 2 of the description; the corrected PadicPeriodRings numbers and the citation of §F.6 are already on main, so the description leaves no change of this folder unstated. The pull request changes nothing outside `TauCetiRoadmap/`.

Overlap check: read WachLatticesOverTheCyclotomicTower, CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies and SelmerBoundsForAnticyclotomicTwists (main); nothing shared. The change adds no object; the ids that this pull request and others both add belong to suppliers this roadmap does not cite.

Source independence: changed passages only; 14 passages compared with 9 sources, none shared; largest share FormalProof (not opened), then Bloch–Kato 1990 (not readable); arrangement not compared (no layer added, removed or reordered).

Research link: Layers 3 and 4 are the Selmer-theoretic and `p`-adic Hodge inputs of Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (announced 2026); they extend Bloch–Kato 1990, Bertolini–Darmon 1994 and Mazur–Rubin 2005, and Wach lattices and prismatic `F`-crystals (Pham 2023, Abhinandan 2024). Rests on the README's References and on Pham §4.5.

## Not verifiable

- Bloch–Kato 1990, Lemmas 4.4 and 4.5 (new locators in 4.10c and 4.10g): the text is recorded as uncertified and was not read.
- Kisin–Ren 2009, Theorem 0.1 and §2.2 (4.10e): not readable; the corrected range rests on Pham's statement of its hypothesis.
- Mazur–Rubin 2005, Kurihara 2014, Tate 1967, Cherbonnier–Colmez 1999, Gras–Munnier 1998: not readable, as in the previous review.
- The formal proof's Lean files (the Method labels, and the extent of the own form of 3.24 (4c)): not opened.
- Gee–Liu–Savitt 2015 and Chang–Diamond 2011 were read in the arXiv versions the References name; the published numbering was not compared.

## Source issues

- none

## For the human reviewers

- Licence: the Method labels describe proofs of the formal proof's repository (`leanprover-community/riemann-hypothesis`, commit `40e56bab`), whose licence I could not read; the labels are prose and reuse no code.
- Not tested: the source with the largest share of mentions, [FormalProof], could not be opened, so the wording of the Method labels was not compared with it.
- The two recorded decisions were not needed for this folder: it removes or renumbers no section.

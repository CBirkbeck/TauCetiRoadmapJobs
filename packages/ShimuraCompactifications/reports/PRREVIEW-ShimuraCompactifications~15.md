# Review of ShimuraCompactifications (pull request #4856 at b503017)

**Verdict:** accepted

**Summary.** An incremental re-review of the 137 lines changed since `805936a`. The one finding of the previous review is repaired: §7.36 now states the log Dieudonné crystals of degenerating abelian schemes (d) and the boundary torsors of the normalized compactification (e) as targets, its route for (a) passes through them, and its *Needs:* line names the `p`-adic comparison inputs; both new parts agree with [MP19] at the locators given, and every newly cited supplier section exists and states what is used. No finding remains. There are four small corrections (two on the new route of (e), two carried over on untouched text) and one format note, none blocking, and nothing is left for the human reviewers.

## C01 — The route of §7.36(e) derives the rank of `E_G` from the monodromy operators lying in the cocharacter lattice, which only bounds it from one side

The sentence "The monodromy operators at the points `x` kill them and lie in the cocharacter lattice of `E′`, which gives `E_G` the rank of `E_Φ`" (route of (e), lines 3009–3010) gives the inclusion of the monodromy operators in the lattice `B_G` of `E_G`; an implementer still has to show that `B_G` is as large as the unipotent group of `G` preserving the weight filtration. In [MP19] this is Theorem 3.4.3(1), proved in §3.5 (pp. 59–65) by a dimension count: the period map of the Dieudonné crystal of the semi-abelian part is unramified on the normalized boundary base, which bounds its dimension from above (Lemma 3.5.7), and a subscheme of a completed torus embedding meeting the open torus has dimension at most that of the base plus the rank spanned by its monodromy (Lemma 3.5.9). One clause naming the two bounds, in place of "which gives", makes the route complete; §3.5 is already among the locators.

## C02 — The route of §7.36(e) uses Steinberg's theorem over `K₀` without naming it

"their pointwise stabilizer in `GL(M₀(A))` is isomorphic to `G` over `K₀`" (lines 3008–3009): the scheme of isomorphisms from the `p`-adic realization to `M₀(A)` carrying tensors to tensors is a `G`-torsor over `K₀` with a point over `B_st`, and it is trivial only because `H¹(K₀,G)` vanishes for connected reductive `G` over the complete discretely valued field `K₀` with algebraically closed residue field ([MP19], 3.4.1, p. 57). ReductiveGroupsPartII §RG2.1.1 states this theorem, on `main`, and does not cite this roadmap. Naming it in the sentence, in the *Needs:* line, in the Dependencies sentence of Layer 7 and in a supplier-contract entry closes the route; the pull request's description, which lists PadicHodgeTheory and CrystallineCohomology as the suppliers new to this roadmap, would then name ReductiveGroupsPartII as well.

## C03 — §7.35 is the Siegel case of the multichain PEL moduli that PELModuliPartII on `main` asks of this roadmap

Carried over unchanged from the previous review. PELModuliPartII still declares `gap:bad-prime-projectivity` on ShimuraCompactifications for PEL moduli with polarized lattice multichains at bad primes, and §7.35's route does not use that the order is `ℤ`. Stated for a PEL datum with a self-dual periodic multichain of `O_B`-lattices, with the Siegel statement as its first Check, the unit would serve both consumers.

## C04 — Untouched text: items 0.19, 8.1–8.3, 8.5, 8.7 and 8.8 are proved in the pinned Tau Ceti but carry no *In Tau Ceti:* line, and `Suggested.lean` restates 8.5

Carried over unchanged from the previous review, for a separate pull request. The declarations are `NumberField.Units.exists_mem_one_lt_and_forall_ne_lt_one` (8.1), `NumberField.not_isTotallyPositive_iff_exists_lt_zero` (8.2), `TauCeti.HilbertCusp.exists_mem_sum_lt_of_not_isTotallyPositive` (8.3), `TauCeti.HilbertCusp.bounded_cusp_support_is_positive` (8.5), `TauCeti.HilbertCusp.sub_one_mul_apply_zero_eq_zero` (8.7), `TauCeti.HilbertCusp.apply_zero_eq_zero_of_isLeftRegular` (8.8) and `TauCeti.Toric.completedChartCoeffEquiv` (0.19). The repair is an *In Tau Ceti:* line on each item and dropping the 8.5 restatement from `Suggested.lean`; the items stay.

## N01 — "the cone space of `Φ`" in §7.36(e) (line 2959) occurs nowhere else in the README; the space `U_1(ℝ)(−1)` of the parabolic of `Φ`, in which Layer 1 places the cone `C(X⁰,P_1)`, appears to be what is meant, and naming it so would let a reader match it to Layer 1

## Previous findings

- R01 — repaired: (d) and (e) are targets with [MP19] locators; the route of (a) rests on (e); *Needs:* names NeronModelsAndSemistableAbelianVarieties §5.3, PadicHodgeTheory §§0.5 and 8.4, CrystallineCohomology §CR.5.3, ShimuraVarieties §7.0i. Two route clauses remain loose (C01, C02).

The previous small corrections: its C01 (chain degrees) and C02 (Stein factorization locator) and its N01 (localization) are repaired at lines 2855–2856, 2918–2919 and 2903–2904; its C03 is the deferred D01; its C04 and C05 stand as C03 and C04 above.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.35, degree condition | `GSp₄` Iwahori chain, degrees `(d₁,d₂)` of `A₀→A₁→A₂` | before: only `d₁²d₂²=p⁴`, so `(1,p²)` allowed; now `d₁=[Λ₁:Λ₀]=p`, `d₂=p` forced | Siegel-parahoric point excluded | previous C01 repaired |
| 7.36(b), locator | Stacks, More on Morphisms of Spaces §36 | Theorem 36.4 = Tag 0A1B (noetherian); Theorem 36.5 = Tag 0A1C (general); Lemma 36.9 = Tag 0E0D | locator matches the arbitrary base | previous C02 repaired |
| 7.36(d), weight filtration | Tate curve over `O_K`: abelian part 0, lattices of rank 1 | `gr₀`: unit crystal, `φ=1`; `gr₁=0`; `gr₂`: `φ=p`. Ranks `1+0+1=2` | README's graded pieces correct; MP19 1.3.5(1) as printed gives `W₁≅𝔻(𝔾_m)`, slope 1 against slope 0 | none (source issue) |
| 7.36(d), no degeneration | `D=∅`, `A` abelian over `R` | `W₀=0`, `gr₂=0`, `𝔻(A)` the Dieudonné crystal of A4.CR.7.2; units of `R[1/a]` modulo `R^×` trivial, so monodromy 0; comparison crystalline | consistent with PadicHodgeTheory §8.4's good-reduction clause | none |
| 7.36(d) against MP19 1.2, 1.3.5, 1.4.1–1.4.10 | hypotheses side by side | MP19: `R` complete local normal noetherian, `D` effective Cartier; `R≅W[[t]]⊗̂W[[P]]`, `P` f.g. cancellative saturated sharp; `N` valued in `M₀⊗R[1/a]^×/R^×`; `K/K₀` finite, uniformizer fixes `β_HK` and `B_st→B_dR` | statement agrees clause by clause | none |
| 7.36(d), field of the comparison | `K₀=W(𝔽̄_p)[1/p]` | not finite over `ℚ_p`, so NeronModelsAndSemistableAbelianVarieties §5.3 does not give it; README says so and makes it part of the target | owned here | none |
| 7.36(e) against MP19 4.1.1–4.1.5 | Siegel datum `G=GSp(V)`; improper cusp label | Siegel: `Ξ=Ξ′`, `σ=σ′`, `E_G=E′`, statement tautological; improper label: trivial torus, stratum `N`, completion along itself | consistent; agrees with 4.1.5(2), (4), (5) | none |
| 7.36(e), rank of `E_G` | MP19 3.4.3(1), §3.5 | monodromy in `B_G` gives `span ≤ rank B_G ≤ d_wt`; equality needs Lemmas 3.5.7 and 3.5.9 | route clause one-sided | C01 |
| 7.36(e), stabilizer `≅G_{K₀}` | torsor of tensor-preserving isomorphisms | has a `B_st`-point; trivial over `K₀` by Steinberg (`G` connected, residue field algebraically closed) | true; input unnamed | C02 |
| 0.8 Relative torus embeddings (sampled; cited by 7.36(e)) | zero cone; trivialized torsor | `T(0)=T`; `A_σ=O_Z[P_σ]` on a trivializing cover | supplies the twisted torus embeddings `Ξ(σ)` | none |

The rows of the previous review for untouched statements (7.35's route and Checks, 7.36(b), (c) and its Checks, 7.5) stand as in the previous review, of `805936a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.35 | PELModuli M2.2 | yes | yes: adelic neatness, Siegel group included | |
| 7.35 | PELModuli M2.3 | yes | partly: stated for good-prime PEL objects; its argument (finite order, roots of unity, neatness) is the one used for degree `[Λ^∨:Λ]` | route-level derivation |
| 7.35 | PELModuli M2.8 | yes | yes: Siegel moduli at a self-dual lattice, for the hyperspecial case and the Zarhin target | scheme by 7.18 |
| 7.35 | PELModuli M6.1–M6.4 | yes | yes: `𝔄_{g,d}` separated Deligne–Mumford of finite type at every prime, a space after marking; finite étale level maps | |
| 7.35 | ShimuraVarieties §P.1 | yes | yes: pure data, Siegel datum | |
| 7.35 | ShimuraVarieties §5.0 | yes | yes: rational polarized Siegel moduli at every compact open level | |
| 7.35 | ShimuraVarieties §5.13 | yes | yes: that moduli is the canonical model over `ℚ` | |
| 7.35 | ShimuraVarieties 8.1, 8.2 | yes | yes: level tower and right translations | |
| 7.35 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes: Zarhin's trick, a principal polarization on `(A×A^∨)^4` over the base where `λ` is defined | |
| 7.35 | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes: criterion over henselian discrete valuation rings, descent from the henselization in 5.2 | |
| 7.35 | AbelianSchemesAndArithmeticModuli §A1.2 | yes | yes: rigidity, a homomorphism zero on one fibre of a connected base is zero | |
| 7.35 | SchemeAndStackFoundations Layer 1, §4.14 | yes | yes: projective Hilbert schemes over a noetherian base, applied to the finite flat `A_Λ[p]` | |
| 7.36 | CrystallineCohomology §CR.5.3 | yes | yes: log crystalline site over a `p`-nilpotent log PD base and its crystals | |
| 7.36 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes: contravariant Dieudonné crystal of an abelian scheme | |
| 7.36 | NeronModelsAndSemistableAbelianVarieties 3.13–3.14 | yes | yes: Raynaud extension and polarized uniformization over a complete discrete valuation ring | |
| 7.36 | NeronModelsAndSemistableAbelianVarieties §5.3 | yes | as a model only: stated for finite `K/ℚ_p`; (d) states the `K/K₀` case itself | README says so |
| 7.36 | PadicHodgeTheory §0.5 | yes | yes: `B_st`, logarithm, maps to `B_dR` | |
| 7.36 | PadicHodgeTheory §8.4 | yes (added by this pull request) | yes: de Rham comparison carries `t_p` to `t_dR` over complete discretely valued `K` with perfect residue field, which covers `K/K₀` | |
| 7.36 | ShimuraVarieties §7.0i | yes | yes: absolute Hodge tensors with étale and de Rham realizations, family form | |
| 7.36 | AdicSpacesPartIII §R2.9 | yes | yes: Berthelot-type generic fibre of locally noetherian formal schemes | |
| 7.36 | PELModuli M2.8; ShimuraVarieties §P.1, 8.1; AlgebraicModuliForArithmeticGeometry Layer 6; SchemeAndStackFoundations §§1.1, 1.8, Layer 4 | yes | unchanged from the previous review | |

- Source locators checked against the text: 9 in MP19 (Proposition 1.3.5, p. 14; Propositions 1.4.8 and 1.4.10, pp. 18–19; Corollary 3.3.9, pp. 56–57; Theorem 3.4.3, pp. 57–58; §§3.5–3.7, pp. 59–69; Theorem 4.1.5, pp. 71–72; §4.2, pp. 74–79; Appendices A.1–A.2, pp. 89–96; MP19 lines 541–881, 2722–2819, 3406–3437), and Stacks Tags 0A1B, 0A1C and 0E0D. Printed pages agree with the README and its reference entry.
- Cross-roadmap citations resolved: the 8 new rows of 7.36 above, each read in the cited roadmap at this head, and the 12 rows of 7.35 (its statement changed in the chain degrees only; its *Needs:* line is unchanged), each cited section found again at this head; AbelianSchemesAndArithmeticModuli and ShimuraVarieties name ShimuraCompactifications only as a consumer and in scope notes (ShimuraVarieties forbids it as a prerequisite), the other six do not name it, and the dependency check finds no cycle.
- Added list lines (Layer 7 Dependencies sentence; supplier-contract entries for AdicSpacesPartIII, ShimuraVarieties, AbelianSchemesAndArithmeticModuli, NeronModelsAndSemistableAbelianVarieties, PadicHodgeTheory, CrystallineCohomology; the [MP19] reference entry): each is true and names only what §7.36 cites.
- Ownership: no other roadmap, on `main` or open, states log Dieudonné crystals of degenerating abelian schemes or the boundary torsors of normalized Hodge-type compactifications (searched by object); they are this roadmap's.
- The pull request's text: the description names §§7.35–7.36, the [MP19] locators of (d) and (e), the Stacks theorem, and PadicHodgeTheory and CrystallineCohomology as suppliers new to this roadmap; nothing in it is contradicted by this head.
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Elaboration: `Suggested.lean` (unchanged) gives two `sorry` warnings only, at lines 45 and 62.
- Record: no heading, layer or declaration removed since `805936a`; the change is inside §§7.35–7.36 and the README's own lists.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties and HodgeTateAndCanonicalSubgroups, and by object PELModuliPartII, ShimuraVarietiesPartII and ReductiveGroupsPartII. Chain-level Siegel moduli: this roadmap (§7.35; C03). Toroidal compactification, log Dieudonné crystals of degenerations and `π₀` of normalized Hodge-type models: this roadmap (§7.36). Steinberg's theorem over `K₀`: ReductiveGroupsPartII §RG2.1.1 (C02). Nothing else is shared. The description's merge-order block places this pull request before the one other open pull request that changes this folder.

Source independence: changed passages only; 6 passages compared with 2 sources (MP19, Stacks): (d) with MP19 1.3.3–1.3.5 and 1.4.1–1.4.10, (e) with 4.1.1–4.1.5, the route of (e) with 3.4.1–3.4.4 and §§3.5–3.6, the route of (d) with A.1, the reference entry. Shared runs are forced hypothesis lists and standard names; none copied. Largest share of the README's locators: Pink; contents not compared, since the change adds, removes and reorders no layer.

Research link: §7.35 is the chain-level Siegel moduli scheme in which Kisin–Pappas–Zhou (2026, Theorem 7.1.8) form parahoric Hodge-type models; §7.36 is Madapusi Pera's (2019) compactification of normalized Hodge-type models, with its local theorem and component corollary, used by ShimuraVarietiesPartII for irreducible special fibres. Rests on the README and on KPZ p. 74, MP19 pp. 3, 57–58 and 73.

## Not verifiable

- [Lan], 6.1.2.1–6.1.2.3, pp. 443–444, and [FKW], 3.2.1 and Proposition 3.2.7 (the locators of the sampled 0.8, untouched): neither text is among the recorded sources; only 0.8's statement was read, for its use in 7.36(e).
- The proofs of MP19 §§3.5–3.7 and Appendix A were read for their inputs and structure, not line by line.
- The other fourteen targets of the seeded sample lie outside the changed passages and what they cite.

## Source issues

- **Misprint** in MP19 at Proposition 1.3.5(1), p. 14: the source says the weight-one step of the log Dieudonné crystal is the Dieudonné crystal of the semi-abelian part; it should be that the quotient by the weight-zero step is, as A.1.10 uses it; affects nothing.

## For the human reviewers

- none

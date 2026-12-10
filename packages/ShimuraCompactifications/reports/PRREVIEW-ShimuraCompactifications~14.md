# Review of ShimuraCompactifications (pull request #4856 at 805936a)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 139 changed lines since `cc01c42`. The two added units (§7.35 and §7.36), every added list line, every supplier section they cite and both source locators were read against the texts, and the three findings of the previous review are repaired. One finding blocks acceptance: the route of §7.36(a) passes over the main local theorem of its source, which rests on `p`-adic Hodge theory that the section's *Needs:* line does not name. There are five small corrections (one on untouched text, one on the consumer's summary of §7.36) and one format note, none blocking, and nothing is left for the human reviewers.

## R01 (P2) — The route of §7.36(a) identifies the completed normalization with a torus-embedding chart in one clause, but that identification is the main theorem of [MP19] and needs `p`-adic comparison inputs that the *Needs:* line does not list

An implementer of (a) who follows the route reaches the sentence "the completion of `N^Σ` is the normalization of the completion of 7.4 in the generic toroidal chart, identified with the completion of a twisted torus embedding over the normalized boundary model" (lines 2928–2930) and has nothing to prove the identification with. Normalizing the Siegel formal chart in the generic chart of `Sh_K(G,X)` gives a normal formal scheme; that it is the completion of a torus embedding for a subtorus, over the normalized boundary model, is exactly what has to be shown. The sections cited (3.1, 5.1, 7.3–7.5, Artin approximation, relative normalization) give the Siegel chart, the generic chart and the passage from formal to étale charts, and nothing more.

In [MP19] this step is Theorem 3.4.3 (pp. 57–58, MP19 lines 2770–2793): the torus torsor of the Siegel boundary chart has a canonical reduction to a subtorus over the normalized base, and the complete local ring is then that of the reduced torsor's torus embedding. The introduction (pp. 4–7, MP19 lines 169–171, 244–246 and 291–314) says how it is proved: locally, by `p`-adic Hodge theory and rigid geometry, using the logarithmic Dieudonné theory of degenerating abelian varieties, the semistable comparison isomorphism for abelian varieties in families, and the compatibility of the Hodge tensors with that comparison; it adds that only in the PEL case does the moduli description give the reduction directly. §7.36 is stated for every Hodge-type datum, and its *Needs:* line (lines 2949–2951) names none of these inputs.

The smallest repair keeps the statement and completes the route and the needs. Say in the route that the identification is the reduction of the Siegel torus torsor to the subtorus cut out by `G`, over the normalized boundary model, and name what proves it: the rigid uniformization of the degenerating family (Layer 6 here and NeronModelsAndSemistableAbelianVarieties 3.14, already suppliers), the semistable `p`-adic comparison for abelian varieties, and the compatibility of absolute Hodge tensors with the comparison. Candidates on `main` or in this pull request are NeronModelsAndSemistableAbelianVarieties §5.3, PadicHodgeTheory §8.1 and the new PadicHodgeTheory §8.4; I did not check that they cover the family version the argument uses. Cite the sections that do in the *Needs:* line and in the Dependencies sentence of line 2980, and state as a target of this roadmap whatever part of the local theorem no supplier states (the logarithmic Dieudonné theory of the degenerating family is the likely one).

## C01 — §7.35 does not say that the transition isogenies of a chain have the degrees `[Λ′:Λ]`, and without that the moduli problem is larger than the one represented

The statement poses "the moduli problem of `L`-indexed chains of abelian schemes up to prime-to-`p` isogeny, with the periodicity isomorphisms" (lines 2854–2855); only the route says that the kernels have "orders `[Λ′:Λ]`" (line 2876). The condition is not implied. For `GSp₄` and the Iwahori chain `Λ₋₂⊂Λ₋₁⊂Λ₀⊂Λ₁⊂Λ₂=p⁻¹Λ₋₂` with `Λ_i^∨=Λ₋ᵢ`, duality and periodicity only force `d₁²d₂²=p⁴` for the degrees `d₁` of `A₀→A₁` and `d₂` of `A₁→A₂`, so `(d₁,d₂)=(1,p²)` is allowed: a principally polarized surface with a Lagrangian subgroup of `A[p]`, which is a point of the Siegel-parahoric problem and not of the Iwahori one. Adding "each `A_Λ→A_{Λ′}`, `Λ⊂Λ′`, an isogeny of degree `[Λ′:Λ]`" to the statement fixes the object. (For `GL₂` the condition is automatic, which is why the two Checks do not see it.)

## C02 — §7.36(b) is stated over an arbitrary base but cites the noetherian case of Stein factorization for the connected fibres

(b) takes any flat proper `f:S→B` of finite presentation and cites "[Stacks], Theorem 76.36.4 and Lemma 76.36.9, Tags 0A1B and 0E0D" (lines 2917–2918). Tag 0A1B is the theorem for locally noetherian `B`. Lemma 76.36.9 itself has no noetherian hypothesis and refers to the general factorization, Theorem 76.36.5, which also gives the geometrically connected fibres. Citing that theorem, or adding "`B` locally noetherian" (enough for (c), where `B = Spec O_{E,v}`), makes the locator match the statement.

## C03 — The consumer's summary of §7.36 still states the bijections over the localization, which the second Check of §7.36 refutes

ShimuraVarietiesPartII, in its supplier contract for this roadmap (its `README.md`, line 1474), describes §7.36 as giving bijections `π₀(Sh_K(G,X)⊗_E F) ← π₀(N⊗O_(F,w)) → π₀(N⊗k(w))`. §7.36(c) at this head states them over the completions `F_w`, with the arrows from the fibres, and its Check shows the localized form false: for the modular curve of level `5` over `ℤ_(11)` the counts are one and four. The repair is in the consumer's paragraph, which should repeat (c) as it now stands; §7.36 needs no change.

## C04 — §7.35 is the Siegel case of the multichain PEL moduli that PELModuliPartII on `main` asks of this roadmap

PELModuliPartII still declares `gap:bad-prime-projectivity` on ShimuraCompactifications (in its *Needs:* lines and supplier contracts) for PEL moduli with polarized lattice multichains at bad primes. §7.35's route (one member, Zarhin, finiteness, a Hilbert scheme of subgroups) does not use that the order is `ℤ`. Stated for a PEL datum with a self-dual periodic multichain of `O_B`-lattices, in Layer 7's own generality, the unit would serve both consumers, with the Siegel statement as its first Check. As it stands a second, overlapping unit will be needed.

## C05 — Untouched text: items 0.19, 8.1–8.3, 8.5, 8.7 and 8.8 of `README.md` are proved in the pinned Tau Ceti but carry no *In Tau Ceti:* line, and `Suggested.lean` restates 8.5

For a separate pull request; the change does not touch these items. At the pin: `NumberField.Units.exists_mem_one_lt_and_forall_ne_lt_one` (8.1), `NumberField.not_isTotallyPositive_iff_exists_lt_zero` (8.2), `TauCeti.HilbertCusp.exists_mem_sum_lt_of_not_isTotallyPositive` (8.3), `TauCeti.HilbertCusp.bounded_cusp_support_is_positive` (8.5, for any `MonoidWithZero`), `TauCeti.HilbertCusp.sub_one_mul_apply_zero_eq_zero` (8.7), `TauCeti.HilbertCusp.apply_zero_eq_zero_of_isLeftRegular` (8.8) and `TauCeti.Toric.completedChartCoeffEquiv` (0.19). The repair is an *In Tau Ceti:* line on each item and dropping the 8.5 restatement from `Suggested.lean`; the items stay.

## N01 — §7.36 never says whether `O_{E,v}` is the localization of `O_E` at `v` or its completion; since (c) turns on that difference for `O_F`, one clause ("the localization", over which 7.3's model is base-changed) would settle it

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.35, existence of the member `Λ⊂Λ^∨⊂p⁻¹Λ` | chain `Λ_i`, `Λ_{i+r}=p⁻¹Λ_i`, `Λ_i^∨=Λ_{c−i}`; `c` even, `c` odd | `c=2m`: `Λ_m` self-dual; `c=2m+1`: `Λ_m⊂Λ_{m+1}=Λ_m^∨⊂Λ_{m+r}=p⁻¹Λ_m` | always exists | none |
| 7.35, quasi-projectivity without a self-dual member | `GSp₄`, `Λ=⟨e₁,e₂,f₁,pf₂⟩` | `Λ^∨/Λ≅(ℤ/p)²`, killed by `p`; Zarhin image principal, hyperspecial at `p`, so 7.18 applies; finite map, then Hilbert scheme of `A_Λ[p]` | route now reaches a quasi-projective scheme | previous R02 repaired |
| 7.35, Zarhin level | diagonal `GSp(V)→GSp(V⁸)` | same eigenvalues, so image of a neat element neat; image in a neat open level after intersecting with `K(N)`, `N≥3`: finite index | consistent with the route's two steps | none |
| 7.35, the moduli problem | `GSp₄` Iwahori chain, degrees `(d₁,d₂)` | constraint `d₁²d₂²=p⁴` only; `(1,p²)` admissible, a Siegel-parahoric point | degree condition missing from the statement | C01 |
| 7.35 Check 1 | `dim V=2`, chain `p^nℤ_p²` | `GSp₂=GL₂`; one elliptic curve up to prime-to-`p` isogeny | correct | none |
| 7.35 Check 2 | Iwahori chain, `Λ₁=⟨e₁,pe₂⟩`; `K(3)^p`, `p=7` | `Λ₁^∨=p⁻¹Λ₁`; fibre = two copies of the good fibre (4 irreducible, 2 connected components) crossing at supersingular points, `xy=p` | correct as now worded | previous R03 repaired |
| 7.36(a) against MP19 Theorem 1 and 4.1.5 | hypotheses side by side | MP19: `K‡_p` hyperspecial, `Σ‡` smooth, arbitrary `K_p`, torus over `ℤ` (split), base a normalization (normal), refinement for local rings | statement agrees; route omits Theorem 3.4.3's inputs | R01 |
| 7.36(b) | `Spec O[t]/(t²−ϖ)` (non-reduced fibre); smooth case | non-reduced: `f_*O` ramified, not étale; reduced: Lemma 76.36.9 gives finite étale with no noetherian hypothesis | true; locator for connectedness is the noetherian case | C02 |
| 7.36(c), completion versus localization | modular curve of level `5`, `p=11`, `F=E=ℚ` | `ℤ_(11)[ζ₅]` connected with generic fibre `ℚ(ζ₅)`: 1 and 1; special fibre `𝔽₁₁⁴`: 4; over `ℤ₁₁` and `ℚ₁₁`: 4, 4, 4 | localized form false, completed form true | none (C03 for the consumer) |
| 7.36(c), finite étale over a henselian base | `A` finite étale over `O_{F_w}` | `A=∏` of unramified discrete valuation rings; each has one generic and one special point | bijections | none |
| 7.36(c), removing the boundary | chart `C_s×T(σ)`, `C_s` reduced with branches `𝔭_i` at `c`; node `xy=ϖ` with `D=V(x+y)` | each branch times `T`: irreducible, nonempty; branches `i,j` meet over `V(𝔭_i+𝔭_j)×T≠∅` (monomials are nonzerodivisors); node example separates branches but is not a torus chart | punctured strict henselization connected; `π₀` unchanged | previous R01's second part repaired |
| 7.36(c), direction of maps | `S⊗O_{F_w}` of the third Check | fibre inclusions induce `π₀(fibre)→π₀(total)`; display now in that direction | correct | previous C01 repaired |
| 7.36 "hence irreducible" | connected noetherian scheme with integral local rings | irreducible components pairwise disjoint, finitely many, each open and closed | one component | none |
| 7.36 Check 1 | Siegel datum, `K=K′` | `ν(K′_p)=ℤ_p^×`, components defined over an extension unramified at `p`, hence over `Ĕ`; same set in both fibres | correct | none |
| 7.36 Check 3 | `t²−ϖ` over `F_w=E_v(√ϖ)` | `F_w[t]/(t²−ϖ)=F_w×F_w` (characteristic zero): 2; `k[t]/(t²)`: 1, non-reduced | valid negative control | none |
| 7.5 Properness (sampled; used by 7.36(a)) | complete `Σ′`, neat `K′` | 7.5 gives a proper algebraic space over `ℤ_(p)`; `N^Σ` finite over its base change, hence proper | covers the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.35 | PELModuli M2.2 | yes | yes: adelic neatness, Siegel group included | |
| 7.35 | PELModuli M2.3 | yes | partly: stated for good-prime PEL objects; its argument (finite order, roots of unity, neatness) is the one used for degree `[Λ^∨:Λ]` | route-level derivation |
| 7.35 | PELModuli M2.8 | yes | yes: Siegel moduli at a self-dual lattice, for the hyperspecial case and the Zarhin target | scheme by 7.18 |
| 7.35 | PELModuli M6.1–M6.4 | yes | yes: `𝔄_{g,d}` separated Deligne–Mumford of finite type at every prime, a space after marking; finite étale level maps | prime-to-`p` level added by M6.1's argument |
| 7.35 | ShimuraVarieties §P.1 | yes | yes: pure data, Siegel datum | |
| 7.35 | ShimuraVarieties §5.0 | yes | yes: rational polarized Siegel moduli at every compact open level | |
| 7.35 | ShimuraVarieties §5.13 | yes | yes: that moduli is the canonical model over `ℚ` | previous C02 repaired |
| 7.35 | ShimuraVarieties 8.1, 8.2 | yes | yes: level tower and right translations | |
| 7.35 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes: principal polarization on `(A×A^∨)^4` over the base where `λ` is defined, by a fixed quaternion matrix | functorial once `m=p` and the matrix are fixed |
| 7.35 | NeronModelsAndSemistableAbelianVarieties §§5.1–5.2 | yes | yes: criterion over henselian rings, descent from the henselization in 5.2 | |
| 7.35 | AbelianSchemesAndArithmeticModuli §A1.2 | yes | yes: part (3), a homomorphism zero on one fibre of a connected base is zero | |
| 7.35 | SchemeAndStackFoundations Layer 1, §4.14 | yes | yes: projective Hilbert schemes over a noetherian base, applied to the finite flat `A_Λ[p]` | |
| 7.36 | PELModuli M2.8 | yes | yes | |
| 7.36 | ShimuraVarieties §P.1, 8.1 | yes | yes: Hodge type as a closed immersion into a Siegel datum; canonical models | |
| 7.36 | AlgebraicModuliForArithmeticGeometry Layer 6 | yes | yes: Artin approximation for henselian noetherian local G-rings | |
| 7.36 | SchemeAndStackFoundations §§1.1, 1.8, Layer 4 | yes | partly: descent and étale-local properties; §4.9's Stein factorization is for noetherian schemes, and (b) is the extension, a target of this section | same citation practice as 7.19 |

- Previous findings (review at `0eb9d1b`): R01 repaired in statement ((a) and (b) added, 7.19 no longer cited, boundary charts replace density), with the route gap of R01 above remaining; R02 repaired (Zarhin step, lines 2864–2878); R03 repaired (lines 2890–2894); C01, C02 and N01 repaired; its C03 stands as C04 and its C04, on untouched text, as C05.
- Source locators checked against the text: 6 (KPZ §7.1.2, p. 72, and Theorem 7.1.8, p. 74, KPZ lines 3168–3270; MP19 Theorem 1, p. 3, Theorem 4.1.5 and the proof of Theorem 1, pp. 71–72, Corollary 4.1.11, p. 73, MP19 lines 3497–3513; Theorem 3.4.3, pp. 57–58). Printed pages agree with the README; both README locators are also given in the consumer's README. Stacks Tags 0A1B and 0E0D were read on the Stacks project site.
- Seeded sample: of the fifteen targets only 7.5 is used by a changed passage (row above); none lies in changed text. The README flags no locator as unverified.
- Cross-roadmap citations resolved: 16 rows above, each read in the cited roadmap at this head (none of these supplier sections is changed by the pull request), plus PELModuliPartII's contract and the consumer's citations of §§7.35–7.36.
- Library: 7 Tau Ceti declarations opened at the pin for C05 (`TauCeti/NumberTheory/ModularForms/Hilbert/Koecher.lean`, `TauCeti/NumberTheory/NumberField/Units/Dirichlet.lean`, `TauCeti/NumberTheory/NumberField/TotallyPositive.lean`, `TauCeti/Geometry/Toric/Algebraic/CompletedChart.lean`). The change adds no declaration.
- Added list lines (2980, 4172–4173, 4347, 4382, 4386, 4390, 4395, 4424, 4493–4497): each is true, names only what §§7.35–7.36 cite or their consumer, corrects no old entry and holds no hidden text. Line 4395 describes M6.1–M6.4 by the content of M6.4.
- Record: against `cc01c42`, 132 insertions and 7 deletions in `README.md`; the seven old lines changed only by a sentence appended at their end. No heading, layer or declaration removed; §§7.35–7.36 follow 7.34 at the end of Layer 7.
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 30 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Elaboration: `Suggested.lean` (unchanged by the pull request) gives two `sorry` warnings only, at lines 45 and 62; its two elaborated types agree with 8.5 and 8.55.

Downstream use: ShimuraVarietiesPartII §0.1 and §1.8 (Siegel model at chain level) and §4.7 (irreducible special fibres), 4 clauses: chain-level moduli scheme → §7.35 (degree condition, C01); generic fibre `Sh_{K′}` → ShimuraVarieties §§5.0 and 5.13; component bijections over `O_{F_w}` and `O_Ĕ` → §7.36(c) through (a) (inputs of (a) open, R01) and (b); irreducibility from local integrality → §7.36(c).

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties and HodgeTateAndCanonicalSubgroups, and by object PELModuli, PELModuliPartII and ShimuraVarietiesPartII. Chain-level Siegel moduli: this roadmap (§7.35), its PEL multichain form asked of this roadmap by PELModuliPartII (C04). Toroidal compactification and `π₀` of normalized Hodge-type models: this roadmap (§7.36). Nothing else is shared. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 7 passages compared with 2 sources (KPZ, MP19): the statement and closing sentence of §7.35 with KPZ Theorem 7.1.8 and §7.1.2, §7.36(a) with MP19 Theorem 1 and its unpacking, (c) with Corollary 4.1.11, the route with the two proofs, and the two reference entries. Shared runs are the object's name (8 words) and forced hypothesis lists; none copied. Largest share of the README's locators: Pink; contents not compared, since the change adds, removes and reorders no layer.

Research link: §7.35 is the chain-level Siegel moduli scheme in which Kisin–Pappas–Zhou (2026, Theorem 7.1.8) form parahoric Hodge-type models; §7.36 is Madapusi Pera's (2019) compactification of normalized Hodge-type models and its component corollary, used by ShimuraVarietiesPartII for irreducible special fibres. Rests on the README and on KPZ p. 74, MP19 pp. 3 and 73.

## Not verifiable

- [Lan], Proposition 6.3.3.17 and Theorem 6.4.1.1 (the locators of the sampled 7.5, untouched): the text is not among the recorded sources; only 7.5's statement was read, for its use in 7.36(a).
- Whether NeronModelsAndSemistableAbelianVarieties §5.3 and PadicHodgeTheory §§8.1 and 8.4 cover the family version of the comparison that MP19 Theorem 3.4.3 uses: the proof of 3.4.3 (MP19 §§3.5–3.7) was not read line by line.
- The definition of a chain of abelian schemes in Rapoport–Zink (cited by PELModuliPartII, not by §7.35): not read; C01 rests on the computation alone.

## Source issues

- **Error** in MP19 at Corollary 4.1.11, p. 73: the source says the component sets of the model over the localization of `O_F` at `w` and of its two fibres are in bijection; it should be over the completion or henselization, since a finite étale algebra over a non-henselian local ring can be connected with split special fibre; affects a stated result.
- **Misprint** in MP19 at Corollary 4.1.11, p. 73: the source draws the maps on `π₀` from the integral model to its generic and special fibres; it should draw them from the fibres to the model, as the fibre inclusions induce; affects nothing.
- **Gap** in MP19 at the proof of Corollary 4.1.11, p. 73: the source passes from the compactification to the open model citing only fibrewise density; it should invoke the torus-embedding charts of its Theorem 4.1.5, since density alone does not preserve connected components of the special fibre; affects the proof.

## For the human reviewers

- none

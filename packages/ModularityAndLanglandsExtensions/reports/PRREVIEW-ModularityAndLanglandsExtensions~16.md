# Review of ModularityAndLanglandsExtensions (pull request #5277 at beb795b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `9c39f15`. Checked: the new §2.54 against Emerton–Gee's Theorem 1.2.2, Definition 6.4.2, Lemma 6.4.3 and Theorem 6.4.4 with its proof, its three Checks, its proof route, its six supplier citations, and the three added list lines. No finding: the statement is Emerton–Gee's Theorem 6.4.4(1) in its full generality (every p, every finite `K/ℚ_p`, every ρ̄). Each step of the route is supplied by §§2.1 and 2.53, PadicHodgeTheory §3.6 or LocalGaloisDeformationRings §§3.4, 3.10 and 6.8, or is explicitly owned by §2.54. There are three small corrections (the description omits §2.54 and is contradicted on the consumer's remaining gaps; a sign in the third Check; one unwritten step in the base case) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The description does not mention §2.54, and one of its sentences is contradicted by this head

A reader of the description would not learn that this roadmap gains a unit. The "New units" table and the count "24 new units in 11 supplier roadmaps" have no row for ModularityAndLanglandsExtensions §2.54, nor for the two supplier subsections and the consumer sentence added with it. The closing sentence "CompletedCohomologyAndLocalGlobalCompatibilityPartII keeps eight other declarations, which stand in passages this pull request does not change" is false at this head. That README has no `gap:` token left (it had 13 at the merge base), and its `gap:pd-crystalline-lift` is now the citation of §2.54 in its §1.2 (lines 71 and 81).

Adding a row "ModularityAndLanglandsExtensions | §2.54 | CompletedCohomologyAndLocalGlobalCompatibilityPartII §1.2" and replacing the "keeps eight" sentence with one saying that those declarations are now closed would make the text match the head.

## C02 — Under the README's conventions, the reduction in the third Check of §2.54 is `N(ū)^{−b}`, not `N(ū)^b`

A reader who checks the formula against the Conventions gets the opposite sign. Those Conventions fix reciprocity sending a uniformizer to geometric Frobenius and `HT(ε)=−1`, and §2.54's second Check uses that normalisation. A crystalline character of `G_{ℚ_{p²}}` with weights `(b,b)` is `ε^{−b}` times an unramified character. Under geometric reciprocity `ε∘Art_{ℚ_p}(u)=u` on `ℤ_p^×`, because arithmetic reciprocity gives `u^{−1}` (Lubin–Tate). So on units the character is `u↦N(u)^{−b}`, and its reduction is `N(ū)^{−b}`. The Check's argument is unaffected: every power of N is invariant under the Frobenius of `ℚ_{p²}/ℚ_p`, and so is the value at the uniformizer p.

Writing `ū↦N(ū)^{−b}` would fix it. So would "a power of `N(ū)`", which does not depend on the convention.

## C03 — The base case takes from PadicHodgeTheory §3.6 a choice of pairwise distinct weights that that section does not state

An implementer looking in PadicHodgeTheory §3.6 for "a crystalline lift of `ψ̄` with pairwise distinct weights at the embeddings above τ" will not find it. That section states that every character has a crystalline lift after a finite coefficient extension, and it classifies crystalline characters by their labelled weights. It does not say that the weights can be chosen. The missing step is one clause. Let q be the residue cardinality of `K_n`. Twisting a crystalline lift by the crystalline character `u↦∏_σσ(u)^{(q−1)m_σ}`, sending a uniformizer to 1, does not change the reduction and moves the weight at σ by a multiple of `q−1`. Emerton–Gee take this step from Gee–Herzig–Savitt, Lemma 7.1.1, in the proof of Theorem 6.4.4.

Adding that clause after "(PadicHodgeTheory §3.6)" in the route of §2.54 (line 1267) would make the step read off from the cited section.

## N01 — In §2.54, ρ̄₂ is the irreducible quotient, but in §2.53's lifting theorem it is the extension

§2.54 applies §2.53's theorem "relative to those of `ρ₂`", where `ρ₂` plays the part of §2.53's α. In §2.53, ρ̄₂ names the middle term. Writing ᾱ and α in §2.54, or saying "`ρ₂` in the role of α", would let a reader match the two statements.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.54, rank one | `K=ℚ_p`, `ρ̄=ω̄^a` | lift `ε^a`, crystalline, weight `−a`; it connects to itself, so diagonalizable | holds; regularity vacuous | none |
| §2.54 at `p=2` | `K=ℚ_2`, ρ̄ trivial of rank 2 | `ρ₂=1` (weight 0); `ρ₁=ε^N` (ω̄ trivial mod 2), weight `−N`; for `N≥2` the gap is at least 2; `dim H¹_f(ℚ_2(N))=1` | regular `{−N,0}`; `ρ∼θ₁⊕1`, PD | none |
| §2.54, non-split ρ̄ | `0→ω̄→ρ̄→1→0`, `p≥5`, très ramifiée | twisted `ρ₁=ε^{1+(p−1)N}`: gap `1+(p−1)N≥2` for `N≥1`; at `N=0` the gap is 1 and §2.53 does not apply | consistent: no lift of weights `{0,−1}` exists | none |
| Check 1 | `n=1` | a crystalline lift exists (PadicHodgeTheory §3.6); a character connects to itself | true | none |
| Check 2 | `K=ℚ_p`, `1⊕ε⁻¹` | `HT(ε⁻¹)=1`, weights `{0,1}`; reduction `1⊕ω̄⁻¹`; sum of characters | true | none |
| Check 3, sign | `L=ℚ_{p²}`, weights `(b,b)`, `ψ=ε^{−b}·unr` | geometric Art: `ε∘Art(u)=u`, so `ψ∘Art_L(u)=N(u)^{−b}`; the Check says `N(ū)^b` | sign off under README conventions | C02 |
| Check 3, invariance | σ the generator of `Gal(L/ℚ_p)` | `N(σu)=N(u)`, `σ(p)=p`, so `ψ̄^σ=ψ̄`; Ind is `ψ̃⊕ψ̃η`, reducible | true | none |
| Base case regularity | `Ind_{K_n}^Kψ` | `HT_τ(Ind ψ)={HT_σ(ψ):σ|τ}`, n values; `(Ind ψ)|_{G_{K_n}}=⊕_gψ^g` | regular iff distinct; PD | none |
| Distinct-weight choice | twist by `∏σ(u)^{(q−1)m_σ}` | reduction `∏σ̄(ū)^{(q−1)m_σ}=1`; weights move by `(q−1)m_σ` | true; not written in PadicHodgeTheory §3.6 | C03 |
| Inductive step, weights | λ (twisted `ρ₁`), μ (`ρ₂`), μ ≥ λ+1, some τ ≥ λ+2 | at each τ the union has `n₁+a` distinct values | regular | none |
| PD of `θ₁` | `θ₁∼ρ₁⊗χ`, `ρ₁|K′∼⊕χ_i` | LocalGaloisDeformationRings §6.8: restriction, tensor; transitive on unique components (§3.10, regular fibre) | `θ₁|K′∼⊕χ_iχ` | none |
| Extension to direct sum | EG Lemma 6.4.3; BLGGT §1.4 remark (7), p. 26 | ρ̄ trivial over `K′`, so semisimple; `ρ|K′∼θ₁|K′⊕ρ₂|K′` | owned by §2.54 as stated | none |
| Statement's generality | EG Thm 6.4.4, HT convention (EG p. 16) | no restriction on p; `HT_σ(ε)={−1}`, as in this README | matches | none |
| Consumer line 2824 | CompletedCohomologyAndLocalGlobalCompatibilityPartII §1.2 at head | lines 71, 73, 81 cite §2.54 for the regular PD lift of every ρ̄ | true | none |
| Supplier line 3070 | PadicHodgeTheory §3.6 | crystalline characters classified by `ψ(Art(u))=∏τ(u)^{−h_τ}`; crystalline lifts of characters | true | none |
| Supplier line 3074 | LocalGaloisDeformationRings §§3.4, 3.10, 6.8 | crystalline fixed-type quotient; regular crystalline generic fibre; connects | true | none |
| Headline §4.34 (unchanged) | elaboration at this head | `sorry` at line 65 the only warning | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.54 | ModularityAndLanglandsExtensions §2.1 | yes | yes: PD over a finite `K′`, transport under connects, restriction, sums, tensor products and twists | same roadmap |
| §2.54 | ModularityAndLanglandsExtensions §2.53 | yes | yes: the lifting theorem for extensions with its weight gap; the lift of the sub on the component of `ρ₁` | same roadmap; notation N01 |
| §2.54 | PadicHodgeTheory §§3.3–3.6 | yes, on `main`, unchanged | yes for crystalline representations, labelled weights, crystalline lifts of characters and their classification; the choice of distinct weights is a one-clause twist | C03 |
| §2.54 | LocalGaloisDeformationRings §3.4 | yes, unchanged by this pull request | yes: the crystalline quotient of fixed labelled Hodge type | |
| §2.54 | LocalGaloisDeformationRings §3.10 | yes | yes: regular crystalline generic fibre, so each point lies on one component | |
| §2.54 | LocalGaloisDeformationRings §6.8 | yes | yes: connects, restriction, direct sums, tensor products, transitivity on unique components | the extension property is not there, and §2.54 owns it |

- Previous review (of this folder in another pull request, at `05cc492`): no findings. Its C01 concerns §3.34, which this head does not contain (that section belongs to the other pull request). Its N01 (the contracts do not name LocalGaloisDeformationRings §3.4) is addressed in substance: the new subsection names §§3.4, 3.10 and 6.8.
- Source locators checked against the text: 4 in emerton-gee-2023. Theorem 1.2.2, printed p. 3 (line 193). Definition 6.4.2, Lemma 6.4.3 and Theorem 6.4.4, printed pp. 168–169 (lines 6946–6975), with the proof of (1) on p. 169 (lines 6976–6998). The HT convention is on p. 16 (line 770). Also 2 in blggt-2014-v4: the connects remarks of §1.3, p. 21 (lines 955–984), and of §1.4, pp. 26–27 (lines 1200–1231). Printed pages were read from the running heads.
- Cross-roadmap citations resolved: 4 supplier sections (PadicHodgeTheory §3.6; LocalGaloisDeformationRings §§3.4, 3.10, 6.8) and the consumer's 3 citations of §2.54 at this head. LocalGaloisDeformationRings changes in this pull request only by its new §1.26 and one consumer sentence.
- Library declarations opened: none. The change adds no Lean declaration, and `Suggested.lean` is unchanged from the merge base. The elaborated types of its 3 declarations agree with §4.34.
- The automatic checks all passed on this head. Elaboration of `Suggested.lean`: the only warning is the `sorry` at line 65. The dependency check printed `depcheck: 28 roadmaps, 165 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Merge order: LocalGaloisDeformationRings (94) and PadicHodgeTheory (133) < this roadmap (270) < CompletedCohomologyAndLocalGlobalCompatibilityPartII (305).
- Record: the 6 layers at the merge base are kept with their titles. One heading is added: §2.54, after §2.53 at the end of Layer 2. The id 2.54 is the next free one, since the README says that 2.52 is not used. No unit is renumbered. Two list lines grow by one sentence each, and one subsection is added to the supplier contracts. None of them states, proves, instructs or changes an old entry.
- Seeded sample: none of the 15 sampled targets lies in changed or affected text. The README flags no locator as unverified.
- Duplication: no roadmap on `main` or at the heads of the open pull requests states Emerton–Gee's Theorem 6.4.4 or a PD crystalline lift of every residual representation. Before this change, the consumer declared it as a gap on this roadmap. LocalGaloisDeformationRingsPartII's GHLS input (prescribed potentially crystalline types) and CompletedCohomologyAndLocalGlobalCompatibility's lift hypothesis are narrower, not the same statement.

Downstream use: CompletedCohomologyAndLocalGlobalCompatibilityPartII §1.2 (a regular PD crystalline lift of every ρ̄), 5 clauses: finite `K/ℚ_p` and arbitrary continuous ρ̄ → §2.54; finite coefficient extension → §2.54; crystalline → PadicHodgeTheory §3.5; regular labelled weights → PadicHodgeTheory §3.3 and §2.54; PD → §2.1 with LocalGaloisDeformationRings §6.8.

Overlap check: read AutomorphicGaloisRepresentationsPartII (main and its open head), ModularityAndLanglandsExtensionsPartII (main and both open heads) and PotentialAutomorphyInfrastructurePartII (main and both open heads). Nothing is shared: none states a PD crystalline lift of every residual representation. PotentialAutomorphyInfrastructurePartII leaves potential diagonalizability to §2.1 here. The open pull requests that also change this folder merge cleanly with this one in it, and none adds a §2.54.

Source independence: changed passages only. 6 passages compared with 1 source: the statement, the base case, the inductive step, the PD transport, the extension sentence and Check 3, against emerton-gee-2023 pp. 3 and 167–169. The longest shared run is 7 words ("connects to the direct sum of the"), which the mathematics forces. Largest share in the changed text: emerton-gee-2023, 4 of 4 locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: §2.54 is Emerton–Gee's Theorem 6.4.4(1) (2023). It is the lift that removes the potential-diagonalizability hypothesis from the patching construction of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin as CompletedCohomologyAndLocalGlobalCompatibilityPartII §1.2 uses it, and it underlies Emerton–Gee's globalisation of local Galois representations (Corollary 6.4.7). Rests on README §2.54, the consumer's §1.2 and emerton-gee-2023, read here.

## Not verifiable

- Gee–Herzig–Savitt, Lemma 7.1.1, which Emerton–Gee cite for the base case, was not read. C03 rests on the classification in PadicHodgeTheory §3.6 instead.

## Source issues

- **Misprint** in emerton-gee-2023 at Theorem 6.4.4(4), printed p. 169: the source bounds the weight gaps for indices up to `n−1`; it should be `d−1`, since the dimension is d throughout; affects nothing.

## For the human reviewers

- none

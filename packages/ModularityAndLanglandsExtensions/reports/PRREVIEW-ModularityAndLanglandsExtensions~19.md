# Review of ModularityAndLanglandsExtensions (pull request #5277 at 010f360)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `d2ef351`. Checked: the new §2.54 against Emerton–Gee's Theorem 1.2.2, Definition 6.4.2, Lemma 6.4.3 and Theorem 6.4.4 with its proof; its three Checks; its route against §§2.1 and 2.53, PadicHodgeTheory §3.6 and LocalGaloisDeformationRings §§3.4, 3.10 and 6.8; the four added list lines; and the description. No finding: the statement is Theorem 6.4.4(1) at its full generality (every p, every finite `K/ℚ_p`, every ρ̄), and each step of the route is a cited section or is named as part of the target. The folder's text is the one the previous review read; its remark on the description is repaired, and its two small corrections (a sign in the third Check, one unwritten step in the base case) and its format note still apply, none blocking. Nothing is left for a human to decide.

## C01 — Under the README's conventions the reduction in the third Check of §2.54 is `N(ū)^{−b}`, not `N(ū)^b`

A reader who recomputes the formula from the Conventions gets the opposite exponent. The Conventions (line 25) fix local reciprocity sending a uniformizer to geometric Frobenius and `HT(ε)=−1`, and the second Check of §2.54 uses that normalisation. A crystalline character of `G_{ℚ_{p²}}` with weights `(b,b)` is `ε^{−b}` times an unramified character; under geometric reciprocity `ε∘Art_{ℚ_p}(u)=u` on `ℤ_p^×` (the arithmetic map gives `u⁻¹`), so the character is `u↦N(u)^{−b}` on units and reduces to `N(ū)^{−b}`. The Check (line 1273) writes `ū↦N(ū)^b`. Its conclusion does not depend on the sign: every power of N is fixed by the Frobenius of `ℚ_{p²}/ℚ_p`, and so is the value at p.

Writing `ū↦N(ū)^{−b}`, or "a power of `N(ū)`", would agree with the Conventions.

## C02 — The base case of §2.54 takes from PadicHodgeTheory §3.6 a choice of pairwise distinct weights that the section does not state

An implementer who opens PadicHodgeTheory §3.6 for "a crystalline lift ψ of `ψ̄` whose weights at the n embeddings of `K_n` above each τ are pairwise distinct" (line 1267) finds two facts: every character has a crystalline lift after a finite coefficient extension, and crystalline characters are classified by their labelled exponents on units. That the weights of the lift can be moved is one further step. With q the residue cardinality of `K_n`, the crystalline character that is `u↦∏_σ σ(u)^{(q−1)m_σ}` on units and 1 at a uniformizer has trivial reduction, and twisting by it moves the weight at σ by a multiple of `q−1`. Emerton–Gee take this step from Gee–Herzig–Savitt, Lemma 7.1.1, in the proof of Theorem 6.4.4.

Adding that clause after "(PadicHodgeTheory §3.6)" would make the step read off from the cited section.

## N01 — In §2.54 `ρ̄₂` is the irreducible quotient, while in §2.53's lifting theorem `ρ̄₂` is the extension

§2.54 applies §2.53's theorem "relative to those of `ρ₂`", where `ρ₂` plays the part of §2.53's α and §2.53's `ρ̄₂` is the middle term. Saying "`ρ₂` in the role of α" would let a reader match the two statements.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.54, statement against the source | EG Theorem 6.4.4(1), Theorem 1.2.2 | source: any finite `K/ℚ_p`, any ρ̄ over `F̄_p`, lift over `Z̄_p`, regular, PD; README: finite `E′/E`, same conclusions; no restriction on p | same statement | none |
| §2.54, rank one | `K=ℚ_p`, `ρ̄=ω̄^a` | lift `ε^a`, weight `−a`; a character connects to itself | holds; regularity vacuous | none |
| §2.54 at `p=2` | `K=ℚ_2`, ρ̄ trivial of rank 2 | `ρ₂=1`, weight 0; `ρ₁=ε^N` (trivial mod 2), weight `−N`; §2.53 needs gap ≥1 everywhere and ≥2 somewhere: `N≥2` | weights `{−N,0}`, regular | none |
| Inductive step, weights | λ of twisted `ρ₁`, μ of `ρ₂`, every μ ≥ every λ + 1 | union at each τ has `d₁+a` distinct values; twist `ε^{(p−1)M}` lowers λ by `(p−1)M` | regular; hypothesis of §2.53 reachable | none |
| PD of `θ₁` | `θ₁∼ρ₁χ`, `ρ₁|K′∼⊕χ_i` | tensor with `χ∼χ` and restriction (LocalGaloisDeformationRings §6.8); transitivity needs unique components, given by the regular generic fibre (§3.10) | `θ₁|K′∼⊕χ_iχ` | none |
| Extension is PD | EG Lemma 6.4.3 | source: `K′` with ρ̄ trivial and both pieces connecting to sums of characters; README states the same and names it part of the target | owned by §2.54 | none |
| Base case | `Ind_{K_n}^K ψ` | `HT_τ(Ind ψ)={HT_σ(ψ):σ|τ}`, n values; restriction to `G_{K_n}` is the sum of the n conjugates of ψ | regular iff distinct; PD | C02 for the choice of weights |
| Check 1 | `n=1` | crystalline lift of a character exists (PadicHodgeTheory §3.6); one character, nothing to compare | true | none |
| Check 2 | `1⊕ε⁻¹` over `ℚ_p` | `HT(ε⁻¹)=+1`, weights `{0,1}`; reduction `1⊕ω̄⁻¹` | true | none |
| Check 3, invariance | `n=2`, weights `(a,b)` | exponent `a+pb` against `b+pa` mod `p²−1`: equal iff `a≡b` mod `p+1`; at `a=b` always equal, value at p fixed | true: equal weights give reducible induction | none |
| Check 3, sign | weights `(b,b)`, geometric reciprocity | `ε∘Art(u)=u`, so `ψ∘Art(u)=N(u)^{−b}`; README writes `N(ū)^b` | exponent sign off | C01 |
| Consumer line (2824) | CompletedCohomologyAndLocalGlobalCompatibilityPartII §1.2 at this head | lines 71, 73, 81 cite §2.54 for the regular PD crystalline lift of every ρ̄ | true | none |
| Supplier line (3070) | PadicHodgeTheory §3.6 | crystalline characters: exponents `−h_τ` on all units; lifts of characters after coefficient extension | true; names only what §2.54 uses | none |
| Supplier subsection (3072–3074) | LocalGaloisDeformationRings §§3.4, 3.10, 6.8 | fixed-type crystalline quotient; regular equidimensional generic fibre; connects with its operations | true | none |
| Headline §4.34 (unchanged) | elaboration at this head | one `sorry` warning, line 65 | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.54 | ModularityAndLanglandsExtensions §2.1 | yes | yes: PD over a finite `K′`, transport under connects, restriction, sums, tensor products, twists | same roadmap |
| §2.54 | ModularityAndLanglandsExtensions §2.53 | yes | yes: the lifting theorem for extensions, with the sub lifted on the component of `ρ₁` and `ρ₂[1/p]` crystalline | same roadmap; N01 |
| §2.54 | PadicHodgeTheory §§3.3–3.6 | yes, on `main` | yes for crystalline representations, labelled weights, crystalline lifts and the classification of characters; the choice of distinct weights is a one-clause twist | C02 |
| §2.54 | LocalGaloisDeformationRings §3.4 | yes | yes: crystalline quotient of fixed labelled Hodge type | |
| §2.54 | LocalGaloisDeformationRings §3.10 | yes | yes: regular crystalline generic fibre, hence unique components | |
| §2.54 | LocalGaloisDeformationRings §6.8 | yes | yes: connects, restriction, sums, tensor products, transitivity on unique components | the extension property is not there; §2.54 owns it |

- Previous review (at `beb795b`; the folder's text is unchanged since): no findings. Its C01 (description without §2.54, and the "keeps eight" sentence) is repaired: the table has the row "ModularityAndLanglandsExtensions | §2.54 | CompletedCohomologyAndLocalGlobalCompatibilityPartII" and the text says "CompletedCohomologyAndLocalGlobalCompatibilityPartII keeps no declaration". Its C02 (`N(ū)^b`), C03 ("(PadicHodgeTheory §3.6)" with no twist clause) and N01 are not repaired: C01, C02, N01 above.
- Source locators checked against the text: 4 in emerton-gee-2023 (Theorem 1.2.2, printed p. 3, line 193; Definition 6.4.2, Lemma 6.4.3, Theorem 6.4.4, printed pp. 168–169, lines 6946–6975; proof of (1), p. 169, lines 6976–6998), and the statement of Theorem 6.3.2 (lines 6820–6828) for the use made of §2.53.
- Cross-roadmap citations resolved: 4 supplier sections (PadicHodgeTheory §3.6; LocalGaloisDeformationRings §§3.4, 3.10, 6.8, the last roadmap changed by this pull request only outside those sections) and the consumer's citations of §2.54.
- Library declarations opened: none; the change adds no Lean declaration and `Suggested.lean` is as at the merge base.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` (line 65) the only warning. Dependency check: `depcheck: 28 roadmaps, 165 edges, 0 problem(s)`, no UPWARD or CYCLE line. Merge order: LocalGaloisDeformationRings (94), PadicHodgeTheory (133) < this roadmap (270) < CompletedCohomologyAndLocalGlobalCompatibilityPartII (305).
- Record: the 6 layers of the merge base are kept with their titles; one unit is added, §2.54 after §2.53 at the end of Layer 2 (2.52 is declared unused, 2.53 is the last unit), nothing is renumbered. Two list lines grow by one sentence, one supplier subsection is added; none states, proves, instructs or alters an old entry. The added lines hold no hidden text, HTML or link titles.
- Seeded sample: none of the 15 targets lies in changed or affected text; the README flags no locator as unverified.
- Duplication: on `main` and at this head no other roadmap states a PD regular crystalline lift of every residual representation; CompletedCohomologyAndLocalGlobalCompatibility §5.1 keeps it as a hypothesis, LocalGaloisDeformationRings states only a generic tame-type auxiliary lift, ModularityAndLanglandsExtensionsPartII cites §2.1 and global polarized lifting. Description: every sentence about this folder agrees with the head (31 units in 15 suppliers counted from the table; 23 READMEs).

Downstream use: CompletedCohomologyAndLocalGlobalCompatibilityPartII §1.2 (a regular PD crystalline lift of every ρ̄), 5 clauses: finite `K/ℚ_p` and arbitrary continuous ρ̄ → §2.54; finite coefficient extension → §2.54; crystalline → PadicHodgeTheory §3.5; regular labelled weights → PadicHodgeTheory §3.3 with §2.54; PD → §2.1 with LocalGaloisDeformationRings §6.8.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII and PotentialAutomorphyInfrastructurePartII; nothing shared (PotentialAutomorphyInfrastructurePartII names §2.1 here as the owner of potential diagonalizability; none states the lift of §2.54). The open pull requests that also change this folder do not conflict with this one in it, and none adds a §2.54.

Source independence: changed passages only; 6 passages compared with 1 source (statement, base case, inductive step, transport of PD, extension sentence, Check 3, against emerton-gee-2023 pp. 3 and 168–169), none shared beyond runs the mathematics forces (longest 7 words); largest share in the changed text emerton-gee-2023, 4 of 4 locators; no layer added, removed or reordered, so contents not compared.

Research link: §2.54 is Emerton–Gee's Theorem 6.4.4(1) (2023), the lift that removes the potential-diagonalizability hypothesis from the patching construction of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin as CompletedCohomologyAndLocalGlobalCompatibilityPartII §1.2 uses it. Rests on README §2.54, the consumer's §1.2 and emerton-gee-2023, read here.

## Not verifiable

- Gee–Herzig–Savitt, Lemma 7.1.1, which Emerton–Gee cite for the base case, was not read; C02 rests on the classification in PadicHodgeTheory §3.6 instead.

## Source issues

- **Misprint** in emerton-gee-2023 at Theorem 6.4.4(4), printed p. 169: the source bounds the weight gaps for indices up to `n−1`; it should be `d−1`, since the dimension is d throughout; affects nothing.

## For the human reviewers

- none

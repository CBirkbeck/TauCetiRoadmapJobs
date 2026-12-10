# Review of ShimuraCompactifications (pull request #4856 at 0eb9d1b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 73 changed lines since `cc01c42`. The change adds two units at the end of Layer 7 (§7.35 and §7.36) and five list entries for them. Both sections, every added list line, every supplier section they cite and both source locators were read against the texts. Three findings block acceptance:
- §7.36's route rests on Madapusi Pera's integral toroidal compactification of the normalized Hodge-type model, which no section here or in a supplier states, and the fibrewise density it names does not carry connected components to `N`.
- §7.35's route proves quasi-projectivity only when the lattice chain has a self-dual member.
- The second Check of §7.35 miscounts the components of the `Γ₀(p)` special fibre.

There are four small corrections (one on untouched text) and one format note, none blocking, and nothing is left for the human reviewers.

## R01 (P2) — §7.36's route uses an integral compactification of the normalized Hodge-type model that nothing in the plan states, and the density it invokes does not carry connected components to `N`

An implementer of §7.36 has no section for its main input. The route takes "the normalization of the toroidal compactification of 7.3 in `Sh_K(G,X)`" to be proper and flat, with `N` dense in every fibre and a geometrically reduced special fibre (lines 2889–2895). That is the content of [MP19] Theorem 1 (p. 3): the boundary is a relative Cartier divisor, and after refining `Σ` the complete local rings are those of `N`. None of the cited sections states it:
- 7.3–7.10 construct PEL models.
- 7.19 normalizes the good-level PEL model only in the function field of a finite generic cover. `Sh_K(G,X)` is a closed subvariety of the Siegel variety, not a finite cover of it.
- 7.10 proves the étale Stein factor only for the smooth PEL model.
- SchemeAndStackFoundations §4.9 gives Stein factorization only for noetherian schemes, and without étaleness.

Density alone is also not enough to pass from the compactification to `N`. Take a proper flat regular model `X` over `O_{E,v}` whose special fibre is two lines crossing at a node `xy = ϖ`. Take `D` the closure of a degree-two divisor of the generic fibre, cut out by `x + y` at the node. `D` is a relative Cartier divisor, since `x + y` is a nonzerodivisor on `k[x,y]/(xy)`, and `X ∖ D` is dense in both fibres. Yet `X_s` is connected while `(X ∖ D)_s` is two disjoint lines. Madapusi Pera's proof gets past this step through the boundary charts of his 4.1.5, which put `N` inside a torus embedding étale-locally along the boundary.

The smallest repair has two parts:
1. State MP19 Theorem 1 in this roadmap. Either add a unit at the end of Layer 7, or add a first part to §7.36. Its statement: for a suitable refinement of `Σ`, the normalization `N^Σ` is a proper normal algebraic space over `O_{E,v}` containing `N`; its complement is a relative Cartier divisor whose strata have étale-local charts that are twisted torus embeddings; and its complete local rings are those of `N`. The references already give the locator.
2. State the finite étale Stein factor for flat proper algebraic spaces with geometrically reduced fibres. That is 7.10's argument without smoothness.

Then cite both in §7.36's *Needs:* line in place of 7.19, and replace "dense in every fibre" by the boundary charts.

## R02 (P2) — §7.35's route reaches a quasi-projective scheme only when the lattice chain has a self-dual member

Without such a member, the route's target is supplied only as an algebraic space, so the stated representability by a quasi-projective `ℤ_(p)`-scheme is unsupported. The route forgets all members but one and maps "to a moduli space of polarized abelian schemes of fixed degree with level `K′^p` (PELModuli M6.3–M6.4)" (line 2865).

The problem case occurs already for `GSp₄`. In the standard symplectic basis, let `Λ = ⟨e₁, e₂, f₁, p f₂⟩`. Then `Λ^∨ = ⟨e₁, p⁻¹e₂, f₁, f₂⟩`, `Λ^∨/Λ ≅ (ℤ/p)²`, and the chain `⋯ ⊂ pΛ^∨ ⊂ Λ ⊂ Λ^∨ ⊂ p⁻¹Λ ⊂ ⋯` is self-dual and periodic with no self-dual member. Every member then carries a polarization of degree `p²`.

For that degree, PELModuli M6.4 gives a separated Deligne–Mumford stack, which is an algebraic space after marking `A[n]`. It does not give a scheme or quasi-projectivity. 7.18 covers only the principally polarized moduli at good primes. ShimuraVarietiesPartII §0.1 says the same of PELModuli §§M6.2–M6.4, and recovers quasi-projectivity there by Zarhin's trick. Separately, the chain data are not a "closed condition of finite type" on the base. They are parametrized by a closed subscheme of the projective scheme of finite flat subgroups of `A[p^m]`, and that projectivity is what quasi-projectivity needs.

The repair adds that step. The map `A ↦ (A × A^∨)^4` with its principal polarization is finite into the principally polarized moduli, which is quasi-projective by 7.18:
- `(A × A^∨)^4` comes from PadicDifferentialEquationsAndRigidCohomology §RD.5.116, already a supplier of 7.32–7.33;
- properness follows from Néron–Ogg–Shafarevich (NeronModelsAndSemistableAbelianVarieties §§5.1–5.2);
- quasi-finiteness follows from rigidity (AbelianSchemesAndArithmeticModuli §A1.2).

The chain moduli is then projective over a quasi-projective scheme. Add these sections to the *Needs:* line.

## R03 (P2) — The second Check of §7.35 miscounts the special fibre of the `Γ₀(p)` problem, and the count does not show non-smoothness

A reader testing the section against this Check gets a wrong count for most levels. The Check says the special fibre "has two components, so the scheme is not smooth" (line 2877). With prime-to-`p` level `K′^p`, the special fibre is two copies of the special fibre of the good-reduction curve of level `K′^p`. For `K′^p = K(3)^p` and `p = 7`, that curve has two components over `𝔽₇`, since `7 ≡ 1 mod 3`. The `Γ₀(7)` fibre therefore has four irreducible components and two connected ones.

Nor does a component count decide smoothness. The scheme fails to be smooth because the two copies cross at the supersingular points, where the complete local ring is `W(k)[[x,y]]/(xy − p)`. Saying that the special fibre is two copies of the good-reduction fibre meeting at the supersingular points, and is not smooth there, makes the Check true.

## C01 — In §7.36 the displayed maps point from the integral model to its fibres; the maps induced by the fibre inclusions go the other way

`π₀(Sh_K(G,X)⊗_E F) ← π₀(N⊗O_{F,w}) → π₀(N⊗k(w))` (line 2888) follows [MP19] Corollary 4.1.11. However, the inclusion of a fibre induces `π₀(fibre) → π₀(total space)`. In general no natural map runs from the total space to the generic fibre: in the second Check of §7.36, `S⊗O_F` is connected while its generic fibre has two components. Writing `π₀(Sh_K(G,X)⊗_E F) → π₀(N⊗O_{F,w}) ← π₀(N⊗k(w))`, and the same for `O_Ĕ`, names the maps meant.

## C02 — §7.35 identifies its generic fibre with the canonical model "through the complex uniformization", but the comparison it needs is ShimuraVarieties §5.13

Complex uniformization identifies complex points only. The identification of `ℚ`-models comes from ShimuraVarieties §5.0, the rational polarized Siegel moduli at every compact open level, together with §5.13, which proves that moduli is the canonical model. ShimuraVarieties 8.1, which §7.35 cites, only assembles supplied canonical models. Citing §§5.0 and 5.13 would make the route complete: over `ℚ` the chain problem is §5.0's problem at level `K′`, the chain of Tate-module lattices being a `K′_p`-orbit of `p`-adic level structure. They would go in the *Needs:* line and in the Dependencies sentence of line 2922.

## C03 — §7.35 is the Siegel case of the multichain PEL moduli that PELModuliPartII on `main` already requests of this roadmap

PELModuliPartII declares `gap:bad-prime-projectivity` on ShimuraCompactifications for PEL moduli with polarized lattice multichains at bad primes (its Exact supplier contracts, RZ96 Definition 6.9). §7.35 is that problem for the Siegel datum with no order action. Stating §7.35 for a PEL datum with a self-dual periodic multichain of `O_B`-lattices would serve both consumers in Layer 7's own (PEL) generality, with the Siegel statement as a Check. As it stands, the next consumer would need a second, overlapping unit.

## C04 — Untouched text: items 0.19, 8.1–8.3, 8.5, 8.7 and 8.8 of `README.md` are proved in the pinned Tau Ceti but carry no *In Tau Ceti:* line, and `Suggested.lean` restates 8.5

This is for a separate pull request: a reader takes these items for open work. At this pin the declarations are:

| item | Tau Ceti declaration |
|---|---|
| 8.1 | `NumberField.Units.exists_mem_one_lt_and_forall_ne_lt_one` |
| 8.2 | `NumberField.not_isTotallyPositive_iff_exists_lt_zero` |
| 8.3 | `TauCeti.HilbertCusp.exists_mem_sum_lt_of_not_isTotallyPositive` |
| 8.5 | `TauCeti.HilbertCusp.bounded_cusp_support_is_positive` |
| 8.7 | `TauCeti.HilbertCusp.sub_one_mul_apply_zero_eq_zero` |
| 8.8 | `TauCeti.HilbertCusp.apply_zero_eq_zero_of_isLeftRegular` |
| 0.19 | `TauCeti.Toric.completedChartCoeffEquiv` |

The Tau Ceti 8.5 holds for any `MonoidWithZero` and so covers the `CommRing` statement of `Suggested.lean`. The repair is an *In Tau Ceti:* line on each item, plus dropping the 8.5 restatement from `Suggested.lean` with its docstring sentence. The items stay.

## N01 — The sentence appended to Layer 7's Dependencies (line 2922) lists ShimuraVarieties §P.1 for 7.36 but not for 7.35, whose *Needs:* line also cites it

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.35 quasi-projective representability | chain `p^nℤ_p²`; `GL₂` Iwahori chain; `GSp₄` chain `⟨e₁,e₂,f₁,pf₂⟩` | first two contain a self-dual member, so 7.18 applies; third: `Λ^∨/Λ ≅ (ℤ/p)²`, no self-dual member, target only an algebraic space (M6.4) | true; route incomplete | R02 |
| 7.35 hyperspecial case | `L = {p^nΛ}`, `Λ` self-dual | `(p^nΛ)^∨ = p^{−n}Λ ∈ L`; periodicity leaves one `A`, principal polarization | equals PELModuli M2.8 at good `p` | none |
| 7.35 generic fibre | `GSp(V)`, `ker¹(ℚ,GSp) = 1` | one Shimura variety; `ℚ`-model identification needs §5.13 reciprocity, not `ℂ`-uniformization | true; provider not cited | C02 |
| 7.35 Check 1 | `dim V = 2` | `GSp₂ = GL₂` (multiplier = det); `p^nℤ_p²` self-dual for `ψ(e₁,e₂) = 1` | correct | none |
| 7.35 Check 2 | `K′^p = K(3)^p`, `p = 7` | `Λ₁ = ⟨e₁,pe₂⟩`, `Λ₁^∨ = p⁻¹Λ₁`; good fibre 2 components over `𝔽₇`; `Γ₀(7)` fibre 4 irreducible, 2 connected | "two components" false | R03 |
| 7.36 bijections, Siegel `K = K′` | `N` = smooth Siegel model | `π₀ = ℚ^×_{>0}\𝔸_f^×/ν(K′)` in both fibres; `ν(K′_p) = ℤ_p^×`, so components unramified at `p` | consistent | none |
| 7.36 reducedness Check | `O_F[t]/(t² − s²)`, `s² = ϖ` | generic `F × F`: 2 components; total connected; special `k[t]/(t²)`: 1 | valid negative control | none |
| 7.36 route, density step | node `xy = ϖ`, `D = V(x + y)` | `x + y` nonzerodivisor on `k[x,y]/(xy)`; `X_s` connected, `(X∖D)_s` two lines | density insufficient | R01 |
| 7.36 "hence irreducible" | connected noetherian, local rings domains | components pairwise disjoint, finitely many, closed, hence open | irreducible | none |
| 7.36 direction of maps | `S⊗O_F` of its Check | fibre inclusions induce `π₀(fibre) → π₀(total)`; total 1 point, generic fibre 2 | display reversed | C01 |
| KPZ Theorem 7.1.8 (cited by 7.35) | its hypotheses | `p > 2`, self-dual periodic `L`, normalization in "the Siegel moduli scheme with parahoric level given by `L`" | names the object; proves no representability | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.35 | PELModuli §M2.2 | yes, on `main` | yes: Lan's adelic neatness, Siegel group included | |
| 7.35 | PELModuli §M2.8 | yes | yes, for the hyperspecial identification | scheme by 7.18 |
| 7.35 | PELModuli §§M6.1–M6.4 | yes | partly: M6.4 gives a DM stack, an algebraic space after marking; no quasi-projectivity | R02 |
| 7.35 | ShimuraVarieties §P.1 | yes | yes: pure data, Siegel datum | |
| 7.35 | ShimuraVarieties 8.1 | yes | partly: assembles supplied canonical models; the Siegel moduli comparison is §5.13 | C02 |
| 7.35 | ShimuraVarieties 8.2 | yes | yes: right translations, for Hecke compatibility | |
| 7.35 | SchemeAndStackFoundations Layer 1 | yes | yes: algebraic spaces and descent | |
| 7.36 | PELModuli §M2.8 | yes | yes: smooth Siegel model at self-dual level | |
| 7.36 | ShimuraVarieties §P.1 | yes | yes: Hodge type as a closed immersion into a Siegel datum | |
| 7.36 | ShimuraVarieties 8.1 | yes | yes: `Sh_K(G,X)` as canonical model | Hodge-type existence in its Layer 6 |
| 7.36 | SchemeAndStackFoundations Layer 4 | yes | partly: §4.9 Stein factorization for noetherian schemes, no étaleness, no algebraic spaces | R01 |

- Source locators checked against the text: 5 (KPZ §7.1.2, p. 72, and Theorem 7.1.8, p. 74; MP19 Theorem 1, p. 3, Corollary 4.1.11 and its proof, p. 73). Both sources' printed pages agree with the README. Both locators were already in the consumer's README.
- Seeded sample: none of the fifteen targets lies in, or depends on, the changed passages. The README flags no locator as unverified.
- Cross-roadmap citations resolved: 11 (table above), plus ShimuraVarieties §§5.0, 5.13, PELModuliPartII's contract for `gap:bad-prime-projectivity`, and the consumer's citations of §§7.35–7.36 (ShimuraVarietiesPartII §§0.1, 1.7–1.9, 4.7 and the contracts it closed).
- Library: 7 Tau Ceti declarations opened for C04 (`TauCeti/NumberTheory/ModularForms/Hilbert/Koecher.lean` and three other files at the pin). The change adds no declaration.
- Added list lines (2922, 4114–4115, 4324, 4337, 4435–4439): each is true, names only what §§7.35–7.36 cite or their consumer, and corrects no old entry.
- Record: against `cc01c42`, 70 insertions and 3 deletions in `README.md`; the three old lines changed only by text appended at their end. No heading, layer or `Suggested.lean` declaration was removed.
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 30 roadmaps, 155 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Elaboration: `Suggested.lean` (unchanged) gives two `sorry` warnings only, at lines 45 and 62. The elaborated types of its two theorems agree with 8.5 and 8.55.

Downstream use: ShimuraVarietiesPartII §0.1 (Siegel model at chain level), §1.7 and §4.7 (irreducible special fibres), 4 clauses: chain-level moduli → §7.35 (quasi-projectivity open, R02); generic fibre `Sh_{K′}` → ShimuraVarieties §5.13 (C02); component bijections over `O_{F,w}` and `O_Ĕ` → §7.36 (input open, R01); irreducibility from local integrality → §7.36.

Overlap check: read AutomorphicBundles (on `main` and at #5133), PerfectoidShimuraVarieties and HodgeTateAndCanonicalSubgroups, and by object PELModuli and PELModuliPartII. Chain-level Siegel moduli: this roadmap (§7.35); its PEL multichain generalization is requested of this roadmap by PELModuliPartII (C03). `π₀` of normalized Hodge-type integral models: this roadmap (§7.36). PerfectoidShimuraVarieties' `π₀` of perfectoid towers is a characteristic-zero statement and is not shared. Nothing else is shared. #5133 also changes this roadmap, merges cleanly and adds no Layer 7 id.

Source independence: changed passages only. Six passages were compared with two sources (KPZ, MP19): §7.35's statement and closing sentence with KPZ Theorem 7.1.8 and §7.1.2; §7.36's statement with MP19 Corollary 4.1.11; §7.36's route with that proof and with Theorem 1; and the two reference entries. The only shared runs are the object's name ("Siegel moduli scheme with parahoric level given by `L`", 8 words) and a hypothesis list ("flat proper algebraic space over … with geometrically reduced special fibre", about 10 words); both are forced. Largest share of the README's locators: Pink by count of mentions (81, against Dimitrov 69). Contents were not compared, since the change adds, removes and reorders no layer.

Research link: §7.35 is the chain-level Siegel moduli scheme in which Kisin–Pappas–Zhou (2026, Theorem 7.1.8) form parahoric Hodge-type models. §7.36 is Madapusi Pera's (2019, Corollary 4.1.11) component specialization, which ShimuraVarietiesPartII uses for irreducible special fibres and for density of the ordinary locus. This rests on the README and on KPZ p. 74 and MP19 p. 73.

Previous findings: the previous review (of another pull request's head, `0bd3bce`) had no finding. Its C01 holds at this head as untouched text and is C04 above. Its N01 and N02 concern sections 0.22–0.23, which that pull request adds and this head does not contain.

## Not verifiable

- none

## Source issues

- **Misprint** in MP19 at Corollary 4.1.11, p. 73: the source draws the maps on `π₀` from the integral model to its generic and special fibres; it should draw them from the fibres to the model, as the fibre inclusions induce; affects nothing.
- **Gap** in MP19 at the proof of Corollary 4.1.11, p. 73: the source reduces to the compactification citing only that `S_K` is fibrewise dense in it; it should invoke the boundary charts of 4.1.5, since density does not preserve connected components of the special fibre; affects the proof.

## For the human reviewers

- none

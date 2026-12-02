# Review of CrystallineRepresentationsAndKisinModules (pull request #3429 at b84efed)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 47 lines changed since `edb49ec`. The earlier small correction is repaired: 3.1 now fixes "potentially crystalline" as crystallinity over one common finite extension on every module, and the general-module lemmas (3.1 linear Frobenius, 3.3 (b), 3.4 (e), 3.7) name `PotentiallyMaxAdmissible` where only near-`1` spanning is used; I recomputed the strengthened statements 3.2 (b), (c) and 4.4 (c) under the new convention and they hold. One small correction remains, not blocking; only the usual licence question is left for a human.

## C01 — The proof route of 7.2 (e) still derives "`ρ'` is potentially crystalline" from 3.2 (c) alone, which under the new convention gives only `PotentiallyMaxAdmissible`

7.2 (e) now assumes `PotentiallyMaxAdmissible ρ`, and its route (line 1726) ends "So `ρ = ρ'∘j`, and `ρ'` is potentially crystalline by 3.2 (c)". With the convention added to 3.1, the clause of 3.2 (c) that applies here is the filter equivalence (admissibility of `ρ'∘j` along "near `1`" is admissibility of `ρ'` along its image filter), whose conclusion is the auxiliary condition for `ρ'`; the clause of 3.2 (c) on potential crystallinity needs the stronger hypothesis. The stated result is unaffected, since `T` has finite rank and 7.2 (c), (g) then turn the auxiliary condition into crystallinity over one `G_L`. The smallest change: "and `ρ'` satisfies `PotentiallyMaxAdmissible` by 3.2 (c), hence is potentially crystalline by (c), `T` having finite rank".

## Previous findings

- C01 — repaired: 3.1, "unqualified *potentially crystalline* always means crystalline over one common finite extension of the base field … never an abbreviation for the weaker `PotentiallyMaxAdmissible` condition"; 3.7 opens "Assume `PotentiallyMaxAdmissible ρ`". One leftover sentence is C01 above.
- N01 — repaired: 3.1, "their signatures are not declared in `Suggested.lean`"; 7.1, "the route's period `t` are units of the supplied `B_max`".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.1: potentially crystalline ⇒ `PotentiallyMaxAdmissible` | `T` with torsion; `T = 0`; general `V` | `B_max⊗T = B_max⊗(T⊗ℚ_p)`; `Γ_L = j⁻¹(G_L)` is near `1`; `Γ_L`-invariants span `B_cris⊗V`, image spans `B_max⊗V` | true | none |
| 3.2 (b): crystalline ⇒ potentially crystalline (strong sense) | `L = K_Γ` | inverse image of `G_{K_Γ}` is `Γ`; same comparison map | true | none |
| 3.2 (c): `ρ` potentially crystalline ⇒ `ρ∘ψ` so, `j∘ψ` open image, `ψ` neither injective nor onto | `L′ = L·K_{Γ′}` | `ψ(Γ′_{L′}) ⊆ Γ_L`; `Γ_L`-invariants are `Γ′_{L′}`-invariant and span, so `α_cris` onto; injective by PadicPeriodRings §4.3 (any `V`, pulled-back action) | true | none |
| 4.4 (c): `ρ` potentially crystalline, `T` any commutative `ℚ̄_p`-algebra | `T = ℚ̄_p`; `T` of infinite `ℚ̄_p`-dimension | unit `y` of (b): `j(g)(y)·ν(g) = y` near `1`, so `ℚ̄_p·y` spans `B_cris⊗ℚ̄_p(ν)` over one `G_L`; `T ≅ ⊕ ℚ̄_p(ν)`, invariants and `α_cris` are direct sums | true with one `L` | none |
| 3.1 linear Frobenius, 3.3 (b), 3.4 (e), 3.7: hypothesis now `PotentiallyMaxAdmissible` | against the previous head's reading | weaker of the two readings checked at `edb49ec`; uniqueness of `β_{s,m}` uses only that `D_pcris(T)` spans | true; no hypothesis lost | none |
| 3.4 (f), 4.1 (b), (d), 4.2, 6 (`r : Γ → GL_m(ℚ̄_p)`): untouched "potentially crystalline" under the new convention | `R` domain algebraic over `ℤ_p`, `p = 0` in `R` | `S_i⊗ℚ_p` finite over the field `R[1/p]` (or `0`), so strong ⇔ near-`1` by 7.2 (g) | same statements as before | none |
| 7.2 (e), route | `T` finite rank | 3.2 (c) gives the auxiliary condition for `ρ'`; 7.2 (c), (g) give one `G_L` | result true, route sentence imprecise | C01 |
| 7.1 (sampled; one word changed) | — | "are units of the supplied `B_max`": `t = pμ·unit`, `log[ε] = μu`, `μ` inverted in `B_max` | true | none |

Rows for untouched statements stand as in the previous review, of `edb49ec`.

- Source locators checked against the text: none new; the changed passages cite no source locator (the seeded sample falls in them only at 7.1, one word).
- Library declarations opened: none; `Suggested.lean` is unchanged since `edb49ec` and declares nothing.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §4.2 (pulled-back action, `Γ`-invariants) and §4.3 (predicate, potential version over one finite extension, injectivity for arbitrary `V`), cited by the new text of 3.2.
- Record: no layer or item added, removed or renumbered by the change.
- Pull request text: the description states the new convention and the explicit naming of `PotentiallyMaxAdmissible`; nothing at this head contradicts it.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no error, no warning. No change outside the pull request's own folders.
- Dependency check: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Overlap check: read SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory; `A_max`, `B_max⁺`, `B_max` are owned by PadicPeriodRings §4.1, the crystalline predicate and its scalar-extension theorem by PadicPeriodRings §4.3; this roadmap owns the presentations, the auxiliary admissibility predicates and their comparison (7.2).
- Source independence: 4 passages compared with 1 source (changed passages only), none shared; largest share ShortProof, 37 file locators, text not read; arrangement not compared (no layer added, removed or reordered).
- Research link: the README's purpose is the p-adic Hodge theory used by the formal proof [ShortProof], related in Layer 7 to Fontaine (1994), Colmez (1998) and Bloch–Kato (1990); the `B_max` criterion is Caruso (2019), Theorem 4.3.6. Rests on the README and `Caruso2019`.

## Not verifiable

- The files of [ShortProof] named under 3.1, 3.2 and 4.4: not read; the change alters none of those lines.
- The sampled sections 1.2, 1.4, 1.6, 2.2, 2.3, 3.6, 4.1, 4.3, 5.3, 5.5, 5.7, 6.1, 6.3, 6.4 are untouched by the change and were not re-reviewed (4.1 was read for the convention only).

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators is the repository [ShortProof] (37 file locators); its text was not read, so wording and arrangement were compared only with `Caruso2019`, on the changed passages.

# Review of AbelianSchemesAndArithmeticModuli (pull request #9810 at 0da11d3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 203 changed lines since `8c4420f`. The five added sections (A1.10, A2.11, A2.12, A3.14, A7.10) and the Lean theorem for A1.10 were checked: each statement, route and Check was recomputed, the supplier sections and library declarations they cite were opened, and the two EGA corollaries and the Stacks lemma were read at their locators. The mathematics holds and no finding remains. There is one small correction (the References list lacks the three sources the new sections cite) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The References list lacks the three sources the new sections cite

A reader who follows a locator of A1.10 or A2.12 finds no entry for it in this README. A1.10 cites EGA IV₄, Corollaires 18.12.6 and 17.9.5 (lines 870 and 876) and Stacks Tag 054F (line 878); A2.12 cites SGA 7 I, Exposé VII (line 1270). `## References` (line 5601) has no EGA or SGA entry, and its Stacks entry does not list 054F. The entries stand only in AbelianDualityAndLifting's references.

The smallest change adds, in this list's own form: EGA IV₄, *Publ. Math. IHÉS* 32 (1967), Corollaires 17.9.5 (p. 80) and 18.12.6 (p. 182); SGA 7 I, Exposé VII, Lecture Notes in Mathematics 288 (1972); and `054F (Lemma 28.5.10)` at the end of the Stacks entry.

## N01 — The summary lists are not extended for the new sections

The `*Needs:*` lines of the new sections are complete, but the lists that summarise them are as before: Layer A1's `### Dependencies` (line 911) lacks SchemeAndStackFoundations §0.9 (A1.10); Layer A7's (line 4897) lacks A0.3, A3.2, A3.5, A6.43 and SchemeAndStackFoundations §§2.9 and 2.9a (A7.10); the supplier list lacks SchemeAndStackFoundations §§0.9, 2.9, 2.9a and AlgebraicModuliForArithmeticGeometry §3.1 `finiteLocallyFreeDescent` for these uses; `## Downstream consumers` (line 4923) has no entry for AbelianDualityAndLifting, which uses all five sections.

## N02 — "Biadditive class" in A2.11 is not defined in this README

A2.11 (lines 1245–1246 and its third Check, line 1261) uses the term; the condition is spelled out only in A2.12, as trivial additivity bundles. Suggested: "for instance one whose additivity bundles (A2.12) are trivial".

## N03 — The last Check of A2.12 lists the splittings only for a connected base

"One for each `a ∈ ℤ`" (line 1314) is the full list when `S` is connected; over `Spec k ⊔ Spec k` the exponent may differ on the two copies. Suggested: "one for each locally constant integer `a` on `S`".

## Verified sound

Previous review (of this pull request at 71c17c1; the folder has not changed since): no finding. Its C01 (references) is not repaired and is C01 above. Its C02 is repaired: the description now reads "and one theorem for the new §A1.10 appended to AbelianSchemesAndArithmeticModuli's `Suggested.lean`". Its N01 and N02 stand as N01 and N02.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A1.10 | SchemeAndStackFoundations §0.9 | yes | yes | `noetherian_approximation`, `finite_presentation_limits` (schemes and morphisms descend; proper, smooth, isomorphism from a finite stage) |
| A2.12 | SchemeAndStackFoundations §1.15 | yes | yes | torsors, `Torsor.trivial_iff_section`, `Gm S` |
| A3.14 | SchemeAndStackFoundations §1.1 | yes | yes | `qcoh_fpqc_descent`: descent data effective, morphisms descend |
| A3.14 | SchemeAndStackFoundations §1.15 | yes | yes | fppf torsors under a flat, locally finitely presented group; `H` is finite locally free |
| A3.14 | AlgebraicModuliForArithmeticGeometry §3.1 | yes | yes | `finiteLocallyFreeDescent`: rank `r` and invertibility descend along fpqc covers |
| A7.10 | SchemeAndStackFoundations §2.9 | yes | yes | `𝔾_m` as a big-site sheaf |
| A7.10 | SchemeAndStackFoundations §2.9a | yes | yes | abelian fppf sheaves in `AddCommGrpCat.{u+1}`, Grothendieck abelian, `HasExt` |

| statement | instances tried | values computed | result; change |
|---|---|---|---|
| A1.10 (1) | `E → E × E`, `x ↦ (x, 0)`; `[p]` on `E/ℤ_(p)`; `f = id` | kernel rank 1 but dims 1 ≠ 2: in `U`, not in `U′`, `U_f = ∅`; kernel rank `p²` on both fibres: `U = ∅`; id: `U_f = S` | holds; none |
| A1.10 (1), kernel step | `O_K = O ⊕ I`, `I` finite | fibre rank ≥ 1 everywhere (section), `{rank ≤ 1}` open, `I ⊗ κ(s) = 0` gives `I = 0` near `s`; no flatness of `K` used | holds; none |
| A1.10 (2) | `Spec k ⊔ Spec k`, `E ⊔` point, `[2]`; `×p` on `𝔾_a/ℤ_(p)`; DVR with `f_η` iso | ranks 4 and 1: locus = second copy; `𝔾_a`: locus `{η}`, not closed; DVR: `g∘f`, `f∘g` equal id by A1.8 (2) uniqueness | holds; Checks 3, 4 true |
| A1.10 Checks 1–2 | `[0]`, `[n]`, `g > 0`; `g = 0` | degree `n^(2g) > 1`, `[0]` not iso; on `A = S` every `[n]` is id | true; none |
| A1.10 Lean theorem | `f = id`; `U = ⊤` | set = univ; binders `S, A, B, f` explicit; opens inside an open locus ⇔ every `T → S` into it | agrees with README; `simp`, `infer_instance`, `exact ⟨isClopen_univ, …⟩` all fail |
| A2.11 | Poincaré on `A × A^∨`; `P` trivial, `g_A > 0`; `(1 × λ[p])^*P` on `E × E/ℤ_(p)` | `c_P = id`, locus `S`; `c_P = 0` into positive-dimensional `A^∨`, locus ∅; degree `p²` on both fibres, locus ∅ | Checks true; N02 |
| A2.12 (1) | frame `e` at origin; `X = Y = ℤ`, unit `u` | additivity bundle at origin is `L_0^(−1)`, normalised trivialisation unique; both associativity composites send `e⊗e⊗e ↦ e`; `u^(mn)` bilinear, 1 at origin, `u` at `(1,1)` | holds; Check 3 true |
| A2.12 (1), Poincaré | first variable | `κ_A` a homomorphism (A2.2) is additivity in `A`; second variable is the group law of `A^∨` | holds; none |
| A2.12 (2), (3) | `Y = 𝔾_m` trivial biextension; `y : T → Y` | splittings form a torsor under `Hom(Y, 𝔾_m)`; `a = 0, 1` distinct; lift ⇔ frame torsor of `L_(x,y)` has a section | holds; N03 |
| A3.14 | `[2]` on `E/k̄`; Frobenius of supersingular `E`; `f = id` | descent unit `u(h,a) = χ(h)`, cocycle ⇔ multiplicative; divisor `[2]^*([t] − [0])`: degree 0, sum `4t′ = 2t = 0`; `α_p(k) = 0`, `(1+th)(1+th′) = 1+t(h+h′)` | Checks true; none |
| A3.14, `M ∈ ker f^∨` | β bijective on `S`-points | same character ⇒ same descent datum ⇒ `M ≅ N`, `N ∈ ker f^∨(S)` | holds; none |
| A7.10 (1) | push-out `(𝔾_m × A)/(c(h), −h)` | weight one: `Φ = zF(a)`, invariance gives `F(v+h) = c(h)F(v)`, so `β(∂c) = c` | holds; none |
| A7.10 (2) | `n = ±1`; exact sequence | `i^*y = 0` ⇒ `y ∈ im [n]^*`, `[n]^*y = ny` by A6.43; `n = ±1`: `z = ±y` | holds; none |
| A7.10 (3), sign | `c` of order 3 | `s(h) = [(1,h)] = [(c(h),0)]`; `2∂c ≠ 0` so `∂c ≠ −∂c`; `s` unique since `Hom(A, 𝔾_m) = 0` | Check 3 true; none |

Downstream use: AbelianDualityAndLifting §3.7 (duality locus open and closed), 4 clauses: abelian schemes over any `S` → A0.1; classifying homomorphism → A2.11 with A0.3 (2), A2.2, A1.2 (1); open, closed → A1.10 (1), (2); isomorphism over the locus → A1.10 (1).
Downstream use: AbelianDualityAndLifting §3.6 (c)–(e), 4 clauses: biextension structure and morphisms → A2.12 (1); rows and lifting → A2.12 (2), (3); dividing a point → A7.10 (2); realising a character → A7.10 (1), (3).

- Source locators read against the text: 3. EGA IV₄ Corollaire 17.9.5 (both schemes locally of finite presentation over `S`, source flat; printed p. 80) and Corollaire 18.12.6 (b) (proper monomorphism ⇔ closed immersion; printed p. 182), EGA4-4 lines 3056 and 7398; Stacks Lemma 28.5.10, Tag 054F, read on the Stacks project site.
- Library declarations opened at the pins: 8. Mathlib `Scheme.Hom.isOpen_quasiFiniteAt`, `IsFinite.of_isProper_of_locallyQuasiFinite` (`AlgebraicGeometry/ZariskisMainTheorem.lean`), `descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact` (`AlgebraicGeometry/Morphisms/FlatDescent.lean`), `CategoryTheory.Abelian.Ext`; Tau Ceti `Scheme.Hom.flat_of_flat_pullback_fiberι` (finite, locally finitely presented, source flat over `S`), `Scheme.Hom.isoLocus`, `AbelianScheme.baseChangeFunctor`, and `AbelianScheme.isClopen_setOf_baseChange_eq` (the equality locus, a different statement).
- Cross-roadmap citations resolved: the 7 above, in this pull request's tree; AbelianDualityAndLifting's citations of the five sections read at §§2.4, 3.5, 3.6, 3.7.
- Ownership: no roadmap on `main` or at an open head defines biextensions by `𝔾_m` or states the isomorphism locus, the duality locus, A3.14 or A7.10; neither pinned library mentions biextensions.
- Automatic checks: all passed, including the targeted build and the supplier-gap check. Dependency check: `depcheck: 167 roadmaps, 1137 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 22 warnings, all `sorry`.
- Record: 203 insertions, 0 deletions; no layer, item or declaration removed; the sections end their layers with the next free ids; `metadata.toml` keeps `core = true`; no fingerprint changes. The seeded sample falls outside the changed and affected text.
- Filed text: none found.

Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory; nothing shared with the change (the first two consume the dual and the Poincaré bundle of Layer A2 here).

Source independence: changed passages only; 3 passages compared with 2 sources (EGA IV₄ 17.9.5 and 18.12.6, Stacks 054F), none shared beyond standard names; largest share of the new locators EGA IV₄, 2 of 4; no layer added, removed or reordered, so contents not compared; SGA 7 I, Exposé VII could not be read.

Research link: the roadmap develops abelian schemes over general bases (duality, the Poincaré biextension, isogenies, degenerations) as in Faltings–Chai 1990 and Deligne 1974. The added sections are the duality and biextension inputs that AbelianDualityAndLifting takes on its route to the Birch–Swinnerton-Dyer formula over global function fields. This rests on the README's Summary and references and on that roadmap's README.

Scope: mainstream mathematics — the added sections rest on EGA IV₄ (*Publ. Math. IHÉS* 32, 1967; read on Numdam, Corollaires 17.9.5 and 18.12.6), the Stacks project (Tag 054F) and SGA 7 I, Exposé VII (Springer LNM 288, 1972; not opened). The roadmap's subject is carried by Faltings–Chai (Springer Ergebnisse 22, 1990).

## Filed text

Filed text: none found.

## Not verifiable

- SGA 7 I, Exposé VII (Springer LNM 288, 1972), cited in A2.12 for the definition of a biextension: paywalled and recorded as cited by locator alone; not read. A2.12's definition is the standard one and its statements were checked directly.

## Source issues

- none

## For the human reviewers

- none

# Review of AbelianSchemesAndArithmeticModuli (pull request #9941 at e1bce95)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 144 changed lines since `c622521`. I checked the two sections the pull request adds as supplier additions, A1.10 (rigidity along the Jacobson radical and lifting of group laws) and A2.11 (polarized abelian schemes over directed colimits of rings), their routes, their supplier citations, their Checks and the new Lean target `AbelianScheme.eq_of_restrict_jacobson`. Every statement and Check I recomputed holds and the routes close, so the verdict is accepted with no findings. The main correction is mathematical: the homomorphism case of A1.10(1), which is the only part stated in Lean, already follows from A1.9(3) and needs no Noetherian hypothesis. There are five small corrections and two format notes, none blocking; nothing is left for a human beyond the final approval.

## C01 — The homomorphism case of A1.10(1), and the Lean target `eq_of_restrict_jacobson`, already follow from A1.9(3), for every ring

In A1.10(1), lines 872–873, the injectivity of `Hom_R(A, B) → Hom_(R/I)(A₀, B₀)` is presented as new and as needing a Noetherian ring ("extends A1.2(4) from nilpotent ideals to ideals in the Jacobson radical of a Noetherian ring"), and the Lean target carries `[IsNoetherianRing R]`. An implementer is not told that the README's own A1.9(3) (lines 761–765) gives it: base change of homomorphisms along `T → S` is injective when the image of `T` meets every connected component of `S`. For `T = Spec(R/I)`, the image is `V(I)`, which contains every maximal ideal; a connected component of `Spec R` is closed and nonempty, so it contains a closed point. Hence the hypothesis of A1.9(3) holds for every ring `R` and every `I` in its Jacobson radical, for instance for a non-discrete rank-one valuation ring and its maximal ideal, which A1.10 excludes. The general statement (1), where `P` and `Q` are groups only modulo `I`, is new, and (2)(a) needs it; its route through Krull's theorem does use the Noetherian hypothesis.

Smallest repair: say in (1) that the homomorphism case is the instance `Spec(R/I) → Spec R` of A1.9(3) and holds for every ring; then either drop `[IsNoetherianRing R]` from `eq_of_restrict_jacobson` or say in its docstring that it is the Noetherian instance.

## C02 — The ids A1.10 and A2.11, and SchemeAndStackFoundations §4.27 which A1.10 cites, are also added by other open pull requests

Pull request #9810 adds an A1.10 ("The isomorphism locus of a homomorphism") and an A2.11 ("The duality locus") to this README, and #7915 and #9840 each add a SchemeAndStackFoundations §4.27 of their own, while A1.10's *Needs:* line (line 920) cites §§4.27 and 4.28 as this pull request numbers them. The second to merge renumbers its addition and its citations.

## C03 — Pull request #9836 changes the same place of this README and no order between the two is stated

#9836 (CrystalsAndSyntomicWindowsPartII) adds a section after A2.10 and before Layer A2's Examples, where this pull request puts A2.11; the two heads conflict there, and the description's merge-order paragraph names #9810 but not #9836. One sentence in the description saying which of the two is rebased on the other would settle it.

## C04 — Three sentences still say that everything in Layer A1 holds over every base

The Summary says "The second proves the theorems valid over every base" (line 61), the guide says A1 "proves the structural theorems that hold over every base" (lines 71–72), and the layer opens with "Every statement is over an arbitrary base, nonreduced bases included" (line 365). A1.10 now stands in that layer with a Noetherian ring `R` and an ideal in its Jacobson radical as standing hypotheses, and its part (2)(b) further needs an Artinian local ring or a henselian pair. A clause in the layer's opening, such as "except A1.10, which is over a Noetherian ring with an ideal in its Jacobson radical", would make the three sentences true again.

## C05 — The roadmap's lists do not record what the new sections use, nor the roadmap that uses them

Layer A1's Dependencies (lines 941–942) name neither JacobianChallenge Layer C nor EllipticSurfacesAndUniruledness, which A1.10 uses (§C.2 and §0.4); Layer A2's Dependencies (lines 1336–1337) name SchemeAndStackFoundations Layers 1 and 5 but not Layer 0, which A2.11 uses (§0.9). `## Exact supplier contracts` has no entry for EllipticSurfacesAndUniruledness §0.4, JacobianChallenge §C.2 or SchemeAndStackFoundations §§0.9, 4.27 and 4.28, and `## Downstream consumers` none for AbelianDualityAndLiftingPartII, which uses A1.10 in its 2.4 and A2.11 in its 3.7. A reader of the lists alone would not learn that this roadmap now depends on EllipticSurfacesAndUniruledness at all. One appended line in each list would be true and is what the rule on supplier additions allows.

## N01 — A1.10's *Needs:* line lists a declaration the route does not use and omits Mathlib inputs it does use

Lines 920–923 list `TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`, which the text mentions only to say why it does not apply (the reduction is not surjective). They omit what remark (I) and route (a) rest on: the openness of the quasi-finite locus and "proper and locally quasi-finite implies finite" (`AlgebraicGeometry.Scheme.Hom.isOpen_quasiFiniteAt`, `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`, both in Mathlib's `AlgebraicGeometry/ZariskisMainTheorem.lean`), and the `EffectiveEpi` instance for a flat, quasi-compact, surjective morphism in `AlgebraicGeometry/Sites/Fpqc.lean`, which the route names by its file only.

## N02 — The [Stacks] entry of the References lists the tags cited, but not the ten that A2.11 adds

Tags 01ZM, 055F, 055I, 05F4, 0D2S, 01Z6, 07RP, 07RR, 0B8W and 09MT are absent from the entry at line 5616 (the consumer's reference list has them).

## Previous findings

The previous review of this roadmap folder read this same head and had no findings. Its five small corrections and three format notes are not repaired, the head being unchanged; C01–C05, N01 and N02 above are those I verified again myself. Its note proposing a citation of Oort for A1.10(2)(b) is not repeated, because I did not open that text in this review.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A1.10 remark (J) | `R = ℤ_(5)`, `I = (5)`; control `R = ℤ`, `I = (5)`; `R = 0` | Local case: nonempty closed sets contain `(5)`. Over `ℤ`: `V(2)` nonempty, misses `V(5)`; `(5) ⊄ Jac(ℤ) = 0`. Zero ring: everything empty. | Holds; hypothesis needed | None |
| A1.10 remark (I) | `Spec k → Spec k[ε]/(ε²)`; kernel step with `u_*O_W` flat | Control: iso mod `ε`, not flat, not iso. Flat case: `0 → 𝒥/I𝒥 → O_(W′₀) → u₀_*O_(W₀) → 0` exact, so `𝒥/I𝒥 = 0`. | Holds; flatness needed, `W′` need not be flat | None |
| A1.10(1), general | `T = X`, `P = Q = X ×_R X` over `pr₂`, `e` the diagonal, maps `(ε(u), v)`, `(ε(v), v)` | On `P₀`: both `(0, v)`. Along `e`: both `(ε(v), v)`. Difference class in `Hom(π^*ω, π^*M) = H⁰(T₀, ω^∨ ⊗ M)`, pulled back by `e`: `0`. | Route closes | None |
| A1.10(1), homomorphisms | `T = Spec R`, `e = 0`; rank-one non-discrete valuation ring | `V(I)` meets each component of `Spec R`, so A1.9(3) applies for every ring; A1.10 covers Noetherian `R` only. | Holds; follows from A1.9(3) | C01 |
| A1.10(2)(a) | `I = 0`; shifted law `m = u + v + c`, `c ≡ 0 mod ε` | `I = 0`: `m` is the group law. Shifted: unit `−c` from `u + e + c = u`; both associativity composites `u + v + w + 2c`. Surjectivity of `X → Spec R`: image open, closed, contains `V(I)`. | Holds; Checks true | None |
| A1.10(2)(b), Artinian | `g = 1`: `H¹(E × E, O)`; axis maps `u ↦ (u, x)`, `u ↦ (x, u)` | `h¹ = 1 + 1 = 2`; `i₁^*pr₁^* = id`, `i₁^*pr₂^* = 0`, so `(i₁^*, i₂^*)` is injective. §4.27(c) with `N = 0` for `X′ ⊆ X` gives `i^*ob(Γ′) = 0`. | `ob(Γ′) = 0`; lift is a graph by (I) | None |
| A1.10(2)(b), henselian | hypotheses of SchemeAndStackFoundations §4.28(b) for `Y = X³`, `X₀` the graph | `R` Noetherian, `Y` projective, graph flat over `R/I`; lifting condition at each fibre from (I), (a) and the Artinian step applied to a given `m′`. | Hypotheses met | None |
| A2.11(1) and its Check | `S_0 = k × k → k`, `A_0 = E ⊔ (E × ℤ/2)` | Geometric components of fibres: `1` at the first point, `2` at the second; base change to `k` is `E`. | Check true; enlargement needed | None |
| A2.11(3) and its Check | same system, `λ_0 = λ ⊔ (−λ)` | `φ_M = (deg M)·λ` on `E`; `−λ` needs `deg M = −1`, not ample. `λ_1 = λ` is a polarization. Fibre step: `L_(j,t) ≅ t_x^*L′`, ample. | Check true; route closes | None |
| A2.11(4) | `A_0 = E ⊔ E`, `λ_0 = λ ⊔ 2λ` over `k × k`; colimit the zero ring | Degrees `(1, 2)` at stage 0, `1` over `k` and at stages `β ≥ 1`. Zero ring: `1 = 0` at a finite stage, all clauses vacuous there. | Holds after enlarging | None |
| `eq_of_restrict_jacobson` (Lean) | elaborated type against A1.10(1); one-tactic probe | Binders: `[IsNoetherianRing R]`, `I ≤ Ring.jacobson R`, `IsMonHom f`, `IsMonHom g`, equality of pullbacks to `Spec(R ⧸ I)`. `rfl`, `simp_all`, `infer_instance`, `exact eq_of_restrict_nilpotent` all fail. | Matches the README; not padding by the probe | C01 |
| Layer A1 opening, line 365 | A1.10's standing hypotheses | Opening: arbitrary base. A1.10: Noetherian `R`, `I ⊆ Jac(R)`. | Out of date | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A1.10 | SchemeAndStackFoundations §3.8 | yes, on main | yes | `Ω¹_(G/S) ≅ f^*e^*Ω¹_(G/S)` for a group scheme |
| A1.10 | SchemeAndStackFoundations §4.1 | yes, on main | yes | torsor of lifts along a first-order thickening |
| A1.10 | SchemeAndStackFoundations §4.27 | yes, added by this pull request | yes | (a) obstruction in `H¹(Z, N) ⊗ J`; (c) naturality along `Y → Y₂` |
| A1.10 | SchemeAndStackFoundations §4.28 | yes, added by this pull request | yes | (b): Noetherian henselian pair, projective `Y`, lifting condition at fibres |
| A1.10 | JacobianChallenge §C.2 | yes, on main | yes | semicontinuity for proper `f` and flat `F` |
| A1.10 | EllipticSurfacesAndUniruledness §0.4 | yes, on main | yes | coherent Künneth over a field |
| A2.11 | SchemeAndStackFoundations §0.9 | yes, on main | yes | `finite_presentation_limits` |

- Downstream use: AbelianDualityAndLiftingPartII 2.4(a) step (1), 3 clauses: Artinian local `A` → A1.10(2)(b); `U` smooth and proper with `U_k` abelian → hypotheses of (2); a law lifting the group law → conclusion of (2)(b).
- Downstream use: AbelianDualityAndLiftingPartII 2.4(b) and 3.7, 5 clauses: Noetherian henselian pair and projective `X′` → A1.10(2)(b); smoothness of `X′` → remark (J); abelian scheme → (2)(a); descent of `(G, λ)` to some `S_α` → A2.11(1)–(3); dimension `g` and degree `d` → A2.11(4).
- Source locators: ten Stacks tags read at their pages (01ZM = 32.10.1, 05F4 = 32.4.10, 01Z6 = 32.4.13, 09MT = 32.4.15, 07RP = 32.8.10, 07RR = 32.8.15, 0B8W = 32.10.3, 055F = 37.28.3, 055I = 37.28.6, 0D2S = 37.50.3); each number matches and each lemma supports its use. All ten are locators the consumer's reference list gives.
- Library at the pins: Mathlib `Ideal.iInf_pow_eq_bot_of_isLocalRing` (`RingTheory/Filtration.lean`), `HenselianRing` (`RingTheory/Henselian.lean`), the `EffectiveEpi` instance for flat quasi-compact surjective morphisms (`AlgebraicGeometry/Sites/Fpqc.lean`), `AlgebraicGeometry/ZariskisMainTheorem.lean`; Tau Ceti `AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app` (`AbelianScheme/InfinitesimalRigidity.lean`) and `eq_of_baseChange_eq_on_connectedComponents` (`AbelianScheme/Rigidity.lean`, reduced bases only).
- Duplication: no roadmap on main, nor the heads of #9810 and #9836, states the general A1.10(1), A1.10(2) or A2.11; MordellLawrenceVenkatesh uses a limit argument for polarizations only inside a proof sketch. The homomorphism case of A1.10(1) is A1.9(3) (C01).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 170 roadmaps, 1175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 22 `sorry` warnings and no error; no `set_option`, no sorry'd data; the new declaration is a whole declaration at the end of the file under its full name.
- Record and form: 144 lines added, none removed; no layer, item or declaration removed; both sections stand at the end of their layers under the next free ids, with a *Needs:* line and no record line; `core = true`; nothing changes outside the folders the pull request names.
- Filed text: none found.

Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory on main for rigidity and limit descent of abelian schemes, and the additions of #9810 and #9836 to this README; nothing shared.

Source independence: changed passages only; A1.10, A2.11 and the new docstring compared with the ten Stacks lemmas A2.11 cites, one source, none shared; largest share Stacks, 10 of 10 locators of the change; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: A1.10 extends the rigidity theorems of A1.2 (Kass; Milne 2022; Katz, as the README cites them) to ideals in the Jacobson radical, and A2.11 is limit descent (Stacks, Chapter 32). The README of AbelianDualityAndLiftingPartII uses both to lift polarised abelian schemes along henselian pairs toward function-field Birch–Swinnerton-Dyer. This rests on the two READMEs and the Stacks lemmas read.

Scope: mainstream mathematics — field: algebraic geometry (abelian schemes). The Artinian case of A1.10(2) is Oort, Compositio Math. 23 (1971), 265–296, Proposition 2.2.6, venue read on Numdam. The rest of A1.10 derives from A1.2, A1.9 and supplier sections, and A2.11 from the Stacks project's limit lemmas. No cited author matches CBirkbeck.

## Not verifiable

- Oort, Compositio Math. 23 (1971), §2.2, which the `Scope:` line (carried from the previous review of this head, as the rule for a re-review requires) names for A1.10(2)(b): not opened in this review; the README does not cite it for A1.10.
- Seeded sample: none of the sampled targets lies in the changed or affected text, so their locators were not reopened.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none

# Review of AbelianSchemesAndArithmeticModuli (pull request #9941 at e1bce95)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 144 changed lines since `c622521`. I checked the two supplier sections the pull request adds, A1.10 (rigidity along the Jacobson radical and lifting of group laws) and A2.11 (polarized abelian schemes over directed colimits), and the new Lean target `AbelianScheme.eq_of_restrict_jacobson`. Every statement and Check is correct, and the consumer AbelianDualityAndLiftingPartII can use them as it does, so the verdict is accepted with no findings. The main correction is that the homomorphism case of A1.10(1), which is also the Lean target, is already the base-change injectivity of A1.9(3), and A1.9(3) holds over every ring, so the Noetherian hypothesis is not needed for it. There are five small corrections and three format notes, none blocking; nothing is left for a human beyond the final approval.

## C01 — The homomorphism case of A1.10(1), and with it `eq_of_restrict_jacobson`, is a special case of A1.9(3), which needs no Noetherian hypothesis

The text says this case "extends A1.2(4) from nilpotent ideals to ideals in the Jacobson radical of a Noetherian ring" (lines 872–873), and the Lean target (`Suggested.lean`, line 429) asks for it under `[IsNoetherianRing R]`. A reader is not told that the README already states the general result. A1.9(3) (lines 761–765) states that base change of homomorphisms along `T → S` is injective whenever the image of `T → S` meets every connected component of `S`. Take `T = Spec(R/I) → Spec R` with `I ⊆ Jac(R)`. Its image `V(I)` contains every closed point, and every connected component of `Spec R` is closed and nonempty, so it contains a closed point. A1.9(3), through A1.2(3), therefore gives the injectivity for every ring `R`, Noetherian or not; a non-discrete rank-one valuation ring with its maximal ideal is a case that A1.10 excludes and A1.9(3) covers. The general (1), where `P` and `Q` need not be groups, does use the route through (J) and Krull's theorem, and (2)(a) needs that general form.

Smallest repair: in (1), say that the homomorphism case is A1.9(3) for `Spec(R/I) → Spec R` and holds for every ring. Then either drop `[IsNoetherianRing R]` from `eq_of_restrict_jacobson`, or keep the hypothesis and say in its docstring that the Lean statement is the Noetherian instance.

## C02 — The ids A1.10 and A2.11 here, and SchemeAndStackFoundations §4.27 cited by A1.10, are also added by other open pull requests

Pull request #9810 adds A1.10 ("The isomorphism locus of a homomorphism") and A2.11 ("The duality locus") to this README. Pull requests #7915 and #9840 each add a different SchemeAndStackFoundations §4.27, which A1.10's *Needs:* line cites (line 920) together with §4.28. The second to merge renumbers its addition and its citations. The description's merge order puts #9810, #7915 and #9840 first, so this pull request renumbers.

## C03 — Pull request #9836 conflicts with this one in this README, and neither states an order

#9836 (CrystalsAndSyntomicWindowsPartII) inserts its own A2.12 at the same place as this pull request's A2.11, after A2.10 and before Layer A2's Examples. The two heads conflict there, and this description's merge-order paragraph does not name #9836. One sentence in the description saying which of the two is rebased on the other would settle it.

## C04 — Three sentences still say that Layer A1 holds over every base, but A1.10 does not

The Summary says "The second proves the theorems valid over every base" (line 61). The guide says "A1 proves the structural theorems that hold over every base" (lines 71–72). The layer's opening says "Every statement is over an arbitrary base, nonreduced bases included" (line 365). A1.10 assumes a Noetherian ring `R` and an ideal in its Jacobson radical. A clause in the opening such as "except A1.10, over a Noetherian ring and an ideal in its Jacobson radical" would make these sentences true again; the other two could be adjusted the same way.

## C05 — The roadmap's lists do not record the new sections' suppliers or their consumer

Layer A1's Dependencies (lines 941–942) name neither JacobianChallenge Layer C, used for §C.2, nor EllipticSurfacesAndUniruledness, used for §0.4. Layer A2's Dependencies (lines 1336–1337) do not name SchemeAndStackFoundations Layer 0, used for §0.9 in A2.11. `## Exact supplier contracts` has no entry for EllipticSurfacesAndUniruledness §0.4, JacobianChallenge §C.2 or SchemeAndStackFoundations §§4.27–4.28. `## Downstream consumers` has no entry for AbelianDualityAndLiftingPartII, which uses A1.10 in its 2.4 and A2.11 in its 3.7. The supplier-addition rule allows one line in each of these lists, and each would be true.

## N01 — A1.10's *Needs:* line names a declaration the route does not use and leaves out three it does use

Lines 920–923 list `TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`, which the route mentions only to explain why it is not used. They omit three Mathlib inputs that remark (I) and route (a) use: `AlgebraicGeometry.Scheme.Hom.isOpen_quasiFiniteAt` and `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite` for (I), and the flat quasi-compact surjective effective-epimorphism instance of `AlgebraicGeometry/Sites/Fpqc.lean`, which the route names only by its file.

## N02 — The [Stacks] reference entry lists the tags the README cites, but not the ten that A2.11 adds

Tags 01ZM, 055F, 055I, 05F4, 0D2S, 01Z6, 07RP, 07RR, 0B8W and 09MT are missing from the entry (line 5616).

## N03 — A1.10(2)(b) could cite Oort, which the References already list

The Artinian case of (2)(b) is Oort 1971, Proposition 2.2.6, pp. 276–277: over a small surjection of local Artin rings, smooth lifts of an abelian scheme are its lifts as abelian schemes. Remark (I) over Artin rings is Oort's Lemma 2.2.2, p. 273. Citing them would give the section a source in the literature.

## Previous findings

The previous report, of pull request #9838, had no findings, no small corrections and one format note, N01, about the Checks of A6.44. A6.44 is on neither `main` nor this head; that pull request adds it, so the note does not apply here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A1.10 remark (J) | `R = ℤ_(5)`, `I = (5)`; negative control `R = ℤ`, `I = 5ℤ` | Closed subsets of `Spec ℤ_(5)` missing `{(5)}`: only `∅`. Over `ℤ`, `V(2)` misses `V(5)` and is nonempty, so `I ⊆ Jac` is needed. | Holds; hypothesis needed | None |
| A1.10 remark (I) | `R = k[ε]/(ε²)`, `Spec k → Spec R`; `R = ℤ_(5)`, `x ↦ x + 5` on `ℙ¹` | First: iso mod `ε`, not flat, not iso. Second: identity mod 5, an isomorphism. | Holds; flatness needed | None |
| A1.10(1), homomorphisms | `R = ℤ_(5)`, `A = B = E`, `End E = ℤ`, `f = [a]`, `g = [b]`; non-Noetherian rank-one valuation ring | `[a − b]` on `E_(𝔽_5)` has degree `(a−b)²`, zero only if `a = b`. Valuation ring: A1.9(3) gives injectivity, A1.10 excludes it. | Holds; narrower than A1.9(3) | C01 |
| A1.10(1), general | `T = X`, `P = Q = X ×_R X` over `pr₂`, `e` the diagonal | `ε₀ = 0` gives `(0, v)` on both sides of `P₀`; along `e` both give `(ε(v), v)`. Flat `P` gives `IⁿO_P/Iⁿ⁺¹O_P = π^*(IⁿO_T/Iⁿ⁺¹O_T)`. | Route valid | None |
| A1.10(2)(a) Check, shifted law | `m(u,v) = u + v + c`, `c ≡ 0 mod ε` | Unit: `u + e + c = u` gives `e = −c`. Associativity: `(u+v+c)+w+c = u+(v+w+c)+c = u+v+w+2c`. `u ↦ u + c` maps `m` to `+`. | Check true | None |
| A1.10(2)(b), Artinian | `g = 0`; `g = 1` Künneth; `E × k[ε]/(ε²)` | `g = 0`: `X = Spec R` by (I), `m` trivial. `h¹(E×E, O) = 2 = 1 + 1`; restriction to the axes is injective. Constant law lifts. | Holds; Oort Prop. 2.2.6 | N03 |
| A2.11(3) Check | `S_0 = k × k → k`, `λ_0 = λ ⊔ (−λ)` | `φ_M = (deg M)·λ`, so `−λ = φ_M` needs `deg M = −1`, not ample. `λ_1 = λ` is a polarization. | Check true; enlargement needed | None |
| A2.11(1) Check | `A_0 = E ⊔ (E × ℤ/2)` | Geometric components: `n = 1` on the first point, `n = 2` on the second. Base change to `k` is `E`. | Check true | None |
| A2.11(4) | `A_0 = E ⊔ E` with `λ ⊔ 2λ` over `k × k` | Degree `(1, 2)` on `S_0`; `1` after base change to `k` and on `S_β` for `β ≥ 1`. | Holds after enlarging | None |
| A2.11, empty colimit | System with `1 = 0` at some stage | `Spec S = ∅`; every clause is vacuous on `S` and on `S_β = 0`. | Holds | None |
| `eq_of_restrict_jacobson` (Lean) | Elaborated type compared with the README | Binders `[IsNoetherianRing R]`, `I ≤ Ring.jacobson R` (Mathlib: `sInf` of maximal ideals), `IsMonHom` on `f` and `g`, equality after pulling back to `Spec(R/I)`. | Matches A1.10(1) | C01 |
| Layer A1 opening, line 365 | A1.10's standing hypotheses | Opening: "arbitrary base"; A1.10: Noetherian `R`, `I ⊆ Jac(R)`. | Out of date | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A1.10 | SchemeAndStackFoundations §3.8 | Yes | Yes | `Ω¹_(G/S) ≅ f^*e^*Ω¹` for any group scheme |
| A1.10 | SchemeAndStackFoundations §4.1 | Yes | Yes | `smooth_lifting_torsor`: lifts form a torsor under `Hom(a^*Ω, I)` |
| A1.10 | SchemeAndStackFoundations §4.27 | Yes (added by this pull request) | Yes | (a) obstruction and existence of flat lift; (c) naturality along `Y → Y₂`; regular immersion holds for a graph and for the identity |
| A1.10 | SchemeAndStackFoundations §4.28 | Yes (added by this pull request) | Yes | (b) henselian Noetherian `(R, I)`, projective `Y`, lifting condition at fibres |
| A1.10 | JacobianChallenge §C.2 | Yes | Yes | Upper semicontinuity of `hᵠ` for `f` proper over a locally Noetherian base, `F` flat |
| A1.10 | EllipticSurfacesAndUniruledness §0.4 | Yes | Yes | Coherent Künneth over a field, quasi-compact with affine diagonal |
| A2.11 | SchemeAndStackFoundations §0.9 | Yes | Yes | `finite_presentation_limits`, including descent of smooth and proper |

- Downstream use: AbelianDualityAndLiftingPartII 2.4(a)(1), 4 clauses: Artinian local `A` → A1.10(2)(b); `U` smooth proper → A1.10(2) hypothesis; `U_k` abelian → `X₀` abelian; lifted law → (2)(b) conclusion.
- Downstream use: AbelianDualityAndLiftingPartII 2.4(b) and 3.7(3), 6 clauses: Noetherian henselian pair → A1.10 standing hypothesis with Mathlib `HenselianRing.jac`; projective `X′` → (2)(b); abelian scheme → (2)(a); smoothness locus → (J); descent of `(G, λ)` → A2.11(1)–(2); polarization, `g` and `d` → A2.11(3)–(4), with A2.2 for the dual.
- Sources opened: ten Stacks tags (01ZM, 055F, 055I, 05F4, 0D2S, 01Z6, 07RP, 07RR, 0B8W, 09MT), each supporting its use. 0D2S gives relative ampleness near each point, applied pointwise. Oort 1971, Lemma 2.2.2 and Propositions 2.2.5–2.2.6.
- Library opened at the pins: Tau Ceti `AbelianScheme/Rigidity.lean` (`eq_of_baseChange_eq_on_connectedComponents`, reduced bases only) and `AbelianScheme/InfinitesimalRigidity.lean` (`baseChangeFunctor_map_injective_of_isIso_app`, surjective base change). Mathlib `Sites/Fpqc.lean` (flat, quasi-compact, surjective implies effective epimorphism), `ZariskisMainTheorem.lean`, `Filtration.lean` (`Ideal.iInf_pow_eq_bot_of_isLocalRing`), `Henselian.lean` (`HenselianRing.jac`) and `Jacobson/Radical.lean`.
- Duplication: no roadmap on main, at the heads of #9810 or #9836, or in the pinned libraries states the general A1.10(1), A1.10(2) or A2.11. PELModuli M2.8 uses limit preservation only as a route step. The homomorphism case is A1.9(3) (C01).
- Automatic checks: every check passed at this head, including the targeted build and the supplier-gap check. Dependency check: `depcheck: 170 roadmaps, 1175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 22 `sorry` warnings (21 before the change, plus the new target) and no error. No `set_option` and no sorry'd data. The new declaration has its full name, so no namespace command is needed.
- Record and form: against the merge base the folder gains 144 lines and loses none. No layer, item or Lean declaration is removed, no fingerprint changes, the new units carry no record line and the numbering is the next free one. `core = true`; nothing outside the declared folders changes.
- Filed text: none found.

Overlap check: read NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory on main, AbelianSchemesAndArithmeticModuliPartII and PELModuli on main, and AbelianDualityAndLifting at its open head; nothing shared. Rigidity of abelian schemes and descent of polarized abelian schemes belong to this roadmap.

Source independence: changed passages only. I compared A1.10, A2.11 and the new docstring with two sources: the ten Stacks lemmas the section cites, and Oort 1971 §2.2, whose Lemma 2.2.2 parallels remark (I). No wording is shared. The largest share of the change's locators is Stacks, 10 of 10. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: A1.10(2) is Grothendieck's theorem that deformations of abelian varieties are abelian schemes (Oort 1971, Proposition 2.2.6, citing Mumford's GIT, Proposition 6.15), and A2.11 is limit descent. The README of AbelianDualityAndLiftingPartII uses both to lift polarised abelian schemes along henselian pairs toward function-field Birch–Swinnerton-Dyer. This rests on Oort and that README.

Scope: mainstream mathematics — field: algebraic geometry (abelian schemes). The Artinian case of A1.10(2) is Oort, Compositio Math. 23 (1971), 265–296, Proposition 2.2.6, venue read on Numdam. The rest of A1.10 derives from A1.2, A1.9 and supplier sections, and A2.11 from the Stacks project's limit lemmas. No cited author matches CBirkbeck.

## Not verifiable

- Mumford, GIT, Proposition 6.15 (p. 124), which Oort cites for the surjectivity in his Proposition 2.2.6: not opened (book); not needed, since the README cites neither.
- Seeded sample: none of the sampled targets falls in the changed or affected text (A1.10, A2.11, the Layer A1 opening and the lists), so their locators were not reopened.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none

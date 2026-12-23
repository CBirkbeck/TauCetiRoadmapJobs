# Review of KottwitzGerbsAndGlobalIsocrystals (pull request #7916 at 1ffeb98)
**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons of ownership and of the Lean file; no stated result was found false. The Kottwitz set of an archimedean field and the Weil group of `ℝ` already have owners (LanglandsParametersAndPacketsDictionary §1.4 on main, and the pinned Tau Ceti), which the roadmap neither cites nor compares with; the classification of gerbs by factor sets in Layer 1 is already proved in the pinned Tau Ceti; and the real-place headline is statable on the file's own carriers but is represented by two facts about `ℂ` and `ℍ` that close in one step. There are five small corrections and two format notes, none blocking. One fact about the main source is left for the human reviewers.

## R01 (P2) — The Kottwitz set of `ℝ` and `ℂ` and the Weil group `W_ℝ` already have owners, and the roadmap states them again without citing either.

A reader finds two definitions of `B(ℝ, G)` in the repository with nothing saying they agree, and an implementer of §4.2 builds `W_ℝ` a second time. LanglandsParametersAndPacketsDictionary §1.4 (on main, "The Kottwitz set of an archimedean field") defines the algebraic 1-cocycles of `W_F` in `G(ℂ)` for `F = ℝ, ℂ`, the set `B(F, G)`, its Newton map and `J_b`, and states `B(F, T) ≅ X_*(T)_Γ` and the description of `B(ℂ, G)`, from the same places of Kottwitz's paper (§§2.3–2.7, §10.2, (1.3), §13.4) that §§2.1 and 3.3 here cite; its Checks already contain "only even m" for `B(ℝ, G_m)`, which is the third Check of §4.2. The pinned Tau Ceti has `TauCeti.ClassFieldTheory.WeilGroupReal` with `j`, `j_sq` (`j² = −1`), `j_mul_includeComplex_mul_inv_j` and the non-splitting (`TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Basic.lean`). Here §3.3 defines `B(F,G)` for every local `F` (lines 208–210, with the Check on `B(ℂ,G)` at line 220), §4.2 constructs `W_ℝ` (line 253), and "Scope and ownership" lists "the real place" as owned with no mention of either.

The smallest change keeps the general construction and hands the archimedean objects to their owners: in §3.3 add the target that for `F = ℝ, ℂ` the colimit is attained at `K = ℂ` and equals `B(F, G)` of LanglandsParametersAndPacketsDictionary §1.4; in §4.2 state `E(ℂ/ℝ) ≅ WeilGroupReal` as extensions of `Gal(ℂ/ℝ)` by `ℂ^×` instead of defining the group; add both to the two `*Needs:*` lines, to "Scope and ownership" and to the supplier contracts. That roadmap is on main and does not cite this one, so no cycle arises.

## R02 (P2) — The classification of gerbs by factor sets in §§1.2–1.3, and its Lean statement, are already proved in the pinned Tau Ceti.

A new roadmap cites what the library has; as written, an implementer is asked to prove again three results that exist. At the pin: `TauCeti.GroupExtension.exists_factorSet` (every extension with abelian kernel inducing the given action is equivalent to some `α.groupExtension`; `GroupTheory/GroupExtension/FactorSetOfSection.lean`), `TauCeti.GroupExtension.nonempty_equiv_iff_cohomologyClass_factorSet_eq` and `TauCeti.FactorSet.cohomologyClass_eq_iff` (two such extensions are equivalent exactly when their classes agree, exactly when the factor sets differ by a coboundary; `GroupTheory/GroupExtension/Cohomology.lean`), `TauCeti.FactorSet.nonempty_groupExtensionEquiv` and `TauCeti.GroupExtension.isMulCoboundary₂_div` (the two directions in every universe), and `GroupExtension.InducesAction` (the gerb condition; `GroupTheory/GroupExtension/Basic.lean`). These are the targets "every gerb is isomorphic to some `E_α` … its class is the class of `α`" of §1.2 (lines 67–69) and the isomorphism bullet of §1.3 (lines 82–84). On a copy of the file, `nonempty_equiv_gerbOfFactorSet_iff` in its coboundary form follows by rewriting with the first two lemmas and `factorSet_canonicalSection` when `Γ` and `A` are in `Type`, and in every universe from the last two in about fifteen lines; the hypothesis `hS` of `exists_equiv_self_equiv_cocycles` is `InducesAction` after `inl_conjAct_comm`.

Repair: in §§1.2–1.3 cite these declarations for the two statements, list them under "From Tau Ceti", state the gerb condition with `GroupExtension.InducesAction`, and remove `nonempty_equiv_gerbOfFactorSet_iff` from `Suggested.lean`. The automorphism statement, the change of band and the change of field were not found at the pin and stay.

## R03 (P2) — The real-place headline is statable on the file's own carriers, and `Suggested.lean` gives two facts about `ℂ` and `ℍ` in its place.

The first headline of the Summary (a representation of odd weight of the real gerb is quaternionic, so it has even rank) is what the file should test; `not_exists_mul_conj_eq_neg_one` and `exists_eq_mul_right_of_commute` mention no gerb and no representation, and each closes at once: the first from `Complex.mul_conj` and `Complex.normSq_nonneg`, the second by `⟨f 1, fun x => by simpa using hf x 1⟩`. Meanwhile `IsGaloisGerb` and `GerbRep` are used by no theorem of the file. The following elaborates against the file as it stands (with `sorry` the only warning besides a linter note on the instance):

```lean
theorem even_finrank_of_odd_weight [DistribMulAction (ℂ ≃ₐ[ℝ] ℂ) ℤ] {E : Type*} [Group E]
    (S : GroupExtension (BandPoints ℤ ℂ) E (ℂ ≃ₐ[ℝ] ℂ)) (hS : IsGaloisGerb S)
    (hns : IsEmpty S.Splitting) {V : Type*} [AddCommGroup V] [Module ℂ V]
    [FiniteDimensional ℂ V] (ρ : GerbRep ℝ ℂ ℤ S V) (n : ℤ) (hn : Odd n)
    (hV : ρ.weightSpace n = ⊤) : Even (Module.finrank ℂ V) := by
  sorry
```

It is true: a lift `e` of conjugation has `e² = z ∈ ℝ^×`, non-splitting gives `z < 0`, so `e` is semilinear with `e²` acting by `zⁿ < 0`. Repair: state the headline in this form (or with `WeilGroupReal`, see R01), and keep the two one-step facts as the Checks of §4.2 that they already are.

## C01 — §5.4 gives no source for its main statement.

Semisimplicity of `Isoc_F`, the simple objects `S_λ` and the invariants `−λ_w` of `End(S_λ)` are the fourth headline, and the section has one locator, for the local invariants of the crossed-product class ((7.6), p. 32). Kottwitz's paper does not treat the representation categories (§2.2, p. 7, sets the Tannakian point of view aside). I checked the route: the crossed-product class has invariants `λ_w`, `End(S_λ)` is the opposite of its division algebra, `rank S_λ = [F_λ:F]·d`, and the five Checks agree with it. The section would say in a sentence that the statement is derived here by that route, and cite a published statement of the category and its localization functors, for instance Scholze, *p-adic geometry*, Proc. ICM 2018, Construction 9.3 (read at arXiv:1712.03708).

## C02 — Two sentences of the pull request's description do not hold at this head.

"No roadmap defines `Isoc_F` or `B(F,G)` for `F = ℝ` or for a number field": LanglandsParametersAndPacketsDictionary §1.4 defines `B(F, G)` for `F = ℝ` and `ℂ` (R01); the sentence holds for number fields and for `Isoc_F`. "The file states eight declarations": it has twelve (seven definitions and abbreviations, five theorems). The supplier table would also name that roadmap and `WeilGroupReal` once R01 is repaired.

## C03 — `metadata.toml` lacks `core = true`.

The file is the one line `topic = "math.NT"`. The roadmap is number theory, a core area, and a core roadmap without the key is passed over by workers that choose their own work. Add `core = true` after the topic.

## C04 — `exists_hamiltonWeight` computes one example, and `GlobalWeight` is used by nothing else.

The theorem exhibits the weight `½[2] − ½[∞]`, which is the Hamilton Check of §5.4 written in Lean; it asks an implementer only to check that `2` generates a prime of `𝓞 ℚ` and that `½ − ½ = 0`. Either mark it as a sanity check of the definition `GlobalWeight`, or keep the example in the README alone.

## C05 — The module docstring does not say what the unstated headlines lack.

"Localization, the canonical classes of Tate and the endomorphism algebras of simple objects are stated in the README only" names them but gives no reason. The reason is one clause: each needs the canonical gerb `E(K/F)`, whose class `α₃(K/F)` is constructed in §3.1 and has no carrier at the pins.

## N01 — §4.1's Check cites a library pull request by number.

Lines 248–249 ("Tau Ceti pull request #65909 (open) proves …; the case of the completed maximal unramified extension is open") describe a state of work that a reader a year on cannot check. The Check stands without the two lines.

## N02 — §5.1 lists §4.1 and §4.2 as needs, and nothing in it uses them.

Localization is built from §§1.3, 2.2, 3.1–3.3 and Kottwitz's Lemma 7.1; the comparisons with isocrystals and with real structures are not used until §5.4's Checks. Dropping the two items would let §5.1 be scheduled without Layer 4.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `D_X(K) = Hom(X, K^×)` | `X = ℤ/3`, `K = ℚ(i)`; `X` free | `μ₃(ℚ(i)) = 1`; `K`-points of `K[X]^G` are `Hom_K-alg(K[X],K)` | agrees with §2.2 Check 3 | none |
| 1.2 gerbs from factor sets | `X = 0`; `K = F` | `E = Gal(K/F)`; `E = D_X(F)` | true; already at the pin | R02 |
| 1.3 isomorphism, automorphisms | `ℂ/ℝ`, `X = ℤ`; cocycle law for `u = φ(e)e⁻¹` | `Ĥ⁰ = ℝ^×/ℝ_{>0}`, 2 classes; `u(gh) = u(g)·g•u(h)` | true; iff provable from pin lemmas | R02 |
| 1.3 change of field | `K ⊆ L`; `F_u ⊆ K_v` | Kottwitz §2.10: injective, `D(K')E''`, `D(K') ∩ E'' = D(K)` | matches p. 10 | none |
| 2.1 representations, `H¹_alg` | `D_X(K)` trivial (`ℤ/3`, `ℚ(i)`); `X` free | joint eigenspace of character `y` is `V_y` iff `D` separates | true; §§2.3–2.6 pp. 8–9 match | none |
| 2.2 tensor structure | unit object | `End(𝟙) = K^{Gal} = F` | true | none |
| 3.1 Tate's classes | `S = V_F`: `A₃ = K^×`; restriction of `α₁` to `G_v` | both invariants `1/[K_v:F_u]` | Lemmas 6.2–6.5, pp. 27–28, A.4 p. 85 match | none |
| 3.2 inflation | local: `p = [L:K]`; full faithfulness | `E^inf = D(L)·η(E(L/F))`, graded maps commute with `D(L)` | true; (8.5), (8.17), Lemma 8.3 match | none |
| 3.3 `Isoc_F`, `B(F,G)`, tori | `F = ℝ`: `ℤ →(×2) ℤ`; `T = 𝔾_m` | `X*(D_ℝ) = ½ℤ`; `B(F,𝔾_m) = ℤ`, `H¹ = 0` | true; archimedean case owned on main | R01 |
| 4.1 nonarchimedean comparison | `K/F` unramified of degree `n`, `uⁿ = π`, weight `m` | `Φⁿ = π^m`, slope `m/n`; `End` of slope `1/n` has invariant `−1/n` | sign agrees with VectorBundlesAndIsocrystals (`Π^r = π^{−s}`) | N01 |
| 4.2 real place | `n` even, odd; rank one | `j² = (−1)ⁿ`; `c c̄ = −1` impossible; `End(ℍ) = ℍ^{op}` | true; `W_ℝ` at the pin | R01, R03 |
| 5.1 localization | module map `Σ n_w w ↦ n_v` | Kottwitz (7.2), Lemma 7.1 p. 32 | matches | N02 |
| 5.2 product formula | orbit of `λ` under `G`, place `u` | orbit sum `= |G_λ|⁻¹ Σ_{w|u} λ_w`; total `0`; Check `½−½`, `1−1` | true; Cor. 14.3 p. 70 for connected `G` | none |
| 5.3 rank one, tori | `λ_u ∈ ½ℤ` real | integrality iff image in `Br(F)` is 0; (7.13) map matches p. 34 | true | none |
| 5.4 simple objects | Hamilton; `⅓[p] − ⅓[ℓ]`; `[w]−[w']` over 5 in `ℚ(i)` | rank `1·2`; invariants `2/3`, `1/3`; rank `2·1` | consistent with route and Checks | C01 |
| `exists_equiv_self_equiv_cocycles` | `A` commutative, `φ(ae) = aφ(e)` | `φ(e)e⁻¹` depends on `π(e)` only; satisfies `IsMulCocycle₁` | true | none |
| `GlobalWeight`, `exists_hamiltonWeight` | `v = (2)`, `Rat.infinitePlace` real | `½ − ½ = 0`; `n = −1` odd allowed at a real place | true; an example | C04 |

- Downstream use: real place (Summary, headline 1), 4 clauses: gerb `E(ℂ/ℝ)` → §3.1 and Tau Ceti `WeilGroupReal`; weight grading → §2.1 `GerbRep`; real or quaternionic structure → §4.2; `End` → Mathlib `Quaternion`.
- Downstream use: product formula (headline 2), 4 clauses: `Isoc_F` → §3.3; `loc_u` → §5.1; triviality almost everywhere → §5.2 with Kottwitz Cor. 14.3; degree → §5.2 with (10.3).
- Downstream use: `End(S_λ)` (headline 4), 4 clauses: `F_λ` → §3.3 (`Br~`); crossed product → Tau Ceti `TauCeti.CrossedProduct`, `TauCeti.BrauerGroup.crossedProductClass`; local invariants → §5.1 and ClassFieldTheory §10.1; index equals period → ArithmeticGaloisDuality §R02.4.7.
- Source locators checked against the text: 36 citations of Kottwitz 2014 (arXiv v1, printed pages equal file pages), all fourteen sampled sections; none wrong.
- Library declarations opened at the pin: `TauCeti.FactorSet`, `.groupExtension`, `.nonempty_groupExtensionEquiv`, `TauCeti.GroupExtension.exists_factorSet`, `.nonempty_equiv_iff_cohomologyClass_factorSet_eq`, `.isMulCoboundary₂_div`, `GroupExtension.InducesAction`, `TauCeti.CrossedProduct`, `TauCeti.BrauerGroup.crossedProductClass`, `TauCeti.ClassFieldTheory.WeilGroupReal`; Mathlib `IsMulCocycle₁`, `IsMulCoboundary₂`.
- Automatic checks: the dependency check prints `depcheck: 98 roadmaps, 421 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s)`, with no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line; the targeted build passed; the one scanner hit is N01. Elaboration of a scratch copy with five probes: `sorry` the only warnings on the original declarations; `#check` types compared with the README, no binder lost.
- Overlap check: read BunGAndNewtonStrata, PadicHodgeTheoryPartII, LanglandsParametersAndPacketsDictionary; `B(G)` of a nonarchimedean field is BunGAndNewtonStrata's and is cited (§4.1); `B(F,G)` for `F = ℝ, ℂ` is LanglandsParametersAndPacketsDictionary §1.4's and is not cited (R01); nothing shared with PadicHodgeTheoryPartII. Ownership against open pull requests was searched by object (`Isoc_F`, `B(F,G)`, Tate's class, Galois gerbs): no other owner.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §1.24 | yes | yes | `galois_descent_affine`, linear algebraic groups |
| 1.2 | SchemeAndStackFoundations §1.25 | yes | yes | `GaloisGerb` with discrete kernel, characteristic zero |
| 2.1, 2.2 | SchemeAndStackFoundations §1.24 | yes | yes | linear algebraic groups, semilinear actions |
| 3.1 | ClassFieldTheory §§C.3–C.4 | yes | yes | restriction, scaled inflation; Tate–Nakayama for a class in `H²(C)`; the form with general `X` is this section's target |
| 3.1 | ClassFieldTheory Layers 6, 10, 11 | yes | yes | local and global class formations, sum of invariants |
| 3.1, 3.3 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | yes | yes | Tate–Nakayama for tori, `E^×` and `C_E` |
| 3.2, 4.1 | ClassFieldTheory §C.3 | yes | yes | `inf(u) = [V:V']·u`, invariant `1/n` |
| 3.3, 5.4 | ClassFieldTheory §10.1 | yes | yes | Brauer sequence, real places included |
| 4.1 | VectorBundlesAndIsocrystals Layer 1 (five titled sections) | yes | yes | `End_Φ(D(s,r))` has `Π^r = π^{−s}`; arithmetic Frobenius |
| 4.1 | BunGAndNewtonStrata §§0.6, 1.9, 1.12 | yes | yes | `B(G)`, decent representatives and their existence |
| 4.1 | ReductiveGroupsPartII §RG2.1.1 | yes | yes | `H¹(L,H) = 1` over `Ĕ` |
| 5.4 | ArithmeticGaloisDuality §R02.4.7 | yes | yes | cyclic extension with full local degrees, real places made complex |
| 5.4 | VectorBundlesAndIsocrystals, Arithmetic Brauer invariant and slope normalization | yes | yes | `inv_E[D_λ] = λ`, opposite negates |

Source independence: 9 passages compared with 1 source (Kottwitz 2014), none shared beyond formulas; largest share Kottwitz 2014, 36 of 36 locators; contents compared with Kottwitz 2014: independent (Layers 1–2 add the representation categories the paper sets aside; inflation precedes localization here, §8 follows §7 there; Layers 4–5 draw on §§7, 10, 13, 14).

Research link: The targets are Kottwitz's `B(F,G)` (arXiv 2014) and the category of representations of his gerbs, which Scholze (Proc. ICM 2018, Construction 9.3) states for local and global fields and Kaletha–Taïbi (Doc. Math. 28, 2023) compare with global rigid inner forms; from the README's sources and the two texts read.

Scope: mainstream mathematics — number theory; headline source Kottwitz, arXiv:1401.5728 (unpublished, checked on arXiv), counted with refereed literature stating its notions: Langlands–Rapoport, J. reine angew. Math. 378 (1987); Tate, Nagoya Math. J. 27 (1966); Kaletha–Taïbi, Doc. Math. 28 (2023), publisher's page; no author matches hanjiadong0.

## Filed text

Filed text: none found.

## Not verifiable

- Langlands–Rapoport 1987 and Tate 1966 were not read (the README cites them through Kottwitz's text only); their venues are taken from Kottwitz's bibliography.
- The statement of N01's two lines about a Tau Ceti pull request was not checked.

## Source issues

- none

## For the human reviewers

- Licence: the source of all 36 locators, Kottwitz's *B(G) for all local and global fields*, is an arXiv preprint with one version (22 January 2014) and no journal reference on its arXiv listing.

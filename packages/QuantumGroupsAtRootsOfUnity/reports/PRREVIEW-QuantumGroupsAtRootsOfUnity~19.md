# Review of QuantumGroupsAtRootsOfUnity (pull request #6828 at f617d64)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 54 lines changed since `8a1a990`. Three of the four earlier findings are repaired: 10.8 is now stated for every field and every `q ∈ kˣ`, its derived tensor product is a cited target (BoundedTensorHomotopyCategories §1.4), and 10.9 states the block description, which was recomputed and is correct. One finding remains: the sentence in Scope and ownership that replaces the removed comodule comparison calls `O(SL_q(2))` finite-dimensional and gives NonsymmetricTannakaReconstruction §2.6 a comparison that section does not state. There are three small corrections and two format notes, none blocking; the venue note for the human reviewers stands.

## R01 (P2) — The new ownership sentence calls `O(SL_q(2))` finite-dimensional and assigns to NonsymmetricTannakaReconstruction §2.6 a comparison of its comodules with `Rep_q(SL₂)` that §2.6 does not state

A reader of Scope and ownership (line 1721) is told that the equivalence between `Rep_q(SL₂)` and the comodules of `O(SL_q(2))` has an owner, and so nobody will state it; and the object is misdescribed. The sentence reads "the finite-dimensional coordinate Hopf algebra `O(SL_q(2))`, its reconstruction from tiltings and the comparison of its comodules with `Rep_q(SL₂)`: NonsymmetricTannakaReconstruction §2.6". First, `O(SL_q(2))` is infinite-dimensional for every `q` (the monomials `aⁱbʲcᵏ` and `bʲcᵏdˡ`, `l ≥ 1`, are a basis; at `q = 1` it is `O(SL₂)`); it is its comodules that are taken finite-dimensional. Second, NonsymmetricTannakaReconstruction §2.6 on main proves one thing about it: the Hopf algebra reconstructed from the forgetful functor on `Tilt_q(sl₂)` is `O(SL_q(2))`, for every field and every `q ∈ kˣ`; its §7.3 compares comodules of `B(E)` with those of `O(SL_q(2))`. Neither section, nor any other of that roadmap, states an equivalence of `FGComoduleCat k O(SL_q(2))` with `Rep_q(SL₂)` (the reconstruction is from tilting modules only, and away from the semisimple case these are not all of `Rep_q`).

Smallest change: "the coordinate Hopf algebra `O(SL_q(2))` and its reconstruction from `Tilt_q(sl₂)`: NonsymmetricTannakaReconstruction §2.6, consuming §10.2. The equivalence of its finite-dimensional comodules with `Rep_q(SL₂)` is outside this roadmap and is stated by no roadmap; §10.8 works directly in `Rep_q(SL₂)` and does not use it."

## C01 — 10.8 says the equivalence for general root data "is a target" but states it nowhere

"The same finite-ideal route is a target for general finite root data; this section's stated equivalence is the rank-one instance" (line 1627) promises a target that no section carries, so a reader cannot tell whether `Kᵇ(Tilt_q(G)) ≌ Dᵇ(Rep_q(G))` is planned. Either state it (its inputs are 1.5 and 8.1–8.2, which are already for every root datum; a section at the end of Layer 8 with 10.8 as its `SL₂` instance), or write "the same route proves it for every root datum; that statement is not a target of this roadmap".

## C02 — The comparison of 10.8 at `q = 1` with SheafTheoreticSmithTheory §3.5 holds only for `k = F̄_p`

10.8 is for every field, and says "At `q = 1`, compare through §1.8 with SheafTheoreticSmithTheory §3.5" without restriction. That section is stated for rational representations over that roadmap's coefficient field `k = F̄_p` (its §3.3 defines `Tilt_k(Ĥ)` there), as 8.2 of this README says in the parallel place ("for `k = F̄_p` it is the category of rational tilting modules of SheafTheoreticSmithTheory §3.3"). Add "for `k = F̄_p`". The supplier contracts have no entry for SheafTheoreticSmithTheory although it now stands on a *Needs:* line; one line there would complete the list.

## C03 — The description speaks of "arbitrary-field quantum scalar descent", which the head does not contain

The description says "Arbitrary-field quantum scalar descent is an explicit target". At this head 10.8 obtains the arbitrary-field statement directly, "by the split highest-weight and finite-ideal construction of §§1.5 and 8.1–8.2", and no descent of scalars is a target of 10.8 or 10.9. The text that would be right: "The arbitrary-field equivalence of §10.8 is a target proved by the split highest-weight route, not attributed to the algebraically closed-field theorem of the source."

## N01 — Untouched text: 0.3, the `B₂` Check (line 274), "with `ω₁` long" should read "with `α₁` long"

Carried from the earlier reviews; a fundamental weight is not long or short. For a separate pull request.

## N02 — The reference entry for Ostrik lists §2.5, which no section cites any more

The equivalence is §2.4, Proposition 2.7, as 10.8 now says; "and §2.5" in the entry can go, unless the Key Lemma is meant to be used, in which case the section using it should say so.

## Previous findings

- R01 — repaired: "For every field `k` and every `q ∈ kˣ`, construct the triangulated strong monoidal equivalence `Kᵇ(Tilt_q(SL₂)) ≌ Dᵇ(Rep_q(SL₂))`"; 10.9 keeps characteristic zero and `q ≠ ±1`. The added sentence on general root data is C01, the `q = 1` comparison C02.
- R02 — partly repaired: the comparison sentence is gone from 10.8 and no reverse dependency remains; the replacing ownership sentence is wrong in two places (R01 of this report).
- R03 — repaired: "Equip the bounded derived side with the monoidal structure of BoundedTensorHomotopyCategories §1.4, using biexact tensor in `Rep_q(SL₂)`"; §1.4 exists in this pull request and states the descent along `Qh`.
- R04 — repaired: "define `n_(2j) = n₀ + 2jℓ` and `n_(2j+1) = 2(j+1)ℓ−2−n₀`, and write `Bᵢ = T(nᵢ)`", with Weyl factors, Hom dimensions, the relations, and transport to `Karoubi (Mat_ TL(k, −(q+q⁻¹)))`.
- C01 — repaired: Ostrik "§2.4, Proposition 2.7"; Comes–Ostrik "§2.3 (Definition 2.8, Proposition 2.9, Lemma 2.11) and §4.3.3". The description no longer gives a locator. The reference list keeps "§2.5" (N02).
- C02 — repaired: "no algebraic-closure hypothesis is needed".
- C03 — repaired: Layer 10's Dependencies, the Mathlib, Tau Ceti, TemperleyLieb and BoundedTensorHomotopyCategories contracts and the References now name what 10.8–10.9 use.
- C04 — repaired: "*Needs:* §§1.5, 8.1–8.3, 9.1, 10.1–10.2, 10.8"; the retract statement is drawn from "§§9.1 and 10.1".
- N01 — repaired: 10.8–10.9 stand before Layer 10's Examples and Dependencies, with the mathematics in code spans.
- N02 — not repaired (untouched text): "with `ω₁` long"; N01 of this report.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 10.8: `Kᵇ(Tilt_q(SL₂)) ≌ Dᵇ(Rep_q(SL₂))`, every field, every `q` | `ℓ = ∞`; `q = 1`, char `p`; root of unity, char 0 | semisimple: `Tilt = Rep`, splitting; `q = 1`: Smith-theory §3.5 route, `Δ(3)→T(3)→Δ(1)` dims 4, 6, 2; inputs 1.5, 8.1–8.2 field-free | true at stated generality |
| 10.8: strong monoidal | carriers at the pin | Mathlib `DerivedCategory.Bounded` (abbrev in `DerivedCategory/TStructure.lean`); `TauCeti.DerivedCategory.Bounded.Qh : HomotopyCategory.Bounded C ⥤ DerivedCategory.Bounded C`; tensor from §1.4 | statable as a target |
| 10.9: chain `nᵢ` | `ℓ = 2, n₀ = 0`; `ℓ = 3, n₀ = 0, 1` | `0, 2, 4, 6`; `0, 4, 6, 10`; `1, 3, 7, 9`; all `nᵢ ≥ ℓ` for `i ≥ 1`, never `≡ −1 (mod ℓ)` | agrees with linkage |
| 10.9: Weyl factors, dimensions | `T(2)` at `ℓ = 2`; `T(4)`, `T(3)` at `ℓ = 3` | `3 + 1 = 4 = 2ℓ`; `5 + 1 = 6`; `4 + 2 = 6 = 2ℓ` | true; Check true |
| 10.9: Hom dimensions | `ℓ = 3, n₀ = 0`: `B₀, B₁, B₂` | shared Weyl factors: `End B₀ = 1`, `End B₁ = End B₂ = 2`, `Hom(B₁,B₂) = 1` (`Δ(4)`), `Hom(B₀,B₂) = 0` | true |
| 10.9: relations | Loewy series `B₁ = [n₀ / n₁ / n₀]`, `B₂ = [n₁ / n₀ ⊕ n₂ / n₁]` | `β₀α₀`: socle then head, `0`; `α₁α₀`, `β₀β₁` in a zero Hom space; `β₁α₁` and `α₀β₀` both head-to-socle, nonzero, square `0` | true; endpoint loop `0`, loop at `B₁ ≠ 0` |
| 10.9: singleton blocks; `Bᵢ`, `i > 0`, negligible projective | `n = mℓ − 1`; `n₁ = 2ℓ − 2 − n₀ ≥ ℓ` | `[mℓ] = 0`, `T = Δ = ∇`; `Bᵢ` summand of `St ⊗ Δ(1)^⊗(nᵢ−ℓ+1)` by 10.1; `B₀ = L(n₀)`, `dim_q = [n₀+1] ≠ 0` | true |
| 10.9: t-structure test | both parts | `Hom(K, I[n]) = Hom(H^(−n)K, I)` for `I` injective; `Bᵢ` hull of `L(nᵢ₋₁)`, `i > 0`, covers every simple of the block | true |
| 10.9: `δ = q + q⁻¹` via `−q` | 10.2: `δ = −[2]_q` | `−((−q) + (−q)⁻¹) = q + q⁻¹`; `ord((−q)²) = ord(q²)` | agrees |
| Scope bullet on `O(SL_q(2))` | `q = 1` | `O(SL₂)` infinite-dimensional; NonsymmetricTannakaReconstruction §2.6 states the reconstruction from `Tilt_q` only | false as written: R01 |

The rows for untouched statements stand as in the previous review, of `8a1a990`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.8 | BoundedTensorHomotopyCategories §0.1 | yes (this pull request) | yes | strict bounded carrier, functoriality |
| 10.8 | BoundedTensorHomotopyCategories §0.2 | yes | yes | shifts, cones, triangulated structure |
| 10.8 | BoundedTensorHomotopyCategories §1.1 | yes | yes | tensor product on `Kᵇ` |
| 10.8 | BoundedTensorHomotopyCategories §1.4 | yes | yes | biexact tensor descends along `Qh`; `Qh` strong monoidal |
| 10.8 | SheafTheoreticSmithTheory §3.5 | yes (main) | yes, for `k = F̄_p` | C02 |
| 10.9 | TemperleyLieb §6.4 | yes (main) | yes | `tr̂ f_n = [n+1]` |
| 10.9 | TemperleyLieb §6.5 | yes | yes | negligible ideal |
| 10.9 | TemperleyLieb §6.8 | yes | yes | `f_(ℓ−1)` generates it, characteristic zero |
| 10.9 | TemperleyLieb §7.1 | yes | yes | the envelope |
| 10.9 | TemperleyLieb §7.5 | yes | yes | semisimple quotient, stated there for `K` algebraically closed; 10.9's statements do not rest on it |
| 10.9 | BoundedTensorHomotopyCategories §1.1 | yes | yes | tensoring complexes with `St` |
| 10.9 | BoundedTensorHomotopyCategories §1.2 | yes | yes | splitting and Hom detection, semisimple case |
| 10.9 | BoundedTensorHomotopyCategories §1.3 | yes | yes | `Hⁱ(K ⊗ Y) ≅ Hⁱ(K) ⊗ Y` |
| 10.9 | BoundedTensorHomotopyCategories §1.4 | yes | yes | derived tensor for the transported t-structure |

- Source locators: the two corrected locators agree with what the previous review read in Ostrik (§2.4, Proposition 2.7) and Comes–Ostrik (§2.3, §4.3.3); no new locator is added. The seeded sample falls in no changed passage.
- Library declarations opened at the pin: Mathlib `DerivedCategory.Bounded` (`Mathlib/Algebra/Homology/DerivedCategory/TStructure.lean`), `CategoryTheory.Projective`, `CategoryTheory.Triangulated.TStructure`; Tau Ceti `TauCeti.DerivedCategory.Bounded.Qh` (`TauCeti/Algebra/Homology/DerivedCategory/Bounded/Localization.lean`), `TauCeti.HomotopyCategory.Bounded` (`TauCeti/Algebra/Homology/HomotopyCategory/Bounded/Basic.lean`).
- Cross-roadmap citations resolved: 14 (table), plus NonsymmetricTannakaReconstruction §§2.6 and 7.3 on main and the citations of §§10.2, 10.8–10.9 from DeligneAbelianEnvelopesAndTensorIdeals §§0.2, 3.2–3.3 in this pull request.
- Record: no layer or item of the README at the merge base is removed, renumbered or retitled; against main the folder adds 36 lines and changes 2.
- Elaboration: `Suggested.lean` is unchanged; it elaborates with 19 `sorry` warnings and nothing else; no `set_option`.
- Dependency check output: `depcheck: 44 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. No file outside the three roadmap folders of the pull request is changed.
- The title and description against the head: one sentence out of date (C03); the rest agrees.

Overlap check: read TemperleyLieb (main), SpidersAndWebs (main), KacMoodyPartII (main), and by object SheafTheoreticSmithTheory and NonsymmetricTannakaReconstruction (main); `Kᵇ(Tilt) ≌ Dᵇ(Rep)` for the algebraic group over `F̄_p` is owned by SheafTheoreticSmithTheory §3.5 and now cited by 10.8; `O(SL_q(2))` and its reconstruction by NonsymmetricTannakaReconstruction §2.6 (R01 on the wording); the block quiver by 10.9 here, cited by DeligneAbelianEnvelopesAndTensorIdeals §0.2.

Source independence: changed passages only: 2 passages (10.8, 10.9) compared with 2 sources (Ostrik §2.4; Comes–Ostrik §§2.3, 4.3.3) as read in the previous review, no shared run of wording; largest share of the README's locators Sawin 2006, as in the earlier reviews; contents not compared again (no layer added, removed or reordered).

Research link: 10.8–10.9 are the facts about quantum `SL₂` at a root of unity that Comes–Ostrik (2014) use to build the abelian envelope of Deligne's `Rep(S_d)`, resting on Ostrik (2008) and Andersen–Polo–Wen (1991); the roadmap's headline targets are Andersen (1992), Andersen–Paradowski (1995) and Sawin (2006). Rests on the README's references and the two texts read.

Scope: mainstream mathematics — Andersen–Polo–Wen, Invent. Math. 104 (1991); Andersen, Comm. Math. Phys. 149 (1992); Sawin (2006); for the change, Ostrik and Comes–Ostrik, read on arXiv. Venues are as the README's reference list gives them; the journals of the two arXiv texts were not verified.

## Not verifiable

- Beilinson–Bezrukavnikov–Mirković 1.5 and Andersen–Polo–Wen Theorem 9.8 and Lemma 9.10: not opened; known only through Ostrik's and Comes–Ostrik's citations of them. No remark depends on them.
- Ostrik and Comes–Ostrik were not opened again in this round: the corrected locators were compared with the previous review's reading of them.

## Source issues

- none

## For the human reviewers

- 10.8–10.9 cite Ostrik (arXiv:math/0509530) and Comes–Ostrik (arXiv:1304.3491v1) by arXiv id only (`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`, lines 1629 and 1639, and the References); their published venues were not verified in this review.

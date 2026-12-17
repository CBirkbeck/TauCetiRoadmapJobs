# Review of QuantumGroupsAtRootsOfUnity (pull request #6828 at 8a1a990)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 16 changed lines since `bca30b5`. The change adds 10.8 and 10.9 to Layer 10; both were read against Ostrik (arXiv:math/0509530) and Comes–Ostrik (arXiv:1304.3491) at their locators, against the cited sections of BoundedTensorHomotopyCategories and TemperleyLieb, and against the pinned libraries. Changes are needed, with four findings: 10.8 is stated under hypotheses narrower than its source and its own route; it plans a comparison with a comodule category whose Hopf algebra is defined only in a roadmap that consumes this one; its monoidal claim has no tensor product on the derived side to refer to; and 10.9 promises the block description without stating it. There are four small corrections and two format notes, none blocking, and nothing for a human to decide beyond the venue note below.

## R01 (P2) — 10.8 restricts the equivalence `Kᵇ(Tilt_q(SL₂)) ≌ Dᵇ(Rep_q(SL₂))` to characteristic zero, `k` algebraically closed and `q ≠ ±1` a root of unity, although its source and its own route give it for every `q`

The roadmap states Layers 1 and 8 and the comparison 10.2 "for every field `k` and every `q ∈ kˣ`", and an implementer who follows 10.8 as written builds the equivalence only in the case one consumer uses. The source does not have the restriction: Ostrik fixes "an algebraically closed field of arbitrary characteristic" and an arbitrary `q ∈ kˣ` in §2.1 and proves the equivalence in §2.4, Proposition 2.7, for that `C_q` (Ostrik2008 lines 38–39 and 216–231), from the general statement for highest-weight categories. The route 10.8 names (finite saturated weight ideals, vanishing of higher `Ext` between tilting modules, finite tilting resolutions) uses only 1.5 and 8.1–8.2, which hold for any field and any `q`; nothing in it uses the characteristic, the order of `q` or algebraic closure. For the algebraic group, SheafTheoreticSmithTheory §3.5 on main already states the same equivalence by the same route.

Smallest change: state 10.8 for every field `k` and every `q ∈ kˣ` (the generality of 10.2), and keep "characteristic zero, `q ≠ ±1` a root of unity" as the hypotheses of 10.9, where they are needed (at `q = 1` in characteristic `p` the module `T(p−1)` is not projective). If a step of the route does need one of the three hypotheses, name the step instead. The same route proves the statement for every root datum; a sentence saying so, or the statement in Layer 8 with `SL₂` as its instance, would be welcome but is not required. At `q = 1` cite SheafTheoreticSmithTheory §3.5 through 1.8, as 8.2 does for its §§3.3–3.4.

## R02 (P2) — 10.8 plans a comparison with "Ostrik's finite coordinate-Hopf-comodule category", whose Hopf algebra this roadmap does not define and whose only owner consumes this roadmap

The sentence "Compare the divided-power representations with Ostrik's finite coordinate-Hopf-comodule category, respecting the q/inverse convention; build this comparison" (line 1644) names a target by a source's object: neither the Hopf algebra `O(SL_q(2))`, nor the functor, nor the convention to be respected is stated, and the *Needs:* line cites nothing for it. The one roadmap that defines `O(SL_q(2))` is NonsymmetricTannakaReconstruction (§2.6, with §7.3), which takes QuantumGroupsAtRootsOfUnity §10.2 as a supplier (its *Needs:* line of §2.6), so citing it from 10.8 would close a cycle. The comparison is also not needed for the theorem: the route of 10.8 works in `Rep_q(SL₂)` directly, and 10.9 and the consumer's sections use `Rep_q(SL₂)` and `Tilt_q(SL₂)` only.

Smallest change: remove the sentence from 10.8 and say in Scope and ownership that the equivalence of `Rep_q(SL₂)` with the finite-dimensional comodules of `O(SL_q(2))` is outside this roadmap, the Hopf algebra and its reconstruction from `Tilt_q(sl₂)` being NonsymmetricTannakaReconstruction §2.6. If the comparison is wanted as a theorem, its place is that roadmap, as a new section there citing 10.2.

## R03 (P2) — "Strong monoidal" in 10.8 needs a tensor product on `Dᵇ(Rep_q(SL₂))`, and nothing cited provides the bounded derived category or its tensor product

An implementer cannot write the statement: the *Needs:* line gives "Mathlib `DerivedCategory` and native t-structures", but Mathlib's `DerivedCategory` is unbounded and carries no monoidal structure at the pin (no `MonoidalCategory` instance on it in Mathlib or Tau Ceti), and BoundedTensorHomotopyCategories §1.1 constructs the tensor product on `Kᵇ(C)` only. The pinned Tau Ceti has the bounded derived category, `TauCeti.DerivedCategory.Bounded` with its localization functor `Qh` from `TauCeti.HomotopyCategory.Bounded` (`TauCeti/Algebra/Homology/DerivedCategory/Bounded/`), and the tensor with a K-flat complex on the unbounded derived category (`CochainComplex.kFlatTensor`), neither of which is cited; a monoidal structure on the bounded derived category of an abelian monoidal category with biexact tensor product is in neither library nor in any cited section.

Smallest change: cite `TauCeti.DerivedCategory.Bounded` for `Dᵇ`, and make the tensor product on it a stated target: for an abelian monoidal category whose tensor product is exact in each variable, the termwise tensor product of bounded complexes preserves quasi-isomorphisms and descends along `Qh` to a monoidal structure for which `Qh` is strong monoidal. Its natural place is a section at the end of Layer 1 of BoundedTensorHomotopyCategories, cited here; or state it in 10.8 for `Rep_q(G)`. "Compatibility with tensor" then has a meaning.

## R04 (P2) — 10.9 asks for "neighboring arrows, loop relations and comparison with native Temperley–Lieb blocks" but states none of them, and no cited section defines a Temperley–Lieb block

The block description is what the consumer's t-structure argument rests on, and as written a reader cannot tell which tilting modules `Lᵢ` are, what is to be proved about the maps between them, or what the comparison compares with. TemperleyLieb §§6.4, 6.5, 6.8, 7.1 and 7.5 are about traces, the negligible ideal, its generation by `f_(ℓ−1)`, the envelope and the semisimple quotient; the word "block" occurs in none of them in this sense, so "native Temperley–Lieb blocks" has no referent. The symbol `Lᵢ` also collides with `L(λ)`, the simple modules of 1.4: here it denotes a tilting module.

The statement that is true, computed from 8.1, 8.3 and `dim Hom(T, T′) = Σ_μ (T : Δ(μ))(T′ : Δ(μ))` (1.5): for `0 ≤ n₀ ≤ ℓ − 2` put `n_(2j) = n₀ + 2jℓ` and `n_(2j+1) = 2(j+1)ℓ − 2 − n₀`, and `Lᵢ = T(nᵢ)`. Then `T(n₀) = Δ(n₀)`, and `T(nᵢ)` has Weyl factors `Δ(nᵢ)` and `Δ(nᵢ₋₁)` for `i > 0`; so `End(L₀) = k`, `End(Lᵢ)` has dimension `2` for `i > 0`, `Hom(Lᵢ, Lⱼ)` has dimension `1` for `|i − j| = 1` and `0` for `|i − j| ≥ 2`. The singleton blocks are the `T(mℓ − 1) = Δ(mℓ − 1)`, `m ≥ 1`. For `ℓ = 3`, `n₀ = 0` the chain is `0, 4, 6, 10, …` and `dim T(4) = 5 + 1 = 6 = 2ℓ`.

Smallest change: write that into 10.9, with the relations among generators `αᵢ : Lᵢ → Lᵢ₊₁`, `βᵢ : Lᵢ₊₁ → Lᵢ` that are meant (the composite `L₀ → L₁ → L₀` is zero, the composites `Lᵢ₋₁ → Lᵢ → Lᵢ₊₁` and back are zero, the two loops at `Lᵢ` agree and square to zero), and replace "native Temperley–Lieb blocks" by what is meant: the same description of the indecomposable objects of `Karoubi (Mat_ TL(k, δ))`, transported along 10.2. DeligneAbelianEnvelopesAndTensorIdeals §0.2 of this pull request writes these relations for an abstract category and also says "Compare with non-semisimple Temperley–Lieb tilting blocks", citing 10.2 only; with the statement here, that section can cite 10.9 and there is one owner.

## C01 — Both source locators of the new sections point one subsection off

10.8 cites Ostrik "§2.5", which is the Key Lemma on simple objects; the equivalence is §2.4, Proposition 2.7, whose proof cites Beilinson–Bezrukavnikov–Mirković 1.5 (Ostrik2008 lines 216–231). 10.9 cites Comes–Ostrik "§2.4", but Section 2 there has subsections 2.1–2.3 only: the Temperley–Lieb category, its blocks and the vanishing of dimensions are §2.3 (Definition 2.8, Proposition 2.9, Lemma 2.11); §4.3.3 is right, and it is there that Andersen–Polo–Wen, Theorem 9.8 and Lemma 9.10, are cited for the projectivity of `St` and `St ⊗ Y`. The pull request's description repeats "Ostrik arXiv:math/0509530 (§2.5)".

## C02 — In 10.9, "algebraically closed" is not used

Comes–Ostrik work over any field `F` of characteristic zero with `q + q⁻¹ ∈ F` (§2.3 and §4.3.3), and 8.1 gives `End T(λ)` local with residue field `k` over every field, so the block description and the projectivity statements do not need it. With `q ∈ kˣ` as in the Conventions, "`k` of characteristic zero, `q ≠ ±1` a root of unity" suffices; if the hypothesis is kept for the consumer's sake, say that it is not needed.

## C03 — The README's own lists do not know the new sections

A reader of Layer 10's Dependencies, of the supplier contracts or of the references does not learn that 10.8–10.9 exist. Layer 10's `### Dependencies` (which now stands before them) names neither BoundedTensorHomotopyCategories nor TemperleyLieb Layer 6; `## Exact supplier contracts` has no entry for BoundedTensorHomotopyCategories, its TemperleyLieb entry lacks §§6.4, 6.5 and 6.8, and its Mathlib entry lacks `DerivedCategory` and `CategoryTheory.Projective`; `## References` lacks Ostrik (arXiv:math/0509530), Comes–Ostrik (arXiv:1304.3491) and Beilinson–Bezrukavnikov–Mirković. Add one line to each.

## C04 — The *Needs:* line of 10.9 omits 10.1 and 9.1, which it uses

"Negligible" is 9.1's notion, and "each negligible tilting is a retract of `St ⊗ Y`" is the statement 10.1 already makes (every `T(n)` with `n ≥ ℓ − 1` is a summand of `T(ℓ−1) ⊗ Δ(1)^⊗(n−ℓ+1)`, hence negligible), together with its converse. Cite 10.1 for it and list 9.1 and 10.1; the block decomposition used is 7.2–7.3 through 8.3, which is listed.

## N01 — Form of the two new sections

They stand after Layer 10's `### Examples` and `### Dependencies` rather than before them; their mathematics is outside code spans (`Kᵇ(Tilt_q(SL₂))≌Dᵇ(Rep_q(SL₂))`, `ℓ=order(q²)`), unlike the rest of the README; and several sentences instruct rather than state ("Do not assume …", "build this comparison rather than identifying categories by name").

## N02 — Untouched text: README 0.3, the `B₂` Check (line 274), "with `ω₁` long" should read "with `α₁` long"

A fundamental weight is not long or short; with `α₁` long the alcove at `ℓ = 7` is `2a + b ≤ 3`, as stated. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 10.8: `Kᵇ(Tilt_q(SL₂)) ≌ Dᵇ(Rep_q(SL₂))` | hypotheses of the source; inputs of the route | Ostrik §2.1: any characteristic, any `q ∈ kˣ`; §2.4 Prop. 2.7 unrestricted; route uses 1.5, 8.1–8.2 (any field, any `q`) | true; narrower than source: R01 |
| 10.8: "strong monoidal" | pinned Mathlib and Tau Ceti | no `MonoidalCategory` instance on `DerivedCategory` or `TauCeti.DerivedCategory.Bounded`; `kFlatTensor` is an endofunctor only | no carrier: R03 |
| 10.9: `St = T(ℓ−1)` projective; `St ⊗ Y` projective | `ℓ = 2, 3`; `q = 1`, char `p` | `T(ℓ−1) = Δ = ∇ = L`, dimension `ℓ`, `[ℓ] = 0`; `Hom(P ⊗ Y, −) = Hom(P, − ⊗ Y*)` exact; at `q = 1`, char `p`, fails | true in characteristic zero |
| 10.9: blocks, `Lᵢ` | `ℓ = 3`: `n₀ = 0, 1`; singleton `n = 2, 5` | chains `0, 4, 6, 10` and `1, 3, 7, 9`; `dim T(4) = 6`, `dim T(3) = 4 + 2 = 6`; Hom dimensions `1, 2, 1, 0` | true; not stated: R04 |
| 10.9: singleton blocks negligible and projective | `n = mℓ − 1` | `dim_q = [mℓ] = 0`; `T = Δ = ∇`, so `Ext^i` to every `∇` vanishes | true |
| 10.9: negligible tilting is a retract of `St ⊗ Y` | `n ≥ ℓ − 1` | 10.1: `T(n)` summand of `T(ℓ−1) ⊗ Δ(1)^⊗(n−ℓ+1)`; negligible indecomposables are exactly these | true (C04) |
| 10.9: `St ⊗ K` splits into projective cohomology | truncation triangle | `Hom(P, Y[j]) = Hom(P, Hʲ(Y))` for `P` projective, so connecting maps vanish; `Hⁱ(St ⊗ K) = St ⊗ Hⁱ(K)` projective, hence tilting | true |
| 10.9: `D^(≤0)` is `Hom(K, Lᵢ[n]) = 0`, `i > 0`, `n < 0` | both directions; singleton block | `Hom(K, I[n]) = Hom(H^(−n)K, I)` for `I` injective; `Lᵢ` is the injective hull of `L(nᵢ₋₁)`, so all simples of the block are tested | true, both parts |
| 10.9: `δ = q + q⁻¹` by `q ↦ −q` | 10.2: `δ = −[2]_q` | `−((−q) + (−q)⁻¹) = q + q⁻¹`; `ord((−q)²) = ord(q²)` | agrees |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.8 | BoundedTensorHomotopyCategories §0.1 | yes (this pull request) | yes | `Kᵇ(C)` for additive `C`, functoriality |
| 10.8 | BoundedTensorHomotopyCategories §0.2 | yes | yes | shifts, cones, triangulated structure |
| 10.8 | BoundedTensorHomotopyCategories §1.1 | yes | partly | tensor product on `Kᵇ(C)` only; none on `Dᵇ` (R03) |
| 10.9 | TemperleyLieb §6.4 | yes (main) | yes | `tr̂ f_n = [n+1]` |
| 10.9 | TemperleyLieb §6.5 | yes | yes | negligible ideal |
| 10.9 | TemperleyLieb §6.8 | yes | yes | `f_(ℓ−1)` generates it, characteristic zero |
| 10.9 | TemperleyLieb §7.1 | yes | yes | the envelope; no blocks (R04) |
| 10.9 | TemperleyLieb §7.5 | yes | yes | semisimple quotient; no blocks (R04) |
| 10.9 | BoundedTensorHomotopyCategories §1.1 | yes | yes | tensoring complexes with `St` |
| 10.9 | BoundedTensorHomotopyCategories §1.2 | yes | yes, for singleton blocks | semisimple case only; the splitting of `St ⊗ K` is 10.9's own target |
| 10.9 | BoundedTensorHomotopyCategories §1.3 | yes | yes | `Hⁱ(K ⊗ Y) ≅ Hⁱ(K) ⊗ Y` |

- Source locators checked against the text: 4 (Ostrik §2.1, §2.4 Prop. 2.7, §2.5; Comes–Ostrik §2.3 with Prop. 2.9 and Lemma 2.11, §4.3.3); two are off by one subsection (C01). The seeded sample falls in no changed passage.
- Library declarations opened at the pin: `TauCeti.DerivedCategory.Bounded` and `Qh` (`TauCeti/Algebra/Homology/DerivedCategory/Bounded/`), `TauCeti.HomotopyCategory.Bounded`, `CochainComplex.kFlatTensor` (`TauCeti/Algebra/Homology/Monoidal/KFlat/DerivedTensor.lean`), Mathlib `DerivedCategory` and its `TStructure` module.
- Cross-roadmap citations resolved: 11 (table above), plus SheafTheoreticSmithTheory §3.5 and NonsymmetricTannakaReconstruction §§2.6, 7.3 on main.
- Record: no layer or item of the README at the merge base is removed, renumbered or retitled; the diff is 16 added lines.
- Elaboration: `Suggested.lean` is unchanged and elaborates with 19 `sorry` warnings and nothing else; no `set_option`, no sorried data. 10.8–10.9 are statements about `Rep_q` and `Tilt_q`, which the module docstring names as not statable at the pins.
- Dependency check output: `depcheck: 42 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. BoundedTensorHomotopyCategories names this roadmap as a consumer only.
- Automatic checks: all passed at this head.
- The description against the head: "new §§10.8–10.9 … Existing section numbers are retained" agrees with the diff; its Ostrik locator is the one of C01.

Previous review (of another pull request's revision of this folder, since merged): it had no finding; its format note on 0.3 is not repaired and is N02 here; its question on ampleness in 7.1 concerns untouched text and is not raised again.

Overlap check: read TemperleyLieb (main), SpidersAndWebs (main), KacMoodyPartII (main), and by object SheafTheoreticSmithTheory and NonsymmetricTannakaReconstruction (main); the equivalence `Kᵇ(Tilt) ≌ Dᵇ(Rep)` for the algebraic group is owned by SheafTheoreticSmithTheory §3.5 (the case `q = 1`, excluded by 10.8 as written; R01), `O(SL_q(2))` by NonsymmetricTannakaReconstruction §2.6 (R02), the block quiver is written in DeligneAbelianEnvelopesAndTensorIdeals §0.2 of this pull request (R04).

Source independence: changed passages only: 2 passages (10.8, 10.9) compared with 2 sources (Ostrik §2.4; Comes–Ostrik §§2.3, 4.3.3), no shared run of wording; largest share of the README's locators Sawin 2006, as in the earlier reviews; contents not compared again (no layer added, removed or reordered).

Research link: 10.8–10.9 are the facts about quantum `SL₂` at a root of unity that Comes–Ostrik (2014) use to build the abelian envelope of Deligne's `Rep(S_d)`, resting on Ostrik (2008) and Andersen–Polo–Wen (1991); the roadmap's headline targets are Andersen (1992), Andersen–Paradowski (1995) and Sawin (2006). Rests on the README's references and the two texts read.

Scope: mainstream mathematics — Andersen–Polo–Wen, Invent. Math. 104 (1991); Andersen, Comm. Math. Phys. 149 (1992); Sawin (2006); for the change, Ostrik and Comes–Ostrik, read on arXiv. Venues are as the README's reference list gives them; the journals of the two arXiv texts were not verified.

## Not verifiable

- Beilinson–Bezrukavnikov–Mirković 1.5, Andersen–Polo–Wen Theorem 9.8 and Lemma 9.10, and Andersen 1992 (5.7), Proposition 3.5: not opened; read only through Ostrik's and Comes–Ostrik's citations of them. No remark depends on them.

## Source issues

- none

## For the human reviewers

- 10.8–10.9 cite Ostrik (arXiv:math/0509530) and Comes–Ostrik (arXiv:1304.3491) by arXiv id only (`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`, lines 1646 and 1654); their published venues were not verified in this review.

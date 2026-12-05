# GATE-QuantumGroupsAtRootsOfUnity~1: answers to the human review of `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/`

All five comments are replies posted by kim-em, each a list of claims about what the head now does.
Each claim is numbered as a point below and checked against head `9daa891` and the repair commit
`ffd140ce`. Two claims were wrong or incomplete and are repaired: H03 (Tau Ceti declarations cited
beyond the pin) and H05 (the AST locator in 1.5).

## H01 (kim-em) — answered

Confirmed: `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/Suggested.lean` builds at the pins with only `sorry` warnings and the module-system warning. Its docstring (lines 52–69) says that the statements about `Rep_q(g)`, `Tilt_q(g)` and `C(g, q, s)` are not stated because they need `U_A` and `U_k = k ⊗_A U_A`.

## H02 (kim-em) — answered

This announced a later fix; H13 and H23 carry it out. Layer 5 now takes the contracts (P), (G1), (G2) and (W) from KacMoody, Part II (on main), its 6.3 and 6.4, and does not build crystal bases itself.

## H03 (kim-em) — applied differently

The roadmap may consume Tau Ceti only at the pin (`2fd255d`). These names are absent there: `TauCeti.IsKrullSchmidt`, `TauCeti.DynkinType.lacingNumber`, `TauCeti.CartanDatum`, `TauCeti.signedLaurentQuantumBinomial`, `FiniteHopfModuleCat.pivotalCategory`, `leftTrace_eq_smul`, `rightTrace_eq_smul` and the quotient instances under `CategoryTheory/Quotient/` (the pin's `FiniteHopfModuleCat/Pivotal.lean` has only `unitEvalNatIso` and `unitEvalNatIso_isMonoidal`). So the sentence "Some of these are newer than this repository's Tau Ceti pin…" is deleted, and each name is replaced by what the pin has or by the roadmap on main that plans it:
- the lacing number is prose (README 74), and the datum is "a Cartan datum in the sense of QuantumEnvelopingAlgebras 0.1" (README 75–76);
- the pivotal structure is "that of QuantumGroups 8.5 … `unitEvalNatIso` … `unitEvalNatIso_isMonoidal` … `rigidCategory`" (README 107–110), with QuantumGroups 8.5 added to the *Needs:* of 1.1 and 2.3 and to the dependencies of Layers 1 and 2;
- `TauCeti.IsKrullSchmidt` becomes "Krull–Schmidt in the sense of ArtinAlgebras §0.2" (README 622, 624, 641, 648, 663, 713), with a new `### From TauCetiRoadmap.ArtinAlgebras` contract (README 898) and a line in the scope;
- `signedLaurentQuantumBinomial` and the two trace lemmas leave the Tau Ceti contract. The trace formulas `rightTrace f = tr(g f)`, `leftTrace f = tr(g⁻¹ f)` are now part of the QuantumGroups 8.5 contract (README 894–896). The quotient descents are already in the TemperleyLieb Layer 7 contract (its 7.2).

`Suggested.lean` loses its two docstring mentions of those names (lines 104–105 and 321–323); no signature changes.

## H04 (kim-em) — answered

Confirmed: 9.4, the Layer 9 dependencies and the contract cite PivotalSpherical Layer 3 for `IsFiniteSemisimpleCategory` and `SimpleClasses` and Layer 4 for `fusionCoeff`. These match the list of declarations in PivotalSpherical's README on main that its library already realises, and all three are at the pin (`CategoryTheory/Semisimple/Basic.lean`, `Simple/Classes.lean`, `Semisimple/GrothendieckRing.lean`).

## H05 (kim-em) — applied differently

Kernel and cokernel closure are stated, but the locator was wrong. The paper has no Proposition 3.5 (its 3.5 is a lemma about cellular bases), and Proposition 3.5 of the supplementary notes is Donkin's Ext criterion, not the closure statement (AST15 lines 1917–1921). README 246–257 now cites Corollary 2.3 for `(M : Δ(λ)) = dim Hom(M, ∇(λ))` and Proposition 2.4 (= notes 3.5) for the criterion. It derives closure from the long exact `Ext` sequence, as in the notes' proof of Claim 3.10.2 (AST15 lines 2013–2015), and says that AST state these under their Assumption 2.1 (odd order, prime to 3 in `G₂`; AST15 lines 204–207).

## H06 (kim-em) — answered

For `Θ`: each rank-one factor is `Σ a_n F^n ⊗ E^n` with `a_n` equal to `(q − q⁻¹)^n/[n]!` up to a power of `q`. In divided powers that is `a_n([n]!)² F^(n) ⊗ E^(n)`, a unit times `(q_β − q_β⁻¹)^n [n]_(q_β)!` (`n = 1` gives `(qᵢ − qᵢ⁻¹)Fᵢ ⊗ Eᵢ`, the Conventions' normalization), so the 2.1 route is sound. The locator Jantzen 1996, Chapter 8 is a paywalled book and was not read. For 10.2: Andersen 2017 states `TL_n(q + q⁻¹) ≅ End(V_q^⊗n)` as well known, for every field and every `q ≠ 0`, in §1 and again in §6.1 (And17 lines 21–22, 35–36, 797).

## H07 (kim-em) — answered

Confirmed by computation. For `sl₂` with `L = 2`, `θ` on `Δ(ω)` is `q^((ω, 3ω)) = s^(2·3/2) = s³`. Twisting the pivotal structure by `−1` on `Δ(1)` gives `−s³`, which is TemperleyLieb 3.5's twist `−A³` at `A = s`. The loop under the twisted structure is `−(q + q⁻¹) = −[2]_q = δ`.

## H08 (kim-em) — answered

The rewording refers to the original C05, which is not among these comments, so there is nothing to check. No text depends on it.

## H09 (kim-em) — answered

The pull-request description is outside the files this job may edit. Since H03, the README no longer cites any Tau Ceti declaration beyond the pin, so the description's sentence about references to Tau Ceti `main` that postdate the pin is out of date and should be dropped.

## H10 (kim-em) — answered

Confirmed: 9.1 (README 656–659, the two `Lean:` mentions at 657 and 659) names the negligible ideal and the semisimplification in prose with `exists_monoidalIdeal_negligible` and `semisimplification`, both declared in `Suggested.lean`.

## H11 (kim-em) — answered

Confirmed: Barrett–Westbury (1999), Ringel (1991) and Andersen, arXiv:1709.00248 (2017), are in the References.

## H12 (kim-em) — answered

Both Sawin issues hold. Proposition 3's proof assumes that `U_A^res w` specializes to a submodule (Saw03 lines 645–665), and the dual-Weyl lattice of `V(ℓ)` for `sl₂` specializes to `∇(ℓ) ≇ Δ(ℓ)`. For Lemma 9 (Saw03 lines 831–842), take `sl₃`, `q = i`, `ℓ = 2`: `d_λ(v) = −[5](v² + v⁻²)` at `λ = (4, −2) = 2α₁` gives `d_λ(i) = 2 ≠ d_0 = 1`, while `ρ` lies on the wall `⟨ρ, θ^∨⟩ = 2` and `d_0 ≠ 0`.

## H13 (kim-em) — answered

Confirmed against KacMoody, Part II on main: its 6.3 states (P), (G1), (G2) and (W), and its list of downstream consumers names these four contracts for this roadmap's Layer 5. The README cites them by roadmap and section under `### From TauCetiRoadmap.KacMoodyPartII`, with no pull-request number.

## H14 (kim-em) — answered

Confirmed. QuantumEnvelopingAlgebras 2.1 gives `T₁(F₂) = F₂F₁ − qF₁F₂` in `A₂`, and `F₂F₁ = (F₂F₁ − vF₁F₂) + v·F₁F₂` with `{F₁F₂, F₂F₁}` linearly independent. So `F₂F₁` is not in the `ℤ[v⁻¹]`-span for the word `121`, while the barred `T̄₁(F₂) = F₂F₁ − v⁻¹F₁F₂` gives equal spans for `121` and `212` (as in KacMoody, Part II 6.3, Checks).

## H15 (kim-em) — answered

Confirmed: 5.4 takes its characterization of `𝐁` from (G1) and (G2) only. No bar-unitriangularity or almost-orthonormality input for types `B`, `C`, `F`, `G` remains in Layer 5.

## H16 (kim-em) — answered

Confirmed: KacMoody, Part II 0.1 constructs `ψ` and its 5.2 defines `ψ_λ(x⁻u_λ) = ψ(x)⁻u_λ`. 5.2 now takes Lusztig's form and its nondegeneracy from QuantumEnvelopingAlgebras 1.0, where generator norms `(1 − qᵢ⁻²)⁻¹` give Lusztig's normalization with the same radical. It cites KacMoody, Part II (Conventions, 5.4) only for the notation `(·,·)_L` and the comparison with Kashiwara's form.

## H17 (kim-em) — answered

Confirmed. KacMoody, Part II 1.2's uniqueness item (a type-1 integrable module generated by a vector killed by all `Eᵢ` is `V(λ)`) holds over every `(k, q)` with no `qᵢ` a root of unity, by its Fields convention. The map from the generic algebra onto `U_k` exists because `[n]_(qᵢ)!` and the denominators of the toral binomials are invertible when `q` is not a root of unity.

## H18 (kim-em) — answered

Confirmed: "How to read the build" (README 51–55) lists Layer 5's own remaining work, and nothing there or in the Layer 5 opening describes complete reducibility as a headline.

## H19 (kim-em) — answered

Confirmed: `Suggested.lean` imports only `Mathlib` and pinned `TauCeti.*` modules, and `qWeylDim` is `LaurentPolynomial.eval₂ (Int.castRingHom k) q` (line 202). The build also prints the module-system warning, so "`sorry` as the only warning" is not quite exact.

## H20 (kim-em) — answered

The rewording refers to the original N02, which is not among these comments, so there is nothing to check.

## H21 (kim-em) — applied

Following the reply's answer, the Layer 5 opening says that Lusztig 1993 proves the compatibility with Weyl lattices geometrically. README 438 replaces the ambiguous "(Part II; …)", which could be read as KacMoody, Part II, with "(in its Part II, the geometric realization of `f`; …)".

## H22 (kim-em) — answered

Confirmed: the Layer 5 opening does not claim that Lusztig's route is algebraic. KacMoody, Part II on main says (its 5.5) that integrality over `ℤ[v, v⁻¹]` is not proved there and is 6.3's work in finite type.

## H23 (kim-em) — answered

Confirmed: KacMoody, Part II 6.3 proves bar-unitriangularity by the finite-type case of Beck–Nakajima, Proposition 3.36(a), and integrality of `G(b)` from Saito's theorem (6.2) and the uniqueness of 5.3. Contracts (G1) and (W), the *Needs:* of 5.4 and 5.5, the Layer 5 dependencies and "How to read the build" all cite 6.3 (and 6.4 for (W)), with the four contracts worded as in KacMoody, Part II.

## Build and gate

- `lake build TauCetiRoadmap.QuantumGroupsAtRootsOfUnity.Suggested`: `Build completed successfully (18368 jobs).` The warnings are 15 `declaration uses 'sorry'` and the `module` system notice for `import Mathlib`, the same as at `9daa891`.
- Gate (after commit `ffd140ce`): `gate QuantumGroupsAtRootsOfUnity: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL`, with `depcheck: NOT IN ORDER: QuantumGroupsAtRootsOfUnity (insert it after its last supplier)`. The gate gave the same result at `9daa891`. The only failing item is that this roadmap is not yet in the merge order, which the brief does not count as a defect at the design stage.
- Dependency check (`gate --depcheck … --movable --pr 3300`): `NOT IN ORDER: QuantumGroupsAtRootsOfUnity (insert it after its last supplier)` / `depcheck: 51 roadmaps, 230 edges, 1 problem(s)`. There is no UPWARD or CYCLE line. The two suppliers added, QuantumGroups (8.5) and ArtinAlgebras (§0.2), are both on main.
- `roadmaps resolve` on the repaired README: no cross-roadmap citation and no Lean name found nowhere (it found 4 at `9daa891`, all of them names from H03).

## Signature check

I appended `#check @name` for all 39 declarations to `Suggested.lean`, elaborated them once with the build command above, and then removed them. Every `theorem` carries `[P.IsRootSystem] [P.IsCrystallographic] [P.IsReduced] [P.IsIrreducible]`, or the category instances of 9.1, plus its own hypotheses, matching the README statements. The `def`s keep only the binders their bodies use (for example, `alcove` has `[P.IsCrystallographic]` but not irreducibility), which is harmless for definitions. The repair changes no signature: only two docstrings change.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: the datum is a QuantumEnvelopingAlgebras 0.1 Cartan datum | `A₁`, `X = ℤω`, `Y = ℤh`; `B₂`, `d = (1, 2)` | `⟨α, h⟩ = 2 = a₁₁`; `d₁a₁₂ = −2 = d₂a₂₁`; `⟨ωᵢ, hⱼ⟩ = δᵢⱼ` is perfect | holds | none |
| Pivot `g = K_(−2ρ)` implements `S²`, is group-like (input of `unitEvalNatIso`, `unitEvalNatIso_isMonoidal`) | general `Eᵢ`; `sl₂`; wrong model `K_(2ρ)` | `S²(Eᵢ) = Kᵢ⁻¹EᵢKᵢ = qᵢ⁻²Eᵢ`; `gEᵢg⁻¹ = q^(−(αᵢ,2ρ))Eᵢ = qᵢ⁻²Eᵢ`; `sl₂`: `g = K⁻¹`; `K_(2ρ)` gives `qᵢ²Eᵢ ≠ qᵢ⁻²Eᵢ` unless `qᵢ⁴ = 1` | holds; wrong model excluded | none |
| QuantumGroups 8.5 contract: `rightTrace f = tr(gf)`, `leftTrace f = tr(g⁻¹f)` | `Δ(1)` for `sl₂`; trivial module | `tr(K⁻¹) = q⁻¹ + q = [2]_q = tr(K)` = `d_ω(q)` (10.1); trivial: `1 = d_0` | agrees with 2.3 and 10.1 | none |
| 8.1, 9.1: Krull–Schmidt in the sense of ArtinAlgebras §0.2 | `Tilt_q(sl₂)`; zero object | `End T(λ)` local with residue field `k` (8.1); the empty biproduct (`n = 0`) decomposes `0` | consistent with the first field of `SemisimplificationHypotheses` | none |
| 1.5: Donkin's criterion | AST's example, `sl₂`, `q` a primitive cube root of unity; `M = Δ(λ)` | `Ext¹(L(3), ∇(1)) = Ext¹(L(3), L(1)) ≠ 0`, and `ch L(3) = ch Δ(3) − ch Δ(1)` has no Weyl filtration; `Ext¹(Δ(λ), ∇(μ)) = 0` | holds both ways | locator corrected |
| 1.5: kernel of a surjection of Weyl-filtered modules is Weyl-filtered (cokernel dually) | `Δ(1)⊗Δ(1) ↠ Δ(0)` at `ℓ = 3`; negative control `Δ(1) ↪ Δ(3)` | kernel has weights `2, 0, −2`, is generated by `v₀⊗v₀`, `≅ Δ(2)`; the cokernel of `Δ(1) ↪ Δ(3)` is `L(3)`, not Weyl-filtered | kernel direction holds; the cokernel direction for Weyl filtrations fails, as the statement implies | none |
| 1.5: Assumption 2.1 clause | AST15 lines 204–207 | odd order, prime to 3 for `G₂`, only when `q` is a root of unity | matches the source | added |
| Layer 5 opening: "its Part II" | — | wording only | — | clarified |

## Ownership, sources and the network

- Ownership: the repairs add no construction and no target. They only move citations from Tau Ceti declarations absent at the pin to their owners on main: QuantumGroups 8.5 (pivotal structure and traces for a group-like pivot) and ArtinAlgebras §0.2 (Krull–Schmidt categories). No `Suggested.lean` declaration was renamed.
- Sources read, all from arXiv through the sources service: Andersen 2017 (arXiv:1709.00248v3, `And17`), Andersen–Stroppel–Tubbenhauer (arXiv:1503.00224v4, with the supplementary notes, `AST15`), Sawin (arXiv:math/0308281v2, `Saw03`). The roadmap folder has no `sources.toml` and this job may not create one, so they are not recorded in a manifest. No `needs-references.toml` was written: no text needed to settle a point is missing. Jantzen 1996, Chapter 8 (H06) is a paywalled book that was not read; the route it is cited for was checked directly.
- No suspicious instructions appeared in the comments.

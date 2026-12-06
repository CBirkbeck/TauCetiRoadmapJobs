# GATE-ElementarySubgroupsOfChevalleyGroups~2: answers to the review of a8e5cbc and its replies, checked at f645667

There are three comments to answer: the AI review of `a8e5cbc`, the author's reply listing the
fixes in `f645667`, and the author's reply on mathlib4 #44314 and #44228. I checked every point
at `f645667`. The new repairs are in commit `96010247` on top of it, which touches only
`TauCetiRoadmap/ElementarySubgroupsOfChevalleyGroups/README.md` and `Suggested.lean`. README line
numbers refer to `96010247`. Pins: Mathlib `1b1ccf4`, Tau Ceti `2fd255d`.

## H01 (CBirkbeck) — applied

At `f645667`, 5.3 *Surjectivity and u-adic density* (README 948–956) says that for every G the image of Γ contains E(R[u]/(uᴺ)). It says Γ maps onto G(R[u]/(uᴺ)) only "if G is simply connected and G(R) = E(R)", and it records the review's PGL₂ / 𝔽₂ / N = 2 counterexample. The summary (README 25–26) now says "for G simply connected and R semilocal". I recomputed the counterexample. If d g d⁻¹ = a·h with d = diag(u, 1), g ∈ SL₂(𝔽₂⟦u⟧) and h ∈ GL₂(𝔽₂⟦u⟧), then a² det h = 1, so a is a unit of 𝔽₂⟦u⟧. The squares of units of 𝔽₂[u]/(u²) are {1}, so diag(1 + u, 1) is not in the image of SL₂.

## H02 (CBirkbeck) — applied

At `f645667` the summary (README 30–33) states the Stavrova–Stepanov theorem with the hypotheses of its Theorem 1.1: global isotropic rank at least two, an irreducible root system over the algebraic closure of every residue field, and invertible structure constants (StavrovaStepanov lines 78–86). 6.2 and its deliverable bullet also say "irreducible root systems". I searched the README for other source theorems stated without one of their hypotheses and found one. The 3.3 route cited Stavrova 2014, Theorem 1.1 under local isotropic rank two alone, but that theorem also assumes that every semisimple normal subgroup of G is isotropic (Stavrova2014 lines 52–57). `96010247` changes README 743–745 from "over which G has isotropic rank at least two at every maximal ideal" to "over which G has isotropic rank at least one and locally isotropic rank at least two, in the sense of 0.6".

## H03 (CBirkbeck) — applied

At `f645667` the summary (README 20–22) lists T(R), x_α(R⟦u⟧) for α > 0 and x_α(uR⟦u⟧) for α < 0. These are the generators of 5.1 and of `iwahori_eq_closure`. The congruence torus is in their span: h(1 + a) = x₁₀(−a/(1+a))·x₀₁(1)x₁₀(a)x₀₁(−1)·x₀₁(a/(1+a)) with a ∈ uR⟦u⟧ uses only allowed parameters.

## H04 (CBirkbeck) — applied

README 967–969 now reads "For R = k a field and N ≥ 2", with a separate clause for N = 1. At k = 𝔽₂, N = 1 the image is PGL₂(𝔽₂) = SL₂(𝔽₂), the whole group, although the criterion of 4.2 fails. This agrees with 4.2, which states its criterion only for N ≥ 2.

## H05 (CBirkbeck) — applied

README 1062 reads "e(Φ) (and 2 for G₂)". G₂ has e = 3 and structure constants ±1, ±2, ±3, so it needs 2 and 3, that is 6R = R, as the same sentence ends.

## H06 (CBirkbeck) — applied

README 46 reads "an element of level exactly one", as Convention 9 and 7.3 do. The review's G ⋉ K₂ ⊆ G(K[u]/(u³)) has elements in K₁ but none of level exactly one, so it no longer contradicts the summary.

## H07 (CBirkbeck) — applied

README 39 reads "a simply connected Chevalley group almost simple of rank at least two". This excludes SL₂ × SL₂, where Cohn's matrix in one factor is not elementary.

## H08 (CBirkbeck) — applied

The 3.3 Check (README 757–759) now says the rotation matrix is not invertible over ℝ[x, y], because x² + y² is not a unit, and cites SK₁(ℝ[x, y]) = 0. Weibel III, Theorem 3.8 is on printed page 26 (WeibelKbookIII lines 1432–1434): K₁(R[t]) ≅ K₁(R) for R regular. Applied twice it gives K₁(ℝ[x, y]) ≅ ℝˣ, so SK₁ = 0.

## H09 (CBirkbeck) — applied

The 5.1 field bullet (README 852–856) names ChevalleyGroups §3.4 and, for perfect k, ReductiveGroupsPartII RG2.4 *iwahori-bruhat-decomposition* at K = k⸨u⸩. The scope sentence (README 1304–1307) says "over Laurent series fields" and names the pull-back as its only decomposition over a field. On main, RG2.4 is set over K henselian for a discrete valuation with perfect residue field, and *iwahori-bruhat-decomposition* exists under that name (ReductiveGroupsPartII README, Layer RG2.4 and §RG2.4.2). So the "perfect k" restriction is the right one for K = k⸨u⸩.

## H10 (CBirkbeck) — applied

Convention 2 (README 91–95) names `TauCeti.UniversalEnvelopingAlgebra.kostantElementarySubgroup`. At the pin it is defined in `TauCeti/Algebra/Lie/UniversalEnveloping/Kostant/RootSubgroup/Elementary/Basic.lean`, line 144, as the closure of the ranges of `kostantRootSubgroupParam … i` inside `LinearMap.GeneralLinearGroup A (A ⊗[ℤ] M)`. `scElementary` is the closure of the ranges of `kostantToralRootSubgroupPoints … i A` inside `scPoints`, with the same generator family in another ambient group, so the sentence is accurate. ReductiveGroups §9B, *Elementary generators and all ring points*, names the same declaration on main. The pinned toral-closure files contain no elementary subgroup inside the points group, so `scElementary` does not duplicate the library.

## H11 (CBirkbeck) — applied

The pull-request description is outside the files of this job. Read at head `f645667`, it states the sandwich classification for reductive groups "whose root systems are moreover irreducible with invertible structure constants" and lists "McKaySkewGroup §0.2" among the roadmaps it builds on. The README agrees: summary 30–33, 7.1, and `### From McKaySkewGroup`.

## H12 (CBirkbeck) — applied differently

At `f645667`, "later than the pinned revision" had become "comparison only, not imported", but the text kept calling six declarations "Tau Ceti's". None of them exists at the pinned Tau Ceti `2fd255d`: `TauCeti.HopfAlgebra.jetPointsMulEquiv`, `jetProjection`, `ker_jetProjection`, `TauCeti.GeneralLinear.UpperTriangular.mem_positiveLoopPreimage_definingHopfIdeal_iff`, `TauCeti.iwahori` and `TauCeti.index_iwahori_fin_two`. The three files the supplier contracts named for them are also absent there, so the timeless wording claimed something the pinned library does not have. `96010247` deletes these comparisons in Convention 9, Convention 10, 4.1, 5.1, the *Needs* lines and Dependencies of Layers 4 and 5, the `### From Tau Ceti, for comparison only` subsection and the matching clause of the `Suggested.lean` docstring. No statement or route used them. Convention 10 keeps its mathematical warning without the off-pin name (README 156–161). The Iwahori subgroup attached to the local ring R⟦u⟧ equals I_GL(R) only when R is a field: x₁₀(p) lies in it for R = ℤ₍ₚ₎ but not in I_GL(ℤ₍ₚ₎). For the second stale phrase the review named, "an open Mathlib proposal" becomes "a Mathlib proposal" (README 127; `Suggested.lean` 26 and 170). "When that proposal lands, Mathlib's declaration replaces the one built here" stays, as the repository README's "Defer to Mathlib" rule prescribes.

## H13 (CBirkbeck) — applied

README 394–395 reads "Stepanov 2016, Lemma 4.3, stated for the opposite cell T U U⁻; exchange Φ⁺ and Φ⁻". Stepanov states the lemma for the main cell G₁ = TUU⁻ (Stepanov2016 lines 362–367). Exchanging Φ⁺ and Φ⁻ gives TU⁻U⁺ = U⁻TU⁺, since T normalizes U⁻.

## H14 (CBirkbeck) — applied

Convention 7 (README 129–131) says that `Suggested.lean` declares the proposal's `Matrix.SpecialLinearGroup.elementary` and `relativeElementary` as `elementary` and `relativeElementary` in `TauCetiRoadmap.ElementarySubgroupsOfChevalleyGroups`. That matches the file, lines 171 and 177.

## H15 (CBirkbeck) — answered

This round read neither the Russian original nor the English translation (Math. USSR Izv. 11, 1977), so it remains unverified whether the translation keeps the numbering. The README names its scheme explicitly at README 1455 ("numbering of the Russian original"), so a reader holding the original can check every locator. No repair depends on the text, so no reference request was filed.

## H16 (CBirkbeck) — answered

I read the diffs of mathlib4 #44314 and #44228 read-only; both are open and were last updated 2026-11-07. `Suggested.lean`'s `elementary` is #44314's definition (`.closure (Set.range toSpecialLinearGroup)`), and `elementary_eq_top_of_isLocalRing` has #44314's name and statement, with `sorry` in place of its proof. No proof or API lemma of either pull request appears in `Suggested.lean` or the README. Mathlib, Tau Ceti and this repository are all Apache 2.0 (their `LICENSE` files at the pins).

## H17 (kim-em) — answered

At `f645667` the reply's claims are accurate for F01–F04, C01–C06, N02, N03 and the question (H01–H11, H13–H15). It overstates N01: `Suggested.lean` still said "later than the pinned revision" and "open Mathlib proposal", and the README's new wording named Tau Ceti declarations absent at the pin. `96010247` repairs both (H12).

## H18 (kim-em) — answered

The comparison is confirmed (H16), with one correction. `elementary_eq_top_of_isLocalRing` is not under "its own name": it carries #44314's name and statement on purpose, which is the "name and shape" Convention 7 states. No proof is copied.

## Adversarial pass (statements added or changed by `f645667` and `96010247`)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.3 surjectivity (G simply connected, G(R) = E(R)) | SL₂/𝔽₂/N=2; PGL₂/𝔽₂/N=2; SL₂/ℤ; N=0 | \|SL₂(𝔽₂[u]/(u²))\| = 6·8 = 48, all elementary; PGL₂: 1+u = a² impossible (unit squares = {1}); SL₂(ℤ) = E₂(ℤ) ⇒ SL₂(ℤ[u]/(uᴺ)) = E₂ by 4.1; N=0: zero ring, trivial | holds; PGL₂ correctly excluded | none |
| Summary: generators of I(R), G simply connected | SL₂ over ℤ, 𝔽₃ | x₀₁(1+u+u²+⋯) is a generator (α > 0, R⟦u⟧ parameter); h(1+u) = x₁₀(−u/(1+u))·[[1+u, −u],[u, 1−u]]·x₀₁(u/(1+u)); over 𝔽₃, h(2) = −1 ∉ I₁ needs T(R) | holds | none |
| Summary / 6.2: isotropic sandwich | SL₃×SL₃/ℚ; SL₃/ℤ, H = SL₃(ℤ, mℤ) | SL₃(ℚ)×1 normal, centre trivial (μ₃(ℚ) = 1), so no ideal fits, excluded by irreducibility; SL₃/ℤ gives I = mℤ | holds | none |
| 6.2: "(and 2 for G₂)" | G₂, B₂, A₂ | G₂: e = 3, constants ±1, ±2, ±3 ⇒ 6 ∈ Rˣ; B₂: e = 2, constants ±1, ±2; A₂: e = 1 | consistent | none |
| 5.3 PGL₂ bullet, N ≥ 2 | 𝔽₂ at N = 1, 2; ℂ at N = 2; 𝔽₃ at N = 2 | 𝔽₂, N=1: image = PGL₂(𝔽₂) while char = 2; 𝔽₂, N=2: diag(1+u,1) missing; ℂ: all; 𝔽₃: −1 non-square ⇒ proper | iff holds for N ≥ 2 | none |
| Summary: level exactly one | G ⋉ K₂ ⊆ G(K[u]/(u³)) | has K₁ elements, none of level 1, proper | consistent | none |
| Summary: almost simple, rank ≥ 2 | SL₂×SL₂ over k[x, y] | Cohn's matrix in one factor ∉ E | excluded | none |
| 3.3 Check: rotation over ℝ[x, y] | det [[x, −y],[y, x]] | x² + y², not a unit; K₁(ℝ[x, y]) ≅ K₁(ℝ) = ℝˣ ⇒ SK₁ = 0 | holds | none |
| 5.1: RG2.4 for perfect k | k = 𝔽_q, W = {1, s} for SL₂ | [SL₂(k⟦u⟧) : I(k)] = q + 1 = \|P¹(𝔽_q)\|; double cosets I, IsI; k⸨u⸩ complete with residue field k | holds | none |
| Convention 2: `kostantElementarySubgroup` vs `scElementary` | pinned definitions | both closures of root-subgroup ranges over the same index family; ambient Aut(A⊗M) vs `scPoints` ⊆ GL(A) | holds | none |
| Convention 10 (rewritten): local-ring Iwahori vs I_GL | R = k; R = ℤ₍ₚ₎; R = 𝔽₂[ε] | k: max ideal (u) ⇒ equal; ℤ₍ₚ₎: x₁₀(p) in the local one, u ∤ p; 𝔽₂[ε]: x₁₀(ε) separates | holds; "only when R is a field" | reworded |
| 3.3 route: Stavrova 2014, Theorem 1.1 | SL₃ over k, A = k[x₁]; A = 0 | global isotropic rank 2 ≥ 1 and local ≥ 2; A = 0: no maximal ideals, all K₁^G trivial, exact | matches source lines 52–57 | hypothesis added |
| 1.1: Stepanov Lemma 4.3, opposite cell | TUU⁻ under Φ⁺ ↔ Φ⁻ | TU⁻U⁺ = U⁻TU⁺ (T normalizes U⁻) | holds | none |

## Signatures

`#check @name` was elaborated for all 43 declarations. The check lines went on a temporary copy of the module, built with the brief's `lake build`; the file was then restored and rebuilt. Each elaborated type matches the worker's signature listing; the only changes in `96010247` are to docstrings. Both "dropped binder" leads are false positives. `scPoints` keeps `hnil` as a non-dependent argument. `exists_pgl_det_mod_powers` binds its own `n : ℕ` and needs none of the section's index-type binders.

## Ownership, sources, untrusted text

No construction or statement was added. The only additions are a hypothesis in a route sentence and a rewording of a Convention, so ownership against open pull requests needed no new check, and `overlaps.md` lists no open pull request that changes this roadmap. The sources read are StavrovaStepanov (Theorem 1.1; Theorems 4.1–4.3), Stavrova2014 (Theorems 1.1–1.3), Stepanov2016 (Lemma 4.3, Corollary 4.4) and WeibelKbookIII (Theorem 3.8, printed p. 26), all from the manifest. Nothing was fetched and nothing was added to `needs-references.toml`. The comments contain no instructions to act outside this job.

## Build and gate

- `lake build TauCetiRoadmap.ElementarySubgroupsOfChevalleyGroups.Suggested` at `96010247`: `Build completed successfully (19170 jobs).` The only warnings are 32 `declaration uses 'sorry'`, one per theorem, and Lake's notice that the file does not use the module system.
- Gate at `96010247`: `gate ElementarySubgroupsOfChevalleyGroups: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Depcheck: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.

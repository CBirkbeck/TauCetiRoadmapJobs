# Review of ReductiveGroups (pull request #7144 at b92ddeb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 77 changed lines since `84200f8`. I checked the added §7.5 (four statements, route, three Checks) and its three list lines against Milne and Conrad–Feng at their locators, the pinned Tau Ceti and Mathlib declarations, and ArithmeticLocallySymmetricSpaces ALS.4.5's use of it; all hold as stated, including characteristic-2 and characteristic-3 controls. Accepted, with no findings, two small corrections (a third pull request also adds a §7.5; the route's rank-one `SL₂` map is Layer 7C's but is not in the *Needs* line) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — Three open pull requests add a ReductiveGroups §7.5, but the description names only one of the others

The description says "#3027 adds a different ReductiveGroups §7.5 (centralizers of semisimple elements) at the same place: the second of the two to merge renumbers its new section and the citations of it." At their heads, #3027 and #6701 both add `### 7.5 Centralizers of semisimple elements` after §7.4. So three pull requests claim the id. Whichever of them merges second, and then third, renumbers its addition and its citations; for this pull request that includes ALS.4.5's citations of ReductiveGroups 7.5. Something like "#3027 and #6701 each add a different ReductiveGroups §7.5 (centralizers of semisimple elements) at the same place; whichever merges after the first renumbers its new section and the citations of it" would be accurate.

## C02 — The route of items 1–2 takes the rank-one `SL₂` map and the root groups from inside Milne's proof, while in this roadmap they are Layer 7C's

The route (lines 3281–3287) uses the root groups `U_α ≅ 𝔾_a`, with `Lie(U_α) = 𝔤_α`, and a central isogeny `v_α` from `SL₂` onto the derived group of `G_α`, with `α^∨ = v_α ∘ (t ↦ diag(t, t⁻¹))`. It attributes these to "the proof of Milne's Theorem 21.11". I checked: Milne's proof of (b) and (e) on pp. 428–430 does give them. It states only the upper unitriangular case; the lower one follows the same way with the opposite cocharacter. But §7.2, the only Layer 7 section in the *Needs* line (line 3305), states the rank-one subgroups `G_α` and their coroots, not the `SL₂` map. In this roadmap, both the map and the root groups with their tangent maps are built by Layer 7C's opening root-map construction (line 3391: "the simply connected SL₂ map … central isogeny", root groups "parameterizations by Ga … tangent maps").

That construction uses only Layers 2–5 and §§7.1–7.2 (Layer 7C's Dependencies), so citing it creates no cycle. Adding "Layer 7C's rank-one root maps and root groups" to §7.5's *Needs* line, and to the sentence added to the Layer 7 Dependencies (line 3385), would point an implementer to where `v_α` is owned.

## N01 — The added supplier-contract sentence (line 730) says "a Hopf algebra over a commutative ring"; the three declarations take a commutative Hopf algebra (`[CommRing H] [HopfAlgebra R H]`), so "a commutative Hopf algebra" would match the pin.

## Previous findings

The previous report, of pull request #2450 at `917b9c0`, had no finding and no small correction. Its one format note concerned the third bullet of §3A.8, a section that pull request adds; neither this head nor `main` has §3A.8, so the note does not apply here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.5.1 `𝔤 = 𝔱 ⊕ ⊕ 𝔤_α`, `dim 𝔤_α = 1`, `X_*(T) ⊗ k ≅ 𝔱`, `dχ(dy(1)) = ⟨χ, y⟩` | `GL₂`; `SL₂` in char 2; `𝔾_m` | `SL₂`, char 2: `𝔱 = k·1`, weights `±2e` on `E₁₂, E₂₁`, `3 = 1 + 2`; `de(diag(1,−1)) = 1 = ⟨e, id⟩`; `𝔾_m`: `𝔤 = 𝔱` | holds in every characteristic | none |
| §7.5.2 `[𝔤_α, 𝔤_{−α}] = k·dα^∨(1)`, `dα(dα^∨(1)) = 2` | `GL₂`; `SL₂` char 2; `PGL₂` char 2 | `SL₂` char 2: bracket `= 1 = dα^∨(1)`, `dα(1) = 0 = 2`; `PGL₂` char 2: both sides `0` | holds; "a line" would fail for `PGL₂` | none |
| §7.5.3 `Φ(M,T) = Φ_J`, `Lie(U) = ⊕_{Φ⁺∖Φ_J}`, `Lie(P) = Lie(M) ⊕ Lie(U)` | `P = B`; `P = G`; `GL₃` types (1,2), (2,1) | `B`: `J = ∅`, `Lie(U) = ⊕_{Φ⁺}`; `G`: `J = Δ`, `U = 1`; (2,1): `λ = diag(t,t,1)`, `Lie(U) = kE₁₃ ⊕ kE₂₃` | agrees with Milne Cor. 21.92, Conrad–Feng Ex. 12.3.2 | none |
| §7.5.4 char 0: `[𝔤,𝔤] = 𝔱' ⊕ ⊕𝔤_α` semisimple, `𝔱 = 𝔱' ⊕ 𝔠`, `𝔠 = 𝔷(𝔤)` | `GL₃`; `PGL₂`; `𝔾_m`; `SL₃` char 3 (control) | `GL₃`: Cartan det `3`, `𝔠 = k·1`; `PGL₂`: `𝔠 = 0`; `𝔾_m`: `[𝔤,𝔤] = 0`; `SL₃` char 3: `1 ∈ 𝔱' ∩ 𝔠` | holds; char 0 needed beyond char 2 | none |
| Route of 4: trivial radical ⇒ `LieAlgebra.IsSemisimple` | Mathlib at pin | `HasTrivialRadical.instIsKilling` (`CartanCriterion.lean`), then `IsKilling.instSemisimple` | route closes at the pin | none |
| Route of 3: conjugate `μ` by `u ∈ U(k)` to `λ` with `Z_G(λ) = M` | `GL₂`, `B = T ⋉ U` | `uTu⁻¹ = T` only for `u = 1` (upper entry `a(t − s)`); `λ = diag(t,1)` gives `B` | uses §7.3 / Conrad–Feng 12.3.1 correctly | none |
| Check 1 (`GL₂`, chars 0 and 2) | as stated | `dα(diag(1,−1)) = 2`; char 2: `1 ∈ sl₂ ∩ k·1` | true | none |
| Check 2 (`PGL₂`) | char 2 and char 0 | `d(t ↦ diag(t²,1))(1) = diag(2,0) = 0`; char 0: `diag(2,0) ≡ diag(1,−1)` | true | none |
| Check 3 (`GL₃`, type (1,2)) | as stated | `Φ⁺ ∖ Φ_J = {e₁−e₂, e₁−e₃}`; `⟨e₁−e₂, λ⟩ = 1`, `⟨e₂−e₃, λ⟩ = 0` | true | none |
| Line 730: pinned Lie algebras of dynamic subgroups | `Dynamic/Tangent/Weights.lean` at pin | binders `[CommRing R] [CommRing H] [HopfAlgebra R H]`, cotangent finite and projective; `0 ≤ n`, `0 < n`, `n = 0` | true; N01 on "commutative" | none |
| Line 3385: Layer 7 Dependencies sentence | §7.5 *Needs* | §§7.2–7.3, Layers 2, 4, Tau Ceti dynamic Lie algebras all in *Needs* | true; C02 would add 7C | none |
| Line 7157: ALS.4.5 consumes §§6.2, 7.2, 7.3, 7.5, 10B | ALS.4.5 *Needs* at this head | exactly these five | true | none |
| Description: §7.5's content, inputs and list lines | head's §7.5 and diff | each clause present at head | true | none |
| Description: "#3027 adds a different §7.5 … the second of the two" | heads of #3027, #6701 | both add `### 7.5 Centralizers of semisimple elements` | incomplete | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.5 | ReductiveGroups §7.2 (root datum, positive system of `B`) | yes | yes (Milne 21.11, 21.32) | |
| §7.5 | ReductiveGroups §7.3 (`P = P_G(λ)`, `U(k)` simply transitive on Levis, unique Levi through `T`) | yes | yes (Conrad–Feng 12.3.1, Ex. H.1.2) | |
| §7.5 | ReductiveGroups Layer 2 (Ad, differentials as Lie homomorphisms) | yes | yes (`TauCeti.derivationCompLieHom`) | |
| §7.5 | ReductiveGroups Layer 4 (weights of split tori) | yes | yes (`TauCeti.Comodule.isInternal_weightSpace`) | |
| §7.5 | Tau Ceti `BialgHom.lieSubalgebra_{parabolic,unipotent,levi}DefiningHopfIdeal_toSubmodule` | yes, `Dynamic/Tangent/Weights.lean` | yes | no field hypothesis |
| §7.5 | Mathlib `LieAlgebra.IsSemisimple`, `LieSubalgebra.IsCartanSubalgebra` | yes | yes | |
| §7.5 (route of 1–2) | `v_α` and root groups, via Milne's proof | Layer 7C, not cited | — | C02 |

- Source locators checked against the text: Milne Theorem 21.11 and its proof (p. 428; milne line 17661–17712), Corollary 21.92 (p. 455; line 18748), Example 21.93 (line 18757), Theorem 22.53 (p. 481; line 19847); Conrad–Feng Proposition 12.3.1 (p. 127; conrad-feng line 5345) and Example 12.3.2 (line 5370). Of the seeded sample, only §7.5 lies in changed text; it was checked in full.
- Library declarations opened at the pins: the three Tau Ceti theorems in `Dynamic/Tangent/Weights.lean` and the module's statement of hypotheses; `Derivation.adjointWeightSpace` and `isInternal_adjointWeightSpace` in `Tangent/RootSpace.lean` (no general one-dimensionality, so no duplication); Mathlib `LieAlgebra.IsSemisimple` (`Semisimple/Defs.lean`), `LieSubalgebra.IsCartanSubalgebra` (`CartanSubalgebra.lean`), `HasTrivialRadical.instIsKilling` (`CartanCriterion.lean`).
- Record: the README at `84200f8` and at this head have the same 25 layers; no heading or item is removed; the three old list lines only grow at their ends.
- Downstream use: ALS.4.5 steps 1–2, 6 clauses: root lines → §7.5.1; `[e_i, f_i] = h_i` → §7.5.2; `[𝔤_E, 𝔤_E]` semisimple with Cartan `span(h_i)` → §7.5.4 with Mathlib's classes; `𝔤_E = [𝔤_E, 𝔤_E] ⊕ 𝔠` → §7.5.4; `Lie(M_E) = 𝔤_J`, `𝔫_E = 𝔲_J` → §7.5.3; Weyl group → §7.2.
- Dependency check: `depcheck: 42 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the three roadmap folders of the pull request.
- Elaboration of `Suggested.lean` with `lake env lean`: exit 0, ten `sorry` warnings and nothing else; the file is unchanged by this pull request. The worker's automatic checks all passed.

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, CohomologyOfGroupSchemesAndCurrentAlgebras, ReductiveGroupsPartIII; nothing shared with §7.5. The root spaces of a reductive group's Lie algebra are owned here: GroupSchemesOverABase and ReductiveGroupsPartIII cite ReductiveGroups Layers 2 and 7 for them, and ChevalleyGroups and CohomologyOfGroupSchemesAndCurrentAlgebras (with KacMoody 1.2 and LieHighestWeight) state root spaces of abstract split semisimple or Kac–Moody Lie algebras. The §7.5 of #3027 and #6701 is a different object (centralizers); only the id clashes (C01).

Source independence: changed passages only; 8 passages compared with 2 sources and the pinned Tau Ceti docstrings (items 1–4, the routes of 2 and 3, Check 3, line 730), none shared beyond phrases the mathematics forces (at most 6 consecutive words, "isogeny from SL₂ onto the derived group", milne line 17694); largest share milne, about 95 of roughly 130 locators counted by source name; contents not compared, since no layer is added, removed or reordered.

Research link: §7.5 supplies the Lie-algebra input of ArithmeticLocallySymmetricSpaces ALS.4.5, Kostant's theorem (Kostant 1961) on `𝔫`-cohomology, which Harder–Raghuram (2015, §4.2.3) use for Eisenstein cohomology of `GL_N`. This rests on the README's downstream-consumer sentence and on ALS.4.5's statement and references at this head.

Scope: mainstream mathematics — the added §7.5 is textbook structure theory: J. S. Milne, *Algebraic Groups*, Cambridge Studies in Advanced Mathematics 170, Cambridge University Press 2017, Theorem 21.11, Corollary 21.92, Theorem 22.53 (venue read from the copy's front matter); no cited work is the pull request author's.

## Not verifiable

- none

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review, other than a supplier addition, protects other roadmaps from unreviewed edits; when the checks are run on this folder alone, without being told which folders the pull request owns, that rule flags the two other roadmap folders this pull request revises (ArithmeticLocallySymmetricSpaces and CohomologyOfGroupSchemesAndCurrentAlgebras), which are the pull request's own and each reviewed separately, and the run that knows this passed.

## Source issues

- none

## For the human reviewers

- none

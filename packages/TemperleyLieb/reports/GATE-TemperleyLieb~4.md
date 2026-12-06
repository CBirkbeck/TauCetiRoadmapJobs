# GATE-TemperleyLieb~4: answers to human review

Reviewed head `3543b24`. Repairs are committed as `fcc9b2a` and not pushed. One comment is answered: kim-em, 2026-12-06T00:50. It makes four points, numbered H01–H04 in order. README line numbers refer to `fcc9b2a`.

The move is in place. Layer 8 has no upward edge, and QuantumGroupsAtRootsOfUnity 10.4–10.7 exist at its head and consume §§8.1–8.6. The move left the retained Layer 8 inconsistent in a few places, which this round repairs (H02):
- §8.2 built `z` only over a field, but §§8.4–8.6 use it over a commutative ring.
- The overview and §8.4 claimed the `A = −1` super braiding without `2` invertible.
- `Suggested.lean` kept an unused `open` and two inaccurate docstring claims.
- Two pre-existing false statements in the retained sections are also corrected: the §8.1 Check and the §8.6 functor direction.

## H01 (kim-em) — answered

No Layer 8 *Needs:* line names QuantumGroupsAtRootsOfUnity. Those lines (README lines 1427, 1466, 1505, 1530, 1563, 1605) cite only §§ of this roadmap, Tau Ceti and Mathlib.

- `## Exact supplier contracts` has no "From TauCetiRoadmap.QuantumGroupsAtRootsOfUnity" section.
- The dependency check prints `depcheck: 50 roadmaps, 247 edges, 0 problem(s)` at `3543b24` and again at `fcc9b2a`, with no UPWARD or CYCLE line.
- QuantumGroupsAtRootsOfUnity is named only as a consumer: Downstream consumers, Scope "Owned by other roadmaps", the Tilting and Webs bullets, the overview, and the Conventions sign bullet.

## H02 (kim-em) — applied

The move holds at the head of QuantumGroupsAtRootsOfUnity (`a18e1c1`):
- its 10.4–10.7 state the tilting, Rumer–Teller–Weyl, `Rep(SL₂)`, symmetrizer, Clebsch–Gordan, `δ = +2`, `GL₂` and `PGL₂` results;
- their *Needs:* lines cite TemperleyLieb §§8.1–8.6;
- its "From TauCetiRoadmap.TemperleyLieb" contract lists exactly what Layer 8 keeps.

The retained Layer 8 was made to stand on its own at the generality the move gave it (old → new):
- **§8.2, line 1458.** "For a field `K` and a `K`-point `g : H →ₐ[K] K` … `−1 ∈ SL₂(K)` … (characteristic not `2`)" → "For a commutative Hopf algebra `H` over `R` and an `R`-point `g : H →ₐ[R] R` … `−1 ∈ SL₂(R)` … When `2` is invertible in `R`".
  - §8.4 (over `R`) uses `Γ(z_n) = z_(Γ(of n))`, and §8.5 (over `R` with `2` invertible) uses `Rep(SL₂)^z`. Both need `z` over `R`.
  - At the pin, `TauCeti.Comodule.endOfPoint` (`Comodule/PointsAction.lean` line 134) takes `g : H →ₐ[R] A` over a `CommSemiring R`, and `TauCeti.SpecialLinear.pointsMulEquiv` (`SpecialLinear/Basic.lean` line 252) is over `R`.
- **§8.4, line 1529.** "At `A = −1` it is sent to the super braiding `β^s`" → "When `2` is invertible in `R`, at `A = −1` …". The reason: `β^s` is built from `p = (1 − z)/2` (§8.3).
- **Overview bullet, lines 41–49.** "Over every commutative ring `R` … symmetric for the Kauffman braiding at `A = ±1`, with variants at `δ = +2`" becomes two sentences:
  - over every `R`: braided at `A = 1` for the symmetric braiding, and the `GL₂` variant;
  - when `2` is invertible: the twist isomorphism, `A = −1` to the super braiding, and the `δ = +2` variant.
  These are the hypotheses of §§8.3–8.6.
- **Conventions, line 146.** "`V = K²` … `TauCeti.FGComoduleCat K O(G)`" → "`V = R²` … `TauCeti.FGComoduleCat R O(G)`", as Layer 8 states it.
- **§8.5 Check, line 1567.** "no strong monoidal functor" → "no `K`-linear strong monoidal functor". The circle argument needs the functor to send `2 • 𝟙` to `2`.
- **§8.6, line 1584** (pre-existing). "The functor `of n ↦ (n, 0)` is faithful but not full" → "The forgetful functor `(n, a) ↦ of n` to `TL(R, δ)` is faithful and, for `R` nontrivial, not full". There is no functor `of n ↦ (n, 0)`: it would send the cap into `Hom((2, 0), (0, 0)) = 0`, hence `cup ≫ cap = δ • 𝟙` to `0`.
- **§8.1 Check, line 1437** (pre-existing). "Fullness is needed … `ModuleCat K`" → "Faithfulness is needed … `FGModuleCat K`". The functor `K[ε]/(ε²) → K` is full and not faithful. Also, `ModuleCat` contains infinite-dimensional spaces, which are not finite biproducts of `K`.
- **`Suggested.lean`.**
  - The unused `open CategoryTheory MonoidalCategory Limits` is removed; the PR had added it, and main does not have it.
  - The non-statable list no longer names "the monoidal extension of functors along `Mat_` and `Karoubi`". It is not a headline, and its stated obstruction ("no linear Temperley–Lieb category") does not apply to general category theory.
  - "whose `Suggested.lean` states them" → "states those of them that are statable at the pins". QuantumGroupsAtRootsOfUnity's `Suggested.lean` states `injective_spinRep_one`, `range_spinRep_one_eq_centralizer`, `spinRep_one_jonesWenzl` and the two `binaryFormsRep` theorems. It says the equivalences are not statable at the pins.

## H03 (kim-em) — answered

The H01–H14 repairs of the previous round hold at `fcc9b2a` where their text stayed in this roadmap:
- §8.2's forgetful functor and corestriction for every bialgebra (H01, H04);
- `Γ` versus `Φ` (H05);
- §8.4's symmetry at `A = ±1` from §3.5 (H06);
- the EGNO locators in §8.3 (H07);
- no pull-request numbers (H09, gate `prnum=0`);
- the References (H11), Chen (H14).

The parts that moved went with their sections and are now in QuantumGroupsAtRootsOfUnity 10.4–10.5 and its `Suggested.lean`: the characteristic-2 binary-forms Check (H02), Kuperberg (H07) and the `binaryFormsRep` statements (H13). This README no longer cites Kuperberg.

## H04 (kim-em) — answered

No direct characteristic-zero proof is restored. Layer 8 contains no Schur–Weyl route (`permTensorAction`), no tensor-power generation and no linear reductivity, and no `Rumer`, `TLKar` or `§8.7`–`§8.11` reference remains. The repairs of H02 change only hypotheses (ring versus field, `2` invertible) and two Checks, and add no comparison with representation categories.

## Build and gate

- `lake build TauCetiRoadmap.TemperleyLieb.Suggested`: `Build completed successfully (18288 jobs)`. Warnings: the `module`-system notice, and `declaration uses 'sorry'` on the five theorems.
- Gate: `gate TemperleyLieb: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (`gate --depcheck … --movable --pr 3796`): `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line, before and after the repairs.

## Elaborated signatures

`#check @name` for all five declarations was appended to `Suggested.lean`, elaborated once with the permitted build, and removed; the committed file is unchanged by this. The elaborated types are identical to `scratch/signatures.md`:
- `exists_basis_planarMatching` and `existsUnique_isMarkovTrace`: `[CommRing R]`;
- `isSemisimpleRing_iff_forall_det_gramMatrix_ne_zero`: `[Field K] [Ring A] [Algebra K A] [PartialOrder Λ] [Finite Λ]` with `Fintype`/`DecidableEq` on the cells;
- `isSemisimpleRing_of_qInt_ne_zero`: `[Field K]`;
- `isSemisimpleRing_iff_of_charZero`: `[Field K] [CharZero K]`.

No declaration changed, and removing the `open` changed no elaborated type.

## Adversarial pass (statements changed)

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| Overview: `Γ` braided at `A = 1` over every `R` | `R = ℤ`, `R = 𝔽₂`; `V ⊗ V` | `(1 + η∘ω)(e₀⊗e₁) = e₀⊗e₁ + (e₁⊗e₀ − e₀⊗e₁) = e₁⊗e₀`; `(1 + η∘ω)(e₀⊗e₀) = e₀⊗e₀` since `ω(e₀,e₀) = 0`; the same over `𝔽₂` | holds over every `R` | split from the `A = −1` clause |
| `A = −1` to `β^s`, `2` invertible | `R = ℤ[1/2]`; `R = 𝔽₂` | `Γ(−1 − e) = −flip`; `p_V = (1 − (−1))/2 = 1`, so `β^s = β∘(1 − 2) = −β`; over `𝔽₂`, `1/2` does not exist and `p` is undefined | needs `2 ∈ Rˣ` for §8.3's construction | hypothesis added (overview, §8.4) |
| §8.2 `z` over a ring `R` | `R = ℤ`, `𝔽₂`, `ℤ[1/2]` | centrality on `x_ij`: `(g⊗id)Δx_ij = −x_ij = (id⊗g)Δx_ij`; `z_V(e_j) = −e_j`; `z` on `V⊗V` is `+1`; over `𝔽₂`, `z = id`; `p² = (2 − 2z)/4 = p` | holds; the splitting needs `2 ∈ Rˣ` | field → ring |
| §8.2 Check, `diag(t, t⁻¹)` not central | `t² ≠ 1` | `(g⊗id)Δx₁₂ = t x₁₂`, `(id⊗g)Δx₁₂ = t⁻¹ x₁₂` | holds over `R` | none |
| §8.2 `Hom(V^⊗n, V^⊗m) = 0`, `n − m` odd | `n = 1`, `m = 2`, `2 ∈ Rˣ` | `f z = z f` gives `−f = f`, so `2f = 0` and `f = 0` | holds | none |
| Conventions: invariant self-duality of `R²` has circle `−2` | `(cω, dη)` | snake `= cd · id`, so `cd = 1`; circle `cd · ω(η) = −1 − 1 = −2` | holds over every `R` | `K` → `R` |
| §8.1 Check | `K ↪ FGModuleCat K`; `K[ε]/(ε²) → K` | `Karoubi(Mat_ K) ≃ {Kⁿ}`; `a + bε ↦ a` is onto (full), with kernel `(ε) ≠ 0` (not faithful); `K^(ℕ)` in `ModuleCat K` is no finite biproduct | the old Check was mislabelled and false for `ModuleCat` | Faithfulness, `FGModuleCat K` |
| §8.5 Check, no untwisted functor | `K = ℚ`; char `2` | `K`-linear: `F(2•𝟙) = 2 = −2` forces `4 = 0`, false in char `≠ 2`; in char `2` it is excluded by hypothesis; a non-linear `F` need not send `2` to `2` | needs `K`-linear | `K`-linear added |
| §8.6 forgetful functor | `R = ℤ`, `R = 0` | `Hom((2,0),(0,0)) = 0` (`2 ≠ 0`) versus `Hom(of 2, of 0) = R·cap` (one matching): not full for `R ≠ 0`; over `R = 0` both are `0` (full). Old `of n ↦ (n,0)`: `cup≫cap = δ•𝟙 ↦ 0 ≠ δ•𝟙` for `δ ≠ 0`, so it is not a functor | old statement false | direction fixed, `R` nontrivial |
| `Suggested.lean` docstring on QuantumGroupsAtRootsOfUnity | its `Suggested.lean` at `a18e1c1` | states 5 theorems and `binaryFormsRep`; its docstring says the equivalences need a linear Temperley–Lieb category | the old "states them" was false for the equivalences | "those statable at the pins" |

No new construction or citation is added.

## Ownership, sources, suspicious text

- **Ownership.** No construction is added. `z` over a commutative ring stays this roadmap's §8.2. Its consumers cite §8.2 and §8.3 only over a field (QuantumGroupsAtRootsOfUnity 10.5–10.7 and NonsymmetricTannakaReconstruction Layer 0.1, `roadmaps grep` at their heads), and the generalization covers them. QuantumGroupsAtRootsOfUnity was read at its head; the other open pull requests were checked only through `roadmaps grep` for citations of TemperleyLieb §8.
- **Sources.** No source is newly cited or newly needed. The EGNO locators of §8.3 are unchanged. No `needs-references.toml` request is made.
- **Suspicious text.** None. The comment's request not to restore the characteristic-zero proof concerns the content, and it is honoured (H04).

Triage (claude) of REPORT-QuantumGroupsAtRootsOfUnity~1 at 086207a
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`, Layer 9, §9.3
(`char k = 0`, Sawin's bound), first route item, unchanged on main at `086207a`: "Weights on walls
have dimension `0` by 7.3. Every other alcove meeting `X⁺` has a lower wall carrying a dominant
weight `λ`, and `T(λ + σγ) ∣ T(λ) ⊗ T(γ)` (Sawin, Lemma 11, for `γ ∈ C_ℓ`)." By the Conventions,
`G` is any root datum of finite type (`X`, `Y` full lattices, not necessarily simply connected),
Sawin's bound is `0 ∈ C_ℓ`, and the alcoves are those of `W_ℓ` (§§0.1–0.3) in the `λ + ρ` picture.
So the sentence asserts: under `0 ∈ C_ℓ`, for every alcove other than the fundamental one that
contains `ν + ρ` for some `ν ∈ X⁺`, there is `λ ∈ X⁺` with `λ + ρ` on a lower wall of that alcove.
It is a step of the proof route, not the statement of §9.3, and no declaration of
`Suggested.lean` pins it.

**Checked myself: simply connected `E₈` at `ℓ = 30` is a counterexample.**

- `m = 1` divides `ℓ` and `h^∨ = 30`, so Sawin's bound `ℓ ≥ m h^∨` holds (with equality), and
  `ℓ_β = 30` for every root. `C_ℓ = {λ ∈ X⁺ : ⟨λ + ρ, θ^∨⟩ < 30} = {0}`, since `⟨ρ, θ^∨⟩ = 29`.
- I generated the 120 positive roots from the Cartan matrix (Bourbaki numbering) with a
  standard-library script in the job's scratch directory. The highest root is
  `θ = 2α₁ + 3α₂ + 4α₃ + 6α₄ + 5α₅ + 4α₆ + 3α₇ + 2α₈ = ω₈`, of height 29, every coefficient at
  least 2.
- The values `⟨θ + ρ, β^∨⟩` over positive `β` lie in `1..29` except for `β = θ`, where the value
  is `31`. None is a multiple of 30, so `θ + ρ` is regular, `θ ∈ X⁺`, `θ ∉ C_ℓ`, and the only
  hyperplane separating `θ + ρ` from `ρ` is `⟨x, θ^∨⟩ = 30`. The alcove of `θ + ρ` is the
  reflection of the fundamental alcove in that hyperplane.
- Its walls are `⟨x, θ^∨⟩ = 30` (alcove on the side `> 30`: a lower wall), `⟨x, (θ − α₈)^∨⟩ = 30`
  (alcove on the side `< 30`: an upper wall), and `⟨x, αᵢ^∨⟩ = 0` for `i ≠ 8`. A wall
  `⟨x, αᵢ^∨⟩ = 0` carries `λ + ρ` only for `⟨λ, hᵢ⟩ = −1`, not dominant. The wall
  `⟨x, θ^∨⟩ = 30` carries `λ + ρ` only for `⟨λ, θ^∨⟩ = 1`, impossible for `λ ∈ X⁺` because
  `⟨λ, θ^∨⟩ = Σ aᵢ⟨λ, hᵢ⟩` with every `aᵢ ≥ 2` (the values of `⟨λ + ρ, θ^∨⟩` on `X⁺` are 29, then
  31 and above).
- The script also enumerated every `λ ∈ X⁺` with `λ + ρ` in the closure of this alcove: `θ`
  (interior), and `2ω₈` and `ω₁`, both only on the upper wall `⟨x, (θ − α₈)^∨⟩ = 30`. So no lower
  wall of this alcove carries a dominant weight, and the sentence is false in a case inside the
  roadmap's stated hypotheses.

**Checked myself: it also fails for data that are not simply connected.** `PGL₂` (`X = ℤα`,
Conventions) at `ℓ = 4`: the bound `ℓ ≥ h^∨ = 2` holds, `C_4 = {0, α}` (§0.3 Checks), and
`⟨aα + ρ, h⟩ = 2a + 1` is odd while the walls are at multiples of 4, so no wall carries `λ + ρ`
for any `λ ∈ X`; yet `2α ∈ X⁺` is regular and outside `C_4`. The same happens for `PGL₂` at
`ℓ = 2` (`C_2 = {0}`, the weight `α`). This case is not in the reporter's account quoted in the
issue; it appears in the body of the linked roadmap pull request 7803, and I verified it by hand.

**The conclusion of §9.3 is not contradicted.** In the `E₈` case the statement of §9.3 says every
`T(λ)`, `λ ≠ 0`, is negligible; nothing above conflicts with that. Only the route step is wrong.

**Read as data, from the reporter.**

- `RootPairing.Base.exists_dotAction_sub_weylSign_smul_mem` is not in the pinned Tau Ceti; I read
  its presence in the diff of TauCeti pull request 65772 (file
  `TauCeti/LinearAlgebra/RootSystem/Weyl/Affine/Descent.lean`). By that pull request's description
  it takes the existence of a reflection in a hyperplane below `x + ρ` as a hypothesis (`hlower`)
  rather than asserting a lower wall with a dominant weight, so it does not rest on the false
  sentence. I did not elaborate it.
- Roadmap pull request 7803 (open) rewrites the route item: reduce first to simply connected
  simple factors by 1.7, exclude `E₈` at `ℓ = 30`, and give a separate argument for that case
  (negligibility of `T(ω₁), …, T(ω₇)` by walls and lower walls, and of `T(θ)` through the corank
  one of the contravariant form on `Δ(θ)₀`). Not verified by me: (a) that for every simply
  connected simple factor other than `E₈` at `ℓ = 30` every non-fundamental alcove meeting `X⁺`
  has a lower wall whose facet contains some `λ + ρ`, `λ ∈ X⁺` (TauCeti pull request 65661 is
  cited for it; I checked only the necessary condition that the relevant highest coroot has a
  coefficient 1 outside `E₈`, `F₄` with `ℓ` odd and `G₂` with `3 ∤ ℓ`, which is standard); (b) the
  replacement `E₈` argument (Gram determinant, the `Ext¹` computation); (c) its remark that
  Sawin's Lemma 11, restricted to `γ ∈ C_ℓ`, is too weak for the translation step, though it is
  evident that when `C_ℓ = {0}` the divisibility `T(λ + σγ) ∣ T(λ) ⊗ T(γ)` with `γ ∈ C_ℓ` yields
  only `T(λ)` itself. The person correcting the roadmap should review these three points in that
  pull request.

## Correction

Layer 9, §9.3 of `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`, first route item ("Route:
Andersen 1992; Sawin, Theorem 2. …"). The statement of §9.3 (`T(λ)` is non-negligible if and only
if `λ ∈ C_ℓ`) stays as it is; only the route is restated:

- Begin the route with the reduction to simply connected simple factors by 1.7 (as §9.5 and the
  mixed-case item of §9.3 already do), since for a datum that is not simply connected a wall
  need not carry any weight of `X` (`PGL₂` at `ℓ = 4`).
- Replace "Every other alcove meeting `X⁺` has a lower wall carrying a dominant weight `λ`" by
  the restricted claim: for a simply connected simple factor other than `E₈` at `ℓ = 30`, every
  alcove meeting `X⁺` other than the fundamental one has a lower wall carrying `λ + ρ` for some
  `λ ∈ X⁺` (to be proved, not only cited; Sawin's Lemma 11 covers `γ ∈ C_ℓ` only, so the
  translation off the wall should be taken from 7.2 and 8.2 for the `γ` actually needed).
- Add the exceptional case as its own step: for simply connected `E₈` at `ℓ = 30`, Sawin's bound
  holds, `C_ℓ = {0}`, and the alcove of `θ + ρ` has the single lower wall `⟨x, θ^∨⟩ = 30`, which
  carries no `λ + ρ` with `λ ∈ X⁺`; the negligibility of `T(θ)` (hence of every `T(λ)`, `λ ≠ 0`)
  needs a separate argument, for which roadmap pull request 7803 proposes one.
- The third step of the mixed-case item of §9.3 ("for `λ ∉ C_ℓ` regular, `T(λ)` is a summand of
  the translation … of a tilting module in a wall block") relies on the same existence of a wall
  weight and needs the same two qualifications (after the reduction to simply connected simple
  factors; `E₈` at `ℓ = 30` treated separately).

# FIX-RT-PressureLawsAndTaggedPacketsPartIII~1

This round repairs the package after red-team round 1, passes a and b. The two passes raise one finding between them: each has an F01 (P2), and both name the same defect. They also make five small corrections and three format notes.

Files changed:
- `packages/PressureLawsAndTaggedPacketsPartIII/additions/branch-kernels-of-ainf-tensor-ok.md`, the unit RelativeFarguesFontaine §3.10 (F01);
- `packages/PressureLawsAndTaggedPacketsPartIII/additions/ghost-map-of-witt-vectors-of-a-tilt.md`, the unit PerfectoidQuotients §0.8 (b/C02);
- `packages/PressureLawsAndTaggedPacketsPartIII/README.md`, five lines (a/C01, a/C02, b/C01).

`Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the other two units are unchanged.

## RT-PressureLawsAndTaggedPacketsPartIII~1a/F01, RT-PressureLawsAndTaggedPacketsPartIII~1b/F01 (P2) — applied

**Change.** In the second bullet of §3.10, "the residue embedding that `κ` induces" → "the residue embedding `κ̄∘Frob^(−j)` (`Frob` is `x↦x^p` on `k_𝔭`); equivalently, the `τ` with `θ_j∘τ=κ` on `W(k_𝔭)`; this is the factor of `κ̄` exactly when `f_𝔭 | j`". The bullet now also says "preceded by the isomorphism `φ_p^j⊗id` of that factor onto the factor of `κ̄`". The route writes `E^τ(c)` and derives `θ_j(E^τ(c))=κ(E(T))=0`. I added a Check, ℚ(i) at `p = 3` with `j = 1`.

**Verification.** On the factor `(𝔭, τ)`, the map `ev_(j,κ)` is defined only if `θ(φ_p^j(τ(w))) = κ(w)` for `w ∈ W(k_𝔭)`. Since `φ_p^j∘W(τ) = W(τ∘Frob^j)`, and a ring map `W(k_𝔭) → 𝒪_C` is fixed by its residue map, this means `τ∘Frob^j = κ̄`.

Both instances from the reviews, recomputed:
- **ℚ(i), p = 3.** Here `[η♭]^2 = [−1] = −1` and `φ_p[η♭] = −[η♭]`. So `ev_(1,κ)(X − [η♭]) = 2η` and `ev_(1,κ)(X + [η♭]) = 0`.
- **ℚ(ω), p = 2.** Here `θ_1([ω♭]) = ω²`. So `ev_(1,κ)` kills `X − [ω♭]²`, which puts it on the factor `X = [ω♭]²`, that is, `κ̄∘Frob`.

The filed route of addition (v) already says "θ_j∘τ = κ on W(k_𝔭)", so the unit now agrees with the filed text.

**Same pattern elsewhere.** I searched the README, the other three units and `Suggested.lean` for any other naming of this factor:
- The count paragraph now says "for each `j`, … those with `𝔭_κ=𝔭` and `κ̄=τ∘Frob^j`".
- The fourth route paragraph now reads "congruent modulo `ξ_j` to `E^τ(T)`".
- The README's contract line (RelativeFarguesFontaine §3.10, "the one factor on which it does not vanish") names no factor and is unchanged, as are the comparison sentence of 2.11 and the colour clause of 3.7.

## RT-PressureLawsAndTaggedPacketsPartIII~1b/C01 (small correction) — applied in part; the "belong to" sentence disputed

**Applied:**
- "ActivationOfProjectedProductsPartIV states the local worlds" → "is to state". That roadmap is a filed target only, and its target says the local worlds are its own (§5).
- Part VII is dropped from the consumer line. Its triage says (G8) that nothing there uses this roadmap; Part X builds Part VII's layers from 4.10.

**Kept:** "… belong to PressureLawsAndTaggedPacketsPartIV; the gate step … belongs to PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartX". This sentence assigns ownership by naming the owner, which is what `## Scope and ownership` is for. It cites no section and asserts no text. The board targets of Parts IV and V (`packages/PressureLawsAndTaggedPacketsPartIV/target.md`, `packages/PressureLawsAndTaggedPacketsPartV/target.md`) claim these objects: Part V cites this roadmap's Local and names its own gate step.

## RT-PressureLawsAndTaggedPacketsPartIII~1a/N01 (format note) — not applied

The note asks to retitle the unit "Branch kernels of `A_inf ⊗ O_K`" in RelativeFarguesFontaine's vocabulary. I kept the title. It is the title of the accepted plan's `gaps` entry (`design/plan.json`, slug `branch-kernels-of-ainf-tensor-ok`), and the plan stays as the design has it. The unit's opening defines every term in the supplier's own notation (`φ_p`, `θ_E`, ramified Witt vectors). The title can be changed when the unit is ported.

## RT-PressureLawsAndTaggedPacketsPartIII~1a/N02, RT-PressureLawsAndTaggedPacketsPartIII~1b/N01 (format notes) — not applied

Both notes are conditional: sign the Part II ids, and write `PerfectoidQuotients §0.8` on the Needs line of 2.11, once Part II and the unit are in the tree. Neither is in the tree yet:
- Part II is a board design only.
- §0.8 is this package's own unit.

So both changes would still give `UNRESOLVED` lines today. The earlier repair, FIX-PKG~2 (F01, C01), measured this: 7 such lines for Part II and 1 for §0.8. Review b says it does not re-raise this.

## Other small corrections

These are applied, and none is disputed:
- **a/C01.** The route of 1.1(b) now obtains the lift of universe from the construction of (a) for a one-point family whose algebra lies in the lowest universe. That construction admits algebras in any universe.
  - Checked in OAI26lib, Virtual/Profiles.lean at 25d68c0: `realize_filter` takes `Realizable.{u}` and returns `Realizable.{max 1 u}` (file lines 171–174). `realize_lift` is `realize_sup` over `PUnit` at `u = 0` (lines 195–198).
- **a/C02.** "preserve D-fixedness" → "D preserves the elements fixed by e^W_(F,U)", in 2.4(e) and in the contract for PressureLawsAndTaggedPackets §1.4.
  - That section, at its open head, states "if `e^W_(F,U)x = x` then `e^W_(F,U)(Dx) = Dx`".
  - The filed §4(e) says the same.
- **b/C02.** The §0.8 unit no longer names §0.2. The route's only congruence is that `θ(x)` mod `p` is the first component of `x_0`, which is Mathlib `WittVector.mk_fontaineTheta` at the pin (`Mathlib/RingTheory/Perfectoid/FontaineTheta.lean`).
  - The unit's Needs line becomes Mathlib only, with `WittVector.mk_fontaineTheta` added.
  - §0.2 states naturality and the finite maps `θ_r`, and uses that congruence only inside its own proofs.
- **a/C03** asks for nothing in this package. It is recorded below for the maintainer.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §3.10, factor of `ev_(j,κ)` | ℚ; ℚ(i) at 2 and 5 (`f = 1`); ℚ(i) at 3 with j = 0, 1, 2, −1; ℚ(ω) at 2 with j = 1 | `f = 1`: `Frob = id`, factor of `κ̄` for every j. ℚ(i) at 3: `θ_j([η♭]) = η, −η, η, −η` for j = 0, 1, 2, −1, so `ev_(j,κ)` kills `X − [η♭]` for j = 0, 2 and `X + [η♭]` for j = ±1. ℚ(ω) at 2: `θ_1([ω♭]) = ω²`, `ev_(1,κ)(X − [ω♭]) = ω − ω² ≠ 0` | factor `κ̄∘Frob^(−j)`, equal to `κ̄` iff `f ∣ j` | bullet 2 restated |
| §3.10, κ per factor | ℚ(i) at 3, j = 1, κ₁(i) = η, κ₂(i) = −η | κ₁ on `X = −[η♭]`, κ₂ on `X = [η♭]`: one each, `e = 1` | `e_𝔭` per factor for each j | "for each j" added |
| §3.10, `φ_p^j ⊗ id` | ℚ(i) at 3, j = 1 | sends `X + [η♭]` to `X − [η♭]`, so the factor `X = −[η♭]` goes onto `X = [η♭]`, the factor of `κ̄`; `φ_p` is an automorphism (`𝒪_C♭` perfect) | isomorphism onto the factor of `κ̄` | named |
| §3.10, route | ℚ(i) at 2: `E = π² − 2π + 2`; at 3: `E = X² + 1` (`e = 1`) | `θ_j(E^τ(c)) = Σ κ(a_i)κ(T)^i = κ(E(T)) = 0`; digit 0 of `E^τ(c)` is `c_0^e`; at 2, `|κ(π)|² = |2|`; `(T − κ₁π)(T − κ₂π) = T² − 2T + 2 = E^κ` | the route holds with `E^τ` | `E(c)` → `E^τ(c)` |
| §3.10, new Check | ℚ(i) at 3 | `η♭ = (η, −η, η, …)`, `(−η)³ = η`; `[η♭]² = [−1] = −1` for p odd; `2η` a unit at p = 3 (CRT) | as stated | added |
| 1.1(b), lift of universe | a universe-0 algebra, one-point index set | (a) as stated takes only universe-1 realizable N_i; `realize_filter` takes `Realizable.{u}` for any u, and `realize_lift` = `realize_sup` at `PUnit`, u = 0 | route via the construction, not via (b) | route reworded |
| 2.4(e), contract §1.4 | `x = e^W x`; at x = 0 | §1.4 gives `e^W(Dx) = Dx`; at x = 0, `D0 = 0` is fixed | "D preserves the fixed elements" is the stated law | reworded |
| §0.8, injectivity step | `φ^(−n)x`; ℤ_2 with x = 2 | `mk_fontaineTheta`: `θ(y) mod p = coeff 0 (y_0)`; `y_0` of `φ^(−n)x` is `Frob^(−n)(x_0)`, whose coeff 0 is coeff n of `x_0`; at ℤ_2 every component is 0 and x = 2·1 | the congruence is Mathlib's; §0.2 not used | Needs line |
| Part VII consumer line | Part VII triage G8 | "nothing here uses Part III" | false claim | dropped |

## Checks

- **Elaboration.** I ran `lake env lean packages/PressureLawsAndTaggedPacketsPartIII/Suggested.lean` from the content checkout. Its only message is `Suggested.lean:230:8: warning: declaration uses 'sorry'` (`prismAPI`).
  - The file is unchanged, so no declaration or binder changed.
  - The elaborated signatures in the worker's list stand.
  - The Lean file of the P1.34 unit is unchanged.
- **Dependency check** (the brief's command): no UPWARD, CYCLE or moved line.

  ```
  depcheck: 101 roadmaps, 441 edges, 0 problem(s)
  ```

- **Section check** (the brief's command):

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2)
  sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

## For the maintainer

- **a/C03.** PressureLawsAndTaggedPackets, at its open head, still assigns the world rules, the tag rule and the pressure laws to a "Part II", and engines and packet estimates to a "Part III". This roadmap proves the world rules, the tag rule and WAPI (2.5, 4.9). That roadmap's consumer list should be corrected when it is next revised.
- **Changes to other roadmaps' text:**
  - The unit for RelativeFarguesFontaine §3.10 changed its second bullet. Its id and its consumers in this README are unchanged.
  - The unit for PerfectoidQuotients §0.8 no longer depends on §0.2. This removes one edge inside PerfectoidQuotients.
- **Names.** No Lean name changed.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §1 (realizable profiles), route of (b) | 1.1, route | reworded: the filed route has the same "one-point family" step; the route now runs the construction of (a) on a lowest-universe algebra (a/C01); statements (a)–(c) unchanged |
| §4(e) (lifted projections) | 2.4(e), contract for PressureLawsAndTaggedPackets §1.4 | reworded: now says, as filed, that e^W x = x implies e^W(Dx) = Dx |
| §4, addition (i) (ghost map) | PerfectoidQuotients §0.8 unit | same statement; the Needs line cites Mathlib `WittVector.mk_fontaineTheta` in place of §0.2 |
| §4, addition (v) (A_inf ⊗ O_K) | RelativeFarguesFontaine §3.10 unit | reworded: the factor is now named as the filed route names it ("θ_j∘τ = κ on W(k_𝔭)"); the filed statement names no factor and is carried unchanged |

## Beyond the filed text

- The Check ℚ(i) at `p = 3`, `j = 1` in the §3.10 unit, and the sentence there that the factor is that of `κ̄` exactly when `f_𝔭 ∣ j`.

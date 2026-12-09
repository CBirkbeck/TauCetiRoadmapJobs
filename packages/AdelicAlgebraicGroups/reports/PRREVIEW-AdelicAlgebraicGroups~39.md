# Review of AdelicAlgebraicGroups (pull request #4856 at ec19fa8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `dcd4f41`, together with the pull request's title and description. The changes are correct: the new [BPCZ] and [Arthur] locators of 3.9 were read at the source and support the four targets as scoped, the comparison of the Siegel-set regions with the regions cut out by `d_P^Q` is right, the compactness argument added to 4.15 (i) holds, and the split consumer rows match AutomorphicSpectralTheoryPartII at this head. Accepted, with two small corrections (one on the description, one carried over on untouched text) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The description gives no merge order for this README against six open revisions whose heads conflict with it in the consumer table

Whichever merges second needs a manual merge in the downstream-consumer table, and the description does not say so for this README. Merging each of #4172, #4186, #4189, #4349, #4355 and #4396 with `main` and then with this head leaves one conflict in `TauCetiRoadmap/AdelicAlgebraicGroups/README.md`: those revisions rewrite the "Supplied target" cells of the consumer table from `AA.x.y` to `§x.y`, and this pull request adds the BorelRegulators row and the two AutomorphicSpectralTheoryPartII rows inside the same block of rows. The description names these six pull requests only for CongruenceSpectralGap and IgusaVarietiesAndTorsionConcentrationPartII; for this README it states an order against #4629, #4628 and #3027 only (those three statements are correct: against #3027 the single conflict is at the end of Layer 2, as it says).

A sentence would settle it, for example: "AdelicAlgebraicGroups is also edited by #4172, #4186, #4189, #4349, #4355 and #4396, which rewrite the supplied-target cells of its consumer table as `§x.y`, where this pull request adds three rows; whichever of a pair merges second keeps both, and writes the three new rows' targets in the same form."

## C02 — Untouched text: §3.1, *Admissible maximal compact subgroup of `G(𝔸)`*, puts no condition on `K` at the archimedean places relative to `M_0`

Carried over from the previous review, for a separate change; the description's bullet on the four contracts that stay declared already records the consequence. Under the definition, `K ∩ M_R(𝔸)` need not be a maximal compact subgroup of `M_R(𝔸)`, which is why 3.9 states that as its own standing hypothesis. For `GL₂/ℚ` take `K_∞ = n(x) O(2) n(−x)` with `x ≠ 0`: `n(−x) diag(a, b) n(x) = [[a, x(a − b)], [0, b]]` is orthogonal only for `a = b = ±1`, so `K_∞ ∩ T(ℝ) = {±I}`. Requiring `K_∞` to be fixed by a Cartan involution preserving `A_0` (the "good position relative to `M_0`" of [BPCZ], §2.2.4) would make the hypothesis of 3.9 a consequence of admissibility and let the four contracts close.

## N01 — Unit 4.15 needs Mathlib `PontryaginDual` (its *Needs* line names it), which neither the Dependencies of Layer 4 nor the contract *From Mathlib* lists; add it to both.

## Previous findings

The previous report had no findings; its small corrections and format note at this head:

- C01 — repaired: the consumer table now has "AutomorphicSpectralTheoryPartII, §§4.1, 4.5, 4.7 and 4.8 | AA.4.15" and a separate row for "the supplier contracts used by §§2.1–2.4", saying the four statements "remain contracts of that roadmap".
- C02 — repaired: 3.9 cites [Arthur], §8, pp. 37–38, and [BPCZ], §2.4, (2.4.1.3), Lemma 2.4.4.1 (3) and (4), (2.4.5.23); the fibre rate is "[BPCZ], Lemma 2.4.4.1 (3), p. 207, for the regions cut out by `d_P^Q`".
- C03 — repaired: 4.15 (i) now states "`Z_M(𝔸)/Z_M^0(𝔸)` is compact for the identity component `Z_M^0`", and the route proves it place by place through valuations of characters.
- C04 — repaired: the description now says "#3027 is rebased on this pull request before either merges, and its §2.6 then stands before §2.8"; the conflict is confined to the end of Layer 2, as stated.
- C05 — not repaired (untouched text, by design of this change): §3.1 still constrains `K` at finite places only; written again as C02.
- N01 — not repaired: `PontryaginDual` appears only on the *Needs* line of 4.15; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.9, `Y_P^Q(t)` inside the `d_P^Q`-region of threshold `c·min(t, t^n)` | `SL₂`, `B ⊂ G`; `SL₃`, `B ⊂ G`; `GL₃`, `P_{2,1} ⊂ G` | roots `{α}`: `e^α > t`, `n = 1`; `{α₁, α₂, α₁+α₂}`: `e^{α₁+α₂} > t²`, `n = 2`; `{α₂, α₁+α₂}`: `e^{α₁+α₂} > e^{α₁(T_1)}t`, `c = min(1, e^{α₁(T_1)})` | holds; `min` needed because `t² < t` for `t < 1` |
| 3.9 height comparison vs [BPCZ] (2.4.1.3) | source: `‖g‖_P ∼ ‖g‖` on a Siegel domain, `‖x‖_P = inf` over `M_P(F)N_P(𝔸)` | two-sided with exponent 1; README claims `n_P ≤ ‖g‖ ≤ C n_P^N` | README statement weaker than the source's; "with `N = 1`" correct |
| 3.9 fibres vs [BPCZ] Lemma 2.4.4.1 (3) | `0 < ε ≤ 1`, region `d_P^Q > ε`, fibres of the map to `[G]_Q` | source bound `cε^{−r}`; here threshold `cε^n ≤ 1`, so count `≤ c′(cε^n)^{−r} = c″ε^{−nr}` | holds; "`r` multiplied by `n`" correct; `SL₂`: `n = 1` |
| 3.9 deep separation vs [BPCZ] Lemma 2.4.4.1 (4) | source: for `ε` there is `C′` separating `[>ε] × [>C′]` | `Y(ε) ⊂ [> c·min(ε, ε^n)]`; for `C ≥ 1`, `Y(C) ⊂ [> cC]`, so `C ≥ C′/c` works | holds; "for large `C`" correct |
| 3.9 volumes vs [BPCZ] (2.4.5.23) | source: `vol(xU)^{−1/2} ∼ d_{P,ρ_0}`, proof gives `vol(gU) ∼ e^{−⟨2ρ_0, H_0(g)⟩}` on a Siegel domain | squares to the README's two-sided bound | holds |
| 4.15 (i), `Z_M(𝔸)/Z_M^0(𝔸)` compact | `G_m`; `SL₂` (centre `μ₂`); a group of multiplicative type with characters `X`, unramified `v` | trivial; `Z^0 = 1`, `∏{±1}` compact; `Hom_Γ(X, L^×) → Hom(X, ℤ)^{Frob}` onto with kernel `Hom_Γ(X, 𝒪_L^×)`, same target for `X/tors` | holds; `Z(F_v) = Z^0(F_v)Z(𝒪_v)` |
| 4.15 (i), other places | `Z(F_v)/Z^0(F_v) ↪ (Z/Z^0)(F_v)` | finite | holds, archimedean places included |
| Consumer row, §§4.1, 4.5, 4.7, 4.8 | *Needs* lines of those four units at this head | each names AdelicAlgebraicGroups §4.15 | correct |
| Consumer row, contracts of §§2.1–2.4 | the four contracts at this head | each says AA.3.9 states it under the Levi condition on `K` and "this contract is for the rest" | correct |

The rows for untouched statements stand as in the previous review, of `dcd4f41`.

- Source locators checked against the text: 6 ([BPCZ] §2.4 pp. 202–208 at bpcz lines 852–1140; (2.4.1.3) p. 202, line 869; Lemma 2.4.4.1 (3), (4) p. 207, lines 1044–1052; (2.4.4.16) and (2.4.4.18), lines 999–1020; (2.4.5.23) and proof p. 208, lines 1121–1132; `K` in good position, §2.2.4, line 622) and [Arthur] §8 pp. 37–38 (arthur lines 2025–2083). The seeded sample falls in the changed text only at 3.9.
- Cross-roadmap citations resolved: 2 rows against AutomorphicSpectralTheoryPartII at this head (8 lines read).
- Description: 55 units in 12 suppliers recounted from its table (3+3+13+10+1+2+8+7+2+4+1+1); 37 files changed, READMEs only; this folder 242 insertions, 0 deletions, three headings added, as the table says; the Sources note holds for 3.9, since the consumer's README already gave the [BPCZ] §2.4 locators.
- Merge simulations: nine open heads, each merged with `main` first; #3027 one conflict (end of Layer 2); #4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629 one conflict each (consumer table); the last seven give byte-identical READMEs.
- The roadmap as a record: no layer, item or id removed or renumbered; `Suggested.lean` unchanged.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, ArithmeticLocallySymmetricSpaces; nothing shared (the new objects are owned here; the only other mentions are AutomorphicSpectralTheoryPartII's contracts addressed to this roadmap).

Source independence: 6 passages compared with 2 sources ([BPCZ] §2.4, [Arthur] §8), changed passages only, none shared beyond forced formulas (the root-combination sentence is stated differently from the source's partial-order form); README-wide the largest share is [Borel]; arrangement not compared, as the diff adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and with 4.15 feeds AutomorphicSpectralTheoryPartII; 2.8 feeds BorelRegulators' volume computations. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §2.4.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

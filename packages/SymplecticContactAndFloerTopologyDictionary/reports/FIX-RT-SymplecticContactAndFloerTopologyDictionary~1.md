# Repair report: FIX-RT-SymplecticContactAndFloerTopologyDictionary~1

Red-team round 1, reviews `~1a` and `~1b`. Three findings, all P2. Each is settled below, followed
by the small corrections and notes, the checks, the adversarial pass and the filed-text rows.

## RT-SymplecticContactAndFloerTopologyDictionary~1a/F01 (P2) — applied

Changed: in §3.3, "has an infinite staircase" was CGHMP's notion and is now the filed one, with
`a_acc` and outer and inner corners. The filed definition's old name "staircase-shaped" is gone.
CGHMP Definition 1.2 sits beside it as "an infinite staircase in CGHMP's sense". The Checks and
Layer 3 Examples are rewritten to match, and the MSi25 locator is now §1.2b. This also settles
`~1b/C03`.

Evidence: filed "Infinite staircase" and its Check 3 (filed text line 55, line 58). CGHMP
Definition 1.2 is at CGHMP line 105. MSi25 §1.2b, lines 203–219, describes the alternating zigzag,
the accumulation point and the outer and inner corners, and does not use "staircase-shaped". The
model check is recomputed: `1 + ½ + ⅛ + ⋯ = 5/3`, with `a_acc = 2`.

## RT-SymplecticContactAndFloerTopologyDictionary~1b/F01 (P2) — applied differently

Changed: the flat assertion "Surgery data exist for every `L`-compressing disk" became "The section
states, to be proved", for `D` meeting the closure of `L` only in `γ`. It now has two steps with
routes: (a) a normal form `Ψ`, (b) a balanced model inside a star-shaped `N`. The model is fixed as
`δ₊ = [0, iε]`, `ℓ₊ = t + iε`. The Needs line cites CotangentLagrangian §§1.4, 4.1, 4.2, 4.5.

Why differently:

1. **§4.5, not §4.7.** CotangentLagrangian §4.7 needs a compact Lagrangian without boundary, and
   neither `D` nor a collar is one, so it cannot "supply the extension on the collar". The germ
   along `γ` comes from §4.5, applied to the compact circle `γ` with prescribed symplectic
   derivative. Then come fibre translations (§1.4) and relative Moser over `D` (§§4.1–4.2). §4.7
   stays as the boundaryless analogue.
2. **The closure hypothesis.** The adversarial pass on the new statement found it necessary.
   Counterexample: `L` accumulates at an interior point `q` of `D`. Then `Φ^{−1}(q)`, interior in
   `A_{δ₊}`, would lie in the closure of `A_{ℓ₊}`, which meets `A_{δ₊}` only in `∂A_{δ₊}`.
3. **Star-shapedness.** The old "may be taken star-shaped about `0`" fails for a bent `δ₊`, because
   the cone over an end arc leaves the tube. With a radial `δ₊` it holds.

PT20 Lemma 4.11 is checked at PT20 lines 1105–1123: a torus and one disk, with the Hamiltonian
adjustment taken from its reference [10]. The route spells that step out as two fibre translations.
The same change is made in the Layer 6 Dependencies, Scope and the CotangentLagrangian contract.

## RT-SymplecticContactAndFloerTopologyDictionary~1b/F02 (P2) — applied

Changed:

- SymplecticFieldTheory §6.1 is added to the Needs line of §5.5, to the Layer 5 Dependencies,
  Scope and its contract.
- A new Check of §5.5: over `ℚ`, an augmentation factors through `ℚ[t^{±1}] ⊗ A(V)` and becomes an
  SFT §6.1 augmentation. Witness: `ε(t) = −1`, `ε(a) = 0`. Control: the ungraded `ε(a) = 1` fails.
- CombinatorialHeegaardFloer §3.11 is cited in prose in §5.2 and in Scope, with a contract marked
  comparison only.

Evidence: the filed "Builds on" line and the Needs line of the filed CE algebra entry (filed text
lines 15 and 81). Both sections exist on main and state what is cited.

## RT-SymplecticContactAndFloerTopologyDictionary~1a/N02 (note) — disputed

The note suggests deleting HeegaardFloer §4.6f from the Needs line of §1.1, which defines the ball
`B²ⁿ(r)` and the cylinder `Z²ⁿ(r)` in `(ℂⁿ, ω₀)`. HeegaardFloer §4.6f states that ball, that
cylinder and the form `Im⟨v, w⟩ = Σ dx_j ∧ dy_j` (review `~1b`'s citation table, row 1.1). It is
therefore a true prerequisite of §1.1's definitions, and Convention 1 citing it as well does not
make the Needs entry wrong. Kept.

## Small corrections and notes applied

- `~1a/C01`: the §2.5 scaling Check now says what conjugation by `x ↦ sx` does. It carries `Γ_H`
  onto `Γ_{H_s}` but moves `S⁺` to the sphere of radius `s^{−1}`. The step therefore rests on the
  cited radius-independence (EH90), which is the cited conformality. Check: `h_s(y) = s h(y/s)`
  vanishes where `A_{H_s}(y) = s² A_H(y/s) ≤ 0` or `‖y‖ ≥ sρ`.
- `~1a/C02`: the second Check of §2.1 now reads "`C¹` on each of finitely many closed intervals
  covering a period". `t² sin(t^{−2})` shows the old wording does not imply Lipschitz.
- `~1a/N01`, `~1b/N03`: the Layer 10 Dependencies say "Layer 8". No section of Layer 10 cites
  Layer 9; the one "§9" in §10.3 is Man03 §9.
- `~1b/C01`: in §1.5, "vanishes on a nonempty open subset of `U`". At the pin, the field
  `exists_isOpen_eqOn_zero` of `TauCeti.IsHZNormalized` asks `U ⊆ W`
  (`TauCeti/Geometry/Symplectic/Capacity/HoferZehnder.lean`, line 131).
- `~1b/C02`: §2.5 now cites "GH18 §1, (1.3) and Example 1.8 (1.12)". Example 1.8 is at GH18
  lines 260–287, and (1.12) is `c_k(E(a)) = M_k(a)`. `sources.toml` is updated to match.
- `~1b/C04`: the §4.3 Check now says "the trivialization whose section `s_{τ′}` is `z` times the
  product one gives `1`". This agrees with the formula `c_{τ′} = c_τ + m d = 0 + 1`.
- `~1b/N01`: §5.5 now says "`ε(x) = 0` for every homogeneous `x` with `|x| ≠ 0`", and the same for
  `ρ`-graded augmentations. EN18 §4.1 (line 1101) says `ε` "sends elements of nonzero degree to 0".
  The README's argument that `|t_i| = 0` needs this.
- `~1b/N02`: §1.1 defines `B̄(r)`, the closed cylinder and `P̄(a)` with `≤`.
- `~1b/N04`: nothing to change (information for maintainers).
- `~1b/N05`: the local system of §6.3 is now `ℰ`, so `Φ` keeps one meaning (the embedding of §6.2).
- The "questions for the author" (1a: the merodromy pointed form; 1b: target or citation) are
  answered by the edits above: §6.2's existence statement is now a target.

## Checks

**Elaboration.** `lake env lean packages/SymplecticContactAndFloerTopologyDictionary/Suggested.lean`,
run from the content checkout, reports only the two expected warnings:

    Suggested.lean:104:8: warning: declaration uses `sorry`
    Suggested.lean:112:8: warning: declaration uses `sorry`

`Suggested.lean` is unchanged this round.

**Binder check.** `#check @name` was run for all six declarations in one scratch file. Each
elaborated type was compared with its README statement (§§1.1, 2.1, 2.2):

- `closedEllipsoid` and `ehzCapacity` keep `[Fintype ι]`.
- The two theorems carry `(∀ j, 0 < a j)`; `ehzCapacity_closedEllipsoid` also carries
  `[Nonempty ι]`.
- No binder is lost, and nothing changed.

**Dependency check.**

    depcheck: 83 roadmaps, 337 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. The edge count differs from the reviews' 346 because
the counts drift between runs.

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
    sections: 0 finding(s) against 1b31cc686ac7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Citation resolution.** `roadmaps resolve` finds no cross-roadmap citation and no Lean name that
fails to resolve.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.5 | SymplecticFieldTheory §6.1 | yes (main) | yes | augmentations `ε : A → ℚ` of a chain algebra and `I/I²`; the comparison uses only the notion |
| 5.2 | CombinatorialHeegaardFloer §3.11 | yes (main) | yes | bidegrees "in terms of the Thurston–Bennequin and rotation numbers of the grid"; prose comparison |
| 6.2 | CotangentLagrangian §1.4 | yes (main) | yes | fibre translation by a closed one-form is symplectic |
| 6.2 | CotangentLagrangian §2.2 | yes (main) | yes | exact Lagrangians (unchanged) |
| 6.2 | CotangentLagrangian §4.1 | yes (main) | yes | relative Poincaré lemma on a tube, primitive vanishing as a full tensor along `Q` |
| 6.2 | CotangentLagrangian §4.2 | yes (main) | in part | relative Moser for compact `Q` without boundary; the route says it applies the argument to a disk whose forms already agree near its boundary |
| 6.2 | CotangentLagrangian §4.5 | yes (main) | yes | germ along compact boundaryless `Q` (here the circle `γ`) with prescribed symplectic ambient derivative |
| 6.2 | HamiltonianReduction §§R1a.1, R1a.4 | yes (main) | yes | unchanged |
| 6.2 | AlgebraicTopology §§2.1, 6.4 | yes (main) | yes | unchanged |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.3 infinite staircase (filed form) | model on `[1, 2)`; integer corners; constant | model: corners `2 − 2^{−k}` → `a_acc = 2`, rise `½ + ⅛ + … = 2/3`, limit `5/3`; integer corners: 1 corner per unit interval, so none accumulate; constant: no corner | model yes, integer no, constant no | names exchanged |
| §3.3 CGHMP's sense | same three | model: infinitely many non-smooth points; integer corners: infinitely many on `[1, ∞)`; constant: none | yes, yes, no; the integer function separates the notions | Check 2 |
| §6.2 normal form, linear data | model circle over `iε`, `p = (√ε e^{iπ/4}, √ε e^{iπ/4})` | `n_D = −∂_{|y|²/2}` (towards `0`); `ℓ₊` direction gives `d arg w/dt = −1/ε`; `ω(n_D, c ∂_{arg(xy)}) = −c`, so `n_L = −∂_{arg(xy)}` points to `Re w > 0` | one side picked, as stated | new route |
| §6.2 Darboux coordinates | `x = r₁e^{iθ₁}`, `y = r₂e^{iθ₂}`; point `(1, 1)` | `ω₀ = dI₁∧dθ₁ + dI₂∧dθ₂ = dI₂∧d(θ₁+θ₂) + d(I₁−I₂)∧dθ₁`; on `µ = 0`, `|w| = r₁r₂ = 2I₂`; at `(1, 1)`, `ω₀((1,0), (i,−i)) = 1 = dµ∧dθ₁(∂_µ, ∂_{θ₁})` | agree | new |
| §6.2 closure hypothesis | `L = A_{ℓ₊} ⊔ P` with `P̄ ∩ int D = {q}`; closed `L` | first: `Φ^{−1}(q) ∈ closure(A_{ℓ₊}) ∩ int A_{δ₊} = ∅`, no data; closed `L`: `O′` shrinks to a collar | hypothesis needed and sufficient for the shrinking | added |
| §6.2 star-shaped `N` | `δ₊ = [0, iε]` radial; a bent `δ₊` | sector `|θ − π/2| < θ₀` plus a disc of radius `η₀`, inside a tube of width `η₁` when `(ε + η₁/2) sin θ₀ + η₁/2 < η₁`; bent arc: the cone over an end arc leaves the tube | holds for radial `δ₊` only | model fixed |
| §6.2 balancing | `ε = 1`, `η = 0.01` | tube weight `≤ 4πη + 2η log(1/2η) ≈ 0.126 + 0.078 = 0.20`; lobe at `|w| ≈ 1` of area `≈ 0.2` balances; winding `−1` around `0`, `+1` on the lobe | balanced | route stated |
| §6.2 assembly | `(π, µ)` proper | `(|x|²+|y|²)² = 4µ² + 4|π|²`; `(π,µ)^{−1}(δ₊ × {0}) = A_{δ₊}` | `O′ ⊃ π^{−1}(N₀) ∩ {|µ| < κ}` | none |
| §5.5 SFT comparison | unknot over `ℚ`; ungraded `ε(a) = 1` | `ε(∂a) = 1 + (−1)^{−1} = 0`; `ε([a,a]) = 0` resp. `2` | factors, resp. does not | new Check |
| §5.5 homogeneous rule | stabilized unknot, `|t| = −2` | `ε(t)` would be `0` and a unit | no augmentation, as the Check says | N01 |
| §2.5 scaling | conjugation `h_s(y) = s h(y/s)` | `γ^±(y/s)`, `sK(y/s)` vanish where `A_{H_s}(y) ≤ 0` or `‖y‖ ≥ sρ`; `sξ ∩ h_s(S⁺) = s(ξ ∩ h(s^{−1}S⁺))` | needs radius independence (cited) | C01 |
| §2.1 piecewise `C¹` | `t² sin(t^{−2})` | derivative `2t sin(t^{−2}) − 2t^{−1} cos(t^{−2})` unbounded at `0` | old wording false; new wording gives a bounded derivative per closed piece | C02 |
| §1.5 gloss | `S² ⊔ S²`, `U` one sphere, `F = c` on `U` | old gloss: admissible for all `c`, `c_HZ = ∞`; predicate: no open zero set in `U` | gloss now matches | C01 |
| §4.3 twist | `s_{τ′} = z s_τ`, unit disc | `z` has one zero of index `+1`; formula `0 + 1·1` | `1`, consistent | C04 |

## Filed text

| filed section | README | status |
|---|---|---|
| Infinite staircase | §3.3 | reworded: the filed definition under its filed name, with outer and inner corners, and filed Check 3 as the second Check (`~1a/F01`); CGHMP Definition 1.2 beside it as "an infinite staircase in CGHMP's sense" |
| Lagrangian disk surgery | §6.2 | corrected: `RT-SymplecticContactAndFloerTopologyDictionary~1b/F01`. Existence of surgery data is now a target, with the hypothesis that `D` meets the closure of `L` only in `∂D` (true of the filed example, an exact filling in `ℝ⁴`). The filed wording ("L an embedded exact Lagrangian surface … D an embedded Lagrangian compressing disk … replaces an annular neighbourhood of ∂D in L by the other Lagrangian annulus of the standard local model") presupposes the model for every compressing disk |
| Legendrian contact differential graded algebra | §5.4, with its filed Needs citation SymplecticFieldTheory §6.1 on the Needs line of §5.5 | corrected: F03, F04, F09 of the first review, as before. The filed citation of SymplecticFieldTheory §6.1 is now carried (`~1b/F02`) |
| Builds on: SymplecticFieldTheory (Layer 6 augmentations), CombinatorialHeegaardFloer (grid Legendrian invariants), CotangentLagrangian (§4.7 Weinstein neighbourhoods) | §5.5 (SFT §6.1); §5.2 and Scope (CombinatorialHeegaardFloer §3.11, comparison); §6.2 route and Scope (§4.7) | same for the first two (`~1b/F02`). For §4.7: cited as the boundaryless analogue; §6.2's Needs line cites §§1.4, 4.1, 4.2 and 4.5, because §4.7 does not state the normal form used (`~1b/F01`) |

## Beyond the filed text

- §6.2: the existence of surgery data as a target, with its hypothesis and two steps.
- §6.2: the Darboux coordinates `(|y|²/2, arg(xy); µ, arg x)` of the model on `{xy ≠ 0}`.
- §6.2: the side of `γ` in `L` picked by `ω(n_D, n_L) = 1`.
- §5.5: the SFT comparison Check, with its negative control.
- §5.2: the CombinatorialHeegaardFloer comparison sentence.
- The contract subsection for CombinatorialHeegaardFloer, and the extended CotangentLagrangian
  contract.
- The MSi25 §1.2b locator and the GH18 Example 1.8 locator.

No new source was fetched, and `needs-references.toml` was not written.

## Doubts about the filed text

The design report's doubt that SymplecticFieldTheory §6.1 is "not needed by the definition" is
resolved by carrying the citation as a comparison. The filed disk surgery presupposes a local model
for every compressing disk. That holds only when `D` meets the closure of `L` only in `∂D`, which is
recorded as the correction above.

## For the maintainer

- No name that another roadmap or board package cites changed. "Staircase-shaped" occurs nowhere
  else (roadmaps grep on main and the open heads; board packages).
- `Suggested.lean` and `additions.json` are unchanged.
- The new supplier citations (CotangentLagrangian §§1.4, 4.1, 4.2, 4.5; SymplecticFieldTheory §6.1;
  CombinatorialHeegaardFloer §3.11) are all roadmaps on main.

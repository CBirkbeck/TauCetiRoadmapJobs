# Review of TanglesLongKnotsAndSatellites (pull request #3779 at 612210c)

**Verdict:** needs changes

**Summary.** Changes are needed. There are seven findings. The mathematical ones are: a sign error in the Chebyshev recursion of §6.4 (e₂); two false clauses in Riley's normal form; a fibredness criterion that misses the unknot; a false meridian condition in the Check of 5.5; and a Lean closure theorem that only says two sets of isotopy classes have the same cardinality. The two structural findings are a supplier cycle through GraphManifolds and GeometricTopologyPartII, and a second owner, besides DiagrammaticCoherence, for the stacking and juxtaposition laws of tangles. There are also seven small corrections and one format note, and one fact (the 4-plat table of MPvL written inline as formulas) is left to the human reviewers.

## R01 (P1) — The citations of GraphManifolds close a supplier cycle with GeometricTopologyPartII, so the three roadmaps have no merge order

While the cycle stands, none of the three pull requests can merge first. This README cites GraphManifolds §1.3, §2.7, §3.2 and §3.3: in the Conventions (lines 124–128), in the *Needs* lines of 4.1 (line 463), 4.3 (line 515), 5.2 (line 582), 5.3 (line 627) and 5.5 (line 667), and in the supplier contract (line 924). At its open head, GraphManifolds cites GeometricTopologyPartII §§8.1–8.2 for the proofs of the JSJ theorems, in the *Needs* line of its §6.1 and in its supplier contract. At its open head, GeometricTopologyPartII cites this roadmap §§6.1–6.4 in the *Needs* lines of its §§7.1–7.3 and in its supplier contract. The dependency check reports `CYCLE among: GeometricTopologyPartII, GraphManifolds, TanglesLongKnotsAndSatellites`.

No stated result of this roadmap needs GraphManifolds. The README says itself that the Seifert structures serve "as checks on its group presentations" (line 50). The smallest change on this side has four parts:
- define the cable space here, for every `q ≥ 1`, as `V` minus an open tube around the cable curve (4.3 already computes its group from exactly that description);
- take the gluing of 5.2 from GeometricTopology 1.3 alone;
- drop the GraphManifolds sections from the *Needs* lines, from the fibre-slope comparison of 4.1, from the §2.7 comparison of 4.3 and from the graph-manifold remark of 5.5;
- delete the `### From GraphManifolds` contract.

Scope can still name GraphManifolds as the owner of the Seifert structures, as it already names GeometricTopologyPartII.

## R02 (P2) — `exists_closure_bijective` only says the two sets of isotopy classes are equinumerous; it does not state the closure theorem

As stated, the acceptance test for 2.1 can be passed without constructing any closure. Take any bijection β from isotopy classes of long knots to ambient isotopy classes of knots in `S³`, choose a representative `rep` of each knot class, and set `cl K := rep (β [K])`. Both conjuncts then hold: the first because β is injective, the second because it is surjective. Both class sets are countably infinite, so the statement follows from cardinality alone (`TauCetiRoadmap/TanglesLongKnotsAndSatellites/Suggested.lean`, lines 83–88). The docstring says the form "records only its two properties", but neither property mentions the map.

The smallest repair pins `cl`. Add a clause saying that, for `z ≠ 1` in `Circle`, `cl K z` is the inverse stereographic projection from `e₃` of `K (t z)`, where `t` inverts `t ↦ (t − i)/(t + i)`. Because `K` is the axis outside a compact set, this determines `cl K`: near `z = 1` it is a smooth reparametrization of a great circle (with `t = cot(θ/2)` one gets `z = e^{−iθ}` and image `sin θ e₁ + cos θ e₃`), so no smoothing is involved. Alternatively, name the closure theorem in the module docstring as not statable faithfully at the pins and drop the declaration.

## R03 (P2) — In §6.4 item 5 the value `e₂ = u + 1 − y` has the wrong sign: `e₂ = y − 1 − u`

With the printed sign, the recursion gives wrong Riley polynomials for `J(2, 2n)` when `n ≥ 2`, and it contradicts the README's own Checks. The entry is `e = (A W − W B)₁₂ = (λ − λ⁻¹) W₁₂ + W₂₂` with `W = ρ(a b⁻¹ a⁻¹ b)`. Here `W₁₂ = λ − λ⁻¹(1 + u)` and `W₂₂ = 1 − λ⁻² u`, so `e₂ = λ² + λ⁻² − 1 − u = y − 1 − u`.

Three independent checks give the same value:
- MPvL Proposition 3.7 gives `F_{2,1} = −Φ₋₂(r) Φ₁(r)(y − r) + 1 = y − r + 1`, which is `y − 1 − u` at `r = u + 2`;
- SurfaceGroupCharacterVarieties §0.7 gives the same `q₂`;
- at `n = 1`, `S₀ e₂ − S₋₁ = e₂` must be the trefoil value `y − 1 − u` of the Check at line 803.

With the printed sign, `n = 2` gives `z₂ e₂ − 1 = −F − 2`, where `F` is the `J(2, 4)` value of the Check at line 806, and `−F − 2` is not a unit multiple of `F`. Repair: `e₂ = y − 1 − u` (line 794).

## R04 (P2) — Two clauses of §6.4 item 1 about `ρ_{λ,u}` are false as written

The first clause (lines 769–770) is that `(λ, u)` and `(λ⁻¹, u)` "give conjugate representations in `GL₂(K̄)` but possibly not in `SL₂(K̄)`". Over an algebraically closed field, an intertwiner `g ∈ GL₂(K̄)` divided by a square root of `det g` lies in `SL₂(K̄)`, so conjugacy in `GL₂` and in `SL₂` coincide. At `u = 0` with `λ² ≠ 1` the two representations are not conjugate even in `GL₂(K̄)`: `ρ_{λ,0}` has the unique invariant line `e₁`, on which `a` and `b` act by `λ`, and `ρ_{λ⁻¹,0}` acts there by `λ⁻¹`. Solving `gA(λ) = A(λ⁻¹)g`, `gB(λ,u) = B(λ⁻¹,u)g` at `λ = 2` gives:
- for `u = 1`, the multiples of `[[1, 3/2], [3/2, 1]]`, of determinant `−5/4`;
- for `u = −2`, an intertwiner of determinant `17/8`;
- for `u = 0`, only the singular multiples of `[[0, 1], [0, 0]]`.

The source makes the same mistake (Source issues).

The second clause (lines 771–772) is that `ρ_{λ,u}` "is irreducible iff `u ≠ 0`". This is false for `ρ_{λ,u}` as the preamble defines it, on `F(a, b)`. The vector `(1, λ⁻¹ − λ)` is an eigenvector of `A(λ)` (eigenvalue `λ⁻¹`) and of `B(λ, u)` (eigenvalue `λ`) exactly when `u = λ² + λ⁻² − 2`; for example `λ = 2`, `u = 9/4`. Equivalently, `tr[A, B] − 2 = (z − 2)(z − y)` with `z = tr AB = y − u`. The clause is true for a `ρ_{λ,u}` that factors through `G`, because conjugate `a, b` act on an invariant line by the same character; this is also how MPvL state it, for representations of the knot group.

Repair:
- "`(λ, u)` and `(λ⁻¹, u)` have the same character; when `ρ_{λ,u}` factors through `G` and `u ≠ 0` they are conjugate in `SL₂(K̄)`, and for `u = 0`, `λ² ≠ 1` they are not conjugate even in `GL₂(K̄)`";
- "a `ρ_{λ,u}` that factors through `G` is irreducible iff `u ≠ 0`".

## R05 (P2) — The Check of 5.5 names the wrong element as the companion meridian: `m₁^c x₁^d` with `p₁c + q₁d = 1` is not a meridian in general

A reader who follows this Check writes down the wrong amalgamating map for iterated cables. In `⟨x₁, m₁ | x₁^{q₁} = m₁^{p₁}⟩`, which is 4.3's filling and the group of `T(q₁, p₁)` with `u = x₁`, `v = m₁`, abelianization sends `x₁ ↦ p₁` and `m₁ ↦ q₁`. This follows from 4.3's Winding Check: `m = q μ_K`, and `x^q = m^p l^q` with `l = 0` gives `x = p μ_K`. So `m₁^c x₁^d ↦ q₁c + p₁d`.

For `(p₁, q₁) = (3, 2)`, the pair `(c, d) = (−1, 2)` satisfies `p₁c + q₁d = 1`, but `m₁⁻¹ x₁²` abelianizes to `4`; the pair `(1, −1)` gives `−1`. 4.1, applied to `T(q₁, p₁)`, requires `q₁c + p₁d = 1`. Repair: write `q₁c + p₁d = 1` at line 664.

## R06 (P2) — "`J(2m, 2n)` is fibred iff `|mn| = 1`" fails for `mn = 0`: the unknot is fibred

The criterion is stated with no restriction on `m, n` (lines 749–752). For `mn = 0`, `J(2m, 0)` and `J(0, 2n)` are unknots (6.1), with `Δ = 1` monic, and the unknot is fibred by the disc. MPvL, right after Lemma 7.3, list the unknot `J(0, l) = J(k, 0)` among the fibred `J(k, 2n)`. Repair: "fibred iff `|mn| ≤ 1`, so the nontrivial fibred ones are the trefoils and the figure-eight".

## R07 (P2) — Stacking and juxtaposition of geometric tangles, with associativity, units and interchange, are already owned by DiagrammaticCoherence §1.1

Two roadmaps plan the same constructions on the same carriers, with no single owner. Section 1.1 here (lines 154–160) proves that stacking and juxtaposition are well defined on relative isotopy classes, associative and unital, and satisfy the interchange law. Scope (lines 823–824) claims "their stacking and juxtaposition monoids".

DiagrammaticCoherence (on main) §1.1 already plans this. It builds spatial realizations of diagrams (the coupon-free ones are tangles) with gluing, rescaling and insertion, and proves the "associativity and unit/tensor/interchange laws geometrically", building the relative isotopies where collar and rescaling choices differ. GeometricTopology's *Downstream consumers* section gives DiagrammaticCoherence "the tangle categories ... built on these carriers", and those carriers are 4.2.8's relative tangles, which this README's Conventions adopt (line 86). The README says it uses "only the monoid structures above" (line 175), but that sentence does not separate the two roadmaps: these laws are the monoidal structure.

Repair: cite DiagrammaticCoherence §1.1 for the stacking and juxtaposition laws, transported to the cylinder by the corner smoothing of the Conventions. Keep as targets here the braid comparison and the bijection with ball tangles, and adjust Scope.

## C01 — `twoStrandGroup_of_injective` asks an implementer for little and is not a headline

It is Mathlib's `Monoid.PushoutI.of_injective` once `n ↦ (ab)ⁿ` and `n ↦ μⁿ` are injective. The hypothesis gives this for `μ`, and for `ab` it is the infinite order of `ab` in `F(a, b)`. The README itself says "Mathlib's `Monoid.PushoutI.of_injective` applies" (line 393). The statement 3.3 exists for, that the fundamental group of the exterior is this amalgam, is not statable at the pins. Would you mark the lemma as a sanity check of `TwoStrandGroup` in its docstring, or move it to the README as a Check?

## C02 — The locator for Riley's criterion applied to `wₖ⁻ⁿ` should be MPvL Proposition 3.7

MPvL Proposition 2.2 concerns the word `W` of the Schubert-form presentation (their (1)–(2)). Proposition 3.7 states, for all integers `k, n`, that the entries of `A Wₖⁿ − Wₖⁿ B` generate the ideal of `F_{k,n} = f_n(tr Wₖ) F_{k,1} − f_{n−1}(tr Wₖ)`. That is item 2 for `v = wₖ⁻ⁿ`, and it is also item 5's recursion, with `f_j = S_{j−1}`. Add it to item 2 (lines 776–777), to item 5, and to the docstring of `exists_lift_doubleTwist_iff`.

## C03 — Two sentences misdescribe SurfaceGroupCharacterVarieties §0.7

Item 5 (lines 795–796) says §0.7 is the coordinate-free form of the recursion "for `k = 4`". At the revision's head, §0.7 states the identity for every `k`, with `k = 4` as its worked case, so item 5 is the (1, 2) entry of its third item for every `k`. *Downstream consumers* (lines 868–869) says that roadmap "uses the word `w₄` of §6.2". In fact §0.7 defines `W_k` itself and only remarks that it is this roadmap's `wₖ`; as written, the line describes a consumer edge from a roadmap earlier in the merge order back to this one. Would "states the same identity for every `k`" and "§0.7 states the matrix identities for the same words" do?

## C04 — The Conventions' definition of a pattern conflicts with the hypotheses of Layer 5

The Conventions (lines 116–117) require a pattern to meet every meridian disc, which makes `w_geom(P) ≥ 1` automatic. But 5.1's "iff `w_geom(P) ≥ 1`", its *Unknotted pattern* Check (`w_geom = 0`), and the hypothesis `w_geom(P) ≥ 1` of 5.2–5.5 all treat patterns with `w_geom = 0`. GeometricTopology 4.11 imposes no such condition. Dropping the clause from the Conventions makes them agree.

## C05 — In the surjectivity sketch of 2.1 the midpoint, not its antipode, goes to the north pole

As written (lines 273–274), the knot misses `∞` after the move, so its stereographic image is not a long knot. The midpoint of the great-circle segment must be moved to the north pole.

## C06 — The reason given in the first Check of 1.1 is false

"Stacking preserves the number of arcs joining the bottom to the top" (line 180) is false: `σ₁` has two such arcs, and its stack with the cap–cup tangle has none. What holds is that a stack has at most as many such arcs as each factor, so any stack with the cap–cup tangle has none and is not the vertical tangle.

## C07 — The route of 5.4 does not name a definite space

Lines 634–636 describe the preimage of `X_J` as "gcd-many copies ... of the `w`-fold cyclic cover of the infinite cyclic cover of `X_J`". The map `π₁(X_J) → ℤ` is `w` times the abelianization, so the preimage is `|w|` copies of the infinite cyclic cover of `X_J` when `w ≠ 0`, and `ℤ` copies of `X_J` when `w = 0`. The Mayer–Vietoris formula that follows is right.

## N01 — `Suggested.lean` uses seven `import Mathlib.<submodule>` lines (lines 1–7) instead of the single line `import Mathlib` followed by the four `TauCeti.*` modules.

## Questions for the author

- Is `[CharZero K]` needed in `exists_lift_doubleTwist_iff`? For every `k ∈ [−6, 6]` and `n ∈ [−3, 3]`, the (1, 2) entry of `ρ(v)A − Bρ(v)` is `F_v` identically, and the other three entries are `F_v` times integral Laurent polynomials. That would give the equivalence over every field. I found no source for the integral form, since MPvL prove the ideal statement over `ℚ` and Riley's paper could not be read, so I did not raise this as a correction.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 tangles, stacking, braids | `σ₁ ∈ B₂`; cap–cup `(2,2)`-tangle; `σ₁²` | through-arcs: vertical 2, `σ₁` 2, cap–cup 0, cap–cup·`σ₁` 0; `σ₀² : x₀ ↦ x₀x₁x₀x₁⁻¹x₀⁻¹` (GT 4.2.8) | true; Check's reason false; laws owned by DiagrammaticCoherence §1.1 | C06, R07 |
| 1.2 exteriors | vertical `n` strands; one circle; long trefoil | Mayer–Vietoris: `H₁ = ℤ^{a+c}`, `H₂ = ℤ^c`; vertical: `ℤⁿ`, `0`; trefoil centre `⟨u²⟩ ≠ 1` | true | none |
| 1.3 closures | `σ₁² ∈ B₂`; vertical `n` | relations `x₂ = x₁x₂x₁⁻¹`, `x₁ = x₁x₂x₁x₂⁻¹x₁⁻¹` give `ℤ²`; vertical gives `Fₙ` | true | none |
| 2.1 closure theorem (sketch) | antipode vs midpoint at the north pole | antipode at the pole: knot misses `∞`, image not a long knot | sketch slip | C05 |
| 2.2 string links | `A₁₂`, `A₂₃` in `P₃` | `A₁₂ ≠ A₂₃A₁₂A₂₃⁻¹`, same closure by conjugation invariance | true; Habegger–Lin unread | none |
| 3.2 string-link groups | loop-theorem disc; long trefoil | disc `D`, subdisc `D'` with `k ≥ 1` points, arcs trapped in the ball `D ∪ D'`; `ℤ →` nonabelian group not onto | true | none |
| 3.3 parallel strands | unknot; trefoil; abelianization | `F(a,b) ∗_{ab=μ} ℤ = F(a,b)`; `H₁ = ℤ²`, `μ = a + b`; `aλ⁻¹a⁻¹λ` alternating, length 4, image `[μ, λ⁻¹] = 1` | true | none |
| 4.1 torus-knot group | `(2,3)`, `(2,5)`, `(0,1)`, `(1,5)` | `x = v⁻¹u`, `y = u⁻¹v²` inverse to `u = xyx`, `v = xy`; `u²μ⁻⁶ ↦ 0`; `b⁻²a = x`; `(0,1)`: `⟨u,v | v = 1⟩ = ℤ` | true | none |
| 4.2 centre (restated) | `⟨u,v | u² = v²⟩`; `(2,3)` | abelianization `ℤ ⊕ ℤ/2`; quotient `C₂ ∗ C₃`; GT 8.5.2 owns it | true, not a target | none |
| 5.2 satellite group | `J = U`; linking under `h`; `H₁` | `μ_A ↦ λ_U = 1` recovers `P(U)`; `lk(hx, hy) = lk(ιx, ιy) + 0·w(x)w(y)`; `λ_A ∼ w μ_P` | true | none |
| 5.3 Schubert, cables | Whitehead; `C_{3,2}(T)`; cable surface | `g(V,W) = 1`, `w = 0`, so `g = 1`; `2·1 + 1 = 3`; `χ = −|p|(q−1)`, `b = q+1`, so `g = (|p|−1)(q−1)/2` | true; Schubert, Schultens unread | none |
| 5.4 Seifert formula | `C_{3,2}(T)`; `w = 0` | `(t−1+t⁻¹)(t²−1+t⁻²)`, breadth `6 = 2·3`; `w = 0`: `H₁(X̃_J)/(t−1) = 0` | true; route garbled | C07 |
| 5.5 iterated cables (Check) | `(p₁,q₁) = (3,2)`, `(c,d) = (−1,2), (1,−1)` | `x₁ ↦ 3`, `m₁ ↦ 2`; `m₁⁻¹x₁² ↦ 4`, `m₁x₁⁻¹ ↦ −1` | Check false | R05 |
| 6.1 `J(k,l)`, two-bridge form | `J(2,4)`, `J(−2,3)`, `J(4,2)`; determinants | `−4/7 ≡ 3/7`; `q = 3, 5` with `3·5 ≡ 1 mod 7`; determinants `3, 5, 7, 9, 1` | true (MPvL §2.3) | none |
| 6.2 presentations | `(k,n) = (2,1), (1,1), (k,0)` | `aw₂ = w₂b ⟺ aba = bab`; `a·ab = ab·b ⟹ a = b`; `n = 0`: `ℤ` | true | none |
| 6.3 Alexander, genus, fibred | `V = [[εm,1],[0,εn]]`; `mn = 0` | `det(V − tVᵀ) = mn(1−t)² + t`; `det(V + Vᵀ) = 4mn − 1`; `mn = 0`: `Δ = 1`, unknot fibred | fibredness clause false at `mn = 0` | R06 |
| 6.4 items 2–5, Checks | 91 pairs `k ∈ [−6,6]`, `n ∈ [−3,3]` | `F ∈ ℤ[u,y]`; all entries `≡ 0 mod F`; `deg_u F = (|2kn−1|−1)/2`, leading `±1`; `F(λ,0) = ±Δ(λ²)`; `z₂` right, `e₂ = y−1−u` | `e₂` sign wrong | R03 |
| 6.4 item 1 | `λ = 2`, `u ∈ {1, −2, 0, 9/4}` | intertwiner determinants `−5/4`, `17/8`, `0`; common eigenvector `(1, −3/2)` at `u = 9/4` | two clauses false | R04 |
| `exists_closure_bijective` | any bijection of the class sets | `cl K := rep(β[K])` satisfies both conjuncts | equinumerosity only | R02 |
| `twoStrandGroup_of_injective` | `φ₀ = zpowersHom (ab)`, `φ₁ = zpowersHom μ` | both injective (infinite order), then `Monoid.PushoutI.of_injective` | true, asks little | C01 |
| `nonempty_knotGroup_torusKnot_mulEquiv` | `(0,1)`, `(1,5)`, `(2,3)` | `ℤ`, `⟨u,v | u = v⁵⟩ ≅ ℤ`, braid group `B₃` | true | none |
| `exists_lift_doubleTwist_iff` | `n = 0`; `k = 0`; 91 pairs | relator `ab⁻¹`, `A ≠ B`, `F = 1` (both sides false); (1,2) entry `= F` | true | question |
| `exists_conj_rileyA_rileyB` | parabolic; diagonalizable; shared eigenline | label `λ` so that `L_b(λ⁻¹) ∉ {L_a(λ), L_a(λ⁻¹)}`; square root of upper-right entry | true | none |
| `exists_mvPolynomial_rileyValue_doubleTwist` | 91 pairs, `k` odd and negative | all in `ℤ[u,y]`, e.g. `J(4,−2)`: `u⁴ + (7−y)u³ + …` | true | none |

- Downstream use: Riley's criterion for `J(k, 2n)` (consumed by GeometricTopologyPartII §§7.1–7.2), 6 clauses: knot `J(k,2n)` → 6.1 (GeometricTopology 4.2, 4.10.1); group `≅ ⟨a,b | a wₖⁿ = wₖⁿ b⟩` → 6.2, `DoubleTwistGroup`; `A(λ)`, `B(λ,u)` → `rileyA`, `rileyB`; Riley value → `rileyValue`; extension iff `F = 0` → `exists_lift_doubleTwist_iff`; normal form → `exists_conj_rileyA_rileyB`.
- Downstream use: torus-knot group, 4 clauses: torus knot → `TauCeti.torusKnot`; knot group → `TauCeti.SmoothCircleEmbedding.KnotGroup`; presented group → `TorusKnotGroup`; isomorphism → 4.1 via GraphsOfSpaces 6.2, `nonempty_knotGroup_torusKnot_mulEquiv`.
- Downstream use: Schubert's genus formula, 6 clauses: satellite, pattern, winding and wrapping → GeometricTopology 4.11; `X_J` → GeometricTopology 5.1; incompressibility → 5.1 (GeometricTopology 8.1); genus → GeometricTopology 4.3; `g(V,P)` → 5.3; formula → 5.3 (no satellite carrier at the pins, as the docstring says).
- Downstream use: closure theorem, 4 clauses: long knot → `LongKnot`; isotopy → `LongKnot.Isotopic`; closure map → 2.1 only, unpinned in Lean (R02); knots and isotopy in `S³` → `TauCeti.SmoothCircleEmbedding`, `TauCeti.SmoothEmbedding.SmoothAmbientIsotopic`.
- Source locators checked against the text: 14. MPvL §1 and Figure 1, §2.2.1, §2.2.2, Propositions 2.1, 2.2, 3.7, Remark 2.3, §2.3 (equations (4)–(6), Figure 4, the 4-plat table, the symmetries), Lemma 7.3 and the fibred list after it; Hatcher Example 1.24, p. 47; Budney §2 and Figure 2.
- Library declarations opened at the pins: `TauCeti.torusKnot`, `TauCeti.SmoothCircleEmbedding.KnotGroup`, `TauCeti.SolidTorus`, `TauCeti.whiteheadLink`, `TauCeti.GraphOfGroups.π₁Tree.of_injective_segment`, `TauCeti.BraidGroup.pureSubgroup`, `TauCeti.linkExterior`; Mathlib `FundamentalGroup.mul_def` (it confirms that `p * q` traverses `q` first), `Monoid.PushoutI.of_injective`, `injective_zpow_iff_not_isOfFinOrder`.
- Cross-roadmap citations resolved: GeometricTopology on main (1.1, 1.3, 1.5, 3.3, 4.1, 4.2, 4.2.8 with Artin.P/A/G/T and its *Pure braid* Check, 4.3, 4.3.4, 4.4, 4.4.7, 4.4.8 with Hypothesis 4.4.8b and item 3, 4.4.9, 4.6.5, 4.10, 4.10.1, 4.11, 4.11.2, 4.12.1, 5.1, 5.2, 6.2, 8.1, 8.4–8.5, 8.5.2); GraphsOfSpaces §§5.1, 6.1, 6.2 at its head; GraphManifolds §§1.3, 2.7, 3.2, 3.3 at its head; SurfaceGroupCharacterVarieties §§0.1, 0.4, 0.7 at the revision's head (named in the description) and §7.5; AlgebraicTopology 1.4; FreeGroupsAndLimitGroups 4.3; DiagrammaticCoherence Layers 1 and 7. All resolve.
- Dependency check output: `CYCLE among: GeometricTopologyPartII, GraphManifolds, TanglesLongKnotsAndSatellites`; `CYCLE through open pull requests: TanglesLongKnotsAndSatellites (#3779) cites GraphManifolds; GraphManifolds (#3772) cites GeometricTopologyPartII; GeometricTopologyPartII (#3784) cites TanglesLongKnotsAndSatellites`; `depcheck: 49 roadmaps, 240 edges, 2 problem(s)`. The roadmap is last in the candidate merge order; no UPWARD line.
- Automatic checks: the import rule (real, N01) and the cycle (real, R01); none set aside.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings only. `#check @name` for the six theorems gives types that match the README, with no section binder lost.
- One-tactic probe: none of the six theorems closes in one tactic. `twoStrandGroup_of_injective` reduces to `Monoid.PushoutI.of_injective` plus infinite order (C01).
- Overlap check: read GraphManifolds, GeometricTopologyPartII, GeometricTopology (main and its two open revisions), FourDimensionalTorusSurgery, DiagrammaticCoherence and KhovanovHomology. Shared objects and their owners: Riley's normal form, criterion and polynomial and the `J(k,l)` groups, owned here and consumed by GeometricTopologyPartII §7.1; the centre of torus-knot groups, owned by GeometricTopology 8.5.2 and restated here as a non-target; cable spaces as Seifert spaces, owned by GraphManifolds §3.2; the matrix double-twist identities, owned by SurfaceGroupCharacterVarieties §0.7; the stacking and juxtaposition laws of geometric tangles, owned by DiagrammaticCoherence §1.1 and also claimed here (R07). Ownership against the open pull requests was checked with the heads supplied.

Source independence: 14 passages compared with 3 sources (MPvL, Hatcher, Budney); the longest shared runs are four words of forced wording ("Alexander polynomial is monic", "pulling one knot through"). The largest share is MPvL, with 15 of 33 source citations. Contents compared with MPvL: independent. MPvL's §§1–7 (character-variety models, genera, Newton polygons) meet only Layer 6, in a different order, and Layers 1–5 follow no single source.

Research link: Layer 6 supplies the `J(k,l)` groups, Riley's normal form and the Riley polynomial with its Chebyshev recursion, which Macasieb–Petersen–van Luijk (2011) use to model the `SL₂(ℂ)` and `PSL₂(ℂ)` character varieties of these knots; Layer 5 states Schubert's genus formula (1953) and Seifert's Alexander polynomial formula (1950) for satellites. This rests on the README (§6.4, Downstream consumers) and on MPvL §§2–3.

## Not verifiable

- Riley 1984, Theorem 1: no legal copy (Quart. J. Math., paywalled); MPvL cite it for the same statement.
- Schubert 1953, Kapitel II: the DOI resolves only to a paywalled page.
- Schultens 2021, Theorem 2: no legal copy found.
- Hoste–Shanahan 2004, Proposition 1: no legal copy; MPvL cite it for presentation (4).
- Habegger–Lin 1990, §1: the publisher refused the landing page.
- Burde–Zieschang, Proposition 3.28, Chapter 12 and Proposition 13.26: book, no legal copy; MPvL cite 13.26 for the same fact.
- Rolfsen §§3.C and 3.D, Lickorish Theorem 6.15, Seifert 1950: book, paywalled or no legal copy.

## Source issues

- **Error** in MPvL at Remark 2.3, p. 9: the source says the representations for `(λ₀, r₀)` and `(λ₀⁻¹, r₀)` are conjugate only in a larger group, not in `SL₂(ℂ)` when `r₀ = 0`; it should be that for `r₀ ≠ 2` they are `SL₂(ℂ)`-conjugate, and for `r₀ = 2`, `λ₀² ≠ 1` not conjugate even in `GL₂(ℂ)`; affects a stated result.

## For the human reviewers

- README 6.1, lines 687–689, restates inline, with the locator, the four continued-fraction words of the 4-plat table of MPvL §2.3. I treated them as formulas, not as reused material.

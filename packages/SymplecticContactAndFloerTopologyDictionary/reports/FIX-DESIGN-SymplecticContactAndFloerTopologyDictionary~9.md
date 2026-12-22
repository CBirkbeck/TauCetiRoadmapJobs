# FIX-DESIGN-SymplecticContactAndFloerTopologyDictionary~9

This round repairs the design against review REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~8
(at fe5bb77). The review has three findings, F01, F02 and F03 (all P2; its adversarial table calls
them R01–R03), one small correction C01 and no format notes. All three findings were checked against
the cached sources and the suppliers on main, and all three hold. The small correction C01 is true
and is applied in §10.3. It is not disputed, so it has no section of its own. What was done for it:
- §10.3 now defines `G_s` as the Spinᶜ automorphisms covering the action and preserving `B₀`. It
  shows that the kernel is the constant circle: such an automorphism commutes with Clifford
  multiplication, and connectedness gives constancy.
- It cites the splitting (KPT26 §4.1, printed p. 9, lines 402–408) and makes the chosen splitting
  part of the data. It says that two splittings differ by a character twisting the spinor action.
- The review's `p = 3` witness is a new Check (plan test `splitting_twist`), and the splitting
  argument is the plan test `splitting_exists`.

Files changed:
- `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`
- `packages/SymplecticContactAndFloerTopologyDictionary/design/plan.json`
- `packages/SymplecticContactAndFloerTopologyDictionary/sources.toml` (the `locator` and `cited_for`
  fields of CW, Man03, Man16 and KPT26 only)

No section was added, removed or renumbered, no supplier addition was made, and no source was
fetched: every locator was checked against the cached extractions. The plan still has 39 targets,
now with 152 tests (seven added). The design stage has no `Suggested.lean`, so no Lean was
elaborated and no `#check` comparison of binders was possible.

## F01 (P2) — applied

Old → new. §6.3's last Check called the dual-cycle merodromies "the cluster `A`-coordinates of a
seed" for every filling. Now: the intersection matrix is only a possible exchange matrix (`𝔽₂`
witness), and a new Check cites CW Theorem 1.1 only for its canonical filling and system,
merodromies as functions on the toric chart, frozen variables from the completion.

Evidence.
- CW Theorem 1.1, printed pp. 3–4 (CW lines 128–160), has these hypotheses: a complete grid plabic
  graph `G`; its canonical filling `L(G)` and canonical compressing system `S`; any completion of
  `S` to a basis `B` of `H₁(L, T)`; and merodromies "defined on the open chart
  `(ℂ^×)^{b₁(L,T)} ⊂ M(Λ, T)`".
  - (i) The merodromies extend to regular functions.
  - (ii) The duals of `S` give irreducible functions and the others give units.
  - The final paragraph gives the cluster `A`-structure with quiver `Q(B)`, whose mutable vertices
    are the cycles of `S`.
- CG24 §1, printed pp. 1–2 (CG24 lines 59–74), defines `Lag^c(Λ_β)` as the pairs `(L, Γ)`
  "satisfying the condition that `A(Γ)` are cluster coordinates". This is a condition on the pair,
  not a theorem about every pair.
- The review's witness was checked: over `𝔽₂`, `k^× = {1}`, so every merodromy of every framed local
  system is `1`, and the nonzero polynomial `X − 1` vanishes on that value.

The merodromy definition, the homomorphism statement and the intersection-matrix Check keep their
generality, as the review asks.

Pattern. Every other claim about seeds and cluster coordinates was searched for. These were found:
- `plan.json`'s §6.3 record, which is restated and gains the tests `values_not_seed` and
  `cluster_comparison_scope`;
- the Scope paragraph of cited remarks, which now lists CW Theorem 1.1 as a cited result.

The Summary and the plan summary make no cluster claim. §6.2's mention of PT20's "Lagrangian seed"
is a name, not a claim, and is unchanged. The `sources.toml` locator and `cited_for` of CW now name
Theorem 1.1.

## F02 (P2) — applied

Old → new. §10.3 wrote `n = ind_ℂ(D⁺) − (c₁(s_X)² − σ(X))/8` without saying which Fredholm
operator `D⁺` is. A new paragraph now names the inputs: the product collar `dt² + g` with outward
`∂_t`, `s_X|_Y = s`, and `Â` pulled back from `B₀^t`. It defines `c₁(s_X)²` rationally and puts
`D⁺_Â` on the spectral domain. The four-ball example is a new Check.

Evidence. The spectral domain is `p^0_{−∞}(φ̂|_Y) = 0`: eigenvalues `≤ 0` of `D_{B₀}` are removed,
the kernel included.
- Man03 §6, printed p. 908 (Man03 lines 818–835), takes a collar `[0, 1] × Y` with
  `∂X = {1} × Y`, a Spinᶜ structure extending the one on `Y`, and `Â` equal on the end to the
  pullback of the flat `A₀`. It defines `D^±_Â` "with spectral boundary conditions as in [2]".
- Printed p. 910 (lines 887–891) says that `∂_t` is the outward normal, so that the
  Atiyah–Patodi–Singer theorem is applied with `−∂̸` as the boundary operator.
- §9, printed p. 917 (lines 1132–1133), writes the condition as `p^0 i^*(φ̂) = 0`, with `p^0` the
  projection onto `V^0 = V^0_{−∞}`. Here `V^µ_λ` is the span of the eigenvectors with eigenvalues
  in `(λ, µ]` (Man03
  lines 79–80 and 423–424), so the eigenvalue `0` is included.
- The README's eigenvalue convention for `V^µ_λ` is the same, so `p^0_{−∞}` reads correctly there.

The review's counterexample was recomputed, including the existence of `v`. See the table below.

The Fredholm property and the eta-invariant formula are cited, not proved, as the review allows. No
roadmap on main or at an open head states the Atiyah–Patodi–Singer boundary problem: `roadmaps
grep` for "Atiyah–Patodi–Singer", "spectral boundary condition" and "eta invariant" finds only a
source title in InstantonFloerTheory. SeibergWittenTheory's Convention 1 restricts to closed `X`, and
SpinGeometry's bases are boundaryless. So the cited facts are added to the Scope's list of cited
remarks. Man03 takes `X` simply connected. The README states that the index and signature theorems
it uses do not need this: the formula `n = ½(η_dir − k − η_sign/4)` on printed p. 910 involves only
`Y`.

Needs. §10.3 now also needs §8.2 (`D_{B₀}`), FourManifolds §4.1 (Spinᶜ structures with boundary
restriction) and SpinGeometry §§3.3 and 6.1 (the compatible connection and the Dirac operator).
- The Layer 10 Dependencies list these sections.
- The FourManifolds contract now reads "Used in §§8.2, 10.3"; the SpinGeometry contract already
  listed §10.3.
- `plan.json`'s §10.3 record gains these prerequisites, the hypotheses on `(X, s_X)`, `Â` and the
  collar, and the test `spectral_domain`.

Pattern. The README writes `ind_ℂ(D⁺)` nowhere else, and §8.4 and §9.2 use only three-dimensional
Dirac operators. The Lens-space Example ("`n(Y, s, g)` are rational") is consistent with the new
range `(1/8|H₁|)ℤ`; see the computed row below.

## F03 (P2) — applied

Old → new. §10.3 called the `(S¹ × ℤ/p)`-equivariant type "a space of type `ℤ_p`-SWF". Now it is
the formal desuspension `Σ^{−V^0_λ} I^µ_λ`, with `n` kept beside it; for `p` prime a suitable
representation suspension has a finite CW representative of type `ℤ_p`-SWF (sphere fixed set, free
circle action off it). New Check: `Σ^{−1}Σ^∞S⁰`.

Evidence.
- KPT26 Definition 5.1, printed p. 15 (KPT26 lines 719–724), requires a pointed finite
  `(S¹ × ℤ_p)`-CW complex.
- §4.1, printed p. 9 (lines 420–423), defines `SWF(Y, t, g_Y) := Σ^{−V^0_λ} I^µ_λ` "in certain
  equivariant stable homotopy category".
- Printed p. 16 (lines 727–729) asserts the space property only "with a certain stabilization by
  `S¹ × ℤ_p` vector spaces".
- Definition 5.2 (lines 737–741) keeps `n` apart, through `d_j(Y, t) = d_j(SWF) − 2n`.

Pattern: the `Pin(2)` sentence of the same paragraph is repaired the same way. It said that the
homotopy type's "circle-fixed points form a sphere `(ℝ̃^s)⁺`". It now says that the type is the
formal desuspension, and that for suitable index pairs the index `I^µ_λ` itself is a space of type
SWF (Man16 Definition 2.7 and Lemma 3.6; Man16 lines 363–366 and 819–862).
- Man16 Lemma 3.6 proves exactly this for the index, not for the desuspension.
- The circle case is already stated as a formal object `(Σ^{−V^0_λ} I^µ_λ, 0, n)`.
- The fixed-point Check of §10.3 already says that desuspension lowers the sphere's dimension to `0`,
  so it was not changed.
- §10.2's mention of the `Pin(2)` and `S¹ × ℤ/p` instances calls them objects of the category, which
  is correct.
- The Example "`SWF(S³) = S⁰`" is the object `(S⁰, 0, 0)`, which Man03 §6 identifies with `S⁰`, and
  is correct.

In `plan.json`, §10.3's statement is restated and gains the test `desuspension_not_space`. The
`sources.toml` locators of Man16 and KPT26 name the definitions and the lemma used.

Restricting to `p` prime is not imposed on the construction. The filed text allows any `ℤ/p`. The
splitting exists for every `p ≥ 2`: a lift `g̃` of a generator has `g̃^p = c` in the central circle,
and `(z g̃)^p = 1` for `z^p = c^{−1}`. So primality is required only where KPT26 Definition 5.1 and
§5.1 need it, for the representatives of type `ℤ_p`-SWF.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.3 merodromy values versus cluster variables | `k = 𝔽₂`, trivial local system, any `η` | `k^× = {1}`, so `A_η = 1`; `X − 1 ≠ 0` and `(X − 1)(1) = 0`; seed variables are algebraically independent | a value is not a coordinate function | Check restated |
| §6.3 intersection matrix | once-punctured torus; disjoint curves | `±[[0,1],[−1,0]]`, determinant `1`; zero matrix | the matrix is a possible exchange matrix only | Check kept, sentence added |
| §6.3 CW count of frozen variables | `L` connected, genus one, one boundary component; `|T| = 1`, `2` | `rank H₁(L, T) = b₁(L) + |T| − 1 = 2`, `3`; with `S` of two curves this leaves `0`, `1` frozen | consistent with "duals of `S` mutable, the others frozen" | new Check |
| §10.3 domain of `D⁺` | flat `B⁴`; `m = 0, 1, 2` | `(ρ̂(e₁)ρ̂(e₃))(ρ̂(e₁)ρ̂(e₂)) = −(ρ̂(e₁)ρ̂(e₂))(ρ̂(e₁)ρ̂(e₃))`, so `±i` both occur; `ρ̂(e₁)ρ̂(e₂)v = −iv` ⇔ `(ρ̂(e₁) + iρ̂(e₂))v = 0`; `D⁺(z^m v) = m z^{m−1}(ρ̂(e₁) + iρ̂(e₂))v = 0`; degrees `0, 1, 2` independent | infinite kernel without a boundary condition | definition, Check |
| §10.3 sign of the spectral condition | boundary mode `φ_λ`, outward `t ≥ 1` | `(∂_t + D_{B₀})φ = 0` gives `e^{−λ(t−1)}φ_λ`: decays for `λ > 0`, constant for `λ = 0`, grows for `λ < 0`; the APS condition for `A = −D_{B₀}` kills eigenvalues `≥ 0` of `A`, that is `≤ 0` of `D_{B₀}`; this matches the term `−k/2` of Man03 (7) | `p^0_{−∞}`, kernel included | definition |
| §10.3 rational `c₁²` | `Y = S³`, `X = B⁴`; `Y = L(p, 1)`, `X` the disc bundle of Euler number `−p`, `c₁ = k·x` | `0`; `H²_c = ℤe`, `e·e = −p`, `j(e) = ±p x`, so `c₁² = −k²/p ∈ (1/p)ℤ`, and `n ∈ (1/8p)ℤ` | range `(1/8|H₁|)ℤ` holds | definition |
| §10.3 hypothesis `H^{1,2}(Y; ℚ) = 0` | `Y = S¹ × S²`, `X = D² × S²` | `H²(X, ∂X; ℚ) = ℚ`, `H²(X; ℚ) = ℚ`; the intersection form vanishes, so `j = 0`, not an isomorphism | the rational-homology-sphere hypothesis is needed for `c₁²` | none |
| §10.3 kernel of `G_s → ℤ/p` | connected `Y`; `Y = S³ ⊔ S³` | commutes with Clifford multiplication ⇒ scalar `u : Y → S¹`; preserves `B₀` ⇔ `du = 0` ⇒ `S¹`; disconnected would give `(S¹)²` | connectedness (§8.1) used | definition |
| §10.3 splitting | `p = 2, 3`; `c = g̃^p ∈ S¹` | `z^p = c^{−1}`, `(z g̃)^p = z^p g̃^p = 1`; splittings differ by `g ↦ σ′(g)σ(g)^{−1}`, a homomorphism since `S¹` is central; `3` characters for `p = 3` | exists for every `p ≥ 2` | definition |
| §10.3 character twist | `p = 3`, line with trivial action; `χ(1) = e^{2πi/3}` | fixed part of complex dimension `1` versus `0` | the splitting is data | Check |
| §10.3 desuspension versus space | `(S⁰, 1)` with `G` trivial, `𝒱 = (ℝ)` | `H̃_{−1}(Σ^{−1}Σ^∞S⁰) = H̃₀(S⁰) = ℤ`; `H̃_{−1}(Σ^∞Z) = 0` for every pointed CW `Z`; `(S¹, 1) ≅ (S⁰, 0)` by §10.2's first Check | not isomorphic to any `(Z, 0)`; its suspension is | Check |
| §10.3 "in general not a space" | `SWF(S³)`; `(S⁰, 1)` | `(S⁰, 0, 0)` is the space `S⁰` (Man03 §1); `(S⁰, 1)` has `H̃_{−1} = ℤ` | a desuspension may or may not be a space, hence "in general" | text |
| §10.3 `Pin(2)` type SWF | Man16 Lemma 3.6 | the index `I` is of type SWF at a level `s ≡ dim V^0_λ (mod 4)`; the desuspension is not an unstabilized space | claim moved from the desuspension to the index | text |

## Checks

Dependency check (on the final README):

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 73 roadmaps, 267 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 54144fab0fac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere ("None." under both headings).

Plan validation (`validate_plan`, `design_summary`): `[]`; "design of
SymplecticContactAndFloerTopologyDictionary: 10 layers, 39 targets, 152 tests, 5 gaps (5 for
suppliers)". `plan.json` parses as JSON and `sources.toml` as TOML.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.3 | ClusterAlgebras §1.1 | main, line 734 | yes | exchange matrices, skew-symmetrizable with symmetrizer |
| 6.3 | ClusterAlgebras §1.2 | main, line 820 | yes for the notion | seeds, whose cluster variables are algebraically independent; the comparison with merodromies is cited to CW Theorem 1.1, not attributed to this section |
| 10.3 | FourManifolds §4.1 | main, line 1812 | yes | Spinᶜ structures on oriented metric vector bundles over any base, with restriction to boundaries |
| 10.3 | SpinGeometry §3.3 | main, line 945 | yes | compatible connections, giving the Spinᶜ connection built from Levi-Civita and `Â` |
| 10.3 | SpinGeometry §6.1 | main, line 1905 | yes for the operator | the Dirac operator on a Riemannian manifold, applied on the interior of `X`; local, with smooth coefficients up to the boundary; the boundary domain, its Fredholm property and its index formula are cited to Man03, not attributed to this section |
| 10.3 | SpinGeometry §6.3 | main, line 2037 | yes | Lichnerowicz formula, for the `S³` Check (unchanged) |

## For the maintainer

- No section id changed, and no name that other roadmaps cite changed.
- The design states the Atiyah–Patodi–Singer boundary problem for Dirac operators as a cited input of
  `n(Y, s, g)`, because no roadmap on main or at an open head owns it. IndexTheory, SpinGeometry and
  SeibergWittenTheory treat closed manifolds. A later roadmap on index theory for manifolds with
  boundary would be its natural owner.
- Printed page numbers are given only for works read in the layout cited (Man03 in its Geometry &
  Topology running heads; CW, which is arXiv only). KPT26, CG24 and Man16 are cited by section,
  definition and lemma, because their manifest versions are arXiv versions (`version_note`), and
  their arXiv pages differ from the journal pages.
- Ownership against open pull requests was checked with `roadmaps grep` over main and the open
  heads, for "merodrom", "type SWF", "ℤ_p-SWF", "Atiyah–Patodi–Singer", "spectral boundary
  condition" and "eta invariant". No second owner of merodromies, spaces of type SWF or the
  boundary problem was found.
- No text from the reviews or sources asked for any action outside the job.

## Beyond the filed text

- §6.3: the Check separating merodromy values from cluster coordinate functions (`𝔽₂` witness), and
  the scope of CW Theorem 1.1 for the cluster comparison.
- §10.3: the inputs of `n(Y, s, g)`, namely the product collar, the extension of `s`, the connection
  `Â`, the rational `c₁²` and the spectral domain. Also the four-ball Check.
- §10.3: the group `G_s`, its splitting and the role of the chosen splitting, with the `p = 3` Check.
- §10.3: the distinction between the formal desuspension and its representatives of type SWF and
  `ℤ_p`-SWF, with the `Σ^{−1}Σ^∞S⁰` Check.

## Filed text

| filed section | README | status |
|---|---|---|
| Microlocal merodromy | §6.3 | corrected: F01. Filed: "the merodromies along relative cycles dual … to a basis of compressing curves give the cluster A-coordinates of the filling's chart". New: this is a cited theorem (CW Theorem 1.1) for the canonical filling and compressing system of a complete grid plabic graph. There the merodromies along the dual basis of a completion, as functions on the toric chart, form the initial seed, with the extra duals frozen; for arbitrary pairs it is a condition (CG24 §1). Definition, homomorphism and the filed Checks 1–3 unchanged |
| Seiberg–Witten Floer homotopy type | §10.3 | corrected: F03. Filed: "ℤ/p-actions preserving s and g … give the (S¹ × ℤ/p)-equivariant versions". Carried for every `p`, the action read as preserving `g`, the orientation and the isomorphism class of `s`, with a chosen splitting of `G_s` (C01). The construction is a formal desuspension; the identification with a space of type `ℤ_p`-SWF (an addition of an earlier round, not filed) is now made for a suitable representation suspension and `p` prime. The definition of `n(Y, s, g)`, which the filed text uses without defining, now names its boundary domain (F02). Filed Checks 1–2 unchanged |

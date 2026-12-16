# GATE-LanglandsParametersAndPacketsDictionary~2: answers to two reviews at head `695983c`

There are two comments, both by roy7: comment-7776095773 and comment-7777215146. Both are
AI-assisted reviews of head `695983c`, and neither reports a defect. Neither numbers its remarks
as findings (F…), corrections (C…) or format notes (N…), so this round has no review finding to
repair. The four points of the first comment are H01–H04 and the four points of the second are
H05–H08. Each point says something about the head. Every one was checked against the head, against
main at `064b10a`, against the open roadmap heads and against the sources, and every one holds. The
one addition concerns the id of ReductiveGroups §9D.10 (H05). No file changes, so this round makes
no commit and the head stays at `695983c`.

## H01 (roy7) — already satisfied: `TauCetiRoadmap/LanglandsParametersAndPacketsDictionary/README.md` and `Suggested.lean` at `695983c`; build and gate pass with no repair

This is comment-7776095773, "Summary". Its verdict holds. The recomputations it lists (norm and
Artin normalizations, inner-twist and rigidification formulas, the archimedean Kottwitz set,
Kaletha's cohomology and duality, Weil–Deligne relevance, the component groups, essential
temperedness, the unitary sign and centralizer, Asai and localization) were redone here; the values
are in the table below, and none of them changes the text.

The review says it did not run the build or check page locators. Here, `lake build` exits 0 and
the gate reports OK (both quoted at the end). The locators of the recently changed passages were
read against the sources and all agree:

- `ggp` line 424: Lemma 3.4 is on printed p. 12.
- `mok-unitary`:
  - (2.1.5) and (2.1.6) are on p. 8 (lines 325, 328).
  - (2.1.9) is on p. 9 (line 347).
  - Lemma 2.2.1 is on p. 12 (line 466).
  - (2.3.1) is on p. 15 (line 617).
  - (2.3.6) is on p. 18 (line 736).
  - Definitions 2.4.3 and 2.4.5 are on p. 23 (lines 946, 970).
  - Definition 2.4.7 is on p. 25 (line 1019).
  - (2.5.9) is on p. 35 (line 1474).
  - Theorem 2.5.4 is on p. 36 (line 1493).
- `arthur-endoscopic-classification` lines 38–42: the outer automorphism of `SO(2n, ℂ)` is on
  p. 2 of the outline.

Approval and merge remain a human decision.

## H02 (roy7) — already satisfied: README `## Scope and ownership`, lines 1365–1405, and the agreement Checks it lists

This is comment-7776095773, "Overlap check against main". The claim holds.

An object-based search of main and of the open roadmap heads finds no second definition of these
objects:

- Kaletha's u;
- rigid or extended pure inner twists in general;
- the archimedean `B(F, G)`;
- relevant parabolics or parameters;
- the general Weil–Deligne bijection;
- `S♮_φ` or `S⁺_φ`;
- essentially tempered L-parameters.

Two near-matches are not definitions:

- EndoscopicTransferAndUnitaryTraceComparison §1.2 writes `u_{E/F}` for the local fundamental
  class, not Kaletha's group.
- EndoscopicTransferAndUnitaryTraceComparison §11.2 uses extended pure inner twists, relevance and
  `S_φ♮` only as inputs to the unitary packets. The Scope already leaves those packets to that
  roadmap's §§11.0d–11.4.

The sections the review names all exist on main under the titles it gives. One detail of the
review's wording: LanglandsParameterStacks §0.1 is not listed in Scope or in an agreement Check. It
is a consumed supplier section, cited in §§3.1 and 3.3 and under `### From
TauCetiRoadmap.LanglandsParameterStacks` (line 1537). Its §§0.2 and 1.13 are the ones named in
Scope, at line 1379.

## H03 (roy7) — already satisfied: README §§3.1–3.2, 4.1, 5.2–5.3, 6.2, 7.1–7.3 at `695983c`

This is comment-7776095773, "Recent additions checked". The claim holds; each item was recomputed:

- §§3.1–3.2 separate `Φ(ᴸG)` from `Φ(G')`. The `D^×` Check sends the trivial parameter into
  `T̂ × W_F`, a Levi of `B̂ × W_F`, which is not `D^×`-relevant.
- §4.1 makes the principal parameter of `GLₙ` discrete and not supercuspidal for `n ≥ 2`. For
  `n = 1` it is the trivial character, which is supercuspidal.
- In §5.3 (a), the packet of Θ-orbits maps to `Irr(S̄_φ)` with `S_φ ⊂ SO_{2n}(ℂ)`. This is the
  centralizer in Ĝ, as in Arthur's outline, p. 2.
- The `SO₂ ≅ GL₁` Check: θ sends χ to `χ⁻¹`, so for `χ² ≠ 1` the two classes differ.
- §§6.2 and 7.1–7.3 are recomputed in H06 and H07.

## H04 (roy7) — already satisfied: `TauCetiRoadmap/LanglandsParametersAndPacketsDictionary/Suggested.lean` lines 7–48

This is comment-7776095773, "`Suggested.lean` alignment". The claim holds. The docstring states
the three headlines of README §3.2 (line 16), §1.6 (line 20) and §4.2 (line 22), with the same
hypotheses as the README. For each one it names the missing carrier:

- the L-group `ᴸG` of a reductive group, which needs the dual group of ReductiveGroupsPartII
  §§RG2.5.1–RG2.5.2;
- Kaletha's u, as an inverse system of `Res_{E/F} μ_n / μ_n` with its transition maps.

A search of the pinned Mathlib (`9a422c5`) and Tau Ceti (`f98bd9c`) finds no dual group, no L-group
and no such system. It does find the carriers the docstring names, all at the pins:

- `TauCeti.NormTorus.diagonalRootsOfUnity`
  (`TauCeti/Algebra/AlgebraicGroup/NormTorus/Basic.lean:230`);
- `TauCeti.ClassFieldTheory.IsBoundedParameter`
  (`TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/BoundedParameter.lean:65`);
- `TauCeti.WeilDeligneParameter` (`TauCeti/RepresentationTheory/WeilDeligne/Basic.lean:78`);
- `TauCeti.LocalWeilDeligneParameter` (`TauCeti/RepresentationTheory/WeilDeligne/Local/Basic.lean:42`).

Since `Suggested.lean` has no declaration, there is nothing to put under `#check @name`, and the
signature comparison is empty.

## H05 (roy7) — already satisfied: README `## Scope and ownership` and `## Exact supplier contracts`; ReductiveGroups §9D.10 at line 5819 of the head

This is comment-7777215146, "Summary". The claim holds:

- Every section of another roadmap that the README cites exists on main at `064b10a`. The only
  exceptions are the two units this pull request adds: ReductiveGroups §9D.10 and
  AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 (line 2116).
- GanGrossPrasadUnitaryGroups §3.1 on main ("Epsilon characters and central multiplicities",
  line 422) agrees with the §6.2 Check:
  - `C_φ = S_φ`;
  - `A_φ = π₀(S_φ)`;
  - `z_φ = [−Id]`;
  - for `φ_E = M ⊕ M` the quotient has order 2.

The id §9D.10 is also added by #3027 and #6701, both of them for a different unit, "Unitary groups
of Hermitian spaces". The second to merge renumbers its addition and its citations.

## H06 (roy7) — already satisfied: README §6.2, lines 1045–1093

This is comment-7777215146, "Recomputed by hand". The claim holds:

- **Centralizer.**
  - The multiplicity space of a constituent with the same sign as the form carries a symmetric
    form, so it gives `O(m_i)`.
  - One with the opposite sign carries an alternating form, so it gives `Sp(2n_j)`.
  - A pair `P ⊕ (P^s)^∨` gives `GL(p_k)`.
- **Component group.** `π₀ = (ℤ/2)^r`. Since `det(−1 on ℂ^{m_i}) = (−1)^{m_i}`, the image of −1
  is `Σ m_i a_i`.
- **Sign twist.** `χ_κ` restricts to `ω_{E/F}^{(1−κ)/2}`, so it is conjugate self-dual of sign κ.
  The tensor product therefore has sign `(−1)^{N−1}κ`.
- **`N = 1`.** With `B(z, w) = zw`, the sign is `χ(s²)`, and `s²` generates `Fˣ/N Eˣ`. So the sign
  is +1 exactly when `χ|_{Fˣ} = 1`, which is `ggp` Lemma 3.4 (line 424). Here `S̄_φ` is the
  quotient of `O(1) = {±1}` by `a₁`, which is trivial.
- **`M ⊕ M`.** `2a₁ = 0`, so `S̄_φ` has order 2. Dividing by `Σ a_i = a₁` would give order 1.

## H07 (roy7) — already satisfied: README §§3.2, 7.2–7.3 and AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 at the head

This is comment-7777215146, "Also recomputed". The claim holds:

- **§7.2 first Check.** `1 ⊠ ν_{2n}` has sign `(+1)(−1)^{2n−1} = −1`, which is symplectic, as Ĝ is.
  For `n = 2`, `1 ⊠ ν₃` and `1 ⊠ ν₁` are distinct orthogonal constituents of multiplicity 1, so the
  sum is excluded. For `n = 1` the sum is `2·(1 ⊠ ν₁)`, of even multiplicity, so it is admitted.
- **Twist by χ.** At an inert place `χ_w(ϖ_v) = −1`. This sends `α_i ↦ −α_i`, which swaps
  `(1 ∓ α_i X)`, and keeps `α_iα_j`. At a split place `χ_w χ_w̄(ϖ_v) = ω_v(ϖ_v) = 1`.
- **Independence of S.** At `s = 1`:
  - `|α_i X| < q_v · q_v⁻¹ = 1`;
  - `|α_iα_j X²| < q_v² · q_v⁻² = 1`;
  - at a split place the products of eigenvalues are below `q_v`.

  So every factor outside S is finite and nonzero at `s = 1`.
- **Orders.** The orders a and b are integers, both at most 0, with `a + b = −1`. So
  `(a, b) ∈ {(−1, 0), (0, −1)}`.
- **§AL.4.1.3 Frobenius element.** The element `(diag(α), 1) ⋊ Frob_v` squares to
  `(diag(α), diag(α))`. On `span{e_i⊗e_j, e_j⊗e_i}` its square is `α_iα_j`, so its eigenvalues are
  `±√(α_iα_j)` and its determinant factor is `1 − α_iα_j X²`.
- **§AL.4.1.3 `m = 2` Check.** For `α = (2, 3)` the product is `(1 − 4X²)(1 − 6X²)²(1 − 9X²)`. The
  Rankin–Selberg factor in `Y = X²` has the same products `4, 6, 6, 9`.
- **§7.3 twist rule.** `|Art⁻¹(w)| = ‖w‖⁻¹`, so `rec(|·|^e) = ‖·‖^{−e}`; and
  `recGL(|·|^e)^∨ = ‖·‖^{−e}`.
- **§7.3 `1 ⊠ ν₂` Check.** At p, `rec` of the trivial representation is
  `‖·‖^{1/2} ⊕ ‖·‖^{−1/2}` with `N = 0`, which is `φ_{ψ_p}(w) = diag(‖w‖^{1/2}, ‖w‖^{−1/2})`. At ∞
  the parameter is its own contragredient.
- **§3.2 `D^×` non-example.** As in H03.

## H08 (roy7) — already satisfied: `Suggested.lean` lines 7–48 and ReductiveGroups §9D.10, line 5819 of the head

This is comment-7777215146, "`Suggested.lean` declares nothing". The claim holds; for the docstring,
see H04. The §9D.10 items were recomputed:

- **Composition cocycle.**

      (η∘ψ)⁻¹ ∘ σ(η∘ψ) = ψ⁻¹ ∘ Ad(c_η(σ)) ∘ σ(ψ) = Ad(ψ⁻¹(c_η(σ))) ∘ Ad(c_ψ(σ))

  This is the stated cocycle `c_(η∘ψ)(σ) = ψ⁻¹(c_η(σ)) · c_ψ(σ)`.
- **The `SL_p` test.** Suppose `Ad(diag(t, 1, …, 1)) = Ad(g)` with `g ∈ SL_p(F)`. Then
  `g = λ·diag(t, 1, …, 1)` with `λ = g₂₂ ∈ F`, and `det g = λ^p t = 1` forces `t ∈ F^p`. This
  contradicts the choice `t ∉ F^p`.

## Adversarial pass on the statements the answers rely on

No statement was added or changed. The rows recompute the statements the two reviews say they
checked.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 norm convention | `F = ℚ₃`; principal idele 2 over ℚ | `‖Art(3)‖ = 3` against `\|3\|₃ = 1/3`. Norms 2, 1, 1/2 at 2, odd p, ∞: product 1. The wrong real pairing gives 2 at ∞ and product 4 | agrees | none |
| §1.1 equivalent twists | `G_m` with `ψ' = x⁻¹`; `GL₃` with `ᵗg⁻¹` | +1 against −1 on `X^*(G_m)`, with `Ψ₀(f) = −1`. `(a,b,c) ↦ (−c,−b,−a)` after `Ad(w₀)` | agrees | none |
| §1.3 conjugators in `G(F̆)` | `G_m/ℚ₃`, `b₂ = 4`; `GL₂`, `b = [[1,1],[0,1]]` | `N_{F_n/F}` gives `4ⁿ = 1`, false. `bⁿ = [[1,n],[0,1]]` is not central | agrees | none |
| §1.4 `B(ℝ, ·)` | `G_m`, `U(1)`, `GL₂` | `\|x(j)\|² = (−1)^m` forces m even. `σ(ν) = −ν = ν` forces `ν = 0`. `J² = −I = ν(−1)` | agrees | none |
| §1.6 `H²` and `Hom(u, μ₂)^Γ` | `u_{E/F,n}`, `[E:F]` even | coker of `×[E:F]` on `ℤ/n` is `ℤ/(n,[E:F])`. ker of `×[E:F]` on `ℤ/2` is `ℤ/2` | agrees | none |
| §4.1 Klein-four and `GL₂`, `Z = μ₂` | `SL₂`, p odd; `GL₂` irreducible | `S̄_φ = (ℤ/2)²`. `\|Q₈\| = 4·1² + 1·2² = 8`. `S⁺_φ = μ₂ × ℂˣ`, so `π₀ = μ₂` | agrees | none |
| §4.2 essential temperedness | `GL₁/ℝ`, discontinuous `\|φ\|` | A bounded homomorphism to `ℝ_{>0}` is trivial, so `\|a\| = \|φ\|⁻¹` would be discontinuous | agrees | none |
| §6.2 sign and centralizer | `N = 1`; `M ⊕ M`; κ = −1 | `O(1)/a₁ = 1`. `2a₁ = 0`, so order 2 (order 1 with `Σ a_i`). Sign `(−1)^{N−1}·(−1)` | agrees | none |
| §7.2 parity, first Check | `n = 1, 2` | `2·(1⊠ν₁)` admitted. `1⊠ν₃ ⊞ 1⊠ν₁` excluded. `(+1)(−1)^{2n−1} = −1` | agrees | none |
| §7.2 order and twist | inert and split `v ∉ S` | `α_i ↦ −α_i` swaps `As^±`. `χ_wχ_w̄(ϖ_v) = 1`. `a + b = −1` with `a, b ≤ 0` | agrees | none |
| §7.2 `m = 1` Check | `χ\|_{𝔸_F} = 1`, `= ω` | `As⁺ = ζ_F^S` has the pole, or `As⁻ = ζ_F^S`. Agrees with the local `N = 1` sign of §6.2 | agrees | none |
| §AL.4.1.3 factorization | `m = 2`, `α = (2, 3)` | `(1−4X²)(1−6X²)²(1−9X²)` on both sides. Block eigenvalues `±√6` | agrees | none |
| §7.3 twists and `1 ⊠ ν₂` | `GL₁` twist; trivial representation of `GL₂(ℚ_p)` and `GL₂(ℝ)` | `rec(\|·\|^e) = ‖·‖^{−e}`. `‖·‖^{±1/2}` with `N = 0` equals `φ_{ψ_p}`; Steinberg has `N ≠ 0` | agrees | none |
| ReductiveGroups §9D.10 | composite; `SL_p`, `t ∉ F^p` | cocycle as stated. `λ^p t = 1` gives `t ∈ F^p`, a contradiction | agrees | none |

## Citations the answers rely on

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, Scope | EndoscopicTransferAndUnitaryTraceComparison §1.6 | on main, line 237 | yes: inner twists and the quasi-split inner form in characteristic 0 | narrower form |
| 7.2 (Check) | EndoscopicTransferAndUnitaryTraceComparison §11.0e | on main, line 4257 | yes: quasi-split unitary global classification | agreement Check |
| 7.2 | ModularityAndLanglandsExtensions §3.4 | on main, line 1392 | yes: type of a self-dual cuspidal representation | supplier |
| 7.2 (Check) | ModularityAndLanglandsExtensions §3.8 | on main, line 1480 | yes: discrete parameters, parity and determinant conditions | narrower form |
| 4.1, 5.3 (Checks) | ModularityAndLanglandsExtensions §3.13 | on main, line 1581 | yes: `(ϱ, χ_ϱ)` | agreement Check |
| 3.1, 3.2, 4.1, 4.2, 5.3 (Checks) | ExceptionalThetaCorrespondencesForG2 §§0.7–0.8 | on main, lines 177, 204 | yes: complex parameters; raw and fixed-split groups | agreement Checks |
| 3.1, 3.3 | LanglandsParameterStacks §0.1 | on main, line 58 | yes: sections and crossed cocycles | supplier |
| 3.2, 3.3 (Checks) | LanglandsParameterStacks §§0.2, 1.13 | on main, lines 79, 381 | yes | comparison Checks |
| 5.1 | SmoothRepresentationsOfLocalGroups SR.2.3 | on main, line 1803 | yes: Whittaker functionals | supplier |
| 6.2 (Check) | GanGrossPrasadUnitaryGroups §3.1 | on main, line 422 | yes: `C_φ`, `A_φ`, `z_φ = [−Id]` | agreement Check |
| 1.1, 1.2, 1.7 | ReductiveGroups §9D.10 | added by this pull request, line 5819 | yes | the id is also added by #3027 and #6701 |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | added by this pull request, line 2116 | yes | none |

**Ownership.** The search covered the objects themselves, not only their names. It read main at
`064b10a` and the open roadmap heads with `roadmaps grep`, which includes the 38 sibling checkouts
listed in the brief. It found no second owner (H02).

**Sources.** No source was added, and none is missing. There is no `needs-references.toml`.

**Suspicious text.** None in the two comments.

## Build

`lake build TauCetiRoadmap.LanglandsParametersAndPacketsDictionary.Suggested` exits 0:

```text
✔ [7681/7682] Built TauCetiRoadmap.LanglandsParametersAndPacketsDictionary.Suggested (844ms)
Build completed successfully (7682 jobs).
```

## Gate

```text
gate LanglandsParametersAndPacketsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK
```

Dependency direction (exit 0; no UPWARD, CYCLE or moved line):

```text
depcheck: 36 roadmaps, 142 edges, 0 problem(s)
```

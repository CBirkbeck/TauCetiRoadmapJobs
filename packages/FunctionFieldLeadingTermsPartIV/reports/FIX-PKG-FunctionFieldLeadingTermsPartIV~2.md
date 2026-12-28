# FIX-PKG-FunctionFieldLeadingTermsPartIV~2 — report

One review (REV-PKG-FunctionFieldLeadingTermsPartIV): two findings, F01 and F02, both in proof routes of the
supplier additions, and one small correction, C01. Both findings are right. The statements of both additions
stay as they were. Only the two route sentences change, and each addition gains one negative-control Check.
The README, `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are
unchanged.

## F01 (P2) — applied

`additions/arith-normalised-weil.md` (DeligneWeightsAndPurity §4.8), route. Old: "pairs `Hⁱ` with `H^(2d−i)`
into `H^(2d) = ℚ_ℓ(−d)`, on which `Φ^*` is `q^d`". New: cup product followed by the trace
`H^(2d) → ℚ_ℓ(−d)` is a perfect pairing. The trace intertwines `g^*` with `q^(−d)`, so `g^*` on `Hⁱ` is the
transpose of `q^(−d)Φ^*`. Added a Check: `Spec 𝔽₄/𝔽₂` and `ℙ¹ ⊔ ℙ¹`.

## F02 (P2) — applied

`additions/godement-sheafh-naturality.md` (SchemeAndStackFoundations §2.27), route. Old: "a homotopy extended
along the termwise split injection of Godement complexes". New: a two-step correction. First, a homotopy is
lifted along the split surjection `I^• → I″^•`. Then a homotopy is extended along the termwise injection
`G^•(F′) → G^•(F)`, which is possible because the terms of `I′^•` are injective. Added a Check: `×2` on `ℤ`.

## C01 (small correction) — not actionable in this package: the id is assigned by rule and renumbered at merge

The unit must carry the next free id of SchemeAndStackFoundations Layer 2 on main: `2.27`, since main's last
unit is `### 2.26` and main never mentions `2.27`. The worker's check refuses any other id. If another adder
merges first, the worker renumbers this unit and its citations at the port.

## The repairs in detail

**F01.** The review is right. For `X₀ = ℙ¹_𝔽₂ ⊔ ℙ¹_𝔽₂`, `H²(X, ℚ_ℓ) = ℚ_ℓ(−1)²` has dimension 2.
For `X₀ = Spec 𝔽₄` over `𝔽₂` (`d = 0`), `X = Spec(𝔽₄ ⊗ 𝔽̄₂)` is two points. I computed the action of `g` on
`𝔽₄ ⊗ 𝔽̄₂ ≅ 𝔽̄₂ × 𝔽̄₂`, where `g` is `id ⊗ τ`: it is `(x, y) ↦ (y², x²)`, so it exchanges the points. So
`g^*` on `H⁰ = ℚ_ℓ²` has trace `0 = #X₀(𝔽₂)`, whereas a single line with `g^* = q^(−d) = 1` would give `1`.
The new route needs no connectedness:

- Poincaré duality (EtaleCohomologyFoundations §§F.5, F.6: proper duality and `f^!Λ ≅ Λ(d)[2d]` adjoint
  to the smooth trace) makes `⟨a, b⟩ = Tr(a ∪ b)` perfect on `Hⁱ × H^(2d−i)`.
- §F.6 makes purity compatible with arbitrary base change of the base, so the trace is equivariant for
  `Spec τ`.
- `(Spec τ)^*` acts on `ℤ_ℓ(1) = lim μ_(ℓ^n)` by `ζ ↦ ζ^q`, that is by `q`, so it acts on `ℚ_ℓ(−d)` by
  `q^(−d)`. Hence `⟨g^*a, g^*b⟩ = q^(−d)⟨a, b⟩` and `⟨g^*a, b⟩ = q^(−d)⟨a, Φ^*b⟩`, because
  `(g^*)^(−1) = Φ^*`.
- A transpose has the same trace, so `tr(g^* | Hⁱ) = q^(−d)·tr(Φ^* | H^(2d−i))`.

This agrees with the ℙ¹ Check already in the unit (`g^* = 1/q` on `H²`). §4.3 covers every smooth projective
`X₀`, "componentwise if `X₀` is not equidimensional" (DeligneWeightsAndPurity §4.3 on main), so the eigenvalue
clause needs no connectedness either. The filed Addition 1 (filed text §8) uses only this consequence of
duality, so the route is back to the filed one. Pattern search: the README has no other identification of top
cohomology with one line. Its only `H⁰`-is-a-line step is in 3.8, "`H⁰` is spanned by the unit class", and it
is made for `X` geometrically connected, which 3.8 assumes.

**F02.** The review is right. On a one-point space `G` is the identity. For `0 → ℤ →×2 ℤ → ℤ/2 → 0` the
injection `G(ℤ) → G(ℤ)` is `×2`, and a retraction would need `2m = 1` in `ℤ`. The repaired route:

- Let `φ` be any comparison map. Both `πφ` and `φ″ ∘ G(β)` lie over `F → F″`, so they differ by `dh + hd`.
- Lift `h` through the degreewise section of `π : I^• → I″^•`, which exists because the horseshoe sequence
  splits. Then `φ₁ = φ − (dH + Hd)` satisfies `πφ₁ = φ″ ∘ G(β)`.
- So `φ₁` carries `G^•(F′)` into `I′^•` over `id_F′`, and `φ₁|_(G(F′)) − φ′ = dh′ + h′d`.
- Extend `h′` along the monomorphism `G^n(F′) → G^n(F)`; this is possible because `I′^(n−1)` is injective.
  Correcting by the extension `k` changes neither the composite to `I″^•` (since `πι = 0`) nor the
  augmentation in degree 0 (since `d ∘ ε = 0`).

This is the filed route of Addition 2 (filed text §12): "the termwise injection of Godement complexes, the
terms of the resolution being injective". The README states only the conclusion of §2.27, and it uses the
word "split" nowhere, so no other place needed repair.

## Checks

- `lake env lean packages/FunctionFieldLeadingTermsPartIV/Suggested.lean`, run from the content checkout: exit
  0. The only output is `declaration uses 'sorry'` at lines 112, 126, 136 and 159. No Tau Ceti module needed a
  build. `Suggested.lean` is unchanged in this round, and so are its 12 declarations. The worker's
  elaborated-signature file reports no lost binder. No `#check @` comparison was needed, since no signature
  changed.
- Dependency check:

```text
depcheck: 158 roadmaps, 1046 edges, 0 problem(s)
```

- Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- I searched both units for gap wording (`gap:`, "must provide", "to be provided", "requested") and HTML
  comments: none. Neither unit has a `.lean` file. `additions.json` is unchanged (ids `4.8` and `2.27`).

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.8 route: `tr(g^*|Hⁱ) = q^(−d) tr(Φ^*|H^(2d−i))` via the trace pairing | `ℙ¹_𝔽_q`; `ℙ¹ ⊔ ℙ¹` over `𝔽₂`; `Spec 𝔽₄/𝔽₂` | ℙ¹: `g^*|H² = 1/q`, `q^(−1)·tr(Φ^*|H⁰) = 1/q`. `ℙ¹⊔ℙ¹`, q = 2: `tr(g^*|H²) = 2·(1/2) = 1 = 2^(−1)·tr(Φ^*|H⁰) = 2/2`; alternating sum `2 + 1 = 3 = 6/2`. `Spec 𝔽₄`: `tr(g^*|H⁰) = 0 = tr(Φ^*|H⁰)` (both exchange the points) | holds without connectedness | route replaced |
| §4.8: action of `Spec τ` on `ℚ_ℓ(−d)` | `d = 1`, `μ_(ℓ^n)(𝔽̄_q)` | `ζ ↦ τ(ζ) = ζ^q`, so `q` on `ℤ_ℓ(1)` and `q^(−1)` on `ℚ_ℓ(−1)`; matches `g^* = 1/q` on `H²(ℙ¹)` | consistent with the existing Check | none |
| §4.8 new Check (`Spec 𝔽₄`, `ℙ¹ ⊔ ℙ¹`) | as stated | `#X₀(𝔽₂) = 0` against trace `0`, and `1` for the one-line model; `#X₀(k)/q = 2(q+1)/q = 2 + 2/q` | true, and it separates the wrong route | added |
| §4.8 statement (unchanged), degenerate `d = 0` | `Spec 𝔽_(q^r)` over `𝔽_q` | `g^*` permutes `r` points cyclically, so its trace is `1` if `r = 1` and `0` otherwise, `= #X₀(𝔽_q)` | holds | none |
| §2.27 route: two-step correction | point, `0 → ℤ →×2 ℤ → ℤ/2 → 0` with injective resolutions `ℤ → ℚ → ℚ/ℤ`, `ℤ/2 → ℚ/ℤ →×2 ℚ/ℤ` | the Godement complexes are the sequence itself in degree 0. The extension along `×2` into `ℚ` of `h(1) = 1` is `m ↦ m/2`; a retraction would need `2m = 1` | extension exists, retraction does not | route replaced |
| §2.27 new Check | as stated | `G = id` on a point, injection `×2`, `2m = 1` has no integer solution, `m ↦ m/2` extends `h` | true | added |
| §2.27 route: `Γ` exact on both sequences | Zariski, `X = ℙ¹_k`, `0 → O(−2) → O → O_Z → 0`, `Z` two rational points | on the sheaves, `Γ(O) = k → Γ(O_Z) = k²` is not onto (`H¹(O(−2)) = k`); on Godement terms, which are flasque, `Γ` is exact in each degree; the horseshoe sequence is split, so `Γ` keeps it exact | exactness is used only termwise on acyclic or split terms, where it holds | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| DWP §4.8 (addition) | EtaleCohomologyFoundations §F.5 | yes (main) | yes | proper duality, biduality, trace on field schemes |
| DWP §4.8 (addition) | EtaleCohomologyFoundations §F.6 | yes (main) | yes | `f^!Λ ≅ Λ(d)[2d]` adjoint to the trace, compatible with arbitrary base change of the base |
| DWP §4.8 (addition) | DeligneWeightsAndPurity §4.3 | yes (main) | yes | every smooth projective `X₀`, componentwise if not equidimensional |
| SSF §2.27 (addition) | SchemeAndStackFoundations §§2.1, 2.5, 2.15 | yes (main) | yes | unchanged citations; the new sentences use only the horseshoe lemma and injectivity, which are standard homological algebra |

## Maintainer notes

- The review asks for the heads of three supplier packages. On the board, the FunctionFieldLeadingTerms package
  README (board PR #48368, head 88c3750) has `### 1.26 Trace sums and L-fractions` and
  `### 1.27 Families over windows`, which this roadmap cites. NeronModelsAndHeightsPartII is on board
  origin/main with §§1.1, 1.6, 2.2, 3.3, 3.4 and 3.5. The AbelianDualityAndLifting package README on board
  origin/main has §§1.1 and 2.4; that roadmap is also roadmap PR #9810 at 71c17c1.
- No name cited by another roadmap changed. The ids `4.8` and `2.27` are unchanged. Several open pull requests
  and board packages also add §2.27 to SchemeAndStackFoundations, so whichever merges second renumbers (C01).

## Beyond the filed text

- Each addition gains a negative-control Check: `Spec 𝔽₄/𝔽₂` and `ℙ¹ ⊔ ℙ¹` for §4.8, and `×2` on `ℤ` over a
  point for §2.27.
- The §4.8 route now names the trace pairing explicitly. The filed text says only "by Poincaré duality".

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §8, Addition 1 | DeligneWeightsAndPurity §4.8 (`additions/arith-normalised-weil.md`) | reworded: the statement is as filed. The route is back to the filed duality step, and the package's extra identification of `H^(2d)` with one line is removed (F01) |
| §12, Addition 2 | SchemeAndStackFoundations §2.27 (`additions/godement-sheafh-naturality.md`) | reworded: the statement is as filed. The route is back to the filed "termwise injection, the terms of the resolution being injective", and the package's "split" is removed (F02) |

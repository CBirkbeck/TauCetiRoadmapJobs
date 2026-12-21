# FIX-DESIGN-TwistedBundlesAndHermitianPencils~2

Repair of the review REV-DESIGN-TwistedBundlesAndHermitianPencils (eight findings F01–F08, three small corrections
C01–C03, no format notes). Files changed: `packages/TwistedBundlesAndHermitianPencils/design/README.md`,
`packages/TwistedBundlesAndHermitianPencils/design/plan.json`, `packages/TwistedBundlesAndHermitianPencils/sources.toml`.
All findings were verified against the cited supplier sections on main (ef656da), the cached OAI26lib files and the
pinned libraries before any edit. None is disputed.

## F01 (P1) — applied

§4.1, last bullet: "F_n^* is the geometric Frobenius action" → geometric Frobenius on Hⁱ(X, ℤ/ℓᵐ), but
F_n^* = pⁿ·(ν_n^*)⁻¹ on Hⁱ(X, μ_{ℓᵐ}), matched to constants through a root datum of Spec k. New Check: ℙ¹/𝔽̄₂,
ℓ = 3 gives 2 versus 1. §5.1's weight step compares with untwisted H¹ first; §4.2's Check names the root datum.

## F02 (P2) — applied

Conventions (iii): "differ by a unit u of ℤ/n" → "differ by a section u of the locally constant sheaf (ℤ/n)ˣ, a
unit of H⁰(X, ℤ/n), acting by cup product; a unit of ℤ/n when X is connected and nonempty". New Check:
Spec ℂ ⊔ Spec ℂ, n = 3, u = (1, 2). §4.4 notes Spec k's connectedness.

## F03 (P2) — applied

§0.1, first Check: "both cases satisfy 0.1 with m = 1" → over a field algebraic over a finite field, finite order
gives rational vanishing but not m = 1 (Enriques over 𝔽̄_p, p odd, needs m = 2); the elliptic curve over ℂ has
m = 1. The Enriques Check stays; the plan test mirrors this.

## F04 (P2) — applied

§4.3, ℓ-adic bullet: finite generation "when the levels H²(X, Z; μ_ℓ) are finite" → "for each i, if Hⁱ(X, Z; μ_ℓ) is
finite, every Hⁱ(X, Z; μ_{ℓᵐ}) is finite and Hⁱ(X, Z; ℤ_ℓ(1)) is finitely generated", matching §1.2(c). New negative
Check: (Spec ℂ(t), ∅), H² level 0, H¹(ℤ₂(1)) not finitely generated. plan.json 4.3 statement and a new test mirror it.

## F05 (P2) — applied differently

The addition now has its id and title: GroupSchemesOverABase §4.10, "Multiplication by an invertible integer on a
connected commutative group", cited in §0.1's route, Layer 0 Dependencies, Scope and the supplier contract (heading
`§4.10 …, after §4.9`). The Needs line names it by title. No `additions.json`: this lane may not write it.

## F06 (P2) — applied

§1.1: "Prove the following" → (a) is SchemeAndStackFoundations §2.22's theorem, cited, not proved here; prove (b)–(c).
§2.1(d): H²(C, 𝔾_m) = 0 cited from SchemeAndStackFoundations §2.16; only its consequences are proved. §3.1: injectivity
and torsion cited from PurityForFlatCohomology §7.9(b); the Tate-module injectivity is proved. Scope, Summary guide,
consumers bullet and plan statements follow.

## F07 (P2) — applied

§4.3: exactness of i_* (with vanishing higher direct images) now cites SchemeAndStackFoundations §2.11
`finite_pushforward_exact`, a closed immersion being finite. §4.3 Needs and Layer 4 Dependencies: "SchemeAndStackFoundations
§2.1" → "§§2.1 and 2.11" (§2.1 stays for the pullback). Supplier contract: §2.1 is pullback only; §2.11 lists
`finite_pushforward_exact`. plan.json prerequisites and supplier text follow.

## F08 (P2) — applied

Layer 0 Examples: "On ℙʳ, Pic = ℤ" → "with r ≥ 1 …; on ℙ⁰ = Spec k, Pic = 0". Conventions (v) and §1.2 Checks:
H²(ℝ, μ_{2ⁿ}) is ℤ/2 "for n ≥ 1" (0 at n = 0); "at any finite level" → "at any level n ≥ 1". The plan test
"Spec R" mirrors this.

## Small corrections C01–C03

All three were verified and applied; none is disputed.

- C01: plan.json §1.1 locator `toPic_zero_iff, toBr_zero_iff, toBr_c` → `c1_zero_iff, toBr_zero_iff, toBr_c1`
  (OAI26lib Kummer.lean extraction lines 82, 89 and 94; `toPic_zero_iff` at line 67 concerns H¹(μ_n) → Pic). §2.4
  locator RationalBound.lean `eigen_lift` → SurfaceDecomposition.lean `surface_lift`, its finite-field case (extraction
  line 105, with `[FFAlg k]`). The README's general §2.4 is unchanged. RationalBound.lean is now cited nowhere, so it
  was pruned from the OAI26lib locator in `sources.toml`.
- C02: the Scope paragraph on OAI26lib now separates Kummer.lean, LimExact.lean, Strict.lean and Tate.lean (every
  scheme with the relevant integer invertible; extraction lines 23–24 of LimExact.lean and Tate.lean quantify over
  `Scheme.{0}` with `Good ℓ X`, and no `FFAlg` occurs in them) from CurveDetection.lean and SurfaceDecomposition.lean
  (algebraically closed k, finite-field closure for `curve_detect` and `surface_lift`) and from Strong.lean and
  SurfaceStrongProof.lean (`FFAlg k`). References now list Kummer.lean, LimExact.lean and SurfaceDecomposition.lean.
- C03: Downstream consumers and Scope now call Parts II–V "planned continuations" that are "planned to cite" the
  sections. The cochain-gerbe classes and the exclusion instance are "outside this roadmap, planned for" Parts IV and
  V. The plan's `consumers` texts say the same.

## Evidence for F01

The natural pullback along a morphism uses the comorphism f⁻¹μ → μ. For the absolute Frobenius this is u ↦ u^p, so
Φ_X^* is p on μ coefficients and the identity on constant ones (EtaleCohomologyFoundations §F.10.2, first theorem
and its Checks). Since Φ_Xⁿ = F_n ∘ ν_n, we get F_n^* = pⁿ(ν_n^*)⁻¹ on μ_{ℓᵐ} and F_n^* = (ν_n^*)⁻¹ on ℤ/ℓᵐ.
EtaleCohomologyFoundations §F.10.2 (main, line 1398 ff.) makes the q-power pullback equal to the geometric action
only "with its canonical coefficient isomorphism", and its Check has the geometric Frobenius act on μ_{ℓⁿ} by q⁻¹.

Computed on X = Spec k with the model Spec F and n = e: F_n = id, and ν_n^* on μ_{ℓᵐ}(k) is ζ ↦ ζ^q. So
pⁿ·(ν_n^*)⁻¹ = q·q⁻¹ = 1 = F_n^*. On ℙ¹ over 𝔽̄₂ with ℓ = 3 and n = 1, F₁^*c₁(O(1)) = c₁(O(2)) = 2c₁(O(1)), while
ν₁^* fixes c₁(O(1)). On the constant group H²(ℙ¹, ℤ/3), the geometric Frobenius is 1·2 = 2 (μ₃^{⊗−1} carries q = 2),
which equals F₁^*, as the corrected bullet says.

The §5.1 conclusion was already correct; only its comparison step is made explicit. For an elliptic curve Z, the
eigenvalues α of F_n on H¹(Z, ℚ_ℓ) have absolute value p^{n/2}. On H¹(Z, ℚ_ℓ(1)) the geometric Frobenius has
eigenvalues α·p^{−n} (absolute value p^{−n/2}), and F_n^* = pⁿ·that = α.

## Evidence for F05 (why "applied differently")

The brief allows edits to `design/README.md`, `design/plan.json` and `sources.toml` only. `additions.json` and
`additions/<slug>.md` belong to the package stage, which builds them from the plan's `gaps` record. That record is
kept, under slug `multiplication-by-n-surjective-on-connected-commutative-groups` with supplier GroupSchemesOverABase.
Its `section` now reads "Layer 4: groups over a field and their ranks (new section §4.10 at its end, after §4.9)".
The suppliers entry reads "§4.10 (addition at the end of Layer 4)".

The id comes from the worker's own rule: `additions.next_ids` on GroupSchemesOverABase at main gives `['4.10']`.
Layer 4 ends at `### 4.9`, and no "4.10" occurs in that README. `roadmaps grep --readme-only '^### 4\.10 '` finds no
GroupSchemesOverABase §4.10 at any open head, and `roadmaps overlaps GroupSchemesOverABase` lists no open pull request
that changes it.

The Needs line keeps the title rather than the id because the section gate rejects an id that is not yet on main.
On a probe copy, the Needs text "GroupSchemesOverABase §§4.6 and 4.10;" gave
`UNRESOLVED: … GroupSchemesOverABase §4.10: not in the README` (1 blocking finding). With the title form the probe
gave 0 findings, and route and Dependencies prose citing §4.10 also gave 0.

The supplier-contract unit was also corrected in passing: its connectedness Check now says "over a field of
characteristic ≠ 2", since n = 2 must be invertible.

## Checks run

Dependency check (after all edits):

```text
candidate: TwistedBundlesAndHermitianPencils is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 225 edges, 0 problem(s)
```

The unedited README gives the same totals on the same board state (62/225, checked by swapping the files back and
forth). The review's 60/218 is drift in the shared board, not this change.

Section check (after all edits):

```text
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` lists one lead: "GroupSchemesOverABase §4.10: GroupSchemesOverABase has no 4.10 (checked main)".
  This is expected: §4.10 is the planned addition of F05. No Lean names were flagged. Mathlib and Tau Ceti names were
  not checked by the resolver ("no pinned Lake packages on this host"), but this round added no library names.
- `design.validate_plan` gives `[]`. Design summary: 6 layers, 18 targets, 46 tests (two new: "twisted P1" in 4.1,
  "degree of finiteness" in 4.3), 1 gap (1 for suppliers). plan.json is still the `json.dumps(indent=1)` form plus a
  trailing newline.
- `gates.manifest_text_problems` on `sources.toml` gives `[]`.
- Lean: this is a design package with no `Suggested.lean`, so there was no elaboration and no `#check @name` pass.
  No declaration names changed.

## New and changed supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | SchemeAndStackFoundations §2.11 | yes (main, `### 2.11`, `finite_pushforward_exact`) | yes | finite f: f_* exact, R^q f_* = 0 for q > 0 |
| 4.3 Check | SchemeAndStackFoundations §2.16 | yes (`tsen_theorem`) | yes | Br(K) = 0 for transcendence degree one over algebraically closed k |
| 1.1 | SchemeAndStackFoundations §2.22 | yes (`brauer_kummer_sequence`) | yes | now cited, not reproved |
| 2.1 | SchemeAndStackFoundations §2.16 | yes (`curve_Gm_cohomology`) | yes | H^q(𝔾_m) = 0, q ≥ 2, smooth curve over algebraically closed field |
| 3.1 | PurityForFlatCohomology §7.9 | yes (`### 7.9`, (b)) | yes | injectivity and torsion for noetherian integral regular X |
| 4.1, 5.1 | EtaleCohomologyFoundations §F.10.2 | yes | yes, with the coefficient map | geometric Frobenius on μ is q⁻¹; constant coefficients identity comparison |
| 0.1 | GroupSchemesOverABase §4.10 | planned addition (next free id) | stated in the supplier contract | design stage: written as a gap record in plan.json |

## Adversarial pass on changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conv. (iii) change of root datum | Spec ℂ ⊔ Spec ℂ, n = 3; Spec k; ∅; n = 1 | u = (1, 2) ∈ H⁰ˣ = (ℤ/3)ˣ²; on Spec k, u ∈ (ℤ/n)ˣ, φ(n) data; on ∅, H⁰ = 0 with unit group {0}; n = 1 gives the zero ring | holds | Check added |
| §0.1 first Check | Enriques over 𝔽̄_p (p odd), ℓ = 2; E over ℂ; E over 𝔽̄_p | Pic = ℤ¹⁰ ⊕ ℤ/2 with ω = (0, 1) ∉ 2Pic and 2ω = 0, so m = 2; E(ℂ) divisible, m = 1; E(𝔽̄_p) torsion and ℓ-divisible, m = 1 | holds | rewritten |
| Layer 0 ℙʳ example | r = 0, 1, 2 | Pic = 0, ℤ, ℤ; Pic^τ = 0 | holds | r ≥ 1 added |
| Conv. (v) and §1.2 real Checks | n = 0, 1, 2 | levels 0, ℤ/2, ℤ/2; transition 2 → 1 is ×2 on ℤ/2, which is 0; limit 0 = T₂Br(ℝ) | holds | n ≥ 1 added |
| §1.1(a) cited | ℙ¹ with n = 2; Spec ℚ_p with n = 2 | 0 → ℤ/2 → ℤ/2 → 0 → 0; 0 → 0 → ℤ/2 → ℤ/2 → 0 | holds | cited, not proved |
| §2.1(d) | ℙ¹; elliptic E; ℓ ≠ char k | H²(𝔾_m) = 0; Pic⁰ = 0 or E(k); Pic/ℓⁿ ≅ ℤ/ℓⁿ through deg, so Pic⁰ ⊂ ℓⁿPic with deg M = 0 | holds | cited part split off |
| §3.1 | Spec of a DVR; Spec 𝔽_p[[t]] with ℓ = p | Br(R) → Br(K) injective (cited); T_p of an injection is injective, since lim and [pⁿ]-torsion are left exact | holds | cited part split off |
| §4.1 twisted comparison | Spec k with n = e; ℙ¹/𝔽̄₂ with n = 1, ℓ = 3; constant H²(ℙ¹, ℤ/3) | 1 = q·q⁻¹; F₁^* = 2 versus geometric 1 on μ₃; geometric on ℤ/3 coefficients = 2 = F₁^* | corrected form holds, old form fails | rewritten, Check added |
| §4.2 eigenvalue Check | ℙ¹ × ℙ¹, n ≥ 1 | eigenvalues of F_n on H²(ℚ_ℓ) are pⁿ (algebraic classes), absolute value pⁿ ≠ 1 | holds | root datum named |
| §4.3 LES via finite pushforward | (ℙ¹, {0, ∞}); (ℙ¹, {0}) | H⁰ = ker(diag) = 0, H¹ = ℤ/m, H² ≅ H²(ℙ¹); H¹(ℙ¹, {0}) = 0 | holds | supplier corrected |
| §4.3 finite generation by degree | (Spec ℂ(t), ∅), ℓ = 2, i = 1, 2; ℙ¹ proper | H²(μ₂) = 0 (Pic = 0, Br = 0), so H²(ℤ₂(1)) = 0 is finitely generated; H¹(μ₂) infinite and H¹(ℤ₂(1)) of infinite rank; proper: all levels finite | holds | degree-wise, Check added |
| §4.4 unit rule | Spec k, m = ℓᵗ | root data on Spec k differ by (ℤ/m)ˣ; ord(uβ) = ord β since gcd(u, ℓ) = 1 | holds | clause added |
| §5.1 weight step | Z elliptic; Z a point; Z = ∅; n = 0 | eigenvalues α on H¹(ℚ_ℓ) with absolute value p^{n/2}, the same on the twist via the root datum; geometric on the twist α·p^{−n}; H¹ = 0 for a point or ∅; at n = 0, 1 = 1 | holds for n ≥ 1 | step made explicit |
| §4.10 addition | 𝔾_m with n = 2 (char ≠ 2); 𝔾_a with n = p; ℤ/2 with n = 2 (char ≠ 2); μ_p with n prime to p; α_p; n = −1 | surjective and étale; [p] = 0; [2] = 0; automorphism; automorphism; inversion | holds, controls fail as stated | char ≠ 2 added to Check |
| Scope, consumers, C02 and C03 prose | n/a | ownership and source-scope wording; no mathematical claim beyond the cited sections | n/a | rewritten |

## For the maintainer

- **Ownership against open work.** The [n]-surjectivity addition was searched by object in the roadmaps on main and at
  the open heads (`roadmaps grep` for "[n] … surjective" and for connected-group divisibility). Only elliptic curves
  (EllipticCurves, JacobianChallenge, ModularCurves) and abelian varieties state it. The pinned Tau Ceti
  `AlgebraicGeometry` has no general form. GroupSchemesOverABase Layer 4 stays the owner. Ownership against the
  board-only Parts II–V was not checked: they have no package or roadmap text.
- **Package stage.** The package must write `additions/multiplication-by-n-surjective-on-connected-commutative-groups.md`
  as `### 4.10 Multiplication by an invertible integer on a connected commutative group`, in Layer 4's style ("Prove
  `…`: …" with a `*Needs:* 4.1, 4.5, 4.6` line). The `additions.json` record should have layer "Layer 4: groups over a
  field and their ranks" and id "4.10". After the port, the §0.1 Needs line can be sharpened to
  "GroupSchemesOverABase §§4.6 and 4.10".
- **Names.** No cross-roadmap name changed. Section ids and target ids are unchanged, so the planned Parts II–V lose no
  citation.
- **Text.** No suspicious instruction was found in the review text. No source was fetched this round, and no
  `needs-references.toml` was written.

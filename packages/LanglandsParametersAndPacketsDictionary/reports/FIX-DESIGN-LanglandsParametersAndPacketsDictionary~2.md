# FIX-DESIGN-LanglandsParametersAndPacketsDictionary~2

Repair of the review `REV-DESIGN-LanglandsParametersAndPacketsDictionary` (review of 973f70b). Files edited:
`packages/LanglandsParametersAndPacketsDictionary/design/README.md`,
`packages/LanglandsParametersAndPacketsDictionary/design/plan.json`,
`packages/LanglandsParametersAndPacketsDictionary/sources.toml`. Plan after the repair: 8 layers, 30
targets, 76 tests, 2 gaps (2 for suppliers); `validate_plan` returns no problem.

## F01 (P1) — applied

§1.3: isomorphisms `(f, g)` with `g ∈ G(F^nr)` → `g ∈ G(F̆)` (F̆ the completion of `F^nr`),
`f ∘ ψ₁ = ψ₂ ∘ Ad(g)` over `F̆`, f an F-isomorphism; new bullet: `ψ₂ ∘ Ad(g) ∘ ψ₁⁻¹` is σ-fixed, hence
over F (`F̆^σ = F`); new Check: `G_m/ℚ₃`, `b = 1, 4` (Lang over `O_F̆ˣ`; over `F^nr`, `4ⁿ = 1`).
Locator adds Kaletha 2018 §3.1, p. 5. Plan 1.3 synced (new api `extPure_iso_descent`, test
`extPure_gm_completion`).

Verified: BunGAndNewtonStrata Conventions and §0.6 (`B(G)` on `G(L)`, `L = Ĕ`);
`kaletha-rigid-isocrystals` lines 200–202; `hkw-kottwitz` lines 326, 357. Pattern: §1.9 and
Layer 5 use classes of extended pure inner twists only through §1.3, so they now index by
`B(G)_basic` as stated; no other `G(F^nr)` conjugator occurs (the §1.3 bullet on pure inner twists
uses `F^nr` for the inflation of `H¹`, which is right).

## F02 (P2) — applied

§1.8: defines `H¹_sc(u → W, Z → G)` (Kaletha §3.4, pp. 15–16); the pairing goes through
`H¹ → H¹_sc ≅ Ȳ_{+,tor} ↪ π₀(Z(Ĝ̄)⁺)^D`; "left kernel trivial" → left kernel on `H¹` is the image of
`H¹(F, G_sc)`, trivial for p-adic F or tori; over `ℝ` the image is the characters killing `N_{ℂ/ℝ}`
(Proposition 5.3). New Checks: `SU(2)`, `SL₂` with `Z = μ₂`, `U(1)`. Summary: "components of the
centre of the dual of `G/Z`" → "of the preimage, in that centre, of the Galois invariants of Z(Ĝ)".

Verified: `kaletha-rigid` lines 727–753 (the SU₂ remark, §3.4) and 1570–1605 (Proposition 5.3,
Corollary 5.4); EndoscopicTransferAndUnitaryTraceComparison §1.11 (fibre over 0 over `ℝ` is the
image of `H¹(ℝ, G_sc)`). Plan 1.8: statement, locator `§3.4, pp. 15–16` added, two api, two tests.

## F03 (P2) — applied

§4.1 Check: "all four groups trivial or connected" → (a), (b) trivial, `S♮_φ` connected, `π₀(S⁺_φ)`
a quotient of `π₀(Z(Ĝ̄)⁺)`, equal to `μ₂` for `GL₂`, `Z = μ₂`, φ irreducible (with the computation).
§5.3 Check: "every enhancement trivial" → (a), (b) trivial; (c), (d) fixed by the §1.9 character
(surjectivity of `Z(Ĝ)^Γ → S♮_φ`, `π₀(Z(Ĝ̄)⁺) → π₀(S⁺_φ)`); `D^×` ↦ identity character (c),
nontrivial character of `μ₂` (d). Plan tests `component_gl`, `enhancement_gl` synced.

## F04 (P2) — applied differently

§§2.2–2.3 now cite FlagVarieties §3.1 for the type (and §3.2, §2.2); the Galois equivariance
`t(σQ) = μ_{G'}(σ)(t(Q))` and the quasi-split statement (exactly one parabolic F-subgroup containing
B of each Galois-stable type) are stated in §2.3 with a proof route; the planned ReductiveGroups
Layer 7 addition and `gap:parabolic-types-over-a-field` are deleted.

Why not the suggested narrowed ReductiveGroups addition: it would cite FlagVarieties §3.1, but
FlagVarieties consumes ReductiveGroups Layers 7/7b (its supplier contracts; its gaps
`standard-parabolic-scheme` and `tits-system-of-points`), so ReductiveGroups citing FlagVarieties
reverses the direction of supply; FlagVarieties itself works over algebraically closed fields only.
Both statements are short consequences of FlagVarieties §§2.2, 3.1, ReductiveGroups §§7.1–7.3 and
descent of closed subschemes (ModularCurves §0.5), so they sit in this roadmap. Scope and ownership
says so in one sentence.

## F05 (P2) — applied differently

§7.2: sign "EndoscopicTransferAndUnitaryTraceComparison Layer 11 (added)" → AutomorphicLFunctionsAndLocalFactors
§AL.4.1.3, with Mok §2.5, (2.5.9), pp. 35–36, Theorem 2.5.4(a), p. 36, and an `m = 1` Check. The
planned addition moves to AL group AL.4.1 (next free id AL.4.1.3) and carries the unramified Asai
factors, the factorization, continuation, nonvanishing at `s = 1` and the dichotomy independent of S.

Why the supplier moved: the statement is about L-functions of `GL_m(𝔸_E)`; AL already owns the
unramified factors and partial Euler products of any representation of the L-group (§§AL.4.1.1–4.1.2),
the simple pole of `L(s, π × π^∨)` (§AL.3.6.1) and the Jacquet–Shalika bound (§AL.3.3.8), and
TwistedAutomorphicDescents (gap `type-poles-and-cross-factor`, "section contract AL.3–AL.4") already
asks AL for the signed-Asai dichotomy. EndoscopicTransferAndUnitaryTraceComparison on main has no Asai
L-function (only the weak Asai identification of §11.0h). Verified in `mok-unitary` lines 1467–1500.

## C01 (small correction) — applied

§5.3: "the unique 𝔴-generic member … goes to the trivial representation" → "the packet … contains
exactly one 𝔴-generic member and ι sends it to the trivial representation" (existence and uniqueness
part of the condition, as Kaletha §5.4, p. 41). Plan 5.3 synced.

## C02 (small correction) — applied

Arthur, *Unipotent automorphic representations*, §6, p. 37 → pp. 37–38 in §2.3, §6.1, plan 6.1 and the
manifest locator (`arthur-unipotent-conjectures` line 939 is the foot of printed p. 37; the clauses
used are on p. 38).

## C03 (small correction) — applied

§3.2: "ρ … trivial on an open subgroup of inertia" → "whose `Ĝ(ℂ)`-coordinate is trivial on an open
subgroup of inertia". Same slip repaired in §3.1 ("`φ(I_F)` is finite" → the coordinate is trivial
on an open subgroup of `I_F` and takes finitely many values) and in two §3.3 Checks (finite /
infinite inertia image → values of the coordinate). Plan 3.1, 3.2, 3.3 synced.

## C04 (small correction) — applied

§5.2: the bullet "packets of distinct parameters are disjoint and exhaust `Irr(G_t(F))`" → a remark in
the definition: "Being the fibres of `LL(t, ·)`, the packets `Π_φ(t)` partition `Irr(G_t(F))`". Plan
api `lPacket_partition` now role `remark`.

## C05 (small correction) — applied

§7.1 Check: "`Ψ̃(1)` its quadratic ones" → quadratic ones in the self-dual case; in the unitary case
the characters χ of `𝔸_Eˣ/Eˣ` with `χ χ^c = 1`, not necessarily quadratic. Plan test `formal_N1` synced.

## C06 (small correction) — applied

BunGAndNewtonStrata contract: `B(G)_basic ≅ π₁(G)_Γ` moved from §1.18 to §1.11; §1.18 now reads
"basic classes, and the unique basic class with a given κ" (both read on main).

## C07 (small correction) — applied

§4.1: "(Gross–Reeder, §3.2, p. 15)" → "(after Gross–Reeder, §3.2, p. 15, who assume the maximal
central torus of G anisotropic and use the full centralizer)"; plan api `discrete_iff_finite` synced
(`gross-reeder` lines 512, 535–538).

## N01 (format note) — applied

Every "added by this roadmap" citation (Needs of §§1.1, 1.2, 1.7, 2.3, 7.2; Dependencies of Layers 1,
2, 7; Scope and ownership; supplier contracts) now cites the id: ReductiveGroups §9D.10,
AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 (the §2.3 one disappears with F04).

## N02 (format note) — applied

"`Suggested.lean` will declare the few that the pinned libraries can state" → "those the pinned
libraries can state are declared in `Suggested.lean`".

## Questions of the review

- `rec` at `n = 1`: SmoothRepresentationsOfLocalGroups SR.5.2 (*classical-llc-normalization*) says that
  reciprocity, from ClassFieldTheory Layer 9, sends a uniformizer to arithmetic Frobenius, with
  geometric source conventions transported by inversion. So `ψ_v = χ_v ∘ Art⁻¹` with the arithmetic
  Artin map is right; the §7.3 Check now cites that normalization.
- Global compatibility of `rec` and `recGL`: no statement of §7.3 depends on it, as the review
  says; no Check was added (it would widen the scope).

## Dependency check

```
candidate: LanglandsParametersAndPacketsDictionary is not in the merge order yet; checked as if placed after DiffeomorphismGroupsOfThreeManifolds (the intake inserts it when its design is accepted)
depcheck: 24 roadmaps, 108 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The new suppliers (FlagVarieties, ModularCurves) are on main; the counts
equal those of the reviewed text (the merge-order graph does not count edges to roadmaps on main).
`roadmaps resolve` lists one citation found nowhere: AutomorphicLFunctionsAndLocalFactors §AL.4.1.3,
the planned addition. A full gate run on a scratch copy (placeholder `Suggested.lean`) gave 0 for
every README check (latex, tex, prnum, round-labels, residue, layer-ids, …); its remaining failures
are artefacts of the copy (no import, not in the order, a manifest in the folder, no git).

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.7, Layer 1, Scope, contracts | ReductiveGroups §9D.10 | planned | — | addition `inner-twists-over-any-field`; next free id on main (last unit 9D.9) |
| 1.1 | ReductiveGroups §7.2 | yes | yes | based root datum with Galois action |
| 1.1 | ReductiveGroupsPartII §§RG2.5.1, RG2.5.2 | yes | yes | |
| 1.2, 1.7 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | yes | yes | |
| 1.3 | BunGAndNewtonStrata §0.6 | yes | yes | σ-conjugacy in `G(Ĕ)`, matching the repaired conjugator |
| 1.3 | BunGAndNewtonStrata §§1.11, 1.12, 1.13, 1.18, 1.44 | yes | yes | §1.11 has `B(G)_basic ≅ π₁(G)_Γ` (C06) |
| 1.3 | ReductiveGroupsPartII §RG2.1.1 | yes | yes | |
| 1.7, 1.8 | EndoscopicTransferAndUnitaryTraceComparison §§1.2, 1.9, 1.11 | yes | yes | §1.11's real fibre agrees with the repaired kernel |
| 1.8 | ArithmeticGaloisDuality §R02.1.5 | yes | yes | |
| 1.8 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | |
| Layer 1 | ArithmeticGaloisDuality §§R02.1.2, R02.4.2; ClassFieldTheory Layers 5, 8; ProfiniteCohomology Layer 7; ReductiveGroups §9D.1 | yes | yes | unchanged items |
| 2.2 | FlagVarieties §3.1 | yes | yes | type and uniqueness of the standard representative, over an algebraically closed field (Ĝ over `ℂ`) |
| 2.2 | FlagVarieties §3.2 | yes | yes | `gP_Jg⁻¹ = P_J ⇒ g ∈ P_J(k)` |
| 2.2 | ReductiveGroups §7.3 | yes | yes | Levi complements |
| 2.2, 2.3 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | |
| 2.3 | FlagVarieties §2.2 | yes | yes | smooth closed subgroups containing B are the `P_J`; parabolic F-subgroups are smooth (ReductiveGroups §7.3) |
| 2.3 | FlagVarieties §3.1 | yes | yes | |
| 2.3 | ReductiveGroups §7.1 | yes | yes | Borel subgroups conjugate; maximal tori of a finite-type affine group conjugate (applied in B) |
| 2.3 | ReductiveGroups §7.2 | yes | yes | absolute root datum with Galois action |
| 2.3 | ReductiveGroups §7.3 | yes | yes | parabolic k-subgroups (`IsParabolic`), `P_G(λ)` for the `D^×` Check |
| 2.3 | ModularCurves §0.5 | yes | yes | closed subschemes along an affine, flat, surjective morphism (`DescentDatum.isClosedImmersion_descended_hom`) |
| 3.1, 3.3 | LanglandsParameterStacks §§0.1, 0.2 | yes | yes | tame unipotent `GL₂` example in §0.2 |
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5; ReductiveGroupsPartII §RG2.5.2 | yes | yes | |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.0.4; AutomorphicFormsOnReductiveGroups §2.4 | yes | yes | |
| 5.3 | ModularityAndLanglandsExtensions §3.13; ExceptionalThetaCorrespondencesForG2 §0.8 | yes | yes | |
| 7.1 | AutomorphicFormsOnReductiveGroups §§3.2, 4.2; AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes | |
| 7.2 | ModularityAndLanglandsExtensions §§3.4, 3.8 | yes | yes | |
| 7.2, Layer 7, Scope, contracts | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | planned | — | addition `conjugate-self-dual-cuspidal-sign`; next free id of group AL.4.1 (last unit AL.4.1.2), free at every open head |
| 7.2 | EndoscopicTransferAndUnitaryTraceComparison §11.0e | yes | yes | Check only |
| 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes | uniformizer ↦ arithmetic Frobenius |
| 7.3, Layer 7 | AutomorphicFormsOnReductiveGroups §2.5; EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, 11.0g–11.0h | yes | yes | unchanged items |
| Scope | EndoscopicTransferAndUnitaryTraceComparison §1.6 | yes | yes | characteristic 0 |
| Scope, contracts | FlagVarieties §§2.2, 3.1, 3.2 | yes | yes | as in §§2.2–2.3 |
| contracts | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.1.2 | yes | yes | `L(s, t, r)` for any r; partial Euler products `L^S(s, π, r)` |
| contracts | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | `Λ(s, π × π^∨)` has a simple pole at 1 |
| contracts | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | Satake bound, for independence of S |

## Adversarial pass (changed and added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 isomorphisms over `F̆` | `G_m/ℚ₃`, `b = 1, 4` | `g σ(g)⁻¹ = 4` solvable in `O_F̆ˣ` (Lang, `4 ≡ 1 mod 3`); over `F_n`: norm gives `1 = 4ⁿ`, false | holds; old form fails | F01 |
| 1.3 f over F | general; `G_m` | `σ(ψ₂ Ad(g) ψ₁⁻¹) = ψ₂ Ad(b₂ σ(g) b₁⁻¹) ψ₁⁻¹ = ψ₂ Ad(g) ψ₁⁻¹` using `σ(ψ) = ψ ∘ Ad(b)`; `(F̆ ⊗ A)^σ = A` | holds | none |
| 1.8 `H¹ → H¹_sc` fibre | `SU(2)/ℝ`, `Z = 1` | `|H¹| = 2`, `G_sc = G`, `H¹_sc` a point, `Z(PGL₂) = 1` | left kernel = image of `H¹(ℝ, G_sc)`, 2 elements | F02 |
| 1.8 image over `ℝ` | `SL₂/ℝ`, `Z = μ₂`; `U(1)/ℝ`, `Z = 1` | `Z(Ĝ̄)⁺ = μ₂`, trivial Γ, `N(z) = z² = 1`: image all 2 characters, 3 classes onto 2; `Z(Ĝ)^Γ = {±1}`, `N(z) = z z⁻¹ = 1`, `H¹ = ℝˣ/N ℂˣ = ℤ/2`, perfect | holds | none |
| 2.3 Galois equivariance, quasi-split | `U(3)` (involution swaps α₁, α₂), `GL₂`, `D^×` | stable subsets `∅`, `{α₁, α₂}` ↔ B, G; `GL₂`: B, G; `D^×` not quasi-split, only type S occurs | holds | F04 |
| 3.1–3.3 inertia coordinate | `GL₁` unramified χ; tame `GL₂` over `ℚ_ℓ` | `φ(I_F) = {(1, w)}` infinite (old bullet false); coordinate 1 on `I_F`; `[[1, t_ℓ(w)], [0, 1]]` infinitely many values | holds | C03 |
| 4.1 `GL₂`, `Z = μ₂` | φ irreducible | `GL₂/μ₂ ≅ PGL₂ × G_m` by `g ↦ (ḡ, det g)`; kernel of `(g, t) ↦ gt` is `±(1, 1)`; `S⁺_φ = {(±1, t)} = μ₂ × ℂˣ`; `π₀ = μ₂` | holds | F03 |
| 5.3 surjectivity for `GLₙ` | `φ = ⊕ m_i φ_i`, dims `d_i` | `S_φ = Z · (S_φ ∩ SLₙ)`; `π₀(S_φ ∩ SLₙ) = ℤ/gcd(d_i)`, class of `e^{2πi/n}` is `Σ d_i m_i / n = 1`, a generator; `φ` irreducible of dim 2: `S♮_φ = ℂˣ`, `λ_b = id` | holds | F03 |
| 5.3 Whittaker condition | assignment with no / two generic members | condition now false in both, not vacuous | holds | C01 |
| 7.1 unitary `Ψ̃(1)` | `E = ℚ(i)`, χ of infinite order with `χ∞(z) = (z/|z|)⁴` | `χ^c = χ̄ = χ⁻¹`, so `χχ^c = 1`, not quadratic | holds | C05 |
| 7.2 sign, `m = 1` | χ with `χχ^c = 1` | `χ(N y) = χ(y)χ^c(y) = 1` ⇒ `χ|` ∈ `{1, ω}`; `L(χ|) L(χ| ω) = ζ_F L(ω) = ζ_E` in both cases; pole of `As⁺` iff `χ| = 1` | holds | F05 |
| §AL.4.1.3 factorization | split `v = ww̄`; inert v | split: two copies of `det(1 − A_w ⊗ A_w̄ X)`; inert: `∏(1 − α_i X)(1 + α_i X) ∏_{i<j}(1 − α_iα_j X²)² = ∏_{i,j}(1 − α_iα_j X²)`, the factor of `μ_w × μ_w^c` with `q_w = q²` | holds | F05 |
| §AL.4.1.3 independence of S | one unramified v | JS bound `|α| < q_w^{1/2}`: `|α_i/q_v| < 1`, `|α_iα_j/q_v²| < 1`, `|a_i b_j/q_v| < 1`; local factors finite, nonzero at 1 | holds | none |
| 7.3 `ψ_v = χ_v ∘ Art⁻¹` | `n = 1` | SR.5.2: uniformizer ↦ arithmetic Frobenius | holds | question |
| 4.1 discreteness (C07) | `GL₁` | `S_φ = Z(Ĝ)^Γ = ℂˣ`, quotient finite, discrete; centre not anisotropic | holds (README's general form) | C07 |

## Ownership

Checked by object with the roadmaps search over main and the 313 open roadmap pull requests:
inner twists over an arbitrary field (none); types of parabolics with Galois action and rational
parabolics of quasi-split groups (only FlagVarieties §3.1 over algebraically closed fields, and
ReductiveGroups §7.2, absolute root datum with Galois action); signed Asai L-functions (TwistedAutomorphicDescents
and GanGrossPrasadUnitaryGroups ask AL for them; an open head of AL, #4856, defines the local
signed Asai factors as AL.4.2.5 and takes the pole sign as a hypothesis in AL.5.1.3, AL.5.3.3; no
roadmap states the global dichotomy or the continuation).

## Notes for the maintainer

- **Two adders of one id.** Open pull request #3027 adds ReductiveGroups §9D.10 *Unitary groups of
  Hermitian spaces* (cited by HermitianFormsAndLattices, OrbitMeasuresOnAdelicGroups,
  GeometryOfNumbersAndQuadraticArithmetic there); this package plans §9D.10 *inner twists over an
  arbitrary field* by the next-free-id rule on main. The second to merge renumbers its addition and
  its citations.
- §AL.4.1.3 also serves the Asai requests of TwistedAutomorphicDescents (`type-poles-and-cross-factor`)
  and GanGrossPrasadUnitaryGroups. When #4856 merges, its AL.4.2.5 local factors at unramified places
  are those of §AL.4.1.3 (AL.4.1.1 with r the Asai representation); the AL author should make the two
  agree.
- EndoscopicTransferAndUnitaryTraceComparison no longer receives an addition from this package.
  `gap:parabolic-types-over-a-field` is gone; nothing is added to ReductiveGroups Layer 7.
- New suppliers: FlagVarieties (§§2.2, 3.1, 3.2) and ModularCurves (§0.5), both on main.
- Manifest: `kaletha-rigid` locator gains §3.4 (pp. 15–16); `mok-unitary` gains §2.5 (pp. 35–36),
  Theorem 2.5.4(a) (p. 36) and a `cited_for` entry; `arthur-unipotent-conjectures` §6 now pp. 37–38,
  with `cited_for` 2.3.
- The review's source issue (Kaletha 2016, Corollary 5.4 over `ℝ`) is reflected in §1.8, which now
  cites Proposition 5.3 for the real image and states the kernel on `H¹` correctly.

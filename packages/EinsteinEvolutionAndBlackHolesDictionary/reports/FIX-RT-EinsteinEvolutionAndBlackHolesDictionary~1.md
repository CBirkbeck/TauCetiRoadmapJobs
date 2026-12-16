# FIX-RT-EinsteinEvolutionAndBlackHolesDictionary~1

Repair of red-team round 1 (passes a and b, head acab4b3). Files changed: `packages/EinsteinEvolutionAndBlackHolesDictionary/README.md`
and `packages/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean`. `sources.toml`, `metadata.toml`, `design/plan.json`,
`additions.json` and `additions/` are unchanged.

## RT-EinsteinEvolutionAndBlackHolesDictionary~1a/F01 (P2) — applied

§6.2 now cites SemiRiemannianFoundations §2.3 for C^(0,1)_loc and C^(1,1)_loc (α = 1, k = 0, 1) instead of defining them;
the Strengths bullet cites §2.3 for the inclusions. Conventions "Extensions", the Scope bullet ("Γ-extensions for the
locally Lipschitz classes"), "Cited, not redefined", the Mathlib entry, §6.2 *Needs:*, Layer 6 Dependencies and the
supplier list now name §2.3.

## RT-EinsteinEvolutionAndBlackHolesDictionary~1a/F02, RT-EinsteinEvolutionAndBlackHolesDictionary~1b/F01 (P2) — applied

Routes of 2.1 and 4.2 now cite SemiRiemannianFoundations §2.4 (Levi-Civita compatible with local isometries) and §3.3
(naturality); §3.2 stays for uniqueness. "Isometric immersions" became "of the same dimension" (a line wound
isometrically onto a circle maps geodesics to non-geodesics). §2.4, §3.3 added to *Needs:* of 2.1, 4.2, 4.3,
Dependencies of Layers 2, 4, Scope and supplier list.

## RT-EinsteinEvolutionAndBlackHolesDictionary~1a/C01 (small correction) — applied

Couplings: "Kommemi and Dafermos 2005 write G = 8πT, and Dafermos 2005 leaves T general"; the Maxwell 1/4π, the scalar
rescaling and the Raychaudhuri witness are now Kommemi's alone (Daf05 (2) has T_vv). Same pattern in §2.2: the Dafermos
citation of the reduced equations now reads "§1.2, (1)–(4), for a general T".

## RT-EinsteinEvolutionAndBlackHolesDictionary~1a/C02, RT-EinsteinEvolutionAndBlackHolesDictionary~1b/C01 (small correction) — applied

§5.1: the definition is called "the standard notion (compare Dafermos–Rodnianski §2.5 and Hintz 2026, the paragraph after
Theorem 3.4, which use the boundary it produces)". The citations of §5.3 (a), (d) are unchanged.

## RT-EinsteinEvolutionAndBlackHolesDictionary~1a/C03 (small correction) — applied

§6.2: "null for a continuous g̃ in the sense of LorentzianGeometry §4.2, which allows continuous metrics"; the sentence
attributing the decision to §1.3 is gone. LorentzianGeometry §1.3 was cited for nothing else, so it left §6.2 *Needs:* and
Layer 6 Dependencies; the supplier entry is now "§1.2 (time cones): orthochronous maps (3.3)", and §4.2's entry names 6.2.

## RT-EinsteinEvolutionAndBlackHolesDictionary~1b/C02 (small correction) — applied

Downstream consumers: "Roadmaps on the following results would state their theorems in this vocabulary", and each of the
eight bullets "would use"; three bullets reflowed.

## RT-EinsteinEvolutionAndBlackHolesDictionary~1b/C03 (small correction) — applied

Both Checks of 4.3 now read "R is a reduced development, and Q_max = R whenever Q_max exists" (Minkowski) and "Q_max = R
whenever Q_max exists" (Reissner–Nordström). If Q_max exists its domain contains R and lies in R, and its functions agree
with the explicit ones by the definition.

## RT-EinsteinEvolutionAndBlackHolesDictionary~1a/N01, RT-EinsteinEvolutionAndBlackHolesDictionary~1b/N02 (format note) — applied

Cited where used: Chruściel–Lopes Costa–Heusler §2.4 and (2.11) at the exterior form (b) of §5.3 (CCH12 line 198–213:
M_ext = ∪φ_t(S_ext), B = M ∖ I⁻(M_ext), d.o.c. = I⁺ ∩ I⁻); Chruściel–Delay Appendix F, (F.1)–(F.2) as a comparison for
the boosted family of §3.3 (CD03 lines 3574–3606). Both match their `cited_for` in `sources.toml`.

## RT-EinsteinEvolutionAndBlackHolesDictionary~1a/N02, RT-EinsteinEvolutionAndBlackHolesDictionary~1b/N03 (format note) — applied

`[FiniteDimensional ℝ E]` removed from the `variable` line of `section Layer5`. The elaborated types of
`IsCoordinateGeodesicOn` and `forwardGeodesicTimes` are unchanged (they never carried it); no README text mentions it.

## RT-EinsteinEvolutionAndBlackHolesDictionary~1b/N01 (format note) — applied differently

Listing §3.2 in 3.1's *Needs:*, §2.2 in 1.1/1.2's and §5.3 in 5.2's would make Needs cycles (3.2, 2.2 and 5.3 need those
sections). Instead the four pointers are marked forward: "§3.2 below, through the Kerr-star charts", "(R2) of §2.2 below",
"(R1), (R2) of §2.2 below", "form (d) of §5.3 below". A scan of every section found no other forward reference.

## RT-EinsteinEvolutionAndBlackHolesDictionary~1a/N03 (format note) — not actionable in this package: the addition is the unit alone

A board package's `additions/<slug>.md` holds only the new unit, and `additions.json` has no field for lines in the
supplier's own lists. The unit's *Needs:* already names LorentzianGeometry §§1.1–1.2. At the port, Layer 10's Dependencies
of WaveEquationsOnLorentzianManifolds can take "§10.4: LorentzianGeometry §§1.1–1.2", and its Downstream consumers this
roadmap (§10.4, used by §1.2).

## Checks run

- `lake env lean packages/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean` (from the content checkout): exit 0, nine
  `declaration uses 'sorry'` warnings (the nine theorems), no errors. The imported Tau Ceti object files were present.
- `#check @name` for all 24 declarations, in one scratch copy of the file: every type agrees with its README statement;
  `metricDivergence` keeps `[FiniteDimensional ℝ E]` (Layer 1), the Layer 5 definitions take `E` with
  `[NormedAddCommGroup E] [NormedSpace ℝ E]` only, exactly as before the edit.
- Dependency check (the brief's command), after the last edit:

      depcheck: 37 roadmaps, 143 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- Package gate in a scratch repository (`gate . EinsteinEvolutionAndBlackHolesDictionary --base HEAD~1`), after the last
  reflow: every counter 0, `OK`.
- `roadmaps resolve` on the README: only "WaveEquationsOnLorentzianManifolds §10.4", the package's own addition (id still
  free: Layer 10 of that roadmap on main ends at `### 10.3 The Proca equation`). No Lean name found nowhere.
- SemiRiemannianFoundations on current main is identical to the content checkout read for §2.3, §2.4, §3.2, §3.3.

## Supplier citations changed by this repair

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | SemiRiemannianFoundations §2.4 | yes | yes | Levi-Civita connection "compatible with restriction, local isometries" |
| 2.1 | SemiRiemannianFoundations §3.3 | yes | yes | "naturality under local affine diffeomorphisms and restriction" of flow and exponential |
| 4.2 | SemiRiemannianFoundations §2.4, §3.3 | yes | yes | same; Φ is a local isometry of equal dimension |
| 4.3 | SemiRiemannianFoundations §2.4, §3.2–§3.3 | yes | yes | through "§4.2's argument" |
| 6.2 | SemiRiemannianFoundations §2.3 | yes | yes | `C^{k,α}_loc`, `0 < α ≤ 1`, chart independence, componentwise form, C^(k+1) ⊂ C^(k,α) ⊂ C^k |
| 6.2 | LorentzianGeometry §4.2 | yes | yes | null hypersurface of a continuous nondegenerate g, C¹ immersion; eikonal form |

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §6.2 C^(0,1)_loc = §2.3 (k, α) = (0, 1) | −dt² + (1 + \|t\|)dx² | component Lipschitz (constant 1), not C¹ at t = 0 | in C^(0,1), not C^(1,1) | none |
| §6.2 C^(1,1)_loc = §2.3 (1, 1) | −dt² + (1 + t\|t\|)dx² | derivative 2\|t\|, Lipschitz constant 2; second derivative jumps 2 → −2 | in C^(1,1), not C² | none |
| Strengths via §2.3 | C² ⇒ C^(1,1) (k = 1); C^(1,1) ⇒ C¹ ⇒ C^(0,1) (k = 0) | both inclusions from §2.3's third bullet | holds | citation added |
| Lipschitz-metrics bullet | threshold Check, α = 1, 2 | ∂_u(1 + \|u\|^α) bounded by α near 0 | (b) fails, as stated | none |
| §6.2 null (LG §4.2) | N = {v = v₀}, continuous −du dv + r²γ; {t = 0} in ℝ^(1,1) | g̃⁻¹(dv, dv) = 0, dv ≠ 0; induced form on {t = 0} is +dx² | null; not null | wording |
| isometries preserve geodesics (2.1) | SO(2) about the z-axis fixing p on it in ℝ^(1,3) | Fix(H) = {x = y = 0}, the t–z plane | totally geodesic | citation |
| "of the same dimension" (4.2) | arclength immersion of (ℝ, dt²) onto the unit circle in ℝ² | geodesic t ↦ t maps to a curve with curvature 1 | fails without the clause | clause added |
| Couplings witness | Kommemi (21), real φ; Daf05 (2) | −4πrΩ⁻²(∂_vφ)² = −(κ/2)rΩ⁻²(∂_vφ)² at κ = 8π; Daf05: −4πrΩ⁻²T_vv, T_vv = (∂_vφ)² for T^SF | holds | Daf05 separated |
| Kommemi normalisations | T^EM_K = (1/4π)(FF − ¼gF²), T^KG real | 8π/(4π) = 2 for F; 8πφ_K² = 2φ₂² gives φ_K = (4π)^(−1/2)φ₂ | holds | none |
| Q_max Checks (4.3) | Minkowski data, u₁ = 1; RN rectangle | R is a reduced development; Q_max ⊇ R ⊇ Q_max when it exists | holds under existence | conditional added |
| CCH12 at form (b) | Schwarzschild on the ingoing extension r > 0, M_ext = {r > 2M} | I⁻(M_ext) = {U_K < 0} = {r > 2M}, B = {0 < r ≤ 2M}, as the form (d) Check of §5.3 | agrees | citation |
| 3.1 orientation pointer | Schwarzschild block 0 < r < 2M, M = 1, point r = 1 | Δ_r = −1, X = ∂_v − 2∂_r; g_* = dv² + 2dv dr there, g_*(X, X) = 1 − 4 = −3 = −(ρ²/Ξ²)(Δ_r + 2 + 2Δ_r²) | timelike, orients the block | wording |

## Ownership and open pull requests

No object changes owner: §6.2 now cites SemiRiemannianFoundations (on main) for the Hölder classes, and LorentzianGeometry
§4.2 (on main) for null hypersurfaces of continuous metrics; the scope sentence "No other roadmap defines any of these"
is true again, as the extension notion for those classes is the only part of §6.2's opening owned here. The
overlap report lists no open pull request that changes this roadmap or drops a cited id.

## For the maintainer

- No Lean name of this roadmap changed; `Suggested.lean` lost only an unused section binder.
- New supplier dependencies are sections of roadmaps already cited (SemiRiemannianFoundations §2.3, §2.4, §3.3); no edge is
  added. LorentzianGeometry §1.3 is no longer cited.
- At the port of the §10.4 addition, Layer 10's Dependencies and the Downstream consumers of
  WaveEquationsOnLorentzianManifolds may take the two lines described under 1a/N03.

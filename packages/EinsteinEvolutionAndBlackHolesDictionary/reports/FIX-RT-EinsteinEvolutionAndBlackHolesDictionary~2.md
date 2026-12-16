# FIX-RT-EinsteinEvolutionAndBlackHolesDictionary~2

Repair of red-team round 2 (passes a and b, head 1c1f99b). File changed:
`packages/EinsteinEvolutionAndBlackHolesDictionary/README.md`. `Suggested.lean`, `sources.toml`, `metadata.toml`,
`design/plan.json`, `additions.json` and `additions/` are unchanged.

## RT-EinsteinEvolutionAndBlackHolesDictionary~2a/F01, RT-EinsteinEvolutionAndBlackHolesDictionary~2b/F01 (P2) — applied

The trivial action met the definition (Γ = M). §2.1: "smooth action" → "smooth nontrivial action" (effective, SO(3)
simple); new Centre item (Γ closed, 1-dimensional, components timelike geodesics; r continuous; M/SO(3) a 2-manifold
with boundary Γ) with route; three Checks. §5.1, §5.3 cite it; §5.3 *Needs:* lists §2.1, §2.2. Notes below.

## RT-EinsteinEvolutionAndBlackHolesDictionary~2a/N01 (format note) — applied

§3.5: "Negative masses M < 0 are included, and M = e = 0, Minkowski space, is in none of the three classes." Checked:
(0, 0) fails 0 < M, M > 0 and |e| > M; (−1, 0) is superextremal (|e| = 0 > −1, D = 1 + 2/r > 0).

## RT-EinsteinEvolutionAndBlackHolesDictionary~2a/N02 (format note) — applied

Conventions, Extensions bullet: "of its §2.3" → "of SemiRiemannianFoundations §2.3".

## RT-EinsteinEvolutionAndBlackHolesDictionary~2b/N01 (format note) — applied

§5.4 Minkowski Check: "with Ω = 1/r on the exterior (§5.1)" → "with Ω = ρ = 1/r on the exterior, as in the Checks of §5.1
(the same computation with the round metric of S^(n−1) in place of γ)". Recomputed for ℝ^(1,n): g = −du² − 2du dr + r²γ_(n−1)
and dr = −dρ/ρ² give ρ²g = −ρ²du² + 2du dρ + γ_(n−1), and Ω^(−(n−1)/2)φ = r^((n−1)/2)φ.

## Notes on the repair of 2a/F01 and 2b/F01

- Centre item (§2.1): at p ∈ Γ the isotropy representation fixes exactly a timelike line and acts on its (spacelike)
  orthogonal complement as the full rotation group; Γ is closed, and when nonempty an embedded totally geodesic
  1-dimensional submanifold whose components are images of timelike geodesics; r is continuous on M; M/SO(3) is a
  Hausdorff topological 2-manifold with boundary, interior Q, boundary the image of Γ.
- Route: an isometry fixing p with dA_p = id is the identity (it commutes with exp_p, SemiRiemannianFoundations §2.4,
  §3.3; normal neighbourhoods §3.4; open-closed on connected M), so the isotropy representation is nontrivial, hence
  injective; its image is orthochronous (Orientation) and fixes the Haar average e of a future timelike vector (open
  convex cone, LorentzianGeometry §1.2 (a)); e^⊥ is spacelike (§1.2 (c)); an injective homomorphism SO(3) → SO(e^⊥) of
  Lie groups of equal dimension is onto. On an invariant small ball exp_p is an equivariant diffeomorphism, which gives
  the fixed set, the area bound O(|x|²) and the half-plane chart (s, |x|). Both reviews' routes (3 ⊕ 1 decomposition;
  averaging) reach the same conclusion; the averaging route was written because it needs only cited supplier sections
  and no classification of SO(3)-representations.
- The suggested rigidity citation "the argument of §4.2" was not used in §2.1 (it would be a forward reference into
  Layer 4); the same argument is given with the supplier sections directly.
- Pattern: every use of the centre was searched (`centre`, `axis`, `Γ`, `r = 0`). Changed: §5.1 "(with the centre, if
  any, as a boundary curve, as the Centre bullet of §2.1 allows)"; §5.3 Prove item (form (c) for the area radius, "which
  is continuous on M by the Centre bullet of §2.1"); §5.3 route ("a closed embedded submanifold of codimension 3 (the
  Centre bullet of §2.1)"); §5.3 *Needs:* "§2.1, §2.2, §5.1, §5.2; §3.2, §3.5 (Checks)". Unchanged and still correct:
  §4.3 Reconstruction ("empty centre", the action on S² is nontrivial), the §5.3 Minkowski Check (quotient with centre
  {ũ ≤ ṽ}, centre ũ = ṽ), §5.2 "off the axis", §6.1's boundary attachments (r = 0 there is attached, not a fixed set).
- Every Check of §2.1 was recomputed against the new definition: Minkowski, Schwarzschild exterior, de Sitter static
  patch, Reissner–Nordström and the product Q × S² carry nontrivial actions and stay admitted; the ℝP² example stays
  excluded by the orbit clause.
- *Needs:* of §2.1 and Layer 2 Dependencies gain LorentzianGeometry §1.2 and SemiRiemannianFoundations §3.4; the supplier
  list entries for LorentzianGeometry §1.2 and a new SemiRiemannianFoundations §3.4 entry name 2.1. Both suppliers were
  already cited, so no edge is added.
- `Suggested.lean`: the module docstring already names spherical symmetry as not statable (no quotient 2-manifold, no
  orbit area at the pins); nothing there mentions the action, so nothing changes.

## Checks run

- `lake env lean packages/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean` (from the content checkout): exit 0,
  nine `declaration uses 'sorry'` warnings (the nine theorems), no errors. The file is byte-identical to the head.
- `#check @name` for all 24 declarations, in one scratch copy of the file: exit 0, no errors. The elaborated types are
  those of the brief's signature list, with no binder lost; no README statement whose Lean counterpart exists changed, so
  no type needed a change.
- Dependency check (the brief's command), after the last edit:

      depcheck: 37 roadmaps, 143 edges, 0 problem(s)

  No UPWARD, CYCLE or moved line.
- Full gate on a scratch copy of README.md, Suggested.lean and metadata.toml:
  `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0
  no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0
  round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`.
  `git=1` is the scratch copy not being a repository.
- `roadmaps resolve` on the README: only "WaveEquationsOnLorentzianManifolds §10.4", the package's own supplier addition
  (Layer 10 of that roadmap on main still ends at §10.3). No Lean name found nowhere.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | LorentzianGeometry §1.2 | yes | yes | (a) each time cone an open convex cone; (c) for timelike v, b positive definite on v^⊥, V = ℝv ⊕ v^⊥ |
| 2.1 | LorentzianGeometry §2.2 | yes | yes | de Sitter space ℝ ×_cosh Sⁿ, for the global de Sitter Check |
| 2.1 | SemiRiemannianFoundations §2.4 | yes | yes | Levi-Civita connection compatible with local isometries |
| 2.1 | SemiRiemannianFoundations §3.3 | yes | yes | naturality of the exponential map under local affine diffeomorphisms |
| 2.1 | SemiRiemannianFoundations §3.4 | yes | yes | every point has a normal neighbourhood: exp_p a C¹ diffeomorphism on a star-shaped open set |
| 5.3 | LorentzianGeometry §3.3, §5.2, §7.1, §7.6 | yes | yes | unchanged; push-up and achronal boundaries |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.1–§11.3 | yes | yes | unchanged; Penrose factor and radiation field |

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| definition, nontrivial | trivial action on ℝ^(1,3); spatial rotations; Q × S²; SO(3) on ℝ × (ℝ³ ∖ 0)/±1 | point orbits only (Γ = M); Γ = t-axis; Γ = ∅; ℝP² orbits | excluded; admitted; admitted; excluded (orbit clause) | "nontrivial" |
| nontrivial ⇒ effective | kernel of the action | a normal subgroup of the simple SO(3): {1} or SO(3) | holds | sentence |
| Centre, isotropy | ℝ^(1,3) at (t, 0); global de Sitter at a pole | dA = 1 ⊕ R, fixed ∂_t, g(∂_t, ∂_t) = −1; same with T_N S³ | fixed line timelike, complement rotated by all of SO(3) | Check |
| Centre, signature forces timelike | invariant forms on ℝ ⊕ ℝ³ under 1 ⊕ R | c₁ds² + c₂\|dx\|²; (−, +, +, +) needs c₁ < 0 < c₂ | the fixed line cannot be spacelike | none |
| Centre, dimension and components | ℝ^(1,3); ℝ ×_cosh S³; Q × S² | Γ = {x = 0}; Γ = {χ = 0} ∪ {χ = π}; Γ = ∅ | 1, 1 (two components), empty | "when nonempty" |
| Centre, r continuous | ℝ^(1,3); de Sitter | r = \|x\| → 0; r = cosh t sin χ → 0 at χ → 0, π | holds | none |
| Centre, orbit space | ℝ^(1,3); de Sitter; Q × S² | half-plane {(t, ρ) : ρ ≥ 0}; strip ℝ × [0, π]; Q | boundary = image of Γ | Check |
| route, rigidity | R ∈ SO(3) at (t, 0) in ℝ^(1,3) | dR = 1 ⊕ R = id only for R = 1 | consistent | none |
| route, onto SO(e^⊥) | injective ρ : SO(3) → SO(e^⊥) | dρ injective (ρ(exp tX) = 1 for all t forces X = 0), dims 3 = 3, open image in connected group | onto | none |
| de Sitter Check | r = cosh t sin χ | g⁻¹(dr, dr) = −sinh²t sin²χ + cos²χ = 1 − cosh²t sin²χ = 1 − r²; m = (r/2)r² = r³/2; ϖ_Λ = r³/2 − 3r³/6 = 0 | agrees with the static-patch Check | Check |
| trivial-action Check | Q = ∅ | U = ∅, ℐ⁺_Q = ∅, J⁻(∅) = ∅, E = ∅, B = M | as stated | Check |
| §5.3 route | timelike segment along the t-axis of ℝ^(1,3) | moved to (s, εs(1 − s), 0, 0), timelike for small ε; u = v = t increasing along the axis | holds | citation |
| §5.3 form (c) for r | r of ℝ^(1,3) | \|x\| continuous on M | defined | citation |
| §3.5 classes | (M, e) = (0, 0), (−1, 0), (0, 1) | none; superextremal; superextremal | Minkowski in none | sentence |
| §5.4 Check, any n | ℝ^(1,n), ρ = 1/r | ρ²g = −ρ²du² + 2du dρ + γ_(n−1) | same as N = 4 | wording |

## Ownership and open pull requests

The Centre item is a property of the spherically symmetric spacetimes this roadmap defines; no roadmap on main or at an
open head states it (searched by object: isotropy representations, fixed-point sets of isometries, rigidity of
isometries). RiemannianGeometry and Tau Ceti's `TauCeti.RiemannianIsometry.ext_of_mfderiv_eq` have the rigidity only for
Riemannian isometries, through the distance; the Lorentzian step is derived here from SemiRiemannianFoundations
§2.4, §3.3, §3.4. The overlap report lists no open pull request that changes this roadmap or drops a cited id.

## For the maintainer

- No Lean name changed; `Suggested.lean` is unchanged.
- The definition of a spherically symmetric spacetime now asks for a nontrivial action; every consumer inside the roadmap
  (§2.2, §4.3, §5.1–§5.3, §6.1) uses actions that are nontrivial, so no statement downstream changes meaning.
- New supplier sections are of roadmaps already cited (LorentzianGeometry §1.2, SemiRiemannianFoundations §3.4); no
  dependency edge is added.

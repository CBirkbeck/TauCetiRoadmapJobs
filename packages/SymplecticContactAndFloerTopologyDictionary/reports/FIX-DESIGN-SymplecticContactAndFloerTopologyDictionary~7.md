# FIX-DESIGN-SymplecticContactAndFloerTopologyDictionary~7

This round repairs the design against review REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~6
(at 3c21810). The review has one finding, F01 (P1); its adversarial table calls it R01. It also has
two small corrections (C01, C02) and one format note (N01). F01 was checked against CG24 and PT20 and
holds, so it is applied. C01, C02 and N01 are applied, none disputed.

Files changed:
- `packages/SymplecticContactAndFloerTopologyDictionary/design/README.md`
- `packages/SymplecticContactAndFloerTopologyDictionary/design/plan.json`
- `packages/SymplecticContactAndFloerTopologyDictionary/sources.toml` (locators, `cited_for`, venue
  and DOI fields only)

No section was added, removed or renumbered. The plan still has 39 targets and gains four tests. No
supplier addition was made, and nothing was fetched: every locator was checked against the cached
extractions. The design stage has no `Suggested.lean`, so no Lean was elaborated and no `#check`
comparison of binders was possible.

## F01 (P1) — applied

§6.2 old: "a family of pairwise disjoint `L`-compressing disks whose boundary curves form a basis".
New: for oriented `L`, finitely many compressing disks with oriented boundary curves meeting
pairwise transversely, `D_i ∩ D_j = γ_i ∩ γ_j` for `i ≠ j` (disjoint interiors), classes forming a
basis. Added: a Check in §6.2 (positive genus forces crossings), and the `A₂` matrix Check in §6.3.

Verification.
- The defect is real. In §6.2, `D ∩ L = ∂D`, so the boundary curve of a compressing disk lies on `L`.
  Disjoint disks therefore have disjoint boundary curves, and all their algebraic intersections are
  `0`. On a compact oriented surface of genus `g` with boundary, the intersection form on `H₁(L; ℤ)`
  has rank `2g`. A bilinear form that vanishes on every pair of a basis is zero. So for `g ≥ 1` the
  old definition admitted no system, and where a system did exist the matrix of §6.3 was `0`.
- CG24 Definition 4.1 (CG24 lines 1425–1432). The disks lie in the complement of `Op(L)`, meet
  `∂Op(L)` in the Legendrian lift `Λ_γ`, and are completed by the conormal cone `ν_γ ⊂ Op(L)`. Their
  disjointness is asked outside `Op(L)` only, "for all i, j" (the review's source note: read
  `i ≠ j`).
  - The completed disks meet only in `γ_i ∩ γ_j`. At a transverse crossing `q`, the conormal lines
    `N*_qγ_i` and `N*_qγ_j` are distinct lines in `T*_qL`, so they meet only in `0`. Away from
    `γ_i ∩ γ_j` the cones lie over different base points.
  - The README now says this in one sentence, and says that CG24's disks are disjoint outside the
    neighbourhood.
- PT20 Definition 4.7 (PT20 lines 1007–1039) asks that the interiors of the disks be disjoint from
  `L` and from each other for `i ≠ j`, and that the boundary curves meet minimally (flat geodesics on
  `T²`). It does not ask for a basis. The README now cites it only for the disjointness of
  interiors, "on the disks of a Lagrangian seed in a torus".
- The two forms of the condition agree. `int D_i` misses `L`, so `D_i ∩ D_j` is the union of
  `int D_i ∩ int D_j` and `γ_i ∩ γ_j`. Hence `D_i ∩ D_j = γ_i ∩ γ_j` holds exactly when the interiors
  are disjoint.
- The orientation of `L` and of the `γ_i` is now in the definition, as the review asks. The sign of
  `γ_i · γ_j` needs it.
- The surgery along one disk (the rest of §6.2) is unchanged. The filed disk-surgery entry speaks of
  one disk only.

Pattern search. "Compressing system" occurs in three places: the definition in §6.2, the new Check
in §6.2, and the last Check of §6.3. The §6.3 Check now cites §6.2 and has the `A₂` example. No other
passage requires disjoint compressing disks: the remaining "disjoint" hits are §3.2's union of balls,
§4.2's weighted links and §10.1's disjoint base point, which are unrelated. In plan.json, 6.2's
statement, its locator (PT20 Definition 4.7), its `IsCompressingDisk` API line and a new test
`compressing_system_crossing` were updated, and 6.3 gains the test `exchange_matrix_A2`. §6.2's
Needs line gains AlgebraicTopology §§2.1 and 6.4, for `H₁(L; ℤ)` and its intersection form. The
AlgebraicTopology contract's "Used in" now includes §6.2. Both sections were already in the Layer 6
Dependencies.

## C01 — applied

- §6.3 Needs: `§6.1` → `§§6.1–6.2` (plan.json: `target:6.2`). This brings it closer to the filed
  merodromy entry, which needs disk surgery.
- §8.4 Needs: `§§8.1–8.3` → `§§8.1–8.3, 8.5` (plan.json: `target:8.5`). §8.5 needs §8.3 and
  SeibergWittenTheory §10.1 only, so this makes no cycle.
- §2.2 / §2.5: I took the review's first option and moved the clause.
  - §2.2 now states `c_EHZ(K) = c_HZ(int K) = c_SH(int K)`, with the same sandwich over two
    capacities. A prose sentence says that the agreement with `c₁` is stated in §2.5.
  - A new paragraph in §2.5 states `c₁(K) = c_EHZ(K)` for every convex body: cited for smooth
    boundary (AAO08 Theorem 1.3; AAO08 lines 160–162, where `c_EH` is the first Ekeland–Hofer
    capacity), and derived in general by §2.2's sandwich. That paragraph also carries the
    Gutt–Hutchings sentence (GR24 Theorem 1.2).
  - The `c₁` part of §2.2's polydisc Check moved into a new §2.5 Check.
  - plan.json 2.2 and 2.5 statements, locators and tests follow. In the manifest, the GR24 and AAO08
    `cited_for` entries now name §2.5.

## C02 — applied

SmoothBundlesConnections §B6.6 is about integral rank-`n` lattice local systems and affine torus
bundles (SmoothBundlesConnections README, heading "B6.6 Lattice local systems and affine torus
bundles", on main). §6.3 uses rank-one local systems of `k`-vector spaces, which AlgebraicTopology
§2.6 and SmoothBundlesConnections §B5.2 supply. I dropped §B6.6 from five places:
- the §6.3 Needs line;
- the Layer 6 Dependencies;
- Scope and ownership;
- the SmoothBundlesConnections contract;
- plan.json, both the 6.3 prerequisites and the supplier record.

No other passage cites §B6.6.

## N01 — applied

- [HKO26] gains "Ann. of Math. 203 (2026), no. 2; doi:10.4007/annals.2026.203.2.5".
- [KPT26] gains "(2026), no. 1".

Both come from the filed reference list (`filed.md`, the HKO26 and KPT26 lines). In the manifest,
HKO26 gains `venue` and `doi`, and its `version_note` now says that the locators are those of
arXiv v3. KPT26's `venue` gains the year and issue.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.2 compressing system (new) | disc; annulus; once-punctured torus; closed genus `g`; non-orientable `L` | disc: `H₁ = 0`, `b = 0`, empty system; annulus: one core curve, no pair; punctured torus: `γ₁ · γ₂ = ±1`, `[γ₁ γ₂] ∈ GL₂(ℤ)` since the form is unimodular; genus `g`: form of rank `2g` must be nonzero on some pair; non-orientable: excluded by "for `L` oriented" | holds; the old variant is empty for `g ≥ 1` | definition and Check |
| §6.2 `D_i ∩ D_j = γ_i ∩ γ_j` ⇔ disjoint interiors | `int D_i ∩ γ_j ⊂ int D_i ∩ L = ∅` | `D_i ∩ D_j = (int D_i ∩ int D_j) ∪ (γ_i ∩ γ_j)` | equivalence holds both ways | stated in the text |
| §6.2 CG24 completion | transverse crossing `q`; tangency | transverse: `N*_qγ_i ∩ N*_qγ_j = {0}`, so the cones meet only at `q`; tangency: common conormal line, so the cones meet along a segment (excluded by transversality) | transversality is needed | "transversely" kept |
| §6.2 `i = j` | CG24 "for all i, j" | `D_i ∩ D_i = D_i ≠ ∅` | the condition only for `i ≠ j` | as stated |
| §6.3 exchange matrix | the punctured-torus pair; disjoint curves; symmetrizer | `B = ±[[0, 1], [−1, 0]]`, `s = (1, 1)`: `1·1 = −1·(−1)`; quiver `1 → 2`, type `A₂`; disjoint: `B = 0` | holds | Check |
| §2.2 agreement (two capacities) | `B̄(r)`; `P̄(π, π)`; `K_s ⊂ K′ ⊂ int K`, `K ⊂ int K″ ⊂ K_t` | `c_EHZ(B̄(r)) = πr² = c_HZ(B(r))`; polydisc `π = π`; `s² c_EHZ(K) ≤ c(int K) ≤ t² c_EHZ(K)`, then `s, t → 1` | holds for `c_HZ`, `c_SH` | `c₁` clause moved |
| §2.5 `c₁(K) = c_EHZ(K)` | `Ē(a)`; `P̄(π, π)`; `K` and `int K` | `c₁(Ē(a)) = N₁(a) = min a_j = c_EHZ`; `c₁(P̄(π, π)) = 1 · π = π = c_EHZ`; `int K` has closure `K`, so the same Hamiltonians are admissible and `c₁(K) = c₁(int K)` | holds | paragraph and Check |
| §2.5 sandwich for `c₁` | `K′ ⊂ int K`, `int K ⊂ int K″` | `c₁(K′) ≤ c₁(int K) ≤ c₁(int K″) = c₁(K″)`, with `c₁ = c_EHZ` on smooth `K′`, `K″` | holds | none |
| §8.4 Needs | the §8.5 lift `(B, r, ψ) ↦ L(B, rψ)` | uses `C^σ` of §8.5; §8.5 needs §8.3 only | no cycle (the section check is clean) | Needs line |
| §6.3 Needs | the last Check uses §6.2 systems; §6.2 needs §6.1 | edge 6.3 → 6.2 → 6.1 | no cycle | Needs line |

## Checks

Dependency check:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 71 roadmaps, 264 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 0f09b917cdf7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
`plan.json` parses as JSON and `sources.toml` as TOML.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | AlgebraicTopology §2.1 | main | yes | relative chain quotients, homology of `L` |
| 6.2 | AlgebraicTopology §6.4 | main | yes | Poincaré–Lefschetz duality by cap product, which gives the intersection form on `H₁` of a surface |
| 6.2 | CotangentLagrangian §§2.2, 4.7; HamiltonianReduction §§R1a.1, R1a.4 | main | yes | unchanged |
| 6.3 | SmoothBundlesConnections §B5.2 | main | yes | holonomy of flat connections |
| 6.3 | AlgebraicTopology §§2.1, 2.6, 6.4 | main | yes | unchanged |
| 6.3 | ClusterAlgebras §§1.1–1.2 | main | yes | §1.1 exchange matrices with symmetrizer `s_i b_ij = −s_j b_ji`; §1.2 seeds |
| 8.4 | SpinGeometry §6.1; SeibergWittenTheory §1.4 | main | yes | unchanged |

## For the maintainer

- No name that other roadmaps cite changed, and no section id changed.
- The plan's SmoothBundlesConnections supplier record no longer lists §B6.6.
- The review's question about an end goal is addressed to the author. Neither the filed text nor the
  plan names a roadmap that this dictionary serves (`consumers` is empty), so the Summary names none.

## Beyond the filed text

- The definition of an `L`-compressing system, with orientation, transverse crossings and disjoint
  interiors (the filed merodromy entry speaks of "a basis of compressing curves" without defining
  the system).
- The Checks on positive genus and on the `A₂` exchange matrix.

## Filed text

| filed section | README | status |
|---|---|---|
| Ekeland–Hofer–Zehnder capacity (agreement with the Hofer–Zehnder, first Ekeland–Hofer and symplectic homology capacities on convex domains) | §2.2 and §2.5 | moved. The agreement with `c_HZ` and `c_SH` stays in §2.2. The agreement with the first Ekeland–Hofer capacity is stated in §2.5, where `c₁` is defined, and §2.2 points to it (C01) |
| Ekeland–Hofer capacity | §2.5 | same. Filed Check 3 (`c₁(E(a)) = min a_j = c_EHZ(E(a))`) is unchanged; §2.5 now also carries the agreement on convex bodies |
| Microlocal merodromy ("a basis of compressing curves") | §6.3 with §6.2 | same. The compressing systems it refers to are now defined so that boundary curves may cross (F01). The filed Needs "Lagrangian disk surgery" is now on the §6.3 Needs line as §6.2 (C01); SmoothBundlesConnections is cited for holonomy (§B5.2) only (C02) |
| Lagrangian disk surgery | §6.2 | same. The single-disk surgery is unchanged; only the added definition of a system changed (F01) |
| Chern–Simons–Dirac functional | §8.4 | same, apart from the earlier `corrected: C01` row of FIX-DESIGN~6 (flat `B₀` → `F_{B₀^t} = 0`), which stands. The Needs line gains §8.5 (C01) |

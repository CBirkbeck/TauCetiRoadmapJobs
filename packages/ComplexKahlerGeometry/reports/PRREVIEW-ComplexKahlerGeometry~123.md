# Review of ComplexKahlerGeometry (pull request #9035 at b358030)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `2115292`. The added §1.5, its two Checks, all three list additions, the affected §1.2 interface and the previous remarks were checked; no finding remains in this folder. The folder is ready for human final approval, with no small corrections or format notes; the separately reviewed consumer still contains the attribution noted below. No additional scope or licence question is raised for human decision.

## Previous findings

- R01: repaired in this folder. The new conclusion is “deformation equivalent manifolds have the same complex dimension” (README, lines 321–324), derived from the regular-fibre dimension in §1.2. The second statement invoking Ehresmann and its dependency on SmoothBundlesConnections B1.5 are absent. ComplexComparisonPartII §C5.2 remains the owner of the holomorphic Ehresmann application.
- R01's consumer follow-through: not repaired in the separately reviewed folder. `TauCetiRoadmap/RicciFlatManifoldsAndSpecialHolonomyDictionary/README.md`, lines 1236–1238 and 1590–1594, still attributes “deformation equivalent manifolds are diffeomorphic” to ComplexKahlerGeometry §1.5. This folder supplies the equivalence relation and dimension invariance; the additional diffeomorphism conclusion comes from applying ComplexComparisonPartII §C5.2 to each chain link. This observation concerns that consumer's own review, not a request to restore the duplicated theorem here.
- C01: repaired. “1.5 needs 1.2 and Mathlib `IsProperMap`” is present in the Layer 1 Dependencies (line 354); the downstream entry names RicciFlatManifoldsAndSpecialHolonomyDictionary and §1.5 (lines 3558–3559); the Mathlib contract names `IsProperMap` for families (line 3684). No Ehresmann input remains to add to this folder's supplier contract.
- N01: addressed. The new Check begins “Properness asks more than compact fibres” (line 333) and uses `(E × ℂ) ⊔ (E × ℂ*) → ℂ`. Its compact fibres and noncompact inverse image are computed below.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.5 family definition | `E×ℂ→ℂ`; `ℂ→{*}` | First: inverse image `E×K` compact, derivative onto; second: inverse image of `{*}` is noncompact ℂ. | Proper family accepted; noncompact fibre excluded. | none |
| Compact regular fibres | Local projection `ℂ²→ℂ`; `z↦z²` at zero | Projection: derivative rank 1, kernel dimension 1, fibre ℂ; square: derivative rank 0, so fails submersion hypothesis. | §1.2 gives the required local complex submanifold; properness gives compactness. | none |
| Fibre dimension | `Xⁿ×{*}→{*}`; identity of B | Dimensions `n−0=n`; `dim B−dim B=0`, with singleton fibre. | Rank-nullity has no negative-dimension case at a nonempty fibre. | none |
| Finite-chain definition | Zero links; one link between two fibres | `k=0`: endpoints both X; `k=1`: endpoints biholomorphic to `X_b`, `X_c`. | Reflexivity includes the empty manifold without requiring an empty-to-point surjection. | none |
| Symmetry and transitivity | Chain lengths 2 and 3 | Reversal: 2 links, endpoints exchanged; concatenation: `2+3=5` links, middle endpoint identified. | Equivalence relation. | none |
| Biholomorphic manifolds | Nonempty `X≃X′`; product over a point | Projection derivative has rank 0 onto a zero-dimensional space; fibre is X; chain length 1 joins X to X′. | Compactness and nonemptiness give properness and surjectivity. | none |
| Dimension invariance | Elliptic fibres; point against elliptic curve | Each elliptic link: `2−1=1`; point and elliptic dimensions: `0≠1`, so no such chain. | Equal dimensions propagate through every link. | none |
| No Kähler or projectivity restriction | Constant family of a primary Hopf surface | Fibre dimension `2−0=2`; `b₁=1`, whereas compact Kähler odd Betti numbers are even. | Non-Kähler families are admitted. | none |
| Elliptic Check: free action | `m+nτ=0`, `Im τ>0` | Imaginary part: `n Im τ=0`, hence `n=0`, then `m=0`. | Stabilizer is trivial. | none |
| Elliptic Check: proper action | Compact coordinate bounds `Im τ≥ε>0`, `abs(z)≤R`, `abs(Re τ)≤M` | Intersecting translates require `abs(n)≤2R/ε`, `abs(m)≤2R+2RM/ε`: finitely many integer pairs. | Properly discontinuous action. | none |
| Elliptic Check: family and fibres | Compact `K⊂ℍ`; τ=i | Inverse image is the image of compact `[0,1]²×K`; local derivative onto base is 1; fibre is `ℂ/(ℤ+iℤ)`. | Proper surjective holomorphic submersion. | none |
| Elliptic Check: connected deformation class | Lattice basis `ω₁,ω₂` with positive orientation | Scaling gives `τ=ω₂/ω₁`, `Im τ>0`; ℍ is convex, hence connected. | Every one-dimensional complex torus occurs in the family. | none |
| Elliptic Check: not biholomorphic | Gaussian and Eisenstein lattices | Gaussian units: `a²+b²=1`, four solutions; Eisenstein units: `a²−ab+b²=1`, six solutions. | Origin-fixing automorphism orders 4 and 6 differ; translation removes any choice of origin. | none |
| Properness Check: hypotheses and fibres | Base values 0 and 1 | Derivative onto ℂ on both pieces; fibre at 0 is E, at 1 is `E⊔E`; both compact. | Compact fibres alone accept the wrong object. | none |
| Properness Check: failure of properness | Fixed `e∈E`, sequence `(e,1/n)` in second component | Base converges to 0; sequence has no limit in `E×ℂ*`; this component is closed in the disc preimage. | Compact disc has noncompact inverse image. | none |
| §1.2 implicit-map interface used by §1.5 | `G(z,v)=z+v`, level w | Partial derivative in v is 1; `F(z,w)=w−z`; `G(z,F)=w`; `G(z,v)=w` iff `v=w−z`. | Both identities and uniqueness match the pinned theorem. | none |

The changed section has no cross-roadmap prerequisite: its needs are its own §1.2 and Mathlib. The relevant interfaces were resolved as follows.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | §1.2 | yes, README lines 194–217 | yes | Regular holomorphic zero sets and arbitrary-codimension submanifolds. |
| 1.5 | Mathlib `IsProperMap` | yes, `Mathlib/Topology/Maps/Proper/Basic.lean`, line 77 | yes | `isCompact_preimage`, line 210; `isProperMap_snd_of_compactSpace`, line 327. |

- Sources: 2 texts opened, Huy99 §1.12, printed p. 10, and its introduction/§2; Demailly VI, Example (4.5), printed p. 297. §1.5's consequences derive from §1.2 and properness; it adds no external locator. Of the seeded sample, §1.2 is the interface the change uses; the other sampled sections are unchanged and unaffected.
- Pinned declarations: `IsProperMap`, `IsProperMap.isCompact_preimage`, `isProperMap_const_iff`, `isProperMap_snd_of_compactSpace` in `Mathlib/Topology/Maps/Proper/Basic.lean`, lines 77, 210, 306, 327; `TauCeti.exists_jointImplicitFunction_of_eventually_differentiableAt` in `TauCeti/Analysis/Complex/ImplicitFunction.lean`, line 59; its manifold form in `TauCeti/Geometry/Manifold/Complex/ImplicitFunction.lean`, line 52.
- Record and lists: all 3,914 base README lines remain unchanged and in order; 35 lines added, 8 layer ids preserved, 0 Lean changes. All 8 sections in the added consumer entry occur in that consumer's contract. All 5 editorial fingerprint entries concern the scoped Dependencies addition only; no old obligation changes. `core = true` is present. No unauthorized outside-folder change.
- Automatic checks: every supplied check passed, including the targeted build, dependency, section and supplier-gap checks. Independent output: `depcheck: 159 roadmaps, 835 edges, 0 problem(s)`; `sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD block)`. Independent Lean elaboration passed with 27 `sorry` warnings and no other diagnostics.
- Signatures: the unchanged file has 34 actual declarations, 27 theorems and 7 definitions/abbreviations. The broader types of the three Dolbeault definitions and `lefschetzMap` need none of the flagged omitted geometric assumptions; their theorem users retain the needed hypotheses. No declaration or headline was added, removed or weakened, and no new padding probe is called for by this change.
- Overlaps: #3027's ComplexKahlerGeometry Layer 1 still ends at §1.4; the description explicitly requires the second shared-folder revision to rebase. #6810 merges cleanly. The competing §C-1.6 additions in #8696 and #9035 concern ComplexComparisonPartII's separate review, not this folder's §1.5.
- Pull-request prose: its supplier-additions paragraph explicitly identifies this folder's new §1.5 and its three list additions; these are exactly the diff. No prior section, headline, supplier or Lean declaration was removed.
- Filed text: none found.

Downstream use: the deformation relation used in RicciFlatManifoldsAndSpecialHolonomyDictionary §9.3, 4 clauses: proper surjective holomorphic family → §1.5 definition; compact complex fibres → §1.2 and `IsProperMap.isCompact_preimage`; finite-chain equivalence → §1.5; constant complex dimension → §1.5. The additional diffeomorphism clause belongs to ComplexComparisonPartII §C5.2, as recorded under Previous findings.

Headline audit: the existing Newlander–Nirenberg, Dolbeault–Grothendieck, Weierstrass/local-ring, Hodge/Serre, Kähler/Lefschetz and Frölicher targets are unchanged; §1.5 supplies definitions and their elementary consequences, without introducing a new deep headline requiring a Lean signature.

Overlap check: read ComplexComparisonPartII on main and at #8696, #3027 and #6810; SmoothBundlesConnections on main and at #6771 and #6810; RealAnalyticGeometry on main. ComplexKahlerGeometry owns the added compact-complex deformation relation; ComplexComparisonPartII §C5.2 owns its holomorphic Ehresmann application; SmoothBundlesConnections B1.5 owns smooth Ehresmann. RealAnalyticGeometry shares no added object. Searches of main, open roadmaps, packages and the pinned libraries found no other owner of the added relation.

Source independence: changed passages only; 4 prose passages compared with 2 sources (Huy99 §1.12 and Demailly VI (4.5)) and SmoothBundlesConnections B1.5, with no borrowed expression found. Largest share in changed passages: none, 0 external locators. No layer was added, removed or reordered, so the arrangement comparison is outside this change.

Research link: the README develops compact complex and Kähler geometry; the added deformation relation supplies the K3^[n] type in RicciFlatManifoldsAndSpecialHolonomyDictionary §9.3. Huybrechts (1999), introduction and §§1.12–2, uses deformations and Hilbert schemes of K3 surfaces to organize irreducible symplectic manifolds; its arXiv v1 text was read.

Scope: mainstream mathematics — families of compact complex manifolds and deformation equivalence: Kodaira–Spencer, Ann. of Math. 67 (1958); Huybrechts, Invent. Math. 135 (1999), §1.12 (arXiv text read); venues from the zbMATH/MaRDI records; no cited author matches the pull request's author.

## Not verifiable

- The published Huybrechts 1999 text and Kodaira–Spencer 1958 were not opened; the former's arXiv v1 was read. The Scope line is retained from the preceding review under the re-review rule.

## Source issues

- none

## For the human reviewers

- none

# FIX-RT-TwistedBundlesAndHermitianPencilsPartII~2

This round repairs red-team round 2. Both reviews accept the roadmap and raise no finding:

- `RT-TwistedBundlesAndHermitianPencilsPartII~2a`: four small corrections (C01–C04) and four format
  notes (N01–N04);
- `RT-TwistedBundlesAndHermitianPencilsPartII~2b`: one small correction (C01) and four format
  notes (N01–N04).

2a/C03 and 2b/N01 are the same remark and share one section. Each item was checked against the
README, the suppliers on main, the pins or the source before it was applied. Ten are applied, one
of them differently. Two are not actionable in this package, because they concern ids that exist
only after the port.

## RT-TwistedBundlesAndHermitianPencilsPartII~2a/C01 (small correction) — applied

Verified: `IsOfFinAddOrder` occurred once, in the Algebra bullet under "From Mathlib". Neither
4.3(a) (which says "has finite order") nor `Suggested.lean` uses it.

Old: "… `iterateFrobenius` (…), `IsOfFinAddOrder`." New: the bullet ends after `iterateFrobenius`.

## RT-TwistedBundlesAndHermitianPencilsPartII~2a/C02 (small correction) — applied

4.1(c) uses spectral sheets and corner values (1.2). 1.2 needs only §1.1 and suppliers: no cycle.

- 4.1 *Needs:* "§1.1; …" → "§§1.1 and 1.2; …".
- Dependencies: "4.1 needs 1.1 and …" → "4.1 needs 1.1, 1.2 and …".

Pattern: 4.2(b) and (d) also use spectral sheets, so its Needs line and Dependencies sentence gain
§1.2.

## RT-TwistedBundlesAndHermitianPencilsPartII~2a/C03, RT-TwistedBundlesAndHermitianPencilsPartII~2b/N01 (small correction) — not actionable in this package: the ids are those the suppliers on main assign, which the worker's addition check requires; the second roadmap to merge renumbers at its port

Re-verified on main: SchemeAndStackFoundations Layer 4 ends at `### 4.25`, and
AlgebraicModuliForArithmeticGeometry Layer 1 ends at `### 1.7a`. `scratch/overlaps.md` lists the
two shared ids.

Neither review asks for an edit. Any other id would be refused; `additions.package_problems`
reports 0 problems with these.

## RT-TwistedBundlesAndHermitianPencilsPartII~2a/C04 (small correction) — applied

Verified: DivisorClassesOnSurfacesOverFiniteFields has no README on main or at an open head. The
filed text cites its §7.

Old: "on which DivisorClassesOnSurfacesOverFiniteFields is planned to rest (its §7)". New: "on
which the planned §7 of DivisorClassesOnSurfacesOverFiniteFields is to rest".

## RT-TwistedBundlesAndHermitianPencilsPartII~2a/N01 (format note) — applied

Verified at the pin: `totalSpace`, `totalSpaceHomIso` and `FiniteLocallyFreeSheaf` lie in
`TauCeti.AlgebraicGeometry`, and `zeroIdealSheaf` in `TauCeti.AlgebraicGeometry.InvertibleSheaf`.

`additions/avb-spectral-covers.md`: the opening paragraph and the Needs line now write the four
names fully qualified. The other units already did.

## RT-TwistedBundlesAndHermitianPencilsPartII~2a/N02 (format note) — applied

Verified in `TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/AffineLine.lean`, root namespace
`Polynomial`: `zeroSchemeIsoAdjoinRoot` (line 93), `Monic.isFinite_zeroIdealSheaf` (138) and
`Monic.finrank_zeroIdealSheaf` (152, which needs `[Nontrivial R]`).

Unit clause (a) gains one sentence: for L = 𝒪_S on Spec R, the local model is these, of rank d
"for nontrivial R". The Needs line lists them.

## RT-TwistedBundlesAndHermitianPencilsPartII~2a/N03 (format note) — applied

Verified: the proof of Lemma 10.3 ends on printed p. 50 (OAI26TCD lines 2489–2495; the page
marker and running head are at lines 2492–2493).

Item (v) of the relation to the manuscript: "(p. 49)" → "(pp. 49–50)". The References keep
"Lemma 10.3 (p. 49)", the page where the lemma is stated.

## RT-TwistedBundlesAndHermitianPencilsPartII~2a/N04 (format note) — applied

Verified: EllipticSurfacesAndUniruledness, on main, asks for geometric integrality and
`Scheme.IsProjectiveOver k`. Its Conventions say that geometric integrality is integrality over
algebraically closed k.

2.1 gains one sentence: over the algebraically closed k, a surface here is that roadmap's smooth
projective surface, and both projectivity notions mean a closed subscheme of projective space.

## RT-TwistedBundlesAndHermitianPencilsPartII~2b/C01 (small correction) — applied

Verified: SchemeAndStackFoundations §0.9a, on main, writes its hypersurface instance as
"N · X_i^m = a_i F + Σ_j b_{ij} ∂F/∂X_j".

- Contract: "N·X_i^m = Σ_j b_ij·∂F/∂X_j for complete intersections" → the hypersurface form,
  "the case c = 1" of the general one.
- 4.1(b) route: "… holds with a_i = 0, N = d and m = d − 1".

## RT-TwistedBundlesAndHermitianPencilsPartII~2b/N02 (format note) — not actionable in this package: the three supplier ids exist only after the port applies the units; the section check reads Needs lines against main and refuses them now

The note itself says that nothing can change here. A round-1 probe with `AlgebraicVectorBundles
§§4.1, 4.2 and 4.3` on the 1.1 Needs line gave `UNRESOLVED: … §4.3: not in the README`.

The ids stay in the routes, Dependencies, Scope and contracts. After the port, the Needs lines of
1.1, 2.1 and 2.2 can cite them.

## RT-TwistedBundlesAndHermitianPencilsPartII~2b/N03 (format note) — applied

Layer 2 Dependencies:

- "adds to its Layer 1" → "adds to AlgebraicModuliForArithmeticGeometry Layer 1";
- "adds to its Layer 4" → "adds to SchemeAndStackFoundations Layer 4".

No other Needs line or Dependencies paragraph writes "its Layer".

## RT-TwistedBundlesAndHermitianPencilsPartII~2b/N04 (format note) — applied differently

Scope: "to suppliers on the content repository's main branch" → "to three of its supplier
roadmaps". The note proposed "four supplier roadmaps", but the four sections go to three
roadmaps.

References: "at the same commit" → "at commit 25d68c0", named in both OpenAI entries, as in the
manifest.

## The adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1(b) route: certificate with a_i = 0, N = d, m = d − 1 | F_d = T^d − x^d + y^d − (−w)^d; d = 2; d = 3 | ∂F/∂T = d·T^(d−1); ∂F/∂x = −d·x^(d−1); ∂F/∂y = d·y^(d−1); ∂F/∂w = d·(−1)^(d−1)·w^(d−1). d = 2: 2w = −∂F/∂w. d = 3: 3w² = ∂F/∂w. b_ij = ±δ_ij, with F's coefficient 0 | holds; N = d is a unit exactly when d ≠ 0 in k, the hypothesis of (b) | wording only |
| §0.9a contract (hypersurface case) | c = 1 against the supplier's formula Σ_a a_ia F_a + Σ_e b_ie Δ_e(F) | with c = 1, Δ_e(F) = ∂F/∂X_(e 0) and Σ_a has one term a_i F | agrees with the supplier text | none |
| AVB unit (a), trivial-bundle sentence | R = 0; d = 0, P = 1; d = 2, P = T² over k | R = 0: Spec R = ∅, and the rank clause is stated only for nontrivial R (the pinned `[Nontrivial R]`). P = 1: `zeroIdealSheaf_one` = ⊤, empty, rank 0 = d. T²: k[T]/(T²), rank 2 = natDegree | holds | none |
| 2.1 comparison clause | k algebraically closed: S = ℙ²_k; S = Spec k[x]/(x²) | ℙ²_k is integral and geometrically integral. The non-reduced S is neither, so the two notions agree on both. Over a field, a finite-type module on Spec k is a finite-dimensional V, and ℙ(V) ≅ ℙ^(n)_k, as is Proj Sym_k M with M finite | holds | none |
| 4.1, 4.2 Needs gain §1.2 | cycle search | 1.2 needs §1.1 and suppliers only. 4.1 → 1.2 → 1.1 and 4.2 → 1.2 are acyclic. The section check reports 0 findings | holds | none |
| Item (v) pages | OAI26TCD page markers | the statement starts on p. 49 (line 2452). Page 50 starts at line 2492, and the proof ends at line 2495 | holds | none |

The changes touch no Check and no worked example. The 4.1 Checks use F_p = (T − x + y + w)^p and
F_0 = 0. They were recomputed against the new certificate wording and are unaffected: for d = p,
N = p = 0 in k, so no certificate applies, which matches the Check.

## Checks

**Elaboration.** `lake env lean` on `packages/TwistedBundlesAndHermitianPencilsPartII/Suggested.lean`,
run from the content checkout:

- exit 0 in 12.5 s;
- four warnings, each "declaration uses `sorry`", at lines 196, 208, 247 and 267.

`Suggested.lean` is unchanged in this round.

**Signatures.** A scratch copy with `#check @name` for all 19 declarations elaborates with no
error. The types are the ones recorded for this head. For example, the last theorem keeps
`[IsAlgClosed k]`, `[Fact (Nat.Prime p)]`, `[CharP k p]`, `0 < e` and `↑n ≠ 0`. Nothing changed.

**Dependency check** (`gate --depcheck`, final README):

```
depcheck: 78 roadmaps, 285 edges, 0 problem(s)
```

There is no UPWARD line and no CYCLE line.

**Section check** (`gate --sections`, final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882)
sections: 0 finding(s) against 1fa9a990374e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Supplier additions.** I ran `additions.package_problems` with the package's plan and the content
main: 0 problems. The edited unit keeps its id §4.3 and its title.

## For the maintainer

- No Lean name changed, and no section id of this roadmap changed. Other roadmaps cite nothing
  that moved.
- After the port, the Needs lines of 1.1, 2.1 and 2.2 can cite the added sections by number
  (2b/N02).
- If RankGapsOnThickCrosses (AlgebraicModuliForArithmeticGeometry §1.10) or
  ResolutionInPositiveCharacteristic (SchemeAndStackFoundations §4.26) merges first, this package's
  units and their citations take the next free ids. The unit §4.27 moves together with §4.26.
- Ownership against open pull requests: the only new statement is the trivial-bundle sentence in the
  AlgebraicVectorBundles unit. It names pinned Tau Ceti declarations and adds no carrier.

## Beyond the filed text

- 2.1: a comparison sentence with EllipticSurfacesAndUniruledness, Conventions.
- The AlgebraicVectorBundles unit: the trivial-bundle pointer to three pinned Tau Ceti declarations.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §9 The degree adjusted by point blow-ups | 2.1 | same; a comparison sentence was added after the definition of a surface |
| §14 The endpoint surface | 4.1 | corrected: RT-TwistedBundlesAndHermitianPencilsPartII~2b/C01. In the route of (b), the filed "certificate N·X_i^m = Σ_j b_ij ∂F/∂X_j holds with N = d, m = d − 1" becomes the hypersurface certificate "N·X_i^m = a_i·F + Σ_j b_ij·∂F/∂X_j" with a_i = 0, the form of SchemeAndStackFoundations §0.9a. The filed Needs "§7; SSF §0.9a" is now "§§1.1 and 1.2; …" (2a/C02); filed §8 is 1.2 |
| §15 Chern classes of the endpoint surface | 4.2 | same statements. The Needs line adds §1.2 (2a/C02 pattern) |
| The manuscript | Scope and ownership, relation to the manuscript, item (v) | same; the page of the end of the proof of Lemma 10.3 is corrected to pp. 49–50, a plain slip |
| Relation to Part III and to DivisorClassesOnSurfacesOverFiniteFields | Downstream consumers | reworded: the filed citation DCS §7 is kept as "the planned §7 of DivisorClassesOnSurfacesOverFiniteFields" |
| Known sources | References | same; commit 25d68c0 is named for both OpenAI entries |

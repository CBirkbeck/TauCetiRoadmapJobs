# Review of GroupSchemesOverABase (pull request #7673 at 825b153)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 89 changed lines since `784cd2c`. The review checked the new §4.10, on multiplication by an invertible integer on a commutative group scheme over a field, and its two `Suggested.lean` declarations: the three statements, the route and the five Checks are correct, the declarations elaborate and match the README, and nothing in Mathlib, Tau Ceti or another roadmap already states them. Accepted, with three small corrections and one format note, none blocking: the route's local step leaves library inputs uncited, the divisibility clause that the consumer uses has no declaration, and two old overview passages no longer describe Layer 4; nothing is left for a human to decide.

## C01 — The route's step from the unit to a neighbourhood uses library facts that neither the route nor the *Needs:* line names

An implementer who follows the route of 4.10 (lines 869–876) is told to apply `AlgebraicGeometry.Etale.iff_flat_and_formallyUnramified` "on a neighbourhood of the unit where `[n]` is flat and unramified". The route itself shows only that the local map `φ` of `O_(H,e)` is flat and unramified. Getting to an open neighbourhood needs the openness of the flat locus and of the unramified locus. Separately, the route uses without a citation that `O_(H,e)` is a regular local ring. All three facts are at the pins:

- Tau Ceti `AlgebraicGeometry.Scheme.Hom.isOpen_setOf_flat_stalkMap`, in `TauCeti/AlgebraicGeometry/Morphisms/Flat/Locus.lean`: the flat locus of a locally finite-type morphism to a locally noetherian scheme is open;
- Mathlib `Algebra.isOpen_unramifiedLocus`;
- Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`.

Tau Ceti `Algebra.isEtaleAt_iff_flat_and_isUnramifiedAt` together with Mathlib `Algebra.exists_etale_of_isEtaleAt` would give the étale neighbourhood in one step instead. The smallest change is to name whichever pair or triple the author prefers in the parenthesis at line 875 and on the *Needs:* line.

## C02 — The divisibility clause of 4.10, the one TwistedBundlesAndHermitianPencils §0.1 cites, has no declaration in `Suggested.lean`, though it can be stated at the pins

`surjective_zsmul_id` and `etale_zsmul_id` cover the first two statements of 4.10. The third, that `G(k)` is `n`-divisible over an algebraically closed `k` (lines 861–863), is the one the consumer uses: TwistedBundlesAndHermitianPencils README, §0.1, "The group G⁰(k) is n-divisible by GroupSchemesOverABase §4.10". The following declaration elaborates when appended to a copy of this file at the pins, with `sorry` as the only warning. It uses full names, as the two added declarations do.

```lean
theorem TauCetiRoadmap.GroupSchemesOverABase.exists_comp_zsmul_id_eq (k : Type u) [Field k]
    [IsAlgClosed k] (G : CategoryTheory.CommGrp
      (CategoryTheory.Over (AlgebraicGeometry.Spec (CommRingCat.of k))))
    [AlgebraicGeometry.LocallyOfFiniteType G.X.hom] [ConnectedSpace G.X.left]
    (n : ℤ) (hn : (n : k) ≠ 0)
    (x : CategoryTheory.MonoidalCategoryStruct.tensorUnit
      (CategoryTheory.Over (AlgebraicGeometry.Spec (CommRingCat.of k))) ⟶ G.X) :
    ∃ y, CategoryTheory.CategoryStruct.comp y
      (n • CategoryTheory.CategoryStruct.id G).hom.hom.hom = x := by
  sorry
```

The author could add it as a third declaration under a name of their choosing, and name it in the README's sentence. Alternatively, the README could say that the clause follows from `surjective_zsmul_id` by the Nullstellensatz and is not stated separately.

## C03 — Two old overview passages no longer describe Layer 4

The Summary's guide to the layers (README, line 54) says that Layer 4 "ends with Perrin's approximation". Layer 4 now ends with 4.10. The module docstring of `Suggested.lean` (lines 17–32) lists the declarations stated, and it does not list `surjective_zsmul_id` or `etale_zsmul_id`. A supplier addition leaves the old lines as they are, so the repair belongs in a separate pull request. It would add one clause to each: "…and ends with Perrin's approximation and multiplication by invertible integers (4.10)" and "4.10, `surjective_zsmul_id` and `etale_zsmul_id`".

## N01 — The lists that a supplier addition may extend were not extended

There is no entry for TwistedBundlesAndHermitianPencils in `## Downstream consumers` (line 1308), although its §0.1 uses 4.10. The `**From Tau Ceti**` contracts (line 1505) catalogue declarations section by section, but they list none of those 4.10 consumes: `TauCeti.GroupScheme.surjective_of_isOpen_range`, `CategoryTheory.CommGrp.instPreadditive`, `TauCeti.Algebra.flat_of_isCohenMacaulay` and `TauCeti.IsRegularLocalRing.isCohenMacaulay`. One line in each list would keep them complete.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.10 `surjective_zsmul_id` (README 857–860; Lean) | `n = ±1`; `𝔾_a` over `𝔽_p`, `n = p + 1`; `μ_p` over `𝔽_p`, `n = 2`; `n = p` | `[p+1] = id` on `𝔾_a` (`px = 0`); `[2]` on `μ_p` has inverse `[(p+1)/2]`; `(p : k) = 0` excludes `[p] = 0` | holds | none |
| 4.10, the same, for groups that are not connected | constant `ℤ/2`, char ≠ 2, `n = 2` | `[2] = 0`, image one point of two; hypothesis `ConnectedSpace` excludes it | holds | none |
| 4.10 `etale_zsmul_id` | constant `ℤ_k`, `n = 2`; `𝔾_m`, `n` prime to `p`; `𝔾_m`, `n = p` | each `Spec k ↦ Spec k` at `2m` is an isomorphism; `t ↦ tⁿ` has étale kernel `μ_n`; `d(t^p) = p t^{p−1} = 0`, excluded | holds | none |
| 4.10 divisibility of `G(k)` | `𝔾_m` over `ℝ`, `ℂ`; `μ_p` over `𝔽̄_p` | `ℝ^×/(ℝ^×)² = {±1}` (needs alg. closed); `ℂ^×` divisible; `μ_p(𝔽̄_p) = {1}` | holds; no Lean declaration | C02 |
| Lean `n • 𝟙 G` is `[n]` | `simp` on both goals; Tau Ceti `CommGrp.zsmul_hom_hom_hom` | goal becomes `Surjective (𝟙 G.X ^ n).left`: the `n`-th power in `Hom(G.X, G.X)`, i.e. `[n]` | correct object | none |
| Route: `d[n]_e = n` | `𝔾_m`, `𝔾_a` | `d(tⁿ)` at `1` is `n`; `d(nx) = n`; bijective iff `(n : k) ≠ 0` | holds | none |
| Route: miracle flatness at `e` | `O = O_(H,e)` regular, `φ(m)O = m` | `dim O = dim O + dim O/φ(m)O = dim O + 0`; Tau Ceti hypotheses (regular source, CM target, dimension equation) met | holds | none |
| Route: unit to neighbourhood | providers at pins | flat locus open (Tau Ceti), unramified locus open (Mathlib), stalk regular (Tau Ceti): all present, uncited | true | C01 |
| Route: descent from `k̄` | square `G_k̄ →[n] G_k̄` over `G →[n] G` | `G_k̄ ×_{G,[n]} G ≅ G_k̄`; `G_k̄ → G` surjective, flat, affine; matches `of_isPullback_of_descendsAlong` argument order | holds | none |
| Route: surjectivity via `(G_k̄)_red` | `μ_p` over `𝔽_p` | `(μ_p)_red = 1`, same single point; `[n]` there trivially onto | holds | none |
| Check 1 | `𝔾_a`, `[p]`, char `p` | `px = 0`, image `{0}` | true | none |
| Check 2 | constant `ℤ/2`, char ≠ 2 | both points to `0`; each copy of `Spec k` maps isomorphically | true | none |
| Check 3 | `𝔾_m`, `[p]` | `t ↦ t^p`, homeomorphism, differential `0`, kernel `μ_p` not étale | true | none |
| Check 4 | `𝔾_m` over `ℝ`, `[2]` | surjective on `ℂ`-points so surjective; `−1` not a square, index 2 | true | none |
| Check 5 | `μ_p` over `𝔽_p` | `t^{p+1} = t · t^p = t`; `[n]` inverse `[m]`, `nm ≡ 1 mod p`; `(μ_p)_red = Spec 𝔽_p` | true | none |
| 4.6 as 4.10 uses it (sampled) | Milne 1.34, 1.35, 1.36 (pp. 16–17) | identity component geometrically connected; connected ⇔ irreducible ⇔ geometrically connected (finite type) | supports use | none |
| 4.5 `exists_reduced_subgroup` as used | Milne 1.39 (p. 18) | `k` perfect ⇒ `G_red` a subgroup; `k̄` perfect | supports use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 | GroupSchemesOverABase §4.5 (`exists_reduced_subgroup`) | yes | yes: over perfect `k̄`, `G_red` a smooth closed subgroup with the same space, `G` locally of finite type | own section |
| 4.10 | GroupSchemesOverABase §4.6 | yes | yes: `G⁰` open, quasi-compact, geometrically irreducible for `G` locally of finite type | own section; 4.10 cites no other roadmap |
| TwistedBundlesAndHermitianPencils §0.1 | GroupSchemesOverABase §4.10 | yes | yes: `G⁰(k)` `n`-divisible, `G⁰` connected commutative of finite type, `k` algebraically closed | consumer's side reviewed with that folder |

- Locators: 4.10 cites none. For the scope check and the sections 4.10 rests on, these were read in Milne's author version (2017 numbering): 1.34, 1.35, 1.36, 1.39, the quotient map `t ↦ tⁿ` of `𝔾_m` (§5b, p. 99), 8.21 (p. 152) and Lemma 15.2 (p. 303).
- Library declarations were opened at the pins.
  - Tau Ceti: `GroupScheme.surjective_of_isOpen_range` (`Surjective/AlgClosed.lean`), `GroupScheme.surjective_of_universallyOpen`, `CommGrp.instPreadditive` and `CommGrp.zsmul_hom_hom_hom` (`Monoidal/Cartesian/CommGrp.lean`), `Algebra.flat_of_isCohenMacaulay` (`RegularLocalRing/MiracleFlatness.lean`), `IsRegularLocalRing.isCohenMacaulay`, `Scheme.Hom.isOpen_setOf_flat_stalkMap`, `Algebra.isEtaleAt_iff_flat_and_isUnramifiedAt`, `isRegularLocalRing_stalk_of_smooth`.
  - Mathlib: `Etale.iff_flat_and_formallyUnramified`, `MorphismProperty.of_isPullback_of_descendsAlong`, the `DescendsAlong @Etale` instance (`LocalFlatDescent.lean`), `LocallyOfFiniteType.jacobsonSpace`, `nonempty_inter_closedPoints`, `pointOfClosedPoint`, `Algebra.isOpen_unramifiedLocus`, `Algebra.exists_etale_of_isEtaleAt`, `UniversallyOpen.of_flat`.
- Duplication: searched Tau Ceti and Mathlib for `[n]` being surjective or étale on commutative group schemes. Only the elliptic-curve cases exist in Tau Ceti (`etale_mulBy_left_of_forall_intCast_ne_zero`, `surjective_mulBy_left`, `WeierstrassCurve.Affine.zsmul_surjective`). A search of the roadmaps on main and at the open heads finds no other owner.
- Automatic checks: the worker's run passed all of them.
  - Dependency check, run here: `depcheck: 69 roadmaps, 257 edges, 0 problem(s)`.
  - Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`.
  - A rerun of the full gate flagged only three files of TwistedBundlesAndHermitianPencils as outside the folder. That folder is the pull request's own roadmap.
- Elaboration: `lake env lean` on `Suggested.lean` gives 27 `sorry` warnings and no error. The one-tactic probe (`infer_instance`, `simp`, `rfl`) leaves both new goals open. A copy with C02's declaration appended gives 28 `sorry` warnings and no error.
- Signatures: both new declarations carry every binder in their own signature, with no section variables. Their elaborated types match README 857–861 clause by clause: commutative, locally of finite type, connected, `(n : k) ≠ 0`; smooth, `(n : k) ≠ 0`.
- Seeded sample: 4.10 was checked in full, and 4.6 where 4.10 relies on it. The other thirteen sampled targets lie in text that the change neither touches nor affects.
- Filed text: none found.

Downstream use: TwistedBundlesAndHermitianPencils §0.1's step "G⁰(k) is n-divisible". 5 clauses:
- `G⁰` a commutative group scheme over `k` → AlgebraicModuliForArithmeticGeometryPartII §2.1 with 4.6;
- connected and of finite type → 4.6;
- `k` algebraically closed and `n` invertible → hypotheses of 4.10;
- divisibility of `G⁰(k)` → 4.10, third clause;
- Lean form → no declaration (C02).

Overlap check: read ReductiveGroups (main and open heads), PurityForFlatCohomology and ReductiveGroupsPartIII; nothing shared with 4.10. No other open pull request changes this roadmap or adds a §4.10 to it.

Source independence: changed passages only. 8 passages compared (4.10's statement, its route in three parts, its Checks, and two docstrings) with Milne (8.21, §5b, 15.2, 1.34–1.39) and Tau Ceti's docstring of `surjective_of_isOpen_range`. None is shared beyond a dozen-word statement that the mathematics forces. The change adds no source locator. The arrangement was not compared, because no layer was added, removed or reordered.

Research link: the roadmap is SGA 3's relative theory of group schemes under reductive groups (Demazure–Grothendieck 1970), with SGA 3 Exp. X 8.7's specialization inequalities and the Grothendieck–Serre conjecture (Česnavičius 2022) as research context. 4.10 serves the divisibility step of TwistedBundlesAndHermitianPencils §0.1 toward the Tate conjecture for divisors over finite fields. This rests on the README (Summary, Research context) and the consumer's README.

Scope: mainstream mathematics — 4.10 is the standard divisibility of connected commutative algebraic groups by integers prime to the characteristic. Milne, *Algebraic Groups*, Cambridge Univ. Press (Cambridge Stud. Adv. Math. 170, 2017; venue read in its front matter) states the cases: `𝔾_m` (§5b, p. 99), abelian varieties (8.21), unipotent groups (Lemma 15.2).

## Not verifiable

- SGA 3, Exp. VI_A 2.3.1 and 2.4, which 4.6 cites for groups locally of finite type: Exp. VI_A is not among the cached texts. Milne's statements for finite type were read instead, and 4.10's use passes through them once `G` is of finite type.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none

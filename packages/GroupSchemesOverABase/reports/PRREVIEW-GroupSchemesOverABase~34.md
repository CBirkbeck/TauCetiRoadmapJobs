# Review of GroupSchemesOverABase (pull request #7673 at 825b153)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 89 changed lines since `784cd2c`. The change is the new §4.10 (multiplication by an invertible integer on a commutative group scheme over a field) and its two `Suggested.lean` declarations; its three statements, its route and its five Checks were recomputed and are correct, every library declaration it names was opened at the pins, the declarations elaborate and say what the README says, and no library or roadmap already states the general result. The head is the one the previous review read; that review had no finding, and its four non-blocking remarks stand unchanged. Accepted, with three small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The route passes from the local ring at the unit to a neighbourhood with library facts that it does not name

An implementer following the route of 4.10 (README, lines 869–876) has shown that the local endomorphism `φ` of `O_(H,e)` is flat and unramified, and is then told to apply `AlgebraicGeometry.Etale.iff_flat_and_formallyUnramified` "on a neighbourhood of the unit where `[n]` is flat and unramified". That step needs the flat locus and the unramified locus to be open, and the route also uses, without naming a provider, that `O_(H,e)` is regular. All three are at the pins and are absent from the route and from the *Needs:* line: Tau Ceti `AlgebraicGeometry.Scheme.Hom.isOpen_setOf_flat_stalkMap` (`TauCeti/AlgebraicGeometry/Morphisms/Flat/Locus.lean`), Mathlib `Algebra.isOpen_unramifiedLocus` (`Mathlib/RingTheory/Unramified/Locus.lean`) and Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` (`TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`).

The smallest change names them in the parenthesis at line 875 and on the *Needs:* line.

## C02 — The divisibility clause of 4.10, the one its consumer cites, has no declaration although it is statable at the pins

`surjective_zsmul_id` and `etale_zsmul_id` state the first two clauses of 4.10. The third (lines 861–863: over an algebraically closed `k`, every `k`-point is `[n]` of a `k`-point) is the one TwistedBundlesAndHermitianPencils §0.1 uses ("n-divisible by GroupSchemesOverABase §4.10"). Appended to a copy of the file, the following elaborates with `sorry` as its only warning:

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

The author could add it under a name of their choosing and name it in the README's sentence, or say in the README that the clause is a consequence of `surjective_zsmul_id` and is not stated separately.

## C03 — Untouched text: README Summary (line 54) and the module docstring of `Suggested.lean` (lines 17–32) no longer describe Layer 4

The guide to the layers says Layer 4 "ends with Perrin's approximation"; it now ends with 4.10. The docstring's list of headline theorems stated stops at 4.9 and names neither `surjective_zsmul_id` nor `etale_zsmul_id`. Both passages are old lines that this change leaves as they are, so the repair is for a separate pull request: one clause in each ("… and multiplication by invertible integers (4.10)"; "4.10, `surjective_zsmul_id` and `etale_zsmul_id`").

## N01 — The roadmap's own lists were not extended for 4.10

`## Downstream consumers` has no entry for TwistedBundlesAndHermitianPencils, whose §0.1 uses 4.10, and the Tau Ceti contracts list none of the four Tau Ceti declarations on 4.10's *Needs:* line. One line in each would keep the lists complete.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.10 surjectivity (`surjective_zsmul_id`) | `𝔾_a` char `p`, `n = p+1`, `n = p`; `μ_p`/`𝔽_p`, `n = 2`; `n = −1`; `n = 0` | `[p+1] = id`; `[p] = 0` but `(p : k) = 0` excluded; `[2]` inverse `[(p+1)/2]`; `[−1]` inversion; `(0 : k) ≠ 0` false | holds | none |
| same, without connectedness | constant `ℤ/2`, char ≠ 2, `n = 2` | image one point of two; `ConnectedSpace` excludes it | hypothesis needed, present | none |
| 4.10 étaleness (`etale_zsmul_id`) | constant `ℤ`, `n = 2`; `𝔾_m`, `n` prime to `p`; `𝔾_m`, `n = p`; non-quasi-compact `G` | component `m ↦ 2m` an isomorphism of points; `d(tⁿ) = n tⁿ⁻¹` unit; `d(t^p) = 0` excluded; argument local, Jacobson for locally finite type | holds | none |
| 4.10 divisibility of `G(k)` | `𝔾_m` over `ℝ`, `ℂ`; `μ_p` over `𝔽̄_p` | `ℝ^×/(ℝ^×)²` order 2; `ℂ^×` divisible; `μ_p(𝔽̄_p) = 1` | holds; no declaration | C02 |
| "connected ⇒ finite type, geometrically connected (4.6)" | 4.6's statement | `G = G⁰` quasi-compact, geometrically irreducible; quasi-compact + locally finite type = finite type | holds | none |
| Lean `n • 𝟙 G` is `[n]` | Tau Ceti `CommGrp.zsmul_hom_hom_hom`, `add_hom_hom_hom`, `neg_hom_hom_hom` | underlying map is `(𝟙 G.X)ⁿ` for the group law on points; sum is product, negative is inverse | intended object; zero map and identity excluded by the lemma | none |
| Route: `d[n]_e = n` | `𝔾_a`, `𝔾_m`, `n < 0` | `d(nx) = n`; `d(tⁿ)(1) = n`; inversion has differential `−1` | holds | none |
| Route: miracle flatness | `φ : O → O`, `φ(m)O = m` | `dim O = dim O + dim(O/φ(m)O) = dim O + 0`; Tau Ceti lemma wants regular source, Cohen–Macaulay target: met | holds | none |
| Route: unit to neighbourhood | providers at pins | flat locus open (Tau Ceti), unramified locus open (Mathlib), regular stalk (Tau Ceti): present, unnamed | true | C01 |
| Route: translation and closed locus | rational `a` | `[n]∘t_a = t_{na}∘[n]`; non-étale locus closed, meets closed points, closed = rational over `k̄` | holds | none |
| Route: descent from `k̄` | square of `[n]_k̄` over `[n]` | pullback square; `G_k̄ → G` surjective, flat, quasi-compact; `of_isPullback_of_descendsAlong` gives `P g` from `P fst` | holds | none |
| Route: `(G_k̄)_red` | `μ_p`, `α_p × 𝔾_m` | reduced: point, `𝔾_m`; same space; `[n]` restricts since source reduced; open image + connected ⇒ onto | holds | none |
| Check 1 | `𝔾_a`, `[p]` | `px = 0`, image `{0} ≠ 𝔾_a` | true | none |
| Check 2 | constant `ℤ/2`, `[2]` | both points to `0`; each `Spec k → Spec k` identity | true | none |
| Check 3 | `𝔾_m`, `[p]`, `[n]` | `t ↦ t^p` relative Frobenius, homeomorphism, differential 0; `[n]` kernel `μ_n` étale | true | none |
| Check 4 | `𝔾_m/ℝ`, `[2]` | onto after base change to `ℂ`, so onto; `−1` not a square | true | none |
| Check 5 | `μ_p/𝔽_p` | `t^{p+1} = t`; `[n][m] = id` for `nm ≡ 1 (p)`; reduced subscheme `Spec 𝔽_p` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 | GroupSchemesOverABase §4.5 | yes | yes: `k` perfect, `G` locally of finite type: `G_red` smooth closed subgroup, same space | own section; 4.10 cites no other roadmap |
| 4.10 | GroupSchemesOverABase §4.6 | yes | yes: `G⁰` quasi-compact, geometrically irreducible, commutes with field extension | own section |
| TwistedBundlesAndHermitianPencils §0.1 | GroupSchemesOverABase §4.10 | yes | yes: connected commutative finite type, `k` algebraically closed, `n` invertible | read at this head |

- Source locators: 4.10 gives none; its statement is derived in its route from 4.5, 4.6 and named library declarations, each step recomputed above. Seeded sample: 4.10 in full and 4.5, 4.6 where it rests on them; the other sampled targets lie in untouched, unaffected text; the README flags no locator as unverified.
- Library declarations opened at the pins (15): Tau Ceti `GroupScheme.surjective_of_isOpen_range`, `CommGrp.instPreadditive`, `CommGrp.zsmul_hom_hom_hom`, `Algebra.flat_of_isCohenMacaulay`, `IsRegularLocalRing.isCohenMacaulay`, `isOpen_setOf_flat_stalkMap`, `isRegularLocalRing_stalk_of_smooth`; Mathlib `Etale.iff_flat_and_formallyUnramified`, `of_isPullback_of_descendsAlong`, the `DescendsAlong @Etale` instance, `LocallyOfFiniteType.jacobsonSpace`, `nonempty_inter_closedPoints`, `pointOfClosedPoint`, `Algebra.isOpen_unramifiedLocus`, `exists_etale_of_isEtaleAt`.
- Duplication: Tau Ceti has `[n]` étale or surjective only for elliptic curves and abelian varieties (`etale_mulBy_left_of_forall_intCast_ne_zero`, `surjective_mulBy_left`); roadmaps on main and at open heads state only those cases (JacobianChallenge, AnabelianGeometryAndNonabelianChabauty, EllipticCurves). Special cases, not matches.
- Record: 0 layers or items removed or renumbered; 89 insertions, 0 deletions; no fingerprint of an existing unit changes.
- Automatic checks: all passed. Run here: `depcheck: 77 roadmaps, 276 edges, 0 problem(s)`; `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`. No change outside the three folders of the pull request.
- Elaboration: 27 `sorry` warnings, no error. One-tactic probe (`infer_instance`, `simp`, `rfl`) closes neither new theorem. C02's declaration elaborates on a copy of the file.
- Signatures: both new declarations carry all binders themselves; elaborated types match the README clause by clause (commutative, locally of finite type, connected, `(n : k) ≠ 0`; smooth, `(n : k) ≠ 0`).
- Filed text: none found.

Downstream use: TwistedBundlesAndHermitianPencils §0.1, "`G⁰(k)` is `n`-divisible", 4 clauses: `G⁰` connected of finite type → 4.6; commutative, `k` algebraically closed, `n` invertible → hypotheses of 4.10; divisibility → 4.10 third clause; Lean form → none (C02).

Overlap check: read ReductiveGroups (main and open heads), PurityForFlatCohomology, StackPointsAndResidualGerbes; nothing shared. No other open pull request changes this roadmap.

Source independence: changed passages only; 8 passages compared (statement, route in four parts, Checks, two docstrings) with 1 text, Tau Ceti's docstring of `surjective_of_isOpen_range`; none shared; the change adds no source locator; arrangement not compared, no layer added, removed or reordered.

Research link: SGA 3's relative theory of group schemes and reductive groups (Demazure–Grothendieck 1970), with the specialization inequalities of SGA 3 Exp. X and the Grothendieck–Serre conjecture as context; 4.10 supplies the divisibility step of TwistedBundlesAndHermitianPencils §0.1 toward the Tate conjecture for divisors. Rests on the README and the consumer's README.

Scope: mainstream mathematics — 4.10 is the standard divisibility of connected commutative algebraic groups by integers prime to the characteristic. Milne, *Algebraic Groups*, Cambridge Univ. Press (Cambridge Stud. Adv. Math. 170, 2017; venue read in its front matter) states the cases: `𝔾_m` (§5b, p. 99), abelian varieties (8.21), unipotent groups (Lemma 15.2).

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none

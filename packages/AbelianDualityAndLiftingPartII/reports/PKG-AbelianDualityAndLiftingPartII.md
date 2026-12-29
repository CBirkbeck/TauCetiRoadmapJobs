# PKG-AbelianDualityAndLiftingPartII

Package of the accepted design (REV-DESIGN~2, accepted, 0 findings, notes C01–C04 and N01–N02).
Files: `packages/AbelianDualityAndLiftingPartII/README.md`, `Suggested.lean`, `metadata.toml`,
`sources.toml` (one `cited_for` value changed), `additions.json` and seven units under `additions/`
(one with a `.lean` declaration). `design/plan.json` is unchanged: every `gaps` entry is written as a
unit, and none turned out to be stated already.

## Headline theorems

| Headline | README | Lean | Status at the pins |
|---|---|---|---|
| (H1): lifting along a henselian surjection `R → S` (R Noetherian, S a principal ideal domain, `0 < p`, `p = 0` in `S`) of a projective abelian scheme with a class separating `p`-torsion on the fibres | 3.5(b) | `exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing` | stated |
| Lifting with a separating class along every henselian pair with Noetherian quotient | 3.8 | `exists_lift_of_separatesTorsionOnFibres` | stated |
| Models over henselian pairs `(R, pR)`: projective lift `B` of `A × D` with `H¹(B, O_B)` free and `A` a retract of `B_k` | 3.9 | `exists_model_of_separatesTorsionOnFibres` | stated |
| Universal vector extension in cocycle form exists iff `H¹(A, O_A)` is free; classes (BC), (UV) | 1.6, 1.2(d), (e) | — | not statable: no vector extension with coordinates or universal vector extension of an abelian scheme at the pins; the cocycle-form universality quantifies over normalised cocycles and splittings on all rings under every ring map out of `K` |
| (H2), models over weakly complete rings; class (Mod) | 3.5(e) | — | not statable: a model carries a universal vector extension of the lifted scheme (as above) |
| Lifting of `A × D` for a dual pair | 3.5(c) | — | not statable: dual pairs (fibrewise duality by a biadditive class) are AbelianDualityAndLifting §1.1's objects, absent from the pins |
| Polarised lifting with degree invertible on the base | 3.7 | — | not statable: no dual abelian scheme at the pins, hence no polarisation and no degree |

Definitions kept in `Suggested.lean`, each with a real body: `translationDifference` (the class
`δ_x(z)`), `SeparatesTorsion` (2.4(c)), `SeparatesTorsionOnFibres` (3.5(a)), and the instance
`abelianSchemeOver` (an abelian scheme is a scheme over its base through its structure morphism; it
gives `H¹(B, O_B)` its `R`-module structure). Every one is named in the README.

## Elaboration

`lake env lean packages/AbelianDualityAndLiftingPartII/Suggested.lean` from the content checkout:
exactly **3** warnings `declaration uses 'sorry'` (the three theorems), no other message. The missing
object file of `TauCeti.AlgebraicGeometry.AbelianScheme.Product` was built first with
`lake build TauCeti.AlgebraicGeometry.AbelianScheme.Product`.

Binder check: a scratch copy with `#check @…` for all seven declarations was elaborated once; every
hypothesis of the README statements is in the elaborated types (no section `variable`s are used; all
binders are in the signatures). Changes from that check: none needed. `#min_imports` reduced the header
to five `public import` lines (Mathlib.RingTheory.Henselian and four Tau Ceti modules); the file still
elaborates with them.

Supplier `.lean` addition: `additions/addition-1-rigidity-jacobson.lean` (theorem
`TauCetiRoadmap.AbelianSchemesAndArithmeticModuli.AbelianScheme.eq_of_restrict_jacobson`) appended to
a scratch copy of AbelianSchemesAndArithmeticModuli's `Suggested.lean`: 22 `sorry` warnings (21 of
the file plus the new one), no other message. `lean_addition_problems`: `[]`.

## Mechanical checks

Dependency check:

```text
depcheck: 179 roadmaps, 1073 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 59a3942bb9e2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Full worker gate on a scratch clone of content (package copied in, additions applied with
`additions.apply_package`, base 59a3942): `OK`, every count 0 (`statement-hygiene` was 1 on the first
run for a `letI` in the signature of the 3.9 theorem; replaced by the named instance
`abelianSchemeOver`). The shared content checkout was left clean (`git status` empty).
`additions.package_problems`: `[]`; `supplier_addition` problems for all four suppliers: `[]`;
`depgraph.sign_problems`: `[]`; `depgraph.supplier_edges` names exactly the ten suppliers
(AbelianDualityAndLifting, AbelianSchemesAndArithmeticModuli, AdicSpacesPartIV,
AlgebraicModuliForArithmeticGeometry, DivisorClassesOnSurfacesOverFiniteFields,
DivisorClassesOnSurfacesOverFiniteFieldsPartII, JacobianChallenge, PELModuli,
PadicDifferentialEquationsAndRigidCohomology, SchemeAndStackFoundations) and no consumer.

`roadmaps resolve` leads, each checked: `AbelianDualityAndLifting §1.1` (see the next section) and the
seven new supplier ids (`AbelianSchemesAndArithmeticModuli §A1.10`, `SchemeAndStackFoundations §§1.35,
4.26, 4.27, 5.14`, `AdicSpacesPartIV §F1.19`, `PadicDifferentialEquationsAndRigidCohomology
§RD.3.56`), which this package's units add; the tool confirms that no open head of those suppliers
has these ids (no second adder among open pull requests). Lean names outside TauCetiRoadmap were
checked by hand: every backticked Mathlib and Tau Ceti name of the README was `#check`ed at the pins
(or, where the module's object file is not built, found by grep in the pinned source);
`CategoryTheory.MonObj.Hom.group` was wrong and is now `CategoryTheory.Hom.group`.

## What the README could not support

- **AbelianDualityAndLifting (Part I).** It is a design under review on the board (REV-DESIGN round 1:
  needs changes), with no content pull request and no line in the merge order. Its signed citations on
  *Needs:* lines are refused by the section check (`no roadmap has that name`), so, as in earlier
  packages of this kind, each *Needs:* line ends with one pointer clause ("the sections of
  AbelianDualityAndLifting that the Dependencies of this layer list for this section") and each layer's
  `### Dependencies` lists the Part I sections per section, signed; a Conventions bullet says so.
  `supplier_edges` keeps the edge (nine lines). The ids cited (§§1.1, 1.2, 2.4 and the Conventions)
  are those of its design at the head the accepting review read; if its repair renumbers them, these
  citations follow. When Part I is inserted in the merge order it must come before this roadmap.
- **Two adders of A1.10.** Part I's design also plans its own unit at the end of
  AbelianSchemesAndArithmeticModuli Layer A1 with the expected id §A1.10 (review note C04). This
  package's unit carries §A1.10, the id main takes now; the second to merge renumbers its addition and
  its citations.
- The units are cited on *Needs:* lines by layer and title (`SchemeAndStackFoundations Layer 4 (its
  sections on …)`), since the section check applies no addition; the exact ids are used everywhere
  else.

## Notions moved down from later roadmaps

None.

## Duplication sweep and removals

Searched by object on main, at the open heads (`roadmaps grep` for the Jacobson-radical rigidity,
embedded deformations, Hilbert smoothness, the Euler sequence, relative weak completeness, smooth
torsors, universal vector extensions and henselian lifting of abelian schemes) and in the pinned
Mathlib and Tau Ceti.

- **Filed Addition 3(a), the tangent space `H⁰(Z, N)` of a Hilbert scheme**: stated by
  AlgebraicModuliForArithmeticGeometry §8.4 (tangent space `Hom_(O_(X_K))(I_C, O_C)` of Hilbert spaces
  of separated finitely presented morphisms, which is `H⁰(C, N)`). It is cited in 2.3(c) and the
  contracts, and left out of the unit SchemeAndStackFoundations §4.27; citing it from there would also
  close a cycle (AlgebraicModuliForArithmeticGeometry needs SchemeAndStackFoundations Layer 4). The
  plan's entry stays (its clauses (b), (c) are the unit's (a), (b)).
- **1.1(a), the definitions of linear growth, sums, relative weak completeness, the weak completion and
  dagger-finite rings, and the properties of the weak completion**: these are AdicSpacesPartIV
  §F1.19(a), (b), which this package adds; 1.1(a) recalls them and cites the unit, and keeps as its own
  only test rings, (i), the consequences (ii), the general-`p` statements (iii), (iv) and (v).
- The Tau Ceti clauses for finitely generated algebras (`TauCeti.Dagger.weakCompletion.quotientPowEquiv`,
  `…isHausdorff`, `…algHom_ext`, `…map`, `…isUnit_one_sub_algebraMap_mul`) are cited inside the unit
  AdicSpacesPartIV §F1.19, not restated in 1.1.
- Checked and kept (no owner found): rigidity along the Jacobson radical (Tau Ceti has only the
  surjective-base-change case `TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`),
  embedded deformations, Hilbert smoothness, the Euler sequence over `ℤ` (only inside a Check of
  SchemeAndStackFoundations §5.4 and in other roadmaps' Checks), relative weak completeness
  (PadicDifferentialEquationsAndRigidCohomology §RD.0.40(c) treats relative weak completion of étale
  algebras over a complete discrete valuation ring only), the henselian property of relatively weakly
  complete rings, smoothness of torsors (SchemeAndStackFoundations §1.15 has flatness only), and the
  cocycle-form universal vector extension (AbelianSchemesAndArithmeticModuliPartII Layer P1 only fixes
  notation for `E(A^∨)`).

Ownership against open pull requests: checked with the tools against the 549 open heads of the index;
no other open pull request owns these objects.

## Supplier additions

| slug | supplier | layer | id | title | `.lean` |
|---|---|---|---|---|---|
| addition-1-rigidity-jacobson | AbelianSchemesAndArithmeticModuli | Layer A1 | A1.10 | Rigidity along the Jacobson radical and lifting of group laws | yes (A1.2(4) is signed there; this is its Jacobson-radical analogue) |
| addition-7-torsor-smooth | SchemeAndStackFoundations | Layer 1 | 1.35 | Torsors under smooth group schemes are smooth | no (the layer's last units are unsigned) |
| addition-2-embedded-deformations | SchemeAndStackFoundations | Layer 4 | 4.26 | Embedded deformations of regularly immersed subschemes | no |
| addition-3-hilbert-smoothness | SchemeAndStackFoundations | Layer 4 | 4.27 | Smoothness of Hilbert schemes at a point and lifting over henselian pairs | no |
| addition-4-euler-sequence | SchemeAndStackFoundations | Layer 5 | 5.14 | The Euler sequence and first-order motions of maps to projective space | no |
| addition-5-weak-completeness-relative | AdicSpacesPartIV | Layer F1 | F1.19 | weak completeness relative to a subring | no (F1.10–F1.18 unsigned) |
| addition-6-weakly-complete-henselian | PadicDifferentialEquationsAndRigidCohomology | Layer RD.3 | RD.3.56 | Rings weakly complete over a subring are henselian along `p` | no (RD.3 signs only RD.3.27) |

Each unit follows its supplier's form (heading level, id, the supplier's *Needs:* style), cites only
the supplier's own sections, earlier roadmaps (A1.10 cites SchemeAndStackFoundations, JacobianChallenge
and EllipticSurfacesAndUniruledness, none of which needs AbelianSchemesAndArithmeticModuli), Tau Ceti,
Mathlib and Stacks tags that the README already gives. Clause numbering inside units: A1.10 (1) is the
filed clause (6), A1.10 (2) the filed (7); §4.27(a), (b) are the filed Addition 3(b), (c).

## Review notes applied

| note | outcome |
|---|---|
| C01 (Summary drops conditions of (Mod)) | applied: the Models headline now says "for `p` prime and a nonzerodivisor of `R`, `R` weakly complete at `p` and a quotient of the weak completion of a ring of finite type over `ℤ`, and `k` a principal ideal domain (with a dual pair) or a field, given five named classes". |
| C02 ("nonzero point killed by `p`") | applied: "the kernel of the Mumford map of `P` has trivial `p`-torsion subgroup scheme"; a Check of 3.8 now tests the supersingular case (`E[p]` with no field points but nontrivial). |
| C03 (A4.7, A4.8, A4.12 on 2.4's Needs) | applied: dropped from the *Needs:* line of 2.4 and from Layer 2's Dependencies; the comparison stays in 2.4(b) prose and the contracts. |
| C04 (two A1.10) | recorded above; the unit carries A1.10. |
| N01 ("filed status", "numbers of the filed text") | applied: "complete route" / "the library's route"; "the sections are numbered across the layers". |
| N02 ("the tree") | applied: replaced by "the Tau Ceti objects", defined in the Conventions. |

## Other corrections to the design

- Needs-line precision: 2.3 and 2.4 no longer list §1.1 (neither uses weak completions; their use of
  Cartesian arrows is AbelianDualityAndLifting §1.1, in the Dependencies); 2.3 no longer lists
  AlgebraicModuliForArithmeticGeometry §8.4 (recalled in prose only).
- 3.8 and 3.9 state their hypothesis as separation of `p`-torsion on the fibres (3.5(a), 2.4(c)),
  equivalent for abelian fibres to the design's `K(P_s)[p] = 0`, and say so; 3.8 now needs §2.4.
- 2.3(c): the remark that unobstructedness is the vanishing of the obstruction of
  SchemeAndStackFoundations §4.26(a) is restricted to regularly immersed fibres (that obstruction is
  only defined there).
- 3.9 Check: the example `R = ℤ[x, y]†`, `k = 𝔽_p[x, y]` needed Quillen–Suslin, which no source here
  gives; replaced by `R = ℤ_p[[x, y]]`, `k = 𝔽_p[[x, y]]` (local, so projectives are free by Nakayama;
  not a principal ideal domain).
- The design's `## Provenance` section is folded into the OAI26lib entry of `## References`, the
  shape's last heading.
- Scope: the sentence naming the consumer roadmaps (read by `supplier_edges` as supplier edges) now
  points to Downstream consumers.
- The labels "Addition 1" to "Addition 7" are replaced throughout by the supplier sections.
- The RD.3.56 unit does not list §RD.3.38 on its *Needs:* line (a comparison only).

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `translationDifference`, separation sign | `E`, `L = O(m·0)` | `φ_L = [m]`, `K(L) = E[m]`; `m = 1`: `K = 0` | sign pinned | none |
| `SeparatesTorsion` (2.4(c)) | trivial group `S`; supersingular `E`, `L = O(p·0)`, `p = char`; `p = 0` | `Hom(T, S)` is a point, so `z = 1`; `K(L)[p] = E[p]` of rank `p²`, `E[p](K) = 0` for every field `K` but `z = id` on `T = E[p]` is a nonzero `p`-torsion section with `δ` constant; `z^0 = 1` for all `z`, so the condition is `K(L) = 0` | holds / fails / reduces to `K(L) = 0` as intended; field points alone would not detect it | Check added to 3.8 |
| `SeparatesTorsion` ⇔ `K(L)[p] = 0` | `x` universal point of `A_T`, `y = 0` | `δ_x(z) − δ_0(z) = t_z^*L − L` on `A_T` modulo `Pic(T)`; for `z ∈ K(L)(T)`, `δ_x(z) = x^*pr₂^*M` for every `x` | both directions | converse added to 2.4(c) |
| `SeparatesTorsionOnFibres` (3.5(a)) | `G = Spec S`; field `K ⊇ κ(s)` | trivial group separates; trivial `K(P_s)[p]` stays trivial after `⊗ K` | residue fields suffice | sentence added |
| (H1) Lean | `p = 1`; `p = 6`, `S = 𝔽₂[t]`; `G` the identity | `1 = 0` in `S` contradicts `IsDomain S` (vacuous); `6 = 0` in `𝔽₂[t]`, condition `K[2] = K[3] = 0`; `H = Spec R` | consistent | none |
| 3.8 Lean | `I = R`; `R = ℤ₂`, `I = 2ℤ₂`, `E: y² + y = x³` over `𝔽₂`, `P = O(0)` vs `O(2·0)` | `I ≤ Jac(R)` forces `R = 0`, both bases empty; `K(O(0)) = 0`, `L = O((1 + 2n)·0)` of degree `(1 + 2n)²`, odd; `K(O(2·0))[2] = E[2] ≠ 0` | lift exists / hypothesis fails | none |
| 3.9 Lean | `A = D` identity; `R = ℤ_p`, `A = D = E`; `k = 𝔽_p × 𝔽_p`; `R = ℤ_p[[x, y]]` | `B = Spec R`, `H¹ = 0` free; `H¹(B, O) ≅ ℤ_p²`, kernel `Q = pQ` gives `Q = 0`; `𝔽_p × 0` of ranks `(1, 0)` not free; `k = 𝔽_p[[x, y]]` local of dimension 2 | conclusions consistent; freeness hypothesis needed | Check replaced |
| Summary, Models | `k` a field, `D = A^∨`, `P` Poincaré | Mumford map of `P` on `A × A^∨` is `(a, ξ) ↦ (ξ, a)`, an isomorphism, `K(P) = 0` | hypotheses of 3.9 hold | none |
| 1.1(a)(i), (ii) | `ℤ`, `ℤ_p`, `C = A`; `p = 0` | over `C = A`, `s = {1}` gives all sequences, so weak completeness is `p`-adic completeness; `W` over `C = A` of `ℤ` is `lim ℤ/pⁿ = ℤ_p`; at `p = 0` every ring is a test ring (`p = 0` in it) | true | Check reworded |
| 1.1 Checks | `ℤ` at `p = 2`, `3`; `ℤ_(p)` | `1 − 4 = −3`, `1 − 3 = −2` non-units; `Σ 2^(2k+1) = 2/(1 − 4) = −2/3`; `Σ p^(k²)` non-periodic | true | none |
| 1.1(iii) | `p = 0`, `p = 1`, `p = 6` | `B† = B`, quotients finitely generated over `ℤ`, Noetherian; `B† = 0`; `ℤ†` at `6` is `ℤ₂ × ℤ₃` | general-`p` claim consistent (status T2 for non-prime `p` kept) | none |
| 1.2 Comparison, smoothness | `𝔾_aⁿ` vs `μ_p` | `E → A` a `𝔾_aⁿ`-torsor, smooth; trivial `μ_p`-torsor `(s − 1)ᵖ = 0` not smooth | §1.35 needs a smooth group | none |
| 1.6 | `K = 0`; `K = k × k`, `E ⊔ E²` | `H¹ = 0`; `H¹ = k × k²`, ranks `(1, 2)`, not free | iff holds both ways | none |
| 2.3(c) tangent remark | point of `𝔸¹_k` over `k[ε]` | `N = k`, `H¹ = 0`, lifts `(x − aε)` form a torsor under `k` | true; regularity needed for the obstruction | wording restricted |
| 2.4(c2) | `E`, `L = H = O(0)`, `p = 2`, `3` | `L + pH = O((p + 1)·0)`, `E[p + 1][p] = E[gcd] = 0`; `L + H = O(2·0)`, `E[2][2] ≠ 0` at `p = 2` | twist by `pH` right | none |
| 2.4(d2) | plane cubic, `p ≠ 3` / `p = 3` | `H¹(L³) = 0`, `∂⁰` onto a line; `K(L)[3] = E[3] ≠ 0` at `p = 3` | consistent with Example | none |
| 3.5(b) composite `p` | `p = 6`, `O(3·0)`, `O(0)` | `E[3][6] = E[3]`, rank 9; `K(O(0)) = 0` | handled | none |
| A1.10 (J) | `R = ℤ_(p)`, `I = (p)`; `R = ℤ`, `I = (p)` | every nonempty closed subset of `Spec ℤ_(p)` contains `(p)`; `V((q)) ⊆ Spec ℤ` misses `V(p)` and is nonempty | Jacobson hypothesis needed | none |
| A1.10 (I) | `Spec k → Spec k[ε]/(ε²)` | isomorphism modulo `ε`, source not flat, not an isomorphism | flatness needed | Check |
| A1.10 (1) | `R = ℤ_p`, `A = B = E` with `End = ℤ` | `[a] = [b]` modulo `p` forces `a = b` (End of the reduction is torsion-free) | consistent | none |
| A1.10 (2)(a) | `m(u, v) = u + v + c`, `c ≡ 0` mod `ε` | unit `−c`; both associativity composites `u + v + w + 2c` | group law, as stated | Check |
| SSF §4.26 | point of `𝔸¹`; `U = Y_A` | torsor under `k`; `N = 0`, unique lift `Y` | true | Checks |
| SSF §4.27 | point of `ℙ¹_k` | `N = O(1)|_pt = k`, `H¹ = 0`, `ℙ¹` smooth there | true | Check |
| SSF §5.14 | `ℙ¹`, `[1 : x]`; `|ι| = 1` | `(x + εs₁)/(1 + εs₀) = x + ε(s₁ − xs₀)`, kernel `(1, x)`; `ℙ⁰ = Spec ℤ`, `O_X ≅ L` | sign and kernel agree | Checks |
| SSF §1.35 | `μ_p` | `k[s]/(sᵖ − 1)` non-reduced, not smooth | smoothness of `G` needed | Check |
| ASP4 §F1.19(a) | `p = 0`, `p = 1`; `A = C = ℤ`, `p = 3` | `W ≅ A` and `W/0ⁿW = A/0ⁿA`; all factors `0`, `W = 0`; `1 − 3a` not always a unit in `ℤ` (not weakly complete), `(1 − 3)·Σ3ⁿ = 1` in `ℤ₃` | unit clause needs weak completeness, as stated | none |
| ASP4 §F1.19(c) | `p = 0`, `1`; `R = ℤ_p` | `0` a nonzerodivisor forces `R = 0`, `k = 0` not a domain (vacuous); `ℤ_p` a domain with free flat modules | true | none |
| PDERC §RD.3.56 | `n = 1`; `ℤ_(5)`, `T² + 1` | `c = b₀ + b₁`, `d = b₁`, `g = U²`, `u₁ = dc − c²` of degree `2 ≤ 3`; root `2` mod `5` does not lift | degree bound holds; weak completeness needed | Checks |

## Sources

No new source was fetched and `sources.toml` lists the same three works (one `cited_for` value of
OAI26TCD changed from the design's "Provenance" section to "References"). The Stacks locators used in
the units (Tags 02HX, 02VL, 0CZU) are those the README gives; 02HX was rechecked in the cached
extraction (Stacks line 1869: Lemma 12.1 of More on Morphisms, parts (1)–(4)). No text was requested
(`needs-references.toml` not written).

The README was written from OAI26lib, a machine-written formal library, with the Stacks project as
the only other reference. The classical facts it uses (universal vector extensions, rigidity, Mumford
maps and `K(L)`, polarisations, Siegel moduli stacks, henselian lifting, Hilbert schemes, deformation
theory) are cited to the supplier sections that state them with their classical sources; the
statements new with the formal library are the cocycle form of universality (1.2(c)), relative weak
completeness at an arbitrary `p ∈ ℕ` and dagger-finite rings (AdicSpacesPartIV §F1.19), the separation
predicate (2.4(c)), the direction lemma (2.4(d)), the criterion by full embeddings (2.4(a), (b)) and
the models (3.5(e)). The general forms 1.6 and 3.7–3.9 are this roadmap's own.

Suspicious passages in untrusted text: none found.

## Filed text

Board issue 45397, one target. Statuses are carried as filed (T1 → "complete route", T2 → "the
library's route"). OAI26lib was not reopened in this package beyond the cached ModelProof.lean; the
statuses and locators are as the accepted design read them.

| filed section | in the roadmap | outcome |
|---|---|---|
| Scope, headlines (H1), (H2), the part's layers | Summary, 3.5(b), 3.5(e) | reworded |
| Statuses T1, T2 | Conventions (Routes and statuses), each *Status* | reworded |
| Instance arguments: (Rig), class of the dual, lower bound, (BC), (UV), (Hilb), (Mod) | Conventions (Named classes), 1.2(d), (e), 2.3(c), 3.5(e) | same |
| Conventions (universes, finite type, roadmap abbreviations, file abbreviations) | Conventions; References (OAI26lib entry) | reworded |
| §1(a) weak completeness, test rings, weak completion, dagger-finite, two further cases, flatness | 1.1(a) (i)–(v), with the definitions and the weak-completion properties carried as AdicSpacesPartIV §F1.19(a), (b) | reworded; cited: AdicSpacesPartIV §F1.19 for the clauses of Addition 5(a), (b) |
| §1(b) reductions | 1.1(b) | same |
| §1(c) homomorphisms after base change | 1.1(c) | same |
| §1(d) free flat modules | 1.1(d) | same |
| §1 Comparison | 1.1 Comparison, AdicSpacesPartIV §F1.19 route | reworded |
| §1 Check | 1.1 Checks | same |
| Addition 5 (filed home ASP4 §F1.5) | AdicSpacesPartIV §F1.19, a new section at the end of Layer F1 | moved (a new section, the supplier's existing units being unchanged) |
| §2(a)–(c) cocycles, vector extensions with coordinates, universality | 1.2(a)–(c) | same |
| §2(d) (BC) | 1.2(d) | same |
| §2(e) existence and (UV) | 1.2(e) | same |
| §2 Comparison | 1.2 Comparison | same |
| §2 Check | 1.2 Checks | same |
| Addition 7 (filed home SSF §1.15) | SchemeAndStackFoundations §1.35 | moved |
| §3(a) henselian surjections | 2.3(a) | same |
| §3(b) small extensions, liftable, unobstructed | 2.3(b) | same |
| §3(c) (Hilb) | 2.3(c) | same |
| §3 Check | 2.3 Checks | same |
| Addition 2 (filed home SSF §4.6) | SchemeAndStackFoundations §4.26 | moved |
| Addition 3 (filed home SSF §4.14), clauses (b), (c) | SchemeAndStackFoundations §4.27(a), (b) | moved |
| Addition 3, clause (a) (tangent space `H⁰(Z, N)`) | 2.3(c), contracts | cited: AlgebraicModuliForArithmeticGeometry §8.4 (its tangent space `Hom(I_C, O_C)` of Hilbert spaces equals `H⁰(C, N)`; stated there for separated finitely presented morphisms of algebraic spaces, which covers the filed projective case) |
| §4(a) full embeddings unobstructed | 2.4(a) | same |
| §4(b) criterion, nearest sections | 2.4(b) | same (the comparison ids off the *Needs:* line, review C03) |
| §4(c) separation, (c1), (c2) | 2.4(c), (c1), (c2); Lean `SeparatesTorsion` | same |
| §4(d) direction lemma, (d1), (d2) | 2.4(d) | same |
| §4 Check | 2.4 Checks | same |
| Addition 1 (filed home ASAM §A1.2, clauses (6), (7)) | AbelianSchemesAndArithmeticModuli §A1.10, clauses (1), (2) | moved (a new section; §A1.2 is unchanged) |
| Addition 4 (filed home SSF §5.4) | SchemeAndStackFoundations §5.14 | moved |
| §5(a) separation on the fibres | 3.5(a); Lean `SeparatesTorsionOnFibres` | same |
| §5(b) (H1) | 3.5(b); Lean `exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing` | same (the Lean form holds for the Tau Ceti objects with no named class, as 3.8 gives) |
| §5(c) exported case | 3.5(c) | same |
| §5(d) weakly complete rings give henselian pairs | 3.5(d) | same |
| §5(e) (H2), models, (Mod) | 3.5(e) | same |
| §5 Check | 3.5 Checks | same |
| Addition 6 (filed home PDERC §RD.3.38) | PadicDifferentialEquationsAndRigidCohomology §RD.3.56 | moved |
| The manuscript | References (OAI26TCD) | same |
| Why it matters (end goal) | Summary, first two sentences | reworded |

Citations as filed: "Part I §§1, 2, 4" and its paragraph on instance arguments follow that text to
the ids of its design, §§1.1, 1.2, 2.4 and its Conventions; "DIV-II §1(b), (c)" follow to
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 at its head; "the top's §1(a)" and "§5(b)" to
DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.6 at its head; EllipticSurfacesAndUniruledness
§0.4 is cited in the unit AbelianSchemesAndArithmeticModuli §A1.10, where the filed route uses it.

## Beyond the filed text

Sections 1.6 and 3.7–3.9 (the general forms, from the accepted design); the three Lean theorems with
their definitions; the converse direction of the `K(L)` description in 2.4(c); the residue-field remark
of 3.5(a); new Checks (3.8 supersingular `E[p]`, 2.4(c) at `p = 0`, 3.9 with `ℤ_p[[x, y]]`, and the
Checks of the seven units).

## Doubts about the filed text

- The filed additions name homes inside existing sections ("ASAM §A1.2, clauses (6), (7)", "SSF §1.15,
  a clause", and so on); a supplier's existing units cannot be changed, so each is a new section at the
  end of the home's layer (ids above). This is a change of place, not of statement.
- OAI26lib was not reopened in this package; if a locator there does not bear out a filed status, the
  status stays as filed and the accepting review's reading stands.

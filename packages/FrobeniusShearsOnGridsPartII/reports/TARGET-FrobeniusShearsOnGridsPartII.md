# TARGET-FrobeniusShearsOnGridsPartII: triage report

**Verdict: part-ii.** Name FrobeniusShearsOnGridsPartII, base FrobeniusShearsOnGrids (Part I, board
target #46661). The part owns the cell constructions of Layers 1 and 3 and the matrix and group
results of Layer 2. Nothing in Mathlib, Tau Ceti, the roadmaps on main, the 558 open roadmap pull
requests or the board's open targets and designs plans them. The part has no supply edge from
Part I.

## What I read

- The whole filed text, `packages/FrobeniusShearsOnGridsPartII/filed.md`. I checked it against the
  body of board issue #46788, paragraph by paragraph in both directions. The issue adds only the form
  headings and the job metadata comment.
- The full bodies of the sibling issues: Part I #46661, Part III #46995, Part IV #47125, Part V
  #47241 and Part VI #47367. I used them for overlap and for the consumer census.
- The supplier texts at the heads where they live:
  - RestrictionToSynchronizedIntervalsPartII: board package README, review accepted. I read its
    Conventions table and 1.3, 1.4, 2.6 and 2.7.
  - EllipticCurveEnvironments: PR #9292 at 597216f, read through `roadmaps show`; 1.1 and 4.13.
  - HyperfiniteLengthCategories: board design README; 2.4, 2.5 and 3.6.

## Consolidation (step 0)

I compared the target by mathematical object with every open target and design the brief lists.

- **The other FSG parts.**
  - Part I holds marker moves, the compensated extension and transfers. Its §6(c) is about internal
    End/Aut of grids, which are transfers. None of this is in Part II, and Part II cites none of it.
  - Part III holds the *internal* forms of Part II's §§1(c), 2, 3 and 8(d), and cites Part II for
    the finite statements.
  - Part IV holds reels and the semidirect product of shears and horizontal maps, built on
    Part II §3(d1).
  - Part VI holds readouts and pole bounds, and uses Part II §1(c).
  - Part V only separates its word "port" from Part II §6(b).

  So these are consumers or neighbours, not overlaps.
- **Other families.** "Containment in four factors" in SimultaneousTranslatedFlagsPartV §6 is about
  containment in products of four board functions, not about matrices. InterpolationByReferenceFlagsPartVI
  names Part II only for a homonym (Tether). PresentationsOfRampStates' "move realizing a small
  transvection" acts on arena objects. GaugeChangeByExchange's binomial block matrices and
  CalibrationOfShiftedHeight's diagonal actions are other objects.
- **Result.** No merge.

## Ownership search (step 1)

`roadmaps grep --limit 100000` over main and the open PR heads:

| Pattern | Result |
| --- | --- |
| `cellShift\|cell permutation\|intertwin\w* translations` | no match |
| `four factors\|four-factor` (and `-i`) | only unrelated uses (products of four numbers, sums, cyclotomic factors) |
| `prodShear` | NonabelianLevelStructures uses Mathlib `Equiv.prodShear` for a group shear; no AddAut version, no exchange law |
| `torsionByPiEquiv\|torsionByCongr\|torsionByMap\|torsionByTorsionByEquiv` | no match in roadmaps (Tau Ceti library names only) |
| `closure_range_toSpecialLinearGroup` | AlgebraicKTheory, ElementarySubgroupsOfChevalleyGroups, GeometricFreyMazur and others cite Tau Ceti's generation theorem; none has a bounded four-factor decomposition or rounding |
| `bounded generation\|bounded elementary\|product of (three\|four) (elementary\|unipotent\|transvection\|shear)` (`-i`) | AlgebraicKTheory has the rotation as three elementary matrices over ℤ, an example; nothing quantitative |
| `Crystal/` | only Tau Ceti crystal bases (KacMoody, KLR, Schubert): a homonym |
| `pairs? of rows` | unrelated (Galois groups, Hermitian lattices, Schur complements) |
| `unravel\|Frobenius shear` | unrelated unravellings |
| `kernel count\|splitting along\|header and (the )?tail` (`-i`) | unrelated kernel counts and splittings |
| `master pair\|master grid` (`-i`) | no match |
| `equivariant coordinate\|equivariant extension` (`-i`) | unrelated (bundles, torsors, Kleinian groups) |

A grep of the board's packages for `Crystal/(Duet|Wire|Spin|Round|Quilt|Swap|Lift|Hue)`, `cellShift`
and `four-factor` found no other plan of these files.

**Libraries.** Every Mathlib and Tau Ceti declaration in the filed Needs lines was found by name in
the pinned trees. That covers the torsion equivalences (Tau Ceti `Algebra/Module/Torsion/Basic.lean`,
`Map.lean`, `ZMod.lean`), `MonoidHom.prodShear` (`Topology/Algebra/Group/Shear.lean`), the transvection
generation theorem, `AddMonoidHom.subtypeFiberEquivKer`, `MulActionHom.isCancelSMul` and
`MulAction.selfEquivOrbitsQuotientProd'_symm_apply` (`GroupTheory/GroupAction/Free.lean`). On the
Mathlib side it covers `AddSubgroup.torsionBy`, `Matrix.Module.matrixModule` and `smul_apply`,
`Matrix.norm_le_iff`, `Metric.IsCover`, `AddSubgroup.addGroupEquivQuotientProdAddSubgroup`,
`AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup`, `MulAction.selfEquivOrbitsQuotientProd'`
(with `to_additive`), `IsCancelSMul.stabilizer_eq_bot`, `Equiv.prodShear` and the rest.

Tau Ceti's `MonoidHom.prodShear` is multiplicative, for a continuous homomorphism, and has no
`to_additive` form. It has a composition law but no exchange rule with a product automorphism. So
S_L, P_A and their laws are this roadmap's own, and the shear is cited for comparison only.

## Part II or new (step 2)

The filed name, the family scope paragraph and the siblings all make this Part II of
FrobeniusShearsOnGrids. Part I is an open target (#46661, triage submitted, nothing on the board yet).
Part II's Needs lines cite only RestrictionToSynchronizedIntervalsPartII, EllipticCurveEnvironments,
HyperfiniteLengthCategories, Mathlib and Tau Ceti. So the verdict is part-ii on the family base, with
no edge to Part I, as for other family parts that take nothing from Part I.

## Generality (step 3)

I checked every filed route that the general forms rely on.

- **G1.** The four-factor identity holds over every field. I recomputed the product
  C(1, a)C(1, b)C(1, c)C(1, d) by hand. It equals [((ab−1)c−a)d−(ab−1), (ab−1)c−a; (1−bc)d+b, 1−bc],
  and with the filed a, b, c it gives A by det A = 1. Also d ∈ {0, 1} always makes b ≠ 0. The bounds
  (c) and (d) use only norm axioms, ‖1‖ = 1 and ‖(p : 𝕜)‖ ≤ p, so they hold over every normed field.
  I also checked the telescoping bound 12S²t·2 = 24S²t and the p = 0 check.
- **G2.** The only property of G_n the routes of 2.5(b1)–(e) use is divisibility, which holds in
  (ℤ/n)^k. I recomputed the sizes for rank k: kernel q^(6k), header q^(6k), tail q^(18k). At k = 2
  they give q¹², q¹², q³⁶ as filed.
- **G3.** I rewrote the routes of 3.7(a1)–(a3) multiplicatively. They never commute two elements of
  V, so they hold for every group.
- **G4.** 3.6(e) composes the splitting with the inverse drum bijection and the inverse slicer, and
  never uses which bijections were chosen. So 3.6(c)–3.8 hold for every pair. This also avoids
  `.choose` in definitions.

I also checked:
- the kernel count of 2.5(c2), including b ≠ 0 from n ≠ 0;
- the sizes in 2.5(e): n⁴ = q¹²·(m⁴·q³⁶), and ker B ⊆ ker pr through q⁶·x = 0;
- 3.6(a), by the deck's side(i) = side(i′)·step¹²;
- cellShift(ρ) = relay(τ_ρ, advance ρ), against the definitions of
  RestrictionToSynchronizedIntervalsPartII 1.4(c).

## Suppliers (step 5)

The filing requests no additions. "It adds to RSI II and ECE: …" lists this roadmap's own
contributions. I read each cited supplier clause where it stands:
- RestrictionToSynchronizedIntervalsPartII 1.3(a), (d), 1.4(a)–(c), 2.6(b), 2.7(a), (b). Its own
  Conventions map the family's §n to k.n.
- EllipticCurveEnvironments 1.1(a)–(d) and 4.13(c), (d) at PR #9292. Its headings are L.n with
  §1 = 1.1 and §13 = 4.13.
- HyperfiniteLengthCategories 2.4(c), (d), 2.5(a)–(e) and 3.6(a)–(c), in its design.

Each provides what the filed routes use. In particular, the shift law of paintCell in 2.7(b),
rewritten at tug(s⁻¹)ρ, is exactly the filed §8(c). None of the three suppliers cites this family, so
there is no cycle.

## Sources (step 6)

Fetched through the sources service:
- OAI26BSD: paper.pdf at commit 25d68c0, same sha256 as the family's other packages.
- OAI26lib: keyed by Crystal/Lift.lean.
- The other seven Crystal files and the imports Igneous/Packet, Igneous/Rack and Marker/Packet, into
  scratch manifests.

All are author-page (Apache-2.0) and certified. Witnesses:
- **Line locators.** Every filed line locator of §§1–8 lands on the named declaration (extraction
  line = file line + 4). For example:
  - Crystal/Spin.lean `spin_shift`: OAI26lib Spin extraction line 187;
  - Crystal/Round.lean `cup_decompose`: extraction line 136; `round_cup`: line 166;
  - Crystal/Quilt.lean `nice_mat`: line 131; `bucket`: line 164; `hand_exists`: line 238;
  - Crystal/Swap.lean `unravels_exists`: line 211;
  - Crystal/Lift.lean `vault_send`: line 120; `vault_obs`: line 168; `code_also`: line 186;
  - Crystal/Hue.lean `painted_vault`: line 93.
- **No gaps.** None of the eight files contains sorry, admit, axiom or native_decide, and none has a
  copyright line. Their direct imports are as filed.
- **Manuscript.** Definition 4.120 is at OAI26BSD line 14173 and Theorem 4.121 at line 14178, both
  on printed p. 286 (running head at line 14153). Section 4.12.1 starts at line 14219 on p. 287, and
  the proof ends at line 14818 on p. 298.
- **Filed §9 items, spot-checked.** p = n^10000 is at line 14244, N = n^500 at line 14246, the n^70
  rounding at line 14290, the Tate module and Smith normal form count at lines 14328–14332, and the
  repeat register at line 14352.

No text is missing, so I wrote no `needs-references.toml`.

## Citation check

`roadmaps resolve` on target.md flagged only SimultaneousTranslatedFlagsPartII. It is a board
design, and target.md mentions it only for a homonym, now marked as such. No Lean name was flagged.
I checked the Mathlib and Tau Ceti names by grep, since the resolver does not check libraries on
this host.

## Untrusted text

Nothing in the issues, the supplier texts or the fetched files asked for any action.

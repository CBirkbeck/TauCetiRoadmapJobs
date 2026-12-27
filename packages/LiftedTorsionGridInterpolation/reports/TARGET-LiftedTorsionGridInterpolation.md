# Report: TARGET-LiftedTorsionGridInterpolation (triage, run 1, 2026-12-27)

**Verdict: `design`, roadmap LiftedTorsionGridInterpolation** (Part I of a new three-part family). No
merge, no duplicate. Final targets: the seven filed headlines (1.3(a), 1.6, 1.7, 2.11(c), 2.12, 2.15,
2.16(c)), with the general statement G1, which puts Layer 1 over every nonarchimedean valued field.
One new comparison clause, 1.8(d), ties the order of a trace to Tau Ceti's `complexOrder`. No source is
missing, and no supplier addition is asked.

## What was read

- The filed text, whole (`packages/LiftedTorsionGridInterpolation/filed.md`, board issue #46056). Its 17
  sections, the Notation, the Owned-elsewhere list, Known sources and Licence were all read. The issue
  body was also saved from the board repository for comparison; it is identical in content.
- The full issue bodies of the sibling and neighbouring targets: LiftedTorsionGridInterpolationPartII
  (#46057), LiftedTorsionGridInterpolationPartIII (#46830), FrobeniusShearsOnGrids I–IV (#46661, #46788,
  #46995, #47125) and SimultaneousTranslatedFlags (#46270).
- Supplier texts:
  - EllipticCurveEnvironments README and Suggested.lean at roadmap PR #9292;
  - EllipticCurveEnvironmentsPartII, both the design on the board and the package README at board PR
    #47649, head 32eff790;
  - the EllipticCurveEnvironmentsPartIV filing and triage;
  - EllipticCurves 1.12, AbelianVarietiesOverFiniteFields 8.3 (main, and at the head of PR #6810),
    ModularCurves 1.3 and EllipticFunctionsLiouvilleTheory 1.1 on main.
- The pinned Mathlib and Tau Ceti, for every name the filing gives (below).
- The sources: OAI26BSD (manuscript) and the 16 Crystal files with EC/Zeta and EC/Factor of OAI26lib,
  all through the sources service.

## Consolidation (step 0)

Open targets and designs were compared by object. GitHub issue searches on the board repository were
run for "RankCircuits/Crystal", "Crystal/Burst", "LiftedTorsionGridInterpolation" and "LGI I". A grep of
every board package's target.md, report and filed.md was run for the Crystal file names and the roadmap
name.

| Board entry | Relation | Why |
| --- | --- | --- |
| LiftedTorsionGridInterpolationPartII (#46057), PartIII (#46830) | consumers (later parts) | they cite Part I §§1–16 by filed number and prove the classes / use the toolkit |
| FrobeniusShearsOnGridsPartIII (#46995) | consumer | its §4 "order data" are "the data of LGI I §8(a)"; Burst is listed among files "restated elsewhere"; its route transfers LGI I §8(b) |
| FrobeniusShearsOnGridsPartIV (#47125) | consumer | §2 Needs "LGI I §8(a)" |
| FrobeniusShearsOnGrids I, II (#46661, #46788) | neighbours | other Crystal files (Duet, Wire, Spin, Round, Quilt, Swap, Lift, Hue); no file of this part |
| SimultaneousTranslatedFlags (#46270) §8(e) | neighbour | descent of linear systems with disequations and heights (Spectral/Descend), not integrality and units for a value |
| EllipticJetMatrixKits (DESIGN #46540) | neighbour | its triage names this family as "other objects in the same area" |
| TorsionGridTransferMatrices I, III, V | neighbours | the same: torsion grids, tiles and clearing on other files |
| EllipticCurveEnvironments I–IX | suppliers (I, II; IV for comparison) or unrelated | no part restates a Crystal file |
| all other open targets and designs (flags, ramp states, rank ultraproducts, registers, …) | unrelated | no value, budgeted filtration, sheet or pole |

No other entry plans budgeted filtrations over a nonarchimedean value, packs and pull-backs, the
row-and-column criterion, the elimination lemma, or sheets with poles on a torsion grid. So there is no
merge.

## Ownership searches (step 1)

The `roadmaps grep` tool searched main and every open roadmap PR (`-i`, limit 30–40). The patterns,
written here with "or" for the regular expressions' alternation:

- `LiftedTorsionGridInterpolation`: no match.
- `RankCircuits/Crystal`: no match.
- `Crystal/` followed by any of the sixteen file names: no match.
- "soft filtration" or "crystal filtration" or "centre/center filtration": one unrelated hit,
  LieHighestWeight ("center filtration" of Z(U(L))).
- "clean sheet" or "full sheet" or "lifted torsion grid" or "lifted grid": no match.
- `IsRingFiltration`: GroebnerGeometry, LocallyAnalyticDistributionsPartII, ScatteringDiagrams and
  MixedHodgeModulesAndIrregularHodgeTheory, all with other filtrations.
- "unit pivot" or "elimination with unit": ElementarySubgroupsOfChevalleyGroups, ModularSchurWeyl,
  HermitianFormsAndLattices (diagonalisation with unit pivots) and DeformationAndDerivedPatchingAlgebra,
  all other statements.
- "covering radius", or a density statement for `QuadraticAlgebra`: no relevant hit.
- `QuadraticAlgebra ℤ (-`: ClassicalArithmeticCompletion, one fixed ring (QuadraticAlgebra ℤ (−2) 1,
  the integers of ℚ(√−7)).
- "4q − t²" or "t² − 4q" or `t^2 - 4*q`: no match.
- "quadratic order" with "Frobenius trace" or "trace t": no match.
- "saturat… isClosed" or `isClosed_saturation`: no match.

The library has no budgeted filtrations of functions, packs, sheets or the elimination lemma. The
imaginary quadratic order in ℂ exists in Tau Ceti as `TauCeti.QuadraticOrder.complexOrder` with
`equivComplexOrder` (NumberTheory/QuadraticOrder/ComplexEmbedding.lean). That file has no
size or coefficient bounds and no covering radius; those are 1.8(b), (c). Hence the new comparison
clause 1.8(d), not a duplicate. Tau Ceti's QuadraticOrder/Frobenius.lean is the Frobenius congruence
in ℤ[√r], another object.

The name LiftedTorsionGridInterpolation is used by no roadmap, PR or package other than this folder.

## Library names (step 5)

Every name the filing gives exists at the pin with the meaning used:

- Mathlib:
  - `AbsoluteValue`, and `IsNonarchimedean` (Algebra/Order/Ring/Basic.lean, a `def`);
  - `Valuation.Integers.isUnit_iff_valuation_eq_one`;
  - `IsRingFiltration` (RingTheory/FilteredAlgebra/Basic.lean; it asks `[AddMonoid ι] [PartialOrder ι]`,
    which is why the filing's quotient by d ≤ e ≤ d is needed);
  - `Fintype.exists_ne_map_eq_of_card_lt` (Data/Fintype/Pigeonhole.lean);
  - `QuadraticAlgebra` (Algebra/QuadraticAlgebra/Defs.lean, a `structure` at line 42, as filed);
  - `Submodule.span` and the span lemmas, `Subfield`, `Multiset`;
  - `CanonicallyOrderedAdd`, `IsOrderedAddMonoid`;
  - `ZSpan.norm_fract_le`, which gives 1.8(c) as ‖1‖ + ‖ρ‖.
- Tau Ceti:
  - `AbsoluteValue.toValuation` and `AbsoluteValue.mem_toValuation_integer_iff`
    (RingTheory/Valuation/AbsoluteValue.lean);
  - `Submodule.isClosed_saturation_iff` (Algebra/Module/Submodule/Saturation.lean). There is a
    homonymous `isClosed_saturation_iff` for descent data in AlgebraicGeometry/Descent; the design cites
    the `Submodule.` one;
  - `TauCeti.QuadraticOrder.equivToSubalgebra` (Basic.lean: QuadraticAlgebra ℤ ((D − D²)/4) D ≃ₐ[ℤ]
    toSubalgebra D) and `numberFieldOrder` (Field.lean, needing ¬IsSquare D);
  - `complexGenerator`, `complexOrder`, `equivComplexOrder` (ComplexEmbedding.lean);
  - `PeriodPair.IsEllipticFunction` (Analysis/SpecialFunctions/Elliptic/Function.lean).

The Lean itself uses none of these except `exists_ne_map_eq_of_card_lt`. It has its own `Fog`, `Series`
and `Hull` (an inductive closure), so each identification with a library carrier is the filing's own
argument (brief C4).

## Supplier ids

- **EllipticCurveEnvironments (PR #9292).** Its Conventions say the family cites §1–§14 with minor id n.
  The filed "§1, §3, §5, §6, §7" are therefore 1.1, 1.3, 2.5, 2.6, 2.7. Each clause was checked against
  the text:
  - 1.1(b): #G_n = n²;
  - 1.3(b): the phase;
  - 2.5: the chart κ, ψ_z, x, y, ζ, S(d, z);
  - 2.6(a): the multiplier law;
  - 2.6(b): sums, products, translates, pull-backs;
  - 2.6(c): ψ_z ∈ S(1, z), with zeros exactly over −[z];
  - 2.7(a): division by ψ_a at a zero −a;
  - 2.7(b): S(0, 0) constant, and f(−z) = 0 in degree 1.

  "up(P)" is P̃ of its Conventions (`torusLift`).
- **EllipticCurveEnvironmentsPartII.** Package at board PR #47649, head 32eff790, the same ids as the
  accepted design. The filed "§2(b)" is 1.2(b), mild with defect. "§2(c)" is 1.2(c): ζ-filling along
  (n, P), mild with defect n·f, and the residue section. "§3(c)" is 1.3(c), the criterion for ellipticity.
- **EllipticCurveEnvironmentsPartIV (DESIGN #46453).** Filed "§2(a), (d)" are 2.2(a) (the field FF(E))
  and 2.2(d) (divisors, fitting, L(D)), by its triage's C1 (minor id = filed §).
- **On main.**
  - EllipticCurves 1.12: Frobenius in the endomorphism ring, with the rank dichotomy of ℤ[π_q]. This
    matches the filing's "when π_q is not an integer scalar".
  - AbelianVarietiesOverFiniteFields 8.3: the Frobenius order ℤ[π, V]; the section is unchanged at the
    head of #6810.
  - ModularCurves 1.3 lists the bases for n = 2, …, 6 exactly as the filing quotes.
  - EllipticFunctionsLiouvilleTheory 1.1: `IsEllipticFunction`.

## Consumer census

Searches: board issues for "LiftedTorsionGridInterpolation" and "LGI I"; board packages by grep. Each
consumer's Part I citations were extracted by script.

- Part II (#46057) cites §§1(b), 2(b), (c), 3(a), (c), 5–8, 9(c), (d), 10, 11(c), 12(a), 13(a)–(c)(v),
  14(b)–(d), 15, 16(a)–(d). It also cites "Part I §17" twice, inside its own comparisons.
- Part III (#46830) cites §§1(b), 2(c), (d), 4(a), (b), 5(b), (c), 7, 8, 9(a)–(c), 10(f), 11(e), 13(a),
  (c)(iii), 14(d), 15, 16(c)(ii), (iii).
- FrobeniusShearsOnGridsPartIII cites LGI I §8(a), (b); FrobeniusShearsOnGridsPartIV cites LGI I §8(a).
- No roadmap on main or in an open PR cites the family. That includes ZerosOfEllipticLFunctions (#7622)
  and RankAndOrderOfVanishing (#7620).

Hence C1: clause letters stay, and §17 becomes "Relation to the manuscript".

## Locator checks against the sources

**Formal library (OAI26lib, commit 25d68c0).** All 16 Crystal files, EC/Zeta and EC/Factor were fetched
through the sources service. Crystal/Current failed twice with HTTP 503 and succeeded on a later retry.
Line 2 of each extraction gives its path, and extraction line = file line + 4.

A script parsed every Source line of the filing:

- every range lies inside its file;
- all 35 "Name :N" locators name the declaration at line N;
- every unnumbered name (for example "Series, soft, Fr, Pack, harden") is declared inside the range
  given.

Witnesses:

| Declaration | Witness |
| --- | --- |
| `Fog` | OAI26lib (Crystal/Radius) line 14 |
| `Fog.bint`, "integers in B_0" | Crystal/Bead extraction line 82 |
| `column`, `soft_inv` | Crystal/Series lines 202, 247 |
| `tensor_of_row_column` | Crystal/Pull line 122 |
| `descend` | Crystal/Descent line 66 |
| `Burst`, `dense` | Crystal/Burst lines 13, 114 |
| `class Clean` | Crystal/Pole line 258 |
| `Mild.dictionary` | Crystal/Dictionary line 75 |
| `primitive_pair`, `primitive` | Crystal/Primitive lines 123, 167 |
| `class Full` | Crystal/Center line 50 |
| `bead_combine` | Crystal/Bead line 89 |
| `Effect.combine`, `Effect.probe`, `Effect.bead` | Crystal/Effect lines 65, 90, 101 |
| `Effect.current` | Crystal/Current, filed :32 |

No Crystal file contains sorry, admit, an axiom, native_decide or a copyright line. Their direct imports
outside the list are EC/Factor (from Pole), EC/Zeta (from Bead) and Mist/Rules (from SumMist only), as
the filing says. No definition uses a choice (the only `choose` is a proof step in Descent).

**Statements spot-checked against the declarations.**

- 1.3(a): `column` concludes with one b and Pack at budget L•e + n•(d + e) for all i ≤ L.
- 1.3(b): `soft_inv` gives budget n•(d + e).
- 1.6: the Lean's saturation hypothesis is "a·f ∈ S_d whenever f ∈ S_d and a·f is B_0-valued". It is
  equivalent to the filed saturation for B_0 ∖ {0}. One direction takes a = 1/r. For the other, a ∉ B_0
  gives 1/a ∈ B_0 ∖ {0} and (1/a)(af) = f.
- 1.8: `Burst` has the field `hasse : tr^2 + 1 ≤ 4*q`; `root` = (t/2, √(4q − t²)/2); `dense` bounds by
  1 + √q.
- 2.10: `Clean` has the six fields psi, max (d < M², every i), eta, zeta, x, y, as filed.
- 2.12(a) and (b): the hypotheses (unit M, 4#A < M² and 6#A < M², M coprime to 6, the disjointness
  conditions, f ∈ B_0) are as filed.
- 2.15 and 2.16(c): the budget inequalities are as filed.
- 2.9: `Sheet` is M, theta data, a value and a subgroup L ⊇ G_M; poles lie in L ∖ G_M.

**The manuscript (OAI26BSD, the authors' paper.pdf at 25d68c0).** Printed page = page position; running
heads were read on pp. 272–275 and 286–288.

| Locator | Page | Witness |
| --- | --- | --- |
| §4.10 | p. 272 | OAI26BSD line 13490 |
| Definition 4.112 | p. 273 | line 13515 |
| Theorem 4.113 | p. 274 | line 13554 |
| Example 4.114 | p. 274 | line 13575 |
| Proof of Theorem 4.113 | p. 274 | line 13586 |
| Paragraph "An integral basis at the crossing prime" | p. 275 | line 13613 |
| Theorem 4.121 | p. 286 | line 14178 |
| Its proof | p. 287 | line 14220 |
| The passage on the imaginary quadratic order generated by π, duality as conjugation and degree as squared modulus | p. 288 | lines 14261–14263 |
| The completed discrete valuation ring O and the ring (O/q^t)[v]/(v^H) | p. 273 | lines 13532–13533 |

The filed comparison lines of §17 agree with these passages. In particular the integral-basis paragraph
uses normalised functions indexed by torsion points, the character table of the Weil pairing, and
Riemann–Roch in genus one, as the filing says.

**The filed §8 Comparison was checked algebraically.** In O, ω² = −q + tω. With c = (δ − t)/2 (an
integer, since t² − t is even):

- (ω + c)² = (−q + c²) + δω;
- (−q + c²) − δc = (δ + δ² − 2δt)/4 − δ(δ − t)/2 = (δ − δ²)/4.

So ω + c satisfies the relation of QuadraticAlgebra ℤ ((δ − δ²)/4) δ, as filed. For 1.8(d):
ρ = (t + i√(−δ))/2 and `complexGenerator` δ = (δ + i√(−δ))/2 differ by (t − δ)/2 ∈ ℤ.

## Generality (step 3)

- **G1.** Six Layer 1 files restate §§1–7: Radius, Series, Algebra, Hull, Pull and Descent. None uses a
  property of ℂ beyond its field operations. Radius imports Mathlib's complex numbers only for the type;
  in Descent, `I` is an index type. So every statement and route of 1.1–1.7 holds over any field with a
  nonarchimedean absolute value and an element of value in (0, 1), with any subfield in 1.7. The filed
  ℂ statements are the instance that Layer 2 and Parts II–III use (the value on ℂ at a test prime). This
  is the "one base field" special case of the brief, so G1 is a final target beside them.
- **Considered and not made a target.** 1.6 holds over any valuation ring (pick an entry that divides
  all others), but the value's B_0 is the case the library and the consumers need. It is left as a
  possible remark. 1.8 and Layer 2 are about ℂ by nature (the embedding of the order, theta sections).
- **Hypotheses.** None of the filed hypotheses could be dropped:
  - M a unit is used to divide by M in flatness (2.12);
  - the cardinality bounds feed chopping (2.11(g));
  - "G finite" is M ≠ 0 and feeds 1.6;
  - the classes are discharged in Part II.

## Sources

- OAI26BSD and OAI26lib are recorded in `packages/LiftedTorsionGridInterpolation/sources.toml`
  (certified, author-page, Apache-2.0). They use the same keys, URLs and sha256 as the
  EllipticCurveEnvironments manifests. The remaining files were read through scratch manifests, as for
  the family.
- The repository head has moved two commits past 25d68c0. The GitHub comparison lists only its first
  300 changed files, and none of them is a Crystal or EC file. The family keeps 25d68c0.
- No text is missing; no `needs-references.toml` was written.

## Untrusted text

The filed text, the issue bodies, the supplier READMEs and the fetched files contain no instruction
addressed to the worker. Nothing was quoted as suspicious.

# Triage report: TARGET-SmallSectionsOnAmbientAbelianVarieties (board issue #42739)

Verdict: **design**. Name: SmallSectionsOnAmbientAbelianVarieties. Base: none.

It is Part I of a new three-part family. Its suppliers are AmbientAbelianVarieties (board design
#43359), AmbientAbelianVarietiesPartIV (#42680), ArcsAndDiscsOnAmbientAbelianVarietiesPartII
(#42718) and LocalDifferentsThroughEmbeddings (#43302), together with GroebnerEliminationAndBezout,
AlgebraicModuliForArithmeticGeometry, SchemeAndStackFoundations and
GenericDoublePointInterpolation on main.

## What I read

- The whole filed text: packages/SmallSectionsOnAmbientAbelianVarieties/filed.md, §§1–14 with
  "Why it matters", "Known sources" and "Licence class". It agrees with the board issue body
  #42739, which I read read-only with `gh`.
- The issue texts of the family, read-only: #42740 (Part II), #42741 (Part III), #42677–#42680
  (AmbientAbelianVarieties I–IV), #42717–#42719 (ArcsAndDiscs I–III).
- The board triage files of AmbientAbelianVarieties, AmbientAbelianVarietiesPartII,
  LocalDifferentsThroughEmbeddings (I and II) and EllipticCurveTorsorPoints I–V.
- No passage of any of these texts, or of the fetched files, asked me to do anything outside this
  job. No suspicious text.

## Consolidation (step 0)

I compared the target, by object, with every open target and design on the board:
- **SmallSections Part II (#42740)** and **Part III (#42741)** are later parts of the same
  family. Part II cites Part I §§2, 3, 7, 8(a), 8(d), 8(e), 9 and 11, and proves the instances
  of NNData and NNTheory (its §15(b)). Part III cites only the headlines. Neither plans an
  object of Part I, so this is not a merge.
- **AmbientAbelianVarieties I (#43359)** owns the qualitative base-point lemma 1.4(a). Its
  triage file (C9) already records filed §3 here as the effective refinement by a consumer.
  No overlap.
- **AmbientAbelianVarietiesPartIV (#42680)** and **ArcsAndDiscs I–III (#42717–#42719)** are
  suppliers. They own arcs, SmoothKit, velocities, fractions and the rules for dP. I checked
  that the sections the filing cites (AAV IV §3(a)–(e); ArcsAndDiscs II §§1, 2, 10, 11, 19, 20;
  ArcsAndDiscs I §15) say what the filing uses.
- **EllipticCurveTorsorPoints II–V** and **EllipticCurveEnvironments I–III** work with theta
  sections on elliptic curves. ECTP III's triage records "SmallSections I–II … no overlap",
  and I agree.
- **LocalDifferentsThroughEmbeddings I–II** are suppliers of the vocabulary of fields (Amb,
  AutC, pads). They plan nothing here.

## Ownership search (step 1)

Every roadmap on main and at the heads of the 434 open pull requests was searched with `roadmaps
grep`, case-insensitive, README only, limit 400. The patterns:
- `Macaulay`: almost all hits are "Cohen–Macaulay". MacaulayHilbertFunctions §3.2 is Macaulay's
  bound on the growth of Hilbert functions, a different statement.
- `independent conditions`: GenericDoublePointInterpolation (double points), Motivic,
  LefschetzPencils and Selmer. None is about zero-dimensional intersections cut out by forms.
- `Castelnuovo`: Castelnuovo–Severi, Castelnuovo's lemma (CanonicalModelsAndGonality), and
  AMAG §1.5 `cmRegularity`. None states regularity of zero-dimensional schemes.
- `Bertini`: SchemeAndStackFoundations §4.13 `bertini_smoothness`; MultiplierIdeals §9.13; AMAG
  Part II `bertiniForPairs`; LefschetzPencils §§3.10–3.11, 5.1 (Poonen, Kerz–Saito, Jouanolou
  irreducibility); ArakelovGeometryAndAbelianHeightsPartII (normal sections). None bounds the
  degree of the exceptional parameters.
- `transvers… intersection` and `complete intersection`: topology, purity and Lefschetz. No count
  e·d^g on a subvariety.
- `leading coefficient`, `exceptional (set|parameters|locus)`, `Hilbert data|NNData|NNTheory`,
  `interpolation bound|Interp(`: no hit on these objects.
- `SmallSectionsOnAmbient` and `ambient abelian`: no roadmap cites the family. The hits are
  "ambient abelian category" in K-theory roadmaps.

I read the supplier sections that the filing names:
- **GroebnerEliminationAndBezout §§4.1, 4.3–4.5, 6.1–6.5.** These give Hilbert polynomials,
  `projectiveZeroLocus_eq_empty_iff` with no degree, the Hilbert series of N forms with finite
  quotient, Bézout for N equations and for plane curves. Its not-planned list includes "Degree of
  a projective variety".
- **AlgebraicModuliForArithmeticGeometry §1.5.** `hilbertPolynomial`, with "r! times leading
  coefficient = degree" for very ample L, `cmRegularity` and uniform quotient regularity. Nothing
  zero-dimensional.
- **SchemeAndStackFoundations §§4.13, 5.3, 5.12.** As the filing says. §5.12 is "Bézout's
  inequality", with equality for two properly meeting subschemes.
- **GenericDoublePointInterpolation §2.0.** Relative generic smoothness, as used.
- **MultiplierIdealsOfPairsAndPointSeparation §§9.13, 9.13a, 9.13b.** This roadmap is nested at
  TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ on main. §9.13 is Bertini for D members
  of a birational base-point-free system, with a nonzero polynomial Q of unbounded degree. §9.13a
  is division by D sections with simple common zeros, plus surjective restriction, for nef and
  big twists on smooth R. Both are close, and both are comparisons, not owners (target.md, Scope).
- **MultivariateResultantsAndDiscriminants (open PR #7190), read with `roadmaps show`.** §1.3 has
  Koszul syzygies and Hurwitz's theorem; §2.1 has the universal resultant and the Macaulay matrix
  in its route; §3.6 the vanishing criterion; §4.4 Macaulay's formula. All are for exactly n forms.

I searched the pinned libraries (grep over Mathlib and Tau Ceti):
- No Macaulay, Castelnuovo, Bertini, complete-intersection count or regularity statement for
  forms.
- Found and cited: Tau Ceti `TauCeti.exists_homogeneous_coordinate_certificate` (a common exponent
  from no common zero, without a degree bound); Tau Ceti `Finsupp.card_degree_le_eq_choose`;
  Mathlib `Finset.card_finsuppAntidiag_nat_eq_multichoose`.
- Also found and cited for G3: Mathlib `AlgebraicGeometry.Scheme.Hom.dense_smoothLocus_of_perfectField`
  and `AlgebraicGeometry.smooth_of_grpObj` (Mathlib/AlgebraicGeometry/Group/Smooth.lean).
- Every Mathlib name in the filing exists at the pin. The names checked were `Matrix.adjugate_mul`,
  `MvPolynomial.mem_pow_idealOfVars_iff'`, `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`,
  `MvPowerSeries.homogeneousComponent_mul_of_le_order`, `isEquivalent_choose`,
  `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` and `Nat.sum_range_multichoose`.
- Tau Ceti files with collection-like names (RingTheory/MvPolynomial/Trace.lean, Triangular.lean,
  TransverseOrder.lean, JetInterpolation.lean) are unrelated: Dickson traces, triangular
  substitutions, plane slices, and Hermite interpolation at affine points.

Conclusion: nobody owns the target. It is a new roadmap (verdict design), not a duplicate and not
a Part II of an existing roadmap.

## Additions: what I changed and why (C3, C4)

- **(A1) to MultivariateResultantsAndDiscriminants §4.4 is dissolved.** Its clauses (a)–(c) "with
  the route above" are this part's own §2, already stated over any commutative ring. Its route
  uses §1. Putting it in the supplier would plan §2 twice and make the supplier cite this roadmap.
  - The attainment of the bound becomes a Check of 1.2.
  - The individual-degree bound Σ_(i≤N)(d_i − 1) is clause (ii) of (A2) with Z = ∅ over a
    field. The ring form becomes (A2)(iii), by Nakayama, as the filing's own route says.
  - MultivariateResultantsAndDiscriminants, an open PR not in the merge order, stops being a
    supplier.
- **(A2) stays an addition to AMAG §1.5**, but only its general statement and Koszul–Čech
  route. Its "elementary form" uses §6 and the generation bound, so it stays here as the
  comparison of 2.7.
- **(A3) stays an addition to SchemeAndStackFoundations §5.12.** Its route uses §5.3 only. Its
  last sentence, the case k = ℂ, stays here as a comparison in 3.11.
- **(A4) becomes this roadmap's general target G4.** Its route uses §2 (as "(A1)") and §5, and
  SchemeAndStackFoundations is the base of the tree, so a supplier home would be a cycle. G4 is
  the general form of the filed §12(a), which is how step 3 of the brief asks general statements
  to be kept.

## Generality (step 3)

- **G1.** §6 over any field; §§3, 5(a)–(c), 7 over any algebraically closed field, matching
  AmbientAbelianVarieties G1.
- **G2.** The count without Hilbert data: #Z = deg(X)·d^g under SmoothKit alone, with
  dim X = g(X). The filed §11(a) uses the chosen datum e(X) of NNData, a "chosen model" case.
- **G3.** Ambient abelian varieties are smooth as reduced subschemes. This lets §12(c) close
  BertiniTheory by the roadmap's own route instead of the located Lean proof (Polar/Proof.lean).
- **G4.** As above.

## Mathematical checks

- **§3(b).** The constant c = |ι|(B + 1) + 1 works: B ≤ (B + 1)D, d_i ≤ (B + 1)D, and
  |ι|(B + 1)D < cD ≤ m.
- **§7(c).** With r = c(a + 1) + 2, the steps hold: e = a·d ≤ D′ = (a + 1)d ≤ c·D′ ≤ m. Regularity.lean
  `exists_bound` uses the same r.
- **§11.** The limit argument is sound. §10 gives H(n)/n^g → #Z/g!, and §9(c) along n·d gives
  e·d^g/g!.
- **§12(c).** The deduction from (A4) is sound: residues of s are distinct, the reduced polynomial
  is nonzero of degree < #s in each variable, and v(p(b)) = 1 for b near a. In the route of (A4),
  the degree count deg p ≤ N·C(m + N − 1, N − 1) ≤ N(K(d + 2))^N and the choice
  2^(C − N) ≥ N·K^N are consistent.
- **(A2).** The spectral-sequence claims hold: in the second sequence d_r lands in H^(≥2), which
  vanishes, so H⁰(S/J) is a subquotient of H^N(K_N) in total degree 0. This gives (ii), and (i)
  the same way from K_(N−1).
- **Two gaps the filing glosses** became conventions:
  - C7: the algebraic Hilbert polynomial of the saturated I(X) against χ(O_X(m)), which
    AMAG §1.5's "degree" uses;
  - C8 and G3: "X smooth" is used in §12(c) and in the comparison with (A3), but nothing in the
    family states it.

## Locators checked

All 28 files named in the filing were fetched at openai/math commit 25d68c0 through the sources
service, each into its own scratch manifest; none was refused. The package manifest keeps only the
keys OAI26lib and OAI26TSF. Since extraction line = file line + 4, every filed `File.lean:L` was
read at extraction line L + 4. All land on the named declaration. Witnesses (OAI26lib):

| filed locator | extraction line | declaration |
|---|---|---|
| AG/CI/Trace.lean:47, 91, 101, 131, 155 | 51, 95, 105, 135, 159 | adj_mul_expand, coeff_box_eq_one, coeff_box_isUnit, coeff_mul_det, eval_eq_zero |
| AG/CI/Macaulay.lean:39, 114, 148, 171 | 43, 118, 152, 175 | hom_induction, macaulay_mem_of_pow, macaulay_mem, macaulay |
| AG/CI/BaseFree.lean:26, 82, 121, 137 | 30, 86, 125, 141 | Generators, baseFree, exists_baseFree_mixed, exists_baseFree |
| AG/CI/Separator.lean:84, 149 | 88, 153 | separator_of_dual, separator |
| AG/CI/Theory.lean:18, 25, 30 | 22, 29, 34 | Interp, Bound, class Theory |
| AG/CI/Interpolation.lean:38, 94 | 42, 98 | Separators, interp |
| AG/CI/Regularity.lean:54 | 58 | exists_bound (r = c(a + 1) + 2) |
| AG/CI/Lower.lean:95; Upper.lean:88; Count.lean:62 | 99; 92; 66 | lower; upper; count |
| NN/Basic.lean:18, 24; NN/Theory.lean:20, 29, 35 | 22, 28; 24, 33, 39 | NN.Config, NNData; JetSurj, GoodJet, NNTheory |
| NN/Proof.lean:85, 87 | 89, 91 | nnData (exists_nnTheory.choose), nnTheory |
| Polar/Bertini.lean:21; Polar/Proof.lean:61 | 25; 65 | BertiniTheory; instBertiniTheory |
| Smooth/Discharge.lean:51; Smooth/VelocityArc.lean:114 | 55; 118 | smoothKit; exists_regular_arc |
| Polar/Size.lean:17; AV/Linear.lean:19, 37; MX/RI/Words.lean:22, 39 | 21; 23, 41; 26, 43 | finrank_forms_le; exists_stable_basis, exists_forms_basis; exists_word, exists_words |
| AG/CI.lean:9 | 13 | instance [NNData] [NNTheory] [SmoothKit] : Theory |

The rest of the filed locators also match: Basic :20/:32/:38, Transverse :21/:29/:58, Arc :21/:48,
Triangular :14/:38/:45/:54/:61, Growth :17/:32, Tendsto :20/:28, Taylor/Weight :18/:41. The
statements of `Interp`, `Bound`, `Theory`, `NN.Config`, `NNData`, `JetSurj`, `GoodJet`, `NNTheory`
and `BertiniTheory` agree field by field with filed §§7(a)–(b), 11(b), 8(a)–(d) and 12(a).

M2 (OAI26TSF, paper.pdf, sha256 37b8295c…, the same file as the family's manifests) was located by
statement title in the PDF text. Printed pages equal page positions; I checked the running heads
of pp. 23 and 536.

| item | page | witness |
|---|---|---|
| §2, opening paragraphs (Bertini flag, spreading out) | 17 | OAI26TSF line 826 |
| §2.2 heading; "(J^g) points" | 20; 22 | lines 967; 1085 |
| Lemma 2.11 | 23 | line 1120 |
| Lemma 2.13; "reduced of degree (π*L)^g" in its proof | 28; 30 | lines 1381; 1493 |
| Lemma 2.14; exceptional loci polynomial in l | 32; 32–33 | lines 1552; 1571, 1593 |
| Definition 2.15; Lemma 2.16 | 34 | lines 1647, 1658 |
| Koszul complex of g + 1 general members (proof of 2.16) | 35 | line 1700 |
| §2.7 heading | 35 | line 1705 |
| Definition 24.1; Lemma 24.3 | 536; 537 | lines 26811; 26835 |

The filed "l." numbers are lines of the manuscript's source text, not of the PDF. target.md cites
printed numbers and pages only (C2).

## Sources

There are two keys, both certified author-page at commit 25d68c0. No needs-references.toml was
written: nothing is missing. The filed text cites no book or paper.

## Merge order

The suppliers that must merge first and are not in board/merge-order/ORDER.txt are listed below.
List each by hand at design time, since the gate flags only some.
- AmbientAbelianVarieties (#43359) and LocalDifferentsThroughEmbeddings (#43302), board designs;
- AmbientAbelianVarietiesPartIV (#42680) and ArcsAndDiscsOnAmbientAbelianVarietiesPartII
  (#42718), claimed targets.

GroebnerEliminationAndBezout, SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometry,
GenericDoublePointInterpolation and MultiplierIdealsOfPairsAndPointSeparation are on main.

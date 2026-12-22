Verdict: part-ii
Name: SmallSectionsOnAmbientAbelianVarietiesPartII
Base: SmallSectionsOnAmbientAbelianVarieties
Owner: none

# Small sections on ambient abelian varieties, Part II: primes of the cone, detection by formal arcs, rational parameters without base point, the rank sandwich, weighted jet packets with one denominator, and the instances of the two classes of Hilbert data

Filed as board issue #42740. The design reads the whole filed text in
`packages/SmallSectionsOnAmbientAbelianVarietiesPartII/filed.md`. This brief records the verdict and
binds the design to the conventions C1–C8 and the general targets G1–G3 below. The report
(`reports/TARGET-SmallSectionsOnAmbientAbelianVarietiesPartII.md`) records the searches, the check of
every filed locator and statement against the formal library, and the consumer census.

The most important items:
- **G1 (new §15(c)).** The filed headline (§15(b)) has the class on smooth points as its only class
  argument, and that class is closed by ArcsAndDiscsOnAmbientAbelianVarietiesPartII §19, a supplier.
  So the two classes of Hilbert data hold with **no** class argument, and with them Part I's class of
  transverse intersections. This part is where the family's Hilbert-data headlines become
  unconditional; state it.
- **G2 (Layer 1 at projective sets, new §2(c)).** The height bound of §2(b) is the case, under
  SmoothKit, of a bound that holds at every point of every projective set:
  height 𝔪(x) ≤ dim tangent(x, lead(x)) + 1. §1(b)–(d) hold for every projective set and §1(a) for
  every irreducible one. The filed checks on ℙ¹ then become instances, not only tests.
- **G3 (new §15(d)).** With G1 and Part I §8(e): for every ambient abelian variety X, the Hilbert
  polynomial of I(X) has degree g(X), e(X) is the degree of X, and R_X has Krull dimension g + 1.
- **(A1) is a genuine addition** to IntegralClosureOfIdealsAndReductionsPartII §8.3 (on main): no
  roadmap and neither library states graded linear Noether normalization with coefficients in an
  infinite subfield over which the ideal is not defined, with given first forms and avoidance. But the
  filed route of §4 does not use it. It leaves §4's Needs line and becomes a second route (C5).
- **C3.** "I(X) is prime" (R_X is a domain) is stated by AmbientAbelianVarietiesPartIV's general
  target 2.7(d)(i). This part cites it and does not claim it.

| Part | Roadmap | Board issue | State on the board |
| --- | --- | --- | --- |
| I | SmallSectionsOnAmbientAbelianVarieties | #42739 | target, claimed; no triage file yet |
| II | this roadmap | #42740 | this triage |
| III | SmallSectionsOnAmbientAbelianVarietiesPartIII | #42741 | target, available |

**Why `part-ii`.** The filing is Part II of a three-part roadmap whose Part I is
SmallSectionsOnAmbientAbelianVarieties.
- Part I states the two classes of Hilbert data, NNData and NNTheory, field by field (its §8), with
  the weights, JetSurj and GoodJet, and it proves base-point-free generation (its §3). This part gives
  the instances of those classes (§15) and uses Part I §3 in §6. So it continues the base in the same
  direction of supply.
- Part I names this part only in prose ("instances: Part II §15(b)"; §11(c)). It needs none of this
  part's statements: its §§8(e), 9, 11 hold under the classes as class arguments. So Part I → Part II
  is the only direction, and no cycle arises.
- Part III (ramification tools) cites neither this part nor its objects. It is a sibling.
- The filer split the family where the subjects split: Part I states classes and counts, this part
  proves the classes' instances, Part III holds arithmetic tools. It is not a merge.

**Not a duplicate, no merge.** I compared the target object by object with every open target and
design on the board, with main and the open roadmap pull requests (index of 2026-12-22), and with the
pinned Mathlib and Tau Ceti. The report has the detail.
- *SmallSectionsOnAmbientAbelianVarieties* (Part I, #42739) owns the classes this part instantiates.
  *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#42741) states ramification tools. Neither plans
  cone primes, the rank sandwich, packets or one denominator.
- *AmbientAbelianVarieties* I and IV and *ArcsAndDiscsOnAmbientAbelianVarieties* I–II (#42677,
  #42680, #42717, #42718) own every object listed under "Owned elsewhere" in the filing (Suppliers).
  This part defines none of them again.
- *IntegralClosureOfIdealsAndReductionsPartII* §8.3 (main) is graded Noether normalization. It
  receives the addition (A1) and is not a second owner of §4: §4 is a statement about ambient abelian
  varieties, proved by heights of primes.
- *ShortGRH/CohomologyOfFunctorsOnTestRings* §7.1 (main) is projective Noether normalization by
  linear forms over the field of definition of a point's cone. It is the case of (A1) in which the
  ideal is defined over the coefficient field, and is a comparison only.
- *HeightsRationalPointsAndObstructions* §5.9e (main) has small sections and weighted jets on
  products of varieties for the product theorem. That is another statement (weighted gaps on products,
  height bounds) and is not compared here.
- *SchemeAndStackFoundations* §§0.9 and 0.9a (main) state spreading out and good reduction at almost
  all primes for schemes. §§11–12 here are their counterpart for ranks of families of series, by one
  minor. These are comparisons, not owners.
- Nothing on main, in the open pull requests, on the board or in the pinned libraries states:
  - the cone primes 𝔪(ξ) of R-points;
  - detection of forms by heights of primes;
  - the recursion Rec(U, V, c) with its rank sandwich;
  - homogeneous independence and restriction to a generic line;
  - gap filling, weighted packets with certificates, or one denominator for packet interpolation;
  - the collection's NNData/NNTheory.

## Scope

**What this part owns.** Four layers as filed, the closing record, and G1–G3.

1. *Layer 1, primes of the cone and detection* (filed §§1–4):
   - 1.1: R_X, mk, non-zero-divisors from forms with ev ≠ 0, eval_ξ and 𝔪(ξ), a homogeneous prime
     strictly below 𝔪(ξ), comparison with the base point (G2: at projective sets);
   - 1.2: separating coordinates of a subspace; height 𝔪(x) ≤ g + 1 under SmoothKit; new §2(c) (G2);
   - 1.3: height 𝔪(ξ) + |s| ≤ g + 1 for arcs with unit witnesses; height 𝔪(arc_p(x)) ≤ 1; detection,
     NNTheory field (6);
   - 1.4: parameters defined over every field of definition of X whose g + 1 linear forms, with
     x_den, have no common zero on X.
2. *Layer 2, series spaces and the rank sandwich* (filed §§5–6):
   - 2.5: space(δ), its powers, axes, the recursion Rec(U, V, c), independence over U, the sandwich
     (c)–(d), transport along maps preserving axes (e);
   - 2.6: the internal class Normalization and its local instance under SmoothKit.
3. *Layer 3, lines, gaps and packets* (filed §§7–10): 3.7 restriction to lines and a generic line;
   3.8 a growth witness and a shear; 3.9 gap filling in one variable; 3.10 weighted packets and
   certificates.
4. *Layer 4, one denominator and the assembly* (filed §§11–15): 4.11 spreading out by one
   denominator; 4.12 lifting by Nakayama; 4.13 the configuration and the Hilbert sandwich;
   4.14 interpolation over fields of definition and at almost all primes; 4.15 the two instances
   (headline), with G1 and G3.
5. *Relation to the manuscript* (filed §16), a closing subsection.

**Boundaries.**
- *Part I* owns the Hilbert configuration and NNData, the weights wt_i, JetSurj, GoodJet and NNTheory
  with its six fields (its §8(a)–(d)), base-point-free generation (§3), growth of the Hilbert function
  (§9), the degree comparison (§8(e)), and the class of transverse intersections (§11). This part
  defines none of them. It proves their instances and states their unconditional forms (G1, G3).
- *AmbientAbelianVarieties* owns projective sets, forms_d, I(X) and its homogeneous components, ev,
  lead and the minor tests (1.1, 1.5(b)), ambient abelian varieties, "defined over F", rational
  points and Algebraic (2.6–2.7), tangent spaces tangent(x, i), den, g and linear parameters (2.8).
- *AmbientAbelianVarietiesPartIV* owns augmented algebras, R-points, eval, form_(ξ,d) and formal arcs
  (1.2), and parameters, regularity, evalInf_p, arc_p(x) and SmoothKit (1.3). Its general target
  2.7(d)(i) states that I(X) is prime (C3).
- *ArcsAndDiscsOnAmbientAbelianVarieties* owns the counts of exponents (2.15(c)).
  *ArcsAndDiscsOnAmbientAbelianVarietiesPartII* owns the evaluation calculus of R-points (1.1–1.2,
  with 1.1(e)), differentials of polynomials (2.10(a)), uniqueness of arcs (3.14(d)), the instance of
  SmoothKit (4.19) and the rationality of arcs (4.20(d)).
- *LocalDifferentsThroughEmbeddings* owns Amb, alg and pads (its Notation), the fixed-field criterion
  (1.1(d)), number fields in ℂ (1.2), padRes (2.3(a)) and the cofinite statements at places (3.5(d)).
- *IntegralClosureOfIdealsAndReductionsPartII* §8.3 receives (A1). A package lane writes it; this
  design does not.
- *Not here:*
  - the proof of the instance of SmoothKit (ArcsAndDiscsOnAmbientAbelianVarietiesPartII §19);
  - the Hilbert polynomial and its degree (GroebnerEliminationAndBezout §§4.1, 4.3);
  - the classical Bézout count with multiplicities (Part I's addition (A3));
  - Part III's ramification tools;
  - an explicit slack or an explicit set of bad primes. The Lean gives neither, and the manuscript's
    Lemma 24.3 (slack g + 1, by cohomology along a flag) is another theorem, recorded in §16.

## Conventions (binding on the design)

**C1. Section ids.** Keep the filed numbering, with the filed § number as the minor id, as the family
does (AmbientAbelianVarieties C1, ArcsAndDiscsOnAmbientAbelianVarietiesPartII C1):
- Layer 1 is 1.1–1.4, Layer 2 is 2.5–2.6, Layer 3 is 3.7–3.10 and Layer 4 is 4.11–4.15. If a check
  refuses ids that are not contiguous, use 1.1–1.4, 2.1–2.2, 3.1–3.4, 4.1–4.5 and give a table.
- Filed §16 is a closing subsection, "Relation to the manuscript", not a `### k.n` target.
- Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the section
  with minor id n, and carry a table from every filed §k(x) to its place.
- New clauses take the next free letter: §2(c) (G2), §15(c) (G1), §15(d) (G3).
- The six fields of NNTheory keep Part I's numbers (1)–(6); the two fields of Normalization keep
  (1)–(2); the steps of §4's route keep "Step 1"–"Step 4".
- Part I names this part as "Part II §15(b)". That id must not move.
- The suppliers of the family have no design yet. Cite them by the ids their triages fix
  (Suppliers); if their designs renumber, follow the tables those designs give.

**C2. Locators.**
- The formal library is OAI26lib (the family's key; files under lean/OAI/NumberTheory/ShaAV/NN, read
  at commit 25d68c0). Cite it by file and declaration name, never by line. The filed
  "File.lean:a–b" ranges become:
  - §1: NN/Cone.lean `SAV.NN.Cone.R`, `mk`, `regular`, `one_le_height`, `eval`, `eval_mk`, `m`,
    `mk_mem`, `exists_lt`, `le_base` (and the instance that m(ξ) is prime over a domain).
  - §2: NN/ConeHeight.lean `exists_sep`, `point_eval`, `point_height`, `height_le` (the private
    lemma `minimal` is the Nakayama step).
  - §3: NN/Detect.lean `height_add_card`, `arc_height`, `detect`.
  - §4: NN/Select.lean `lin`, `lin_hom`, `lin_eval`, `select` (private `choose_row`, `choose_rows`:
    Steps 1–2).
  - §5: NN/Rank.lean `SAV.NN.Independent`, `Rec`, `Rec.finite_pow`, `Rec.finite_base_pow`,
    `Rec.mono`, `Rec.iterate`, `Rec.lower`, `Rec.size_le`, `Rec.exists_independent`;
    NN/Space.lean `space`, `space_pow`, `words`, `space_pow_words`, `axial`, `axes`, `Rec.map`;
    NN/Axes.lean `coe_mem_axes_pow`, `monomial_mem_axes_pow`, `axes_pow`,
    `finrank_axes_pow_eq_card`.
  - §6: NN/Normal.lean `SAV.NN.Normalization`; NN/Proof.lean, the private `rec_of_baseFree` and
    the local instance of Normalization.
  - §7: NN/Line.lean `line`, `line_X`, `line_homogeneous`, `part`, `coeff_part`, `coeff_line`,
    `axisDir`, `axis`, `coeff_axis`; NN/Generic.lean `HomogeneousIndependent`, `generic`,
    `exists_direction`.
  - §8: NN/Witness.lean `Independent.homogeneousIndependent`, `exists_line_witness`;
    NN/Shear.lean `shear`.
  - §9: NN/Gap.lean `surjective_of_triangular`, `fill_gap` (private `order_bound`: (b)).
  - §10: NN/Packet.lean `Index`, `packet`, `Certified`, `Certified.finite_index`,
    `Certified.packet_surjective`.
  - §11: NN/Spread.lean `map_words`, `spread_lower`, `specialized_le`, `spread_le`, `spread_rec`,
    `spread_certified` (private `minor`).
  - §12: NN/Lift.lean `Interpolates`, `coeffRing`, `coeffRing_le`, `Certified.denominator` (private
    `nakayama`, `lift_packet`, `lift_interpolates`).
  - §§13–14: NN/Assembly.lean, the private `Spec`, `finrank_forms`, `exists_config`,
    `interpolation`.
  - §15: NN/Assembly.lean `exists_theory`; NN/Proof.lean `exists_nnTheory`, `nnData`, `nnTheory`.
  - Context, owned by Part I: NN/Basic.lean (`SAV.NN.Config`, `SAV.NNData`, `e`, `param`, `wt`,
    `jetSlack`) and NN/Theory.lean (`JetSurj`, `GoodJet`, `SAV.NNTheory`).
- The manuscript is OAI26TSF (the family's key). Cite it by printed number and printed page (printed
  pages equal page positions; checked). The filed "l.N" are lines of the LaTeX source and are
  replaced:
  - before Definition 2.2 (l.787–793): §2, the paragraph before Definition 2.2 (p. 17);
  - the proof of Lemma 2.11 (l.1270–1297, l.1288): Lemma 2.11 (p. 23); in its proof, the choice of
    g + 1 sections by a Chow form and jet determinants (p. 27) and the Euler characteristic by
    Riemann–Roch (p. 28);
  - l.1564–1569: §2.6, standard monomials and homogeneous Gröbner reduction (p. 33);
  - Definition 2.15 and Lemma 2.16 (l.1577–1590): p. 34; the Koszul step of the proof of Lemma 2.16
    (l.1626–1632): p. 35;
  - §2.7 (l.1633–1649): p. 35;
  - Definition 24.1 (l.25737): p. 536; Lemma 24.3 (l.25759): p. 537, proof pp. 537–538.

**C3. Cite, do not restate.**
- *I(X) is prime.* AmbientAbelianVarietiesPartIV's general target 2.7(d)(i) states it. If that
  design moves it into AmbientAbelianVarieties, cite it there. Keep §1(a) as filed (the Lean's
  `regular`, with its two-line route from irreducibility). The sentence of the (A1) specialisation
  "R_X is a domain (…)" becomes a citation of 2.7(d)(i), with §1(a)'s argument as a remark.
- *Counts.* "dim axes^n = C(n + g, g)" is ArcsAndDiscsOnAmbientAbelianVarieties 2.15(c), which cites
  Tau Ceti `Finsupp.card_degree_le_eq_choose`. Cite it in §§5(a) and 13; define no second count.
- *Minors.* §11(a) uses the second minor test of AmbientAbelianVarieties 1.5(b), over the fields K
  and L and for infinite σ. Cite it; prove no new minor criterion.
- *Uniqueness and rationality of arcs.* ArcsAndDiscsOnAmbientAbelianVarietiesPartII 3.14(d) (§8(c))
  and 4.20(d) (§14). Cite them.
- *Base-point-free generation in §6.* The route needs one family of linear forms without common
  zero and one c with forms_(c+1) = Σ forms_c·f_i. Cite Part I §3(c), as filed and as the Lean does
  (`exists_baseFree`). Mention in a remark that AmbientAbelianVarieties 1.4(a) gives the same
  qualitatively. One of them goes on the Needs line, not both.
- *Classical counterparts are remarks, never Needs:*
  - §1(c): Mathlib `Ideal.IsPrime.homogeneousCore`;
  - §2: Mathlib `ringKrullDim_le_spanFinrank_maximalIdeal`;
  - §3: Mathlib `Ideal.iInf_pow_eq_bot_of_isLocalRing`;
  - §5: GroebnerEliminationAndBezout §4.1;
  - §11: SchemeAndStackFoundations §§0.9, 0.9a;
  - §4: (A1) and SchemeAndStackFoundations §4.18 (`generic_projection`).

**C4. Statuses.**
- Keep the filed statuses: T1 everywhere a statement is made; definitions carry "Status:
  definition"; §16 is a record.
- The filed key defines T2, but no section uses it. The design may drop T2 from the key.
- §6(b) is a local instance in the Lean (not exported). Say so, as filed.
- G1, G2 and G3 are T1.
- The triage read the 20 NN files at commit 25d68c0: none contains `sorry`, `admit` or an axiom. Their
  imports outside NN are Part I's and the suppliers' and were not read here. So the filed "no deep
  term enters" refers to these files; say that.

**C5. Direction of supply and Needs lines.**
- Suppliers, all earlier in the order: SmallSectionsOnAmbientAbelianVarieties (Part I),
  AmbientAbelianVarieties, AmbientAbelianVarietiesPartIV, ArcsAndDiscsOnAmbientAbelianVarieties,
  ArcsAndDiscsOnAmbientAbelianVarietiesPartII, LocalDifferentsThroughEmbeddings; on main
  GroebnerEliminationAndBezout (G3) and IntegralClosureOfIdealsAndReductionsPartII (the second route
  of §4 through (A1)).
- *Part I names this part in prose only.* Its triage and design must not put this part on a Needs
  line: its §§8(e), 9 and 11 hold under the classes as class arguments. The report records the note
  for Part I's triage.
- *(A1) leaves §4's Needs line.* The route of §4 (Steps 1–4, by heights of primes) does not use it.
  The filed specialisation is a remark that gives a second route. That route is non-circular only if
  dim R_X = g + 1 comes from AmbientAbelianVarietiesPartIV 2.7(d)(i), (iii) (I(X) prime; g(X) =
  dim A_X with A_X = Proj R_X), together with the dimension of a graded domain generated in degree
  one over ℂ, which is dim Proj + 1 (GroebnerEliminationAndBezout §4.5 gives it in the language of
  Hilbert polynomials; the design writes the comparison). It must never use Part I §8(e) with §15,
  which rest on §4. Write the remark so. Name the addition by its exact id (§8.3) in the remark's
  text and in Layer 1's Dependencies paragraph. If a Needs line must name it before the addition is
  applied, write the bare "IntegralClosureOfIdealsAndReductionsPartII Layer 8", and never on §4's
  Needs line.
- No Needs line names SmallSectionsOnAmbientAbelianVarietiesPartIII or a consumer.
- *Mechanical scan.* Run one for every section against its route. Found by the triage:
  - §2 uses that R_X is Noetherian: Mathlib `MvPolynomial.isNoetherianRing`,
    `Ideal.Quotient.isNoetherianRing`.
  - §3(a) uses the functoriality of R-points along R → S (AmbientAbelianVarietiesPartIV §2(b)). §3(b)
    uses SmoothKit field (2) (its §3(d)).
  - §4 uses `Ideal.finite_minimalPrimes_of_isNoetherianRing` and `Ideal.exists_minimalPrimes_le`. It
    uses the rational origin from AmbientAbelianVarieties §6(b), the subgroup of rational points.
  - §8(c) uses the definition of linear parameters and of "defined over F" (AmbientAbelianVarieties
    §8(b)).
  - §11 uses Mathlib `Submodule.eq_of_le_of_finrank_le`.
  - §13 uses "P(ξ) = 0 for homogeneous P vanishing on X", which is part of the definition of R-points
    (AmbientAbelianVarietiesPartIV §2(b)), as filed.
  - §14 uses Part I §8(b)–(c) (JetSurj, GoodJet), AmbientAbelianVarieties §7(c) (Algebraic gives a
    number field of definition, `exists_numberField`), and LocalDifferentsThroughEmbeddings
    (Notation: Pad p) and §2.
  - Each layer's Dependencies paragraph must agree with its Needs lines.

**C6. The acceptance test.** Suggested.lean states, with `sorry`:
- *The general algebra, over Mathlib only.* Its definitions are simple ones: space, axes, Rec,
  Independent, HomogeneousIndependent, line, axis, Index, packet, Certified, Interpolates and
  coeffRing, on Mathlib's `MvPowerSeries`, `Submodule` powers, `Module.finrank` and
  `MvPowerSeries.subst`. The statements:
  - 2.5(c)–(d), the rank sandwich;
  - 3.7(b)–(c), the generic line;
  - 3.9(c), gap filling;
  - 3.10(c), packets onto;
  - 4.11(a), spreading a lower bound for the rank;
  - 4.12(c), one denominator.
- *The headline and G1, G3.* 4.15(b) under SmoothKit, and G1 with no class argument, each as the
  proposition `∃ D : NNData, @NNTheory D`. NNData carries data: never write `instance : NNData :=
  sorry`. G3 for every ambient abelian variety.
- *G2 and detection* (1.3(c)).
- *The objects of the suppliers.* Neither library has them. The file restates the ones these
  statements need as simple definitions and structures, with their laws as fields and no sorry'd
  data: projective sets, forms, I(X), ev, ambient abelian varieties, "defined over F", Algebraic,
  tangent spaces, den, g, linear parameters, augmented algebras, R-points, formal arcs, arc_p,
  SmoothKit, the Hilbert configuration, NNData, JetSurj, GoodJet and NNTheory. It follows the
  Suggested.lean files of the suppliers' designs where they exist, so that the definitions agree.
- *Checks the filing lacks:*
  - E ⊆ ℙ² a smooth plane cubic: g = 1, dim forms_n = 3n for n ≥ 1, so e = 3 in §13 (the check of
    Part I §8). Also height 𝔪(x) = 2 = g + 1 at every point, by §2(b).
  - G2 at X = ℙ¹ and at a point.
  - g = 0, as filed in §15.

**C7. One meaning per letter.** The filing reuses letters across sections. Fix, and record each
homonym once:
- *T*: the variables T_1, …, T_g of arcs; the polynomial variable of §1(c); the subspace T ⊆ ℂ^ι in
  §4, Step 2; the subring T ⊆ K of §12. Keep T_i for the arc variables. Use another letter for the
  variable of §1(c) (say λ), for the subspace (say W) and for the subring (say B).
- *S*: the augmented algebra S of §§1–2; the subspace S ⊆ ℂ^ι of §2(a); Part I's predicate S in
  JetSurj. *s*: the slack; the finite set s ⊆ σ of §3(a); the set s of generators in §2's route; the
  finite set s ⊆ ℂ^ι of §4, Step 1. Keep S for the algebra and s for the slack. Rename the others.
- *d*: the degree of a form; the shift d of §5(d) (used again in §13's s = |ι|^c·(c + 1) + c + d);
  the denominator d of §§11–12 and 14. Use another letter for the shift and for the denominator.
- *δ*: the family of series δ of §§5–14 against δ(f) = mk(f) − f(x) in §2's route. Rename the latter.
- *p*: parameters (AmbientAbelianVarietiesPartIV) against primes p (§14(b), GoodJet(p),
  LocalDifferentsThroughEmbeddings' Pad p). Where both occur (§15(a), (5)–(6)), give the parameters of
  field (6) another letter.
- *e*: the rank e against e_den, the unit vector of §4, Step 3. Write the unit vector with another
  symbol. Pads are written v here, as filed.
- *m*: the ideal m(ξ) against the integers m of §§9–10 and Part I. Write 𝔪(ξ).
- *R*: the ring R of §11 against R_X and AmbientAbelianVarietiesPartIV's augmented algebras R.
- *Independence* has three notions: linear independence, independence over U (§5(c)) and
  homogeneous independence (§7(b)). Name them apart, for example "U-independent".
- *c*: the constant of Rec (§§5–13) against the constant of base-point-free generation (Part I §3)
  that §6 feeds into it. Say so once in §6.
- *w*: the weights w of §§10, 12. The family also writes w for a world, which does not occur here.

**C8. Small corrections.**
- §2(a) holds over every field. Its route uses nothing of ℂ, so state it so.
- §3(b): name where x_den ≠ 0 comes from: regularity of p at x (AmbientAbelianVarietiesPartIV §3).
- §12(c): the Lean quantifies over the fields of one universe. State "for every field".
- §13: "one may take e and d from §5(d)" follows the C7 renaming of d.
- §15(b), "no other hypothesis, and no deep term, enters": qualify it as C4 says.
- §16: replace every "l.N" by printed numbers and pages (C2).

## General targets (binding)

**G1. The two classes of Hilbert data hold with no class argument (new §15(c), T1).**
- *Statement.*
  - (i) There are Hilbert data D (an instance of NNData, Part I §8(a)) for which NNTheory (Part I
    §8(d)) holds. No hypothesis enters: for every ambient abelian variety X, (1)–(6) of §15(a) hold
    for D.
  - (ii) Consequently the class of transverse intersections of Part I §11(b) holds with no class
    argument. For every ambient abelian variety X, every d > 0 and f_1, …, f_g ∈ forms_d(X)
    transverse in degree d, #Z(f) = e(X)·d^g, with e(X) the integer of the data in (i).
- *Route.* (i) is §15(b) with the instance of SmoothKit (ArcsAndDiscsOnAmbientAbelianVarietiesPartII
  4.19, a term with no class argument). (ii) is Part I §11(c) with (i) and that instance.
- *Why here.* This part is the last of the family to touch the classes: Part I is upstream and
  cannot state (ii) unconditionally, and SmoothKit's instance is a supplier here. The Lean's
  `exists_nnTheory` is stated under `[SmoothKit]` and is used where the instance `SAV.smoothKit` is
  in scope; (i) is that use.

**G2. Layer 1 at projective sets (new §2(c); §1 restated at its generality; T1).**
- *Statement.*
  - §1(a) holds for every irreducible projective set X, and §1(b)–(d) for every projective set X
    (R_X = ℂ[x_ι]/I(X) as in the Notation).
  - New §2(c): for every projective set X and every x ∈ X,
    height 𝔪(x) ≤ dim tangent(x, lead(x)) + 1. For every S-point ξ with base b,
    height 𝔪(ξ) ≤ dim tangent(b, lead(b)) + 1.
  - §2(b) is the case of §2(c) under SmoothKit field (1), which gives dim tangent(x, lead(x)) = g.
- *Route.* The filed routes, unchanged. §1(a) uses irreducibility only. §1(b)–(d) use no group law.
  §2's route uses dim tangent(x, ℓ) only through §2(a), and SmoothKit only to replace it by g.
- *Why.* The Lean states Layer 1 for X an ambient abelian variety (`variable (X : AV)` in
  NN/Cone.lean), but nothing in these routes uses the group law. (The Lean's own `rec_of_baseFree`
  in NN/Proof.lean is already stated for every projective set.) The filed checks on ℙ¹, which is not
  an ambient abelian variety, become instances of the statements.
- *Remark.* The classical form, height ≤ the dimension of the Zariski tangent space of the cone at
  coord(x), is Mathlib `ringKrullDim_le_spanFinrank_maximalIdeal` read through the Jacobian. A
  remark, not a route.

**G3. The degree and the dimension, unconditionally (new §15(d), T1).**
- *Statement.* For every ambient abelian variety X, with the data D of G1:
  - the Hilbert polynomial P_X of I(X) has degree g(X);
  - g!·(leading coefficient of P_X) = e(X), and this is the degree of X;
  - ringKrullDim R_X = g(X) + 1.
- *Route.* Part I §8(e), whose hypotheses are the classes, holds by G1(i). The dimension is
  GroebnerEliminationAndBezout §4.3 (`ringKrullDim_quotient_eq_natDegree_hilbertPolynomial_add_one`).
- *Why.* The integer e(X) of the Lean is defined by a choice (`Classical.choose` in NN/Proof.lean).
  G3 identifies it with the classical invariant. It is the form of the headline a reader of the
  library needs, and the reason §13's bounds are called the Hilbert sandwich.
- *Caution.* G3 rests on §15, hence on §4. It is never a route to §4 (C5).

**Generality not taken.**
- *The base field.* Every object of the family is over ℂ. A change of base field is a decision for
  the whole family (ArcsAndDiscsOnAmbientAbelianVarietiesPartII, "Generality not taken"). §§5, 7 and
  9–12 are already stated over any field or commutative ring, as filed.
- *Detection beyond ambient abelian varieties.* §3 needs formal arcs at regular points, which the
  family defines only for ambient abelian varieties and linear parameters.
- *An explicit slack or bad set.* Neither is in the Lean. The manuscript's slack g + 1 (Lemma 24.3) is
  a different, cohomological theorem (§16).

## Final targets

All as filed (whole statements in `filed.md`), with the ids of C1, the notation of C7 and the
locators of C2.

1. **The instances of the two classes of Hilbert data** (filed §15(b); 4.15, headline). Under
   SmoothKit, NNData has an instance and NNTheory holds for it. Both take SmoothKit as their only
   class argument. (NN/Proof.lean `exists_nnTheory`, `nnData`, `nnTheory`.) T1.
2. **G1** (new §15(c)): the same with no class argument, and the class of transverse intersections
   with no class argument. T1.
3. **G3** (new §15(d)): deg P_X = g, e(X) = deg X, dim R_X = g + 1. T1.
4. **§15(a)**: under Normalization and SmoothKit, Hilbert data with (1)–(6). T1.
5. **Interpolation** (filed §14; 4.14):
   - (a) JetSurj with coefficients in every F ∈ Amb over which X is defined;
   - (b) for X Algebraic, GoodJet(p) for all but finitely many primes p.

   T1.
6. **The configuration and the Hilbert sandwich** (filed §13; 4.13): e > 0, parameters q and a slack
   s with (a)–(d). T1.
7. **One denominator** (filed §12(c); 4.12), with the local–global lemma (i) of its route as a stated
   lemma. T1.
8. **Spreading out by one denominator** (filed §11(a)–(c); 4.11). T1.
9. **Packets onto** (filed §10(b)–(c); 3.10). T1.
10. **Gap filling** (filed §9(a)–(c); 3.9). T1.
11. **A growth witness and a shear** (filed §8(a)–(c); 3.8; (c) under SmoothKit). T1.
12. **A generic line** (filed §7(a)–(c); 3.7). T1.
13. **The rank sandwich** (filed §5(a)–(e); 2.5). T1.
14. **The normalisation class** (filed §6(a)–(b); 2.6): a definition, and its local instance under
    SmoothKit. T1.
15. **Rational parameters without base point** (filed §4; 1.4), under SmoothKit. T1.
16. **Detection** (filed §3(a)–(c); 1.3), NNTheory field (6). T1.
17. **Point ideals** (filed §2(a)–(b) and G2's §2(c); 1.2). T1.
18. **Cone primes** (filed §1(a)–(d) at G2's generality; 1.1). T1.
19. **Relation to the manuscript** (filed §16), the closing subsection, with C2's locators.

## Suppliers

On the board, not yet on main; cited by the ids their triages fix (C1):
- **SmallSectionsOnAmbientAbelianVarieties** (Part I, base; #42739, claimed, no triage file): §3(c)
  (base-point-free generation, for §6); §8(a)–(d) (Hilbert configuration, NNData, wt, JetSurj,
  GoodJet, NNTheory); §8(e) and §11(b)–(c) (for G1(ii) and G3). Ids as filed.
- **AmbientAbelianVarieties** (design #43359; triage file
  `packages/AmbientAbelianVarieties/target.md`): Notation; 1.1 (with 1.1(c), homogeneous components
  of I(X)); 1.4(a) (remark in §6); 1.5(b) (the second minor test);
  2.6(a)–(b) (ambient abelian varieties, irreducibility, "defined over F", rational points, the
  origin rational); 2.7(c) (`exists_numberField`); 2.8(a)–(b) (tangent(x, i), den, g, linear
  parameters).
- **AmbientAbelianVarietiesPartIV** (design #43368; triage file
  `packages/AmbientAbelianVarietiesPartIV/target.md`): 1.2 (augmented algebras with res,
  R-points with ξ_(lead b) = 1 and P(ξ) = 0 for homogeneous P vanishing on X, functoriality, lift,
  eval, form_(ξ,d), formal arcs); 1.3 (parameters, regularity, "defined over F", evalInf_p, arc_p,
  SmoothKit with fields (1)–(2), 1.3(d)); 2.7(d)(i), (iii) (I(X) prime; g(X) = dim A_X: C3, C5).
- **ArcsAndDiscsOnAmbientAbelianVarieties** (#42717; triage on board pull request #43371): 2.15(c).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII** (#42718; triage on board pull request #43369):
  1.1–1.2 with 1.1(e); 2.10(a); 3.14(d); 4.19; 4.20(d). Every id appears in that triage's list of
  ids that SmallSections II cites.
- **LocalDifferentsThroughEmbeddings** (design #43302): Notation (Amb, alg, Pad p); 1.1(d); 1.2;
  2.3(a); 3.5(d).

On main:
- **GroebnerEliminationAndBezout** §§4.1, 4.3, 4.5 (Hilbert polynomial, dimension = degree + 1; G3 and
  the second route of §4).
- **IntegralClosureOfIdealsAndReductionsPartII** §8.3, with (A1) (the second route of §4). Open pull
  request #7690 changes this roadmap; its §8.3 is identical to main's.
- **SchemeAndStackFoundations** §§0.7a, 0.9, 0.9a, 4.18: remarks and the text of (A1) only.

**Mathlib** (pinned; each found):
- heights and primes: `Ideal.height`, `Ideal.height_mono`,
  `Ideal.one_le_height_span_singleton_of_mem_nonZeroDivisors`, `Ideal.height_add_one_le_of_lt_of_isPrime`,
  `Ideal.height_le_card_of_mem_minimalPrimes_span_finset`, `Ideal.finite_minimalPrimes_of_isNoetherianRing`,
  `Ideal.exists_minimalPrimes_le`;
- Nakayama, Noetherianity and grading: `Submodule.exists_sub_one_mem_and_smul_le_of_fg_of_le_sup`,
  `MvPolynomial.isNoetherianRing`, `Ideal.Quotient.isNoetherianRing`, `Ideal.IsPrime.homogeneousCore`
  (remark);
- linear algebra and series: `Submodule.exists_forall_notMem_of_forall_ne_top`,
  `Submodule.eq_of_le_of_finrank_le`, `Submodule.finrank_mono`, `MvPowerSeries.subst`,
  `MvPowerSeries.coeff_subst`, `MvPolynomial.funext_set`, `Finsupp.finite_of_nat_weight_le`;
- remarks only: `ringKrullDim_le_spanFinrank_maximalIdeal`, `Ideal.iInf_pow_eq_bot_of_isLocalRing`,
  `Submodule.eq_of_localization_maximal`.

**Tau Ceti** (pinned; each found): `Finsupp.card_degree_le_eq_choose` (through
ArcsAndDiscsOnAmbientAbelianVarieties 2.15(c)); `TauCeti.exists_linear_normalization` and
`TauCeti.linear_normalization_tensorProduct_field` (in the text of (A1)).

**Addition requested: (A1), to IntegralClosureOfIdealsAndReductionsPartII §8.3** (on main, earlier in
the order). A package lane writes it. Until then this roadmap cites it as
"IntegralClosureOfIdealsAndReductionsPartII §8.3 (the addition of
SmallSectionsOnAmbientAbelianVarietiesPartII)", and only in the remark of §4 (C5). The statement and
route are filed and were checked (report). Searched by object in Mathlib, Tau Ceti, main and the open
pull requests:

| Clause of (A1) | Already stated (cite in the addition's text) | Recorded as addition |
| --- | --- | --- |
| r = 0, I generated by forms over k₀: k₀-linear forms, A finite over them, independent | SchemeAndStackFoundations §0.7a; Tau Ceti `TauCeti.exists_linear_normalization` on k₀[x]/(I ∩ k₀[x]), then `TauCeti.linear_normalization_tensorProduct_field` | none |
| k₀ = k infinite, r = 0, A generated in degree one: elements of degree one | IntegralClosureOfIdealsAndReductionsPartII §8.3, last clause | none |
| the radical of I + (ℓ) is the irrelevant ideal, for k₀ = k | SchemeAndStackFoundations §4.18, the route of `generic_projection` (centre disjoint from X) | none |
| I prime and defined over k₀ = k of characteristic 0, with Λ_0(g) ≠ 0 | ShortGRH/CohomologyOfFunctorsOnTestRings §7.1(a) | none (comparison) |
| k₀ ⊊ k with I not generated over k₀ | nowhere | yes |
| given first forms ℓ_0, …, ℓ_(r−1) over k with dim A/(ℓ) = m − r | nowhere for linear forms | yes |
| at each step, avoidance of finitely many given proper k₀-subspaces | nowhere (Mathlib `Submodule.exists_forall_notMem_of_forall_ne_top` is the tool) | yes |

So the whole statement of (A1) is the addition, and it names the cited cases in its text. Its filed
route was checked (report). Mathlib `Ideal.IsPrime.homogeneousCore` gives homogeneity of minimal
primes; avoidance by finitely many proper subspaces over an infinite field is the tool above; the
lower bound dim B/(ℓ_i) ≥ m − i − 1 is Krull's principal ideal theorem at the irrelevant ideal of the
graded ring.

## Consumers

- **SmallSectionsOnAmbientAbelianVarieties** (Part I, #42739): names §15(b) in prose only, in its
  class arguments, in §8 ("Instances") and in §11(c). It must stay prose (C5). G1(ii) and G3 are the
  unconditional forms of its §§11(a), 8(e).
- No other open target, design, roadmap on main or open roadmap pull request cites this part by id.
  The census is in the report. It covers SmallSections III, ArcsAndDiscs III, the AmbientAbelianVarieties
  and EllipticCurveTorsorPoints families and LocalDifferentsThroughEmbeddings II.
- Through Part I and the collection's later files, **TateShafarevichFiniteness** (main), the end goal
  named by the filing. Its "Not planned here" excludes the collection's ambient model, and it cites
  no id of this family.

## Sources

Recorded in `packages/SmallSectionsOnAmbientAbelianVarietiesPartII/sources.toml`. All are readable
legally; no text is missing and no references request was written.
- **OAI26lib.** The formal library of the repository openai/math, folder
  lean/OAI/NumberTheory/ShaAV/NN, commit 25d68c0.
  - Apache-2.0, licence class author-page, certified. Keyed by NN/Proof.lean.
  - The 19 other files of the filed Source lines (Cone, ConeHeight, Detect, Select, Rank, Space, Axes,
    Normal, Line, Generic, Witness, Shear, Gap, Packet, Spread, Lift, Assembly, Basic, Theory) were
    read through the sources service at the same commit.
  - Consulted as text, nothing built. Cited by path and declaration (C2).
- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - File paper.pdf in the authors' repository openai/math at commit 25d68c0. Class author-page,
    certified; the same key and file as the rest of the family.
  - Locators in C2, checked against the printed running heads. For §16 only, never a route input.
- No book or paper is cited for the routes, as filed. The roadmaps of the tree that the routes cite
  (GroebnerEliminationAndBezout, IntegralClosureOfIdealsAndReductionsPartII,
  SchemeAndStackFoundations) carry their own sources.

## Risks

- **R1. Suppliers not on main and not in the merge order.** Part I, AmbientAbelianVarieties I and IV,
  ArcsAndDiscs I–II and LocalDifferentsThroughEmbeddings are targets or designs. The order must place
  them before this roadmap. Part I has no triage file. If its design renumbers §§3, 8 or 11, follow
  its table (C1).
- **R2. Dependence on AmbientAbelianVarietiesPartIV's general target 2.7(d).** C3 and the second route
  of §4 cite it. If that design moves or drops it:
  - §1(a) keeps its own route, so the first part of C3 is unaffected;
  - the remark on (A1) loses its non-circular source for dim R_X = g + 1, and stays a comparison.
- **R3. The acceptance test is heavy.** The headline needs the family's objects restated as simple
  definitions. If they disagree with the suppliers' Suggested.lean files, the test states another
  theorem. Follow those files (C6) and state existence of data as propositions.
- **R4. Notation.** The collisions of C7 run through every layer. A design that keeps them will state
  §§2, 4, 12–15 ambiguously.
- **R5. Machine-written, unrefereed sources.** The Lean was read as text and not built. The 20 NN
  files contain no `sorry` or axiom. That their proofs close, and that their imports are sound, rests
  on the repository. Every filed route was checked by hand (report); no route depends on the
  manuscript.
- **No missing foundations.** Heights of primes, Krull's height theorem, Nakayama, minimal primes,
  power-series substitution and finrank are all in the pinned Mathlib.

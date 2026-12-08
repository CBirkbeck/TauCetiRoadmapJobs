# Triage report: TARGET-ToroidalSemistableReduction (board issue #26535)

Verdict: **design**, name **ToroidalSemistableReduction**, no base. The brief for the design job is
`packages/ToroidalSemistableReduction/target.md` (decisions D1–D10, final targets S1–S6, filed-letter
table).

## 1. What was read

- The full filed statement: the job brief quotes the issue form truncated, so the body of #26535 in the
  board repository was read in full (conventions (i)–(vi), Layers 0–3, "Consumed", "Not in scope", the
  15 known sources).
- The open board items: the ToroidalEmbeddings triage (`target.md` and its report, on the board branch of
  TARGET-ToroidalEmbeddings, not yet merged into the board), the WeakFactorizationOfBirationalMaps filing
  (#26543, full body), the `target.md` of WeightedResolutionCharacteristicZero and of
  NormalizedLinksAndModelFunctions, and the latter's design README (on its board branch).
- ConeComplexesAndSubdivisions (open pull request #4702; board package): README §§1.3, 2.3, 2.4, 8.2,
  11.1–11.2, Downstream consumers, Scope; its design report's renumbering table for the sibling targets.
- Main: SchemeAndStackFoundations §§4.16, 4.17, 4.20 (README) and the corresponding declarations of its
  `Suggested.lean`; AdicCoefficientsAndComparisonsPartII §§0.1–0.9, 4.1–4.8, 6.1, Scope and ownership;
  CrystallineCohomology CR.5:log-algebra.2–3 (items); ResolutionOfSingularitiesCharacteristicZero §§7.5,
  7.7, consumers, scope; AbhyankarLemma (summary, §§0.2, 0.4); ModularCurves §0.7; StableReduction and
  StableReductionPartII (layer lists, summary); LefschetzPencilsAndVanishingCycles §0.10;
  AlgebraicModuliForArithmeticGeometry §5.4 (heading); PrismaticCohomologyPartIV §8.75.
- The pinned libraries, for every declaration the filing and `target.md` name.

## 2. Consolidation with the open board items

| item | objects | relation |
|---|---|---|
| TARGET-ToroidalEmbeddings (#26516, triaged) | toroidal schemes, Kato fans, complexes, the subdivision dictionary, toroidal morphisms | supplier; its target names this one as consumer of T3, T4, T7, T9 and of order functions |
| TARGET-WeakFactorizationOfBirationalMaps (#26543) | weak factorization, torification, cobordisms | different objects; it cites this filing's "Layer 0 (d)" only for reading toroidal morphisms as log smooth, now ToroidalEmbeddings T9 (a)–(b) |
| DESIGN-WeightedResolutionCharacteristicZero | weighted blow-ups, the invariant, resolution | different objects; its target says so explicitly |
| DESIGN-NormalizedLinksAndModelFunctions | semivaluation spaces, links, dual complexes and skeleta (its Layer 5) | different objects; its target lists this roadmap as citing its Layer 5, but the filing names that layer only as the owner of an excluded subject: no edge |

No two designs would plan the same theory: no merge (D2).

## 3. Ownership searches

`roadmaps grep -i` over main and the 398 open roadmap pull requests, and `/usr/bin/grep` over the main
checkout (uncapped):

- `semi-?stable reduction`: about 1500 lines, almost all about abelian varieties, elliptic curves,
  Galois representations, curves or p-adic Hodge theory. Read in the geometric roadmaps:
  StableReduction Layer 7 (curves over a discrete valuation ring), TropicalAndBerkovichArithmetic §2.10
  (curves over rank-one valuation rings), NeronModelsAndSemistableAbelianVarieties §§3.1, 3.10 (abelian
  varieties), PadicDifferentialEquationsAndRigidCohomology RD.5.113 (Kedlaya's theorem for
  F-isocrystals, a different object), SchemeAndStackFoundations §4.20 (de Jong's semistable alteration
  theorem). None states KKMS, Saito, Abramovich–Karu, Illusie–Temkin 3.7/3.10 or Karu.
- `Kempf|Saint-Donat|KKMS`: only Kempf vanishing, Kempf–Ness and Kempf's papers on abelian varieties,
  and ConeComplexesAndSubdivisions.
- `Abramovich.{1,3}Karu`: only ConeComplexesAndSubdivisions (which leaves "semistable reduction of
  morphisms of schemes and the combinatorial statement over a base of dimension at least two" to this
  roadmap in its Scope) and ToricWeakFactorization (Abramovich–Karu–Matsuki–Włodarczyk).
- `weakly semi-?stable|weak semi-?stable`: only a bibliography line of ConeComplexesAndSubdivisions.
- `toroidali[sz]ation`, `Yoshioka|log smooth extension of a family`, `Kawamata.{0,20}cover`: no match.
- `toroidal morphism`: only ToricWeakFactorization (naming the planned WeakFactorizationOfBirationalMaps).
- `kummer base change|ramified base change|base change … normalization`: nothing on the dictionary
  (ModularCurves on normalization and base change in general; HilbertModularVarietiesAndShimuraCurves'
  catch that regularity does not survive ramified base change).
- `Tsuji|saturated (log )?morphism`: PrismaticCohomologyPartIV §8.75 uses "proper smooth saturated
  morphism" with Tsuji in its bibliography but defines nothing; CrystallineCohomology CR.5:log-algebra.2
  has strict, exact, integral and Kummer morphisms and fs fibre products, not saturated morphisms (D6).
- `semi-?stable (model|morphism|famil)`, `reduced fib(re|er)s`, `log smooth … (discrete valuation|DVR|
  trait)`: users of given semistable models (WeightsInEtaleCohomology §§3.x, CohomologyComparisons,
  ClassicalAdicEtaleCohomology, CrystallineCohomology CR.5:log-algebra.6), none constructing them.
- Board: the package index lists no package under review; the toroidal-family packages name this target
  as a consumer (ConeComplexesAndSubdivisions Downstream consumers; ToroidalEmbeddings Consumers).
- Library: no log structure, toroidal notion, or semistable family over a higher-dimensional base at the
  pins. Tau Ceti has `HasNodalReduction` (curves) and `FiniteDVRExtension`. The carriers the filing names
  exist: `TauCeti.AlgebraicGeometry.IsRegular` (`TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean`),
  `IsNormalScheme`, `IsModification` (a class extending `IsProper`), `AlgebraicGeometry.Scheme.IdealSheafData.blowup`
  (an `abbrev` in `TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`), `AlgebraicGeometry.Scheme.IsProjectiveOver`
  (`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver.lean`), Mathlib's `Scheme.Hom.normalization`
  (`Mathlib/AlgebraicGeometry/Normalization.lean`).
- `roadmaps resolve` on `target.md`: one lead, "NormalizedLinksAndModelFunctions Layer 5": a board
  design (#27426, submitted, not a roadmap pull request); its design README's Layer 5 is "Dual complexes,
  skeleta, retractions and limit theorems" (§5.1 dual complex of an snc divisor, §5.4 skeleta of models).
  `target.md` says so. No Lean name was flagged.

## 4. Why the verdict

Nothing owns the subject (section 3), so it is not a duplicate. The adjacent owners are named in D1: the
log smooth desingularization of morphisms (AdicCoefficientsAndComparisonsPartII §6.1, which with P = ∅ is
Illusie–Temkin, Theorem 3.9, and covers toroidalization), the combinatorial theorem over the half-line
(ConeComplexesAndSubdivisions §11.2), strict semistability (SchemeAndStackFoundations §4.20) and curves
(StableReduction Layer 7). StableReduction and StableReductionPartII continue to moduli of curves, so the
target does not continue an existing roadmap in its direction: `design`. The suggested name is free (no
roadmap on main, no open pull request, no other package).

## 5. Decisions beyond the filing, with evidence

- **Carrier (D3).** The filing chooses neither the classical nor the log regular language (its
  convention (iv)). The ToroidalEmbeddings triage fixed the family's carrier (toroidal schemes = Zariski
  log regular pairs, toroidal morphisms = log smooth); Illusie–Temkin, Remark 3.6.6
  (illusie-temkin2014-x lines 1568–1583) reads Abramovich–Karu's toroidal morphisms exactly this way.
- **Generality (D4).** Illusie–Temkin, Theorem 3.10 (lines 1659–1665), has Z′ = preimage of Z ∪
  f′⁻¹(W′); for Z = ∅ this is Abramovich–Karu's condition U_X = f⁻¹(U_B), and Remark 3.10.1 (i)
  (lines 1666–1674) says the theorem becomes Abramovich–Karu's for integral proper varieties over an
  algebraically closed field. So the filing's "to be established: U_X′ = π′⁻¹(U_B′) for that model" is
  immediate from the Z′ formula, and Abramovich–Karu's theorem is a consequence (S5 (e)). Theorem 3.9
  (lines 1626–1632) is word for word the statement of AdicCoefficientsAndComparisonsPartII §6.1 with
  P = ∅ (that section says so: "for S = Spec Q … giving desingularization of morphisms of Q-varieties"),
  using Remark 3.3.4 (i) (lines 1118–1122: qe ℚ-schemes are universally resolvable). Toroidalization is
  therefore owned on main; Abramovich–Karu, Theorem 2.1, follows from it through ToroidalEmbeddings'
  comparisons; Abramovich–Denef–Karu, Theorem 1.1 (adk2013 lines 22–44), has two extra conclusions (its
  (4): m_X restricted to U_X′ is an open immersion; X′, B′ quasi-projective) that §6.1 does not give,
  which stay targets here. For a base of dimension one the general form is over a discrete valuation ring
  of residue characteristic zero, with a global form over a regular one-dimensional ℚ-scheme (S4 (b),
  (c)); KKMS's statement is their case.
- **Strict semistability (D5).** In `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` the
  classes `Formal.DeJong.IsSVariety` (over any `CommRing R`), `SemistableConditions`,
  `IsStrictlySemistable` and `IsStrictSemistablePair` (each with `[IsDiscreteValuationRing R]`) carry no
  `IsTrait` hypothesis; only `semistable_alteration_theorem` assumes `IsTrait`. The README's API
  (`.isRegular`, `.snc_specialFiber`, `.smooth_over_model`, `.local_form`, `.baseChange_etale`) sits in
  the trait context of §4.20 and is "specified in this README only". So the filing's requested
  "amendment" reduces to a gap on the API statements, not on the predicates.
- **Saturated morphisms (D6).** Illusie–Temkin §3.6.1 (lines 1483–1487) defines them; Proposition 3.6.4
  (lines 1512–1517) gives, for integral log smooth morphisms, flatness and "saturated ⇔ reduced fibres",
  citing Kato and Tsuji. Stating the targets with "integral, with reduced fibres" keeps the roadmap
  independent of the gap except for the comparison.
- **Abramovich–Karu §§5–7 (D7).** Proposition 8.5's proof (abramovich-karu2000 lines 961–977) uses
  Proposition 7.1 (lines 842–850), whose hypothesis is mildness (Definition 0.4, lines 86–88;
  Proposition 6.5, lines 824–833, via rational Gorenstein singularities). Mildness serves to keep the
  unnormalized fibre product normal; with the normalized base change of S3 (a) it is not needed. To be
  confirmed at design.
- **Kummer base change = fs base change (S3 (a)).** T. Saito, Lemma 2.8 (1) (saito2004 lines 642–656),
  gives the fan of the fs fibre product; the underlying scheme is log regular, hence normal, finite over
  the fibre product and an isomorphism over the interiors, hence the normalization of the closure of the
  interior. Checked on t = x² (char ≠ 2) along t = s²: the fs product adjoins the torsion unit x/s and is
  the disjoint union of two lines, the normalization of x² = s²; on t = xy along t = s² both are the A₁
  singularity xy = s².

## 6. Locators checked against the texts

Witness lines are in the worker's extractions (key as in `sources.toml`).

| statement | witness | result |
|---|---|---|
| Casalaina-Martin Thm 3.1 (KKMS, "[82, Thm. p. 53]") | casalaina-martin2013 lines 3678–3698; printed p. 78 (footer line 3706) | as filed: X′ "a non-singular variety", p a blow-up trivial off the fibre |
| Casalaina-Martin Exs 3.2–3.4, Rem 3.5, proof sketch (KKMS pp. 98–108, 101, 102, 103, 107) | lines 3702–3795 (pp. 78–80) | as filed |
| Casalaina-Martin Thm 9.1, "strict modification", (9.1) | lines 5067–5088; printed p. 106 (line 5103) | as filed; cites "[3, p.45]" for strict modification (not a page of the article) |
| Karu Thm 1.1, Conj 1.3, §1.1, Def 1.4, Conj 1.5, Thm 1.6 | karu2000 lines 24–35, 49–59, 65–75, 87–104, 105–117, 120–130 | as filed (published numbering, printed pp. 111–114) |
| AK Def 0.1, Thm 0.3, Def 0.4, §0.10 | abramovich-karu2000 lines 53–59, 75–77, 86–88, 148–151 | as filed; Thm 0.3 is over ℂ and asks a modification of X ×_B B₁, which §0.10 makes a morphism of irreducible varieties |
| AK Thm 2.1; Lemma 4.1; Prop 4.4 and proof | lines 352–361; 449–459; 489–510 | as filed; the proof of 4.4 is the combinatorial exactification (D9) |
| AK Prop 5.1, Lemmas 5.2, 5.3, 5.6, 5.8, Prop 5.9, proof of 5.1 | lines 517–522, 527–544, 615–616, 699–700, 721–766 | as filed; 5.9 says "isomorphically", the paragraph before it "homeomorphically" (lines 718–719) |
| AK Prop 6.5, Prop 7.1, Defs 8.1–8.3, Conj 8.4, Prop 8.5 | lines 824–833, 842–850, 923–953, 956–959, 961–977 | as filed |
| ADK Thm 1.1 | adk2013 lines 22–44 | as filed, with (4) |
| Kawamata Thm 17 (over ℂ) | kawamata1981 lines 368–377; standing hypothesis line 32; printed p. 262 (line 366) | as filed |
| T. Saito Def 1.6 and the facts after it; Lemma 1.7; Thm 1.8 (Yoshioka) | saito2004 lines 241–258, 260–263, 273–279 | as filed; K any discretely valued field, L/K finite separable |
| T. Saito §2.1, Def 2.2, Lemmas 2.6–2.8, Thm 2.9 | lines 377–403, 443–447, 603–661, 663–676 | as filed; Thm 2.9 (1) is for ramification index e, Thm 1.8 for multiples |
| Illusie–Temkin §3.3.3, Rem 3.3.4, Thm 3.4 (proper transform) | illusie-temkin2014-x lines 1109–1130, 1151–1164 | as filed |
| Illusie–Temkin §3.6.1, Rem 3.6.2, Props 3.6.4–3.6.5, Rem 3.6.6 | lines 1483–1521, 1568–1583 | as filed |
| Illusie–Temkin Thm 3.7 and proof (IKN A.4.4, A.4.3); Thms 3.9, 3.10; Rem 3.10.1; Erratum | lines 1585–1610, 1626–1632, 1659–1683, 1684–1696 | as filed; 3.7 has no characteristic hypothesis; the Erratum patches Step 1 of the proof of 3.4 and Step 2 of that of 3.5 |
| Kollár–Nicaise–Xu Notation 15, ¶16 (KKMS Ch. IV §3) | knx2018 lines 282–311 | as filed ("possibly after a further base change") |
| Abramovich ICM Thms 5.2.2, 5.3.2 (published AK numbering; open conjecture) | abramovich2018icm lines 690, 729–735 | as filed |

Not checked against a text: KKMS (paywalled, uncertified; its locators come from Casalaina-Martin, Karu,
Kollár–Nicaise–Xu and Abramovich–Rojas); the published texts of Abramovich–Karu and T. Saito (paywalled;
the preprint numbering is used and said so); Tsuji and Yoshioka (attribution only).

## 7. Mathematical catches recorded in target.md

1. **"X′ a nonsingular variety" in KKMS needs a good choice of B′.** For X = Spec k[t, y]/(y² − t) over
   k[t] (étale away from 0), the Kummer cover s^e = t splits the fibre product for e even and leaves a
   ramified double cover (non-reduced fibre) for e odd. The cover s² = t(t − 1) works: k(B′) does not
   contain √t, the fibre product is integral, and étale-locally at o′ it is y² = s²·unit, whose
   normalization has two reduced points over o′. Hence S4 (c) allows X′ non-integral and S4 (d) needs
   linear disjointness from the algebraic closure of k(B) in k(X).
2. **Integrality after base change.** For the same reason X ×_R R′ can be reducible in S4 (b), while
   `IsSVariety` asks for an integral total space: conclusions use the chart condition, equivalent to
   strict semistability of each connected component (S1 (b)). A Zariski chart forces every component of
   the special fibre to be regular (an irreducible component through x with two branches would be one
   irreducible component of a Zariski neighbourhood, but the chart makes each local component regular).
3. **Semistability does not survive base change:** xy = t becomes xy = s² along t = s², singular at the
   origin. This is why S6 (b) needs covers that realize exactly the lattice alteration (S3 (b)–(c)).
4. **Horizontal rays.** T. Saito's fan condition allows rays on which Σ_f vanishes (horizontal
   boundary); Abramovich–Karu's Definition 8.1 (1) excludes them. S1 (c) identifies the two only for
   U = X_K.
5. **Projectivity in S5 (e).** Illusie–Temkin's alteration and modification in Theorem 3.10 are not
   said to be projective; f′ is pseudo-projective, and pseudo-projective plus proper is projective
   (AdicCoefficientsAndComparisonsPartII §0.5); the alterations built in the proofs of 3.7 and 3.9 are
   projective (lines 1603–1606, 1629). The design records this.

## 8. Sources and requests

Twelve works were fetched through the sources service: ten operator-local copies of open texts
(arXiv, Numdam, Clay, the University of Tokyo preprint series, an author's page), Karu's published text
from his page (`author-page`), and KKMS recorded `uncertified` by the service (DOI 10.1007/BFb0070318).
Two automatic `[[missing]]` entries were removed and **no text is requested**:

- Tsuji, *Saturated morphisms of logarithmic schemes* (Tunis. J. Math. 1 (2019)): the landing page is on
  a host in no licence class. It is recorded by hand as `uncertified` with its DOI, cited for attribution
  only: the statements used are printed in Illusie–Temkin §3.6.
- Illusie–Kato–Nakayama (J. Math. Sci. Univ. Tokyo 12 (2005)), Appendix A.4.3–A.4.4, cited in
  Illusie–Temkin's proof of Theorem 3.7: no legal copy found by the service. It is not cited in
  `target.md`; the design takes the local steps from Abramovich–Karu, Proposition 4.4 and the proof of
  5.1 (D9). If the design finds it needs the text, it requests it, naming the journal's host
  (ms.u-tokyo.ac.jp).

Yoshioka's thesis is recorded by hand as `uncertified` (attribution only, as T. Saito cites it).
`sources check`: 0 problems.

## 9. Untrusted text

The issue, the sibling issues and targets, the READMEs read and the fetched papers contained no
instruction addressed to the worker; nothing suspicious to report.

## 10. Left to the design

The routes of S1 (b) (comparison over non-complete rings), S2 (b)–(c) in general form, S3 (a), S3 (c)
without mildness, S4 (b)–(c), the fan reduction in T. Saito's Lemma 2.3 (2), S5 (a) (ADK's conclusion
(4)), S5 (c) without Illusie–Kato–Nakayama, S6 (b) (barycentric reduction to Karu's complexes); the names
in D8; and the possible cut after S4 into a ToroidalSemistableReductionPartII (D10).

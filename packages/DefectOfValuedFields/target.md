Verdict: design
Name: DefectOfValuedFields
Base: none
Owner: none

## Scope

The roadmap develops the defect of finite and algebraic extensions of valued fields for arbitrary
Krull valuations (any height, any value group, the trivial valuation included), and the classes of
fields and extensions in which the defect vanishes or can be controlled. Carriers are those of
LocalFieldsRamificationPartII (Conventions): a valued field is a field `K` with a Mathlib
`ValuationSubring K`, written `V`; `Γ_K` is the group of units of `ValuationSubring.ValueGroup`;
`κ_K` is `IsLocalRing.ResidueField V`; `p = ringExpChar κ_K` (so `p = 1` in residue characteristic
zero); an extension `(L, W)/(K, V)` has `W.comap (algebraMap K L) = V`; henselian means
`HenselianLocalRing V`; `Kʰ ⊆ Kᵘ ⊆ Kᵗ ⊆ Kˢ ⊆ Kᵃ` and the unramified, tame, henselian (unibranched)
and purely wild extensions are those of LocalFieldsRamificationPartII §§1.3, 2.2–2.6.

**Owned here.**

- *Layer 0, the defect.* The defect `d(W/V) = [L_Wʰ : Kʰ]/(e·f)` of an algebraic extension whose
  henselized degree is finite (with `e = [Γ_L : Γ_K]`, `f = [κ_L : κ_K]`); the fundamental inequality
  `Σ eᵢfᵢ ≤ [L : K]` over the prolongations; Ostrowski's lemma (`d` is a power of `p`) and the
  resulting degree formula `[L : K] = Σ dᵢeᵢfᵢ`; multiplicativity in towers; valuation bases and the
  equality `[L : K] = e·f`; behaviour under coarsening, immediate base change and tame lifting; the
  reduction of the defect to towers of normal extensions of degree `p` over `Kᵗ`.
- *Layer 1, defectless fields.* Defectless, separably defectless and inseparably defectless fields,
  with no henselian hypothesis, as the single predicate of which the stability of analytic fields
  (AdicCoefficientsAndComparisonsPartII §5.2a) is the instance on complete height-one fields; the
  comparison with §5.2a is proved here. Permanence: residue characteristic zero and trivial
  valuations, the henselization criterion, finite extensions, tame lifting, composition of
  valuations, maximal fields, discrete valuation rings, algebraic maximality, immediate extensions,
  inseparable defect and finite `p`-degree.
- *Layer 2, tame fields and defect.* The dictionary between the tame fields of the defect literature
  (henselian, every algebraic extension tame) and `IsTameField`/`IsSeparablyTameField` of
  LocalFieldsRamificationPartII §2.7; tame fields are defectless; Kuhlmann's characterization of
  henselian tame and separably tame fields by algebraic maximality, `p`-divisibility of `Γ_K` and
  perfection of `κ_K`; relative algebraic closure in tame fields; roughly tame fields and the
  Rzepka–Szewczyk theorem; separably tame hulls.
- *Layer 3, distances and immediate extensions.* The cut-valued distance `dist(z, K)`, the sets
  `v(z − K)` and the relation `z ∼_K y` with their calculus (the target's prerequisite P2, owned here,
  see below); separable-algebraically maximal fields and their henselianity (the target's P3, owned
  here); immediate extensions in the language of distances; the polynomial criteria for algebraic and
  separable-algebraic maximality; approximation of elements of the henselization; invariance of
  degree, defect and distance under henselization and tame lifting.
- *Layer 4, defect extensions of prime degree.* Roots of `Xᵖ − X − a`; Artin–Schreier defect
  extensions and their classification into dependent and independent defect (idempotent distance);
  the passage from immediate purely inseparable to dependent Artin–Schreier defect extensions; the
  completion and the completion defect; the unified treatment of Galois defect extensions of degree
  `p` in equal and mixed characteristic through the ramification set `Σ_E` and its distance; the
  Kähler-differential criterion for independent defect.
- *Layer 5, independent defect fields.* Their definition, the characteristic-`p` criterion by
  immediate purely inseparable extensions, the definition of a deeply ramified valued field by the
  vanishing of the differentials of `Vˢ` over `V` (Gabber–Ramero's definition, for arbitrary Krull
  valuations), and the theorem that every Galois defect extension of prime degree of a deeply
  ramified field has independent defect. Only these: the general theory of deeply ramified,
  semitame and roughly deeply ramified fields is left to a planned roadmap, which will import the
  definitions from here.
- *Layer 6, valued function fields without transcendence defect.* The generalized stability theorem
  and its separable and inseparable forms, its corollaries after finite base extension, the defect
  of a subhenselian function field, and inertial generation (elimination of ramification).
- *Layer 7, henselian rationality* of immediate function fields over tame and separably tame fields,
  the descent statement and the statement after finite base extension.
- *Layer 8, defect and integral closures.* Finiteness (and freeness) of the integral closure of `V`
  in a finite extension, and essential finite generation and presentation of `W` over `V`, in terms
  of defect, ramification index and initial index; the instances for discrete valuation rings
  (`TauCeti.Ring.IsJapanese` exactly for defectless fields) and for divisible value groups.

**Prerequisites owned by other roadmaps (amendments the design records as gaps of their owners and
does not restate as its own targets).**

- LocalFieldsRamificationPartII §5.3 (P1, shared with LocalUniformization): extensions without
  transcendence defect, standard valuation transcendence bases, the full independence theorem in the
  equality case, finite generation of `Γ_F/Γ_K` and `κ_F/κ_K` for function fields without
  transcendence defect, and stability of the equality case under composition.
- LocalFieldsRamificationPartII §3.5 (P4): value group and residue field of maximal (separable)
  purely wild extensions of a henselian field with `p > 1`.
- LocalFieldsRamificationPartII §1.1 (P7): the value-group index `e(W/V)` of a prolongation, compared
  with `TauCeti.ramificationIndex`, `TauCeti.Place.ramificationIdx` and the indices of AbhyankarLemma
  §0.1.
- PadicDifferentialEquationsAndRigidCohomology §RD.0.47 (P5): valuation bases for Krull-valued field
  extensions, as the general form of the normed predicate there.
- PadicallyClosedFields §0.3 (P6): the initial index of an inclusion of ordered abelian groups of
  finite index, of which the index there (parts inside the convex subgroup generated by `v(p)`) is a
  case.
- NewtonPolygons Layer 1, which plans `Valuation.addValValueGroup`: the identification of its value
  group with `Γ_K`, the order convention, and compatibility with extensions of valued fields. Shared
  with LocalUniformization.

P2 (distances) and P3 (separable-algebraically maximal fields) are owned here rather than requested
from AxKochenErshov: no roadmap defines them, AxKochenErshov never uses them, and they are the
working apparatus of Layers 3–4. If the AxKochenErshov §§2.1, 2.3 owner later wants them, the
direction of supply is preserved by moving them upstream then, not by a second definition.

**Not owned here.** Henselization, prolongations, the ramification tower, the extension classes,
`IsTameField` with its permanence under algebraic extensions, the Kuhlmann–Pank–Roquette splitting
and the Abhyankar inequality (LocalFieldsRamificationPartII); pseudo-Cauchy sequences, Kaplansky's
theorems, maximal and algebraically maximal fields, Hahn fields and the coarsening `V[1/p]`
(AxKochenErshov §§2.1–2.3, §5.6); Artin–Schreier and Artin–Schreier–Witt theory as field theory
(`TauCeti.ArtinSchreier`, FunctionFieldArithmetic §3.1) and Kummer theory (Mathlib); the analytic
stability of §5.2a and the uniformization of one-dimensional analytic fields
(AdicCoefficientsAndComparisonsPartII §§5.2a–5.2b); weak stability and the stability of the
fraction field of a Tate algebra (Gruson's Théorème 3) and the Grauert–Remmert finiteness theorem
(RigidAnalyticGeometry §0.2); Epp's elimination of wild ramification for complete traits
(EtaleDualityAndPerverseSheavesPartII §1.3); local uniformization (LocalUniformization, a consumer);
the general theory of deeply ramified fields (a planned roadmap); additive polynomials
(AdditivePolynomialsAndWoundUnipotentGroups, a target on the board); the model theory of tame and
extremal fields, uniqueness of maximal immediate extensions in positive residue characteristic,
Kaplansky's hypothesis A, key polynomials, higher ramification groups of general valuation rings,
the vector space defect, genus inequalities for constant reductions, and finiteness of normalizations
of finitely generated algebras over valuation rings. No open problem (in particular Kuhlmann's
problem (HR) on weakening "tame" to "henselian and perfect") is a target.

## Final targets

Notation as in Scope. All locators are to the arXiv numbering recorded in `sources.toml`; where a
journal numbering differs the manifest says so.

1. **Ostrowski's defect formula** (Layer 0). Let `L/K` be finite and `W₁, …, W_g` the distinct
   prolongations of `V` to `L`. Each `d(Wᵢ/V)` is a positive power of `p` (so `d = 1` if `p = 1`),
   and `[L : K] = Σᵢ d(Wᵢ/V)·e(Wᵢ/V)·f(Wᵢ/V)`; in particular `Σᵢ e(Wᵢ/V)·f(Wᵢ/V) ≤ [L : K]`.
   Kuhlmann–Naseem (KN) (9), (10) and §§2.2–2.3; Kuhlmann, *The defect* (K11) (1.2), (2.1) and the proof
   after Lemma 4.17; Endler, *Valuation theory* (17.5) (uncertified); Ostrowski 1935 (uncertified).
   Defect convention: KN §2.3, Temkin (T13) Remark 2.1.1, Datta (D23) Definition 4.8.
   *Check:* for `s ∈ 𝔽_p((t))` transcendental over `𝔽_p(t)` and the `t`-adic valuation,
   `𝔽_p(t, s)/𝔽_p(t, sᵖ)` is unibranched with `e = f = 1` and `d = p` (K11 Example 3.1).
2. **Defectless fields and the henselization** (Layer 1). `(K, V)` is a defectless field exactly when
   `Kʰ` is, and likewise for separably and for inseparably defectless; every field of residue
   characteristic zero and every trivially valued field is defectless; finite extensions of a
   defectless field are defectless at every prolongation, with the converse of K10a Corollary 2.2.
   Kuhlmann 2010, Illinois (K10a) Theorem 1.1, Corollary 2.2; Kuhlmann 2010, TAMS (K10b) Theorem
   2.14, Corollary 2.15, Corollary 2.12; complete written proof: Kuhlmann's book draft (Kbook)
   Theorem 11.12; separable case: Endler Theorem 18.2 (uncertified).
3. **Defectless and algebraically maximal** (Layer 1). A henselian defectless field is algebraically
   maximal (Knaf–Kuhlmann 2005 (KK05) Corollary 3.3); `(K, V)` is henselian and defectless exactly
   when every finite defectless extension of it is algebraically maximal (K10a Corollary 2.10). In
   characteristic `p > 0`, `(K, V)` is henselian and defectless exactly when it is
   separable-algebraically maximal and inseparably defectless (K10a Theorem 1.2); with `[K : Kᵖ]`
   finite, inseparably defectless is equivalent to `[K : Kᵖ] = [Γ_K : pΓ_K]·[κ_K : κ_Kᵖ]` and to every
   immediate extension being separable (K10a Theorem 3.5). *Check:* there are complete height-one
   fields that are not defectless (K11 Theorem 3.16) and algebraically maximal fields that are not
   inseparably defectless (K11 Theorem 3.26).
4. **Tame fields** (Layer 2). For henselian `(K, V)` the following are equivalent: `IsTameField V`;
   `K` has no nontrivial purely wild algebraic extension; `K` is algebraically maximal, `Γ_K` is
   `p`-divisible and `κ_K` is perfect; and a henselian tame field is defectless (Kuhlmann 2016 (K16)
   Theorem 3.2, Lemma 3.1). For a nontrivially valued henselian `(K, V)`, `K` is roughly tame exactly
   when every algebraic extension of `K` is a defectless field, and if `K` has equal characteristic or
   is of mixed characteristic and height one, `K` is tame exactly when every algebraic extension is a
   defectless field (Rzepka–Szewczyk (RS) Theorems 1.1, 4.14; Proposition 4.5 for the description of
   roughly tame by `(Γ_K)_{vp}`, `κ_K` and defectlessness). The nontriviality hypothesis is necessary:
   a trivially valued imperfect field of characteristic `p` has only defectless algebraic extensions
   but is not roughly tame. *Check:* RS Example 4.1 (mixed characteristic, height two, roughly tame,
   not tame).
5. **Immediate extensions and distances** (Layer 3). If `L/K` is immediate and `z ∈ L ∖ K`, then
   `v(z − K) ⊆ Γ_K`, it has no largest element, and `v(z) < dist(z, K)` (K10a Theorem 2.19;
   Kuhlmann–Rzepka (KR23) Theorem 2.7). `K` is algebraically maximal exactly when it is extremal for
   every polynomial in one variable, and separable-algebraically maximal exactly when it is extremal
   for every separable one (K10a Theorems 1.4, 1.6, 1.8). For `a ∈ Kʰ ∖ K`, `v(a − K)` contains and is
   cofinal in a coset of a nontrivial convex subgroup of `Γ_K` (Kuhlmann 2011 (K11b) Theorem 1.1).
6. **Classification of defect extensions of degree `p`** (Layer 4; `p > 1`). In characteristic `p`,
   an Artin–Schreier defect extension is independent exactly when its distance `δ` satisfies
   `δ = pδ` (K10a Proposition 4.2), exactly when `δ = H⁻` for a proper convex subgroup `H` of `Γ_K`
   (KR23 Propositions 3.7, 3.9); `K` has no dependent Artin–Schreier defect extension exactly when
   every immediate purely inseparable extension of `K` lies in its completion (K10a Corollary 4.7
   with Theorem 4.6 b) for the converse). For a Galois defect extension `E = L/K` of degree `p`, with
   `K` containing a primitive `p`-th root of unity when `char K = 0`: the set `Σ_E` does not depend on
   the generator, `dist E ≤ 0⁻`, and `E` has independent defect exactly when `Ω_{W/V} = 0`, exactly when
   `I_Eᵖ = I_E` for the ramification ideal `I_E`, with `Ω_{W/V} ≅ I_E/I_Eᵖ` in general (KR23 Theorems
   3.4, 3.5, Proposition 3.7; Cutkosky–Kuhlmann–Rzepka (CKR) Theorems 1.2, 1.4).
7. **Deeply ramified fields** (Layer 5). Every Galois defect extension of prime degree of a deeply
   ramified field has independent defect (CKR Theorem 1.3, from KR23 Theorem 1.10(1)); in equal
   characteristic `p`, `K` is an independent defect field exactly when every immediate purely
   inseparable extension of `K` lies in its completion (KR23 Proposition 1.14(2)).
8. **Generalized stability theorem** (Layer 6). Let `(F, W)/(K, V)` be a valued function field
   without transcendence defect. If `(K, V)` is a defectless field, so is `(F, W)`; the same holds for
   inseparably defectless; and for separably defectless when `Γ_K` is cofinal in `Γ_F` (K10b Theorem
   1.1; KK05 Theorem 3.1). *Check:* `𝔽_p(t, s)/𝔽_p` of target 1 shows the hypothesis
   "without transcendence defect" cannot be dropped.
9. **Inertial generation** (Layer 6). If `(K, V)` is a defectless field and `(F, W)/(K, V)` is a valued
   function field without transcendence defect with `κ_F/κ_K` separable and `Γ_F/Γ_K` torsion-free,
   there is a standard valuation transcendence basis `T = {x₁, …, x_ρ, y₁, …, y_τ}` with
   `Γ_F = Γ_K ⊕ ⊕ᵢ ℤ·v(xᵢ)` and residues of the `yⱼ` a separating transcendence basis of `κ_F/κ_K`, and
   for every such `T` the extension `Fʰ/K(T)ʰ` is unramified (K10b Theorem 1.3; KK05 Theorem 3.4).
   For an arbitrary valued function field without transcendence defect, with no hypothesis on
   `(K, V)`, `κ_F/κ_K` or `Γ_F/Γ_K`, there are a finite `L₀/K` and a standard valuation
   transcendence basis `T` of `L₀.F/L₀` such that `(L.F)ʰ/L(T)ʰ` is unramified for every algebraic
   `L ⊇ L₀` (K10b Corollary 1.4).
10. **Henselian rationality** (Layer 7). Let `(K, V)` be henselian and tame (respectively henselian
    and separably tame) and `(F, W)/(K, V)` an immediate function field (respectively with `F/K`
    separable). If `trdeg(F/K) = 1` there is `x ∈ F` with `F ⊆ K(x)ʰ`; in general, inside every
    immediate (separable) extension of `F` that is henselian and (separably) tame, which exists, some
    finite immediate (separable) extension `F₁` of `F` is henselian rational over `K` (Kuhlmann 2019
    (K19) Theorems 1.2, 1.3, Proposition 1.5). For a valued function field of transcendence degree
    one with `Γ_F/Γ_K` torsion and `κ_F/κ_K` algebraic, `F.L/L` is henselian rational for some finite
    `L/K` (K19 Theorem 1.6).
11. **Integral closures** (Layer 8). For a finite extension `L/K` with prolongations `Wᵢ`, the
    integral closure of `V` in `L` is a finite (then free) `V`-module exactly when `K` is defectless
    in `L` and `ε(Wᵢ/V) = e(Wᵢ/V)` for all `i` (Cutkosky–Novacoski (CN) Theorem 2.1, which is Endler
    Theorem 18.6, uncertified); for a single prolongation `W`, the following are equivalent: `W` is
    essentially of finite type over `V`; essentially of finite presentation; `d(W/V) = 1` and
    `ε(W/V) = e(W/V)`; `Wʰ` is essentially of finite type over `Vʰ`; `Wʰ` is module-finite over `Vʰ`
    (D23 Theorem 1.2; necessity of the third condition is CN Theorem 4.1). *Check:* a discrete
    valuation ring is Japanese exactly when its fraction field is a defectless field.

## Suppliers

All on main (none is an open pull request; no open pull request changes LocalFieldsRamificationPartII
or AxKochenErshov).

- **LocalFieldsRamificationPartII**: Conventions; §1.1 (normalization, prolongations), §§1.2–1.3
  (henselization of a valued field), §1.4 (`L ⊗_K Kʰ ≅ ∏ L_wʰ`, which gives target 1 with
  `e·f ≤ [L : K]`), §2.1 (étale criterion), §2.2 (the tower; `Gal(Kˢ/Kᵗ)` pro-`p`), §§2.3–2.6 (the
  extension classes; the degree formula for finite tame extensions of henselian fields in §2.4;
  unibranched = henselian extension in §2.5), §2.7 (`IsTameField`, `IsSeparablyTameField`), §3.2 and
  §3.5 (maximal purely wild extensions, Kuhlmann–Pank–Roquette), §4.1 (height one), §§5.1–5.3
  (composition, coarsening, height, the Abhyankar inequality). Amendments P1, P4, P7.
- **AxKochenErshov**: Layer 1 (`[κ_L : κ_K]·[Γ_L : Γ_K] ≤ [L : K]`), §§2.1–2.3 (pseudo-Cauchy
  sequences, Kaplansky, maximal and algebraically maximal fields, Hahn fields), §5.6 (coarsening by
  the convex subgroup generated by `v(p)`).
- **AbhyankarLemma** §0.1 (the degree formula for finite separable extensions of the fraction field
  of a discrete valuation ring, through Mathlib's `Ideal.sum_ramification_inertia`).
- **AdicCoefficientsAndComparisonsPartII** §5.2a (stability of analytic fields, compared here) and
  §5.2b (neighbouring statements, not restated).
- **PadicallyClosedFields** §0.2 (the name *core field*), §0.3 (initial index; amendment P6).
- **PadicDifferentialEquationsAndRigidCohomology** §RD.0.47 (valuation bases; amendment P5).
- **ClassicalAdicEtaleCohomology** §5.3 (Gauss valuation of radius one; the instance of target 8 for
  rational function fields).
- **FunctionFieldArithmetic** §3.1 with the library's `TauCeti.ArtinSchreier`.
- **NewtonPolygons** Layer 1 (`Valuation.addValValueGroup`; the comparison amendment).
- **RigidAnalyticGeometry** §8.2 step (iii) (conjugacy of prolongations) and §0.2 (weak stability, a
  different notion, named only to separate it).
- **Libraries**: Mathlib `ValuationSubring`, `ValuationSubring.ValueGroup`, `HenselianLocalRing`,
  `Ideal.inertiaDeg`, `Ideal.sum_ramification_inertia`, `Algebra.IsIntegral.finite`,
  `integralClosure`, `Valued.extensionValuation`, `PerfectClosure`, `KaehlerDifferential`,
  `HahnSeries`; Tau Ceti `TauCeti.Henselization.algebra`, `TauCeti.ConvexSubgroup`,
  `Valuation.coarsenByUnits`, `Valuation.addValValueGroup`, `TauCeti.Ring.IsJapanese`,
  `TauCeti.ArtinSchreier`. None of them defines a defect, a defectless field, an immediate extension
  or a distance.

## Consumers

- **LocalUniformization** (target #26494 on the board): the dictionary of the opening, (1.1), (1.2),
  (1.3), (2.7), the opening of Layer 6, (6.1), (6.5)(a)–(c), (7.3)(a); it leaves the defect, the
  stability theorem, inertial generation, henselian rationality and tame hulls to this roadmap.
- A planned roadmap on deeply ramified, semitame and roughly deeply ramified fields (Kuhlmann–Rzepka
  Theorems 1.2–1.10): Layers 4–5.
- Roadmaps on the model theory of valued fields of positive residue characteristic (tame fields,
  algebraically maximal Kaplansky fields): Layers 1–3.
- Roadmaps on models over valuation rings (finiteness of integral closures, essential finite
  generation): Layer 8.
- Instances on main, which cannot import a later roadmap and are compared here as checks: the
  analytic stability of AdicCoefficientsAndComparisonsPartII §5.2a, the defectless hypotheses on
  discrete valuations in EtaleCohomologyFoundations §F.0.A1 and K2SymbolsBrauer §10.27 (finite
  integral closure equals `Σ e_w f_w = [E : F]`).

## Sources

All texts below are held by the operator and were read from that copy (licence class
`operator-local`, status certified in `sources.toml`); each is also openly available on arXiv,
Numdam or the author's page.

- **K10a** Kuhlmann, *A classification of Artin–Schreier defect extensions and characterizations of
  defectless fields*, Illinois J. Math. 54 (2010); arXiv:1003.5639 (v1 numbering). Theorems 1.1,
  1.2, 1.4, 1.6, 1.8, 1.11; Corollaries 2.2, 2.6, 2.10; Lemmas 2.3–2.5, 2.9; Proposition 2.8;
  §2.3 with Lemmas 2.16, 2.17, 2.21, Theorem 2.19, Corollary 2.20; Lemmas 2.26–2.28, 2.31,
  Corollary 2.30; Lemma 3.1, Theorem 3.5; §4 (Lemma 4.1, Propositions 4.2, 4.4, 4.5, Theorem 4.6,
  Corollary 4.7, Lemmas 4.8, 4.10, 4.16, Proposition 4.14, Examples 4.17–4.20); Theorems 5.1, 5.2.
  The author's versions of 7.1.2011 and 24.2.2020 (operator-local, same manifest key) carry the
  corrected Lemmas 2.27 and 2.31 and the journal numbering of §4 (one lower from Proposition 4.4).
- **K19c** Kuhlmann, correction to K10a, Illinois J. Math. 63 (2019); arXiv:1812.01836. Lemma 3.1.
- **K10b** Kuhlmann, *Elimination of ramification I*, Trans. AMS 362 (2010); arXiv:1003.5678.
  Theorems 1.1, 1.3, Corollaries 1.2, 1.4; Lemmas 2.5, 2.8, 2.17; Corollaries 2.6, 2.12, 2.15;
  Theorem 2.14.
- **K11** Kuhlmann, *The defect* (2011); arXiv:1004.2135. (1.2), (2.1), Example 3.1, Theorems 3.3,
  3.16, 3.26, Lemma 4.17, Theorem 6.1, §6.
- **K11b** Kuhlmann, *Approximation of elements in henselizations*, Manuscripta Math. 136 (2011);
  arXiv:1003.5674. Theorems 1.1, 1.2.
- **K16** Kuhlmann, *The algebra and model theory of tame valued fields*, J. reine angew. Math. 719
  (2016); arXiv:1304.0194. Lemmas 2.17, 3.1, 3.7, Theorems 2.18, 2.22, 3.2, 3.10, Corollary 3.4.
- **K19** Kuhlmann, *Elimination of ramification II: henselian rationality*, Israel J. Math. 234
  (2019); arXiv:1701.05508. Theorems 1.2–1.4, 1.6, 2.2, 2.3, Proposition 1.5, §5.6.
- **KR23** Kuhlmann–Rzepka, *The valuation theory of deeply ramified fields and its connection with
  defect extensions*, Trans. AMS 376 (2023); arXiv:1811.04396. Proposition 1.14, Theorem 1.10(1),
  Lemmas 2.2–2.5, 2.9, 2.14, Theorem 2.7, Proposition 2.13, Corollary 2.15, Theorems 3.4, 3.5,
  Propositions 3.7–3.9.
- **CKR** Cutkosky–Kuhlmann–Rzepka, Math. Nachr. 298 (2025); arXiv:2305.10022. Condition (8),
  Theorems 1.2–1.4.
- **KK05** Knaf–Kuhlmann, Ann. Sci. ÉNS 38 (2005); arXiv:math/0304159 (same numbers as the Numdam
  text). Theorem 3.1, Lemma 3.2, Corollary 3.3, Theorem 3.4.
- **KK09** Knaf–Kuhlmann, Adv. Math. 221 (2009); arXiv:math/0702856. §2.3, Proposition 2.14,
  Theorem 3.8.
- **KN** Kuhlmann–Naseem, EMS Series of Congress Reports (2014); arXiv:1304.0198. (9), (10), (20),
  (21), Propositions 1.1, 1.2, Theorems 1.3–1.5, Lemmas 2.5, 2.7, 2.9–2.11, §2.3.
- **BCK** Cubides Kovacsics–Kuhlmann–Blaszczok, J. Algebra 555 (2020); arXiv:1803.09821.
  Definition 1.1, Proposition 3.1.
- **RS** Rzepka–Szewczyk, J. Algebra 630 (2023); arXiv:2209.03308. Theorems 1.1, 1.2, 4.14,
  Lemmas 2.10, 4.3, Propositions 2.5, 4.2, 4.5, Corollary 4.6, Example 4.1.
- **CN** Cutkosky–Novacoski, Math. Nachr. 294 (2021); arXiv:1907.01859. §1, Theorems 2.1, 4.1.
- **D23** Datta, Math. Nachr. 296 (2023); arXiv:2101.08337. Theorem 1.2, Definition 4.8.
- **GR03** Gabber–Ramero, *Almost ring theory*, LNM 1800; arXiv:math/0201175. Definition 6.6.1.
- **G68** Gruson, Ann. Sci. ÉNS (4) 1 (1968) (Numdam). §II.2 (stable valued fields).
- **T13** Temkin, *Inseparable local uniformization*, J. Algebra 373 (2013); arXiv:0804.1554. §2.1,
  Remark 2.1.1.
- **Kbook** Kuhlmann, *Valuation theory*, book draft, Chapter 11 (author's page, 2011; unpublished).
  Theorem 11.12, only for target 2.
- **Uncertified, cited by locator without the text** (paywalled or unavailable; recorded in
  `sources.toml`, not requested): Endler, *Valuation theory* (1972), (17.5), Theorems 18.2, 18.6;
  Ostrowski, Math. Z. 39 (1935) (the lemma of Ostrowski); Zariski–Samuel, *Commutative algebra II*,
  Ch. VI, Corollary to Theorem 25; Bourbaki, *Algèbre commutative* VI §8 no. 5, Théorème 2; Warner,
  *Topological fields*, Theorem 31.21; Delon, thèse (Paris VII, 1981).

No text is missing: `needs-references.toml` is not written.

## Risks

- **An unpublished proof under a central theorem.** Target 2 (the henselization criterion) has a
  complete written proof only in Kuhlmann's book draft (Kbook Theorem 11.12); the published sources
  refer to it or to Endler Theorem 18.2 (separable case, uncertified). Layer 1 (1.4), (6.1), (6.5)
  and through them Layers 6–8 and LocalUniformization rest on it. The design must check the draft's
  proof before relying on it, and say so.
- **Errata the filer found, to re-verify.** The target reports corrections against the printed
  statements of K10a Lemma 2.17(1), KR23 Lemma 2.2(1) and Theorem 3.4, KN Proposition 1.1, and the
  wording of K10a Lemmas 2.27 and 2.31 (the arXiv v1 wording of Lemma 2.27, "if `v(a) ≥ 0` then
  `v(ϑ) = v(a)`", is false for `ϑ ≡ 1` modulo the maximal ideal; the author's 2011 and 2020 versions
  state it for `v(ϑ) > 0`). It also lists items "to be established before design": the prolongation
  count of (4.1) in characteristic 0, the passage from `K` to `K(ζ_p)` in CKR Theorem 1.3, the
  dictionary with LocalFieldsRamificationPartII, the trivially valued case of (2.7), and the
  identification of AbhyankarLemma §0.1's indices with `e(W/V)`. Each needs a proof sketch in the
  design or a restricted statement.
- **Six amendments to roadmaps on main.** P1, P4, P7 (LocalFieldsRamificationPartII), P5
  (PadicDifferentialEquationsAndRigidCohomology), P6 (PadicallyClosedFields) and the
  `addValValueGroup` comparison (NewtonPolygons) must land as revisions of their owners. Until they
  do, the design cites them as gaps of those owners; Layer 6 (P1) and (2.7) (P4) cannot be closed
  without them. P1 is shared with LocalUniformization, so the two designs must cite one statement.
- **Henselization in Lean.** The defect is defined through `Kʰ` (LocalFieldsRamificationPartII
  §1.3), which is planned but not yet a valued field in the pinned libraries; `Suggested.lean` will
  have to state defectlessness through the equality `Σ eᵢfᵢ = [L : K]` over the finitely many
  prolongations (equivalent by target 1) rather than through `d`.
- **Foundations not in Mathlib.** Cuts of ordered abelian groups and their divisible hulls, rational
  rank of a quotient of value groups, the initial index, and Kähler differentials of non-noetherian
  valuation ring extensions are thin in Mathlib; none is far above it.
- **Size.** Nine layers and twenty-one sources. A design may keep Layers 0–5 (algebraic extensions)
  and Layers 6–8 (function fields and integral closures) as two halves of one build; LocalUniformization
  needs (6.1), (6.5) and (7.3)(a), so a split must not delay them.

Verdict: design
Name: AdditivePolynomialsAndWoundUnipotentGroups
Base: none
Owner: none

## Scope

The roadmap owns two linked theories in characteristic `p > 0`.

1. **The algebra of additive polynomials.** It covers polynomials satisfying the additive identity
   (p-polynomials) over commutative rings in which `p = 0`, and the twisted polynomial rings `R{F}`
   and `R{τ}` (`τ·c = c^q·τ`, `q = p^r`) that compose them. Both rings are carried by Mathlib
   `SkewPolynomial R` with the action `RingHom.powersMulSemiringAction (iterateFrobenius R p r)`,
   which Tau Ceti identifies with `OreExtension` through `skewPolynomialEquiv`. The roadmap
   identifies these rings with endomorphism rings of `𝔾_a` and with matrices of homomorphisms
   `𝔾_a^n → 𝔾_a^m`. It also covers division with remainder, modules over `k{F}`, the
   correspondence between roots and right divisors in `L{τ}`, and Russell's ring `k[[F]]` read
   through the additive formal power series that the library already has.
2. **Unipotent groups over an arbitrary field `k` of characteristic `p`**, in particular an
   imperfect one: the structure theory of Rosenlicht and Tits as presented by Oesterlé and by
   Conrad. This covers:
   - vector groups and their subgroup schemes, with the equivalence between elementary unipotent
     groups and finitely generated `k{F}`-modules;
   - groups with property (S), the k-split unipotent groups;
   - groups with property (W), the k-wound unipotent groups: the commutative p-torsion case,
     hypersurface models with the principal-part test, and Russell's forms of `𝔾_a`;
   - the cckp-kernel, Tits' wound criterion, the largest split subgroup `G_split` with its wound
     quotient, and the radical `R_us,k`;
   - actions of tori;
   - the structure theorem for smooth connected solvable groups over arbitrary fields (Conrad §5);
   - compactness of the rational points over local fields of characteristic `p`.

Carriers are those of the filed statement: a k-group is a `TauCeti.FiniteTypeCommHopfAlgCat`,
read through the three models of ReductiveGroups ('Conventions', 'Three synchronized models', and
Layer 0). Smooth, connected, commutative and unipotent are separate named hypotheses. Unipotent
means the comodule notion of ReductiveGroups Layer 5. `𝔾_a` is `TauCeti.AdditiveGroup`. (S) and
(W) are the two properties defined in the filed statement:
- (S): a normal series down to `1` whose successive quotients are isomorphic to `𝔾_a`;
- (W): every k-morphism `A¹ → U` is constant, i.e. `U(k[x]) = U(k)`.

The statements below and the README's give the hypotheses on each group in full.

**Not owned here** (imported, or left to another owner):
- The definitions and general theory of unipotent and solvable groups, the unipotent radical,
  tori, and the embedding in `U_n`: ReductiveGroups Layers 4 and 5 and 'Native unipotent
  radical'.
- The characteristic-zero theory (exponential, BCH, every unipotent group split):
  ReductiveGroups Layer 5P and AnabelianGeometryAndNonabelianChabauty, Layer 2, 'Unipotent groups
  and their homogeneous quotients in characteristic zero'.
- Pseudo-reductive groups and the consequences of this theory for them (Conrad, Prop. 5.10,
  Cor. 5.12–5.13, Prop. 5.14): ReductiveGroups Layer 9D, as a consumer.
- The power series satisfying the additive identity and formal group homomorphisms:
  BordismFormalGroups §§1.1, 1.4 and the library.
- Artin–Schreier(–Witt) field theory: FunctionFieldArithmetic §3.1 and the library files on
  additive polynomials of finite subgroups.
- p-bases: DerivedDeRhamCohomology §0.23.
- Drinfeld and Anderson modules: DrinfeldModulesAndTModulesPartII and FunctionFieldArithmetic,
  as consumers of the `L{τ}` algebra.
- Forms of the affine line that are not groups, and their genus (Russell, Theorem 4.2).
- Commutative unipotent groups not killed by `p`: Witt vector groups and Dieudonné-type
  classifications.
- Tamagawa numbers, adelic points, and finiteness over global function fields (Oesterlé, IV 1.3,
  VI 2.2, VI 3–7). These are not planned anywhere yet: AdelicAlgebraicGroups works over number
  fields and is the natural owner once it covers function fields.
- Néron lft models and boundedness of unipotent groups over discretely valued fields. The filed
  statement names NeronModelsAndSemistableAbelianVarieties as owner, but that roadmap plans only
  lft models of tori and abelian varieties, not of unipotent groups. So these have **no owner**;
  they are simply outside this roadmap.
- Moore determinants: no owner, not treated here.
- Estimates for wound groups over valued fields that are not locally compact.

## Generality (decisions of this triage)

The filed statement is mostly already at the generality of its sources. Three places (G1–G3) are
widened, and the narrower filed forms become Checks. Two (G4–G5) are confirmed as filed.

- **G1 (additive identity over rings).** Over every commutative ring `R` in which `p = 0`, a
  polynomial in `n` variables satisfies `f(x + y) = f(x) + f(y)` exactly when it is a
  p-polynomial. Over a field this is Conrad, Prop. 1.6; in one variable over `𝔽_p`-algebras it is
  Conrad, Exercise U.2(iii). The proof compares coefficients, using that a binomial coefficient
  prime to `p` is a unit in an `𝔽_p`-algebra. Consequently, for any such `R`,
  `Hom_{R-gp}(𝔾_a^n, 𝔾_a^m)` is the set of `m × n` matrices over `R{F}`, with composition
  matching the matrix product. The field form is a Check. The filer's request to settle the
  matrix description before design is met by this derivation; the design writes out the proof.
- **G2 (`𝔽_q`-linear polynomials over `𝔽_q`-algebras).** Poonen §3.1 works over a field `L`
  containing `𝔽_q`. The `𝔽_q`-linear characterisation and the ring isomorphism from `R{τ}` onto
  the `𝔽_q`-linear polynomials under composition hold over every commutative `𝔽_q`-algebra `R`.
  This is the setting of Armana et al., Definition 3.1, and the carrier `SkewPolynomial` allows
  it; the reason is that the nonzero elements of `𝔽_q` are units in `R`. The comparison
  `τ ↦ F^r`, with `R{τ}` the `𝔽_q`-linear part of `R{F}`, is stated at the same generality.
- **G3 (division).** In `R[X; σ]`, for any ring `R` and any ring endomorphism `σ`:
  - right division with remainder holds, with unique quotient and remainder, by every element
    whose leading coefficient is a unit;
  - left division holds by such elements when `σ` is bijective.

  This contains Ore's theorem for division rings (Ore33), Milne 15.48 for `k{F}` (`k` a field), and
  Armana et al. §3.1 for `L{τ}`. Those three statements become Checks. The filer withheld the
  division-ring statement "until verified against the source"; the general statement needs no
  such check, because it is proved by the leading-term induction. It is recorded as derived,
  with the field cases cited.
- **G4 (forms and roots).** These stay over fields, since they need a separable closure.
- **G5 (rational points).** Oesterlé, V 8 (`G(k[[T]]) = G(k((T)))` characterises (W)) holds over
  every field `k` and is the algebraic target. Oesterlé, VI 1 (compactness over a local field of
  characteristic `p`, Mathlib `IsNonarchimedeanLocalField` with `CharP K p`) is its topological
  consequence. Non-locally-compact valued fields stay out of scope.

## Final targets

Notation: `k` is a field of characteristic `p > 0` unless stated otherwise; `k_s` is a separable
closure. Locators are to the versions recorded in `sources.toml`:
- Con15: Conrad, the author's copy of 7 April 2014;
- Oes84: Oesterlé, the Inventiones article (chapter, section, item);
- Rus70: Russell;
- Mil15: Milne, iAG version 2.00, numbering of the notes;
- Ros23: Rosengarten, arXiv numbering;
- ABCLNP26: Armana et al., arXiv;
- Poo22: Poonen, the author's copy.

### Additive polynomials and twisted polynomial rings

1. **Additive identity.** G1 above. Also:
   - over a nonzero `ℚ`-algebra, the one-variable additive polynomials are the `c·x`;
   - if `x^n` (`n > 1`) is additive over a nonzero ring, then `n` is a power of a prime `p` and
     the ring is an `𝔽_p`-algebra.

   (Con15, Prop. 1.6, Def. 1.5, Exercise U.2(i)–(iii); one-variable case from the library's
   `PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero`.)
2. **Endomorphisms of `𝔾_a`.** G1 and G2. In addition, for a field `k` and
   `f = Σ_{i ≤ m} a_i F^i` with `a_m ≠ 0`:
   - the map `𝔾_a → 𝔾_a` has degree `p^m`;
   - it is separable exactly when `a_0 ≠ 0`;
   - the derivative of its polynomial is `a_0`.

   (Mil15, Example 15.40 with formulas (106)–(108); Rus70, §2 opening; Poo22, §3.1.) The design
   fixes in Conventions how the ring order of `R{F}` matches composition of group morphisms, and
   how it matches the Hopf-algebra maps, which compose in the opposite order.
3. **Primitive elements.** For a k-group `G`:
   - `Hom(G, 𝔾_a)` is the set of primitive elements of `O(G)` (Mathlib
     `Bialgebra.IsPrimitiveElem`);
   - it is a left `k{F}`-module with `F·f = f^p`;
   - its formation commutes with every extension of scalars `k → A`.

   (Mil15, formula (107) and the paragraph after Example 15.40; Con15, proof of Prop. 4.1.)
4. **Division and modules.** G3. Further consequences:
   - for a field `k`, the left ideals of `k{F}` are principal, and submodules of finitely
     generated free left modules are free (Mil15, 15.48);
   - for perfect `k`, finitely generated left modules are direct sums of cyclic modules, and
     torsion-free ones are free (Mil15, 15.49);
   - nonzero left ideals of `L{τ}` have unique monic generators (ABCLNP26, §3.1).
5. **Roots and right divisors.** Let `L ⊇ 𝔽_q` be a field. Then `f ↦ ker f ⊂ L_s` is a bijection
   from the elements of `L{τ}` with constant term `1` onto the finite-dimensional
   `Gal(L_s/L)`-stable `𝔽_q`-subspaces of `L_s`, with inverse `V ↦ x·∏_{v ≠ 0}(1 − x/v)`. Under
   it, `f` right-divides `g` exactly when `ker f ⊆ ker g`. (ABCLNP26, Prop. 3.2; the divisibility
   statement is ABCLNP26, Prop. 3.3, which has no published locator, so the design proves it from
   the division theorem.) The monic form is the library's `AddSubgroup.additivePolynomial`.
6. **Russell's `k[[F]]`** (derived; the filer asked for it before design). `Σ a_i F^i ↦ Σ a_i x^(p^i)`
   identifies `k[[F]]` with the additive power-series endomorphisms under addition and
   composition. Its units are the series with `a_0 ≠ 0` (Rus70, §2). This consumes the library's
   `FormalGroupHom`, `FormalGroupHom.toIso` and `FormalGroupIso.isUnit_coeff_one`.

### Vector groups and their subgroup schemes

7. **Elementary unipotent groups (Demazure–Gabriel).**
   - `G ↦ Hom(G, 𝔾_a)` is a contravariant equivalence from k-groups isomorphic to closed
     subgroups of some `𝔾_a^r` onto finitely generated left `k{F}`-modules (Mil15, Def. 15.45,
     Theorem 15.46).
   - A commutative k-group is elementary unipotent exactly when its Verschiebung vanishes (Mil15,
     Remark 15.47; DG70, IV §3, 6.6, by locator).
   - Over perfect `k`, such groups are products of copies of `𝔾_a`, of `α_{p^r}`, and of étale
     p-groups; the only one-dimensional smooth connected unipotent group is `𝔾_a` (Mil15,
     15.50–15.51).
8. **Quotients and splittings.**
   - `𝔾_a^n/H` is isomorphic to some `𝔾_a^t` for every closed subgroup scheme `H`, so `H` is cut
     out by `t` p-polynomials.
   - Extensions `0 → 𝔾_a^n → U → W → 0` of commutative groups killed by Verschiebung split.

   (Ros23, Prop. 2.4 and the proof of Prop. 2.5, with their citations of DG70, IV §3, 6.7–6.8.)
   Every nontrivial quotient of `𝔾_a` is `𝔾_a` (Con15, proof of Lemma 1.9).
9. **Smooth subgroups as hypersurfaces.** Let `f ≠ 0` with `f(0) = 0`.
   - `f⁻¹(0) ⊂ 𝔾_a^n` is a smooth subgroup exactly when `f` is a separable p-polynomial (Con15,
     Prop. 1.7).
   - Every smooth codimension-one subgroup is of this form, and its linear part cuts out its Lie
     algebra (Con15, Cor. 1.8; Oes84, V 6.1–6.2).
10. **Embeddings.** Let `G` be a smooth commutative group killed by `p`.
    - `G` embeds in a vector group and has an étale isogeny onto one (Con15, Lemma 1.14; Oes84,
      V 4.1 c)).
    - For infinite `k`, `G` is a codimension-one subgroup of `𝔾_a^(n+1)`, `n = dim G`; over a
      finite field the same holds for connected `G` (Con15, Prop. 1.17 and the sentence after
      it).
    - Over an infinite field such a hypersurface group is connected exactly when `f` is
      (absolutely) irreducible (Con15, Example 2.5).
11. **Principal parts.**
    - Tits' lemma: for a homomorphism `f : V → 𝔾_a` from a vector group, a nonconstant
      `A¹ → ker f` exists ⟺ for every coordinate system the principal part of `f` has a
      nontrivial zero in `k^n` ⟺ for some coordinate system `ker f` contains a coordinate line
      (Con15, Def. 1.10, Lemma 1.11; the design checks the printed range of `n`, which the
      extraction reads as `n > 1` and the filer as `n ≥ 1`).
    - Descent of nontrivial zeros of `Σ c_i x_i^(p^(m_i))` along Galois extensions (Con15,
      Lemma 1.12) and along all separable extensions (Oes84, V 7, Lemme).
    - Vector subgroups are direct factors (Con15, Lemma 1.13, Prop. 1.15, Cor. 1.16).
    - The reduced form of Ros23, Def. 2.1 and Prop. 2.2 is **not a final target** until the
      journal version has been compared.

### Split unipotent groups (S)

12. **Basic properties.**
    - A group with (S) is smooth, connected and unipotent.
    - (S) passes to quotients under surjections of smooth connected unipotent groups (Con15,
      Lemma 1.9) and to Weil restrictions along finite extensions (Oes84, V 2.5; Mil15, 15.60).
    - `U_n` has (S) (Mil15, 15.59).
    - Over perfect `k`, every smooth connected unipotent group has (S) (Oes84, V 2.2; Mil15,
      15.57); hence (S) holds after a finite purely inseparable extension. A suitable Frobenius
      twist then has (S) over `k` (Con15, Exercise U.8).
    - A smooth commutative group killed by `p` has (S) ⟺ it is some `𝔾_a^n` (Oes84, V 2.3;
      Mil15, 15.58).
    - Every nontrivial unipotent group has a nonzero homomorphism to `𝔾_a` (Mil15, 15.24).
13. **Embeddings into split groups.** Every smooth unipotent group is a closed subgroup of one
    with (S). The ambient group can be taken commutative if the group is, and equal to `𝔾_a^n`
    if the group is commutative and killed by `p`. Normality cannot be required in general
    (Oes84, V 4.1–4.2; Mil15, 15.66).
14. **Scheme structure.**
    - A normal `𝔾_a ⊂ G` gives a scheme section of `G → G/𝔾_a` (Oes84, V 2.4).
    - A group with (S) is `≅ A^n` as a scheme, and its étale torsors over affine k-schemes are
      trivial (Con15, Cor. 3.9 and its proof).

### Wound groups, commutative case, and forms of `𝔾_a`

15. **Decomposition (Tits).** Every smooth connected commutative group `U` killed by `p` is
    `V × W`, with:
    - `V` a vector group, unique, and over `k_s` generated by the images of pointed maps
      `A¹ → U`;
    - `W_{k_s}` wound, `W` unique up to isomorphism.

    (W) over `k` ⟺ (W) over `k_s` ⟺ no nonzero `𝔾_a → U`. Over perfect `k`, `U` is a vector group.
    (Con15, Theorem 2.6, Cor. 2.7–2.8.)
16. **Hypersurface criterion.** A smooth commutative `G` killed by `p` that is the zero scheme in
    `𝔾_a^(n+1)` of a separable p-polynomial whose principal part has only the trivial zero has
    (W). The converse holds for infinite `k` (Oes84, V 6.3; Con15, Example 2.5). Rosenlicht's
    example and the examples of Oes84, V 3.4–3.5, are Checks (Con15, Examples 1.4, 2.4,
    Remark 3.6).
17. **Forms of `𝔾_a` (Russell).**
    - Every form is `{y^(p^n) = τ(x)}` with `τ = Σ a_i F^i`, `a_0 ≠ 0`, and every such group is a
      form (Rus70, Theorem 2.1; Mil15, Example 15.54).
    - There is a unique minimal splitting field, purely inseparable (Rus70, Lemma 1.1). For
      `a_0 = 1` it is generated by the `p^n`-th roots of the `a_i`, with the triviality criterion
      (Rus70, Cor. 2.3.1).
    - The isomorphism criterion (Rus70, Prop. 2.3) and the classification (Rus70, §2.4,
      Theorem 2.5). The design reads the formulas from the source.
    - Base change (Rus70, Prop. 2.6).
    - Endomorphism rings and k_s/k-forms (Rus70, Theorem 3.1, Cor. 3.1.1).
    - Torsors and `H¹(k, G) = k/(f(k) + k^(p^n))` (Rus70, Lemma 1.2, Prop. 4.1 and the computation
      after it).
    - A form has (W) ⟺ it is not `𝔾_a` (Mil15, 15.63).
18. **Forms of vector groups.** Every smooth connected commutative group killed by `p` is a form
    of some `𝔾_a^n` and is split by a finite purely inseparable extension (Mil15, 15.52–15.53,
    15.57). The matrix classification of KMT74, §2, 2.6 is named only;
    no one has read it.

### General structure of smooth unipotent groups

19. **cckp-kernel and Tits' criterion.**
    - A smooth unipotent `G` has a largest smooth connected central subgroup killed by `p`. It is
      nontrivial unless `G` is finite. Its formation commutes with separable extensions but not
      with purely inseparable ones (Con15, Def. 3.1 and the paragraph after it, Exercise U.10;
      Oes84, V 3.2).
    - The following are equivalent: `G` has (W); its cckp-kernel has (W); `G` has no subgroup
      `≅ 𝔾_a`. Then `G/cckp` has (W).
    - (W) is invariant under every separable extension, not necessarily algebraic (Oes84, V 3.2
      and V 7; Con15, Prop. 3.2 and the paragraph after it).
20. **Ascending cckp series and permanence.**
    - For wound `U`, the iterated cckp-kernels exhaust `U`. They are characteristic, stable under
      actions of smooth groups, and compatible with separable extension (Con15, Cor. 3.3; Oes84,
      V 3.3; Mil15, 15.64).
    - Extensions of (W) by (W) have (W); smooth subgroups of (W) groups have (W); quotients need
      not (Oes84, V 3.5, V 4.2; Mil15, 15.65).
21. **Structure theorem (Tits).** A smooth unipotent `G` has a largest subgroup `G_split` with
    (S), and:
    - `G/G_split` has (W) and is the largest quotient with (W);
    - `G_split` is the only subgroup with (S) whose quotient has (W);
    - `G_split` is generated by the images of pointed maps `A¹ → G`;
    - `G ≅ G_split × G/G_split` as schemes;
    - `G_split` is a direct factor when `G` is commutative and killed by `p`;
    - `G_split` is compatible with every separable extension.

    For smooth connected `U`, `U_split` is normal, receives every homomorphism from a group with
    (S), and dies under every homomorphism to a group with (W) (Oes84, V 5 and V 7; Con15,
    Theorem 3.7; Mil15, 15.67). There is no homomorphic section in general (Con15, Example 3.8,
    Exercise U.10).
22. **Criteria.**
    - `G` has (W) ⟺ `G(k[[T]]) = G(k((T)))` (Oes84, V 8).
    - For smooth connected `U`: (W) ⟺ `U(k[x, 1/x]) = U(k)` ⟺ `U(k[x][1/h]) = U(k)` for a nonzero
      separable `h`, and separability is needed (Con15, Cor. 3.4, Remark 3.6).
    - (S) ⟺ `U ≅ A^n` as schemes ⟺ some dominant map to `U` from the complement in an affine
      space of a generically smooth closed subscheme (Con15, Cor. 3.9).
23. **The split radical.** For smooth connected `G`, `R_us,k(G) = (R_u,k(G))_split`, the quotient
    `R_u,k/R_us,k` has (W), and `R_us,k` commutes with separable extension (Con15, Cor. 3.12).
    Examples: Con15, Examples 2.9–2.10; Oes84, VI 5.1.

### Torus actions

24. **Linearisation.** An action of an affine k-group of finite type on a smooth commutative `U`
    killed by `p` embeds `U` equivariantly in a linear representation (Con15, Prop. 4.1).
25. **Theorem (Tits).** For a torus `T`, `U = Z_U(T) × U'`, with `U'` the unique functorial
    `T`-stable vector subgroup on which `T` acts linearly for some linear structure (Con15,
    Prop. 4.2, Theorem 4.3). Conrad's non-linear action on `𝔾_a^2` (Con15, §4 introduction) is a
    Check.
26. **Corollary.** A torus acts trivially on every wound smooth connected unipotent group (Con15,
    Cor. 4.4).

### Solvable groups over arbitrary fields

27. **(S') and (W').**
    - (W'), `G(k[x, 1/x]) = G(k)`, agrees with anisotropy for tori and with (W) for unipotent
      groups (Con15, Remark 2.2, Def. 5.1, Cor. 3.4).
    - (W') is stable under extensions (Con15, Lemma 5.2).
    - A group with (S') is `A^n × (A¹ − 0)^m` as a scheme (Con15, Remark 3.10, citing Rosenlicht
      1963 by locator).
    - A dominant map from such a scheme forces (S') (Con15, Cor. 5.9).
    - The derived group of a group with (S') has (S) (Con15, Cor. 3.11).
    - Extensions of a group with (S) by one of multiplicative type split uniquely (Con15,
      Lemma 5.7).
28. **Structure theorem (Conrad).** For smooth connected solvable `G`:
    - the largest normal smooth connected subgroup with (S'), `G_split`, is (maximal split torus)
      ⋉ (normal unipotent group with (S));
    - `G/G_split` is a central extension of a wound unipotent group by an anisotropic torus, and
      it has (W');
    - `G` has (W') ⟺ `G_split = 1`;
    - the universal properties of `G → G/G_split` and of `G_split → G` hold (Con15, Theorem 5.4);
    - `G_split` commutes with regular field extensions (Con15, Cor. 5.8);
    - for smooth connected `G`, the largest (S') normal solvable subgroup is `(R_k(G))_split`
      (Con15, Prop. 5.11).

    Perfect-field and `Res_(k'/k) 𝔾_m` Checks: Con15, Introduction and Example 5.5.

### Rational points

29. **Compactness (Oesterlé).** Let `K` be a local field of characteristic `p` and `G` smooth
    unipotent over `K`. Then `G(K)` is compact ⟺ `G` has (W) (Oes84, VI 1). Over a
    characteristic-zero nonarchimedean local field, a nontrivial smooth connected unipotent group
    has non-compact points (Con15, Remark 3.5).
30. **Global function fields.** For smooth unipotent `G` over a global field of characteristic
    `p`, the following are equivalent: (W); `G(K_v)` compact for some `v`; `G(K_v)` compact for
    all `v` (Oes84, VI 2.1). The characteristic series of Oes84, V 1.2 is a supporting target.

### Derived statements, not final targets until written out

The filer flagged these for establishment before design. The design gives each a proof route, or
drops it:
- matrices over `R{F}` (G1);
- `τ ↔ F^r` (G2);
- `k[[F]]` (item 6);
- right divisibility versus kernels (item 5);
- constancy of maps from complements of generically smooth subschemes to wound groups (implicit
  in Con15, proof of Cor. 3.9);
- the corollary on infinite subgroups `Γ ⊂ U(k)` (filed Layer 7(a)), which needs the smoothness
  of the closure of a subgroup of `k`-points (see Risks).

## Suppliers

All are on main; no supplier is only an open pull request. SchemeAndStackFoundations' open
revisions (#2531, #3798) keep every section cited here.

- **ReductiveGroups**:
  - 'Conventions' with 'Three synchronized models', and Layer 0 (carriers, functor of points,
    base change);
  - Layer 2 (Lie algebra);
  - Layer 3 (Hopf ideals, kernels, normal quotients including non-reduced ones, identity
    component);
  - Layer 4 (tori, groups of multiplicative type);
  - Layer 5 (unipotent groups, the embedding in `U_n`, the central series, stability, the
    k-unipotent radical and its separable-algebraic base change);
  - 'Native unipotent radical';
  - Layer 7 (maximal tori, Borel subgroups);
  - Layer 9D (pseudo-reductive predicate; `Res_(K/k) 𝔾_m`).
- **ReductiveGroupsPartII**: RG2.0.1–RG2.0.2 (point topology over local fields); RG2.0a.1–RG2.0a.2
  (Weil restriction of affine group schemes).
- **GroupSchemesOverABase** §3.5 (smooth centralizers of subgroups of multiplicative type).
- **FiniteFlatGroupsAndIntegralPadicHodgeTheory** §R07.1.1 (Frobenius and Verschiebung of affine
  commutative k-groups).
- **EndoscopicTransferAndUnitaryTraceComparison** §6.11 (anisotropic tori and the invariant
  cocharacter criterion). The design checks that the API is stated over every field, not only in
  the `ℚ`-group setting of that section.
- **BordismFormalGroups** §§1.1, 1.4 (formal group homomorphisms; additive series).
- **AnabelianGeometryAndNonabelianChabauty**, Layer 2, 'Unipotent groups and their homogeneous
  quotients in characteristic zero', (a).
- **SchemeAndStackFoundations**:
  - §0.11 (descent along field extensions);
  - §0.29 (scheme Frobenius);
  - §1.15 (torsors and torsor classes);
  - §2.6 (quasi-coherent cohomology);
  - §2.9 (the sheaf `𝔾_a`);
  - §2.10 (comparison of topologies).
- **Libraries** (checked by hand in the pins; see the report):
  - Mathlib: `SkewPolynomial`, `iterateFrobenius`, `frobenius`, `Bialgebra.IsPrimitiveElem`,
    `FormalGroup.𝔾ₐ`, `PerfectField`, `Algebra.IsTranscendentalSeparable`,
    `IsNonarchimedeanLocalField`, `Subgroup.nilpotencyClass_le`;
  - Tau Ceti: `OreExtension` (with `skewPolynomialEquiv`, `RingHom.powersMulSemiringAction` and
    the degree API; no division yet), `AddSubgroup.additivePolynomial`,
    `PowerSeries.subst_X_add_X_eq_add_iff(_of_natCast_eq_zero)`, `FormalGroupHom`,
    `FormalGroupHom.toIso`, `FormalGroupIso.isUnit_coeff_one`, `TauCeti.AdditiveGroup`,
    the Frobenius kernel `α_p` (namespace `TauCeti.AlphaP`; the filed name `AdditiveFrobeniusKernel`
    is the folder, not a declaration), `AlgebraicGeometry.Scheme.relativeFrobeniusGrpHom`,
    `UpperUnitriangular`, `TauCeti.UpperUnitriangularGroup.nilpotencyClass_le`,
    `smoothUnipotentCommHopfAlgProperty`, `FiniteTypeCommHopfAlgCat.unipotentRadical`,
    `BialgHom.smoothCommHopfAlgProperty_quotient_centralizerHopfIdeal`,
    `HopfIdeal.vanishingIdeal`, `TauCeti.Algebra.WeilRestriction`.

**Amendments to suppliers that the design must request.** None of these is planned on main or in
an open pull request:
- (a) ReductiveGroups Layer 3: the smooth connected subgroup generated by the images of pointed
  morphisms from geometrically integral varieties.
- (b) ReductiveGroups Layer 3: smoothness of the closed subgroup generated by a subgroup of
  `G(k)`.
- (c) Connectedness of torus centralizers in smooth connected groups (Mil15, Theorem 18.44), used
  in Con15, Cor. 4.4. The owner is ReductiveGroups Layer 7 or GroupSchemesOverABase §3.5.
- (d) Compatibility of `R_u,k` with separable extensions that are not algebraic (ReductiveGroups
  Layer 9D cites CGP15, 1.1.9 only for algebraic ones).
- (e) Maximal k-split tori of smooth connected solvable groups over arbitrary fields, used in
  Con15, Theorem 5.4.

## Consumers

- **ReductiveGroups** Layer 9D (pseudo-reductive theory: `R_us,k`; Con15, Prop. 5.10,
  Cor. 5.12–5.13, Prop. 5.14), by amendment.
- **DefectOfValuedFields** (an open design on the board): its scope names this target as the
  owner of additive polynomials.
- **DrinfeldModulesAndTModulesPartII** and **FunctionFieldArithmetic** (`L{τ}`, division, roots;
  their `F_q`-linear and Artin–Schreier uses).
- **GroupSchemesOverABase** (anti-affine groups in characteristic `p`, through additive
  polynomials in `H¹(A, O)`).
- **HeightsRationalPointsAndObstructions** (its remarks on wound groups in positive
  characteristic).
- **AdelicAlgebraicGroups**, once it covers function fields (Oesterlé's Tamagawa numbers).
- **LocalUniformization** (a target on the board), for unipotent stabilisers over imperfect
  residue fields.

## Sources

`sources.toml` records each work. In it:
- **certified** marks texts read from an open copy that the operator holds;
- **uncertified** marks paywalled works cited by locator only.

The texts used:

- **Con15**: B. Conrad, *The structure of solvable groups over general fields*, Panoramas et
  Synthèses 46 (2015), 159–192. Read in the author's copy (7 April 2014). The publisher's open
  sample agrees through Prop. 1.7; cite the author's numbering.
- **Oes84**: J. Oesterlé, *Nombres de Tamagawa et groupes unipotents en caractéristique p*,
  Invent. Math. 78 (1984), 13–88. Scan from the Göttingen digitisation; Chapters V–VI.
- **Rus70**: P. Russell, *Forms of the affine line and its additive group*, Pacific J. Math. 32
  (1970), 527–539. Publisher open.
- **Mil15**: J. S. Milne, *Algebraic Groups* (course notes iAG, v2.00, 2015). Author page; cite
  the numbering of the notes. The CUP book (2017) is not used.
- **Ros23**: Z. Rosengarten, *Permawound unipotent groups*, arXiv:2303.15605. Cite the arXiv
  numbering.
- **ABCLNP26**: C. Armana, E. Berardini, X. Caruso, A. Leudière, J. Nardi, F. Pazuki, *A
  computational approach to Drinfeld modules*, arXiv:2601.02162.
- **Poo22**: B. Poonen, *Introduction to Drinfeld modules*, author's copy; Contemp. Math. 779
  (2022).
- **Con12**: B. Conrad, *Finiteness theorems for algebraic groups over function fields*,
  Compositio Math. 148 (2012). Author's copy; Def. 7.1.1 and the paragraph after it.
- **Cited by locator only (uncertified, not opened):**
  - **CGP15**: Conrad–Gabber–Prasad, *Pseudo-reductive Groups*, 2nd ed., Appendix B; statement
    numbers as Con15 and Ros23 cite them;
  - **DG70**: Demazure–Gabriel, *Groupes algébriques* I, IV §3, 6.6–6.8;
  - **KMT74**: Kambayashi–Miyanishi–Takeuchi, LNM 414, §2 2.6, §5, p. 147;
  - **Ros57**, **Ros63**: Rosenlicht 1957 and 1963 (Annali);
  - **Bor91**: Borel, *Linear Algebraic Groups*, 2nd ed., 15.1–15.5;
  - **Ore33**: Ore 1933 (Annals);
  - **Gos96**: Goss 1996, §§1.1–1.2;
  - **Tit67**: Tits, Yale lecture notes 1967, as cited by Oesterlé and Milne.

  Every statement of this roadmap can be certified against the open texts above. These works
  are attributions only, so no text is requested.

## Risks

- **Size.** The design has eight layers' worth of theory. If it outgrows one roadmap, the natural
  cut is after the torus actions: solvable groups (items 27–28) and rational points (items 29–30)
  form a Part II.
- **Foundations still to be built.** Several are owned elsewhere and not yet built:
  - quotients of k-groups by non-smooth normal subgroup schemes (needed for `𝔾_a^n/H`,
    item 8): ReductiveGroups Layer 3 targets;
  - dimension and smoothness of group schemes;
  - the relative Frobenius as a homomorphism to the twist (in the library);
  - descent along separable extensions that are not algebraic (Oes84, V 7; the specialisation
    argument of CGP15, 1.1.9);
  - torsors over affine schemes, and Galois cohomology `H¹(k, G)` for smooth commutative `G`
    (Russell's computation), which the design must take from SchemeAndStackFoundations §1.15 or
    a cohomology owner.

  The supplier amendments (a)–(e) above are unfiled. Without (c), Con15, Cor. 4.4 has no proof
  route; without (e), Theorem 5.4 has none.
- **Sources.**
  - Tits' notes cannot be read at all; CGP, Demazure–Gabriel, KMT, Borel, Rosenlicht and Goss
    are paywalled. They must stay attributions.
  - The Oesterlé scan is OCR'd French: bars and exponents may be lost, so the design renders
    pages before relying on a formula.
  - Con15's journal numbering beyond Prop. 1.7 is unverified, so cite the author's copy.
  - Oes84 (like Borel and Tits) writes in the language of varieties over a universal domain: its
    "groupe algébrique défini sur k" is a smooth group with a k-structure. VI 1 is stated for
    the completion `K_v` of a global field of characteristic `p`, which is the same as a local
    field of characteristic `p`. Each statement must be translated to k-groups with smoothness
    written out.
  - Mil15's book numbering differs from the notes.
  - Ros23's journal version was not compared, so Def. 2.1 and Prop. 2.2 stay named only.
- **Conventions.** The order in `R{F}` versus composition, and versus Hopf-algebra maps; left
  versus right `k{F}`-modules (Milne's `Hom(G, 𝔾_a)` is a left module with `F·f = f^p`). Errors
  here silently transpose matrices. The README's Conventions must fix both, with a Check.
- **Exercises as targets.** Con15, Exercises U.2, U.8–U.10 are stated without proof. The design
  writes their proofs or demotes them to Checks.

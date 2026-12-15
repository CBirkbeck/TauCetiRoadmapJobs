Verdict: design
Name: MinimalModelProgramDictionary
Base: none
Owner: none

## Scope

This is a dictionary roadmap. It states definitions of the relative log minimal model program together with short Checks that test each definition. It states no theorem of a paper, no classification and no existence, termination, finite-generation, algebraicity or projectivity statement.

**What no roadmap owns today.** No roadmap on main, and none in an open pull request, owns the objects of the minimal model program. AlgebraicModuliForArithmeticGeometryPartII, LogCalabiYauPairs, AbundanceStatement (#545) and ToricWeakFactorization each exclude them explicitly. AlgebraicFoliations (#4690) says that a foliated program would build on its Layers 7–11. This roadmap therefore owns:

- the singularity classes terminal, canonical, plt and klt at full generality;
- every model, contraction and flip notion;
- Cox rings, Mori dream spaces and Mori fans;
- the threefold vocabulary of cDV points, simple contractions and contraction algebras;
- Fano threefolds and Mukai bundles;
- ℚ-Gorenstein deformations and T-singularities;
- slc pairs, stable pairs, stable families and the moduli pseudo-functor of stable pairs.

**Generality.** The papers that need these definitions work at the following generality:

- **Base and pairs.** A Noetherian excellent base S of finite dimension that admits a dualizing complex. Pairs (X, Δ) with X a normal integral excellent scheme with a dualizing complex and Δ an effective ℝ-Weil divisor, X → S projective. Any characteristic: HW23 work in positive and mixed characteristic, BMP23 in mixed characteristic, LM22 in equal characteristic zero for excellent schemes and formal schemes.
- **Narrower forms already on main.** LogCalabiYauPairs §§2.2–2.4 states pairs over a field with ℚ-coefficients. MultiplierIdealsOfPairsAndPointSeparation §9.10a states them in characteristic zero. This roadmap states the general form and says so, and their sections become agreement Checks.
- **Restricted layers.** Some layers need a smaller setting:
  - Threefold singularities and contraction algebras: over an algebraically closed field (VDB04 §3.4; DW16 and BW25 over ℂ).
  - Fano threefolds and Mukai bundles: over a field (KS25).
  - Nodes: residue characteristic ≠ 2 (KOL23 Definition 10.40).
  - Stable pairs and stable families: over schemes of characteristic 0 (KOL23 Definition 3.40 and §6).

**Out of scope.** These are excluded from statement, though some may appear as cited remarks:

- the cone, contraction, base point free and abundance theorems;
- existence and termination of flips and of any run of the program;
- finite generation of Cox rings and of canonical rings;
- Namikawa's characterization of terminalizations of symplectic singularities;
- prorepresentability of noncommutative deformations by the contraction algebra (DW16 Theorem 1.2);
- Mukai's embedding theorems;
- the Wahl and Kollár–Shepherd-Barron list of T-singularities (HP10 Proposition 2.7);
- algebraicity, properness and projectivity of moduli of stable pairs. KOL23 §6.27 even records the needed good-moduli property for major coefficients as a conjecture.

Exceptional objects and semiorthogonal decompositions belong to the undesigned TriangulatedGenerationAndDecompositionsDictionary, which consumes this roadmap and does not supply it. Log Fano cone singularities and test configurations stay excluded. The owner named in the filed text, "AlgebraicKStability", exists nowhere.

**Layers.** Ten layers, 0–9, derived from the order of construction. Layer 0 holds divisors, the canonical divisor and pairs; Layer 1 birational maps and cones; Layer 2 elementary operations; Layer 3 models; Layer 4 the program; Layer 5 Cox rings and Mori dream spaces; Layer 6 threefold singularities and contractions of curves; Layer 7 Fano threefolds; Layer 8 ℚ-Gorenstein deformations; Layer 9 stable pairs.

**Section numbering and Lean.** Each definition below is one numbered section with its own Needs line. The numbering here is a proposal; the design fixes it. Suggested.lean declares only what the pinned libraries can express. That excludes ℚ-Cartier divisors, discrepancies and the canonical divisor of a normal scheme, none of which exist at the pins.

## Final targets

The 22 filed definitions are marked *(filed)*. The others are supporting definitions that no roadmap or library states. The rule "no gaps" makes them part of this roadmap, each in its own section before its first use. Locators use the printed numbers of the versions recorded in `sources.toml`.

### Layer 0: divisors, the canonical divisor and pairs

**0.1 ℝ-Weil divisors, ℝ-Cartier divisors and ℚ-factoriality** (supporting).

- **Setting.** X is a normal integral Noetherian scheme.
- **Definitions.**
  - ℝ-Weil divisors are WDiv(X) ⊗ ℝ over the Tau Ceti Weil divisor carrier.
  - ℝ-linear equivalence: the difference is a real combination of principal divisors.
  - An ℝ-Weil divisor is ℝ-Cartier when it lies in the image of Div(X)_ℝ. The ℚ-Cartier case and the curve pairing are AMAG II §0.7.
  - Round-down and round-up are taken coefficientwise.
  - A boundary is an effective ℝ-divisor with coefficients in [0, 1].
  - X is ℚ-factorial when every Weil divisor is ℚ-Cartier.
- **Locator.** BMP23 §2.5, p. 18; KM98 Chapter 2.
- **Checks.**
  - A regular scheme is ℚ-factorial.
  - The quadric cone xy = z² is ℚ-factorial but not factorial (AMAG II §0.7 Check).
  - The threefold node xy = zw is not ℚ-factorial: no multiple of the plane x = z = 0 is Cartier at the vertex.
  - A ℚ-divisor that is ℝ-Cartier is ℚ-Cartier (BMP23 p. 18).

**0.2 Canonical sheaf and canonical divisor** (supporting).

- **Setting.** X is a normal integral Noetherian scheme with a dualizing complex ω•_X (SchemeAndStackFoundations §2.21).
- **Definitions.**
  - ω_X is the lowest nonzero cohomology sheaf of ω•_X: it sits in degree −δ(η), where δ is the dimension function of ω•_X and η is the generic point.
  - For normal X, ω_X is reflexive of rank one. K_X is a Weil divisor with O_X(K_X) ≅ ω_X.
  - Over a base S with a fixed dualizing complex, take ω•_X := π^!ω•_S (SchemeAndStackFoundations §2.19).
  - The class K_X is defined up to linear equivalence. Changing ω•_X by a shift and an invertible twist L changes K_X by the Cartier class of L.
- **Locator.** BMP23 §2.1, p. 10, and the paragraph before Definition 2.28, p. 20; LM22 Definition 6.4, p. 38.
- **Relation to existing sections.** This is the general form of LogCalabiYauPairs §2.2's ω_X for normal varieties. SchemeAndStackFoundations §2.20 only covers flat Cohen–Macaulay morphisms.
- **Checks.**
  - For X smooth of dimension n over a field, ω_X ≅ Ω^n_X. This agrees with SchemeAndStackFoundations §2.20.
  - K_{ℙⁿ} = −(n+1)H.
  - For the hypersurface xy = z², ω_X ≅ O_X.

**0.3 Pairs, log pullback and discrepancies** (supporting).

- **Pairs.** A sub-pair (X, Δ) is X as in 0.2 with Δ an ℝ-Weil divisor. A pair has Δ ≥ 0.
- **Log pullback.** For K_X + Δ ℝ-Cartier and a proper birational f : Y → X from a normal integral Y (taking K_Y with f_*K_Y = K_X), Δ_Y is the ℝ-divisor with K_Y + Δ_Y ∼_ℝ f^*(K_X + Δ) and f_*Δ_Y = Δ.
- **Discrepancies.**
  - a(E, X, Δ) = −mult_E Δ_Y, the discrepancy.
  - The log discrepancy is 1 + a.
  - Both depend only on the divisorial valuation of E.
  - discrep and totaldiscrep are the infima over exceptional divisors and over all divisors over X (KOL97 3.4).
- **Locator.** KOL97 Definitions 3.3–3.4, pp. 15–16; BMP23 (2.27.1), pp. 20–21; LM22 Definition 6.6, p. 38.
- **Relation to existing sections.** This is the general form of LogCalabiYauPairs §2.2 and MultiplierIdealsOfPairsAndPointSeparation §9.10a, which become agreement Checks.
- **Checks.**
  - For E a prime divisor on X, a(E) is minus its coefficient in Δ.
  - Blowing up a point of 𝔸² gives a = 1. With boundary L₁ + L₂ (two lines through the point) it gives a = −1.
  - Blowing up the vertex of the threefold node gives a = 1.
  - The ∼_ℝ condition alone does not fix Δ_Y (LogCalabiYauPairs §2.2 Check).

**0.4 Terminal, canonical, klt, plt, dlt and lc pairs** (supporting).

- **Classes.** These are the classes of KOL97 Definition 3.5 (pp. 16–17) and BMP23 Definition 2.28 (p. 21). They are tested on exceptional divisors over X for terminal, canonical and plt, and on all divisors for klt and lc.
- **Conventions.**
  - dlt is tested against the largest open set on which X is regular and Δ has snc support (SchemeAndStackFoundations §4.17).
  - plt does not require ⌊Δ⌋ irreducible.
  - Coefficients of Δ are at most 1.
- **Locator.** KOL97 Definition 3.5, pp. 16–17; BMP23 Definition 2.28, p. 21; HW23 §2, p. 5.
- **Agreement Checks with existing sections.**
  - lc and dlt agree with LogCalabiYauPairs §2.3.
  - klt and lc agree with MultiplierIdealsOfPairsAndPointSeparation §9.10a in characteristic 0.
- **Checks.**
  - (𝔸ⁿ, 0) is terminal.
  - (𝔸², L₁ + L₂) is dlt and lc but not plt.
  - Three concurrent lines give a = −2 at the blow-up, so the pair is not lc.
  - The cone over a smooth plane curve of degree d has a = 2 − d at its blow-up. It is canonical for d = 2, lc but not klt for d = 3, and not lc for d ≥ 4.
  - xy = z² is canonical and not terminal.

**0.5 Du Val surface singularities** (supporting).

- **Definition.** A singular closed point p of a normal surface over an algebraically closed field is Du Val if the surface is canonical near p (0.4). Its type is the dual graph of the minimal resolution (AMAG II §4.3 graphs).
- **Locator.** KOL23 2.18, p. 75; KM98 Chapter 4.
- **Checks.**
  - In characteristic 0, x² + y² + z^{n+1} = 0 is Du Val of type A_n.
  - The Kleinian quotients of McKaySkewGroup §§7.1–7.3 are Du Val, because their minimal resolutions are crepant.
  - The cone over a plane cubic is not Du Val.

**0.6 Ordinary double points (nodes)** (supporting).

- **Definition.** Let X = (g = 0) be a hypersurface in a smooth Y over a field of characteristic ≠ 2. A point p ∈ X is an ordinary double point when the quadratic part of g in m_p²/m_p³ is nondegenerate, of rank dim_p Y. It is a cA point when that rank is at least 2.
- **Locator.** KOL23 Definition 10.40, p. 371.
- **Catch.** The draft prints the condition as "rank_p X = dim_p X". The curve node xy = 0 has rank 2 = dim Y, so the intended condition is rank = dim_p Y.
- **Checks.**
  - xy = 0 in 𝔸² is a node.
  - xy = zw in 𝔸⁴ is an ordinary double point.
  - y² = x³ is a double point but not ordinary.

### Layer 1: birational maps, contractions and cones

**1.1 Exceptional locus, small and divisorial morphisms, isomorphisms in codimension one** (supporting).

- **Exceptional locus.** For a proper birational f between normal integral schemes, Exc(f) is the set where f is not a local isomorphism.
- **Small and divisorial.** f is small when Exc(f) has codimension ≥ 2, measured by dim O_{X,ξ} at generic points. It is divisorial when Exc(f) has codimension one. Codimension is not the same as dimension in mixed characteristic (BMP23 Remark 2.23).
- **Birational maps.** A birational map is an isomorphism in codimension one when neither it nor its inverse contracts a divisor. A birational contraction is a proper birational map whose inverse contracts no divisor (BCHM §3.1). A small ℚ-factorial modification (SQM) is an isomorphism in codimension one onto a ℚ-factorial normal X′ projective over S.
- **Crepant.** A proper birational f is crepant when K_Y = f^*K_X with f_*K_Y = K_X, for K_X ℚ-Cartier.
- **Locator.** BMP23 Definition 2.24, p. 19; LM22 Definition 11.6, p. 52; BCHM §3.1, p. 26; OHT22 Definition 2.8, p. 7; HK00 Definition 1.8, p. 4.
- **Builds on.** SchemeAndStackFoundations §4.11 (IsModification).
- **Checks.**
  - Each small resolution of xy = zw is small and crepant.
  - The blow-up of a point of a smooth surface is divisorial and not crepant.
  - Flop pairs are isomorphisms in codimension one.

**1.2 D-negative and D-non-positive birational contractions** (supporting).

- **Definition.** The definitions of BCHM 3.6.1, for ℝ-Cartier D on the source of a birational contraction φ over S with D′ = φ_*D ℝ-Cartier.
- **Locator.** BCHM Definition 3.6.1, p. 32.
- **Check.** The identity is D-non-positive for every D.

**1.3 Relative bigness, pseudo-effectivity, effective and movable cones** (supporting).

- **Setting.** π : X → S is projective with X normal integral.
- **Definitions.**
  - π-big and π-pseudo-effective ℝ-Cartier divisors, via the generic fibre.
  - Eff(X/S), its closure, Mov(X/S) (π-movable: relatively semiample off a closed set of codimension ≥ 2, OHT22 2.1(7)), Nef(X/S) and Amp(X/S), all in N¹(X/S)_ℝ.
- **Relation to existing sections.** This is the relative form of AMAG II §1.6, which covers integral proper schemes over a field. It cites AMAG II §§1.1, 1.3–1.5, 1.7 and 3.3.
- **Locator.** LM22 Definitions 4.13, 5.8 and 5.10, pp. 23 and 30; OHT22 Definition 2.1, p. 4; BMP23 p. 20.
- **Checks.**
  - On Bl_p ℙ², Nef = ⟨H, H − E⟩ and Eff = ⟨E, H − E⟩. E is effective but not movable.
  - A π-big divisor over S = Spec k is big in the sense of AMAG II §1.6.

**1.4 Extremal faces and rays of NE(X/S) and their contractions** (supporting).

- **Extremal face.** F is an extremal face of AMAG II §1.4's closed cone when F = H^⊥ ∩ NE(X/S) for a π-nef H. A (K_X + Δ)-negative extremal ray is a one-dimensional such face on which K_X + Δ is negative.
- **Contraction of a face.** A contraction of F is an IsContraction (AMAG II §3.1) over S that contracts exactly the π-contracted curves whose classes lie in F. Its relative Picard number is AMAG II §1.3's ρ.
- **Locator.** LM22 Definitions 11.5–11.6, p. 52.
- **Check.** On Bl_p ℙ², R = ℝ≥0[E] is a K-negative extremal ray (K·E = −1), and its contraction is the blow-down.

**1.5 Divisorial section rings and the log canonical ring** (supporting).

- **Definitions.**
  - R(X/S, D) = ⊕_{m≥0} π_*O_X(⌊mD⌋) for an ℝ-Weil divisor D on normal X projective over S.
  - The log canonical ring is R(X/S, K_X + Δ).
  - The m-th Veronese subring is the sum of the pieces of degree divisible by m.
- **Relation to existing sections.** This is the general form of AMAG II §3.3's section ring of an invertible sheaf.
- **Locator.** KOL23 Definition 1.38, p. 30; BCHM §3.6.
- **Checks.**
  - For an invertible L = O(D), R(X/S, D) is AMAG II §3.3's ring.
  - R(ℙ¹, K) is k in degree 0 and 0 in positive degrees.

### Layer 2: elementary birational operations

**2.1 Flipping contractions and D-flips** *(filed: Flip)*.

- **Setting.** f : X → Z is a projective small birational contraction over S of normal integral schemes, and D is an ℝ-Cartier divisor on X with −D f-ample.
- **Definition.** A D-flip is a projective small birational contraction f⁺ : X⁺ → Z from a normal X⁺ such that the strict transform D⁺ (through the induced isomorphism in codimension one) is ℝ-Cartier and f⁺-ample.
- **Extremal variant.** The variant used to run the program adds X ℚ-factorial and ρ(X/Z) = 1.
- **Instances.**
  - D = K_X + Δ.
  - D = K_ℱ + Δ for a foliation ℱ, citing AlgebraicFoliations §7.5 for K_ℱ (open PR #4690).
- **Locator.** BMP23 Definitions 2.39–2.40, p. 23 (no Picard-number condition); BCHM Definition 3.10.1, p. 46 (extremal variant); CS25 Theorem 1.1 and §2.12 (foliated instance).
- **Remark.** Uniqueness, X⁺ = Proj_Z ⊕ f_*O_X(⌊mD⌋), is a cited lemma and is not stated.
- **Checks.**
  - X and X⁺ agree over the complement in Z of f(Exc f) ∪ f⁺(Exc f⁺), whose preimages have codimension ≥ 2.
  - Positive multiples of D give the same flips.
  - If D·C = 0 for a contracted curve C, then −D is not f-ample.

**2.2 Divisorial contractions** (supporting).

- **Definition.** A divisorial contraction is a projective birational contraction f : X → Z over S of normal schemes with X ℚ-factorial, ρ(X/Z) = 1, Exc(f) a prime divisor, and −(K_X + Δ) f-ample.
- **Locator.** BCHM Definition 3.10.4, p. 47; BMP23 Definition 2.24, p. 19.
- **Catch.** The filed text says AMAG II plans "Divisorial contraction". AMAG II has no such section, and its Scope excludes flips and the cone theorem.
- **Check.** Bl_p ℙ² → ℙ² is a K-negative divisorial contraction with K·E = −1.

**2.3 Flopping contractions** *(filed)*.

- **Definition.** A flopping contraction is an IsContraction f : X → Y (AMAG II §3.1), onto a normal Y (a variety or a normal excellent scheme such as Spec of a complete local ring), that is birational, small (1.1), and has K_X ≡_f 0 (AMAG II §§0.7, 1.5).
- **Locator.** KM98 Chapter 6; BW25 §1.5, p. 6 (crepant contractions over complete local cDV bases).
- **Checks** (all three filed Checks hold).
  - The contraction of the zero section of the resolved conifold (6.2) is a flopping contraction.
  - The blow-up of a surface point is not small.
  - A (−1, −1)-curve has K_X·C = 0 by adjunction.

**2.4 Flops** *(filed)*.

- **Definition.** Given a flopping contraction f and D with −D f-ample, the D-flop is the D-flip (2.1) of f. Then f⁺ is again a flopping contraction.
- **Locator.** KM98 Chapter 6.
- **Checks** (filed, all hold).
  - The two small resolutions of xy = zw are flops of each other.
  - The (−1)-curve E of Bl_p ℙ² inside the zero section of Tot(K_{Bl_p ℙ²}) has normal bundle O(−1) ⊕ O(−1).
  - The flop of X⁺ along −D⁺ returns X. This uses the uniqueness remark of 2.1, so the design should state it as a consequence of the Proj description, with that description cited.

**2.5 Mori fibre spaces** *(filed)*.

- **Structure.** For a ℚ-factorial dlt pair (Y, Δ_Y) over S, a Mori fibre space structure is a projective contraction φ : Y → V over S with dim V < dim Y, ρ(Y/V) = 1 and −(K_Y + Δ_Y) φ-ample.
- **Output form.** The output form for an input pair (X, Δ) adds a birational contraction X ⇢ Y with Δ_Y the strict transform, and strict log-discrepancy inequalities on divisors contracted by X ⇢ Y (BMP23 2.37(c)).
- **Conventions.** BIR12 Definition 2.2 allows extracted divisors (reduced coefficient one) and asks for inequalities on all divisors over X. BMP23 adds condition (d), that Y ⇢ X contracts no divisors. The design keeps each convention as a separately named predicate.
- **Locator.** BCHM Definition 3.10.6, p. 47; BMP23 Definition 2.37, p. 23; BIR12 Definition 2.2, p. 4.
- **Checks** (filed, all hold).
  - ℙⁿ → Spec k.
  - ℙ¹ × ℙ¹ → ℙ¹, with relative anticanonical degree 2.
  - A birational contraction is not of fibre type.

### Layer 3: models

**3.1 Log minimal models and their conventions** *(filed: Log minimal model)*.

- **Setting.** (X, Δ) is a pair projective over S with K_X + Δ ℝ-Cartier.
- **Main predicate (BMP23 Definition 2.37).**
  - A log birational model (Y, Δ_Y) over S: Δ_Y is the strict transform of Δ plus the reduced exceptional divisor of Y ⇢ X.
  - The model is a log minimal model when:
    - it is ℚ-factorial dlt;
    - K_Y + Δ_Y is nef over S;
    - a(E, X, Δ) < a(E, Y, Δ_Y) for every divisor E on X contracted by X ⇢ Y;
    - Y ⇢ X contracts no divisor.
  - A good log minimal model has K_Y + Δ_Y semiample over S.
- **Separately named conventions.**
  - (a) Birkar's convention (BIR12 Definition 2.1), which drops the last condition and so allows extraction with reduced coefficient. Birkar's weak lc model is the version that drops ℚ-factorial dlt and the strictness.
  - (b) BCHM's log terminal model and weak lc model (BCHM Definition 3.6.6), where X ⇢ Y is a birational contraction. BCHM Remark 3.6.7 notes that the literature has no agreed convention.
  - (c) Terminal minimal models (KM98 Chapter 3), with no ℚ-factoriality requirement.
- **Locator.** BMP23 Definition 2.37, p. 23; BIR12 Definition 2.1, p. 4; BCHM Definition 3.6.6 and Remark 3.6.7, p. 35; HW23 §2.
- **Checks** (filed, all hold).
  - A smooth projective curve of genus ≥ 1 is its own minimal model.
  - ℙ¹ is not.
  - For the identity map the strictness condition is vacuous.

**3.2 Dlt modifications** *(filed)*.

- **Nef version.** For a pair (X, Δ) with coefficients ≤ 1, a projective birational f : Y → X with Δ_Y = f⁻¹_*Δ + Ex(f) (reduced), (Y, Δ_Y) dlt, and K_Y + Δ_Y nef over X. A ℚ-factorial flag records whether Y is required ℚ-factorial.
- **Crepant version.** For K_X + Δ ℝ-Cartier and (X, Δ) lc, add K_Y + Δ_Y = f^*(K_X + Δ).
- **Locator.** HW23 Corollary 4.7, p. 22.
- **Checks** (filed, all hold).
  - The identity of a ℚ-factorial dlt pair qualifies.
  - The blow-up of the crossing in (𝔸², xy = 0) with reduced total boundary is crepant.
  - The blow-up of (𝔸², 0) with E gives (K_Y + E)·E = −2, so it is not nef over X.

**3.3 ℚ-factorial terminalizations** *(filed)*.

- **Definition.** For a pair (X, Δ), a projective birational crepant g : Y → X (K_Y + Δ_Y = g^*(K_X + Δ)) with Δ_Y ≥ 0, Y ℚ-factorial and (Y, Δ_Y) terminal. The case Δ = 0 with canonical X is the filed definition.
- **Dropped.** The characterization through symplectic singularities is Namikawa's theorem. It is dropped and survives only as a remark citing Namikawa.
- **Locator.** BMP23 Definition 2.31, p. 21.
- **Checks** (filed, all hold).
  - The identity of a ℚ-factorial terminal X qualifies.
  - The blow-up of xy = z² is the minimal resolution and qualifies.
  - Both small resolutions of the threefold node qualify. The blow-up of the node does not, since a = 1.

**3.4 Canonical and log canonical models** *(filed: Canonical model)*.

- **Definition.** For a pair (X, Δ) projective over S with K_X + Δ ℚ-Cartier and π-big (1.3), and log canonical ring (1.5) finitely generated over O_S, the lc model is Proj_S of that ring. Finite generation and bigness are hypotheses.
- **Independence of the Veronese.** The model does not depend on the Veronese subring used, via the Veronese isomorphism of SchemeAndStackFoundations §0.3. It also agrees with BCHM's lc model whenever both are defined.
- **Locator.** KOL23 Definition 1.38, p. 30; BCHM Definitions 3.6.4 and 3.6.6, pp. 33–35.
- **Checks** (filed, all hold).
  - If K_X is ample the model is X.
  - For a hyperelliptic curve of genus ≥ 2 the model is the curve itself.
  - CanonicalModelsAndGonality §3.3's "canonical model" is the canonical embedding. It is a different object, and it agrees with this one only for nonhyperelliptic curves.
  - The Veronese check.
  - Blowing up a point on a minimal surface of general type leaves the model unchanged.

### Layer 4: the program

**4.1 Runs of the relative log minimal model program** *(filed: Minimal model program)*.

- **Definition.** A finite or ℕ-indexed sequence of pairs (X_i, Δ_i) projective over S. Each step is one of:
  - a (K + Δ)-negative extremal divisorial contraction (2.2);
  - a (K + Δ)-negative extremal flip (2.1);
  with Δ_{i+1} the pushforward.
- **Terminating run.** A run terminates when its last model has K + Δ nef over S, or carries a Mori fibre space structure (2.5) with a (K + Δ)-negative extremal ray contraction.
- **Not asserted.** No existence or termination is asserted.
- **Locator.** BCHM §3.10, pp. 46–49; BMP23 §9; LM22 §11.
- **Checks** (filed, all hold).
  - A nef pair has a zero-step run.
  - Bl_p ℙ² → ℙ² is a step.
  - Concatenation of compatible finite runs is a run.

**4.2 Runs with scaling** *(filed: Minimal model program with scaling)*.

- **Setting.** (X, Δ) is ℚ-factorial dlt over S, and A ≥ 0 is ℝ-Cartier with K_X + Δ + A nef over S.
- **Steps.**
  - λ_i = inf{t ≥ 0 : K_{X_i} + Δ_i + tA_i nef over S}.
  - If λ_i > 0, the step contracts a (K + Δ)-negative extremal ray R_i with (K + Δ + λ_iA)·R_i = 0, and A_{i+1} is the strict transform.
  - The run stops when λ_i = 0 or at a Mori fibre space.
- **Locator.** BCHM Remark 3.10.9, pp. 48–49; BMP23 §9.
- **Checks** (filed, all hold).
  - λ₀ = 0 when K + Δ is nef.
  - For Bl_p ℙ² with A = 4H − E, λ₀ = 1, the run contracts E, then λ₁ = 3/4 and it ends at ℙ² → pt.
  - λ_{i+1} ≤ λ_i.

### Layer 5: Cox rings and Mori dream spaces

**5.1 Cox sheaf and Cox ring with choice data** *(filed: Cox ring)*.

- **Setting.** X is a normal variety over a field k with Cl(X) finitely generated.
- **Choice data.** A finitely generated subgroup K ⊆ WDiv(X) surjecting onto Cl(X), and a character χ : K⁰ := ker(K → Cl X) → k(X)^× with div χ(E) = E. The general form of BGLM24 allows any L ⊆ K⁰.
- **Construction.**
  - The divisorial algebra S_K = ⊕_{D∈K} O_X(D).
  - The ideal generated by 1 − χ(E).
  - The Cl(X)-graded quotient sheaf.
  - Its global sections, the Cox ring.
- **Special cases.** The free case (K ≅ Cl X) and the free-Pic section-ring presentation.
- **Well-definedness.** Uniqueness up to isomorphism needs Γ(X, O^×) = k^×. BGLM24 Remark 2.10 records the non-uniqueness without it.
- **Locator.** ADHL Constructions 4.1.1 and 4.2.1, pp. 25 and 28; BGLM24 Definition 2.7 and Construction 2.9, pp. 9–10.
- **Builds on.** AnalyticToricGeometryPartII §0.6 for the toric class group presentation.
- **Checks** (filed, all hold).
  - ℙ¹ gives k[x₀, x₁].
  - ℙ¹ × ℙ¹ gives bigraded k[x₀, x₁, y₀, y₁].
  - In the free case K⁰ = 0.

**5.2 Mori dream spaces** *(filed)*. Four separately named predicates, never identified outside their hypotheses:

- (a) Projective (HK00 Definition 1.10, p. 5): X normal projective and ℚ-factorial, with Pic(X)_ℚ = N¹(X)_ℚ, Nef(X) generated by finitely many semiample classes, and Mov(X) a finite union of pullbacks of the nef cones of SQMs.
- (b) Relative, for X → S projective (OHT22 Definition 3.1, p. 9): the same conditions with relative cones (1.3).
- (c) Over a formal base, for a projective morphism of Noetherian formal schemes V → W (AAB25 Definition 3.35, p. 35). This uses relative Pic(V/W) and cones in the formal setting of LM22 framework (I), and formal schemes from SchemeAndStackFoundations §§4.7–4.8.
- (d) Cox-finite (BGLM24 §1.5, p. 4): X normal with Cl(X) finitely generated and a finitely generated Cox ring.

**Comparison.** HK00 Proposition 2.9 compares (a) and (d) for ℚ-factorial projective X with Pic_ℚ = N¹_ℚ. It is a cited remark and is not stated.

**Checks** (filed, both hold).
- ℙⁿ satisfies (a).
- ℙ¹ × ℙ¹ satisfies (d).

**5.3 Mori fan** *(filed)*.

- **Definition.** For a Mori dream space X over S in sense (a), (b) or (c), the Mori fan is the fan in N¹(X/S)_ℝ whose maximal cones are g^*Nef(X′/S) + ⟨Ex(g)⟩, for g : X ⇢ X′ a birational contraction over S with X′ ℚ-factorial. Its support is Eff(X/S).
- **Not stated.** That these cones form a fan is HK00 Proposition 1.11, a theorem. The design states the collection of cones and leaves the fan property as a cited remark.
- **Locator.** HK00 Proposition 1.11, p. 5; AAB25 §3.6, pp. 35–36.
- **Checks** (filed, all hold).
  - ℙ¹ × ℙ¹.
  - Bl_p ℙ²: ⟨H, H − E⟩ ∪ ⟨H, E⟩ = ⟨E, H − E⟩.
  - A birational X → S has complete Mori fan. For the node, the fan is the two half-lines of the flop.

### Layer 6: threefold singularities and contractions of curves

**6.1 Compound Du Val points** *(filed)*.

- **Definition.** A closed point p of a normal threefold over an algebraically closed field of characteristic 0 (or of Spec R, R a three-dimensional complete local k-algebra) is cDV if some hypersurface section through p is a Du Val point (0.5). Equivalently, Ô_{X,p} ≅ k[[x, y, z, t]]/(f + t·g) with f Du Val.
- **Type.** The type cA_n, cD_n or cE_n is that of a generic hyperplane section.
- **Locator.** DW16 proof of Theorem 3.15, p. 21; BW25 §1.5, p. 6; KM98 Chapter 5; REI83 §0 (uncertified, no legal copy).
- **Checks** (filed, all hold).
  - xy = zw is cA₁.
  - x² + y² + z² + t^k = 0 is cA₁.
  - The cone over a smooth cubic surface has multiplicity 3, so it is not cDV.

**6.2 The resolved conifold** *(filed)*.

- **Algebraic side.** Tot(O_{ℙ¹}(−1)^{⊕2}) := Spec Sym of the dual (AlgebraicVectorBundles Layer 4). The fixed ruling gives the contraction to {xy = zw} ⊂ 𝔸⁴; the other ruling gives the second small resolution.
- **Symplectic side.** Over ℂ, the reduced space of ℂ⁴ by the circle with weights (1, 1, −1, −1) at a level τ > 0 (HamiltonianReduction §R3.0a; free action). Level 0 gives the cone, and opposite signs give the two resolutions.
- **Locator.** Filed text; KS25 and the Conlon–Hein and Ekholm–Shende papers use it.
- **Checks** (filed, all hold).
  - The fibre over the vertex is the zero section.
  - The contraction is an isomorphism off the vertex, with exceptional curve of codimension 2.
  - K = π^*(K_{ℙ¹} ⊗ det(O(−1)²)^{−1}) = O.

**6.3 Simple contractions** *(filed)*.

- **Definition.** A contraction f : X → Y (projective, birational, f_*O_X = O_Y) is simple at a closed point p when f⁻¹(p)_red is irreducible and isomorphic to ℙ¹.
- **Threefold case.** The case of BW25 is f crepant from a smooth threefold onto Spec R with R complete local cDV.
- **Locator.** BW25 §1.5, p. 6.
- **Checks** (filed, all hold).
  - Conifold small resolutions are simple.
  - A surface point blow-up is simple and not crepant.
  - The minimal resolution of A₂ is not simple.

**6.4 Contraction algebras** *(filed)*.

- **Setting.** R is a complete local Noetherian k-algebra with residue field k algebraically closed. f : U → Spec R is projective birational, U normal of dimension 3 with fibres of dimension ≤ 1, Rf_*O_U = O_R, and the closed fibre has reduced curves C₁, …, C_n ≅ ℙ¹.
- **Bundles.** VDB04 attaches to each C_i a line bundle L_i with L_i·C_j = δ_ij and the maximal extension M_i of L_i by O^{r_i−1} ((3.10)). Put N_i = M_i^∨.
- **Definition.** A_con := End_R(R ⊕ ⊕_i f_*N_i)/[R], where [R] is the two-sided ideal of maps factoring through add R. In the case of one curve this is DW16 Definition 2.12.
- **Choices.** The construction is independent of the choices up to isomorphism (DW16 3.9), which is a cited remark.
- **Not stated.** Prorepresentability of noncommutative deformations (DW16 Theorem 1.2) is a theorem. It is not stated and is not a Check, so no noncommutative deformation functor is needed.
- **Locator.** DW16 §2.2 and Definitions 2.9 and 2.12, pp. 9–13; VDB04 §3.4, (3.10), Proposition 3.5.4 and Theorem 3.5.5, pp. 11–15.
- **Checks.**
  - The Atiyah flop gives A_con ≅ ℂ.
  - The pagoda of width n gives A_con ≅ ℂ[x]/(xⁿ) (DW16 Example 3.10, p. 19).
  - For one curve, A_con is local with residue field k.
- **Catch.** The filed Check gives the pagoda normal bundle O ⊕ O(−2) for every n. That holds only for n ≥ 2; n = 1 is the Atiyah flop.

### Layer 7: Fano threefolds and Mukai bundles

**7.1 Fano varieties and the Fano index** (supporting).

- **Definition.** A Fano variety is a normal projective variety over a field with K ℚ-Cartier and −K ample. For Gorenstein X, the index is the largest r with −K_X ∈ r·Pic(X).
- **Locator.** KS25 §1.1, p. 1.
- **Checks.**
  - ℙⁿ has index n + 1.
  - The smooth quadric of dimension n has index n.

**7.2 Del Pezzo threefolds and prime Fano threefolds** *(filed: two definitions)*.

- **Allowed singularities.** Gorenstein Fano threefolds that are smooth or have only ordinary double points (0.6) (KS25 Definition 1.1).
- **Del Pezzo threefolds.** Index two, with −K = 2H and degree d = H³. KS25's Picard-rank-one subclass is named separately.
- **Prime Fano threefolds.** Pic(X) = ℤ·(−K_X), with genus g given by (−K)³ = 2g − 2.
- **Locator.** KS25 §1.1, p. 1, and Definition 1.1, p. 3.
- **Checks** (filed, all hold).
  - The cubic threefold has degree 3.
  - The (2,2) complete intersection in ℙ⁵ has degree 4.
  - ℙ³ and the quadric have index 4 and 3.
  - The quartic threefold is prime of genus 3. This uses the Grothendieck–Lefschetz theorem, cited.
  - The (2,3) complete intersection in ℙ⁵ has genus 4.

**7.3 Slope stability of torsion-free sheaves** (supporting).

- **Setting.** X is normal projective of dimension n over a field, H an ample Cartier class, and F torsion-free coherent of rank r > 0.
- **Slope.** c₁(F) is the Weil divisor class of the reflexive hull of ∧^r F, and μ_H(F) = (c₁(F)·H^{n−1})/r (SchemeAndStackFoundations Layer 5).
- **Stability.** F is μ_H-stable (resp. semistable) if μ_H(G) < μ_H(F) (resp. ≤) for every subsheaf 0 ≠ G ⊂ F with rk G < r.
- **No owner elsewhere.** Only curve versions exist, in PainleveEquations and CountingBundlesAndHallAlgebrasOfCurves. BridgelandStability and AMAG §1.5 state neither slope nor Gieseker stability.
- **Locator.** HL10 §1.2 (uncertified); KS25 Lemma 2.12, p. 15, whose stability proof compares slopes.
- **Checks.**
  - Invertible sheaves are stable.
  - O ⊕ O is semistable and not stable.
  - On ℙ¹ a stable bundle has rank 1.

**7.4 Mukai bundles** *(filed)*.

- **Definition.** On a prime Fano threefold X of even genus with at most nodes (7.2), a Mukai bundle is a (−K_X)-slope-stable (7.3) vector bundle U of rank 2 with:
  - c₁(U) = K_X;
  - H^i(X, U) = 0 for all i;
  - H^0(X, End U) = k and H^i(X, End U) = 0 for i > 0.

  The last two conditions phrase KS25's Ext^•(U, U) = k for a locally free U, so no derived category is needed.
- **Dropped.** The general-rank variant tied to Mukai's embedding is a theorem and is dropped.
- **Locator.** KS25 Definition 1.2, p. 3.
- **Catches.**
  - The filed Needs line says "Gieseker stability". KS25 uses (−K_X)-stability and proves it through slopes, so slope stability is the notion stated.
  - The filed Check 2 relies on the consumer's "exceptional pair". It is restated as Ext^i(O_X, U) = H^i(X, U) = 0, to keep supply one-directional.
- **Check.** For genus 4, X = Q ∩ C in ℙ⁵ with Q ≅ Gr(2, 4), the restricted tautological subbundle has determinant O_X(−1) = ω_X and globally generated dual.

### Layer 8: ℚ-Gorenstein deformations

**8.1 Reflexive relative powers, Kollár's condition and ℚ-Gorenstein deformations** *(filed: Q-Gorenstein deformation)*.

- **Reflexive powers.** For f : X → S flat with S₂ fibres that are Gorenstein in codimension one, ω^{[m]}_{X/S} := j_*ω^{⊗m}_{X⁰/S}, where X⁰ is the relatively Gorenstein locus.
- **ℚ-Gorenstein.** f is ℚ-Gorenstein if ω^{[m]}_{X/S} commutes with every base change, for every m ∈ ℤ (Kollár's condition).
- **Smoothing.** A ℚ-Gorenstein smoothing is one over a smooth curve germ with smooth general fibre.
- **Remarks, not definitions.** The canonical-cover form (HP10 Definition 2.1) and the curve-base criterion (HP10 Remark 2.3) are cited remarks.
- **Locator.** HP10 Definition 2.1 and Remarks 2.2–2.3, p. 3; KOL23 Definition 3.40, p. 138.
- **Catch.** The filed text asks only that some ω^{[m]} be invertible and compatible with fibres. That is weaker than the condition the sources use over general bases, so it is recorded as a separate named variant if kept at all.

**8.2 Cyclic quotient and T-singularities** *(filed, inside Q-Gorenstein deformation)*.

- **Notation.** 1/n(1, a) := 𝔸²/μ_n with ζ acting as (ζ, ζ^a), gcd(a, n) = 1.
- **Class T and Wahl.** The class-T family is 1/(dn²)(1, dna − 1). The Wahl singularities are d = 1.
- **T-singularity.** A quotient surface singularity with a ℚ-Gorenstein smoothing (HP10 Definition 2.6).
- **Not stated.** That T-singularities are exactly Du Val plus class T is HP10 Proposition 2.7 (Wahl; Kollár–Shepherd-Barron). It is a cited remark and is not stated.
- **Locator.** HP10 Definition 2.6 and Proposition 2.7, p. 4.
- **Checks** (filed, all hold).
  - 1/4(1, 1) has the smoothing (xy = z² + t)/μ₂. The action is free on t ≠ 0.
  - xy = z² + t is ℚ-Gorenstein with m = 1. The filed wording "every deformation of a hypersurface singularity" is reduced to this explicit family.
  - 1/3(1, 1) is not of class T. Only n = 1, d = 3 is possible, which gives 1/3(1, 2).

### Layer 9: stable pairs, stable families and their moduli functor

**9.1 Demi-normal schemes and slc pairs** (supporting).

- **Demi-normal.** S₂, with every codimension-one point regular or a node (0.6).
- **slc.** (X, Δ) is slc when:
  - Δ ≥ 0 has no conductor component in its support;
  - K_X + Δ is ℝ-Cartier;
  - the normalization pair with the conductor added is lc (0.4).
- **Locator.** KOL23 Definitions 11.10–11.11, pp. 404–405.
- **Checks.**
  - A nodal curve with Δ = 0 is slc.
  - A normal X is slc iff it is lc.
  - A boundary point at a node is not allowed.

**9.2 Stable pairs and stable varieties** (supporting).

- **Definition.** Over a field: (X, Δ) proper, pure dimensional and geometrically reduced, slc, with K_X + Δ ample.
- **Locator.** KOL23 Definition 2.1, p. 68, and Definition 1.41, p. 31.
- **Checks.**
  - For dimension 1 with coefficient 1 on n distinct smooth points, these are the stable n-pointed curves of SchemeAndStackFoundations §4.15.
  - With coefficients a_i ≤ 1 they are Hassett's weighted stable curves (HAS03 §2, pp. 3–4). This is an object-level comparison: points may coincide when the weights sum to ≤ 1.

**9.3 Locally stable and stable families** (supporting; named by the filed moduli entry).

- **(a) Over reduced bases.** KOL23 Definition 3.1, p. 123, by the DVR test, with boundary families as in KOL23 Definition 4.6, p. 146.
- **(b) Over arbitrary bases in characteristic 0.**
  - For Δ = 0: KOL23 Definition 3.40, p. 138.
  - For coefficients in (1/2, 1]: KSB-stable families (KOL23 6.11, 6.25–6.26, pp. 227–231). These are flat with demi-normal fibres, relative Mumford divisors, slc fibres, ω^{[m]}_{X/S}(⌊mΔ⌋) commuting with base change, and K + Δ f-ample.
  - The standard-coefficient case is KOL23 6.20–6.21.
- **(c) Other coefficients.** General coefficients over non-reduced bases need KOL23's marked-pair theory. Since KOL23 6.11.5 says there are several answers, this is out of scope.
- **Checks.**
  - A family of stable curves over a reduced base is stable.
  - The trivial family is stable.

**9.4 The moduli pseudo-functor of stable pairs** *(filed: Moduli space of stable pairs)*.

- **Definition.** Fix a dimension d, a coefficient set and a volume v. The pseudo-functor assigns to a scheme S over a field of characteristic 0 the groupoid of stable families (9.3) with these invariants. It is a category fibred in groupoids (SchemeAndStackFoundations §1.18), and nothing more is asserted.
- **Locator.** KOL23 6.10, 6.20–6.21 and 6.25–6.27, pp. 226–231.
- **Catch.** The filed text cites "proper DM stack with projective coarse space" as known. For major coefficients KOL23 6.27 is a conjecture, so the statement is dropped.
- **Checks.**
  - For d = 1, the objects over algebraically closed fields are 9.2's.
  - Over a reduced base the volume is locally constant, because ω^{[M]}(MΔ) is a flat family of invertible sheaves.

## Suppliers

All the following are on main unless marked.

- **AlgebraicModuliForArithmeticGeometryPartII.**
  - §0.7: Cartier, ℚ- and ℝ-Cartier divisors and the curve pairing.
  - §1.1 Num(X/S); §1.3 ρ(X/S); §1.4 N₁ and NE(X/S); §1.5 relative nefness; §1.6 bigness over a field (narrower form); §1.7 ampleness and Kleiman.
  - §3.1 IsContraction; §3.3 semiample sheaves and section rings; §3.4 projective contractions.
  - §4.3 intersection graphs; §4.5 negative definiteness.
- **LogCalabiYauPairs §§2.2–2.4.** Discrepancies over fields, lc and dlt, crepant maps. These are narrower forms used for agreement Checks.
- **MultiplierIdealsOfPairsAndPointSeparation §9.10a.** Discrepancies, klt and lc in characteristic 0 (narrower form).
- **SchemeAndStackFoundations.**
  - §0.3 Proj, relative Proj and Veronese.
  - §§1.18–1.19 stacks.
  - §2.19 upper shriek; §2.20 relative dualising modules for flat CM morphisms; §2.21 dualising complexes and normalised dualising complexes.
  - §3.4 Picard and divisor classes.
  - §§4.7–4.8 formal spectra and completion.
  - §4.11 modifications and strict transforms.
  - §4.13 Serre's criterion and normality; §4.15 the stack of stable pointed curves; §4.17 snc divisors.
  - Layer 5: Chow groups, c₁ and intersection numbers.
- **AnalyticToricGeometryPartII §0.6.** Toric divisor class relations.
- **McKaySkewGroup §§7.1–7.3.** Kleinian quotients and minimal resolutions.
- **AlgebraicVectorBundles Layer 4.** Linear schemes and relative Spec, for Tot.
- **HamiltonianReduction §R3.0a.** Regular reduction, for the conifold quotient.
- **AlgebraicModuliForArithmeticGeometry §1.3.** Grassmannians.
- **CanonicalModelsAndGonality §3.3.** The canonical embedding, for an agreement Check.
- **Open pull request: AlgebraicFoliations (#4690), §7.5.** K_ℱ, for the foliated flip instance. It is merge-order entry 377, ahead of this target.
- **Libraries.** Mathlib graded rings, convex cones (`PointedCone`, extreme sets), field extensions and module endomorphisms. Tau Ceti `SchemeWeilDivisor`, `Scheme.CartierDivisor` (class group, factorial), `IsModification`, `StrictTransform`, `Blowup`, `RelativeProj`, `Grassmannian`, vector bundles and total spaces, `LineBundleClass.intersectionNumber`, nefness and the curve cone, `Semiample`.
- **Single direction of supply.** None of these suppliers depends on this roadmap.

## Consumers

- **TriangulatedGenerationAndDecompositionsDictionary (#34611, undesigned).** Crepant morphisms (1.1), Mukai bundles (7.4) and del Pezzo and prime Fano threefolds (7.2) feed its Kuznetsov components and crepant categorical resolutions.
- **DonaldsonThomasTheoryDictionary (#34608).** The resolved conifold, flops and contraction algebras. Its "stable pair" is the Pandharipande–Thomas notion, a name clash only.
- **CrystallineCohomologyPartII.** It states its WO-rationality criteria for a future positive-characteristic MMP roadmap, which would cite Layers 0–4.
- **A future foliated MMP roadmap.** It would build on AlgebraicFoliations Layers 7–11 and 2.1 here.
- **Later research roadmaps** on the MMP, Mori dream spaces, KSBA moduli and threefold flops.

## Sources

All texts are recorded in `packages/MinimalModelProgramDictionary/sources.toml`.

**Certified.**

| Keys | Licence | Notes |
|---|---|---|
| KOL97, BCHM, HW23, BMP23, BIR12, HK00, ADHL, VDB04, DW16, BW25, KS25, HP10, AAB25, HAS03, LM22, OHT22, BGLM24 | arXiv (open-repository) | — |
| KOL23 | author page | Draft of 30 August 2021. Numbering follows the draft. |
| CS25 | operator-local arXiv text | No page numbers, so it is cited by theorem and section. |

**Uncertified.**

| Key | Reason |
|---|---|
| KM98 | Paywalled |
| HL10 | Paywalled |
| REI83 | No legal copy found; the Project Euclid page offers no PDF |

Each uncertified work is cited only by chapter or section. Every definition above has at least one certified locator, so no reference request is filed.

## Risks

- **Canonical divisor of non-Cohen–Macaulay schemes.** 0.2 needs the dimension function of a dualizing complex to pick the right cohomology degree. SchemeAndStackFoundations §2.21 normalises only over local rings, so the design must state the global normalisation or fix ω• := π^!ω•_S.
- **Conventions for models.** BCHM, Birkar and BMP23 disagree on extraction and on whether Y ⇢ X contracts divisors. Each is a separately named predicate, never identified.
- **Formal-base Mori dream spaces.** Variant (c) of 5.2 needs relative Pic, curves and cones for projective morphisms of formal schemes. LM22 framework (I) supplies the conventions, but no roadmap does. The design may restrict to algebraizable cases (AAB25 Remark 3.34) and must say so.
- **Families of divisors over non-reduced bases.** KOL23 6.11.5 lists several inequivalent theories. Only major coefficients and Δ = 0 are stated, and Hassett's small weights are compared at the object level only.
- **Draft numbering.** KOL23 is the 2021 draft, and its numbering may differ from the 2023 book. Its Definition 10.40 has a printed slip, corrected in 0.6.
- **Scope size.** There are 22 filed definitions plus 17 supporting sections. If the design cannot fit one roadmap, Layers 6–9 split cleanly into a Part II.
- **Little can be stated in Lean.** The pins have no ℚ-Cartier divisors, discrepancies, canonical divisors of normal schemes, O_X(D) for Weil D, or reflexive powers. Suggested.lean may state only:
  - the contraction-algebra quotient End_R(R ⊕ N)/[R] for modules over a commutative ring;
  - the class-T arithmetic of 8.2;
  - the λ-computation of 4.2 as linear algebra on ℝ²;
  - Cox rings of ℙ¹ and ℙ¹ × ℙ¹ as graded polynomial rings.
- **Uncertified definitional sources.** cDV (6.1) rests on DW16 and BW25 usage plus uncertified KM98 and REI83. Slope stability (7.3) rests on uncertified HL10 plus the slope argument of KS25 Lemma 2.12.

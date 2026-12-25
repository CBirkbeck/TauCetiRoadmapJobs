<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45004#issuecomment-8053949803 -->
Red team round 1 pass b (claude) of 9685d1c

Verdict: accepted

**Source independence:** 10 passages compared with 5 sources (OAI26TCD §13.1; OAI26lib files Spec.lean, Lift.lean, PrimaryFiniteness.lean, Retract.lean, SurfaceBr.lean; MilneADT II Lemma 5.5; Stacks Tags 0DV3, 03Q9, 09ZH; TAT66 Theorem 3.1), none shared beyond formulas and hypothesis lists; largest share OAI26lib, 15 of 27 locators; contents compared with OAI26lib (a folder of Lean files, read through the 42 files of it in the sources cache, not a full listing): independent. Eleven sections correspond to one file each, but the folder has no order of its own; the README's order is forced by its `*Needs:*` lines (2.1 needs 1.1–1.2; 3.2 needs 3.1; 3.4 needs 3.1–3.3; 4.1 needs 2.1–2.2; 4.2 needs 3.1–3.5 and 4.1; 5.2 needs 4.2 and 5.1), it places the library's PointSupport before its Lift and its Strict before its RelPic, and it replaces the files Approx, Cont, HenselCompare and Low by cited supplier sections.

**Research link:** 4.2 is the injective half, on primary parts, of the Artin–Tate comparison of the Brauer group of a fibred surface with Ш of its Jacobian (Tate 1966, Théorème 3.1; Milne 2006, II Lemma 5.5 and III Proposition 9.2); 5.2 feeds the function-field Birch–Swinnerton-Dyer statement of DivisorClassesOnSurfacesOverFiniteFields §10.8. Rests on the README's sources, which I opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics and of personal mathematics are met by it for OAI26lib (github.com/openai/math, not refereed), which carries 4.1, 4.2, 5.1, 5.2 and the notions of Layers 2–3 (files opened). Field: arithmetic geometry. No cited author matches the pull request's author. Fit: Tate, Séminaire Bourbaki 306 (1966); Milne, Arithmetic Duality Theorems (BookSurge 2006).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; five small corrections and three format notes, none blocking. Every bold
target of the README, the module docstring of `Suggested.lean` (it declares nothing), the seven
supplier additions and the one added Lean declaration were read whole. No stated result was found
false, unowned or at a different generality from its sources; every supplier citation resolves at
the supplier's current text, every pinned declaration exists at the pins, and every source locator
was opened.

Source independence: 10 passages compared with 5 sources (OAI26TCD §13.1; OAI26lib files Spec.lean, Lift.lean, PrimaryFiniteness.lean, Retract.lean, SurfaceBr.lean; MilneADT II Lemma 5.5; Stacks Tags 0DV3, 03Q9, 09ZH; TAT66 Theorem 3.1), none shared beyond formulas and hypothesis lists; largest share OAI26lib, 15 of 27 locators; contents compared with OAI26lib (a folder of Lean files, read through the 42 files of it in the sources cache, not a full listing): independent. Eleven sections correspond to one file each, but the folder has no order of its own; the README's order is forced by its `*Needs:*` lines (2.1 needs 1.1–1.2; 3.2 needs 3.1; 3.4 needs 3.1–3.3; 4.1 needs 2.1–2.2; 4.2 needs 3.1–3.5 and 4.1; 5.2 needs 4.2 and 5.1), it places the library's PointSupport before its Lift and its Strict before its RelPic, and it replaces the files Approx, Cont, HenselCompare and Low by cited supplier sections.

Research link: 4.2 is the injective half, on primary parts, of the Artin–Tate comparison of the Brauer group of a fibred surface with Ш of its Jacobian (Tate 1966, Théorème 3.1; Milne 2006, II Lemma 5.5 and III Proposition 9.2); 5.2 feeds the function-field Birch–Swinnerton-Dyer statement of DivisorClassesOnSurfacesOverFiniteFields §10.8. Rests on the README's sources, which I opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics and of personal mathematics are met by it for OAI26lib (github.com/openai/math, not refereed), which carries 4.1, 4.2, 5.1, 5.2 and the notions of Layers 2–3 (files opened). Field: arithmetic geometry. No cited author matches the pull request's author. Fit: Tate, Séminaire Bourbaki 306 (1966); Milne, Arithmetic Duality Theorems (BookSurge 2006).

## C01 — Five `*Needs:*` lines cite the seven added supplier sections by layer and a description, while the routes and the Dependencies paragraphs of the same sections cite them by number

A reader, and the tools that build the order of sections from the `*Needs:*` lines, see a
dependency on a whole layer of SchemeAndStackFoundations, NeronModelsAndSemistableAbelianVarieties,
GaloisActionOnEtaleCohomology and MotivesAndAlgebraicCycles where one section is used. The
`*Needs:*` lines of 2.1 (lines 299–302), 2.3 (lines 372–376), 3.2 (lines 515–516), 3.4 (lines
579–580) and 5.1 (lines 775–778) read "SchemeAndStackFoundations Layer 2 (its section on …)" and
the like; the routes above them, the Dependencies paragraphs (lines 390–394, 639–643, 880–883) and
`## Exact supplier contracts` name the same sections as SchemeAndStackFoundations §§2.26, 2.27 and
3.9, NeronModelsAndSemistableAbelianVarieties §6.16, GaloisActionOnEtaleCohomology §2.7 and
MotivesAndAlgebraicCycles §7.28, the ids `additions.json` gives the units. The description form
was right for a design; now that the units are written, write the id on the `*Needs:*` line as
well (for example, in 2.1, "SchemeAndStackFoundations §§2.1 and 2.27;
NeronModelsAndSemistableAbelianVarieties §6.16").

## C02 — The last Check of 3.1 concludes a base-change isomorphism "of (c) … for every `i`" that its computation does not give

The Check (lines 474–476) computes the stalks of `R¹f_*𝔾_m` for `f : ℙ¹ × S → S` as
`Pic(ℙ¹ over O^sh) = ℤ`, which is correct (the Picard group of `ℙ¹_R` is `Pic R × ℤ` for a local
ring `R`), and so shows that `R¹f′_*𝔾_(m,X′) = ℤ` for every base change `f′`, that is, that the
map `res` of 3.2 is an isomorphism for every `i`. The map of 3.1(c) is another one: its target is
`R¹f′_*(j⁻¹𝔾_(m,X))`, and `j⁻¹𝔾_(m,X)` is `𝔾_(m,X′)` only when `j` induces isomorphisms of strict
localisations (3.1(d)); for `i` a closed point its stalks are `(O^sh_(X,x̄))^×`, not the units of
the fibre, and the Check computes nothing about that sheaf. Proper base change does not cover it
either, the coefficients not being torsion. Say "the map `res` of 3.2 is an isomorphism for every
`i`" in place of "the base change isomorphism of (c) holds for every `i`".

## C03 — The closing sentence of the route of 3.5 gives a reason the route does not use

The route of 3.5(c) (lines 611–615) uses the witness at one field, `K′ = k^s`, and for the
automorphisms of `k^s` over `k` only; it then says "This is why the witness asks for every field
`K′` and every field endomorphism". Nothing in 3.5, 4.2 or 5.2 uses another field or a
non-surjective endomorphism, so the sentence explains nothing here, and the third Check of 3.5
(`σ : t ↦ t²`) reads as if the roadmap needed it. The quantification is the formal library's
(OAI26lib, TateShafarevich/Retract.lean, `Witness`, whose geometric points are algebraically closed)
and the one of DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a). Say that the definition
keeps that generality so that the conclusion of that section is a witness as it stands, and that
3.5(c) uses it at `k^s` only.

## C04 — 4.2(b) and a Check of 3.5 speak of the Jacobian of a curve, which no `*Needs:*` line owns

4.2(b) states "for `A` the Jacobian of `C` one may take `n = 1`" (line 691) and its route splits
`Pic C_(K^s) = J(K^s) ⊕ ℤ` (line 702); the second Check of 3.5 (lines 625–627) names the owner,
JacobianChallenge §D.8, but the `*Needs:*` lines of 3.5 and 4.2 do not list it. The section exists
on main ("D.8 The Jacobian over any field") and `## Exact supplier contracts` lists it. Add
"JacobianChallenge §D.8" to the `*Needs:*` line of 4.2, and to that of 3.5 marked as used by the
Check only.

## C05 — The module docstring of `Suggested.lean` lists the completions `K_v` among what the pins lack

The first item of the docstring (lines 34–47) names three missing things, the second being "the
completions `K_v` of the function field at the closed points of `B`". They are not missing in the
sense the file's own rule uses: 1.1(b) of the README defines `Ô_v` as Mathlib's `AdicCompletion`
of the local ring at its maximal ideal and `K_v` as its fraction field, a two-line definition on
native carriers, and Tau Ceti has the completion of a function field at a place
(`TauCeti.Place.Completion`, FieldTheory/FunctionField/Place/Completion/Basic.lean). What the pins
lack is what the item's other two clauses say, and I confirmed both: the sheaf of points of a group
object is a sheaf of groups (`CategoryTheory.GrothendieckTopology.uliftYonedaGrp`, with values in
`GrpCat`), with no `AddCommGrpCat`-valued sheaf on the small étale site for a commutative group
scheme, and so no restriction maps on `CategoryTheory.Sheaf.H`. The conclusion (no headline is
statable) stands; drop the completions from the list, or say that they are definable and that the
sheaf and the restriction maps are what is missing.

## N01 — Four ids the package adds to SchemeAndStackFoundations are added by other open work too

SchemeAndStackFoundations §§2.26, 2.27, 2.28 and 3.9 are also the ids of sections that other open
pull requests and board packages add to that roadmap (I opened them: an ℓ-adic Kummer sequence,
direct images along integral morphisms, Godement cochains, Riemann–Roch along a divisor, and
others; none states one of this package's four). The second to merge renumbers its addition and its
citations.

## N02 — JR takes "an integer `n ≠ 0`" where a Jacobian witness has `n ∈ ℕ`

Conventions, "Jacobian retracts" (lines 93–97), against 3.5(b) (line 598). The two agree after
replacing `b` by `−b`; write "a natural number `n ≠ 0`" or say so.

## N03 — The first Check of 1.2 uses SchemeAndStackFoundations §2.11 (`Pic(Spec K) = 0` through `hilbert90`), which the `*Needs:*` line of 1.2 does not list

Add §2.11 to that line, marked as used by the Check only.

## Verified sound

Counts: 0 Lean declarations in `Suggested.lean` (module docstring read whole) and 1 in the
additions; 16 numbered sections with 42 lettered targets read; 7 supplier additions read whole;
12 locators into the printed sources opened (5 Stacks tags, 3 Milne loci, 2 Tate loci, 2 manuscript
loci) and the declarations named in 14 files of OAI26lib; 56 Checks read (35 of the README, 21 of
the additions), those of the table below recomputed; the supplier citations of the 51 rows of the
table below and 25 further ones resolved; 44 pinned declarations opened at the pins.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, `M[ℓ^∞]` | `M = ℤ/12`, `ℓ = 6, 1, 0`; Mathlib's definition | `36·x = 0` for all `x`, so `M[6^∞] = M = ℤ/4 ⊕ ℤ/3`; `1^k·x = x`, so `0`; `0¹·x = 0`, so `M`. `AddCommGroup.primaryComponent` takes any `p : ℕ`, no primality instance (GroupTheory/Torsion.lean) | holds | none |
| 1.1(a) degrees | `k = 𝔽_4`, places of degree 1 and 3 over `k` | `q_v = 4, 64`; `log_2 = 2, 6`; `2 ∣ 2, 6` | holds | none |
| 1.1(a) factorisation through `η` | `T` with all points over the generic point | the base change of `η` to `T` is a surjective quasi-compact flat monomorphism, an isomorphism | holds | none |
| 1.1(c) covers; finite local points | relative Frobenius (inseparable); `R = 𝔽_p[ε]` | finite surjective onto a regular curve is flat; the generic fibre is `Spec K′`; `Hom(Λ[x]/I, R)` is finite | holds | none |
| 1.2(a) stalk | `A = 𝔾_m` at a place | `(O^sh_v)^×`, not `κ(v)^(s×)`: units `1 + m` survive | holds | none |
| 1.2(d), 2.3(a) | `A = 𝔾_a`, `𝔾_m`, `ℤ/2` | Galois `H¹` is torsion (Stacks 0DV3 (1)); `H¹(K, 𝔾_m) = 0` | holds | none |
| 1.2(e), 1.3 | restriction data and the joint of the supplier | DivisorClassesOnSurfacesOverFiniteFields §10.4 defines restriction data by sections `U ↦ Hom_K(U, A)` and proves `Ш(A/K; R) = Ш(A/K)`; §10.7(b) has the same quantifiers (every base, all completions, all `R`, one `ℓ ≠ char K`) | holds | none |
| 2.1(b) | `Y = B`, `F = 𝔾_m`; `n = 1` | `H¹(Ô_v, 𝔾_m) = 0 = H¹(κ(v), i⁻¹𝔾_m)` | holds | none |
| 2.1(c), (d) | `F = 𝔾_(m,B)` (not `η_*`); `F = η_*𝔾_m` | `nis = Pic B ≠ 0` against `Ш(𝔾_m) = 0`: (d) fails without the identification, as the Check says; `H¹(B, η_*𝔾_m) = 0` from the divisor sequence | holds | none |
| 2.2 | `F = (i_v)_*ℤ/n`; infinitely many closed points; `X` a discrete valuation ring | a section over a quasi-compact étale `U` has closed support of closed points, finite; stalks of both sides agree; `H¹ = ℤ/n` | holds | none |
| 2.3(b) | `U = B`, `G = E₀ × ℙ¹` | `H¹(B, G) ≅ Ш = 0`; every class dies at `κ(v)` by Lang and henselian lifting | holds | none |
| 2.3(c) | `K′/K` purely inseparable | `K_w` is separable over `K`, so `K′ ⊗_K K_w` is reduced, the product of the `K′_v`; the direct image along a finite map is exact | holds | none |
| 3.1 definition | closed point of `B`; absolute Frobenius; `K^perf` over `K`; an open neighbourhood of `t` | not of the kind (no map `O^sh_v → κ(v)` over `O_v`; `ϖ` is no `p`-th power; `K^perf ⊄ K^s`); an open containing `t` has a section, so is all of `T` | holds | none |
| 3.1(b) last clause | nodal cubic at the node | `O^sh ⊗ K(X)` is a product of two fields | the hypothesis "domain" is needed, as the Check says | none |
| 3.1(c) Check on `ℙ¹ × S` | `S` local | stalks `ℤ`; see C02 for what follows | C02 | sentence |
| 3.2(c), (d) and SchemeAndStackFoundations §2.26 | `f = id`; `ℙ¹_k`; the pointless real conic | a retraction of every edge map `H^q(D, f_*A) → H^q(C, A)` kills `d_2 : E_2^(0,1) → E_2^(2,0)` and `d_2 : E_2^(1,1) → E_2^(3,0)`, and `E_2^(−1,2) = 0`, so `E_∞^(1,1) = E_2^(1,1)` embeds in `H²` through the complement of `F²`; conic: edge has image `2ℤ ⊂ ℤ` | holds; the section is needed | none |
| 3.2(e) | `res ∘ edge_f = edge_g ∘ j^*` | onto composed with onto | holds | none |
| 3.4(a) | closed and generic geometric points | `Γ(X′, O) ⊂ Frac O^sh` by flatness; the section puts the constant in `O^sh`; at the generic point `Γ(Y_(K^s), O) = K^s` | holds | none |
| 3.4(b) | `X = C₀ × B` | `X′` regular and noetherian (proper over `O^sh`), `Y′ ⊂ X′` open, `Pic X′ → Pic Y′` onto | holds | none |
| 3.5(b) | `(C, 0, n)`; `(C, Jac C, 1)` with a rational point | `a = b = 0`; `b(a(x)) = x − 0·c = x` | holds | none |
| 3.5(c) | `K′ = k^s` | equivariant maps of the stalks `A(k^s)`, `Pic C_(k^s)` are maps of sheaves on `Spec k` | holds | C03 (commentary) |
| 4.1 | `n = 0`; `ℓ = 6` composite; `P = A_K`, `n = 1`; a class `z` of order `N₁N₂`, `N₂` prime to `ℓ` | `gcd(0, ℓ) = ℓ = 1`; `d(z″)` is both `ℓ`-primary and of order prime to `ℓ`, so `0`; `Φ(z′) = n·x` and `n` is invertible on `Ш[ℓ^∞]`, so `Ш[ℓ^∞] ⊂ Φ(H¹(B, F)[ℓ^∞])`; the boundary in `H²(B, E)` dies at each `κ(v)` because `i_v⁻¹` is exact | holds | none |
| 4.2(a), (b) | `X = E₀ × ℙ¹`, `n = 1`, `ℓ = p` | `br X = Br(E₀) = 0`, so `Ш[ℓ^∞] = 0`; no step inverts `ℓ` | holds | none |
| 5.1 | `Y = ∅`, `Spec k`, `ℙ²`; the non-split quadric | `H²(Y, 𝔾_m) = 0`; eigenvalues of Frobenius on `H¹(Y_Ω, ℚ_ℓ(1))` have absolute value `q^(±1/2) ≠ 1`, so the coinvariants are finite and the rational restriction is injective | holds | none |
| 5.2(a)–(c) | `n = 0`; `n = 6`, `p = 5`; `A = 0` | no prime is prime to `0`; `13 > 11`, `13 ∤ 30`; `(C, 0, 1)` is a witness. The model of the supplier's §5.1(a) is projective and smooth over `k` of dimension two, so Strong(p) applies | holds | none |
| SchemeAndStackFoundations §2.27 | `R = κ`; `R = ℤ_p`, `K = 𝔾_m`, `q = 0, 1` | identity; `ℤ_p^×` on both sides and `0` on both sides, against `𝔽_p^×` for the residue sheaf | holds | none |
| SchemeAndStackFoundations §2.28 | `X = Spec 𝔽_q`, `A = ℤ`, `d = 0`; a point of closure of dimension `d` in `X` of dimension `≤ d` | `H⁰ = ℤ`, `H¹ = 0`, `H² = ℚ/ℤ`; such a point is a generic point, so kernel and cokernel of `V → g_*g⁻¹V` satisfy the hypothesis with `d − 1`; the image of the support of a section is constructible, so its closure has generic points in it | holds | none |
| SchemeAndStackFoundations §3.9 | quadric cone minus the vertex; `Spec Frac O → Spec O` | `0 → ℤ/2` not onto without factoriality; `0 → 0`; `j⁻¹Z` has the one codimension-one point `y`, with multiplicity one | holds | none |
| NeronModelsAndSemistableAbelianVarieties §6.16 | `A = 0`, `𝔾_m`, `ℤ/2` with the constant quadratic class | zero; zero; nonzero at `κ(v)` and over `K_v` exactly for `[κ(v) : k]` odd. A class dying over `K_v` dies over `C[1/ϖ]` for a smooth `O^h_v`-algebra `C` with a section, hence over `K^h_v` | holds | none |
| GaloisActionOnEtaleCohomology §2.7 | `X = Spec k`, `A = ℤ/m`, `ℤ`; the real conic | `H¹(k, ℤ/m) = ℤ/m`; for `ℤ` the sequence would inject `ℤ` into `H¹(k, ℤ) = 0`, so torsion stalks are needed; `Pic X → (Pic X_ℂ)^G` is multiplication by 2 | holds | none |
| MotivesAndAlgebraicCycles §7.28 | `Spec k`, `ℙ¹`, `E × E` ordinary | `0`; `ℤ_ℓ·c₁(O(1))`; `H²(Y_k̄, ℚ_ℓ(1))` has eigenvalues `1` (four times), `α²/q`, `ᾱ²/q`, so the arithmetic group has rank `4 = rank Pic Y`. `M/N = T_ℓ` is torsion-free and torsion, so `0` | holds | none |
| the added Lean declaration (§3.9) | its binders against the unit | `IsLocallyNoetherian X`, `IsDomain` and `UniqueFactorizationMonoid` on every stalk, `IsNoetherian Y`, `Flat j`, `Mono j`; `LineBundleClass.pullback j : LineBundleClass X → LineBundleClass Y` is a function (LineBundle/Functoriality.lean); `universe u` is declared at the head of the supplier's file | as the unit (read, not elaborated) | none |

**Headline theorems.** Three: the ℓ-primary implication (4.2), finite ℓ-primary Brauer groups from
the strong property (5.1), the minimal finiteness statement (5.2). None is stated in
`Suggested.lean`, and the docstring names each with what it lacks. I confirmed that the pins have
no abelian étale sheaf of a commutative group scheme (only `GmEtale`, `muEtale`, `GaEtale` as
restrictions of big-site sheaves, and the `GrpCat`-valued sheaf of points), that the acceptance
test of TwistedBundlesAndHermitianPencils records the strong property as not statable, and that the
one of DivisorClassesOnSurfacesOverFiniteFields states no theorem about Ш. Nothing is padding: the
file declares nothing.

**Supplier additions.** Ids against the suppliers on main: the last units are
SchemeAndStackFoundations §2.25 and §3.8, NeronModelsAndSemistableAbelianVarieties §6.15,
GaloisActionOnEtaleCohomology §2.6, MotivesAndAlgebraicCycles §7.27, so §§2.26–2.28, 3.9, 6.16,
2.7 and 7.28 are the next free ids; none is named by a bare section sign in its supplier. Each
unit is general, derives its statement from the sections its needs line cites, carries no record
line and no gap, and cites sources only by locators its supplier's README already gives (Milne in
§6.16; Stacks tags in §§2.27 and 2.28, which this README lists). No roadmap on main or open states
any of the seven (searched by object: the Frobenius fibre sequence, Pic along flat monomorphisms,
henselian local rings with arbitrary coefficients).

**Ownership.** Jacobian retracts are stated by DivisorClassesOnSurfacesOverFiniteFieldsPartII
§3.8(a), which is later in the merge order and uses nothing of this roadmap; the README keeps them
as the named hypothesis JR and off every `*Needs:*` line, and its witness (3.5(b)) has the
quantifiers of that section and of the library's `Witness`. The joint that 5.2(c) proves is stated,
not proved, by DivisorClassesOnSurfacesOverFiniteFields §10.7(b).

**The dependency check.**

    depcheck: 125 roadmaps, 573 edges, 0 problem(s)

**The section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882)
    sections: 0 finding(s) against 26ca7a01c941 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Supplier citations of the `*Needs:*` lines.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes (open head) | yes: bases, good bases, places, completions | |
| 1.2 | SchemeAndStackFoundations §0.14 | yes | yes: `henselian_smooth_lifting` | |
| 1.2 | SchemeAndStackFoundations §2.1 | yes | yes: pullback and higher direct images | |
| 1.2 | SchemeAndStackFoundations §2.15 | yes | yes: `etale_galois_comparison` | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes | yes: Ш over all places | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes: restriction data, `Ш(A/K; R)` | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.7 | yes | yes: joint (b), a named input there | |
| 2.1 | SchemeAndStackFoundations §2.1 | yes | yes | |
| 2.1 | SchemeAndStackFoundations Layer 2 (henselian local rings) | the added §2.27 | yes: all bounded-below complexes, henselian `R` | C01 |
| 2.1 | NeronModelsAndSemistableAbelianVarieties Layer 6 (localization) | the added §6.16 | yes: finite type over `ℤ`, `A` locally of finite presentation | C01 |
| 2.2 | SchemeAndStackFoundations §2.5 | yes | yes: `cohomology_filtered_colimits` | |
| 2.2 | SchemeAndStackFoundations §2.11 | yes | yes: `finite_pushforward_exact`, finite `f` | |
| 2.3 | SchemeAndStackFoundations §0.14 | yes | yes | |
| 2.3 | SchemeAndStackFoundations §0.31 | yes | yes: regular completion map of a G-ring | |
| 2.3 | SchemeAndStackFoundations §1.15 | yes | yes: torsors | |
| 2.3 | SchemeAndStackFoundations §2.3 | yes | yes: torsor classes and `H¹` | |
| 2.3 | SchemeAndStackFoundations §2.11 | yes | yes | |
| 2.3 | SchemeAndStackFoundations Layer 2 (henselian local rings) | the added §2.27 | yes | C01 |
| 2.3 | NeronModelsAndSemistableAbelianVarieties Layer 6 (localization) | the added §6.16 | yes, applied to a window | C01 |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | yes | yes: Lang's theorem (b), smooth connected | |
| 3.1 | SchemeAndStackFoundations §2.1 | yes | yes: `higherDirectImage_iso_sheafify` | |
| 3.1 | SchemeAndStackFoundations §2.15 | yes | yes: `etale_cohomology_limits` | |
| 3.2 | SchemeAndStackFoundations §2.1 | yes | yes | |
| 3.2 | SchemeAndStackFoundations §2.2 | yes | yes: `leray_spectral_sequence` with edge maps | |
| 3.2 | SchemeAndStackFoundations §2.11 | yes | yes: `hilbert90` | |
| 3.2 | SchemeAndStackFoundations Layer 2 (split low-degree Leray) | the added §2.26 | yes | C01 |
| 3.4 | AlgebraicModuliForArithmeticGeometry §7.2 | yes | yes: `universal_functions` | |
| 3.4 | PurityForFlatCohomology §7.4 | yes | yes: regular local rings are factorial | |
| 3.4 | SchemeAndStackFoundations Layer 3 (Pic along flat monomorphisms) | the added §3.9 | yes | C01 |
| 3.5 | SchemeAndStackFoundations §2.15 | yes | yes | |
| 4.1 | SchemeAndStackFoundations §2.1 | yes | yes | |
| 4.1 | SchemeAndStackFoundations §2.15 | yes | yes | |
| 4.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | yes | yes: (a) regular projective model with a section, smooth over `k` | |
| 5.1 | TwistedBundlesAndHermitianPencils §4.2 | yes (open head) | yes: strong at `ℓ` | |
| 5.1 | TwistedBundlesAndHermitianPencils §5.3 | yes | yes: (a), any dimension | |
| 5.1 | DeligneWeightsAndPurity §4.3 | yes | yes: weight `i` on `Hⁱ` | |
| 5.1 | EtaleCohomologyFoundations §F.3 | yes | yes: finiteness | |
| 5.1 | GaloisActionOnEtaleCohomology Layer 2 (Frobenius fibre sequence) | the added §2.7 | yes: (a) | C01 |
| 5.1 | MotivesAndAlgebraicCycles Layer 7 (arithmetic surjectivity) | the added §7.28 | yes | C01 |
| 5.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | yes | yes | |
| 5.2 | TwistedBundlesAndHermitianPencils §4.2 | yes | yes | |
| §2.26 (added) | SchemeAndStackFoundations §§2.1, 2.2 | yes | yes | |
| §2.27 (added) | SchemeAndStackFoundations §§0.14, 2.1, 2.15 | yes | yes | |
| §2.28 (added) | SchemeAndStackFoundations §§2.1, 2.5, 2.11, 2.15 | yes | yes | |
| §3.9 (added) | SchemeAndStackFoundations §3.4 | yes | yes: `classGroup_picard_locallyFactorial`, `picard_excision_sequence` as described | |
| §6.16 (added) | NeronModelsAndSemistableAbelianVarieties §6.4b | yes | yes: `L_S(A)` and the smooth-group comparison | |
| §6.16 (added) | SchemeAndStackFoundations §§0.13–0.15, 0.31, 2.2, 2.15, 2.27 | yes (§2.27 added) | yes: `IsGRing.henselization_adicCompletion` is for finite type over `ℤ`, the unit's hypothesis | |
| §2.7 (added) | GaloisActionOnEtaleCohomology §§2.2, 2.5 | yes | yes: discreteness; the spectral sequence for every sheaf of `Λ`-modules | |
| §2.7 (added) | SchemeAndStackFoundations §§2.5, 2.11, 3.6 | yes | yes | |
| §7.28 (added) | SchemeAndStackFoundations §§2.11, 2.15; EtaleCohomologyFoundations §F.3 | yes | yes | |

Citations outside the `*Needs:*` lines, also opened: DivisorClassesOnSurfacesOverFiniteFields
§§1.2(a), 2.2, 5.2, 10.1, 10.6, 10.8 and its Conventions; DivisorClassesOnSurfacesOverFiniteFieldsPartII
§§3.8(a), 3.9; TwistedBundlesAndHermitianPencils §§1.3, 4.5, 5.2; ResolutionInPositiveCharacteristic
§§8.1, 9.2(c), 9.3(b); AlgebraicModuliForArithmeticGeometry §§7.6.1, 7.6.1a (`sectionPicardSplit`);
ComplexComparisonPartII §C3.2d.4; JacobianChallenge §§D.8, E.2; MotivesAndAlgebraicCycles §7.2;
SchemeAndStackFoundations §§0.9, 0.13, 0.15, 3.4, 3.6. Each exists and says what the README says of
it.

**Sources.** Stacks: Tags 0DV3, 03Q9, 03QO, 09ZH, 09ZI at Stacks lines 4172, 3733, 3811, 7001,
7011, each the statement cited. MilneADT: I Remark 3.10 on printed p. 47 (line 1791), II Lemma 5.5
and (5.5.1) on pp. 201–202 (lines 7365–7384), III Proposition 9.2 on pp. 295–296 (lines
10583–10588). TAT66: Théorème 3.1 and the paragraph after it (lines 242–257). OAI26TCD: Lemma 13.1
and Proposition 13.2 on printed pp. 62–63 (lines 3084–3133), and 5.3 describes them correctly.
OAI26lib: every declaration the README names exists in the file it names (Spec, Definition, Nis,
PointSupport, Strict, Surface, StrictPush, RelPic, Retract, Lift, PrimaryFiniteness, SurfaceBr,
Base); the instance of `MinSha` takes eleven class inputs and `Mu.SurfaceBr` five
(Assembly/BirchSwinnertonDyer.lean), `finite_primary` is private and calls
`Resolution.curve_model`, and the prime is chosen above `n + p` (PrimaryFiniteness.lean), as 5.2
says.

Filed text: 10 sections compared (§§1–10 of board issue 41545, with its scope, notation and classes paragraphs and its seven additions); departures: none. The filed route of §9(a) takes its model from ResolutionInPositiveCharacteristic given (R₀); the README records that citation (now §9.2(c) there) and states the route through DivisorClassesOnSurfacesOverFiniteFields §5.1(a), and the filed addition (ii) to MotivesAndAlgebraicCycles §7.2 is 4.2 here because its route needs Layers 2–4: both were decided in the accepted design and checked by its two reviews, and both carry the filed statements whole.

## Not verifiable

- Whether the added declaration for SchemeAndStackFoundations §3.9 elaborates: this pass runs no
  Lean. Its imports exist at the pins and its binders were read against the library.
- The remaining files of OAI26lib that the README names only as the library's own route (Approx,
  Cont, HenselCompare, StatementComparison/EtalePullback, GlobalFunctionFields other than Base):
  not opened; no stated result rests on them.
- The full file list of the OAI26lib folder: only the files in the sources cache were read, so the
  comparison of arrangement is against those.

## Source issues

- none

## For the human reviewers

- Filed §§3(a) and 9(c) (board issue 41545) are written without hypothesis; README 5.1 and 5.2 state them given Strong(p). Both design reviews judged this the filed status ("proved given its classes").
- Jacobian retracts are stated in DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a), one place later in the merge order; here they are the hypothesis JR (README Conventions, 5.2(c)).
- Licence: `sources.toml` records the two OpenAI sources with class `author-page` at a GitHub raw address; the repository's licence file is Apache 2.0 and its texts are machine-written.
- Not tested: the complete file list of the OAI26lib folder was not read; arrangement was compared against the 42 cached files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9685d1c3b7885fec9c1c60481454ae12148b5272", "job": "RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

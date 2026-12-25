<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45004#issuecomment-8053780530 -->
Red team round 1 pass a (claude) of 9685d1c

Verdict: needs_changes

**Source independence:** 9 passages compared with 5 sources (OAI26TCD §13.1 against 5.3 and 5.1; MilneADT II 5.5 against 2.1 and the unit §6.16; TAT66 §3 against 3.2 and 4.2; Stacks 59.53.1, 59.57.6, 59.82.6 against 3.1(c), 1.2(d) and the unit §2.27; OAI26lib Spec.lean and PrimaryFiniteness.lean against 1.3, 2.3 and 5.2), none shared beyond formulae and names of hypotheses; largest share OAI26lib, 15 of about 27 locators; contents compared with the file list of OAI26lib's folder FunctionFieldBSD/TateShafarevich: independent (Spec.lean is split between 1.3 and 2.3, Surface.lean between 3.1 and 3.4, 1.1 and 1.2 each gather four or five files of other folders, and the order 2.1, 2.2 → 4.1 and 3.1 → 3.2 → 3.4 → 4.2 → 5.2 is forced by the `*Needs:*` lines).

**Research link:** 4.2 is the direction "finite Brauer group of a regular fibred surface gives finite Ш" of the Artin–Tate comparison (Tate 1966, Séminaire Bourbaki 306, §3; Milne, Arithmetic Duality Theorems, 2006, II 5.5 and III 9.2), an input to the Birch and Swinnerton-Dyer formula over function fields; README 4.2 and 5.3, and those sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for 4.2, 5.1 and 5.2, carried by OAI26lib and OAI26TCD (github.com/openai/math, not refereed). Field: arithmetic geometry. Classical inputs read in Tate, Séminaire Bourbaki 306 (1966, Numdam) and Milne, Arithmetic Duality Theorems (BookSurge, 2006).

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Part (a) of the new SchemeAndStackFoundations §2.26 asks for the exactness of the five-term Leray sequence, which the pinned Tau Ceti already proves

   An implementer who opens the new section finds two things under "Prove": (a) exactness of
   `0 → H¹(D, f_*A) → H¹(C, A) → H⁰(D, R¹f_*A) → H²(D, f_*A) → H²(C, A)` and (b) the split form given a
   retraction. Clause (a) is not work to be done. The unit's own route says so ("(a) is Tau Ceti's
   five-term exactness"), and the four declarations it names are at the pin:
   `CategoryTheory.Sheaf.H.lerayEdge_one_injective` (TauCeti/CategoryTheory/Sites/SheafCohomology/Leray/Edge/Basic.lean)
   and `CategoryTheory.Sheaf.H.exact_lerayEdge_one_lerayFiveTermMap`,
   `CategoryTheory.Sheaf.H.exact_lerayFiveTermMap_lerayTransgression`,
   `CategoryTheory.Sheaf.H.exact_lerayTransgression_lerayEdge_two`
   (TauCeti/CategoryTheory/Sites/SheafCohomology/Leray/FiveTerm/Basic.lean), stated for an adjunction
   `pb ⊣ pf` of abelian sheaves with `pb` exact and the comparison of constant sheaves an isomorphism, of
   which a morphism of sites is an instance. The README agrees with itself against the unit: its Scope
   lists the same four declarations under "Already in the library", while its entry for §2.26 under the
   contracts from SchemeAndStackFoundations (line 1007) and the unit both present the exactness as part of
   what the new section states. The filed text (its §4, board issue 41545) says in so many words that Tau
   Ceti has the exact sequence and that the clause on a retraction is what the addition adds. A statement
   of a new section that the pin already proves is cited, not set as a target.

   Smallest repair, in `additions/split-low-degree-leray.md`: keep the display, but take it out of the
   "Prove": for example "By Tau Ceti's five-term exactness (the four declarations), the sequence … is
   exact, its first and last maps being the edge maps of §2.2. Prove: suppose moreover given … Then every
   edge map is split injective, …"; drop the label (a), or keep the labels and say that (a) is recalled.
   In the README, the contract entry for §2.26 then reads "the five-term sequence (Tau Ceti, above) …;
   §2.26: given moreover …", and the route of 3.2(d), which cites "§2.26(a)" for the kernel of `edge_f`,
   cites the Tau Ceti declaration `exact_lerayEdge_one_lerayFiveTermMap` (or "the five-term sequence
   recalled in §2.26"). Tested on the instance of 3.2(d): for `ℙ¹_k → Spec k` the kernel of
   `Pic ℙ¹_k = ℤ → H⁰(k, R¹f_*𝔾_m) = ℤ` is the image of `H¹(k, 𝔾_m) = 0`, which is exactly what the pinned
   exactness at `H¹(C, A)` gives; nothing of (b) is needed for it.

One finding (P2), three small corrections and two format notes. The finding is in a supplier unit, not
in the roadmap's own sections; every statement of the README and of the seven units was recomputed on
the instances of the table below and none failed.

## C01 — Five `*Needs:*` lines name the new supplier sections by layer and in words, not by the ids the package gives them

The `*Needs:*` lines of 2.1, 2.3, 3.2, 3.4 and 5.1 (lines 299, 372, 515, 579 and 775) read
"SchemeAndStackFoundations Layer 2 (its section on …)", "NeronModelsAndSemistableAbelianVarieties
Layer 6 (its section on …)", and so on, while the routes, the Dependencies paragraphs, Scope and the
supplier contracts of the same README give the exact sections (§§2.26, 2.27, 3.9; §6.16; §2.7; §7.28).
A reader of a `*Needs:*` line alone gets a whole layer where one section is used, and once the units
are in the suppliers the line no longer says what the paragraph under it says. When the package is
ported, after the units are applied, each of the five clauses should carry the id (for 2.1:
"SchemeAndStackFoundations §§2.1 and 2.27; NeronModelsAndSemistableAbelianVarieties §6.16"), in the form
the Dependencies paragraphs already use.

## C02 — 4.2(b) states a result about the Jacobian, but its `*Needs:*` line and the contract entry for JacobianChallenge place the Jacobian in Conventions and Checks only

4.2(b) asserts that for `A` the Jacobian of `C` one may take `n = 1`, and its route proves this from
`Pic C_(K^s) = J(K^s) ⊕ ℤ` and "3.5(c) and its second Check". The object is that of JacobianChallenge
§D.8 (named only in the Check of 3.5, line 626), and the step is a Check used as a proof step; the
`*Needs:*` line of 4.2 (line 715) has no JacobianChallenge entry, and the contract entry (lines 1076–1079) says
§D.8 is used "in Conventions and Checks". Add "JacobianChallenge §D.8" to the `*Needs:*` line of 4.2 and
to its Dependencies sentence, and let the contract entry say "and in 4.2(b)". Of the same kind, used by
a Check only and not marked so: SchemeAndStackFoundations §2.11 in the Checks of 1.2, and
DivisorClassesOnSurfacesOverFiniteFields §4.2 in the Check of 2.3 (that one is on the `*Needs:*` line of
1.2, not of 2.3).

## C03 — Milne's Lemma II.5.5 is described as a statement "over number rings"; it is stated for a global field, function fields included, and for an abelian scheme over an open `U`

In the route of 2.1 (line 285) the comparison reads "Milne, *Arithmetic Duality Theorems*, II, Lemma 5.5
and (5.5.1), pp. 201–202, over number rings, and III, Proposition 9.2, pp. 295–296, over curves over
finite fields". Chapter II, §2 of that book fixes a global field `K`, with `X` the spectrum of the ring
of integers or the smooth complete curve over the constant field (MilneADT line 6063), §5 keeps that
notation with `𝒜` an abelian scheme over an open `U ⊆ X` (MilneADT line 7232), and Lemma 5.5 identifies
`H¹(U, 𝒜)` with the classes of `H¹(K, A)` trivial at the `K_v`, `v ∈ U` (MilneADT lines 7365–7379). So it
is the source of 2.3(b) in both the number-field and the function-field case, and 2.3 cites no
printed source. Replace "over number rings" by "for an abelian scheme over an open subscheme, over
number fields and function fields alike", and add the same locator to the route of 2.3(b).

## N01 — New section ids shared with other open work

SchemeAndStackFoundations §§2.26, 2.27, 2.28 and 3.9 are also the ids of sections that other open
roadmap pull requests and board packages add to that roadmap, each a different statement (for example
the open heads of TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and
DivisorClassesOnSurfacesOverFiniteFields each define a §2.26, and RankGapsOnThickCrosses a §2.27 and a
§2.28). The second to merge renumbers its addition and its citations; here that includes the citation of
"SchemeAndStackFoundations §2.27" inside the unit for NeronModelsAndSemistableAbelianVarieties §6.16.

## N02 — JR takes "an integer `n ≠ 0`", a Jacobian witness "`n ∈ ℕ`"

Conventions (line 95) and 3.5(b) (line 598) use different carriers for `n`; DivisorClassesOnSurfacesOverFiniteFieldsPartII
§3.8(a) has an integer. Say "a natural number `n ≠ 0`" in JR, or note that `b` may be replaced by `−b`.

## Verified sound

Read whole: `README.md` (1101 lines), `Suggested.lean` (64 lines, no declaration), `additions.json`, the
seven units and `additions/pic-onto-flat-monomorphism.lean`, `sources.toml`, the filed text, and the
reports of the earlier rounds. Counts: 0 declarations of `Suggested.lean` and 1 supplier declaration
read; 15 README targets (1.1–5.3) and 7 units read; 14 printed locators verified in 4 sources and 51
declaration names of the formal library found in 15 of its files; the 35 Checks of the README and the
21 of the units recomputed; 55 supplier citations on `*Needs:*` lines and 11 in prose resolved (table
below); 42 library names found at the pins.

**Headline theorems** (from the Summary): the ℓ-primary implication (4.2), finite ℓ-primary Brauer
groups from the strong property (5.1), the minimal finiteness statement (5.2). None is stated in
`Suggested.lean`; its module docstring names each and the carrier it lacks. I found no carrier at the
pins for the étale sheaf of a commutative group scheme with values in `AddCommGrpCat` on
`AlgebraicGeometry.Scheme.smallEtaleTopology`, nor for the strong property (the Lean file of
TwistedBundlesAndHermitianPencils, at its open head, records it as not statable), and the Lean file of
DivisorClassesOnSurfacesOverFiniteFields states no `Ш` either. No padding: the file declares nothing.
The supplier declaration `TauCetiRoadmap.SchemeAndStackFoundations.Picard.lineBundleClass_pullback_surjective_of_flat_mono`
has the binders of the unit (locally noetherian, stalks domains and unique factorisation monoids, `Y`
noetherian, `j` flat and a monomorphism) and uses `TauCeti.AlgebraicGeometry.LineBundleClass.pullback`,
which exists (TauCeti/AlgebraicGeometry/LineBundle/Functoriality.lean); it is not a one-lemma
consequence of anything I found at the pins. I ran no Lean (read-only pass), so no elaborated types
were compared by me.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, primary parts | `M = ℤ/12`, `ℓ = 6, 1, 0` | `36·M = 0`, so `M[6^∞] = M = ℤ/4 ⊕ ℤ/3`; `1^k·g = g`, so `M[1^∞] = 0`; `0¹·g = 0`, so `M[0^∞] = M` (Mathlib `AddCommGroup.primaryComponent`, by `to_additive` of `CommGroup.primaryComponent`, defined for every natural number) | holds | none |
| 1.1(a) | `ℙ¹` over `𝔽_4`, places of degree 1 and 3 | `deg B = 2`; `q_v = 4, 64`; `deg v = 2, 6`; `2 ∣ 2, 6` | holds | none |
| 1.1(c), covers | Frobenius of `B` (purely inseparable) | finite flat of degree `p`; `B ×_B Spec K = Spec K^(1/p)`, a field | holds | none |
| 1.2, `Ш` | `A = 𝔾_m`, `A = 0`; stalk at a place | `H¹(K, 𝔾_m) = 0`; stalk `(O^sh_v)^×`, not `(κ(v)^s)^×` | holds | none |
| 2.1(b), (c) | `n = 1`, `F = 𝔾_m` | `H¹(Ô_v, 𝔾_m) = Pic Ô_v = 0 = H¹(κ(v), i⁻¹𝔾_m)`; (c) needs only that the square commutes | holds | none |
| 2.1(d) | `F = 𝔾_(m,B)` (not `η_*`), `F = η_*𝔾_m` | `nis = Pic B ≠ 0` against `Ш(𝔾_m) = 0`; `H¹(B, η_*𝔾_m) = 0` from the divisor sequence | hypothesis needed; holds | none |
| 2.2 | `F = (i_v)_*ℤ/n`; infinitely many closed points | `H¹ = Hom(Ẑ, ℤ/n) = ℤ/n`; the support of a section over a quasi-compact étale chart is finite | holds | none |
| 2.3(b) | `U = B`, `G = E₀ × ℙ¹` | `H¹(ℙ¹, E₀) ≅ Ш = 0`, the value in the Check of DivisorClassesOnSurfacesOverFiniteFields §4.2 | holds | none |
| 2.3(c) | `K′/K` purely inseparable | `K_w/K` separable, so `K′ ⊗_K K_w` reduced, `= ∏_(v ∣ w) K′_v` | holds | none |
| 3.1 definition | `T = Spec k^s ⊔ Spec k^s`; a closed immersion; absolute Frobenius; `Spec K^(1/p) → Spec K` | an open neighbourhood of `t` has no section, so `T` must be local; `κ(v)^s ≠ O^sh_v`; `ϖ` is not a `p`-th power in `O^sh_v`; no `K^(1/p) → K^s` over `K` | the three are excluded | none |
| 3.1(b), last clause | DVR; nodal cubic | `O^sh_v ⊗ K = O^sh_v[1/ϖ]`; two minimal primes give a product of two fields | domain hypothesis needed | none |
| 3.1(c) | `ℙ¹ × S → S` | `Pic(ℙ¹_R) = Pic R × ℤ = ℤ` for `R` local | holds | none |
| 3.2(c), (d) | `id_S`; `ℙ¹_k`; real conic | `R(id) = 0`; `ℤ → ℤ` bijective, `Hom_cont(G_k, ℤ) = 0`; image `2ℤ` | section needed; holds | none |
| 3.4(a) | closed and generic geometric points | `Γ(X′, O) ⊆ Γ(Y′, O) = Frac O^sh`, and the section puts it in `O^sh`; at the generic point `O^sh = K^s` | holds | none |
| 3.4(b) | constant family `C₀ × B` | `Pic(C₀ ×_k O^sh_v) → Pic(C₀ ×_k Frac O^sh_v)` onto (regular, flat monomorphism) | holds | none |
| 3.5(b), (c) | `(C, 0, n)`; `(C, Jac C, 1)`; `σ : t ↦ t²` | `a = b = 0`; `b(a(x)) = x − 0·c = x`; pullback commutes with degree | holds | none |
| 4.1 | `n = 0`; `n = 1`, `F = η_*A_K`; `ℓ = 6` composite | `gcd(0, ℓ) = ℓ = 1`, `Ш[1^∞] = 0`; hypothesis is finiteness of a group containing `Ш[ℓ^∞]`; `z = z′ + z″` with `ord z″` prime to 6, `d(z″)` both `6`-primary and of order prime to 6, so `0` | holds | none |
| 4.2 | `E₀ × ℙ¹`; `ℓ = p` | `br X = Br(E₀) = 0`; no step inverts `ℓ` | holds | none |
| 5.1 | `Y = ∅`, `Spec k`, `ℙ²`; non-split quadric | `T_ℓ H² = 0` (strong by TwistedBundlesAndHermitianPencils §4.2, last bullet); invariants spanned by `a + b = c₁(O(1, 1))` | holds | none |
| 5.1, weights | twist | eigenvalues on `H¹(ℚ_ℓ(1))` of absolute value `q^(−1/2) ≠ 1` | injective | none |
| 5.2 | `n = 6`, `p = 5`; `n = 0`; model | `13 > 11`, `13 ∤ 30`; no prime; the model of DivisorClassesOnSurfacesOverFiniteFields §5.1(a) is smooth projective of dimension 2 over `k` | holds | none |
| SSF §2.26(b) | spectral bookkeeping | split edge maps kill `d₂ : E^(0,1) → E^(2,0)` and `E^(1,1) → E^(3,0)`; `F¹H² ≅ E^(2,0) ⊕ E^(1,1)` | holds; (a) is R01 | R01 |
| SSF §2.27 | `R = κ`; `ℤ_p` with `𝔾_m`, `q = 0, 1`; `ℤ_(p)` with `ℤ/2` | identity; `ℤ_p^×`, `0`; not henselian, fails | holds | none |
| SSF §2.28 | `Spec 𝔽_q`, `ℤ`, `d = 0`; curve, `ℚ`, `d = 0` supported at points | `H⁰ = ℤ`, `H² = ℚ/ℤ`; `⊕_v Hⁱ(κ(v), V_v) = 0` for `i > 0` | holds | none |
| SSF §3.9 | Dedekind localisation; DVR; quadric cone | `Pic R → Pic S⁻¹R` onto; `0 → 0`; `0 → ℤ/2` not onto | factoriality needed | none |
| NM §6.16 | `A = ℤ/2` on a curve, constant quadratic class; `A = 𝔾_m` | nonzero at `κ(v)` iff `[κ(v) : k]` odd iff nonzero over `K_v`; `0` | holds | none |
| GAEC §2.7 | `Spec k`, `ℤ/m`; `ℤ`; real conic | `H¹ = ℤ/m`; `H¹(k, ℤ) = 0` against cokernel `ℤ`; cokernel `ℤ/2` | torsion needed; holds | none |
| MAC §7.28 | `Spec k`; `ℙ¹`; `E × E`, `E` ordinary | `0`; `ℤ_ℓ`; eigenvalue `1` with multiplicity `4 = ρ`, `α²/q ≠ 1` | holds | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes: bases, places, every base is good | |
| 1.2 | SchemeAndStackFoundations §0.14 | main | yes: `henselian_smooth_lifting` | |
| 1.2 | SchemeAndStackFoundations §2.1 | main | yes: pullback on cohomology | |
| 1.2 | SchemeAndStackFoundations §2.15 | main | yes: `etale_galois_comparison` | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | open head | yes: `Ш` over all places, completions | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes: restriction data, `Ш(A/K; R) = Ш(A/K)` for every `R` | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.7 | open head | yes: joint (b), a named input there | its hypotheses there are `(P_L)` and (R); 1.3 cites its conclusion only |
| 2.1 | SchemeAndStackFoundations §2.1 | main | yes | |
| 2.1 | SchemeAndStackFoundations Layer 2 (§2.27) | unit of this package | yes: all bounded-below complexes, `R = Ô_v` | C01 |
| 2.1 | NeronModelsAndSemistableAbelianVarieties Layer 6 (§6.16) | unit of this package | yes: a base is integral, regular, of dimension one, of finite type over `ℤ` | C01 |
| 2.2 | SchemeAndStackFoundations §2.5 | main | yes: `cohomology_filtered_colimits` | |
| 2.2 | SchemeAndStackFoundations §2.11 | main | yes: `finite_pushforward_exact` | |
| 2.3 | SchemeAndStackFoundations §§0.14, 0.31, 1.15, 2.3, 2.11 | main | yes (headings and named statements read) | |
| 2.3 | SchemeAndStackFoundations Layer 2 (§2.27) | unit | yes | C01 |
| 2.3 | NeronModelsAndSemistableAbelianVarieties Layer 6 (§6.16) | unit | yes: applied to a window | C01 |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | main | yes: `H¹(𝔽_q, H) = 1` for smooth connected `H` | |
| 3.1 | SchemeAndStackFoundations §§2.1, 2.15 | main | yes: `higherDirectImage_iso_sheafify`, `etale_cohomology_limits` | |
| 3.2 | SchemeAndStackFoundations §§2.1, 2.2, 2.11 | main | yes: `leray_spectral_sequence` with edge maps, `hilbert90` | |
| 3.2 | SchemeAndStackFoundations Layer 2 (§2.26) | unit | yes for (b); (a) is the pinned library's | R01, C01 |
| 3.4 | AlgebraicModuliForArithmeticGeometry §7.2 | main | yes: `universal_functions` | |
| 3.4 | PurityForFlatCohomology §7.4 | main | yes: regular local rings are factorial | |
| 3.4 | SchemeAndStackFoundations Layer 3 (§3.9) | unit | yes | C01 |
| 3.5 | SchemeAndStackFoundations §2.15 | main | yes | |
| 4.1 | SchemeAndStackFoundations §§2.1, 2.15 | main | yes | |
| 4.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | open head | yes: (a) regular projective model, smooth over the finite field, with a section | C02 for JacobianChallenge §D.8 |
| 5.1 | TwistedBundlesAndHermitianPencils §4.2 | open head | yes: strong at `ℓ`, `T_ℓ = 0` implies strong | |
| 5.1 | TwistedBundlesAndHermitianPencils §5.3 | open head | yes: (a), and the quadric Check | |
| 5.1 | DeligneWeightsAndPurity §4.3 | main | yes: weight `i`, smooth projective, not necessarily connected | |
| 5.1 | EtaleCohomologyFoundations §F.3 | main | yes: finiteness for proper over separably closed | |
| 5.1 | GaloisActionOnEtaleCohomology Layer 2 (§2.7) | unit | yes: (a) with `μ_(ℓⁿ)` | C01 |
| 5.1 | MotivesAndAlgebraicCycles Layer 7 (§7.28) | unit | yes | C01 |
| 5.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | open head | yes | |
| 5.2 | TwistedBundlesAndHermitianPencils §4.2 | open head | yes | |
| SSF §§2.26–2.28, 3.9 | their own §§0.14, 2.1, 2.2, 2.5, 2.11, 2.15, 3.4 | main | yes (`classGroup_picard_locallyFactorial`, `picard_excision_sequence` in §3.4) | |
| NM §6.16 | SchemeAndStackFoundations §§0.13–0.15, 0.31, 2.2, 2.15 | main | yes: `henselization_recognition`, `henselian_smooth_lifting`, `popescu_desingularization`, `etale_cohomology_limits` | |
| NM §6.16 | SchemeAndStackFoundations §2.27 | unit of this package | yes | N01 |
| GAEC §2.7 | SchemeAndStackFoundations §§2.5, 2.11, 3.6 | main | yes; §3.6 is the curve case | its own §§2.2, 2.5 read: discreteness and the spectral sequence over a field |
| MAC §7.28 | SchemeAndStackFoundations §§2.11, 2.15 | main | yes: Kummer sequences, Hochschild–Serre | |
| MAC §7.28 | EtaleCohomologyFoundations §F.3 | main | yes | |
| prose only | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a); ResolutionInPositiveCharacteristic §§8.1, 9.2(c), 9.3(b); MotivesAndAlgebraicCycles §7.2; NeronModelsAndSemistableAbelianVarieties §6.4b; AlgebraicModuliForArithmeticGeometry §§7.6.1, 7.6.1a; ComplexComparisonPartII §C3.2d.4; JacobianChallenge §§D.8, E.2 | open heads and main | yes: each section exists and says what the sentence says | Part II is later in the merge order and is on no `*Needs:*` line |

**Library names at the pins** (all found): Mathlib `AlgebraicGeometry.Scheme.smallEtaleTopology`,
`pointSmallEtale`, `isConservative_pointSmallEtale`, `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`
(flat, quasi-compact, surjective, mono), `AlgebraicGeometry.IsProper.eq_valuativeCriterion`,
`Algebra.FormallySmooth.exists_kerProj_comp_eq_id`, `CommGroup.primaryComponent` with its additive form,
`ContinuousCohomology.tateShafarevich`, `CategoryTheory.GrpObj`, `CategoryTheory.IsCommMonObj`,
`CategoryTheory.Sheaf.H`, `AdicCompletion`, `IsDiscreteValuationRing`, `HenselianLocalRing`; Tau Ceti `GmEtale`, `restrictSmallEtale`,
`Hom.smallEtalePushforward`, `Hom.smallEtalePullback`, `LineBundleClass`, `AbelianVariety` (proper,
geometrically integral), `IsProjective` with `IsProjective.isProper`,
`isRegularLocalRing_stalk_of_smooth`, the four Leray declarations, `Functor.sheafHigherDirectImage`,
the eleven strict-henselization and `CommRingCat` names of the contracts, `Scheme.galoisStalkMap`,
`isMulCommutative_uliftYonedaGrp_obj_obj`.

**Sources.** Stacks: Theorem 59.53.1 (03Q9), Lemmas 59.55.1 (03QO), 59.57.6 (0DV3), 59.82.6 (09ZH),
Theorem 59.82.7 (09ZI) say what the README and the units use (Stacks lines 3733, 3811, 4172, 7001,
7011). MilneADT: I, Remark 3.10, p. 47; II, Lemma 5.5 and (5.5.1), pp. 201–202; III, Proposition 9.2,
pp. 295–296 (lines 1791, 7365, 10583; C03 on the description). TAT66: Theorem 3.1, p. 424, and the
paragraph on its proof, p. 425 (lines 242–257). OAI26TCD: Lemma 13.1, p. 62, Proposition 13.2 and its
proof, pp. 62–63 (lines 3084–3133); the seven items of 5.3 agree with that proof. OAI26lib: every
declaration the README names is in the file it names (for example `MinSha`, `ShaOpen`, `Window.endKer`
in Spec.lean; `finite_primary`, `Base.infinite_K` and the instance of `MinSha` in PrimaryFiniteness.lean,
whose ten class variables with `JacobianRetract` make the eleven inputs of 5.2; `MinSha.functionBSD` in
Assembly/BirchSwinnertonDyer.lean, a term with no hypotheses).

**Policy.** The pull request changes only the package folder (README, Lean file, manifest, units,
reports). No pull-request number, process narrative, `lemma`, `set_option`, algorithm or machine path in
the README, the Lean file or the units; every target has a locator; no hidden text in the units; no unit
carries a record line.

**Mechanical checks.** Dependency check:

```
depcheck: 125 roadmaps, 573 edges, 0 problem(s)
```

Section check (its first line says that the citations of DivisorClassesOnSurfacesOverFiniteFields and
of TwistedBundlesAndHermitianPencils, which are not on main, were read at the heads of the open pull
requests that add them):

```
sections: 0 finding(s) against a839a259219e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Ownership.** Searched by object over main and the open heads: `R¹f_*𝔾_m` on the small étale site,
the split low-degree sequence, flat monomorphisms and Pic, the henselian comparison for all
coefficients, the Frobenius fibre sequence, Jacobian witnesses. No second owner. The step
"arithmetic surjectivity gives `T_ℓ H²(Y, 𝔾_m) = 0`" of MotivesAndAlgebraicCycles §7.28 occurs inside
the route of DivisorClassesOnSurfacesOverFiniteFields §2.2, not as a statement there.

Source independence: 9 passages compared with 5 sources (OAI26TCD §13.1 against 5.3 and 5.1; MilneADT II 5.5 against 2.1 and the unit §6.16; TAT66 §3 against 3.2 and 4.2; Stacks 59.53.1, 59.57.6, 59.82.6 against 3.1(c), 1.2(d) and the unit §2.27; OAI26lib Spec.lean and PrimaryFiniteness.lean against 1.3, 2.3 and 5.2), none shared beyond formulae and names of hypotheses; largest share OAI26lib, 15 of about 27 locators; contents compared with the file list of OAI26lib's folder FunctionFieldBSD/TateShafarevich: independent (Spec.lean is split between 1.3 and 2.3, Surface.lean between 3.1 and 3.4, 1.1 and 1.2 each gather four or five files of other folders, and the order 2.1, 2.2 → 4.1 and 3.1 → 3.2 → 3.4 → 4.2 → 5.2 is forced by the `*Needs:*` lines).

Research link: 4.2 is the direction "finite Brauer group of a regular fibred surface gives finite Ш" of the Artin–Tate comparison (Tate 1966, Séminaire Bourbaki 306, §3; Milne, Arithmetic Duality Theorems, 2006, II 5.5 and III 9.2), an input to the Birch and Swinnerton-Dyer formula over function fields; README 4.2 and 5.3, and those sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for 4.2, 5.1 and 5.2, carried by OAI26lib and OAI26TCD (github.com/openai/math, not refereed). Field: arithmetic geometry. Classical inputs read in Tate, Séminaire Bourbaki 306 (1966, Numdam) and Milne, Arithmetic Duality Theorems (BookSurge, 2006).

Filed text: 10 sections compared (§§1–10 of board issue 41545, with its scope, notation and class paragraphs and its seven additions); departures: none (R01 brings the unit for SchemeAndStackFoundations §2.26 back to what the filed §4 says the addition adds; the statements carried given Strong(p) and JR, and the model taken from DivisorClassesOnSurfacesOverFiniteFields §5.1(a), are as the accepted design has them and are listed for the human reviewers).

## Not verifiable

- Elaboration of `Suggested.lean` and of the supplier declaration: this pass runs no Lean.
- The sentences of 2.1 on the formal library's own route through Approx.lean, Cont.lean and
  HenselCompare.lean: those three files are not among the texts I could read; the other files named were.
- The displayed exact sequence of TAT66, Theorem 3.1: the scan's display is not legible in the text I
  read; the hypotheses and the paragraph on the proof are.

## Source issues

- none

## For the human reviewers

- Filed §§3(a) and 9(c) (board issue 41545) are written without hypothesis; README 5.1 and 5.2 state them given Strong(p), and 5.2(c) given JR. The formal library's term `MinSha.functionBSD` has no hypothesis.
- By the README's own paragraphs (lines 766–767, 809–813), 5.1 and 5.2 also follow, in stronger form and without JR, from TwistedBundlesAndHermitianPencils §5.3(a) with DivisorClassesOnSurfacesOverFiniteFields §§1.2(a), 2.2 and 5.2.
- Two filed additions are used by no route of this roadmap: SchemeAndStackFoundations §2.28 (4.1 proves its case of bound 0 directly) and clause (b) of GaloisActionOnEtaleCohomology §2.7 (5.1 uses TwistedBundlesAndHermitianPencils §5.3(a)).
- Headline sources OAI26lib and OAI26TCD are machine-written and not refereed (README References); in scope by maintainers' decision 1 only.
- OAI26lib is under the Apache License 2.0 with an unfilled copyright line (filed text, licence field); the package quotes no line of it and declares no Lean name of it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9685d1c3b7885fec9c1c60481454ae12148b5272", "job": "RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

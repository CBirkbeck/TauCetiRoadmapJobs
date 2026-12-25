<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45004#issuecomment-8056459719 -->
Red team round 2 pass a (claude) of fadef7f

Verdict: accepted

**Source independence:** 11 passages compared with 5 sources (OAI26TCD §13.1 against 5.3 and 5.1; MilneADT II Lemma 5.5 and III Proposition 9.2 against 2.1, 2.3 and the unit §6.16; TAT66 §3 against 3.2 and 4.2; Stacks 59.53.1, 59.57.6, 59.82.6 against 3.1(c), 1.2(d) and the unit §2.27; the module docstrings of Lift.lean, Nis.lean, PointSupport.lean and StrictPush.lean of OAI26lib against 4.1, 2.1, 2.2 and 3.3), none shared beyond formulae and names of hypotheses; largest share OAI26lib, 15 of about 29 locators; contents compared with OAI26lib (a folder of Lean files with no order of its own; 13 files read, with their import lines): independent. The order 2.1, 2.2 → 4.1 and 3.1 → 3.2 → 3.4 → 4.2 → 5.2 is forced by the `*Needs:*` lines, Spec.lean is split between 1.3 and 2.3 and Surface.lean between 3.1 and 3.4, and four of the library's files (Approx, Cont, HenselCompare, Low) are replaced by cited supplier sections.

**Research link:** 4.2 is the direction "finite Brauer group of a regular fibred surface gives finite Ш" of the Artin–Tate comparison (Tate 1966, Séminaire Bourbaki 306, §3; Milne, Arithmetic Duality Theorems, 2006, II 5.5 and III 9.2), an input to the Birch and Swinnerton-Dyer formula over function fields; README 4.2 and 5.3, and those sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for 4.2, 5.1 and 5.2, carried by OAI26lib and OAI26TCD (github.com/openai/math, not refereed). Field: arithmetic geometry. Classical inputs read in Tate, Séminaire Bourbaki 306 (1966, Numdam) and Milne, Arithmetic Duality Theorems (BookSurge, 2006).

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and three format notes, none blocking. The one finding
of round 1 is repaired, the small corrections of both round-1 passes are applied or answered with a
reason that holds, and no repair introduced an error. The full pass was run again on the README (16
numbered sections), the module docstring of `Suggested.lean` (the file declares nothing), the seven
supplier units and the one supplier declaration; every stated result was recomputed on the instances
of the table below and none failed.

Source independence: 11 passages compared with 5 sources (OAI26TCD §13.1 against 5.3 and 5.1; MilneADT II Lemma 5.5 and III Proposition 9.2 against 2.1, 2.3 and the unit §6.16; TAT66 §3 against 3.2 and 4.2; Stacks 59.53.1, 59.57.6, 59.82.6 against 3.1(c), 1.2(d) and the unit §2.27; the module docstrings of Lift.lean, Nis.lean, PointSupport.lean and StrictPush.lean of OAI26lib against 4.1, 2.1, 2.2 and 3.3), none shared beyond formulae and names of hypotheses; largest share OAI26lib, 15 of about 29 locators; contents compared with OAI26lib (a folder of Lean files with no order of its own; 13 files read, with their import lines): independent. The order 2.1, 2.2 → 4.1 and 3.1 → 3.2 → 3.4 → 4.2 → 5.2 is forced by the `*Needs:*` lines, Spec.lean is split between 1.3 and 2.3 and Surface.lean between 3.1 and 3.4, and four of the library's files (Approx, Cont, HenselCompare, Low) are replaced by cited supplier sections.

Research link: 4.2 is the direction "finite Brauer group of a regular fibred surface gives finite Ш" of the Artin–Tate comparison (Tate 1966, Séminaire Bourbaki 306, §3; Milne, Arithmetic Duality Theorems, 2006, II 5.5 and III 9.2), an input to the Birch and Swinnerton-Dyer formula over function fields; README 4.2 and 5.3, and those sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for 4.2, 5.1 and 5.2, carried by OAI26lib and OAI26TCD (github.com/openai/math, not refereed). Field: arithmetic geometry. Classical inputs read in Tate, Séminaire Bourbaki 306 (1966, Numdam) and Milne, Arithmetic Duality Theorems (BookSurge, 2006).

## The findings and corrections of round 1 at this head

| round-1 remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P2): the new SchemeAndStackFoundations §2.26 set the five-term exactness, which the pinned Tau Ceti proves, as a target | repaired | The unit now reads "Recall that the sequence … is exact … this is Tau Ceti's five-term exactness (…), stated for an adjunction of abelian sheaves with exact left adjoint and an isomorphism of the constant sheaf `ℤ` with its inverse image, and this section takes it as given. Prove: suppose moreover given a morphism of sites `s` …". README 3.2(d) cites "the five-term sequence of the Leray spectral sequence (SchemeAndStackFoundations §2.2), whose exactness SchemeAndStackFoundations §2.26 recalls from Tau Ceti", and the contract entry reads "it recalls the exactness … from Tau Ceti (above), and states: given moreover …". The four declarations are at the pin (TauCeti/CategoryTheory/Sites/SheafCohomology/Leray/Edge/Basic.lean and Leray/FiveTerm/Basic.lean), with the hypotheses the unit names. Recomputed on `ℙ¹_k → Spec k`: the kernel of `Pic ℙ¹_k = ℤ → ℤ` is the image of `H¹(k, 𝔾_m) = 0`. No new error. |
| passes a and b, C01: five `*Needs:*` lines name the added supplier sections by layer and in words | answered with a reason; the reason holds | The lines of 2.1, 2.3, 3.2, 3.4 and 5.1 are unchanged. The answer is that a `*Needs:*` id which only a unit of this package defines does not resolve until the unit is in the supplier. At this head the supplier READMEs on main end at SchemeAndStackFoundations §2.25 and §3.8, NeronModelsAndSemistableAbelianVarieties §6.15, GaloisActionOnEtaleCohomology §2.6 and MotivesAndAlgebraicCycles §7.27, so the reason is true. Not raised again; N02 records what the port owes. |
| pass a, C02 with pass b, C04 and N03: the Jacobian of 4.2(b) and two Check-only citations were on no `*Needs:*` line | repaired | `*Needs:*` of 4.2: "… DivisorClassesOnSurfacesOverFiniteFields §5.1; JacobianChallenge §D.8; …"; of 3.5: "JacobianChallenge §D.8 (the Jacobian of the second Check)"; of 1.2: "SchemeAndStackFoundations §§0.14, 2.1, 2.11 and 2.15"; of 2.3: "DivisorClassesOnSurfacesOverFiniteFields §4.2". The route of 4.2(b) names "the Jacobian `J` of JacobianChallenge §D.8, whose points over every field `K′ ⊇ K` are the degree-zero classes of `C_(K′)`". JacobianChallenge §D.8 on main is the Jacobian over any field, as `Pic⁰`. |
| pass a, C03: Milne's Lemma II.5.5 described as "over number rings" | repaired | 2.1: "for an abelian scheme over an open subscheme, over number fields and function fields alike"; 2.3(b): the same locator "with henselian local fields, and I, Remark 3.10, p. 47, for their completions". Opened: MilneADT lines 7365–7384 (Lemma 5.5 and (5.5.1), `K_v` the fraction field of `O^h_v`, printed pp. 201–202) and line 1791 (Remark 3.10). |
| pass b, C02: the last Check of 3.1 concluded the base-change isomorphism of (c) for every `i` | repaired | "pullback of line bundles, the map `res` of 3.2, therefore identifies `i⁻¹R¹f_*𝔾_m` with `R¹f′_*𝔾_(m,X′)` for every `i : S′ → S`. This is not the base change map of (c), whose target is `R¹f′_*(j⁻¹𝔾_(m,X))`". Recomputed: `Pic(ℙ¹_R) = Pic R × ℤ = ℤ` for `R` local; for `i` a closed point of a base the stalks of `j⁻¹𝔾_(m,X)` are units of two-dimensional (at closed points) strict henselizations, against one-dimensional ones for `X′`. True as written. |
| pass b, C03: the closing sentence of the route of 3.5 gave a reason the route does not use | repaired | "(c) uses the witness only at `K′ = k^s` and for automorphisms of `k^s` over `k`; the definition keeps the quantification over every field and every endomorphism of the formal library's `Witness` and of DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a), so that the conclusion of that section is a witness as it stands". Checked against `Witness` and `Witness.retract` (OAI26lib, TateShafarevich/Retract.lean) and §3.8(a) at its open head. |
| pass b, C05: the docstring listed the completions `K_v` among what the pins lack | repaired | "It needs two things the pins lack: the étale sheaf of abelian groups of a commutative group scheme …; and the restriction maps … The completions `K_v` themselves are definable at the pins". `TauCeti.Place.Completion` exists (TauCeti/FieldTheory/FunctionField/Place/Completion/Basic.lean). |
| passes a and b, N02: JR took an integer `n ≠ 0`, a witness `n ∈ ℕ` | repaired | Conventions: "a natural number `n ≠ 0` … whose integer `n ≠ 0` becomes `|n|` when `b` is replaced by `−b`"; 3.5(b): "with `b` replaced by `−b` when the integer there is negative". Computed: `(−b)(a(x)) = −n·x`. |
| passes a and b, N01: ids shared with other open work | stands as a note | N01 below. |

## C01 — The module docstring of `Suggested.lean` states the third headline for every Jacobian witness, where 5.2(b) asks `n ≠ 0`

The docstring's third item says that, given the strong property, "every abelian variety over `K`
with a Jacobian witness has a finite `ℓ`-primary part of `Ш(A/K)` for some prime `ℓ ≠ p`". By the
definition of 3.5(b), `(C, A, 0)` is a witness for every `A` and every pointed `C`, with
`a = b = 0` (`b(a(x)) = 0 = 0·x`), so read literally the sentence gives the conclusion for all
abelian varieties from the strong property alone, which is not what the roadmap's route proves: 5.2(a)
is empty for `n = 0` (its own Check), 5.2(b) asks "`n ≠ 0`", and the README's Summary says "up to a
nonzero integer `n`". A reader who takes the docstring as the statement to formalise would write a
theorem the plan of Layers 2–4 does not reach. Add the words "with `n ≠ 0`" after "a Jacobian
witness" in the docstring (lines 26–30 of `Suggested.lean`).

## N01 — Four of the ids the package adds to SchemeAndStackFoundations are added by other open work too

SchemeAndStackFoundations §§2.26, 2.27, 2.28 and 3.9 are also the ids of sections that other open
pull requests and board packages add to that roadmap, with other statements. The second to merge
renumbers its addition and its citations; here that includes the citation of SchemeAndStackFoundations
§2.27 inside the unit for NeronModelsAndSemistableAbelianVarieties §6.16. No open head adds a §6.16,
a GaloisActionOnEtaleCohomology §2.7 or a MotivesAndAlgebraicCycles §7.28.

## N02 — At the port the five `*Needs:*` clauses that name an added section in words take its id

Once the units are in their suppliers, the `*Needs:*` lines of 2.1, 2.3, 3.2, 3.4 and 5.1 (lines
302–305, 377–381, 528–530, 593–594 and 797–800) should read as their Dependencies paragraphs
already do: SchemeAndStackFoundations §§2.26, 2.27 and 3.9, NeronModelsAndSemistableAbelianVarieties
§6.16, GaloisActionOnEtaleCohomology §2.7, MotivesAndAlgebraicCycles §7.28.

## N03 — 5.3 names 2.1, 3.2 and 4.1 in its items (iv) and (vi); its `*Needs:*` line lists 3.5, 4.2, 5.1 and 5.2 only

Add them, or leave the line as it is if the comparison is read as commentary on 4.2 and 5.2.

## Verified sound

Read whole: `README.md` (1124 lines), `Suggested.lean` (66 lines, no declaration), `additions.json`,
the seven units and `additions/pic-onto-flat-monomorphism.lean`, `sources.toml`, the filed text, the
two round-1 reviews and the repair's report. Counts: 0 declarations of `Suggested.lean` and 1
supplier declaration read; 16 numbered sections (42 lettered targets) and 7 units read; 12 printed
locators verified in 4 sources (5 Stacks tags, 3 loci of MilneADT, 2 of TAT66, 2 of OAI26TCD) and
every declaration the README names found in the 13 files of OAI26lib I opened; the 35 Checks of
the README and the 21 of the units read, and those that enter the table below recomputed; the
supplier citations of the 57 rows of the table below resolved, and 21 further ones in prose; 43
library names found at the pins.

**Headline theorems** (from the Summary): the ℓ-primary implication (4.2), finite ℓ-primary Brauer
groups of surfaces from the strong property (5.1), the minimal finiteness statement (5.2). None is
stated in `Suggested.lean`; the module docstring names each and what it lacks. Checked at the pins:
the sheaf of points of a group object is `CategoryTheory.GrothendieckTopology.uliftYonedaGrp`, with
values in `GrpCat` (TauCeti/CategoryTheory/Sites/NonabelianCohomology/GrpObj.lean), and the only
`AddCommGrpCat`-valued sheaves on `AlgebraicGeometry.Scheme.smallEtaleTopology` built from group
schemes are `GmEtale`, `muEtale` and `GaEtale`, each the restriction of a big-site sheaf written by
hand; so the abelian sheaf `A_K` of 1.2 and the maps `res_v` are not a few simple definitions. The
strong property is recorded as not statable by the Lean file of TwistedBundlesAndHermitianPencils at
its open head, and the Lean file of DivisorClassesOnSurfacesOverFiniteFields at its open head states
no theorem about `Ш`. Nothing is padding: the file declares nothing. The supplier declaration
`TauCetiRoadmap.SchemeAndStackFoundations.Picard.lineBundleClass_pullback_surjective_of_flat_mono`
carries the unit's hypotheses (`IsLocallyNoetherian X`, every stalk a domain and a
`UniqueFactorizationMonoid`, `IsNoetherian Y`, `Flat j`, `Mono j`), uses
`TauCeti.AlgebraicGeometry.LineBundleClass.pullback` (TauCeti/AlgebraicGeometry/LineBundle/Functoriality.lean),
is written with full names after the supplier file's last `end`, where its `universe u` is still in
scope, and no declaration of that name exists in the supplier's file. I ran no Lean (read-only
pass), so no elaborated type was compared by me.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, `M[ℓ^∞]` | `M = ℤ/12`; `ℓ = 6, 1, 0`; the pinned definition | carrier `{g | ∃ k, ℓ^k • g = 0}` for any `ℓ : ℕ`, no primality instance (Mathlib/GroupTheory/Torsion.lean); `36·M = 0` so `M[6^∞] = M`; `1^k·g = g` so `0`; `0¹·g = 0` so `M` | holds | none |
| Conventions, maps over `η` | `𝔾_(m,B)`, `B = ℙ¹` | `Γ(B, O)^× = k^× ∌ t`; stalks at `Spec K^s` both `(K^s)^×` | holds | none |
| 1.1(a) | `ℙ¹` over `𝔽_4`, places of degree 1 and 3 | `q_v = 4, 64`; `deg v = 2, 6`; `deg B = 2` divides both | holds | none |
| 1.1(c) | absolute Frobenius of `B`; `R = 𝔽_p[ε]` | finite flat of degree `p`, generic fibre `Spec K^(1/p)`, one point; finitely many ring maps from a finitely generated algebra over a finite ring to a finite ring | holds | none |
| 1.2(a), (d) | `A = 𝔾_m` at a place; `A = 0` | stalk `(O^sh_v)^×`, containing `1 + m`; `H¹(K, 𝔾_m) = 0` | holds | none |
| 1.3 against the joint of the supplier | quantifiers | DivisorClassesOnSurfacesOverFiniteFields §10.7(b): every good base, all completions, every `A`, all restriction data, one `ℓ ≠ char K`; its §10.4: `Ш(A/K; R) = Ш(A/K)` for every `R` | agrees | none |
| 2.1(b) | `F = 𝔾_m`, `n = 0, 1` | `Ô_v^×` on both sides; `Pic Ô_v = 0 = H¹(κ(v), i⁻¹𝔾_m) = H¹(Ẑ, (O^sh_v)^×)` | holds | none |
| 2.1(d) | `F = 𝔾_(m,B)`; `F = η_*𝔾_m` | `nis = Pic B ≠ 0` against `Ш(𝔾_m) = 0`; `H¹(B, η_*𝔾_m) ↪ H¹(K, 𝔾_m) = 0`, and the divisor sequence `K^× → ⊕_v ℤ → Pic B → H¹(B, η_*𝔾_m) = 0` then makes `Pic B` the cokernel of the first map | hypothesis needed; holds | none |
| 2.2 | `F = (i_v)_*ℤ/n`; infinitely many closed points; a point of an étale chart over a closed point | `Hom(Ẑ, ℤ/n) = ℤ/n`; the fibre of an étale map over a closed point is finite and discrete, so the support of a section over a quasi-compact chart is a closed set of closed points, finite | holds | none |
| 2.3(b) | `U = B`, `G = E₀ × ℙ¹` | `H¹(ℙ¹, G) ≅ Ш = Br(E₀ × ℙ¹) = Br(E₀) = 0` | holds | none |
| 2.3(c) | `K′/K` purely inseparable of degree `p` | `K′ ⊗_K K_w = (O′ ⊗_(O_w) Ô_w)[1/ϖ] = ∏_(v ∣ w) K′_v`, one factor; the sheaf of the Weil restriction is the direct image along a finite map | holds | none |
| 3.1, definition | `T = Spec L`, `L/k` finite separable; an open neighbourhood of `t`; closed immersion of a place; absolute Frobenius | a section through the point forces `κ(t)` separably closed; an open with a section is all of `T`, so `T` is local; `κ(v)^s ≠ O^sh_v`; `ϖ` is not a `p`-th power | the wrong models are excluded | none |
| 3.1(a), flat monomorphisms | `η`; `T → Y` through the image | generisations lift along flat maps, so `T` lands in the image; base change is a surjective quasi-compact flat monomorphism | holds | none |
| 3.1(b), pullback of generic points | DVR; nodal cubic | a flat monomorphism from a field has a field as local ring at its image; `O^sh_v ⊗ K = O^sh_v[1/ϖ]`; at the node two minimal primes give two fields | domain hypothesis needed; holds | none |
| 3.1(c), (d) | `ℙ¹ × S → S`; `A = 𝔾_m` | stalks `ℤ`; `(O^sh_X)^× → (O^sh_Y)^×` bijective | holds | none |
| 3.2(b)–(e) | `id_S`; `ℙ¹_k`; the real conic without points | `R(id) = 0`; `ℤ → ℤ` bijective and `Hom_cont(G_k, ℤ) = 0`; image `2ℤ` | section needed; holds | none |
| 3.3 | `f = id` | the test is the stalk map itself | holds | none |
| 3.4(a) | closed and generic geometric points | `Γ(X′, O) ⊆ Γ(Y′, O) = Frac O^sh`, the section puts the constant in `O^sh`; at the generic point `Γ(Y_(K^s), O) = K^s` | holds | none |
| 3.4(b) | `C₀ ×_k B` | stalk map `Pic X′ → H⁰(S′, R(f′)) → H⁰(T′, R(g′))`, with `Pic X′ → Pic Y′` onto (`X′` regular, noetherian; `Y′ → X′` a flat monomorphism) and `edge_(g′)` onto | holds | none |
| 3.5(b), (c) | `(C, 0, n)`; `(C, A, 0)`; `(C, Jac C, 1)`; `σ : t ↦ t²` | `a = b = 0` in the first two; `b(a(x)) = x − 0·c = x`; both actions are pullback along `Spec σ`, left actions of `Gal(k^s/k)` | holds; C01 for the second instance | none in the README |
| 4.1 | `n = 0`; `ℓ = 6`; `P = A_K`, `n = 1`; `z` of order `N₁N₂`, `N₂` prime to `ℓ` | `gcd(0, ℓ) = ℓ = 1`; `ℓ^k z` comes from the torsion `H¹(B, E)`, so `z` is torsion; `d(z″)` is `ℓ`-primary and of order prime to `ℓ`, so `0`; `z′ ↦ n·x` and `n` is invertible on `ℓ`-primary groups | holds | none |
| 4.2 | `E₀ × ℙ¹`, `n = 1`; `ℓ = p`; `ℓ = 1` | `br X = 0`, so `Ш[ℓ^∞] = 0`; no step inverts `ℓ`; `M[1^∞] = 0` | holds | none |
| 5.1 | `Y = ∅`, `Spec k`, `ℙ²`; the non-split quadric; the twist | `T_ℓ H²(Y_Ω, 𝔾_m) = 0`, strong by the last bullet of TwistedBundlesAndHermitianPencils §4.2; invariants spanned by `a + b = c₁(O(1, 1))`; eigenvalues on `H¹(Y_Ω, ℚ_ℓ(1))` of absolute value `q^(∓1/2) ≠ 1` | holds | none |
| 5.2 | `n = 0`; `n = 6`, `p = 5`; `A = 0` | no prime is prime to `0`; `13 > 11`, `13 ∤ 30`; `Ш = 0` | holds | none |
| SchemeAndStackFoundations §2.26 | the composite of the edge map with the retraction; `id`; `ℙ¹_k`; the conic | `H^q(D, B) → H^q(C, f⁻¹B) → H^q(C, A) → H^q(D, s⁻¹A) → H^q(D, B)` is `H^q` of the identity of `B`; so `d₂ : E₂^(0,1) → E₂^(2,0)` and `d₂ : E₂^(1,1) → E₂^(3,0)` vanish, `E₂^(−1,2) = 0`, and `F¹H² = F²H² ⊕ E₂^(1,1)` | holds | none |
| SchemeAndStackFoundations §2.27 | `R = κ`; `ℤ_p` with `𝔾_m`, `q = 0, 1`; `ℤ_(p)` (not henselian) with `ℤ/2` | identity; `ℤ_p^×` and `0` on both sides; for `p` odd `H¹(Spec ℤ_(p), ℤ/2)` is infinite (one class for each quadratic field unramified at `p`) against `H¹(𝔽_p, ℤ/2) = ℤ/2` | holds; henselian needed | none |
| SchemeAndStackFoundations §2.28 | `Spec 𝔽_q`, `ℤ`, `d = 0`; `ℚ` on a field; the step "the image of the support has a closure of dimension `≤ d`" | `H⁰ = ℤ`, `H² = ℚ/ℤ`; `0` in positive degrees; the image is pro-constructible, so a generic point of its closure is a specialisation of a point of it, hence in it | holds | none |
| SchemeAndStackFoundations §3.9 | Dedekind localisation; DVR; quadric cone minus the vertex; `X` not quasi-compact | onto; `0 → 0`; `0 → ℤ/2` not onto; a point of `Z` with one-dimensional local ring is the generic point of `Z`, and a prime divisor of a locally factorial scheme is Cartier without quasi-compactness | factoriality needed; holds | none |
| NeronModelsAndSemistableAbelianVarieties §6.16 | `A = 0`, `𝔾_m`; `ℤ/2` with the constant quadratic class; the section `C → O^h_v` | zero; zero; nonzero at `κ(v)` exactly for `[κ(v) : k]` odd, and over `K_v` exactly then; the section sends `ϖ` to `ϖ`, so `Spec K^h_v → Spec C[1/ϖ]` and the class is a pullback of `0` | holds | none |
| GaloisActionOnEtaleCohomology §2.7 | `Spec k`, `ℤ/m`; `ℤ`; the real conic | `H¹ = ℤ/m`; cokernel `ℤ` against `H¹(k, ℤ) = 0`; `Pic X → (Pic X_ℂ)^G` is multiplication by 2 | torsion needed; holds | none |
| MotivesAndAlgebraicCycles §7.28 | `Spec k`; `ℙ¹`; `E × E`, `E` ordinary | `0`; `ℤ_ℓ`; eigenvalues `1` (four times), `α²/q`, `ᾱ²/q ≠ 1`, so the arithmetic group has rank `4 = ρ`; `M/N` torsion and torsion-free, so `0` | holds | none |

**Supplier citations of the `*Needs:*` lines.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes: bases, places, every base is good | |
| 1.2 | SchemeAndStackFoundations §0.14 | main | yes: `henselian_smooth_lifting` | |
| 1.2 | SchemeAndStackFoundations §2.1 | main | yes: pullback and higher direct images | |
| 1.2 | SchemeAndStackFoundations §2.11 | main | yes: `hilbert90` | used by a Check |
| 1.2 | SchemeAndStackFoundations §2.15 | main | yes: `etale_galois_comparison` | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | open head | yes: `Ш` over all places, completions and henselizations | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes: restriction data, `Ш(A/K; R) = Ш(A/K)` | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.7 | open head | yes: joint (b), a named input there | |
| 2.1 | SchemeAndStackFoundations §2.1 | main | yes | |
| 2.1 | SchemeAndStackFoundations Layer 2 (cohomology of henselian local rings with arbitrary coefficients) | unit of this package, §2.27 | yes: every bounded-below complex, `R = Ô_v` | N02 |
| 2.1 | NeronModelsAndSemistableAbelianVarieties Layer 6 (localization over a Dedekind scheme of finite type over `ℤ`) | unit of this package, §6.16 | yes: a base is integral, regular, of dimension one and of finite type over `ℤ` | N02 |
| 2.2 | SchemeAndStackFoundations §2.5 | main | yes: `cohomology_filtered_colimits` | |
| 2.2 | SchemeAndStackFoundations §2.11 | main | yes: `finite_pushforward_exact` | |
| 2.3 | SchemeAndStackFoundations §0.14 | main | yes | |
| 2.3 | SchemeAndStackFoundations §0.31 | main | yes: the completion map of a G-ring is regular | |
| 2.3 | SchemeAndStackFoundations §1.15 | main | yes: torsors, representability of torsor sheaves | |
| 2.3 | SchemeAndStackFoundations §2.3 | main | yes: torsor classes and `H¹` | |
| 2.3 | SchemeAndStackFoundations §2.11 | main | yes | |
| 2.3 | SchemeAndStackFoundations Layer 2 (henselian local rings) | unit, §2.27 | yes | N02 |
| 2.3 | NeronModelsAndSemistableAbelianVarieties Layer 6 (localization) | unit, §6.16 | yes: applied to a window | N02 |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | main | yes: (b), `H¹(𝔽_q, H) = 1` for `H` smooth connected | |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | open head | yes: its Check gives `Br(E₀ × ℙ¹) = Br(E₀) = 0` | used by a Check |
| 3.1 | SchemeAndStackFoundations §2.1 | main | yes: `higherDirectImage_iso_sheafify` | |
| 3.1 | SchemeAndStackFoundations §2.15 | main | yes: `etale_cohomology_limits` | |
| 3.2 | SchemeAndStackFoundations §2.1 | main | yes | |
| 3.2 | SchemeAndStackFoundations §2.2 | main | yes: `leray_spectral_sequence` with its edge maps | |
| 3.2 | SchemeAndStackFoundations §2.11 | main | yes: `hilbert90` | |
| 3.2 | SchemeAndStackFoundations Layer 2 (the split low-degree Leray sequence) | unit, §2.26 | yes | N02 |
| 3.4 | AlgebraicModuliForArithmeticGeometry §7.2 | main | yes: `universal_functions` | |
| 3.4 | PurityForFlatCohomology §7.4 | main | yes: regular local rings are factorial | |
| 3.4 | SchemeAndStackFoundations Layer 3 (surjectivity of Pic along flat monomorphisms) | unit, §3.9 | yes | N02 |
| 3.5 | SchemeAndStackFoundations §2.15 | main | yes | |
| 3.5 | JacobianChallenge §D.8 | main | yes: the Jacobian over any field, `Pic⁰` | used by a Check |
| 4.1 | SchemeAndStackFoundations §2.1 | main | yes | |
| 4.1 | SchemeAndStackFoundations §2.15 | main | yes | |
| 4.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | open head | yes: (a), a regular projective model, smooth over the finite field, with a section | |
| 4.2 | JacobianChallenge §D.8 | main | yes | |
| 5.1 | TwistedBundlesAndHermitianPencils §4.2 | open head | yes: strong at `ℓ`; `T_ℓ = 0` gives strong | |
| 5.1 | TwistedBundlesAndHermitianPencils §5.3 | open head | yes: (a), any dimension, components allowed | |
| 5.1 | DeligneWeightsAndPurity §4.3 | main | yes: weight `i` on `Hⁱ`, componentwise | |
| 5.1 | EtaleCohomologyFoundations §F.3 | main | yes: finite `Hⁱ` with finite coefficients over a separably closed field | |
| 5.1 | GaloisActionOnEtaleCohomology Layer 2 (the Frobenius fibre sequence) | unit, §2.7 | yes: (a) with `μ_(ℓⁿ)` | N02 |
| 5.1 | MotivesAndAlgebraicCycles Layer 7 (finite `ℓ`-primary Brauer groups from arithmetic surjectivity) | unit, §7.28 | yes | N02 |
| 5.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | open head | yes | |
| 5.2 | TwistedBundlesAndHermitianPencils §4.2 | open head | yes | |
| SchemeAndStackFoundations §2.26 (unit) | its own §§2.1, 2.2 | main | yes | |
| SchemeAndStackFoundations §2.27 (unit) | its own §§0.14, 2.1, 2.15 | main | yes | |
| SchemeAndStackFoundations §2.28 (unit) | its own §§2.1, 2.5, 2.11, 2.15 | main | yes | |
| SchemeAndStackFoundations §3.9 (unit) | its own §3.4 | main | yes: `classGroup_picard_locallyFactorial`, `picard_excision_sequence` | |
| NeronModelsAndSemistableAbelianVarieties §6.16 (unit) | its own 6.4b | main | yes: `L_S(A)`, the smooth-group comparison; the Milne locators are those of 6.4b | |
| NeronModelsAndSemistableAbelianVarieties §6.16 (unit) | SchemeAndStackFoundations §§0.13–0.15, 0.31, 2.2, 2.15 | main | yes: `henselization_recognition`, `henselian_smooth_lifting`, `popescu_desingularization`, `IsGRing.henselization_adicCompletion` (finite type over `ℤ`), `etale_cohomology_limits` | |
| NeronModelsAndSemistableAbelianVarieties §6.16 (unit) | SchemeAndStackFoundations §2.27 | unit of this package | yes | N01 |
| GaloisActionOnEtaleCohomology §2.7 (unit) | its own §§2.2, 2.5 | main | yes: discreteness for quasi-compact quasi-separated schemes; the spectral sequence for sheaves of `Λ`-modules, `Λ = ℤ` included | |
| GaloisActionOnEtaleCohomology §2.7 (unit) | SchemeAndStackFoundations §§2.5, 2.11, 3.6 | main | yes | |
| MotivesAndAlgebraicCycles §7.28 (unit) | SchemeAndStackFoundations §§2.11, 2.15 | main | yes | |
| MotivesAndAlgebraicCycles §7.28 (unit) | EtaleCohomologyFoundations §F.3 | main | yes; MotivesAndAlgebraicCycles cites that roadmap already, and it does not cite MotivesAndAlgebraicCycles | |

In prose only, each opened and saying what the README says of it:
DivisorClassesOnSurfacesOverFiniteFields §§1.2(a), 2.2, 5.2, 10.1, 10.6, 10.8 and its Conventions (its
`Br` is the torsion of `H²(−, 𝔾_m)`); DivisorClassesOnSurfacesOverFiniteFieldsPartII §§3.8(a) and 3.9
(an integer `n ≠ 0`, every field and every endomorphism); TwistedBundlesAndHermitianPencils §§1.3, 4.5
and 5.2; ResolutionInPositiveCharacteristic §§8.1, 9.2(c) and 9.3(b); AlgebraicModuliForArithmeticGeometry
§§7.6.1 and 7.6.1a (`sectionPicardSplit`); ComplexComparisonPartII §C3.2d.4; JacobianChallenge §E.2;
MotivesAndAlgebraicCycles §7.2; NeronModelsAndSemistableAbelianVarieties §6.4b.
DivisorClassesOnSurfacesOverFiniteFieldsPartII is later in the merge order; it is on no `*Needs:*`
line, in no Dependencies paragraph and in no contract entry.

**Library names at the pins** (all found, with their namespaces): Mathlib
`AlgebraicGeometry.Scheme.smallEtaleTopology`, `pointSmallEtale`, `isConservative_pointSmallEtale`,
`AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`, `AlgebraicGeometry.IsProper.eq_valuativeCriterion`,
`Algebra.FormallySmooth.exists_kerProj_comp_eq_id`, `CommGroup.primaryComponent` and
`AddCommGroup.primaryComponent`, `ContinuousCohomology.tateShafarevich`, `CategoryTheory.GrpObj`,
`CategoryTheory.IsCommMonObj`, `CategoryTheory.Sheaf.H`, `AdicCompletion`, `IsDiscreteValuationRing`,
`HenselianLocalRing`; Tau Ceti `GmEtale`, `restrictSmallEtale`, `Hom.smallEtalePushforward`,
`Hom.smallEtalePullback`, `LineBundleClass`, `AbelianVariety`, `IsProjective` and
`IsProjective.isProper`, `isRegularLocalRing_stalk_of_smooth`, the four Leray declarations,
`Functor.sheafHigherDirectImage`, `TauCeti.StrictHenselization.algebra`,
`isStrictlyHenselianLocalRing_algebra`, `maximalIdeal_eq_map`, `isRegularLocalRing`
(TauCeti/RingTheory/RegularLocalRing/StrictHenselization.lean), `isDiscreteValuationRing_algebra`,
`neighbourhoodLimitConeIsLimit`, `TauCeti.Henselization.algebra`, the four `CommRingCat` names,
`Scheme.galoisStalkMap`, `isMulCommutative_uliftYonedaGrp_obj_obj`, `TauCeti.Place.Completion`.

**Sources.** Stacks: Theorem 59.53.1 (03Q9), Lemmas 59.55.1 (03QO), 59.57.6 (0DV3), 59.82.6 (09ZH)
and Theorem 59.82.7 (09ZI) say what the README and the units use (Stacks lines 3733, 3811, 4172,
7001, 7011). MilneADT: I, Remark 3.10 (line 1791); II, Lemma 5.5 and (5.5.1) (lines 7365–7384,
printed pp. 201–202); III, Proposition 9.2 (lines 10583–10593, printed pp. 295–296). TAT66: Theorem
3.1 and the paragraph on its proof (lines 242–257). OAI26TCD: Lemma 13.1 and Proposition 13.2 with
its proof (lines 3084–3133, printed pp. 62–63); the seven items of 5.3 agree with that proof.
OAI26lib, opened through the sources service at the commit the manifest records: Spec.lean
(`MinSha`, `Window.endKer`, `ShaOpen` with `torsion`, `ends`, `transfer`), Definition.lean (`resH1`,
`shaKer`, `Sha`), Nis.lean, PointSupport.lean (`detect`), Strict.lean, Surface.lean, StrictPush.lean,
RelPic.lean, Retract.lean (`strict_stalk`, `Witness`, `Witness.retract`), Lift.lean
(`finite_primary_injective`, `finite_sha_primary`, whose hypotheses are those of 4.1),
PrimaryFiniteness.lean (`Base.infinite_K`; the private `finite_primary`, which calls
`Resolution.curve_model`; ten class variables, eleven with `PicCore.JacobianRetract`; a prime above
`n + p`), SurfaceBr.lean, Base.lean: every declaration the README names is in the file it names.

**Policy.** The pull request changes only the package folder. No pull-request number, process
narrative, `lemma`, `set_option`, algorithm, gap or machine path in the README, the Lean file or the
units; every target has a locator; no unit carries a record line, an HTML comment or hidden text;
each unit is a `###` heading with the next free id of its layer on main, cites sources only by
locators its supplier's README or this README gives, and has its needs line.

**Mechanical checks.** Dependency check:

```
depcheck: 125 roadmaps, 573 edges, 0 problem(s)
```

Section check (its first line says that the citations of DivisorClassesOnSurfacesOverFiniteFields and
of TwistedBundlesAndHermitianPencils, which are not on main, were read at the heads of the open pull
requests that add them):

```
sections: 0 finding(s) against 28c5dbc24d9e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Ownership.** Searched by object over main and the open heads: cohomology of henselian local rings
with arbitrary coefficients, Pic along flat monomorphisms, the Frobenius fibre sequence, the split
low-degree sequence, torsion above the non-torsion locus, arithmetic surjectivity, Jacobian
witnesses, morphisms inducing isomorphisms of strict localisations. No second owner.

Filed text: 10 sections compared (§§1–10 of board issue 41545, with its scope, notation and class paragraphs and its seven additions); departures: none. The statements carried given Strong(p) and JR, the model of 5.2(a) taken from DivisorClassesOnSurfacesOverFiniteFields §5.1(a) in place of the filed route through (R₀), and the filed addition (ii) to MotivesAndAlgebraicCycles §7.2 stated here as 4.2, are as the accepted design has them and are listed for the human reviewers.

## Not verifiable

- Elaboration of `Suggested.lean` and of the supplier declaration: this pass runs no Lean.
- The sentences on the formal library's own routes through files I did not open (Approx.lean,
  Cont.lean, HenselCompare.lean, Low.lean, StatementComparison/EtalePullback.lean, the files of
  GlobalFunctionFields other than Base.lean, of EtaleCohomology and of KummerCohomology other than
  SurfaceBr.lean, Assembly/BirchSwinnertonDyer.lean): no stated result rests on them.
- The displayed exact sequence of TAT66, Theorem 3.1: the scan's display is not legible in the text
  I read; its hypotheses and the paragraph on its proof are.

## Source issues

- none

## For the human reviewers

- Filed §§3(a) and 9(c) (board issue 41545) are written without hypothesis, "proved given its classes"; README 5.1 and 5.2 state them given Strong(p), and 5.2(c) given JR. The formal library's `MinSha.functionBSD` has no hypothesis.
- By the README's own paragraphs (after the routes of 5.1 and 5.2), both results follow in stronger form, without JR, from TwistedBundlesAndHermitianPencils §5.3(a) with DivisorClassesOnSurfacesOverFiniteFields §§1.2(a), 2.2 and 5.2.
- Jacobian retracts are stated in DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a), one place later in the merge order; here they are the hypothesis JR, where the filed text cites that section.
- Two filed additions are used by no route here: SchemeAndStackFoundations §2.28 (4.1 proves its case of bound 0 directly) and clause (b) of GaloisActionOnEtaleCohomology §2.7.
- Headline sources OAI26lib and OAI26TCD are machine-written and not refereed (README References); in scope by maintainers' decision 1 only.
- Licence: `sources.toml` records the two OpenAI sources with class `author-page` at a GitHub raw address; the repository's licence is Apache 2.0 with an unfilled copyright line (filed text). The package quotes no line of either.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fadef7f553cafcae5bd75ef221237f22f6b7675e", "job": "RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

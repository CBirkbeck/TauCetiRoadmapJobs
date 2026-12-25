<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45004#issuecomment-8057031579 -->
Red team round 2 pass b (claude) of fadef7f

Verdict: accepted

**Source independence:** 9 passages compared with 5 sources (OAI26TCD §13.1 against 5.3 and the closing sentences of 5.1; MilneADT II Lemma 5.5 and I Remark 3.10 against 2.3(b) and the unit for NeronModelsAndSemistableAbelianVarieties §6.16; TAT66 §3 against 3.2 and 4.2; Stacks Tags 0DV3, 09ZH, 09ZI against 1.2(d), 4.1 and the unit for SchemeAndStackFoundations §2.27; OAI26lib Spec.lean, Retract.lean and PrimaryFiniteness.lean against 1.3, 2.3, 3.5(b) and 5.2), none shared beyond formulas and lists of hypotheses; largest share OAI26lib, 15 of about 29 locators; contents compared with the file list of OAI26lib's folder FunctionFieldBSD/TateShafarevich (a folder of Lean files with no order of its own): independent, the order 2.1, 2.2 → 4.1 and 3.1 → 3.2 → 3.4 → 4.2 → 5.2 being forced by the `*Needs:*` lines, Spec.lean being split between 1.3 and 2.3 and Surface.lean between 3.1 and 3.4.

**Research link:** 4.2 is the injective half, on primary parts, of the Artin–Tate comparison of the Brauer group of a fibred surface with Ш of its Jacobian (Tate 1966, Theorem 3.1; Milne 2006, II Lemma 5.5 and III Proposition 9.2); 5.2 feeds the function-field Birch–Swinnerton-Dyer statement of DivisorClassesOnSurfacesOverFiniteFields §10.8. Rests on the README's sources, which I opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics and of personal mathematics are met by it for OAI26lib (github.com/openai/math, not refereed), which carries 4.1, 4.2, 5.1, 5.2 and the notions of Layers 2–3 (files opened). Field: arithmetic geometry. No cited author matches the pull request's author. Fit: Tate, Séminaire Bourbaki 306 (1966); Milne, Arithmetic Duality Theorems (BookSurge 2006).

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and three format notes, none blocking. Every finding
and correction of round 1 is repaired at this head, or was answered with a reason that holds, and no
repair introduced an error. The whole README (1124 lines), `Suggested.lean` (it declares nothing),
the seven supplier units and the one supplier declaration were read again and every statement was
recomputed on the instances of the table below; none failed.

Source independence: 9 passages compared with 5 sources (OAI26TCD §13.1 against 5.3 and the closing sentences of 5.1; MilneADT II Lemma 5.5 and I Remark 3.10 against 2.3(b) and the unit for NeronModelsAndSemistableAbelianVarieties §6.16; TAT66 §3 against 3.2 and 4.2; Stacks Tags 0DV3, 09ZH, 09ZI against 1.2(d), 4.1 and the unit for SchemeAndStackFoundations §2.27; OAI26lib Spec.lean, Retract.lean and PrimaryFiniteness.lean against 1.3, 2.3, 3.5(b) and 5.2), none shared beyond formulas and lists of hypotheses; largest share OAI26lib, 15 of about 29 locators; contents compared with the file list of OAI26lib's folder FunctionFieldBSD/TateShafarevich (a folder of Lean files with no order of its own): independent, the order 2.1, 2.2 → 4.1 and 3.1 → 3.2 → 3.4 → 4.2 → 5.2 being forced by the `*Needs:*` lines, Spec.lean being split between 1.3 and 2.3 and Surface.lean between 3.1 and 3.4.

Research link: 4.2 is the injective half, on primary parts, of the Artin–Tate comparison of the Brauer group of a fibred surface with Ш of its Jacobian (Tate 1966, Theorem 3.1; Milne 2006, II Lemma 5.5 and III Proposition 9.2); 5.2 feeds the function-field Birch–Swinnerton-Dyer statement of DivisorClassesOnSurfacesOverFiniteFields §10.8. Rests on the README's sources, which I opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics and of personal mathematics are met by it for OAI26lib (github.com/openai/math, not refereed), which carries 4.1, 4.2, 5.1, 5.2 and the notions of Layers 2–3 (files opened). Field: arithmetic geometry. No cited author matches the pull request's author. Fit: Tate, Séminaire Bourbaki 306 (1966); Milne, Arithmetic Duality Theorems (BookSurge 2006).

## Round 1, finding by finding

| round 1 remark | state at this head | witness |
|---|---|---|
| pass a, F01 (P2): part (a) of the new SchemeAndStackFoundations §2.26 set the five-term exactness, which the pinned Tau Ceti proves, as a target | repaired | The unit now reads "Recall that the sequence … is exact … this is Tau Ceti's five-term exactness (…), … and this section takes it as given. Prove: suppose moreover given a morphism of sites `s` …". README 3.2(d) reads "by the five-term sequence of the Leray spectral sequence (SchemeAndStackFoundations §2.2), whose exactness SchemeAndStackFoundations §2.26 recalls from Tau Ceti", and the contract entry "it recalls the exactness … and states: given moreover …". The four names are in the pinned TauCeti/CategoryTheory/Sites/SheafCohomology/Leray/FiveTerm/Basic.lean (module docstring). The split clause was recomputed (table below). |
| pass a, C01 and pass b, C01: five `*Needs:*` lines name the new supplier sections by layer and title | answered "disputed", and the reason holds | The section check passes on the layer-and-title form (output below, 0 findings) and the repair's test of the README with the ids gave `UNRESOLVED` lines, the check applying no supplier unit. The routes, the Dependencies paragraphs, Scope and the contracts carry the ids §§2.26, 2.27, 3.9, §6.16, §2.7, §7.28. Not raised again; at the port, once the units are in the suppliers, the five clauses take the ids the repair lists. |
| pass a, C02; pass b, C04 and N03: the Jacobian of 4.2(b) and of a Check of 3.5 had no owner on a `*Needs:*` line; two Check-only citations unmarked | repaired | 4.2: "*Needs:* §§3.1, 3.2, 3.4, 3.5 and 4.1; DivisorClassesOnSurfacesOverFiniteFields §5.1; JacobianChallenge §D.8; …"; 3.5: "JacobianChallenge §D.8 (the Jacobian of the second Check)"; 1.2 lists SchemeAndStackFoundations §2.11 and its Dependencies sentence says "the third in a Check"; 2.3 lists DivisorClassesOnSurfacesOverFiniteFields §4.2 "in a Check". JacobianChallenge §D.8 on main states that the base change of the Jacobian represents the degree-zero Picard sheaf of the base-changed curve, which with the `K`-point gives the points the route of 4.2(b) uses. |
| pass a, C03: Milne's II Lemma 5.5 described as "over number rings" | repaired | 2.1: "for an abelian scheme over an open subscheme, over number fields and function fields alike"; 2.3(b) now cites the same locator "with henselian local fields, and I, Remark 3.10, p. 47, for their completions". Read again: MilneADT lines 7365–7380 (Lemma 5.5, the sequence (5.5.1) over `v ∈ U`, `K_v` the fraction field of the henselization, and the appeal to I 3.10) and line 1791 (Remark 3.10). |
| pass b, C02: the last Check of 3.1 concluded the base change isomorphism of (c) for every `i` | repaired | "pullback of line bundles, the map `res` of 3.2, therefore identifies `i⁻¹R¹f_*𝔾_m` with `R¹f′_*𝔾_(m,X′)` for every `i : S′ → S`. This is not the base change map of (c), whose target is `R¹f′_*(j⁻¹𝔾_(m,X))`". Recomputed: `Pic(ℙ¹_R) = Pic R × ℤ = ℤ` for `R` local, on both sides. |
| pass b, C03: the route of 3.5 gave a reason it does not use | repaired | "(c) uses the witness only at `K′ = k^s` and for automorphisms of `k^s` over `k`; the definition keeps the quantification over every field and every endomorphism of the formal library's `Witness` and of DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a)". OAI26lib, TateShafarevich/Retract.lean, `Witness` (lines 116–122 of that file's text) quantifies over every field, every base change and every `σ`, with `n : ℕ`. |
| pass b, C05: the docstring of `Suggested.lean` listed the completions among what the pins lack | repaired | "It needs two things the pins lack: the étale sheaf of abelian groups of a commutative group scheme …; and the restriction maps … The completions `K_v` themselves are definable at the pins". `TauCeti.Place.Completion` is in TauCeti/FieldTheory/FunctionField/Place/Completion/Basic.lean. |
| pass a, N02 and pass b, N02: JR took an integer, a witness a natural number | repaired | Conventions: "a natural number `n ≠ 0` … whose integer `n ≠ 0` becomes `|n|` when `b` is replaced by `−b`". With `b′ = −b`: `b′(a(x)) = −n·x = |n|·x`, and `b′(σ^*L) = σb′(L)` still holds. |
| pass a, N01 and pass b, N01: ids shared with other open work | nothing to repair | Still so; N01 below. |

No repair introduced an error: the changed passages (the unit for §2.26, 3.2(d), the last Check of
3.1, the route of 3.5, the route of 4.2(b), the JR bullet, the two Milne sentences, the docstring)
are in the table of the adversarial pass.

## C01 — 3.3 is called "The strict test", and its Check speaks of "the test at `x̄`", but no sentence of 3.3 says what the test is

A reader of 3.3 (lines 542–565) finds three statements about "the stalk map of (a)" and then a Check
that reads "the test at `x̄` is the stalk map `G_x̄ → F_x̄` itself"; Scope (line 919) lists "the strict
test" among what the roadmap owns. The name is the formal library's (StrictTest in StrictPush.lean),
and the sentence that defined it was lost when the statement was put in terms of stalk maps. One
clause in (a) restores it: "…obtained by pulling `u` back to the strict localisation and taking
sections; call it the strict test of `u` at `x̄`".

## C02 — Scope says that 3.1–3.3 are "stated for every scheme", which three of their clauses are not

The sentence (lines 922–923) is meant to say that these sections are not about bases. As written it
overstates: 3.1(b) asks `X` and `Y` locally noetherian, 3.1(d) a locally noetherian `S`, and 3.1(c),
3.2(b) and 3.3 a quasi-compact quasi-separated morphism. "…are general étale-cohomological facts
about schemes, with the finiteness hypotheses each states, and none is special to a base" says what
is meant.

## N01 — New section ids shared with other open work

SchemeAndStackFoundations §§2.26, 2.27, 2.28 and 3.9 are also the ids of sections that other open
roadmap pull requests and board packages add to that roadmap. I read the headings at the open heads
that carry them: each is a different statement (the Kummer sequence and the Tate module of the Brauer
group; universe invariance of sheaf cohomology; direct images along integral morphisms; Godement
cochains; Riemann–Roch along a divisor; and others), so nothing is stated twice. The second to merge
renumbers its addition and its citations; here that includes "SchemeAndStackFoundations §2.27" inside
the unit for NeronModelsAndSemistableAbelianVarieties §6.16.

## N02 — `A_(K_v)` is used in 1.2 before it is said what it is

1.2 (lines 170–172) introduces `A_K` for `s` the identity and then writes `A_(K_v)`. Say that it is
`A_s` for `s = Spec loc_v : Spec K_v → Spec K` (it is also the sheaf of the base change of `A` to `K_v`).

## N03 — 3.5(a) would hold for every quasi-compact quasi-separated `f`

By 3.1(c) and 3.1(d) the stalk of `R¹f_*𝔾_m` at `x̄` is `H¹(Y, 𝔾_m) = Pic Y` whether or not `f` is
pointed; the hypothesis is the filed one and the route uses it (bijectivity of the edge map). A
sentence saying so would spare an implementer the search for where pointedness enters the statement.

## Verified sound

Read whole: `README.md`, `Suggested.lean`, `additions.json`, the seven units and
`additions/pic-onto-flat-monomorphism.lean`, `sources.toml`, the filed text and the reports of the
earlier rounds. Counts: 0 declarations of `Suggested.lean` and 1 supplier declaration read; 15 README
sections (1.1–5.3) and 7 units read; 10 printed locators opened in 4 sources and 17 declaration names
of the formal library found in 7 of its files; the 35 Checks of the README and the 21 of the units
recomputed; 46 supplier citations on `*Needs:*` lines resolved (table below) and 12 prose citations;
38 library names found at the pins.

**Headline theorems** (from the Summary): the ℓ-primary implication (4.2), finite ℓ-primary Brauer
groups from the strong property (5.1), the minimal finiteness statement (5.2). None is stated in
`Suggested.lean`; its module docstring names each with what it lacks. I looked for the carriers
again: Tau Ceti's `GmEtale` is `restrictSmallEtale` of the big-site `𝔾_m`
(TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean), and the pins have no abelian
sheaf of points of a general commutative group object on the small étale site and no restriction
maps on `Sheaf.H` between `Spec K` and `Spec K_v`, so `Ш(A/K)` is not a few simple definitions; the
strong property needs the Frobenius germs of TwistedBundlesAndHermitianPencils §4.1, absent at the
pins, and that roadmap's own Lean file records it as not statable. No padding: the file declares
nothing. The supplier declaration
`TauCetiRoadmap.SchemeAndStackFoundations.Picard.lineBundleClass_pullback_surjective_of_flat_mono`
has the binders of the unit (locally noetherian, stalks domains and unique factorisation monoids,
`Y` noetherian, `j` flat and a monomorphism), is not a consequence of one pinned lemma, and has a
name no other open head declares. I ran no Lean (read-only pass).

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, primary parts | `M = ℤ/12`, `ℓ = 6, 1, 0`; the definition at the pin | pinned `CommGroup.primaryComponent`: `{g | ∃ k, g ^ p ^ k = 1}`, no primality asked; `36·M = 0` so `M[6^∞] = M`; `1^k·g = g` so `M[1^∞] = 0`; `0¹·g = 0` so `M[0^∞] = M` | holds | none |
| 1.1(a), (c) | `ℙ¹` over `𝔽_4`, degrees 1 and 3; Frobenius of `B` as a cover | `q_v = 4, 64`, `deg v = 2, 6`, `2 ∣ 2, 6`; fibre of a finite map over `η` is `Spec` of the localisation of a domain, `Spec K′` | holds | none |
| 1.2(a), (d), (e) | `A = 𝔾_m` at a place; `A = 0` | stalk `(O^sh_v)^×` against `(κ(v)^s)^×`; `H¹(K, 𝔾_m) = 0`; sections of `A_s` over `U → Spec K_v` are the `K`-morphisms `U → A`, the restriction data of DivisorClassesOnSurfacesOverFiniteFields §10.4 | holds | none |
| 2.1(b), (c) | `F = 𝔾_m`, `n = 1`; commutativity only | `Pic Ô_v = 0 = H¹(κ(v), i⁻¹𝔾_m)`; `Ô_v ⊗_(O_v) K = Ô_v[1/ϖ] = K_v`; (c) needs only that `Spec K_v → B` factors through `Spec Ô_v` | holds | none |
| 2.1(d) | `F = 𝔾_(m,B)`; `F = η_*𝔾_m` | `nis = Pic B ≠ 0` against `Ш(𝔾_m) = 0`; `K^× → ⊕_v ℤ → Pic B → H¹(B, η_*𝔾_m) → ⊕_v H¹(κ(v), ℤ) = 0` gives `H¹(B, η_*𝔾_m) = 0` exactly when `Pic B` is the cokernel | hypothesis needed; holds | none |
| 2.2 | `F = (i_v)_*ℤ/n`; `X` a curve with infinitely many closed points; `X = Spec` of a discrete valuation ring | `Hom(Ẑ, ℤ/n) = ℤ/n`; the support of a section over a quasi-compact étale chart is a noetherian closed set of closed points, finite; one closed point, `F = i_*i⁻¹F` | holds | none |
| 2.3(b), (c) | `U = B`, `G = E₀ × ℙ¹`; `K′/K` purely inseparable (Frobenius cover) | `H¹(ℙ¹, E₀) ≅ Ш = 0`; `R_K = π_*A′_(K′)` with `π` finite, and `K′ ⊗_K K_w = ∏_(v ∣ w) K′_v` from the completion of the semi-local ring, whether or not `K′/K` is separable | holds | none |
| 3.1, definition and (a) | `T = Spec k` not separably closed; `T = Spec k^s ⊔ Spec k^s`; closed immersion; absolute Frobenius; `Spec K^(1/p) → Spec K`; `Spec L → Spec K`, `L/K` separable algebraic; a lift whose image in `Spec O^sh` is the generic point | `Spec L → Spec k` has no section; an open component has no section; `κ(v)^s ≠ O^sh_v`; `h^#(ϖ)^p = ϖ` has no solution in `O^sh_v`; no `K^(1/p) → K^s`; lifts exist level by level; sections of the étale neighbourhoods through the given points are unique and compatible | the first five excluded, the last two of this kind | none |
| 3.1(b) | nodal cubic; non-reduced irreducible `X` | two minimal primes, the pullback of the generic point is two fields; the local ring at the generic point is not a field, so no flat monomorphism from a field exists and the clause is empty | domain hypothesis needed; holds | none |
| 3.1(c), last Check | `ℙ¹ × S → S`, `i` a closed point of a base | both stalks `ℤ·O(1)`; `(j⁻¹𝔾_(m,X))` has stalks of dimension 2 and 1 against 1 and 0 | holds as reworded | none |
| 3.2(c), (d), (e) and SchemeAndStackFoundations §2.26 | `id_S`; `ℙ¹_k` with a point; real conic; the spectral bookkeeping | `R(id) = 0`; `ℤ → ℤ` onto, kernel the image of `H¹(k, 𝔾_m) = 0`; image `2ℤ`; split edge maps force `E_∞^(q,0) = E_2^(q,0)`, so `d₂` vanishes on `E_2^(0,1)` and `E_2^(1,1)`, `F¹H² = E_2^(2,0) ⊕ E_2^(1,1)` | holds; section needed | none |
| 3.4(a), (b) | closed and generic geometric points; `C₀ × B` | `Γ(X′, O) ⊆ Γ(Y′, O) = Frac O^sh` and the section puts a constant in `O^sh`; at the generic point `O^sh = K^s`; `Pic X′ → Pic Y′` onto for `X′` regular of finite type over `O^sh` and `Y′ → X′` a flat monomorphism | holds | none |
| 3.5(a)–(c) | `(C, 0, n)`; `(C, Jac C, 1)`; `σ : t ↦ t²`; `n < 0` in the cited section | `a = b = 0`; `b(a(x)) = x − 0·c`; `σ^*O(c) = O(c)` and degree is kept; `b ↦ −b` gives `|n|` | holds | none |
| 4.1 | `n = 0`; `ℓ = 6`; `P = A_K`, `F = η_*A_K` | `gcd(0, ℓ) = ℓ = 1`, `Ш[1^∞] = 0`; `z = z′ + z″`, `d(z″)` killed by `m` prime to 6 and by a power of 6, so `0`; `n(x₁ − x₂) = 0` with `x₁ − x₂` `ℓ`-primary gives `x₁ = x₂` | holds | none |
| 4.2 | `E₀ × ℙ¹`; `ℓ = p`; `n ≥ 1` against 5.2(a) with `n = 0` | `br X = Br(E₀) = 0`; no step inverts `ℓ`; for `n = 0` no prime is coprime to `n`, so 5.2(a) never calls 4.2(a) there | holds | none |
| 5.1 | `Y = ∅`, `Spec k`, `ℙ²`; non-split quadric; the twist | `T_ℓ H² = 0`; invariants spanned by `a + b = c₁(O(1, 1))`; eigenvalues on `H¹(ℚ_ℓ(1))` of absolute value `q^(∓1/2) ≠ 1`, cokernel of `1 − φ` finite, limit of finite groups exact | holds | none |
| 5.2 | `n = 6`, `p = 5`; `A = 0` | `13 > 11`, `13 ∤ 30`; `(C, 0, 1)` a witness | holds | none |
| SchemeAndStackFoundations §2.27 | `R = κ`; `ℤ_p` with `𝔾_m`, `q = 0, 1`; `ℤ_(p)` with `ℤ/2` | identity; `ℤ_p^×`, `0`; quadratic fields unramified at `p` give more than `ℤ/2` | holds; henselian needed | none |
| SchemeAndStackFoundations §2.28 | `Spec 𝔽_q`, `ℤ`, `d = 0`; nodal cubic over an algebraically closed field, `ℚ` | `H⁰ = ℤ`, `H² = ℚ/ℤ`; `H¹(ℚ) = ℚ ≠ 0` with `d = 1`, `Hⁱ = 0` for `i > 1` | holds; bound sharp | none |
| SchemeAndStackFoundations §3.9 | discrete valuation ring; quadric cone; two points of `Y` over one of `X` | `0 → 0`; `0 → ℤ/2` not onto; excluded by the monomorphism | holds; factoriality needed | none |
| NeronModelsAndSemistableAbelianVarieties §6.16 | `A = 𝔾_m`; `A = ℤ/2`, constant quadratic class; the approximation step | `0`; nonzero at `κ(v)` iff `[κ(v) : k]` odd iff nonzero over `K_v`; a section `C → O^h_v` fixes `ϖ`, so `O^h_v → C → O^h_v` is the identity and a class dying over `C[1/ϖ]` dies | holds | none |
| GaloisActionOnEtaleCohomology §2.7 | `Spec k`, `ℤ/m`; `ℤ`; real conic; averaging | `H¹ = ℤ/m`; `H¹(k, ℤ) = 0` against cokernel `ℤ`; `×2`, cokernel `ℤ/2`; `s − r·m` torsion for `s` the sum of `r` translates | holds; torsion needed | none |
| MotivesAndAlgebraicCycles §7.28 | `Spec k`; `ℙ¹`; `E × E`, `E` ordinary | `0`; `ℤ_ℓ`; eigenvalues `1` (four times), `α²/q`, `ᾱ²/q ≠ 1`, `ρ = 4`, all endomorphisms being defined over `k` | holds | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes: bases, places, every base is good | |
| 1.2 | SchemeAndStackFoundations §0.14 | main | yes: `henselian_smooth_lifting` | |
| 1.2 | SchemeAndStackFoundations §2.1 | main | yes: pullback on cohomology | |
| 1.2 | SchemeAndStackFoundations §2.11 | main | yes: `hilbert90` | a Check |
| 1.2 | SchemeAndStackFoundations §2.15 | main | yes: `etale_galois_comparison` | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | open head | yes: `Ш` over all places | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes: restriction data, `Ш(A/K; R) = Ш(A/K)` for every `R` | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.7 | open head | yes: joint (b), a named input there | conclusion only |
| 2.1 | SchemeAndStackFoundations §2.1 | main | yes | |
| 2.1 | SchemeAndStackFoundations Layer 2 (its section on cohomology of henselian local rings with arbitrary coefficients) | unit of this package, §2.27 | yes: every bounded-below complex, `R = Ô_v` | by title |
| 2.1 | NeronModelsAndSemistableAbelianVarieties Layer 6 (its section on the localization description) | unit of this package, §6.16 | yes: a base is integral, regular, of dimension one, of finite type over `ℤ` | by title |
| 2.2 | SchemeAndStackFoundations §2.5 | main | yes: `cohomology_filtered_colimits` | |
| 2.2 | SchemeAndStackFoundations §2.11 | main | yes: `finite_pushforward_exact` | |
| 2.3 | SchemeAndStackFoundations §0.14 | main | yes | |
| 2.3 | SchemeAndStackFoundations §0.31 | main | yes: the completion map of a G-ring is regular | |
| 2.3 | SchemeAndStackFoundations §1.15 | main | yes: torsors and torsor classes | |
| 2.3 | SchemeAndStackFoundations §2.3 | main | yes: torsors and `H¹` | |
| 2.3 | SchemeAndStackFoundations §2.11 | main | yes: `finite_pushforward_exact` | |
| 2.3 | SchemeAndStackFoundations Layer 2 (henselian local rings) | unit, §2.27 | yes | by title |
| 2.3 | NeronModelsAndSemistableAbelianVarieties Layer 6 (localization description) | unit, §6.16 | yes: applied to a window | by title |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | main | yes: `H¹(𝔽_q, H) = 1` for `H` smooth connected | |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | open head | yes: the value `0` of its Check | a Check |
| 3.1 | SchemeAndStackFoundations §2.1 | main | yes: `higherDirectImage_iso_sheafify` | |
| 3.1 | SchemeAndStackFoundations §2.15 | main | yes: `etale_cohomology_limits` | |
| 3.2 | SchemeAndStackFoundations §2.1 | main | yes | |
| 3.2 | SchemeAndStackFoundations §2.2 | main | yes: `leray_spectral_sequence` with its edge maps | |
| 3.2 | SchemeAndStackFoundations §2.11 | main | yes: `hilbert90` | |
| 3.2 | SchemeAndStackFoundations Layer 2 (its section on the split low-degree Leray sequence) | unit, §2.26 | yes: the split clause, for (c) | by title |
| 3.4 | AlgebraicModuliForArithmeticGeometry §7.2 | main | yes: `universal_functions` | |
| 3.4 | PurityForFlatCohomology §7.4 | main | yes: regular local rings are factorial | |
| 3.4 | SchemeAndStackFoundations Layer 3 (its section on surjectivity of Pic along flat monomorphisms) | unit, §3.9 | yes | by title |
| 3.5 | SchemeAndStackFoundations §2.15 | main | yes | |
| 3.5 | JacobianChallenge §D.8 | main | yes: the Jacobian over any field and its base change | a Check |
| 4.1 | SchemeAndStackFoundations §2.1 | main | yes | |
| 4.1 | SchemeAndStackFoundations §2.15 | main | yes | |
| 4.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | open head | yes: (a), a regular projective flat model with a section, smooth over the finite field | |
| 4.2 | JacobianChallenge §D.8 | main | yes | |
| 5.1 | TwistedBundlesAndHermitianPencils §4.2 | open head | yes: strong at `ℓ`, and `T_ℓ = 0` implies strong | |
| 5.1 | TwistedBundlesAndHermitianPencils §5.3 | open head | yes: (a), for every smooth projective scheme over a finite field, connected or not | |
| 5.1 | DeligneWeightsAndPurity §4.3 | main | yes: weight `i` on `Hⁱ` | |
| 5.1 | EtaleCohomologyFoundations §F.3 | main | yes: finiteness for proper schemes | |
| 5.1 | GaloisActionOnEtaleCohomology Layer 2 (its section on the Frobenius fibre sequence) | unit, §2.7 | yes: (a) with `μ_(ℓⁿ)` | by title |
| 5.1 | MotivesAndAlgebraicCycles Layer 7 (its section on finite `ℓ`-primary Brauer groups) | unit, §7.28 | yes | by title |
| 5.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | open head | yes | |
| 5.2 | TwistedBundlesAndHermitianPencils §4.2 | open head | yes | |
| unit §6.16 | SchemeAndStackFoundations §§0.13–0.15, 0.31, 2.2, 2.15 | main | yes: `henselization_recognition`, `henselian_smooth_lifting`, `popescu_desingularization`, `IsGRing.henselization_adicCompletion`, the five-term sequence, `etale_cohomology_limits` | |
| unit §6.16 | SchemeAndStackFoundations §2.27 | unit of this package | yes | N01 |
| unit §2.7 | SchemeAndStackFoundations §§2.5, 2.11, 3.6 | main | yes; §3.6 is the case of a curve | its own §§2.2 and 2.5 read: discreteness, and the spectral sequence for every sheaf of `Λ`-modules on a quasi-compact quasi-separated scheme over a field |
| unit §7.28 | SchemeAndStackFoundations §§2.11, 2.15; EtaleCohomologyFoundations §F.3 | main | yes | |

In prose only, each read where it is: DivisorClassesOnSurfacesOverFiniteFieldsPartII §§3.8(a), 3.9
(open head; later in the merge order and on no `*Needs:*` line); DivisorClassesOnSurfacesOverFiniteFields
§§1.2(a), 2.2, 5.2, 10.6, 10.8; TwistedBundlesAndHermitianPencils §§1.3, 4.5, 5.2;
ResolutionInPositiveCharacteristic §§8.1, 9.2, 9.3 (open head, headings); MotivesAndAlgebraicCycles
§7.2; NeronModelsAndSemistableAbelianVarieties §6.4b; AlgebraicModuliForArithmeticGeometry §§7.6.1,
7.6.1a; ComplexComparisonPartII §C3.2d.4; JacobianChallenge §E.2.

**Placement of the units.** On main the last units are SchemeAndStackFoundations §2.25 (Layer 2) and
§3.8 (Layer 3), NeronModelsAndSemistableAbelianVarieties §6.15, GaloisActionOnEtaleCohomology §2.6
and MotivesAndAlgebraicCycles §7.27, so the units carry the next free ids; each has the form of the
last unit of its layer (needs line in its own paragraph before the Checks in SchemeAndStackFoundations
Layer 2, at the end of the paragraph in Layer 3 and in NeronModelsAndSemistableAbelianVarieties, after
the Checks in GaloisActionOnEtaleCohomology). No unit has a record line, a gap or hidden text.

**Library names at the pins** (all found, in the namespaces the README gives): the Mathlib and Tau
Ceti names of `## Exact supplier contracts`, among them `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`,
`AlgebraicGeometry.IsProper.eq_valuativeCriterion`, `Algebra.FormallySmooth.exists_kerProj_comp_eq_id`,
`TauCeti.AlgebraicGeometry.IsProjective` with its instance `isProper`
(TauCeti/AlgebraicGeometry/Morphisms/Projective.lean), `TauCeti.AlgebraicGeometry.AbelianVariety`
(proper, geometrically integral), `TauCeti.StrictHenselization.isRegularLocalRing`
(TauCeti/RingTheory/RegularLocalRing/StrictHenselization.lean), `TauCeti.StrictHenselization.maximalIdeal_eq_map`,
and the four Leray names.

**Sources.** Stacks: Tags 03Q9, 03QO, 0DV3, 09ZH, 09ZI say what the README and the units use (Stacks
lines 3733, 3811, 4172–4176, 7001–7002, 7011–7013). MilneADT: II Lemma 5.5 and (5.5.1), printed
pp. 201–202 (lines 7365–7384); I Remark 3.10 (line 1791). TAT66: Theorem 3.1 and the paragraph on its
proof (lines 242–257). OAI26TCD: Lemma 13.1 and Proposition 13.2 with its proof, printed pp. 62–63
(lines 3084–3133); the seven items of 5.3 agree with that proof. OAI26lib: `MinSha`, `Window.endKer`,
`ShaOpen` (Spec.lean, lines 28–47); the ten class variables, the private `finite_primary` and the
instance of `MinSha` from `PicCore.JacobianRetract` (PrimaryFiniteness.lean, lines 34–79), which with
that class make the eleven inputs of 5.2; `strict_stalk`, `Witness`, `Witness.retract` (Retract.lean);
`finite_primary_injective`, `finite_sha_primary` (Lift.lean); `arc_vanishes`, `sha_equiv_nis`
(Nis.lean); `Pointed`, `Pointed.low`, `Pointed.edge_bijective` (RelPic.lean); the three `functionBSD`
terms (Assembly/BirchSwinnertonDyer.lean).

**Policy.** The pull request changes only the package folder. No pull-request number, process
narrative, `lemma`, `set_option`, algorithm, extraction line number or machine path in the README, the
Lean file, the manifest or the units; every target has a locator.

**Ownership.** Searched again by object over main and the open heads: morphisms inducing
isomorphisms of strict localisations, Jacobian witnesses, the relative Picard sheaf on the small
étale site, and the four ids shared in SchemeAndStackFoundations (N01). No second owner.
TateShafarevichFiniteness, the closest roadmap on main by vocabulary, treats number fields and states
none of these.

**Mechanical checks.** Dependency check:

```
depcheck: 125 roadmaps, 572 edges, 0 problem(s)
```

Section check (its first line says that the citations of DivisorClassesOnSurfacesOverFiniteFields and
of TwistedBundlesAndHermitianPencils, which are not on main, were read at the heads of the open pull
requests that add them):

```
sections: 0 finding(s) against 777bd5b0b8c6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Filed text: 10 sections compared (§§1–10 of board issue 41545, with its scope, notation and class paragraphs and its seven additions); departures: none (the statements carried given Strong(p) and JR, and the model of 5.2(a) taken from DivisorClassesOnSurfacesOverFiniteFields §5.1(a) with the filed route recorded as the formal library's, are as the accepted design has them and are listed for the human reviewers).

## Not verifiable

- Elaboration of `Suggested.lean` and of the supplier declaration: this pass runs no Lean.
- MilneADT III, Proposition 9.2, and the printed page of I, Remark 3.10: not reopened in this round;
  the round 1 passes read them.
- The sentences of 2.1 on the formal library's own route through Approx.lean, Cont.lean and
  HenselCompare.lean: I did not open those three files.
- The displayed exact sequence of TAT66, Theorem 3.1: not legible in the text of the scan; the
  hypotheses and the paragraph on the proof are.

## Source issues

- none

## For the human reviewers

- Filed §§3(a) and 9(c) (board issue 41545) are written without hypothesis, with the status "given its classes"; README 5.1 and 5.2 state them given Strong(p), and 5.2(c) given JR. The formal library's term `MinSha.functionBSD` has no hypothesis.
- Filed §9(a) takes its model from ResolutionInPositiveCharacteristic given (R₀); README 5.2(a) takes it from DivisorClassesOnSurfacesOverFiniteFields §5.1(a) and records the filed route as the formal library's (5.2, 5.3(v)).
- By the README's own paragraphs (5.1, last paragraph of its route; 5.2, second paragraph), 5.1 and 5.2 also follow, in stronger form and without JR, from TwistedBundlesAndHermitianPencils §5.3(a) with DivisorClassesOnSurfacesOverFiniteFields §§1.2(a), 2.2 and 5.2.
- Two filed additions are used by no route of this roadmap: SchemeAndStackFoundations §2.28 (4.1 proves its case of bound 0 directly) and clause (b) of GaloisActionOnEtaleCohomology §2.7 (5.1 uses TwistedBundlesAndHermitianPencils §5.3(a)).
- Headline sources OAI26lib and OAI26TCD are machine-written and not refereed (README References); in scope by maintainers' decision 1 only. `sources.toml` records them from github.com/openai/math under the licence class of an author's page; the repository's licence is Apache 2.0 with an unfilled copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fadef7f553cafcae5bd75ef221237f22f6b7675e", "job": "RT-DivisorClassesOnSurfacesOverFiniteFieldsPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->

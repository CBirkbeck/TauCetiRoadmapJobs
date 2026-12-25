<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45200#issuecomment-8063370210 -->
Review (claude) of 31c2373

Verdict: needs_changes

**Source independence:** 21 passages compared with 14 sources, none shared beyond the hypothesis lists of N01; largest share mihatsch-delta-forms-lubin-tate, 39 of about 245 locators; contents compared with mihatsch-delta-forms-lubin-tate: independent.

**Research link:** The sections are the vocabulary of Chan–Leung–Ma (2025) on smoothing maximally degenerate Calabi–Yau spaces, Gross–Siebert's intrinsic mirror symmetry (2026), Hanlon–Hicks–Lazarev (2024) on virtual resolutions, Mihatsch (2024) on δ-forms and Yang Li (2025) on essential skeleta; the README's "Downstream consumers" and the texts read for the sample.

**Scope:** mainstream mathematics — algebraic geometry; the definitions are stated in Trans. AMS 367 (2015), J. AMS (2005 and 39, 2026), Forum Math. Pi 12–14 (2024–2026), Duke Math. J. 173 (2024), Invent. Math. 240 (2025); venues read from the DOIs of the manifest, not from publishers' pages; no source's author is the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The toric stack of a strict stacky fan contains the torus `T_N` only when the fan is nonempty

   The first bullet of 1.1 (line 134), the first bullet of the Summary (lines 22–25) and the Layer 1
   entry of the module docstring of `Suggested.lean` say that for a strict stacky fan the torus
   `T_N = [T_L/G_β]` is a dense open substack of `X_(Σ,β)`. The Conventions take a fan to be a
   `TauCeti.Toric.Fan`, and that structure admits the empty set of cones: its fields ask only
   finiteness, toric cones, closure under faces and face intersections, and the library proves the
   zero cone a member only of a nonempty fan (`TauCeti.Toric.Fan.bot_mem`, in
   `TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean`, takes a cone of the fan as hypothesis).
   WeilConjectures §6.2, which 1.1 cites for `X(Σ, R)`, says in its first paragraph that the empty fan
   is included and that its scheme is empty. So for the empty fan on `L = N = ℤ`, `β = id`, over
   `R = ℤ`, the stack `[X(Σ, R)/G_β]` is empty while `T_N = Spec ℤ[t, t⁻¹]` is not: the statement
   fails. An implementer who states the bullet as written states something false, and the Summary's
   first headline inherits it.

   The smallest change is the word "nonempty": "In the strict case, if Σ is nonempty, …" in 1.1, "If
   `(Σ, β)` is a stacky fan with Σ nonempty, N a lattice and …" in the Summary, and "of a strict
   stacky fan with nonempty fan" in the docstring. On the instance above the repaired statement makes
   no claim, and on the smallest nonempty fan, the zero cone alone, it reads `X_(Σ,β) = T_N`, which is
   right. The filed text (board issue 41468, "Toric stack") carries the same unconditional clause, so
   the repair's row for that section reads `corrected: R01`. The second Summary bullet wants the same
   word: for the empty fan there are no lattice points above the graph and no monomial `q`; the Lean
   statement is safe there, because its hypothesis that `q` lies in `localModelAlgebra` cannot hold
   (the subalgebra is the scalars).

2. **F02** (P2) A maximal cone of a finite family of convex cones with convex support need not span the span of the support

   The last bullet of 3.4 (lines 607–610) says that the additive form holds "for every finite family
   of convex cones any two of which meet in a face of each and whose support is convex", and
   continues: "a maximal cone then spans the span of the support, so the additive map of σ is unique
   there". At that generality, which is also that of `IsStrictlyConvexOnFan` (arbitrary
   `PointedCone ℝ V`, closed or not), the second clause is false. In `ℝ²` take the cone
   `σ₁ = {y > 0} ∪ {0}` and the rays `σ₂ = ℝ_(≥0)e₁`, `σ₃ = ℝ_(≥0)(−e₁)`. Any two meet in `{0}`, which
   is a face of each in the sense of `PointedCone.IsFaceOf` (a positive combination of two points of
   the cone that is 0 forces both to be 0, each cone being salient). The union is the closed upper
   half-plane, convex. All three are maximal, and `σ₂` spans a line, not the plane; an additive map
   on `ℤ²` agreeing with a given one on `σ₂` is free at `(0, 1)`. A reader who uses the uniqueness to
   simplify the definition (one linear piece per maximal cone instead of the quantifier over all of
   them) would change its meaning on such families.

   Nothing else depends on the clause: the route of the additive form uses any additive map agreeing
   with φ on a maximal cone containing `m + m′`, and I checked that the two Lean statements hold
   without uniqueness (rows below). The smallest change is to restrict the clause: "when the cones
   are closed, a maximal cone spans the span of the support, so the additive map of σ is unique
   there". For closed cones it is true (the cones of full dimension in the span cover the support,
   a cone covered by finitely many of its faces equals one of them, so a maximal cone is one of the
   full-dimensional ones), and the instance above is excluded, `σ₁` not being closed.

**Summary.** The package is close to acceptance: the Lean file elaborates with `sorry` as its only
warning, its two statements are true at the generality written and are not padding, every supplier
citation resolves, the dependency and section checks are clean, and the fifteen sampled sections
agree with their sources. Two findings remain, both small to repair: the dense-torus statement of
1.1 (repeated in the Summary and in the Lean docstring) is false for the empty fan, which the
conventions admit, and one sentence of 3.4 about maximal cones is false for the families of
non-closed cones that the same sentence quantifies over. There are five small corrections and
three format notes, none blocking.

## C01 — The comparison with Gubler–Künnemann's δ-forms is in Mihatsch's §1.3 and §4.2, where it is stated without proof

In 7.4 (line 1498) and 8.1 (line 1583) the sentence that Gubler–Künnemann's δ-preforms and δ-forms
"are δ-forms in this sense" cites Mihatsch, §1.2. That subsection is on skeletons. The comparison
is in §1.3 (`mihatsch-delta-forms-lubin-tate` line 275, which points to §4.2) and in §4.2 (lines
3040–3046), where the author says the embedding of Gubler–Künnemann's sheaf is mentioned without
formal proof, under their hypotheses (k algebraically closed and non-trivially valued, X the
analytification of a variety). A reader following the locator finds nothing, and one who finds the
right place learns that the source asserts the fact rather than proves it. Cite "§1.3 and §4.2",
and say that Mihatsch states the embedding without proof under Gubler–Künnemann's hypotheses.

## C02 — The supplier contract attributes to 1.3 a fact of the stacky-fan unit that 1.3 does not use

Under "From TauCetiRoadmap.ConeComplexesAndSubdivisions" (lines 1872–1874) the last fact listed as
used is that for β injective with finite cokernel the subgroups `β(L) ∩ span τ` form a lattice
alteration, with the reference "(1.3)". In 1.3 the map `β : ℤⁿ → N` is not injective in general,
and the alteration stated there is another one, by the subgroups `N_τ` generated by the `b_i` on
the rays of τ, proved directly from the linear independence of the `b_i`. For `ℙ(1, 2)` (`N = ℤ`,
`b₁ = 2`, `b₂ = −1`) β is surjective, so `β(L) ∩ span ρ₁ = ℤ`, while `N_(ρ₁) = 2ℤ`. The fact of the
unit is true and belongs to the supplier; the contract should list it as stated there and not as
used in 1.3, or 1.3 should say where it uses it.

## C03 — The module docstring speaks of Tau Ceti's integral affine manifolds, which the pin does not have

The Layers 3–4 entry of the docstring of `Suggested.lean` gives as the reason that "Tau Ceti's
integral affine manifolds have no polyhedral decomposition with fan structures and no discriminant
locus". At the pin the only declaration of that kind is the structure
`TauCeti.Toric.IntegralAffineEquiv` (`TauCeti/Geometry/Toric/Algebraic/IntegralAffine.lean`), an
integral affine equivalence between two lattice vector spaces; a search of the pinned Tau Ceti for
integral affine manifolds, atlases or structures finds no declaration. The headline is still not
statable, for the stronger reason that there is no carrier at all. Say "Tau Ceti has integral
affine equivalences of lattice vector spaces, but no integral affine manifolds, …".

## C04 — The definition of the localized fan at the head of Layer 4 gives two readings of its cones

Lines 745–746 define `τ^(−1)Σ_v` as the set of `K + Λ_(τ,ℝ)` for "K a cone of `Σ_v` of a maximal
cell containing τ", and add "where the cones K are those of the cells containing τ". With maximal
cells only, the set holds the maximal cones and none of their faces, so it is not a fan and the
product rule of 3.1 is unchanged only by accident; with all cells containing τ it is the fan of
Gross–Siebert, Construction 1.17 (the cones `K_e` for `e : v → σ` factoring through τ). The two
give the same ring `k[τ^(−1)Σ_v]`, since a face of a cone of the family lies in that cone. Keep the
second reading and delete "of a maximal cell".

## C05 — The closure defining the Kontsevich–Soibelman skeleton is taken in the birational points

In 8.3 (line 1666) `Sk(X, ω)` is "the closure of the ω-essential divisorial points". Mustaţă–Nicaise,
(4.5.1), take the closure in `Bir(X)`, the birational points with the topology induced from
`X^an`, and for a form with poles or a non-proper X the closure in `X^an` may be larger. I did not
build an instance on which the two differ, so this is an offer: add "in the set of birational
points of `X^an`", as the source has it. For X proper with ω regular and a proper sncd-model the two
agree by their Theorem 4.5.5, which the next sentence cites.

## N01 — The opening of 8.3 follows Mustaţă–Nicaise (4.2.1) and (4.2.3) phrase by phrase

Lines 1647–1651 share three runs of seven or eight consecutive words with the source
(`mustata-nicaise-weight-functions` lines 849–851 and 863–865), interrupted only by the roadmap's
citations. They are lists of hypotheses, so I do not raise them as copying; rewording would remove
the doubt, for instance "Fix a regular R-model 𝒳 of X and a component E of its special fibre, of
multiplicity `N_E`, and write x for the divisorial point of `X^an` that they define".

## N02 — The *Needs* lines of Layer 1 name the stacky-fan section in words while the prose names it §2.5

1.1–1.3 and the Dependencies paragraph of Layer 1 cite "ConeComplexesAndSubdivisions Layer 2 (its
section on stacky fans)"; 1.1, the scope and the contracts cite `ConeComplexesAndSubdivisions §2.5`.
Once the unit stands in the supplier, one form, the id, is wanted on all of them.

## N03 — One line of 2.1 runs past the margin

Line 322 ("which is its Picard group for smooth Σ … Without torus factor …") is about 150
characters long; the rest of the file is wrapped at 100.

## Sources: the seeded sample

No locator was flagged by the author as unverified. Each sampled section was read against the
cached text at its locator.

| Section | Read at | Result |
|---|---|---|
| 1.2 | Hanlon–Hicks–Lazarev §5, opening (`hanlon-hicks-lazarev-resolutions` lines 1865–1876) | multiplication by ℓ on both lattices, `t ↦ t^ℓ` on the torus: agrees |
| 1.3 | Geraschenko–Satriano Def. 4.1, Rem. 4.2–4.3, 2.17–2.18, Def. 5.1 (lines 500–517, 305–311, 685); Borisov–Chen–Smith Lemma 3.1, Prop. 3.2, 3.7, 4.3, Ex. 3.5, 3.6 (lines 264–349, 465); Cox Thm 2.1 (line 189) | agrees; weights `(6, 4)` and `ℙ¹ × Bμ₃` as in the examples; Lemma 3.1's proof is by integrality, as the README says |
| 3.1 | Gross–Siebert, *From real affine geometry*, paragraph before Constr. 1.17 (`gross-siebert-real-affine-complex` lines 741–750) | agrees; the source asks a convex support, the README proves associativity without it |
| 3.4 | GS I Def. 1.43–1.48, Ex. 1.53 (lines 1114–1161, 1407); Chan–Leung–Ma Def. 2.5–2.6 (lines 457–468) | agrees, same sign (`⟨n_σ, y⟩ ≤ φ(y)`) |
| 3.6 | GS I Def. 1.58, Rem. 1.59 (lines 1595–1625); GS-F (1.2)–(1.3), Rem. 1.5 (lines 462–476); Chan–Leung–Ma (2.4)–(2.5) | agrees; see Source issues for the unconditional "is a face" |
| 4.4 | GS-F as for 3.1; Chan–Leung–Ma (2.16)–(2.18) (lines 877–887) | agrees: `ψ_i = −inf`, `ϱ = (0, 1, 0, …, 0)` |
| 5.5 | ACGS Def. 2.22, 2.24, (2.12)–(2.13), (2.15), Prop. 2.57, 2.59, Def. 2.61 (lines 900–990, 1019, 1899, 2064, 2118) | agrees |
| 6.2 | ACGS Def. 2.6, 2.14, 2.15, Prop. 2.5, Ex. 2.12, 2.19 (lines 481–507, 606, 674–745) | agrees; `1 ↦ (1, −1)` and `−D² = 1` as in the Check |
| 6.3 | ACGS Def. 2.18 and the remark after it, (2.13), §2.4 (lines 715–729, 923, 1373) | agrees |
| 6.5 | GS13 Conventions, Def. 1.6, 1.20, Prop. 1.24 (lines 134–143, 289, 839, 947); Abramovich–Chen §2.3, Def. 3.15, §4; Kim §§4.1–4.5, 5.2 | agrees; the hypotheses quoted for Prop. 1.24 are those of the Conventions |
| 7.3 | Mihatsch Def. 2.29, (2.29)–(2.31) (lines 1328–1354); Gubler–Künnemann Def. 3.2, Rem. 2.4 | agrees, sign `(−1)^(deg T + 1)` |
| 7.4 | Mihatsch §1.1 (lines 165–186), Def. 2.30, Prop. 2.32, 2.38, 2.39, Def. 2.41, Ex. 2.45; Gubler–Künnemann Def. 2.9 | agrees, except the locator of C01 |
| 7.5 | Jensen–Yu Def. 2.4, Prop. 2.7 (lines 218, 288); Mihatsch Def. 2.41 (4), Prop. 2.40 | agrees |
| 8.2 | Mihatsch Def. 2.13, 2.41 (5), Cor. 4.9, Def. 4.10, Prop. 2.42 (lines 812–826, 1828–1836, 3087–3116); Gubler–Künnemann Def. 5.8, Prop. 5.9 | agrees |
| 8.3 | Mustaţă–Nicaise (4.2.1)–(4.2.3), Prop. 4.2.4, (4.4.1), (4.4.4), Prop. 4.4.5, (4.5.1), Prop. 4.5.2, Thm 4.5.5, (4.5.7) (lines 849–868, 1093–1150, 1223–1297); Yang Li §2.3 (line 211) | agrees with the stated shift `wt = wt^MN − m`; see C05 |

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1, dense torus (Summary 1) | empty fan, `L = N = ℤ`, `β = id`, `R = ℤ`; zero cone alone; ray with `N = 0` | empty: `X(Σ, R) = ∅`, `T_N = Spec ℤ[t^(±1)] ≠ ∅`; zero cone: `X = T_N`; ray, `N = 0`: `T_N` a point, `[𝔾_m/𝔾_m] ⊂ [𝔸¹/𝔾_m]` open dense | false for the empty fan | R01 |
| 1.1, non-strict Check | `ℤ → ℤ ⊕ ℤ/2`, `1 ↦ (1, 1)` | dual `(x, y) ↦ (x + y, 2y)`, determinant 2, cokernel `ℤ/2`; `(1, 0)` is the image of `(1, 0)`, so `L^* → H¹` is 0 | true | none |
| 1.2 | `ℓ = 0` on the ray; `𝔽₄`, `a² = a + 1` | `t ↦ 1`, origin to 1 (excluded by `ℓ ≥ 1`); coefficient-linear map fixes a, absolute Frobenius gives `a + 1` | true | none |
| 1.3, `ℙ(1, 2)` | `b = (2, −1)` | `β^*(1) = (2, −1) ↦ 2 − 2 = 0` under `a + 2b`; weights `(1, 2)`; at `x₁ = 0`: `t² = 1`; `N_(ρ₁) = 2ℤ`, `N_(ρ₂) = ℤ`, each generated by its `b_i` | true; alteration with regular cones | C02 on the contract |
| 1.3, coarse space, zero cone | `J = {2}` and `J = {1}` | `K = 1`, `R[x₂^(±1)]`; `K = μ₂`, `R[x₁^(±2)]`; both `Spec R[N^*]` | true | none |
| `exists_fanRing_projections` (3.1, Summary 2) | empty family; two rays of ℝ; `i = 0` on `N = ℤ` with one cone; quadrant with a cone meeting it not in a face | empty: `z^0 = 1 = 0`, zero ring, statement trivial; rays: `a + bx + cy ↦ (a + bx, a + cy)`, kernel 0; `i = 0`: ring `R[ℤ]`, one projection, the identity; without faces: `z^(e₁) z^(e₂)` maps to 0 and to `z^(e₁+e₂)` | true; face hypothesis needed | none |
| Well-definedness of the projections | relation `z^p z^q = z^(p+q)`, p, q in τ, `p + q ∈ σ` | `p + q ∈ σ ⊓ τ`, a face of τ by the hypothesis with the roles exchanged, so `p, q ∈ σ` by `PointedCone.IsFaceOf` | holds | none |
| 3.4, additive form | `max(0, x)` on the fan of ℙ¹; `min(0, x)` | `max(0, 1) + max(0, −1) = 1 ≠ 0`; `min`: `l = x` on `ℝ_(≤0)` gives `0 < 1` at 1, the wrong way | true; `min` excluded | none |
| 3.4, uniqueness clause | `{y > 0} ∪ {0}` with the rays `±e₁` in `ℝ²` | pairwise intersections `{0}`, faces; union the closed half-plane; the ray `e₁` maximal, span of dimension 1 against 2; no strictly convex φ exists on it (the value of l at `(0, 1)` is free) | clause false; statements unaffected | R02 |
| `exists_localModel_centralFibre` (4.4, Summary 2) | `φ = max(0, m)` on ℝ; empty family; `i = 0`, one cone | node: `(0, 1) = (−1, 0) + (1, 1)`, `k[x, y, q]/(xy − q)`, quotient `k[x, y]/(xy)`; empty: the subalgebra is k, no q, vacuous; `i = 0`: φ additive, `P ≅ N × ℕ`, quotient `k[N]`, the fan ring | true | Summary wording under R01 |
| Kernel is `(q)` in general | `h > φ(m)` | `(m, h − 1) ∈ P`, so `z^((m,h)) = q · z^((m,h−1))`; the images of the `z^((m,φ(m)))` are distinct basis elements | true | none |
| 3.6, hexagon Check | `a = 0, e₁, −e₂, 0, −e₁, e₂` | differences `e₁, −(1,1), e₂, −e₁, (1,1), −e₂` against edge directions `e₁, (1,1), e₂, −e₁, −(1,1), −e₂`: `κ = (1, −1, 1, 1, −1, 1)`; `−a_i` in the corner cone at each `v_i` (for `v₁`: `−e₁` is an edge direction); hull the diamond; `(1, 1)` interior to the cone of `e₁, e₂`; segment `(0, −1)`–0 not a face | true; positivity needed | none |
| 4.4, torus over `q ≠ 0` | `φ = max(0, m)` | `(0, 1)` interior; `k[x, y, q]/(xy − q)` at `q = c ≠ 0` is `k[x^(±1)]` | true | none |
| 5.5, Checks | one edge, `ℓ(s) = s`, slope 2 | `h_s(v₂) = 2s`; at `s = 0` one vertex of genus `g(v₁) + g(v₂)` | true | none |
| 6.2–6.3, (−1)-curve | `Q = 0` and `Q = ℕ` | `Q = 0`: `(m, p)` new needs `α(unit) = 0`, impossible; `Q = ℕ`: `(1, −1)`, base part maps to 0; degree `−D² = 1` matches `O_C(1)` | true over the standard log point | none |
| 6.5, Check | `z ↦ z^d` | generator of ℕ maps to d | true | none |
| 7.3, `d′[α] = [d′α]` (Summary 3) | α of degree a | Stokes: `∫ α ∧ d′η = (−1)^(a+1) ∫ d′α ∧ η`; with the sign `(−1)^(a+1)` the product is `+1`; with `(−1)^a` it is `−1` | true, sign pinned | none |
| 7.3, half-line | `η = g d″x` | `−∫₀^∞ g′ = g(0)`, bidegree `(1, 0)` | true | none |
| 7.4, balancing | tropical line; two rays; half-line | `(−1,0) + (0,−1) + (1,1) = 0`; `(−1,−1) ≠ 0`; `(1, 0) < (1, 1)` | true | none |
| 7.5 | directions `(1,0)`, `(1,2)`; line with itself | `det = 2`, index of `ℤ(1,0) + ℤ(1,2)` is 2; one crossing with `det = 1` | true | none |
| 8.2 | `t ↦ t²`; vertex current, `v = (0, ε)` | `∫ 4φ(2x) dx = 2 ∫ φ`; `ε > 0`: meets `e₁ + e₂`, `det((1,0),(1,1)) = 1`; `ε < 0`: meets `−e₂`, `det = 1` | true | none |
| 8.3 (Summary 4) | `t^a ω`; `ω^⊗r`; reduced fibre, no zeros | `μ_E = μ^MN − m N_E`, so `wt = wt^MN − m`; `μ_E + a N_E`; `r μ_E`; 0 against m | true in both normalisations | none |
| Stacky-fan unit, cokernel | `0 : ℤ → ℤ/2`; `0 : ℤ → ℤ`; `2 : ℤ → ℤ` | finite, dual `0 → ℤ` injective; infinite, dual 0 not injective; `ℤ/2`, dual injective | true | none |
| Stacky-fan unit, alteration | β injective, finite cokernel, `τ′ ⊆ τ` | `β(L) ∩ span τ ∩ span τ′ = β(L) ∩ span τ′`; index at most `[N : β(L)]` | true | none |

## Duplication audit

By object, on main, at the open heads and at the pins: stacky fans, toric stacks, fan rings,
superforms and supercurrents, δ-forms, Artin fans, virtual resolutions and integral tropical
manifolds are stated by no roadmap on main or open; "punctured" occurs elsewhere only for
pseudoholomorphic curves and punctured discs; stable log curves occur in
AnabelianGeometryAndNonabelianChabauty §3.2 in a special case, which 5.3 names; the
Kontsevich–Soibelman skeleton is named by NormalizedLinksAndModelFunctions only as left to others.
The pinned Mathlib and Tau Ceti have no declaration of a stacky fan, a superform, a log structure
on a scheme, an algebraic stack or a coarse moduli space; Tau Ceti's Stanley–Reisner ideal is the
one of a facet presentation (`TauCeti.Toric.stanleyReisnerIdeal`), compared in 3.1 and not
restated. The five names of `Suggested.lean` occur in no other roadmap. No open pull request
changes this roadmap, drops an id it cites, or adds a §2.5 to ConeComplexesAndSubdivisions.

Overlap check: read ToroidalEmbeddings, ToroidalSemistableReduction, ConeComplexesAndSubdivisions (on main), NormalizedLinksAndModelFunctions (open), WeightedBlowUps; nothing shared: cone complexes, lattice alterations and (with the unit) stacky fans are ConeComplexesAndSubdivisions', Kato fans and cone complexes of toroidal schemes ToroidalEmbeddings', skeleta of models NormalizedLinksAndModelFunctions', multi-weighted blow-ups WeightedBlowUps'; this roadmap cites each.

## Supplier-order audit

Dependency check: `depcheck: 131 roadmaps, 630 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
Section check: it read MinimalModelProgramDictionary and NormalizedLinksAndModelFunctions at the
heads of the open pull requests that add them, and reported 0 findings (no CYCLE, UNRESOLVED, HELD,
NO-NEEDS or UNSECTIONED line). No gap token and no "must provide" line in the README or the unit.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | the unit `additions/stacky-fans.md`, to stand at the end of that layer | yes | pairs `(Φ, β)`, strictness, morphisms, cokernel criterion |
| 1.1 | WeilConjectures §6.2 | main | yes | `X(Σ, R)`, base change, torus action, empty fan |
| 1.1 | GroupSchemesOverABase §§1.1 and 1.4 | main | yes | `D_S(M)`; kernel `D(M/φ.range)`, faithful flatness |
| 1.1 | SchemeAndStackFoundations §1.21 | main | yes | quotient stacks as torsors |
| 1.2 | AnalyticToricGeometryPartII §1.3 | main | yes | `φ_q`, `q ≥ 1`, and its Check on `q = 0` |
| 1.2 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | the unit | yes | multiplication by ℓ |
| 1.3 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | the unit | yes | non-strict stacky fans |
| 1.3 | ConeComplexesAndSubdivisions §2.4 | main | yes | `φ_ab⁻¹(N′_b) = N′_a` |
| 1.3 | SchemeAndStackFoundations §§1.21 and 1.23 | main | yes | unramified-stabilizer criterion, root stacks; coarse moduli spaces |
| 1.3 | WeightedBlowUps §0.3 | main | yes | coarse space for finite M, compatible with base change |
| 1.3 | GroupSchemesOverABase §1.4 | main | yes | |
| 1.3 | WeilConjectures §6.2 | main | yes | |
| 2.1 | WeightedBlowUps §§0.2 and 0.3 | main | yes | gradings; `QCoh [Spec A/D(M)]` as graded modules |
| 2.1 | SchemeAndStackFoundations §1.22 | main | yes | |
| 2.1 | GroebnerGeometry §4.10 | main | yes | a comparison |
| 2.1 | MinimalModelProgramDictionary §5.1 | open head | yes | a comparison |
| 3.1 | ScatteringDiagrams §1.1 | main | yes | conical complexes, common lineality space |
| 3.1 | ToroidalEmbeddings §1.1 | main | yes | `R[P]` as `AddMonoidAlgebra` |
| 3.2 | ScatteringDiagrams §§1.1, 1.5 and 1.6 | main | yes | *PolyhedralGluing*, bases, facet maps |
| 3.2 | ConeComplexesAndSubdivisions §§7.1 and 9.1 | main | yes | normal-fan convention; lattice polytopal complexes |
| 3.3 | ScatteringDiagrams §§1.5 and 6.3 | main | yes | `T(u, v) = (u, v − u)` |
| 3.4 | ConeComplexesAndSubdivisions §§4.1 and 7.3 | main | yes | convexity over a complex against absolute convexity; `h_(P_ψ) = ψ` |
| 3.4 | ScatteringDiagrams §1.5 | main | yes | |
| 3.7 | ScatteringDiagrams §1.5 | main | yes | |
| 4.3 | CrystallineCohomology §CR.5:log-algebra.1 | main | yes | |
| 4.3 | ScatteringDiagrams §4.4 | main | yes | *SlabAlgebra* |
| 4.4 | ToroidalEmbeddings §1.1 | main | yes | |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.1 and §CR.5:log-algebra.4 | main | yes | charts; divisorial log structures |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.1 and §CR.5:log-algebra.2 | main | yes | strict morphisms, fs fibre products |
| 5.1 | SchemeAndStackFoundations §§1.18 and 1.19 | main | yes | |
| 5.2 | ToroidalEmbeddings §§1.1 and 3.4 | main | yes | |
| 5.2 | CrystallineCohomology §CR.5:log-algebra.3 | main | yes | log smoothness |
| 5.3 | CrystallineCohomology §§CR.5:log-algebra.1–CR.5:log-algebra.3 | main | yes | |
| 5.4 | ConeComplexesAndSubdivisions §6.1 | main | yes | several arrows and self-arrows allowed |
| 5.4 | ToroidalEmbeddings §§3.4 and 8.1 | main | yes | the nodal cubic Check is there |
| 5.5 | ConeComplexesAndSubdivisions §§1.1 and 6.1 | main | yes | |
| 5.5 | TropicalAndBerkovichArithmetic §3.1 | main | yes | metric graphs with genus and rays |
| 6.1 | CrystallineCohomology §CR.5:log-algebra.1 | main | yes | |
| 6.3 | ToroidalEmbeddings §3.2 | main | yes | |
| 6.6 | SchemeAndStackFoundations §1.18 | main | yes | |
| 7.2 | TropicalAndBerkovichArithmetic §4.4 | main | yes | the non-primitive-normal Check is there |
| 7.2 | ScatteringDiagrams §1.1 | main | yes | |
| 7.4 | TropicalAndBerkovichArithmetic §4.4 | main | yes | |
| 8.1 | TropicalAndBerkovichArithmetic §§0.22, 4.1 and 4.4 | main | yes | `⟨trop(x), u⟩ = −log|χ^u(x)|` |
| 8.2 | TropicalAndBerkovichArithmetic §4.1 | main | yes | |
| 8.3 | NormalizedLinksAndModelFunctions §§2.4, 3.1, 5.1 and 5.4 | open head | yes | sncd-models, `Sk(𝒳)`, `ρ_𝒳` in §5.4 |
| 8.3 | TropicalAndBerkovichArithmetic §0.22 | main | yes | |
| 8.4 | MinimalModelProgramDictionary §§0.4 and 3.2 | open head | yes | |
| 8.4 | NormalizedLinksAndModelFunctions §§5.1 and 5.4 | open head | yes | |

The stacky-fan unit, reviewed as a supplier addition: it belongs to ConeComplexesAndSubdivisions
Layer 2, whose last unit is 2.4, and 2.5 is free there (the supplier writes "§2.5" only after
Abramovich–Caporaso–Payne). It is stated for any finitely generated abelian group, not for this
roadmap's case, has a *Needs* line (1.4, 2.4 and four Tau Ceti declarations, each opened at the pin),
carries no record line and no gap, and cites Geraschenko–Satriano only at locators 1.1 gives. Its
four facts and four Checks were recomputed (rows above). Library names opened at the pin:
`TauCeti.Toric.Fan` and `TauCeti.Toric.FanHom` (`TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean`),
`TauCeti.Toric.Fan.nsmulHom`, `nsmulHom_one`, `nsmulHom_mul` (`…/Fan/Power.lean`),
`TauCeti.Toric.IsIntegralLattice.extend` (`…/Algebraic/Lattice/Basic.lean`), `TauCeti.Toric.IsNonface`
and `TauCeti.Toric.stanleyReisnerIdeal` (`TauCeti/Geometry/Toric/Delzant/FacetRing/Basic.lean`),
`TauCeti.AlgebraicGeometry.PointedPrestableFamily`, `PrestableMap`, `PrestableMap.IsStableMap`,
`PrestableMap.pullbackFunctor` (under `TauCeti/AlgebraicGeometry/Curves/`); Mathlib
`PointedCone.IsFaceOf` (`Mathlib/Geometry/Convex/Cone/Face/Basic.lean`), `TestFunction`,
`Distribution` (`Mathlib/Analysis/Distribution/`),
`integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`
(`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`).

## Headline theorems, padding and the Lean form

Headlines of the Summary: (1) the dense torus of a toric stack, with the examples `β = id` and
`ℙⁿ`; (2) the embedding of the fan ring and the central fibre of the local model; (3)
`d′[α] = [d′α]`; (4) the behaviour of the weight function under `t^a` and tensor powers. (2) is
stated (`exists_fanRing_projections`, `exists_localModel_centralFibre`, with the definitions
`fanRing`, `IsStrictlyConvexOnFan`, `localModelAlgebra`, all with real bodies). (1), (3) and (4)
are named in the module docstring as not statable, and the reasons hold at the pin, C03 apart: no
algebraic stacks or coarse moduli spaces, no superforms, no analytification of varieties.

Elaboration with `lake env lean` from the content checkout: two warnings, `declaration uses
'sorry'` at the two theorems, nothing else. No `set_option`, no sorry'd data, `theorem` only, a
docstring on each declaration, four Mathlib imports. One-tactic probe on both theorems with `simp`,
`rfl`, `infer_instance` and `exact?`: each fails on both, so nothing is padding. `#check @name` on
the five declarations: the elaborated types carry every binder (the file has no `variable`), and
agree with 3.1, 3.4 and 4.4. Every backticked name the README gives as this roadmap's own is
declared.

## Copyright, licences and scope

Wording: the fifteen sampled sections and six further passages (the fantastack definition of 1.3,
the definition of punctured maps in 6.2, the tripod Check of 8.1, the docstrings of `fanRing` and of
`exists_localModel_centralFibre`, the essential skeleton of 8.4) were set beside their sources; the
only shared runs longer than six words are the hypothesis lists of N01. Arrangement: Mihatsch has the
largest share of the locators; its sections run 2.1 piecewise linear spaces, 2.2 piecewise smooth
forms, 2.3 weights and integrals, 2.4 flatness, 2.5 smooth forms, 2.6 tropical spaces, 2.7 δ-forms,
3 skeletons, 4.1–4.3 δ-forms, examples and integration on analytic spaces, 5 Green forms; Layer 7
merges 2.2 with 2.5 in 7.1 and 2.3 with 2.6 in 7.2, omits 2.4 and 5, and its order is forced by
7.1 → 7.2 → 7.3 → 7.4 → 7.5 → 8.1 → 8.2. Reuse: no table, figure or list of examples is taken over.

Source independence: 21 passages compared with 14 sources, none shared beyond the hypothesis lists of N01; largest share mihatsch-delta-forms-lubin-tate, 39 of about 245 locators; contents compared with mihatsch-delta-forms-lubin-tate: independent.

Research link: The sections are the vocabulary of Chan–Leung–Ma (2025) on smoothing maximally degenerate Calabi–Yau spaces, Gross–Siebert's intrinsic mirror symmetry (2026), Hanlon–Hicks–Lazarev (2024) on virtual resolutions, Mihatsch (2024) on δ-forms and Yang Li (2025) on essential skeleta; the README's "Downstream consumers" and the texts read for the sample.

Scope: mainstream mathematics — algebraic geometry; the definitions are stated in Trans. AMS 367 (2015), J. AMS (2005 and 39, 2026), Forum Math. Pi 12–14 (2024–2026), Duke Math. J. 173 (2024), Invent. Math. 240 (2025); venues read from the DOIs of the manifest, not from publishers' pages; no source's author is the pull request's author.

## Verified sound

- Elaboration, probes and signatures as above; 5 declarations, 2 theorems, 0 padding.
- 15 sampled sections read at their locators in 14 cached texts; one locator slip (C01).
- 49 rows of supplier citations resolved, on main or at the open head; 16 library names opened at
  the pins.
- 23 rows of computed instances; two failures (R01, R02).
- Downstream use: "every finitely generated Pic(X)-graded B-saturated module over the Cox ring of a smooth projective toric variety has a virtual resolution of length at most dim X" (Hanlon–Hicks–Lazarev, Corollary C, from "Downstream consumers"), 6 clauses: toric variety → WeilConjectures §6.2; Cox ring and its grading → 2.1; irrelevant ideal → 2.1; B-saturated → 2.1; virtual resolution and length → 2.2; dimension → WeilConjectures §6.2.
- Downstream use: "the central fibre of the local model of a toric degeneration is the fan ring" (Chan–Leung–Ma §2.4, in Lean), 5 clauses: family of cones with convex support → Mathlib `PointedCone`, `Convex`; strictly convex integral φ → `IsStrictlyConvexOnFan`; `k[P_φ]` → `localModelAlgebra`; q → the hypothesis on `q`; fan ring → `fanRing`. A scratch instance over `Int.castAddHom ℝ` with a family of cones of ℝ elaborated with no further instance argument; over the empty family the two relations `z^0 − 1` and `z^0` lie in the ideal, as 3.1 says.
- Downstream use: "the stack of basic stable punctured maps to `X → B` of type β" (Abramovich–Chen–Gross–Siebert, Definition 3.8), 7 clauses: fs log schemes → CrystallineCohomology §CR.5:log-algebra.1; punctured curve → 6.1 on 5.3; punctured map, pre-stable, stable → 6.2 with `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`; global contact orders → 6.3; type → 5.5; basic → 6.4; fibred in groupoids → SchemeAndStackFoundations §1.18.
- The roadmap names no end goal beyond its consumers, and the filed "Why it matters" gives none; nothing is asked.
- `metadata.toml`: `topic = "math.AG"`, `core = true`, right for algebraic geometry. `sources.toml`: 26 entries, each cited work recorded, no path.
- Filed text: 27 sections compared (the scope paragraph and the 26 definitions of board issue 41468; the rules read as one); departures: none. The rows `corrected: F06`, `corrected: F08` and `corrected: C01` of the earlier reports were read against 8.4, 6.4 and 5.5; R01 adds a correction to "Toric stack".

## Not verifiable

- Olsson, *Logarithmic geometry and algebraic stacks* (Definition 5.1, Corollary 5.8, Proposition
  5.17, §5), recorded as uncertified: not read; 5.1 cites it through Gross–Siebert and
  Abramovich–Wise, which were read.
- That the two closures of C05 differ on some instance: not computed.

## Source issues

- **Gap** in gross-siebert-log-degeneration-data-i at Definition 1.58, printed p. 44: the source says the auxiliary polytope of a cell is a face of the full monodromy polytope, with no hypothesis; it should assume positivity, as the hexagon instance of 3.6 (a manifold with boundary) shows; affects nothing.

## For the human reviewers

- Licence: `olsson-log-geometry-stacks` is paywalled and cited by locator only (`sources.toml`, status uncertified); its three locators in 5.1 were not checked against the text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "31c2373ac820f85beaf618a4579dc0d3ce8303b1", "job": "REV-PKG-ToricLogarithmicAndTropicalGeometryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->

# FIX-RT-TwistedBundlesAndHermitianPencilsPartV~1

Repair of red-team round 1 (passes a and b) on `packages/TwistedBundlesAndHermitianPencilsPartV`.
Pass a raised two findings (F01, F02, both P2; its tables call them R01 and R02), two small
corrections and three format notes. Pass b raised no finding, four small corrections and two format
notes. Every finding was checked against the mathematics and the cited texts. Both are right and
both are applied. All small corrections and notes are applied, except where nothing in this package
can or should change (listed below). One of them, RT~1b/C01, is applied differently in one unit, and
its section says why.

## RT-TwistedBundlesAndHermitianPencilsPartV~1a/F01 (P2) — applied

Old (9.2): "Let U be a panel of degree d over k and R a path of U, and L_1, …, L_β line bundles on X."
New: "Let U be a panel of degree d over k, of characteristic p, R a path of U, and L_1, …, L_β line
bundles on X."

Evidence. Conventions (i) puts k in characteristic p only "wherever Frobenius maps occur". 9.2's
statement names p (j ≤ p^a, u_i < p^a, rank 3p^a) but has no Frobenius map, and Layer 3 has no
standing hypothesis. So as written 9.2 claimed every field. Its route goes through 9.1 (characteristic
p), whose step (5) takes the prescribed determinant ρ^*δ from 1.1(ii). The formal library states
`shifted` under `[Fact (ringChar k).Prime]` with `p := ringChar k` (OAI26lib, HermitianEndpoint/Proof.lean;
extraction lines 28–30 and 36–42). The filed Conventions (i) has "k is a field of prime
characteristic p", so this restores the filed hypothesis. (Pass a's text says "the wording of 9.1";
9.1 already names the characteristic, and the sentence it quotes is 9.2's.)

Pattern. Every statement was checked for p-powers without a named characteristic:

- 0.1, 7.1, 8.1, 10.1 and 10.2 involve no p.
- 6.1–8.4 sit under Layer 2's standing "of characteristic p".
- 1.1, 1.2, 3.1, 4.1, 9.1, 11.1, 11.2 and 12.1–12.4 name it.
- 10.3 got it only through the returns of 1.2 (defined for k of characteristic p) and quantifies over
  clouds with (c, p^a, y). It now says "Let k be algebraically closed of characteristic p", the filed
  form under the filed Conventions (i).

## RT-TwistedBundlesAndHermitianPencilsPartV~1a/F02 (P2) — applied

Old (4.1, route (positive)(1)): "… deg A − t·deg R > 2g_C − 2 (SchemeAndStackFoundations §3.2)".
New: g_C = dim_k H¹(C, O_C). SchemeAndStackFoundations §3.2 is applied to C over k′ = H⁰(C, O_C).
k′/k is finite and separable (k perfect), so C is smooth and proper over k′. It is geometrically
connected over k′ by SchemeAndStackFoundations §3.1 (genus_baseChange: H⁰ stays the field after every
extension). Degrees and g_C over k are e = [k′ : k] times those over k′, so e·deg′ > 2e·g′ − 2 gives
deg′ > 2g′ − 2.

Evidence for the finding:

- SchemeAndStackFoundations §3.2 on main states the degree bounds for "a smooth proper geometrically
  connected curve".
- The pinned Tau Ceti lemma it names,
  `InvertibleSheaf.subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree`
  (`TauCeti/AlgebraicGeometry/Curves/HighDegree.lean`), takes `[GeometricallyConnected (X ↘ Spec k)]`.
- TwistedBundlesAndHermitianPencilsPartIII Conventions (ii), at its open head, makes a base curve "a
  smooth projective integral k-scheme of dimension one".
- Instance: ℙ¹ over 𝔽₄, read over 𝔽₂, is such a scheme, with H⁰ = 𝔽₄, so it is not geometrically
  connected over 𝔽₂.

Pass a's suggested clause says that "2g − 2 over k" is [k′ : k] times its value over k′. That holds
for −2χ_k(O_C), not for 2·dim_k H¹ − 2. The text therefore fixes g_C = dim_k H¹(C, O_C) and uses the
inequality, which is enough for a sufficient condition.

Also changed:

- A Check under 4.1 records the instance: over 𝔽₄, O(−1) has degree −1 and is acyclic, and O(−2) has
  degree −2 with H¹ = 𝔽₄. Over 𝔽₂ these degrees are −2 and −4, and 2g_C − 2 = −2.
- SchemeAndStackFoundations §3.1 is added to 4.1's *Needs:* line, to Layer 1's Dependencies, and as a
  bullet under `### From TauCetiRoadmap.SchemeAndStackFoundations`. The §3.2 bullet there now says 4.1
  uses it over H⁰(C, O_C).

Pattern. The other uses of §3.2 are 10.1 (k algebraically closed) and the unit §3.10 (geometrically
connected by hypothesis), and both are covered. 3.1 uses §3.3 and 4.1 (negative) uses §3.9; neither
needs geometric connectedness.

## Small corrections and format notes

Applied without dispute:

- **RT~1a/C02** (8.4). "the direct image along F_q^X of the restriction of E′ to X_(p^q)" →
  "the direct image along the jet Frobenius X_(p^q) → X of …". The t-adic layers are on X ⊂ X_(p^q),
  and pushing them along X ⊂ X_(p^q) → X is F_q^X ("each pushed along F_q^X").
- **RT~1a/N02** (8.2). C is now quantified: "for every n ∈ ℕ, every line bundle C on X, every
  twisted line T small for (L, n, C) …". D₀ = c + 1 depends on L only, and the threshold in q comes
  after C.
- **RT~1a/N01, RT~1b/N01** (Locators of 12.1 and 12.2). They now read "(br_kill, a private lemma,
  reached through exclusion_of_boundedExponent)" and the same for `bound_of_exponent`. Both are
  `private lemma` in the library's Arithmetic.lean (lines 43 and 57 of its extraction).
- **RT~1b/C02** (the Layer 3 example). The direction is now that of tracking: the dual of the kernel
  bundle, twisted by O(−1), "receives, from an iterated extension of r copies of O(y) ⊗ O(−1) = O, a
  morphism bijective at the given points". This matches dualising syz(A) → syz(A/A(−ry)) in 10.1's
  route. Degree check on ℙ¹: syz(A) has rank r and degree −r, so the dual twisted by O(−1) has degree
  r − r = 0.
- **RT~1b/C03** (first Check of 0.1). "that is the case excluded here" → "0.1 covers that case too,
  with a C that may depend on f, and claims no constant of that form". 0.1 assumes no relation
  between f^*L and K, so the case f^*L ≅ K^q is included.

Nothing to change in this package:

- **RT~1a/C01, RT~1b/C04.** §§0.32, 2.26, 2.27 and 4.26 are the next free ids on main, which is what
  the brief requires a unit to carry. Other packages and open pull requests add the same ids; the
  second to merge renumbers its addition and its citations. The *Needs:* lines cite the units by layer
  and title.
- **RT~1a/N03, RT~1b/N02.** The bare form `TwistedBundlesAndHermitianPencilsPartIV 1.1` (and
  `RankTestsAndBlockApproximationPartII 4.1`) stays. Neither roadmap is on main or in an open pull
  request, so the signed form is refused until they are; the port writes it.

## RT-TwistedBundlesAndHermitianPencilsPartV~1b/C01 (small correction) — applied differently

In the unit §2.26 (General position and covers by unit loci), it is applied as asked:

- The statement no longer makes the Čech comparison conditional on separatedness. It now says every
  nonempty finite intersection of the loci is affine, so the Čech complex computes quasi-coherent
  cohomology "with no separatedness hypothesis". The filed separated case is an instance.
- The route says why: on the affine Z_(s_i), s_i trivialises A^n, so Z_(s_(i_0) ⋯ s_(i_m)) is the basic
  open of a function on Z_(s_(i_0)), hence affine.
- Tau Ceti `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology`
  (`AlgebraicGeometry/Cohomology/Cech/Basic.lean`) asks exactly
  `∀ s : Finset ι, s.Nonempty → IsAffineOpen (s.inf U)`, with no separation hypothesis.
- The README's contract line for §2.26 follows.

In the unit §4.26 (Deformation with fixed determinant), the cover 𝔘 is assumed affine only on pairwise
and triple intersections, not on all finite ones, while the cited comparison asks for all of them. So
"when Z′ is separated" is replaced by "when every nonempty finite intersection of members of 𝔘 is
affine, as on a separated Z′", rather than dropped. The statement itself (the Čech hypothesis) is
unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.2 (now with char p) | p = 2, a = 0, j = 1, one L_1 = O | u = 0 only; rank 3·2⁰ = 3 on X_1 = X; t = d₁ − c, bound c + \|t\| | agrees with the Layer 3 example | hypothesis added |
| 9.2, other characteristic | char k = 0, any prime p | 1.1(ii) gives no ρ, so 9.1(5) has no prescribed determinant ρ^*δ | route unsupported, as the finding says | hypothesis added |
| 10.3 (now with char p) | returns of 1.2 | defined only for k of characteristic p | statement unchanged in content | wording |
| 4.1 (positive)(1), new clause | C = ℙ¹ over 𝔽₄ as an 𝔽₂-scheme; e = 2, g′ = 0 | g_C = 0; deg_k O(−1) = 2·(0 − 1) = −2, deg_k O(−2) = 2·(−1 − 1) = −4; over k′: −1 > −2 acyclic, −2 has H¹ = 𝔽₄ | bound over k′ correct; over k, deg > 2g_C − 2 = −2 is sufficient (O: 0 > −2, acyclic) | clause and Check added |
| 4.1, inequality transfer | e = 1, 2, 3; g′ = 0, 1, 2 | e·deg′ > 2e·g′ − 2 ⇒ deg′ > 2g′ − 2/e ≥ 2g′ − 2 (e = 1: equality of thresholds; e = 2, g′ = 1: deg′ > 1, so deg′ ≥ 2 > 0) | true | — |
| 4.1, k′ separable and smooth | k perfect, k′ = H⁰ finite | every finite extension of a perfect field is separable; C → Spec k′ is the graph (open immersion into C ×_k k′) followed by a smooth base change | smooth over k′ | — |
| 4.1, geometric connectedness | C over k′ with H⁰ = k′ | SchemeAndStackFoundations §3.1: H⁰(C_K) = K for every K ⊇ k′; a field has no nontrivial idempotent | connected after every extension | §3.1 cited |
| 8.2 (C quantified) | c = 2, n = 3, t = 2, d = 7 | (c + 1)(nt + 1) − (d + tnc) = 21 − 19 = 2; D₀ = c + 1 independent of C | true | quantifier added |
| 8.4 route (map renamed) | product path, j = 1 | X_(p^q) = X × Spec k[τ]/(τ^(p^q)) → X; restricted to X it is F_q^X; p^q layers | rank p^q·p^(2q) = p^(3q) | wording |
| 0.1 first Check | ℙ¹, f_e, M = O(−1), b = 0 | f_e^*M = O(−p^e) regular at C iff C ≥ p^e − 1; with q = p^e, C₀ = 1: q(b + C₀) − 1 = p^e − 1 | 0.1 includes the case | wording |
| Layer 3 example, direction | ℙ¹, A of degree r | syz(A) rank r, degree −r; dual ⊗ O(−1) degree 0; the morphism goes from the extension of copies of O to the dual | agrees with Conventions (ii) tracking | wording |
| unit §2.26, Čech clause | ℙ², x_0, x_1, x_2 | U_0 ∩ U_1 = Spec k[x_1/x_0, x_2/x_0][x_0/x_1], affine; triple intersection likewise | no separatedness used | statement and route |
| unit §2.26, where separatedness entered | the cover Z_(s_0), …, Z_(s_δ) of the unit | the comparison uses only that the intersections Z_(s_(i_0) ⋯ s_(i_m)) are affine (row above); no step uses the diagonal of Z | the hypothesis was not used; the separated case is an instance | dropped as a condition |
| unit §4.26, parenthetical | cover with affine pairwise and triple intersections | Tau Ceti's comparison asks all nonempty finite intersections affine | hypothesis named as the comparison asks | wording |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | SchemeAndStackFoundations §3.1 | yes, main | yes | genus_baseChange: proper curve with H⁰ = k keeps H⁰ = K after every extension |
| 4.1 | SchemeAndStackFoundations §3.2 | yes, main | yes, applied over k′ = H⁰(C, O_C) | deg L > 2g − 2 gives H¹ = 0 on smooth proper geometrically connected curves |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes, open head | yes | base curve smooth projective integral (Conventions (ii)) |
| 9.2 | 9.1; RankGapsOnThickCrosses §§2.6 and 3.1 | yes | yes | unchanged; characteristic p now explicit |
| 10.3 | its unchanged *Needs:* | yes | yes | only the characteristic was made explicit |
| unit §2.26 | §2.2; Tau Ceti `homologyCechComplexIsoCohomology` | yes, main and pin | yes | nonempty finite intersections affine, no separation |
| unit §4.26 | §2.2 | yes, main | yes | |

## Checks

- **Elaboration of `Suggested.lean`.** `lake env lean` on it from the content checkout: exit 0, no
  output. It is unchanged and declares nothing, so there was no `#check` comparison to make.
- **Dependency check:**

      depcheck: 91 roadmaps, 384 edges, 0 problem(s)

- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencilsPartIII; RankGapsOnThickCrosses; RankGapsOnThickCrossesPartII; TwistedBundlesAndHermitianPencils; PlanarPricesInPositiveCharacteristic; RankTestsAndBlockApproximation
      sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- No gate failures were listed for this round.

## Notes for the maintainer

- No section id, Lean name or heading changed. Other roadmaps cite nothing that moved.
- Two unit texts changed (§§2.26 and 4.26 of SchemeAndStackFoundations, in `additions/`), only inside
  the units. Their ids and titles, and `additions.json`, are unchanged.
- 4.1 now also needs SchemeAndStackFoundations §3.1, which is on main.
- `design/plan.json`, `metadata.toml`, `sources.toml` and `Suggested.lean` are unchanged.
- Ownership against open pull requests was not rechecked beyond the sections cited above. No new
  object is stated.

## Beyond the filed text

- A Check under 4.1 (the base curve ℙ¹ over 𝔽₄ read over 𝔽₂).
- SchemeAndStackFoundations §3.1 as an input of 4.1.
- In the §2.26 unit, the affineness of all finite intersections of the unit-locus cover.

## Filed text

| filed section | where | status |
|---|---|---|
| §4 (vanishing on dilated families) | 4.1 | same statement; the design's route step (positive)(1) corrected (RT~1a/F02): §3.2 applied over H⁰(C, O_C) |
| §8(b) (budget) | 8.2 | reworded: the line bundle C, unquantified as filed, is quantified after n |
| §8(d) (comparison of samples) | 8.4 | same statement; route wording (the map along which the closed fibre is pushed) |
| §8 Needs, the addition on affine covers by unit loci | unit §2.26 | reworded: the Čech comparison is stated with no separatedness hypothesis (RT~1b/C01); the filed form ("when Z is separated") is the special case and follows |
| §9(b) (shifted stabilisers) | 9.2 | same as filed under the filed Conventions (i) (k of prime characteristic p), whose hypothesis the README had lost; restored (RT~1a/F01) |
| §9 Needs, the addition on deformation with fixed determinant | unit §4.26 | reworded: the comparison of Čech H² with H² is said to hold when all finite intersections are affine, the separated case named |
| §10(c) (tame payloads) | 10.3 | same as filed under the filed Conventions (i); characteristic p made explicit |
| §10(a) | Layer 3 example of 10.1 | statement untouched; the example's direction corrected |
| §12(a), §12(b) | 12.1, 12.2 | same; the Locators say the lemmas are private |

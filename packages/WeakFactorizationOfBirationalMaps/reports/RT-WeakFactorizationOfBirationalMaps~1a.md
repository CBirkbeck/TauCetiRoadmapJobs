<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/28031#issuecomment-7530219120 -->
Red team round 1 pass a (claude) of 579c844

Verdict: accepted

**Source independence:** 16 passages compared with 6 sources, none shared beyond formulas and standard names; largest share abramovich-temkin2019, 35 of about 123 locators; contents compared with abramovich-temkin2019 (sections 1–5 and Appendix A) and with abramovich-temkin2017 (sections 3–5): independent. Layers 5 and 6 precede Layer 7, the reverse of the source's sections 4 and 3; Layer 8 follows its section 5 in the order its *Needs* lines force (8.1 → 8.2 → 8.3 → 8.4), with the charts of 8.2 rebuilt at the walls; Layers 3 and 4 keep the order of the 2017 paper that 3.2 → 3.3 → 3.4 and 4.1 → 4.2 → 4.3 → 4.4 force, with its sections 3.4 and 3.6, 4.3 and 4.4, 4.5 to 4.7 merged and its sections 3.5, 4.1, 5.1, 5.2 not taken over.

**Research link:** The headline 8.5 and 8.4 are the weak factorization theorem of Abramovich–Karu–Matsuki–Włodarczyk (2002) and Włodarczyk (2003, 2009) in the functorial form of Abramovich–Temkin (2019) for quasi-excellent schemes; Bittner (2004) uses it to present the Grothendieck ring of varieties. Rests on the README's sources and consumers, read at their locators.

Accepted; six small corrections and three format notes, none blocking. No finding (P1 or P2) survived
verification: every statement, Check and worked example I could compute came out as stated, the five
declarations of `Suggested.lean` say what README 0.1, 0.4 and 8.5 say, every cited library declaration exists
at the pins, and every cited sibling section exists with the cited subject. The three declared gaps are not
raised; each is stated with its hypotheses under `## Exact supplier contracts` with the slug of the plan.

Dependency check (run on the README as it stands, no edits made):

    depcheck: 49 roadmaps, 198 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Small corrections

## C01 — Section 4.12 of SchemeAndStackFoundations uses U-admissible blow-ups but does not define them

In 0.2 (line 178) and in the ownership list (line 1499) the README says that U-admissible blow-ups "are those
of" and are "owned by" SchemeAndStackFoundations §4.12. A reader who follows the pointer finds no definition:
§4.12 there speaks of "a `U`-admissible blow-up `S' → S` (StableReduction Layer 4)" and states
`modification_domination` with it, and the README of StableReduction does not contain the word "admissible";
the only definition among the roadmaps on main is AdicCoefficientsAndComparisonsPartII §0.6 ("centre disjoint
from U, cut out by a finite-type ideal"). Nothing is lost mathematically, because 0.2 writes the definition out
in its parenthesis; and `modification_domination`, the statement 8.5 consumes, is in §4.12 as cited. The
smallest change: say that the notion is the one defined in the parenthesis (it agrees with
AdicCoefficientsAndComparisonsPartII §0.6), and keep §4.12 as the owner of the domination statement only.

## C02 — The Check of 0.3 on `V(y − x²)` is attributed to a Check that treats a different boundary

The first Check of 0.3 (lines 270–272) takes `D = V(xy)` and cites "ResolutionOfSingularitiesCharacteristicZero
§1.5, Checks". The Check there reads "`C={y=x²}` and `H={y=0}` in `A²` fail the simultaneous-coordinate
condition at 0": its boundary is the single line `V(y)`, tangent to the curve. The statement of 0.3 is true as
written (at the origin the parameters cutting out the two branches of `V(xy)` are unit multiples of x and y,
and neither they nor the pair cut out `V(y − x²)`), but it is not the supplier's example. Either write "as in
the Check of §1.5 there, where the boundary is `V(y)`", or change the example to `D = V(y)`.

## C03 — 7.3 defines the toroidal weak factorizations as "weak factorizations (0.4)" of an object that is not an object of 0.4

In 7.3 (lines 1213–1216) the objects of `TorFact_rs` are "weak factorizations (0.4) of the toroidal blowing
up". The second notion of 0.4 is defined for a triple `(X₂, I, D₂)` with X₂ quasi-excellent and `X₁ = Bl_I X₂`
an ordinary blow-up, with terms `V_i = Bl_{J_i} X₂`. An object of `TorBl_rs` has no quasi-excellence
hypothesis (7.2 and 7.3 are stated without hypothesis on the characteristic, and the Examples include
semistable models over any discrete valuation ring), and it is the normalized blow-up of a toroidal ideal J,
its terms being toroidal blow-ups (normalized) along the `J_i`. An implementer cannot tell whether 0.4 is to
be applied with quasi-excellence dropped and with which ordinary ideals. One sentence settles it: for
example, "as in 0.4 without the quasi-excellence of X₂, with `D₂` the toroidal boundary, the terms being the
normalized blow-ups of the toroidal ideals `J_i`" (8.3 and 8.4 then obtain the ordinary ideals on X₂ from 0.2,
as they already say).

## C04 — 6.3 identifies an open of `B_I` with a construction that its supplier makes only over a field

6.3 (lines 1077–1080) says that the complement of the strict transform of `{0} × X₂` in `B_I` "is the
deformation to the normal cone of `V(I) ⊆ X₂` of SchemeAndStackFoundations §5.5", for X₂ any Noetherian
scheme, and lists §5.5 under *Needs*. Layer 5 of SchemeAndStackFoundations fixes its conventions as "schemes
locally of finite type over one fixed field `k`", so for the schemes of this roadmap (regular quasi-excellent
ℚ-schemes, not of finite type over a field) §5.5 states nothing. No proof here uses the identification: 6.3
builds `B_I` directly from Tau Ceti's blow-up. Restrict the sentence to X₂ of finite type over a field, or
call it the same construction over a general base, and mark §5.5 in the *Needs* line as a comparison only.

## C05 — The Part II that WeightedBlowUps proposes is destackification, not weak factorization of orbifolds

Under "Downstream consumers" (line 1463) the README writes "The destackification Part II proposed by
WeightedBlowUps (weak factorization of orbifolds)". At its open head that roadmap proposes, as Part II,
"smooth stacky blow-up sequences, standard pairs, divisorialification and functorial destackification of tame
stacks with diagonalizable stabilisers (Bergh)", and lists "birational cobordisms and weak factorization"
among the things outside it; the words "weak factorization of orbifolds" occur there only in the title of the
Bergh–Rydh reference. Drop the parenthesis, or say that weak factorization of orbifolds would be a consumer
of 8.4 that no roadmap plans yet.

## C06 — The third Check of 6.1 exhibits no cobordism

The Check "Collapsibility is not automatic" (lines 1037–1038) says that a cobordism with a fixed component F
and a point flowing from F to F has the loop `F ≺ F`. That is the definition of a loop; no such B is given, so
the Check cannot fail and does not show that the hypothesis of collapsibility excludes anything. If a witness
is wanted, give one (an explicit B with a cycle `F₁ ≺ F₂ ≺ F₁`, as in the proper non-projective threefolds
already used in the Check of 0.2); otherwise keep only its second half, that the cobordisms of 6.2 have a
strictly increasing χ.

## Format notes

## N01 — "proper toroidal birational map (ToroidalEmbeddings §4.5)" in 7.2 (line 1184): the term defined there is "toroidal birational map"; properness of the graph closure is a consequence when the schemes are separated. Either drop "proper" or say that it is automatic.

## N02 — "toroidalization of morphisms and semistable reduction (ToroidalSemistableReduction)" (line 1517): that roadmap's own text says "Toroidalization of morphisms is AdicCoefficientsAndComparisonsPartII §6.1" and keeps only the classical forms; name both.

## N03 — 6.4 (line 1110): "the singular locus of `B_I`, which lies over `P((E_I)₁)`" should read "in `P((E_I)₁)`" (it is the complement of the two smooth semistable loci of 6.3 inside `B_I`).

## Record of the adversarial pass

Declarations of `Suggested.lean` (all in `namespace TauCetiRoadmap.WeakFactorizationOfBirationalMaps`, no
`variable` block, every binder explicit; elaborated types as supplied with the brief, compared by hand with the README
statements; nothing changed; no Lean was run in this pass).

| Declaration | Context and binders | Instances tried, values | Result |
|---|---|---|---|
| `IsProperBirational φ` (0.1) | `{X Y : Scheme.{u}} (φ : X.PartialIso Y)`; density of source and target are fields of Mathlib's `PartialIso` | `𝔸¹ ⊂ ℙ¹`: image of `𝔸¹ → 𝔸¹ × ℙ¹` is the graph, proper over `𝔸¹`, not over `ℙ¹`: false, as wanted. Identity of a separated X: image is the diagonal, proper over both: true. Doubled-origin line: image is the line with four origins, not separated over X: false (README 0.4, Check 3). Empty schemes: true | agrees with 0.1; for reduced Noetherian source the morphism is quasi-compact, so the image is the reduced closure |
| `IsBlowupAlongRegularCentre f S` (0.2, 0.4) | `{V W} (f : V ⟶ W) (S : Set W)` | unit ideal: `Z.subscheme` empty, regular, support empty: `f` an isomorphism passes. Zero ideal on a component C of `X ⊔ C`: blow-up is X (Proj of an algebra in degree 0 is empty), passes, and is excluded one level up by density | as README; the wrong model is excluded by `isDominant` in the structure |
| `WeakFactorization φ` (0.4) | fields: `V`, regular, Noetherian, separated, `ι` open immersions with dense image, ends, steps | chain `X → X ⊔ C ← X`: every field holds except `isDominant` (computed above). Length 0: needs `X₁ ≅ X₂` compatibly with φ. Step condition: centre in the target of the blow-up, disjoint from `range ι` of that target (both disjuncts checked) | agrees with 0.4 for `U = U₁` |
| `WeakFactorization.IsProjectivityIndex F i₀` (0.4) | `{φ} (F) (i₀ : Fin (F.length + 1))` | `i = 0`: `J = ⊤`, support empty, `Bl ≅ X₁`: holds. Cremona chain `ℙ² ← Z → ℙ²`, `i₀ = 1`: Z is the blow-up of three points of either plane: holds; `i₀ = 0` fails for `i = 1` only if Z were not a blow-up of X₂, so `i₀ = 0, 1, 2` all hold here, as they should | agrees with 0.4 |
| `exists_weakFactorization` (8.5) | instances `IsRegular`, `IsNoetherian`, `IsSeparated` on both; `hX_i` (G-ring and J-2 on every affine open, B in `Type u`); `hℚ_i` (`CharZero` of every residue field); `φ`, `hφ` | dimension ≤ 1: φ is an isomorphism, `l = 0` (0.1, Check 1; quasi-finiteness recomputed from the dimension inequality). `X₁ = X₂ = ∅`: `l = 0`. Cremona over ℚ: `l = 2`, `i₀ = 1`. Small resolutions of the quadric cone: `l = 2` through the blow-up of the vertex. Without characteristic zero the statement is not claimed (hypothesis present). Conclusion mentions the roadmap's own objects | true as typed by 8.5; generality equals the README's with `U = U₁`, which 0.1 (representatives and opens) shows is no restriction (recomputed: the two inverses agree on the dense `φ(U ∩ U₁)` of `φ(U) ∩ U₂`) |

Bold targets and Checks of the README (one row per statement where a value was computed).

| Statement | Instances tried and values | Result |
|---|---|---|
| Conventions, sign rule and witness | `x(t·p) = t x(p)` on `𝔸¹`: limit at 0 for all p, at ∞ only for 0; agrees with EquivariantIntersectionTheory, Conventions item 2 (`A_d = {a : a(t·x) = t^d a(x)}`) | holds |
| 0.1 composition when `φ₁` is a morphism | graph closure inside `X₁ ×_{X₂} Γ₂`, closed in `X₁ × X₃` because X₂ is separated | holds |
| 0.1 Checks 2–4 | Cremona: Γ the blow-up of three points; `𝔸¹ ⊂ ℙ¹`; doubled origin: φ injective on each copy, not on the union | hold |
| 0.2 blow-ups through a modification | both composites `Y → Y′ → Y`, `Y′ → Y → Y′` are the identity (second one: two maps to Z over X agreeing on a dense open, Z separated over X, Y′ reduced) | holds for Z integral |
| 0.2 Check 3 | `(x², xy) = (x)(x, y)`: blow-up of the origin, `I_f = (x, y)` | holds |
| 0.3 étale-local Check | `u = y − xs`, `v = y + xs`, `uv = y² − x²(1 + x)`, `u + v = 2y`, `v − u = 2xs` with s a unit: parameters. Last-index argument: a section of a proper birational map to X₂ is an isomorphism, so the last non-trivial step blows up z | holds |
| 0.4 projectivity index `i₀ = 0` for a blowing up | `J₀ = I` is the unit ideal on `U = X₂ ∖ (D₂ ∪ V(I))` | holds |
| 0.4 Checks 3, 4 | diagonal closure of the doubled line is `X ×_{𝔸¹} X`, four origins; `X ⊔ C` computed above | hold |
| 1.1 Checks | weights `(1, −1)`: `A₀ = k[xy]`, three orbits over 0; `𝔾_m ⊂ 𝔸¹` not a preimage; `ℙ¹` not relatively affine | hold |
| 1.2 Check 3 | `ℤ[x]`, x odd: coinvariant ideal `(x)`, `V(x) = Spec ℤ` regular, `V(2x)` singular at `(2, x)` | holds |
| 1.3 route against SchemeAndStackFoundations §1.17 | its five conditions (invariant, surjective, `R → U ×_X U` surjective on points, universally submersive, invariants) each addressed | holds |
| 1.4 formula and Checks | `𝔸¹`, weight 1: `A_{<0} = 0`, `X₋ = ∅`, `X₊ = 𝔸¹ ∖ 0`. Weights `(1, 1, −1)`: `X₋ = {z₃ ≠ 0}`, quotient `Spec k[z₁z₃, z₂z₃]`; `X₊/𝔾_m = Bl₀𝔸²`; `{0}⁺ = {z₃ = 0}`. `abramovich-temkin2018` line 1237 has the opposite names, as the README says | hold |
| 2.2 Check 2 | `B = A ⊕ K/A`: `B ⊗ K = K`, `B ⊗ k = k`, coinvariant ideal `K/A`, `X′^{𝔾_m} = Spec A ≠ X′` | holds |
| 2.3 (i) and Check 3 | `k[x]/(x²)`: `H₁(L) = xA·e`, `H₁(L) ⊗ k = k·xe` (weight 3), `H₁(L ⊗^L k) = k·e` (weight 2), map zero, cokernel `Tor₁(Ω, k) = k`: agrees with the low-degree sequence of the Künneth spectral sequence | holds |
| 3.1 Checks | `(𝔸², ∅)`, weights `(1, 1)`: stratum of 0 is `𝔸²`, not toroidal; swap by `μ₂`: no homogeneous lift of `(1, 0)` | hold |
| 3.3 item 1 and Checks | `(𝔸², V(xy))`, `(a, b) ↦ a − b`: degree-zero part `ℕ(1, 1)`; `(𝔸⁴, ∅)` with `(1, 1, −1, −1)`: cone `uv = st` | hold |
| 3.4 Check 2 | translation on `𝔾_{m,k}`: `L_O = 0`, `K_O = ℤ`, chart `𝔾_{m,k} → 𝔾_{m,ℤ}` | holds |
| 4.1 Checks | `(1, −1)`: `I_1 I_{−1} = (xy)`; `(1, 1, −1)`: sum 1, add −1, `I_{σ⁰} = (x, y)²(z)²`; `𝔸¹`: `I_{−1} = 0`, on `𝔾_m` the unit ideal | hold |
| 4.3 Checks | `(𝔸², ∅)`, `(1, 1)`: `σ⁰ = {1, 1, −2}`, `I_{−2} = 0`. Deformation to the normal cone: fibre coordinate of weight 1, `I_1` the zero section; `X = 𝔸¹`: chart `(s, x/s)` of weights `(1, −1)` | hold |
| 4.4 hypothesis "free on a dense strongly equivariant open, so full" | `A^V_l` localizes at degree-zero elements to a nonzero module | holds (`abramovich-temkin2017` line 1775) |
| 4.4 Check 3 | toroidal `(1, 1, −1)`: `Ỹ = X̃ = 𝔸²`, `Ỹ₊ = Bl₀𝔸² = Bl_{O}(X̃₊)`, not `Bl(Ỹ)` | holds |
| 5.1 loci and items 1, 3 | unstable at a: all nonzero coordinates of weight `< a` or all `> a`. `E` of weights 0, 1: `ss₀ = {T₀ ≠ 0}`, `ss₁ = {T₁ ≠ 0}`, `ss₂ = ∅`. Weights 0, 2: `ss₁ ⊆ ss₀`, `ss₀ ⊄ ss₁`, `ss₁ ⊆ ss₂`. Converse of item 3 uses Assumption 4.1.1 (a point with both `E_a` and `E_{a_min}` coordinates) | hold |
| 5.2 items and Checks | `B^{ss}_a = {b_min ≤ a ≤ b_max}`; Veronese `ℙ¹`: walls 0, 2, `(B^{ss}_0)₊ = B^{ss}_1`, `(B^{ss}_0)₋ = ∅`; `(B^{ss}_{a_i})₊ = {b_min ≤ a_i < b_max}`; orbit `0 → 4` with a fixed point at 2 | hold |
| 6.1 toric model and Check 1 | `v₀ = ((1,1),1) − (e₁,0) − (e₂,0)`: weights `(−1, −1, 1)`, `(X_Θ)₋ = {z₁ ≠ 0 or z₂ ≠ 0}`, the opens of the two cones containing `((1,1),1)`, the upper boundary of ToricWeakFactorization §2.2 (`p + εv₀ ∉ |Σ|`); orbit of `⟨(e₁,0),(e₂,0)⟩` has a limit at 0 and `p + εv₀ ∈ Θ` | holds, same orientation as the supplier |
| 6.2 comparison | `B°₋ = {b_min = a₀ < b_max} = B^{ss}_{a₀+}`; pieces of `akmw2002` Definition 2.4.2 (5) equal `{b_min ≤ a_i ≤ b_max}` | holds |
| 6.3 | coordinates `U₀T₀, U₁T₀, U₀T₁, U₁T₁` of weights 0, 1, 1, 2; degree-d piece of `(I T₀², T₀T₁, T₁²)^d` at `T₀^jT₁^k` is `I^{max(0, d−k)}`; `ss₂ = {T₁ ≠ 0}`, `ss₀` the line bundle with sections `I·O_{X₁}`; `un₁ = X₁ ⊔ X₂` | holds |
| 6.4 Checks | `I = O`: `n = 0`, `Ẽ = E_I`, `d = 1`, walls 0, 2 | hold |
| 7.2 Check 1 | stars at `e₁ + e₂`, `e₂ + (−e₁ − e₂) = −e₁`, `e₁ + (−e₁ − e₂) = −e₂`; the other fan symmetric | holds |
| 7.3 Check 1 | `J = (x, y)`, `ord_J = min(a, b)`, `f = −min(a, b)`, as ToroidalEmbeddings, Conventions | holds |
| 8.1 "free over U at the interior walls" | over U, `B = ℙ¹_U`, points with `T₀T₁ ≠ 0` have `b_min = a₀`, `b_max = a_m`; semistable locus `𝔾_{m,U}` | holds |
| 8.2 Check | `B_I = Bl_pt`, fixed point `[0:0:1]` of the exceptional plane has only `U₁T₀ ≠ 0`: wall 1. Chart `(a, b, t)`, weights `(−1, −1, 1)`, `σ⁰ = {−1, −1, 1, 1}`, invariant part `(x, y)²`; in the chamber the locus over the origin of `W_{1+}` is `W_x × 𝔾_m`, free, torific ideal the unit ideal, while `J_{1+}` is a power of `(x, y)` | holds; confirms that the charts must be taken at the walls |
| 8.4 Check 3; 8.5 Checks 1, 4 | `S₃`-stable centres; splitting a centre keeps every intermediate term a blow-up of the same end in both directions of a step; `l = 6`, `i₀ = 3` | hold |
| 8.5 route | `Z₁ → Z₂` a blow-up by 0.2; ideal of `Z₁ → Z₂` is the unit ideal over `φ(U)` because Γ is the graph over U; R is the index | holds |

## Verified sound

- Declarations of `Suggested.lean` read: 5 of 5, with the module docstring. No `set_option`, no `lemma`, no
  sorry'd data, no placeholder; one `sorry`, in the theorem. No padding: four definitions, each used by the one
  theorem. Headline theorems of the README: 8.5 (stated), 8.4, 7.2 and 7.3, 4.4 with 3.3, 2.3 (each named in the
  docstring as not statable, with the missing carrier). Checked at the pins: no normal crossings divisor, no log
  structure, no quasi-excellence predicate and no regular morphism of schemes in Mathlib or Tau Ceti; Tau Ceti's
  graded relative Spec is for nonnegatively graded algebras, as the docstring says.
- README targets read: all 35 numbered sections of Layers 0–8, the Conventions, the consumers, the scope and
  the contracts, every line.
- Library declarations checked at the pins: 11 of Mathlib and 16 of Tau Ceti, all present with the meaning the
  contracts give them (`PartialIso` has dense source and target as fields; `IsModification.isIso_of_isFinite`
  asks for a reduced source and a normal integral target; `isProper_blowupToBase` asks for ideals of finite
  type on affine opens; `IsGRing` includes Noetherian).
- Locators verified against the texts: 58 (abramovich-temkin2019: 24; akmw2002: 14; abramovich-temkin2017: 10;
  abramovich-temkin2018: 5; temkin2018, wlodarczyk2009, wlodarczyk2000, bonavero2002, matsuki2000: 1 each).
- Checks and worked examples recomputed: 47, listed in the table above; none failed.
- Sibling citations checked: 68 sections or items in 19 roadmaps (on main, or at the open heads of
  ToroidalEmbeddings, ToricWeakFactorization, WeightedBlowUps and ConeComplexesAndSubdivisions, or in the
  board's package for LocalUniformization and IntegralClosureOfIdealsAndReductionsPartII). All exist with the
  cited subject; the deviations are C01, C02, C04, C05, N01 and N02.
- Ownership: the objects this roadmap owns (birational cobordisms, torific ideals and torification, relatively
  affine actions of diagonalizable groups, strongly equivariant and inert morphisms, proper birational maps,
  weak factorizations) were searched by object in the roadmaps on main and at the open heads. The only hits
  are ToricWeakFactorization, ToroidalEmbeddings and WeightedBlowUps naming them as outside their scope, and an
  unrelated use of "strongly equivariant" for D-modules. No declaration of `Suggested.lean` shares a qualified
  name with another roadmap's.
- Policy: the pull request changes only the package folder; no pull-request number, process narrative or
  machine path in the README or the docstrings; every target has a locator or a stated route.
- Gaps: the three slugs agree between the plan and the README; each names its supplier and section; what each
  asks is not provided by ResolutionOfSingularitiesCharacteristicZero §§7.5–7.7 (resolution without a
  boundary, functorial; principalization "with no claim that its general centres are regular, or that this
  pair construction is functorial") nor by CrystallineCohomology CR.5:log-algebra.4.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean command is allowed in this pass; the elaborated types compared are
  those supplied with the brief, not regenerated.
- The inner steps of the sources' longer proofs restated as routes (the homogeneous form of Kato's description
  in 3.2, the threshold theorem of 4.4, the `𝔾_a^k`-argument of 8.3): the statements and their hypotheses were
  compared with the sources, the proofs were not rechecked line by line.
- Włodarczyk 2003, §§3–9 and statement 0.0.1, and Luna, II §2: only the existence of the items was confirmed
  (they are cited for what is excluded from the scope).
- EllipticKTheory §6.4 and NeronModelsAndSemistableAbelianVarietiesPartII §4.0, cited for the two-dimensional
  strong factorization: located by a search helper, not read line by line by me.

## Source issues

- **Error** in abramovich-temkin2019 at §§5.3.4–5.3.6 (arXiv v1, printed pages 24–25): the source localizes at a point of a chamber quotient and asserts that the restricted ideal is the torific ideal of that chart's action; it should take the charts at the wall quotients and restrict to the chambers, where the action is free; affects the proof.
- **Misprint** in abramovich-temkin2019 at §1.6 (arXiv v1, printed page 5): the source says the dominating blow-up is a blow-up of the first scheme mapping to the second and factoring through the first; it should be a blow-up of the second scheme that factors through the first; affects nothing.
- **Error** in abramovich-temkin2017 at Lemma 4.7.4 (arXiv v4): the source says the action on the whole blow-up of the product along the centre in the zero fibre is relatively affine with quotient the blow-up of the centre; it should be stated on the complement of the strict transform of the centre times the line, which the charts of its proof cover; affects a stated result.
- **Misprint** in abramovich-temkin2017 at Lemma 5.5.5 and Proposition 5.5.6 (i) (arXiv v4): the source says the quotients of the plus and minus parts are blow-ups of, and fibre products with, the quotient of the blown-up scheme; it should be the quotients of the plus and minus parts of the original scheme, as its (ii) and (iii) have; affects nothing.
- **Gap** in abramovich-temkin2017 at Lemma 3.2.8 (arXiv v4): the source says the graded monoid of a special orbit exists for a relatively affine action; it should assume the action simple, as the paragraph before it does and its proof uses; affects a stated result.
- **Misprint** in akmw2002 at Example 2.2.1 (printed page 547): the source says the quotients of the minus and plus loci are the toric varieties of the projected plus and minus boundary fans; it should be minus with minus and plus with plus, as the sentences before and after have; affects nothing.

Source independence: 16 passages compared with 6 sources, none shared beyond formulas and standard names; largest share abramovich-temkin2019, 35 of about 123 locators; contents compared with abramovich-temkin2019 (sections 1–5 and Appendix A) and with abramovich-temkin2017 (sections 3–5): independent. Layers 5 and 6 precede Layer 7, the reverse of the source's sections 4 and 3; Layer 8 follows its section 5 in the order its *Needs* lines force (8.1 → 8.2 → 8.3 → 8.4), with the charts of 8.2 rebuilt at the walls; Layers 3 and 4 keep the order of the 2017 paper that 3.2 → 3.3 → 3.4 and 4.1 → 4.2 → 4.3 → 4.4 force, with its sections 3.4 and 3.6, 4.3 and 4.4, 4.5 to 4.7 merged and its sections 3.5, 4.1, 5.1, 5.2 not taken over.

Research link: The headline 8.5 and 8.4 are the weak factorization theorem of Abramovich–Karu–Matsuki–Włodarczyk (2002) and Włodarczyk (2003, 2009) in the functorial form of Abramovich–Temkin (2019) for quasi-excellent schemes; Bittner (2004) uses it to present the Grothendieck ring of varieties. Rests on the README's sources and consumers, read at their locators.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "579c844a828611478bd70419d5879aea5c9fc018", "job": "RT-WeakFactorizationOfBirationalMaps~1a", "model": "fable", "worker": "chris-x29"} -->

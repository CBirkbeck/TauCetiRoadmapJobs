<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43507#issuecomment-7979085225 -->
Review (claude) of b6e1d3c

Verdict: needs_changes

**Source independence:** 23 passages compared with 2 sources (the fifteen sampled targets, eight further passages: the docstrings beside the definitions of fit and good modules, of sampling and availability, of the common-rank class, of the generic-point class, of the board levels, and Definitions 3.2–3.6 of the manuscript beside the comparison table), none shared beyond what the mathematics forces; largest share OAI26lib, 43 of 43 Locator lines; contents compared with the folder layout of OAI26lib and the section list of OAI26TCD: independent (each layer draws on several folders, and the order of the layers is forced by the needs of 5.3, 6.2, 9.4 and 12.2).

**Research link:** The compression statement 12.1 is an input of the exclusion statement in OpenAI's 2026 formal proof (OAI26lib, Assembly/TateSurface.lean; manuscript OAI26TCD) of the Tate conjecture for divisors on surfaces over finite fields; 7.5 rests on the Brauer comparison of Gabber and de Jong. Rests on the README and on OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for the four headlines, which OAI26lib (openai/math, unrefereed) carries: Gerbes/AbsClass.lean, JetCompression/PanelCode.lean, GabberTheorem/Statement.lean, JetCompression/Proof.lean, all read. Field: algebraic geometry. No cited author matches the package's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The unit added to EtaleCohomologyFoundations is numbered F.2, an id that roadmap and its consumers already use for other sections

   A reader who follows "EtaleCohomologyFoundations §F.2" would no longer know which section is meant, and the citations of that id elsewhere would point at a statement about gerbes. EtaleCohomologyFoundations on main says in its overview that "the labels F.2 and F.10 group interfaces", numbers its base-change and compact-support units F.2.1–F.2.7 (and F.2.5a) in Layer EC.4, and cites the group as "§F.2" itself (the paragraph of its Layer EC.3 that ends "… no construction of §§0.7–0.8 or §F.2 as arguments", and "from §§0.7–0.8, F.2 and this section" in its Layer EC.7). Other roadmaps on main cite it the same way thirty-four times: InverseGaloisAndArithmeticFundamentalGroups has table rows "EtaleCohomologyFoundations §F.2 / `VanishingCycles.properBaseChange`", "… / `VanishingCycles.smoothBaseChange`", "… / `VanishingCycles.etaleKunneth`", and EllAdicHomotopyTypesAndWeights cites "EtaleCohomologyFoundations §§F.2–F.4". With a heading `### F.2 Gerbes neutralised along a closed subscheme` at the end of Layer EC.3, each of these resolves to the new unit.

   The numbers F.0 to F.8 and F.10 all occur in that README as ids; F.9 is the first that does not, and it is the id the accepted design gave this unit. The smallest change is to give the unit the id F.9 again: its heading in `additions/neutralised-gerbes-relative-class.md`, the `id` of its record in `additions.json`, and the seven citations in the README (three in 0.6 and one in its Status line, one in Downstream consumers, one in Scope and ownership, one in the contract under EtaleCohomologyFoundations). I checked that EtaleCohomologyFoundations on main nowhere writes "F.9" and that no roadmap on main or at an open head cites "EtaleCohomologyFoundations §F.9" (the F.9 of EulerSystemsCyclotomicMainConjecture is a section of its own). The statement of the unit itself I found correct (see the table below).

**Summary.** The package needs one change before it is accepted: the unit it adds to EtaleCohomologyFoundations takes the id F.2, which that roadmap and thirty-four citations in other roadmaps on main already use for its base-change and compact-support sections. Everything else I checked holds: the package is the accepted design written out, `Suggested.lean` elaborates with no message, every cited library name exists at the pins, the fifteen sampled targets agree with the formal library at their locators, and the filed text is carried. There are four small corrections and two format notes, none blocking.

Source independence: 23 passages compared with 2 sources (the fifteen sampled targets, eight further passages: the docstrings beside the definitions of fit and good modules, of sampling and availability, of the common-rank class, of the generic-point class, of the board levels, and Definitions 3.2–3.6 of the manuscript beside the comparison table), none shared beyond what the mathematics forces; largest share OAI26lib, 43 of 43 Locator lines; contents compared with the folder layout of OAI26lib and the section list of OAI26TCD: independent (each layer draws on several folders, and the order of the layers is forced by the needs of 5.3, 6.2, 9.4 and 12.2).

Research link: The compression statement 12.1 is an input of the exclusion statement in OpenAI's 2026 formal proof (OAI26lib, Assembly/TateSurface.lean; manuscript OAI26TCD) of the Tate conjecture for divisors on surfaces over finite fields; 7.5 rests on the Brauer comparison of Gabber and de Jong. Rests on the README and on OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for the four headlines, which OAI26lib (openai/math, unrefereed) carries: Gerbes/AbsClass.lean, JetCompression/PanelCode.lean, GabberTheorem/Statement.lean, JetCompression/Proof.lean, all read. Field: algebraic geometry. No cited author matches the package's author.

## C01 — The Locator of 8.2 omits the file that holds its definitions

Section 8.2 defines padding, J, long, short, φline, σline, route, fading, readiness and the outbound and inbound codes, and its Locator names JetCompression/SheafCodes/Cuts.lean, Marker.lean and Signal.lean. In the formal library these definitions are in JetCompression/SheafCodes/Interpolate.lean (`padding`, `jetLength`, `long`, `short`, `φline`, `σline`, `route`, `Fades`, `Ready`, `outbound`, `inbound`; OAI26lib, that file, lines 35–90 of the text I read); Signal.lean has only `toll` and the signal module, and Cuts.lean and Marker.lean none of them. Interpolate.lean is cited at 8.3 only. Add it to the Locator of 8.2. The values agree: padding = (2m + B)·κ + 2 and J = padding·(m·(d·s + q.c) + 1) as in the README.

## C02 — The Needs lines cite two suppliers without a section sign

On the Needs lines and in the Dependencies paragraphs, the sections of RankTestsAndBlockApproximationPartII and of TwistedBundlesAndHermitianPencilsPartIII are written with the roadmap's name before each number and no sign ("RankTestsAndBlockApproximationPartII 3.1"), while every other supplier has one. I ran the reader of these lines over the README with the two names supplied and it kept every such id as that roadmap's (no id dropped, none read as this roadmap's own 2.1, 3.1, 3.2, 4.1 or 4.3), so no edge is wrong; but as long as neither roadmap is in the tree the form also keeps the section check from saying that these citations (30 and 24 on the Needs lines, repeated in the Dependencies paragraphs) resolve nowhere. Write them `RankTestsAndBlockApproximationPartII §3.1`, `TwistedBundlesAndHermitianPencilsPartIII §§20.1 and 20.2` once the two suppliers are in the tree, and no later than the port.

## C03 — Two ids of the added units are also taken by another pull request's additions

SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30 are the next free ids on main, and this package's units carry them; at the head of the open pull request that adds RankGapsOnThickCrosses the same ids are "§2.26 Étale direct images along integral morphisms" and "§2.30 Direct images of twisted modules" (and the packages of TwistedBundlesAndHermitianPencils, RankGapsOnThickCrossesPartII and DivisorClassesOnSurfacesOverFiniteFields add a §2.26 too). The second to merge renumbers its addition and its citations; here that is the four citations of §2.26 (1.1, 8.3, Scope, contracts) and the six of §2.30.

## C04 — Clause (2) of the unit on Riemann–Roch along a divisor needs the quotients to be finite-dimensional

Clause (2) of `additions/riemann-roch-along-divisor.md` compares `h⁰(L)` with `Σ_i dim_k O_(X,x_i)/(u_i^(l_i))` for arbitrary elements `u_i`. For `u_i = 0` and `l_i = 1` at a point of `ℙ¹` the quotient is the local ring, of infinite dimension, and the hypothesis fails, as it must: with `L = O(1)` no nonzero section has zero germ at a point. An implementer who reads the dimension as a natural number with value 0 there would get a false statement. Say "each quotient `O_(X,x_i)/(u_i^(l_i))` being of finite dimension over `k`"; in 5.2 it is, of dimension `l_σ`.

## N01 — "The specified form"

The heading of 7.2, Conventions (vii), a Check of 12.1 and one sentence of Scope and ownership speak of the "specified" form or generality of a statement; a reader of the roadmap does not know what specified it. "The form of the formal library" says what is meant.

## N02 — Three targets have no Locator line

0.7, 7.5 and 10.5 carry a Status and no Locator. Each is derived from supplier sections (TwistedBundlesAndHermitianPencils §3.1; PurityForFlatCohomology §7.10 through the added unit; RankGapsOnThickCrossesPartII §§15.1–15.2); a line "Locator: no formal counterpart; derived from …", as 0.5 and 0.6 have, would say so.

## Questions for the author

- Does the numbering check accept F.9 for the unit of R01? The package report says the check offered only F.2. The README of EtaleCohomologyFoundations writes F.2 as an id of its own in several places, so a skip past it should be open; I could not run that check myself.

## Verified sound

**Elaboration.** `lake env lean` on `packages/TwistedBundlesAndHermitianPencilsPartIV/Suggested.lean`, from the content checkout: exit 0, no message (the file declares nothing, so there is no `sorry` warning either). No `set_option`, no sorry'd data, one Mathlib import that exists at the pin. No theorem is stated, so the one-tactic probe has nothing to run on and nothing is padding.

**Headline theorems** (from the Summary): carried classes and pair classes (0.1–0.3); the code of a good module is good (5.3 with 5.2); common rank (7.5); compression and its geometric form (12.1, 12.2). None is statable at the pins, and the module docstring names each with the missing carriers. I checked the reasons: neither pinned library has the cochain rings or `Gerb(X)` (Tau Ceti's `TauCeti.Topology.godement`, `TauCeti/Topology/Sheaves/Godement/Basic.lean`, is on topological spaces; Mathlib has `AlgebraicGeometry.Scheme.smallEtaleTopology`, `Mathlib/AlgebraicGeometry/Sites/Etale.lean`, and no Godement complex on it), and no supplier that defines panels, codes, paths or dilated families is on main, so no roadmap module could be imported either. 11.1 is arithmetic of naturals on free variables and is rightly not stated.

**Library names at the pins** (19, each elaborated with `#check` in one test file after building the Tau Ceti modules): `Submodule.le_of_le_smul_of_le_jacobson` (Mathlib/RingTheory/Nakayama.lean), `QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last` (Mathlib/RingTheory/Regular/IsSMulRegular.lean), `Nat.ModEq.pow_totient` (x.Coprime n → x ^ φ n ≡ 1 [MOD n]), `iterateFrobeniusEquiv` (Mathlib/FieldTheory/Perfect.lean), `Nat.log`, `Nat.lt_pow_succ_log_self` (needs 1 < b), `Nat.pow_log_le_self` (needs x ≠ 0; the target of 11.1 is positive), `AlgebraicGeometry.Scheme.Modules`, `AlgebraicGeometry.Scheme.smallEtaleTopology`, `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` (TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean), `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom` (TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean), `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`, `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`, `AlgebraicGeometry.Scheme.IdealSheafData.eulerCharBelow_sub_tensor_sheaf`, `AlgebraicGeometry.Scheme.Modules.eulerCharBelow_tensor_of_finite_support`, `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`, `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `TauCeti.Topology.godement`. All exist under the names written. The design's `Submodule.le_of_le_smul_of_le_jacobson_bot` was rightly replaced: the statement used in 5.3 and 10.3 is the one with the ideal in the Jacobson radical. No backticked name in the README is presented as this roadmap's own.

**Sampled locators** (15 targets, each read in the formal library's file at commit 25d68c0, fetched from the publisher's repository; OAI26TCD read in the cached text):

| target | read | agrees |
|---|---|---|
| 0.4 | Gerbes/GenericClass.lean, `br_zero_generic`; FinitelyGeneratedFields/Generic.lean | k algebraically closed, X of finite type (`SchFT`), smooth, integral, n ≠ 0 in k, a class and a generic line give exp = 0; the lemma takes the generic-point injectivity as a class, whose proof file Assembly/TateSurface.lean imports. The package's added "of finite type" is the source's hypothesis |
| 0.6 | UniformRankGap/Level.lean, `Level`; OAI26TCD Definitions 3.2–3.3 | a level has g with g^N = 1 and g restricting to 1 on D; the two definitions are on the page whose marker is 19 |
| 1.1 | CoherentSheaves/PowFlat.lean, Bound.lean, SurfaceFlags/Fit.lean, JetCompression/Good.lean | exactness of s^a then s^b for a + b = m; acyclic twists for all n ≥ c, unshifted; fit = finitely presented, χ ≤ c·r·d, regular at c, bases at the marks; good = flat and fit restriction |
| 2.4 | HermitianEndpoint/Spec.lean, `Admissible`, `Samples`, `Abundant`, `Available` | path smooth of relative dimension 2, X and D smooth, L trivial on D, ∃ c A with 3 ≤ c; limit (j + m)^A; multiplicity #I·(p^q)³; the source has no neutrality binder (the row `corrected: F11` below) |
| 4.1 | JetCompression/CornerCodes/Code.lean, `Node`, `code`, `laws`, `map_corner_bijective`, `Change.hom` | corner = stalk modulo t^B, laws from x^m = 0, bijective corner maps from bijective stalk maps |
| 5.1 | JetCompression/PanelCode.lean, `Supports` | (small) with bound r·(d(s − j) + q.c), (lift) for Σ l ≤ d(s − j) − q.c, a difference of naturals |
| 5.2 | JetCompression/Support.lean, `cost`, `supports`; SurfaceFlags/Interpolate.lean, `margin` | cost c = c.toNat·d + margin, margin = \|χ(O_D)\| + 1, cost ≤ q.c gives support |
| 6.1 | JetCompression/EndpointCode.lean, `Strong` | suitable twist and good code |
| 6.3 | same file, `catalog_size`, `catalog_app` | size ≤ n·(j·n·P²); error 5/q.N from good of rank j·r and a cover of multiplicity r, in the five steps of the README |
| 7.2 | GabberTheorem/Statement.lean, `Gabber`; TwistedVectorBundles.lean | noetherian, finite Krull dimension, an ample line, a finite family of torsion elements, one r > 0; the instance is there |
| 8.2 | JetCompression/SheafCodes/Interpolate.lean, Signal.lean | all formulas agree; the Locator misses the first file (C01) |
| 9.3 | JetCompression/Project.lean, `project_code` | a morphism of codes with bijective corner maps from ν^*M ≅ N |
| 9.4 | JetCompression/Synthesis.lean, `reach` | four supports, sampling along every σ_s, eventually in e with p^e ≡ 1: good of rank r·(p^e)² and error 9/q.N |
| 10.3 | JetCompression/Reify.lean, Coordinates.lean, Channel.lean | channel (additive, onto, kernel in t^l, σ-semilinear, monomials to P-th powers); `Models.sectionTransition`; `SectionTransition.framed` with the twist h + 6 |
| 12.2 | JetCompression/Proof.lean, `compressed` | setup at overhead, σ = `iterateFrobeniusEquiv`, synthesis, output at e + a, 9/(9N) = 1/N |

The other printed locators of OAI26TCD in the comparison table were checked against the page markers of the cached text (which the manifest says equal the printed numbers): Definitions 3.5 (19) and 3.6 (19–20), Theorem 3.11 (21), 10.1 (48), 10.2 and Lemma 10.3 (49), Lemma 10.5 and Definition 10.6 (50), Propositions 10.7–10.8 (51), 11.1 and Lemma 11.2 (53), Proposition 11.3 (54), 11.4–11.5 and Lemma 11.6 (55), Lemma 12.1 (57). Both cited works are in the manifest.

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1, sign (headline) | ℙ¹, n = 3 | RankGapsOnThickCrosses §2.7 Checks give [curv S] = −1 mod 3; so g = ζ(c)⁻¹ with [c] = +1 = c₁^ζ(O(1)); with ζ(c) = g the class would be 2 ≠ 1 | holds | none |
| 0.1 | n = 1; n = 2 on ℙ¹ | n = 1: only g = 1 carries; n = 2: −1 = 1 mod 2, so the sign Check rightly asks n ≥ 3 | holds | none |
| 0.4 from 0.7 | line with infinitely many origins; Spec ℝ, n = 2 | the first is smooth, integral, not quasi-compact: excluded by finite type. Spec ℝ: quaternion class, no generic line, statement silent | holds | none |
| 0.6 with the added unit | Z = ∅; Z = X | H²(X, j_!j^*A) = H²(X, A); = 0 and a neutralised gerbe is trivial with its neutralisation; five-term sequence from 0 → j_!j^*A → A → i_*i⁻¹A → 0 | holds | id of the unit, R01 |
| 1.1 | m = 0; m = 1 on D; O_D on D_2 ⊂ ℙ²; conic panel | m = 0: {v = 0} = M forces M = 0; m = 1: both conditions empty; ker x = O_D ≠ 0 = x·O_D; χ(O_D) = 1 ≤ 1·1·4, and 1 > 0·1·4 | holds | none |
| 2.3, 2.4 | g\|_D ≠ 1; g^n ≠ 1; p = 2, n = 3; k = 𝔽₂(s) | neutral means charge 1 (RankGapsOnThickCrosses §2.3), so no G′ qualifies; 2² ≡ 1, 2¹ ≢ 1 mod 3; Frobenius rank 2³·2 = 16 against 8 over 𝔽̄₂ | holds | none |
| 4.2(i) | k[t]_(t), 0 → tO → O → k → 0, B = 3 | dimensions 3, 3, 1 modulo t³; the first map has kernel of dimension 1 | Check true and tests the hypothesis | none |
| 5.2 | conic panel; genus 2 without margin | margin 2, cost(3) = 14, cost(−5) = 2. (small): χ(M) + (s − j)rd ≤ r·max(c,0)·d + (s − j)rd ≤ r(d(s − j) + q.c). (lift): h⁰ − Σ l ≥ χ(O_D) + \|χ(O_D)\| + 1 ≥ 1. Without margin and g = 2: h⁰ ≥ −1 + (s − j − c)d does not exceed Σ l = (s − j − c)d | holds | none |
| 5.3 (headline) | r = 0; m = 2, B = 3, r = 1 | zero code good of rank 0; corner k[x, t]/(x², t³) of dimension 6 = r·m·B, by WeightedBlowUps §6.2 on the regular sequence (x, t) | holds given Extract(k)(i) | none |
| 6.3 | N = 1; a = 1 | five steps of 1/N as in `catalog_app`; the last descent needs a ≥ 1 copies (RankTestsAndBlockApproximationPartII §6.5(c), nonempty index), which jet templates give | holds | none |
| 7.2, 7.5 (headline) | empty family; Spec ℝ quaternions; non-torsion class; reduced X in characteristic p | r = 1; possible r are 2, 4, 6, …; a bundle of rank r would kill r·[g]; (g^m − 1)^(p^e) = 0 forces g^m = 1 | holds | none |
| unit 7.16 of PurityForFlatCohomology | degrees 2 and 3 on two pieces; m = 0 | copies give rank 6 on both; r = 1 | holds; needs quasi-compactness, which an ample sheaf gives (its §7.10 says so) | none |
| unit 2.30 of HeightsRationalPointsAndObstructions | E = O ⊕ O(2) on ℙ¹; F = ⊕ O on Spec k[t] | h⁰(End E) = 1 + 1 + 3 + 0 = 5 ≠ 4; (t⁻ⁱ)_i ∉ (∏ k[t])[1/t] | Checks true | none |
| unit 2.26 of SchemeAndStackFoundations | n = 1; n = 2 on ℙ²; s = 0 | one layer; layers O_D and O_D(−1); kernel of x^j is x^(n−j)M ⊆ xM gives injectivity, and the converse induction closes at c = n − b | holds | none |
| unit 3.9 of SchemeAndStackFoundations | ℙ¹; two lines; dimension 0; u = 0 | χ(O(n)) = 1 + n; 1 + n against 1 + 2n; Z = ∅ and χ unchanged; quotient of infinite dimension | holds | C04 |
| 8.2, 8.4 | κ = 0, ε = 1, deg Δ = 0; general | padding = short = 2, fading degree −1 < 0; with + 1: degree 0, not negative. General: (2m + B)·deg Δ + 1 ≤ (2m + B)κε + 1 < ε·padding | holds | none |
| 9.5 | J = m = A = P = 1 | a = 2, ceiling 2·(1·2·1) = 4 | holds | none |
| 10.1 | P = 1, σ = id; 𝔽₄, σ Frobenius | kernel of M → M/t^l M is t^l M; read(ωv) = ω²·read(v) ≠ ω·read(v) | holds | none |
| 10.4, 10.5 | k = K(s), p = 2, e = 1 | push of rank 8r against index 4r: no E exists for r ≥ 1, hit empty; over perfect k both sizes are r·p^(2e), matching RankGapsOnThickCrossesPartII §15.2 | holds | none |
| 11.1 | d = 2, c = 0, (1, 14, 1); p = 2, 3 | target = 2·29·9 = 522; ⌊log₂ 522⌋ = 9, b = 1024; ⌊log₃ 522⌋ = 5, b = 729, P = 531441; 2⁹ = 512 < 522 | holds | none |
| 12.1, 12.2 (headline) | n = 1; error budget | one carrier of charge 1, A independent of n; 5 + 2 + 1 + 1 = 9 steps of 1/(9N) = 1/N | holds given the four named statements | none |

**Downstream use.**

Downstream use: the compression statement Comp(k) (12.1), 11 clauses: k algebraically closed of characteristic p → Mathlib; panel U → RankGapsOnThickCrosses §1.2; deformation data and sufficiency → TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2; root datum z → TwistedBundlesAndHermitianPencils Conventions (iii); curve-zero α → its §§4.3, 4.4; g carrying c_D·α → 0.3; G_i of index [r] and charge g^i → RankGapsOnThickCrosses §2.3 with 7.4, 7.5; compressed through modules → 10.4; the geometric form → 10.5 with RankGapsOnThickCrossesPartII §15.2; Avail, PushGood, DilateVanish → 2.4, 3.1, 3.2; Extract(k) → Conventions (v) over RankTestsAndBlockApproximationPartII §§4.1–4.4, 6.4.

Downstream use: goodness of the code of a good module (5.3), 6 clauses: panel and marks → RankGapsOnThickCrosses §1.2; setup → RankTestsAndBlockApproximationPartII §3.1; good (c, r) → 1.1; support → 5.1, 5.2 with the unit SchemeAndStackFoundations §3.9; the code → 4.1, 4.3; good of rank r → RankTestsAndBlockApproximationPartII §3.2 through clause (i).

Downstream use: common rank (7.5), 4 clauses: ample invertible sheaf → Tau Ceti `LineBundleClass.IsAmple`; torsion elements of Gerb(X) → RankGapsOnThickCrosses §2.2; twisted bundle of index [r] and a charge → its §2.3; existence → 0.5 with the units PurityForFlatCohomology §7.16 and HeightsRationalPointsAndObstructions §2.30.

In Lean: none of the three can be written at the pins (the carriers above are in no library and in no roadmap module on main), which is what the module docstring says; no test statement was possible.

**Supplier order.** The dependency check: `depcheck: 87 roadmaps, 359 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The section check: `sections: 0 finding(s)`, after reading RankGapsOnThickCrosses, RankTestsAndBlockApproximation and RankGapsOnThickCrossesPartII at the heads of the open pull requests that add them. The new edges of the added units run downward in the merge order (PurityForFlatCohomology → HeightsRationalPointsAndObstructions → AlgebraicModuliForArithmeticGeometry; EtaleCohomologyFoundations → AlgebraicModuliForArithmeticGeometry), and neither AlgebraicModuliForArithmeticGeometry nor HeightsRationalPointsAndObstructions cites the roadmap that now cites it. No `gap:` token and no "must provide" line anywhere; each of the five planned statements is a unit with a record. No machine path, pull-request number, date or HTML comment in the README, the units, the Lean file or the manifest. `metadata.toml` has `topic = "math.AG"` and `core = true`.

**Supplier citations** (every Needs item that cites another roadmap; "open head" is the head of the open pull request that adds the roadmap):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | RankGapsOnThickCrosses §§2.1 and 2.2 | open head | yes |  |
| 0.1 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | open head of RankGapsOnThickCrosses, which adds it to SchemeAndStackFoundations (§2.27 there) | yes |  |
| 0.1 | TwistedBundlesAndHermitianPencils Conventions (iii) | open head | yes |  |
| 0.2 | RankGapsOnThickCrosses §§2.1, 2.2 and 2.7 | open head | yes |  |
| 0.2 | TwistedBundlesAndHermitianPencils §1.1 | open head | yes |  |
| 0.3 | TwistedBundlesAndHermitianPencils §4.3 | open head | yes |  |
| 0.3 | EtaleCohomologyFoundations §0.7 | main | yes |  |
| 0.3 | RankGapsOnThickCrosses §2.2 | open head | yes |  |
| 0.5 | RankGapsOnThickCrosses §§2.1, 2.2, 2.3 and 2.7 | open head | yes |  |
| 0.5 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20 | main | yes |  |
| 0.5 | HeightsRationalPointsAndObstructions §2.6a, Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes, which this roadmap adds) | main, with the unit of this package | yes |  |
| 0.5 | SchemeAndStackFoundations §2.11 | main | yes |  |
| 0.6 | RankGapsOnThickCrosses §§2.7 and 2.8 | open head | yes |  |
| 0.6 | AlgebraicModuliForArithmeticGeometry §4.20 | main | yes |  |
| 0.6 | EtaleCohomologyFoundations §F.0.4, Layer EC.3 (its section on gerbes neutralised along a closed subscheme, which this roadmap adds) | main, with the unit of this package | yes | the id of the unit: R01 |
| 0.7 | RankGapsOnThickCrosses §§2.2 and 2.7 | open head | yes |  |
| 0.7 | TwistedBundlesAndHermitianPencils §3.1 | open head | yes |  |
| 1.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | open head | yes |  |
| 1.1 | SchemeAndStackFoundations Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | main, with the unit of this package | yes |  |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board package | yes |  |
| 2.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board package | yes |  |
| 2.2 | RankGapsOnThickCrosses §§1.1, 2.2 and 2.3 | open head | yes |  |
| 2.3 | RankGapsOnThickCrosses §§2.3 and 2.8 | open head | yes |  |
| 2.3 | SchemeAndStackFoundations §0.29, Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | §0.29 on main; the Layer 0 section at the open head of RankGapsOnThickCrosses (§0.34 there) | yes |  |
| 2.3 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board package | yes |  |
| 2.4 | RankGapsOnThickCrosses §1.2 | open head | yes |  |
| 2.4 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board package | yes |  |
| 3.1 | RankGapsOnThickCrosses §1.2 | open head | yes |  |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board package | yes |  |
| 3.1 | SchemeAndStackFoundations §0.29, Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | §0.29 on main; the Layer 0 section at the open head of RankGapsOnThickCrosses (§0.34 there) | yes |  |
| 3.2 | RankGapsOnThickCrosses §1.1 | open head | yes |  |
| 3.2 | TwistedBundlesAndHermitianPencilsPartIII 20.2 | board package | yes |  |
| 3.2 | SchemeAndStackFoundations §3.3, Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | §0.29 on main; the Layer 0 section at the open head of RankGapsOnThickCrosses (§0.34 there) | yes |  |
| 4.1 | RankTestsAndBlockApproximationPartII 3.1, 3.2, 3.3 | board design (not in the merge order) | yes |  |
| 4.2 | RankTestsAndBlockApproximationPartII 2.1, 3.2, 3.3 | board design (not in the merge order) | yes |  |
| 4.2 | SchemeAndStackFoundations §§0.4 and 2.6 | main | yes |  |
| 4.3 | RankGapsOnThickCrosses §§1.1 and 1.2 | open head | yes |  |
| 4.3 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board package | yes |  |
| 5.1 | RankTestsAndBlockApproximationPartII 3.1 | board design (not in the merge order) | yes |  |
| 5.2 | RankGapsOnThickCrosses §1.2 | open head | yes |  |
| 5.2 | RankTestsAndBlockApproximationPartII 3.1 | board design (not in the merge order) | yes |  |
| 5.2 | SchemeAndStackFoundations §§2.6 and 3.3, Layer 3 (its section on Riemann–Roch along a divisor and interpolation of germs on curves, which this roadmap adds) | main, with the unit of this package | yes |  |
| 5.3 | RankGapsOnThickCrosses §1.2 | open head | yes |  |
| 5.3 | RankTestsAndBlockApproximationPartII 2.1, 3.2, 4.1 | board design (not in the merge order) | yes |  |
| 5.3 | WeightedBlowUps §6.2 | main | yes |  |
| 5.3 | SchemeAndStackFoundations §2.6, Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | main, with the unit of this package | yes |  |
| 6.1 | RankTestsAndBlockApproximationPartII 3.2 | board design (not in the merge order) | yes |  |
| 6.2 | RankTestsAndBlockApproximationPartII 4.4 | board design (not in the merge order) | yes |  |
| 6.3 | RankTestsAndBlockApproximationPartII 3.3, 3.5, 4.3, 4.4, 6.5 | board design (not in the merge order) | yes |  |
| 6.3 | RankTestsAndBlockApproximation §§1.1, 1.2 and 1.3 | open head | yes |  |
| 7.1 | RankGapsOnThickCrosses §§2.3 and 2.8 | open head | yes |  |
| 7.1 | SchemeAndStackFoundations §0.29, Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | §0.29 on main; the Layer 0 section at the open head of RankGapsOnThickCrosses (§0.34 there) | yes |  |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII 20.2, 20.4, 24.1 | board package | yes |  |
| 7.3 | RankGapsOnThickCrosses §2.3 | open head | yes |  |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII 20.2, 20.4, 24.1, 24.2 | board package | yes |  |
| 7.4 | TwistedBundlesAndHermitianPencils §§4.3 and 4.4 | open head | yes |  |
| 7.5 | PurityForFlatCohomology §7.10, Layer 7 (its section on twisted sheaves of a common rank on gerbes with torsion classes, which this roadmap adds) | main, with the unit of this package | yes |  |
| 7.5 | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes, which this roadmap adds) | main, with the unit of this package | yes |  |
| 7.5 | AlgebraicModuliForArithmeticGeometry §4.3 | main | yes |  |
| 7.5 | RankGapsOnThickCrosses §2.3 | open head | yes |  |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1, 20.2, 20.3 | board package | yes |  |
| 8.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | §0.29 on main; the Layer 0 section at the open head of RankGapsOnThickCrosses (§0.34 there) | yes |  |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII 20.2, 20.3, 20.4 | board package | yes |  |
| 8.2 | RankTestsAndBlockApproximationPartII 3.1 | board design (not in the merge order) | yes |  |
| 8.3 | RankTestsAndBlockApproximationPartII 3.4, 3.5, 4.3 | board design (not in the merge order) | yes |  |
| 8.3 | RankTestsAndBlockApproximation §§1.2 and 1.3 | open head | yes |  |
| 8.3 | SchemeAndStackFoundations §2.6, Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | main, with the unit of this package | yes |  |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIII 20.4 | board package | yes |  |
| 8.4 | SchemeAndStackFoundations §3.3 | main | yes |  |
| 9.1 | RankTestsAndBlockApproximationPartII 4.4 | board design (not in the merge order) | yes |  |
| 9.2 | TwistedBundlesAndHermitianPencilsPartIII 20.3 | board package | yes |  |
| 9.2 | RankGapsOnThickCrosses §2.3 | open head | yes |  |
| 9.3 | TwistedBundlesAndHermitianPencilsPartIII 24.1 | board package | yes |  |
| 9.3 | SchemeAndStackFoundations §0.29 | main | yes |  |
| 9.3 | RankGapsOnThickCrosses §1.2 | open head | yes |  |
| 9.4 | RankTestsAndBlockApproximationPartII 3.5, 6.5 | board design (not in the merge order) | yes |  |
| 10.1 | RankTestsAndBlockApproximationPartII 2.1, 3.2 | board design (not in the merge order) | yes |  |
| 10.1 | RankGapsOnThickCrosses §1.2 | open head | yes |  |
| 10.2 | RankGapsOnThickCrosses §1.2 | open head | yes |  |
| 10.2 | RankGapsOnThickCrossesPartII §15.2 | open head | yes |  |
| 10.3 | RankTestsAndBlockApproximationPartII 3.4 | board design (not in the merge order) | yes |  |
| 10.3 | RankTestsAndBlockApproximation §1.1 | open head | yes |  |
| 10.3 | RankGapsOnThickCrosses §2.3 | open head | yes |  |
| 10.3 | RankGapsOnThickCrossesPartII §15.2 | open head | yes |  |
| 10.3 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | §0.29 on main; the Layer 0 section at the open head of RankGapsOnThickCrosses (§0.34 there) | yes |  |
| 10.4 | RankTestsAndBlockApproximationPartII 3.5 | board design (not in the merge order) | yes |  |
| 10.4 | RankTestsAndBlockApproximation §§1.1 and 1.3 | open head | yes |  |
| 10.4 | RankGapsOnThickCrossesPartII §15.2 | open head | yes |  |
| 10.4 | RankGapsOnThickCrosses §2.3 | open head | yes |  |
| 10.5 | RankGapsOnThickCrossesPartII §§15.1 and 15.2 | open head | yes |  |
| 10.5 | RankGapsOnThickCrosses §2.3 | open head | yes |  |
| 11.1 | RankTestsAndBlockApproximationPartII 3.1 | board design (not in the merge order) | yes |  |
| 12.1 | RankGapsOnThickCrossesPartII §15.2 | open head | yes |  |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII 24.1, 24.2 | board package | yes |  |
| 12.1 | TwistedBundlesAndHermitianPencils §4.4 | open head | yes |  |
| 12.2 | RankTestsAndBlockApproximationPartII 6.4 | board design (not in the merge order) | yes |  |
| add. PurityForFlatCohomology §7.16 | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on `𝔾_m`-banded gerbes) | main | yes |  |
| add. PurityForFlatCohomology §7.16 | AlgebraicModuliForArithmeticGeometry §§4.3 and 4.20 | main | yes |  |
| add. PurityForFlatCohomology §7.16 | SchemeAndStackFoundations §2.22 | main | yes |  |
| add. PurityForFlatCohomology §7.16 | PurityForFlatCohomology §7.10 | main | yes |  |
| add. SchemeAndStackFoundations §2.26 | SchemeAndStackFoundations §0.4 | main | yes |  |
| add. HeightsRationalPointsAndObstructions §2.30 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20 | main | yes |  |
| add. HeightsRationalPointsAndObstructions §2.30 | SchemeAndStackFoundations §2.22 | main | yes |  |
| add. HeightsRationalPointsAndObstructions §2.30 | HeightsRationalPointsAndObstructions §2.6a | main | yes |  |
| add. EtaleCohomologyFoundations §F.2 | AlgebraicModuliForArithmeticGeometry §4.20 | main | yes |  |
| add. EtaleCohomologyFoundations §F.2 | SchemeAndStackFoundations §2.11 | main | yes |  |
| add. EtaleCohomologyFoundations §F.2 | EtaleCohomologyFoundations §§0.7 and F.0.4 | main | yes |  |
| add. SchemeAndStackFoundations §3.9 | SchemeAndStackFoundations §§2.6 and 3.3 | main | yes |  |

What I opened for "states what is used": RankGapsOnThickCrosses §1.2 (panels: D integral, D → ℙ¹ finite flat of rank d, x a nonzerodivisor, 2d distinct rational marks), §2.2 (generic lines), §2.3 (neutral = charge 1; V(A); morphisms of V come from unique morphisms), §2.7 (class −1 on ℙ¹; curvature iff class zero), §2.8 ((L2) along universal homeomorphisms; calm); RankGapsOnThickCrossesPartII §15.2 (letters, frames, hits, compression, the caution, ρ_1 = 8); RankTestsAndBlockApproximationPartII §3.1 (c ≤ P, s − j > 6P, d(s − j) > 12P ≥ c), §3.5 (the five properties), §6.4 (#k ≥ 2d), §6.5 ((a) and both halves of (c)); TwistedBundlesAndHermitianPencils §3.1 (noetherian, integral, regular local rings), §4.3, §4.4; TwistedBundlesAndHermitianPencilsPartIII §§20.1–20.4 (ample bundle on the total space, H ⊗ H_x⁻¹ ≅ π^*Δ, ι_j cut out by (π^*t_c)^j with ι_j^*π^*δ = 1, deg Δ ≤ κ·e) and §§24.1–24.2 (ν bijective on local rings at the marks; lattice and transport clauses; the rule c₁^(ζ∘u) = u⁻¹c₁^ζ in its Checks); PurityForFlatCohomology §7.10; HeightsRationalPointsAndObstructions §2.6a; WeightedBlowUps §6.2 (monomial ideals along regular parameters, locally Noetherian); EtaleCohomologyFoundations §§0.7 and F.0.4; SchemeAndStackFoundations §§0.4, 2.6, and at the open head of RankGapsOnThickCrosses its §0.34 (a), (b), (e) and §2.27.

**Duplication.** Searched by object in the roadmaps on main and at the open heads: flatness to an order along x, jet templates, pair classes carried by cochain gerbes, gerbes neutralised along a closed subscheme, twisted sheaves of one common rank, twisted modules on 𝔾_m-banded gerbes, compression through modules, Riemann–Roch along a divisor with interpolation of germs. No roadmap states any of them; the one hit is the sentence of TwistedBundlesAndHermitianPencils (Scope) that places the classification of neutralised gerbes in this part. DivisorClassesOnSurfacesOverFiniteFields §8.1 states the pointed μ_n case in the manuscript's form, which the README says. Tau Ceti has gerbes on sites (`TauCeti/CategoryTheory/Sites/Descent/Gerbe`) and no twisted modules, relative classification or cochain model; Mathlib has none of these.

Overlap check: read RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencils, DivisorClassesOnSurfacesOverFiniteFields; hits and compressed families → RankGapsOnThickCrossesPartII (§15.2; this roadmap owns only the variant through modules and the comparison 10.5); Gerb(X), twisted bundles, calm bundles, the μ_n bridge → RankGapsOnThickCrosses; root data, pairs, curve-zero classes → TwistedBundlesAndHermitianPencils; pointed μ_n-gerbes in the manuscript's form → DivisorClassesOnSurfacesOverFiniteFields §8.1; carried classes, pair classes and everything of Layers 1–4 → this roadmap. Nothing has two owners.

**Copyright and reuse.** No sentence of the README, the units or the docstring follows a docstring of the formal library or a sentence of the manuscript at the places compared; the comparison table is the roadmap's own; nothing is taken over as it stands. The Lean file declares nothing, so there is no formalisation to compare it with.

**Filed text.** Compared with the filed text of board issue 40792, section by section. The package changes no statement of the accepted design that comes from the filed text; its changes are the id of one unit (R01), the form of the Needs lines (C02), the hypothesis "of finite type" in 0.4 (a section the filed text assigns to Part I and this series places here; it is the formal library's hypothesis), the Summary, and the shortened contracts.

| filed section | in the roadmap | result |
|---|---|---|
| Conventions | Conventions (i)–(ix) | reworded; universe 0 said to be a special case |
| §1 | 1.1, 1.2 | same |
| §2 | 2.1–2.4 | same, but §2(c): `corrected: F11` (sampling over the G′ with neutral restriction to the (j p^q, m p^q)-curve; checked against the finding in the reports of the design: the filed module of a non-neutral restriction is unspecified) |
| §3 | 3.1, 3.2 | same; statuses "named statement; route in Part V; proved in the collection's Lean development" as filed |
| §4 | 4.1–4.3 | same, the node stated with germs at the sites |
| §5 | 5.1–5.3, with the units SchemeAndStackFoundations §§2.26 and 3.9 | same; the filed additions are the two units |
| §6 | 6.1–6.3 | reworded ("repertoire" for the filed catalogue, the name of RankTestsAndBlockApproximation §1.1) |
| §7 | 7.1–7.4, 7.2 beside the added 7.5, (b′) as 0.5, with the units HeightsRationalPointsAndObstructions §2.30 and PurityForFlatCohomology §7.16 | reworded ("calm" for the filed "pointed", the name of RankGapsOnThickCrosses §2.8); the formal library's own route for (b) is described in Scope and ownership |
| §8 | 8.1–8.4 | same (the filed Source names Interpolate.lean: C01) |
| §9 | 9.1–9.5 | same |
| §10 | 10.1–10.4, with the added 10.5 | same, but §10(d): `corrected: F02` (hits through modules on every panel; checked: the supplier defines hits only for calm bundles on smooth panels) |
| §11 | 11.1 | same |
| §12 | 12.1, 12.2 | `corrected: F02`, every panel as filed, the geometric form added |
| §13 | Scope and ownership (the table and the paragraph on DivisorClassesOnSurfacesOverFiniteFields) | same; cited: that roadmap's §§8.4 and 10.6–10.8 at its head, where the filed text has §§7 and 11 |

The filed citations of RankTestsAndBlockApproximationPartII follow that text to its present numbering (its §§2.1, 3.1–3.5, 4.1–4.4, 6.4, 6.5 for the filed §§1, 3–6, 13). The end goal of the filed "Why it matters" is the opening of the Summary, in the README's words.

Filed text: 14 sections compared; departures: none

**Beyond the filed text.** Layer 0 (0.1–0.7, placed here by TwistedBundlesAndHermitianPencils), 7.5, 10.5, the geometric form of 12.1, the five units as sections of their suppliers, and the Checks; each was reviewed above.

## Not verifiable

- RankTestsAndBlockApproximationPartII was read as a design on the board, at the head of its board pull request; it is not accepted, so its numbering can still move. TwistedBundlesAndHermitianPencilsPartIII was read as a package on the board, also under review.
- The routes marked T2 rest on the formal library's files; I read the statements at the sampled locators and built nothing.
- Whether the printed page numbers of OAI26TCD equal the page markers was taken from the manifest's note; I did not check the running heads myself.
- Ownership against the open pull requests was checked for the roadmaps the search reaches (448 open heads and main), not beyond.

Automatic checks set aside as false positives: the three citation leads (RankTestsAndBlockApproximationPartII and TwistedBundlesAndHermitianPencilsPartIII "in no roadmap": both are texts on the board; PurityForFlatCohomology §7.16: the unit this package adds); the "only an open revision defines" leads for SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30, which are this package's own units (C03).

## Source issues

- none

## For the human reviewers

- RankTestsAndBlockApproximationPartII, which supplies corners, setups, codes, goodness and extractors to Layers 2–4 (30 Needs citations), is a board design not yet accepted and absent from the merge order; the dependency check sees no edge to it. This roadmap can merge only after it.
- TwistedBundlesAndHermitianPencilsPartIII (24 Needs citations) is a board package under review, at line 310 of the merge order, in no content pull request yet.
- R01: if the numbering check accepts only F.2 at the end of EtaleCohomologyFoundations Layer EC.3, a maintainer decides the id; F.2 is cited 34 times on main for other sections.
- Licence: both sources are in the repository openai/math, whose LICENSE is Apache-2.0 with the copyright line of its appendix not filled in (the filed text, board issue 40792, says so); the manifest records them as the author's page.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b6e1d3c353b6f00ccdae345a98805cb230df35c7", "job": "REV-PKG-TwistedBundlesAndHermitianPencilsPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->

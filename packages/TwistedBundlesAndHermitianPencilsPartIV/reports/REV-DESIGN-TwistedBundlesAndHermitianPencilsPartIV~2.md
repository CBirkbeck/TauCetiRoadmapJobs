<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42316#issuecomment-7954163691 -->
Review (claude) of 0ca853b

Verdict: needs_changes

**Source independence:** 27 passages compared with 2 sources, none shared; largest share OAI26lib, 43 of 57 locators; contents compared with OAI26TCD (the formal library has modules, no table of contents): independent.

**Research link:** The README and OpenAI (2026), OAI26TCD §1.3 and Theorem 3.11, connect twisted-bundle compression to a proposed exclusion proof of the Tate conjecture for surfaces over finite fields and function-field BSD; OAI26lib Assembly/TateSurface.lean takes the compression statement as an input. This reports the documented programme, not a validation of those end theorems.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection's cochain, code and compression programme despite its unrefereed status. The subject is algebraic geometry; the classical extensions use the named gerbe and Brauer suppliers. The source and README connect the work to Tate/BSD; pinned sheaves, cohomology and line bundles provide its lower interfaces.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check of 2.3 on the multiplicity gives the rank p^(3q) of Frobenius over any field of characteristic p, but that rank holds only over a perfect field.

   A reader takes from this Check that the multiplicity #I·p^(3q) in the definition of sampling is the rank of the push for every k allowed in 2.1 and 2.3, where k is only "of prime characteristic p"; an implementer who tries to prove the Check at that generality cannot.

   In the second Check of 2.3 (lines 597–601) the text says that on a path whose total space is smooth of relative dimension 2 over its base curve "the total space is then smooth of dimension 3 over k, so F_q is finite and flat of rank p^(3q)", citing clause (e) of the section on Frobenius on line bundles, thickenings and fibres that RankGapsOnThickCrosses adds to SchemeAndStackFoundations. At the head of pull request 7685 that clause (SchemeAndStackFoundations §0.34(e), line 2797 of its README) asks for X "smooth of pure relative dimension n over a perfect field k", and its own Check gives the reason: over 𝔽₂(s) the fibre of F_*O at the origin of 𝔸¹ has dimension 4, not 2. Computed here: for k = 𝔽₂(s), [k : k²] = 2, so on a smooth k-scheme of dimension 3 the absolute Frobenius has rank 2³·2 = 16 for q = 1, not 8 = p^(3q); and it is not finite at all when [k : k^p] is infinite. The same design already says this correctly in 3.1 ("on a smooth surface over a perfect field") and in the new Check of 10.4 (ρ_1 = 8 against 4r).

   The smallest change: in that Check write "over a perfect field k (as in 2.4, where k is algebraically closed)" before the rank. Tested on the instance: with k = 𝔽₂(s) the corrected sentence makes no claim, and over 𝔽̄₂ the rank is 8, the stated value.

2. **F02** (P2) The Dependencies paragraph of Layer 1 cites the supplier's layer as "its Layer 0", which reads as this roadmap's own Layer 0.

   This roadmap has a Layer 0, and work is scheduled from the Dependencies paragraphs as well as from the needs lines; a layer named without its roadmap is read as this roadmap's, so 3.1 and 3.2 appear to need the carried classes of Layer 0, which they do not use, and the supplier edge is not carried by that sentence.

   In the Dependencies of Layer 1 (lines 737–740): "3.1 uses … SchemeAndStackFoundations §0.29 with the same section of its Layer 0. 3.2 uses … SchemeAndStackFoundations §3.3 and the same section of its Layer 0." The needs lines of 3.1 and 3.2 themselves (lines 679–680 and 718–719) write "SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres)" in full, and so do the Dependencies paragraphs of Layers 3 and 4 (lines 1433, 1440, 1745). I read every other needs line and Dependencies paragraph for the same pattern: lists of another roadmap's sections all carry `§§` after the full name, and mixed lists repeat the name before `Layer`; these two sentences are the only shorthand.

   The smallest change: replace "the same section of its Layer 0" by "the section of SchemeAndStackFoundations Layer 0 on Frobenius on line bundles, thickenings and fibres" in both sentences.

**Summary.** The eleven findings of the first round are repaired, nine in full and two (the supplier units and the extraction supplier) as far as a design can repair them, and the repaired passages survive the adversarial pass. Two findings remain, both of one line each: a Check in 2.3 gives a Frobenius rank that holds only over a perfect field, and the Dependencies paragraph of Layer 1 names a supplier's layer by a shorthand that reads as this roadmap's own Layer 0. There are six small corrections and one format note, none blocking.

## Repair of the first round, finding by finding

| finding | repaired passage (design README) | result |
|---|---|---|
| F01 base change in 4.2(iii) | "u : M → f_*M′ … whose stalk maps M_(p^X_σ) → M′_(p^Y_σ), semilinear along O_(X,p^X_σ) → O_(Y,p^Y_σ), are bijective at every site", with the dual-number Check (corner 1 → 2) | repaired; 9.3's route now derives this hypothesis from ν being bijective on local rings |
| F02 smooth panels in 10.4, 12.1, 12.2 | 10.4 defines "hit through modules" and "compressed through modules" on every panel; 10.5 compares them with the supplier's hits for k perfect, U.X smooth, G calm; 12.1 states Comp(k) for every panel and its geometric form | repaired (the first option the finding offered); the narrowing to bundles with neutral restriction is recorded as `corrected: F02` and checked against that finding |
| F03 extraction treated as supplied | Conventions (v): "here Extract(k) is a hypothesis of the statements that use it"; 5.3, 6.2, 6.3, 8.3(ii), 9.1, 9.4, 9.5, 12.1, 12.2 carry it | repaired in the text; the supplier itself is still not available (see "For the human reviewers") |
| F04 five supplier units | each unit has an id and its full text (contracts; plan `gaps[].detail`), and every prose citation names the id | repaired as far as a design can: the unit files belong to the package stage |
| F05 root change in 7.4 | "replaces the carried class by u⁻¹·c_D·α … for n = 5 and u = 2 a carried class x becomes 3x" | repaired |
| F06 unit axis in 4.3 | "the unit axis kills the corner, giving dimension 0 instead of r·m·B" | repaired |
| F07 rank zero in 8.2 | "the last step is strict exactly when r ≥ 1 … for r = 0 all three terms are 0" | repaired |
| F08 zero channel in 10.1 | "A channel to a corner J ≠ 0 is not k-linear unless σ = id … For M = J = 0 the zero map is a channel and is k-linear for every σ" | repaired |
| F09 End(E) globally a matrix algebra | "an Azumaya algebra of trivial Brauer class that is locally, not globally, a matrix algebra", with the ℙ¹ witness 5 against 4 | repaired |
| F10 Hom and duals without finiteness | "is quasi-coherent, hence a twisted module of weight w − v, when F is of finite presentation", with the Spec k[t] counterexample as a Check | repaired |
| F11 domain of sampling in 2.3 | sampling is defined for every n ∈ ℕ and g ∈ Gerb(X), over the G′ "whose restriction to C_(j p^q, m p^q) is neutral" | repaired as `corrected: F11`, the second option the finding offered |
| C01, C02 | 9.1's locator names Synthesis.lean (Stable, stable); the Layer 4 example says c = 0 | applied |

## C01 — The locator of 5.1 names the file that proves 5.2, not the one that defines support.

5.1's locator (line 862) is JetCompression/Support.lean. That file holds `cost` and the theorem `supports` (OAI26lib, Support.lean lines 26 and 39 of its extraction), which are 5.2's. The definition, the structure `Supports` with its fields `small` and `lift`, is in JetCompression/PanelCode.lean (lines 30–37 of its extraction), as the filed text's source line for its §5 also has it. Name PanelCode.lean (Supports) in 5.1. The statement of 5.1 agrees with that structure clause by clause.

## C02 — Two of the ids given to the supplier units are already taken at the head of the pull request that adds RankGapsOnThickCrosses.

SchemeAndStackFoundations §2.26 is, at the head of pull request 7685, "Étale direct images along integral morphisms" (line 6855 there), and HeightsRationalPointsAndObstructions §2.30 is "Direct images of twisted modules" (line 1438 there); RankGapsOnThickCrosses §§2.7(ii) and 2.8, which this design cites, cite those two ids in that meaning. That roadmap is a supplier of this one and merges first, so the second to merge renumbers its addition and its citations: the units of this design will take the next free ids then (lines 332, 369, 485, 1171, 1255 and the contracts). Nothing else follows from it.

## C03 — The planned acceptance statement, 11.1, is arithmetic of natural numbers and not one of the headline theorems.

Conventions (ix) (lines 172–177) plans to state 11.1 in the Lean file, "written as functions of (p, d, κ, c, A, h, l, N)". The Summary's four headlines are 0.1–0.3, 5.3, 7.5 and 12.1–12.2, and none of their carriers is at the pins (I confirmed that neither pinned library has panels, the étale Godement cochain rings, Gerb(X) or codes of sheaves; Tau Ceti's Godement resolution is for sheaves on topological spaces). A statement about bare naturals beside a docstring that lists the real headlines as not statable would read as a stand-in. It would be in keeping with the acceptance file's purpose to state nothing and let the docstring say which carriers are missing; 11.1 stays a target of the README either way.

## C04 — Two examples of Layer 2 assert goodness without the hypothesis under which 5.3 and 6.2 prove it.

"The code of O_(D_m) on the conic panel for a setup with q.c ≥ 14 is good of rank 1 (5.2, 5.3)" (line 1017) and the example after it (6.2) rest on clauses (i) and (iv) of Extract(k), which Conventions (vi) says no statement here asserts. Add "given Extract(k)" to both. (The arithmetic is right: cost(3) = 3·4 + 2 = 14; with allowance 1 the bound would be cost(1) = 6.)

## C05 — The Check of 10.4 on imperfect fields needs r ≥ 1.

"the direct image … of a bundle of rank r has rank 8r … so no neutral E of index of size r·p² = 4r has it as vector bundle" (lines 1581–1585): for r = 0 both sizes are 0 and the empty bundle E exists. Say "for r ≥ 1"; 10.4 allows index [0].

## C06 — The route of 9.2 does not say why the bundle G′ it feeds to sampling has a neutral restriction.

Since the repair of 2.3, sampling concludes only for G′ whose restriction to C_(j p^e, m p^e) is neutral. In 9.2 (lines 1341–1343) G′ is the pullback of G to the jet, and it is neutral there because G is calm on L.X and ι_(j p^e) maps C_(j p^e, m p^e) into the D_(m p^e) of L; the route should say so, and 9.2's needs line would then list 7.1 or RankGapsOnThickCrosses §2.3 for the pullback of neutral bundles.

## N01 — In the first Check of 0.5 (line 357), "For n = 3" has nothing to refer to: 0.5 has no n, and the automorphism ζ₃ is a section of 𝔾_m. "For an automorphism ζ₃ of order 3" would do.

## Verified sound

**Method.** I read the whole design README (2108 lines), the plan (46 targets, 5 planned supplier units), the filed text, the first review and its repair report. Elaboration: not available (this lane does not elaborate); a design has no Lean file, so there was no one-tactic probe and no `#check` pass.

**The seeded sample**, each read in OAI26lib at commit 25d68c0 through the sources service (the manifest is unchanged; no locator was flagged as unverified by the author):

| target | file and declarations read | agreement |
|---|---|---|
| 0.2 | Gerbes/AbsClass.lean: br_zero_iff, zero_iff, of_curv, c1_iff, c1_iff_iso | (a), (b), (c) as stated, with T^n = tl L and the isomorphism form |
| 1.2 | CoherentSheaves/IterExt.lean (IterExt.one, .add); HermitianEndpoint/Catalog.lean (Hits) | least relation with n = 1 and a + b; bijective at the marked points |
| 2.2 | HermitianEndpoint/Spec.lean, Admissible (pow, pointed, root) | r prime to n, digits in Fin n, T^n = tl((∏ L_i^(v_i))^r) |
| 2.3 | same file, Samples | nonempty I, eventually in q with p^q ≡ 1, multiplicity card I·(p^q)³; the source has no neutrality binder (corrected: F11) |
| 3.1 | HermitianEndpoint/PushSpec.lean, PushLaws, PushGood | four clauses, r > 0, threshold in q before m and M, allowance 3 |
| 5.1 | JetCompression/PanelCode.lean, Supports | as stated; locator C01 |
| 5.2 | JetCompression/Support.lean, cost, supports | cost(c) = c.toNat·d + margin = max(c, 0)·d + margin |
| 6.1, 6.2 | JetCompression/EndpointCode.lean, Strong, iter_code, Tame.strong | rank a·r with the extraction class; tame gives j·r with PushGood, k algebraically closed |
| 7.2 | GabberTheorem/Statement.lean, Gabber | noetherian, Krull dimension < ⊤, ample, finite family, n_i > 0, r > 0 |
| 9.2, 9.5 | JetCompression/Synthesis.lean, covered, overhead, ceiling, reach, synthesis | ceiling a·(j·a·P²), a = (j + m)^A; "∃ᶠ e" after the repertoire; totient multiples |
| 10.1 | JetCompression/Channel.lean, Channel | read, surj, ker, scalar, mon as stated |
| 12.2 | JetCompression/Proof.lean, compressed; JetCompression/Spec.lean, HitsCarrier, Compressed, Compression; Output.lean, output | A before n and the packet; the four classes; 9/(9N) = 1/N; no smoothness binder |
| 7.5 | no formal counterpart; PurityForFlatCohomology §7.10 on main (line 2631) read | X with an ample invertible sheaf, Br(X) → H²(X, 𝔾_m)_tors an isomorphism; covers the use |

OAI26TCD: Definitions 3.2–3.3, 3.5, 3.6 (p. 19), Theorem 3.11 (p. 21), Definition 10.1 (p. 48), Definition 11.1 and Lemma 11.2 (p. 53), Lemma 12.1 (p. 57) are where the comparison table says.

**Adversarial table** (sampled targets, headlines, and every passage the repairs changed):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1–0.3 (headline) | n = 1; Z = ∅; Z = X; ℙ¹, n ≥ 3 | n = 1: only g = 1 carries, class 0. Z = X: subcomplex 0, g = ζ(0)⁻¹ = 1. ℙ¹: [curv S] = −1, so c has class +1 = c₁^ζ(O(1)); with ζ(c) = g the class would be −1 ≠ +1 for n ≥ 3 | holds | none |
| 0.2 | Spec ℝ, n = 2; ℙ¹, n = 2; n = 1 | ℝ: exp_ζ(x) ≠ 0, no T. ℙ¹: c₁(O(1)) = 1 mod 2 ≠ 0 while g = curv S is a curvature, S² = L_(O(1)) ≠ 1. n = 1: x = 0, T = 1 | holds | none |
| 1.2 | O_(D_2) on ℙ²; n = 1 | ker x = x·O_(D_2) ≅ O_D(−1); Hom(O_D, O_D(−1)) = H⁰(ℙ¹, O(−1)) = 0, so no sub O_D: not two copies. n = 1: M ≅ L | holds | none |
| 2.2 | n = 1; g = 1, n = 5; r = 0 | n = 1: g¹ = 1 forces g = 1, digits in {0}. g = 1: digits 0, T = 1, T⁵ = 1 = L_O with frame 1. gcd(0, n) = n, so r = 0 occurs only for n = 1 | holds | none |
| 2.3 definition (repaired) | g\|_D ≠ 1; g^n ≠ 1; admissible g; p = 2, n = 3 | For nonempty index the charge is unique (g·N = g′·N with N invertible gives g = g′), so G′\|_C has charge g′\|_C ≠ 1 and is not neutral: empty condition. g′^n = 1 gives g^n = 1. Admissible: (L2) along D → C gives g′\|_C = 1. 2² = 4 ≡ 1, 2¹ = 2 ≢ 1 mod 3 | holds | none |
| 2.3 Check on the multiplicity | k = 𝔽̄₂; k = 𝔽₂(s), q = 1 | perfect: 2³ = 8. 𝔽₂(s): 2³·[k : k²] = 16 ≠ 8 | false as written | R01 |
| 3.1 | r = 1, p = 2, q = 1, j = 3; q = 0 | surface rank 1·2² = 4; j·p^q = 6 layers, 6·4 = 24 = j·r·p^(3q) = 3·8. q = 0: r and j copies | holds | none |
| 4.2(iii) (repaired) | dual numbers; f = id; ν of 9.3 | k → k[ε]/(ε²): dimensions 1 and 2, stalk map not onto, hypothesis fails. f = id: the API of 4.1. A semilinear bijection carrying t to t maps t^B·M onto t^B·M′ | holds | none |
| 4.3 Check (repaired) | m = 2, B = 3, r = 1 | axis y: 1, y, y², x, xy, xy², 6 = r·m·B; unit axis: t^B·M = M, dimension 0 | true | none |
| 5.1 | least setup for d = 2 (c = 0, h = 1, l = 14, N = 1, b = 58) | P = 3364, s = 7P = 23548; for j < m = P, s − j > 6P, so d(s − j) > 12P = 40368 ≥ q.c | the difference is one of naturals | none |
| 5.2 | conic panel, c = 3, s − j − c = 10; genus 2 without margin; r = 0 | margin 2, cost(3) = 14, cost(−5) = 2. Σl ≤ d(s − j) − q.c ≤ d(s − j − c) − margin = 38 < 41 = h⁰(O(40)). Chain in general: h⁰ ≥ χ(O_D) + d(s − j − c) ≥ Σl + margin − \|χ\| = Σl + 1. Genus 2, no margin: χ = 39 < 40. (small): χ(M) + (s − j)rd ≤ r(d(s − j) + cd) and cd ≤ max(c, 0)d ≤ q.c; r = 0 gives Γ = 0. The zero scheme of y on D is the d reduced Y-marks (rank d, d distinct rational points) | holds | none |
| 5.3 (headline) | m = 2, B = 3, r = 1; M = 0 | corner k[x, t]/(x², t³) of dimension 6, one generator modulo (x, t); layer j of M ⊗ H^s is M\|_D ⊗ H^(s−j) since H_x = H; M = 0 gives the zero code | holds given Extract(k)(i) | none |
| 6.1, 6.2 | a = 1; product path, j = 2 | one copy: isomorphic code, rank r. O_(C_(2,m)) is two copies of O_(D_m): rank 2·1 | holds | C04 for the examples |
| 6.3 | the five steps | near a template 1/N; descent to Q 2/N; r copies 3/N; site-injective comparison of codes of rank r·j·a 4/N; descent from a ≥ 1 copies 5/N. Each step matches a property of the supplier's §§3.5 and 6.5 as written there | holds | none |
| 7.1 (domain widened) | G calm; G neutral on D_(m p^e) only | defined for all (e, m), or at that (e, m) only; statement kept for calm G | holds | none |
| 7.2 | ℝ, quaternions; reduced characteristic p | ranks {2, 4, 6, …}; (g^m − 1)^(p^e) = g^(p^e·m) − 1 = 0 gives g^m = 1 | holds | none |
| 7.4 Check (repaired) | n = 5, u = 2 | (z∘u)(u⁻¹c) = z(c); u⁻¹ = 3, 2·3 = 6 ≡ 1; the old value 2 gives 4 | true | none |
| 7.5 (headline) | rank sets 2ℕ and 3ℕ; empty family; a non-torsion class | r = 6; r = 1; a bundle of rank r gives r·[g] = 0 by the determinant. Pieces of degrees 2 and 3: 3 and 2 copies give 6 | holds given the two supplier units | none |
| 8.2 Check (repaired) | r = 0; κ = 0, ε = 1 | 0 ≤ 0 ≤ 0; padding = short = 2; long = short·(m(ds + q.c) + 1), strict iff short·r > 0 | true | none |
| 8.3(ii), 8.4 | deg Δ = 0; deg Δ = κε | product good of rank ε·J·r = long·r, v + 1/N, then v + 2/N. Fading degree (m + B)·deg Δ − short + 1; (2m + B)·deg Δ + 1 ≤ (2m + B)κε + 1 < (2m + B)κε + 2ε; for deg Δ = 0 it is 1 − short ≤ −1 | holds | none |
| 9.2 | n = 1; G calm | every e; G′ neutral on C since C maps into D_(m p^e) of L | holds | C06 |
| 9.4, 9.5 | budget; J = m = A = P = 1; p = 2, n = 3 | 5 + 2 + 1 + 1 = 9; a = 2, ceiling 2·(1·2·1) = 4; φ(3) = 2 and 2^(2t) ≡ 1 mod 3 | holds | none |
| 10.1 Check (repaired) | 𝔽₄, σ Frobenius; M = J = 0; P = 1, σ = id | ω² ≠ ω and read(v) ≠ 0 give (ω² − ω)·read(v) ≠ 0; the zero map is linear; the quotient M → M/t^l M has kernel t^l M | true | none |
| 10.3(iii) | a = 0; P = p^a | Fr_(0,h) = id. In the direct image c acts as c^P, x and t as x^P and t^P; the quotient by t^l is the quotient by t^(lP) = t^B | holds for every module | none |
| 10.4 | p = 2, e = 1, a = 1, r = 1; 𝔽₂(s); r = 0 | dim τ = r·p^(2e)·P² = 16 = r·p^(2(e+a)); D_(m p^e) = D_(h p^(e+a)). 𝔽₂(s): direct image of rank 8r against #M = 4r, no E for r ≥ 1. The route uses neither smoothness nor calmness | holds on every panel | C05 |
| 10.5 (new) | k perfect, π smooth; e = 0; r = 0 | ρ_e = p^(2e), so #M agrees. A push is, in the supplier's conventions, a neutral bundle whose class is the direct image, with vector bundle f_*V(E); a neutral E with V(E) ≅ f_*V(G\|_D) is isomorphic to a push by full faithfulness, hence is one. e = 0: identity. r = 0: both sides quantify over the empty bundle | equivalence holds | none |
| 11.1 | d = 2, c = 0, (1, 14, 1); p = 2, 3 | target 2·29·9 = 522; ⌊log₂ 522⌋ = 9, b = 1024; ⌊log₃ 522⌋ = 5, b = 729, P = 531441; 512 < 522 | holds | C03 on its use |
| 12.1, 12.2 (headline) | n = 1; N = 2; a singular panel | one calm bundle of charge 1; N′ = 18, 9/18 = 1/2 = 1/N; no step of the route to "through modules" uses smoothness of U.X; the smooth clause is 10.5 | holds given the four statements | none |
| Conventions (v) | d = 2 | clauses (i)–(iv) are the supplier design's §§4.1–4.4 word for word in content; (v) there for #k ≥ 2d, so 𝔽₄ and larger, and every algebraically closed field | consistent | none |
| HeightsRationalPointsAndObstructions unit (repaired) | ℙ¹, O ⊕ O(2); ⊕_(i≥0) O on Spec k[t] | h⁰ = 1 + 1 + 3 + 0 = 5 against 4; (t⁻ⁱ)_i has no common denominator | true | none |

**Library declarations opened at the pins** (file and line): `QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last` (Mathlib/RingTheory/Regular/IsSMulRegular.lean:174), `Submodule.le_of_le_smul_of_le_jacobson_bot` (Mathlib/RingTheory/Nakayama.lean:162), `Nat.ModEq.pow_totient` (Mathlib/FieldTheory/Finite/Basic.lean:532, needs coprimality), `iterateFrobeniusEquiv` (Mathlib/FieldTheory/Perfect.lean:133), `Nat.log`, `Nat.pow_log_le_self` (needs x ≠ 0), `Nat.lt_pow_succ_log_self` (needs 1 < b) (Mathlib/Data/Nat/Log.lean:61, 170, 195), `AlgebraicGeometry.Scheme.Modules` (Mathlib/AlgebraicGeometry/Modules/Sheaf.lean:38); Tau Ceti `Scheme.Modules.Cohomology` (AlgebraicGeometry/Cohomology/Basic.lean:73), `InvertibleSheaf` (LineBundle/Basic.lean:170), `LineBundleClass.IsAmple` (LineBundle/Ample.lean:140, with `CompactSpace X` as a field), `isRegularLocalRing_stalk_of_smooth` (Morphisms/Smooth/Regular.lean:63), `cohomologyPushforwardIsoOfIsAffineHom` (Cohomology/PushforwardAcyclic/Affine.lean:41), `isIso_pushforwardBaseChange_app_of_isAffineHom` (Modules/Quasicoherent/Pushforward/BaseChange.lean:147), `pushforwardTensorPullbackIso` (VectorBundle/ProjectionFormula.lean:187). All exist as cited.

**Supplier citations of the changed sections.** "main" is the supplier's README on main; a pull-request number is that README at the open head; "design" is the supplier's design README on the board (Part III: accepted, in the merge order; RankTestsAndBlockApproximationPartII: at the head its fourteenth review names, not accepted).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (v) | RankTestsAndBlockApproximationPartII §§2.1, 3.1–3.5 | design: lines 114, 257, 283, 305, 329, 353 | yes | corners, setups, codes, Iter, framing, agreement, extractors |
| Conventions (v) | RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4 | design: lines 383, 401, 426, 449, 733 | yes | the five clauses; §6.4 for #k ≥ 2d |
| Conventions (v) | RankTestsAndBlockApproximation §§1.1–1.3 | pull request 7661: lines 37, 57, 79 | yes | tuples, nearness, approximability |
| 2.3 | RankGapsOnThickCrosses §§2.3 and 2.8 | pull request 7685: lines 511, 775 | yes | neutral = charge 1; (L2) for universal homeomorphisms, n invertible |
| 2.3 | SchemeAndStackFoundations §0.29 | main: line 2458 | yes | scheme Frobenius |
| 2.3 | SchemeAndStackFoundations Layer 0 (Frobenius on thickenings) | pull request 7685: §0.34, line 2781 | (b) yes; (e) only over a perfect field | R01 |
| 2.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | design: line 518 | yes | paths and jets |
| 4.2 | RankTestsAndBlockApproximationPartII §§2.1, 3.2 and 3.3 | design: lines 114, 283, 305 | yes | laws, codes, extensions, Iter asks the laws of D |
| 4.2 | SchemeAndStackFoundations §§0.4 and 2.6 | main: lines 362, 4913 | yes | direct images, long exact sequence |
| 5.3 | RankGapsOnThickCrosses §1.2 | pull request 7685: line 141 | yes | D integral, 2d distinct rational marks, x a nonzerodivisor |
| 5.3 | RankTestsAndBlockApproximationPartII §§2.1, 3.2 and 4.1 | design: lines 114, 283, 383 | yes | size, layering, goodness from layers |
| 5.3 | WeightedBlowUps §6.2 | main: line 1216 | yes | monomial ideals along regular parameters |
| 5.3 | SchemeAndStackFoundations §2.6; Layer 2 (the unit this roadmap adds) | main: line 4913; unit text in the contracts | yes | C02 on the unit's id |
| 6.2 | RankTestsAndBlockApproximationPartII §4.4 | design: line 449 | yes | rank n·r |
| 6.3 | RankTestsAndBlockApproximationPartII §§3.3, 3.5, 4.3, 4.4 and 6.5 | design: lines 305, 353, 426, 449, 752 | yes | (dim), (descent), §6.5(a) and (c) with I nonempty |
| 6.3 | RankTestsAndBlockApproximation §§1.1, 1.2 and 1.3 | pull request 7661: lines 37, 57, 79 | yes | near rule, symmetry |
| 7.1 | RankGapsOnThickCrosses §§2.3 and 2.8 | pull request 7685: lines 511, 775 | yes | V(A), calm |
| 7.1 | SchemeAndStackFoundations §0.29; Layer 0 (Frobenius) | main: line 2458; pull request 7685: line 2781 | yes | |
| 7.4 (Check) | TwistedBundlesAndHermitianPencilsPartIII §24.2 | design: line 1171 | yes | c₁^(ζ∘u) = u⁻¹·c₁^ζ in its Checks |
| 8.3 | RankTestsAndBlockApproximationPartII §§3.4, 3.5 and 4.3 | design: lines 329, 353, 426 | yes | agreement at rank r, (agree), (product) |
| 8.3 | RankTestsAndBlockApproximation §§1.2 and 1.3 | pull request 7661: lines 57, 79 | yes | |
| 8.3 | SchemeAndStackFoundations §2.6; Layer 2 (the unit this roadmap adds) | main: line 4913; unit text in the contracts | yes | clause (restriction) |
| 9.1 | RankTestsAndBlockApproximationPartII §4.4 | design: line 449 | yes | |
| 9.3 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | design: line 1147 | yes | ν bijective on local rings at the marks |
| 9.3 | SchemeAndStackFoundations §0.29; RankGapsOnThickCrosses §1.2 | main: line 2458; pull request 7685: line 141 | yes | |
| 9.4 | RankTestsAndBlockApproximationPartII §§3.5 and 6.5 | design: lines 353, 752 | yes | |
| 10.3 | RankTestsAndBlockApproximationPartII §3.4; RankTestsAndBlockApproximation §1.1 | design: line 329; pull request 7661: line 37 | yes | frames of a tuple, tail_P |
| 10.3, 10.4 | RankGapsOnThickCrosses §2.3 | pull request 7685: line 511 | yes | (i): full faithfulness, every bundle of constant rank is V(A) |
| 10.3, 10.4 | RankGapsOnThickCrossesPartII §15.2 | pull request 7710: line 1690 | yes | letters, frames, framing on every panel; hits for π smooth, [k : k^p] finite, G calm |
| 10.4 | RankTestsAndBlockApproximationPartII §3.5; RankTestsAndBlockApproximation §§1.1 and 1.3 | design: line 353; pull request 7661: lines 37, 79 | yes | (frames), (dim); App passes to isomorphic tuples |
| 10.5 | RankGapsOnThickCrossesPartII §§15.1 and 15.2 | pull request 7710: lines 1626, 1690 | yes | (iii) V(push) = direct image; a push is defined by its class in that roadmap's Conventions |
| 10.5 | RankGapsOnThickCrosses §2.3 | pull request 7685: line 511 | yes | |
| 12.1 | RankGapsOnThickCrossesPartII §15.2 | pull request 7710: line 1690 | yes | compressed of degree c; the caution |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | design: lines 1147, 1171 | yes | |
| 12.1 | TwistedBundlesAndHermitianPencils §4.4 | pull request 7673: line 777 | yes | curve-zero classes over an algebraically closed field |
| 12.2 | RankTestsAndBlockApproximationPartII §6.4 | design: line 733 | yes | an extractor for #k ≥ 2d |
| contracts (units) | PurityForFlatCohomology §7.10; HeightsRationalPointsAndObstructions §2.6a; AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20; EtaleCohomologyFoundations §§0.7 and F.0.4; SchemeAndStackFoundations §§2.11, 2.22 and 3.3 | main: lines 2631; 1018; 1672, 1746, 1873, 6952; 724, 423; 5389, 6227, 6861 | yes | the name `SchemeBrauerGroup.toCohomologicalBrauer` is SchemeAndStackFoundations §2.22's own (line 6274), not a pinned declaration |

The unchanged citations (0.1–0.7 of TwistedBundlesAndHermitianPencils Conventions (iii), §§1.1, 3.1, 4.3, lines 76, 231, 537, 727 at pull request 7673; RankGapsOnThickCrosses §§1.1, 2.1, 2.2, 2.7, lines 110, 443, 479, 668; Part III §§20.2–20.4, lines 550, 575, 602) resolve at the heads as well.

**The dependency check**, whole:

```text
candidate: TwistedBundlesAndHermitianPencilsPartIV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 302 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

**The section check**: 56 UNRESOLVED lines, each reading "no roadmap has that name", 31 for RankTestsAndBlockApproximationPartII (§§2.1, 3.1–3.5, 4.1, 4.3, 4.4, 6.4, 6.5) and 25 for TwistedBundlesAndHermitianPencilsPartIII (§§20.1–20.4, 24.1, 24.2); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Its closing lines:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 16f8781); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at 8de18a3)
sections: 56 finding(s) against 655598261dc1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Duplication and ownership.** No second copy of this roadmap is on main. By object (x-flatness to an order, carried classes and pair classes, jet templates, codes of sheaves, hits through modules, gerbes neutralised along a closed subscheme) the search of main and the open heads finds only the roadmaps that hand these to this one: TwistedBundlesAndHermitianPencils says carried classes, pair classes and the classification of neutralised gerbes are "outside this roadmap" and planned in Part IV (lines 1029–1040 at pull request 7673); RankGapsOnThickCrosses hands over the readout through a root of unity and the existence of positive-rank twisted bundles (lines 1694–1701 at pull request 7685); RankGapsOnThickCrossesPartII hands over the existence of compressed families (lines 2084, 2156 at pull request 7710). Part I names AlgebraicModuliForArithmeticGeometry as the home of the classification of neutralised gerbes; this design places it in EtaleCohomologyFoundations and says why (extension by zero and topological invariance are there); neither roadmap owns it twice. No overlap lead lists a dropped id or a conflicting head; the two ids "only an open revision defines" are C02.

Overlap check: read RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils, TwistedBundlesAndHermitianPencilsPartII, RankTestsAndBlockApproximation; nothing shared: panels, the cochain model, calm bundles and the μ_n bridge are RankGapsOnThickCrosses'; frames, letters, hits and compressed families RankGapsOnThickCrossesPartII's; root data, pairs and curve-zero classes TwistedBundlesAndHermitianPencils'; line bundles trivial along D TwistedBundlesAndHermitianPencilsPartII's; tuples and approximability RankTestsAndBlockApproximation's; hits and compression through modules (10.4) are new here and compared with the supplier's in 10.5.

**Headlines.** From the Summary: carried classes (0.1–0.3), codes of good modules (5.2 with 5.3), common rank (7.5, with 7.2), compression (12.1, 12.2). Each statement of the Summary is one the layers make with the same hypotheses; the Summary's first two sentences name the end goal and the chain through Part V. None is statable at the pins (C03).

Downstream use: the compression statement Comp(k) (12.1; the filed §12(a), the input of Part V's exclusion), 11 clauses: k algebraically closed of characteristic p → Mathlib; panel U → RankGapsOnThickCrosses §1.2; deformation data and sufficiency at n → TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2; root datum z → TwistedBundlesAndHermitianPencils Conventions (iii); curve-zero α → its §§4.3, 4.4; g carrying c_D·α → 0.3; G_i of index [r] and charge g^i → RankGapsOnThickCrosses §2.3 with 7.4 and 7.5; compressed through modules of degree A → 10.4 (frames of RankGapsOnThickCrossesPartII §15.2, App of RankTestsAndBlockApproximation §1.3); the geometric form → 10.5; Avail, PushGood, DilateVanish → 2.4, 3.1, 3.2; Extract(k) → Conventions (v), whose definitions are RankTestsAndBlockApproximationPartII §§2.1, 3.1–3.5, a design not yet accepted.

Downstream use: goodness of the code of a good module (5.3), 6 clauses: panel and marks → RankGapsOnThickCrosses §1.2; setup q → RankTestsAndBlockApproximationPartII §3.1; good (c, r) → 1.1; support → 5.1, from the cost bound by 5.2 and the Riemann–Roch unit; the code → 4.1, 4.3; good of rank r → the supplier's §3.2 through clause (i).

Downstream use: twisted bundles of one rank (7.5), 4 clauses: ample invertible sheaf → Tau Ceti `LineBundleClass.IsAmple`; torsion g_i → RankGapsOnThickCrosses §2.2; the 𝔾_m-gerbe and its modules → 0.5 with the unit added to HeightsRationalPointsAndObstructions; one rank → the unit added to PurityForFlatCohomology, from its §7.10.

**Filed text.** Compared section by section with the filed text of board issue 40792.

| filed section | in the design | row |
|---|---|---|
| Conventions | Conventions (i)–(viii) | reworded; schemes arbitrary, the filed universe 0 a special case |
| §1 | 1.1, 1.2 | same |
| §2 | 2.1–2.4 | same, but §2(c): corrected: F11 (sampling over the G′ with neutral restriction) |
| §3 | 3.1, 3.2 | same |
| §4 | 4.1–4.3 | same; (b)(iii) as filed again |
| §5 | 5.1–5.3; units for SchemeAndStackFoundations | same; "given the extraction statement" as filed |
| §6 | 6.1–6.3 | same; "catalogue" is the supplier's "repertoire" |
| §7 | 7.1–7.4; (b′) in 0.5; (b) as 7.2 from the added 7.5 | same; "pointed" is the supplier's "calm"; the formal library's own route is in Scope and ownership |
| §8 | 8.1–8.4 | same |
| §9 | 9.1–9.5 | same |
| §10 | 10.1–10.4 | same, but §10(d): corrected: F02 (hit through modules, for G with neutral restriction) |
| §11 | 11.1 | same |
| §12 | 12.1, 12.2 | reworded: every panel as filed, "compressed" read through 10.4, the geometric form beside it; given the named inputs as filed |
| §13 | Scope and ownership (table, relation) | moved; thirteen rows, printed numbers and pages |

The filed citation "Part I §6" follows that text to Layer 0 here, where Part I now places it. Statuses are as filed.

Filed text: 13 sections compared; departures: none (two rows `corrected: F02` and `corrected: F11`, each checked against its finding).

**Copyright.** Wording: the 19 library files read for the sample and the repairs are Lean code with one-line docstrings; the design's prose shares no sentence with them (longest shared run three words, "any neutral coordinatization" against "any neutral coordinates"). The eight manuscript statements named above are described in the comparison table in the design's own words. Arrangement: the manuscript's contents (Part I §§2–7, Part II §§8–12, Part III §§13–14) put rank tests and the cross before transport and interpolation; the design's layers (classes; modules and endpoint statements; codes; carriers and synthesis; output) do not map onto a run of them, and their order is forced by 5.3 → 6.2 → 6.3, 7.1 and 8.1 → 9.1, 9.4 → 9.5, and 9.5, 10.4, 11.1 → 12.2. Reuse: no table, figure or data is taken over.

Source independence: 27 passages compared with 2 sources, none shared; largest share OAI26lib, 43 of 57 locators; contents compared with OAI26TCD (the formal library has modules, no table of contents): independent.

Research link: The README and OpenAI (2026), OAI26TCD §1.3 and Theorem 3.11, connect twisted-bundle compression to a proposed exclusion proof of the Tate conjecture for surfaces over finite fields and function-field BSD; OAI26lib Assembly/TateSurface.lean takes the compression statement as an input. This reports the documented programme, not a validation of those end theorems.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection's cochain, code and compression programme despite its unrefereed status. The subject is algebraic geometry; the classical extensions use the named gerbe and Brauer suppliers. The source and README connect the work to Tate/BSD; pinned sheaves, cohomology and line bundles provide its lower interfaces.

## Beyond the filed text

Unchanged from the first round (Layer 0's organisation with 0.6 and 0.7, 7.5 without noetherian or dimension hypotheses, the class identification in 0.5(i), the Checks, the general supplier units), plus what the repair added: hits and compression through modules (10.4), their comparison on smooth panels (10.5), the geometric form of Comp(k), and Extract(k) written out in Conventions (v).

## Not verifiable

- RankTestsAndBlockApproximationPartII is on main nowhere, in no open pull request and not in the merge order. I read its design at the head named by its fourteenth board review and found every cited section there, stating what is used; that design is not accepted, so its numbering can still move.
- No Lean was elaborated; "proved in the collection's Lean development" was checked as the presence of the declaration at the locator, not rebuilt.
- The five supplier units were read as text in the contracts; they have no unit files yet, so their placement and numbering in the suppliers could not be checked beyond C02.
- Of OAI26lib I read the 19 files named in the tables; the other locators rest on the first round's reading.

Automatic checks set aside as false positives: the 25 unresolved-citation lines for TwistedBundlesAndHermitianPencilsPartIII (its design is accepted and in the merge order before this roadmap, and has §§20.1–20.4, 24.1 and 24.2 with the statements used); the lead on `SchemeBrauerGroup.toCohomologicalBrauer` (a name of SchemeAndStackFoundations §2.22); the leads on PurityForFlatCohomology §7.16 and EtaleCohomologyFoundations §F.9 (units this design adds, not yet in the suppliers). The 31 lines for RankTestsAndBlockApproximationPartII are not false positives: they stand until that roadmap is placed before this one.

## Source issues

- none

## For the human reviewers

- RankTestsAndBlockApproximationPartII, which defines the codes and extractors this design uses throughout, is still a board design under review and absent from the merge order; this design can be placed only after it. The first round's repair left this to the intake, rightly: nothing in this text can settle it.
- The five supplier units exist as text in the plan and the contracts only; the package stage writes their files. Two of their ids will move (C02).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0ca853bd832c9f698229d7a2f72db36cc7f88cd2", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartIV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->

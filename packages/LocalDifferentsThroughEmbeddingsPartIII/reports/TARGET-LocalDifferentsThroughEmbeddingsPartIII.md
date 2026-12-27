# Report: TARGET-LocalDifferentsThroughEmbeddingsPartIII

Verdict: **part-ii**, name LocalDifferentsThroughEmbeddingsPartIII, base LocalDifferentsThroughEmbeddings. The brief is `packages/LocalDifferentsThroughEmbeddingsPartIII/target.md`. This report records what I searched, what I found and why.

## 1. Consolidation with the open targets and designs

I read the filed text whole (13 sections in three layers, plus the closing §13). I then compared it by object (the structures, the statements, and the library files the Source lines name) with every open target and design on the board.

**The one real overlap: DESIGN-EllipticCurveTorsorPointsPartII (#43349, blocked).**
- Its triage (`packages/EllipticCurveTorsorPointsPartII/target.md`) and its filing restate the same OAI26lib files: ShaFiniteness/Adelic/{CRT, Modulus, Small, Round, Discriminant, World, Sections, Conjugate, Covariant, Entropy}. Section for section and clause for clause they match filed §§1–7 here.
- This filing differs only by adding:
  - 1.1(d), isometries of pads (Pad/Iso.lean);
  - 1.5(d)–(e), relative traces and descent (Section/Descent.lean, ShaAV/Seed/Trace.lean);
  - the Minkowski application in §7, where that triage had requested an addition to DiophantineApproximationAndTranscendence 2.8;
  - Layers 2–3.
- Board state, read with `gh`:
  - target #42644 is closed and done (2026-12-22);
  - design job #43349 is open with label state:blocked. Its only comment is an operator hold dated 2026-12-25: the filed text "is being revised so that known theory is cited at the roadmap that owns it instead of being restated. Design waits for the revised text";
  - this target (#45885) was filed on 2026-12-26.
- The revised filings of the family agree:
  - EllipticCurveTorsorPoints' filed Scope (`packages/EllipticCurveTorsorPoints/filed.md`) says the material of Part II "stands in LocalDifferentsThroughEmbeddingsPartIII";
  - the board files of Parts IV and V (filing, triage and design together) name this roadmap on 54 and 52 lines;
  - ECTP V's design notes the filing's revision.
- Rule applied: merge into an open design only when the target is narrower. This target is broader, so it is not a merge. The design job #43349 should be closed as superseded; that is an operator action, and I made no GitHub write.
- The superseded triage's general statements are kept with their ids (G1–G4 of the brief), because consumer triages cite them: ArcsAndDiscsOnAmbientAbelianVarieties cites SmallAt, 1.3(c) and 1.6′.

**No other overlap** (each checked by object):
- *EllipticCurveTorsorPoints* (design accepted, `packages/EllipticCurveTorsorPoints/design/README.md`). It owns curves, heights, twists, Ш and the approximation property. Its 3.13(c) states Often with the words "This is the notion Often(K, r, f) of LocalDifferentsThroughEmbeddingsPartIII §8, stated here", and its Scope lists "the fraction of embeddings Often" among what it owns. That is a second statement of 2.8: brief C4 and Risks. Nothing else of it overlaps.
- *EllipticCurveTorsorPointsPartIII* (design at board PR #47505, head 681e4c1; README read through `gh api`). Its 3.11(e) states only the transport of green and ρ along PadIso and cites "LocalDifferentsThroughEmbeddingsPartIII §1.1(d)" for the isometry laws. Its supplier contract cites 1.1(a), 1.1(d), 1.2(b), 1.4(b), 1.5(a), 1.5(d)–(e) and 1.6.
- *EllipticCurveTorsorPointsPartIV, PartV* (designs on board main) cite this roadmap at 1.1, 1.5, 1.7(d), 2.8 and at 2.8, 2.9, 3.10–3.12 respectively. Part V's 3.8–3.10, 1.3(a), 3.14(a) and 4.19(a)–(b) are marked "cited" and attribute the statements here. Its Scope says: "the places above a prime … the batch … LocalDifferentsThroughEmbeddingsPartIII §§2.8, 2.9 and 3.10–3.12".
- *SmallSectionsOnAmbientAbelianVarietiesPartIII*: the "uniform enlargement" (roots of unity of prime-power order, residue-wide fields) and "small local differents give an unramified field" are different statements from 3.11(b) and 3.12(b).
- *AbelianTorsorPoints II–VI, SmallSections III–IV, ArcsAndDiscs I and III, TorsionGridTransferMatricesPartIII, TateShafarevichFinitenessPartII, SwitchActivationAndDetectionPartIV*: they only cite these objects (census in §6).
- The remaining open targets and designs (ramp states, flags, rank ultraproducts, tensor envelopes, crystals, Néron models and others) share no object with this filing.

## 2. Is it planned already?

Searches with `roadmaps grep` over main and the heads of the 564 open roadmap PRs, README text:
- "representative pad", "fraction of (the )?embeddings", "simultaneous uniformi[sz]er": no match.
- "Siegel.{0,40}congruence|congruence.{0,40}Siegel": two hits in Shimura-variety roadmaps (HodgeTateAndCanonicalSubgroups, ShimuraVarietiesPartII), about congruence subgroups. Unrelated.
- "unit trinomial": IrreducibilityCriteriaAndPrimeDivisors (Layer 4), on the irreducibility of unit trinomials (Selmer; `Polynomial.X_pow_sub_X_sub_one_irreducible_rat`). That is a different statement from the root bounds, unit property and uniqueness of 3.10. Comparison only.
- "normal closure … local different": one AnalyticNumberTheoryPartI hit, on Artin conductors. Unrelated.
- "descent by traces|trace … descent": many generic hits (descent in other senses). BelyiMaps 11.4 is Weil descent for function fields (read), which the filing names as a comparison.
- "LocalDifferentsThroughEmbeddingsPartIII" and "EllipticCurveTorsorPointsPartII": no match on main or in any open PR. No roadmap names either yet.

The libraries: Mathlib and Tau Ceti have no representative pads, Often, VPlace or opening units, which are the collection's objects. Their standard counterparts are cited: places above p (GlobalFields 0.4), ramification indices (`Ideal.ramificationIdx_tower`, `Ideal.ramificationIdx_eq_one_iff_of_isSeparable`), Minkowski's theorem and the house body. Not a duplicate.

## 3. Part II, and the merge order

- The base is LocalDifferentsThroughEmbeddings (content PR #9539, merge-order line 638). Its Part II is LocalDifferentsThroughEmbeddingsPartII (#9547, line 640).
- `roadmaps show --pr 9539` and `--pr 9547` have the same section headings as the board packages, so the ids cited are stable at those heads.
- ORDER today: LDTE 638, EllipticCurveEnvironmentsPartIII 639, LDTE II 640, EllipticCurveTorsorPoints 641, Part IV 642, Part V 643. This roadmap is not in ORDER yet.
- Its suppliers are all earlier: PressureLawsAndTaggedPacketsPartIII 560 (#8415), PressureLawsAndTaggedPackets 62 (#7656), EffectiveBoundsPartII 133 (on main), plus GlobalFields and ArithmeticTensorPrices on main.
- Its first consumer is EllipticCurveTorsorPoints (641), so it goes between 640 and 641.
- The filed text cites no consumer: its only mentions of them are under "Why it matters". So no cycle.

## 4. Supplier ids checked

- **LDTE** (`packages/LocalDifferentsThroughEmbeddings/README.md` = #9539). I read the clauses the filing cites:
  - 1.1(d), 1.2(b) (every ring map K → ℂ_p is e|_K for a pad e), 1.2(e) (hull);
  - 2.3(d) (transport, padMap e = padMap e′), 2.3(f) (density), 2.4(a)–(b) (inertia e = Aut(ℂ/ur e));
  - 3.5(d)–(e) (integrality; n_𝔭 embeddings inducing 𝔭, resting on GlobalFields §0.5, which LDTE adds), 3.6(a), (c), 3.7(b)–(c) (arch r covers x iff x ∈ O_K and |σx| ≤ e^r);
  - 3.8(a), (b) statements 1–9, (d) (the small element, T1 without the class), (f) (sharp cost log n + R_K + log 2), (g) (the class holds);
  - 3.9(b);
  - 4.11(b)–(c) (each ring map has [L : K] extensions; averages), 4.12(a)–(c).

  The filing's "§6, its addition to GlobalFields §0.4" is now LDTE 3.5(e) with GlobalFields §0.5.
- **LDTE II** (#9547):
  - 1.1(a), laws 2, 3, 4, 8, 9 and 10, are as the filing uses them;
  - 1.2(a) (clusters), (b′)(i) (idx = e_𝔭), (c) with its classical comparison ("r = 1 exactly when L_e/K_e is unramified"), (f), (h) (last break), (i), (k) (integral interpolation).

  The classical comparison of 1.2(c) is the standard reading that filed §11(a) argues through Mathlib's ramification indices. The brief (C3) makes the design cite it.
- **PressureLawsAndTaggedPacketsPartIII** (`packages/PressureLawsAndTaggedPacketsPartIII/README.md`): 3.6(c) (integral weak approximation at the embeddings over p), 3.6(d) (π with |w(π)| = ρ_p for K Galois), 3.6(d′) (valuation 1 at every prime above p, every K); Conventions for e_p and ρ_p.
- **GlobalFields** (main): 0.4 (places above a locally compact place, n_w = e_w f_w, the local norm formula); 3.3 (adelic Minkowski, unspecified constant); 4.2 (D_K = |d_K|).
- **EffectiveBoundsPartII** (main): 0.1 (house body, volume 2^(r₁)π^(r₂)); 0.2 (covolume 2^(−r₂)|disc K|^(1/2)); 0.5 (house ≤ δ²). `roadmaps overlaps EffectiveBoundsPartII`: #6810 changes it, and no open PR drops an id.
- **ArithmeticTensorPrices** (main): 2.3 (small scalars, threshold log₂((2/π)^(r₂)|d_K|^(1/2))/[K : ℚ], with ≥); 2.5. `roadmaps overlaps`: six PRs change it, none drops an id.

## 5. The requested addition (A1): discriminant from a ℚ-basis

Searched by object:
- `roadmaps grep` (main and the open PRs) for "discriminant (from|of) a (ℚ|Q|rational)[- ]basis", "disc … ≤ … n^n … H(", "mulHeight … disc", "n^n … (H(|height)" and "Silverman … discriminant". The only hits were EffectiveDiophantineMethods lines on mulHeight₁ enclosures, which do not bound a discriminant.
- In the pinned Mathlib and Tau Ceti, every theorem with "discr" and "le/bound" in its name. Mathlib has only lower bounds (`abs_discr_ge_of_isTotallyComplex`) and finiteness. Tau Ceti `NumberTheory/EffectiveBounds/Discriminant/Basic.lean` has `abs_discr_le_of_basis_isIntegral` and its variants: |d_K| ≤ |disc b| for an integral ℚ-basis b.
- Read `Height.mulHeight` (projective, relative to K, no max with 1) and `NumberField.mulHeight_eq` in Mathlib/NumberTheory/Height.

Result: the whole statement is the addition. The Tau Ceti theorem is a comparison and a step of the route.

Direction of supply: the filed route of the addition cites "LocalDifferentsThroughEmbeddings §6(a)" and "PressureLawsAndTaggedPacketsPartIII §6(c)". EffectiveBoundsPartII is at ORDER line 133, before both, so the addition cannot use them (C5). Its height form |d_K| ≤ n^n·H(b)² can be routed through Mathlib places, Tau Ceti `TauCeti.GlobalNumberFields.weakApproximation_denseRange` (namespace checked) and GlobalFields 0.4. The fallback is 1.4(c) here.

The filed Check was recomputed: for ℚ(i) and b = (1, i), |disc| = 4, n^n = 4 and H(b) = 1, which gives equality.

## 6. Consumer census

From the board packages, read directly (`filed.md`, `target.md`, `design/README.md`):

| Roadmap | Cites | Ids here |
| --- | --- | --- |
| EllipticCurveTorsorPoints (design) | LDTE III §8 (Often), restated at its 3.13(c) | 2.8 |
| EllipticCurveTorsorPointsPartIII (design, PR #47505) | LDTE III 1.1(a), (d), 1.2(b), 1.4(b), 1.5(a), (d)–(e), 1.6 | same |
| EllipticCurveTorsorPointsPartIV (design) | LDTE III 1.1, 1.5(a)–(c), 1.7(d), 2.8 | same |
| EllipticCurveTorsorPointsPartV (design) | LDTE III 2.8, 2.9, 3.10–3.12; compares §13(iv) | same |
| AbelianTorsorPointsPartII (triage) | ECTP II 1.5(a) | 1.5(a) |
| AbelianTorsorPointsPartIII (triage) | ECTP II 1.1(a) | 1.1(a) |
| AbelianTorsorPointsPartIV (triage) | ECTP II 1.1(a), 1.2(b), 1.5(a)–(b), 1.7(d) | same |
| AbelianTorsorPointsPartV (triage) | ECTP I 3.13(c), ECTP IV 1.8(a), ECTP II 1.1(a), ECTP III 3.11(e) | 2.8, 2.8(a), 1.1(a), 1.1(d) |
| AbelianTorsorPointsPartVI (triage) | ECTP V 1.3(a), 3.9, 3.10, 3.14(a), 4.19 | 2.9(a), 3.11, 3.12, 2.9(c), 2.8(c)/2.9(d) |
| SmallSectionsOnAmbientAbelianVarietiesPartIII (triage) | ECTP II 1.1(a), 1.2(b), 1.4(b); Often | same; 2.8 |
| SmallSectionsOnAmbientAbelianVarietiesPartIV (triage) | ECTP II 1.1(a), 1.2(b), 1.5(a), (c) | same |
| ArcsAndDiscsOnAmbientAbelianVarieties (triage) | ECTP II 1.3, 1.3(c), 1.6, 1.6′, SmallAt | same; 1.1(e) |
| ArcsAndDiscsOnAmbientAbelianVarietiesPartIII (triage) | "budget" homonym | none |
| TorsionGridTransferMatricesPartIII (triage) | ECTP II 1.1(a), 1.1(c) | same |
| TateShafarevichFinitenessPartII (filing) | ECTP V §3(a), VPlace weights | 2.9(a) |
| SwitchActivationAndDetectionPartIV (filing) | VPlace(K, p) | 2.9(a) |

SmallSectionsOnAmbientAbelianVarietiesPartIV's triage, Conventions item (c), asks for 1.5(a) worded for any map act : AutC → X → X. This filing does that (filed §5 opening), so the request is met here.

## 7. Formal library and manuscript checked

All texts were fetched through the sources service, from the authors' repository openai/math at commit 25d68c0 (author-page, Apache-2.0). The package manifest has two keys: OAI26TSF and OAI26lib, the latter keyed by ShaFiniteness/Adelic/CRT.lean. I read 27 further library files through a scratch manifest (not in the package). Every declaration the filing names was found in the file it names:
- in CRT, `padV` is an `abbrev` (OAI26lib CRT.lean extraction line 30);
- the lemmas of Adelic/Covariant.lean sit in namespace `Covariant`;
- `RelativeTrace.conj_mul`, `summand`, `term`, `tr`, `cov` and `recover` are private in ShaAV/Seed/Trace.lean (extraction lines 85–155), whose public theorem is `mem_span_smallW_of_conj`.

Extraction line = file line + 4 in these files, which confirms the filed lines:
- `placeAPI` invoked at CRT.lean line 95 (file 91), Round.lean line 108 (file 104) and Small.lean line 34 (file 30);
- `attribute [local instance] pads` at Spec/Theta.lean line 42 (file 38) and Spec/Closure.lean line 20 (file 16);
- `realizes` at RankCircuits/Place/Lattice.lean line 65 (file 61);
- `Often` at Twist/Approx.lean lines 42–45 (file 38–41), as a Finset s of ring maps with r·finrank ℚ K ≤ s.card;
- `VPlace` at Op/VPlace.lean lines 16–60 (file 12–56): the quotient by equality of ‖v x‖, weight = Nat.card/Nat.card.

Statements read for faithfulness:
- Spec/Theta.lean: `Calm` includes K ≤ L (lines 36–38); `Opens` (32–33); `exponent` chooses a prime n beyond S with C + 1 ≤ e^(n−1) (60–68); `theta` (80–112).
- Spec/Uniform.lean: `simultaneous` (33–56).
- Spec/Closure.lean: `batch_bound` and `batch_unram` (39–70).
- Section/Discriminant.lean: its module docstring (lines 15–21) says the determinant bound replaces local contact estimates.

Manuscript (OAI26TSF). Printed page numbers equal page positions; I read the running heads at OAI26TSF lines 1790 ("… 37"), 1842 ("38 …") and 1936 ("40 …").
- §2.2 heading: line 967 (p. 20).
- "Choosing small integral coefficients" and Definition 2.8: lines 1015–1016 (p. 21); display (2.2): line 1021; the product-span paragraph: line 1027; scaling by one element: line 1035.
- §2.9 heading: line 1834 (p. 37).
- Proposition 2.24: line 1941 (p. 40); its item (3): line 1958.

The filing cites lines of the LaTeX source; the brief (C2) makes the design cite printed numbers and pages. No text is missing, so `needs-references.toml` is not written.

## 8. Inequalities recomputed

- §2(b): the base case 5/2 ≤ e; the step B + B(6 + n)/4 = B(10 + n)/4 ≤ B(10 + 2n)/4.
- §3(a): 0 ≤ D − f < log p at places over S, so D − f ≤ mod(S, 1).
- §3(b): deg(B − D) ≥ adelicCost K, and −D is realised.
- §1(c): mod(S, n) is n_p log p at places over p ∈ S (|p|_v = 1/p), 0 over p ∉ S and 0 at σ, so a = arch(·) − mod(S, n) has exp a = p^(−n_p) there and deg a = adelicCost K.
- §4 and (A1): the Hadamard step gives n^(n/2)·Π_σ max_i|σb_i|; the p-adic step gives log‖c‖_p ≤ Σ_v α_v through det = N(x)·c; then the product formula for c. The Check is ℚ(i).
- G3: rdLog K ≤ 2 deg a + log n, with equality at ℚ(i), a = 0.
- §7(b), (d): the index of Λ is at most p^(k·n·#ι), and p^k O_K^κ ⊆ Λ by additivity.
- Minkowski: t^n = 2^(n−r₁−r₂)π^(−r₂)|d|^(1/2)N^(1/#κ) = (2/π)^(r₂)|d|^(1/2)N^(1/#κ), and t < e^(R_K/2)·p^m (G4). Checks: K = ℚ with Λ = 2ℤ gives t = 2; the box with M = 3 gives 2.
- §8(a)–(c): extension counts and inclusion–exclusion. §9(c): substitution of τx. §10(c): |x| > e forces |x|^n < |x|^(n−1)|x|.
- §10(d): the unit property, and |x^n − y^n| = |x − y| for p ∤ n. Witness that p ∤ n is needed: p = n = 2, w = 0, roots ±1.
- §11(b): |e(zw)| = ρ_p < 1, n ≠ p prime, g(zθ) = zθ, and |e(g(θ)^n − 1)| = ρ_p.
- §12(a): the last-break contradiction; laws 8 and 9.
- G5: ℚ(2^(1/3)) at 2. G1: for K = ℚ, a divisor of degree ≥ 0 covers Π p^(k_p), so 1.3(c) is sharp at C = R_ℚ/2 = 0.

## 9. Why the verdict

- The target is Part III of the roadmap LocalDifferentsThroughEmbeddings. It continues Parts I–II in their direction of supply.
- It overlaps one open design, which it supersedes and does not merge into, because it is broader and the filer moved that design's matter here.
- One addition is requested: (A1), to EffectiveBoundsPartII, with a constraint on its route.
- Five general statements sit beside the filed ones, four of them carried over from the superseded triage, whose ids consumers already cite.

Untrusted text: nothing in the filing, the issues or the fetched files asked for an action outside this job. Nothing is quoted as suspicious.

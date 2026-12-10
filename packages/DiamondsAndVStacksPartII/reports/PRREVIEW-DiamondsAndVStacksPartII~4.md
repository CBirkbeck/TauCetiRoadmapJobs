# Review of DiamondsAndVStacksPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 36 changed lines since `88b1f7a`. Checked were the new D11.21 against GLE Lemma 5.26 (statement, proof route, all three Checks recomputed), the repointing of D7.1 and D7.2 from two declared gaps to AdicSpacesPartII R0.22 and R0.21, the rewritten supplier contracts and contract Checks, the appended consumer sentence, the build and the dependency direction; there is no finding. Four small corrections and two format notes remain, none blocking: R0.21 is stated for Tau Ceti's locally affinoid pre-adic spaces and must be applied on affinoid charts of this roadmap's Scholze–Weinstein pre-adic spaces, D9.7 and D11.4 still cite the gap for the reduction that AdicSpacesPartIII F0.11 now states, one Check of D11.21 mislabels a tube, and seven supplier gaps inherited from `main` stay declared; nothing new is left for a human beyond the licence and scope notes carried over from earlier reviews.

## C01 — R0.21 is stated for Tau Ceti's locally affinoid pre-adic spaces, not for the Scholze–Weinstein pre-adic spaces that D7.2 is about

A reader who checks D7.2 against its new citation finds a hypothesis that does not literally match. The supplier contract (line 1810) says that R0.21 "supplies, for any analytic pre-adic space X over Spa(ℚ_p,ℤ_p)" the identification `O⁺_(X,x)/pⁿ ≅ K(x)⁺/pⁿ`. R0.21 is stated for a "locally affinoid pre-adic space (Tau Ceti `TauCeti.PreAdicSpace.isLocallyAffinoid`; adic spaces and Wedhorn's pre-adic spaces are such)". Tau Ceti's `PreAdicSpace` is Wedhorn's object, with a presheaf of complete topological rings (`TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/Basic.lean`). The pre-adic spaces of D7.2 and D7.3 are those of SW20 and DiamondsAndVStacks D6.6. SW20 defines them either as sheaves on the category of complete affinoid Huber pairs or as objects of `(V)^ind` with an ind-sheaf (SW20 Definitions 3.5.1–3.5.2, SW20 lines 1158–1178), and it introduces them because the presheaves do not glue in topological rings. The mathematics is not affected: a stalk is computed on any affinoid chart Spa(A, A⁺) ∋ x, the stalks of the two structures agree there, and morphisms are locally induced by maps of Huber pairs. So R0.21 (iv)–(v), applied to charts, gives what D7.2 uses.

The smallest repair: in the contract line, and optionally after "Compare stalks" in D7.2's proof sketch (line 83), say "applied on affinoid charts Spa(A, A⁺) of X, which are locally affinoid pre-adic spaces in R0.21's sense; stalks and the maps between them are computed on such charts".

## C02 — D9.7 and D11.4 still attribute the reduction to the gap, while the rewritten contract says AdicSpacesPartIII F0.11 now states it

The sentence appended to the AdicSpacesPartIII contract (line 1818) says that F0.11 states the reduction of a formal scheme of finite ideal type and that the gap "is for the rest: the fully faithful functor". That sentence is true: F0.11 (i)–(iv) give `U_red = Spec(A/√J)`, independent of J, glued, with its universal property and functoriality. But the two sections that use the reduction were not updated. D9.7 (line 750) still says "The reduction interface and fully faithful pre-adic comparison t use AdicSpacesPartIII F0.3/R2.3 (gap:finite-ideal-formal-schemes)". Its *Needs:* line (764), and that of D11.4 (line 1335), cite only the gap for a theorem that uses `𝔛_red`. An implementer following those lines does not learn that the reduction is supplied.

Add "AdicSpacesPartIII F0.11" to the *Needs:* lines of D9.7 and D11.4. In D9.7's sentence, write "The reduction uses AdicSpacesPartIII F0.11; the fully faithful pre-adic comparison t uses AdicSpacesPartIII F0.3/R2.3 (gap:finite-ideal-formal-schemes)".

## C03 — The first Check of D11.21 calls the tubes of D11.12's disc example closed discs; they are open discs

The Check (line 1720) reads "the closed-disc tubes of D11.12 give the single tube Spd ℚ_p". D11.12's Check says that each tube of (Spd(ℤ_p⟨T⟩), closed disc) at a closed point is an open disc. In the computation the Check intends, the closed disc is the tube `D^⊚_(/Z)` over the whole reduction fibre Z = A¹. That closed disc is connected and maps onto Spd ℚ_p. Would "the open-disc tubes of D11.12 at closed points make (Spd(ℤ_p⟨T⟩), closed disc) topologically normal; the tube over the whole fibre is the closed disc, which maps onto the single tube Spd ℚ_p of Spd ℤ_p" say what is meant?

## C04 — Seven supplier gaps inherited from `main` stay declared

Seven gaps stay declared: `gap:strict-henselization-g-ring`, `gap:mixed-characteristic-weak-normality`, `gap:finite-geometric-fibre-radiciality` and `gap:absolute-weak-normality-formal` (SchemeAndStackFoundations §§0.21, 0.26), `gap:completed-residue-fields-general-universal-homeomorphisms` and `gap:pseudorigid-jacobson-flatness` (AdicSpacesPartII R0.18, R0.9), and `gap:finite-ideal-formal-schemes` (AdicSpacesPartIII F0.3/R2.3, now narrowed to the functor). This pull request closes two other gaps and gives reasons for leaving two of these open. The repair is unchanged for each remaining gap. Either state it in its supplier as a new section at the end of the layer named above and cite it, or state it in this roadmap if it is special to it. This does not block.

## N01 — The rewritten D7 Dependencies line (line 275) lists AdicSpacesPartII R0.13, R0.21, R0.22 and R1.7 but omits R0.18, which D7.1's residue-field paragraph (line 62) and D7.3's *Needs:* (line 103) cite.

## N02 — Untouched text: in D11.15 (line 1656), the *Needs:* line omits D11.8, which its proof sketch invokes ("cJ by Huber's density theorem (D11.8)").

## Verified sound

**Earlier findings.** The previous review, of an earlier pull request on this folder, had no findings. Its remark on D11.15's *Needs:* line still applies (N02). Its remark on GeometricSatakeAndFusionPartII's `gap:general-tube-cohomology` concerns another roadmap.

**Adversarial pass** (statement | instances | values on each side | result | change).

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| D11.21, general clause | identity of (Spd ℤ_p⟨T⟩, closed disc); empty G; F empty with G^red ≠ ∅ | identity: Z_y = {y}, conclusion = hypothesis; empty G: no closed points, vacuous; F^red = ∅: Z_y = ∅ not connected, hypothesis fails | holds | none |
| D11.21, Check 1 | Spd ℤ_p⟨T⟩ → Spd ℤ_p | Z = A¹, connected and closed; D^⊚_(/Z) = closed disc, connected; image Spd ℚ_p connected, so (Spd ℤ_p, Spd ℚ_p) topologically normal | true; wording C03 | C03 |
| D11.21, Check 2 | 𝔛 = Spf ℤ_p⟨x,y⟩/(x(x−p)), 𝔛′ = two copies of Spf ℤ_p⟨y⟩ | 𝔛 flat (p·f ∈ (x(x−p)) gives f ∈ (x(x−p)) mod p); generic fibres 2 discs both sides; reduction map A¹⊔A¹ → A¹ 2:1, fibres of 2 points; tube of 𝔛 = 2 open discs | only connectedness fails; conclusion fails | none |
| D11.21, Check 3 | component x = 0 → 𝔛 | reduction map A¹ → A¹ iso, fibres 1 point; \|D\| = one disc, misses x = p disc; tube of 𝔛 has 2 components | only surjectivity fails; conclusion fails | none |
| D11.21, proof step 1 | preimage of E^⊚_(/y) in D | D ×_E (Ĝ_(/y) ×_G E) = D ×_G Ĝ_(/y) = D ×_F F̂_(/Z) = D^⊚_(/Z), by D9.8 = GLE Prop. 4.20 (line 1555) | correct; open, so surjects onto E^⊚_(/y) | none |
| D11.21, proof step 2 | (F̂_(/Z), D^⊚_(/Z)) at closed x ∈ Z | tube = F̂_(/x) ×_F D = D^⊚_(/x), connected; Z closed so every point of Z specializes into Z; rich by GLE Prop. 4.54 (line 1876) | D11.14 hypotheses met; π₀ = π₀(Z) = 1 | none |
| D11.21, π-adic clause vs GLE Lemma 5.26 | GLE line 2293; p = 2, 3; k perfect, not algebraically closed | same hypotheses, O any complete DVR flat over ℤ_p with perfect k; perfectly finite type ⇒ noetherian Jacobson ⇒ closed fibres constructible, closed specializations; \|X_η\| = preimage of open \|Y_η\| | holds at the stated generality | none |
| D7.1 via R0.22 | Spa(ℚ_p⟨T⟩) → Spa(ℚ_p⟨S⟩), S ↦ T², at S = p; cusp normalization at the cusp | degree 2, B = ℤ_p[√p] local so K(x)⁺ = B; cusp: degree 1, ι bijective, plus rings equal | R0.22 (i), (iii) give both inputs D7.1 used | none |
| D7.2 via R0.21 | Spa(ℚ_p,ℤ_p), n = 2; Spa(ℚ_p(√p)) → Spa(ℚ_p), n = 1; Spa(ℤ_p,ℤ_p) closed point | ℤ_p/p² both sides; ℤ_p[√p]/p ≅ 𝔽_p[t]/t² ≠ 𝔽_p (residue hypothesis needed); non-analytic point ℤ/p² vs 𝔽_p, excluded | holds on affinoid charts | C01 |
| Contract Checks line (1846) | Spa(ℚ_p,ℤ_p), n = 2, n = 0; unramified quadratic L/ℚ_p | ℤ_p/p² ≅ ℤ_p/p²; R0.21 requires n ≥ 1; [L:ℚ_p] = 2 | true | none |
| F0.11 sentence (1818) | Spf ℤ_p⟨T⟩, J = (p); Spf O_C; Spf ℤ_p[[T]] | Spec 𝔽_p[T]; Spec(O_C/𝔪_C) via √(ϖ); Spec 𝔽_p; A/√J = (A/J)_red | true | C02 (citations elsewhere) |
| Downstream sentence | GeometricSatakeAndFusionPartII §7.5 | its proof applies "the D11 tube-transfer criterion" along the surjective Iwahori-to-parahoric map with connected fibres (GS0 §0.40); *Needs:* `gap:connected-fibre-tube-transfer` | true | none |
| D9.1 headline (unchanged) | elaborated `exists_tate_specialization` | ∀ Tate `A`, pair `P`, ∃ sp with prime = {a : v(a) < 1}, surjective, spectral, closed | equals D9.1 | none |

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D7.1 | AdicSpacesPartII R0.22 | yes, end of Layer R0 at this head | yes: (i) finite completed residue extension; (iii) K(x)⁺ = B_𝔫, = image when ι bijective | finite morphisms of analytic adic spaces covers D7.1's spaces of locally finite type over Spa(K, K°) |
| D7.1 | AdicSpacesPartII R0.13 | yes | yes: *finite-morphism* | unchanged citation |
| D7.1 | AdicSpacesPartII R1.7 | yes (rigid–adic comparison) | yes | unchanged citation |
| D7.2 | AdicSpacesPartII R0.21 | yes, end of Layer R0 at this head | yes, (iv)–(v) with ϖ = p, for locally affinoid pre-adic spaces | applies to SW pre-adic spaces on charts: C01 |
| Exact supplier contracts | AdicSpacesPartIII F0.11 | yes, end of Layer F0 at this head | yes: reduction, independence, gluing, universal property | D9.7, D11.4 not updated: C02 |
| D11.21 | D9.8, D11.5, D11.11, D11.12, D11.14, D11.16 | yes (own sections) | yes: base change, tubes, richness permanence, π₀ bijection, π-adic X_η | internal |
| D11.21 | Mathlib `IsConnected.image` | yes, `Mathlib/Topology/Connected/Basic.lean` | yes | — |

- Record: the merge-base README and the head have the same 7 layers. No heading or item was removed or retitled, and one heading was added (D11.21, the next free id; "D11.21" occurs nowhere in the merge-base README). D11.21 is a `###` unit at the end of Layer D11c, like D11.20, and carries no record line. Its locator, GLE Lemma 5.26, p. 45, is already given by GeometricSatakeAndFusionPartII's contract and References. `Suggested.lean` is byte-identical to the merge base.
- Source locators checked against the text: 6. They are GLE Lemma 5.26 and proof (lines 2293–2297, printed p. 45), GLE Prop. 4.20 (line 1555), Prop. 4.54 (line 1876) and Lemma 4.55 with proof (lines 1881–1888, p. 38); SW20 the paragraph before Prop. 10.2.1 and Lemma 10.2.2 (lines 3112–3134, printed p. 77); SW20 Definitions 3.5.1–3.5.2 (lines 1158–1178).
- Library declarations opened at the pins (3) and cross-roadmap citations resolved at this head (8). The declarations are `TauCeti.PreAdicSpace` (`TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/Basic.lean`), `TauCeti.PreAdicSpace.isLocallyAffinoid` (`.../PreAdicSpace/LocallyAffinoid.lean`) and `IsConnected.image` (`Mathlib/Topology/Connected/Basic.lean`). The citations are AdicSpacesPartII R0.13, R0.18, R0.21, R0.22 and R1.7; AdicSpacesPartIII F0.11; and GeometricSatakeAndFusionPartII §7.5 with its contract for `gap:connected-fibre-tube-transfer`.
- Automatic checks: all passed. The only note concerns form (a bare `import Mathlib`) and is not raised. Dependency check: `depcheck: 30 roadmaps, 148 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on a copy of `Suggested.lean` with `#check @reductionSpectrum` and `#check @exists_tate_specialization`. The only warnings are for `sorry`, and both types equal the elaborated signatures and D9.1. There is no `variable` block, so no binder is lost. The file is unchanged, so the earlier one-tactic probe stands.
- Pull request text: the title and description agree with the head for this folder. They say: §D11.21 is added with the GeometricSatakeAndFusionPartII token kept; AdicSpacesPartII §§R0.21–R0.22 are cited; the F0.11 sentence is appended with the functor still requested; two gaps are left open with reasons; D11.21 is about tubes at closed points. There is no summary block.

Overlap check: read GeometricSatakeAndFusionPartII, DiamondSixOperations and DiamondsAndVStacks (all on main). The new object, D11.21's transfer of topological normality along surjections with connected reduction fibres, is stated nowhere else. GeometricSatakeAndFusionPartII requests it from this roadmap (§7.5, `gap:connected-fibre-tube-transfer`), so this roadmap owns it. Neither DiamondSixOperations nor DiamondsAndVStacks mentions kimberlites. No open pull request drops an id this README cites. The description orders this folder after #4355 and #4629.

Source independence: changed passages only; 5 passages compared with 2 sources (GLE, SW20): D11.21's theorem, π-adic clause, proof sketch and Checks against GLE lines 2293–2297, and D7.1/D7.2 against SW20 p. 77. None is shared: the longest common run is 4 words, "perfectly of finite type", a standard term. The largest share is GLE, with 47 of 76 locator paragraphs. The diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: D11 states the specialization and component theorems of Gleason (GLE, 2020) and of Anschütz–Gleason–Lourenço–Richarz (AGLR, 2022), used for π₀ of local Shimura varieties (Gleason–Lim–Xu, GLX, 2022). D11.21 is GLE Lemma 5.26, which GLE uses in its §5 proof of Theorem 5.1 (GLE line 2286). This rests on the README Summary and GLE.

## Not verifiable

- none in the changed passages (every source they cite is in the cache).

## Source issues

- **Gap** in GLE at Lemma 4.55, p. 38: the proof takes a closed point in the common image of two clopen sets, which needs every point of the locally noetherian reduction to specialize to a closed point; it should assume that, as it holds for perfectly finite-type reductions; affects the proof.

## For the human reviewers

- Licence: LOU17 (arXiv:1711.06903v1) and BHA17 (lecture notes on the author's page) are cited from open copies with no journal reference recorded (README, References); unchanged by this pull request.
- Scope: GLE, the source with the largest share of the locators and the source of the new D11.21, is cited as arXiv:2012.05483v4 only, without a journal reference.

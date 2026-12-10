# Review of DiamondsAndVStacksPartII (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 36 changed lines since `88b1f7a`. Checked were the new D11.21 against GLE Lemma 5.26 (statement, each step of the proof route, the three Checks recomputed), the repointing of D7.1 and D7.2 from two declared gaps to AdicSpacesPartII R0.22 and R0.21, the rewritten supplier contracts and contract Check, the appended consumer sentence, the elaboration of `Suggested.lean` and the dependency direction; there is no finding, so the folder is accepted. Four small corrections and two format notes remain, none blocking, and all were already raised on the previous head, which this folder's text equals: R0.21 is stated for Tau Ceti's locally affinoid pre-adic spaces and applies to D7.2 on affinoid charts, D9.7 and D11.4 still cite the gap for the reduction that AdicSpacesPartIII F0.11 now states, one Check of D11.21 mislabels a tube, and seven supplier gaps inherited from `main` stay declared. Nothing new is left for a human beyond the licence and scope notes below.

## C01 — R0.21 is stated for Tau Ceti's locally affinoid pre-adic spaces, not for the Scholze–Weinstein pre-adic spaces that D7.2 is about

A reader who checks D7.2 against its new citation finds a hypothesis that does not literally match. The contract (line 1810) says R0.21 "supplies, for any analytic pre-adic space X over Spa(ℚ_p,ℤ_p)" the identification `O⁺_(X,x)/pⁿ ≅ K(x)⁺/pⁿ`. R0.21 is stated for a locally affinoid pre-adic space in the sense of `TauCeti.PreAdicSpace.isLocallyAffinoid` (`TauCeti/AlgebraicGeometry/AdicSpace/PreAdicSpace/LocallyAffinoid.lean`), an object with a presheaf of topological rings. The pre-adic spaces of D7.2 and D7.3 are those of SW20 Definitions 3.5.1–3.5.2, objects with a sheaf of ind-topological rings locally of the form `Spa^ind(A, A⁺)`. The mathematics is unaffected: the stalk at x and the stalk valuation are computed on any affinoid chart Spa(A, A⁺) ∋ x, where the two structures have the same stalks, and morphisms are locally induced by maps of Huber pairs, so R0.21 (iv)–(v) on charts give what D7.2 uses.

The smallest repair: in the contract sentence, and if wished after "Compare stalks" in D7.2's proof sketch (line 83), add "applied on affinoid charts Spa(A, A⁺) of X, which are locally affinoid pre-adic spaces in R0.21's sense; stalks and the maps between them are computed on such charts".

## C02 — D9.7 and D11.4 still attribute the reduction to the gap, while the rewritten contract says AdicSpacesPartIII F0.11 states it

The sentence appended to the AdicSpacesPartIII contract (line 1818) says that F0.11 states the reduction of a formal scheme of finite ideal type and that the remaining contract "is for the rest: the fully faithful functor". That is true: F0.11 (i)–(iv) give `U_red = Spec(A/√J)`, its independence of J, the gluing, the universal property and functoriality. The two sections that use the reduction were not updated: D9.7 (line 750, *Needs:* line 764) and D11.4 (*Needs:* line 1335) cite only AdicSpacesPartIII F0.3/R2.3 with the gap token for a statement that uses `𝔛_red`. An implementer following those lines does not learn that the reduction is supplied.

Add "AdicSpacesPartIII F0.11" to the *Needs:* lines of D9.7 and D11.4, and in D9.7's sentence separate the two: the reduction uses F0.11; the fully faithful pre-adic comparison uses F0.3/R2.3 with the token.

## C03 — The first Check of D11.21 calls the tubes of D11.12's disc example closed discs; they are open discs

The Check (line 1720) reads "the closed-disc tubes of D11.12 give the single tube Spd ℚ_p". D11.12's own Check says that each tube of (Spd(ℤ_p⟨T⟩), closed disc) at a closed point is an open disc. In the computation the Check intends, the closed disc is the tube `D^⊚_(/Z)` over the whole reduction fibre Z = A¹; it is connected and maps onto Spd ℚ_p. Would "the open-disc tubes of D11.12 at closed points make (Spd(ℤ_p⟨T⟩), closed disc) topologically normal; the tube over the whole fibre is the closed disc, which maps onto the single tube Spd ℚ_p of Spd ℤ_p" say what is meant?

## C04 — Seven supplier gaps inherited from `main` stay declared

`gap:strict-henselization-g-ring`, `gap:mixed-characteristic-weak-normality`, `gap:finite-geometric-fibre-radiciality` and `gap:absolute-weak-normality-formal` (SchemeAndStackFoundations §§0.21, 0.26), `gap:completed-residue-fields-general-universal-homeomorphisms` and `gap:pseudorigid-jacobson-flatness` (AdicSpacesPartII R0.18, R0.9), and `gap:finite-ideal-formal-schemes` (AdicSpacesPartIII F0.3/R2.3, now narrowed to the functor) remain. The change introduces none and closes two others. The repair for each is unchanged: state it in its supplier as a new section at the end of the layer named, and cite it; or state it in this roadmap if it is special to it.

## N01 — The rewritten Dependencies line of Layer D7 (line 275) lists AdicSpacesPartII R0.13, R0.21, R0.22 and R1.7 but omits R0.18, which D7.1's residue-field paragraph (line 62) and D7.3's *Needs:* (line 103) cite.

## N02 — Untouched text: `README.md`, D11.15 (line 1656): the *Needs:* line omits D11.8, which the proof sketch invokes ("cJ by Huber's density theorem (D11.8)").

## Verified sound

**Earlier remarks.** The previous review, of an earlier head of this pull request, had no finding. This folder's text is the same as at that head, so its four small corrections and two format notes are not repaired; each was checked again against this head and is repeated above (C01–C04, N01, N02). Among the folders this change relies on, AdicSpacesPartII is unchanged since that head; AdicSpacesPartIII F0.11 changed only in the typography of its suggested names.

**Adversarial pass** (statement | instances | values on each side | result | change).

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| D11.21, general clause | identity of (Spd ℤ_p⟨T⟩, closed disc); G empty; Z_y empty | identity: Z_y = {y}, conclusion = hypothesis; G empty: no closed y, vacuous; Z_y = ∅ impossible: tube at y nonempty (rich, D11.9), \|D\| → \|E\| onto | holds | none |
| D11.21, proof step 1 | preimage of `E^⊚_(/y)` in D | D ×_E (Ĝ_(/y) ×_G E) = D ×_F (F ×_G Ĝ_(/y)) = D ×_F F̂_(/Z) = `D^⊚_(/Z)` by D9.8 (GLE Prop. 4.20, line 1555); open subsheaf, so onto `E^⊚_(/y)` | correct | none |
| D11.21, proof step 2 | (F̂_(/Z), `D^⊚_(/Z)`) at a closed x ∈ Z | Z closed: closed points of Z = closed points of \|F^red\| in Z, specializations stay in Z; tube = F̂_(/x) ×_F D = `D^⊚_(/x)`, connected; rich by GLE Prop. 4.54 (line 1876) | D11.14 applies; π₀(tube over Z) = π₀(Z) = 1 | none |
| D11.21, π-adic clause vs GLE Lemma 5.26 | GLE line 2293; k perfect not algebraically closed | X_η = X ×_Y Y_η, so \|X_η\| → \|Y_η\| onto; perfectly finite type ⇒ noetherian Jacobson ⇒ closed fibres constructible, closed specializations exist; geometrically connected ⇒ connected | follows from the general clause; hypotheses of the source kept | none |
| D11.21, Check 1 | Spd ℤ_p⟨T⟩ → Spd ℤ_p | Z = A¹ connected closed; tube over Z = closed disc, connected; image Spd ℚ_p, the one tube of Spd ℤ_p | true; tube mislabelled | C03 |
| D11.21, Check 2 | 𝔛 = Spf ℤ_p⟨x,y⟩/(x(x−p)), 𝔛′ = two copies of Spf ℤ_p⟨y⟩ | reductions A¹ ⊔ A¹ → A¹, fibre 2 points; source tubes open discs (connected); tube of 𝔛 at a closed point: x = 0 and x = p both have \|x\| < 1, 2 open discs | only fibre connectedness fails; conclusion fails | none |
| D11.21, Check 3 | component x = 0 → 𝔛 | reduction A¹ → A¹ bijective, fibres 1 point; generic fibre 1 disc → 2 discs, not onto; target tube 2 components | only surjectivity fails; conclusion fails | none |
| D7.1 via R0.22 | S ↦ T² on Spa ℚ_p⟨T⟩ at S = p; cusp normalization at the cusp | degree 2, B = ℤ_p[√p] local so `k(x)⁺^∧` = B; cusp: degree 1, ι bijective, valuation rings equal | R0.22 (i), (iii) give both inputs | none |
| D7.2 via R0.21 | Spa(ℚ_p,ℤ_p), n = 2; Spa(ℚ_p(√p)) → Spa(ℚ_p), n = 1 | ℤ_p/p² both sides; ℤ_p[√p]/p = 𝔽_p[t]/t² ≠ 𝔽_p, residue hypothesis needed | R0.21 (iv)–(v) with ϖ = p, on charts | C01 |
| Contract Check (line 1846) | n = 2, n = 0; unramified quadratic L/ℚ_p | ℤ_p/p² ≅ ℤ_p/p²; R0.21 requires n ≥ 1; [L:ℚ_p] = 2 by R0.22 (i) | true | none |
| F0.11 sentence (line 1818) | Spf ℤ_p⟨T⟩, J = (p); Spf ℤ_p[[T]], J = (p,T) | Spec 𝔽_p[T]; Spec 𝔽_p; A/√J = (A/J)_red | true | C02 (citations elsewhere) |
| Consumer sentence (line 1736) | GeometricSatakeAndFusionPartII §7.5 on main | its route applies "the D11 tube-transfer criterion" along the surjective Iwahori-to-parahoric map with connected fibres; its contract names GLE Lemma 5.26 | true | none |
| D9.1 headline (unchanged) | elaborated `exists_tate_specialization` | ∀ Tate A, pair P, ∃ sp with prime = {a : v(a) < 1}, surjective, spectral, closed | equals D9.1 | none |

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D7.1 | AdicSpacesPartII R0.22 | yes, last unit of Layer R0 at this head | yes: (i) finite completed residue extension; (iii) `k(x)⁺^∧ = B_𝔫`, equal to the image when ι is bijective | finite morphisms of analytic adic spaces, no residue-characteristic condition |
| D7.1 | AdicSpacesPartII R0.13 | yes | yes: *finite-morphism* | unchanged citation |
| D7.1 | AdicSpacesPartII R1.7 | yes | yes: rigid–adic comparison | unchanged citation |
| D7.2 | AdicSpacesPartII R0.21 | yes, at this head | yes, (iv)–(v) with ϖ = p, for locally affinoid pre-adic spaces | applies on charts: C01 |
| Exact supplier contracts | AdicSpacesPartIII F0.11 | yes, end of Layer F0 at this head | yes: reduction, independence of J, gluing, universal property | D9.7, D11.4 not updated: C02 |
| D11.21 | D9.8, D11.5, D11.11, D11.12, D11.14, D11.16 | yes (own sections) | yes: base change, tubes over constructible sets, richness of formal neighbourhoods, the definition, π₀ bijection, π-adic kimberlites | internal |
| D11.21 | Mathlib `IsConnected.image` | yes, `Mathlib/Topology/Connected/Basic.lean` | yes | — |

- Record: the merge-base README and the head have the same 7 layers; no heading or item is removed or retitled; one unit is added (D11.21, the next id after D11.20, at the end of Layer D11c before its Examples, with no record line). `Suggested.lean` is identical to the merge base.
- Seeded sample: none of its targets lies in a changed or affected passage. Source locators checked for the change: 5 (GLE Lemma 5.26 and proof, lines 2293–2297, printed p. 45; Prop. 4.20, line 1555; Prop. 4.54, line 1876; Lemma 4.55 and proof, lines 1881–1888, p. 38; SW20 Definitions 3.5.1–3.5.2, lines 1158–1178).
- Library declarations opened at the pins: 2 (`TauCeti.PreAdicSpace.isLocallyAffinoid`, `IsConnected.image`). Cross-roadmap citations resolved at this head or on main: 7 (AdicSpacesPartII R0.13, R0.18, R0.21, R0.22, R1.7; AdicSpacesPartIII F0.11; GeometricSatakeAndFusionPartII §7.5).
- Automatic checks: all passed; the one note is about the form of an import and is not raised. Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on a copy of `Suggested.lean` with `#check @reductionSpectrum` and `#check @exists_tate_specialization`: the only warning is the `sorry` of the theorem; both types agree with D9.1; there is no `variable` block, so no binder can be lost. The file is unchanged, so no padding probe was repeated.
- Pull request text: for this folder the title and description agree with the head (§D11.21 added for GeometricSatakeAndFusionPartII with its token kept there; §§R0.21, R0.22 cited; F0.11 "in part" with the functor still requested; two gaps left open with reasons). No other open pull request changes this folder; the conflicts reported with other pull requests lie in other folders.

Overlap check: read GeometricSatakeAndFusionPartII, DiamondSixOperations, DiamondsAndVStacks (all on main); the only shared object is the tube-transfer statement D11.21, which GeometricSatakeAndFusionPartII requests from this roadmap, so this roadmap owns it; nothing else shared.

Source independence: changed passages only; 4 passages (D11.21's theorem, its π-adic clause, its proof sketch, and D11.14's statement as D11.21 uses it) compared with 1 source (GLE Lemma 5.26 and proof, Lemma 4.55), none shared: the longest common run is "perfectly of finite type", a standard term; largest share GLE, 47 of 76 locator paragraphs; the diff adds, removes and reorders no layer, so the contents were not compared.

Research link: Layer D11 states the specialization and component theorems of Gleason (GLE, 2020) and Anschütz–Gleason–Lourenço–Richarz (AGLR, 2022), used for connected components of local Shimura varieties by Gleason–Lim–Xu (GLX, 2022); D11.21 is GLE Lemma 5.26, used in GLE's proof for B_dR⁺-Grassmannians. Rests on the README Summary and GLE §5.

## Not verifiable

- none in the changed passages: every source they cite was read.

## Source issues

- **Gap** in GLE at Lemma 4.55, p. 38: the proof chooses a closed point in the common image of two clopen sets, which needs every point of the reduction to specialize to a closed point; it should assume that, as holds for perfectly finite-type reductions; affects the proof.

## For the human reviewers

- Licence: LOU17 (arXiv:1711.06903) and BHA17 (lecture notes on the author's page) are cited from open copies with no journal reference recorded (`README.md`, References); unchanged by this pull request.
- Scope: GLE, the source with the largest share of the locators (47 of 76) and of the new D11.21, is cited as an arXiv preprint (2012.05483) without a journal reference.

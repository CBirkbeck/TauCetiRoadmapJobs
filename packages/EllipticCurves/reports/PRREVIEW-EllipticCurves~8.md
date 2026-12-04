# Review of EllipticCurves (pull request #2483 at 24f952d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2924 changed lines since `7ec8279`. Every statement, Check, citation and Lean declaration the change adds or alters was read and recomputed (the Weil-pairing orientation over `𝔽₆₄`, the canonical-height and period values, the Nagell–Lutz identity, the point counts and twists), the cited Tau Ceti and Mathlib declarations were opened at the pins, and the README at the merge base was compared with the head layer by layer and item by item: no layer or item is removed and no id changes subject. No finding; two small corrections (three pointers to an opening passage the head no longer has, and the description not saying that passage was replaced) and one format note on untouched text, none blocking. A licence question and the unreadable main source are left to the human reviewers.

## C01 — Three sentences point to an opening passage that the head replaced by the Summary

A reader who follows them finds nothing. In Conventions (line 101) an isogeny "is the structure above: a `pullback : CoordinatePullback W₁ W₂` together with `mapsInfinity`"; in Layer 1 (line 324) the isogeny type is "The structure of the foundations section"; in the provenance entry for Layers 0–1 (line 2375) the equivalence `MapsInfinity ⟺ φ(O₁) = O₂` "is hypothesis-free (foundations above)". The README on `main` opened with a passage that defined `CoordinatePullback`, `MapsInfinity` and `Isogeny` in a Lean block and argued the equivalence; the head opens with a Summary that gives the definition in words, and no section is called foundations. `CoordinatePullback` is now used in Conventions without being defined anywhere in the README.

The smallest change: in Conventions, write the definition out in place of "the structure above" (an `F`-algebra map `W₂.CoordinateRing →ₐ[F] W₁.FunctionField`, called `CoordinatePullback W₁ W₂`, such that every element of `W₁.CoordinateRing` is integral over its image), and let the other two sentences point to §Conventions.

## C02 — The description does not say that the README's opening exposition was replaced

The description says the README "opens with a summary" and lists, under what the roadmap keeps, "the function-field foundation". The design is kept, but the opening text of `main` is not: the paragraph "The function field is the foundation", its Lean block for `CoordinatePullback`, `MapsInfinity` and `Isogeny`, the argument that `MapsInfinity` is exactly `φ(O₁) = O₂` on every Weierstrass cubic, and the six bullets "Why this is the right foundation" are gone, their statements carried by the Summary, Conventions and Layer 1. The scope section and the supplier contracts also now stand after the layers. A sentence such as the following would be right: "The opening exposition of the function-field foundation, with its Lean block for the isogeny structure, is replaced by a prose summary; the definition is stated in Conventions and Layer 1. Scope and ownership and the supplier contracts now follow the layers."

## N01 — Untouched text: `README.md`, Layer 1, the hom-group item (line 439)

The trace of `y² = x³ − x` over `𝔽₃` is written `a₃ = 0`, against the rule of Layer 3's Examples that the trace is `a_q`, "never `a₃`, which is a Weierstrass coefficient". The sentence happens to be true in both readings; `a_3`, as in Layer 3, would remove the ambiguity. For a separate pull request.

## Previous findings

The previous review (of `2af7515`) had no finding. The three findings of the review before it stay repaired at this head: the uniformisation headline is stated (`Suggested.lean` line 44, `README.md` lines 1037–1039); split multiplicative reduction of `E_q` is claimed only "when the valuation ring of `K` is a discrete valuation ring" (lines 1049–1051); Layer 4's Dependencies (lines 1083–1085) name no Layer 5 statement.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `sq_dvd_four_mul_cube_add_of_isOfFinAddOrder` (Layer 6) | identity on 50 random `(x, A, B)`; `y² = x³ + 1`; singular `y² = x³ − 3x − 2` | identity holds; torsion `(2, ±3), (0, ±1), (−1, 0)`: `9 ∣ 27`, `1 ∣ 27`; singular: order-3 point `(3, 4)`, `4A³ + 27B² = 0` | true; no `Δ ≠ 0` needed | none |
| Discriminant form weaker by `16` (lines 1587–1590) | `(shortCurve A B).Δ` elaborated; pin `lutz_nagell` | `Δ = −16(4A³ + 27B²)` closes by `simp; ring`; pin concludes `y₀² ∣ (shortCurve A B).Δ`; on `x³ + 1`, `y² ∣ 432` admits `y = 2, 4, 6, 12` | README right; target not at the pin | none |
| `tateUniformization_bijective_and_map_mul` (Layer 4) | pin search for additivity, surjectivity; `simp`, `exact?` | pin has map, injectivity, equivariance only; neither tactic closes | open headline, not padding | none |
| Tate-curve Checks (lines 1058–1063) | `s₃ = q + 9q²`, `s₅ = q + 33q²` | `a₄ = −5q − 45q²`; `(5 + 7)/12 = 1`, `(45 + 231)/12 = 23`, `a₆ = −q − 23q²`; `c₄ = 1 − 48a₄ = 1 + 240s₃` | true | none |
| `LFunction_eq_of_isogeny` (Layer 7) | Mathlib `localPolynomial` at the pin; `simp`, `rfl`, `exact?` | factor `1 − aT + qT²`, `1 − T`, `1 + T`, `1` by reduction type of the minimal model; no tactic closes | statement matches README; open | none |
| `bsdQuotient_eq_of_isogeny` and the 11.a Example (lines 1776–1780) | periods by numerical integration; 11.a2, 11.a3 | `Ω = 1.26921`, `6.34605`; `1.26921·5/25 = 6.34605/25 = 0.25384`; period-free `1/5 ≠ 1/25` | consistent with Cassels | none |
| Period Checks (lines 1734–1739) | `y² = x³ − x`, 37.a1, `[0, 0, 8, −16, 0]` | `5.24412` (two components of `2.62206`); `5.98692`; `2.99346` | true | none |
| Weil-pairing orientation (lines 690–693) | `y² + y = x³` over `𝔽₆₄`, `g_T = n/ψ₃`, `n ∈ L(9(O))` vanishing on `T′ + E[3]` | `e₃((0,0),(1,ω)) = ω` for both choices of `ω`, independent of the base point | true | none |
| Canonical-height Checks (lines 1564–1569) | 37.a1, `P = (0, 0)`; pin `canonicalHeight` | `h(2ⁿP)/4ⁿ = 0.0503, 0.05110, 0.05111` at `n = 3, 4, 8`; `h(80P)/80² = 0.05110`; pin: `limUnder` of `h(2ⁿP)/4ⁿ` | true; normalisation as the pin | none |
| Supersingularity over `K̄` (lines 775–829) | `y² + xy = x³ + t` over `𝔽₂(t)`; pin `IsSupersingular`; `ℚ`, `p = 2` | `Δ = t`, `j = 1/t`; 2-torsion `(0, √t)` inseparable; pin: torsion over `AlgebraicClosure K`, any `p : ℕ`; over `ℚ` 2-torsion is `(ℤ/2)²` | definition, warning and negative control true | none |
| Frobenius-trace Checks (lines 767–773) | `𝔽₃`, `𝔽₅`, `𝔽₂`; node, nonsplit node, cusp over `𝔽₅` | counts `4, 4`; `1` and `5` (traces `2`, `−2`); `5, 7, 6` (traces `1, −1, 0`; nonsingular only: `2, 0, 1`) | true | none |
| Rationality of the singular point (lines 751–758) | `y² = x³ + t` over `𝔽₃(t)`; lines through `[0:1:0]` | partials vanish at `y = 0`, `x³ = −t`; a linear factor must be `z` or `x − cz`, neither divides | true; perfectness needed | none |
| Zeta Checks (lines 877–883) | `y² = x³ − x` over `𝔽₃`, `a = 0` | `t₂ = −6`, `#E(𝔽₉) = 16`; `t₀ = 0` gives `10`; `T ↦ 1/(qT)` scales both sides by `1/(qT²)` | true | none |
| Layer 0–1 Checks (lines 188–633) | `x∘[2]` on `x³ − x`, `x³ + 1`; `τ_Q` with `Q = (0, 1)`; Vélu on `x³ − x`, `x³ − 2` | `(x² + 1)²/(4(x³ − x))`; `0` at `(2, 3)`; `−1`, `2` at `(2, 3)`; `Y² = X³ + 4X`; `t = 0`, `w = 18`, `x³ − 128` | true | none |
| Layer 4, 4.5a, 4.5b Checks | 37.a1 multiples; 11.a2 at `11`; Kraus at `(48, −216)` | `5P = (1/4, −5/8)`, `7P = (−5/9, 8/27)`; node `(5, 5)`, slopes² `= 3 = 5²`; `W₀ = [0,0,0,−1,1/4]`, transform `y² + y = x³ − x` | true | none |
| Layer 5 Checks (lines 1479–1507) | `x³ − 2` and `x³ + 2` mod `7`; `x³ − x` twisted by `ℚ(i)` | `7` and `9` points, traces `1`, `−1`; `x ↦ −x` returns `y² = x³ − x` | true | none |
| Layer 8 Checks and Example | 37.a1 short model; abc triple; integral points `|x| ≤ 2000` | `(−1296, 11664) → (−16, 16)`, height `16384`, `Δ = 2¹²·37`; `(64, −27, 37)`, `0.770` against `2.15`; ten points at `x = −1, 0, 1, 2, 6` | true | none |
| Hasse bound "against the degree form" (lines 848–850) | pin `HasseBound.lean` | proof uses `deg(rπ − s) = qr² − a_q rs + s²` at `(a_q, 2q)` | true | none |
| Already in Tau Ceti (sample) | 76 names, each in its stated file at the pin | all found; every listed directory exists | names and files correct | none |
| No schemes, Out of scope, Complex uniformisation (sample) | the two mathlib pull requests; base text | #25983 "define the affine scheme associated to an elliptic curve", open; #35151 "group scheme structure on Weierstrass curve", open draft; text equal to `main` except the Cassels clause | as stated | none |
| Pinned sources (sample) | five revisions looked up | `bc2fe8ff7396` (FLT, "Quadratic twist to split multiplicative reduction"), `66889eada51a` (Stoll), `9fec8eba7652`, `513e83879e2f`, `50d5f9d37387` (AINTLIB) all exist | resolve | none |

Downstream use: classical Nagell–Lutz, 4 clauses: `A B : ℤ` → binders; short model → Tau Ceti `WeierstrassCurve.shortCurve`; nonzero rational torsion point → Mathlib `Affine.Point.some`, `IsOfFinAddOrder`; conclusion → integers and `4A³ + 27B²`.
Downstream use: Cassels' theorem, 4 clauses: `E₁ E₂` elliptic over `ℚ` → Mathlib; finite `Ш` → Tau Ceti `WeierstrassCurve.sha`; isogeny → `TauCeti.Isogeny`; quotient → `WeierstrassCurve.bsdQuotient` (period `minimalRealPeriod`).
Downstream use: Tate's uniformisation, 3 clauses: complete non-archimedean `K` → `NormedField`, `CompleteSpace`, `IsUltrametricDist`; `q : Kˣ`, `‖q‖ < 1` → binders; the map → `TauCeti.tateUniformization`.

- Source locators checked against a text: 7 (Sutherland18783 lines 14–16, 48, 56–59; MilneADT lines 3624–3635, 3666–3668; BHKSSW lines 53–55, 230–234).
- Library declarations opened at the pin: Tau Ceti `DivisionPolynomial/ShortNagellLutz.lean:151`, `Supersingular.lean:86`, `CanonicalHeight/Basic.lean:119, 161`, `CanonicalHeight/Limit.lean:71`, `HasseBound.lean:44`, `Denominator.lean:136`, `Affine/Point/TorsionReduction.lean:238`, `TateCurve/Injectivity.lean:201`, `BirchSwinnertonDyer/Quotient.lean:83`, `GaloisCohomology/Selmer/Finite.lean:57`, `QuadraticTwist/Basic.lean:824`; Mathlib `EllipticCurve/LFunction.lean:42, 79`, `NumberTheory/Height/EllipticCurve.lean:70, 80, 111, 118`, `RingTheory/DedekindDomain/SelmerGroup.lean:39`.
- Cross-roadmap citations resolved: AlgebraicCurves Layers 0, 6, 10 and ProfiniteCohomology Layers 2, 3, 4, 10 on main; the 26 roadmaps of §Downstream consumers exist on main and cite this roadmap; the five layer anchors other roadmaps link to are unchanged.
- The record: 12 layers at the merge base, 12 at the head; of the base's layer text every item is present at the head, rewritten in place or moved under its layer's Examples.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed. `lake env lean` on `Suggested.lean`: four `sorry` warnings (lines 44, 66, 85, 98), nothing else; the four elaborated types compared with their README statements: equal, no binder lost.
- One-tactic probes (`simp`, `rfl`, `exact?`) close none of the four declarations; no file outside the folder changes.
- Pull-request text against the head: title, summary block and prose agree with the head except as C02 says.

Overlap check: read HeightsRationalPointsAndObstructions, RationalTwoTorsionTwoConverse, AbelianVarietiesOverFiniteFields, CyclicCoverDescent (open, by search for the four headline objects), EllipticCurvePeriodsAndModularParametrizations, HyperellipticCurves, EffectiveDiophantineMethods (main); Nagell–Lutz, Cassels' theorem, the Tate uniformisation and the isogeny invariance of the `L`-function: this roadmap owns, the others cite its layers; places and the fundamental identity: AlgebraicCurves owns; nothing owned twice.

Source independence: changed passages only: 12 passages compared with 3 sources (Sutherland18783, MilneADT, BHKSSW), none shared beyond formulas; largest share AEC, about 51 of 70 locators, text not read; no layer added, removed or reordered, so the contents were not compared.

Research link: `Suggested.lean` states Tate's uniformisation over a complete non-archimedean field (Tate 1995; Roquette 1970), Cassels' isogeny invariance of the Birch–Swinnerton-Dyer quotient (Cassels 1965; Milne 2006) and the classical Nagell–Lutz bound; Layer 8 follows Balakrishnan–Ho–Kaplan–Spicer–Stein–Weigandt (2016). Rests on MilneADT I.7.1, I.7.3, BHKSSW §§1, 2.1 and the README's references.

## Not verifiable

- AEC and ATAEC (Silverman), cited by most locators: not in the sources cache; their numbers were not checked.
- Tate 1995 and Roquette 1970: not in the cache; that the uniformisation is onto over a field that is not discretely valued rests on the README's attribution.
- Stichtenoth, Katz–Mazur, Kraus 1989, Cassels 1965, Rubin, Saito, Vélu: not in the cache; their passages are unchanged from `main`.
- The LMFDB labels and Kodaira types of Layer 4's Examples, and the `ℚ(√65)` curve of Layer 4.5a's Examples: not recomputed; unchanged from `main` apart from their place.
- Whether the five pinned revisions lie on the branches the provenance names was not checked; each revision exists.

## Source issues

- none

## For the human reviewers

- Scope: the layer headings of Layers 1 to 7, and two section comments of `Suggested.lean`, carry AEC chapter numbers; the titles name the mathematics, the headings are those of `main`, and other roadmaps link to five of them.
- Licence: the provenance section (`README.md`, entry for Layers 0–1) takes the `Isogeny` definition from D. Angdinata's unpublished shared files, with no public revision or stated licence; the same structure is in the pinned Tau Ceti (`Isogeny/Basic.lean`).
- Not tested: AEC holds about 51 of 70 locators and could not be read; the wording and contents comparisons were not made against its text.

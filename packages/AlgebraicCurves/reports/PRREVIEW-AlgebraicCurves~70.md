# Review of AlgebraicCurves (pull request #5304 at 82c775f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 208 changed lines since `88b1f7a`. The change adds three supplier units (§10.7, §12F, §12G) and fourteen list lines; I recomputed every statement and Check in them, opened every cited library declaration at the pins, and resolved the new supplier citation and the three consumer lines. The previous review's one finding is repaired (§10.7 now cites the pinned primality theorem instead of planning it again), and so are its two remarks on the description and its format note. No finding remains. There are two small corrections, both about untouched text and for a separate pull request, and one format note; none blocks. Nothing is left for a human to decide.

## C01 — Untouched text: §8.7 (line 1272) names a Tau Ceti declaration that the pin does not have

§8.7 lists `TauCeti.Place.ramificationGroup_eq_isLocalRing_ramificationGroup` among the ingredients of Hilbert's different formula, so a reader who searches for it finds nothing. No declaration of that name exists in the pinned Tau Ceti or Mathlib. At the pin the identification is `TauCeti.Place.ramificationGroup_def` (used in `TauCeti/FieldTheory/FunctionField/Different/Hilbert.lean` and `Place/Extension/TameInertia.lean`); naming that declaration would fix the line. The change does not touch or affect §8.7, so this belongs in a separate pull request.

## C02 — Untouched text: the Summary (line 5) and the scope section (line 2467) say the roadmap follows Stichtenoth

"studies curves through these fields, following Stichtenoth" (line 5) and "function-field-first, following Stichtenoth" (line 2467) describe the roadmap as following a source, which the project's principles ask a roadmap not to say of itself. Dropping the two words "following Stichtenoth" in each place says the same mathematics, and Stichtenoth stays cited at each claim. This belongs in a separate pull request.

## N01 — The consumer line for FunctionFieldArithmeticPartII names §6.7 only

The line at 2448 says FunctionFieldArithmeticPartII §6.7 consumes 12F; at this head the proof route of its §6.5 uses §12F's lattice dictionary as well. The line would be complete as "§§6.5, 6.7".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §10.7 premise: `G` cubic, `G(p)=0` | cube-sum datum, `6n≠0` | `G_W(M·X)=81n²(X₀−X₁)²(X₀+X₁)+27n²(X₀+X₁)³−216n³X₂³=108n²(X₀³+X₁³−2nX₂³)`; `G_W(0,1,0)=0` | holds | none |
| §10.7 item 1: `(G_W)` prime, now cited | any `W` over a domain | pinned `WeierstrassCurve.Projective.prime_polynomial [IsDomain R] : Prime W'.polynomial`; polynomial is `Y²Z+a₁XYZ+a₃YZ²−(X³+a₂X²Z+a₄XZ²+a₆Z³)`, the text's `G_W` | previous finding repaired | none |
| §10.7 item 1: `G ∤ X₂` | cubic `G` | pinned `not_dvd_X` needs homogeneous degree `≥ 2`, no zero divisors; `3 ≥ 2` | holds | none |
| §10.7 item 2: points at infinity | `X₂=0` | `G_W(X₀,X₁,0)=−X₀³`, so only `O=(0:1:0)` | holds | none |
| §10.7 item 3 / Check 2 | `n=1`, `p=(1,−1,0)`, `q=(1,1,1)` | `M·p=(0,18,0)∼O`; `M·q=(6,0,2)∼(3,0)`; `0²=27−27` on `Y²=X³−27` | holds | none |
| §10.7 Check 1 | `6n≠0` | `det M=6n·(9n+9n)=108n²`; `Δ=−432·(27n²)²=−2⁴3⁹n⁴`; `−X₀/X₁↦−6nX₂/(9n(X₀−X₁))=−2X₂/(3(X₀−X₁))` | holds | none |
| §10.7 Check 3 | `n=0` | `M` has two zero rows, `G_W(M·X)=0`, so `c=0` | excluded by hypotheses | none |
| §12F (i)–(ii): sign | `ℙ¹`, `a=t` at `0`; `a=π_x⁻¹` | `a_xÔ_x=π^{ord a_x}Ô_x=Λ(D)` with `−D(x)=ord a_x`, `D=−E(a)`; `t↦𝒪(−[0])`, degree `−1`; `π_x⁻¹↦𝒪(x)` | holds | none |
| §12F (iv): weighted degree | `ℙ¹_ℝ`, `x: t²+1=0`, `a=(t²+1)⁻¹` | `−E(a)=[x]`, degree `[κ(x):ℝ]=2`; pinned theorem needs `coheight ≤ 1` and finite-dimensional `H¹(𝒪)`, both supplied | holds | none |
| §12F (iii), Check 3 | diagonal idele `f=t` | `div t=[0]−[∞]≠0`; bundle `≅𝒪` of degree `0`, framed class differs from `(𝒪,ι₀)` | holds | none |
| §12G (i) | doubled-origin line, `B=𝔾_m` | two extensions (one through each origin); pinned `homOfFunctionField` asks universally closed, locally of finite type, separated, as the text does | holds; Check correct | none |
| §12G (ii) Check | `g=[(S⁴−T⁴)T²:S²(S⁴−T⁴):T⁶]` | `Y²Z=s⁴(s⁴−1)²=X²(X+Z)`; `T=0⇒Y=S⁶≠0`; `Y/X=s²`, so `h=[S²:T²]`, degree `2` | holds | none |
| §12G (ii): pinned hypotheses | image theorem | `isCurveOver_image_of_not_subsingleton` needs target separated and locally of finite type, image not a subsingleton: as stated | holds | none |
| §12G (iii) | nodal cubic vs `ℙ¹` | normalization genus `0` for both; `dim H¹(𝒪)` of the nodal cubic `=(3−1)(3−2)/2=1`; `isoOfFunctionFieldAlgEquiv` needs proper and valuation-ring stalks | holds | none |
| Headlines (`Suggested.lean`, unchanged) | elaboration | two theorems; only the `sorry` warnings at lines 80 and 104 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §12G (prerequisites, (ii), *Needs:*) | SchemeAndStackFoundations §4.13 | yes, on main | yes: for an integral, locally Noetherian scheme of dimension ≤ 1, the normalization in the function field is regular and a modification | SchemeAndStackFoundations names AlgebraicCurves as later, not as an input: no cycle |
| Layer 12 Dependencies (line 2426) | SchemeAndStackFoundations §4.13 | yes | yes | true list line |
| supplier table row (line 2539) | SchemeAndStackFoundations §4.13 | yes | yes | true list line |
| `### From TauCetiRoadmap.SchemeAndStackFoundations` (lines 2674–2678) | SchemeAndStackFoundations §4.13 | yes | yes | true list line |

- Previous review's remarks: R01 repaired (line 1740 reads "`(G_W)` is prime by Tau Ceti `WeierstrassCurve.Projective.prime_polynomial`", and the *Needs:* line names it); C01 repaired (the description's notes now say that §12G cites SchemeAndStackFoundations §4.13 and that AlgebraicCurves gains the supplier subsection); C02 repaired (the description gives "this pull request → #4355" for this folder and the rule for the others); N01 repaired (prerequisites of §12G read "12A–12C, 12E"); its C03 and C04 lie in untouched text and are C01 and C02 above.
- Downstream use: CMRankZeroConverse §6.2 (main; it still declares the need as a gap, which the description says is kept until its consumer is edited), 4 clauses: plane cubic → §10.7 premise; isomorphism `k(W)→k(G)` → `σ_M`; places at `O` and `p` matched → item 2; pointed isomorphism → item 3 with the two pinned equivalences. §10.7 holds over every field, which contains the characteristic-zero case asked for.
- Downstream use: FunctionFieldArithmeticPartII §§6.5, 6.7 at this head, 3 clauses: lattice `a_xÔ_x` of `𝒪_X(−E(a))` → §12F (i)–(ii); framed equivalence → (iii); sign and weighted degree → (ii), (iv).
- Downstream use: GeometricFreyMazur §§6.2, 6.4, 9.1, 9.8, 10.2–10.4 at this head (each cites §12G in its *Needs:* line), 3 clauses: extension → (i); factorization through the normalized image → (ii); equal normalization genera → (iii).
- Library declarations opened at the pin: every Tau Ceti name of the three *Needs:* lines exists, and so do the five Mathlib names (files `EllipticCurve/Projective/Prime.lean`, `EllipticCurve/Affine/FunctionField/{PointPlace,Divisor/Class}.lean`, `RingTheory/MvPolynomial/Homogeneous/Basic.lean`, `FieldTheory/FunctionField/Idele/Basic.lean`, `Place/Completion/Basic.lean`, `Scheme/Place/Proper.lean`, `WeilDivisor/Scheme/{Germ,Picard,EulerCharacteristic}.lean`, `Birational/{AlgHom,RationalMap/ValuationRing}.lean`, `Curves/{Basic,Image,Morphism,Normalization,Genus/Normalization}.lean`); hypotheses read for nine of them.
- Overlap check: read CanonicalModelsAndGonality, GlobalFields, JacobianChallenge; nothing shared beyond what they cite (CanonicalModelsAndGonality consumes Layer 12; GlobalFields owns ideles of global fields only; JacobianChallenge supplies 12E). The ids `10.7`, `12F`, `12G` are added by no other open pull request, and no open pull request or roadmap on main states their content.
- Automatic checks: all passed (the bare `import Mathlib` is a note about form). Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`, no UPWARD or CYCLE line. The folder's change is 208 inserted lines in `README.md`, none removed; no layer or item of the README at the merge base is removed or retitled; the other changes of the pull request are README files of the folders it names.
- Seeded sample: none of the fifteen targets lies in the changed or affected text. The added units carry no source locator and derive from the sections and declarations their *Needs:* lines name; the derivations were followed as in the table.

Source independence: changed passages only; 2 passages compared with 1 source (Fulton2008: §10.7's definition of `k(H)` and `𝒪_{H,q}` against §4.2, Fulton2008 lines 1906–1911; §12G (iii) against Chapter 6, Proposition 12, Fulton2008 line 3073), none shared beyond forced formulas; largest share Stichtenoth2009, 53 of about 110 source mentions, uncertified and not read; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 11's finiteness of `Aut(F/k)` is Rosenlicht (1955), with scheme form in Deligne–Mumford (1969); the added §12F is the idele–line-bundle dictionary FunctionFieldArithmeticPartII §6.7 uses for its idele gluing of root lines. Rests on the README's summary, references and downstream consumers, and on FunctionFieldArithmeticPartII §6.7.

## Not verifiable

- Stichtenoth2009 locators of §0.3, on which §10.7 relies: the source is uncertified (paywalled), cited by locator and not read.
- The fifteen seeded targets are untouched and unaffected by the change, so they are outside this review.

## Source issues

- none

## For the human reviewers

- none

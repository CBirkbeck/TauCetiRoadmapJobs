# Review of PadicFamilies (pull request #4458 at 14ff4c5)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 43 changed lines since `e13c39f`. The new §0.18 (dyadic ordinary control), the dyadic paragraphs added to §§4.1, 4.2 and 4.6, the scope paragraph and the docstring edit were checked statement by statement, with the locators of §§4.2 and 4.6 read in the sources. One finding: the parity relation of §0.18 is false for the dyadic character whenever the tame nebentypus is odd, and the text does not say which character `ε` is. There are three small corrections and one format note, none blocking; one question on scope is left for the human reviewers.

## R01 (P2) — The parity relation `ε(−1)=(−1)^k` of §0.18 fails for the 2-part of the nebentypus when the tame character is odd

In the second paragraph of §0.18 (README line 961) the control theorem is to "retain the full weight/diamond character and the classical parity relation `ε(−1)=(−1)^k`", and the same `ε` then fixes the level through `condExponent₂ ε`. In §0.17 `ε` is the wild character and the tame part is carried separately; read the same way here, as a finite-order character of `ℤ₂ˣ` (the arithmetic points of `Λ₂^full=𝒪[[ℤ₂ˣ]]`), the relation is false, and an implementer who imposes it discards classical ordinary forms that the control theorem must see.

The classical relation is for the whole nebentypus `ψ·ε₂` of level `N₀2^r`: `ψ(−1)ε₂(−1)=(−1)^k`, with `ψ` the character modulo `N₀`. Instance: `η(z)³η(7z)³ = q − 3q² + 5q⁴ − 7q⁷ + …` spans `S₃(Γ₀(7), χ₋₇)`; `a₂=−3` is a 2-adic unit, so its 2-stabilisation is an ordinary cusp form of weight 3 in the tower with `N₀=7`. Its 2-part character is trivial, so `ε₂(−1)=1`, while `(−1)^k=−1`; here `ψ(−1)=χ₋₇(−1)=−1` supplies the sign. With `N₀=1` the two readings agree, which is why the slip is invisible there.

Smallest change: say that `ε` is the finite-order character of `ℤ₂ˣ` and write the relation with the tame character, `ψ(−1)ε(−1)=(−1)^k` (or state it for the full nebentypus and write `condExponent₂` of its 2-part). The level-7 form above would serve as a Check that tells the two apart.

## C01 — §4.6 now says "For odd `p`", but the cited theorem stands under `p ≥ 5`

The opening of §4.6 (line 2470) was changed to "For odd `p`, let `M` be an unramified profinite …" and cites KLZ, Theorem 8.2.3, p. 42. In that paper the theorem falls under the standing assumption made at the start of §7.2, that `p ≥ 5` for the remainder of the paper (the assumption is introduced for the Ohta control input there). So at `p=3` the locator does not cover the statement as written. The local proof cited (Fontaine's isomorphism and the `1−φ` sequence on `D(M)[[π]]`) does not visibly use the global assumption; one clause saying that the statement at `p=3` is obtained by the same local argument, not from the theorem as its source states it, would make the citation exact.

## C02 — The description does not say that §4.6's existing statement is narrowed to odd primes

The description lists the additions to this roadmap ("the new §0.18 dyadic ordinary-control supplier and its §§4.1–4.2, 4.6 extensions") but not the one change to a statement already on `main`: the regulator theorem of §4.6, previously stated with no restriction on `p`, now begins "For odd `p`". A reader of the description should know. Suggested sentence: "PadicFamilies §4.6's existing regulator statement is now restricted to odd `p`; the case `p=2` is the new dyadic regulator comparison in the same section."

## C03 — Another open revision changes the same lines of §§4.1–4.2, and no order is stated

Pull request #3027 rewrites the dependency lines that close §4.1 and §4.2 (it drops "ModularCurves §5.1a; ModularCurvesPartII §§13.2, 13.4" from both), and this pull request edits the same two lines (README lines 2357 and 2383) to add §0.18. The two heads conflict in `TauCetiRoadmap/PadicFamilies/README.md`. The description names #4371 only. Say which of the two is rebased on the other; the merged lines should carry both the §0.18 references and whatever #3027 settles for the modular-curve citations.

## N01 — The third Check of §0.18 would test more with a named ordinary example

The Check names a non-ordinary curve (11a1, `a₂=−2`) but leaves the ordinary case generic ("a normalized weight-two eigenform with odd `a₂`"). A named instance would let the level-`2N₀` and level-`4N₀` comparisons be computed: for 15a1, `a₂=−1`, so `N₀=15` works.

## Questions for the author

- §0.18 states that "the rational specialization is an isomorphism" at `p=2` and says that the odd-prime sources of §0.17 do not prove it; no locator is given. Is there a published statement of ordinary control at `p=2` (for the `1+4ℤ₂` tower, after inverting 2) that could be cited for the rational part, leaving only the integral error terms as new? I know of treatments of Hida's control theorem at `p=2` in the literature but opened none of them, so I do not ask for a specific citation.
- In the dyadic paragraph of §4.2, "verify the same unramified quotient" appears to refer to the covariant Tate convention, whereas the section's statement has the unramified `α̃`-line as the submodule `F⁺T` in the cohomological convention. Is the covariant convention meant? I could not decide from the text.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.18: `ℤ₂ˣ={±1}×(1+4ℤ₂)`, `Λ₂^full=Λ₂[{±1}]` | units mod 8: 1,3,5,7 | 3=−5, 7=−1; `1+4ℤ₂` torsion-free, index 2 | true | none |
| §0.18: parity `ε(−1)=(−1)^k` | `N₀=1`; `N₀=7`, `k=3`, `η(z)³η(7z)³` | `N₀=1`: holds. `N₀=7`: `ε₂(−1)=1`, `(−1)³=−1`, `ψ(−1)=−1`, `a₂=−3` unit | false for the 2-part | R01 |
| §0.18: level `r≥max(2,cond)` and minimal `max(1,cond)` | cond exponents 0, 2, 3 | minimal `r`=1, 2, 3; tower `r`=2, 2, 3; smaller only for cond 0 | consistent | none |
| §0.18: control after inverting 2, finite projective over `Λ₂[1/2]` | `𝒪[[X]][1/2]` | a principal ideal domain; f.g. torsion-free ⇒ free | consistent with the integral claim | none |
| §0.18 Check 1 | `−1 mod 4`; conductor 8 | `−1≡3 mod 4`, not in `1+4ℤ₂`; conductor 8 needs `8∣level` | true | none |
| §0.18 Check 2 (swap lattice) | `L=𝒪²`, `c(a,b)=(b,a)` | `L⁺⊕L⁻={(a,b): a≡b mod 2}`; quotient `𝒪/2𝒪`; index 2 for `𝒪=ℤ₂` | true | none |
| §0.18 Check 3 | 11a1; 15a1 | 11a1: `a₂=−2`, slope 1, not ordinary; 15a1: `a₂=−1` unit | true | N01 |
| §0.18 Check 4 | `ℚ(μ₂)`, `ℚ(μ₄)`, `ℚ(μ₈)` | degrees over the previous layer: 1, 2, 2 | true | none |
| §0.17 Check cited by §0.18 | 11a1 at 3 | `a₃=−1`, a 3-adic unit | true | none |
| §4.1 dyadic: `Γ₂^full≃ℤ₂ˣ`, not `1+4ℤ₂` | `Gal(ℚ(μ₄)/ℚ)` | order 2, complex conjugation ↦ −1 ∉ `1+4ℤ₂` | true | none |
| §4.1 statement against its source | Ochiai §1, pp. 114–115 | `p≥3`; determinant `χ⁻¹χ̃²χ̃′⁻¹` mod finite order; `1≤j≤w(κ)+1`, `T_{f_κ}⊗χ^j` | agrees | none |
| §4.2 (sampled) | Ochiai p. 116, 4)–5); EPW Thm 2.3.4(3), p. 13 | `F^±` free rank 1; `F⁺≅ℤ_p[[Γ]](χ̃)⊗̂H(α̃)`, `κ(A_p)=a_p(f_κ)`; residual shape with unramified `ψ(Frob_p)=U_p` | agrees | none |
| §4.6 "For odd `p`" | KLZ Thm 8.2.3, p. 42; §7.2 | target `D(M)⊗̂I⁻¹Λ_Γ`, kernel `H⁰(ℚ_p,M)`, residue in `D(M)^{φ=1}`; standing `p≥5` | statement agrees; hypothesis differs at `p=3` | C01 |
| §4.6 Check, `M=ℤ_p` trivial | `φ=1` on `D(M)=ℤ_p` | `D(M)^{φ=1}=ℤ_p=H⁰`; pole can occur | true | none |

- Source locators checked against the text: 5 (Ochiai §1 pp. 114–116 properties 1)–5); EPW Theorem 2.3.4, p. 13; KLZ Definition 8.2.1, Theorem 8.2.3 and proof, pp. 42–43; KLZ §7.2 standing hypothesis). Sampled targets outside the changed and affected passages were not re-read.
- Library declarations opened: none needed; the Lean change is to the module docstring only, and no declaration is added, removed or restated.
- Cross-roadmap citations resolved on `main`: ModularForms §§8.0–8.2; EtaleCohomologyFoundations §§F.4.0–F.4.6; ProfiniteCohomology Layers 3 and 5; PadicMeasuresIwasawaAlgebras §§1.1–1.4, 5.2; ModularCurvesPartII §§7.1–7.6, 13.1–13.6, 14.1, 14.15; SelmerIwasawaCohomology §§3.1, 3.6. The consumer reference BeilinsonFlach §§4.1–5.1 resolves at this head (§§4.1, 4.2, 5.1), and BeilinsonFlach cites §§0.18, 4.1–4.2, 4.6 for what they state.
- Record kept: the README at the merge base has 8 layers; the head removes none, retitles none, and removes no item; one section (§0.18) is added under a new id.
- Dependency check output: `depcheck: 45 roadmaps, 210 edges, 0 problem(s)`; no UPWARD or CYCLE line. BeilinsonFlach is named as a consumer only.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120), nothing else. The docstring names the dyadic tower of §0.18 among the carriers absent from the pins; no headline became statable.
- Changes outside the folder: only the three other roadmap folders this pull request owns.
- Downstream-use check: not run (a review of a change); the padding probe was not rerun because no declaration changed.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations (and IntegralIwasawaTheory §9.0); nothing shared: none of them owns an ordinary Hecke tower or control theorem at `p=2` (the first uses `1+4ℤ₂` only for the character space of `ℤ₂ˣ`, the second is at odd `p`), so §0.18 is the single owner.

Source independence: 5 passages compared with 3 sources (changed passages only), none shared; largest share bellaiche09, 39 of 225 locators; contents not compared (no layer added, removed or reordered).

Research link: Hida (1986) and Emerton–Pollack–Weston (2006) for ordinary families and their period modules, Buzzard (2007) and Bellaïche (2012) for eigenvarieties and critical L-functions, Ochiai (2005) and Kings–Loeffler–Zerbes (2017) for the Galois and regulator layer; from the README's summary and references, with Ochiai and KLZ read.

## Not verifiable

- The rational control theorem at `p=2` asserted in §0.18: the README gives no source and I opened none; it is put as a question.
- The remaining locators of the seeded sample (§§0.1, 0.2, 0.10, 0.13, 0.16, 0.17, 1.1, 1.3, 1.4, 1.9, 3.7, 3.13, 5.3, 5.7) lie in text the change neither alters nor affects and were not re-read.

## Source issues

- none

## For the human reviewers

- Scope: §0.18 and the dyadic paragraphs of §§4.1, 4.2, 4.6 are targets with no source locator; README line 965 says the odd-prime sources "do not themselves prove it". The description says the text was drafted with an AI system and self-checked.

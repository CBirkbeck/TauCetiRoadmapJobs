# Review of EllipticCurveModularityTotallyReal (pull request #7218 at 071cac8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 46 changed lines since `f50dae0`. I checked the
changed passages (overview, §2.1 and its remark, the Layer 2 Dependencies, the §4.3 citation, the
Check of §4.4, the downstream consumers, the scope paragraph and the two new references) against
LeHung26, OpenAI26, BCDT01 and FLHS15 and against Layer R29.7 of EllipticCurveModularity at this
head. One finding blocks: the overview says the case `K = ℚ` is proved from "finitely many curves",
but the curves left over are those with seven j-invariants, and there are infinitely many of them.
There are also three small corrections and one format note, none blocking. Nothing is left for a human to decide.

## R01 (P2) — The overview says the seeds leave finitely many curves over ℚ; they leave infinitely many, with seven j-invariants

A reader of the opening overview (line 39–41: "from the two elliptic seeds, the curves with complex
multiplication and the finitely many curves that the seeds leave") is told the opposite of what
EllipticCurveModularity Layer R29.7 proves and needs. What is finite there is the set of
j-invariants (§R29.7.6), and §R29.7.1, item 2, exists because each value has infinitely many curves.
For `j = 11³/2³`, the curve `E₀: y² + xy = x³ + 288x/12493 + 8/12493` of §R29.7.7 (`j − 1728 = −12493/8`, `12493 = 13·31²`)
fails both irreducibility conditions. So does every quadratic twist `E₀^d`, because absolute irreducibility of `E[p]`
on `G_{ℚ(ζ_p)}` does not change under twisting by a character. The twists for distinct squarefree d are pairwise
non-isomorphic over ℚ, since `j ≠ 0, 1728`. §R29.7.6 at this head says the same ("every curve with that
j-invariant does fail both conditions"). The curves `y² = x³ + D` give infinitely many with `j = 0`.
The same sentence also lists "the curves with complex multiplication" as a separate input, while
R29.7 uses §4.3 only for `j = 0`. Its §R29.7.8 Check covers `j = 1728` by a seed.

Smallest repair: "from the two elliptic seeds and the curves of the seven j-invariants that the
seeds leave, those with `j = 0` through the CM case §4.3, without the covers".

## C01 — "No section of this layer uses Layer 1" overlooks the Check of §2.1 on labels

The new first sentence of Layer 2's Dependencies (line 918) is true of every statement and proof
of §§2.1–2.5. But the third Check of §2.1 (lines 600–604) is about `W_ψ` and relies on
`W_ψ ≅ W_{ψ⁻¹}` over L (§1.3). Now that §2.1's *Needs:* no longer lists §1.4, nothing in Layer 2
records that reference. This does not affect EllipticCurveModularity, which uses the statements
only. Would "No statement or proof of this layer uses Layer 1; the Check of §2.1 on labels refers to
§1.3" do, or a note in that Check that §1.3 is used by the Check only?

## C02 — In the Check of §4.4, "by that route" reads as the route of this roadmap

Line 1247 follows "which the route here does not use" with "proves the same case by that route". The
nearest route is Le Hung's. EllipticCurveModularity §R29.7 instead follows the three-case route of
BCDT01 (Introduction: irreducible at 5, irreducible at 3, or isogenous to a curve of a short list of
j-invariants), with FLHS15's seeds §§2.4–2.5 in place of BCDT's 3-adic lifting. Its intro says "along the
route of Wiles and of Breuil, Conrad, Diamond and Taylor". Writing "by the route of BCDT01, with
§§2.4 and 2.5 for its two irreducible cases" would remove the ambiguity.

## C03 — The description's "Nothing is stated twice" is contradicted by the head

At this head, modularity of every elliptic curve over ℚ is stated in two places. One is §4.4 of this roadmap ("In
particular the statement holds for `K = ℚ`"). The other is EllipticCurveModularity §R29.7.8, and this
roadmap's own Check of §4.4 says the two proofs coexist. A text that would be right: "Modularity over ℚ
is stated in both, as the case `K = ℚ` of §4.4 here and as §R29.7.8 there, with different proofs;
nothing else is stated twice."

## N01 — Deuring is cited without a part or section

In §4.3 (line 1175) and in the References entry, Deuring's series I–IV is cited with no part, section or
theorem, so a reader cannot find the case of a base field not containing the CM field. Naming the
part and section that treats it would match the locators given for the other sources.

## Questions for the author

- My recollection is that Silverman94, Chapter II, states Deuring's theorem (§10) for curves with CM by the
  full ring of integers of the CM field. §4.3 covers every CM curve. Does the reference entry need
  that restriction, or the isogeny to such a curve? I could not open the book legally (publisher
  paywall), so this is not verified.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.1 statement (W_θ clause removed) | 11a1 at 3; semisimplicity control | `X²+X+3` for every ℓ ≠ 3, `t₃=−1, s₃=1`; `1⊕ε⁻¹` vs nonsplit extension: same charpolys, non-isomorphic | holds; general rank-two statement uses no Layer 1 object | none |
| §2.1 remark (W_θ via §1.4) | p = 5 labels ψ, ψ² | `ζ₅+ζ₅⁻¹ = 0.618 = (√5−1)/2`, `ζ₅²+ζ₅⁻² = −1.618 = −(√5+1)/2` | §1.4 proves weak predicate; §3.3 *Needs:* lists §1.4 and §2.1 | none |
| Layer 2 Dependencies sentence | *Needs:* of §§2.1–2.5; Checks | no §1.x in any *Needs:*; §2.1 Check cites §1.3 | statements independent; one Check reference | C01 |
| §4.3 (citation added) | `y²=x³−x` over ℚ | `#E(𝔽₃)=4, a₃=0`; `#E(𝔽₅)=8, a₅=−2`, `ξ(𝔭)=−1±2i`, norm 5 | consistent with Deuring case T ⊄ K; LeHung26 §5 p.9, OpenAI26 §9.4 pp.27–28 confirmed | N01, question |
| §4.4 Check (K = ℚ) | R29.7 list vs BCDT01 p.2 | `29³·41³=1680914269`; `5·29³=121945`; `25·241³=349938025`; `5·211³=46969655`; BCDT01 list `0, (11/2)³, −5·29³/2⁵` ⊂ R29.7's | uniqueness by §4.2(1) holds (strong multiplicity one) | C02 |
| §4.4 headline | K = ℚ, real quadratic | LeHung26 Thm 1.1 p.2; BCDT01 Thm A p.1; FLHS15 Thm 1 | unchanged statement | none |
| Overview sentence on K = ℚ | `E₀` with `j=11³/2³` and twists `E₀^d` | `j−1728=−12493/8=−13·31²/2³`; infinitely many non-isomorphic twists fail both conditions | false: finitely many j, not curves | R01 |
| Consumer line (EllipticCurveModularity) | *Needs:* of R29.3, R29.7.1, R29.7.7, R29.7.8 | uses §§4.2, 2.1, 4.3, 2.4–2.5; no *Needs:* cites §4.4 | true | none |
| Scope paragraph | R29.1, R29.7.4, R29.7.5 | levels 15 (`X₀(15)`), 45 (`X₀(45)/w₉`), 75 (`X₀(75)/w₂₅`); §§2.3–2.5, 4.3 cited, not restated there | true | none |
| §3.3 (affected: applies §2.1 to W_θ) | row table | primes p, 3, p; §§1.4, 2.1 in *Needs:* | supply intact after the move | none |
| §3.2, §2.5, §4.2 (affected via §2.1) | elliptic-curve case of §2.1 | `H¹(A_t)`, `H¹(E′)`, `H¹(E)` systems with integer polynomials | elliptic consequence kept in §2.1 | none |
| §2.4, §2.5 (cited by consumers) | FLHS15 | Thm 3 p.3 (p ∈ {3,5}, `ρ̄(G_{K(ζ_p)})` abs. irreducible); Cor 5.1 p.9 | locators confirmed | none |
| `three_five_switch` (unchanged) | elaborated type vs README §2.3 | binders `[Field K] [NumberField K] [DecidableEq (AlgebraicClosure K)]`, `[W.IsElliptic]`; set of j infinite | matches; only `sorry` warning | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | AutomorphicGaloisRepresentations §§3.10, 3.14 | yes (main) | yes: Hilbert constructor; determinant, oddness, irreducibility | |
| §2.1 | ArithmeticGaloisRepresentations §5.3 `GaloisRep.iso_of_frobenius_charpoly_eq` | yes; declared in its Suggested.lean | yes: recognition on density-one set, semisimple | |
| §2.1 | PotentialModularityAndCompatibleSystems §§1.1, 1.6 | yes | yes: weak families; automorphy predicate | |
| §2.1 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: shared raw carrier, arbitrary F and rank | |
| §4.3 | ComplexMultiplicationAndExplicitReciprocity §1.4, §4.1 | yes | yes: differential scalar and field of definition; Hecke character and rank-one components | |
| §4.3 | ShimuraVarieties §5.3; EllipticCurves Layer 0.5 | yes | yes | |
| §4.3 | AbelianSchemesAndArithmeticModuli A6.2, A6.22 | yes | yes | |
| §4.3 | AutomorphicGaloisRepresentations §§3.10, 3.13; AutomorphicGaloisRepresentationsPartII AG2.0 | yes | yes | |
| §4.3 | GL2AutomorphicRepresentationsAndTransfer R16.2.13, R17.4.16 | yes | yes: archimedean cases; quadratic induction | |
| §4.3 | ArithmeticGaloisRepresentations §5.3 `GaloisRep.iso_of_frobenius_charpoly_eq` | yes (main); declared in its Suggested.lean | yes: density-one Frobenius polynomials, both sides semisimple | `Ind ξ_ι` irreducible as `ξ_ι ≠ ξ^c_ι`; `ρ_{π_E,ι}` irreducible by AutomorphicGaloisRepresentations §3.10 |

- Source locators checked against the text: LeHung26 §2.4 p.5, §5 p.9, Theorem 1.1 p.2; OpenAI26 §9.4 pp.27–28; BCDT01 Theorem A p.1 and the three-case route, Introduction p.2; FLHS15 Theorem 3 p.3, Corollary 5.1 p.9 (9 locators).
- Cross-roadmap citations resolved: 14 supplier sections on main (table above); EllipticCurveModularity at this head: R29.3 existence, R29.7.1, R29.7.6–R29.7.8, its supplier contract "Totally real modularity for existence"; no other roadmap on main or at an open head cites the clause removed from §2.1.
- Library: `TauCetiRoadmap.EllipticCurveModularityTotallyReal.three_five_switch` elaborated type compared with README §2.3; `Suggested.lean` is unchanged by this pull request.
- Elaboration: `lake env lean` on `Suggested.lean`: one warning, `declaration uses sorry`, nothing else.
- Automatic checks: all passed; the bare `import Mathlib` note is about form and raises no remark.
- Dependency check: `depcheck: 42 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line. EllipticCurveModularity (consumer) is after this roadmap in the merge order.
- Record: no layer, heading or Lean declaration removed, retitled or renumbered; the §2.1 consequence for `W_θ` is kept as a remark in §2.1.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; the change adds no object they own. Modularity over ℚ: the general theorem is owned here (§4.4); EllipticCurveModularity §R29.7.8 proves the case `K = ℚ` by another route, cross-referenced both ways. Open pull requests changing this roadmap: one merges cleanly (the preprint-dependence revision); the other conflicts only outside this folder.

Source independence: 7 passages compared with 3 sources (LeHung26, OpenAI26, BCDT01), changed passages only, none shared; largest share LeHung26, 18 of 53 locators; contents not compared (no layer added, removed or reordered).

Research link: §4.4 is the totally real modularity theorem of Le Hung (2026, Theorem 1.1), extending Freitas–Le Hung–Siksek (2015, real quadratic) and Breuil–Conrad–Diamond–Taylor (2001, ℚ); §§2.4–2.5 are FLHS15 Theorem 3, which EllipticCurveModularity uses for ℚ; README overview and LeHung26 p.2.

Scope: mainstream mathematics — the change adds no section or target; it cites BCDT01 (J. Amer. Math. Soc., 2001, per its header) for `K = ℚ`. The totally real headline rests on LeHung26, a 2026 discussion draft, with refereed FLHS15 (Invent. Math. 201, 2015) and Kisin09 (Ann. of Math. 170, 2009).

## Not verifiable

- Silverman94, Chapter II, §§9–10: published book behind the publisher's paywall; not read.
- Deuring, Nachr. Akad. Wiss. Göttingen 1953–1957: no locator given and no text looked up; not read.

## Source issues

- none

## For the human reviewers

- none

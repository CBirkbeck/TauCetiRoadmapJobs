# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4811 at 560cf8e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 54 lines changed since `858b07d`. The pull request's own change is one sentence at the end of §4.15, which says that the section drops the semistability hypothesis placed on pairing statements by the Layer 4 introduction and on perfectness by §4.6; it is true and settles the previous review's first small correction. The other changed lines, all in §5.3 and its supplier lists, are the text of `main` taken in by a merge, and their citations resolve. No finding; accepted with one small correction carried over and no format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: §4.6 still gives the lattice-level discriminant pairing proposed names although the pinned Tau Ceti declares it

A reader of §4.6 (lines 2153–2168) takes the lattice construction for unbuilt: it is called a target with the proposed names `LatticePairing.exists_discriminantPairing` and `LatticePairing.discriminantPairing_perfect`, which the pin does not declare. The pinned `TauCeti/LinearAlgebra/LatticePairing/Discriminant.lean` declares `TauCeti.LatticePairing.discriminantPairing`, `discriminantPairing_mk`, `bijective_discriminantPairing`, `bijective_discriminantPairing_flip` and `discriminantPairing_rankOne`. As this roadmap's record the item would keep its statement and gain an `*In Tau Ceti:*` line naming them, the comparison with the biextension obstruction staying a target. Carried from the previous review; it belongs in a separate pull request, since this one only adds §4.15.

## Questions for the author

- §4.15 gives no route for general `A`, and the paragraph it cites (Lorenzini, p. 2032) refers to result 4.8 of McCallum, *Duality theorems for Néron models* (1986). Which section or supplier should provide the duality that argument rests on? McCallum's paper is not among the roadmap's readable sources, so I could not say what it uses. (Unanswered from the previous review.)
- Is completeness of `R` wanted in §4.15? Lorenzini (p. 2032) and Werner (§1, p. 205) report the result for any discrete valuation ring with finite residue field. The consumer needs only the complete case. (Unanswered from the previous review.)

## Previous findings

- The previous report (of `858b07d`) had no finding (no R01).
- Its C01 (Layer 4 scope sentences) — repaired: §4.15 now ends "this section thus drops the semistability hypothesis that the introduction to this layer places on its pairing statements and 4.6 on perfectness"; the two old sentences stand, as a supplier addition requires.
- Its C02 (§4.6 does not name the pinned lattice-pairing declarations) — not repaired: carried as C01 above.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| §4.15, added sentence (lines 2525–2527) | the two sentences it names | 4.15: every `A`, complete `R`, finite `k` | Intro, line 1684: "any semistable abelian variety over a henselian `R`"; 4.6, line 2153: perfectness "not asserted" beyond semistable; complete ⇒ henselian | True |
| §4.15, perfectness (cited by the sentence) | `y² = x³ + 25` over `ℚ₅`; split `I₅` | `Δ = −432·5⁴`, `v₅ = 4`, type IV, `Φ = ℤ/3`; `c·ab/3`: `c = 0` adjoint zero, `c = 1, 2` bijective; `I₅`: `ab/5` kernel 0 | 4.6 rank-one value `rs/n`; Lorenzini p. 2032 as read in the previous review | Agree |
| §5.3, opening and adapter (lines 2739–2761; `main`'s text) | domain of `K` | p-adic field, `K₀ = W(k)[1/p]`, perfect `k`; Weil–Deligne adapter "for finite residue field" | PadicPeriodRings Conventions: perfect `k`, not nec. finite; §F.6.4: `D_pst` for every p-adic `K`, Weil functor for finite `k` | Agree |
| §5.3, `PadicComparison` (lines 2957–2962; `main`'s text) | good reduction over general `K`; semistable over finite `K/ℚ_p` | crystalline over a general p-adic field; semistable with `D_st ≅ Raynaud^*` for finite `K/ℚ_p` only | Raynaud realization and period comparison restricted to finite `K/ℚ_p` (lines 2828, 2914) | Consistent |

The rows for the untouched statements stand as in the previous review, of `858b07d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.15 *Needs:* | 2.2, 4.6 (this roadmap) | yes (lines 663, 2140) | yes | no cross-roadmap citation |
| §5.3 | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes, on `main` (its line 4004) | yes: `D_pst`, filtered descent, tensor compatibilities; Weil–Deligne functor for finite residue field | `main`'s text, taken by merge |
| §5.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5, R07.3.0 `periodComparison` | yes (its lines 1085, 4155–4157) | yes: comparison on a p-adic field with perfect `k` | `main`'s text |
| §5.3 | PadicPeriodRings, "p-adic field" | yes (its Summary and Conventions) | yes: characteristic 0, complete discretely valued, perfect residue field | `main`'s text |
| §5.3 | AbelianSchemesAndArithmeticModuli A4.2–A4.3, A6.11–A6.12, A6.14–A6.15 | yes, at this head (its lines 1613, 1661, 2816, 2833, 2854, 2882) | yes: universal vector extension and `H¹_dR` of rank `2g`; `P_α` on `V_ℓ A`, trace and degree; Rosati positivity | untouched lines of §5.3; the supplier is on `main` and revised in this pull request with these ids kept |
| §5.3 | ArithmeticGaloisRepresentations §§2.4–2.5 | yes, at this head (its lines 1602, 1706) | yes: the arithmetic Weil–Deligne adapter on `(V, r, N)` fields and local factors | untouched lines of §5.3; on `main`, ids kept at this head |
| §5.3 | CrystallineCohomology CR.2.1, CR.2.3, CR.3.4 | yes, on `main` (its lines 1633, 2451, 3085) | yes: crystalline cohomology over a PD base, smooth lifts and the formal comparison, Frobenius | folder equal to `main` |
| §5.3 | RigidAnalyticGeometry §§6.1–6.2, 8.1–8.3 | yes, on `main` (its lines 1410, 1461, 1686, 1736, 1918) | yes: G-sites and the classical presentation; analytification, classical points, the rigid–adic image | folder equal to `main` |
| §5.3 | SmoothRepresentationsOfLocalGroups SR.5.2, *classical-llc-normalization*, *wd-parameter-operations*, *wd-frobenius-semisimplification* | yes, on `main` (its lines 3438, 4361, 4161, 4085) | yes: operations on raw Weil–Deligne parameters, Frobenius semisimplification, the classical normalisation | folder equal to `main` |
| Downstream consumers | LogicAndDefinabilityInNumberTheory §2.10 | yes, at this head (its lines 499, 1876, 1915) | yes: uses 2.5, 4.6, 4.15 | a consumer, unchanged since the previous review |

- Source locators checked against the text: 0 new; the added sentence cites no source, and none of the fifteen sampled targets lies in a changed passage. Lorenzini p. 2032 and Werner's locators stand as checked in the previous review.
- Library declarations opened at the pin: 5, in `TauCeti/LinearAlgebra/LatticePairing/Discriminant.lean`, for C01.
- Cross-roadmap citations resolved: 9 (table above).
- The folder against `main`: 33 inserted lines, 0 deleted (§4.15, one consumer line, one reference); 6 layers kept, 0 headings removed, no Lean change. Every changed line of §5.3 equals `main`.
- Pull-request text: the description's paragraph on §4.15 ("perfect, with no semistability hypothesis", Lorenzini p. 2032) agrees with the head; the title's count is unaffected.
- Automatic checks: all passed; the note on the bare `import Mathlib` is not raised.
- Elaboration: `lake env lean` of `Suggested.lean` exits 0 with `sorry` warnings at lines 68, 83, 112, 124 only.

Dependency check output:

```text
depcheck: 28 roadmaps, 135 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations; nothing shared with §4.15. The open pull requests that conflict with this one do so in other folders only; none drops an id this roadmap cites or adds a second §4.15.

Source independence: changed passages only; 1 passage (the added sentence of §4.15) compared with 1 source (Lorenzini 2011, p. 2032), none shared: it is a cross-reference within the README; largest share of locators not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: §4.15 is the finite-residue-field case of Grothendieck's conjecture on the component pairing (SGA 7 IX, 1972), attributed to McCallum (1986) by Lorenzini (2011, p. 2032) and Werner (1997, p. 205); it gives `c(A) = c(A^∨)` (Lorenzini, Prop. 4.3), used by LogicAndDefinabilityInNumberTheory §2.10 after Groechenig–Wyss–Ziegler. Rests on the sources read.

## Not verifiable

- SGA 7 I, Exposé IX, §§1.2–1.3 (the definition of the pairing that §4.15 inherits from §4.6): recorded as uncertified; not read.
- McCallum, *Duality theorems for Néron models*, 4.8: named without a locator and not among the readable sources; not read.

## Source issues

- none

## For the human reviewers

- none

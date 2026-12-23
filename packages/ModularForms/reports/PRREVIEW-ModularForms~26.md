# Review of ModularForms (pull request #8183 at 5a4b73b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `13ba3b9`. The new §2.1 (rank zero added, `[NeZero n]` dropped from `integralHeckePolynomiality`), its rewritten last Check, the restriction of §2.2's Laurent presentation to n≥1, the corrected Tau Ceti contract and both fingerprint kinds are right; the three mathematical claims were each proved in Lean at the pin. Accepted with no finding and three small corrections, none blocking: the pinned Tau Ceti already proves §2.1 in every rank, the Summary still says n≥1, and (untouched text, for a separate pull request) 13 locators are line numbers of a text extraction. Nothing is left for a human to decide.

## C01 — The pinned Tau Ceti already proves §2.1 in every rank, so §2.1 should name the declarations and its restatement should leave `Suggested.lean`

§2.1 (line 352) says "For every n≥0 and prime p, prove `integralHeckePolynomiality`", and `Suggested.lean` (line 58) restates it with `sorry`, so an implementer is sent to prove what the library has. In `TauCeti/NumberTheory/HeckeRing/GLn/PolynomialRing/Presentation.lean`, `HeckeRing.GLn.evalHomLocal_injective` and `HeckeRing.GLn.evalHomLocal_surjective` take `(n) {p} (hp : p.Prime)` with no `NeZero`, and the term `⟨evalHomLocal_injective n hp, evalHomLocal_surjective n hp⟩` closes the head's statement with the axioms `propext`, `Classical.choice`, `Quot.sound` only. The same file packages it as `HeckeRing.GLn.polynomialRingEquiv`. The contract this change rewrites (lines 1715–1717) says as much, and the folder's `PROGRESS.md` (line 123) records Theorem 3.20 in every rank; the restatement also sits against "`Suggested.lean` contains only the remaining statable headlines" (line 66).

Smallest repair: keep §2.1's statement and Checks; after the statement add the line `*In Tau Ceti:*` naming `HeckeRing.GLn.evalHomLocal_injective`, `HeckeRing.GLn.evalHomLocal_surjective` and `HeckeRing.GLn.polynomialRingEquiv`, and write the theorem in that sentence without a backticked name of the roadmap's own; remove `integralHeckePolynomiality` from `Suggested.lean` and from the list in its module docstring. The paragraph on the triangular route could then shrink to a sentence.

## C02 — The Summary still gives Layer 2 for n≥1 only

The opening (lines 50–51) says "Layer 2 shows that for n≥1 and p prime the p-local integral Hecke ring of GLₙ is a polynomial ring", while §2.1 now states it for n≥0. A reader of the overview takes rank zero to be excluded, which is the point this change corrects. Write "for every n≥0 and p prime".

## C03 — Untouched text: 13 locators in the README and its References are line numbers of a text extraction

Seven passages (README lines 212, 233, 678, 686, 1203, 1244, 1567) and six References entries (lines 1881, 1887, 1894, 1899, 1905, 1921) cite a source as "<key> lines N–M", for example "rhodes-shemanske lines 364–411". No reader holds the file those numbers count. In a separate pull request, replace each by the source's own number or printed page; for Rhodes–Shemanske that is Proposition 3.2 (p. 9), §3.2 (p. 10) and Lemma 3.3 (p. 11).

## Verified sound

| Statement | Instances tried | Values computed (statement / other side) | Result | Change |
|---|---|---|---|---|
| §2.1: n≥0, p prime, `evalHomLocal n p` bijective | n=0,1,2 at p=2 | n=0: ℤ→ℤ, c↦c. n=1: Xᵃ↦T(2ᵃ). n=2: T(1,2)²=T(1,4)+3T(2,2), degrees 3·3=6+3·1 | holds; one library term proves it, no `sorryAx` | C01 |
| §2.1 Check: rank zero, bijective for every p | p=0,1,2,6 | `Fin 0` tuples are all equal, so `pLocalSubring 0 p = pLocalSubring 0 2` and `evalHom 0 p = evalHom 0 2`; transfer from p=2 | holds; Lean proof for all p elaborates | none |
| §2.1 Check: n≥1, p=1 not injective | every n≥1 | generator diagonal is (1,…,1), so X₀↦1=image of 1; X₀≠1 (evaluate at 0: 0≠1) | holds; Lean proof for all n≥1 elaborates | none |
| §2.2: for n≥1, inverting T(p,…,p) gives ℤ[T₁,…,Tₙ,Tₙ⁻¹] | n=0,1,2 | n=1: p^ℕ⊂p^ℤ. n=2: T(p,p) degree 1, inverse T(p⁻¹,p⁻¹). n=0: no Tₙ; sentence now excludes it | holds; rhodes-shemanske lines 384–388 | none |
| Lean `integralHeckePolynomiality` vs §2.1 | elaborated type | `∀ (n p : ℕ), Nat.Prime p → Bijective ⇑(evalHomLocal n p)`; README: n≥0, p prime | same generality | C01 |
| Contract: injective and surjective at every prime, no rank hypothesis | declarations opened | binders `(n) {p} (hp : p.Prime)` under `variable {n : ℕ}`; `PolynomialRing/` holds Basic, LeadingExponent, Localization, Presentation, no `Injective.lean` | true | none |
| Summary sentence on Layer 2 | n=0 | Summary: n≥1; §2.1: n≥0 | true, out of date | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1, §2.2 | no other roadmap | — | — | their *Needs:* lines name only Tau Ceti carriers and §2.1's objects |

- Previous review (same head): no finding to repair; its three small corrections stand at this head and are raised again as C01–C03.
- Change read in full: §2.1 statement, heading and last Check; one sentence of §2.2; one Tau Ceti contract entry; one Lean signature and docstring. Merge base against head: 12 layers, none removed, retitled or added; no item or id removed. Outside the folder only the pull request's own fingerprint record changes.
- Seeded sample: none of the 15 sampled targets lies in or is affected by the change. For the changed sentence of §2.2, Rhodes–Shemanske Proposition 3.2 (p. 9), §3.2 (p. 10) and Lemma 3.3 (p. 11) were read and support it.
- Library declarations opened at the pin: `PolynomialRing/Presentation.lean` (`evalHom_injective` l.182, `range_evalHom`, `evalHomLocal_injective` l.245, `evalHomLocal_surjective` l.250, `polynomialRingEquiv` l.260); `PolynomialRing/Basic.lean` (`heckeGenDiag`, `heckeGen`, `evalHom`, `evalHomLocal` l.217); `PrimeDecomposition.lean` (`primePowDiag`, `pLocalSubring`); `Diagonal/Cosets.lean` (`diagElem_one`). Three probe proofs elaborate with no error.
- Cross-roadmap: on main no roadmap cites ModularForms §2.1 or §2.2, names `integralHeckePolynomiality`, or links the old heading anchor of §2.1. Eight roadmaps cite ModularForms Layer 2 as a whole; a hypothesis fewer keeps each use valid.
- Fingerprints: §2.1 `strengthened` is right (rank zero is now required). §2.2 `editorial` is right (the Laurent sentence has a meaning only for n≥1, which it now says; nothing more is asked). The check reads both as the record writes them.
- Automatic checks: all passed. Dependency check: `depcheck: 91 roadmaps, 373 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 13ba3b9ce730 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean`: 11 `sorry` warnings, nothing else. The pull request's title and description agree with the head sentence by sentence.
- Filed text: none found.

Overlap check: read HalfIntegralWeightModularForms, MaassForms, EllipticCurveModularity, ModularSymbolsPadicLFunctions, EllipticCurveModularityPartII, EisensteinIdealAndRationalTorsion, ModularCurvesPartII; nothing shared with the change (none owns a GLₙ Hecke presentation).

Downstream use: §2.1, polynomial presentation of the p-local integral Hecke ring, 4 clauses: rank n≥0 → no hypothesis; p prime → Mathlib `Nat.Prime`; the map → Tau Ceti `HeckeRing.GLn.evalHomLocal`; bijectivity → Tau Ceti `HeckeRing.GLn.evalHomLocal_injective`, `HeckeRing.GLn.evalHomLocal_surjective`.

Source independence: 5 changed passages compared (changed passages only) with 1 source (Rhodes–Shemanske §§3.1–3.2) and with the Tau Ceti presentation docstrings, none shared; Shimura's text could not be read; largest share Diamond–Shurman, as the previous report counted (19 of 83 source mentions); no layer added, removed or reordered, so contents not compared.

Research link: Layer 2 is Shimura's integral Hecke polynomiality (Shimura 1971, Theorem 3.20) with the p-adic comparison of Rhodes–Shemanske 1998; the roadmap's headlines are the classical theory under Deligne–Serre 1974, Atkin–Li 1978 and Popa–Zagier 2017. Rests on the README's Summary and References.

Scope: mainstream mathematics — the change is a correction and adds no section, target or source. Its statement is Shimura 1971, Theorem 3.20 (Iwanami Shoten and Princeton University Press; text not held). The roadmap's sources include Deligne–Serre, Ann. Sci. ÉNS (4) 7 (1974), verified on its Numdam title page.

## Not verifiable

- Shimura 1971, Theorem 3.20 (§2.1 and the Lean docstring): recorded as uncertified, no text held, so its page and hypotheses were not read. The Tau Ceti presentation file attributes the same statement to that theorem.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none

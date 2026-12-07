# Review of AInfCohomology (pull request #4656 at 34a16fd)

**Verdict:** needs changes

**Summary.** An incremental re-review: this folder is unchanged since `a7a9df2`, so the one finding of the previous review stands: the supplier contract for PadicPeriodRings and one proof route still cite that roadmap by its old section numbers, which at this head name sections on other subjects. The pull request's changes to PadicPeriodRings §§4.1–5.2 since then (ideal-based `A_cris`, with the principal envelope kept as a presentation) were checked against this roadmap's citations of them and break none. One small correction and two format notes are carried over, none blocking; nothing is left for a human to decide.

## R01 (P2) — The supplier contract for PadicPeriodRings, and one proof route, still cite its old section numbers, which at this head name sections that do not contain what is attributed to them

An implementer reading the contract is sent to the wrong sections: the numbers resolve, but to different mathematics. In the PadicPeriodRings bullet of "From other roadmaps" (`TauCetiRoadmap/AInfCohomology/README.md`, lines 4330–4333) the text still reads "Section 3 supplies the principal `A_cris` envelope for general `C`. Sections 4.1–4.3 supply the general-base period rings, `A_cris → B_dR⁺`, `B_st`, invariant functors, regularity and the fixed embedding of `K`. Sections 1.5 and 4.1 identify Mathlib's `BDeRhamPlus` and `BDeRham` carriers." At this head of `TauCetiRoadmap/PadicPeriodRings/README.md`, Layer 3 is "De Rham period rings"; §§4.1–4.3 are the divided-power envelope and its completion, with no `B_st`, no invariant functor and no fixed-field statement; §1.5 is "Algebraic descent and exact trace preimages"; the identification with Mathlib's carriers is in §3.1. The same holds in *Comparison with rational period rings*: line 506 says "use PadicPeriodRings §§3.1–3.3 for finite `K/ℚ_p` and §§3–4 for arbitrary perfect residue field", where "§§3–4" now omits Layer 5 (the crystalline and semistable rings), and line 508 of the same route says "Section 3's principal PD presentation supplies the compatible `A_cris` map", which is now §§4.1–4.3.

The smallest change, in the numbering the other citations of this README already use: "Sections 4.1–4.3 supply the principal `A_cris` envelope for general `C`. Sections 5.1–5.6, 6.1–6.3 and 7.1–7.4 supply the general-base period rings, `A_cris → B_dR⁺`, `B_st`, invariant functors and regularity; §3.1 constructs the embedding of `K` and §7.1 proves it fixed. Section 3.1 identifies Mathlib's `BDeRhamPlus` and `BDeRham` carriers." At line 506: "use PadicPeriodRings §§3.1–3.3 (with its finite-`K/ℚ_p` identification) and §§4.1–4.3, 5.1–5.6 for arbitrary perfect residue field". At line 508: "PadicPeriodRings §§4.1–4.3's principal PD presentation".

## C01 — The description says stale references in supplier tables and prose were corrected; in this folder four remain

The description states "Current consumer-review repairs: corrected stale bare and backtick-qualified references in supplier tables, Needs lists and prose". For this roadmap the head contradicts it (R01). Repairing R01 makes the sentence true; otherwise it should say that this roadmap's supplier-contract prose keeps the former numbering.

## N01 — Single-section locators were turned from "§" into "§§"

On the lines the pull request touches in this README, "§x.y" became "§§x.y" also where one section is cited, including locators the renumbering does not concern: "ČK (arXiv v3), §§6.1, printed p.60", "BMS1 (arXiv v3), §§4.4, Lemma 4.30", "Beilinson … §§1.18", "ClassicalAdicEtaleCohomology §§1.3". A double sign announces several sections. Restore the single sign where one section is cited.

## N02 — The page range of the BMS1 locator in *Continuous Galois descent of BKF pairs* (§AI.2.3, line 1512) is wider than the results it cites

"§4.4, Lemma 4.30, Proposition 4.32 and Proposition 4.34; printed pp.33–44": §4.4 and these three results are on printed pp.43–44 of the arXiv version; pp.33–42 are §§4.1–4.3. "printed pp.43–44" would be exact.

## Previous findings

- R01 — not repaired: the folder is unchanged; lines 4330–4333 still read "Section 3 supplies the principal `A_cris` envelope … Sections 4.1–4.3 supply the general-base period rings", and line 506 "§§3–4". Raised again as R01.

(Previous C01, N01 and N02 are likewise unchanged and are written again above.)

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| *Integral crystalline coefficient interface* (§AI.0:integral.2, line 470): `A_crys` is PadicPeriodRings §§4.1–4.3's `A_cris(O_C)`, against the supplier's new ideal-based definition | `I=ker θ=(ξ)`; `x=aξ`; `p=2`, `n=2` | New 4.1: `D(I)=A[xⁿ/n!, x∈I]`; `xⁿ/n!=aⁿ·ξⁿ/n!`, so `D(I)=A[ξⁿ/n!]`; `x²/2=a²·ξ²/2`. 4.3: completion of `D(I)`, presentation equivalence fixing `A` | agree | none |
| Line 4273: "PD.7 identifies that envelope with PadicPeriodRings §§4.1–4.3's principal envelope" | head §4.1 | 4.1 keeps `periodPDEnvelope p A ξ` as the principal presentation of `D(I)`; quotients `D/J₀=O_C`, `D/J=O_C/p` unchanged | resolves | none |
| Supplier contract, PadicPeriodRings bullet (lines 4330–4333), lines 506 and 508 | "Section 3", "Sections 4.1–4.3", "Sections 1.5 and 4.1", "§§3–4" at head | Layer 3 de Rham rings; 4.1–4.3 envelope only; 1.5 algebraic descent of traces; carriers identified in 3.1; `B_st` in 5.5 | stale | R01 |
| *Continuous Galois descent of BKF pairs* (§AI.2.3) locator | BMS1 §4.4 | §4.4 begins after the `A_inf{1}↦(ℤ_p(1), ξ⁻¹(T⊗B_dR⁺))` example (bms1 line 2099); Prop. 4.34 `Ξ=D_dR(V)⊗_K B_dR⁺` (bms1 lines 2152–2156): printed pp.43–44 | supported; page range wide | N02 |
| GaloisActionOnEtaleCohomology's changed citation "AInfCohomology §AI.3.1 (*Primitive mod-p comparison and finiteness*)" | this README | item of that title at line 1675, under §AI.3.1: finiteness, vanishing for `i>2dim X`, almost isomorphism | resolves | none |

The rows for the untouched statements stand as in the previous review, of `a7a9df2`.

- Source locators checked against the text: 1 (BMS1 §4.4 and Proposition 4.34, for N02); the seeded sample lies in untouched text.
- Cross-roadmap citations resolved: this README's citations of PadicPeriodRings §§4.1–4.3 (lines 470, 532, 4273, 4330–4333) against that roadmap's README at this head, whose §§4.1–5.2 changed since `a7a9df2`; section headings and ids there are unchanged.
- Library declarations opened: none; `Suggested.lean` is unchanged.
- Record: the folder's diff against the merge base is the same 28 changed lines as before; no layer or item removed.
- Dependency check: `depcheck: 53 roadmaps, 242 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed.
- Changes outside the folder: only the pull request's other roadmap folders and their family indexes.
- Open pull requests #4628 and #4629 conflict with this one in other folders' READMEs, not in this folder; the description states the intended order.

Overlap check: read CohomologyComparisons, CrystallineCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; `A_cris(O_C)` is shared in name: its owner is PadicPeriodRings §§4.1–4.3 (general envelopes: DerivedDeRhamCohomology §PD.7), and this roadmap and the four consume it.

Source independence: changed passages only: no passage of this folder changed, so none compared; largest share ck, about 830 of 1,250 source mentions; contents not compared (the change adds, removes and reorders no layer).

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) for smooth formal schemes over `O_C`, its semistable extension by Česnavičius–Koshikawa (2017), and the THH description of Bhatt–Morrow–Scholze (2018); README summary and sources bms1, ck, bms2.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none

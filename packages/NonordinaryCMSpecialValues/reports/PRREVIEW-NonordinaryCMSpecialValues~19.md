# Review of NonordinaryCMSpecialValues (pull request #7284 at 0aacbae)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `7bd4391`. The change rewrites the citations of AutomorphicLFunctionsAndLocalFactors in five `### Dependencies` paragraphs (Layers 0, 1, 2, 5 and 6) from bare layer labels to named sections; each cited section was opened at this head, exists, and states what the layer uses, and no statement, layer or Lean declaration changes. Accepted, with two small corrections, neither blocking: three of the new lists do not match the `*Needs:*` lines of their layers, and the Layer 4 paragraph still carries the bare `AL.1`. Nothing is left for a human to decide.

## C01 — Three of the rewritten Dependencies paragraphs list sections that differ from what their layers' `*Needs:*` lines cite

A reader who takes a layer's Dependencies paragraph as the sum of its sections' needs gets a different list from the one the sections give, in a change whose purpose is to make these lists exact. Comparing each paragraph with the `*Needs:*` lines of its layer:

- Layer 1 (line 241) omits AutomorphicLFunctionsAndLocalFactors §AL.1.1.1, which §1.2 cites (line 188).
- Layer 5 (line 740) lists §§AL.1.3.1 and AL.1.3.5, which no section of Layer 5 cites, and omits §AL.1.1.1, which §5.3 cites (line 685); §5.3 is the layer's only section with a need in that roadmap, and its needs are §§AL.1.1.1 and AL.5.1.1.
- Layer 6 (line 816) lists §§AL.1.3.1 and AL.5.3.2, which no section of Layer 6 cites; §6.2 cites §AL.1.3.5 and §6.4 cites §AL.5.1.1.

No supplier edge is lost or invented beyond what the sections already imply (§AL.1.3.5 itself needs §§AL.1.1.1 and AL.1.3.1, and Layer 6 reaches §AL.5.3.2 through §1.5), so this is not a finding. The smallest change: Layer 1 `§§AL.1.1.1, AL.1.3.1, AL.1.3.4, AL.1.3.5, AL.5.1.1 and AL.5.3.2`; Layer 5 `§§AL.1.1.1 and AL.5.1.1`; Layer 6 `§§AL.1.3.5 and AL.5.1.1`.

## C02 — Untouched text: README, Layer 4 `### Dependencies` (line 648), still cites the whole layer as bare `AL.1`

The description says the whole-layer citations of that roadmap are replaced by the specific results each roadmap uses; in this folder the Layer 4 paragraph was left as `AL.1; AnalyticNumberTheoryPartI §2.3a; …`, a label with no roadmap's name and a whole layer where §4.1 (line 504), the only section of Layer 4 that needs that roadmap, cites two sections. The text is not part of this change and nothing here depends on repairing it; for a later change, `AutomorphicLFunctionsAndLocalFactors §§AL.1.3.4 and AL.1.3.5` is what §4.1 uses.

## Verified sound

Previous findings: the previous report on the board for this folder was written for another pull request and had no finding, no small correction and no format note; there is nothing to account for.

The diff changes no statement; the rows are for statements the changed citations serve.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.3, `E_S(1) ≠ 0`, via §AL.5.1.1 (Layer 0, 2 lists) | `η = φρ`, `v` unramified, `N(v) = 2` and `N(v) = p²` | `|η(v)| = N(v)^{1/2}`: `|η(v)/N(v)| = 2^{−1/2}`, resp. `1/p`, both `< 1`; factor `1 − η(v)N(v)^{−1} ≠ 0`; `L` entire, so `L^S(1) = E_S(1)L(1)` | identity applies | none |
| §1.3 Check `ℂ/ℝ`, via §AL.1.3.5(iv) (Layer 1 list) | `χ(z) = (z/z̄)^k`, `k = 1, 2` | normal form `z̄^{−2k}` times `|z|^{k}`: `(a, b) = (0, 2k)`, `ε = i^{2k} = −1, +1`; `χ(i) = (i/(−i))^k = −1, +1` | equal | none |
| §1.3 Check, ramified `E = F(√ϖ_F)`, via §AL.1.3.5(i) | `χ` unramified, `χ(ϖ_E) = −1`, `ν(ψ_E) = 1`, `s = 1/2` | `ε = χ(ϖ_E^1)·q^{0} = −1`; `χ(Δ) = χ(√ϖ_F) = −1` | equal | none |
| §1.2 pairing at the primes over `l`, via §AL.1.3.1 | `ν_λ` of `l`-power order, `l` odd, `s = 1/2` | `ε(1/2, ω, ψ)ε(1/2, ω⁻¹, ψ) = ω(−1)`; `ν_λ(−1)² = 1` and odd order give `ν_λ(−1) = 1` | product `1` | none |
| §1.5 forced zero, via §AL.5.3.2 (Layers 1, 6 lists) | `W(η) = −1`; negative control `W = +1` | `Λ(1) = −Λ(1)`, so `Λ(1) = 0`; self-duality from `η̄(a) = η(ā)`; with `W = +1` the relation is `Λ(1) = Λ(1)`, no constraint | as stated | none |
| §5.3 deleted inert factor, via §AL.5.1.1 (Layer 5 list) | `p` inert, trivial `p`-character | `η(p) = −p`, `N(p) = p²`: `1 − (−p)/p² = 1 + 1/p`, `v_p = −1` | not a unit, as stated | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 0 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes, heading `AL.5.1.1 Finite Euler corrections at critical points` | yes: `E_S`, `L^S(s₀) = E_S(s₀)L(s₀)` under holomorphy; used by §0.3 | matches the layer's needs |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | yes: `ε`, `γ`, dependence on `ψ`, `ε·ε = ω(−1)`; used by §1.3 | |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 | yes | yes: local Gauss sum of norm 1; used by §§1.3, 1.4 | |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.5 | yes | yes: formulas (i)–(iv); used by §§1.1–1.4 | |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes | yes; used by §1.5 | |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.3.2 | yes | yes: sign `−1` forces the zero when the gamma value is finite and nonzero; used by §1.5 | §AL.1.1.1 of §1.2 is not listed: C01 |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes | yes; used by §2.8 | matches the layer's needs |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | exists; no section of Layer 5 cites it | C01 |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.5 | yes | exists; no section of Layer 5 cites it | C01 |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes | yes; used by §5.3 | §AL.1.1.1 of §5.3 is not listed: C01 |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | exists; no section of Layer 6 cites it | C01 |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.5 | yes | yes; used by §6.2 | |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes | yes; used by §6.4 | |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.3.2 | yes | exists; reached only through §1.5 | C01 |

- Source locators checked against the text: 0. No section of the seeded sample falls in the changed passages (five Dependencies paragraphs), and the README flags no locator as unverified.
- Library declarations opened: 0; `Suggested.lean` is identical to the merge base.
- Cross-roadmap citations resolved: 14 (table above), each opened in AutomorphicLFunctionsAndLocalFactors at this head. This pull request changes that roadmap's README too, but none of the six cited sections (§§AL.1.1.1, AL.1.3.1, AL.1.3.4, AL.1.3.5, AL.5.1.1, AL.5.3.2): their headings and statements are as on `main`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/NonordinaryCMSpecialValues/Suggested.lean` gives only `declaration uses sorry` warnings.
- Automatic checks: all passed on this head, the targeted build included.
- Dependency check: `depcheck: 52 roadmaps, 189 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Record: all 7 layers of the README at the merge base are kept with their ids and titles; no heading, item or declaration is removed. `metadata.toml` has `core = true`. Every file the pull request changes outside this folder lies in a folder that is the pull request's own.
- Pull request text: the title and the first bullet describe this folder's change (whole-layer citations replaced by sections); the one place in this folder where the head does not do so is C02. No other sentence of the description concerns this folder.

Overlap check: read ModularIwasawaMainConjecturesPartII, InertAnticyclotomicCMMainConjecture, KatoEulerSystems; nothing shared. The first two cite this roadmap's §§0.4, 2.1–2.3 and 3.4, none of which the change touches; the theta unit is owned by KatoEulerSystems §0.0 and cited here.

Source independence: changed passages only; 5 passages compared with 0 sources: the changed text consists of a roadmap's name and section numbers, with no prose that a source could share. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the roadmap proves the parity dichotomy and almost-all nonvanishing of central Hecke `L`-values in anticyclotomic towers (Rohrlich 1984, Jia 2024), Finis's divisibility theorem (2006) and the unit theorem of Burungale–Kobayashi–Ota (2021), via Kato's reciprocity law for CM characters (Kato 2004); README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Rohrlich, Invent. Math. 75 (1984); Finis, Ann. of Math. 163 (2006); Burungale–Kobayashi–Ota, Ann. of Math. 194 (2021), venues read on the texts' first pages; Jia read as arXiv:2412.05867v1, Acta Arith. per the README, not verified. No source is the pull request author's.

## Not verifiable

- Jia's publication in Acta Arithmetica 224 (2026): only the arXiv version was read; the README's locators are to that version.

## Source issues

- none

## For the human reviewers

- none

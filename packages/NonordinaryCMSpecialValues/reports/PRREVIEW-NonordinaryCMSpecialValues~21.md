# Review of NonordinaryCMSpecialValues (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** An incremental re-review of 6 changed lines since `0aacbae`: the `### Dependencies` paragraphs of Layers 1, 5 and 6 now list exactly the sections of AutomorphicLFunctionsAndLocalFactors that the `*Needs:*` lines of those layers cite, which repairs the first small correction of the previous review. No statement, layer or Lean declaration changes. Accepted, with one small correction carried over and not blocking: the Layer 4 paragraph still cites the bare label `AL.1`. Nothing is left for a human to decide.

## C01 — Untouched text: README, Layer 4 `### Dependencies` (line 648), still cites the whole layer as bare `AL.1`

The description says the whole-layer citations of AutomorphicLFunctionsAndLocalFactors are replaced by the specific results each roadmap uses; in this folder the Layer 4 paragraph still opens `AL.1; AnalyticNumberTheoryPartI §2.3a; …`, a label with no roadmap's name and a whole layer where §4.1 (line 504), the only section of Layer 4 that needs that roadmap, cites two sections. Nothing here depends on the repair; `AutomorphicLFunctionsAndLocalFactors §§AL.1.3.4 and AL.1.3.5` is what §4.1 uses.

## Previous findings

The previous report had no finding (R); its two small corrections are accounted for here.

- C01 (previous) — repaired: Layer 1 now reads `§§AL.1.1.1, AL.1.3.1, AL.1.3.4, AL.1.3.5, AL.5.1.1 and AL.5.3.2`; Layer 5 `§§AL.1.1.1 and AL.5.1.1`; Layer 6 `§§AL.1.3.5 and AL.5.1.1`. Each equals the union of its layer's `*Needs:*` citations.
- C02 (previous) — not repaired: line 648 still opens `AL.1; AnalyticNumberTheoryPartI §2.3a; …`. Written again as C01 above.

## Verified sound

The diff changes no statement; the rows are for statements the changed citations serve.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.3 conductor of `φ̄ν`, via §AL.1.1.1 (Layer 5 list) | `l = 23`, `ν` of exact order `l^r`, `r = 1, 2`; control `ν = 1` | `l`-part of `(O_K/l^m)^×/(ℤ/l^m)^×` is `l^{m−1}`: order `l^r` first occurs at `m = r + 1 = 2, 3`; `ν = 1` has `m = 0 ≠ 1` | as stated, with the stated exception | none |
| §5.3 deleted inert factor, via §AL.5.1.1 (Layer 5 list) | `p` inert, trivial `p`-character | `η(p) = −p`, `N(p) = p²`: `1 − (−p)/p² = 1 + 1/p`, `v_p = −1` | not a unit, as stated | none |
| §1.2 pairing at the primes over `l`, via §§AL.1.1.1, AL.1.3.5 (Layer 1 list) | `ν_λ̄(x) = ν_λ(x̄)⁻¹`, `l` odd | conductor exponents: `c(ν_λ̄) = c(ν_λ⁻¹) = c(ν_λ)`; `ε·ε = ν_λ(−1)`, odd order gives `1` | product `1` | none |
| §6.4 `L_S ≠ 0` from `L ≠ 0`, via §AL.5.1.1 (Layer 6 list) | `v` unramified, `N(v) = 2` and `p²` | `|η(v)/N(v)| = 2^{−1/2}`, `1/p`, both `< 1`: each deleted factor `≠ 0` | nonvanishing passes to `L_S` | none |

The rows of the previous review for untouched statements stand as in the previous review, of `0aacbae`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.1.1 | yes, heading `AL.1.1.1 Local quasi-characters, unramified characters and the conductor exponent` | yes: the conductor exponent `c(ω)`; used by §1.2 | newly listed |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | yes; used by §1.3 | unchanged |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 | yes | yes; used by §§1.3, 1.4 | unchanged |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.5 | yes | yes; used by §§1.1–1.4 | unchanged |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes | yes; used by §1.5 | unchanged |
| Layer 1 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.3.2 | yes | yes; used by §1.5 | unchanged |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.1.1 | yes | yes: conductor exponent; used by §5.3 | newly listed |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes | yes: `L^S = E_S L`; used by §5.3 | matches the layer's needs |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.3.5 | yes | yes; used by §6.2 | matches the layer's needs |
| Layer 6 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes | yes; used by §6.4 | matches the layer's needs |

- Source locators checked against the text: 0. No section of the seeded sample falls in the changed passages (three Dependencies paragraphs), and the README flags no locator as unverified.
- Library declarations opened: 0; `Suggested.lean` is unchanged since the merge base.
- Cross-roadmap citations resolved: 10 (table above), each opened in AutomorphicLFunctionsAndLocalFactors at this head. That README changed since `0aacbae` (introductory sentences in five Dependencies paragraphs, `*Needs:*` lines of §§AL.2.1.5, AL.5.2.1, AL.5.2.2); none of the six sections cited here changed.
- Needs against Dependencies: every `AL.x.y.z` citation of the README was listed by layer and section; the three changed paragraphs equal the unions for their layers.
- Elaboration: `lake env lean` on `TauCetiRoadmap/NonordinaryCMSpecialValues/Suggested.lean` gives only `declaration uses sorry` warnings.
- Automatic checks: all passed on this head, the targeted build included. Dependency check: `depcheck: 55 roadmaps, 200 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: all 38 units of this folder are recorded and read as editorial; the change to each is a Dependencies paragraph, which alters no hypothesis or conclusion. Record: 7 layers kept with ids and titles; `metadata.toml` has `core = true`; no change outside the pull request's own folders.
- Pull request text: the title and first bullet describe this folder's change; the one place where the head does not match is C01. No other sentence concerns this folder.

Overlap check: read ModularIwasawaMainConjecturesPartII, InertAnticyclotomicCMMainConjecture, KatoEulerSystems; nothing shared. No open pull request changes this roadmap or drops an id it cites; the theta unit is owned by KatoEulerSystems §0.0 and cited here.

Source independence: changed passages only; 3 passages compared with 0 sources: the changed text consists of a roadmap's name and section numbers, with no prose that a source could share. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the roadmap proves the parity dichotomy and almost-all nonvanishing of central Hecke `L`-values in anticyclotomic towers (Rohrlich 1984, Jia 2024), Finis's divisibility theorem (2006) and the unit theorem of Burungale–Kobayashi–Ota (2021), via Kato's reciprocity law for CM characters (Kato 2004); README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Rohrlich, Invent. Math. 75 (1984); Finis, Ann. of Math. 163 (2006); Burungale–Kobayashi–Ota, Ann. of Math. 194 (2021), venues read on the texts' first pages; Jia read as arXiv:2412.05867v1, Acta Arith. per the README, not verified. No source is the pull request author's.

## Not verifiable

- Jia's publication in Acta Arithmetica 224 (2026): only the arXiv version was read; the README's locators are to that version.

## Source issues

- none

## For the human reviewers

- none

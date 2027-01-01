# Review of CrystallineCohomology (pull request #10737 at 81f2590)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `b5af3e8`, so this round read the pull request's title and description against the head, the fingerprint record as rewritten since, and the supplier section the changed passages cite. The description now names the changed contract entry correctly and every sentence of it agrees with the head; the record's 110 `editorial` entries for this roadmap are the right kind, since the two changed passages ask nothing more of any section. Accepted with no small correction and two format notes on untouched text, none blocking; nothing is left for a human to decide.

## N01 — Untouched text: README.md, *Needs:* lines of *Proper smooth tests and a crystalline torsion surface* (lines 3289–3291) and of the Poincaré-duality target of Layer CR.3 (lines 7504–7507)

These lines cite "SchemeAndStackFoundations Layer 2 (*Proper coherent Serre duality*)", "(*Coherent Grothendieck duality*: …)" and "(*Proper coherent trace*)". The italic titles are not headings of that roadmap, which states these results in §§2.18–2.20; the lines could cite those sections. For a separate pull request.

## N02 — Untouched text: README.md, route of §CR.3.6 (lines 3614–3617): the Hodge-cohomology clause follows a link to Stacks Lemma 50.11.4, but its source is Lemma 50.11.3

The clause on `H^j(ℙ^r_T,Ω^i)` follows a link to Lemma 50.11.4 (tag 0FMJ), the de Rham statement; the Hodge statement is Lemma 50.11.3 (tag 0FMI). For a separate pull request.

## Previous findings

The previous review, of `b5af3e8`, had no finding. Its small correction and format notes:

- C01 — repaired: the description now reads "the PerfectoidSpaces entry under *Exact supplier contracts* and the supplier's label in the Needs line of §CR.4.4 state the corrected comparison", which is where the change is (README lines 595–601, 5474–5476).
- N01 — not repaired: untouched text, lines 3289–3291 and 7504–7507 as before; written again as N01.
- N02 — not repaired: untouched text, lines 3614–3617 as before; written again as N02.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.4.4 (*Finite Witt base change for integral perfectoid rings*, *Needs:*) | PerfectoidSpaces §P1.24 | yes: `### P1.24 integral perfectoid rings` | yes: `IsIntegralPerfectoid`, the Frobenius criterion | on main; citation unchanged |
| CR.4.4 (same *Needs:*) | PerfectoidSpaces §P1.25 | yes: `### P1.25 perfectoid Tate rings and integral perfectoid rings` | yes: the forward direction (perfectoid Tate ⇒ `R⁺` integral perfectoid) carries no further hypothesis, as line 5457 uses it; the label equals the supplier's bold title | the pull request's changed label; unchanged since `b5af3e8` |
| CR.4.4 (same *Needs:*) | DerivedModuleAlgebra §0.K.1 | yes: `### 0.K.1 Koszul complex of a finite sequence` | yes: the two-term Koszul resolution of a non-zero-divisor | on main; unchanged |
| Exact supplier contracts, PerfectoidSpaces entry (lines 595–601) | PerfectoidSpaces §P1.25 | yes | yes: the supplier's converse asks `R⁺` bounded and a pseudo-uniformizer `ϖ ∈ R⁺` of `R` with `ϖ^p | p` in `R⁺`; the entry says the same | the pull request's changed text; unchanged since `b5af3e8` |

| statement | instances tried | values computed (README side / supplier side) | result | change |
|---|---|---|---|---|
| PerfectoidSpaces §P1.25 as the contract entry (lines 597–598) and the *Needs:* label (lines 5474–5476) state it | `R=ℚ_p(p^(1/p^∞))^`, `R⁺=ℤ_p[p^(1/p^∞)]^`, `ϖ=p^(1/p)`; `p=2`; negative control `R=ℚ_p`, `R⁺=ℤ_p` | `ϖ^p=p`, so `ϖ^p ∣ p`; `p=2`: `ϖ=√2`, `ϖ²=2`; `R⁺` bounded, Frobenius onto on `R⁺/p`; `R` perfectoid / supplier: same. Control: `π^p ∣ p` forces `v(π)≤1/p<1`, so `π` a unit, `ℤ_p` not `π`-adically separated unless zero: not integral perfectoid, `ℚ_p` not perfectoid: both sides false | holds | none |

The rows of the previous review for untouched statements stand as in the previous review, of `b5af3e8`.

- Change since `b5af3e8`: 0 lines in the folder; outside it, `TauCetiRoadmap/PerfectoidQuotientsPartII/README.md` (the pull request's own, reviewed separately) and the fingerprint record. No other change outside the folder against main (the diffstat is empty).
- Pull request text against the head: "(#10624, merged)" holds (commit `44b4da8` on main); the CrystallineCohomology bullet names the two changed passages and "No statement of this roadmap changes" holds (+4/−2 lines, no heading or Lean declaration touched); the PerfectoidQuotientsPartII bullet holds (*Needs:* of §Q6.6 reads "PerfectoidQuotients §0.2; PerfectoidSpaces §P1.25"; PerfectoidQuotients has `### 0.2`); the record bullet holds (110 `editorial`, 2 `strengthened` with keys `PerfectoidQuotientsPartII.Q6.6` and `PerfectoidQuotientsPartII.P1.25`). The title holds.
- Fingerprints: 112 transitions, 110 editorial (this folder), 2 strengthened, 0 unclassified, the record and the check's reading agree on each; `editorial` is right for this folder, whose changed lines restate a supplier's hypothesis in a direction this roadmap does not use.
- Overlap check: read DerivedDeRhamCohomology, AInfCohomology, PrismaticCohomologyPartIV; nothing shared. The one other open pull request that changes this folder merges cleanly with this one.
- Supplier order: `depcheck: 160 roadmaps, 1125 edges, 0 problem(s)`; `sections: 0 finding(s) against 46c633c7ae03`. No supplier gap.
- Automatic checks: all passed at this head. Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean` (unchanged): only the two `sorry` warnings (lines 49, 82). `metadata.toml` has `core = true`.
- Seeded sample: none of the 15 targets lies in a changed or affected passage; the README flags no locator as unverified; the changed lines cite no source locator.
- Filed text: none found.

Source independence: changed passages only. Nothing changed in the folder since `b5af3e8`; the pull request's 2 changed passages were compared with PerfectoidSpaces §P1.25, their one subject: neither cites or reproduces a source passage. No layer added, removed or reordered, so the arrangement was not compared.

Research link: §CR.4.4's finite Witt base change for integral perfectoid rings is Bhatt–Morrow–Scholze (2018), Lemmas 3.12–3.13, which AInfCohomology imports for `A_inf`-cohomology; the de Rham–Witt layers (Illusie 1979) and Hyodo–Kato layers (Hyodo–Kato 1994) underlie semistable p-adic Hodge theory. Rests on the README (§CR.4.4, References).

Scope: mainstream mathematics — arithmetic geometry; headline targets in Illusie, Ann. Sci. ÉNS (4) 12 (1979), Hyodo–Kato, Astérisque 223 (1994), Gros, Mém. SMF 21 (1985) (Numdam identifiers), Ekedahl, Ark. Mat. 22 (1984) (text read). No cited author is the pull request's author; this change adds no section, target or source.

## Filed text

Filed text: none found.

## Not verifiable

- Bhatt–Morrow–Scholze, Lemma 3.20, which PerfectoidSpaces §P1.25 refers to for the comparison: not in the sources cache and not opened; the changed lines cite only the roadmap section.

## Source issues

- none

## For the human reviewers

- none

# Review of AbelianSchemesAndArithmeticModuli (pull request #9836 at 719b22f)
**Verdict:** accepted

**Summary.** Accepted: the connected-base hypothesis repairs the splitting Check, and no blocking finding remains. The title and description accurately disclose this folder's additions, prerequisites, fingerprint record and integration with overlapping revisions. There are no small corrections and two carried format notes; the previously unverified SGA 7 source remains for human review.

## N01 — The notation for the classes in §A2.12 could identify the Picard group

In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 1215, saying that `(1 × g)^*[B] = (f × 1)^*[C]` is an equality in `Pic(X ×_S Y′)` would identify the classes explicitly. This is the previous N01, unchanged.

## N02 — The SGA 7 reference still ends with bookkeeping wording

In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 5614, “cited by its locator” could be omitted: it adds no bibliographic information. This is the previous N02, unchanged.

## Previous findings

- R01 — repaired: the earlier blocking point remains repaired by §A2.12, including the row operations used in §A4.15; the four-line change alters only its last Check.
- C01 — repaired: the description now says the eighteen fingerprint changes are classified `editorial` in `goals/fingerprint-changes/AbelianSchemesAndArithmeticModuli-aab451e0.toml`.
- C02 — repaired: the description explicitly retains one §A2.12 with this revision's text after #9810, and requires the second merger to renumber the distinct §A4.15 addition and its citations.
- C03 — repaired: the last Check now says “for `Y = 𝔾_m` over a connected `S`”; the exponent is therefore constant on the base.
- N01 — not repaired: the equality of classes at line 1215 still leaves its ambient Picard group implicit; retained as N01.
- N02 — not repaired: the bibliography still ends “cited by its locator”; retained as N02.

## Verified sound

| statement | instances tried | values computed on the construction side | values required by the statement | result; change |
|---|---|---|---|---|
| A2.12 last Check: splittings | `S = Spec(ℚ[ε]/ε²)`, `y = 1+ε`, `a = −1,0,1` | First coordinates `1−ε, 1, 1+ε`; all second coordinates `1+ε` | `y^a = 1+aε`; projection equals `y` | Holds; nonreduced connected bases need no extra restriction. |
| A2.12 last Check: completeness | Group-like Laurent polynomial `f = Σ eₙtⁿ` over a connected affine base | `eₙ²=eₙ`, `eₘeₙ=0` for `m≠n`, `Σeₙ=1`; one coefficient is `1` | `f=t^a`; locally constant exponents glue to a constant on connected `S` | Holds; proves the list is exhaustive. |
| A2.12 last Check: disconnected control | `S = Spec(ℚ×ℚ)`, exponents `(0,1)`, `y=(2,2)` | First coordinate `(1,2)` | A constant exponent gives `(2^a,2^a)`, never `(1,2)` | Excluded by the added hypothesis. |

Rows for untouched statements stand as in the previous review, of `6850ec4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A2.12 | SchemeAndStackFoundations §1.15 | yes, main, “Torsors, torsor classes and the multiplicative group” | yes | Includes trivial torsors and the multiplicative group over any base. |
| A2.12 | SchemeAndStackFoundations §1.16 | yes, main, “Contracted products and twisting” | yes | Includes contracted products and push-forward of torsors. |

- Sources: no locator or source changed; the seeded sample lies outside the four-line diff; the splitting Check was recomputed directly.
- Citations: both supplier citations of A2.12 resolved on main; A4.15 and its JetSchemesAndArcSpaces §5.2 input were read and require no change.
- Automatic checks: every worker check passed at this head, including the targeted build and supplier-gap check; no failure was set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean` exited 0 with 21 warnings, all `sorry`; no Lean declaration changed.
- Record: 127 insertions and no deletions against the merge base; no layer or item removed or retitled; no outside-scope file changed; `metadata.toml` has `core = true`.
- Fingerprints: all eighteen entries remain correctly `editorial`; the added Layer A4 dependencies apply explicitly to the new A4.15, leaving existing requirements unchanged.
- Pull-request text: compared the title, summary block and prose with this head and the merge-base diff; both additions, the tangent supplier and fingerprint record are disclosed.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 168 roadmaps, 1152 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read the main scope of NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory; general biextensions remain owned by AbelianSchemesAndArithmeticModuli A2, with no ownership change in this diff. Verified #9810's copy at `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 1264, and #9835's different A4.15 at line 2389; the description specifies their integration. The previous comparison of the open neighbouring roadmaps stands.

Source independence: changed passages only; one Check changed, with no new locator or source material. Zero passages compared against source text: SGA7VII, the enclosing section's sole locator, remains uncertified. No layer was added, removed or reordered, so the previous arrangement assessment stands.

Research link: README A4.2 relates vector extensions to Mazur–Messing (1974), through Maculan and Illusie, and to degree-one de Rham cohomology. CrystalsAndSyntomicWindowsPartII §3.5 uses A4.15 to construct notes and pulses on its stated route toward function-field Birch–Swinnerton-Dyer comparisons. This connection is recorded from the two READMEs.

Scope: mainstream mathematics — the added §A2.12 is the repair the previous review asked for; biextensions by `𝔾_m` are those of Grothendieck, SGA 7 I, Exposé VII (Springer LNM 288, 1972; venue as the bibliography gives it, text not opened). §A4.15 and the roadmap stand as in the previous review; a maintainer ruled the pull request in scope.

## Not verifiable

- SGA7VII, Exposé VII: settled as uncertified; its text and wording comparison remain unverified.
- Mazur–Messing, Springer LNM 370 (1974): not read; carried from the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: the only source the changed passages cite, SGA 7 I Exposé VII (`SGA7VII`, cited in §A2.12, `README.md` line 1200), is uncertified; its wording and arrangement were not compared with the new section.

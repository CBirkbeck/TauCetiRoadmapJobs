# Review of ModularSymbolsPadicLFunctions (pull request #7284 at 3d146e2)
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `b41d2ab`: one row of the supplier table, which now says that §1.3 uses AutomorphicLFunctionsAndLocalFactors §AL.5.2.2 and that §§2.5 and 4.1 use §AL.5.4.1. The row agrees with the *Needs:* lines of those three sections and with the supplier, and it repairs the previous report's first small correction. Accepted, with one small correction and one format note, both about text this pull request did not write and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: in §1.4 the sign decomposition is in §0.3, not §0.5

The proof of the norm relations (§1.4, line 1282) passes to signed symbols "using the Hecke equivariance and sign decomposition of §0.5". §0.5 gives the `Γ₁(N)` Hecke operators; the plus/minus decomposition is the target of §0.3. "The Hecke equivariance of §0.5 and the sign decomposition of §0.3" makes the pointer match. This pull request did not write the sentence, so a separate one can carry the change.

## N01 — Untouched text: three code spans in §1.4 close with `)` instead of a backtick

They are the `U_ℓ`-eigenvalue (line 1270), the normalized `T_ℓ` identity (line 1274) and the `η`-component (line 1294). Each leaves an odd number of backticks in its paragraph, so prose and code font are swapped to the paragraph's end. Replace each `)` by a backtick.

## Previous findings

- The previous report had no finding (R01, R02, …); its small corrections and format note follow.
- C01 (the table row leaves out §2.5) — repaired: the row reads "§1.3 for §AL.5.2.2, and §§2.5 and 4.1 for §AL.5.4.1", as the *Needs:* lines of §§1.3, 2.5 and 4.1 have it.
- C02 (the §0.5 pointer in §1.4) — not repaired; untouched text, carried as C01 above.
- N01 (three code spans in §1.4) — not repaired; untouched text, carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Supplier-table row for AutomorphicLFunctionsAndLocalFactors | every citation of `AL.5.` in the README | §AL.5.2.2: four citations, all in §1.3; §AL.5.4.1: one in §2.5, two in §4.1; contracts paragraph names both; none elsewhere | Pass |
| §4.1 two Euler factors, against §AL.5.4.1 | level 11, `p = 3`, `k = j = 0`, `ε(p) = 1`, roots of `X² + X + 3`; conductor `p^ν`, `ν ≥ 1` | `αβ = 3`, so `1 − β/3 = 1 − 1/α` and the product is `(1 − 1/α)²` on both sides; ramified: both character values 0, factor 1, prefactor `α^(−ν)` | Pass |
| §2.5 interpolation factor, against §AL.5.4.1 | unramified `χ`, `n = 0`; `α = 1`, `k = j = 0` | first factor `1 − χ(p)p^j/α` from the distribution relation, second `1 − χ⁻¹(p)ε(p)p^(k−j)/α` from `β = ε(p)p^(k+1)/α`; `α = 1` gives 0 on both sides | Pass |

The rows for untouched statements stand as in the previous review, of `b41d2ab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier table (cited for §1.3) | AutomorphicLFunctionsAndLocalFactors §AL.5.2.2 | yes | yes: stabilization coefficient, `U_p` relation, L-series factor relation | heading "AL.5.2.2 The complex stabilization coefficient" |
| Supplier table (cited for §§2.5 and 4.1) | AutomorphicLFunctionsAndLocalFactors §AL.5.4.1 | yes | yes: two-factor product, value 1 at ramified characters, separate prefactor `α^(−ν)` | heading "AL.5.4.1 The ordinary `GL₂` interpolation factor" |

- Source locators read beside the changed passage: none; the changed row cites no source. The seeded sample's targets 2.5 and 4.1 were checked where the row names them; the other targets are untouched.
- Cross-roadmap citations resolved: 2 (§§AL.5.2.2 and AL.5.4.1, at this head, where the supplier's folder is the pull request's own and is unchanged since `b41d2ab`).
- Record of the roadmap: 5 layers at the merge base and at the head; no heading, item or Lean declaration removed, added or retitled.
- Dependency check: `86 roadmaps, 354 edges, 0 problem(s)`. Section check: `0 finding(s) against c1c913c51960`. Citation-sign check: 0 problems. The head merges into `main` without a conflict.
- Automatic checks: all passed. `Suggested.lean` is unchanged and elaborates with two `sorry` warnings (lines 75 and 100) and no error.
- Files changed outside the folder since `b41d2ab`: three of the pull request's own roadmap folders and its fingerprint-change record; nothing else.
- The pull request's text: the bullet on this roadmap (§AL.5.4.1, §AL.5.2.2) agrees with the head; the title and description need no change for this folder.
- Filed text: none found.

Overlap check: read PadicFamilies (on main and at #3027), ModularIwasawaMainConjectures, ModularForms and OrdinaryAutomorphicFormsAndModularityLifting as in the previous review; the changed row shares no object with them. PadicFamilies and ModularIwasawaMainConjectures cite this roadmap for single-form symbols, periods and measures; families belong to PadicFamilies.

Source independence: changed passages only; 1 changed passage (a table row of citations) compared with 0 sources, since it carries no source wording; largest share [PS], as in the full review; contents not compared again (no layer added, removed or reordered).

Research link: the roadmap builds the overconvergent modular symbols and p-adic L-functions of Pollack–Stevens (2011) and the critical-slope theory of Bellaïche (2012), with Mazur–Tate elements (1987) at finite level; the changed citations concern the Euler factors of the interpolation formula. Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are stated in Pollack–Stevens, Ann. Sci. Éc. Norm. Supér. (2011), and Bellaïche, Invent. Math. 189 (2012); venues as the README's references give them, not verified again this round.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the fingerprint report could not be made, so they were not compared with the changes.

## Source issues

- none

## For the human reviewers

- none

# Review of ModularSymbolsPadicLFunctions (pull request #7284 at 6aafb9b)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 40 changed lines since `7bd4391`. The change narrows this roadmap's nine citations of AutomorphicLFunctionsAndLocalFactors from the layer AL.5 to §AL.5.2.2 and §AL.5.4.1; both sections exist at this head and state what §§1.3, 2.5 and 4.1 use, with the same root, character and exponent conventions, and no statement, heading or Lean declaration changes. Accepted, with three small corrections (the description's first two bullets describe changes this head does not contain; no merge order is stated against #7285, which conflicts in this README; one pointer in untouched text) and one format note, none blocking; nothing is left for a human to decide.

## C01 — The description's first two bullets describe changes that this head does not make

A reader of the description expects whole-layer citations of AL.0–AL.5 to be gone across the roadmaps and Fourier-theory citations to be repointed, and would look for neither afterwards. The description says "Replace whole-layer and multi-layer citations across `AL.0`–`AL.5` with the specific results each roadmap uses" and "Where a cited layer passed through Fourier theory, cite its owner directly. `AnalyticNumberTheoryPartII` §5.3g supplies …". The head changes three files only: this roadmap's README (AL.5 → §§AL.5.2.2, AL.5.4.1), the layout of §AL.5.2.2 in AutomorphicLFunctionsAndLocalFactors, and two *Needs:* lines of AutomorphicGaloisRepresentations. No line of the pull request mentions §5.3g, and whole-layer citations stand unchanged elsewhere (AbelianSurfacesModularity line 58 cites AL.3 and AL.4; AutomorphicSpectralTheory line 1349 cites AL.0 and Layer AL.1).

Text that would be right for the first two bullets: "Replace the whole-layer citations of `AL.5` in `ModularSymbolsPadicLFunctions` with the two sections it uses", dropping the Fourier-theory bullet, or restore the commits those bullets describe.

## C02 — No merge order is stated against #7285, which changes the same *Needs:* line

Pull request #7285 (Narrow LocallyAnalyticDistributions roadmap citations) rewrites, in the *Needs:* paragraph of "Interpolation and uniqueness of the p-adic L-function" (§2.5, lines 1636–1640), "LocallyAnalyticDistributions Layer 2" to "§2.1" on the line directly above the AL.5 citation this pull request rewrites; a trial merge of the two heads conflicts in `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md`. The two changes are independent in content (each narrows a different supplier), so either order works: say in one of the two descriptions which merges first, and rebase the other on it.

## C03 — Untouched text: `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md`, §1.4, line 1282: the sign decomposition is in §0.3, not §0.5

The last step of the proof of the norm relations passes to signed symbols "using the Hecke equivariance and sign decomposition of §0.5". §0.5 gives the `Γ₁(N)` Hecke operators and their commutation with `ι`; the plus/minus decomposition is the target of §0.3, which the section's own *Needs:* line already lists. "The Hecke equivariance of §0.5 and the sign decomposition of §0.3" makes the pointer match. This pull request did not write the sentence; it is for a separate one.

## N01 — Untouched text: `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md`, §1.4, lines 1270, 1274 and 1294: three code spans close with `)` instead of a backtick

The `U_ℓ`-eigenvalue (line 1270), the normalized `T_ℓ` identity (line 1274) and the `η`-component (line 1294) each leave an odd number of backticks in their paragraph, so the rendered page swaps prose and code font to the paragraph's end. Replace each `)` by a backtick, in a separate pull request.

## Previous findings

- The previous report (on another pull request, since merged) carried no finding. Its small correction (the §0.5 pointer in §1.4) and its format note (three unclosed code spans in §1.4) are not repaired; both lie in text this change does not touch and are carried above as C03 and N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.3 `p`-stabilisation, against §AL.5.2.2 | general `n`; `n = p`; `n = pm` | both: `a_n(f_α) = a_n − βa_{n/p}`; `a_p(f_α) = a_p − β = α`; `a_{pm} − βa_m = α(a_m − βa_{m/p})` from `α+β = a_p`, `αβ = ε(p)p^{k+1}` | Pass |
| §1.3 root conventions | `α = 0`; `p ∤ N` | README: `α ≠ 0` since `αβ = ε(p)p^{k+1} ≠ 0`; supplier: nonzero root, `β = ε(p)p^{k+1}/α`; same pair | Pass |
| §1.3 L-functions of stabilised forms | `χ = 1`; `χ` of conductor `p^n`, `n ≥ 1`; `s = j+1`; `k = j = 0`, `ε(p) = 1` | supplier factor `1 − βχ⁻¹(p)p^{−s}`: `1 − βp^{−s}`; `1` (zero-extended `χ⁻¹(p) = 0`); `βp^{−j−1} = ε(p)p^{k−j}/α`; `1 − 1/α` | Pass |
| §2.5 interpolation, second Euler factor | `n = 0`; `n ≥ 1` | `e·(1 − ε(p)p^{k−j}/α) = (1 − p^j/α)(1 − ε(p)p^{k−j}/α) = E_p(1, j)` of §AL.5.4.1; `E_p = 1`, prefactor `α^{−n}` separate in both | Pass |
| §4.1 two Euler factors, against §AL.5.4.1 | general `ϕ`, `j`; level 11, `p = 3`, `j = 0`; `ν ≥ 1`; `α = 1` | README `(1 − ϕ(p)p^j/α)(1 − ϕ̄(p)ε(p)p^{k−j}/α)` = supplier `E_p(ϕ, j)` term by term; `(1 − 1/α)²`, `α` unit root of `X²+X+3`; `1`; `0` | Pass |
| §4.1 refinement `f_β` | swap `α ↔ β` | `β^{−ν}(1 − ϕ̄(p)ε(p)p^{k−j}/β)(1 − ϕ(p)p^j/β)`; supplier: changing `α` changes the correction (its API bullet 3) | Pass |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 `p`-stabilisations of a newform (text and *Needs:*) | AutomorphicLFunctionsAndLocalFactors §AL.5.2.2 | yes, at this head and on main | yes: coefficient formula, identities at indices prime to and divisible by `p`, `U_p`-eigenrelation, L-series factor relation, compatibility with the complex embedding | good prime, nonzero root, as §1.3 |
| §1.3 L-functions of `p`-stabilised forms (text and *Needs:*) | AutomorphicLFunctionsAndLocalFactors §AL.5.2.2 | yes | yes: factor relation, half-plane then meromorphic; ramified `χ` gives factor 1 (its Check) | — |
| §2.5 Interpolation and uniqueness (*Needs:*) | AutomorphicLFunctionsAndLocalFactors §AL.5.4.1 | yes | yes: `E_p(χ, j)`, `E_p = 1` for `ν > 0`, the `p`-level form has the first factor only | used for `p ∤ N` only, as the supplier assumes |
| §2.5 Interpolation and uniqueness (*Needs:*, the citation itself unchanged in the changed paragraph) | LocallyAnalyticDistributions Layer 2 (Amice–Vélu–Višik) | yes, on main; this pull request does not change that folder | yes: §2.1 "The Amice–Vélu–Vishik extension and uniqueness theorem" gives that two distributions of order `r` agreeing on locally polynomial functions of degree `≤ N` coincide when `r < N + 1`; the use is `r = h`, `N = k`, `h < k + 1` | the one section used is §2.1; the supplier's sharpness example (`r = N + 1`) matches the strict bound here |
| §4.1 The two Euler factors at `p` (text and *Needs:*) | AutomorphicLFunctionsAndLocalFactors §AL.5.4.1 | yes | yes: the two-factor product and both specialisations | — |
| Scope and ownership ("… §AL.5.2.2 supplies …. Its §AL.5.4.1 supplies …") | AutomorphicLFunctionsAndLocalFactors §§AL.5.2.2, AL.5.4.1 | yes | yes, as above | prose, not a *Needs:* line |
| Supplier table row | AutomorphicLFunctionsAndLocalFactors AL.5.2.2, AL.5.4.1 with titles | yes | titles equal the headings | — |

- Cross-roadmap citations resolved: 9 changed citations, to 2 sections, each opened at this head (the supplier's §AL.5.2.2 changes in layout only in this pull request; §AL.5.4.1 is as on main).
- Source locators: the changed sentences carry none; no source text was compared this round.
- Seeded sample: of the fifteen sampled targets only §1.3 lies in changed text; its changed sentences are the supplier citations checked above.
- Record of the roadmap: 5 layers at the merge base and at the head; no heading, layer, item or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 52 roadmaps, 188 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 75 and 100), no error; the file is unchanged, so signatures were not compared again.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Files changed outside the folder: `TauCetiRoadmap/AutomorphicGaloisRepresentations/README.md` and `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md`, both the pull request's own folders with their own reviews; nothing else.

Overlap check: read PadicFamilies, ModularIwasawaMainConjectures, ModularForms; nothing shared by the change (none states the complex stabilization coefficient or the ordinary `GL₂` interpolation factor, whose single owner is AutomorphicLFunctionsAndLocalFactors; the first two cite this roadmap's §§1.1, 1.3, 2.5 and 4.3, which keep their ids).

Source independence: changed passages only; 4 changed passages compared with the supplier sections they cite and with 0 sources (they carry no source locator and add no source-derived wording); largest share [PS], as counted when the roadmap was reviewed in full; contents not compared (no layer added, removed or reordered).

Research link: the roadmap builds the overconvergent modular symbols and p-adic L-functions of Pollack–Stevens (2011) and the critical-slope theory of Bellaïche (2012), with Mazur–Tate elements (1987) at finite level; the changed citations concern the Euler factors of the interpolation formula. Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are stated in Pollack–Stevens, Ann. Sci. Éc. Norm. Supér. (2011), and Bellaïche, Invent. Math. 189 (2012); venues as the README's references give them, not verified again this round.

## Not verifiable

- [PS] §8, p. 35, [RJW] Appendix B.2, p. 79, and [Bellaïche] §1.4.3, `(5)`, p. 8, stand in sentences of §§1.3 and 4.1 next to the changed ones; they are untouched, their texts are not among the cached sources, and they were not read this round.

## Source issues

- none

## For the human reviewers

- none

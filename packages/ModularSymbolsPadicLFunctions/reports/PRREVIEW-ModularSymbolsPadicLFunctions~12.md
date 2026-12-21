# Review of ModularSymbolsPadicLFunctions (pull request #7285 at de2081b)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 24 lines changed since `c60d14a`. The one finding of the previous review is repaired: §2.4 now cites LocallyAnalyticDistributions §4.16 for the slope decomposition and its uniqueness, with §4.14 for the slope summands, in the sentence, the *Needs:* line, the Layer 2 Dependencies and the scope bullet. The four small corrections that concerned this change are repaired as well, and the new derivation of complete continuity in §2.2 is correct. Two small corrections (one in untouched text) and one format note remain, none blocking; nothing is left for a human to decide.

## C01 — The supplier table row for LocallyAnalyticDistributions still lists §1.1 and omits §4.14

The row "Supplied by LocallyAnalyticDistributions" (line 2828) reads "§§0.0, 0.1, 0.3, 1.1, 1.2, 1.4, 2.1, 2.3, 3.3 and 4.1–4.2, 4.7–4.8, 4.15–4.16". After this change no *Needs:* line and no Dependencies paragraph of the roadmap cites §1.1 (the Layer 4 paragraph now says §1.2 alone), while §2.4 and the Layer 2 Dependencies now cite §4.14, so the table disagrees with the lines it summarises. Write "§§0.0, 0.1, 0.3, 1.2, 1.4, 2.1, 2.3, 3.3 and 4.1–4.2, 4.7–4.8, 4.14–4.16". The same §4.14 is missing where LocallyAnalyticDistributions names this roadmap among its consumers ("the operator theorems of §§4.1, 4.7–4.8 and 4.15–4.16").

## C02 — Untouched text: `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md`, §1.4, line 1283: the sign decomposition is in §0.3, not §0.5

The proof of the norm relations passes to signed symbols "using the Hecke equivariance and sign decomposition of §0.5". §0.5 gives the `Γ₁(N)` Hecke operators; the plus/minus decomposition is the target of §0.3, which the section's *Needs:* line lists. "The Hecke equivariance of §0.5 and the sign decomposition of §0.3" makes the pointer match. For a separate pull request.

## N01 — Untouched text: `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md`, §1.4, lines 1271, 1275 and 1295: three code spans close with `)` instead of a backtick

Each of the three lines carries an odd number of backticks (5, 5 and 1), so the rendered paragraph swaps prose and code font. Replace each stray `)` by a backtick, in a separate pull request.

## Previous findings

- R01 — repaired: "the slope decomposition of LocallyAnalyticDistributions §4.16, by uniqueness of slope decompositions"; *Needs:* "§§4.1, 4.7–4.8, 4.14 and 4.16"; Layer 2 Dependencies "4.14–4.16"; scope bullet "§§4.1–4.2, 4.7–4.8, 4.14 and 4.16".
- C01 — repaired: complete continuity is now derived ("recentering at each smaller disc and truncating the Taylor series"), §0.3 is cited only for "the step `A[1] → A[1/p]`", density by the Weierstrass-domain presentation.
- C02 — partly repaired: Layer 4 Dependencies say "§1.2", Layer 3 "§§1.4, 2.1, 2.3, 3.3 and 4.15–4.16"; the supplier table row still lists §1.1 (C01 above).
- C03 — repaired: the description's "Merge order" paragraph says "Merge this PR before #7284 … Carry both citations forward when updating #7284".
- C04 — repaired: the supplier contract now places the Amice–Vélu–Višik theorem under §2.1 and says "§2.3 supplies the several-variable uniqueness and ray-class adapters".
- C05 — not repaired: untouched text, "the Hecke equivariance and sign decomposition of §0.5"; carried as C02.
- N01 — not repaired: untouched text, the three lines still have an odd number of backticks; carried as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.4 `e_ord` = slope-zero summand (now cites §4.16, §4.14) | `u = diag(1, p)`; `u = diag(1, −1)`, `p` odd; `u = 0` | `X_ord = Ke₁`, slope-`≤ 0` summand `Ke₁` (`v_p(p) = 1 > 0`); `X_ord = K²` = slope-`≤ 0` summand (both `v_p = 0`); `X_ord = 0`, zero eigenvalue outside every window | Pass |
| §2.2 complete continuity of `A[r₁] → A[r₂]`, `r₁ > r₂` | `r₁ = 1, r₂ = 1/p`; `r₁ = p^{1/2}, r₂ = 1`; general | centre `a ∈ ℤ_p`: `|c_n| r₁^n ≤ ‖f‖`, tail beyond `N` on radius `r₂` is `≤ ‖f‖(r₂/r₁)^N → 0`; truncation has rank `≤ N·#discs`; supplier §0.3 states radius `h → h + 1`, i.e. `1 → 1/p` | Pass |
| §2.2 dense image | `r₂ = p^{−m}`, `g = ∏_{a mod p^m}(z − a)` | at distance `ρ < p^{−m+1}` from `a`: `|g| = ρ·C`, `C = ∏_{a′≠a}|a − a′|` independent of `a`; so `{|g| ≤ r₂C}` is the smaller union: a Weierstrass domain | Pass |
| Supplier contract: Amice–Vélu–Višik under §2.1 | `r = N + 1`; `r < N + 1` | supplier §2.1: unique for `r < N + 1`, `d^{N+1}δ₀` of order `N + 1` kills degree `≤ N`; README the same | Pass |

Rows for untouched statements stand as in the previous review, of `c60d14a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 restriction maps (text) | LocallyAnalyticDistributions §0.3 (Compact restriction to a smaller radius) | yes | yes: completely continuous restriction from radius `h` to `h + 1`, the step `A[1] → A[1/p]` | density and general radii now derived in the text |
| §2.4 text | LocallyAnalyticDistributions §4.16 | yes | yes: Fredholm factorization and numerical summands; Uniqueness of the h-slope decomposition | — |
| §2.4 *Needs:* | LocallyAnalyticDistributions §§4.1, 4.7–4.8, 4.14 and 4.16 | yes | yes: §4.1 complete continuity; §§4.7–4.8 root projectors and kernels; §4.14 finite projective slope summands (adapters); §4.16 uniqueness | — |
| Layer 2 Dependencies | LocallyAnalyticDistributions §§0.0, 0.1, 0.3, 2.1, 4.1, 4.7–4.8 and 4.14–4.16 | yes | each id is cited by a *Needs:* line of §§2.2, 2.4 or 2.5 | — |
| Layer 3 Dependencies | LocallyAnalyticDistributions §§1.4, 2.1, 2.3, 3.3 and 4.15–4.16 | yes | §1.4 by §3.0, §§2.1 and 2.3 by §3.2, §3.3 and §§4.15–4.16 by §3.0 and §3.1 | — |
| Layer 4 Dependencies | LocallyAnalyticDistributions §1.2 | yes | yes: Series on the open disc, cited by Pollack's half-logarithms | — |

- Cross-roadmap citations resolved: the 6 changed citation lists above, to 14 sections of LocallyAnalyticDistributions, each heading and the cited targets of §§0.3, 4.14 and 4.16 opened at this head.
- Source locators: the changed sentences carry none of their own; no source text was compared. Seeded sample: of the fifteen targets only §2.4 holds changed lines, a supplier citation, checked above.
- Record of the roadmap: 5 layers at the merge base and at the head; no heading, layer, item or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 55 roadmaps, 199 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 75 and 100), no error; the file is unchanged since the previous review.
- Fingerprint changes: 18 units of this folder, all recorded and read as editorial. The own-text changes (§§2.2, 2.4, 2.5, 3.2, 4.2) narrow or correct citations to sections that the whole-layer citations on the base contained, and §2.2 gains a derivation of a claim it already made; no hypothesis or conclusion changes.
- Files changed outside the folder: only the pull request's other roadmap folders and its fingerprint-change record. `metadata.toml`: `topic = "math.NT"`, `core = true`.
- The pull request's text: the title, the sentence on ModularSymbolsPadicLFunctions and the merge-order paragraph agree with the head; no section, headline or supplier is added or removed.

Overlap check: read PadicFamilies, ModularIwasawaMainConjectures, ModularForms; nothing shared by the change (the analytic objects cited are owned by LocallyAnalyticDistributions alone; the conflicting head of #7284 has a stated order).

Source independence: changed passages only; 5 changed passages compared with the supplier sections they cite and with 0 sources (they carry no source locator and add no source-derived wording); largest share [PS], as counted when the roadmap was reviewed in full; contents not compared (no layer added, removed or reordered).

Research link: the roadmap builds the overconvergent modular symbols and p-adic L-functions of Pollack–Stevens (2011) and the critical-slope theory of Bellaïche (2012), with Mazur–Tate elements (1987) at finite level; the changed citations concern the admissibility and operator-theoretic inputs. Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are stated in Pollack–Stevens, Ann. Sci. Éc. Norm. Supér. (2011), and Bellaïche, Invent. Math. 189 (2012); venues as the README's references give them, not verified again this round.

## Not verifiable

- [PS] Lemma 5.5, Proposition 5.6 and §§5.2–5.3 stand in sentences next to the changed citations of §2.4; they are untouched, the text is not among the cached sources, and it was not read this round.
- The description's counts of prerequisite units (1,340 to 485 for §2.2) were not recomputed.

## Source issues

- none

## For the human reviewers

- none

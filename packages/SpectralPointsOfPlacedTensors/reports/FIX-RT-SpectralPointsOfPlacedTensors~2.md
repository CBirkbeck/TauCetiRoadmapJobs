# FIX-RT-SpectralPointsOfPlacedTensors~2: red-team round 2 repaired

Both passes accepted the roadmap. Between them they raise no finding (no F or R item), two small
corrections and three format notes. All five were checked against the sources, the sibling
roadmaps and the pins, and all five are applied. None is disputed. The edits touch
`packages/SpectralPointsOfPlacedTensors/README.md`, one docstring of `Suggested.lean` and the OAI26
locator in `sources.toml`. `additions.json` stays `{"additions": []}` and `plan.json` is unchanged.

## RT-SpectralPointsOfPlacedTensors~2a/C01 (small correction) — applied

Scope, nearby-words paragraph: "InjectiveMetricSpacesAndTightSpans and L1MetricsAndTheCutCone use
variants of it" → "InjectiveMetricSpacesAndTightSpans uses a variant of it with a constant, and
L1MetricsAndTheCutCone names it as not treated". At their open heads: L1MetricsAndTheCutCone README
line 457 ("Not treated: … the four-point condition"); InjectiveMetricSpacesAndTightSpans line 29
(constant δ).

## RT-SpectralPointsOfPlacedTensors~2a/N01 (format note) — applied

Line "From TauCetiRoadmap.AsymptoticSpectra", 1.3: "`isCompact_asymptoticSpectrum`, `abstractRank`,
used in 2.1" → "`isCompact_asymptoticSpectrum`, used in 2.1; `abstractRank`, used in 2.2 through
`abstractRank_restrictLE` (3.1)". The route of 2.1 uses only compactness (step 1). The *Needs:* line
of 2.2 lists `abstractRank_restrictLE`.

## RT-SpectralPointsOfPlacedTensors~2b/C01 (small correction) — applied

8.3 Locators gain "in its last paragraph (p. 26) with the proof of Lemma 5.1 (p. 23), the limit
h ↓ 0 of step 2, its translation invariance and the lower bound of step 7".
Conventions "Sources" now claim only step 7's upper bound and step 8 as original. Manifest adds
Lemma 5.1. Evidence: OAI26 line 1191–1195, 1031–1045.

## RT-SpectralPointsOfPlacedTensors~2b/N01 (format note) — applied

4.1, second Check: added "In the format (N, N, N) with N ≥ 2" and "(N, N) in every characteristic".
Check: N = 2, characteristic 2: T + U = e₁e₀e₁ + e₀e₁e₁ has rank 2 across {1} and {2}. N = 1
fails (T = U: averages 0, or T + U = 0 in characteristic 2).

## RT-SpectralPointsOfPlacedTensors~2b/N02 (format note) — applied

Layer 8 now writes bodies and finite sets as M, M′ instead of K, K′: the Steiner formula (8.1) and
8.3 steps 3–6, where (2k, 2k′) becomes (2x, 2x′), (x, x′) ∈ M × M′. Same change in the
`firstIntrinsicVolume` docstring and the "From Tau Ceti" `TauCeti.intrinsicVolume` line. M was
unused in Layer 8.

## Checks

- **Elaboration.** I ran `lake env lean packages/SpectralPointsOfPlacedTensors/Suggested.lean` from
  the content checkout in 1.9 s. It gave 0 errors and 9 warnings, all of them `declaration uses
  'sorry'` (lines 98, 115, 129, 160, 241, 248, 269, 297, 339). No `TauCeti.*` object file was
  missing.
- **Signatures.** A scratch copy of the file had `#check @name` appended for all 22 declarations
  and was elaborated once. After whitespace normalisation, each type is identical to the one
  recorded in `signatures.md`: 22 of 22 equal. The only Lean edit is inside a docstring. The
  recorded "looks dropped" lead, `[Field K]` on `pad`, is unchanged and harmless, since the body of
  `pad` uses no field structure. Both passes noted this too.
- **Dependency check** (`gate --depcheck … --movable --content …`):

      depcheck: 36 roadmaps, 130 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- **Scratch gate.** I copied README.md, Suggested.lean and metadata.toml into a scratch git
  repository and ran `gate . SpectralPointsOfPlacedTensors --base HEAD~1`. Every count was 0 and
  the gate reported `OK`.

## Adversarial pass on the changed text

| statement | instances tried, values | result | change |
|---|---|---|---|
| Scope: who uses the four-point condition | L1MetricsAndTheCutCone head line 457: "Not treated: tree metrics and the four-point condition"; InjectiveMetricSpacesAndTightSpans head line 29: four-point condition "with constant δ"; CATZeroSpaces (main) line 209: Gromov's condition stated in a remark | the new sentence matches all three | sentence corrected |
| Contract 1.3 | 2.1 steps 1–5: compactness in step 1 and no abstract rank; 2.2 *Needs:* `abstractRank_restrictLE`; AsymptoticSpectra 3.1 (main) "the rank of t for restriction is `tensorRank t`" | true | line corrected |
| 4.1 non-example | N = 2, char 0: across {1}, e₀ ↦ 2e₀e₀ + e₁e₁ and e₁ ↦ e₀e₁, rank 2; char 2: e₀ ↦ e₁e₁ and e₁ ↦ e₀e₁, rank 2; T has ranks (N, 1), U has (1, N); the gap between log₂N and (log₂N)/2 is unbounded in N; N = 1: T = U = e₀e₀e₀, averages 0, 0, 0 (char ≠ 2), T + U = 0 (char 2) | true for N ≥ 2, false for N = 1 | N ≥ 2 and one format stated |
| 8.3 locator | OAI26 p. 26 (line 1191–1195): δ(tK)/t is nondecreasing, and the homogeneous system at t ↓ 0 comes from the proof of Lemma 5.1; p. 23 (line 1036–1041): a convex function of a common translation that is bounded above is constant, and the limit inherits convexity and translation invariance; the lower bound δ(K) ≥ lim_(t↓0) δ(tK)/t = W(K) follows | the locator matches the text | locator added |
| Conventions "Sources" | steps 7 (upper bound) and 8 use the base point in the relative interior and the sets Q_k, which have no counterpart in OAI26 (its route takes t → ∞, which a convex C does not allow); step 2 uses OAI26's limit at another base point | narrowed claim is true | claim narrowed |
| Rename K → M in Layer 8 | Steiner formula vol_d(M + r·B) = Σ κ_(d−j)V_j(M)r^(d−j) unchanged in content; step 3: (i) with the pairs (2x, 2x′) at t = 1/2 gives the hull of M + M′ against 2M and 2M′, so D(M + M′) ≤ D(M) + D(M′) by homogeneity; no other M occurs in 668–750 | consistent | letters changed |

## Citations touched

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | InjectiveMetricSpacesAndTightSpans | open pull request head | yes | named as a non-owner; uses the condition with constant δ |
| Scope and ownership | L1MetricsAndTheCutCone | open pull request head | yes | named as a non-owner; lists the condition as not treated |
| Exact supplier contracts | AsymptoticSpectra 1.3, 3.1 | yes (main) | yes | `isCompact_asymptoticSpectrum`, `abstractRank`, `abstractRank_restrictLE` |

## For the maintainer

- `design/plan.json` (target 8.3, "where") still says "steps 2, 7 and 8 are original here". This
  repair may change only the plan's `gaps` list, so that text stays. The README and `sources.toml`
  now carry the corrected provenance.
- No Lean name changed, and no id or heading changed. No other roadmap is affected.
- Layer 9 (route of 9.2) keeps the constant K₀ from 2.2. It is a subscripted constant, not the
  field, and lowercase k is already taken there as the index of X_k.
- Pass a's first question asks whether the copying inequality 7.2(b) could be stated in Lean.
  Pass a calls this a question, not a finding, so nothing was changed. My answer: the proposed form,
  with labelling maps π_i on the grouped index sets, is equivalent to the README's (b) up to ≈. To
  see this, split each `Fin (T.dim i)` into the fibres of π_i, pad them to `Fin q × Fin m_i`, and
  note that zero-extension of indices is ≈ the identity. So the form could be adopted; whether this
  encoding counts as ad hoc is the author's decision. Pass a's second question found no gap in
  8.3, and nothing follows from it.
- Ownership against open pull requests was checked for the two open roadmaps named in the scope
  paragraph, at their heads.

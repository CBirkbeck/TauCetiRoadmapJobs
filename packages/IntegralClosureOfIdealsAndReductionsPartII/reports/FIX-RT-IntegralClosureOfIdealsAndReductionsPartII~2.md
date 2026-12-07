# FIX-RT-IntegralClosureOfIdealsAndReductionsPartII~2

This round repairs red-team round 2 (passes a and b) of `packages/IntegralClosureOfIdealsAndReductionsPartII`.

Both reviews accept the roadmap and raise no finding (no R or F item). They list two small
corrections (a/C01, b/C01) and one format note (b/N01). a/C01 and b/N01 concern the same passage, the
route of §12.5 (i), so a single edit of that passage settles both. Each still has its own section
below. I checked every item against the sources and applied all three; none is disputed. Neither
review's "For the human reviewers" section was acted on. Only `README.md` changed.

## RT-IntegralClosureOfIdealsAndReductionsPartII~2a/C01 (small correction) — applied

Old: the formula `⋂ₙ (Iⁿ)‾ = ⋂ {P minimal : I + P ≠ R}` appeared only inside (b)'s citation, and the
route of (i) used "the intersection formula quoted in (b)". New: item §12.5 (j) states it, with its
local case and a route. (b) and (i) cite (j); *Needs:* gains §§5.1, 7.1, 7.2; one new Check.

Verification. The formula is HS Exercise 5.15 (huneke-swanson line 5256). HS's proof of Lemma 5.4.4 (2)
cites it (huneke-swanson line 4893), and the proof of Theorem 5.4.5 uses only Lemma 5.4.4
(huneke-swanson line 4906).

- Route of `⊇`: base §1.5 modulo each minimal prime.
- Route of `⊆`: if `I ⊆ P`, the closure of `0` in the domain `R/P` is `0` (§5.1). Otherwise a discrete
  valuation ring centred on a maximal ideal containing `I(R/P)` (§7.1 (c)) gives `v(x̄) ≥ n` for
  every `n` (§7.2).
- The new item takes the next free letter, so no id moves. Layer 7 precedes Layer 12, so no cycle
  arises.
- New Check: `k × k` with `I = k × 0`. The intersection is `k × 0`, not the nilradical `0`, because
  the minimal prime `0 × k` has `I + P = R`.

## RT-IntegralClosureOfIdealsAndReductionsPartII~2b/C01 (small correction) — applied

§11.2 (c) now carries its own locators. Old: "finite `R`-module;". New: "finite `R`-module (Stacks,
Lemma 10.162.10 (4); HS Corollary 4.6.2 (1) states it for a domain, and the reduced case follows from
the domain case by the product decomposition of §6.5 with `I = 0` and by (a));". The route names §6.5
for the product decomposition, and *Needs:* gains §6.5.

Verification.

- HS Corollary 4.6.2 is stated for a Noetherian semi-local domain (huneke-swanson line 3646).
- Stacks Lemma 10.162.10 (4) (stacks-algebra line 21001) states (c) as written: for every analytically
  unramified Noetherian local ring. It was already in the section's list of sources, but not
  attached to (c).
- HS Corollary 2.1.13 (huneke-swanson line 1543), which §6.5 restates, is the product decomposition.

Pattern. §10.2 (e) already derives its reduced case "by the product decomposition of §6.5". §11.2 (d)
states the domain case (Stacks 0331) and the reduced case separately, and its route derives the
latter through (a). No other statement cites a domain-only locator for a more general claim.

## RT-IntegralClosureOfIdealsAndReductionsPartII~2b/N01 (format note) — applied

Old: the source's steps, letters and single exponent `k`. New: the route of §12.5 (i)'s second claim
chooses `x` from the other primary components of `0` and gets `x ∉ (I^k)‾` from (j). It takes
`P^c ⊆ I + p`, so that `xP^{2cn} ⊆ Iⁿ ⊆ J` while `x ∉ J`, and concludes that `P` is associated to
`J`.

Recomputed on `k[[x, y]]/(xy)` with `p = (y)`, `P = m`, `I = (x)` (see the table).

## Adversarial pass on the changed and new statements

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §12.5 (j) | zero ring; `I = R`; field, `I = 0`; `k[x]`, `I = (x)` | no minimal prime: `R = 0` vs `0`; `R` (empty intersection) vs `(Rⁿ)‾ = R`; `0` vs `0̄ = 0`; `0` vs `⋂ (xⁿ) = 0` | true |
| §12.5 (j) | `k × k`, `I = k × 0`; `k × k[x]`, `I = k × (x)` | `k × 0` (only `k × 0` has `I + P ≠ R`) vs `(Iⁿ)‾ = I`; `k × 0` vs `⋂ k × (xⁿ) = k × 0` | true; nilradical `0` would be wrong |
| §12.5 (j) | `k[ε]/(ε²)`, `I = 0` and `I = (ε)`; `k[x, y]/(xy)`, `I = (x)` | `(ε)` vs `0̄ = (ε)` and `(ε)` vs `(εⁿ)‾ = (ε)`; `(x) ∩ (y) = 0` vs elements of `(x)` whose image in `k[x]` lies in every `(xⁿ)`, that is `0` | true |
| §12.5 (j), local case | `k[[x, y]]/(xy)`, `I = (x)`; `k[ε]/(ε²)`, `I = (ε)` | nilradical `0` vs `0`; `(ε)` vs `(ε)` | true |
| route of (j), `⊆` | `I ⊆ P`: `k × k`, `P = k × 0`; `I ⊄ P`: `k[x]`, `P = 0`, `M = (x)`, `V = k[x]_{(x)}` | closures of `0` in the field `k` are `0`; `v(f) < ∞` for `f ≠ 0`, against `v(f) ≥ n` for all `n` | sound; `I + P ≠ R` gives `ID` proper |
| route of §12.5 (i), second claim | `k[[x, y]]/(xy)`, `p = (y)`, `P = m`, `I = (x)` | `0 = (x) ∩ (y)`, `x ∉ (y)`, `xy = 0`; `x ∉ (x^k)‾ = (x^k)` needs `k = 2`; `c = 1`, `m^{2n} ⊆ (xⁿ, yⁿ)`, `x·m^{2n} ⊆ (xⁿ)`; `(xⁿ) : x = (x^{n−1}, y)`, `m`-primary for `n ≥ 2`; for `n = 1` the colon is `R` | holds for `n ≥ k = 2` only, as stated |
| route of §12.5 (i), second claim | `k[x, y]`, `p = 0`, `I = (x)`, `P = (x)` | `x = 1`, `k = 1`, `c = 1`; `P^{2n} ⊆ Iⁿ ⊆ J`, `1 ∉ J`; `J = (xⁿ)` in the discrete valuation ring `R_{(x)}` has `Ass = {(x)}` | holds |
| §11.2 (c) | `k[x, y]_{(x, y)}/(xy)`; a field; `k[[x]]`; `k[ε]/(ε²)` | `R̄` is the semilocal ring of `k[x] × k[y]` at the origins, finite, as `∏ (R/Pᵢ)‾`; `R̄ = R`; `R̄ = R`; excluded (not reduced) | true; Stacks 10.162.10 (4) states it as written |
| §12.5 (b) citation | HS proof of Theorem 5.4.5 read | uses Lemma 5.4.4 only; Lemma 5.4.4 (2) uses Exercise 5.15 | "(i) and (j)" is right |
| §12.5 (j) Check | `k × k`, `I = k × 0` | `I² = I`, `I` prime: `(Iⁿ)‾ = I`; `I + (0 × k) = R`; intersection over all minimal primes `(k × 0) ∩ (0 × k) = 0 ≠ k × 0` | true |

The *Needs:* lines were rechecked by hand against the new route text. §12.5 cites §§5.1, 7.1 (c), 7.2
and base §1.5, and all are now listed. §11.2 cites §6.5, which is now listed. The layer Dependencies
already cover these sections (Layer 12: Layers 5–11; Layer 11: Layers 6, 9).

## Checks

- **Elaboration.** I ran `lake env lean` on `packages/IntegralClosureOfIdealsAndReductionsPartII/Suggested.lean` from the content
  checkout. It exits 0 with no errors and 18 warnings, each "declaration uses `sorry`" (the 18
  theorems). `Suggested.lean` is unchanged in this round. The imported Tau Ceti module
  `TauCeti.RingTheory.UniversallyCatenary` was already built at the pin. 45 GB were free.
- **Signatures.** I elaborated a scratch copy of the file once, with one `#check @…` line for each of
  the 32 declarations: no error, and 32 elaborated types. The file is unchanged, so they are the types
  compared with the README in round 1 and in both round-2 passes. No declaration lost a binder.
- **Dependency check** (the brief's command): `depcheck: 48 roadmaps, 214 edges, 0 problem(s)`. No
  UPWARD, CYCLE or `moved:` line. The unedited README gives the same line. The counts differ from
  round 1's "50 roadmaps, 252 edges" because the content checkout moved, not because of this edit. No
  supplier was added; the new citations are internal (§§5.1, 6.5, 7.1, 7.2) plus base §1.5, which was
  already cited.
- **Citations.** `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found
  nowhere.
- **Scratch gate.** I ran `gate` on a scratch repository holding the package's README, Lean file and
  metadata, against a base commit with the unedited README. Every count is 0, and it reports `OK`.
- **Ownership.** The one new statement is §12.5 (j). The pinned Mathlib and Tau Ceti have no integral
  closure of ideals. `roadmaps grep` for "Exercise 5.15" and for the formula by object (intersection
  of the closures of the powers) finds nothing on main or at the open heads, and the board's packages
  have nothing either. The base, read at its open head, has nothing on it, so the formula is owned
  here with the rest of §12.5.
- **Sources.** No new source. HS Exercise 5.15, Corollary 4.6.2 and Corollary 2.1.13, and Stacks tag
  032Y, are already in `sources.toml`, which is unchanged.

## For the maintainer

- No Lean name changed, and `Suggested.lean`, `metadata.toml`, `sources.toml` and `design/plan.json`
  are unchanged. No supplier gap is needed.
- The new item §12.5 (j) takes the next free letter, so every existing id keeps its subject.

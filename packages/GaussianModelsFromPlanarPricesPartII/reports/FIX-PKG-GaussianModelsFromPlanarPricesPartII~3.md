# FIX-PKG-GaussianModelsFromPlanarPricesPartII~3

This round repairs the package (`packages/GaussianModelsFromPlanarPricesPartII/README.md` and `Suggested.lean`) after the review REV-PKG-GaussianModelsFromPlanarPricesPartII~2 of 5086e02. The review raised one finding (F01, P2), no small corrections and two format notes (N01, N02). I checked each against the cached AAC26 files, the base design (`packages/GaussianModelsFromPlanarPrices/design/README.md`) and the pinned Mathlib. All three are right, and all are applied. No statement of `Suggested.lean` changed: the only Lean edit wraps two binder lines. The review's adversarial table labels the 9.1 change "R01"; that row is F01.

## F01 (P2) — applied

Old → new. The smoothed_ℓ clauses of 9.1(a), (c), (d) move into 9.2, under its hypothesis val(Z; y) ≤ reg_ℓ(Z). 9.2(c) now covers every rational c ≠ 0 (c = ℓ is the shift law), and a new 9.2(d) gives restrictions and products. 9.1's definition now says that smoothed_ℓ(T) can be −∞, with a negative-control Check.

Evidence. The finding is right. Layer 9 assumes only a tensor valuation, a prime ℓ, G > 0 and y. I recomputed the reviewer's instance:
- Setting: V is two legs with δ(y) = 1. A flat at two points at distance 1 has this, since W of a unit segment is 1 (base 3.4, Checks; base 4.3). Take G = 1/2, T the tensor 1 and Z_M = Δ_V(M).
- Soft value of Z_M. Z_M is the sum of its M one-entry tensors. Each is a restriction of the tensor 1, so its value is 0: val ≤ val(1) = 0 by (mono), and val ≥ 0 (base 2.1, API). With m_j = 0 these terms give soft_ℓ(Z_M) ≤ (1/2)·log M.
- Value of Z_M. val(Z_M; y) = δ(y)·log M = log M (base 2.3(b)).
- Result. reg_ℓ(Z_M) − val(Z_M; y) ≤ −(log M)/2. At M = 4 this is −0.6931, and at M = 100 it is −2.3026, so smoothed_ℓ(1) = −∞.

In the source, the hypothesis is the definition `lamInProof` (AAC26 PV/SInfIntegral.lean, worker's extraction line 36). It is made a section variable at PV/VleftIdentityLeRfl2.lean lines 136–137. Only after it come the shift law (`subIdentity_60`, line 162), the restriction law (line 171) and the product law (`addBound_347`, line 175).

Why move rather than keep in 9.1. The review offered both. If the clauses stayed in 9.1 with the hypothesis, the Conventions ("Infima … are asserted to exist under the hypotheses stated") would make them assert finiteness. That finiteness is 9.2(a), whose route uses 9.1(a), (c) for reg_ℓ, so 9.1 and 9.2 would need each other. In 9.2, the routes run 9.1 → 9.2 only.

Pattern.
- 9.3's route cited 9.1(c), (d) for (mono) and (sub) of the smoothed leg valuation. It now cites 9.2(d), which states (mono) for integer restrictions, as base 7.1 asks.
- The Units convention, the 11.1 Check and the 10.3 route cite 9.2 or 9.2(c) and stay valid.
- 10.2 still supplies the hypothesis for certificates when W(y) ≤ G.
- No other infimum in the README carries laws without a bound below. The 1.1(c) infimum is over values ≥ 0, and the 3.2 regularisation is bounded by (H2).
- `Suggested.lean` states nothing about smoothed values.
- The 9.1 Dependencies paragraph and the base contract line for 4.3 now record that the new Check uses base 2.3(b) and 4.3.

## N01 (format note) — applied

Old → new (9.1 route (d)). The route proved the product law for soft_ℓ only. It now adds that (S ⊗ T)^⊗n is S^⊗n ⊗ T^⊗n up to reordering. The sequences a_n = soft_ℓ(S^⊗n) and b_n = soft_ℓ(T^⊗n) are subadditive and bounded below (by (b)), so Fekete's lemma gives reg_ℓ(S ⊗ T) ≤ reg_ℓ(S) + reg_ℓ(T).

`Subadditive.lim` and `Subadditive.tendsto_lim` join the 9.1 needs line, the Layer 9 Dependencies and the Mathlib contracts. At the pin, `Mathlib/Analysis/Subadditive.lean` defines `Subadditive.lim` as the infimum of u n / n over n ≥ 1 (line 109), which is reg_ℓ. `Subadditive.tendsto_lim` (line 158) asks only `BddBelow (range fun n => u n / n)`. The route of (c) also gained the one clause it lacked for reg_ℓ: S^⊗n is an integer restriction of T^⊗n.

## N02 (format note) — applied

Old → new: the binder lines of `IsEuclideanGaussianFunctional.exists_isRayStep_rel_eq` and `IsEuclideanGaussianFunctional.rel_inf_eq_of_isRayStep` (101 and 103 columns) are each split after `(hreal : IsTwoSidedRealisation N D rel U K)`. No line of the file is now longer than 100 columns, and both elaborated types are unchanged (Checks run).

## Supplier citations in the changed text

"Base" is GaussianModelsFromPlanarPrices, read in its accepted design, the only text of it there is.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1 (Check) | base 2.3(b) | yes | yes | val(Δ_V(M); y) = δ(y)·log card M |
| 9.1 (Check) | base 4.3 | yes | yes | δ = W for flats; W of a segment is its length (base 3.4) |
| 9.1 (route) | base 2.1 (mono), (mul), API | yes | yes | val ≥ 0, val(1; y) = 0, val(c·t; y) = val(t; y), additivity on nonzero Kronecker products |
| 9.2 (route) | base 2.1 (mul), (const) | yes | yes | val(Z ⊗ Z′; y) = val(Z; y) + val(Z′; y); val(1; y) = 0 |
| 9.3 (route) | base 7.1 (mono), (sub) | yes | yes | (mono) is for integer restrictions, as 9.2(d) states |

## Adversarial pass on the changed text

One leg with a one-letter alphabet gives val = 0, so soft_ℓ((n)) = reg_ℓ((n)) = smoothed_ℓ((n)) = −v_ℓ(n) (9.1 and 9.2, Checks). This is the scalar test bed below.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 9.1, smoothed_ℓ may be −∞ | δ(y) = 1, G = 1/2, T = 1, Z_M = Δ_V(M), M = 4 and 100 | soft ≤ 0.6931 and 2.3026; val = 1.3863 and 4.6052; difference ≤ −0.6931 and −2.3026 | infimum −∞ | Check added |
| 9.1, same at G = 1 = δ(y) | Z = Δ_V(2) | two-term bound 1·log 2 = 0.6931 = val; no descent below val | consistent with 10.2 | none |
| 9.1(a), reg_ℓ | T = (12), ℓ = 2, c = 2; c = 1/2 | reg((24)) = −3 = −2 − 1; reg((6)) = −1 = −2 − (−1) | holds | smoothed part moved |
| 9.1(c), reg_ℓ | S = (24) = 2·(12); rational restriction (6) = (1/2)·(12) | −3 ≤ −2; −1 > −2 | holds for integer matrices only, as stated | route clause added |
| 9.1(d), reg_ℓ (N01) | S = T = (2), ℓ = 2 | a_n = b_n = −n, a_n/n → −1; reg((4)) = −2 = −1 + (−1) | holds, with equality | Fekete clause added |
| 9.1(d), why Fekete | a_n/n = 0, 1, 1, … and b_n/n = 1, 0, 0, …; a_2 = 2 > 2·a_1 = 0, not subadditive | inf (a_n + b_n)/n = 1 > 0 + 0 | an infimum of sums can exceed the sum of the infima; subadditivity excludes it | none |
| 9.2(c), every rational c | T = (12), ℓ = 2, c = 3, 1/2, 2 | −v₂(36) = −2 = −2 − 0; −v₂(6) = −1 = −2 + 1; −v₂(24) = −3 | holds | widened from c = ℓ |
| 9.2(d), restrictions | S = (24) from T = (12) by (2); S = (6) by (1/2) | −3 ≤ −2; −1 > −2 | holds for integer restrictions only | new clause |
| 9.2(d), products | S = (2), T = (6), ℓ = 2 | smoothed((12)) = −2 ≤ −1 + (−1) | holds, with equality | new clause |
| 9.2, hypothesis | one point, Z any equality product | val(Z) = 0 ≤ reg(Z), and reg(Z) ≥ −ν(Z) = 0 | hypothesis holds | none |
| 9.2, hypothesis | the 9.1 instance at G = 1/2 | val(Z_M) = log M > (log M)/2 ≥ reg(Z_M) for M ≥ 2 | hypothesis fails | none |
| 9.3, (mono), (sub) via 9.2(d) | base 7.1: (mono) for integer restrictions; T = (12), S = (24) | −3 ≤ −2; product law as above | matches | citation changed |
| `Suggested.lean` (N02) | 60 `#check @` types before and after | 299 output lines each, `diff` empty | no binder lost | wrap only |

## Checks run

- `lake env lean packages/GaussianModelsFromPlanarPricesPartII/Suggested.lean`, from the content checkout at the pins: four warnings, each "declaration uses `sorry`", for the four theorems at lines 618, 637, 671 and 738. No error. The only `TauCeti.*` import, `TauCeti.InformationTheory.LabelEntropy`, has an up-to-date object file.
- `#check @name` for all 60 declarations, appended once to a scratch copy of the old file and once to a copy of the new one. The two outputs are identical, so no elaborated type changed and no section binder was lost. The file has no `variable`. The README statements of the four theorems did not change.
- Direction check (the brief's command):

      depcheck: 42 roadmaps, 142 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line.
- Full gate on a scratch copy of the three package files: every check is 0, including set_option, latex, tex, sorry-data, readme-ids-missing, statement-hygiene, imports, lean-lines, layer-ids, target-ids, depcheck and metadata. The exception is `git=1` ("not a git repository"), which comes from the scratch copy.
- `roadmaps resolve` on the edited README: no cross-roadmap citation or Lean name is found nowhere. I checked the two new Mathlib names by hand at the pin (lines 109 and 158 of `Analysis/Subadditive.lean`).
- Sources: no new fetch, and no change to `sources.toml`. F01 was checked on the worker's cached AAC26 extractions at commit 91ea0fd (PV/SInfIntegral.lean, PV/VleftIdentityLeRfl2.lean). No text is missing, so no `needs-references.toml` was written.
- `additions.json` stays `{"additions": []}`, and `design/plan.json` is unchanged: there is no gap.
- Gate failures listed in the brief: none.

## Ownership against open pull requests

This round adds no construction. Its new inputs are two Mathlib declarations (Fekete's lemma) and two base sections (2.3(b), 4.3), which the README already cites elsewhere. The only shared object is still the binary model with its clauses, which EntropyProfilesAndGaussianModelsPartII 3.1 also states. Scope records it, and this round leaves it unchanged.

## For the maintainer

- No section id or Lean name changed. The smoothed-value laws moved from 9.1 to 9.2(c), (d). No other roadmap on main, at an open head or on the board cites this roadmap's Layer 9. EntropyProfilesAndGaussianModelsPartII, ArithmeticGaussianGeometriesPartII, RealisationOfMatrixRankFunctionalsPartII and the base design name this roadmap only for its binary model and realisation.
- The 9.1 statement in `design/plan.json` still lists the smoothed laws without the hypothesis. Only the `gaps` list of that file may be edited here, so the README is the authority.
- The README's needs lines and Dependencies write the base as "base k.l", as every earlier round did. The dependency tool reports these only as notes ("a shorthand the reader reads as this roadmap's own ids"), not as problems, and both reviews passed them. The new Dependencies sentence follows the same form.
- No passage of the review was suspicious.

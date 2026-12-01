# Review of AbelianVarietiesOverFiniteFields (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. The only change to this folder is the link to GlobalNumberFields in the supplier contracts (README line 2439). The old target, `TauCetiRoadmap/GlobalNumberFields/README.md`, did not exist at the merge base. The new target is the archived roadmap at `Completed/GlobalNumberFields/README.md`, which does exist, and its Layer 11 (orders and Picard groups) supplies what the bullet says: the orders library, and `IsGorenstein` defined by the invertibility of the trace dual, which the pinned Tau Ceti realises. No finding, no small correction and no format note. Nothing is left for a human to decide.

<details><summary>What was checked</summary>

- Previous review of this folder: it raised no finding, so there is nothing to carry over.
- The diff touches no statement, locator, layer, heading or Lean declaration. `Suggested.lean` has not changed since the merge base. No sampled section lies in the changed or affected text.
- All nine distinct relative links in the README resolve at this head. The changed one was the only broken one at the merge base.
- The description's account of this folder matches the head: one archived-roadmap link, no anchor, no target added, removed or restated, and no `Suggested.lean` change. Its totals (18 READMEs, 60 insertions, 37 deletions) match the diffstat.
- Automatic checks: all passed in the worker's run. The dependency check gives `depcheck: 13 roadmaps, 178 edges, 0 problem(s)`. Elaboration gives only the four `sorry` warnings.
- Automatic checks set aside as false positives: when the check for files changed outside the roadmap folder is run for this folder alone, it lists the seventeen other roadmap READMEs this pull request changes. The brief names each of them as one of the pull request's own folders.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed supplier link, README line 2439 | Relative path from the roadmap's folder, at merge base and head | Old: `TauCetiRoadmap/GlobalNumberFields/README.md` absent at `e4921d5` and head. New: `Completed/GlobalNumberFields/README.md` present; Layer 11 heading at its line 571 | link now resolves to the cited layer | none |
| Cited content: "`O.IsGorenstein` with the trace-dual criterion" (lines 2439–2441) | Archived GlobalNumberFields Layer 11; pinned Tau Ceti `Orders/Gorenstein.lean`; the open GlobalNumberFields revision | Tau Ceti: `traceDual` l.123, `IsGorenstein` l.371 (trace dual invertible), `isGorenstein_iff_forall_isUnit` l.393. Revision: Layer 11 defines it by trace dual (its l.880–886) | supplier provides the object; same id in both copies | none |
| 8.4 `isGorenstein_iff_forall_invertible` (Suggested l.115), which the citation feeds; `ℤ[i]` | `E = ℚ(i)`, `Λ = ℤ[i]` | Trace Gram on `1, i`: `diag(2, −2)`; `Λ^∨ = ½ℤ[i]`; `Λ^∨ · 2ℤ[i] = ℤ[i]`, invertible. PID, so every proper ideal is invertible. Both sides true | agrees | none |
| 8.4, the cited Layer 11 regression order | `K = ℚ(∛2)`, `O = ℤ+2ℤα+2ℤα²`, `A = 8ℤ+2ℤα+2ℤα²` | `(A:A) = O`: `α·2α² = 4`, `α²·2α = 4`, `(α+α²)·2α² = 4+4α`, none in `A`. `𝔪 = 2ℤ[α]`, `𝔪A = 8ℤ+4ℤα+4ℤα²`, `A/𝔪A ≅ 𝔽_2²`, so not invertible. Both sides false | agrees with "non-Gorenstein cubic order" | none |
| Headline 4.6 `waterhouse` (Suggested l.38) | `q = 2, 25, 49, 8` | `q=2`: all `|a| ≤ 2` (±2 from odd `r`, `p=2`, `a²=4`). `q=25`: `a=0` excluded (`5≡1 mod 4`), `±5` allowed. `q=49`: `±7` excluded (`7≡1 mod 3`). `q=8`: `±4` allowed | matches the known trace sets | none |
| Headline 8.6 `weakEquiv_iff_one_mem` (l.89) | `Λ = ℤ[2i]`, `I = Λ`, `J = ℤ[i]`; then `I = J` | `(I:J) = 2ℤ[i]`, `(J:I) = ℤ[i]`, product `2ℤ[i] ∌ 1`. At `𝔪 = 2ℤ[i]`: `dim J/𝔪J = 2`, `dim I/𝔪I = 1`, so not weakly equivalent. `I = J`: `1 ∈ (I:I)²` | both sides agree in both cases | none |
| Headline 8.2 `finite_pic` (l.148) | `E = ℚ×ℚ`, `Λ = ℤ×ℤ`; `Λ = {a ≡ b mod 5}`; `E = 0` | `#Pic = 1`. For the mod-5 order, `𝔽_5ˣ` (order 4) modulo the image `±1` of `Oˣ`, so `#Pic = 2`. `E = 0`: one ideal, `#Pic = 1` (README l.1270) | finite in each | none |

- Library declarations opened at the pin: Tau Ceti `NumberTheory/NumberField/Global/Orders/Gorenstein.lean` lines 123, 371, 387, 393, 453. Archived GlobalNumberFields: README lines 571–627 and `Suggested.lean` lines 755–790.
- Cross-roadmap citations resolved: one link, `Completed/GlobalNumberFields` Layer 11 on main. The same Layer 11 id is also present at the open GlobalNumberFields revision, read through the roadmap index. Per the rule for revisions, this roadmap cites the copy on main.
- Record: 11 layers at the merge base and at the head, with no id removed or retitled. No heading or Lean declaration was removed or added.
- Overlap check: read CurvesOverFiniteFields, QuaternionArithmetic and AbelianSchemesAndArithmeticModuliPartII (on main), plus AbelianSurfacesModularity, GlobalNumberFields, PELModuli, CharacterSumsOverFiniteFields and EllipticCurves (open):
  - Orders of number fields, their `IsGorenstein` and their Picard groups are owned by GlobalNumberFields Layer 11 (realised in Tau Ceti). This roadmap's 8.2 and 8.4 generalise them to reduced étale `ℚ`-algebras and cite that layer for the field case.
  - AbelianSurfacesModularity consumes this roadmap's §§1.2, 6.1–6.3 and 10.3 and owns none of them.
  - PELModuli, CharacterSumsOverFiniteFields and EllipticCurves at their heads do not mention this roadmap and do not own the trace dual or Gorenstein orders.
  - The overlap tool lists no open pull request that changes this roadmap and no dropped id.
- Dependency check, run on this head: `depcheck: 13 roadmaps, 178 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Gate, run on this head: every counter 0 except the outside-folder check, which lists the 17 other folders of this pull request (set aside above). The worker's run: every check passed, including the targeted build.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `declaration uses 'sorry'` warnings, at lines 38, 89, 115 and 148, and nothing else. The file is unchanged since `e4921d5`, so the `#check` comparison and the one-tactic probe stand as in the review that accepted the folder. The four defs whose elaborated type omits `[Algebra ℚ E]` (`colon`, `multiplierRing`, `IsInvertible`, `WeakEquiv`) need only multiplication in `E`.

Source independence: changed passages only. One changed line was compared; it is a link to a supplier roadmap with no source wording and no locator, so nothing is shared. The arrangement was not compared again (no layer added, removed or reordered). Largest share, by a rough pattern count of the README's locators: the Marseglia papers (`marseglia-icm`, `marseglia-sqfree`), about 11, then `hnr2009`, about 10.

Research link: the headline targets are Waterhouse's classification of elliptic traces (Waterhouse 1969) and the order-theoretic description of isomorphism classes in an isogeny class, through Deligne's equivalence (Deligne 1969), Centeleghe–Stix (2015) and Marseglia (2018). These are the invariants behind the LMFDB `av.fq` data. This rests on the README's Summary and its References.

## Not verifiable

- Where the open GlobalNumberFields revision puts its folder. Its checkout was not on disk, and its Layer 11 was read through the roadmap index only. If that revision lands outside `Completed/`, this link would need updating then.
- No source locator was re-read: the change adds or alters none, and no sampled section lies in changed or affected text.

## Source issues

- none

## For the human reviewers

- none

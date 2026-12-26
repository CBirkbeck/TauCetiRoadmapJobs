# Review of SchemeAndStackFoundations (pull request #8589 at 6b03e1e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `ee1648f`. Accepted. The folder's text is the one the previous review read (no line of it changed since), and the one added section, §4.26, was checked again from the start: the routes of (p) and (p′) step by step, (q) clause by clause against Poonen's Theorem 1.2, all six Poonen locators at their pages, and the five Checks by computation. No finding. The previous review's three small corrections and one format note are not repaired and stand as written below; none blocks. Nothing is left for a human beyond final approval.

## C01 — For `m = 0` the formula in (q) holds only if the empty scheme counts as smooth of dimension `−1`, and §4.26 does not say so

When `U` is zero-dimensional, "`H_f ∩ U` smooth of dimension `m − 1`" (README line 9128) can only mean `H_f ∩ U = ∅`, and an implementer who reads it otherwise states a different theorem. Take `Y` one rational point, `Z = ∅`, `T = {0}`: the formula gives `ζ_U(1)⁻¹ = 1 − q⁻¹`, the density of forms not vanishing at the point. If no scheme is smooth of dimension `−1` the set is empty and the density is `0`; with natural-number subtraction (`m − 1 = 0`) every `f` qualifies, a closed subscheme of a finite étale scheme being étale, and the density is `1`. Poonen states the convention in Remark 1 after Theorem 1.1 (p. 2). After the statement of (q), add: "(the empty scheme counts as smooth of every dimension, so for `m = 0` the condition is `H_f ∩ U = ∅`)".

## C02 — The *Needs:* line of §4.26 lists only §4.13, which (p) uses; the route of (q) rests on two inputs it does not name

An implementer who schedules (q) from its *Needs:* line (line 9152) is not told what the sieve rests on. Lemma 2.2 (p. 4) applies Lemma 2.1(a), whose proof is the vanishing of `H¹(ℙ^N, I_Y(d))` for large `d`, that is §2.6's `ample_serre_vanishing`. The proof of Lemma 2.4 (p. 5) uses the bound `#U(𝔽_(q^e)) ≤ c·q^(e·m)`, and the proof of Theorem 1.2 (p. 7) uses the same bound for the convergence of `ζ_U(m + 1)`, which the statement of (q) needs to make sense. No section of this roadmap states that bound, and the Lang–Weil estimate of SieveMethodsAndPrimePatterns cannot be cited from here, since this README says it rests on §0.8. Add §2.6 to the *Needs:* line, and name the bound in the route of (q) as a step of its proof (it follows from Noether normalization on a finite affine cover).

## C03 — Three other open pull requests also add a §4.26 to Layer 4

The pull requests of ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencilsPartII and TwistedBundlesAndHermitianPencilsPartV each add a different §4.26 after §4.25. The second to merge renumbers its addition and its citations; the description already says so. For this pull request the citations to renumber are DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.9 (route, *Needs:*, Dependencies), its scope paragraph and its supplier contracts, and NeronModelsAndSemistableAbelianVarieties §3.15 (two places in the route, and its *Needs:* line).

## N01 — The addition adds no entry to this roadmap's References or Downstream consumers

Poonen 2004 is cited only inline in §4.26: the References list has Poonen 2017 and Poonen–Stoll 1999 but not this paper. Downstream consumers records the users of §§4.23–4.25 but not that NeronModelsAndSemistableAbelianVarieties §3.15 and DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.9 use §4.26. One appended line in each list would keep them complete.

## Verified sound

Earlier remarks at this head: the previous review had no finding. Its C01 (line 9128, "smooth of dimension `m − 1`", no convention stated), C02 (line 9152, "*Needs:* §4.13."), C03 and N01 are not repaired: the folder's text is unchanged since the head that review read.

| statement | instances tried | values computed (README side / other side) | result | change |
|---|---|---|---|---|
| §4.26 (p), Check 1 | `X = ℙ¹`, `L = O(1)`, `n = 2` | `V = l·H⁰(O(1))`, dim 2; quadrics vanishing at `x`: `3 − 1 = 2`; general member `x + y`, reduced | holds | none |
| (p): smoothness at `x` | `ℙ²`, `x = [0:0:1]`, `s = x₀x₂` and `s = x₀x₁` | class in `m_x/m_x²`: `x₀ ≠ 0` (a line, smooth) / `0` (node at `x`) | criterion correct at a rational point | none |
| (p): hypotheses | `k` finite; `dim X = 0`; `n = 1` | dense open may have no rational point (Poonen Thm 3.1); `m_x/m_x² = 0`; `V = W₁` has base point `x`, projection need not be an immersion | each hypothesis used | none |
| (p): route, immersion | `X ∖ {x}` → `ℙ(W₁) × ℙ(W₂)` → Segre | `W₁` base-point free off `x`; graph of `φ₁`, then `id × φ₂` with `φ₂` an immersion for `n − 1 ≥ 1`, then closed immersion | immersion; §4.13 applies to smooth quasi-projective `X ∖ {x}` | none |
| (q) against Poonen Thm 1.2 (p. 2) | clause by clause | `Y`, `Z` finite, `U` smooth of dim `m ≥ 0`, `T`, restriction via `x_j^(−d)` with smallest `j`, `μ = #T/#H⁰·ζ_U(m+1)⁻¹`: same on both sides | matches | none |
| (q), `m = 0` | `Y` one rational point, `Z = ∅`, `T = {0}` | formula `1 − q⁻¹`; density `1 − q⁻¹` if `∅` smooth of dim `−1`, else `0`, or `1` with truncated subtraction | convention needed | C01 |
| Check 2 | `Z = ∅`, `T = {0}` | `#T/#H⁰ = 1/1`; `ζ_U(m+1)⁻¹`; Poonen derives Thm 1.1 exactly so (p. 7) | holds | none |
| Check 3 | `Y = ℙ¹`, `Z` first-order nbhd of `x` | `#H⁰ = q²`, `#T = q − 1`, `ζ_𝔸¹(s) = (1 − q^(1−s))⁻¹` so `1 − q⁻¹` at 2; `(q−1)²/q³ = (1/q)(1 − 1/q)²` | holds | none |
| (p′) via (q), Check 4 | `X ⊂ ℙ^N` of dim `r`; `r = 0` | `#H⁰ = q^(N+1)`; differentials vanishing on `T_xX`: `q^(N−r)`; `#T = q^N − q^(N−r) > 0` iff `r ≥ 1`; `r = 0`: `0` | positive density, so every large degree; smooth at `x` and off `x` | none |
| Check 5 against Poonen Thm 3.1 (p. 9) | `N ≥ 2`, `d ≥ 1` | source: smooth projective geometrically integral hypersurface, every `f ∈ S₁ ∪ … ∪ S_d` fails; README the same without "geometrically integral" | matches | none |
| route of (q) | Lemma 2.2 (p. 4), Lemmas 2.4, 2.6 (pp. 5–6), proof of Thm 1.2 (p. 7) | low degree: `#T/#H⁰·∏_(deg P<r)(1 − q^(−(m+1)deg P))`; medium: limit `0`; high: `μ = 0`; `P ⊆ P_r ⊆ P ∪ Q_medium ∪ Q_high` | locators right; Serre vanishing and point bound unnamed | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 | §4.13 (this roadmap) | yes | yes: general member of a generating system whose morphism is an immersion, `X` smooth, `k` infinite | applied to `X ∖ {x}` |

§4.26 cites no other roadmap. Citations of it in the pull request's other folders, resolved at this head: DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.9 uses (p′); NeronModelsAndSemistableAbelianVarieties §3.15 uses (p) with `n ≥ max(2, m₀)` and (p′) with large `n_j`; both within what §4.26 states.

Downstream use: a smooth section through `x` at each step of the curve-cutting induction (NeronModelsAndSemistableAbelianVarieties §3.15 (a), (a′)), 5 clauses: `X` smooth projective geometrically connected with `x ∈ X(F)` → standing hypotheses of §4.26; section of `L^n` vanishing at `x` → (p) for infinite `F`, (p′) for finite `F`; zero scheme smooth of pure dimension `d − 1` → (p), (p′); degree `n ≥ max(2, m₀)` → "`n ≥ 2`" in (p), "every sufficiently large `n`" in (p′); iteration on the section → `L` restricted stays very ample, connectedness from §3.15's own vanishing.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII (no Bertini statement) and, by object, LefschetzPencilsAndVanishingCycles §3.10, which quotes the case of Poonen's Theorem 1.2 for a surface and a form not vanishing at one point; the general statement is owned by SchemeAndStackFoundations §4.26, earlier in the order; nothing else shared.

- Source locators checked against the text: 6 of Poonen 2004 in arXiv v1 (Theorems 1.1, 1.2 at p. 2; Lemma 2.2 at p. 4; Lemmas 2.4, 2.6 at pp. 5–6; Theorem 3.1 at p. 9), plus Remark 1 (p. 2), Lemma 2.1 (pp. 3–4), the proof of Theorem 1.2 (p. 7) and Question 13 (p. 10). All six are locators the consumer's reference list already gives.
- Library declarations: pinned Mathlib has no Bertini statement; pinned Tau Ceti mentions Bertini only in `TauCeti/Geometry/Manifold/Projectivization/GenericHyperplane.lean` (differential-topological) and a docstring of `TauCeti/AlgebraicGeometry/Morphisms/Smooth/SameFieldCurve.lean`; neither states (p), (q) or (p′).
- Automatic checks, run again: `depcheck: 141 roadmaps, 722 edges, 0 problem(s)`; `sections: 0 finding(s) against ee1648fd958d (CYCLE, UNRESOLVED and HELD block)`. Every other automatic check passed; no fingerprint of this folder changes.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) exits 0 with 66 `sorry` warnings and no other message. §4.26 adds no declaration; its three names are in italics.
- Record and placement: 54 insertions, 0 deletions; no layer or item removed; §4.26 follows §4.25, before Layer 4's Examples, and 4.26 is the next free id. No record line, no gap wording, no hidden text in the added lines.
- Seeded sample: none of its 15 targets lies in or is affected by the changed text; none was read in this review of the change. Changes outside the folder: only the pull request's own folders and its record file.
- Pull request text: its sentence on the supplier additions ("`TauCetiRoadmap/SchemeAndStackFoundations` (§4.26): new sections at the end of a layer") and on the shared id agree with this head.
- Filed text: none found.

Source independence: changed passages only; 5 passages of §4.26 compared with 1 source (the statement and route of (q), Checks 2 and 5, the route of (p′), against Poonen 2004), none shared beyond what the formula forces ("smooth of dimension m − 1"); largest share Poonen 2004, 6 of 6 locators of the change; arrangement not compared (no layer added, removed or reordered).

Research link: §4.26 states Poonen's Bertini theorem with Taylor conditions (Poonen 2004); the pull request's roadmaps use it to cut curves through a rational point over finite fields, toward finiteness of `Ш(A/K)` and the Birch–Swinnerton-Dyer formula over global function fields. Rests on §4.26, the consumer README and Poonen 2004 §3.3.

Scope: mainstream mathematics — §4.26 states Poonen, Bertini theorems over finite fields, Ann. of Math. (2) 160 (2004), 1099–1127, Theorem 1.2 (venue from the arXiv record's journal reference); (p′) is Katz's question Poonen answers there (§3.3, p. 10); (p) follows from §4.13 (Stacks 0FD6). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none: every locator of the changed text was read in arXiv v1, the version whose numbering the section cites.

## Source issues

- none

## For the human reviewers

- none

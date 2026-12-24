# Review of DehnFunctions (pull request #6801 at b68c4b5)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 43 lines changed since `8dcda75` found no finding, no small correction and no format note. The change makes the proof sketch of quasi-isometry invariance (§3.3) explicit in its constants, turns the search of §6.2 into a bounded one through §6.1, and adds a second source for §6.1; the new sketch was recomputed step by step and the new locator read in the source. The four points for the human reviewers stand.

## Previous findings

The previous report, of `8dcda75`, had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.3 sketch, the letter word `b * p_{h·b} * (T'_{u h}(T_h b))⁻¹ * p_h⁻¹` lies in the kernel, norm `≤ 1 + 2D + AB` | general `h`, `b`; `H = ℤ/2 = ⟨a⟩`, `G = 1`, `u` constant | image in `H`: `b · b⁻¹h⁻¹v(u(hb)) · v(u(hb))⁻¹v(uh) · v(uh)⁻¹h = 1`; instance: words `a²` and `1`, norms `2, 0 ≤ 3` | holds | none |
| §3.3 sketch, product of the conjugated letter words, last letter to first, is `w * (p_1 * T'_{u 1}(T_1 w) * p_1⁻¹)⁻¹` | general `w = b₁⋯bₙ` in the kernel; `w = a²` in `ℤ/2` | telescopes: `x_{i+1} p_{h_i} t_i⁻¹ p_{h_{i-1}}⁻¹ x_i⁻¹`, product `w p_1 (t_1⋯t_n)⁻¹ p_1⁻¹`; instance: `(a·1·a⁻¹)·a² = a²` | holds; the reverse order would not telescope | none |
| §3.3 sketch, `Q.dehn n ≤ n + P.dehn (A * n)` | `G = H = ℤ`, `u = v = id`; `H = ℤ/2`, `G = 1` | `A = B = 1`, `D = 0`: `0 ≤ n + 0`; `A = B = 0`, `D = 1`, relators `a^{±2}`: `⌊n/2⌋ ≤ n + 0` | holds; `norm (T_1 w) ≤ A n` and area of `T'(T w)` at most `area (T_1 w)` | none |
| §3.3 sketch, relators of `T'_{u 1}(T_1 w)` have norm `≤ B * k` | a conjugate `x r x⁻¹`, `norm r ≤ k` | `T'_g(x r x⁻¹) = T'_g x · T'_{g·x} r · (T'_g x)⁻¹`, `norm (T'_{g·x} r) ≤ B k` for every base point | holds | none |
| §3.1 sketch, maxima over the empty set are `0` | `P.rel = ∅`; `β` empty | `M₁ = 0`: `ψ(φ w)` has area `0 · P.area(φ w)`, and `P.area(φ w) = 0` as `φ w = 1`; `β = ∅`: `w = 1`, `K = M₂ = 0` | consistent | none |
| §6.2 sketch, the first `N` passing the bounded test is `P.area w` | `⟨a, b ∣ b⟩`, `w = a b a⁻¹` and `w = b²` | `N = 0` fails (`w ≠ 1`); `N = 1`, `u = a`, `norm u = 1 ≤ 1·1 + 3`: passes, area `1`; `b²`: `N = 2`, `u = 1` | holds: a passing `N` gives `area ≤ N`, and `N = area` passes by §6.1 | none |
| §6.1, bound `M * N + norm w`, against cornulierTessera17 Lemma 2.D.2 | source read at its locator | source: conjugating elements of length at most `n + r α`, `n` the length, `α` the area, `r` the relator bound; README: `M * N + norm w` | same bound; the source allows trivial factors, the README says "at most `N`" | none |
| `dehn_le_iff` docstring, "least monotone isoperimetric function" | `⟨a ∣ a²⟩`, `g` with `g(odd) = 0`, `g(2m) = m` | `g` isoperimetric, `g 3 = 0 < dehn 3 = 1`: "least" fails without "monotone"; for monotone `g`, `area w ≤ g(norm w) ≤ g n` | docstring now true and equal to §1.2 | none |

The rows for the untouched statements stand as in the previous review, of `8dcda75`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | CoarseGeometryOfGroupsDictionary §1.2 | main, heading `### 1.2 Coarse Lipschitz maps and quasi-isometries` | yes | the constants `A`, `B` (coarse Lipschitz) and `D` (coarse inverse) of the new sketch |
| 3.3 | CoarseGeometryOfGroupsDictionary §1.4 | main, heading `### 1.4 Word metrics` | yes | word metrics of finite generating families |

- Change checked: 43 lines (README 41, `Suggested.lean` 2, one docstring); no section, target, layer or Lean statement added or changed; one source added (cornulierTessera17). Nothing outside the folder changes.
- Source locators checked against the text: 1 of 1 new (cornulierTessera17 Lemma 2.D.2, `cornulierTessera17 line 1162` of arXiv v2; the same number in the authors' version the README names). Bibliographic data confirmed from Crossref: Publ. Math. IHÉS 125 (2017), 79–219.
- Cross-roadmap citations resolved: 2 of 2 in the changed section (table above).
- Pull request's text: title and description read against this head; nothing contradicted. `metadata.toml` has `core = true`.
- Automatic checks: all passed. Dependency check: `depcheck: 121 roadmaps, 551 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 132413b306cb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Citation signs: 0 problems.
- Elaboration of `TauCetiRoadmap/DehnFunctions/Suggested.lean`: succeeds, 16 `sorry` warnings and nothing else; no signature changed, so the earlier `#check @name` comparison and one-tactic probes stand.
- Filed text: none found.

Overlap check: the previous audit of CoarseGeometryOfGroupsDictionary, ThompsonGroupF, AsymptoticDimension, HyperbolicGroups, QuasiIsometries, RightAngledArtinGroups, GromovHyperbolicGroups and RelativelyHyperbolicGroupsAndDehnFilling stands; the change adds no object. Quasi-isometries and word metrics belong to CoarseGeometryOfGroupsDictionary; finite-index invariance is cited from QuasiIsometries; area and Dehn functions belong here. The overlap with GromovHyperbolicGroups remains for human review.

Source independence: changed passages only — 3 passages compared with 1 source (the sentence of §6.1 with cornulierTessera17 Lemma 2.D.2 and its proof; the sketches of §§3.3 and 6.2 have no source), none shared; no layer added, removed or reordered. Largest share clayMargalit17, 9 of 15 locators; its text and contents remain unread, so the earlier limitation stands.

Research link: Dehn functions as quasi-isometry invariants of finitely presented groups (Alonso 1990; Gersten 1992, 1993), behind the linear isoperimetric characterisation of hyperbolic groups and the theory of filling invariants; README references and Riley, arXiv:math/0603059, §§2.5–2.7.

Scope: mainstream mathematics — geometric group theory: Riley's chapter in Clay–Margalit (eds.), Princeton University Press 2017 (text unread), Alonso, C. R. Acad. Sci. Paris 311 (1990), Gersten, MSRI Publ. 23, Springer 1992 and LMS Lecture Notes 181, CUP 1993 (venues from Riley's bibliography, arXiv:math/0603059, where the headline theorems are stated).

## Filed text

Filed text: none found.

## Not verifiable

- Carried forward: clayMargalit17, Office Hour 8, including the sampled locators, remains unread; no legal copy was found, so neither its wording nor its table of contents was compared.
- Carried forward: gersten92 is paywalled; fox53 and gersten93 were unavailable through the permitted source service; no legal copy was found for alonso90 or lyndonSchupp77. None was requested again.
- Carried forward: the attribution of the lower bound of §4.2 to gersten92 and of the bounded-conjugator statement of §6.1 to gersten93 remains unverified; for §6.1 the statement itself is now verified in cornulierTessera17.
- The numbering of cornulierTessera17 in the journal's printed version was not read; the README cites the authors' version, where the number was confirmed.

## Source issues

- none

## For the human reviewers

- Reuse: §§1.1–1.2 and the corresponding Lean definitions repeat mathlib4 pull request 42005, `Mathlib/Geometry/Group/DehnFunction.lean`, by the same GitHub author. The README's References credit H. L. Su and J. Springer; the licence question is yours.
- Not tested: the main source, Office Hour 8 of clayMargalit17 (9 of 15 locators), could not be read, so neither the wording nor the arrangement was compared with it.
- Ownership: GromovHyperbolicGroups (open, another author) defines area in its §5.2 and proves the linear bound and its independence of the presentation there, citing neither roadmap; which of the two owns area is undecided.
- Route: the description says the proof of §3.3 is not taken from a source and has no machine check. This review recomputed the sketch with its explicit constants and found no gap; the theorem itself is Alonso's.

# Review of GarsideTheory (pull request #7219 at d9bb79a)
**Verdict:** accepted

**Summary.** Accepted: the 44 lines changed since the last review add the two Lean statements that review asked for (the lattice order on the group of fractions; `inf` and `sup` read off the left normal form) and sharpen the centre theorem so that it decides which of `Δ` and `Δ ^ 2` generates; all three are true on the instances computed, elaborate, and agree with §§2.3, 3.2 and 6.2. The title and description agree with this head. One format note is carried over, not blocking; the core key of `metadata.toml` stays on record as a deferred point. Nothing is left for a human to decide.

## N01 — "in boundedly many ways" in the first sentence of the Summary

Line 4 still describes atomicity as "every element is a finite product of atoms in boundedly many ways". What is bounded is the number of factors, not the number of factorisations; "every element is a product of atoms, with a bound on the number of factors" would say what the Conventions define.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (no R-numbered remark); its small corrections and format note are accounted for here.

- C01 — repaired: `IsGarsideMonoid.exists_lub_and_glb` and `IsGarsideMonoid.garsideInf_eq_and_garsideSup_eq` are stated, and §§2.3 and 3.2 name them at the sentences they realise.
- C02 — repaired: the centre is `zpowers (φ Δ)` when `w₀ ∈ Subgroup.center M.Group` and `zpowers (φ Δ ^ 2)` otherwise, with `hw₀ : M.toCoxeterSystem.IsLongest w₀`.
- C03 — not repaired: deferred (D01).
- N01 — not repaired: line 4 still reads "in boundedly many ways"; written again as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsGarsideMonoid.exists_lub_and_glb` against §2.3 | direction of each clause; trivial monoid; `G = ℤ`, `g = 2`, `g' = 5`; `B₃`, `g = x`, `g' = y` | `k = j * η a` is `j ≤_L k`, `m = k * η a` is `k ≤_L m`; trivial: `j = m = 1`; ℤ: `j = 5`, `m = 2`; `B₃`: `j = Δ = xyx = yxy`, `m = 1` | holds, both clauses are the universal properties of join and meet | none |
| `IsGarsideMonoid.garsideInf_eq_and_garsideSup_eq` against §3.2 | `l = []`; `B₃`, `g = x`; `g = x y⁻¹`; trivial monoid | `g = Δ^p`: sets `{q ≤ p}`, `{q ≥ p}`, values `p`, `p`; `x`: `1 ≠ x·a`, `Δ = x·(yx)`, so 0 and 1; `xy⁻¹ = Δ⁻¹·y·(yx)`: −1 and 1; trivial: both sets ℤ, any `p` would fit, excluded by `hΔ` | holds; `hΔ` is needed and present; `hl`, `hc` are the conditions of `existsUnique_leftNormalForm` | none |
| `center_artinGroup_eq_zpowers` against §§6.1, 6.2 | one generator; `A₂`; `M 0 1 = 4`; `M 0 1 = 2`; `B = ∅` | `w₀ = s` central, centre `⟨σ⟩ = ⟨Δ⟩`; `w₀ = sts` not central (`s·sts = ts ≠ st = sts·s`), centre `⟨Δ²⟩`; `w₀ = (st)²` central, centre `⟨Δ⟩`; graph disconnected, excluded by `hM`; `Connected` fails on the empty graph | holds; "`w₀` central" is "`π` is the identity" by §6.1 (`s (π i) = w₀ * s i * w₀`) | none |
| `garsideInf`, `garsideSup` (cited by the changed text of §3.2) | `Δ ≠ 1`, `g` with normal form `(p, l)` | set for `inf` is nonempty and bounded above by `p`, so `sSup` on ℤ is its maximum; dually for `sup` | sound | none |

The rows of the previous review, of `28427ac`, stand for every statement the change does not touch.

Citations of other roadmaps in the changed sections (§§2.3 and 3.2 of the README; the three Lean statements): none; their needs lines are unchanged and cite only this roadmap and Mathlib.

- Library declarations opened at the pin: `CoxeterSystem.IsLongest` (`TauCeti/GroupTheory/Coxeter/LongestElement.lean`, `ℓ (u * w₀) + ℓ u = ℓ w₀` for every `u`), with `IsLongest.unique`; the file is already listed under "From Tau Ceti" and in the needs line of §6.1.
- Elaboration of `Suggested.lean`: 24 `sorry` warnings and nothing else; `#check @` of the three changed declarations shows no lost binder.
- One-tactic probe of the three changed theorems (`simp`, `rfl`, `constructor <;> simp`, `tauto`, `aesop`): none closes.
- README and Lean agree on names: the two new names occur in §§2.3 and 3.2; `center_artinGroup_eq_zpowers` in §6.2.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Overlaps: no open pull request changes this folder, no cited id dropped, no second copy.
- Pull request text: the title and the paragraph on this folder agree with the head (a new roadmap; the subjects listed are those of Layers 1 to 6); the paragraph on GeometricTopology names §§3.2, 3.3 and 6.1–6.3, which exist here.
- Sampled sections: the change touches §§2.3 and 3.2 (prose pointers only, no new locator) and the Lean statement of §6.2; no source locator was added or changed.

Overlap check: read RightAngledArtinGroups, SoergelBimodules, RootSystems; nothing shared beyond what the previous review recorded (finite Coxeter types and parabolic products: owner RootSystems, cited).

Source independence: changed passages only; 5 passages compared (two README sentences, three docstrings) with Dehornoy 2002 at its Lemme 3.7 and §3, none shared; largest share Dehornoy 2002, 33 of 71 citation groups, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 5–6 are the Brieskorn–Saito and Deligne (1972) Garside structure that Paris (2002, §5) combines with Crisp's lcm-respecting homomorphisms to embed Artin monoids in their groups; Layer 3 is the conjugacy theory of Elrifai–Morton (1994) and Gebhardt–González-Meneses (2010); LinearityOfBraidAndArtinGroups consumes Layers 3, 5, 6. Rests on the README and Paris 2002 §5 (read).

Scope: mainstream mathematics — Dehornoy (Ann. Sci. ÉNS 35, 2002), Paris (Comment. Math. Helv. 77, 2002), Brieskorn–Saito and Deligne (Invent. Math. 17, 1972), Michel (J. Algebra 215, 1999), Godelle (Algebr. Geom. Topol. 2, 2002); Godelle read from its running head, Michel by its Elsevier DOI, the others as their arXiv texts and the README give them. No cited author matches the pull request's author.

## Not verifiable

- Dehornoy, Digne, Godelle, Krammer and Michel, *Foundations of Garside Theory*, and Michel, J. Algebra 215 (1999): no legal copy; the locators of §6.2 into them (Corollary IX.1.39; Corollary 3.2, Lemma 3.3) stay unchecked, as in the previous review. The case distinction of the Lean centre theorem was checked by computation on rank one and two instead.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the record file under `goals/fingerprint-changes/` that classifies the change to GeometricTopology as editorial; the repository asks for that file whenever a roadmap on main is revised, so it is part of the change, not a stray edit.

## Source issues

- none

## For the human reviewers

- none

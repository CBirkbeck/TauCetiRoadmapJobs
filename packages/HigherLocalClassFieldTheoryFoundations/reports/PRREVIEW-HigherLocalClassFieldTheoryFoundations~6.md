# Review of HigherLocalClassFieldTheoryFoundations (pull request #1813 at ec5c0ab)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and this round read the pull request's title and description against the head. Every sentence of the description about this roadmap (its three layers, the route of 2.2, its suppliers, its Lean statements, the sections of it the Fesenko and Kato roadmaps consume) agrees with the README and `Suggested.lean` as they stand; no correction to the text is needed. One format note is carried from the previous review, not blocking; one point stays with the human reviewers.

## N01 — Three code spans of Layer 2 break across a line

The lift formula of the depth-zero bullet of 2.1 (lines 320–321), `ν_k(q − 1)` in the same bullet (lines 324–325) and `Ω^n_k = 0` in the first paragraph of 2.2 (lines 344–345) each start on one line and end on the next. They render correctly, but a tool that reads the README line by line sees the subscripts and exponents after the break as text outside a code span. Rejoining each span on one line avoids it.

## Previous findings

- N01 — not repaired: the spans at lines 320–321, 324–325 and 344–345 still break across a line; written again above as a format note.

The previous report had no finding and no small correction of its own; the points it lists as repaired (R01–R03, C01–C04 and the earlier N01) are unchanged at this head.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Description, Layer 1: `v_F{t_1, …, t_n} = 1`, `v_L ∘ i_{F/L} = (∏ e_i) v_F`, `v_F ∘ N_{L/F} = f · v_L` | `L = 𝔽_p((t₁))(t₁^{1/ℓ})((t₂))`; `L = F_d` | `v_L{t_1, t_2} = ℓ = e_1·1`; `v_F(N(i x)) = f ∏ e_i · v_F(x) = [L:F] v_F(x)`; `v_F ∘ N_{F_d/F} = d · v_{F_d}` | agrees with 1.1 and 1.2 | none |
| Description, §2.2: functional on `Ω^{n−1}_k/((F − 1)Ω^{n−1}_k + dΩ^{n−2}_k)` | `n = 1`, `k = 𝔽_p`; `n = 2`, `k = 𝔽_p((t))` | `𝔽_p/(x^p − x) = 𝔽_p ≠ 0`; `λ(dlog t) = 1`, `λ(dt) = 0`, `λ((f^p − f) dlog t) = Tr(f_0^p − f_0) = 0` | agrees with 2.2; `dΩ^{n−2}_k` is the README's `B^{n−1}_k` | none |
| Description, §2.1 depth zero `gr^0 ≅ k_q(k) ⊕ k_{q−1}(k)` | `q = 1`, `k` perfect | `kˣ/p ⊕ ℤ/p = 0 ⊕ ℤ/p`; `Kˣ/p` modulo `U^1` is `ℤ/p` | agrees with 2.1 | none |
| Description, suppliers of Foundations | each listed section against the `*Needs:*` lines and the supplier contracts | K2SymbolsBrauer §§5.4, 9.11, 9.15, 9.16, 9.18, 10.24–10.26; KTheoryFiniteLocalFields §§3.0, 3.0a; ArithmeticGaloisDuality §R02.2.1; LocalFieldsRamificationPartII §2.2; ProfiniteCohomology §11.9; DerivedDeRhamCohomology §0.23: same sets | agree | none |
| Description, Lean bullet | the seven declarations of `Suggested.lean` | `IsHigherLocalField`, residue uniqueness, dimension one, `LaurentField` and its theorem, finite extensions, `exists_mem_degree_forall_ne_nsmul` (2.2): all named, none missing | agree | none |

The rows for the untouched statements stand as in the previous review, of `ec5c0ab`.

No section changed, so there is no table of supplier citations of changed sections.

- Pull request text: title and the Foundations parts of the description read sentence by sentence against the head (summary bullet, the Layer 0–2 bullets, suppliers, Lean, the sentence of the sources paragraph on Kato 1979–1982 and 2.2, the Checks paragraph); 0 contradicted. It says that the roadmap is new, which the base confirms (658 insertions, 0 deletions, `metadata.toml` with `math.NT` and `core = true`).
- Sections of this roadmap that the description says Fesenko (§§0.1–0.6, 1.1–1.2, 2.3) and Kato (§§0.1, 0.3–0.6, 1.1, 2.1, 2.3) consume: all exist here, and the citations in the two READMEs at this head fall inside those lists.
- Cross-roadmap sections of this pull request named in the description and used here: ProfiniteCohomology §11.9 (heading present at this head), cited by 2.2; LocalFieldsRamificationPartII cites §11.9 and holds no gap marker.
- Dependency check: `depcheck: 66 roadmaps, 237 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings only; file unchanged since the previous review, whose signature comparison and one-tactic probes stand.
- Source locators: none re-read; no passage changed.

Overlap check: read QuadraticFormInvariantsPartII, LocalExplicitReciprocity, KTheoryFiniteLocalFields, NormResidueIsomorphism; nothing shared (unchanged from the previous review; the diff adds no section).

Source independence: changed passages only; 0 passages changed, none compared; largest share Zhukov 2000, 10 of 30 locators; arrangement not compared again, no layer added, removed or reordered.

Research link: Layers 0–1 are the setting of Fesenko's and Kato's higher local class field theory (Invitation to higher local fields, 2000, sections 1, 6, 10); Layer 2 is Bloch–Kato 1986, §§4–5, with the nonvanishing of Kato 1980. Rests on the README and the texts read.

Scope: mainstream mathematics — Bloch–Kato, Publ. Math. IHÉS 63 (1986), read at Numdam; Zhukov, Nakamura and Fesenko in Invitation to higher local fields, Geom. Topol. Monogr. 3 (2000), venue read from the chapters' headers. No cited work is the pull request author's. Lowest rung: Mathlib's valuative relations.

## Not verifiable

- Kato 1980 and Kato 1982: not readable legally from here; the README cites them only through Bloch–Kato and Nakamura.
- Serre, *Local Fields*, II §2, Proposition 3: no legal copy; the statement was checked as mathematics only.

## Source issues

- none

## For the human reviewers

- The proof route of 2.2 (README lines 342–403) is the roadmap's own and replaces Kato 1980, §1, Theorem 2, which nobody here could read; the statement is Kato's. Each step was checked as mathematics in an earlier review; the route is unchanged.

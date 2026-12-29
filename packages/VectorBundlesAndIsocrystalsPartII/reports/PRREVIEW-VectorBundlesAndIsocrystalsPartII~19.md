# Review of VectorBundlesAndIsocrystalsPartII (pull request #9899 at 2ed6686)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `faf3c6c`. I recomputed the corrected definition of the generalized invariants in §1.3 and read it against CN25 (footnote 3, p. 10) and Fontaine03 (§2.1 p. 296, §2.3 p. 306, §2.5 pp. 308–309). The definition is right, the new Witt-vector Check holds, and the values for `C`, `B₂`, `C(1)` and the affected §§1.4, 1.6 and 1.7 hold under it. The previous review had no finding to repair. There are no findings and no small corrections, one format note, and nothing for a human to decide.

## N01 — The new Check in §1.3 does not say why `G_{K_∞}` contains an element acting as a nontrivial power of Frobenius

In the Check added to §1.3 (line 263), the last step uses an element of `G_{K_∞}` that acts on the residue field of `K̄` as a nontrivial power of Frobenius. One exists because the residue field of `K_∞` is finite; over a base with algebraically closed residue field the argument would give nothing. You could add "which exists because the residue field of `K_∞` is finite".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.3 corrected `W_(0)`, `W = C` | `C^{G_{K_∞}} = K̂_∞ = K ⊕ X` (Tate's normalized trace) | `γ − 1` injective on the `γ`-stable `X`, so `(γ−1)^r(a + y) = 0` forces `y = 0`; `W_(0) = K` | Check `W_(0) = K` holds | none |
| §1.3 definition as on `main`, `W = C` | `w ∈ W(k̄)`, `φ(w) − w = 1` | `(g−1)w ∈ W(k̄)^{φ=1} = ℤ_p`; `(g′−1)(g−1)w = 0`; `w ∉ K̂_∞` | old space strictly larger than `K`; the correction is needed | none |
| §1.3 "Equivalently" clause | `x ∈ W^{G_{K_∞}}`, `g ∈ G_K`, `G_{K_∞}` normal | `(g−1)x` is again fixed and depends only on the image of `g` in `Γ_K`; the two families of products coincide | true | none |
| §1.3 new Check, line 263 | `h ∈ G_{K_∞}` acting as `φ^m`, `m ≥ 1` | `h(w) − w = m ≠ 0`; so `w` not `G_{K_∞}`-fixed, hence not in `K` | true; `h` exists as the residue field of `K_∞` is finite | N01 |
| §1.3 `W = C`, `W_(1)` | twisted action `c^(−1)γ`, `c = χ⁽¹⁾(γ)` | a nonzero generalized invariant gives a nonzero `x` with `γx = cx`, i.e. an invariant of a nontrivial twist of `C`: none; `W_(1) = 0` | holds | none |
| §1.3 `W = B₂` | `0 → C(1) → B₂ → C → 0` | `C(1)_(0) = 0`, so `W_(0) ↪ C_(0) = K` and contains `K`; twisted module gives `K`, so `W_(1) = Kt′` | `(K, Kt′)`, `t′` an isomorphism | none |
| §1.3 `W = C(1)` | minimal `r` | a nonzero generalized invariant yields a nonzero element of `H⁰(G_K, C(1)) = 0`; twist is `C`, giving `t′·K` | `(0, Kt′)` holds | none |
| §1.4 (sampled neighbour, affected), `W = C` | complex `K → 0 ⊕ K → 0` | `d₀ = 0`, `d₁ = 0`; cohomology `K, K, 0` | agrees with Fontaine03 p. 296 (dimensions 1, 1, 0) | none |
| §1.4, `W = C(1)` | `(0, Kt′)` | `(c^(−1)γ − 1)(at′) = 0`; cohomology `0, K, K` | matches | none |
| §1.7 (affected), `N = 0`, `i = 1`, `j = 2` | complex `K → Kt′ ⊕ K → Kt′` | `d₀(z) = (t′z, 0)` injective; `d₁(x, y) = t′y`; `ker d₁ = im d₀`; `d₁` surjective | acyclic, as stated; fails for the old definition (it contains `w`) | none |
| Lean headlines (§§0.2, 0.10) | file untouched | elaborates; `sorry` warnings at lines 62 and 83 only | unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | PadicHodgeTheory §4.4 | yes, on main | yes: Sen theory on `W^{H_K}` | citation unchanged |
| 1.3 | PadicPeriodRings §§3.1–3.3 | yes, on main | yes: `B_dR⁺`, `t`, the Galois action on `t` | citation unchanged |
| 1.3 | PadicPeriodRings §§5.1–5.6 | yes, on main | yes for `t` in the crystalline rings; the change rests nothing new on it | citation unchanged |
| 1.3 | PadicPeriodRings §§7.1–7.4 | yes, on main | yes: fixed fields, giving the `K`-structure | citation unchanged |

- Source locators checked against the text: 6 (CN25 §2.2.2 and footnote 3, p. 10, CN25 line 474; Fontaine03 §2.1 p. 296, lines 477–489; §2.3 p. 306, lines 895–902; §2.5 pp. 308–309, lines 988–1001; Théorème 2.14, p. 309; summary of Prop. 2.15, p. 296).
- Seeded sample: none of the 15 sampled targets lies in changed text; §1.4 and §1.7, which the change affects, were recomputed instead.
- Merge base against head: only §1.3 changed; no layer, section, item, Check or section tag removed; `metadata.toml` keeps `core = true`.
- Cross-roadmap citations of §1.3 resolved: 4, all on main; no roadmap on main cites §1.3 or §1.4 of this roadmap.
- Automatic checks: all passed at this head; rerun here, `depcheck: 168 roadmaps, 1156 edges, 0 problem(s)` and `sections: 0 finding(s) against faf3c6c9239e (CYCLE, UNRESOLVED and HELD block)`; no change outside the folder beyond the pull request's own fingerprint record.
- Fingerprint record: §1.3 recorded and read as `strengthened`; right, since the definition of `W_(0)` changed.
- The pull request's title and description agree with the head: one section changed, `Suggested.lean` untouched, no supplier added or dropped.
- Filed text: none found.

Overlap check: read CstConjectureForDaggerVarieties, PadicHodgeTheory and VectorBundlesAndIsocrystals; none defines generalized invariants (a search of all open heads and main finds the term in this roadmap only). The two other open pull requests that change this folder leave its README as on main. Nothing shared.

Downstream use: §1.4's complex for `Ext^i(C, W)`, 6 clauses: finite-length `W` → §0.6; `W_(0)` → §1.3; `W_(1)` → §1.3; `γ` on `W_(0)` → §1.3 API; `t′`, `χ⁽¹⁾` → §1.3 with PadicPeriodRings §3.3; `Ext` in `C(G_K)` → §§0.5, 1.2.

Source independence: changed passages only; 7 passages of §1.3 compared with 2 sources (CN25 footnote 3; Fontaine03 §§2.1, 2.5), none shared beyond the forced formula `(g₁ − 1)⋯(g_r − 1)`; largest share CN25; no layer added, removed or reordered, so contents not compared.

Research link: Layers 0–1 state Fontaine's theory of almost `C_p`-representations (Fontaine 2003); Colmez–Nizioł (CN25, §2.2) use its generalized-invariant computation of `Ext` (§§1.3–1.4) for the `C_st`-conjecture. Rests on the README's Summary and CN25 §2.2.2.

Scope: mainstream mathematics — the change corrects §1.3, whose object comes from Fontaine03 (Documenta Mathematica, Extra Volume Kato, 2003, pp. 285–385; venue read from the page headers of the open text). Fontaine03 also carries the arithmetic headlines §§0.2, 0.10 and 1.5. A correction passes step 0.

## Not verifiable

- none

## Source issues

- **Error** in Fontaine03 at §2.5, pp. 308–309: the source cuts `W_(i,n)` out of all of `W` by a condition over every `g ∈ G_K`, then identifies `K_∞ ⊗_K W_(i)` with a characteristic subspace of `W^f`; it should impose the condition on `W^{H_K}`, since for `W = C` a Witt vector `w` with `φ(w) − w = 1` satisfies it and is not `H_K`-fixed; affects a stated result.
- **Error** in CN25 at footnote 3, p. 10: the source defines the generalized invariants as the elements of `W` killed by all long products of differences over `G_K`; it should take the `H_K`-fixed elements killed by such products over `Gal(K_∞/K)`, as Corollary 2.9 needs; affects a stated result.

## Filed text

Filed text: none found.

## For the human reviewers

- none

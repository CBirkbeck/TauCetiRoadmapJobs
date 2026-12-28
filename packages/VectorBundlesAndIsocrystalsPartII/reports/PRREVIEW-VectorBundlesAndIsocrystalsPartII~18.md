# Review of VectorBundlesAndIsocrystalsPartII (pull request #9899 at 2ed6686)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `faf3c6c`. I checked the corrected definition of the generalized invariants in §1.3 against CN25 (footnote 3, p. 10) and Fontaine03 (§§2.1, 2.3 and 2.5, pp. 296, 306 and 308–309). The definition is right. Under it, `W_(0) = K` for `W = C` follows from Tate's splitting of `C^{G_{K_∞}}`. The new Witt-vector Check holds, and the existing values for `B₂`, `C(1)` and the affected §§1.4, 1.6 and 1.7 agree with the sources. There are no findings and no small corrections, one format note, and nothing for a human to decide.

## N01 — The new Check in §1.3 does not say why `G_{K_∞}` contains an element acting as a nontrivial power of Frobenius

In the Check added to §1.3 (line 263), the last step assumes that some element of `G_{K_∞}` acts on the residue field of `K̄` as a nontrivial power of Frobenius. Such an element exists because `K_∞` has finite residue field: the residue degree of `K(μ_{p^n})/ℚ_p` is at most `[K:ℚ_p]`. Over a field with algebraically closed residue field the argument would fail. You could add "which exists because the residue field of `K_∞` is finite".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.3 corrected `W_(0)`, `W = C` | finite `K`; `C^{G_{K_∞}} = K̂_∞` (Ax–Sen–Tate) with Tate's normalized trace | `K̂_∞ = K ⊕ X`, `γ − 1` bijective on `X`; `(γ−1)^r(a + y) = 0` forces `y = 0`, so `W_(0) = K` | Check `W_(0) = K` holds | none |
| §1.3 printed (old) definition, `W = C` | `w ∈ W(k̄) ⊂ C` with `φ(w) − w = 1` | `(g−1)w ∈ W(k̄)^{φ=1} = ℤ_p`; `(g′−1)(g−1)w = 0`; `w ∉ K` | old space strictly larger than `K`; the diagnosis is right | none |
| §1.3 "Equivalently" clause | `x ∈ W^{G_{K_∞}}`, `g ∈ G_K` | `(g−1)x ∈ W^{G_{K_∞}}` depends only on the image of `g` in `Γ_K`; products over `G_K` equal products over `Γ_K` | true | none |
| New Check, line 263 | `K` of residue degree `f`; `h ∈ G_{K_∞}` acting on `W(k̄)` as `φ^m`, `m ≥ 1` | `h(w) − w = Σ_{i<m} φ^i(1) = m ≠ 0`; in `W(k)`, summing `φ^i(φw − w)` over `i < f` gives `0 = f`, so `w ∉ K` | true; `h` exists because the residue field of `K_∞` is finite | N01 |
| §1.3 `W = C(1)` | minimal-`r` argument | a nonzero generalized invariant gives a nonzero element of `H⁰(G_K, C(1)) = 0`; `W_(1) = t′·K` | `(0, Kt′)` holds under the corrected definition | none |
| §1.3 `W = B₂` | Fontaine03 p. 311: `(B_m)_(i) = K·t′^i` | `W_(0) = K`; `W_(1) = t′·((t′)^(−1)B₂)_(0) = t′·K` | matches | none |
| §1.3 `W = 0`; `p = 2` | `K = ℚ₂`, `K_∞` fixed by `{±1}` | both spaces 0 for `W = 0`; Tate splitting still gives `C_(0) = K` | true | none |
| §1.3 twist `W_(1)` against Fontaine's `W_(1)` | `x = t′y`, `g(t′) = χ⁽¹⁾(g)t′` | `g(x) − χ⁽¹⁾(g)x = χ⁽¹⁾(g)t′(g−1)y` | agrees with Fontaine03 p. 308 for `i = 1` | none |
| §1.4 (sampled, affected), `W = C` | complex `K → 0 ⊕ K → 0` | cohomology `K, K, 0`; Fontaine03 Prop. 2.15 gives dimensions `1, 1, 0` | matches | none |
| §1.4, `W = C(1)` | `W_(0) = 0`, `W_(1) = Kt′` | `(χ⁽¹⁾(γ)^(−1)γ − 1)(at′) = 0`, so `d₁ = 0`; cohomology `0, K, K` (Prop. 2.15) | matches | none |
| §1.4 Check on `d₁d₀` | `z = 1 ∈ B₂`, `c = χ⁽¹⁾(γ)` | stated convention: 0; with `c` for `c⁻¹`: `(1 − c²)t′ ≠ 0`, as `c ≡ 1 mod 2p`, `c ≠ 1` | Check true | none |
| §1.6 values (affected) | `k = 1`, `j = 0, 1` | `j = 0`: `W = C(1)`, `(W_(0), W_(1)) = (0, Kt′)`; `j = 1`: `W = C`, `(K, 0)` | matches the stated ranges | none |
| §1.7 (affected) | `W = t^(−N)B⁺/t^j`, `N = 0`, `j = 2` | corrected `W_(0) = K`, `W_(1) = Kt′`, `t′` an isomorphism, complex acyclic; the old definition also contains `w` | true only under the corrected definition | none |
| Lean headlines (§§0.2, 0.10) | file unchanged | elaborated; only `sorry` warnings at lines 62 and 83 | unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | PadicHodgeTheory §4.4 | yes, on main | yes: Sen module as the `Γ`-finite `K_∞`-subspace of `W^{H_K}`, which gives the value at `C` | unchanged citation |
| 1.3 | PadicPeriodRings §§3.1–3.3 | yes, on main | yes: `B_dR⁺`, `t = log[ε]`, `g(t) = χ(g)t` | unchanged citation |
| 1.3 | PadicPeriodRings §§5.1–5.6 | yes, on main | yes for `t` in `B_cris⁺`; nothing the change adds rests on it | unchanged citation |
| 1.3 | PadicPeriodRings §§7.1–7.4 | yes, on main | yes: `(B_dR⁺)^{G_K} = K` for the `K`-structure | unchanged citation |

- Source locators checked against the text: 9 (CN25 §2.2.2, footnote 3, Proposition 2.7 and equation (2.8), p. 10; Fontaine03 §2.1 p. 296, §2.3 p. 306, §2.5 pp. 308–309, Théorème 2.14 pp. 309–311, Proposition 2.15 p. 311).
- Seeded sample: §1.4 checked, the only sampled target in changed or affected text; the other 14 lie in untouched, unaffected text.
- Merge base against head: no layer, section, item or Check removed; only §1.3 changed; no section tag touched; `metadata.toml` (`core = true`) unchanged.
- Cross-roadmap citations of the changed section resolved: 4, all on main; no roadmap on main cites §§1.3–1.4 of this roadmap.
- Automatic checks rerun: gate OK on every check; dependency check `depcheck: 168 roadmaps, 1156 edges, 0 problem(s)`; section check `sections: 0 finding(s) against faf3c6c9239e (CYCLE, UNRESOLVED and HELD block)`; the supplier-gap check reports no gap.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `declaration uses sorry` warnings and nothing else; the pull request does not touch the file.
- Fingerprint record: §1.3 recorded and read as `strengthened`, which is right because the definition of `W_(0)` changed.
- Filed text: none found.

Overlap check: read CstConjectureForDaggerVarieties, PadicHodgeTheory and VectorBundlesAndIsocrystals (on main and at the open heads that change them). None defines generalized invariants or the two-operator complex. The two other open pull requests that change this roadmap leave its README unchanged and merge cleanly with this one. Nothing shared.

Downstream use: §1.4's complex computing `Ext^i(C, W)`, 6 clauses: finite-length `W` → §0.6; `W_(0)` → §1.3 (corrected); `W_(1)` → §1.3; `γ` acting on `W_(0)` → §1.3 API; `t′` and `χ⁽¹⁾` → §1.3 and PadicPeriodRings §3.3; `Ext` in `C(G_K)` → §§0.5, 1.2.

Source independence: changed passages only. I compared 7 passages of §1.3 (definition, equivalence, rationale, citation note, proof route, API bullet, new Check) with 2 sources (CN25 §2.2.2 and footnote 3; Fontaine03 §§2.1, 2.5). They share nothing beyond the formula `(g₁ − 1)⋯(g_r − 1)` and the forced definition of `W^f`. The largest share is CN25's, 80 of 141 citations by key. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 0–1 state Fontaine's theory of almost `C_p`-representations (Fontaine 2003, Théorèmes A–D and 6.1). Colmez–Nizioł (CN25 §2.2) use its generalized-invariant computation of `Ext` (§§1.3–1.4) in their work on the `C_st`-conjecture for `p`-adic analytic spaces. This rests on the README's Summary and on CN25 §2.2.2.

Scope: mainstream mathematics — the change corrects §1.3, whose object comes from Fontaine03 (Documenta Mathematica, Extra Volume Kato, 2003, pp. 285–385; venue read from the page headers of the open text). Fontaine03 also carries the arithmetic headlines §§0.2, 0.10 and 1.5. A correction passes step 0.

## Not verifiable

- none

## Source issues

- **Error** in Fontaine03 at §2.5, pp. 308–309: the source cuts `W_(i,n)` out of all of `W` by a condition over every `g ∈ G_K`, then identifies `K_∞ ⊗_K W_(i)` with a characteristic subspace of `W^f`; it should impose the condition on `W^{H_K}`: for `W = C`, a Witt vector `w` with `φ(w) − w = 1` lies in `C_(0,1)` but is not `H_K`-fixed; affects a stated result.
- **Error** in CN25 at footnote 3, p. 10: the source defines the generalized invariants as the elements of `W` killed by all products `(g₁−1)⋯(g_r−1)` with `g_i ∈ G_K`; it should take the elements of `W^{H_K}` killed by such products over `Gal(K_∞/K)`, as Proposition 2.7 and Corollary 2.9 (`W_(0) = K`) need; affects a stated result.
- **Misprint** in CN25 at Proposition 2.7, p. 10: the source writes `χ^{-1}(γ)` in the second differential for `γ ∈ Gal(K_∞/K)`, on which `χ` need not be defined; it should be `χ⁽¹⁾(γ)^(−1) = exp(−log χ(γ̃))`, as in Fontaine03 Théorème 2.14; affects nothing.
- **Misprint** in CN25 at the proof of Lemma 2.10, p. 11: the source gives `W_(1)` nonzero for `0 ≤ j ≤ j − 1`; it should be `0 ≤ j ≤ k − 1`; affects nothing.

## Filed text

Filed text: none found.

## For the human reviewers

- none

# Review of KacMoodyPartII (pull request #8023 at a5bf1cb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 148 changed lines since `d6212b7`. In this folder the change adds section signs to citations of QuantumEnvelopingAlgebras, KacMoody and RootSystems, adds the word "its" five times in the QuantumEnvelopingAlgebras bullet of Scope and ownership, and reflows a few lines; no statement, heading or Lean declaration changes. I resolved every changed citation against the cited roadmap on main, checked how the repository reads the changed *Needs:* and Dependencies lines, compared the fingerprint record (58 units, all editorial) with the text, checked the consumers' citations of §§5.3, 5.5, 5.6 and 6.4 against those sections, reread the sampled locators the change touches in Kashiwara 1991, Kashiwara 1993 and Bao–Wang 2016, and elaborated `Suggested.lean`. Accepted: no findings, no small corrections, no format notes, and nothing left for the human reviewers.

## Verified sound

Earlier remark: the previous review's one format note asked for signs on "KacMoody 6.2–6.3" in 4.3 and on the bare ids of the QuantumEnvelopingAlgebras bullet of Scope and ownership. Repaired: line 644 reads "*Needs:* 4.2; KacMoody §§6.2–6.3." and lines 1495–1499 read "forms of its §1.0 and §1.4 … (its §2.3) … (its §§2.1–2.2) … (its Layer 3) … (its Layer 4)". QuantumEnvelopingAlgebras has all of these on main (§1.0 the algebra `f` with its form, §1.4 the nilpotent pairing, Layer 3 the integral form, Layer 4 the lattices `V_A(λ)`).

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Whole change: text identical up to signs | head against merge base, every `§` deleted, compared word by word | only difference: the word "its" inserted five times (Scope and ownership, lines 1495–1499) | no statement changed | none |
| 5.2 `[Kᵢ; c choose t] = Σ_j vᵢ^(c(t−j))[c choose j]ᵢKᵢ^(−j)[Kᵢ; 0 choose t−j]` (sampled; changed citation of QuantumEnvelopingAlgebras §§0.3, 3.1) | `t = 1`, `c = 1` | LHS `(vK − v⁻¹K⁻¹)/(v − v⁻¹)`; RHS `v(K − K⁻¹)/(v − v⁻¹) + K⁻¹`, same numerator | holds | none |
| 5.2: QuantumEnvelopingAlgebras §3.1 has the simple-coroot binomial only for `c = 0` | its §3.1 on main | defines `[Kᵢ; 0 choose m]` in base `vᵢ` and `[K_y; c choose m]_v` in base `v` | as README says | none |
| 5.2 Check `fu₀ = q²Fu₀`, `f^(2)u₀ = q²F^(2)u₀` | `U_q(sl₂)`, `V(2ω)`, `fᵢ^(n) = vᵢ^(−n(n−1))Fᵢ^(n)Kᵢⁿ` | `n = 1`: `K u₀ = v²u₀`, factor `v²`; `n = 2`: `v⁻²·v⁴ = v²` | holds | none |
| 5.4 Check, Lusztig's value at `n = 2` | rank one | `(1 − v⁻²)⁻²(1 + v⁻²)⁻¹`; `(1 − v⁻²)(1 + v⁻²) = 1 − v⁻⁴`, so `((1 − v⁻²)(1 − v⁻⁴))⁻¹` | holds | none |
| 5.5 integrality over `A` (sampled; cited by the three consumers) | Kashiwara 1991 at its locators; `U_q(sl₂)`, `λ = nω` | source works over `ℤ[q, q⁻¹]`: (6.1.3), (6.1.5), (7.3.2), (7.5.6) are `A`-statements (Kashiwara1991 lines 1341, 1348, 1545, 1642); rank one: `f^(m)u_λ`, `m ≤ n` | holds | none |
| 5.5 kernel item (Kashiwara 1993 (4.3.2)–(4.3.3), Proposition 4.3.1) | source (Kashiwara1993 lines 457–470) | source: `G(b)u_λ = G_λ(π_λ b)`, bijection of `{π_λ b ≠ 0}` with `B(λ)`; README: same | holds | none |
| 5.6 `r(θᵢ^(n)) = Σ vᵢ^(ab)θᵢ^(a) ⊗ θᵢ^(b)` (sampled; changed citation of QuantumEnvelopingAlgebras §1.0) | `n = 2` | QuantumEnvelopingAlgebras §1.0 Check: `r(θ²) = θ²⊗1 + (1+qᵢ²)θ⊗θ + 1⊗θ²`; `(1+qᵢ²)/(qᵢ+qᵢ⁻¹) = qᵢ = vᵢ^(1·1)` | holds | none |
| 5.6 negative control over `A_ℚ` | `A₂`, `x = (3θ₁θ₂ + 4θ₂θ₁)/5` | `(9 + 16)/25 = 1`, coefficients `3/5, 4/5` not integers | holds | none |
| 0.1 `¯`, `*`, `φ` (sampled; Kashiwara 1993 (1.2.1)–(1.2.3)) | source (Kashiwara1993 lines 87–90) | source: `¯` fixes `eᵢ, fᵢ`, inverts `q`, `q^h`; `*` fixes `eᵢ, fᵢ`, inverts `q^h`; `φ` swaps `eᵢ, fᵢ`; README: same | holds | none |
| 5.2 bar of `V(λ)` (Kashiwara 1993 (4.2.2)) | source (Kashiwara1993 line 430) | source: `Pu_λ ↦ P̄u_λ`; README: `κ(P)u_λ ↦ κ(P̄)u_λ` | holds | none |
| 4.3 Check (sampled; changed *Needs:*) | `A₂`, `λ = ω₁ + ω₂` | adjoint module: dimension `8`, zero weight space `2`; README: `8`, two zero-weight elements | holds | none |
| 6.4 `V_A(λ)` is that of QuantumEnvelopingAlgebras §4.1 (sampled; changed citation) | `U_q(sl₂)`, `V(2ω)` | QuantumEnvelopingAlgebras §4.1 Check basis `b₀, Fb₀, F^(2)b₀`; here `u₀, v²Fu₀, v²F^(2)u₀`, units apart | same `A`-span | none |
| 7.7 hypotheses (sampled; Bao–Wang 2016 Theorem 2.7) | source (BaoWang2016 line 157) | source: `M = ^ωL(λ)` or `M' = L(λ)`; README: the same two cases | holds | none |
| Fingerprint record: 58 units of this folder `editorial` | each unit at the merge base and at this head | signs, five "its", reflow; no hypothesis or conclusion differs | editorial is right | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | QuantumEnvelopingAlgebras §§1.0–1.3a | yes | yes | `f`, presentation, Hopf structure, triangular decomposition, Serre theorem |
| 1.1 | QuantumEnvelopingAlgebras §§1.1, 2.3 | yes | yes | `U`; category `O(U)` |
| 1.2 | QuantumEnvelopingAlgebras §§1.1, 1.3, 2.3 | yes | yes | presentation, triangular decomposition, character formula |
| 1.2 | KacMoody §§3.1, 4.4, 6.2 | yes | yes | `L(λ)`, Weyl–Kac, path multiplicities |
| 1.3 | QuantumEnvelopingAlgebras §2.3 | yes | yes | quantum Casimir |
| 1.3 | KacMoody §§3.3, 6.3 | yes | yes | complete reducibility; Littlewood–Richardson |
| 1.5 | QuantumEnvelopingAlgebras §2.3 | yes | yes | Casimir scalars |
| 3.1 | QuantumEnvelopingAlgebras §§1.0–1.1 | yes | yes | skew derivatives, form, presentation |
| 4.3 | KacMoody §§6.2–6.3 | yes | yes | path multiplicities; Littlewood–Richardson rule |
| 5.2 | QuantumEnvelopingAlgebras §§0.3, 3.1 | yes | yes | Laurent Gaussian binomials; `U_A` and its torus |
| 5.5 | KacMoody §2.1 | yes | yes | Weyl group, simple reflections |
| 5.6 | QuantumEnvelopingAlgebras §1.0 | yes | yes | `r`, form |
| 6.1 | QuantumEnvelopingAlgebras §§2.1–2.3 | yes | yes | `Tᵢ`, root vectors, `O(U)` |
| 6.2 | QuantumEnvelopingAlgebras §§2.2, 3.2 | yes | yes | root vectors, integral PBW |
| 6.3 | QuantumEnvelopingAlgebras §§1.2–1.3, 2.2, 3.1–3.2 | yes | yes | counit, decomposition, root vectors, `U_A`, PBW |
| 6.4 | QuantumEnvelopingAlgebras §§3.2–3.3, 4.1–4.2 | yes | yes | PBW, `v = 1`, `V_A(λ)`, `Φ_λ` |
| 7.3 | QuantumEnvelopingAlgebras §1.1, §5.3 | yes | yes | presentation; modified algebra |
| 7.5 | QuantumEnvelopingAlgebras §§1.0–1.3, §5.3 | yes | yes | nondegenerate form; modified algebra |
| 7.6 | QuantumEnvelopingAlgebras §1.2, §5.3 | yes | yes | coproduct; modified algebra over `A` |
| Layer 6 Dependencies | RootSystems §2.2 | yes | yes | length and reduced expressions, `ℓ(w₀) = |Φ⁺|` |

Downstream use: integrality of the global basis over `A` in every symmetrizable type, as KLRAlgebras, GeometricKLRAlgebras and QuantumGroupsAtRootsOfUnity cite it at this head, 6 clauses: symmetrizable datum → Conventions, QuantumEnvelopingAlgebras §0.1; `f_A`, `V_A(λ) = U⁻_A u_λ` → 5.2; existence of `G(b)`, `G_λ(b)` → 5.3; `A`-bases and the kernel → 5.5; transport to `U⁻_A` and Lusztig's characterization → 5.6 with QuantumEnvelopingAlgebras §1.0; identification with QuantumEnvelopingAlgebras' `V_A(λ)` in finite type → 6.4.

Overlap check: read QuantumEnvelopingAlgebras (main), QuantumGroupsAtRootsOfUnity (main and this head) and KLRAlgebras (main and this head). `f`, `U`, `U_A` and `V_A(λ)` are QuantumEnvelopingAlgebras' and cited here; the global basis (5.3) and its integrality (5.5) are owned here, and KLRAlgebras and QuantumGroupsAtRootsOfUnity say so at this head; nothing has two owners. Four other open pull requests change this roadmap and each merges cleanly with this head.

Dependency check: `depcheck: 152 roadmaps, 793 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`.

Source independence: changed passages only; 5 passages (0.1, 5.2, the kernel item of 5.5, the 5.6 coproduct line, the hypotheses of 7.7) compared with 3 sources (Kashiwara 1991, Kashiwara 1993, Bao–Wang 2016), none shared beyond formulas; largest share Banff, 70 of about 195 source mentions; contents not compared (no layer added, removed or reordered).

Research link: Layers 5–7 state Kashiwara's global bases (Kashiwara, Duke 1991 and 1993), Lusztig's characterization of the canonical basis and Bao–Wang's canonical bases of tensor products (Amer. J. Math. 2016), which KLR categorification and the root-of-unity theory consume; README Summary and Downstream consumers, Bao–Wang 2016 §2.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines rest on Kashiwara, Duke Math. J. 63 (1991) and 69 (1993) (venues read on the scans' first pages), Saito, Publ. RIMS 30 (1994), Lusztig, Birkhäuser 1993, and Bao–Wang, Amer. J. Math. 138 (2016), as the README gives them.

- Record: no heading, layer, item or Lean declaration removed, renumbered or retitled; `Suggested.lean` and `metadata.toml` (`core = true`) unchanged.
- Source locators checked against the text: 12 (Kashiwara 1993 (1.2.1)–(1.2.3), (4.2.2), (4.3.2)–(4.3.3), Proposition 4.3.1; Kashiwara 1991 (6.1.3), (6.1.5), (7.3.2), (7.5.6), Lemma 7.1.2 with §7.2; Bao–Wang 2016 Theorem 2.7).
- Cross-roadmap citations resolved on main: 17 QuantumEnvelopingAlgebras ids (0.1, 0.3, 1.0–1.3, 1.3a, 1.4, 2.1–2.3, 3.1–3.3, 4.1–4.2, 5.3) and its Layers 3 and 4, 7 KacMoody ids (2.1, 3.1, 3.3, 4.4, 6.2, 6.3, and 5.3–6.4 in 4.2), RootSystems §2.2.
- Consumers at this head: KLRAlgebras cites §5.3 for the global basis and §5.5 for integrality; QuantumGroupsAtRootsOfUnity 7.1 cites 5.5 with 6.4 identifying `V_A(λ)`; both match those sections.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 14 `sorry` warnings and no error.
- Automatic checks: every check of the worker's run passed; the repository's reader of supplier signs reports 0 problems on the README; supplier gaps: 0; no file changed outside the pull request's four folders and its record.
- Fingerprints: 58 units of this folder recorded `editorial`, read so by the check, and right for a change of signs and five clarifying words.
- Filed text: none found.

## Filed text

Filed text: none found.

## Not verifiable

- Banff (Kashiwara, CMS Conf. Proc. 16, 1995), Saito (Publ. RIMS 30, 1994) and Lusztig 1993 are not in the sources cache, so their locators in 5.2, 5.3, 5.5, 6.1–6.4 and 7.7 were not read. The change touches none of them.
- The venue of Bao–Wang 2016 was not checked: the arXiv version 2 text was read, and the README gives the journal.

## Source issues

- none

## For the human reviewers

- none

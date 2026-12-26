# Review of GeometricKLRAlgebras (pull request #8023 at a5bf1cb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `d6212b7`. Four passages changed: the proof pointer of §3.3, the consequences paragraph of §3.6, and two bullets of Scope and ownership. They were read against KacMoodyPartII §§5.5–5.6 as this head and `main` have them and against Schiffmann Thms. 3.8, 4.3 and 4.7. Every citation holds, the previous review's one small correction is repaired, and both units are rightly recorded as editorial. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Verified sound

Previous review, C01 (the owned list for Layers 2–3 still claimed the integrality of the global basis): repaired. The item now reads "the identification with Kashiwara's global basis, with the geometric proof of its integrality in every symmetric type that it gives", which agrees with the KacMoodyPartII bullet below it and with KacMoodyPartII's own Scope (Layer 5).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.3 characterization; proof pointer now KacMoodyPartII §5.6 | `A₂`, degree `α₁+α₂`, `x = aθ₁θ₂ + bθ₂θ₁`, `a, b` bar-invariant of top degree `N` | `r(θ₁θ₂)` has `θ₁⊗θ₂ + v⁻¹θ₂⊗θ₁`; Gram `c²`, `v⁻¹c²`, `c = (1−v⁻²)⁻¹`; coefficient of `v^(2N)` is `a_N² + b_N²` | `N = 0`, `x = ±b`; §5.6 states exactly this route | none |
| same, exclusions | `θ₁θ₂+θ₂θ₁`; `θ²` in rank one | constant term `2`; `θ² = [2]θ^(2)`, leading `v²` | excluded | none |
| §3.6: `{G(b)}` an `𝒜`-basis of `_𝒜𝐟`, credited to KacMoodyPartII §5.5 for every symmetrizable datum | rank one; `A₂` degree `α₁+α₂` | `G(θ^(n)) = θ^(n)`, `_𝒜𝐟_(nα) = 𝒜θ^(n)`; `{θ₁θ₂, θ₂θ₁}` on both sides | holds; §5.5 item "integrality over `A`" states it | none |
| §3.6: `{G_Λ(b)}` an `𝒜`-basis of `V_𝒜(Λ)` | `A₂`, `Λ = ω₁`, degree `α₁+α₂` | `κ(θ₁θ₂)u = 0`, `κ(θ₂θ₁)u ≠ 0`; rank 1 both sides | holds (§5.5, nonzero `G_λ(b)`) | none |
| §3.6: Lusztig's characterization for `{G(b)}`, credited to KacMoodyPartII §5.6 | `x = (3θ₁θ₂+4θ₂θ₁)/5` | `(x,x)_L = c²(25/25 + (24/25)v⁻¹)`, `x ∉ _𝒜𝐟` | excluded only by integrality over `ℤ`, as both Checks say | none |
| §3.6: "the route below gives a geometric proof in symmetric type" | inputs of the route | KacMoodyPartII §5.5 used over `A_ℚ` and `ℚ(v)` only; `(G,G) ∈ δ+vA₀` from its §§3.3, 5.4; `𝐁 ⊂ _𝒜𝐟` from §3.2 here | independent of KacMoodyPartII's integrality over `A` | none |
| Scope: owned item for Layers 2–3 and the KacMoodyPartII bullet | KacMoodyPartII Scope (Layer 5) and §5.6 | owned there: integrality over `ℤ[v,v⁻¹]`, every symmetrizable datum, the characterization; "not treated": identification with the geometric basis | one owner for each object | none |
| `𝒜` against `A` | `v = q⁻¹` | `ℤ[q,q⁻¹] = ℤ[v,v⁻¹]`; `(θᵢ,θᵢ)_L = (1−v⁻²)⁻¹` in both | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 (proof pointer) | KacMoodyPartII §5.6 | yes, main and this head | yes: `x = Σ a_b G(b)`, coefficient of `v^(2N)` | |
| §3.6 | KacMoodyPartII §3.3 | yes | yes: orthonormality of `B(∞)` | |
| §3.6 | KacMoodyPartII §5.3 | yes | yes: `G(b)` | |
| §3.6 | KacMoodyPartII §5.4 | yes | yes: dictionary of forms | |
| §3.6 | KacMoodyPartII §5.5 | yes | yes: `A_ℚ`-basis, string property, `𝐟θᵢ^m` with `*`, `κ(G(b))u_λ`, `A`-bases for every symmetrizable datum | |
| §3.6 | KacMoodyPartII §5.6 | yes | yes: almost orthonormality, characterization in every symmetrizable type | |

- Source locators checked: 3, in Schiffmann arXiv v2 (Thm. 3.8 with its pointer to Lusztig 1993 Thm. 14.2.3, Sch09 lines 2254–2257; Thm. 4.3 and the paragraph after it, lines 3357–3364; Thm. 4.7, lines 3456–3470). Of the seeded sample only §3.6 lies in changed text.
- Cross-roadmap citations resolved: 7 (the table, and KacMoodyPartII's Scope and its Downstream consumers paragraph); this pull request changes only `§` signs in KacMoodyPartII, none in §§5.5–5.6.
- Library: no declaration added or changed; `Suggested.lean` is unchanged and its docstring still names the comparison with Kashiwara as not statable.
- Automatic checks: all passed. Dependency check: `depcheck: 155 roadmaps, 807 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01`.
- Elaboration: one warning, `declaration uses sorry` at line 233.
- Fingerprints: §§3.3 and 3.6 recorded editorial; read at `main` and at this head, their statements, hypotheses and needs lines are unchanged (a proof pointer moves from §6.3 to §5.6; a parenthesis on finite type becomes a sentence crediting §§5.5–5.6). The kind is right.
- Pull request text: title and the GeometricKLRAlgebras bullet agree with this head; `metadata.toml` has `core = true`; nothing changed outside the four folders and the record file.
- Downstream use: §3.6, `𝐁 = {G(b)}` and its consequences, 4 clauses: `𝐁` → §3.2; `G(b)` → KacMoodyPartII §5.3; `v = q⁻¹` → Conventions; consequences → §§3.2, 3.3, 3.5 here and KacMoodyPartII §§5.5–5.6.
- Filed text: none found.

Overlap check: read KacMoodyPartII, KLRAlgebras, CyclotomicHeckeAlgebras; integrality of the global basis over `𝒜` and the algebraic characterization are owned by KacMoodyPartII §§5.5–5.6, the identification with the geometric basis by GeometricKLRAlgebras §3.6. The two other open pull requests that touch this README merge cleanly with this one.

Source independence: changed passages only; 4 passages compared with 2 sources (Schiffmann arXiv v2, Thms. 3.8, 4.3, 4.7; KacMoodyPartII §§5.5–5.6), none shared. Arrangement not compared: the change adds, removes or reorders no layer.

Research link: Layer 3 states Lusztig's canonical basis (Lusztig 1991) and its identification with Kashiwara's global basis (Grojnowski–Lusztig 1993); Layer 5 states the Varagnolo–Vasserot theorem (2011), used by Rouquier (2012) and Webster (2015, 2019) for categorification. Rests on the README's Summary and References and on Schiffmann §§3.2 and 4.

Scope: mainstream mathematics — the change adds no target or source. The headline sources are Lusztig, J. Amer. Math. Soc. 4 (1991); Varagnolo–Vasserot, J. reine angew. Math. 659 (2011), checked on Crossref; Webster, Doc. Math. 24 (2019), checked against arXiv's journal reference.

## Not verifiable

- Lusztig, *Introduction to quantum groups*, Thm. 14.2.3: no legal open copy; cited through Schiffmann Thm. 3.8, as the README says.
- Grojnowski–Lusztig, Contemp. Math. 153 (1993): no legal open copy; cited through Schiffmann Thms. 4.3 and 4.7, as the README says.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none

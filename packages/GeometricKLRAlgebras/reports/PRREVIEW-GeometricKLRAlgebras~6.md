# Review of GeometricKLRAlgebras (pull request #8023 at b798c12)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `d6212b7`. Three passages changed: §3.3, §3.6, and the KacMoodyPartII bullet of Scope and ownership. They were checked against KacMoodyPartII §§5.5–5.6 on main, which prove integrality over `ℤ[v, v⁻¹]` and Lusztig's characterization for every symmetrizable datum, and against Schiffmann Thms. 3.8, 4.3 and 4.7. Every citation holds, the geometric route of §3.6 still uses no integrality over `𝒜` from KacMoodyPartII, and both units are rightly classified as editorial. Accepted with one small correction and no format notes: the list of what this roadmap owns still claims the integrality of the global basis, which the edited bullet now gives to KacMoodyPartII. Nothing is left for a human to decide.

## C01 — Scope and ownership still lists the integrality of the global basis as this roadmap's, while the edited bullet below it gives it to KacMoodyPartII

As things stand, the section names two owners for the same statement, and a reader cannot tell which roadmap should formalize it. The owned item for Layers 2–3 (line 1175) still reads "the identification with Kashiwara's global basis and the integrality of the global basis in every symmetric type". The bullet this change rewrites (lines 1195–1196) now says that KacMoodyPartII owns "global bases, their integrality over `𝒜` … for every symmetrizable datum". Symmetric types are among the symmetrizable ones, and KacMoodyPartII's own Scope lists that integrality under its Layer 5. The pull request's description says only the identification "stays here", and in KLRAlgebras the same change rewrote the corresponding claim as a second proof.

No stated result is affected. §3.6 now credits KacMoodyPartII §§5.5–5.6 and gets the consequences from the identification. The smallest fix is to change line 1175 so that this roadmap owns "the identification with Kashiwara's global basis, with the geometric proof of its integrality in every symmetric type that it gives". The description would then be accurate as written.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.3 characterization, leading-coefficient argument now cited at KacMoodyPartII §5.6 | `A₂`, degree `α₁+α₂`; rank one, `n = 2` | `(θ₁θ₂,θ₁θ₂)_L = (θ₂θ₁,θ₂θ₁)_L = c²`, `(θ₁θ₂,θ₂θ₁)_L = v⁻¹c²`, `c = (1−v⁻²)⁻¹`; `(θ^(2),θ^(2))_L = 1+v⁻²+2v⁻⁴+…` | holds | none |
| same, exclusions | `x = θ₁θ₂+θ₂θ₁`; `x = (v+v⁻¹)θ₁θ₂`; `x = −θ₂θ₁`; `θ²` | constant term 2; leading `v²`; `c² ∈ 1+v⁻¹ℤ[[v⁻¹]]` (kept as `−b`); `θ² = [2]θ^(2)` leading `v²` | holds; KacMoodyPartII §5.6 route is this argument, which applies to `𝐁` via §3.2 | none |
| §3.6: `{G(b)}` an `𝒜`-basis of `_𝒜𝐟`, credited to KacMoodyPartII §5.5 for every symmetrizable datum | rank one; Kronecker quiver, degree `α₁+α₂`; `B₂` | `G(θ^(n)) = θ^(n) ∈ 𝐁`, `_𝒜𝐟_(nα) = 𝒜θ^(n)`; Kronecker: `θ₁θ₂, θ₂θ₁ ∈ 𝐁`; `B₂`: KacMoodyPartII only | holds | none |
| §3.6: `{G_Λ(b)}` an `𝒜`-basis of `V_𝒜(Λ)` | `sl₂`, `Λ = 2ω`; `A₂`, `Λ = ω₁` | `u₀, Fu₀, F^(2)u₀`; degree `α₁+α₂`: `f₁f₂u = 0`, `f₂f₁u ≠ 0`, rank 1 on both sides | holds (KacMoodyPartII §5.5, nonzero `G_λ(b)`) | none |
| §3.6: Lusztig's characterization for `{G(b)}`, credited to KacMoodyPartII §5.6 | `x = (3θ₁θ₂+4θ₂θ₁)/5` | `(x,x)_L = c²(1 + (24/25)v⁻¹) ∈ 1+v⁻¹ℚ[[v⁻¹]]`, `x ∉ _𝒜𝐟` | excluded by integrality over ℤ, as both roadmaps' Checks say | none |
| §3.6: "the route below gives a geometric proof" | inputs of the route | KacMoodyPartII §5.5 used over `A_ℚ` only; `(G,G) ∈ δ+vA₀` from §§3.3, 5.4, 5.6 (no ℤ-integrality); §§3.2–3.5 here | independent of KacMoodyPartII's integrality over `A` | none |
| Scope bullet: KacMoodyPartII owns integrality and the characterization; identification not treated there | KacMoodyPartII Scope on main | owned list, Layer 5: over `ℤ[v, v⁻¹]`, every symmetrizable datum, Lusztig's characterization; not treated: identification with the geometric basis | holds | none |
| Scope, owned item for Layers 2–3 (line 1175) | against lines 1195–1196 and KacMoodyPartII Layer 5 | both claim integrality in symmetric type | stale | C01 |
| `𝒜` against `A` | `v = q⁻¹` | `ℤ[q,q⁻¹] = ℤ[v,v⁻¹]`; both bars fix `θᵢ^(n)`, `v ↦ v⁻¹`; `(θᵢ,θᵢ)_L = (1−v⁻²)⁻¹` both | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 (proof pointer) | KacMoodyPartII §5.6 | yes, main and head | yes: `x = Σ a_b G(b)`, leading coefficient of `v^(2N)` | its §6.3 now defers the characterization to 5.6 |
| §3.6 | KacMoodyPartII §3.3 | yes | yes: orthonormality of `B(∞)` | |
| §3.6 | KacMoodyPartII §5.3 | yes | yes: `G(b)` | |
| §3.6 | KacMoodyPartII §5.4 | yes | yes: dictionary of forms | |
| §3.6 | KacMoodyPartII §5.5 | yes | yes: `A_ℚ`-basis, string property, `fθᵢ^m` with `*`, `κ(G(b))u_λ`, `A`-bases | |
| §3.6 | KacMoodyPartII §5.6 | yes | yes: almost orthonormality, characterization | |
| Scope | KacMoodyPartII Scope and ownership | yes | yes: Layer 5 owned; identification not treated | |

- Source locators checked: 3 (Schiffmann Thm. 3.8 with Lusztig 1993 Thm. 14.2.3; Thms. 4.3 and 4.7 with the paragraph after them), in arXiv v1 (Schiffmann lines 2254–2257, 3356–3363, 3455–3470); v2 has the same numbering.
- Cross-roadmap citations resolved: 8, on main. KacMoodyPartII §§5.5–5.6 have the same content at this head (only `§` signs added) and in its three open revisions.
- Library: no declaration added or changed; `Suggested.lean` is unchanged and its docstring still names the comparison as not statable.
- Automatic checks all passed. Dependency check: 84 roadmaps, 337 edges, 0 problems. Section check: 0 findings against `d6212b789d01`.
- Elaboration: one warning, `declaration uses sorry` at line 233.
- Fingerprints: §§3.3 and 3.6 are recorded as editorial. Read at main and at head, their statements, hypotheses and needs lines are unchanged, so the classification is right.
- Downstream use: §3.6, `𝐁 = {G(b)}` and its consequences, 4 clauses: `𝐁` → §3.2; `G(b)` → KacMoodyPartII §5.3; `v = q⁻¹` → Conventions; consequences → §§3.2, 3.3, 3.5 here and KacMoodyPartII §§5.5–5.6.
- Filed text: none found.

Overlap check: read KacMoodyPartII (main, this head and its three open revisions), KLRAlgebras (main and this head), CyclotomicHeckeAlgebras, TwoKacMoodyAlgebras and TensorProductAlgebrasAndKnotHomology. Two objects are shared. Integrality of the global basis over `𝒜` and its algebraic characterization belong to KacMoodyPartII §§5.5–5.6 (this roadmap's owned list still claims the integrality, C01). The identification with the geometric basis belongs to GeometricKLRAlgebras §3.6, and CyclotomicHeckeAlgebras cites it there. The open pin bump that also edits this README touches only the supplier contracts and merges cleanly with this change.

Source independence: changed passages only; 3 passages compared with 2 sources (Schiffmann arXiv v1, Thm. 3.8 and Thms. 4.3, 4.7; KacMoodyPartII §§5.5–5.6), none shared. Arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layer 3 states Lusztig's canonical basis (Lusztig 1991) and its identification with Kashiwara's global basis (Grojnowski–Lusztig 1993). Layer 5 states the Varagnolo–Vasserot theorem (2011), which Rouquier (2012) and Webster (2015, 2019) use for categorification. This rests on the README's Summary and References and on Schiffmann §§3.2 and 4.

Scope: mainstream mathematics — the change adds no target or source. The headline sources are Lusztig, J. Amer. Math. Soc. 4 (1991); Varagnolo–Vasserot, J. reine angew. Math. 659 (2011), checked on Crossref; Webster, Doc. Math. 24 (2019), checked against arXiv's journal reference.

## Not verifiable

- Lusztig, *Introduction to quantum groups*, Thm. 14.2.3: a book with no legal open copy, cited through Schiffmann Thm. 3.8, which the README already says.
- Grojnowski–Lusztig, Contemp. Math. 153 (1993): no legal open copy found, cited through Schiffmann Thms. 4.3, 4.7, which the README already says.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none

# Review of QuantumGroupsAtRootsOfUnity (pull request #8023 at b798c12)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `d6212b7`. I checked every re-pointed citation against KacMoodyPartII as it stands: (G1) and (W) now cite §5.6, and 7.1 cites §5.5 with §6.4. Each cited section states what this roadmap uses, with hypotheses that cover it. Ryom-Hansen's own route for the global basis over `ℤ[q, q⁻¹]` (§§2.5–2.6, through Kashiwara 1991 §7.2) is the route of KacMoodyPartII §5.5, so the move away from §6.3 is sound. The fingerprint record's `editorial` kinds are right. Accepted, with two small corrections and no format notes, none blocking. One correction asks for a body citation in 7.1 that the change left behind; the other is about untouched Needs lines. Nothing is left for a human to decide.

## C01 — The text of 7.1 still takes the global basis of `V_A(λ)` from KacMoodyPartII 6.3–6.4, while its Needs line now leaves 6.3 out

The change left the Demazure-module item of 7.1 as it was (line 994): "`{G_λ(b) : b ∈ B(λ)}` be the global basis of `V_A(λ)` (KacMoody, Part II 5.5 and 6.3–6.4)". Several places now say 5.5 with 6.4:

- the Needs line of 7.1 (line 1037);
- Layer 7's Dependencies (line 1110);
- the contract line for 7.1 under Exact supplier contracts (line 1874);
- the description ("Layer 7 and its imports cite 5.5 and 6.4 rather than 6.3–6.4").

So a reader cannot tell which supplier section 7.1 rests on. Nothing becomes false. KacMoodyPartII §5.5 gives the `A`-basis in every symmetrizable type, and §6.4 identifies its `V_A(λ)` with QuantumEnvelopingAlgebras §4.1's. §6.3 still comes in through §6.4's own Needs line. The repair is to write "(KacMoody, Part II 5.5, with 6.4 identifying `V_A(λ)`)", as the contract line at 1874 already does.

## C02 — Untouched text: three Needs lines cite QuantumEnvelopingAlgebras sections as bare lists, and this roadmap's own section numbers shadow them

This is about 1.1, 1.8 and 7.1, in `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`:

- line 341 (1.1): "QuantumEnvelopingAlgebras 0.1, 3.1–3.3, 5.3, 7.1";
- line 515 (1.8): "QuantumEnvelopingAlgebras 3.2, 3.3, 4.2, 7.1";
- line 1038 (7.1): "QuantumEnvelopingAlgebras 3.2, 5.3".

In each, every id after the first has no sign of its own. This roadmap has its own §§3.1, 3.3, 4.2, 5.3 and 7.1. The content repository's dependency reader drops such an id whenever the citing README defines it (`drop_ambiguous` in `.github/scripts/gen_umbrella.py`). So those QuantumEnvelopingAlgebras edges are lost without any warning. This is the problem the pull request repairs in KacMoodyPartII. In a separate pull request, the lists would read:

- `QuantumEnvelopingAlgebras §§0.1, 3.1–3.3, 5.3 and 7.1`;
- `QuantumEnvelopingAlgebras §§3.2, 3.3, 4.2 and 7.1`;
- `QuantumEnvelopingAlgebras §§3.2 and 5.3`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.4, (G1) now at KacMoodyPartII §5.6 | rank one, `n = 2`; `A₂` in degree `α₁+α₂` | `(F^(2),F^(2)) = ((1−v⁻²)(1−v⁻⁴))⁻¹ ∈ 1+v⁻¹ℤ[[v⁻¹]]`, but `(F²,F²)` has leading term `v²`. `A₂`: `(F₁F₂,F₁F₂) = (1−v⁻²)⁻²`, `(F₁F₂,F₂F₁) = v⁻¹(1−v⁻²)⁻²` | holds; §5.6 states all five clauses | none |
| 5.4, `x = F₁F₂ + F₂F₁` (negative control) | `A₂`, degree `α₁+α₂` | `(x,x) = 2(1−v⁻²)⁻² + 2v⁻¹(1−v⁻²)⁻²`, leading coefficient 2, so not in `1+v⁻¹ℤ[[v⁻¹]]` | excluded, as the characterization says | none |
| 5.5, (W) now at KacMoodyPartII §§5.6, 6.4 | `sl₂`, `λ = 2ω`; `A₂`, `λ = ω₁` | `sl₂`: `𝐁(λ) = {1, F, F^(2)}`, kernel spanned by `F^(m)`, `m ≥ 3`, rank 3 = `dim V(2ω)`. `A₂`: `F₁F₂v = 0`, `F₂F₁v ≠ 0`, basis `v, F₁v, F₂F₁v`, rank 3 | holds; §5.6 gives basis, kernel and `ψ_λ`; §6.4 the lattice | none |
| 7.1, global basis of `V_A(λ)` (C01) | `sl₂`, `λ = nω`; Ryom-Hansen §§2.5–2.6 | §5.5: `G_λ(θ^(m)) = f^(m)u_λ`, `m ≤ n`, `A`-basis. Ryom-Hansen (2.6.2): `ℤ[q,q⁻¹]`-basis from Kashiwara 1991 §7.2 `(G_l2)`, §5.5's route | supported by §5.5 with §6.4; body citation of 6.3 left behind | C01 |
| 7.1, Demazure Check | `SL₂`, `λ = nω` | `E^(k)F^(n)v_λ = [⟨λ,h⟩−n+k choose k]F^(n−k)v_λ = [k choose k]F^(n−k)v_λ = F^(n−k)v_λ`; `B_s(λ) = B(λ)`, `n+1` elements | holds | none |
| 6.3, filtration theorem (headline, consumes 5.5) | `sl₂`, `V(1) ⊗ V(1)` | subquotients `V_A(2)`, `V_A(0)`: ranks `3 + 1 = 4 = 2·2` | consistent with (W) as re-pointed | none |
| 7.2, strong linkage (headline, consumes 7.1) | `SL₂`, `Δ(ℓ)` | `s_(α,ℓ)·ℓ = −ℓ−2+2ℓ = ℓ−2`; the factors `L(ℓ−2)` and `L(ℓ)` have dimensions `ℓ−1` and `2`, total `ℓ+1` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | KacMoodyPartII §5.6 | yes, on main and at head | yes | transport to `U`: `ψ`-invariant `A`-basis of `U⁻_A`, homogeneous, contains `Fᵢ^(n)`, characterization |
| 5.4 | KacMoodyPartII §6.3 | yes | yes | item "Lusztig's normalization": `G(b_𝐢(c))⁻` is the unique `ψ`-invariant element of `F̄_𝐢^(c) + v⁻¹𝓛⁻` |
| 5.5 | KacMoodyPartII §5.6 | yes | yes | nonzero `G(b)⁻u_λ` form an `A`-basis of `U⁻_A u_λ`; kernel; `ψ_λ`-invariance; every symmetrizable type |
| 5.5 | KacMoodyPartII §6.4 | yes | yes | identifies `V_A(λ)` with QuantumEnvelopingAlgebras §4.1's (finite type) |
| 5.5 | QuantumEnvelopingAlgebras §4.1 | yes | yes | `V_A(λ) = U_A v_λ`, free; unchanged citation |
| 7.1 | KacMoodyPartII §2.2 | yes | yes | crystal bases, `εᵢ`, `φᵢ` |
| 7.1 | KacMoodyPartII §3.2 | yes | yes | `L(λ)`, `B(λ)` |
| 7.1 | KacMoodyPartII §5.5 | yes | yes | `A`-basis over `A` in every type, string property, extremal vectors |
| 7.1 | KacMoodyPartII §6.4 | yes | yes | lattice identification; brings in §6.3 through its own Needs line |
| 7.1 | QuantumEnvelopingAlgebras §§3.2, 5.3 | yes | yes | unchanged; 5.3 is dropped by the reader (C02) |
| 7.1 | ReductiveGroups §10B; SchubertGeometry S3.2, S5.5, S5.6 | yes | yes | unchanged |
| Layer 5 Dependencies | KacMoodyPartII §§5.4–5.6 | yes | yes | §5.5 is listed though no unit of Layer 5 needs it directly; §5.6 needs it |

Downstream use: 5.5 (Weyl lattices, consumed by the filtration theorem 6.3), 5 clauses: `λ ∈ X⁺` → Conventions; `𝐁` → 5.4 and KacMoodyPartII §5.6; `v_λ`, `V_A(λ)` → QuantumEnvelopingAlgebras §4.1 with KacMoodyPartII §6.4; basis and kernel → KacMoodyPartII §5.6; `ψ_λ` → KacMoodyPartII §5.2.
Downstream use: 7.1's Demazure-module item (consumed by Kempf vanishing and 7.2), 6 clauses: `A`-basis `{G_λ(b)}` → KacMoodyPartII §5.5 with §6.4; `B(λ)`, `ẽᵢ`, `f̃ᵢ`, `εᵢ`, `φᵢ` → KacMoodyPartII §§2.2, 3.2; extremal vectors → KacMoodyPartII §5.5; string property → KacMoodyPartII §5.5; `B_w(λ)` and its properties → 7.1 itself (owned here); the filtration's base change to every `k` → 7.1 itself (Ryom-Hansen §3.7).

- Source locators checked against the text: 4. Ryom-Hansen Theorem 5.5 (RyomHansen03 line 610); §§2.5–2.6 with (2.6.2) (lines 123–155); (3.5.1)–(3.5.4) with Kashiwara 1993 Theorem 3.3.3 (lines 344–372); Lemma 3.4 (line 375). Venues: 3 verified by Crossref DOI records.
- Cross-roadmap citations resolved: KacMoodyPartII §§2.2, 3.2, 5.2, 5.4, 5.5, 5.6, 6.3, 6.4 and its Downstream consumers paragraph (on main at `d6212b7` and at head: the content is unchanged, only § signs are added); QuantumEnvelopingAlgebras §§3.2, 4.1, 5.3; ReductiveGroups §10B; SchubertGeometry S3.2, S5.5, S5.6.
- Automatic checks: all passed. Dependency check: `depcheck: 84 roadmaps, 334 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, 19 warnings, all `declaration uses 'sorry'`, nothing else.
- Fingerprints: every unit of this folder the record lists is `editorial`, and the check reads it so. No statement, hypothesis or conclusion changed: only supplier citations and Needs and Dependencies lists did. The kinds are right.
- Other open pull requests changing this roadmap (5) merge cleanly with this one, and leave the re-pointed lines as they are on main.
- Filed text: none found.
- `metadata.toml`: `topic = "math.QA"`, `core = true`; correct for an algebra roadmap.

Overlap check: read KacMoodyPartII, TemperleyLieb, SpidersAndWebs. The integrality and characterization of the global basis, and (G1) and (W), are owned by KacMoodyPartII (§§5.5–5.6) and cited here. `ψ` on `U_A` and `U_A^±`, the transport of `𝐁` to `U⁺` and the Demazure-module theorem are owned here (KacMoodyPartII Scope says so and excludes Demazure crystals). The Temperley–Lieb envelope and quotients are owned by TemperleyLieb and cited. SpidersAndWebs consumes this roadmap. Nothing is shared.

Source independence: changed passages only; 7 changed passages compared with 1 source (Ryom-Hansen, against 7.1's Demazure item, which the change touches). None shared: the diff changes only citation ids. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 8–9 are the tilting-module construction of fusion categories of Andersen 1992 and Andersen–Paradowski 1995, with Sawin 2006's bound; Layer 7 is Andersen 2003's strong linkage principle. This rests on the README's Summary and References.

Scope: mainstream mathematics — headline targets stated in Andersen, Comm. Math. Phys. 149 (1992); Sawin, J. Knot Theory Ramifications 15 (2006); Andersen, J. Algebra 260 (2003), these three venues verified by Crossref DOI records; also Andersen–Paradowski, Comm. Math. Phys. 169 (1995) and Lusztig, Birkhäuser 1993. The change adds no target.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- **Misprint** in RyomHansen03 at (3.5.3), §3.5, p. 9: the source writes `B_w(λ)` as the union of the `f̃ᵢ^k B_(sᵢw)(λ)`, without removing `0`; it should be that union with `{0}` removed, as 7.1 states it; affects nothing.

## For the human reviewers

- none

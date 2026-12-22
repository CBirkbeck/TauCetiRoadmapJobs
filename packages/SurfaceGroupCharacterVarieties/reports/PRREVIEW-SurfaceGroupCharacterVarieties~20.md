# Review of SurfaceGroupCharacterVarieties (pull request #4629 at 8a065db)

**Verdict:** accepted

**Summary.** An incremental re-review of the 29 lines changed since `279a23c`. They repair the one small correction of the previous review: the kernel of the adjoint representation, which §6.3 and Layer 6's `Γ = ℤ` Example rested on with no owner, is now cited as ReductiveGroups §3.6, a section this pull request adds and which states exactly what is used, and the Borel–Tits request, which no section depended on, is gone, the theorem being named in words in a remark on a route. Accepted, with no finding, no small correction and no format note. Nothing is left for a human to decide.

## Previous findings

The previous review of this folder (at head `279a23c`) had no finding (no R01) and one small correction:

- C01 — repaired: "so `R_u(Z⁰) ⊆ ker(Ad) = Z(G)` (ReductiveGroups §3.6, `G` being connected and `k` of characteristic zero)"; §6.3's *Needs:* and Layer 6's Dependencies cite §3.6; no `gap:` token or "must provide" paragraph remains in the README.

The repair introduced no new problem: the README has no other mention of either request, and §6.4 still ends on ArithmeticGaloisRepresentations §1.17, which states the reductive identity component of a `G`-completely reducible subgroup.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §6.3, converse step `R_u(Z⁰) ⊆ ker(Ad) = Z(G)` (changed citation) | `G = SL₂`, `Z` upper unipotent; `Z = N(T)`; `Z = 1`; `G` a torus | `Ad([[1,1],[0,1]])h = h − 2e`: not semisimple, `Z⁰ = Z` not reductive. `N(T)`: `𝔰𝔩₂ = 𝔱 ⊕ ⟨e,f⟩` semisimple, `Z⁰ = T`. Trivial `Z` and torus `G`: both sides true. | iff holds on all four | none |
| ReductiveGroups §3.6 as cited: `ker(Ad) = Z(G)`, `G` connected, characteristic zero | `GLₙ`; `SL₂`; `O₂` over `ℂ`; `𝔾_a ⋊ 𝔾_m` with `t ↦ tᵖ` in characteristic `p` | `GLₙ`: kernel the scalars `= Z`. `SL₂`: `{±1}` both sides. `O₂`: kernel `SO₂`, centre `{±1}`. Twisted product: `(a,1)` in kernel, centre trivial. | both hypotheses needed and both in §6.3's use | none |
| Layer 6 Example `Γ = ℤ`: `ρ(1) = g` reductive iff `g` semisimple (changed citation) | `g = diag(2, 1/2)`, `g = [[1,1],[0,1]]` in `SL₂`; `g = −1` | `Ad(diag(2,1/2))` has eigenvalues `4, 1, 1/4`: semisimple. Unipotent `g`: `Ad(g) ≠ 1` unipotent, `g_u ∉ {±1}`. `g = −1`: `Ad = 1`, `g` semisimple. | holds | none |
| Contract remark on §1.17 (changed wording): Borel–Tits route to `R_u(H⁰) = 1` | `H = B ⊂ SL₂`; `H = T` | `B`: `P = B`, no Levi contains `B`, so `B` is not completely reducible and the route does not apply; `R_u(B) ≠ 1`. `T`: `R_u = 1`, `P = G`. | route consistent: `R_u(H⁰) ⊆ L ∩ R_u(P) = 1` | none |

The rows of earlier reviews for untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 (sketch and *Needs:*) | ReductiveGroups §3.6 | yes, heading "3.6 The kernel of the adjoint representation", at the end of Layer 3, added by this pull request | yes: connected affine group of finite type, characteristic zero, `ker(Ad) = Z(G)`; §6.3's `G` is connected reductive over an algebraically closed field of characteristic zero | Checks there include the `O₂` and characteristic-`p` negative controls |
| Layer 6 Examples and Dependencies | ReductiveGroups §3.6 | yes | yes, as above | Dependencies write `ReductiveGroups §§3A.5c and 3.6`; §3A.5c also found |
| §6.3 sketch | ReductiveGroups §5.1 | yes, heading "5.1 Unipotent groups" at this head | yes: fixed vectors of unipotent groups | unchanged since the previous review |
| §6.4 (sketch and *Needs:*) | ReductiveGroups Layers 2, 3, 3A, 4, 5, 5P and 7 (in the sketch also §§3A.3 and 5.3) | yes: the seven layer headings, the bold label "3A.3 Finite dimensions, including disconnected groups" and the heading "5.3 Solvable groups" are in ReductiveGroups at this head | yes, as in the previous review: separability in characteristic zero, closed subgroups and quotients, orbit boundaries of smaller dimension, Jordan decomposition, `B = B_u ⋊ T`, the unipotent exponential, complete quotients by Borel subgroups | these citations are not changed by the diff; only the headings were resolved again |
| §6.4 (last sentence of the sketch) | ArithmeticGaloisRepresentations §1.17 | yes, heading "1.17 Complete reducibility and reductive identity components" | yes: `G`-completely reducible closed `H` in connected reductive `G` over an algebraically closed field has reductive `H⁰` | sentence shortened only |

- Change since `279a23c`: 28 README lines (seven passages: §6.3 sketch and *Needs:*, end of §6.4's sketch, Layer 6's Example and Dependencies, the ReductiveGroups and ArithmeticGaloisRepresentations contracts) and `core = true` in `metadata.toml`, which is `main`'s and correct for a `math.GT` roadmap in topology. `Suggested.lean` unchanged; no heading, layer, item or declaration added or removed.
- Source locators: of the seeded sample only §§6.3 and 6.4 fall in changed passages, and their locators are unchanged; read again in BateMartinRohrle2005: §2.4 on its p. 6 (line 261), Lemma 2.6 (line 267), Remark 2.9 (line 300), Corollary 3.42 with `p > 2h − 2` (line 814), Theorem 3.46 for separable subgroups (line 861). The README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: 4 (table above). ReductiveGroups lists this roadmap among its consumers with §6.3.
- Overlap leads: an open pull request changing ReductiveGroups was listed as dropping §§5.1 and 5.3; read at its head, it has `main`'s unsectioned Layer 5, and the two ids are added by this pull request, so nothing is dropped. Two adders of ReductiveGroups §3A.8 are already stated in the description; this folder does not cite §3A.8.
- Automatic checks: all passed (one note of form, the bare `import Mathlib`). Dependency check, rerun: `depcheck: 77 roadmaps, 279 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check, rerun: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`: 32 warnings, all ``declaration uses `sorry` ``, no error.
- Pull request's text: for this folder it says "§6.3 and Layer 6's Example cite ReductiveGroups §3.6; the Borel–Tits request served only a remark on another route and is removed", and names §3.6 as new in ReductiveGroups; both hold at this head.
- Filed text: none found.

Overlap check: read MappingClassGroupsAndCanonicalRepresentations, SurfaceBundlesAndMappingClassGroupsOfSpheres, TeichmullerGeometry (on `main`), GeometricTopologyPartII, BirmanHildenTheory (open); nothing shared with the change, which adds no object to this roadmap; the adjoint kernel has one owner, ReductiveGroups §3.6.

Source independence: changed passages only; 3 passages compared with 1 source (BateMartinRohrle2005, at §2.4 and Theorem 3.46), none shared; largest share BCGGO2024 and Sikora2012, 14 of 83 source mentions each as counted in an earlier review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 characterises reductive surface-group representations (closed orbits, complete reducibility, reductive Zariski closure), the basis of the character varieties in Bradlow–Collier–García-Prada–Gothen–Oliveira 2021, resting on Richardson 1988, Bate–Martin–Röhrle 2005 and Sikora 2009; Layers 1–3 and 7 give the mapping class action Landesman–Litt 2022 study. Rests on the README and its sources.

Scope: mainstream mathematics — character varieties of surface groups: Sikora, Trans. Amer. Math. Soc. 364 (2012); Bate–Martin–Röhrle, Invent. Math. 161 (2005); Richardson, Duke Math. J. 57 (1988); Landesman–Litt, Ann. of Math. 199 (2024). Venues as the README's references and the recorded DOIs give them, not opened on publishers' pages; no source author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record file gives for this folder's units were not checked.
- RichardsonSlodowy1990 (waived) and Richardson1988 (uncertified), cited in §§6.5–6.7 by locator alone; the change touches neither citation.

## Source issues

- none

## For the human reviewers

- none

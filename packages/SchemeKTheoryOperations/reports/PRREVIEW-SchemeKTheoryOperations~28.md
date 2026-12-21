# Review of SchemeKTheoryOperations (pull request #7211 at ef89d56)
**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `fd86bec`: accepted, with no finding, no small correction and no format note. The only change to the roadmap's text is in §6.9, where the comparison of the product now goes through Waldhausen's tensor pairing (Riou, Proposition 3.2.1), §2.5's vector-bundle comparison and §6.8's matrix tensor comparison; this repairs the earlier small correction, and the sentence in UnstableMotivicHomotopyTheory that the earlier review questioned now names §6.9 here as the owner. Nothing is left for a human to decide.

## Deferred findings

- D01 — resolved: UnstableMotivicHomotopyTheory's ownership list (README lines 1487–1495) now says §6.9 here constructs `H•(S)` and `Gr` itself and takes nothing from that roadmap; the old sentence is gone.

## Previous findings

The previous report had no finding (no R01); its two small corrections, at this head:

- C01 — repaired: "Identify the resulting product with Waldhausen's tensor pairing of vector bundles, and through §2.5's vector-bundle comparison and §6.8's comparison of the matrix tensor pairing with the derived K-product, with Soulé's product", citing Riou, Proposition 3.2.1 (p. 13).
- C02 — repaired (it is D01 above): the sentence in `TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md` that this roadmap "uses `H•(S)` of §2.3 and the Grassmannians of §4.3" no longer occurs.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.9: the product from `ℤ×Gr` equals Waldhausen's tensor pairing (Riou Prop. 3.2.1, p. 13) | X = S = Spec k; (i,j) = (0,0), (0,1) | (0,0): `dim(V⊗W) = dim V·dim W`, 1·1 = 1 both sides; (0,1), dim V = 2: `det(1_V⊗u) = u²` both sides | holds; Riou states it for regular S, all X in Sm/S, all (i,j) | none |
| §6.9: Waldhausen's pairing reaches Soulé's product through §2.5 and §6.8 | scope of §2.5 (qcqs with resolution property) and §6.8 (regular finite-dimensional Noetherian, ample family) against X smooth over S | X regular Noetherian separated of finite dimension, so it has an ample family and the resolution property: both sections apply; §2.5 states compatibility "with tensor pairings", §6.8 the matrix-tensor/derived-product comparison | each link is a stated target with covering hypotheses | none |
| same, against Riou Remark 3.2.2 | X affine vs general | Riou compares with Loday's product only for X affine; the README does not rest the general case on the remark but on its own §§2.5, 6.8 | no overclaim of the source | none |
| §6.9 *Needs:* now lists §2.5 | cycle through §2.5 | §2.5 needs §§1.4–1.6, 2.1–2.3, 3.2–3.3 and GeneralAlgebraicKTheory; none needs §6.9; section check: 0 findings | no cycle | none |
| fingerprint of §6.9, recorded `strengthened` | text on the branch it merges into vs head | head requires more (identification with Waldhausen's pairing; base of finite Krull dimension) | `strengthened` is right | none |

The rows of the previous review, of `fd86bec`, for the untouched statements stand as written there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.9 (K-representability paragraph, changed) | no other roadmap (§§2.5, 6.6–6.8 only) | — | — | §2.5 (line 624) and §6.8 (line 2586) state the vector-bundle comparison with tensor pairings and the matrix tensor comparison |
| §6.9 (untouched lines) | StableHomotopyKTheory §§5.7–5.8, 5.18 and 7.1–7.7 | yes, at this head (lines 1961, 1980, 2162, 2284–2369) | yes: cones and fibres, shift, deloopings, Moore coefficients, Bockstein | unchanged |
| §6.9 (untouched line) | GeneralizedCohomology G2.5 | yes (line 609) | yes: sphere/space comparison | unchanged |

- Source locators checked against the text: Riou, Proposition 3.2.1 and Remark 3.2.2 (printed p. 13), §3.3 and Theorem 3.3.2 (pp. 13–14) (Riou lines 499–551).
- Cross-roadmap citations resolved: the three of §6.9 above; UnstableMotivicHomotopyTheory's one mention of this roadmap (README lines 1487–1495) at this head.
- Record comparison with the merge base: the folder differs from the merge base in 4 lines of the README (the paragraph and its *Needs:* line in §6.9); no layer, section, heading or Lean declaration removed, renumbered or added. The other changed files of the folder since `fd86bec` (progress and status reports, `core = true` in `metadata.toml`) are main's, brought in by a merge; `core = true` is right for a `math.KT` roadmap in algebra.
- Layer 6 Dependencies names Layers 1–5, so the new need of §2.5 is covered there.
- Dependency check: `depcheck: 55 roadmaps, 191 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: three `sorry` warnings (lines 74, 92, 110), no error; the file is unchanged. The automatic checks all passed.
- No file outside the roadmap folders the pull request owns and its fingerprint record is changed. The title and description agree with this head: the description's paragraph on this roadmap and its sentence on the fingerprint record (§6.9 strengthened, Waldhausen's pairing) are true of it.
- Overlap check: read KTheoryFiniteLocalFields, GeneralAlgebraicKTheory and KTheoryLowDegrees; nothing shared with the changed text. `H•(S)` and `ℤ×Gr` over a regular base: owner §6.9 here (on main); UnstableMotivicHomotopyTheory (this pull request) says so in its ownership list. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only: 1 passage (the changed sentences of §6.9) compared with 1 source (Riou p. 13), none shared; largest share of locators Weibel, about 209 of 780 bracketed locators; contents not compared (no layer added, removed or reordered).

Research link: §6.9's Morel–Voevodsky representability (1999, Theorem 3.13) and Riou's uniqueness (Riou 2010, Theorems 0.1–0.2) are how the λ- and Adams operations of Soulé (1985) and Gillet–Soulé (1999), built in §§6.7–6.8, extend uniquely to all higher K-groups. This rests on the README's §§6.8–6.9 and on Riou's introduction.

Scope: mainstream mathematics — the change adds no target or source. §6.9 rests on Riou, Journal of Topology (DOI 10.1112/jtopol/jtq005, read on the arXiv page). The roadmap's headlines rest on van der Kallen, Inventiones Mathematicae 60 (1980), which I verified on the Göttingen scan's header.

## Not verifiable

- TT90, 2.1.2(d), p. 284, cited in §6.9 (untouched citation): the README links only a third party's copy, and the Birkhäuser volume has no open copy; not read.

## Source issues

- **Gap** in Riou at §1.1, p. 3 (conventions for Theorems 0.1 and 0.2, p. 2): the source says a regular scheme is Noetherian, separated, with regular local rings, and quotes Morel–Voevodsky's Theorem 3.13 for all such; it should also assume finite Krull dimension, the standing hypothesis of Morel–Voevodsky (pp. 95, 130); affects a stated result.

## For the human reviewers

- none

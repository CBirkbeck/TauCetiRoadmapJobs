# Review of ReductiveGroups (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 208 changed lines since `b25317f`. Checked: the two new sections (§3.6, the kernel of the adjoint representation, and 3A.8, vector stabilizers and quasi-affine homogeneous spaces) with their routes, Checks and pinned declarations; the division of Layer 5 into §§5.1–5.3 against Milne's text; and the re-pointed `*Needs:*` lines and consumer notes. No finding. Accepted, with one small correction (3A.8 credits the quotient step to supplier sections that state no quotient) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — 3A.8's needs line credits "fppf torsors and their quotients" to SchemeAndStackFoundations §§1.13–1.15, which state no quotient

The last step of 3A.8's route, "so `μ_v` is an fppf `H`-torsor and `O_v` represents `G/H`", passes from a torsor to the quotient sheaf. An implementer who opens the sections the `*Needs:*` line names (line 2399) finds group spaces and actions (§1.13), groupoids and stabilizers (§1.14) and torsors with their classes (§1.15), but not the statement that the base of a torsor is the quotient. That statement is SchemeAndStackFoundations §1.5: an invariant map `U → M` that is fppf locally surjective, with `R → U ×_M U` fppf locally surjective, gives `U/R ≅ h_M`. This roadmap's own contract for that supplier already lists §1.5 for quotient sheaves, and §1.14 needs §1.5, so no edge of the build order is lost.

The smallest change: "SchemeAndStackFoundations §§1.5 and 1.13–1.15 for quotient sheaves and fppf torsors", here and in the sentence the change adds to Layer 3A's Dependencies (line 2428).

## N01 — Layer 3's Dependencies do not list what §3.6 uses

The paragraph (line 1957) lists the layer's pinned inputs but not Cartier's theorem, the pinned centre with its base change, or the pinned irreducibility of a geometrically connected group, all of which §3.6 uses. A sentence at its end naming them would keep the list complete. Carried from the previous review.

## Previous findings

The previous review, of `70f8b4d`, had no finding. Its small correction and its format note:

- C01 (two further open pull requests conflict with this README and the description states no order) — repaired. The description's merge-order paragraph now says of every pull request listed under "Also changed by": "whichever of the two merges second is rebased onto the first". #6682 is listed there for this folder; #6303 is no longer among the open pull requests that change it.
- N01 — not repaired: Layer 3's Dependencies are unchanged. Written again as N01.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3A.8 | SchemeAndStackFoundations §§1.13–1.15 | yes, on main and at this head (headings 1.13, 1.14, 1.15) | partly: §1.15 defines fppf torsors (pseudo-torsor isomorphism and local sections), which the route uses; the passage from a torsor to the quotient sheaf is §1.5 | C01 |

§§3.6, 5.1, 5.2 and 5.3 and the changed `*Needs:*` lines of §§6.1–6.3, 6A.4, 7.1, 7.3, 9D.8 and 9D.9 cite only this roadmap's own sections and pinned declarations.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.6: `G` connected, characteristic 0 ⇒ `ker(Ad) = Z(G)` | `GLₙ`; `O₂/ℂ` (disconnected); `𝔾_a ⋊ 𝔾_m` with `(a,t)(b,s) = (a + tᵖb, ts)` in char `p`; trivial group; a torus | `GLₙ`: kernel = scalars = centre. `O₂`: reflection acts by `−1` on `𝔰𝔬₂`, kernel `SO₂`, centre `{±1}`. Char `p`: `(a,1)(b,s)(−a,1) = (b + a(1−sᵖ), s)`, identity at `s = 1+εσ`; central points need `tᵖ = 1`, `a = 0`. Trivial, torus: both sides all of `G` | holds; both hypotheses shown necessary by the Checks | none |
| §3.6 route: `Lie C_G(n) = Lie G` ⇒ `C_G(n) = G` | `μ_p` in char `p` (nonsmooth: `dim Lie = 1 > dim = 0`); `G` reducible | the step needs `C_G(n)` smooth (Cartier, char 0) and `G` irreducible (pinned, for geometrically connected `G`); both are on the needs line | route complete | none |
| 3A.8: `G` smooth, `H = Stab(v)` ⇒ `G/H ≅ O_v`, quasi-affine | `SL₂` on `k²`, `v = e₁`; `B ⊂ SL₂`; `𝔾_m` by `tᵖ` in char `p`; `𝔾_m` by scaling; `v = 0` | orbit `k² ∖ 0`, functions `k[x,y]`, not affine. `SL₂/B = ℙ¹`, proper of dimension 1, not quasi-affine. Stabilizer `μ_p`, `t ↦ tᵖ` of degree `p`, not an isomorphism. `v = 0`: `H = G`, orbit a point | holds; scheme stabilizer shown necessary | C01 (needs line only) |
| 3A.8 pinned case | hypotheses of `fppfHomogeneousQuotientIsoVectorOrbitPoints` | `IsAlgClosed k`, `IsReduced H`, `Algebra.FiniteType k H`, `Module.Finite k M`: as the text says ("algebraically closed field and for reduced `G`"); chart lemma has no field hypothesis beyond `Field k` | agrees | none |
| §5.1: unipotent ⇔ fixed vectors; `G` unipotent ⇔ `G_K` unipotent; no maps to multiplicative type | `𝔾_a`; `α_p`; `μ_p`; `SL₂` | `𝔾_a`, `α_p`: fix `1` in `k + kt`. `μ_p`: character `t ≠ 1`, no fixed vector, yet `μ_p(k̄) = 1`. `SL₂`: no characters, `diag(2, 1/2) − 1` invertible | agrees with Milne 14.3, 14.5, 14.9, 14.12, 14.18; statement unchanged by the division | none |
| §5.2: `R_u` commutes with separable extensions; `G/R_u` reductive over perfect `k` | `𝔾_a ⋊ 𝔾_m`; `SL₂`; `Res_(K/k)𝔾_m`, `K/k` purely inseparable of degree `p` | `R_u = 𝔾_a`, quotient `𝔾_m`. `R_u = 1`. Geometric radical of dimension `p − 1`, `k`-radical of dimension 0: perfectness needed | agrees with Milne 19.9, 19.11, 17.94(a) | none |
| §5.3: `G/G_u` torus over perfect `k`; `G = G_u ⋊ T` over `k̄` | `B₂`; `SO₂/ℝ`; `S₃/ℂ` | `G_u = U₂`, `T` diagonal, `B₂ = U₂ ⋊ T`. `SO₂`: `G_u = 1`, quotient a nonsplit torus. `S₃`: irreducible 2-dimensional representation, so connectedness is needed for Lie–Kolchin | agrees with Milne 16.30, 16.33(a)–(d) (stated there over a perfect field; (d) over `k̄`) | none |
| §6.1 (changed sentence "as §5.2 does for `R_u`"; needs "§5.2's radicals") | `GLₙ`; `SLₙ`, `p ∣ n` | `R(GLₙ) = 𝔾_m`; `Z(SLₙ) = μₙ`, `(Z_red)° = 1`; §5.2 is where the base-change comparison of `R_u` stands | pointer correct | none |

- Source locators checked against the text: 16, all in Milne (6.42, 14.3, 14.5, 14.7, 14.8, 14.9, 14.12, 14.18, 14.21, 16.30, 16.33, 17.94(a), 19.9, 19.11 with their printed pages; 10.33 and 7.12 for the new sections); all correct. The README flags no locator as unverified. Of the seeded sample, §§3.6, 5.1, 5.2 and 5.3 fall in changed text and are in the table; §§6.1 and 6.2 are affected through a pointer only; the others (1.1, 3.1, 3.3, 4.1, 4.3, 7.2, 7.5, 8.1, 8.2) are untouched and unaffected.
- Library declarations opened at the pin: 23 named in the changed passages, all present under the names and namespaces written (among them `Center/Basic.lean`, `Center/BaseChange.lean`, `Smooth/CharZero.lean`, `Connected/Irreducible.lean`, `Representation/VectorStabilizer.lean`, `Representation/Orbit/Basic.lean`, `Solvable/LieKolchin.lean`, `Unipotent/Radical/Descent.lean`).
- Cross-roadmap citations resolved: 1 (the table above). The consumer notes agree with the consumers at this head: SurfaceGroupCharacterVarieties §6.3 and its Layer 6 Examples cite §3.6; AdmissiblePairsAndPadicHodgeStructures §1.1 cites §3.6 and its §5.2 cites 3A.8.
- Record: the README at the merge base has 27 layers and the head keeps every id and title; no heading is removed; Layer 5's three bullets stand whole under §§5.1, 5.3 and 5.2, and the list of former numbering gains the line that maps them.
- Dependency check: `depcheck: 124 roadmaps, 569 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings and nothing else; no `set_option`. The file is unchanged, so there is no new declaration for the one-tactic probe and no headline changes. `metadata.toml` has `core = true`.
- Overlap check: read GroupSchemesOverABase, ReductiveGroupsPartIII, ChevalleyGroups; nothing shared. No roadmap on main or open states §3.6 or 3A.8 a second time (the consumers on main list both as contracts on this roadmap). #2450 adds a different 3A.8, which the description states with the rule for renumbering. No cited id is dropped by an open pull request and this one drops none.
- Description: its ReductiveGroups entry (5 → 3, §3.6 and 3A.8 with their consumers, the 3A.8 clash with #2450) agrees with this head. Outside the folder the diff holds only the pull request's other roadmap folders and its own record file.

Source independence: changed passages only; 8 passages compared with 1 source, none shared; largest share milne, 110 locators (Conrad next, 36); contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 3, 3A and 5 are the structure theory of affine algebraic groups over a field (Milne 2017, Chapters 7, 10, 14, 16, 19); §3.6 and 3A.8 serve basic classes of `G`-isocrystals and reductions of structure group in AdmissiblePairsAndPadicHodgeStructures and reductive Zariski closures in SurfaceGroupCharacterVarieties; from the README and the Milne text read.

Scope: mainstream mathematics — the change adds two textbook statements two roadmaps on main list as contracts on this one: Milne, Algebraic Groups (Cambridge University Press, 2017, as the README's references give it; text read), Propositions 7.12, 10.33 and 14.23, states the orbit isomorphism and the facts around `ker(Ad)`; Layer 5 is its Chapters 14, 16, 19.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record gives for this folder were not checked.
- A refereed text stating §3.6's equality `ker(Ad) = Z(G)` in characteristic zero as one theorem: Milne's text gives the inclusion (Proposition 10.33) and that the quotient is unipotent (Proposition 14.23); Borel's Linear Algebraic Groups is recorded as uncertified and was not opened. The section cites no source and derives the statement by its route, which was checked.

Automatic checks set aside as false positives: none; every check passed.

## Source issues

- **Error** in milne at Remark 12.56, p. 249: the source says a group in characteristic p is linearly reductive iff its identity component is a torus and p does not divide the index; it should say of multiplicative type, or restrict to smooth groups (`μ_p`); affects nothing.
- **Misprint** in milne at Corollary 14.9, p. 282: the proof cites 14.9 itself for coconnectedness of the coordinate ring of a unipotent group; it should cite Theorem 14.5; affects nothing.

## For the human reviewers

- none

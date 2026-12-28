# Review of LocalAnabelianGeometryPartIII (pull request #9705 at afb6f2c)
**Verdict:** accepted

**Summary.** Accepted: the two wording repairs resolve the previous correction and question without changing the mathematical targets or introducing a verified defect. There are no findings, small corrections or format notes. The earlier source-access limitations and questions for human reviewers remain.

## Previous findings

- R01 — repaired: the rank-`N` valuation-ring definitions and preservation argument accepted at `b8ef23d` remain unchanged.
- C01 — repaired: §1.2, lines 224–226, limits zero extension to its formulas and explicitly excludes the constant generator of §0.3 from their indices.
- Previous question about §3.1 — resolved: lines 388–390 no longer assert a counterexample to the N1 converse; they retain the forward implication and say the converse is not a target.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.2: scope of zero extension | `p=3`, `M=1`, `k=𝔽₃`, `α₀=1`, `j=(0,0)` | §0.3 gives `⟨D₀,1⟩=1`; commutator indices lie in `B`, excluding `0`; the leading term has `b≠0`. | The constant generator is never set to zero by these formulas. | C01 repaired |
| §1.2: zero leading term | `p=5`, `γ=(1/3,1)` | `m=0`; `1/3∉ℤ[1/5]`; leading term `0`; the commutator index equation has no solutions, so sum `0`. | `F_γ=0` under the scoped convention. | Formula unchanged |
| §3.1: retained N1 implication and use in §§4.3–4.4 | `F=id`, `j=(0,1)`, `j′=(0,2)`, `p=3` | Diagonal coefficient `1=δ(j,j)`; off-diagonal coefficient `0=δ(j′,j)`; induced residue-group map `id`. | Downstream normalization uses identity on the residue group to obtain N1, never its converse. | Unsupported assertion removed |
| Supplier §2.2: effect on §§5.1–5.2 | Characteristic-zero tower, degree vectors `(1,3,9)` then `(1,3,9)` | Each index vector `(3,3)`; composite degrees `(1,9,81)` give `(9,9)=(3,3)(3,3)`. | Degree-ratio convention is multiplicative and agrees with the compositum formula in these separable uses. | Supplier repair preserves the interface |
| Supplier §0.2: finite coefficient span | `M=1`, `𝔽₉=𝔽₃(i)`, `i²=−1` | `i³−i=i`; `Tr(i)=0`, `Tr(−1)=1`; hence `[i]=0`, `[−1]≠0`. | The corrected `ℤ/p^M` scalar span avoids a nonexistent `W_M(𝔽_q)` action. | P-topology statement consumed here unchanged |

Untouched adversarial rows stand as in the previous review of `b8ef23d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalAnabelianGeometryPartII §7.3 | yes | yes | Main, lines 881–909: one-dimensional class-two ramification ideals. |
| 1.2 | HigherLocalFieldRamification §§2.3–2.4 | yes | yes | This pull request, lines 431–526: filtration, constants and first-residue-field quotient. |
| 3.1 | HigherLocalFieldRamification §2.4 | yes | yes | Lines 515–522 retain the filtered first-residue-field quotient used in normalization. |
| 5.1 | HigherLocalFieldRamification §§2.1–2.2 | yes | yes | Lines 369–429: characteristic-zero fields and vector index; finite extensions in this use are separable. |

- Sources: reopened [Abrashkin 2004, §4.2, p. 316] through the [Numdam copy](https://www.numdam.org/item/JTNB_2004__16_2_293_0/); the extraction's prose is readable but its displayed formulas and membership symbol are not reliable. The §3.1 source lookup failed as recorded below.
- Libraries: opened `WittVector.wittAdd`, `Mathlib/RingTheory/WittVector/Defs.lean`, line 129; reviewed the five unchanged elaborated declarations against the README.
- Suppliers: four citation rows resolved; read the changes to HigherLocalFieldRamification §§0.2, 2.1, 2.2 and 2.4 and their uses here. No object or supplier was added to this folder.
- Automatic checks: targeted build and supplier-gap check passed; the sole reported scanner failure is set aside below. This new folder needs no fingerprint-change entries.
- Dependency output: `depcheck: 165 roadmaps, 1107 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 539f589b7ccd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: direct elaboration and the targeted build passed with only the existing `sorry` warning. A scratch `#check @name` probe for all five declarations also passed: no hypothesis changed or disappeared. Unchanged one-tactic checks stand from the preceding review.
- PR title and description still describe this folder accurately; no changes outside the three named roadmap folders; `core = true`. Filed text: none found.

Overlap check: read LocalAnabelianGeometryPartII and FieldOfNorms on main and in #6810, and HigherLocalClassFieldTheoryKato on main; ownership remains separated. Part II owns one-dimensional reconstruction and class-two input; FieldOfNorms owns the classical field of norms; Kato owns higher reciprocity; this roadmap owns higher-dimensional reconstruction. Neither changed passage adds an object.

Source independence: changed passages only; two passages inspected, one compared with readable prose in one source, [Abrashkin 2004, §4.2]; its formulas remain uncertified, and [Abrashkin 2003] remains unavailable. No copied expression or reused material was identified in the readable comparison. Abrashkin 2003 retains the largest share, 41 of 91 dated Abrashkin citations before References. No layer changed, so the previous arrangement comparison stands.

Research link: Layers 0–4 are the theorem of Abrashkin (2003) with its input from Abrashkin (2004); Layers 5–9 are the field-of-norms functor and Theorems 2–6 of Abrashkin (2007), continuing Abrashkin (2000) and Mochizuki in dimension one; README Summary and the two papers read.

Scope: mainstream mathematics — headline targets are in V. Abrashkin, J. Algebraic Geom. 16 (2007), 671–730 (publisher DOI record), J. Théor. Nombres Bordeaux 16 (2004), 293–333 (Numdam copy), and Trudy Mat. Inst. Steklova 241 (2003), 8–42 (Math-Net record); none by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Abrashkin 2003, §4.1, p. 27]: the sources service did not retrieve this work; its title lookup resolved to the different 2000 paper and encountered HTTP 403. The previous Math-Net access limitation remains; the attribution of an equivalence is not certified.
- [Abrashkin 2004, §4.2, p. 316]: the legal Numdam extraction omits formulas and corrupts the zero-extension membership symbol; no usable page rendering was obtained. The repaired scope and index exclusions were checked directly from the README.
- Published [Abrashkin 2007], pp. 702, 708 and 718: the preceding review's access limitation remains; those untouched passages were not recertified in this incremental review.

Automatic checks set aside as false positives: the scan for TeX syntax outside code spans flags twelve occurrences in §§0.3 and 2.4, all inside code spans continuing over line breaks (lines 152–153 and 358–359).

## Source issues

- none

## For the human reviewers

- §4.5's isomorphism form and uniqueness, inverse continuity in §8.2, the converse of Prop. 7.4(b), and uniqueness in §9.3 use author-supplied proof routes for statements from [Abrashkin 2007], rather than proofs located in a source.
- Not tested: [Abrashkin 2003], the most-cited source, remains unavailable for wording and arrangement. The previous comparison of §§5.1–5.5 and §§7.1–7.3 with [Abrashkin 2007, §§4, 7] stands; their order is forced by dependencies.

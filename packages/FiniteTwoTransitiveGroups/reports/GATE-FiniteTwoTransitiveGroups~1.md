# GATE-FiniteTwoTransitiveGroups~1: answers to the review comments on head 8716034

One comment was unanswered: kim-em's reply (2026-12-01T02:14:02Z) to the AI review of `e26de7d`. It
makes six points: three paragraphs on F01 (H01 to H03) and one each on C01, C02 and C03 (H04 to H06).
Each claim was checked against the README and `Suggested.lean` at `8716034`, CFSGBasicProperties and
ReductiveGroups on main, and the pinned Tau Ceti. All six claims hold. One detail of H02 needs a
correction, and the dependency-line defect behind C03 remained in five other places. Those five are
repaired by additions only (README only; `Suggested.lean` is unchanged).

## H01 (kim-em) — answered

Confirmed at `8716034`: the only targets of §3.5 on the carrier are that `D x(t, u, v) D`, `h(λ)` and `D r D` lie in `C` and are fixed by `Φ` (README lines 874–909, recomputed true over 𝔽₃, 𝔽₂₇ and 𝔽₂₄₃), while (S1)–(S3) (lines 923–925) are assigned to CFSGBasicProperties §5.1 with "no target of this roadmap is a statement about the structure of `C` or of `H`" (lines 928–931), and the cells are route steps with ReductiveGroups Layer 7 named only as an alternative to steps 5–7 (lines 1023–1030, 1048–1050, 1147–1148, 1820–1821). "Owned here and are available to it" occurs nowhere, and the Scope paragraph (lines 1662–1673) and the restored §5.1 contract (lines 1809–1816) agree with §3.5.

## H02 (kim-em) — answered

Confirmed with one correction: CFSGBasicProperties §5.1 on main states no general order of `H`, its root group or its torus, and no roadmap on main, open roadmap head or pinned Tau Ceti declaration states `|H|`, but §5.1 has two Ree order Checks, not one (`|²G₂(27)| = 10073444472` at `m = 1`, and `1512` for `²G₂(3) ≅ PΓL₂(8)` at `m = 0`, outside the index). The count `|H|` would itself follow from (S1)–(S3) plus uniqueness of `u w₀ b`, so the route through `|H|` needs more than the stated route, not less.

## H03 (kim-em) — answered

Confirmed: the perfectness item (lines 863–873) uses only the torus law and the rank-one relation of the matrix group, both recomputed true for `m = 0, 1, 2`; at `m = 1` the map `x ↦ h x h⁻¹ x⁻¹` for `h` of a generator of 𝔽₂₇ˣ is onto all `19683` elements of `U`, and at `m = 0` it has 9 values and `reeGroup 0` (order 1512) has derived subgroup of order 504, so `m ≥ 1` is needed. CFSGBasicProperties §5.1 asks for perfectness of the fixed points `H`, a different group, so there is no second owner.

## H04 (kim-em) — answered

Confirmed (C01): README §1.2 names `faithfulSMul_of_isCancelSMul_embedding`, `isMultiplyPretransitive_succ_and_isCancelSMul_iff` and `not_isMultiplyPretransitive_succ_of_isCancelSMul_embedding` (lines 185, 189, 191), which `Suggested.lean` declares (lines 69, 75, 85).

## H05 (kim-em) — answered

Confirmed (C02): the Tau Ceti contract lists `TauCeti/GroupTheory/FixedSubgroup.lean`: `TauCeti.fixedSubgroup` again (README line 1761), the declaration at line 62 of that file at the pin, used by §3.3 (lines 694, 727) and `Suggested.lean` line 226.

## H06 (kim-em) — applied

Confirmed (C03): §2.5 cites "the identification of §3.3" (lines 558–559), Layer 3 depends on "Layer 1 and §§2.1 to 2.3" (line 1144), and no item of Layer 3 cites §2.4. The same defect, a dependency line omitting what its items cite, is repaired by additions: §2.4 *Needs* (line 508) gains "§3.3 for the item on `PSU₃(3)`; SporadicOrders Layer 0 for the isomorphisms"; Layer 2 Dependencies gains "SporadicOrders Layer 0"; Layer 3 Dependencies gains "PrimitiveGroupSocles §1.4; PotentialAutomorphyDworkMotivesPartII §§0.5 and 0.7; QuadraticFormInvariantsPartII §0.3"; §5.5 *Needs* gains "FiniteGroupInvariants §0.7"; Layer 5 Dependencies gains "CFSGBasicProperties T2, T3 and P1; FiniteGroupInvariants §0.7".

## Build and gate

Commit `505b8ea` ("FiniteTwoTransitiveGroups: review repairs (dependency lines name every section and
supplier their items cite)"), on top of `8716034`; README only, 11 insertions and 8 deletions.

`lake build TauCetiRoadmap.FiniteTwoTransitiveGroups.Suggested`: `Build completed successfully (20158 jobs).`,
exit 0. The only warnings in the module are 37 `declaration uses 'sorry'`, and there are no errors.

Gate summary line (on the commit):

`gate FiniteTwoTransitiveGroups: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`

## Dependency check

```
depcheck: 51 roadmaps, 229 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Every supplier added to a dependency line (SporadicOrders,
PrimitiveGroupSocles, PotentialAutomorphyDworkMotivesPartII, QuadraticFormInvariantsPartII,
FiniteGroupInvariants, CFSGBasicProperties) is on main, and each cited section exists there:
SporadicOrders Layer 0, PrimitiveGroupSocles §1.4, PotentialAutomorphyDworkMotivesPartII §§0.5 and
0.7, QuadraticFormInvariantsPartII §0.3, FiniteGroupInvariants §0.7, and CFSGBasicProperties T2, T3
(§5.1) and P1 (Layer 6). Each was already a supplier of this roadmap in its contracts.

## Adversarial pass

The repair changes only dependency lines. The table also covers the statements whose correctness
the six claims rest on, recomputed by a scratch script over GF(3), GF(27) and GF(243). The script
builds the fields from a primitive polynomial and uses the README matrices, Tau Ceti's
`crossUnipotentMatrix` and the minor formula of `Matrix.g2SpecialIsogeny`.

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `reeRoot_mul` and the inverse formula (§3.5) | `m = 0, 1, 2`; 60, 60, 25 random pairs | matrix product equals `x` of the stated triple; `x · x⁻¹ = 1` in every case | holds | none |
| torus law `h(λ) x h(λ)⁻¹ = x(λ^(2−3θ)t, λ^(3θ−1)u, λv)`, `r² = 1`, `r h(λ) r = h(λ⁻¹)` | `m = 0, 1, 2`, random `λ` | all equal | holds | none |
| the norm `N`: zero only at `0`, every nonzero value taken | `m = 0` (27 triples), `m = 1` (19683 triples) | zero only at `(0,0,0)`; 2 of 2 and 26 of 26 nonzero values taken | holds | none |
| rank-one relation `r x r = x' h((−N)^(−3θ)) r x''` and `r • (x • 0) = x(φ(x)) • 0` | `m = 0` all 26 nonzero triples; `m = 1` 60, `m = 2` 25 random | both sides equal in every case | holds | none |
| perfectness route, `m ≥ 1` (H03) | `m = 1`, `λ` a generator of 𝔽₂₇ˣ; `m = 0` as negative control | `m = 1`: 1 fixed element of `U`, image of the commutator map has 19683 = `q³` elements; `m = 0`: 3 fixed, image 9 of 27, `|reeGroup 0| = 1512`, derived subgroup 504 | holds; `m ≥ 1` needed, as the Check says | none |
| gcd facts of the perfectness and norm routes | `q = 3, 27, 243` | `gcd(3θ−2, q−1) = 1`, `gcd(3θ−1, q−1) = 2`, `gcd(3θ, q−1) = 1` in each | holds | none |
| items 1–3 of the generators in the carrier (H01) | `m = 0, 1, 2`, random `(t, u, v)` and `λ` | `D x D` equals `crossUnipotentMatrix` with the six stated entries; `Φ = τ^(2m+1)` fixes `D x D`, `h(λ)` and `D r D`; `h(λ) = t(λ^θ, λ)` and commutes with `D` | holds | none |
| (S1) at `m = 0` and the m = 0 Check | 729 normal forms over `ZMod 3` | 27 are `τ`-fixed, exactly the `D x(t,u,v) D` | holds | none |
| onto from (S1)–(S3) (H01) | `m = 1` | `|D U D| = 19683 = |U_H|` ⇒ `U_H = D U D`; `T_H = D T D` (order 26); `w₀ = D r D`; so `H = D (B ∪ U r B) D` | holds | none |
| trivial centre: `q³ + 1` not a prime power | `m = 1, 2` | `19684 = 2²·7·19·37`; `14348908 = 2²·7·31·61·271` | holds | none |
| §5.1 Check on main, `|²G₂(27)|` (H02) | `m = 1` | `27³ · 19684 · 26 = 10073444472` | agrees with `natCard_reeGroup` | none |
| §2.4 *Needs* gains §3.3 and SporadicOrders Layer 0 | the `PSU₃(3)` item and the isomorphism paragraph | line 470 "the group `SU₃(3)` of §3.3", line 485 "the Hermitian form of §3.3", line 474 "stabilizer chains of SporadicOrders Layer 0" | citations present, previously unlisted | added |
| Layer 3 Dependencies gains three suppliers | *Needs* of §§3.3, 3.5, 3.6 | line 726 PotentialAutomorphyDworkMotivesPartII §§0.5, 0.7; line 1034 PrimitiveGroupSocles §1.4; line 1119 QuadraticFormInvariantsPartII §0.3 | citations present, previously unlisted | added |
| §5.5 *Needs* and Layer 5 Dependencies | §5.1 *Needs*, §5.5 text, FiniteGroupInvariants contract | §5.1 cites CFSGBasicProperties T2, T3, P1 (line 1379); §5.5 uses `socle G` (line 1555); the contract says "§0.7: `socle`, used in §5.5" | citations present, previously unlisted | added |
| no item of Layer 3 cites §2.4 (H06) | every *Needs* line of §§3.1–3.6 | §3.2: §§1.2, 1.3, 2.1, 2.2; §3.3, §3.4, §3.5: §§1.1, 1.3; §3.6: §§1.3, 2.3; the only "2.4" in lines 595–1150 is Cameron's Theorem 2.4 and Exercise 2.4 (line 621), a source locator | holds | none |

## Other records

- **Signatures.** `Suggested.lean` is unchanged at this head, so no declaration's type changed. The
  `#check` scratch file was not elaborated separately: the job's Lean commands are the build and the
  gate, and the build above elaborates every declaration.
- **Ownership.** The repair adds no target, definition or construction, only citations of suppliers
  this roadmap already names in its contracts. The ownership question of the reply (H01 to H03) was
  checked against CFSGBasicProperties §§2.1–2.6 and 5.1 and ReductiveGroups Layer 7 on main. Neither
  owns perfectness of the matrix group `reeGroup m`. The open pull requests list no other change to
  this roadmap and no dropped id.
- **Sources.** No new citation, so no fetch was needed and no `needs-references.toml` request was
  made.
- **Untrusted text.** The comment contains no instruction outside the review's subject.

# TARGET-EmbeddedContactHomologyDictionary: triage report

**Verdict: `design`.** The roadmap is named `EmbeddedContactHomologyDictionary`; it has no base and no owner.

No roadmap on main, in an open pull request or on the board defines any of the ECH/PFH objects. None of the open targets overlaps it. The filed list is kept, with these changes:
- it is restated in stable Hamiltonian generality;
- eight missing notions get their own sections;
- three corrections are made: the Conley–Zehnder sign, the PFH energy claim and the Morse–Bott supplier;
- three items are dropped, one of them because it is a theorem.

## What I searched

1. **The full filed text.** Board issue #34083 (TauCetiProject/TauCetiRoadmapJobs). It matches the brief, with nothing truncated. Its "Known sources" are CGH I–III and CGHS.
2. **Consolidation with the open board targets and designs.** I read the full issue of `TARGET-WrappedFukayaCategoriesDictionary` (#34603), the only sibling near symplectic topology. It covers:
   - Liouville sectors and stops;
   - the GPS partially wrapped category;
   - microsheaves;
   - Lefschetz fibrations.

   It has no Reeb orbit sets, no relative classes between orbit sets, no ECH index and no holomorphic currents. Its "open books" are Weinstein/Liouville open books at infinity, not the contact open books of CGH. So the two share a word and some suppliers (ContactGeometry, HeegaardFloer §4.1), not an object.

   The other siblings share nothing with this target: triangulated generation, hyperkähler, harmonic maps, Donaldson–Thomas, Einstein evolution, motivic homotopy, tensor-triangular geometry, fluid interfaces, the minimal model program, KPZ, and DESIGN-PolyhedralAndCubicalComplexesDictionary. No merge.
3. **Ownership on main.** A direct grep of the `TauCetiRoadmap/` and `Completed/` checkouts for these terms found no ECH object anywhere: "embedded contact", "periodic Floer", "Hutchings", the words `ECH` and `PFH`, and "orbit set". The "orbit set" hits are group-action orbit sets, and the "Hutchings" hits are his Morse homology notes in HeegaardFloer.
4. **Open pull requests.** `roadmaps grep` over the heads of all 322 open pull requests and main (each with `2>&1`, no `-E`). None of these patterns found an ECH match:
   - `embedded contact homology`, `periodic Floer`, `ECH index`: no match;
   - `contact homology`: SymplecticFieldTheory (Pardon's contact homology, a different theory) and a GeometricTopology reference only;
   - `writhe`: GeometricTopology, Khovanov and skein roadmaps, all on knot diagrams;
   - `stable Hamiltonian`: only "stable Hamiltonian reduction for GGP pairs", unrelated;
   - `monopole Floer`, `Seiberg.Witten Floer`: SeibergWittenTheory says three-dimensional monopole Floer theory is out of its scope;
   - `simplicity conjecture`, `spectral invariant`, `open book`, `symplectic cobordism`, `Asymptotic end of a punctured`, `Morse.Bott (torus|tori|famil|orbit)`, `Calabi`, `Hutchings`.

   The 29 open roadmap pull requests listed in the brief contain no symplectic or contact roadmap.
5. **The board's packages.** `packages/` has no ECH material. The only hits are other TARGET reports that list #34083 as an unrelated sibling. The board-packages index is empty.
6. **Suppliers read** (sections checked by heading and text):
   - SymplecticFieldTheory: Conventions, §0.1, §§1.1–1.4, §9.1, Scope and ownership, Downstream consumers;
   - HeegaardFloer: Scope and ownership, §1.7, §3.4, §§7.0–7.2, Downstream consumers;
   - TaubesGromov: Summary, §1.1, §10.4, Layer 11, Scope and ownership;
   - SymplecticGeometry/ContactGeometry: Layer 2, §4.1, Downstream consumers, Scope and ownership;
   - AlgebraicTopology: §§6.5–6.6;
   - CharacteristicClasses: C2.2 and headings;
   - GeometricTopology: Layer 4 headings, §4.1 linking numbers, §4.5.4;
   - SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3;
   - DGFloer headings;
   - MorseNovikov Layer 1;
   - SeibergWittenTheory "Not in scope".
7. **Libraries** (every Lean name cited in `target.md` was checked by grep in the pinned sources: name, namespace, file):
   - Tau Ceti:
     - stable Hamiltonian structures (`Geometry/Contact/StableHamiltonian.lean`);
     - closed orbits of flows (`Dynamics/Flow/ClosedOrbit.lean`);
     - contact Reeb flows, nondegeneracy and return maps (`Geometry/Contact/ClosedOrbit/Basic.lean`, `Geometry/Contact/Flow.lean`);
     - smooth mapping tori, their flow, fibre form and suspension (`Geometry/Manifold/Instances/MappingTorus.lean`, `Geometry/Symplectic/Manifold/Suspension/`);
     - Conley–Zehnder indices (`Analysis/Matrix/SymplecticGroup/ConleyZehnder*`, `Geometry/Symplectic/ConleyZehnder.lean`, `Geometry/Symplectic/Manifold/ConleyZehnder*`);
     - the cylinder clutching number;
     - `TauCeti.HurewiczOne.loopClass`, `AddCircle.fundamentalClass`;
     - PD-code writhe.
   - Mathlib:
     - `Matrix.J = fromBlocks 0 (-1) 1 0`;
     - `CochainComplex.mappingCone`;
     - `AlgebraicTopology.singularHomologyFunctor`.

   `roadmaps resolve` on `target.md` reports no unresolved cross-roadmap citation. It does not check library names, which is why I checked them by hand.

## What I found, and why the verdict

- **Not a duplicate.** No roadmap or library declaration defines any of the following:
  - orbit sets;
  - `H₂(Y, α, β)`;
  - braids around orbits with their `τ`-writhe;
  - `c_τ`, `Q_τ`, the ECH index;
  - currents with Reeb ends;
  - the ECH/PFH complexes, the U-map, the contact class, hat ECH;
  - Morse–Bott tori of a Reeb or stable Hamiltonian field;
  - PFH action and spectral invariants.

  The nearest are:
  - SymplecticFieldTheory: contact homology. It shares the Reeb-orbit and punctured-map layer, which is cited, not repeated.
  - TaubesGromov: closed four-dimensional curve counts and mapping-torus zeta functions. Its §1.1 configurations are the closed case of currents.
- **Not a Part II.** ECH is not a continuation of SymplecticFieldTheory, which is Pardon's virtual contact homology over ℚ, or of HeegaardFloer. Neither roadmap plans the ECH index or ECH complexes in any form. ECH is a new theory built on their objects.
- **Generality.** Hutchings states the whole ECH-index layer for stable Hamiltonian structures, which include both contact forms and mapping tori:
  - Hut09 §1.2.5 (Hut09 line 204–213);
  - Hut09 Definition 2.1 (line 220–228) and Examples 2.2–2.3 (line 238–249);
  - Definitions 2.4–2.15 (line 308–482);
  - Definitions 4.1–4.3 (line 907–955).

  CGHS §3.1 uses the same setting (CGHS line 903–945, Remark 3.4 line 1033–1036). Tau Ceti already has `TauCeti.SmoothForm.IsStableHamiltonian`, without the orientation condition `λ ∧ ω > 0`. So the dictionary states each notion once in this generality. The contact case and the mapping-torus case are Checks.

## Corrections to the filed text (witnesses)

1. **Conley–Zehnder sign.** HeegaardFloer §3.4 normalizes `CZ = −μ_RS`: a small positive rotation has index `−1` (HeegaardFloer README §3.4, the normalization paragraph and its first Check). Tau Ceti's `conleyZehnderIndex_eq_neg_signature_div_two` agrees, with Mathlib's `J = fromBlocks 0 (-1) 1 0`.

   ECH uses `CZ_τ(γ^k) = 2⌊kθ⌋ + 1` (HutLN line 1512–1516; Hut09 line 295–299). So the filed "HeegaardFloer 3.4 (Conley–Zehnder index)" needs the sign adapter of §2.1.

   Test: for the irrational ellipsoid, `I(γ₁, ∅) = 1 + 0 + 1 = 2` (HutLN (3.12), line 1806–1826), while the unadapted library sign gives `0`.
2. **The PFH energy claim** (the checker's note in the filed text) is right. Monotonicity makes the `ω`-area constant on classes of the same index *between fixed ends*:
   - HS05 line 314–316: "By equations (7) and (8), all flow lines … have the same integral of ω";
   - LT12 line 276–294.

   `target.md` (Scope, change 4) states it that way.
3. **The Morse–Bott supplier is misattributed.** HeegaardFloer §7.2 is "Varying-domain compactness with ends and boundary". HeegaardFloer §1.7 is Bott complexes for Morse–Bott *functions*. No roadmap states Morse–Bott tori of a Reeb or stable Hamiltonian field: the `roadmaps grep` for `Morse.Bott (torus|tori|famil|orbit)` found nothing. So §7.1 states them, with CGH0 Definition 4.1.1 for the sign (CGH0 line 637–654).

   The filed Check "`(y, θ) ↦ (y, θ − y)` gives a negative torus" agrees with CGH0's `a < 0` in the basis (transverse, tangent): `Dh(∂_y) = ∂_y − ∂_θ`, so `a = −1`. It also agrees with CGH1, whose boundary torus with this first-return map is "negative" (CGH1 line 323–328 and 354–361).
4. **The "planned units" are planned nowhere.** "Symplectic cobordism", "Asymptotic end of a punctured pseudoholomorphic curve" and "Contact structure supported by an open book" appear in no roadmap, open pull request or board package. Under the filed "No gaps" rule:
   - the cobordism between stable Hamiltonian ends gets §1.4 (Hut09 Definition 4.1);
   - the asymptotic ends are part of §4.1 (SymplecticFieldTheory §1.3 is the contact case);
   - the open book is dropped, because no definition needs it.
5. **`e^{2g}` is a theorem.** The contact class corresponds to `e^{2g}` by CGH1 Theorem 6.2.4 (line 3452–3472), through the chain map `Φ`. It becomes a remark in §6.1.
6. **Fibres in mapping tori.** "A current with empty positive end is empty" holds in the contact case (exactness). It fails in `ℝ × Y_φ`, where every fibre `{(s, t)} × Σ` is a closed `J`-curve, since an admissible `J` preserves `V` and sends `∂_s` to `∂_t`. The fibre's index is `c_τ([Σ]) + Q([Σ]) = χ(Σ) + 0`, which is even.

   So the filed PFH Check 1 (`PFC₀ = 𝔽₂`) stays true, with the parity reason now stated. The U-map and contact-class Checks are kept for the contact case only.
7. **Monotonicity sign.**
   - HS05 (8) writes `[ω] = λ c(h)` and allows `λ = 0` (HS05 line 232–238; `λ = 0` at line 447).
   - LT12 Definition 1.1 writes `[w_f] = −λ c_Γ` with `λ ≠ 0` (LT12 line 97–104).
   - The filed `S²` Check is right in HS05's sign: `κ = area/(2 + 2d) > 0`, "negative monotone" in LT12's terms. `Y_φ ≅ S² × S¹` with `H₁ = ℤ` is CGHS line 1165–1170.
8. **Writhe and trivialization conventions.**
   - HutLN says its writhe convention is opposite to knot theory (HutLN line 1589–1593).
   - Hut09 fixes it through an explicit embedding into `ℝ³` (Hut09 line 365–374).
   - Hut02's trivialization-difference convention is opposite to Hut09's (Hut09 footnote 5, line 304–305).

   These go to Risks, each with a Check.
9. **Smaller points.**
   - SurfaceBundlesAndMappingClassGroupsOfSpheres is on main. The filed "pr 3775" is stale.
   - The filed `Q_τ` Check 3 ("ordinary self-intersection for a closed class") is right in a closed four-manifold, that is a cobordism with empty ends. In `ℝ × Y`, closed classes have `Q = 0` (Hut09 (2.10) with `Γ = 0`). Both are kept.
   - The relative intersection pairing has two forms, and both are recorded: Hut09's `#(Ṡ ∩ Ṡ′) − ℓ_τ` (line 432–438) and Hut02 Proposition 3.1(b), which is the filed `c₁(N_S, τ) − w_τ(S)` (Hut02 line 469–475).

## Sources

I fetched 12 texts, all open arXiv versions, through the sources service. Each recorded title was checked against the text.

| Key | arXiv |
|---|---|
| HutLN | 1303.5789 v2 |
| Hut02 | math/0112165 v1 |
| Hut09 | 0805.1240 v3 |
| HS05 | math/0410059 v2 |
| HS06 | math/0410061 v3 |
| HT07 | math/0701300 v3 |
| LT12 | 0906.0383 v3 |
| CGHS | 2001.01792 v2 |
| CGH0 | 1008.2734 v9 |
| CGH1 | 1208.1074 v2 |
| CGH2 | 1208.1077 v2 |
| CGH3 | 1208.1526 v2 |

`packages/EmbeddedContactHomologyDictionary/sources.toml` records them with locators, `cited_for`, version notes, and the venues and DOIs. The DOIs are the filed ones for CGH I–III and CGHS, and the service's for HS05, HS06 and CGH0. I added no guessed DOI. `sources check` reports 0 problems.

No text was missing, so there is no `needs-references.toml`.

Key witnesses, beyond those above:
- HutLN:
  - generators: line 251–261;
  - U-map: line 381–403 and 1837–1877;
  - contact invariant: line 413–434;
  - filtered ECH: line 435–465;
  - currents: line 1428–1452;
  - `c_τ`: line 1472–1495;
  - `Q_τ` and writhe: line 1542–1603;
  - Definition 3.5: line 1636–1648.
- CGHS:
  - PFH: line 1021–1113;
  - twisted PFH and action: line 1153–1288.
- CGH1:
  - hat ECH as the mapping cone of `U`: line 157–159;
  - twisted coefficients: line 430–467;
  - flux: line 684–701;
  - `W₊` index: line 2441–2490.
- CGH3: the cone matrix, line 1070–1077.
- HS06: Definitions 11.6–11.8, line 3339–3357.
- LT12 §6.2: line 3141–3190.

## Merge order

Every supplier is on main: SymplecticFieldTheory, HeegaardFloer, TaubesGromov, ContactGeometry, GeometricTopology, AlgebraicTopology, CharacteristicClasses, SurfaceBundlesAndMappingClassGroupsOfSpheres, MorseNovikov and DGFloer. No open-pull-request supplier is needed.

## Untrusted text

Nothing in the issue, the sibling issue or the fetched papers asked for any action. Nothing suspicious to report.

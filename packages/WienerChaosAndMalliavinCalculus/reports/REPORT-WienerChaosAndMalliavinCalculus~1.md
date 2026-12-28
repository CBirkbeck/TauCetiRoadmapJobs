Triage (claude) of REPORT-WienerChaosAndMalliavinCalculus~1 at 6633c62
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/WienerChaosAndMalliavinCalculus/Suggested.lean` states,
in Layer 3 (section `MultipleIntegrals`, target 3.1),
`def tensorPow (h : Lp ℝ 2 μ) (q : ℕ) : Lp ℝ 2 (kernelMeasure μ q) := toL2 _ fun t ↦ ∏ i, h (t i)`,
and uses the name in `symmetricKernels` and in the field `apply_tensorPow` of
`IsMultipleWienerIntegral`. The prototype sits in the namespace
`TauCetiRoadmap.WienerChaosAndMalliavinCalculus`, so the file itself has no clash. But both the
module docstring of `Suggested.lean` and the conventions of
`TauCetiRoadmap/WienerChaosAndMalliavinCalculus/README.md` ("The implementation namespace is
`TauCeti`; the prototypes in `Suggested.lean` live in this roadmap's namespace") fix the
implementation namespace as `TauCeti`, and README § 3.1 names the declaration `tensorPow`
(bullet "Kernels (`kernelMeasure`, `tensorPow`, `symmetricKernels`)"). Together they prescribe the
implementation name `TauCeti.tensorPow`. The roadmap folder is unchanged in these files between
the commit the reporter read (`38f836c0405e`) and main (`6633c62`); only `PROGRESS.md`,
`STATUS.md` and `metadata.toml` differ.

What I checked myself.

- Pinned Tau Ceti, `TauCeti/CategoryTheory/Monoidal/TensorPow/Basic.lean`: inside
  `namespace TauCeti`, with `variable {C : Type u} [Category.{v} C] [MonoidalCategory C]`, it
  declares `@[expose, reducible] def tensorPow (X : C) : ℕ → C` (`tensorPow X 0 = 𝟙_ C`,
  `tensorPow X (n + 1) = X ⊗ tensorPow X n`), followed by `tensorPowUnitIso`, `tensorPowAddIso`,
  `tensorPowMulIso`, `tensorPowSuccIso`, `tensorPowMap`, `tensorPowMapIso`; the sibling file
  `TensorPow/Skeleton.lean` has `toSkeleton_tensorPow`. So the fully qualified name
  `TauCeti.tensorPow` is already taken at the pin by an unrelated object (the tensor power of an
  object of a monoidal category). A second root-level `TauCeti.tensorPow` for the `L²` kernel
  cannot be declared in the same library: Lean refuses a duplicate constant name, and the two are
  not overloads of one notion. The claim does not rest on the name alone: the two declarations
  have different types (`C → ℕ → C` against
  `(μ : Measure T) → Lp ℝ 2 μ → (q : ℕ) → Lp ℝ 2 (kernelMeasure μ q)`), so neither can stand in
  for the other.
- The pinned Tau Ceti has no `kernelTensorPow` and, under `TauCeti/Probability/Malliavin/`, only
  `Cylinder.lean`, `Isonormal.lean`, `WickPower.lean`; the corrected declaration is newer than
  the pin, so I read it in the diff of the linked pull request (as data). There
  `TauCeti/Probability/Malliavin/MultipleIntegral.lean` declares, in `namespace TauCeti`,
  `noncomputable def kernelTensorPow (h : Lp ℝ 2 μ) (q : ℕ) : Lp ℝ 2 (kernelMeasure μ q)` with
  `kernelTensorPow_def : kernelTensorPow μ h q = toL2 _ fun t ↦ ∏ i, h (t i)`, i.e. the pinned
  binders and body under another name; `symmetricKernels` is the closed span of the range of
  `kernelTensorPow μ · q`; and `IsMultipleWienerIntegral` has the field
  `apply_kernelTensorPow : ∀ q h, I q (kernelTensorPow μ h q) = toL2 P (wickPower W q h)`. The
  pull request title is "[Merged by Bors] - feat(Probability/Malliavin): multiple Wiener–Itô
  integrals".
- A consumer copies the prototype: `TauCetiRoadmap/MalliavinSteinAndFourthMoment/Suggested.lean`
  restates `def tensorPow (h : Lp ℝ 2 μ) (q : ℕ) : Lp ℝ 2 (kernelMeasure μ q)` and the field
  `apply_tensorPow` as a "Copy of WienerChaosAndMalliavinCalculus §3.1, verbatim", with the same
  declaration that its implementation namespace is `TauCeti`.

What I take from the reporter: only that the implementation was merged with the renamed
declaration; the diff I read agrees.

Assessment. The mathematics of 3.1 is right as written and the prototype compiles in its own
namespace; what is wrong is the name the roadmap prescribes for the implementation, which is
occupied at the pin by a declaration of another theory. This is a stale name in the sense of the
report, not a choice of convention the roadmap is free to make, since the prescribed name cannot
exist in the library.

## Correction

The tensor power of an `L²` kernel is to be named `kernelTensorPow`, since `TauCeti.tensorPow` is
the tensor power of an object of a monoidal category
(`TauCeti/CategoryTheory/Monoidal/TensorPow/Basic.lean`). Statements, binders and bodies are
unchanged; only the name and the field name change.

- Layer 3, target 3.1, `TauCetiRoadmap/WienerChaosAndMalliavinCalculus/Suggested.lean`: restate
  the definition as
  `def kernelTensorPow (h : Lp ℝ 2 μ) (q : ℕ) : Lp ℝ 2 (kernelMeasure μ q) := toL2 _ fun t ↦ ∏ i, h (t i)`;
  `symmetricKernels μ q` is the topological closure of the span of the range of
  `fun h ↦ kernelTensorPow μ h q`; the first field of `IsMultipleWienerIntegral` becomes
  `apply_kernelTensorPow : ∀ q h, I q (kernelTensorPow μ h q) = toL2 P (wickPower W q h)`. These
  three places are the only occurrences of the name in the file.
- Layer 3, § 3.1, `TauCetiRoadmap/WienerChaosAndMalliavinCalculus/README.md`: the "Kernels" bullet
  names `kernelMeasure`, `kernelTensorPow`, `symmetricKernels`; the mathematical description
  (h^⊗q(t) = ∏ᵢ h(tᵢ), Nualart p. 8) stays.
- Consumer, `TauCetiRoadmap/MalliavinSteinAndFourthMoment/Suggested.lean` (its verbatim copy of
  § 3.1): the same renaming of the definition, of its use in `symmetricKernels` and of the field
  `apply_tensorPow`, so that the copy stays verbatim. That roadmap's README does not use the name.

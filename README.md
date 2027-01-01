# Geomlib

A Lean 4 library of analysis and geometry on top of [Mathlib](https://github.com/leanprover-community/mathlib4): Hodge theory on manifolds, Riemannian geometry with its comparison theorems, eigenvalues of the Laplacian, unbounded operators and Fredholm index, second-order elliptic equations, compact Riemann surfaces, lattices and crystallographic groups, and sheaves on spaces glued from cones.

268,000 lines in 785 files. There is no `sorry`, and the only axioms are Lean's three standard ones (`propext`, `Classical.choice`, `Quot.sound`).

**Who wrote it.** The library was written by Claude, an AI model made by Anthropic, in the Tarab AI lab; the operator is Züri Bar Yochay. Lean checks the proofs. The definitions and statements were reviewed by AI readers, and every part has examples that test them. If you find a definition that is not the right one, or a result that Mathlib already has, please open an issue.

## Some of the theorems

| Theorem | Name in Lean |
|---|---|
| **Hodge**: on a compact Riemannian manifold every de Rham class of positive degree contains exactly one smooth harmonic form | `DeRhamCohomology.existsUnique_harmonic` |
| Hodge decomposition of smooth forms; a Hilbert basis of smooth eigenforms | `ContMDiffFormOn.exists_hodge_decomposition`, `LpForm.exists_hilbertBasis_smooth` |
| The de Rham cohomology of a compact manifold has finite dimension | `DeRhamCohomology.finiteDimensional` |
| **Poincaré duality** for every oriented open subset of a manifold, with no finiteness condition | `DeRhamCohomologyOn.poincareDuality` |
| Homotopy invariance of de Rham cohomology; the cohomology of the spheres | `DeRhamCohomologyOn.map_eq_of_smoothHomotopicOn`, `HodgeExamples.finrank_deRham_sphere` |
| **Künneth**: `b_n(N × M) = ∑ b_q(N) b_p(M)` for compact manifolds | `DeRhamCohomology.finrank_prod` |
| **De Rham's theorem**: closed modulo exact forms are the cohomology of the constant sheaf | `DeRhamSheaf.bijective_deRhamMap` |
| Harmonic forms in `L²` are smooth, also on incomplete manifolds; Kodaira's decomposition of `L²` | `LpForm.exists_contMDiffFormOn_of_mem_harmonic`, `LpForm.exists_mem_closedCoclosed_isTestForm_seq` |
| **Riemann–Roch** on compact Riemann surfaces, for divisors and line bundles; Serre duality for vector bundles | `RiemannSurface.finrank_sections_twist_sub`, `RiemannSurface.SerrePair.serreDuality` |
| `dim H¹(M; ℝ) = 2g` for a compact connected Riemann surface with `g` independent holomorphic 1-forms | `RiemannSurface.finrank_deRham_real_eq_two_mul` |
| **Schauder** interior estimates; the Dirichlet problem for second-order elliptic equations | `SecondOrderOp.exists_interior_estimate`, `SecondOrderOp.exists_isDirichletSolution` |
| Rellich's theorem for elliptic operators of first order on every bounded open set | `FirstOrder.IsElliptic.hasCompactEmbedding_dirichletOp` |
| The Fredholm index of closed operators, and its stability in the gap topology | `LinearPMap.IsFredholm.index_eq`, `LinearPMap.IsFredholm.eventually_index_eq` |
| The heart of a t-structure is abelian; **Deligne**'s splitting of a complex from the Lefschetz condition | `CategoryTheory.Triangulated.TStructure.abelianHeart`, `CategoryTheory.Triangulated.TStructure.IsLefschetz.nonempty_splitting` |
| Homotopy invariance of `Ext` of sheaves of modules, on every topological space | `ModuleSheaf.bijective_extPullback_cylProj` |
| **Hopf and Rinow**: two points of a complete Riemannian manifold are joined by a geodesic whose length is their distance | `IsExpAt.exists_norm_eq_dist` |
| **Rauch**'s comparison theorem; the **Gauss equation** for submanifolds of a Euclidean space | `rauch`, `IsIsometricImmersion.inner_curvatureAt` |
| **Bishop and Gromov**: the volume of balls in a complete manifold with `Ric ≥ 0` | `RicciNonneg.isBishopGromovAt` |
| **Heintze and Karcher**: the volume of tubes round a minimal hypersurface | `IsHypersurface.vol_tube_le_cos` |
| **Killing and Hopf**: a complete manifold of curvature 1 is the quotient of a sphere by a finite group | `HasCurvatureOne.exists_isFreeQuotient` |
| **Myers and Steenrod**: isometries of complete Riemannian manifolds are smooth | `IsometryEquiv.contMDiff_riemannian` |
| **Gromov**'s precompactness theorem, for compact and for pointed spaces | `exists_subseq_approx_of_card_le`, `exists_subseq_isPointedLimit_of_card_le` |
| The spectral theorem for the Laplacian on a closed Riemannian manifold; the lowest eigenvalue of a product | `MetricMeasure.exists_isEigenbasis_vol`, `MetricMeasure.firstEigenvalue_prod` |
| Among the closed minimal hypersurfaces of a round sphere a great sphere has the smallest area | `UnitSphere.vol_greatSphere_le` |
| **Bieberbach**'s first theorem; the trace formula of a flat orbifold | `FlatOrbifold.bieberbach`, `FlatOrbifold.trace_formula` |
| Poisson summation for lattices; the linear programming bound of **Cohn and Elkies** for sphere packings | `LatticeFourier.tsum_comp_add`, `PeriodicPacking.IsSeparated.centerDensity_le` |
| The even lattices of covolume 1 in dimension 8 are the lattices with the Gram matrix `E₈` | `FlatOrbifold.hasGramMatrix_E₈_iff` |

[THEOREMS.md](THEOREMS.md) is the full index: about 750 entries, each with the statement in words, the name in Lean and the file.

## The parts

| Directory | Content | Lines |
|---|---|---|
| `Geomlib/Forms` | differential forms on open sets of a vector space: weak exterior derivative, wedge product, star operator, integration along fibres | 8,000 |
| `Geomlib/Manifold` | the same on manifolds: `L^p` forms, Riemannian volume, complete manifolds, orientation, complex curves, holomorphic bundles; in `Manifold/Riemannian` curvature, geodesics, the exponential map, comparison theorems, hypersurfaces, holonomy | 62,000 |
| `Geomlib/Hodge` | duality, closed range, harmonic forms, regularity, Poincaré duality, Künneth, group actions, Riemann surfaces, Riemann–Roch | 39,000 |
| `Geomlib/Operators` | closed and self-adjoint operators, quadratic forms, discrete spectrum, Fredholm index, first-order systems, Dirac operators, Clifford algebras | 32,000 |
| `Geomlib/Sobolev` | functions with weak derivatives in `L²`, Rellich, Hardy | 4,000 |
| `Geomlib/Elliptic` | maximum principles, Hölder spaces, Schauder estimates, existence and regularity, sub- and supersolutions | 12,000 |
| `Geomlib/Sheaves` | t-structures and splittings, diagrams, sheaves on conic coverings, de Rham's theorem for sheaves | 35,000 |
| `Geomlib/Algebra`, `Geomlib/Analysis` | general tools: Fock modules, perturbation lemma, representations and Lie algebras; mollifiers, continuation and degree arguments for Fredholm maps, special functions, the equation of Riccati | 31,000 |
| `Geomlib/Spectral` | the lowest eigenvalue of a metric measure space, heat comparison, round spheres and their quotients, zonal harmonics, nearly Kähler manifolds | 16,000 |
| `Geomlib/Metric` | quotients, cones, tangent cones, the inner distance, limits of metric spaces | 4,000 |
| `Geomlib/Lie` | `SO(n)` and its subgroups, normal homogeneous spaces: volume, curvature, spectrum; the Berger space | 8,000 |
| `Geomlib/Crystallographic`, `Geomlib/Lattice`, `Geomlib/Fourier` | crystallographic groups and flat orbifolds, lattices and sphere packings, Poisson summation | 10,000 |
| `Geomlib/LinearAlgebra`, `Geomlib/MeasureTheory`, `Geomlib/Topology` | curvature tensors, cross products, polar coordinates, moments and caps of spheres, maps to the circle | 6,000 |

## What is not here

- The perverse t-structure is not constructed and the decomposition theorem for proper maps is not proved. Both are explicit hypotheses in the files that use them (`Geomlib/Sheaves`), with easy examples that satisfy them.
- Schauder estimates up to the boundary, equations of Monge–Ampère type, and the regularity theorem of Allard.
- Hodge theory with symmetry takes means over finite groups only, not over compact ones.
- Riemann surfaces of genus `g ≥ 2` are covered by the theorems, but no example of one is constructed.
- Limits of manifolds with `Ric ≥ 0` are constructed as metric spaces; the structure theory of these limits is not proved.

## Use

Lean 4.37.1 and Mathlib v4.37.1. Clone the library into your project:

```
git clone https://github.com/tarab-ai/geomlib
```

and add to your `lakefile.toml`:

```toml
[leanOptions]
maxSynthPendingDepth = 3

[[require]]
name = "geomlib"
path = "geomlib"
```

This repository uses SHA-256 object names. Lake 4.37.1 cannot fetch such a repository through `git = "..."`, so the library is required by path.

`maxSynthPendingDepth = 3` is the value Mathlib uses for itself. Lean's default is lower, and options are not passed on to other projects; without this line Lean may fail to find norms on spaces of linear maps between spaces of linear maps.

To build the library itself:

```
lake exe cache get
lake build
```

Then `lake env lean scripts/axioms.lean` lists the axioms used by all its declarations together.

## Where it comes from

Version 1.0 was written for the Lean proofs of [fifteen papers](https://github.com/tarab-ai/witten-papers) in mathematical physics. The library does not depend on them, and its files do not mention them.

## Licence

Apache 2.0, as Mathlib. See [LICENSE](LICENSE).

# Tritium Diffusion through a Structural Wall with Temperature Gradient

Steady-state 1-D diffusion of tritium through a first-wall or blanket structural layer. Diffusivity depends on the local temperature, illustrating a classic chemical-engineering transport problem applied to fusion fuel-cycle modeling.

## Geometry and Conditions
- Wall thickness: 5 mm
- Plasma-side boundary: fixed high concentration
- Coolant-side boundary: fixed low (near-zero) concentration
- Temperature: linear drop from 800 K (plasma side) to 500 K (coolant side)

## Diffusivity
Arrhenius form:  
D(T) = D0 * exp(-Ed / (kB * T))

Example values:  
D0 = 1e-7 m²/s  
Ed = 0.5 eV  
kB = 8.617e-5 eV/K

## Governing Equation
Steady diffusion with variable diffusivity:  
d/dx ( D(x) * dC/dx ) = 0

## Discretization
Finite-difference balance on interior nodes using face-averaged diffusivities:  
Dm = 0.5 * (D(i) + D(i-1))  
Dp = 0.5 * (D(i) + D(i+1))

Leading to the stencil  
(Dm / dx²) * C(i-1) - ((Dm + Dp) / dx²) * C(i) + (Dp / dx²) * C(i+1) = 0

Boundary rows enforce the fixed concentrations. The linear system A * C = b is solved directly.

## Results
Concentration profile is nonlinear because diffusivity is higher on the hot side.

![Tritium concentration and temperature](Tritium_Diffusion.png)

## Extensions
- Add trapping sites (temperature-dependent)
- Surface recombination boundary condition instead of fixed concentration
- Couple to the radial temperature field already computed for the first wall or blanket

## Relevance
Direct overlap with chemical-engineering training (diffusion, temperature-dependent transport properties, boundary-value problems). In a fusion device this calculation feeds tritium inventory, permeation rate, and extraction-system sizing.

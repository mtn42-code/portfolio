
---
layout: project
title: Automotive Air Conditioning System Redesign
description: Thermodynamic analysis and conversion of an automotive refrigeration system from R-134a to R-1234yf at constant cooling capacity.
technologies:
  - Thermodynamics
  - Refrigeration Systems
  - Engineering Design
featured: false
image: /assets/images/ac-cycle-schematic.png
imagealt: Automotive vapor-compression refrigeration cycle
---

## Executive Summary

The objective of this project was to redesign an automotive air-conditioning system to operate with R-1234yf instead of R-134a while maintaining the original cooling capacity. Although R-1234yf offers environmental advantages as a lower-global-warming-potential refrigerant, differences in its thermodynamic properties affect the performance and mechanical requirements of the refrigeration system.

I approached this problem by analyzing both refrigerants under identical operating conditions. Using refrigerant property data and steady-state energy balances, I determined the changes in mass flow rate, compressor power, cooling efficiency, heat rejection, and compressor displacement necessary to maintain the original cooling capacity of 6.50 kW.

| Key result | R-1234yf conversion |
|---|---:|
| Cooling capacity | 6.50 kW (unchanged) |
| Refrigerant mass flow rate | +33.7% |
| Required compressor displacement | +14.6% |
| Compressor power | +10.6% |
| Coefficient of performance | −9.5% |
| Condenser heat rejection | +2.3% |

The results demonstrate that the primary engineering challenge is not accommodating an increase in operating pressure, but rather adapting the mechanical components to the different flow requirements of the replacement refrigerant.

## Design Objectives and Requirements

The redesigned system must provide the same cooling service as the original R-134a system. To isolate the effects of refrigerant selection, the operating temperatures and compressor isentropic efficiency were held constant.

| Design requirement | Specification |
|---|---:|
| Evaporator cooling capacity | 6.50 kW |
| Evaporator saturation temperature | 5 °C |
| Condenser saturation temperature | 50 °C |
| Compressor isentropic efficiency | 75% |
| Compressor inlet superheat | 0 K |
| Condenser outlet subcooling | 0 K |
| Expansion process | Isenthalpic |
| Replacement refrigerant | R-1234yf |

**Modeling assumptions:**

- Steady-state operation.
- Negligible pressure losses through the heat exchangers and connecting lines.
- Saturated vapor enters the compressor.
- Saturated liquid leaves the condenser.
- Negligible changes in kinetic and potential energy.
- Negligible heat transfer from the compressor to its surroundings.
- Constant compressor speed and volumetric efficiency for the displacement comparison.

These assumptions allow for a direct comparison between the two refrigerants without introducing additional variables associated with vehicle operating conditions.

## System Overview

The system operates on a conventional vapor-compression refrigeration cycle consisting of a compressor, condenser, expansion valve, and evaporator.

<img src="/portfolio/assets/images/ac-cycle-schematic.png" alt="Automotive vapor-compression refrigeration cycle" style="display:block;width:100%;height:auto;">

*Figure 1. Vapor-compression refrigeration cycle showing the thermodynamic states and energy transfers of the redesigned system.*

The refrigerant passes through the following sequence:

<p style="text-align:center;font-size:1.2em;">1 → 2 → 3 → 4 → 1</p>

| Process | Component | Thermodynamic behavior |
|---|---|---|
| 1 → 2 | Compressor | Work input increases pressure and enthalpy |
| 2 → 3 | Condenser | Heat rejection produces saturated liquid |
| 3 → 4 | Expansion valve | Pressure decreases at constant enthalpy |
| 4 → 1 | Evaporator | Heat absorption produces saturated vapor |

The compressor provides the work necessary to transfer thermal energy from the low-temperature evaporator to the high-temperature condenser. The expansion valve maintains the pressure difference between the high-pressure and low-pressure sides of the system.

## Design Approach

I separated the analysis into four stages:

1. Establish the performance of the original R-134a refrigeration system.
2. Determine the thermodynamic states of R-1234yf under identical operating conditions.
3. Calculate the energy and mass-flow requirements of the redesigned system.
4. Evaluate the mechanical implications of the differences between the refrigerants.

The thermodynamic properties at the compressor inlet and condenser outlet are determined from saturation data. The remaining states are calculated using the compressor efficiency and the isenthalpic expansion relation.

### Governing Equations

| Quantity | Governing relation |
|---|---|
| Refrigeration effect | q<sub>e</sub> = h<sub>1</sub> − h<sub>4</sub> |
| Mass flow rate | ṁ = Q̇<sub>e</sub> / q<sub>e</sub> |
| Isentropic discharge | s<sub>2s</sub> = s<sub>1</sub> at P<sub>2</sub> |
| Compressor efficiency | η<sub>c</sub> = (h<sub>2s</sub> − h<sub>1</sub>) / (h<sub>2</sub> − h<sub>1</sub>) |
| Actual discharge enthalpy | h<sub>2</sub> = h<sub>1</sub> + (h<sub>2s</sub> − h<sub>1</sub>) / η<sub>c</sub> |
| Compressor power | Ẇ<sub>c</sub> = ṁ(h<sub>2</sub> − h<sub>1</sub>) |
| Cooling COP | COP<sub>R</sub> = Q̇<sub>e</sub> / Ẇ<sub>c</sub> |
| Condenser heat rejection | Q̇<sub>c</sub> = ṁ(h<sub>2</sub> − h<sub>3</sub>) |
| Inlet volumetric flow | V̇<sub>1</sub> = ṁv<sub>1</sub> |
| Pressure ratio | r<sub>p</sub> = P<sub>2</sub> / P<sub>1</sub> |

All pressures used in the analysis are absolute pressures.

## Baseline System: R-134a

The original R-134a refrigeration cycle serves as the reference system for evaluating the proposed conversion. Its thermodynamic properties are supplied in the MAE 2210 project description [1].

### Thermodynamic State Properties

| State | Pressure (bar abs.) | Temperature / phase | Enthalpy (kJ/kg) |
|---|---:|---|---:|
| 1 | 3.626 | 5 °C, saturated vapor | 250.665 |
| 2s | 13.189 | Isentropic discharge | 277.33 |
| 2 | 13.189 | Actual discharge | 286.22 |
| 3 | 13.189 | 50 °C, saturated liquid | 121.465 |
| 4 | 3.626 | 5 °C, two-phase mixture | 121.465 |

Additional compressor inlet properties:

<p style="text-align:center;">s<sub>1</sub> = 0.91595 kJ/(kg·K)</p>

<p style="text-align:center;">v<sub>1</sub> = 0.05625 m³/kg</p>

The expansion valve outlet quality is approximately 0.329.

### Baseline Performance Calculations

**Refrigeration effect:**

<p style="text-align:center;">q<sub>e</sub> = 250.665 − 121.465</p>

<p style="text-align:center;"><strong>q<sub>e</sub> = 129.20 kJ/kg</strong></p>

**Mass flow rate:**

<p style="text-align:center;">ṁ = 6.50 / 129.20</p>

<p style="text-align:center;"><strong>ṁ = 0.05031 kg/s</strong></p>

**Actual compressor discharge enthalpy:**

<p style="text-align:center;">h<sub>2</sub> = 250.665 + (277.33 − 250.665) / 0.75</p>

<p style="text-align:center;"><strong>h<sub>2</sub> = 286.22 kJ/kg</strong></p>

**Compressor power:**

<p style="text-align:center;">Ẇ<sub>c</sub> = 0.05031(286.22 − 250.665)</p>

<p style="text-align:center;"><strong>Ẇ<sub>c</sub> = 1.79 kW</strong></p>

**Coefficient of performance:**

<p style="text-align:center;">COP<sub>R</sub> = 6.50 / 1.79 ≈ <strong>3.63</strong></p>

**Condenser heat rejection:**

<p style="text-align:center;">Q̇<sub>c</sub> = 6.50 + 1.79 = <strong>8.29 kW</strong></p>

**Compressor inlet volumetric flow:**

<p style="text-align:center;">V̇<sub>1</sub> = 0.05031(0.05625)(3600)</p>

<p style="text-align:center;"><strong>V̇<sub>1</sub> = 10.19 m³/h</strong></p>

**Pressure ratio:**

<p style="text-align:center;">r<sub>p</sub> = 13.189 / 3.626 = <strong>3.64</strong></p>

### Baseline Results

| Quantity | R-134a baseline |
|---|---:|
| Refrigeration effect | 129.20 kJ/kg |
| Refrigerant mass flow rate | 0.05031 kg/s |
| Specific compressor work | 35.55 kJ/kg |
| Compressor power | 1.79 kW |
| Cooling COP | 3.63 |
| Condenser heat rejection | 8.29 kW |
| Compressor inlet volume flow | 10.19 m³/h |
| Compressor pressure ratio | 3.64 |

## Refrigerant Conversion: R-1234yf

### Operating Pressures

Since the evaporator and condenser temperatures remain fixed, the operating pressures of the redesigned system are determined by the saturation pressure-temperature relationship of R-1234yf.

At the evaporator:

<p style="text-align:center;">P<sub>1</sub> = P<sub>4</sub> = P<sub>sat</sub>(5 °C)</p>

<p style="text-align:center;"><strong>P<sub>1</sub> = P<sub>4</sub> = 3.731 bar absolute</strong></p>

At the condenser:

<p style="text-align:center;">P<sub>2</sub> = P<sub>3</sub> = P<sub>sat</sub>(50 °C)</p>

<p style="text-align:center;"><strong>P<sub>2</sub> = P<sub>3</sub> = 13.023 bar absolute</strong></p>

The compressor pressure ratio is therefore:

<p style="text-align:center;">r<sub>p</sub> = 13.023 / 3.731 = <strong>3.49</strong></p>

Although the refrigerant has changed, the required compression ratio decreases by approximately 4%. This suggests that pressure alone is not the governing factor in the redesign.

### Refrigerant Property Data

| Saturation property | At 5 °C | At 50 °C |
|---|---:|---:|
| Saturation pressure (bar abs.) | 3.731 | 13.023 |
| Saturated liquid enthalpy (kJ/kg) | 206.51 | 269.85 |
| Saturated vapor enthalpy (kJ/kg) | 366.52 | 391.98 |
| Enthalpy of vaporization (kJ/kg) | 160.01 | 122.13 |
| Saturated liquid entropy (kJ/kg·K) | — | 1.2312 |
| Saturated vapor entropy (kJ/kg·K) | 1.5987 | 1.6092 |
| Saturated vapor specific volume (m³/kg) | 0.048235 | — |

The R-1234yf property values were transcribed from the supplied reference project materials [2]. Results are approximate and reflect the precision of these reported property values.

### State 1: Compressor Inlet

The refrigerant enters the compressor as saturated vapor at the evaporator temperature of 5 °C.

<p style="text-align:center;">h<sub>1</sub> = 366.52 kJ/kg</p>

<p style="text-align:center;">s<sub>1</sub> = 1.5987 kJ/(kg·K)</p>

<p style="text-align:center;">v<sub>1</sub> = 0.048235 m³/kg</p>

The smaller specific volume of R-1234yf indicates that its vapor is denser than that of R-134a at the specified compressor inlet conditions. This distinction becomes important when determining the required compressor displacement.

### State 2s: Isentropic Compression

For an ideal isentropic compression process:

<p style="text-align:center;">s<sub>2s</sub> = s<sub>1</sub> = 1.5987 kJ/(kg·K)</p>

At the condenser pressure, the saturated liquid and saturated vapor entropies are:

<p style="text-align:center;">s<sub>f</sub> = 1.2312 kJ/(kg·K)</p>

<p style="text-align:center;">s<sub>g</sub> = 1.6092 kJ/(kg·K)</p>

Because the compressor inlet entropy lies between the saturated liquid and saturated vapor entropies, the ideal compressor discharge lies inside the saturation dome.

Rather than interpolating in the superheated vapor region, the enthalpy must therefore be calculated using the quality of the liquid-vapor mixture.

<p style="text-align:center;">x<sub>2s</sub> = (s<sub>2s</sub> − s<sub>f</sub>) / (s<sub>g</sub> − s<sub>f</sub>)</p>

<p style="text-align:center;">x<sub>2s</sub> = (1.5987 − 1.2312) / (1.6092 − 1.2312)</p>

<p style="text-align:center;"><strong>x<sub>2s</sub> = 0.9722</strong></p>

The isentropic discharge enthalpy is:

<p style="text-align:center;">h<sub>2s</sub> = h<sub>f</sub> + x<sub>2s</sub>h<sub>fg</sub></p>

<p style="text-align:center;">h<sub>2s</sub> = 269.85 + 0.9722(122.13)</p>

<p style="text-align:center;"><strong>h<sub>2s</sub> ≈ 388.59 kJ/kg</strong></p>

Under the specified zero-superheat inlet condition, the ideal compression process for R-1234yf terminates slightly inside the two-phase region.

### State 2: Actual Compressor Discharge

The compressor isentropic efficiency is specified as 75%. Accounting for this efficiency increases the discharge enthalpy relative to the ideal compression process.

<p style="text-align:center;">h<sub>2</sub> = h<sub>1</sub> + (h<sub>2s</sub> − h<sub>1</sub>) / η<sub>c</sub></p>

<p style="text-align:center;">h<sub>2</sub> = 366.52 + (388.59 − 366.52) / 0.75</p>

<p style="text-align:center;"><strong>h<sub>2</sub> ≈ 395.95 kJ/kg</strong></p>

The actual discharge enthalpy exceeds the saturated vapor enthalpy of 391.98 kJ/kg, meaning that the actual discharge state lies in the superheated vapor region.

The discharge temperature can be estimated by interpolating between the reported superheated property values at approximately 13 bar.

| Temperature (°C) | Enthalpy (kJ/kg) |
|---:|---:|
| 50 | 392.0 |
| 55 | 398.3 |

Linear interpolation gives:

<p style="text-align:center;">T<sub>2</sub> = T<sub>a</sub> + [(h<sub>2</sub> − h<sub>a</sub>) / (h<sub>b</sub> − h<sub>a</sub>)](T<sub>b</sub> − T<sub>a</sub>)</p>

<p style="text-align:center;">T<sub>2</sub> = 50 + [(395.95 − 392.0) / (398.3 − 392.0)](55 − 50)</p>

<p style="text-align:center;"><strong>T<sub>2</sub> ≈ 53.1 °C</strong></p>

The interpolation uses the 13 bar table as an approximation for the actual condenser pressure of 13.023 bar.

### State 3: Condenser Outlet

The refrigerant exits the condenser as saturated liquid at 50 °C.

<p style="text-align:center;">h<sub>3</sub> = 269.85 kJ/kg</p>

<p style="text-align:center;">P<sub>3</sub> = 13.023 bar absolute</p>

### State 4: Expansion Valve Outlet

The expansion valve operates without work input or significant heat transfer. Consequently, the throttling process is isenthalpic.

<p style="text-align:center;">h<sub>4</sub> = h<sub>3</sub> = 269.85 kJ/kg</p>

The refrigerant quality at the evaporator inlet is determined using the saturation properties at 5 °C.

<p style="text-align:center;">x<sub>4</sub> = (h<sub>4</sub> − h<sub>f</sub>) / h<sub>fg</sub></p>

<p style="text-align:center;">x<sub>4</sub> = (269.85 − 206.51) / 160.01</p>

<p style="text-align:center;"><strong>x<sub>4</sub> = 0.396</strong></p>

Approximately 39.6% of the refrigerant mass is already vapor when it enters the evaporator. The remaining 60.4% is liquid available for evaporation.

### Completed Thermodynamic State Table

| State | P (bar abs.) | Temperature / phase | h (kJ/kg) | s (kJ/kg·K) | v (m³/kg) |
|---|---:|---|---:|---:|---:|
| 1 | 3.731 | 5 °C, saturated vapor | 366.52 | 1.5987 | 0.048235 |
| 2s | 13.023 | 50 °C, two-phase, x = 0.972 | 388.59 | 1.5987 | — |
| 2 | 13.023 | 53.1 °C, superheated vapor | 395.95 | — | — |
| 3 | 13.023 | 50 °C, saturated liquid | 269.85 | — | — |
| 4 | 3.731 | 5 °C, two-phase, x = 0.396 | 269.85 | — | — |

The ideal discharge state, 2s, is included as a reference for calculating compressor efficiency and is not part of the actual refrigeration cycle.

<img src="/portfolio/assets/images/ac-ph-diagram.png" alt="Pressure enthalpy diagram for R-1234yf" style="display:block;width:100%;height:auto;">

*Figure 2. Schematic pressure–enthalpy diagram based on the calculated thermodynamic states of the R-1234yf refrigeration cycle.*

<img src="/portfolio/assets/images/ac-ts-diagram.png" alt="Temperature entropy diagram for R-1234yf" style="display:block;width:100%;height:auto;">

*Figure 3. Schematic temperature–entropy diagram distinguishing ideal and actual compression. Saturation curves and unreported entropy values are illustrative estimates.*

## System Performance Analysis

### Refrigeration Effect

The cooling provided by each kilogram of refrigerant is:

<p style="text-align:center;">q<sub>e</sub> = h<sub>1</sub> − h<sub>4</sub></p>

<p style="text-align:center;">q<sub>e</sub> = 366.52 − 269.85</p>

<p style="text-align:center;"><strong>q<sub>e</sub> = 96.67 kJ/kg</strong></p>

The R-1234yf refrigeration effect is approximately 25.2% lower than that of R-134a.

### Refrigerant Mass Flow Rate

To maintain the required evaporator cooling capacity:

<p style="text-align:center;">ṁ = Q̇<sub>e</sub> / q<sub>e</sub></p>

<p style="text-align:center;">ṁ = 6.50 / 96.67</p>

<p style="text-align:center;"><strong>ṁ = 0.06724 kg/s</strong></p>

The reduced refrigeration effect requires a greater quantity of refrigerant to circulate through the system each second.

### Compressor Power

The specific compressor work is:

<p style="text-align:center;">w<sub>c</sub> = h<sub>2</sub> − h<sub>1</sub></p>

<p style="text-align:center;">w<sub>c</sub> = 395.95 − 366.52 = 29.43 kJ/kg</p>

The total compressor power transferred to the refrigerant is:

<p style="text-align:center;">Ẇ<sub>c</sub> = ṁw<sub>c</sub></p>

<p style="text-align:center;">Ẇ<sub>c</sub> = 0.06724(29.43)</p>

<p style="text-align:center;"><strong>Ẇ<sub>c</sub> ≈ 1.98 kW</strong></p>

Although R-1234yf requires less compression work per kilogram, the increased mass flow rate results in a higher total power requirement.

### Coefficient of Performance

The coefficient of performance describes the amount of cooling produced per unit of compressor work.

<p style="text-align:center;">COP<sub>R</sub> = Q̇<sub>e</sub> / Ẇ<sub>c</sub></p>

<p style="text-align:center;">COP<sub>R</sub> = 6.50 / 1.979</p>

<p style="text-align:center;"><strong>COP<sub>R</sub> ≈ 3.29</strong></p>

### Condenser Heat Rejection

Using the first law of thermodynamics for the complete refrigeration cycle:

<p style="text-align:center;">Q̇<sub>c</sub> = Q̇<sub>e</sub> + Ẇ<sub>c</sub></p>

<p style="text-align:center;">Q̇<sub>c</sub> = 6.50 + 1.979</p>

<p style="text-align:center;"><strong>Q̇<sub>c</sub> ≈ 8.48 kW</strong></p>

### Compressor Inlet Volumetric Flow Rate

The compressor must accommodate the volume occupied by the refrigerant entering it.

<p style="text-align:center;">V̇<sub>1</sub> = ṁv<sub>1</sub></p>

<p style="text-align:center;">V̇<sub>1</sub> = 0.06724(0.048235)</p>

<p style="text-align:center;">V̇<sub>1</sub> = 0.003243 m³/s</p>

Converting to cubic meters per hour:

<p style="text-align:center;"><strong>V̇<sub>1</sub> ≈ 11.68 m³/h</strong></p>

## Comparative Performance

The following table compares the original and redesigned refrigeration systems. Percentage changes are calculated relative to the R-134a baseline.

<p style="text-align:center;">Percentage change = 100 × (Replacement − Baseline) / Baseline</p>

| Performance quantity | R-134a | R-1234yf | Approx. change |
|---|---:|---:|---:|
| Cooling capacity (kW) | 6.50 | 6.50 | 0% |
| Evaporator pressure (bar abs.) | 3.626 | 3.731 | +2.9% |
| Condenser pressure (bar abs.) | 13.189 | 13.023 | −1.3% |
| Compressor pressure ratio | 3.64 | 3.49 | −4.0% |
| Refrigeration effect (kJ/kg) | 129.20 | 96.67 | −25.2% |
| Mass flow rate (kg/s) | 0.05031 | 0.06724 | +33.7% |
| Discharge enthalpy (kJ/kg) | 286.22 | 395.95 | — |
| Specific compressor work (kJ/kg) | 35.55 | 29.43 | −17.2% |
| Compressor power (kW) | 1.79 | 1.98 | +10.6% |
| Cooling COP | 3.63 | 3.29 | −9.5% |
| Condenser heat rejection (kW) | 8.29 | 8.48 | +2.3% |
| Inlet specific volume (m³/kg) | 0.05625 | 0.048235 | −14.2% |
| Inlet volumetric flow (m³/h) | 10.19 | 11.68 | +14.6% |
| Expansion valve outlet quality | 0.329 | 0.396 | +6.7 percentage points |

Absolute enthalpy values are included for completeness but are not directly compared as percentages because the property datasets use different reference states. Enthalpy differences, rather than absolute enthalpies, determine the energy transfer within each cycle. Small differences in reported percentage changes result from rounding.

<img src="/portfolio/assets/images/ac-performance-comparison.png" alt="Comparison of refrigerant performance" style="display:block;width:100%;height:auto;">

*Figure 4. Relative changes in thermodynamic performance resulting from the conversion from R-134a to R-1234yf.*

### Interpretation of the Results

The most significant performance change is the reduction in refrigeration effect. This can be understood by expressing the evaporator heat absorption in terms of the refrigerant quality entering the evaporator:

<p style="text-align:center;">q<sub>e</sub> = (1 − x<sub>4</sub>)h<sub>fg</sub></p>

For R-1234yf:

<p style="text-align:center;">q<sub>e</sub> = (1 − 0.396)(160.01) ≈ 96.67 kJ/kg</p>

Two factors contribute to the reduced refrigeration effect:

- R-1234yf has a lower enthalpy of vaporization at the evaporator temperature.
- A larger proportion of the refrigerant flashes into vapor during expansion.

Consequently, each kilogram of R-1234yf absorbs less heat while passing through the evaporator. The mass flow rate therefore increases by approximately one-third, even though the required cooling capacity remains unchanged.

The higher vapor density partially offsets this increase when evaluating volumetric flow, but the increased mass flow still outweighs the reduction in specific compressor work. This results in a higher total compressor power requirement and a lower cooling COP.

## Mechanical Component Redesign

### Compressor Displacement

The most important mechanical implication of the refrigerant conversion is the change in required compressor displacement.

A positive-displacement compressor delivers a volumetric flow rate described by:

<p style="text-align:center;">V̇<sub>1</sub> = η<sub>v</sub>V<sub>d</sub>N</p>

Where:

- η<sub>v</sub> is the compressor volumetric efficiency.
- V<sub>d</sub> is the compressor displacement per revolution.
- N is the compressor rotational speed.

Assuming the rotational speed and volumetric efficiency remain unchanged:

<p style="text-align:center;">V<sub>d,yf</sub> / V<sub>d,134a</sub> = V̇<sub>1,yf</sub> / V̇<sub>1,134a</sub></p>

<p style="text-align:center;">V<sub>d,yf</sub> / V<sub>d,134a</sub> = 11.68 / 10.19</p>

<p style="text-align:center;"><strong>V<sub>d,yf</sub> / V<sub>d,134a</sub> = 1.146</strong></p>

The redesigned compressor requires approximately **14.6% greater displacement** to provide the original cooling capacity at the same rotational speed.

For example, if the original compressor had a displacement of 100 cm³/revolution, the equivalent theoretical displacement for R-1234yf would be:

<p style="text-align:center;">V<sub>d,yf</sub> = 1.146(100) = 114.6 cm³/rev</p>

This example illustrates the displacement ratio. The actual displacement of the original compressor was not specified.

### Evaluation of the Existing Compressor

To evaluate whether the original compressor could be retained without modification, I considered the cooling capacity available when its inlet volumetric flow remains unchanged.

The original compressor delivers:

<p style="text-align:center;">V̇<sub>1,134a</sub> = 0.002830 m³/s</p>

Using the R-1234yf inlet specific volume:

<p style="text-align:center;">ṁ<sub>existing</sub> = V̇<sub>1,134a</sub> / v<sub>1,yf</sub></p>

<p style="text-align:center;">ṁ<sub>existing</sub> = 0.002830 / 0.048235</p>

<p style="text-align:center;">ṁ<sub>existing</sub> = 0.05867 kg/s</p>

The resulting cooling capacity would be:

<p style="text-align:center;">Q̇<sub>e,existing</sub> = ṁ<sub>existing</sub>q<sub>e,yf</sub></p>

<p style="text-align:center;">Q̇<sub>e,existing</sub> = 0.05867(96.67)</p>

<p style="text-align:center;"><strong>Q̇<sub>e,existing</sub> ≈ 5.67 kW</strong></p>

Compared with the required cooling capacity:

<p style="text-align:center;">Cooling loss = 100(6.50 − 5.67) / 6.50</p>

<p style="text-align:center;"><strong>Cooling loss ≈ 12.8%</strong></p>

Under the assumptions of this model, replacing the refrigerant without modifying compressor operation would therefore fail to satisfy the original cooling requirement.

| Configuration | Relative displacement | Relative speed | Cooling capacity |
|---|---:|---:|---:|
| Original compressor with R-1234yf | 1.000 | 1.000 | 5.67 kW |
| Increased compressor displacement | 1.146 | 1.000 | 6.50 kW |
| Increased compressor speed | 1.000 | 1.146 | 6.50 kW |

<img src="/portfolio/assets/images/ac-compressor-comparison.png" alt="Comparison of compressor design alternatives" style="display:block;width:100%;height:auto;">

*Figure 5. Predicted cooling capacity for alternative compressor configurations under the constant volumetric efficiency assumption.*

Increasing compressor speed is a potential alternative to increasing displacement, but its feasibility depends on the actual compressor operating limits, efficiency, lubrication, and durability.

For the purposes of this redesign, I selected increased compressor displacement as the primary design recommendation because it maintains the original rotational speed.

### Expansion Valve

The expansion valve must accommodate the increased refrigerant mass flow while maintaining the required evaporator pressure.

The original pressure difference across the expansion valve is:

<p style="text-align:center;">ΔP<sub>134a</sub> = 13.189 − 3.626 = 9.563 bar</p>

For R-1234yf:

<p style="text-align:center;">ΔP<sub>yf</sub> = 13.023 − 3.731 = 9.292 bar</p>

The pressure difference decreases by approximately 2.8%, while the required mass flow increases by 33.7%.

This creates a significant change in the required flow characteristics of the expansion valve. As a result, the existing valve cannot be assumed to provide adequate refrigerant flow simply because the operating pressures are similar.

Valve capacity, refrigerant properties, and superheat-control characteristics must be evaluated before determining whether the component can be retained or requires replacement.

### Condenser

The condenser heat-rejection requirement increases from 8.29 kW to 8.48 kW.

<p style="text-align:center;">ΔQ̇<sub>c</sub> = 8.48 − 8.29</p>

<p style="text-align:center;"><strong>ΔQ̇<sub>c</sub> = 0.19 kW</strong></p>

The additional condenser load corresponds to the additional compressor work transferred to the refrigerant.

While the increase in thermal load is relatively small, the ability of the existing condenser to maintain a saturation temperature of 50 °C would depend on its heat-transfer characteristics, airflow, and available thermal capacity.

Additional heat-exchanger analysis would be required to determine whether the original condenser is sufficient.

### Refrigerant Lines and Component Compatibility

The operating pressure changes associated with the conversion are relatively minor. However, pressure similarity does not establish that existing components are compatible with the replacement refrigerant.

A practical conversion would also require evaluation of:

- Refrigerant-specific seals and hoses.
- Lubricant compatibility.
- Compressor operating limits.
- Refrigerant leakage and flammability considerations.
- Heat-exchanger pressure drops.
- Expansion valve calibration.

These considerations are outside the scope of the simplified thermodynamic model but would be necessary before implementing a physical redesign.

## Final Design

The proposed system retains the original vapor-compression refrigeration cycle architecture while adapting the mechanical components to accommodate the properties of R-1234yf.

| Component | Proposed design requirement |
|---|---|
| Compressor | Approximately 14.6% greater displacement |
| Expansion valve | Capacity for 0.06724 kg/s of R-1234yf |
| Evaporator | Maintain 6.50 kW at 5 °C |
| Condenser | Reject approximately 8.48 kW at 50 °C |
| High-pressure side | Operate at 13.023 bar absolute |
| Low-pressure side | Operate at 3.731 bar absolute |

### Performance Against Design Requirements

| Requirement | Target | Redesigned system | Status |
|---|---:|---:|---|
| Cooling capacity | 6.50 kW | 6.50 kW | Met |
| Evaporator temperature | 5 °C | 5 °C | Met |
| Condenser temperature | 50 °C | 50 °C | Met |
| Compressor efficiency | 75% | 75% | Specified |
| Refrigerant | R-1234yf | R-1234yf | Met |
| Physical component compatibility | Required | Not evaluated | Further analysis |

The proposed system satisfies the required cooling capacity and operating temperatures within the assumptions of the thermodynamic model. Physical component suitability has not yet been established.

## Verification

### First-Law Energy Balance

To verify the thermodynamic calculations, the condenser heat rejection can also be calculated directly from the refrigerant enthalpy change across the condenser.

<p style="text-align:center;">Q̇<sub>c</sub> = ṁ(h<sub>2</sub> − h<sub>3</sub>)</p>

<p style="text-align:center;">Q̇<sub>c</sub> = 0.06724(395.95 − 269.85)</p>

<p style="text-align:center;"><strong>Q̇<sub>c</sub> ≈ 8.479 kW</strong></p>

Using the overall energy balance:

<p style="text-align:center;">Q̇<sub>c</sub> = Q̇<sub>e</sub> + Ẇ<sub>c</sub></p>

<p style="text-align:center;">Q̇<sub>c</sub> = 6.50 + 1.979 = 8.479 kW</p>

Both methods produce the same result within rounding precision.

Applying the same verification to the R-134a baseline:

<p style="text-align:center;">Q̇<sub>c</sub> = 0.05031(286.22 − 121.465) ≈ 8.29 kW</p>

<p style="text-align:center;">Q̇<sub>e</sub> + Ẇ<sub>c</sub> = 6.50 + 1.79 = 8.29 kW</p>

Both cycles satisfy the first-law energy balance. These calculations establish internal numerical consistency rather than independent experimental validation.

### Compressor Efficiency Check

Substituting the calculated enthalpies into the compressor efficiency equation:

<p style="text-align:center;">η<sub>c</sub> = (388.59 − 366.52) / (395.95 − 366.52)</p>

<p style="text-align:center;"><strong>η<sub>c</sub> ≈ 0.750</strong></p>

The calculated discharge state is consistent with the specified compressor isentropic efficiency.

### Comparison with the Carnot Refrigeration Cycle

The maximum theoretical coefficient of performance for a reversible refrigerator operating between the specified temperatures is given by the Carnot refrigeration cycle.

<p style="text-align:center;">COP<sub>Carnot</sub> = T<sub>e</sub> / (T<sub>c</sub> − T<sub>e</sub>)</p>

Temperatures must be expressed in Kelvin:

<p style="text-align:center;">COP<sub>Carnot</sub> = 278.15 / (323.15 − 278.15)</p>

<p style="text-align:center;"><strong>COP<sub>Carnot</sub> = 6.18</strong></p>

| Refrigeration cycle | COP | Percentage of Carnot COP |
|---|---:|---:|
| Carnot cycle | 6.18 | 100% |
| R-134a cycle | 3.63 | 58.7% |
| R-1234yf cycle | 3.29 | 53.2% |

Both calculated coefficients of performance remain below the theoretical maximum, as expected for cycles involving irreversible compression and throttling processes.

## Recommendations and Next Steps

The analysis demonstrates that maintaining the same cooling capacity after changing refrigerants requires more than preserving the original operating pressures.

Several steps would be necessary to develop the proposed design into a practical automotive refrigeration system.

1. **Evaluate compressor operating characteristics.** A compressor with approximately 15% greater displacement should be investigated. Manufacturer performance maps would be necessary to determine its actual volumetric efficiency and power consumption across the vehicle operating range.

2. **Select an appropriate expansion valve.** The redesigned valve must accommodate approximately 34% greater refrigerant mass flow while maintaining stable evaporator pressure and adequate suction superheat.

3. **Investigate suction superheat.** The ideal compression process terminates within the saturation dome under the specified zero-superheat condition. A practical system should include sufficient suction superheat to reduce the risk of liquid refrigerant entering the compressor.

4. **Evaluate heat-exchanger performance.** The condenser must reject approximately 2.3% more thermal energy. Heat-transfer calculations should be performed to determine whether the original condenser and evaporator can accommodate the changed refrigerant properties.

5. **Perform an operating-condition sensitivity analysis.** Evaporator and condenser temperatures vary with ambient temperature, airflow, vehicle speed, and cabin cooling demand. Evaluating these conditions would provide a more representative understanding of system performance.

6. **Verify component and refrigerant compatibility.** The compressor, lubricant, hoses, seals, and other components must be evaluated for compatibility with R-1234yf before a physical system is constructed or tested.

## Limitations

The project isolates the thermodynamic consequences of refrigerant selection by maintaining fixed evaporator and condenser temperatures and a constant compressor isentropic efficiency.

Actual automotive air-conditioning systems operate under varying thermal loads and environmental conditions. Pressure losses, compressor speed variation, nonzero superheat and subcooling, and refrigerant-specific heat-transfer behavior may significantly affect system performance.

Additionally, the calculated compressor displacement ratio assumes identical volumetric efficiencies for both refrigerants. In practice, this assumption would need to be verified experimentally or through manufacturer performance data.

The pressure–enthalpy and temperature–entropy diagrams are schematic representations of the calculated cycle. The R-1234yf property values were obtained from the supplied reference materials and have not been independently verified against the original refrigerant property tables.

The resulting design should therefore be interpreted as a preliminary thermodynamic redesign rather than a fully validated automotive refrigeration system.

## Conclusion

The conversion from R-134a to R-1234yf demonstrates how changes in refrigerant properties can influence the mechanical design of a refrigeration system even when its required cooling capacity remains unchanged.

The replacement refrigerant produces approximately 25% less cooling per kilogram, requiring an increase in refrigerant mass flow of approximately 34%. Although its higher vapor density partially offsets this increase, the compressor must still accommodate approximately 15% greater inlet volumetric flow.

The redesigned system requires approximately 1.98 kW of compressor power to provide 6.50 kW of cooling, resulting in a coefficient of performance of 3.29.

The principal design recommendation is to increase compressor displacement and evaluate expansion valve capacity while retaining the original refrigeration cycle architecture. Further analysis of compressor performance, heat exchangers, and refrigerant compatibility would be required before implementing the proposed system.

## References

1. MAE 2210, *Automobile Air-Conditioning System: R-134a Baseline and Conversion to R-1234yf*, course portfolio project description, 2026.

2. *Automobile A/C Refrigerant Conversion (R-134a to R-1234yf)*, supplied reference project screenshots containing saturated and superheated refrigerant property values.

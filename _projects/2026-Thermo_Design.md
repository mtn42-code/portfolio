---
layout: project
title: Automotive Air Conditioning System Redesign
description: Thermodynamic analysis and redesign of an automotive vapor-compression refrigeration system transitioning from R-134a to R-1234yf.
technologies:
technologies:
  - Thermodynamics
  - Refrigeration Systems
  - Engineering Design
  - Computational Analysis
featured: false
image: /assets/images/automotive-ac/cycle-schematic.svg
imagealt: Automotive vapor-compression refrigeration cycle
---

## Executive Summary

The objective of this project was to redesign an automotive air-conditioning system to operate with R-1234yf instead of R-134a while maintaining the same cooling capacity. Although R-1234yf offers environmental advantages as a lower-global-warming-potential refrigerant, differences in its thermodynamic properties affect the performance and mechanical requirements of the refrigeration system.

I approached this problem by analyzing the thermodynamic states of both refrigerants under identical operating conditions. Using refrigerant property data and steady-state energy balances, I determined the changes in mass flow rate, compressor power, cooling efficiency, heat rejection, and compressor displacement required to maintain the original cooling capacity of 6.50 kW.

The analysis indicates that the conversion requires a substantial increase in refrigerant circulation despite relatively small changes in operating pressure.

| Performance metric | Result of conversion |
|---|---:|
| Cooling capacity | 6.50 kW (unchanged) |
| Refrigerant mass flow rate | +33.7% |
| Required compressor displacement | +14.6% |
| Compressor power | +10.6% |
| Coefficient of performance | -9.5% |
| Condenser heat rejection | +2.3% |

The primary engineering challenge is therefore not accommodating a significant increase in operating pressure, but rather adapting the compressor and expansion valve to the different flow requirements of the replacement refrigerant.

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
| Refrigerant | R-1234yf |

**Modeling assumptions:**

- The refrigeration system operates at steady state.
- Pressure losses through the heat exchangers and connecting lines are negligible.
- Saturated vapor enters the compressor.
- Saturated liquid leaves the condenser.
- Changes in kinetic and potential energy are negligible.
- The compressor speed and volumetric efficiency remain constant for the displacement comparison.
- Heat transfer from the compressor to its surroundings is neglected.

These assumptions simplify the system sufficiently to establish a direct comparison between the two refrigerants without introducing additional variables associated with vehicle operating conditions.

## System Overview

The system operates on a conventional vapor-compression refrigeration cycle consisting of four primary components: a compressor, condenser, expansion valve, and evaporator.

The refrigerant passes through the following sequence:

$$
1 \rightarrow 2 \rightarrow 3 \rightarrow 4 \rightarrow 1
$$

| Process | Component | Thermodynamic behavior |
|---|---|---|
| 1–2 | Compressor | Work input increases refrigerant pressure and enthalpy |
| 2–3 | Condenser | Heat rejection converts vapor into saturated liquid |
| 3–4 | Expansion valve | Pressure decreases at constant enthalpy |
| 4–1 | Evaporator | Heat absorption converts the liquid-vapor mixture into saturated vapor |

The compressor provides the work necessary to transfer thermal energy from the low-temperature evaporator to the high-temperature condenser.

The expansion valve establishes the pressure difference between the high-pressure and low-pressure sides of the system, allowing the refrigerant to evaporate at a temperature sufficiently low to cool the vehicle cabin.

## Design Approach

I separated the analysis into four stages:

1. Establish the performance of the original R-134a refrigeration system.
2. Determine the thermodynamic states of R-1234yf under the same operating conditions.
3. Calculate the energy and mass-flow requirements of the redesigned system.
4. Evaluate the mechanical implications of the differences between the two refrigerants.

The thermodynamic properties at the compressor inlet and condenser outlet are determined directly from saturation data. The remaining states are calculated using the compressor efficiency and the isenthalpic expansion process.

### Governing Equations

**Refrigeration effect:**

$$
q_e=h_1-h_4=h_1-h_3
$$

**Required refrigerant mass flow rate:**

$$
\dot{m}=\frac{\dot{Q}_e}{h_1-h_4}
$$

**Compressor isentropic efficiency:**

$$
\eta_c=\frac{h_{2s}-h_1}{h_2-h_1}
$$

Rearranging for the actual compressor discharge enthalpy:

$$
h_2=h_1+\frac{h_{2s}-h_1}{\eta_c}
$$

**Compressor power:**

$$
\dot{W}_c=\dot{m}(h_2-h_1)
$$

**Coefficient of performance:**

$$
COP_R=\frac{\dot{Q}_e}{\dot{W}_c}
$$

**Condenser heat rejection:**

$$
\dot{Q}_c=\dot{m}(h_2-h_3)
$$

**Compressor inlet volumetric flow rate:**

$$
\dot{V}_1=\dot{m}v_1
$$

**Compressor pressure ratio:**

$$
r_p=\frac{P_2}{P_1}
$$

All pressures used in the analysis are absolute pressures.

## Baseline System: R-134a

The original R-134a refrigeration cycle serves as the reference system for evaluating the proposed conversion.

At the specified evaporator and condenser temperatures, the corresponding saturation pressures are:

$$
P_1=P_4=3.626\ \text{bar}
$$

$$
P_2=P_3=13.189\ \text{bar}
$$

### Thermodynamic State Properties

| State | Pressure (bar abs.) | Temperature / phase | Enthalpy (kJ/kg) |
|---|---:|---|---:|
| 1 | 3.626 | 5 °C, saturated vapor | 250.665 |
| 2s | 13.189 | Isentropic discharge | 277.33 |
| 2 | 13.189 | Actual discharge | 286.22 |
| 3 | 13.189 | 50 °C, saturated liquid | 121.465 |
| 4 | 3.626 | 5 °C, two-phase mixture | 121.465 |

Additional properties at the compressor inlet are:

$$
s_1=0.91595\ \text{kJ/(kg}\cdot\text{K)}
$$

$$
v_1=0.05625\ \text{m}^3/\text{kg}
$$

### Baseline Performance

The refrigeration effect of the original system is:

$$
q_e=250.665-121.465
$$

$$
q_e=129.20\ \text{kJ/kg}
$$

The mass flow rate required to provide 6.50 kW of cooling is:

$$
\dot{m}_{134a}=\frac{6.50}{129.20}
$$

$$
\dot{m}_{134a}=0.05031\ \text{kg/s}
$$

The compressor power is:

$$
\dot{W}_{c,134a}
=0.05031(286.22-250.665)
$$

$$
\dot{W}_{c,134a}=1.79\ \text{kW}
$$

The resulting baseline performance is summarized below.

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

$$
P_1=P_4=P_{sat}(5^\circ\text{C})
$$

$$
P_1=P_4=3.731\ \text{bar}
$$

At the condenser:

$$
P_2=P_3=P_{sat}(50^\circ\text{C})
$$

$$
P_2=P_3=13.023\ \text{bar}
$$

The compressor pressure ratio is therefore:

$$
r_p=\frac{13.023}{3.731}=3.49
$$

Although the refrigerant has changed, the required compression ratio decreases by approximately 4%. This suggests that pressure alone is not the governing factor in the redesign.

### Refrigerant Property Data

The following saturation properties are used to determine the thermodynamic states of the replacement system.

| Property | At 5 °C | At 50 °C |
|---|---:|---:|
| Saturation pressure (bar abs.) | 3.731 | 13.023 |
| Saturated liquid enthalpy (kJ/kg) | 206.51 | 269.85 |
| Saturated vapor enthalpy (kJ/kg) | 366.52 | 391.98 |
| Enthalpy of vaporization (kJ/kg) | 160.01 | 122.13 |
| Saturated liquid entropy (kJ/kg·K) | — | 1.2312 |
| Saturated vapor entropy (kJ/kg·K) | 1.5987 | 1.6092 |
| Saturated vapor specific volume (m³/kg) | 0.048235 | — |

The property values above were transcribed from the reference project materials. Calculated results are subject to the precision of the reported property data.

### State 1: Compressor Inlet

The refrigerant enters the compressor as saturated vapor at the evaporator temperature of 5 °C.

The corresponding thermodynamic properties are:

$$
h_1=366.52\ \text{kJ/kg}
$$

$$
s_1=1.5987\ \text{kJ/(kg}\cdot\text{K)}
$$

$$
v_1=0.048235\ \text{m}^3/\text{kg}
$$

The smaller specific volume of R-1234yf indicates that its vapor is denser than that of R-134a at the specified compressor inlet conditions. This distinction becomes important when determining the required compressor displacement.

### State 2s: Isentropic Compression

For an ideal isentropic compression process:

$$
s_{2s}=s_1=1.5987\ \text{kJ/(kg}\cdot\text{K)}
$$

At the condenser pressure, the saturated liquid and saturated vapor entropies are:

$$
s_f=1.2312
$$

$$
s_g=1.6092
$$

Since:

$$
s_f<s_{2s}<s_g
$$

the ideal compressor discharge state lies inside the saturation dome.

Rather than interpolating in the superheated vapor region, the enthalpy must therefore be calculated using the quality of the liquid-vapor mixture.

$$
x_{2s}=\frac{s_{2s}-s_f}{s_g-s_f}
$$

$$
x_{2s}=\frac{1.5987-1.2312}{1.6092-1.2312}
$$

$$
x_{2s}=0.9722
$$

The isentropic discharge enthalpy is:

$$
h_{2s}=h_f+x_{2s}h_{fg}
$$

$$
h_{2s}=269.85+0.9722(122.13)
$$

$$
h_{2s}=388.59\ \text{kJ/kg}
$$

This is an important difference between the refrigerants. Under the specified zero-superheat inlet condition, the ideal compression process for R-1234yf terminates slightly inside the two-phase region.

### State 2: Actual Compressor Discharge

The compressor isentropic efficiency is specified as 75%. Accounting for this efficiency increases the discharge enthalpy relative to the ideal compression process.

$$
h_2=h_1+\frac{h_{2s}-h_1}{\eta_c}
$$

$$
h_2=366.52+\frac{388.59-366.52}{0.75}
$$

$$
h_2=395.95\ \text{kJ/kg}
$$

Since the saturated vapor enthalpy at the condenser temperature is 391.98 kJ/kg:

$$
h_2>h_g
$$

the actual compressor discharge is in the superheated vapor region.

The discharge temperature can be estimated by interpolating between the reported superheated property values at approximately 13 bar.

| Temperature (°C) | Enthalpy (kJ/kg) |
|---|---:|
| 50 | 392.0 |
| 55 | 398.3 |

Linear interpolation gives:

$$
T_2=T_a+
\frac{h_2-h_a}{h_b-h_a}(T_b-T_a)
$$

$$
T_2=50+
\frac{395.95-392.0}{398.3-392.0}(55-50)
$$

$$
T_2\approx53.1^\circ\text{C}
$$

The interpolation uses the 13 bar table as an approximation for the actual condenser pressure of 13.023 bar.

### State 3: Condenser Outlet

The refrigerant exits the condenser as saturated liquid at 50 °C.

$$
h_3=269.85\ \text{kJ/kg}
$$

$$
P_3=13.023\ \text{bar}
$$

### State 4: Expansion Valve Outlet

The expansion valve operates without work input or significant heat transfer. Consequently, the throttling process is isenthalpic.

$$
h_4=h_3=269.85\ \text{kJ/kg}
$$

The refrigerant quality at the evaporator inlet is determined using the saturation properties at 5 °C.

$$
x_4=\frac{h_4-h_f}{h_{fg}}
$$

$$
x_4=\frac{269.85-206.51}{160.01}
$$

$$
x_4=0.396
$$

Approximately 39.6% of the refrigerant mass is already vapor when it enters the evaporator. The remaining 60.4% is liquid available for evaporation.

### Completed Thermodynamic State Table

| State | Pressure (bar abs.) | Temperature (°C) | Enthalpy (kJ/kg) | Phase |
|---|---:|---:|---:|---|
| 1 | 3.731 | 5 | 366.52 | Saturated vapor |
| 2s | 13.023 | 50 | 388.59 | Two-phase, x = 0.972 |
| 2 | 13.023 | 53.1 | 395.95 | Superheated vapor |
| 3 | 13.023 | 50 | 269.85 | Saturated liquid |
| 4 | 3.731 | 5 | 269.85 | Two-phase, x = 0.396 |

At state 1:

$$
s_1=1.5987\ \text{kJ/(kg}\cdot\text{K)}
$$

$$
v_1=0.048235\ \text{m}^3/\text{kg}
$$

The ideal discharge state, 2s, is included as a reference for calculating compressor efficiency and is not part of the actual refrigeration cycle.

## System Performance Analysis

### Refrigeration Effect

The cooling provided by each kilogram of refrigerant is:

$$
q_e=h_1-h_4
$$

$$
q_e=366.52-269.85
$$

$$
\boxed{q_e=96.67\ \text{kJ/kg}}
$$

The R-1234yf refrigeration effect is approximately 25.2% lower than that of R-134a.

### Refrigerant Mass Flow Rate

To maintain the required evaporator cooling capacity:

$$
\dot{m}_{yf}=\frac{\dot{Q}_e}{q_e}
$$

$$
\dot{m}_{yf}=\frac{6.50}{96.67}
$$

$$
\boxed{\dot{m}_{yf}=0.06724\ \text{kg/s}}
$$

The reduced refrigeration effect requires a greater quantity of refrigerant to circulate through the system each second.

### Compressor Power

The specific compressor work is:

$$
w_c=h_2-h_1
$$

$$
w_c=395.95-366.52
$$

$$
w_c=29.43\ \text{kJ/kg}
$$

The total compressor power transferred to the refrigerant is:

$$
\dot{W}_c=\dot{m}w_c
$$

$$
\dot{W}_c=0.06724(29.43)
$$

$$
\boxed{\dot{W}_c=1.98\ \text{kW}}
$$

Although R-1234yf requires less compression work per kilogram, the increased mass flow rate results in a higher total power requirement.

### Coefficient of Performance

The coefficient of performance describes the amount of cooling produced per unit of compressor work.

$$
COP_R=\frac{\dot{Q}_e}{\dot{W}_c}
$$

$$
COP_R=\frac{6.50}{1.9789}
$$

$$
\boxed{COP_R=3.29}
$$

### Condenser Heat Rejection

Using the first law of thermodynamics for the complete refrigeration cycle:

$$
\dot{Q}_c=\dot{Q}_e+\dot{W}_c
$$

$$
\dot{Q}_c=6.50+1.9789
$$

$$
\boxed{\dot{Q}_c=8.48\ \text{kW}}
$$

### Compressor Inlet Volumetric Flow Rate

The compressor must accommodate the volume occupied by the refrigerant entering it.

$$
\dot{V}_1=\dot{m}v_1
$$

$$
\dot{V}_1=0.06724(0.048235)
$$

$$
\dot{V}_1=0.003243\ \text{m}^3/\text{s}
$$

Converting to cubic meters per hour:

$$
\boxed{\dot{V}_1=11.68\ \text{m}^3/\text{h}}
$$

## Comparative Performance

The following table compares the original and redesigned refrigeration systems. Percentage changes are calculated relative to the R-134a baseline.

$$
\%\Delta X=
\frac{X_{yf}-X_{134a}}{X_{134a}}\times100
$$

| Performance quantity | R-134a | R-1234yf | Change |
|---|---:|---:|---:|
| Cooling capacity (kW) | 6.50 | 6.50 | 0% |
| Evaporator pressure (bar abs.) | 3.626 | 3.731 | +2.9% |
| Condenser pressure (bar abs.) | 13.189 | 13.023 | -1.3% |
| Compressor pressure ratio | 3.64 | 3.49 | -4.0% |
| Refrigeration effect (kJ/kg) | 129.20 | 96.67 | -25.2% |
| Mass flow rate (kg/s) | 0.05031 | 0.06724 | +33.7% |
| Discharge enthalpy (kJ/kg) | 286.22 | 395.95 | — |
| Specific compressor work (kJ/kg) | 35.55 | 29.43 | -17.2% |
| Compressor power (kW) | 1.79 | 1.98 | +10.6% |
| Cooling COP | 3.63 | 3.29 | -9.5% |
| Condenser heat rejection (kW) | 8.29 | 8.48 | +2.3% |
| Inlet specific volume (m³/kg) | 0.05625 | 0.048235 | -14.2% |
| Inlet volumetric flow (m³/h) | 10.19 | 11.68 | +14.6% |
| Expansion valve outlet quality | 0.329 | 0.396 | +6.7 percentage points |

Absolute enthalpy values are included for completeness but are not directly compared as percentages because the property datasets use different reference states. Enthalpy differences, rather than absolute enthalpies, determine the energy transfer within each cycle.

### Interpretation of the Results

The most significant performance change is the reduction in refrigeration effect. This can be understood by expressing the evaporator heat absorption in terms of the refrigerant quality entering the evaporator:

$$
q_e=(1-x_4)h_{fg}
$$

For R-1234yf:

$$
q_e=(1-0.396)(160.01)
$$

$$
q_e\approx96.67\ \text{kJ/kg}
$$

Two factors contribute to the reduced refrigeration effect:

- R-1234yf has a lower enthalpy of vaporization at the evaporator temperature.
- A larger proportion of the refrigerant flashes into vapor during expansion.

Consequently, each kilogram of R-1234yf absorbs less heat while passing through the evaporator.

The mass flow rate therefore increases by approximately one-third, even though the required cooling capacity remains unchanged.

## Mechanical Component Redesign

### Compressor Displacement

The most important mechanical implication of the refrigerant conversion is the change in required compressor displacement.

A positive-displacement compressor delivers a volumetric flow rate described by:

$$
\dot{V}_1=\eta_v V_d N
$$

where:

- $$\eta_v$$ is the compressor volumetric efficiency.
- $$V_d$$ is the compressor displacement per revolution.
- $$N$$ is the compressor rotational speed.

Assuming the rotational speed and volumetric efficiency remain unchanged:

$$
\frac{V_{d,yf}}{V_{d,134a}}
=
\frac{\dot{V}_{1,yf}}{\dot{V}_{1,134a}}
$$

$$
\frac{V_{d,yf}}{V_{d,134a}}
=
\frac{11.68}{10.19}
$$

$$
\boxed{\frac{V_{d,yf}}{V_{d,134a}}=1.146}
$$

The redesigned compressor requires approximately **14.6% greater displacement** to provide the original cooling capacity at the same rotational speed.

For example, if the original compressor had a displacement of 100 cm³/revolution, the equivalent theoretical displacement for R-1234yf would be:

$$
V_{d,yf}=1.146(100)=114.6\ \text{cm}^3/\text{rev}
$$

This example illustrates the displacement ratio; the actual displacement of the original compressor was not specified.

### Evaluation of the Existing Compressor

To evaluate whether the original compressor could be retained without modification, I considered the cooling capacity available when its inlet volumetric flow remains unchanged.

The original compressor delivers:

$$
\dot{V}_{1,134a}=0.002830\ \text{m}^3/\text{s}
$$

Using the R-1234yf inlet specific volume:

$$
\dot{m}_{yf,existing}
=
\frac{\dot{V}_{1,134a}}{v_{1,yf}}
$$

$$
\dot{m}_{yf,existing}
=
\frac{0.002830}{0.048235}
$$

$$
\dot{m}_{yf,existing}=0.05867\ \text{kg/s}
$$

The resulting cooling capacity would be:

$$
\dot{Q}_{e,existing}
=
\dot{m}_{yf,existing}q_{e,yf}
$$

$$
\dot{Q}_{e,existing}
=
0.05867(96.67)
$$

$$
\boxed{\dot{Q}_{e,existing}=5.67\ \text{kW}}
$$

Compared with the required cooling capacity:

$$
\%\text{ cooling loss}
=
\frac{6.50-5.67}{6.50}\times100
$$

$$
\boxed{\%\text{ cooling loss}\approx12.7\%}
$$

Under the assumptions of this model, replacing the refrigerant without modifying compressor operation would therefore fail to satisfy the original cooling requirement.

Three potential compressor configurations are summarized below.

| Configuration | Relative displacement | Relative speed | Cooling capacity |
|---|---:|---:|---:|
| Original compressor with R-1234yf | 1.000 | 1.000 | 5.67 kW |
| Increased compressor displacement | 1.146 | 1.000 | 6.50 kW |
| Increased compressor speed | 1.000 | 1.146 | 6.50 kW |

Increasing compressor speed is a potential alternative to increasing displacement, but its feasibility depends on the actual compressor operating limits, efficiency, lubrication, and durability.

For the purposes of this redesign, I selected an increase in compressor displacement as the primary design recommendation because it maintains the original rotational speed.

### Expansion Valve

The expansion valve must accommodate the increased refrigerant mass flow while maintaining the required evaporator pressure.

The original pressure difference across the expansion valve is:

$$
\Delta P_{134a}=13.189-3.626
$$

$$
\Delta P_{134a}=9.563\ \text{bar}
$$

For R-1234yf:

$$
\Delta P_{yf}=13.023-3.731
$$

$$
\Delta P_{yf}=9.292\ \text{bar}
$$

The pressure difference decreases by approximately 2.8%, while the required mass flow increases by 33.7%.

This creates a significant change in the required flow characteristics of the expansion valve.

As a result, the existing valve cannot be assumed to provide adequate refrigerant flow simply because the operating pressures are similar. Valve capacity, refrigerant properties, and superheat-control characteristics must be evaluated before determining whether the component can be retained or requires replacement.

### Condenser

The condenser heat-rejection requirement increases from 8.29 kW to 8.48 kW.

$$
\Delta\dot{Q}_c=8.48-8.29
$$

$$
\Delta\dot{Q}_c=0.19\ \text{kW}
$$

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
| High-pressure side | Operate at approximately 13.023 bar absolute |
| Low-pressure side | Operate at approximately 3.731 bar absolute |

The proposed system satisfies the required cooling capacity and operating temperatures within the assumptions of the thermodynamic model.

### Performance Against Design Requirements

| Requirement | Target | Redesigned system | Status |
|---|---:|---:|---|
| Cooling capacity | 6.50 kW | 6.50 kW | Met |
| Evaporator temperature | 5 °C | 5 °C | Met |
| Condenser temperature | 50 °C | 50 °C | Met |
| Compressor efficiency | 75% | 75% | Specified |
| Refrigerant | R-1234yf | R-1234yf | Met |
| Physical component compatibility | Required for implementation | Not evaluated | Further analysis |

## Verification

### First-Law Energy Balance

To verify the thermodynamic calculations, the condenser heat rejection can also be calculated directly from the refrigerant enthalpy change across the condenser.

$$
\dot{Q}_c=\dot{m}(h_2-h_3)
$$

$$
\dot{Q}_c=0.06724(395.95-269.85)
$$

$$
\dot{Q}_c=8.479\ \text{kW}
$$

Using the overall energy balance:

$$
\dot{Q}_c=\dot{Q}_e+\dot{W}_c
$$

$$
\dot{Q}_c=6.50+1.979=8.479\ \text{kW}
$$

Both methods produce the same result within rounding precision.

### Compressor Efficiency Check

Substituting the calculated enthalpies into the compressor efficiency equation:

$$
\eta_c=
\frac{388.59-366.52}{395.95-366.52}
$$

$$
\eta_c=0.750
$$

The calculated discharge state is consistent with the specified compressor isentropic efficiency.

### Comparison with the Carnot Refrigeration Cycle

The maximum theoretical coefficient of performance for a refrigerator operating between the specified temperatures is given by the Carnot refrigeration cycle.

$$
COP_{Carnot}=\frac{T_e}{T_c-T_e}
$$

Temperatures must be expressed in Kelvin:

$$
COP_{Carnot}
=
\frac{278.15}{323.15-278.15}
$$

$$
COP_{Carnot}=6.18
$$

| Refrigeration cycle | COP | Percentage of Carnot COP |
|---|---:|---:|
| Carnot cycle | 6.18 | 100% |
| R-134a cycle | 3.63 | 58.7% |
| R-1234yf cycle | 3.29 | 53.2% |

Both calculated coefficients of performance remain below the theoretical maximum, as expected for cycles involving irreversible compression and throttling processes.

## Recommendations and Next Steps

The analysis demonstrates that maintaining the same cooling capacity after changing refrigerants requires more than preserving the original operating pressures.

The following steps would be necessary to develop the proposed design into a practical automotive refrigeration system.

1. **Evaluate compressor operating characteristics.** A compressor with approximately 15% greater displacement should be investigated. Manufacturer performance maps would be necessary to determine its actual volumetric efficiency and power consumption across the vehicle operating range.

2. **Select an appropriate expansion valve.** The redesigned valve must accommodate approximately 34% greater refrigerant mass flow while maintaining stable evaporator pressure and adequate suction superheat.

3. **Introduce suction superheat.** The ideal compression process terminates within the saturation dome under the specified zero-superheat condition. A practical system should include sufficient suction superheat to reduce the risk of liquid refrigerant entering the compressor.

4. **Evaluate heat-exchanger performance.** The condenser must reject approximately 2.3% more thermal energy. Heat-transfer calculations should be performed to determine whether the original condenser and evaporator can accommodate the changed refrigerant properties.

5. **Perform an operating-condition sensitivity analysis.** Evaporator and condenser temperatures vary with ambient temperature, airflow, vehicle speed, and cabin cooling demand. Evaluating these conditions would provide a more representative understanding of system performance.

6. **Verify component and refrigerant compatibility.** The compressor, lubricant, hoses, seals, and other components must be evaluated for compatibility with R-1234yf before a physical system is constructed or tested.

## Limitations

The project isolates the thermodynamic consequences of refrigerant selection by maintaining fixed evaporator and condenser temperatures and a constant compressor isentropic efficiency.

Actual automotive air-conditioning systems operate under varying thermal loads and environmental conditions. Pressure losses, compressor speed variation, nonzero superheat and subcooling, and refrigerant-specific heat-transfer behavior may significantly affect system performance.

Additionally, the calculated compressor displacement ratio assumes identical volumetric efficiencies for both refrigerants. In practice, this assumption would need to be verified experimentally or through manufacturer performance data.

The resulting design should therefore be interpreted as a preliminary thermodynamic redesign rather than a fully validated automotive refrigeration system.

## Conclusion

The conversion from R-134a to R-1234yf demonstrates how changes in refrigerant properties can influence the mechanical design of a refrigeration system even when its required cooling capacity remains unchanged.

The replacement refrigerant produces approximately 25% less cooling per kilogram, requiring an increase in refrigerant mass flow of approximately 34%. Although its higher vapor density partially offsets this increase, the compressor must still accommodate approximately 15% greater inlet volumetric flow.

The redesigned system requires approximately 1.98 kW of compressor power to provide 6.50 kW of cooling, resulting in a coefficient of performance of 3.29.

The principal design recommendation is to increase compressor displacement and evaluate expansion valve capacity while retaining the original refrigeration cycle architecture. Further analysis of compressor performance, heat exchangers, and refrigerant compatibility would be required before implementing the proposed system.

## References

1. MAE 2210, *Automobile Air-Conditioning System: R-134a Baseline and Conversion to R-1234yf*, course portfolio project description, 2026.

2. R-1234yf saturated and superheated refrigerant property values, as reproduced in the supplied reference project materials.

3. GitHub, Inc., [Basic Writing and Formatting Syntax](https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax).


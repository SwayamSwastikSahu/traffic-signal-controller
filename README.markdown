# Traffic Signal Controller Project

## Project Report

**By Swayam Swastik Sahu**

**Department of Electronics and Communication Engineering**  
**NIST University**  
**Institute Park, Berhampur, Odisha -761008, India**  
**www.nist.edu**

## Overview

This project presents the design and simulation of a digital traffic signal controller using Verilog HDL. The controller manages traffic signals for both a highway and a country road based on vehicle presence. The design was verified using a testbench, which simulated various traffic conditions. The results confirmed that the controller successfully managed traffic signals, transitioning between states in response to vehicle presence. The project demonstrates the application of finite state machines (FSM) in traffic management systems.

## Specifications

The traffic signal controller is designed for the intersection of a main highway and a country road with the following specifications:

- The traffic signal for the main highway has the highest priority because cars are continuously present on the main highway. Thus, the main highway signal remains green by default.
- Occasionally, cars from the country road arrive at the traffic signal. The traffic signal for the country road turns green only long enough to let the cars on the country road go.
- As soon as there are no cars on the country road, the country road traffic signal turns yellow and then red, and the traffic signal on the main highway turns green again.
- A sensor detects cars waiting on the country road. The sensor sends a signal `X` as input to the controller, where `X = 1` if there are cars on the country road; otherwise, `X = 0`.

## System Design

### Block Diagram

The system consists of:

- **Traffic Signal Controller Module**: Manages the state transitions and output signals.
  - **Inputs**:
    - `X`: A signal indicating whether there is a car on the country road (1 means there is a car, 0 means there isn't).
    - `clk`: The clock signal that synchronizes the state changes.
    - `clear`: The input used to reset the controller to its starting state (S0).
  - **Outputs**:
    - `hwy`: A 2-bit output that controls the traffic signal for the highway (GREEN, YELLOW, or RED).
    - `cntry`: A 2-bit output that controls the traffic signal for the country road (GREEN, YELLOW, or RED).

### State Diagram

- **S0**: Highway = Green, Country = Red
- **S1**: Highway = Yellow, Country = Red
- **S2**: Highway = Red, Country = Red
- **S3**: Highway = Red, Country = Green
- **S4**: Highway = Red, Country = Yellow

## Design and Implementation

### Design Code

#### Module Declaration
```verilog
module traffic_sig_controller (
    output reg [1:0] hwy, cntry,
    input X, clk, clear
);
```

#### Code Explanation
- **Outputs**:
  - `hwy`: 2-bit output representing the highway traffic light (GREEN, YELLOW, RED).
  - `cntry`: 2-bit output representing the country road traffic light (GREEN, YELLOW, RED).
- **Inputs**:
  - `X`: Indicates if there is a car on the country road (1 = car present, 0 = no car).
  - `clk`: The clock signal that drives the timing of the controller.
  - `clear`: A reset signal that resets the controller to its initial state.

#### Parameters for Traffic Signals
```verilog
parameter RED = 2'd0;
parameter YELLOW = 2'd1;
parameter GREEN = 2'd2;
```

- Defines the traffic signal states as 2-bit binary values:
  - `RED` = 00
  - `YELLOW` = 01
  - `GREEN` = 10

#### State Parameters
```verilog
parameter S0 = 3'd0;  // Highway = Green, Country = Red
parameter S1 = 3'd1;  // Highway = Yellow, Country = Red
parameter S2 = 3'd2;  // Highway = Red, Country = Red
parameter S3 = 3'd3;  // Highway = Red, Country = Green
parameter S4 = 3'd4;  // Highway = Red, Country = Yellow
```

- Defines the states of the controller as 3-bit values representing different traffic light configurations.

#### State Registers
```verilog
reg [2:0] prest_state;
reg [2:0] next_state;
```

- `prest_state`: A 3-bit register holding the current state of the controller.
- `next_state`: A 3-bit register holding the next state based on the current state and input `X`.

#### State Transitions
```verilog
always @(posedge clk) begin
    if (clear)
        prest_state <= S0;
    else
        prest_state <= next_state;
end
```

- Triggers on the positive edge of the clock.
- If `clear` is active, resets to state `S0`.
- Otherwise, updates `prest_state` to `next_state`.

#### Output Logic
```verilog
always @(prest_state) begin
    case (prest_state)
        S0: begin hwy = GREEN; cntry = RED; end
        S1: begin hwy = YELLOW; cntry = RED; end
        S2: begin hwy = RED; cntry = RED; end
        S3: begin hwy = RED; cntry = GREEN; end
        S4: begin hwy = RED; cntry = YELLOW; end
        default: begin hwy = GREEN; cntry = RED; end
    endcase
end
```

- Sets the `hwy` and `cntry` outputs based on the current state (`prest_state`).
- Default case ensures the controller reverts to `S0` if an undefined state occurs.

#### State Transition Logic
```verilog
always @(prest_state or X) begin
    case (prest_state)
        S0: next_state = X ? S1 : S0;
        S1: next_state = S2;
        S2: next_state = S3;
        S3: next_state = X ? S3 : S4;
        S4: next_state = S0;
        default: next_state = S0;
    endcase
end
```

- Determines the `next_state` based on the current state (`prest_state`) and input `X`.
- **S0**: Transitions to `S1` if `X = 1` (car on country road), else stays in `S0`.
- **S1**: Always transitions to `S2`.
- **S2**: Always transitions to `S3`.
- **S3**: Stays in `S3` if `X = 1`, else transitions to `S4`.
- **S4**: Always transitions to `S0`.
- **Default**: Reverts to `S0` for undefined states.

#### End of Module
```verilog
endmodule
```

## Testbench Code

```verilog
module stimulus;
    wire [1:0] HWY_SIG, CNTRY_SIG;
    reg CAR_ON_CNTRY_RD;
    reg CLK, CLEAR;

    traffic_sig_controller TSC (
        .hwy(HWY_SIG),
        .cntry(CNTRY_SIG),
        .X(CAR_ON_CNTRY_RD),
        .clk(CLK),
        .clear(CLEAR)
    );

    initial begin
        $monitor($time, " HWY Sig = %b Country Sig = %b Car_on_cntry = %b", HWY_SIG, CNTRY_SIG, CAR_ON_CNTRY_RD);
    end

    initial begin
        CLK = 1'b0;
        forever #20 CLK = ~CLK;
    end

    initial begin
        CLEAR = 1'b1;
        #35 CLEAR = 1'b0;
    end

    initial begin
        CAR_ON_CNTRY_RD = 1'b0;
        #200 CAR_ON_CNTRY_RD = 1'b1;
        #100 CAR_ON_CNTRY_RD = 1'b0;
        #100 CAR_ON_CNTRY_RD = 1'b1;
        #100 CAR_ON_CNTRY_RD = 1'b0;
        #100 $stop;
    end
endmodule
```

### Testbench Explanation
- **Module Declaration**: Declares the testbench module named `stimulus`.
- **Signal Declarations**:
  - `HWY_SIG`, `CNTRY_SIG`: 2-bit wires for highway and country road signals.
  - `CAR_ON_CNTRY_RD`: Register simulating the presence of a car on the country road.
  - `CLK`, `CLEAR`: Registers for clock and reset signals.
- **Instantiation**: Connects the traffic signal controller module to the testbench.
- **Monitor Setup**: Continuously displays the values of `HWY_SIG`, `CNTRY_SIG`, and `CAR_ON_CNTRY_RD` with simulation time.
- **Clock Signal**: Toggles `CLK` every 20 time units to create a clock with a period of 40 time units.
- **Clear Signal**: Sets `CLEAR` to `TRUE` initially, then to `FALSE` after 35 time units.
- **Stimulus Application**:
  - Starts with no car (`CAR_ON_CNTRY_RD = 0`).
  - Simulates a car arriving after 200 time units, leaving after 100 time units, and repeats.
  - Stops the simulation after the final stimulus.

## Simulation Summary

- **Initial State**: Highway light is green, country road light is red.
- **With Car Present**: When a car is detected on the country road (`X = 1`), the highway light transitions from green to yellow to red, and the country road light transitions from red to green.
- **Without Car Present**: When no car is detected (`X = 0`), the country road light transitions to yellow then red, and the highway light returns to green.

## Conclusion

The simulation output confirms that the traffic signal controller operates correctly according to the specifications. It cycles through the states based on the presence of a car on the country road and the predefined delays, as implemented in the Verilog code.

**THANK YOU!**
`timescale 1ns/1ps

module digital_controller_tb;
    reg reset, enable, input_a, input_b;
    wire output_y;

    integer i;
    integer errors;

    reg [3:0] test_vectors [0:15];
    reg expected [0:15];

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin
        $dumpfile("digital_controller.vcd");
        $dumpvars(0, digital_controller_tb);

        errors = 0;

        test_vectors[0]  = 4'b0000;
        test_vectors[1]  = 4'b0001;
        test_vectors[2]  = 4'b0010;
        test_vectors[3]  = 4'b0011;
        test_vectors[4]  = 4'b0100;
        test_vectors[5]  = 4'b0101;
        test_vectors[6]  = 4'b0110;
        test_vectors[7]  = 4'b0111;
        test_vectors[8]  = 4'b1000;
        test_vectors[9]  = 4'b1001;
        test_vectors[10] = 4'b1010;
        test_vectors[11] = 4'b1011;
        test_vectors[12] = 4'b1100;
        test_vectors[13] = 4'b1101;
        test_vectors[14] = 4'b1110;
        test_vectors[15] = 4'b1111;

        for (i = 0; i < 16; i = i + 1)
            expected[i] = 1'b0;
        expected[7] = 1'b1;

        $display("======================================");
        $display("SWYNEX TASK 2 - DIGITAL CONTROLLER");
        $display("======================================");

        // Exhaustive test of all 16 binary input combinations.
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = test_vectors[i];
            #10;
            if (output_y !== expected[i]) begin
                $display("FAIL: T%02d vector=%b expected=%b observed=%b",
                         i+1, test_vectors[i], expected[i], output_y);
                errors = errors + 1;
            end else begin
                $display("PASS: T%02d vector=%b output=%b",
                         i+1, test_vectors[i], output_y);
            end
        end

        // Simulation-only unknown/high-impedance propagation checks.
        reset = 1'b0;
        enable = 1'b1;
        input_a = 1'bx;
        input_b = 1'b1;
        #10;
        if (output_y !== 1'bx) begin
            $display("FAIL: X propagation check");
            errors = errors + 1;
        end else $display("PASS: X propagation check");

        input_a = 1'bz;
        #10;
        if (output_y !== 1'bx) begin
            $display("FAIL: Z propagation check");
            errors = errors + 1;
        end else $display("PASS: Z propagation check");

        $display("--------------------------------------");
        if (errors == 0)
            $display("ALL 18 SIMULATION CHECKS PASSED");
        else
            $display("SIMULATION CHECKS FAILED: %0d", errors);
        $display("--------------------------------------");
        #10;
        $finish;
    end
endmodule

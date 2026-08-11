`timescale 1ns/1ps

module todo_list_tb;

    reg clk;
    reg reset;

    reg add_task;
    reg [15:0] task_data;

    reg delete_task;
    reg [2:0] delete_index;

    wire [15:0] task_out;
    wire [2:0] task_count;

    todo_list uut (
        .clk(clk),
        .reset(reset),
        .add_task(add_task),
        .task_data(task_data),
        .delete_task(delete_task),
        .delete_index(delete_index),
        .task_out(task_out),
        .task_count(task_count)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        // Initialize
        clk = 0;
        reset = 1;

        add_task = 0;
        task_data = 0;

        delete_task = 0;
        delete_index = 0;

        // Reset
        #10;
        reset = 0;

        // -------------------------
        // Add Task 1
        // -------------------------
        #10;
        add_task = 1;
        task_data = 16'h0001;

        #10;
        add_task = 0;

        // -------------------------
        // Add Task 2
        // -------------------------
        #10;
        add_task = 1;
        task_data = 16'h0002;

        #10;
        add_task = 0;

        // -------------------------
        // Add Task 3
        // -------------------------
        #10;
        add_task = 1;
        task_data = 16'h0003;

        #10;
        add_task = 0;

        // -------------------------
        // Read Task 2
        // -------------------------
        #10;
        delete_index = 1;

        #5;
        $display("Task count = %d", task_count);
        $display("Task at index 1 = %h", task_out);

        // -------------------------
        // Delete Task 2
        // -------------------------
        #10;
        delete_task = 1;
        delete_index = 1;

        #10;
        delete_task = 0;

        // -------------------------
        // Display result
        // -------------------------
        #10;
        $display("After deletion:");
        $display("Task count = %d", task_count);

        delete_index = 0;
        #5;
        $display("Task 0 = %h", task_out);

        delete_index = 1;
        #5;
        $display("Task 1 = %h", task_out);

        $finish;

    end

endmodule

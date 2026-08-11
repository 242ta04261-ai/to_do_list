`timescale 1ns/1ps

module todo_list #(
    parameter MAX_TASKS = 8,
    parameter TASK_WIDTH = 16
)(
    input  wire                     clk,
    input  wire                     reset,

    // Add a new task
    input  wire                     add_task,
    input  wire [TASK_WIDTH-1:0]    task_data,

    // Delete a task
    input  wire                     delete_task,
    input  wire [2:0]               delete_index,

    // Output
    output reg  [TASK_WIDTH-1:0]    task_out,
    output reg  [2:0]               task_count
);

    reg [TASK_WIDTH-1:0] tasks [0:MAX_TASKS-1];

    integer i;

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            task_count <= 0;
            task_out <= 0;

            for (i = 0; i < MAX_TASKS; i = i + 1) begin
                tasks[i] <= 0;
            end
        end

        else begin

            // Add task
            if (add_task && task_count < MAX_TASKS) begin
                tasks[task_count] <= task_data;
                task_count <= task_count + 1;
            end

            // Delete task
            if (delete_task && delete_index < task_count) begin

                for (i = delete_index; i < MAX_TASKS-1; i = i + 1) begin
                    tasks[i] <= tasks[i+1];
                end

                tasks[MAX_TASKS-1] <= 0;

                if (task_count > 0)
                    task_count <= task_count - 1;
            end
        end
    end

    // Read a task
    always @(*) begin
        if (delete_index < task_count)
            task_out = tasks[delete_index];
        else
            task_out = 0;
    end

endmodule

module NPC_MUX # (
    parameter               WIDTH                   = 32
)(
    input                   [WIDTH-1 : 0]           pc_add4, pc_offset,
    input                   [      0 : 0]           npc_sel,

    output                  [WIDTH-1 : 0]           npc
);

    assign npc = npc_sel ? pc_offset : pc_add4;

endmodule

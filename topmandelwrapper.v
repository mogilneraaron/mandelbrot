`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/29/2025 05:10:45 PM
// Design Name: 
// Module Name: topmandelwrapper
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module topmandelwrapper (
    input  wire clk_100m,     // 100 MHz clock
    input  wire clk_pix,
    input  wire btn_rst_n,    // reset button
    input  wire btn_fire,     // fire button
    input  wire btn_up,       // up button
    input  wire btn_dn,       // down button
    output wire [3:0] led,    // four green LEDs
    output wire  vga_hsync,    // horizontal sync
    output wire  vga_vsync,    // vertical sync
    output wire  [3:0] vga_r,  // 4-bit VGA red
    output wire  [3:0] vga_g,  // 4-bit VGA green
    output wire  [3:0] vga_b   // 4-bit VGA blue
    
    );
    
    top_mandel (
        .clk_100m(clk_100m),
        .btn_rst_n(btn_rst_n),
        .btn_fire(btn_fire),
        .btn_up(btn_up),
        .led(led),
        .vga_hsync(vga_hsync),
        .vga_vsync(vga_vsync),
        .vga_r(vga_r),
        .vga_g(vga_g),
        .vga_b(vga_b)
        );
    
endmodule

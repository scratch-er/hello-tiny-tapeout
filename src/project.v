/*
 * Copyright (c) 2024 Uri Shaked
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_LiuZichen_VgaHelloWorld(
  input  wire [7:0] ui_in,    // Dedicated inputs
  output wire [7:0] uo_out,   // Dedicated outputs
  input  wire [7:0] uio_in,   // IOs: Input path
  output wire [7:0] uio_out,  // IOs: Output path
  output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
  input  wire       ena,      // always 1 when the design is powered, so you can ignore it
  input  wire       clk,      // clock
  input  wire       rst_n     // reset_n - low to reset
);

  // VGA signals
  wire hsync;
  wire vsync;
  wire [1:0] R;
  wire [1:0] G;
  wire [1:0] B;
  wire video_active;
  wire [9:0] pix_x;
  wire [9:0] pix_y;

  // TinyVGA PMOD
  assign uo_out = {hsync, B[0], G[0], R[0], vsync, B[1], G[1], R[1]};

  // Unused outputs assigned to 0.
  assign uio_out = 0;
  assign uio_oe  = 0;

  // Suppress unused signals warning
  wire _unused_ok = &{ena, ui_in, uio_in, pix_x, pix_y};

  reg [9:0] counter;

  hvsync_generator hvsync_gen(
    .clk(clk),
    .reset(~rst_n),
    .hsync(hsync),
    .vsync(vsync),
    .display_on(video_active),
    .hpos(pix_x),
    .vpos(pix_y)
  );

  reg [4:0] tile_x;
  reg [3:0] tile_y;

  always @(posedge clk) begin
    tile_x <= pix_x[9:5];
    tile_y <= pix_y[9:6];
  end

  wire x0 = pix_x[2];
  wire x1 = pix_x[3];
  wire x2 = pix_x[4];
  wire y0 = pix_y[2];
  wire y1 = pix_y[3];
  wire y2 = pix_y[4];
  wire y3 = pix_y[5];

  reg H;
  reg e;
  reg l;
  reg o;
  reg W;
  reg r;
  reg d;
  reg commma;
  reg exclamation;

  always @(posedge clk) begin
  H <= ~x0 & x1 & x2 & ~y0 & ~y1 & y3
  | ~x0 & x1 & x2 & y0 & ~y2
  | ~x0 & x1 & x2 & y1 & ~y2
  | ~x0 & x1 & x2 & y2 & ~y3
  | x0 & ~x1 & ~y0 & ~y1 & y3
  | ~x2 & ~y0 & y1 & y2 & ~y3
  | ~x1 & ~x2 & ~y0 & ~y1 & y2
  | ~x1 & ~y0 & y1 & y2 & ~y3
  | x0 & ~x1 & y0 & ~y2
  | ~x1 & ~x2 & ~y2 & y3
  | ~x1 & ~x2 & y0 & ~y3
  | x0 & ~x1 & y1 & ~y2
  | x0 & ~x1 & y2 & ~y3
  | ~x1 & ~x2 & y1 & ~y3;

  e <= ~x0 & x1 & x2 & y0 & y1 & ~y2 & y3
  | ~x0 & x1 & x2 & y1 & y2 & ~y3
  | x1 & ~x2 & y0 & ~y1 & y2 & ~y3
  | x0 & ~x1 & y0 & y1 & ~y2 & y3
  | ~x1 & x2 & y0 & ~y1 & y2 & ~y3
  | ~x0 & ~y0 & ~y1 & ~y2 & y3
  | x1 & ~x2 & ~y0 & ~y1 & y3
  | x0 & ~x2 & ~y0 & ~y1 & y3
  | x0 & ~x1 & y1 & y2 & ~y3
  | x0 & ~x1 & y0 & y2 & ~y3
  | ~x1 & x2 & ~y0 & ~y1 & y3
  | ~x1 & ~x2 & y1 & y2 & ~y3
  | ~x1 & ~x2 & ~y2 & y3;

  l <= x1 & ~x2 & ~y0 & ~y1 & y2 & y3
  | ~x1 & x2 & ~y0 & ~y1 & y2 & y3
  | x1 & ~x2 & y0 & ~y1 & ~y2 & ~y3
  | x0 & x1 & ~x2 & ~y2 & y3
  | x0 & x1 & ~x2 & y1 & ~y3
  | ~x0 & ~x1 & x2 & ~y2 & y3
  | ~x0 & ~x1 & x2 & y1 & ~y3
  | ~x0 & ~x1 & x2 & y0 & ~y3
  | x0 & x1 & ~x2 & y2 & ~y3
  | ~x0 & ~x1 & x2 & y2 & ~y3;

  o <= ~x0 & x1 & x2 & y1 & y2 & ~y3
  | x1 & ~x2 & y0 & ~y1 & y2 & ~y3
  | x1 & ~x2 & ~y0 & ~y1 & y2 & y3
  | ~x0 & x1 & x2 & ~y2 & y3
  | ~x1 & x2 & y0 & ~y1 & y2 & ~y3
  | ~x1 & x2 & ~y0 & ~y1 & y2 & y3
  | x0 & ~x1 & ~y0 & ~y1 & y3
  | ~x1 & ~x2 & y1 & y2 & ~y3
  | x0 & ~x1 & y1 & y2 & ~y3
  | x0 & ~x1 & y0 & y2 & ~y3
  | ~x1 & ~x2 & ~y2 & y3
  | x0 & ~x1 & ~y2 & y3;

  W <= x0 & ~x1 & ~y0 & ~y1 & y2 & y3
  | ~x0 & x1 & ~y0 & ~y1 & y2 & y3
  | ~x0 & x2 & ~y1 & ~y2 & y3
  | x0 & x1 & ~y1 & ~y2 & y3
  | ~x1 & ~x2 & ~y1 & ~y2 & y3
  | x0 & ~x1 & y1 & ~y2 & y3
  | ~x0 & x1 & y1 & ~y2 & y3
  | x0 & ~x2 & y0 & y2 & ~y3
  | ~x0 & x2 & y0 & y2 & ~y3
  | x0 & ~x2 & y1 & y2 & ~y3
  | ~x0 & x2 & y1 & y2 & ~y3
  | ~y0 & y1 & ~y2 & y3
  | ~x1 & ~x2 & y0 & ~y3
  | x1 & x2 & y0 & ~y3
  | ~x1 & ~x2 & y1 & ~y3
  | x1 & x2 & y1 & ~y3
  | ~x1 & ~x2 & y2 & ~y3
  | x1 & x2 & y2 & ~y3;

  r <= x0 & ~x1 & ~x2 & ~y2 & y3
  | ~x0 & x2 & y0 & ~y1 & y2 & ~y3
  | ~x0 & x1 & ~x2 & ~y2 & y3
  | x0 & ~x2 & y0 & ~y1 & y2 & ~y3
  | x0 & ~x1 & ~x2 & y1 & y2 & ~y3
  | ~x2 & ~y0 & ~y1 & y2 & y3
  | ~x1 & y0 & ~y1 & y2 & ~y3
  | x1 & ~y0 & y1 & y2 & ~y3
  | x1 & x2 & y1 & y2 & ~y3
  | ~x0 & x1 & y1 & y2 & ~y3;

  e <= ~x0 & x1 & x2 & y0 & y1 & ~y2 & y3
  | ~x0 & x1 & x2 & y1 & y2 & ~y3
  | x1 & ~x2 & y0 & ~y1 & y2 & ~y3
  | x0 & ~x1 & y0 & y1 & ~y2 & y3
  | ~x1 & x2 & y0 & ~y1 & y2 & ~y3
  | ~x0 & ~y0 & ~y1 & ~y2 & y3
  | x1 & ~x2 & ~y0 & ~y1 & y3
  | x0 & ~x2 & ~y0 & ~y1 & y3
  | x0 & ~x1 & y1 & y2 & ~y3
  | x0 & ~x1 & y0 & y2 & ~y3
  | ~x1 & x2 & ~y0 & ~y1 & y3
  | ~x1 & ~x2 & y1 & y2 & ~y3
  | ~x1 & ~x2 & ~y2 & y3;

  d <= x0 & ~x2 & ~y0 & ~y1 & y2 & y3
  | x1 & ~x2 & y0 & ~y1 & y2 & ~y3
  | ~x0 & x2 & ~y0 & ~y1 & y2 & y3
  | ~x0 & x1 & x2 & ~y2 & y3
  | x1 & ~y0 & ~y1 & y2 & y3
  | ~x0 & x1 & x2 & y1 & ~y3
  | ~x1 & ~x2 & y1 & y2 & ~y3
  | ~x0 & x2 & y0 & ~y1 & ~y3
  | x0 & ~x1 & x2 & y1 & ~y3
  | x0 & ~x1 & y0 & y2 & ~y3
  | ~x1 & x2 & y0 & ~y1 & ~y3
  | ~x0 & x1 & x2 & y2 & ~y3
  | ~x1 & ~x2 & ~y2 & y3
  | x0 & ~x1 & ~y2 & y3
  | x0 & ~x1 & x2 & y2 & ~y3;

  commma <= ~x0 & ~x1 & x2 & y0 & y1 & ~y2 & y3
  | ~x0 & ~x1 & x2 & ~y0 & ~y1 & y2 & y3
  | x0 & x1 & ~x2 & y0 & y1 & ~y2 & y3
  | x0 & x1 & ~x2 & ~y1 & y2 & y3
  | x1 & ~x2 & y0 & ~y1 & y2 & y3;

  exclamation <= x0 & x1 & ~x2 & ~y0 & ~y1 & y3
  | ~x0 & ~x1 & x2 & ~y0 & ~y1 & y3
  | x0 & x1 & ~x2 & y0 & ~y2
  | ~x0 & ~x1 & x2 & y0 & ~y2
  | x1 & ~x2 & y1 & ~y2 & ~y3
  | ~x1 & x2 & y1 & ~y2 & ~y3
  | x0 & x1 & ~x2 & y2 & ~y3
  | ~x0 & ~x1 & x2 & y2 & ~y3
  | x1 & ~x2 & ~y1 & y2 & ~y3
  | ~x1 & x2 & ~y1 & y2 & ~y3;

end

  wire pixel_active =
    counter[7:4] > 0 && tile_x==1 && tile_y==1 && H ||
    counter[7:4] > 1 && tile_x==2 && tile_y==1 && e ||
    counter[7:4] > 2 && tile_x==3 && tile_y==1 && l ||
    counter[7:4] > 3 && tile_x==4 && tile_y==1 && l ||
    counter[7:4] > 4 && tile_x==5 && tile_y==1 && o ||
    counter[7:4] > 5 && tile_x==6 && tile_y==1 && commma ||
    counter[7:4] > 6 && tile_x==2 && tile_y==2 && W ||
    counter[7:4] > 7 && tile_x==3 && tile_y==2 && o ||
    counter[7:4] > 8 && tile_x==4 && tile_y==2 && r ||
    counter[7:4] > 9 && tile_x==5 && tile_y==2 && l ||
    counter[7:4] > 10 && tile_x==6 && tile_y==2 && d ||
    counter[7:4] > 11 && tile_x==7 && tile_y==2 && exclamation ;

  assign R = video_active && pixel_active ? 2'b01 : 2'b00;
  assign G = video_active && pixel_active ? 2'b11 : 2'b00;
  assign B = video_active && pixel_active ? 2'b01: 2'b00;

  reg vsync_old;

  always @(posedge clk) begin
    if (~rst_n) begin
      vsync_old <= 0;
      counter <= 0;
    end else begin
      vsync_old <= vsync;
      if (vsync && !vsync_old) begin
        counter <= counter + 1;
      end
    end
  end

endmodule

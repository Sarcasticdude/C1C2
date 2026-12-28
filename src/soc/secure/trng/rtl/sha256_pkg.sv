// Copyright FYP project contributors.
// SPDX-License-Identifier: LicenseRef-FYP-Unspecified
// sha256_pkg: Hybrid KMS hardware source.

`timescale 1ns / 1ps
`include "sha256_assert.svh"
// Original RTL implementation of the arithmetic specified in FIPS 180-4.
package sha256_pkg;
  `include "sha256_fsm_types.svh"
  localparam logic [32'sd255:32'sd0] SHA256_IV =
      256'h6a09e667_bb67ae85_3c6ef372_a54ff53a_510e527f_9b05688c_1f83d9ab_5be0cd19;
  function automatic logic [32'sd31:32'sd0] rotr(input logic [32'sd31:32'sd0] x,
                                                 input logic signed [31:0] n);
    logic [32'sd31:32'sd0] function_result;

    function_result = (x >> n) | (x << (32'sd32 - n));
    return function_result;
  endfunction
  function automatic logic [32'sd31:32'sd0] big0(input logic [32'sd31:32'sd0] x);
    logic [32'sd31:32'sd0] function_result;

    function_result = rotr(x, 32'sd2) ^ rotr(x, 32'sd13) ^ rotr(x, 32'sd22);
    return function_result;
  endfunction
  function automatic logic [32'sd31:32'sd0] big1(input logic [32'sd31:32'sd0] x);
    logic [32'sd31:32'sd0] function_result;

    function_result = rotr(x, 32'sd6) ^ rotr(x, 32'sd11) ^ rotr(x, 32'sd25);
    return function_result;
  endfunction
  function automatic logic [32'sd31:32'sd0] small0(input logic [32'sd31:32'sd0] x);
    logic [32'sd31:32'sd0] function_result;

    function_result = rotr(x, 32'sd7) ^ rotr(x, 32'sd18) ^ (x >> 32'sd3);
    return function_result;
  endfunction
  function automatic logic [32'sd31:32'sd0] small1(input logic [32'sd31:32'sd0] x);
    logic [32'sd31:32'sd0] function_result;

    function_result = rotr(x, 32'sd17) ^ rotr(x, 32'sd19) ^ (x >> 32'sd10);
    return function_result;
  endfunction
  function automatic logic [32'sd31:32'sd0] round_k(input logic [32'sd5:32'sd0] n);
    logic [32'sd31:32'sd0] function_result;

    `SHA_ASSERT_I(RoundIndexKnown_A, !$isunknown(n))
    case (n)
      32'sd0:  function_result = 32'h428a2f98;
      32'sd1:  function_result = 32'h71374491;
      32'sd2:  function_result = 32'hb5c0fbcf;
      32'sd3:  function_result = 32'he9b5dba5;
      32'sd4:  function_result = 32'h3956c25b;
      32'sd5:  function_result = 32'h59f111f1;
      32'sd6:  function_result = 32'h923f82a4;
      32'sd7:  function_result = 32'hab1c5ed5;
      32'sd8:  function_result = 32'hd807aa98;
      32'sd9:  function_result = 32'h12835b01;
      32'sd10: function_result = 32'h243185be;
      32'sd11: function_result = 32'h550c7dc3;
      32'sd12: function_result = 32'h72be5d74;
      32'sd13: function_result = 32'h80deb1fe;
      32'sd14: function_result = 32'h9bdc06a7;
      32'sd15: function_result = 32'hc19bf174;
      32'sd16: function_result = 32'he49b69c1;
      32'sd17: function_result = 32'hefbe4786;
      32'sd18: function_result = 32'h0fc19dc6;
      32'sd19: function_result = 32'h240ca1cc;
      32'sd20: function_result = 32'h2de92c6f;
      32'sd21: function_result = 32'h4a7484aa;
      32'sd22: function_result = 32'h5cb0a9dc;
      32'sd23: function_result = 32'h76f988da;
      32'sd24: function_result = 32'h983e5152;
      32'sd25: function_result = 32'ha831c66d;
      32'sd26: function_result = 32'hb00327c8;
      32'sd27: function_result = 32'hbf597fc7;
      32'sd28: function_result = 32'hc6e00bf3;
      32'sd29: function_result = 32'hd5a79147;
      32'sd30: function_result = 32'h06ca6351;
      32'sd31: function_result = 32'h14292967;
      32'sd32: function_result = 32'h27b70a85;
      32'sd33: function_result = 32'h2e1b2138;
      32'sd34: function_result = 32'h4d2c6dfc;
      32'sd35: function_result = 32'h53380d13;
      32'sd36: function_result = 32'h650a7354;
      32'sd37: function_result = 32'h766a0abb;
      32'sd38: function_result = 32'h81c2c92e;
      32'sd39: function_result = 32'h92722c85;
      32'sd40: function_result = 32'ha2bfe8a1;
      32'sd41: function_result = 32'ha81a664b;
      32'sd42: function_result = 32'hc24b8b70;
      32'sd43: function_result = 32'hc76c51a3;
      32'sd44: function_result = 32'hd192e819;
      32'sd45: function_result = 32'hd6990624;
      32'sd46: function_result = 32'hf40e3585;
      32'sd47: function_result = 32'h106aa070;
      32'sd48: function_result = 32'h19a4c116;
      32'sd49: function_result = 32'h1e376c08;
      32'sd50: function_result = 32'h2748774c;
      32'sd51: function_result = 32'h34b0bcb5;
      32'sd52: function_result = 32'h391c0cb3;
      32'sd53: function_result = 32'h4ed8aa4a;
      32'sd54: function_result = 32'h5b9cca4f;
      32'sd55: function_result = 32'h682e6ff3;
      32'sd56: function_result = 32'h748f82ee;
      32'sd57: function_result = 32'h78a5636f;
      32'sd58: function_result = 32'h84c87814;
      32'sd59: function_result = 32'h8cc70208;
      32'sd60: function_result = 32'h90befffa;
      32'sd61: function_result = 32'ha4506ceb;
      32'sd62: function_result = 32'hbef9a3f7;
      32'sd63: function_result = 32'hc67178f2;
      default: function_result = '0;
    endcase
    return function_result;
  endfunction
endpackage

module \$_DLATCH_P_ (input E, input D, output Q);
  LATQX1_9TLVT _TECHMAP_REPLACE_ (.CK(E), .D(D), .Q(Q));
endmodule

module \$_DLATCH_N_ (input E, input D, output Q);
  LATNQX1_9TLVT _TECHMAP_REPLACE_ (.CKN(E), .D(D), .Q(Q));
endmodule

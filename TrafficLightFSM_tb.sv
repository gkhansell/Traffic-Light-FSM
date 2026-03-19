{\rtf1\ansi\ansicpg1254\cocoartf2867
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww33400\viewh20280\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 `timescale 1ns / 1ps\
\
module TrafficLightFSM_tb;\
\
    logic clk;\
    logic reset;\
    logic TAORB;\
    logic [2:0] LA;\
    logic [2:0] LB;\
\
    TrafficLightFSM uut (\
        .clk(clk),\
        .reset(reset),\
        .TAORB(TAORB),\
        .LA(LA),\
        .LB(LB)\
    );\
\
    always #5 clk = ~clk;\
\
    initial begin\
        clk = 0;\
        reset = 1;\
        TAORB = 1;\
        \
        #15 reset = 0;\
        \
        #20 TAORB = 0;\
        \
        #100 TAORB = 1;\
        \
        #100 $finish;\
    end\
\
endmodule}
################################################################################

# This XDC is used only for OOC mode of synthesis, implementation
# This constraints file contains default clock frequencies to be used during
# out-of-context flows such as OOC Synthesis and Hierarchical Designs.
# This constraints file is not used in normal top-down synthesis (default flow
# of Vivado)
################################################################################
create_clock -name terminal_controls_axi_aclk_0 -period 10 [get_ports terminal_controls_axi_aclk_0]
create_clock -name pix_clkIn -period 10 [get_ports pix_clkIn]
create_clock -name pix5_clkIn -period 10 [get_ports pix5_clkIn]

################################################################################
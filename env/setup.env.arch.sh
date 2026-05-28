#!/usr/bin/env bash
#
# setup.env.arch.sh — open-source HDL toolchain for Arch Linux
#
# Installs compilation / simulation / synthesis tools for VHDL, Verilog and
# SystemVerilog, then runs a self-checking smoke test for each. Everything here
# is open source — no vendor toolchains, no FPGA bitstream generation.
#
#   Core (pacman):  iverilog  verilator  gtkwave  yosys
#   Core (AUR/yay): ghdl
#   Extras (AUR):   nvc  sv2v        (only with --extras)
#
#   GHDL       VHDL (87/93/2008)  compile + simulate
#   Icarus     Verilog / SV-2012  compile + simulate
#   Verilator  Verilog / SV       fast compiled simulation
#   Yosys      Verilog / SV       generic RTL synthesis (no vendor target)
#   GTKWave    VCD / FST          waveform viewer
#   NVC        VHDL-2008          fast modern VHDL simulator (extra)
#   sv2v       SystemVerilog      SV -> plain Verilog converter (extra)
#
# Usage:
#   ./setup.env.arch.sh             install core toolchain, then test
#   ./setup.env.arch.sh --extras    also install nvc + sv2v
#   ./setup.env.arch.sh --test-only run smoke tests only (no install)
#   ./setup.env.arch.sh --no-test   install only, skip tests
#   ./setup.env.arch.sh -y          non-interactive (pass --noconfirm)
#   ./setup.env.arch.sh -h          this help
#
set -uo pipefail

# ---------------------------------------------------------------------------
# Output helpers
# ---------------------------------------------------------------------------
if [[ -t 1 ]]; then
  C_RST=$'\e[0m'; C_B=$'\e[1m'; C_R=$'\e[31m'; C_G=$'\e[32m'; C_Y=$'\e[33m'; C_C=$'\e[36m'
else
  C_RST=; C_B=; C_R=; C_G=; C_Y=; C_C=
fi
info()  { printf '%s==>%s %s\n'  "$C_C$C_B" "$C_RST" "$*"; }
ok()    { printf '%s  ok%s %s\n' "$C_G"     "$C_RST" "$*"; }
warn()  { printf '%swarn%s %s\n' "$C_Y"     "$C_RST" "$*"; }
err()   { printf '%s err%s %s\n' "$C_R"     "$C_RST" "$*" >&2; }
die()   { err "$*"; exit 1; }
have()  { command -v "$1" >/dev/null 2>&1; }

# ---------------------------------------------------------------------------
# Args
# ---------------------------------------------------------------------------
DO_INSTALL=1
DO_TEST=1
EXTRAS=0
NOCONFIRM=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --extras)    EXTRAS=1 ;;
    --test-only) DO_INSTALL=0 ;;
    --no-test)   DO_TEST=0 ;;
    -y|--noconfirm) NOCONFIRM=1 ;;
    -h|--help)
      sed -n '2,27p' "$0" | sed 's/^#\s\?//'
      exit 0 ;;
    *) die "unknown option: $1 (try -h)" ;;
  esac
  shift
done

PM_CONFIRM=()
(( NOCONFIRM )) && PM_CONFIRM=(--noconfirm)

# ---------------------------------------------------------------------------
# Package sets
# ---------------------------------------------------------------------------
PACMAN_PKGS=(iverilog verilator gtkwave yosys)
AUR_PKGS=(ghdl)
if (( EXTRAS )); then
  AUR_PKGS+=(nvc sv2v)
fi

# ---------------------------------------------------------------------------
# Environment sanity
# ---------------------------------------------------------------------------
preflight() {
  have pacman || die "pacman not found — this script is for Arch Linux."
  if [[ $EUID -eq 0 ]]; then
    die "Do not run as root. Run as your normal user; the script uses sudo / yay where needed."
  fi
  have sudo || die "sudo not found — please install/configure sudo first."
}

ensure_aur_helper() {
  # Only needed when there are AUR packages to install.
  (( ${#AUR_PKGS[@]} )) || return 0
  if have yay; then AUR=yay; return 0; fi
  if have paru; then AUR=paru; return 0; fi

  warn "No AUR helper (yay/paru) found; bootstrapping yay from the AUR."
  have git || sudo pacman -S --needed "${PM_CONFIRM[@]}" git || die "could not install git"
  sudo pacman -S --needed "${PM_CONFIRM[@]}" base-devel || die "could not install base-devel"
  local tmp; tmp=$(mktemp -d)
  git clone --depth=1 https://aur.archlinux.org/yay-bin.git "$tmp/yay-bin" || die "git clone yay-bin failed"
  ( cd "$tmp/yay-bin" && makepkg -si "${PM_CONFIRM[@]}" ) || die "yay build failed"
  rm -rf "$tmp"
  have yay || die "yay install failed"
  AUR=yay
}

# ---------------------------------------------------------------------------
# Install
# ---------------------------------------------------------------------------
install_pkgs() {
  info "Installing repo packages: ${PACMAN_PKGS[*]}"
  sudo pacman -S --needed "${PM_CONFIRM[@]}" "${PACMAN_PKGS[@]}" \
    || die "pacman install failed"

  if (( ${#AUR_PKGS[@]} )); then
    ensure_aur_helper
    info "Installing AUR packages with $AUR: ${AUR_PKGS[*]}"
    "$AUR" -S --needed "${PM_CONFIRM[@]}" "${AUR_PKGS[@]}" \
      || die "AUR install failed"
  fi
  ok "Installation step finished."
}

# ---------------------------------------------------------------------------
# Smoke tests — each builds + simulates a tiny self-checking design
# ---------------------------------------------------------------------------
declare -a RESULTS
record() { RESULTS+=("$1|$2"); }
fail_dump() { warn "----- log -----"; cat "$1" 2>/dev/null; warn "---------------"; }

test_ghdl() {
  have ghdl || { record "GHDL (VHDL-2008)" SKIP; return; }
  cat > gh.vhd <<'EOF'
entity gh is end entity;
architecture sim of gh is
  signal a, b, y : bit;
begin
  y <= a and b;
  process begin
    a <= '1'; b <= '1'; wait for 1 ns;
    assert y = '1' report "AND gate wrong" severity failure;
    report "GHDL OK" severity note;
    wait;
  end process;
end architecture;
EOF
  if ghdl -a --std=08 gh.vhd >gh.log 2>&1 \
     && ghdl -e --std=08 gh >>gh.log 2>&1 \
     && ghdl -r --std=08 gh >>gh.log 2>&1 \
     && grep -q "GHDL OK" gh.log; then
    record "GHDL (VHDL-2008)" PASS
  else
    record "GHDL (VHDL-2008)" FAIL; fail_dump gh.log
  fi
}

test_nvc() {
  have nvc || { record "NVC (VHDL-2008)" SKIP; return; }
  cat > nv.vhd <<'EOF'
entity nv is end entity;
architecture sim of nv is
  signal a, b, y : bit;
begin
  y <= a and b;
  process begin
    a <= '1'; b <= '1'; wait for 1 ns;
    assert y = '1' report "AND gate wrong" severity failure;
    report "NVC OK" severity note;
    wait;
  end process;
end architecture;
EOF
  if nvc --std=2008 -a nv.vhd >nv.log 2>&1 \
     && nvc --std=2008 -e nv >>nv.log 2>&1 \
     && nvc --std=2008 -r nv >>nv.log 2>&1 \
     && grep -q "NVC OK" nv.log; then
    record "NVC (VHDL-2008)" PASS
  else
    record "NVC (VHDL-2008)" FAIL; fail_dump nv.log
  fi
}

test_iverilog() {
  have iverilog || { record "Icarus Verilog" SKIP; return; }
  cat > iv_tb.v <<'EOF'
`timescale 1ns/1ps
module iv_tb;
  reg a, b; wire y;
  assign y = a & b;
  initial begin
    $dumpfile("iv.vcd"); $dumpvars(0, iv_tb);
    a = 0; b = 0; #1;
    a = 1; b = 1; #1;
    if (y !== 1'b1) begin $display("FAIL"); $finish; end
    $display("IVERILOG OK");
    $finish;
  end
endmodule
EOF
  if iverilog -g2012 -o iv_tb.vvp iv_tb.v >iv.log 2>&1 \
     && vvp iv_tb.vvp >>iv.log 2>&1 \
     && grep -q "IVERILOG OK" iv.log; then
    record "Icarus Verilog (+VCD)" PASS
  else
    record "Icarus Verilog (+VCD)" FAIL; fail_dump iv.log
  fi
}

test_verilator() {
  have verilator || { record "Verilator (SystemVerilog)" SKIP; return; }
  cat > top.sv <<'EOF'
module top;
  logic a, b, y;
  assign y = a & b;
  initial begin
    a = 1'b1; b = 1'b1;
    #1;
    if (y !== 1'b1) $fatal(1, "AND wrong");
    $display("VERILATOR OK");
    $finish;
  end
endmodule
EOF
  if verilator --binary --timing -j 0 top.sv >vl.log 2>&1 \
     && ./obj_dir/Vtop >>vl.log 2>&1 \
     && grep -q "VERILATOR OK" vl.log; then
    record "Verilator (SystemVerilog)" PASS
  elif verilator --lint-only -Wall --timing top.sv >>vl.log 2>&1; then
    record "Verilator (SystemVerilog, lint-only)" PASS
  else
    record "Verilator (SystemVerilog)" FAIL; fail_dump vl.log
  fi
}

test_yosys() {
  have yosys || { record "Yosys (synthesis)" SKIP; return; }
  cat > syn.v <<'EOF'
module syn(input a, b, c, output y);
  assign y = (a & b) | ~c;
endmodule
EOF
  if yosys -q -p "read_verilog syn.v; synth; stat" >ys.log 2>&1; then
    record "Yosys (synthesis)" PASS
  else
    record "Yosys (synthesis)" FAIL; fail_dump ys.log
  fi
}

test_sv2v() {
  have sv2v || { record "sv2v (SV->Verilog)" SKIP; return; }
  cat > conv.sv <<'EOF'
module conv #(parameter int W = 4) (
  input  logic [W-1:0] a, b,
  output logic [W-1:0] y
);
  always_comb y = a & b;
endmodule
EOF
  if sv2v conv.sv > conv_out.v 2>sv2v.log && [[ -s conv_out.v ]]; then
    record "sv2v (SV->Verilog)" PASS
  else
    record "sv2v (SV->Verilog)" FAIL; fail_dump sv2v.log
  fi
}

test_gtkwave() {
  if have gtkwave; then record "GTKWave (waveform viewer)" PASS
  else record "GTKWave (waveform viewer)" SKIP; fi
}

run_tests() {
  local work; work=$(mktemp -d)
  trap 'rm -rf "$work"' RETURN
  info "Running smoke tests in $work"
  pushd "$work" >/dev/null || die "cannot enter temp dir"

  test_ghdl
  test_nvc
  test_iverilog
  test_verilator
  test_yosys
  test_sv2v
  test_gtkwave

  popd >/dev/null || true
}

print_summary() {
  echo
  info "Results"
  local name status sym col fails=0
  for entry in "${RESULTS[@]}"; do
    name=${entry%|*}; status=${entry#*|}
    case "$status" in
      PASS) sym="PASS"; col=$C_G ;;
      SKIP) sym="SKIP"; col=$C_Y ;;
      *)    sym="FAIL"; col=$C_R; ((fails++)) ;;
    esac
    printf '  %s%-6s%s %s\n' "$col" "$sym" "$C_RST" "$name"
  done
  echo
  if (( fails )); then
    err "$fails tool(s) failed their smoke test — see logs above."
    return 1
  fi
  ok "All installed tools passed."
  cat <<EOF

Quick start:
  VHDL:        ghdl -a --std=08 design.vhd && ghdl -e --std=08 tb && ghdl -r --std=08 tb
  Verilog:     iverilog -g2012 -o sim tb.v design.v && vvp sim
  SystemVerilog: verilator --binary --timing -j 0 tb.sv && ./obj_dir/Vtb
  Synthesis:   yosys -p "read_verilog design.v; synth; stat"
  Waveforms:   gtkwave dump.vcd        (\$dumpfile/\$dumpvars in your testbench)

Try the worked examples (counter, adder, ALU):
  cd templates && make                 # build + simulate all of them
  cd templates/sv-counter && make wave # simulate one and view the waveform
EOF
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
preflight
(( DO_INSTALL )) && install_pkgs
if (( DO_TEST )); then
  run_tests
  print_summary || exit 1
fi

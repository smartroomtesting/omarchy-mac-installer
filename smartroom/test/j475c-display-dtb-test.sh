#!/bin/bash
# Offline unit tests for image-builder/builder/j475c_display_dtb.py.
set -euo pipefail

here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
check=$here/../../image-builder/builder/j475c_display_dtb.py
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# dtc 1.7 (Ubuntu 24.04) prints a string list as one string with \0.
# dtc 1.8 (the image build) prints separate quotes. The checker reads the
# 1.8 form. This stand-in only rewrites the 1.7 spelling.
mkdir -p "$work/bin"
cat >"$work/bin/dtc" <<'EOF'
#!/bin/bash
real=/usr/bin/dtc
fmt=""
prev=""
for a in "$@"; do
  if [[ $prev == -O ]]; then fmt=$a; fi
  prev=$a
done
if [[ $fmt == dts ]]; then
  "$real" "$@" | python3 -c '
import re, sys
text = sys.stdin.read()
def split_nul(m):
    inner = m.group(1)
    if "\\0" not in inner:
        return m.group(0)
    return ", ".join(f"\"{p}\"" for p in inner.split("\\0"))
sys.stdout.write(re.sub(r"\"((?:[^\"\\]|\\.)*)\"", split_nul, text))
'
else
  exec "$real" "$@"
fi
EOF
chmod +x "$work/bin/dtc"
export PATH="$work/bin:$PATH"

cat >"$work/base.dts" <<'DTS'
/dts-v1/;

/ {
	aliases {
		dcpext0 = "/soc/dcp@289c00000";
		dcpext1 = "/soc/dcp@315c00000";
		dcpext2 = "/soc/dcp@48dc00000";
		dcpext3 = "/soc/dcp@50dc00000";
	};

	clk_dispext2: clock-dispext2 {
		compatible = "fixed-clock";
		#clock-cells = <0>;
		clock-frequency = <0>;
		clock-output-names = "clk_dispext2";
	};

	clk_dispext3: clock-dispext3 {
		compatible = "fixed-clock";
		#clock-cells = <0>;
		clock-frequency = <0>;
		clock-output-names = "clk_dispext3";
	};

	display: display-subsystem {
		compatible = "apple,display-subsystem";
		iommus = <&dispext0_dart 0 0x100 0 0x10 0>,
			 <&dispext1_dart 0 0x100 0 0x10 0>,
			 <&dispext2_dart 0>,
			 <&dispext3_dart 0>;
	};

	soc {
		#address-cells = <2>;
		#size-cells = <2>;

		dispext0_dart: iommu@289304000 { reg = <0x02 0x89304000 0x00 0x4000>; #iommu-cells = <5>; status = "okay"; };
		dispext1_dart: iommu@315304000 { reg = <0x03 0x15304000 0x00 0x4000>; #iommu-cells = <5>; status = "okay"; };
		disp0_dart: iommu@389304000 { reg = <0x03 0x89304000 0x00 0x4000>; #iommu-cells = <5>; status = "disabled"; };
		dispext2_dart: iommu@48d304000 { reg = <0x04 0x8d304000 0x00 0x4000>; #iommu-cells = <1>; apple,dma-range = <0x100 0 0x10 0>; status = "okay"; };
		dcpext2_dart: iommu@48d30c000 { reg = <0x04 0x8d30c000 0x00 0x4000>; #iommu-cells = <1>; apple,dma-range = <0x100 0 0x10 0>; status = "okay"; };
		dispext3_dart: iommu@50d304000 { reg = <0x05 0x0d304000 0x00 0x4000>; #iommu-cells = <1>; apple,dma-range = <0x100 0 0x10 0>; status = "okay"; };
		dcpext3_dart: iommu@50d30c000 { reg = <0x05 0x0d30c000 0x00 0x4000>; #iommu-cells = <1>; apple,dma-range = <0x100 0 0x10 0>; status = "okay"; };

		dcpext_power_south: display-power@28e680000 { compatible = "apple,t6020-display-power", "apple,t8103-display-power"; reg = <0x02 0x8e680000 0x00 0x8000>; reg-names = "ps"; };

		dcpext2_mbox: mbox@48dc08000 { reg = <0x04 0x8dc08000 0x00 0x4000>; power-domains = <1>; resets = <1>; status = "okay"; };
		dcpext3_mbox: mbox@50dc08000 { reg = <0x05 0x0dc08000 0x00 0x4000>; power-domains = <1>; resets = <1>; status = "okay"; };
		m2_dcpext2_mbox: mailbox@48dc08000 { reg = <0x04 0x8dc08000 0x00 0x4000>; status = "disabled"; };

		dcp@289c00000 { reg = <0x02 0x89c00000 0x00 0x4000>; status = "okay"; };

		dcp@315c00000 {
			reg = <0x03 0x15c00000 0x00 0x4000>;
			status = "okay";
			typec-routes {
				#address-cells = <1>;
				#size-cells = <0>;
				route@0 { reg = <0>; mode-switch; port { dcpext1_typec0: endpoint { remote-endpoint = <&typec0_dcp>; }; }; };
				route@1 { reg = <1>; mode-switch; port { dcpext1_typec1: endpoint { remote-endpoint = <&typec1_dcp>; }; }; };
				route@2 { reg = <2>; mode-switch; port { dcpext1_typec2: endpoint { remote-endpoint = <&typec2_dcp>; }; }; };
				route@3 { reg = <3>; mode-switch; port { dcpext1_typec3: endpoint { remote-endpoint = <&typec3_dcp>; }; }; };
			};
		};

		dcp@48dc00000 {
			reg = <0x04 0x8dc00000 0x00 0x4000>;
			status = "okay";
			apple,connector-type = "USB-C";
			apple,dcp-index = <3>;
			apple,typec-mux-indices = <4 4 4 4>;
			apple,typec-dptx-phys = <0 1 2 3>;
			phy-names = "typec0", "typec1", "typec2", "typec3";
			mux-control-names = "typec0", "typec1", "typec2", "typec3";
			clocks = <&clk_dispext2>;
			apple,display-power = <&dcpext_power_south>;
			apple,bw-scratch = <1>;
			apple,iomfb-surfaces = <1 1 0 1>;
			resets = <1>;
			mboxes = <&dcpext2_mbox>;
			iommus = <&dcpext2_dart 5>;
			typec-routes {
				#address-cells = <1>;
				#size-cells = <0>;
				route@0 { reg = <0>; mode-switch; port { dcpext2_typec0: endpoint { remote-endpoint = <&typec0_dcpext2>; }; }; };
				route@1 { reg = <1>; mode-switch; port { dcpext2_typec1: endpoint { remote-endpoint = <&typec1_dcpext2>; }; }; };
				route@2 { reg = <2>; mode-switch; port { dcpext2_typec2: endpoint { remote-endpoint = <&typec2_dcpext2>; }; }; };
				route@3 { reg = <3>; mode-switch; port { dcpext2_typec3: endpoint { remote-endpoint = <&typec3_dcpext2>; }; }; };
			};
		};

		dcp@50dc00000 {
			reg = <0x05 0x0dc00000 0x00 0x4000>;
			status = "okay";
			apple,connector-type = "USB-C";
			apple,dcp-index = <4>;
			apple,typec-mux-indices = <6 6 6 6>;
			apple,typec-dptx-phys = <0 1 2 3>;
			phy-names = "typec0", "typec1", "typec2", "typec3";
			mux-control-names = "typec0", "typec1", "typec2", "typec3";
			clocks = <&clk_dispext3>;
			apple,display-power = <&dcpext_power_south>;
			apple,bw-scratch = <1>;
			apple,iomfb-surfaces = <1 1 0 1>;
			resets = <1>;
			mboxes = <&dcpext3_mbox>;
			iommus = <&dcpext3_dart 5>;
			typec-routes {
				#address-cells = <1>;
				#size-cells = <0>;
				route@0 { reg = <0>; mode-switch; port { dcpext3_typec0: endpoint { remote-endpoint = <&typec0_dcpext3>; }; }; };
				route@1 { reg = <1>; mode-switch; port { dcpext3_typec1: endpoint { remote-endpoint = <&typec1_dcpext3>; }; }; };
				route@2 { reg = <2>; mode-switch; port { dcpext3_typec2: endpoint { remote-endpoint = <&typec2_dcpext3>; }; }; };
				route@3 { reg = <3>; mode-switch; port { dcpext3_typec3: endpoint { remote-endpoint = <&typec3_dcpext3>; }; }; };
			};
		};

		i2c {
			#address-cells = <1>;
			#size-cells = <0>;
			usb-pd@38 { reg = <0x38>; connector { compatible = "usb-c-connector"; ports { #address-cells = <1>; #size-cells = <0>; port@3 { #address-cells = <1>; #size-cells = <0>; reg = <3>; typec0_dcp: endpoint@0 { reg = <0>; remote-endpoint = <&dcpext1_typec0>; }; typec0_dcpext2: endpoint@2 { reg = <2>; remote-endpoint = <&dcpext2_typec0>; }; typec0_dcpext3: endpoint@3 { reg = <3>; remote-endpoint = <&dcpext3_typec0>; }; }; }; }; };
			usb-pd@3f { reg = <0x3f>; connector { compatible = "usb-c-connector"; ports { #address-cells = <1>; #size-cells = <0>; port@3 { #address-cells = <1>; #size-cells = <0>; reg = <3>; typec1_dcp: endpoint@0 { reg = <0>; remote-endpoint = <&dcpext1_typec1>; }; typec1_dcpext2: endpoint@2 { reg = <2>; remote-endpoint = <&dcpext2_typec1>; }; typec1_dcpext3: endpoint@3 { reg = <3>; remote-endpoint = <&dcpext3_typec1>; }; }; }; }; };
			usb-pd@3b { reg = <0x3b>; connector { compatible = "usb-c-connector"; ports { #address-cells = <1>; #size-cells = <0>; port@3 { #address-cells = <1>; #size-cells = <0>; reg = <3>; typec2_dcp: endpoint@0 { reg = <0>; remote-endpoint = <&dcpext1_typec2>; }; typec2_dcpext2: endpoint@2 { reg = <2>; remote-endpoint = <&dcpext2_typec2>; }; typec2_dcpext3: endpoint@3 { reg = <3>; remote-endpoint = <&dcpext3_typec2>; }; }; }; }; };
			usb-pd@3c { reg = <0x3c>; connector { compatible = "usb-c-connector"; ports { #address-cells = <1>; #size-cells = <0>; port@3 { #address-cells = <1>; #size-cells = <0>; reg = <3>; typec3_dcp: endpoint@0 { reg = <0>; remote-endpoint = <&dcpext1_typec3>; }; typec3_dcpext2: endpoint@2 { reg = <2>; remote-endpoint = <&dcpext2_typec3>; }; typec3_dcpext3: endpoint@3 { reg = <3>; remote-endpoint = <&dcpext3_typec3>; }; }; }; }; };
		};
	};
};
DTS

compile_check() {
  local name=$1
  dtc -q -I dts -O dtb -o "$work/$name.dtb" "$work/$name.dts"
}

compile_check base
python3 "$check" "$work/base.dtb" >/dev/null
echo "ok - valid j475c multi-display DTB passes"

# 1. status = "disabled" on dcpext2 is rejected.
sed '/dcp@48dc00000/,/};/ s/status = "okay";/status = "disabled";/' "$work/base.dts" >"$work/disabled.dts"
compile_check disabled
! python3 "$check" "$work/disabled.dtb" >/dev/null 2>&1 || { echo "accepted status=disabled dcpext2" >&2; exit 1; }
echo "ok - status=disabled on dcpext2 is rejected"

# 2. Missing apple,display-power is rejected.
sed '/dcp@48dc00000/,/};/ {/apple,display-power/d;}' "$work/base.dts" >"$work/nopower.dts"
compile_check nopower
! python3 "$check" "$work/nopower.dtb" >/dev/null 2>&1 || { echo "accepted missing apple,display-power" >&2; exit 1; }
echo "ok - missing apple,display-power is rejected"

# 3. dcpext2 pointing to a disabled mailbox is rejected (both disabled mbox@ and wrong mailbox@).
sed '/dcpext2_mbox:/ s/status = "okay";/status = "disabled";/' "$work/base.dts" >"$work/disabledmbox.dts"
compile_check disabledmbox
if out=$(python3 "$check" "$work/disabledmbox.dtb" 2>&1); then
  echo "accepted disabled dcpext2_mbox" >&2; exit 1
fi
grep -q '/soc/mbox@48dc08000: status must be okay' <<<"$out" || { echo "unexpected error: $out" >&2; exit 1; }
sed 's/mboxes = <&dcpext2_mbox>;/mboxes = <\&m2_dcpext2_mbox>;/' "$work/base.dts" >"$work/badmbox.dts"
compile_check badmbox
! python3 "$check" "$work/badmbox.dtb" >/dev/null 2>&1 || { echo "accepted dcpext2 pointing to disabled mailbox" >&2; exit 1; }
echo "ok - dcpext2 pointing to a disabled mailbox is rejected"

# 4. Missing dcpext3 alias is rejected.
grep -v 'dcpext3 = ' "$work/base.dts" >"$work/noalias.dts"
compile_check noalias
! python3 "$check" "$work/noalias.dtb" >/dev/null 2>&1 || { echo "accepted missing dcpext3 alias" >&2; exit 1; }
echo "ok - missing dcpext3 alias is rejected"

# 5. Missing apple,dma-range on a DART is rejected.
sed 's/apple,dma-range = <0x100 0 0x10 0>; //' "$work/base.dts" >"$work/nodma.dts"
compile_check nodma
! python3 "$check" "$work/nodma.dtb" >/dev/null 2>&1 || { echo "accepted DART without apple,dma-range" >&2; exit 1; }
echo "ok - missing apple,dma-range on DART is rejected"

# 6. Missing route@3 on dcpext2/3 (only 3 ports wired) is rejected.
sed -E \
  's/typec3_dcpext2: endpoint@2 \{[^}]*\}; //; s/typec3_dcpext3: endpoint@3 \{[^}]*\}; //; /dcpext2_typec3|dcpext3_typec3/d' \
  "$work/base.dts" >"$work/threeports.dts"
compile_check threeports
! python3 "$check" "$work/threeports.dtb" >/dev/null 2>&1 || { echo "accepted 3-port wiring" >&2; exit 1; }
echo "ok - missing 4th rear USB-C route is rejected"

# 7. Swapped route index on one port@3 is rejected.
sed -e 's/<&dcpext2_typec0>/<\&dcpext2_typec1_tmp>/' \
    -e 's/<&dcpext2_typec1>/<\&dcpext2_typec0>/' \
    -e 's/<&dcpext2_typec1_tmp>/<\&dcpext2_typec1>/' \
    -e 's/<&typec0_dcpext2>/<\&typec1_dcpext2_tmp>/' \
    -e 's/<&typec1_dcpext2>/<\&typec0_dcpext2>/' \
    -e 's/<&typec1_dcpext2_tmp>/<\&typec1_dcpext2>/' \
    "$work/base.dts" >"$work/swapped.dts"
compile_check swapped
! python3 "$check" "$work/swapped.dtb" >/dev/null 2>&1 || { echo "accepted swapped route index" >&2; exit 1; }
echo "ok - swapped typec route index across ports is rejected"

# 8. Internal panel disp0_dart in /display-subsystem iommus is rejected.
sed 's/<&dispext0_dart 0 0x100 0 0x10 0>,/<\&disp0_dart 0 0x100 0 0x10 0>, <\&dispext0_dart 0 0x100 0 0x10 0>,/' "$work/base.dts" >"$work/withdisp0.dts"
compile_check withdisp0
if out=$(python3 "$check" "$work/withdisp0.dtb" 2>&1); then
  echo "accepted disp0_dart in /display-subsystem" >&2; exit 1
fi
grep -q 'disp0_dart' <<<"$out" || { echo "expected disp0_dart error, got: $out" >&2; exit 1; }
echo "ok - internal panel disp0_dart in /display-subsystem is rejected"

echo "PASS j475c-display-dtb"

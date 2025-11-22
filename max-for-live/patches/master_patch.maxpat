<?xml version="1.0" encoding="UTF-8"?>
<maxpatcher>
	<object class="newobj" name="plugin~" id="obj-1" fontname="Arial" fontsize="12" fontface="plain" bgcolor="255 255 255" textcolor="0 0 0" bordercolor="0 0 0" outletcount="2" inletcount="2">
		<patching_rect left="20" top="20" width="100" height="30"/>
		<parameter name="gain" initial="0.0" type="float" />
		<parameter name="bypass" initial="0.0" type="int" />
	</object>
	<object class="newobj" name="ezdac~" id="obj-2" fontname="Arial" fontsize="12" fontface="plain" bgcolor="255 255 255" textcolor="0 0 0" bordercolor="0 0 0" inletcount="2">
		<patching_rect left="20" top="70" width="100" height="30"/>
	</object>
	<object class="newobj" name="fft~" id="obj-3" fontname="Arial" fontsize="12" fontface="plain" bgcolor="255 255 255" textcolor="0 0 0" bordercolor="0 0 0" outletcount="2" inletcount="1">
		<patching_rect left="20" top="120" width="100" height="30"/>
		<parameter name="fftsize" initial="4096" type="int" />
	</object>
	<object class="newobj" name="cartopol~" id="obj-4" fontname="Arial" fontsize="12" fontface="plain" bgcolor="255 255 255" textcolor="0 0 0" bordercolor="0 0 0" outletcount="2" inletcount="2">
		<patching_rect left="20" top="170" width="100" height="30"/>
	</object>
	<object class="newobj" name="send" id="obj-5" fontname="Arial" fontsize="12" fontface="plain" bgcolor="255 255 255" textcolor="0 0 0" bordercolor="0 0 0" inletcount="1">
		<patching_rect left="20" top="220" width="100" height="30"/>
		<parameter name="varname" initial="eqi_master_commands" type="symbol" />
	</object>
	<object class="newobj" name="live.dial" id="obj-6" fontname="Arial" fontsize="12" fontface="plain" bgcolor="255 255 255" textcolor="0 0 0" bordercolor="0 0 0" outletcount="1" inletcount="1">
		<patching_rect left="150" top="20" width="60" height="60"/>
		<parameter name="varname" initial="target_lufs" type="symbol" />
		<parameter name="parameter_enable" initial="1" type="int" />
		<parameter name="parameter_initial_enable" initial="1" type="int" />
		<parameter name="parameter_initial" initial="-14.0" type="float" />
		<parameter name="parameter_min" initial="-20.0" type="float" />
		<parameter name="parameter_max" initial="-6.0" type="float" />
		<parameter name="type" initial="1" type="int" />
	</object>
	<object class="newobj" name="live.text" id="obj-7" fontname="Arial" fontsize="12" fontface="plain" bgcolor="255 255 255" textcolor="0 0 0" bordercolor="0 0 0">
		<patching_rect left="150" top="90" width="100" height="20"/>
		<parameter name="text" initial="Target LUFS" type="symbol" />
	</object>
	<object class="newobj" name="live.number~" id="obj-8" fontname="Arial" fontsize="12" fontface="plain" bgcolor="255 255 255" textcolor="0 0 0" bordercolor="0 0 0" outletcount="1" inletcount="1">
		<patching_rect left="150" top="120" width="100" height="30"/>
		<parameter name="varname" initial="current_lufs" type="symbol" />
	</object>
	<object class="newobj" name="expr" id="obj-9" fontname="Arial" fontsize="12" fontface="plain" bgcolor="255 255 255" textcolor="0 0 0" bordercolor="0 0 0" outletcount="1" inletcount="2">
		<patching_rect left="150" top="170" width="100" height="30"/>
		<parameter name="expr" initial="$f1 - $f2" type="symbol" />
	</object>
	<object class="newobj" name="pack" id="obj-10" fontname="Arial" fontsize="12" fontface="plain" bgcolor="255 255 255" textcolor="0 0 0" bordercolor="0 0 0" outletcount="1" inletcount="2">
		<patching_rect left="150" top="220" width="100" height="30"/>
		<parameter name="args" initial="group_id float" type="list" />
	</object>
	<link src="obj-1" srcoutlet="0" dst="obj-2" dstinlet="0"/>
	<link src="obj-1" srcoutlet="0" dst="obj-3" dstinlet="0"/>
	<link src="obj-3" srcoutlet="0" dst="obj-4" dstinlet="0"/>
	<link src="obj-3" srcoutlet="1" dst="obj-4" dstinlet="1"/>
	<link src="obj-6" srcoutlet="0" dst="obj-9" dstinlet="0"/>
	<link src="obj-8" srcoutlet="0" dst="obj-9" dstinlet="1"/>
	<link src="obj-9" srcoutlet="0" dst="obj-10" dstinlet="1"/>
	<link src="obj-10" srcoutlet="0" dst="obj-5" dstinlet="0"/>
	<dependency name="max" version="8.0" />
	<dependency name="msp" version="2.0" />
	<dependency name="live" version="10.0" />
</maxpatcher>


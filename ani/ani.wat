
(module

(global $:slty			(import "wasmstr" "slty") i32)
(global $:spark			(import "wasmstr" "spark") i32)
(global $:walking		(import "wasmstr" "walking") i32)
(global $:maju			(import "wasmstr" "maju") i32)
(global $:brake			(import "wasmstr" "brake") i32)
(global $:c0fight0		(import "wasmstr" "c0fight0") i32)
(global $:c0fight1		(import "wasmstr" "c0fight1") i32)
(global $:spark_shing	(import "wasmstr" "spark shing") i32)
(global $:enco0			(import "wasmstr" "enco0") i32)
(global $:enco1			(import "wasmstr" "enco1") i32)
(global $:cam			(import "wasmstr" "cam") i32)
(global $:world			(import "wasmstr" "world") i32)

;;(global $:	(import "wasmstr" "") i32)

(global $bund_empty	(import "wasmbunddict" "bund_empty") (mut externref))
(global $bund0		(import "wasmbunddict" "bund0") (mut externref))
(global $bund_spark	(import "wasmbunddict" "bund_spark") (mut externref))

;;timearr
(global $t (mut f32) f32.const 0)
(global $dt (mut f32) f32.const 0)
(global $env_t (mut f32) f32.const 0)
(global $env_dt (mut f32) f32.const 0)

;;
(global $spark0start (mut f32) f32.const 7320)
(global $spark0end (mut f32) f32.const 7335)


(memory $mem0 (export "mem0") 1)

(func $edituni (export "edituni")
	
	;;parameter byteofs, susunan sama dengan wgsl uniform struct
	(param $cam i32)
;;info0
	(param $mesharm_slty_offset i32)
	(param $mesharm_slty_size i32)
	(param $mesharm_spark_offset i32)
	(param $mesharm_spark_size i32)
;;info1
	(param $misc0 i32) ;;impactframe,unused,unused,unused,
(param $pad1_1 i32)
	(param $mesharm_world_offset i32)
	(param $mesharm_world_size i32)
;;info2
	(param $ws i32) ;;warna sinar
	(param $wb i32) ;;warna bayangan
(param $pad2_2 i32)
(param $pad2_3 i32)
	
	(param $time i32)
	
	
	;;edit timearr
	local.get $time i32.const 0 i32.add f32.load $mem0 global.set $t
	local.get $time i32.const 4 i32.add f32.load $mem0 global.set $dt
	local.get $time i32.const 8 i32.add f32.load $mem0 global.set $env_t
	local.get $time i32.const 12 i32.add f32.load $mem0 global.set $env_dt
	
	
	;;edit ws
	local.get $ws i32.const 0 i32.add i32.const 255 i32.store8 $mem0
	local.get $ws i32.const 1 i32.add i32.const 255 i32.store8 $mem0
	local.get $ws i32.const 2 i32.add i32.const 255 i32.store8 $mem0
	local.get $ws i32.const 3 i32.add i32.const 255 i32.store8 $mem0
	;;edit wb
	local.get $wb i32.const 0 i32.add i32.const 0 i32.store8 $mem0
	local.get $wb i32.const 1 i32.add i32.const 0 i32.store8 $mem0
	local.get $wb i32.const 2 i32.add i32.const 0 i32.store8 $mem0
	local.get $wb i32.const 3 i32.add i32.const 255 i32.store8 $mem0
	;;ws wb weight
		local.get $ws
		local.get $wb
	call $edit_wswb
	
	
	;;edit impact frame, di byte0
	local.get $misc0 ;;byteofs
		global.get $spark0start
		global.get $env_t
	f32.le
		global.get $env_t
		global.get $spark0end
	f32.le
	i32.and
	if (result i32)
			global.get $env_t
			global.get $spark0start
		f32.sub
	i32.trunc_f32_s
	else i32.const 0 end
	i32.store8 $mem0
	
	
)

(func $edit_wswb
	(param $ws i32) ;;warna sinar
	(param $wb i32) ;;warna bayangan
	
	
		global.get $spark0start
		global.get $env_t
	f32.le
		global.get $env_t
		global.get $spark0end
	f32.le
	i32.and
	if
	
	;;edit ws
	local.get $ws i32.const 3 i32.add i32.const 255 i32.store8 $mem0
	;;edit wb
	local.get $wb i32.const 3 i32.add i32.const 255 i32.store8 $mem0
	
	else
	
	;;edit ws
	local.get $ws i32.const 3 i32.add i32.const 22 i32.store8 $mem0
	;;edit wb
	local.get $wb i32.const 3 i32.add i32.const 88 i32.store8 $mem0
	
	end
	
)

	(func $setanivec7i
		(param $offset i32)
		(param $show i32)
		(param $slot i32)
		(param $bone i32)
		(param $time f32)
		(param $mesh i32)
		(param $index i32)
		(param $attr i32)
		(result i32) ;;offset
		
		
		i32.const 0 local.get $offset i32.add
		local.get $show
		i32.store $mem0

		i32.const 4 local.get $offset i32.add
		local.get $slot
		i32.store $mem0

		i32.const 8 local.get $offset i32.add
		local.get $bone
		i32.store $mem0

		i32.const 12 local.get $offset i32.add
		local.get $time
		f32.store $mem0

		i32.const 16 local.get $offset i32.add
		local.get $mesh
		i32.store $mem0

		i32.const 20 local.get $offset i32.add
		local.get $index
		i32.store $mem0

		i32.const 24 local.get $offset i32.add
		local.get $attr
		i32.store $mem0
		
		
		local.get $offset
		i32.const 28 ;; 7*4
		i32.add ;;offset baru
	)

	(func $anivecstriparr (export "anivecstriparr")
		(result i32)
		
		
		
		
		;;show -->> 1 = proses, 0 = skip
		;;slot -->> action slot
		;;bone -->> bone ani
		;;time -->> frame time dalam ani
		;;mesh -->> target mesh
		;;index -->> target instance
		;;attr -->> target attribute
		
		
		
		i32.const 0 ;;offset
		
		
		
		i32.const 28 ;; 7*4
		i32.div_s ;;jumlah strips
	)

	(func $setanimat3i
		(param $offset i32)
		(param $show i32)
		(param $slot i32)
		(param $time f32)
		(result i32) ;;offset
		
		
		i32.const 0 local.get $offset i32.add
		local.get $show
		i32.store $mem0

		i32.const 4 local.get $offset i32.add
		local.get $slot
		i32.store $mem0

		i32.const 8 local.get $offset i32.add
		local.get $time
		f32.store $mem0
		
		
		local.get $offset
		i32.const 12 ;; 3*4
		i32.add ;;offset baru
	)

	(func $setanimat4i
		(param $offset i32)
		(param $show i32)
		(param $strip i32)
		(param $mesh i32)
		(param $index i32)
		(result i32) ;;offset
		
		
		i32.const 0 local.get $offset i32.add
		local.get $show
		i32.store $mem0

		i32.const 4 local.get $offset i32.add
		local.get $strip
		i32.store $mem0

		i32.const 8 local.get $offset i32.add
		local.get $mesh
		i32.store $mem0

		i32.const 12 local.get $offset i32.add
		local.get $index
		i32.store $mem0
		
		
		local.get $offset
		i32.const 16 ;; 4*4
		i32.add ;;offset baru
	)

	(func $animatstriparr (export "animatstriparr")
		(result i32)
		
		
		
		
		;;show -->> 1 = proses, 0 = skip
		;;slot -->> action slot
		;;time -->> frame time dalam ani
		
		
		
		i32.const 0 ;;offset
		
;; [[ STRIP ]] -=+-=+-=+-=+-=+-=+-=+-=+-=+-=+-=+-=+-=+-=+

;; 0 ============================== walking
	call $t_walking ;;show
	global.get $:walking ;;slot
		global.get $env_t
		f32.const 1000
	call $mod ;;time
	call $setanimat3i
	
;; 1 ============================== maju
	i32.const 1 ;;show
	global.get $:maju ;;slot
	global.get $env_t ;;time
	call $setanimat3i
	
;; 2 ============================== brake
	call $t_brake ;;show
	global.get $:brake ;;slot
	global.get $env_t ;;time
	call $setanimat3i
	
;; 3 ============================== c0fight0
	call $t_c0fight0 ;;show
	global.get $:c0fight0 ;;slot
	global.get $env_t ;;time
	call $setanimat3i
	
;; 4 ============================== c0fight1
	i32.const 1 ;;show
	global.get $:c0fight1 ;;slot
	global.get $env_t ;;time
	call $setanimat3i
	
;; 5 ============================== spark shing
	i32.const 1 ;;show
	global.get $:spark_shing ;;slot
	global.get $env_t ;;time
	call $setanimat3i
	
;; 6 ============================== cam
	i32.const 1 ;;show
	global.get $:cam ;;slot
	global.get $env_t ;;time
	call $setanimat3i
	
;; 7 ============================== world
	i32.const 1 ;;show
	global.get $:world ;;slot
	global.get $env_t ;;time
	call $setanimat3i
	
(;========
--------;)
		
		
		
		
		i32.const 12 ;; 3*4
		i32.div_s ;;jumlah strips
	)

	(func $animattargetarr (export "animattargetarr")
		(result i32)
		
		
		
		
		;;show -->> 1 = proses, 0 = skip
		;;strip -->> strip index
		;;mesh -->> target mesh
		;;index -->> target instance
		
		
		i32.const 0 ;;offset
		
;; [[ TARGET ]] -=+-=+-=+-=+-=+-=+-=+-=+-=+-=+-=+-=+-=+-=+

;; ============================== slty|0
	call $t_walking ;;show
	i32.const 0 ;;strip = walking
	global.get $:slty ;;mesh
	i32.const 0 ;;index
	call $setanimat4i
	
;; ============================== slty|0
	call $t_brake ;;show
	i32.const 2 ;;strip = brake
	global.get $:slty ;;mesh
	i32.const 0 ;;index
	call $setanimat4i
	
;; ============================== slty|0
	call $t_c0fight0 ;;show
	i32.const 3 ;;strip = c0fight0
	global.get $:slty ;;mesh
	i32.const 0 ;;index
	call $setanimat4i
	
;; ============================== slty|0
	i32.const 1 ;;show
	i32.const 1 ;;strip = maju
	global.get $:slty ;;mesh
	i32.const 0 ;;index
	call $setanimat4i
	
;; ============================== slty|1
	i32.const 1 ;;show
	i32.const 4 ;;strip = c0fight1
	global.get $:slty ;;mesh
	i32.const 1 ;;index
	call $setanimat4i
	
;; ============================== spark|0
	i32.const 1 ;;show
	i32.const 5 ;;strip = spark shing
	global.get $:spark ;;mesh
	i32.const 0 ;;index
	call $setanimat4i
	
;; ============================== world|0
	i32.const 1 ;;show
	i32.const 6 ;;strip = cam
	global.get $:world ;;mesh
	i32.const 0 ;;index
	call $setanimat4i
	
;; ============================== world|0
	call $t_camroot ;;show
	i32.const 1 ;;strip = maju
	global.get $:world ;;mesh
	i32.const 0 ;;index
	call $setanimat4i
	
;; ============================== world|0
	i32.const 1 ;;show
	i32.const 7 ;;strip = world
	global.get $:world ;;mesh
	i32.const 0 ;;index
	call $setanimat4i
		
		
		
		
		i32.const 16 ;; 4*4
		i32.div_s ;;jumlah target
	)

;;			[[[ func list ]]]			===

(func $t_walking
(result i32)
;;			f32.const 5000
;;			global.get $env_t
;;		f32.le
			global.get $env_t
			f32.const 5250
		f32.le
;;	i32.and
)

(func $t_brake
(result i32)
			f32.const 5250
			global.get $env_t
		f32.le
			global.get $env_t
			f32.const 6250
		f32.le
	i32.and
)

(func $t_c0fight0
(result i32)
			f32.const 6250
			global.get $env_t
		f32.le
;;			global.get $env_t
;;			f32.const 0
;;		f32.le
;;	i32.and
)

(func $t_camroot
(result i32)
;;			f32.const 5000
;;			global.get $env_t
;;		f32.le
			global.get $env_t
			f32.const 2222
		f32.le
;;	i32.and
)

(func $bundarr (export "bundarr")
	(result
		;;externref
		externref
		externref
	)


	
	
	;;global.get $bund_empty
	global.get $bund0
	global.get $bund_spark
)

	(func $anienco (export "anienco")
		(result i32)
		
			f32.const 7326
			global.get $env_t
		f32.le
			global.get $env_t
			f32.const 7332
		f32.le
		i32.and
		if (result i32)
			global.get $:enco1 ;;impact frame
		else
			global.get $:enco0
		end
	)

(;










;)

;; floored modulo: a - floor(a / b) * b
(func $mod
  (param $a f32)
  (param $b f32)
  (result f32)

  local.get $a

  ;; compute floor(a / b) * b
  local.get $a
  local.get $b
  f32.div
  f32.floor
  local.get $b
  f32.mul

  ;; subtract from a
  f32.sub
)

)

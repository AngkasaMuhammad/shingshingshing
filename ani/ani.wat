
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
(global $:cam			(import "wasmstr" "cam") i32)

;;(global $:	(import "wasmstr" "") i32)

(global $bund_empty	(import "wasmbunddict" "bund_empty") (mut externref))
(global $bund0		(import "wasmbunddict" "bund0") (mut externref))
(global $bund_spark	(import "wasmbunddict" "bund_spark") (mut externref))

;;timearr
(global $t (mut i32) i32.const 0)
(global $dt (mut i32) i32.const 0)
(global $env_t (mut i32) i32.const 0)
(global $env_dt (mut i32) i32.const 0)

(memory $mem0 (export "mem0") 1)

(func $updtimearr (export "updtimearr")
	(param $t i32)
	(param $dt i32)
	(param $env_t i32)
	(param $env_dt i32)
	
	local.get $t
	global.set $t
	local.get $dt
	global.set $dt
	local.get $env_t
	global.set $env_t
	local.get $env_dt
	global.set $env_dt
)

	(func $setanivec7i
		(param $offset i32)
		(param $show i32)
		(param $slot i32)
		(param $bone i32)
		(param $time i32)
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
		i32.store $mem0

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
		(param $time i32)
		(result i32) ;;offset
		
		
		i32.const 0 local.get $offset i32.add
		local.get $show
		i32.store $mem0

		i32.const 4 local.get $offset i32.add
		local.get $slot
		i32.store $mem0

		i32.const 8 local.get $offset i32.add
		local.get $time
		i32.store $mem0
		
		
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
		i32.const 1000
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
	
;; ============================== cam|0
	i32.const 1 ;;show
	i32.const 6 ;;strip = cam
	global.get $:cam ;;mesh
	i32.const 0 ;;index
	call $setanimat4i
		
		
		
		
		i32.const 16 ;; 4*4
		i32.div_s ;;jumlah target
	)

;;			[[[ func list ]]]			===

(func $t_walking (result i32)
;;			i32.const 5000
;;			global.get $env_t
;;		i32.le_s
			global.get $env_t
			i32.const 5250
		i32.le_s
;;	i32.and
)

(func $t_brake (result i32)
			i32.const 5250
			global.get $env_t
		i32.le_s
			global.get $env_t
			i32.const 6250
		i32.le_s
	i32.and
)

(func $t_c0fight0 (result i32)
			i32.const 6250
			global.get $env_t
		i32.le_s
;;			global.get $env_t
;;			i32.const 0
;;		i32.le_s
;;	i32.and
)

(func $bundarr (export "bundarr")
	(result
		externref
		externref
		externref
	)


	
	
	global.get $bund_empty
	global.get $bund0
	global.get $bund_spark ;;sampe sini, pake timing
)

	(func $anienco (export "anienco")
		(result i32)
		
		global.get $:enco0
	)

(;










;)

;;florred modulo ((a % b) + b) % b
(func $mod
	(param $a i32)
	(param $b i32)
	(result i32)



  ;; compute a % b
  local.get $a
  local.get $b
  i32.rem_s

  ;; add b
  local.get $b
  i32.add

  ;; compute % b again
  local.get $b
  i32.rem_s
)

)

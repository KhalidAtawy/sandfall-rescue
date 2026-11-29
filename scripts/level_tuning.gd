## Difficulty tuning on top of the generated levels (levels_data.gd).
## Keys are level numbers (1-100); each value replaces those fields of the level.
## Set from the balance check (main.gd --balance): see tools/balance/README.md.
extends RefCounted

const TUNE := {
	3: {"moves": 14, "collect": [28, 28, 28, 28]},
	7: {"moves": 15, "collect": [31, 31, 31, 31]},
	13: {"moves": 15, "collect": [33, 33, 33, 33]},
	17: {"moves": 16, "collect": [36, 36, 36, 36]},
	23: {"moves": 15, "collect": [38, 38, 38, 38]},
	27: {"moves": 16, "collect": [41, 41, 41, 41]},
	33: {"moves": 16, "collect": [43, 43, 43, 43]},
	37: {"moves": 17, "collect": [46, 46, 46, 46]},
	43: {"moves": 17, "collect": [48, 48, 48, 48]},
	47: {"moves": 18, "collect": [51, 51, 51, 51]},
	51: {"push": 56},
	53: {"moves": 17, "collect": [53, 53, 53, 53]},
	57: {"moves": 18, "collect": [56, 56, 56, 56]},
	60: {"push": 46},
	62: {"moves": 28},
	63: {"moves": 18, "collect": [58, 58, 58, 58]},
	66: {"moves": 22},
	67: {"moves": 19, "collect": [61, 61, 61, 61]},
	72: {"moves": 25},
	73: {"moves": 19, "collect": [63, 63, 63, 63]},
	77: {"moves": 20, "collect": [66, 66, 66, 66]},
	79: {"moves": 23},
	80: {"moves": 26},
	83: {"moves": 19, "collect": [68, 68, 68, 68]},
	84: {"moves": 30},
	87: {"moves": 20, "collect": [71, 71, 71, 71]},
	89: {"moves": 24},
	93: {"moves": 20, "collect": [73, 73, 73, 73]},
	94: {"moves": 32},
	97: {"moves": 21, "collect": [76, 76, 76, 76]},
	98: {"trap_time": 72},
	99: {"push": 60},
}

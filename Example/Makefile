# makefile organizzato seguendo le indicazioni a https://stackoverflow.com/a/30602701

SRC_DIR := src
OBJ_DIR := obj
BIN_DIR := bin
INCLUDE_DIR := include

OBJ_DBG_DIR := $(OBJ_DIR)/debug
OBJ_RLS_DIR := $(OBJ_DIR)/release

BIN_DBG_DIR := $(BIN_DIR)/debug
BIN_RLS_DIR := $(BIN_DIR)/release

OUT_NAME := example
OUT_DBG := $(BIN_DBG_DIR)/$(OUT_NAME)_debug
OUT_RLS := $(BIN_RLS_DIR)/$(OUT_NAME)_release

LIB_DIR := lib

MAP_REDUCE_DIR         := $(LIB_DIR)/MapReduce
MAP_REDUCE_BIN_DIR     := $(MAP_REDUCE_DIR)/bin
MAP_REDUCE_INCLUDE_DIR := $(MAP_REDUCE_DIR)/include

MAP_REDUCE_DBG_DIR := $(MAP_REDUCE_BIN_DIR)/debug
MAP_REDUCE_RLS_DIR := $(MAP_REDUCE_BIN_DIR)/release

MAP_REDUCE_NAME := map_reduce
MAP_REDUCE_DBG := $(MAP_REDUCE_NAME)_debug.a
MAP_REDUCE_RLS := $(MAP_REDUCE_NAME)_release.a

SRC := $(wildcard $(SRC_DIR)/*.c)
OBJ_DBG := $(SRC:$(SRC_DIR)/%.c=$(OBJ_DBG_DIR)/%.o)
OBJ_RLS := $(SRC:$(SRC_DIR)/%.c=$(OBJ_RLS_DIR)/%.o)

# -I is a preprocessor flag, not a compiler flag
CPPFLAGS := -I$(INCLUDE_DIR) -I$(MAP_REDUCE_INCLUDE_DIR) -MMD -MP 
CFLAGS   := -Wall -pedantic    # some warnings about bad code
LDFLAGS  :=                 # -L is a linker flag
LDLIBS   :=                 # Left empty if no libs are needed

CFLAGS_DBG := -g  $(CFLAGS)
CFLAGS_RLS := -O3 $(CFLAGS)

LDFLAGS_DBG := $(LDFLAGS) -L$(MAP_REDUCE_DBG_DIR)
LDFLAGS_RLS := $(LDFLAGS) -L$(MAP_REDUCE_RLS_DIR)

LDLIBS_DBG := $(LDLIBS) -l:$(MAP_REDUCE_DBG)
LDLIBS_RLS := $(LDLIBS) -l:$(MAP_REDUCE_RLS)

.PHONY: all
all: $(OUT_DBG) | $(OUT_RLS) 

$(OUT_DBG): $(OBJ_DBG) | $(BIN_DBG_DIR)
	$(CC) $(LDFLAGS_DBG) $^ $(LDLIBS_DBG) -o $@

$(OUT_RLS): $(OBJ_RLS) | $(BIN_RLS_DIR)
	$(CC) $(LDFLAGS_RLS) $^ $(LDLIBS_RLS) -o $@

$(OBJ_DBG_DIR)/%.o: $(SRC_DIR)/%.c | $(OBJ_DBG_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS_DBG) -c $< -o $@

$(OBJ_RLS_DIR)/%.o: $(SRC_DIR)/%.c | $(OBJ_RLS_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS_RLS) -c $< -o $@

$(BIN_DBG_DIR) $(BIN_RLS_DIR) $(OBJ_DBG_DIR) $(OBJ_RLS_DIR):
	mkdir -p $@

.PHONY: clean
clean:
	@$(RM) -rv $(BIN_DIR) $(OBJ_DIR) # The @ disables the echoing of the command
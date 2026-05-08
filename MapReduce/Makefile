# makefile organizzato seguendo le indicazioni a https://stackoverflow.com/a/30602701

SRC_DIR := src
OBJ_DIR := obj
BIN_DIR := bin
INCLUDE_DIR := include

OBJ_DBG_DIR := $(OBJ_DIR)/debug
OBJ_RLS_DIR := $(OBJ_DIR)/release

BIN_DBG_DIR := $(BIN_DIR)/debug
BIN_RLS_DIR := $(BIN_DIR)/release

OUT_NAME := map_reduce
OUT_DBG := $(BIN_DBG_DIR)/$(OUT_NAME)_debug.a
OUT_RLS := $(BIN_RLS_DIR)/$(OUT_NAME)_release.a

SRC := $(wildcard $(SRC_DIR)/*.c)
OBJ_DBG := $(SRC:$(SRC_DIR)/%.c=$(OBJ_DBG_DIR)/%.o)
OBJ_RLS := $(SRC:$(SRC_DIR)/%.c=$(OBJ_RLS_DIR)/%.o)

CPPFLAGS := -I$(INCLUDE_DIR) -MMD -MP  # -I is a preprocessor flag, not a compiler flag
CFLAGS   := -Wall -pedantic            # some warnings about bad code
LDFLAGS  := -L                         # -L is a linker flag
LDLIBS   := -lm                        # Left empty if no libs are needed

CFLAGS_DBG := -g  $(CFLAGS)
CFLAGS_RLS := -O3 $(CFLAGS)

.PHONY: all
all: $(OUT_DBG) | $(OUT_RLS) 

$(OUT_DBG): $(OBJ_DBG) | $(BIN_DBG_DIR)
	ar rcs $(OUT_DBG) $(OBJ_DBG)

$(OUT_RLS): $(OBJ_RLS) | $(BIN_RLS_DIR)
	ar rcs $(OUT_RLS) $(OBJ_RLS)

$(OBJ_DBG_DIR)/%.o: $(SRC_DIR)/%.c | $(OBJ_DBG_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS_DBG) -c $< -o $@

$(OBJ_RLS_DIR)/%.o: $(SRC_DIR)/%.c | $(OBJ_RLS_DIR)
	$(CC) $(CPPFLAGS) $(CFLAGS_RLS) -c $< -o $@

$(BIN_DBG_DIR) $(BIN_RLS_DIR) $(OBJ_DBG_DIR) $(OBJ_RLS_DIR):
	mkdir -p $@

.PHONY: clean
clean:
	@$(RM) -rv $(BIN_DIR) $(OBJ_DIR) # The @ disables the echoing of the command
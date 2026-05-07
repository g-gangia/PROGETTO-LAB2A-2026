LIB_DIR = ./MapReduce
LIB_OUT = $(LIB_DIR)/bin/map_reduce.a
APP_DIR = ./Example/bin
APP_OUT = $(APP_DIR)/example

# The "all" rule depends on the executable
all: $(APP_OUT)

# Rule 1: How to build the executable
# It depends on the actual library file being present
$(APP_OUT): $(LIB_OUT)
	$(MAKE) -C $(APP_DIR)

# Rule 2: How to build the library
# This calls the sub-Makefile in the lib directory
$(LIB_OUT):
	$(MAKE) -C $(LIB_DIR)

clean:
	$(MAKE) -C $(LIB_DIR) clean
	$(MAKE) -C $(APP_DIR) clean
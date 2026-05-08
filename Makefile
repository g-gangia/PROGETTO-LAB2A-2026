LIB_DIR := ./MapReduce
APP_DIR := ./Example

LIB_CPY_DIR := $(APP_DIR)/lib/MapReduce

.PHONY: all
all: $(LIB_CPY_DIR)
	$(MAKE) -C $(LIB_DIR)
	cp -r $(LIB_DIR)/bin     $(LIB_CPY_DIR)/
	cp -r $(LIB_DIR)/include $(LIB_CPY_DIR)/
	$(MAKE) -C $(APP_DIR)

$(LIB_CPY_DIR):
	mkdir -p $@

clean:
	$(MAKE) -C $(LIB_DIR) clean
	$(MAKE) -C $(APP_DIR) clean
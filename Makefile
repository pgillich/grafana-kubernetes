OPENRESTY_IMG_VER ?= 1.31.9.1-2-noble
OPENRESTY_IMG_PATH ?= pgillich
OPENRESTY_IMG ?= ${OPENRESTY_IMG_PATH}/openresty:${OPENRESTY_IMG_VER}

openresty:
	docker build \
		--build-arg OPENRESTY_IMG_VER=${OPENRESTY_IMG_VER} \
		--tag ${OPENRESTY_IMG} \
		openresty
.PHONY: openresty

openresty-push:
	docker image push \
		${OPENRESTY_IMG}
.PHONY: openresty-push

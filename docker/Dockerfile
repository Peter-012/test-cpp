FROM ubuntu:noble-20251013 AS base

# General Packages
RUN apt-get update && apt-get install -y \
	curl

# C++ Build Tools
RUN apt-get update && apt-get install -y \
	g++ \
	cmake \
	ninja-build \
	git

# Setup Python
RUN curl -LsSf https://astral.sh/uv/install.sh | sh
RUN ln -s /root/.local/bin/uv /usr/bin/uv

#################### prod ##########################

FROM base AS prod
WORKDIR /app
COPY . .

#################### dev ##########################

FROM base AS dev
WORKDIR /app

# C++ Debug Tools
RUN apt-get update && apt-get install -y \
	gdb \
	valgrind \
	clang-tidy \
	clang-format

# perf - C++ Debug Tools
RUN apt-get install -y linux-tools-generic
RUN rm /usr/bin/perf
RUN ln -s /usr/lib/linux-tools/6.8.0-88-generic/perf /usr/bin/perf

COPY . .

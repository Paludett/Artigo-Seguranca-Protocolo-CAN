FROM ubuntu:22.04

RUN apt update && apt install -y \
    can-utils \
    build-essential \
    iproute2 \
    kmod \
    git \
    libsdl2-dev \
    libsdl2-image-dev \ 
    libgl1-mesa-dri \
    python3 \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

RUN pip3 install python-can

WORKDIR /workspace

RUN git clone https://github.com/zombieCraig/ICSim.git /opt/icsim \
    && cd /opt/icsim \
    && make

RUN printf '#!/bin/bash\ncd /opt/icsim && exec ./icsim -s "${ICSIM_SEED:-1787513317}" "$@"\n' > /usr/local/bin/icsim \
    && printf '#!/bin/bash\ncd /opt/icsim && exec ./controls -s "${ICSIM_SEED:-1787513317}" "$@"\n' > /usr/local/bin/controls \
    && chmod +x /usr/local/bin/icsim /usr/local/bin/controls

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["bash"]

FROM docker.io/rust:bookworm
RUN cargo install --locked typst-cli typstyle
COPY scripts/install-fonts.sh /tmp/install-fonts.sh
RUN chmod +x /tmp/install-fonts.sh \
    && /tmp/install-fonts.sh \
    && rm -f /tmp/install-fonts.sh
#
# Builder image
#
FROM golang:latest AS build
ENV GOBIN=/build
RUN go install fortio.org/fortio@latest
RUN go install github.com/fullstorydev/grpcurl/cmd/grpcurl@latest

#
# Published image
#
FROM bcap/base:latest AS publish

# Network + process + IO tools from official Arch repos
# Note: Alpine 'python-httpie' -> Arch 'httpie'
RUN sudo pacman -S --noconfirm nmap
RUN sudo pacman -S --noconfirm tcpdump
RUN sudo pacman -S --noconfirm wireshark-cli
RUN sudo pacman -S --noconfirm iperf
RUN sudo pacman -S --noconfirm iperf3
RUN sudo pacman -S --noconfirm openbsd-netcat
RUN sudo pacman -S --noconfirm socat
RUN sudo pacman -S --noconfirm ngrep
RUN sudo pacman -S --noconfirm mtr
RUN sudo pacman -S --noconfirm traceroute
RUN sudo pacman -S --noconfirm bind
RUN sudo pacman -S --noconfirm iproute2
RUN sudo pacman -S --noconfirm iputils
RUN sudo pacman -S --noconfirm ethtool
RUN sudo pacman -S --noconfirm iptables
RUN sudo pacman -S --noconfirm nftables
RUN sudo pacman -S --noconfirm conntrack-tools
RUN sudo pacman -S --noconfirm strace
RUN sudo pacman -S --noconfirm ltrace
RUN sudo pacman -S --noconfirm lsof
RUN sudo pacman -S --noconfirm pv
RUN sudo pacman -S --noconfirm parallel
RUN sudo pacman -S --noconfirm zstd
RUN sudo pacman -S --noconfirm bpftrace
RUN sudo pacman -S --noconfirm bcc
RUN sudo pacman -S --noconfirm httpie
RUN sudo pacman -S --noconfirm python-scapy
RUN sudo pacman -S --noconfirm aws-cli
RUN sudo pacman -S --noconfirm openssl

RUN sudo pacman -Scc --noconfirm

COPY --from=build /build/fortio /usr/local/bin/
COPY --from=build /build/grpcurl /usr/local/bin/

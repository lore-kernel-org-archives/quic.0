Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120373;
	b=w4g/rEwOhb6L6PFkG8qoULhL+3A+UpoFkRmA1YaPnXXSGRsnGa6o1incgxs2TptdQSpS
	 2cIvwjDIUGiyTBCzJ/W9AfqJxXfqgyRgy+Y+f3gwXS2vh+c2KJENuDEsKwNRxrPgWLN3O
	 Enwd26Pu/yKNUPIcy9QfCThCgEAfXPK+al8P23IA0jT2OyFRJgPWMruxD3UeuGqb/CMSe
	 INobRAfjVva9s/mDnBC4vbf3tgH8wEmLr1xApLx4ITm8NU9bkTk9izVyRCZ7LtguqIhgI
	 0I4DqfPhCjZyU97N3UpLl6OwToLUgEBPjYmx2sl74zr2qukD1otokuimkXfIdBI9LHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2eKbUjbPF3spRzkO7N1czkN9vmfBZnQ1kEdjN0TeBjY=;
	b=rWr1qHwCP9jY4oXAWal9k4OM1JHEUKg83ZxeHbH03MYxz5bzPeFsj+a/4UD7YHFi7M3F
	 LqhnM9vR+ddEh89PP/SsF5saByI/mrcpWdhDNZp+biX7EJutzCPy6ibeFPl+eYwy3hbD+
	 aTeFzDoowXPLo2xjugRfh4kjfPYepR/CHmZF10DgHxiSg47IwLgFCIhk1l9m76yh1IGA7
	 P+ZnpoBmwOp9RpHmCQFkR+68Z641QCEcZOjXwAEfhrw4vbeKYe2BE78QVrufAxS9t0Zc8
	 eWU+4Bj2KrUSkaxa2Y7mDR/F5TViqLTIt/UGg1D6SxM0WVA5zK4GRz4PA025fz8V6bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yzxl15Rd;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460A0606A336
	for <quic@lists.linux.dev>; Sun, 13 Dec 2026 00:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460A0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yzxl15Rd
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94b098d8ce5so14622985a.3
        for <quic@lists.linux.dev>; Sat, 12 Dec 2026 16:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120372; x=1797725172; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2eKbUjbPF3spRzkO7N1czkN9vmfBZnQ1kEdjN0TeBjY=;
        b=Yzxl15RdhmFAO/74npQ85PuX3MqCDHJuufcGWaz66UkfBVRYAlPVTcgQXmQDIVT8gY
         JmDPXV8TKYcVVRADQXxrnauBTsbFoM9Oy8x08vSH+GQnLsmEpEcoLqNJzO2PWEXDEYcy
         nLWO8HV1FaeowPe3B93QYVArzmwxverBTZOyWt9g5ZH/j7vL/8WkNUB2M2eRO8QNz/Ze
         r9sVLskqrAEN3A6Xe20c8xrZbrAFMghTNsQ0/OIQTLA+wjt2+jvEl37tAUuGxf2jPvdX
         kPoNNK2OxPSXgcvanxKb9Kqovn7Mf3rsqkvkpLd6/YQbnJw7YTdOL+y6uCibQRnT6aDn
         6q0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120372; x=1797725172;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2eKbUjbPF3spRzkO7N1czkN9vmfBZnQ1kEdjN0TeBjY=;
        b=OEJMxEZe/S5n+dsrqEtoBQG2GqfR8qmDllYYM5MuVJ0Ils1BfcfYNFar0YvukJnSuK
         A2ViBBWbXD2fhAx/YWZDANbRXi2WDLa6yVnJnKAO4MLHCXy+bivjO1wcI/56ZwtK0uCf
         2T/o3q3GX1KVdnmfqGX9kG7L7ebqFjFhmJ4MKBolv0ShkE6BuZmHi7yh0zbYFLktXJEy
         /HH0ori6MFA/VviHC10TXxyKgvf+jKNJ1GZBHHqEQoemP1rQOv++FZspWCj1kTMn89WL
         V6zZ6hyzfSW9Ez2Qyk4762bj1L1DIWHnJ8WI2FwfJ58Z2DocbiRD6I9vfzXhkdyvDXqE
         vBIQ==
X-Forwarded-Encrypted: i=1; AL+hErHKPyvYd13I3/ppzNSlPubQY6/iti8hcdYIFRrR8U2MNaAU37ahC4chg4hQcJaanA5KDGgX@lists.linux.dev
X-Gm-Message-State: APuU4Z/gzAFwX8Zn5IfAxiWUtdZJqxCigkoY12iB03Gi64Xr3MLVTe95
	uCDjTzUDycZE0YCdMPZDjB8v0axrvnFi+V3zdJmJ4jNLB0E3vQYyvuED
X-Gm-Gg: AZFdTZebyTq/ijMABi3ifAFNGrxhOt93fH4ngXnVGbYwh4LZyMQw+RNS7+swdo/pyIR
	MJnw47GMx8R3Xu2s9tHtagz595AXb/X0kNWOMBpzeD60h6SR2MSbK9wwNsBk36Djmzs2NfU2Uch
	lB29DaSzwBG/JPKzhHdmvURIWahazDkuAgdWITSwybGOddI0kCZkQYBTyO8z86sRcecDQY1sCH6
	2sjaW//a71aKMuyRToFleYDkUxGpHz05o2nb7/vmuBNzWbJuUm3TfP4kMkkcubVaxUMJR+SiG2/
	8/spj2yXtA520oleXZGqCiSBeXI5OQWlU6hFAGLUHmGAyY9Z7KH/F3p/mV8QnQsigJKOCzLfwME
	YtOthp7otS6PX9Oc4YoX27l9htwXja25+zPwPHrvJCjKIHgmoxYWbp8ImlD1dnCj2Qa92JJZVG8
	1yPOrsVeMGNbNKeTwvwrviDrihFszQAugC0rWXysuC28rs0S/TO181uwF9dXVz19uAeKw2fmikC
	OwreZ0notL/0azjLJAWSCQqcEaUX+OPf7NVIVLHyLkB0ZpT2zUITmIXchUpZT+eSgnlQJjApc9z
	wOyih9FTqknS3A8orRI6Aenti0lkow5V/MUJ1QG9f8E/+ogGuH78h06QtfohqwPGG9APBUFk6/4
	GpTaWJc6I8J9WfDuH8I5N7ekyPruVObGsiWKxrEcFQ/YTzC+IFsCv8gm6WlvUH6ybArcFcF+n
X-Received: by 2002:a05:620a:171f:b0:93f:2cf4:e6dd with SMTP id af79cd13be357-94b0027e5f5mr387169685a.51.1797120372282;
        Sat, 12 Dec 2026 16:06:12 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.06.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:06:10 -0800 (PST)
From: Xin Long <lucien.xin@gmail.com>
To: network dev <netdev@vger.kernel.org>,
	quic@lists.linux.dev
Cc: davem@davemloft.net,
	kuba@kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Stefan Metzmacher <metze@samba.org>,
	Moritz Buhl <mbuhl@openbsd.org>,
	Tyler Fanelli <tfanelli@redhat.com>,
	Pengtao He <hepengtao@xiaomi.com>,
	Thomas Dreibholz <dreibh@simula.no>,
	Jamie Bainbridge <jamie.bainbridge@gmail.com>,
	=?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	Yaroslav Syrytsia <me@ys.lc>,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	Hiroshi Ioka <hirochachacha@gmail.com>,
	Cristian Calin <cristian.calin@simplekube.ro>,
	Marc Blanchet <marc.blanchet@viagenie.ca>,
	Geliang Tang <geliang@kernel.org>,
	linux-cifs@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Tom Talpey <tom@talpey.com>,
	Henrique Carvalho <henrique.carvalho@suse.com>,
	kernel-tls-handshake@lists.linux.dev,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Steve Dickson <steved@redhat.com>,
	Hannes Reinecke <hare@suse.de>,
	Alexander Aring <aahringo@redhat.com>,
	David Howells <dhowells@redhat.com>,
	Matthieu Baerts <matttbe@kernel.org>,
	John Ericson <mail@johnericson.me>,
	Cong Wang <xiyou.wangcong@gmail.com>,
	"D . Wythe" <alibuda@linux.alibaba.com>,
	Jason Baron <jbaron@akamai.com>,
	illiliti <illiliti@protonmail.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Daniel Stenberg <daniel@haxx.se>,
	Andy Gospodarek <andrew.gospodarek@broadcom.com>,
	mef@scarletmail.rutgers.edu,
	paul@jakma.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>
Subject: [PATCH net-next 15/15] Documentation: describe QUIC protocol interface in quic.rst
Date: Sat, 12 Dec 2026 19:04:00 -0500
Message-ID: <312ad17a31ab5c9fdf19d160106993e821c4ae95.1797120240.git.lucien.xin@gmail.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
X-Mailing-List: quic@lists.linux.dev
List-Id: <quic.lists.linux.dev>
List-Post: <mailto:quic@lists.linux.dev>
List-Help: <mailto:quic+help@lists.linux.dev>
List-Subscribe: <mailto:quic+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:quic+unsubscribe@lists.linux.dev>
List-Owner: <mailto:quic+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds quic.rst to the documentation directory, providing
comprehensive information about the QUIC protocol. This new file
serves as a reference for users and developers seeking details on
QUIC implementation and usage.

Signed-off-by: Xin Long <lucien.xin@gmail.com>
---
Sashiko:
  - Ignore the concern about the example's call sequence. The diagram
    illustrates the high-level API call order, not the asynchronous
    handshake completion or callback handling details. It is not
    intended to be a complete implementation example.

  - Ignore the concern about the STREAM_STOP label. The diagram uses it
    as a high-level description of stream operations, not as the exact
    socket option name. The actual UAPI option is
    QUIC_SOCKOPT_STREAM_STOP_SENDING.
---
 Documentation/networking/index.rst |   1 +
 Documentation/networking/quic.rst  | 194 +++++++++++++++++++++++++++++
 MAINTAINERS                        |   1 +
 3 files changed, 196 insertions(+)
 create mode 100644 Documentation/networking/quic.rst

diff --git a/Documentation/networking/index.rst b/Documentation/networking/index.rst
index 44a422ad3b05..59cdfccc1f27 100644
--- a/Documentation/networking/index.rst
+++ b/Documentation/networking/index.rst
@@ -100,6 +100,7 @@ Contents:
    proc_net_tcp
    pse-pd/index
    psp
+   quic
    radiotap-headers
    rds
    regulatory
diff --git a/Documentation/networking/quic.rst b/Documentation/networking/quic.rst
new file mode 100644
index 000000000000..eff827698874
--- /dev/null
+++ b/Documentation/networking/quic.rst
@@ -0,0 +1,194 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=================
+Linux Kernel QUIC
+=================
+
+Introduction
+============
+
+The QUIC protocol, defined in RFC 9000, is a secure, multiplexed transport
+built on top of UDP. It enables low-latency connection establishment,
+stream-based communication with flow control, and supports connection
+migration across network paths, while ensuring confidentiality, integrity,
+and availability.
+
+This implementation introduces QUIC support in Linux Kernel, offering
+several key advantages:
+
+- **In-Kernel QUIC Support for Subsystems**: Enables kernel subsystems
+  such as SMB and NFS to operate over QUIC with minimal changes. Once the
+  handshake is complete via the net/handshake APIs, data exchange proceeds
+  over standard in-kernel transport interfaces.
+
+- **Standard Socket API Semantics**: Implements core socket operations
+  (listen(), accept(), connect(), sendmsg(), recvmsg(), close(),
+  getsockopt(), setsockopt(), getsockname(), and getpeername()),
+  allowing user space to interact with QUIC sockets in a familiar,
+  POSIX-compliant way.
+
+- **ALPN-Based Connection Dispatching**: Supports in-kernel ALPN
+  (Application-Layer Protocol Negotiation) routing, allowing demultiplexing
+  of QUIC connections across different user-space processes based
+  on the ALPN identifiers.
+
+- **Performance Enhancements**: Handles all control messages in-kernel
+  to reduce syscall overhead, supports sendfile() to avoid the extra
+  user-space copy of file data, and is structured to support future
+  enhancements such as a fully zero-copy data path and crypto hardware
+  offloads.
+
+This implementation offers fundamental support for the following RFCs:
+
+- RFC9000 - QUIC: A UDP-Based Multiplexed and Secure Transport
+- RFC9001 - Using TLS to Secure QUIC
+- RFC9002 - QUIC Loss Detection and Congestion Control
+- RFC9221 - An Unreliable Datagram Extension to QUIC
+- RFC9287 - Greasing the QUIC Bit
+- RFC9368 - Compatible Version Negotiation for QUIC
+- RFC9369 - QUIC Version 2
+
+The socket APIs for QUIC follow the RFC draft [1]_:
+
+- The Sockets API Extensions for In-kernel QUIC Implementations
+
+Implementation
+==============
+
+The central design is to implement QUIC within the kernel while delegating
+the handshake to userspace.
+
+Only the processing and creation of raw TLS Handshake Messages are handled
+in userspace, facilitated by a TLS library like GnuTLS. These messages are
+exchanged between kernel and userspace via sendmsg() and recvmsg(), with
+cryptographic details conveyed through control messages (cmsg).
+
+The entire QUIC protocol, aside from the TLS Handshake Messages processing
+and creation, is managed in the kernel. Rather than using an Upper Layer
+Protocol (ULP) layer, this implementation establishes a socket of type
+IPPROTO_QUIC (similar to IPPROTO_MPTCP), operating over UDP tunnels.
+
+For kernel consumers, they can initiate a handshake request from the kernel
+to userspace using the existing net/handshake netlink. The userspace
+component, such as tlshd service [2]_, then manages the processing
+of the QUIC handshake request.
+
+Handshake Architecture
+----------------------
+
+::
+
+  ┌──────┐  ┌──────┐
+  │ APP1 │  │ APP2 │ ...
+  └──────┘  └──────┘
+  ┌──────────────────────────────────────────┐
+  │     {quic_client/server_handshake()}     │<─────────────┐
+  └──────────────────────────────────────────┘       ┌─────────────┐
+   {send/recvmsg()}      {set/getsockopt()}          │    tlshd    │
+   [CMSG handshake_info] [SOCKOPT_CRYPTO_SECRET]     └─────────────┘
+                         [SOCKOPT_TRANSPORT_PARAM_EXT]    │   ^
+                │ ^                  │ ^                  │   │
+  Userspace     │ │                  │ │                  │   │
+  ──────────────│─│──────────────────│─│──────────────────│───│───────
+  Kernel        │ │                  │ │                  │   │
+                v │                  v │                  v   │
+  ┌──────────────────┬───────────────────────┐       ┌─────────────┐
+  │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐   │ handshake   │
+  │                  ├───────────────────────┤   │   │netlink APIs │
+  │ common, family,  │ outqueue  |  inqueue  │   │   └─────────────┘
+  │                  ├───────────────────────┤   │      │       │
+  │ stream, connid,  │         frame         │   │   ┌─────┐ ┌─────┐
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ path, pnspace,   │         packet        │   │───│ SMB │ │ NFS │...
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ cong, crypto     │       UDP tunnels     │   │   └─────┘ └─────┘
+  └──────────────────┴───────────────────────┘   └──────┴───────┘
+
+User Data Architecture
+----------------------
+
+::
+
+  ┌──────┐  ┌──────┐
+  │ APP1 │  │ APP2 │ ...
+  └──────┘  └──────┘
+   {send/recvmsg()}   {set/getsockopt()}              {recvmsg()}
+   [CMSG stream_info] [SOCKOPT_KEY_UPDATE]            [EVENT conn update]
+                      [SOCKOPT_CONNECTION_MIGRATION]  [EVENT stream update]
+                      [SOCKOPT_STREAM_OPEN/RESET/STOP]
+                │ ^               │ ^                     ^
+  Userspace     │ │               │ │                     │
+  ──────────────│─│───────────────│─│─────────────────────│───────────
+  Kernel        │ │               │ │                     │
+                v │               v │  ┌──────────────────┘
+  ┌──────────────────┬───────────────────────┐
+  │ protocol, timer, │ socket (IPPROTO_QUIC) │<──┐{kernel_send/recvmsg()}
+  │                  ├───────────────────────┤   │{kernel_set/getsockopt()}
+  │ common, family,  │ outqueue  |  inqueue  │   │{kernel_recvmsg()}
+  │                  ├───────────────────────┤   │
+  │ stream, connid,  │         frame         │   │   ┌─────┐ ┌─────┐
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ path, pnspace,   │         packet        │   │───│ SMB │ │ NFS │...
+  │                  ├───────────────────────┤   │   │     │ │     │
+  │ cong, crypto     │       UDP tunnels     │   │   └─────┘ └─────┘
+  └──────────────────┴───────────────────────┘   └──────┴───────┘
+
+Interface
+=========
+
+This implementation supports a mapping of QUIC into sockets APIs. Similar
+to TCP and SCTP, a typical Server and Client use the following system call
+sequence to communicate:
+
+::
+
+    Client                             Server
+  ──────────────────────────────────────────────────────────────────────
+  sockfd = socket(IPPROTO_QUIC)      listenfd = socket(IPPROTO_QUIC)
+  bind(sockfd)                       bind(listenfd)
+                                     listen(listenfd)
+  connect(sockfd)
+  quic_client_handshake(sockfd)
+                                     sockfd = accept(listenfd)
+                                     quic_server_handshake(sockfd, cert)
+
+  sendmsg(sockfd)                    recvmsg(sockfd)
+  close(sockfd)                      close(sockfd)
+                                     close(listenfd)
+
+Please note that quic_client_handshake() and quic_server_handshake()
+functions are currently sourced from libquic [3]_. These functions are
+responsible for receiving and processing the raw TLS handshake messages
+until the completion of the handshake process.
+
+For utilization by kernel consumers, it is essential to have tlshd
+service [2]_ installed and running in userspace. This service receives
+and manages kernel handshake requests for kernel sockets. In the kernel,
+the APIs closely resemble those used in userspace:
+
+::
+
+    Client                             Server
+  ────────────────────────────────────────────────────────────────────────
+  __sock_create(IPPROTO_QUIC, &sock)  __sock_create(IPPROTO_QUIC, &sock)
+  kernel_bind(sock)                   kernel_bind(sock)
+                                      kernel_listen(sock)
+  kernel_connect(sock)
+  tls_client_hello_x509(args:{sock})
+                                      kernel_accept(sock, &newsock)
+                                      tls_server_hello_x509(args:{newsock})
+
+  kernel_sendmsg(sock)                kernel_recvmsg(newsock)
+  sock_release(sock)                  sock_release(newsock)
+                                      sock_release(sock)
+
+Please be aware that tls_client_hello_x509() and tls_server_hello_x509()
+are APIs from net/handshake/. They are used to dispatch the handshake
+request to the userspace tlshd service and subsequently block until the
+handshake process is completed.
+
+The QUIC module is currently labeled as "EXPERIMENTAL".
+
+.. [1] https://datatracker.ietf.org/doc/html/draft-lxin-quic-socket-apis
+.. [2] https://github.com/oracle/ktls-utils
+.. [3] https://github.com/lxin/quic
diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..c1ca132ff055 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23347,6 +23347,7 @@ M:	Xin Long <lucien.xin@gmail.com>
 L:	quic@lists.linux.dev
 S:	Maintained
 W:	https://github.com/lxin/quic
+F:	Documentation/networking/quic.rst
 F:	include/linux/quic.h
 F:	include/uapi/linux/quic.h
 F:	net/quic/
-- 
2.47.1


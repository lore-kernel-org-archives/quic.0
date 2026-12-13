Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120334;
	b=UIGzaBAhHY5V3/67LGiLO4SGxT80VnWFeU6z/fM+OgSWCOp86UytRDyZYM5Qz89DY+Cp
	 vUTBaeTg/+gICsFGFt0fSdNi5WxAvv2pxa2ZWClvrbNKM9fYZubSebdk2x7pDfMSMRwjB
	 JsbNb4TqCG+gXSEER0pQ6Y8dfemG8hS8ANH0r4QqGCqDN5UbXLx0sWNOQRcNfRbn6pmAM
	 iAm0UoSUi1hYOLAT8pVpMeBhSTdKVr27VvMOUnDzLNK9ncjROYaBpl7gBm6f5J3ucGm+J
	 57W3yEa3m5orHM3CXYAsMWMPY6gJumX7d4V9nBcpCMNpzy0Sh8NMcfGs0HfwwNwB3Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
	b=pLXyZdEQrzPjku7WkmuurldF4i8A39vSsMsEnhSbmaYvTe9Uj9m8aB9FUbU+57abM6cQ
	 K7X60ZYhdvCtpGztYs/ZK+io+DMGm5MPc7/ddM3AeuptbrmKNSdKbOidCuh43Za6uXt9i
	 HhHtDqo1unamhaYBgXOEVzOecTJyq0DWJ8/YYW5G7sBlUv9XQCMe0VKg8aLmTzmICj0NE
	 v/MP0/WjO6rj+jLI5pm0hruVxbZuGM1POgkqhrQKGvxg/M7xl5Nls3Ob2SwhG6W8xHCgh
	 n/PBJ26BN5RSCEr6QnHO5hhWu83TY4ouj4kPh9CMuymIfdYGWJrUSuEW0pvKjgB8QUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1IuhuAl;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AC4606A31D
	for <quic@lists.linux.dev>; Sun, 13 Dec 2026 00:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4AC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1IuhuAl
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921e7e4b493so30416706d6.1
        for <quic@lists.linux.dev>; Sat, 12 Dec 2026 16:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120333; x=1797725133; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
        b=r1IuhuAlmazT8ZCOLB+kKNAYFY9PHcBviSHuNiu8++umulG/XTWMdwQVopJZxbTCTO
         gTKmOKOynMPzcPq0A8vBJXREr54e5N/hygopx2/ezFzVd3Se3buaHwNholx5CmT/caWd
         auDd3p5+Dxg5FAUFB/wrqmuqYRtApyhEic2Rpo8c96ateFNaRKKU9UeP0ouC4pjqu5IQ
         TMp5cGzZ9iW0F/dOcuAxKQbJoOonXVwxVoDR+PLPkp7rPSqngqUcldxFkFofpqcY5qNK
         vpkpAu3GuVN/HQrnw8VdtsrsneNeYtCLRGrjmNu6vZZa7lhr65xPzhoaBDjKwkaHqOjo
         AD5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120333; x=1797725133;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GFKt1kxVALXFpBIxTcmT57ZdmEkMh7g7SI96USyRe5E=;
        b=VBCh2t4lVsyi1M6VkWUk8FawKMpjQkpVvukALfe24O98DndFBpjMSjywqU3oxd3zwW
         Pt/bS9405LrGBYe9ceuy1BcphRzCREJ5Yh0OGadWyOx13ek3rx4dC+qH610sqzS5+KoY
         MDAO22CVTO6v4T0m6iJo4xHdd1jExKD8Yzt01ouzav9MmSgB0kMsPyraBDxD2ODyGy3/
         T5K+qIK5Y454gOTgRjZWhtVwgO6AVh/W1mAVU8BSdhsLrTI7Qlo7HvKCWsf/xf4NGhYE
         H2P8Rqqyy8MRGxZoNK6Vkdox8RwIWYSGlX4VpWvJHk91gCt8gA16J8QE/4dqRBA59EEj
         jHQg==
X-Forwarded-Encrypted: i=1; AL+hErFkkinmp/MC+36lMTcLFZnggYrvxoUSsFYT5q14aKrKRAHnEkQpTKw/8vt+3fpBlpGczqPi@lists.linux.dev
X-Gm-Message-State: APuU4Z+uRXHG7oDzsUkoBXwXvmRx+bL8ivYSFiHTveeAXP+XlXKRCkIP
	YBHlivlcaS3YRx0Ll3v9UGxkmdtjaDP9XALxjCYODxh1RgTDuE5uffuO
X-Gm-Gg: AZFdTZc+OYMZSd9mDOol/vaJPT7naezzHqx2ABi1GKqAfPSLrjKc1iEN2bvFcbopDEy
	rB2tCL5IG+eUtzQ/cxatmsTuQEED/zTHQ2oYtgM1zsc6889T9PXr2mOKxKkgcIN0yCO34vaqAY4
	/31+N6cf8xKahSYZXpEWQxwjuPV/8r0dx+CagXDtNWWoBWusA+Fw1Tim2u82Y4B07q+DZvU38Rv
	Nzy66AjA9p+74CEx0q8rFTKnn7eyOQxh7og7uEM8PFc1eJpjh8opqvfyUSrwpX6j1etpObRbtPT
	YtrH+r6lkIrLbmTh8n2z483Wu59Dc841IY97GvdGJriY43Yw7/GTxhBKyUWRMdMY3eGcCpjlg5P
	vzIlZdGe0CsStJEXpFsTqNjEZYHq+6/LFx2H++2gWpFWzZgUChS6Nj3uiQDXzJ8D8yLO6k67z/J
	zwnslX9SEAVv+rwWtIW6iDKE0uRS6ScT6qliW5FvmityjxEHVmt4CToHCQjdOxp3+Po9FS1tO81
	XLL5R66RSXVT4Hi0mEmG6T0H8ykY3AtQ6ZmBBm7khCZO5t6TTvpD7H9W1OmxIJI5lRUVgscKXyD
	iR2aaPy6v3x1Id6PHXQqfYEvDmQf5RIg5IH4duwmKUURX8kcLVyakAqrZYWQCUbqYZPvgsHjxxO
	wDmyy7uRu2JUtXRAkMX05vQ4topD5BHi0lvzwlfa+cxeRaEY1pwths9FQWrA5zHcagar2Xy8=
X-Received: by 2002:a05:620a:44d4:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94b0037edc8mr414627885a.54.1797120332491;
        Sat, 12 Dec 2026 16:05:32 -0800 (PST)
Received: from wsfd-netdev58.anl.eng.rdu2.dc.redhat.com ([66.187.232.140])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323300sm19211685a.23.2026.12.12.16.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:05:31 -0800 (PST)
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
Subject: [PATCH net-next 00/15] net: implement QUIC data path, socket APIs, and documentation
Date: Sat, 12 Dec 2026 19:03:45 -0500
Message-ID: <cover.1797120240.git.lucien.xin@gmail.com>
X-Mailer: git-send-email 2.47.1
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

For a detailed introduction, architecture, interface, use cases, and test
coverage information, please refer to the cover letter of patchset [1].

Patches
=======

Note: This implementation is organized into five parts and submitted across
two patchsets for review. This patchset includes Parts 3–5, while Parts 1–2
were submitted in the patchset [1].

Due to the large size of patchset, selftests in Part 5 will be submitted
separately in a dedicated patchset.

1. Infrastructure (2):

  net: define IPPROTO_QUIC and SOL_QUIC constants
  net: build socket infrastructure for QUIC protocol

2. Subcomponents (13):

  quic: provide common utilities and data structures
  quic: provide family ops for address and protocol
  quic: provide quic.h header files for kernel and userspace
  quic: add stream management
  quic: add connection id management
  quic: add path management
  quic: add congestion control
  quic: add packet number space
  quic: add crypto key derivation and installation
  quic: add crypto packet encryption and decryption
  quic: add timer management
  quic: add packet builder base
  quic: add packet parser base

3. Data Processing (8):

  quic: add frame encoder and decoder base
  quic: implement outqueue transmission and flow control
  quic: implement outqueue sack and retransmission
  quic: implement inqueue receiving and flow control
  quic: implement frame creation functions
  quic: implement frame processing functions
  quic: implement packet creation functions
  quic: implement packet processing functions

4. Socket APIs (6):

  quic: support bind/listen/connect/accept/close()
  quic: support sendmsg() and recvmsg()
  quic: support socket options related to interaction after handshake
  quic: support socket options related to settings prior to handshake
  quic: support socket options related to setup during handshake
  quic: support socket ioctls and socket dump via procfs

5. Documentation and Selftests (3):

  Documentation: describe QUIC protocol interface in quic.rst
  quic: create sample test using handshake APIs for kernel consumers
  selftests: net: add tests for QUIC protocol

References
==========

[1] https://lore.kernel.org/netdev/cover.1795393690.git.lucien.xin@gmail.com/

Xin Long (15):
  quic: add frame encoder and decoder base
  quic: implement outqueue transmission and flow control
  quic: implement outqueue sack and retransmission
  quic: implement inqueue receiving and flow control
  quic: implement frame creation functions
  quic: implement frame processing functions
  quic: implement packet creation functions
  quic: implement packet processing functions
  quic: support bind/listen/connect/accept/close()
  quic: support sendmsg() and recvmsg()
  quic: support socket options related to interaction after handshake
  quic: support socket options related to settings prior to handshake
  quic: support socket options related to setup during handshake
  quic: support socket ioctls and socket dump via procfs
  Documentation: describe QUIC protocol interface in quic.rst

 Documentation/networking/index.rst |    1 +
 Documentation/networking/quic.rst  |  194 ++
 MAINTAINERS                        |    1 +
 net/quic/Makefile                  |    3 +-
 net/quic/connid.c                  |   64 +-
 net/quic/crypto.c                  |   18 +-
 net/quic/crypto.h                  |   13 +-
 net/quic/family.c                  |  316 ++-
 net/quic/family.h                  |   10 +
 net/quic/frame.c                   | 3578 ++++++++++++++++++++++++++++
 net/quic/frame.h                   |  231 ++
 net/quic/inqueue.c                 |  744 ++++++
 net/quic/inqueue.h                 |   66 +
 net/quic/outqueue.c                | 1640 +++++++++++++
 net/quic/outqueue.h                |  129 +
 net/quic/packet.c                  | 2149 ++++++++++++++++-
 net/quic/packet.h                  |   21 +-
 net/quic/path.c                    |   13 +
 net/quic/path.h                    |    4 +
 net/quic/pnspace.h                 |    6 +
 net/quic/protocol.c                |  377 ++-
 net/quic/protocol.h                |    2 +
 net/quic/socket.c                  | 2641 +++++++++++++++++++-
 net/quic/socket.h                  |   30 +-
 net/quic/stream.c                  |   46 +-
 net/quic/stream.h                  |    7 +-
 net/quic/timer.c                   |   74 +
 27 files changed, 12143 insertions(+), 235 deletions(-)
 create mode 100644 Documentation/networking/quic.rst
 create mode 100644 net/quic/frame.c
 create mode 100644 net/quic/frame.h
 create mode 100644 net/quic/inqueue.c
 create mode 100644 net/quic/inqueue.h
 create mode 100644 net/quic/outqueue.c
 create mode 100644 net/quic/outqueue.h

-- 
2.47.1


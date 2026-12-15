Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350942;
	b=Pr7Tt1xRlWVEiu1vLEQ3FGF2MCpQ+oJ/nqRnn7kAgdghT1/Wt3ugIynBHgDD5OpMR7Bf
	 3Z6GdyQk0QjhGSqpyu8uRGbz3tigHUXiGknvqbxHnvmd2HQlrABZB20FU96/j4f8b1DYw
	 Sr8OozrOW2GBB8scakwoILOJSQdlh8zfVKHNUBz2VB8F+SnsK7u8SWhuLX0ZhsgmsMfJS
	 HByL/rb/sXVDEJ9Xig8UEtsltiVfGSKlKok5iFPKss39b+XRNBaj04uJekpibNqXuvEPW
	 mupQkQ+aTtGfQ63vuWMiCLz2r1es2ux0wOS97KqSk7UW9Z8EeVO00D4YcRcXHYQy/9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
	b=SeRwHQrwr5RGLyUfKLLgwuizuRZi6ZPkZml5oLjd6eGDtExdQ0npKW3FV/qHCnoVq1Vb
	 eIzIHOok7d2+V1qRZ5EMaLC7zVhIwJRpxWFMzuX3lMpUFmbNLag7CbcCfM96ovHkNuqUK
	 C2xPFYdow2EsLUh2OTPp/SR8lDW+Dtn63wstpwTLdakhkAK1i9irl4TaCESu3xcOFgCMp
	 SwDionAm3wMaFO6Hkfy8B2abIYxzZFUgRNKlE+SD1Wo2C/yVgiRvraUwFDmbuaJ8S55OV
	 om7Xv2SGoZ+gwv0hRyR9u9bUySLJRvV1ykYkVdlo2DeqB3KkO+fQaa1uJiLaL2mYNig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LCzhk58h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9D9606A322
	for <quic@lists.linux.dev>; Tue, 15 Dec 2026 16:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B9D9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LCzhk58h
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so403933a12.1
        for <quic@lists.linux.dev>; Tue, 15 Dec 2026 08:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797350941; cv=none;
        d=google.com; s=arc-20260327;
        b=gR/lCV7Y3xMEX3PCzDX3+q+1aP6Lyj9NWG+niqLK1IAJBKq+guZHOPT1qe+qVuvsxh
         Qw0zRaM2reUFZlrok2nxdt3jq9fX5g26PXexoQWogHc4Yf80nZUbqIfN/gb89ZSU19+M
         SyU4RxnGh8SzTlMN6ywx+usOjGRsi4bKBqJxCxpKugm/sFFfOZVHQ5YJ5ciwpnpxKCPs
         8IACKn+dfETmfRiilQeKfAicfQu2x0EdCscLJeGk0mb4RvXgH3Ir/YQyIoXbcpGD61OX
         ix8dUnZgscxUHwaauMIkPEbneVMPfJ7hVhBWGEH+IlFVPinF7IsrbH1IEbP2U2L6LbYF
         0TrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
        fh=gCDgAsWmxX++PJNmnNriMlPAK8UFnlg23HAGH1F/NQg=;
        b=gNruCkOLKLfVpTm1U+Fj8OiuUbFKryONHK6zgBefKpVRKRLaoLrqmtVNzrNfpeTIBI
         h33PKvG1uQ6GJrjiDFdKuh1K7Fi7TIRWyRawFkh/jwxENt3H8vVkXgH79VZukHyAzFqn
         Ar4mQvnhNVXBPrS5GABuo5mzC0JyJyPsxoyqyFYVcdX0alxqGvKbLi64/AiwOmWVu7nQ
         OOCvHWtDb6AJoV4hbRVAPdRPOxyDsT6cjry3NIFg2NDpEsYZrU4c4Hf+BH9BnOU8ZSsH
         kpUt7fQn6zHs+SiLHRLQfDGGq3vottcNNMjzr9RgeaLREfYVockHux2E2CV0E01g+JuB
         VBbw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350941; x=1797955741; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
        b=LCzhk58hKzOPuugAkr7RJEPfARjqoY55Zj/8kx2vP5myGA6fNcSUIJT1QDhWZOsW6B
         a5hCMzUCiJhcPa6WYF3pXeqyoeWiS0X0TKneln03MTHjphIiby1dU2K1RyFFYNbHTDOG
         wEUumpY1QPAu24e3OTsbVov0wqzZFkYNr+4aUzHkenf592sMDIxBPAorfaTU/3+BjkMW
         Plsp19F/eWOlwqn/Mbi9iufIsa+pSkP9mz/DFK7nBQlJpQ5xwG4ajSvL5nC8aijgIor6
         cHywi8gRVdgj2l4lOQyyv38uqC1i92Mg7AvE1CFWHQ7ZGcxB3C3YE2y80ukqAAus+gJ7
         nMBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350941; x=1797955741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzeR135bfpb+elk1nfxWlSot6wTnp4bV6ccS8OORjYw=;
        b=1A7gzazyGfIYxWNRA5AOUu8mvohFZlMFlUxoo2jg9q+IQG+Bdryakge09SUWGjLMtr
         Ma7EN3ycht1LWrKiG9+T9cuT+h8ai06W36t6nqCxsFn2CX/ZcnebiAZ0QF7mY+A7hQ1p
         PfBZ3x8SBNEOgTrg1neU12WVg7xAgZCWo/k9Mrqp8fnK8J8+4lGqzUZH2CX9RNcvREi7
         nrKI/KKlo/PKNNm6KtPcf5JUb/0xvpnKhkBRZJyaVavrUVthfSWnRYo9WrfDoxP4kYSG
         WVgJPNOoL+JADo3hR2VljF25rMlWX1WoEwOZRe0XvCutsUX0KORT11WkT0g2l24waejB
         wiWQ==
X-Forwarded-Encrypted: i=1; AL+hErFuNFh9+zF7/ssSGkM/Wpj+Nl33vYGdC+bXgs1NyQUU/DiwvmKZTC0525k2y7s4/nR5Eh7n@lists.linux.dev
X-Gm-Message-State: AB4q+uHyJONUMQUOXLDWUENPTLpUzNhqC9bI5ktrsVajkY3xIw6JGbpX
	2Q1aPXECzI1Fx1P5F/NDnsZgc7brZd9eePjVO3pY1SHIkS/84XQj+ETIFC7sZFBLxfzg73QpaqP
	J2YTj85fojSA85cyl/TVRhUBMhKO14Jw=
X-Gm-Gg: AZFdTZeckPnjL1xuazzZcdUVbN0rB1+jd61skwq2dHlEcoB7XQkGIHnP4EygHdd78sT
	fP1epLndvsZksMSpMPisY0wv8xNS/vT6SeRNWkY0z4cfKQU+r3vdjSUan/FTyN8dEl1aTJUHKZ0
	q2ibwveapqZ5xp8Z1DAdjwNKUIrvA5kM035ZG1ZE0FISPJyBlVCaXk1K+FMawr3PEE7/BE1YEsr
	FDlEG+yK4iOwdoVKwWymXmB82WBj44JRD5sfl+1x9tXf+UWZhNX5y8SaAeudWKgfkXIFZeqD1ik
	ygk51VsYAFPHl08S5SmBWOEdHHIRF10Hg+UCMa0tWfWyxbFSFxwclKlUQxJ2GRpw8TT0jNOT79P
	x0uZTgaPZVhZtqUtYq3NzzGgPTJseJsogfqFxFVZaR/meuyUAuZSzqYSZNLP0pFQQ26rFwjx3vi
	uHt5O5P5IpAaz8ujuJvJ9efS2zw2BzfVCm5cQaW5yqbBtQCZgh08mXa9LcIuctqcnb2VYwN/40C
	swWk002QonB0S2kOGU=
X-Received: by 2002:a17:90a:ec84:b0:3b3:b71e:b2f3 with SMTP id
 98e67ed59e1d1-3b8ea02f383mr8742358a91.45.1797350940618; Tue, 15 Dec 2026
 08:09:00 -0800 (PST)
X-Mailing-List: quic@lists.linux.dev
List-Id: <quic.lists.linux.dev>
List-Post: <mailto:quic@lists.linux.dev>
List-Help: <mailto:quic+help@lists.linux.dev>
List-Subscribe: <mailto:quic+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:quic+unsubscribe@lists.linux.dev>
List-Owner: <mailto:quic+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797120240.git.lucien.xin@gmail.com>
In-Reply-To: <cover.1797120240.git.lucien.xin@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 15 Dec 2026 11:08:49 -0500
X-Gm-Features: Aa3M54qdG09Z7mnaZzbgv5M3rpo1elGCssWnAWgMmZb5mvXdCQC2ns94oOL4cQU
Message-ID: <CADvbK_fENGtQXvaxxWcEj=FXm=ajOLK1RE6eDtLaFNJyb=7R1g@mail.gmail.com>
Subject: Re: [PATCH net-next 00/15] net: implement QUIC data path, socket
 APIs, and documentation
To: network dev <netdev@vger.kernel.org>, quic@lists.linux.dev
Cc: davem@davemloft.net, kuba@kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Stefan Metzmacher <metze@samba.org>, Moritz Buhl <mbuhl@openbsd.org>, Tyler Fanelli <tfanelli@redhat.com>, 
	Pengtao He <hepengtao@xiaomi.com>, Thomas Dreibholz <dreibh@simula.no>, 
	Jamie Bainbridge <jamie.bainbridge@gmail.com>, =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>, 
	Yaroslav Syrytsia <me@ys.lc>, Shardul Bankar <shardul.b@mpiricsoftware.com>, 
	Hiroshi Ioka <hirochachacha@gmail.com>, Cristian Calin <cristian.calin@simplekube.ro>, 
	Marc Blanchet <marc.blanchet@viagenie.ca>, Geliang Tang <geliang@kernel.org>, 
	linux-cifs@vger.kernel.org, Paulo Alcantara <pc@manguebit.org>, 
	Namjae Jeon <linkinjeon@kernel.org>, Tom Talpey <tom@talpey.com>, 
	Henrique Carvalho <henrique.carvalho@suse.com>, kernel-tls-handshake@lists.linux.dev, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Steve Dickson <steved@redhat.com>, 
	Hannes Reinecke <hare@suse.de>, Alexander Aring <aahringo@redhat.com>, David Howells <dhowells@redhat.com>, 
	Matthieu Baerts <matttbe@kernel.org>, John Ericson <mail@johnericson.me>, 
	Cong Wang <xiyou.wangcong@gmail.com>, "D . Wythe" <alibuda@linux.alibaba.com>, 
	Jason Baron <jbaron@akamai.com>, illiliti <illiliti@protonmail.com>, 
	Sabrina Dubroca <sd@queasysnail.net>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Daniel Stenberg <daniel@haxx.se>, Andy Gospodarek <andrew.gospodarek@broadcom.com>, 
	mef@scarletmail.rutgers.edu, paul@jakma.org, 
	Kuniyuki Iwashima <kuniyu@google.com>, Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 7:05=E2=80=AFPM Xin Long <lucien.xin@gmail.com> wro=
te:
>
> For a detailed introduction, architecture, interface, use cases, and test
> coverage information, please refer to the cover letter of patchset [1].
>
> Patches
> =3D=3D=3D=3D=3D=3D=3D
>
> Note: This implementation is organized into five parts and submitted acro=
ss
> two patchsets for review. This patchset includes Parts 3=E2=80=935, while=
 Parts 1=E2=80=932
> were submitted in the patchset [1].
>
> Due to the large size of patchset, selftests in Part 5 will be submitted
> separately in a dedicated patchset.
>
> 1. Infrastructure (2):
>
>   net: define IPPROTO_QUIC and SOL_QUIC constants
>   net: build socket infrastructure for QUIC protocol
>
> 2. Subcomponents (13):
>
>   quic: provide common utilities and data structures
>   quic: provide family ops for address and protocol
>   quic: provide quic.h header files for kernel and userspace
>   quic: add stream management
>   quic: add connection id management
>   quic: add path management
>   quic: add congestion control
>   quic: add packet number space
>   quic: add crypto key derivation and installation
>   quic: add crypto packet encryption and decryption
>   quic: add timer management
>   quic: add packet builder base
>   quic: add packet parser base
>
> 3. Data Processing (8):
>
>   quic: add frame encoder and decoder base
>   quic: implement outqueue transmission and flow control
>   quic: implement outqueue sack and retransmission
>   quic: implement inqueue receiving and flow control
>   quic: implement frame creation functions
>   quic: implement frame processing functions
>   quic: implement packet creation functions
>   quic: implement packet processing functions
>
> 4. Socket APIs (6):
>
>   quic: support bind/listen/connect/accept/close()
>   quic: support sendmsg() and recvmsg()
>   quic: support socket options related to interaction after handshake
>   quic: support socket options related to settings prior to handshake
>   quic: support socket options related to setup during handshake
>   quic: support socket ioctls and socket dump via procfs
>
> 5. Documentation and Selftests (3):
>
>   Documentation: describe QUIC protocol interface in quic.rst
>   quic: create sample test using handshake APIs for kernel consumers
>   selftests: net: add tests for QUIC protocol
>
> References
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> [1] https://lore.kernel.org/netdev/cover.1795393690.git.lucien.xin@gmail.=
com/
>
> Xin Long (15):
>   quic: add frame encoder and decoder base
>   quic: implement outqueue transmission and flow control
>   quic: implement outqueue sack and retransmission
>   quic: implement inqueue receiving and flow control
>   quic: implement frame creation functions
>   quic: implement frame processing functions
>   quic: implement packet creation functions
>   quic: implement packet processing functions
>   quic: support bind/listen/connect/accept/close()
>   quic: support sendmsg() and recvmsg()
>   quic: support socket options related to interaction after handshake
>   quic: support socket options related to settings prior to handshake
>   quic: support socket options related to setup during handshake
>   quic: support socket ioctls and socket dump via procfs
>   Documentation: describe QUIC protocol interface in quic.rst
>
>  Documentation/networking/index.rst |    1 +
>  Documentation/networking/quic.rst  |  194 ++
>  MAINTAINERS                        |    1 +
>  net/quic/Makefile                  |    3 +-
>  net/quic/connid.c                  |   64 +-
>  net/quic/crypto.c                  |   18 +-
>  net/quic/crypto.h                  |   13 +-
>  net/quic/family.c                  |  316 ++-
>  net/quic/family.h                  |   10 +
>  net/quic/frame.c                   | 3578 ++++++++++++++++++++++++++++
>  net/quic/frame.h                   |  231 ++
>  net/quic/inqueue.c                 |  744 ++++++
>  net/quic/inqueue.h                 |   66 +
>  net/quic/outqueue.c                | 1640 +++++++++++++
>  net/quic/outqueue.h                |  129 +
>  net/quic/packet.c                  | 2149 ++++++++++++++++-
>  net/quic/packet.h                  |   21 +-
>  net/quic/path.c                    |   13 +
>  net/quic/path.h                    |    4 +
>  net/quic/pnspace.h                 |    6 +
>  net/quic/protocol.c                |  377 ++-
>  net/quic/protocol.h                |    2 +
>  net/quic/socket.c                  | 2641 +++++++++++++++++++-
>  net/quic/socket.h                  |   30 +-
>  net/quic/stream.c                  |   46 +-
>  net/quic/stream.h                  |    7 +-
>  net/quic/timer.c                   |   74 +
>  27 files changed, 12143 insertions(+), 235 deletions(-)
>  create mode 100644 Documentation/networking/quic.rst
>  create mode 100644 net/quic/frame.c
>  create mode 100644 net/quic/frame.h
>  create mode 100644 net/quic/inqueue.c
>  create mode 100644 net/quic/inqueue.h
>  create mode 100644 net/quic/outqueue.c
>  create mode 100644 net/quic/outqueue.h
>
> --
> 2.47.1
>

The Critical one finding in patch 08/15 from [1] looks valid. I'll post v2
to address it, along with any other valid findings, after completing the
review.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797120240.gi=
t.lucien.xin%40gmail.com

Thanks.

pw-bot: cr

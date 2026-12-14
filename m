Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246599;
	b=Y7M6ftQR/NSnj2ahxxa+36obOVDeg3N1vEkSUhe+GTYmbIZr/CFQd2KATRa9Hsm1KmJu
	 uuZk8q9HhqH5D71rQ3TZyOh1HoYSHBPF6DpGY7I5/b1hWQGEP7ifotnz+zpyfNi43cVHp
	 2sNc9IRQeZO4fnNsE1zL9D1OCwKmJXP1m4bTkh9jWgIJJ6k2NZiLcPqk1s51FmFWh+mTP
	 NZGCIikAev7zGR1k9+vOhXV8sH4OPNZSVl3WtkWiRbHtDfk3TU5H8dzk0icxB9q8RWqCs
	 cIJvZ+uh+wMyRUrSQ5WIsHwiHygv9z17LQrkeUUJOFzjVzcZRWpH+TQLFdi9coKgMgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246599;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kmMVsr8IqyKcfhqnENEuZCmtwg8YfuJHVe2vTqQo954=;
	b=YuHFLbM6s9Xy5wxTf74XqnNZngpm+9Y6mFSuzRKwaRNS133B529kYDJlZDYABw5bjtxA
	 lcf8nK1VU5rVYjgCeAukO0WE3+tnsEIYL0Txi+w78sCo4/oA4F5GKHgXkLlHB1GvzJW52
	 yxA867nWFGMAXSo4109PWslfHhYLVMikNooZA8LigkKlTJJf+UBHiGKXDKKorIoWw2k7Y
	 +ZcJH9MspOOT26QAJDhul2GSX8qdUIthDvKSwkkhy+3mcp5uPCAOl0vRnc10oDaX94Hz4
	 CrvpusB+serJuaYnVSsCOe9mipsDK6q5Xykvf0wMD9Cknd9e0zRRzs72ZrbVtfUEmTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mt+Iri3Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72AD7606B0FA;
	Mon, 14 Dec 2026 11:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mt+Iri3Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797246599;
	b=aw028Gtmy7LMs76TJ6QeI+nDUjfWyG0cJBJgYGt8qwkTBhG+JiBhG2Hcc8kZ5gmhcxA1
	 cExJN3yGoxMZdRH1BBgIJzo6KZqhyDGfwL3M6ftn3YwSo0DqiP77K+EzGmpK2K0+LQgqv
	 XXQ4l1kJqFwaLWDeRTQFb3GU+jXAoFrKu2/2iosPFnDnSg3MMPL/6gWV9fpG605umOgY4
	 mOJUoN5+YubKDlaaMJfiszAGXr9R6mkID2u1fl1JvTOO/kdATSN/sPDGWEIf9jyDFV6tB
	 FsPJ1Ig+/dGw/MlrtgvMtOsd/sE78Vecm0cDhlhJXnQMbSLIbmPL6WvtpPuNEh1vlBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246599;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kmMVsr8IqyKcfhqnENEuZCmtwg8YfuJHVe2vTqQo954=;
	b=1NNAS3n9SAULSkbizBnpQqI0pJwH7UF7E++YB+4KSqCMbH4cCphTiqWYjXDW+lEu7Aum
	 IY1GwFyHWjvcCvC0s5hHj2KGr4duwpNr33pvV7cGEBWxhnK5skObYXpkLyH04AOGHi3Z/
	 9wbemvssLsVVwSoOniia28xtLSAO11BWuPc8VwgRtakR3y3BxZJWFWpjpbfmgZ55RGgcn
	 zDJAMfkLmB3tJ66FXRtjS5UXGXUY55BEOWBdRyMZgs72q3LnkKRCDt3Spj+WmFaZK49hr
	 zuD8bHurzEYo5o1s+uII/NHrHu5Hd6T1tGX9Hc0MPorkytm+eXEZVjGi1TsQClpYoWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B3A7A1F00936;
	Mon, 14 Dec 2026 11:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246599;
	bh=kmMVsr8IqyKcfhqnENEuZCmtwg8YfuJHVe2vTqQo954=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Mt+Iri3ZtUHrljrnLgYl4rzPnMW1oVWfKZFKZLoaWQVeknTvmCUJksPb2MCCsd3VF
	 63190dhPfMzSkA4LBLpgZutagH+tvY9BpqMROBO1DcMaRPYSZnQKYON9CoPI+uZqMJ
	 sn2Yr1x9y7VRqsJ36tXdQG5JphuNwB6Mtu6rj8/MsBaA53wTKMdmWyX9gvud1bWQnl
	 GFBOC0oulC5ndtM4JqIXv2oz0D3sA6QpzKYP29iQJo/LzJlyrEgWJhPAjdfWZBv0uq
	 512k1XGaDycdVbdQwwUXOQl1Zqxs6tNUpp78qx1aEqTWA20Y7ciTeS7m9hWRSOe5UH
	 Rdx9aEt6ZH0dQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 427A853B10;
	Mon, 14 Dec 2026 11:09:58 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Mon, 14 Dec 2026 11:09:56 +0000
Subject: [PATCH net-next v2 1/2] ipv6: do not confirm the neighbour on
 ICMPv6 PMTU updates
X-Mailing-List: quic@lists.linux.dev
List-Id: <quic.lists.linux.dev>
List-Post: <mailto:quic@lists.linux.dev>
List-Help: <mailto:quic+help@lists.linux.dev>
List-Subscribe: <mailto:quic+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:quic+unsubscribe@lists.linux.dev>
List-Owner: <mailto:quic+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-ipv6-pmtu-no-neigh-confirm-v2-1-fff8fa689613@jamessawyer.co.uk>
References: <20261214-ipv6-pmtu-no-neigh-confirm-v2-0-fff8fa689613@jamessawyer.co.uk>
In-Reply-To: <20261214-ipv6-pmtu-no-neigh-confirm-v2-0-fff8fa689613@jamessawyer.co.uk>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Xin Long <lucien.xin@gmail.com>
Cc: netdev@vger.kernel.org, quic@lists.linux.dev, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797246597; l=3177;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=JnaxamEhybqieQmhw9EkgfZ5wSGEs2+cSXqIONitD+8=;
 b=p+Xai4ilC5Ayd0F7YR+5y1jMGFnp6HwxjLmKL42QHGF/w/jpBdMgZA1L+uLmrUYNCyK3G9OIQ
 QmIiuHAADEHD22S5pl8qD+22pKsk/uomL94vQAm8G71cimt/X8eI8eW
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

ip6_update_pmtu() passes confirm_neigh = true to __ip6_rt_update_pmtu(),
which confirms the next hop for the quoted destination before it looks
at the MTU. ip6_update_pmtu() serves ICMPv6 Packet Too Big messages,
including the socket-less paths in icmpv6_err() and udpv6_err(), so a
single forged PTB from anywhere refreshes the neighbour entry of the
next hop towards any destination its sender chooses. The MTU value does
not matter: an MTU of 0 confirms the neighbour and then returns.

A genuine Packet Too Big from a router past the next hop does show
that one of our packets got through it. Nothing here checks that the
message is genuine or recent, though: its source is not verified and
the quoted packet is whatever the sender wrote. So it is not the
forward-progress evidence of RFC 4861 7.3.1, and treating it as such
defeats Neighbor Unreachability Detection. With two default routers learned
from Router Advertisements and the preferred one dead, a remote host
that sends one PTB per second through the other router, quoting an
ICMPv6 packet from the victim to any off-link address, keeps the dead
router REACHABLE. The victim never probes it and never fails over.

Measured with r1 preferred and killed at t=10s, and PTBs with MTU 0
at 1/s until t=100s. The time is when the victim's route moved to r2:

                          no PTB   PTB, inner ICMPv6   PTB, inner nh 59
  Ubuntu 7.0.0-48         t=36     t=132               t=45
  net-next                t=45     t=104               t=44
  net-next + this patch   t=40     t=43                t=43

Without the patch, r1 stays REACHABLE with a confirmed age of 0 for as
long as the PTBs arrive, and fails over only after they stop.

Commit bd085ef678b2 ("net: add bool confirm_neigh parameter for
dst_ops.update_pmtu") made the confirm optional because a PMTU update
alone is no "evidence of successful two-way communication". It turned
the confirm off for tunnels and kept it for TCP flows, and it set
ip6_update_pmtu() to true only to keep the previous behaviour. A PTB
that anyone can forge is no such evidence either. TCP keeps confirming
through its own update_pmtu call, after its sequence number check, and
IPv4 does not confirm here at all (ip_rt_update_pmtu() ignores
confirm_neigh).

Do not confirm the neighbour in ip6_update_pmtu().

Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 net/ipv6/route.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 7abf78b62338..cbfa3dbe3d8e 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -3021,8 +3021,12 @@ void ip6_update_pmtu(struct sk_buff *skb, struct net *net, __be32 mtu,
 	};
 
 	dst = ip6_route_output(net, NULL, &fl6);
+	/* The ICMPv6 error that got us here is not proof that the next hop
+	 * received anything: its source is not verified, so do not confirm
+	 * the neighbour.
+	 */
 	if (!dst->error)
-		__ip6_rt_update_pmtu(dst, NULL, iph, ntohl(mtu), true);
+		__ip6_rt_update_pmtu(dst, NULL, iph, ntohl(mtu), false);
 	dst_release(dst);
 }
 EXPORT_SYMBOL_GPL(ip6_update_pmtu);

-- 
2.56.0



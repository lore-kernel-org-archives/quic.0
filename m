Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246599;
	b=Ui+ILa3w/vemfo9aSoXPnPor+LanXHO4MSOqbVWWbYLAxLHGVlVQVhKaH5wghXiglu2K
	 Xoz7QGN7rhvDsBT1OzKAbosMIL0D+1/e5ZfxRgORWAOCTjTLvkKj96lm/GXLMOo6+8UOY
	 yxe6b2PbGkt1sFQyaZ9xhj3rEkriaXGzo5s/qfQcQEAT1vvOzOahk2tZYrIcVcjFzD9mz
	 BT/f5k1gCWoInM0vY4rX1E3g4nlKZc5Ph5l53mpoY6f2BXS9s551mDEURLVrmoV490KlK
	 WTD6NXiEe4my3Ene8H5WsVNs1iHgVCJN6BJgpQQkHyso12aTgfvOS+1A1whPACEaPng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246599;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jv3BkcNHIxVXHz8mBbkd+Acs1B2ij5GBbg1gZw+Gjuw=;
	b=ODjXYGrdDeCEeWxNq1iLirkErLRXeapxK7AlRlh9+B40cebziwAKNAcBAujaJw9JnUlX
	 wA/vU0QteDqrL/3zJ3cjafbelUjujsVTHM2yVH1oMznW0Ftgy0LAIVqdX3IyXyell1Cdx
	 VtofC938/YiTkku8yZ6+JOHjqM14PVkIPyMJkPNpzVLHYbF3Fg78SvEG9ePV/Z5HNvVW2
	 17RD341/nSFLM6WxNM5/39+sHmGpVXZTL+xHE5Whg9Qiolg4fIE+0BCTG9OakilwbFwMr
	 6BqbY20E1uEWWBSQcBJpyZbZ0uhIJh4IQ3s7dTbRm5s+9un8npJb6yesE3wQaYjZrzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yp5d+TGv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3971606B0C1;
	Mon, 14 Dec 2026 11:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yp5d+TGv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797246599;
	b=z1vh8oxLzJLmT14VO4IlfSUkocHFh+NdU/icC3UvBTWNXkOrrFnM0dFlanoKnq321L1e
	 kyABUdTtoWQHHUWxtbVuUBpPLvgndRfCsNbjQo3n7yvVd5H//nWYP5YaWeKnhY42APbzg
	 V0vA2WwtisfHF7wvoHWiOBrWjFWsQzkcSsJuPz3+I0o4VxVPK2Wx8VW5/3I/tPHPtoa91
	 XwqDxdzKu4Q64fKf604PFfFd0M7oalYN8oNVAIy/anc3cbJx+rMZUOUmfqQVVT3Gt4t28
	 NxWWRhQjhtjDWNnMedNwX+wVfKLil7Ebgv6nnmOR5QpHYDLTpIBHuKNYnoVidd3/bHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246599;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jv3BkcNHIxVXHz8mBbkd+Acs1B2ij5GBbg1gZw+Gjuw=;
	b=exK8p+TbPbHnEOMxbxoMhOvw6MUIbSvNRGEqgASAE7SX+Yie20CP09SgAXKGOzGkTqA1
	 u4uE1R9j2qNsJxErykaJ/kVXZPvW/qrSNODFoCbDrppTicWT1BeyRjWAEIcMK5IDLImPA
	 egs4C45smBb0JvVpsDO51BNqPVaSCkETXQ7FXfTa3A5ynWgZsPWKYFd5C0P1gIoCEJpL+
	 6dstCzMBGxL5sWVkLb/JjuVuQLqs/W3FcrtqHsPj/IJHpuLUBHbsuEFoYCl8hUPKNtmrd
	 id2Zjcmf/r+oU0J2AtaI5PVe80cs1dXJSnU/tS3D0hSjuW1b3hs3ojW1zxGJhO01IJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBD7F1F01563;
	Mon, 14 Dec 2026 11:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246599;
	bh=Jv3BkcNHIxVXHz8mBbkd+Acs1B2ij5GBbg1gZw+Gjuw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Yp5d+TGv7Vp5F+gzA6QHcGy9MUXgozLjH5S1U+MRmwIuFm1PTAAKV5gXFrawg0rcR
	 hMD8NotFmDlofv6XIJPTNWeHGWjIzLv2FVB9f/uMjPRyiZg0N4EG8Bu92SlkjheSZx
	 IW4d9gcLIFJ61kASa8j4QKOGJcDTRjJ+A6tJXwzqL+1cYQchHkhJm7hsPLmKWPopD8
	 pMroYf7eU2W+jVWc/AuyoGQ8Tlp/S3ew2AKyq3aCsQk3lr5HP2PWvYWVdqMUCuWzuJ
	 QN7U4wbeADgcaNAXz4p2KXzvFPMo13UBsZhXZFcBzkARrmpl7UtNWyDc5TXv2LJ5Ae
	 w0PvGt1OIbh/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7AB6353B1C;
	Mon, 14 Dec 2026 11:09:58 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Mon, 14 Dec 2026 11:09:57 +0000
Subject: [PATCH net-next v2 2/2] quic: do not confirm the neighbour on ICMP
 PMTU updates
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
Message-Id: <20261214-ipv6-pmtu-no-neigh-confirm-v2-2-fff8fa689613@jamessawyer.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797246597; l=2034;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=nqzcmMjhs1WyZcvn6dwMbHuXAcXkmQkz4oxMdI/yWcE=;
 b=HKn3U4M/ak0sps6stZG3Spib+vFzIXwVs/1Q0qkTuXUYwCSxGAaD6SZsKZ4l2AT1ndX4+4dhc
 z5cDn5JDhyaCj50AEgj70uDUcqh6Q8GoWvpGNWA6KUc2ekblwheYK06
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

quic_packet_rcv_err_pmtu() passes confirm_neigh = true to
dst->ops->update_pmtu() when PLPMTUD is off, which is the default
(plpmtud_probe_interval 0). The ICMP error reaches it from
quic_udp_err() after an address-only socket lookup and nothing else:
there is no connection ID or packet number check, so the quoted packet
can be forged by anyone who knows the 4-tuple. For IPv6 this confirms
the next hop towards the quoted destination, the same problem as in
ip6_update_pmtu() fixed by the previous patch, and it would undo that
fix for QUIC sockets since udpv6_err() reaches the encap handler after
ip6_update_pmtu(). IPv4 ignores confirm_neigh.

In net-next this path is not reachable yet, because quic_bind() and
quic_connect() still return -EOPNOTSUPP. With the posted "net:
implement QUIC data path, socket APIs, and documentation" series
applied, a connected client socket reaches it without a handshake. One
forged Packet Too Big quoting that socket's 4-tuple then reset the
confirmed age of the client's next hop to 1 s in 4 of 4 tries. With
this patch it stayed unconfirmed in 4 of 4, and a Packet Too Big
quoting a 4-tuple with no socket confirmed nothing on either kernel.
The series is at
https://lore.kernel.org/all/cover.1797120240.git.lucien.xin@gmail.com/

Pass false, as the tunnel and ICMP paths do.

Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 net/quic/packet.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/quic/packet.c b/net/quic/packet.c
index 919745d95440..c9e5fc514b47 100644
--- a/net/quic/packet.c
+++ b/net/quic/packet.c
@@ -138,7 +138,7 @@ void quic_packet_rcv_err_pmtu(struct sock *sk)
 
 		dst = __sk_dst_get(sk);
 		if (dst) {
-			dst->ops->update_pmtu(dst, sk, NULL, info, true);
+			dst->ops->update_pmtu(dst, sk, NULL, info, false);
 			/* Invalidate cached dst. Next quic_packet_route()
 			 * during transmission will pick up the updated MTU
 			 * from the newly created route exception and call

-- 
2.56.0



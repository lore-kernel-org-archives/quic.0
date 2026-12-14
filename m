Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246599;
	b=EIqZB7r1fzS06S+osXuRJAHj8yaho500YDP6x9GAjCA7Mc0EePMefWKhYZcDc4c46TkF
	 9Qad5MtiBDf7oeohxMlh3+dQeSpHCBGuvEmYrIFSj0p+kRu+S15W8N1RpOrl3vu3rAZIP
	 av7/dMCK4qE2I1q1uYe5OhEphRPoEswzmUhnTD08xgFJaTWx+xCvdkWDyDJ7xChP0wNe0
	 w91XfY6SJ7bwWrdsICs8CzgPuMQdK0rAB2plXamqPChbjvK2EODeopK9YQ5ZowTv6fZG8
	 ByCTjC8xw1ANN9JqfzV+htMhWXmZcA4T07naYt4KOMoAFKZ9ag8KLlv7l8l8PMqyMjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246599;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=KljZ25lZ0E5crux/mjjqA7RltOVLzTZ9BX5GrFrbz/Q=;
	b=RimVzwlW2ilfcaXso3leWSl3QBFabrEkGFECu4I0+mczSL5/APJCaDfLHKH8tL25L3Fx
	 WCVGUoJV5Oq9DNDqgA68y4nexPu8CHf/yqjn4yQIDFglSExeSc+2BudHUB2fk7N21Sjht
	 3TL8DlxPwaIil/pkiTg3snOEzlKpx7JNBiqezZT9ZPfuUbvUe8Dc7xc2QnP4rA2QowjGB
	 RVbMmbkHRHP99oyORjxZLzKGpLgRJAVQmWoxVnDLGbhKIazWCFlL2QSZlJpO0//mB6FpI
	 /yScr2Yppk5Zo8aWx00GlQDIa/Eb2anCRu/sAj3WXyV8oqqSJQzAY+icpLVccxm80qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nE2su1ex;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE2A606A32E;
	Mon, 14 Dec 2026 11:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nE2su1ex
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797246598;
	b=LmJZyCJgvavqGs65/iu5ANBvLw0Nk6XNuzBkdJOMQFyCK56mlcOpm/FihwO81ET17W1/
	 X/cDUibUyWto8iUx+mwYYTiur/gtkcdvKFsuCWMRfYDSZDiGgu3XIhi2JFdvxzJaaDtSh
	 lfy9ipwi7eNL8S9HaxU322BjCvtjkh63Awb/xksrl/ZIaAzGzxxNP3ENtWdjQv3PDqr35
	 Qprtyi87qcP+HdbsRy/HK1S4GpZ3K0A/U75ex0BYyuTkm9p+5pPnthFJC3qNXthhJcB80
	 sxf5QZGn7LMhp28q6668HJMcSS/4I4x6AifSUYWwSnkoTps+MEKKL0bJmsDrDLjo5Ng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797246598;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=KljZ25lZ0E5crux/mjjqA7RltOVLzTZ9BX5GrFrbz/Q=;
	b=xx5IaI0HvIfjWzteStPWAmgU+GwKJdXnarqIe9p48ZQWJV1pc9zCAWMMUh1oIElZ8WSZ
	 DLJmQT5tBwsx0COMCbiHjiJlLCaxiyBGNYdei2TG+VV9H/3giXlWWUanuVDbe/KEINAZ2
	 FlX2sdQfSs/858DvHdKYGADRwBrNqBYmB3p89V48p+BE3Ynr7kOnAcjVizixJfaeys/zW
	 7uU7FoLXSs2iA93Qqq/zaRTgTOxVtusUWfnvVubuN0GmH9zFpNJri14F5BUHCsTr6R4ud
	 f9brkLCWH1PrKxyYj+fMvLfNHdLi39Ho1zUxmXkkh6ynweTdKmhFnmiQtSD9wgxj9qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 330711F01565;
	Mon, 14 Dec 2026 11:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246598;
	bh=KljZ25lZ0E5crux/mjjqA7RltOVLzTZ9BX5GrFrbz/Q=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nE2su1ex3lxy5b+/R81fvss+N6j0IkwOjk2mEka23bR9vWMe5R42xKgNKoG4pywkP
	 UUG6fnumrJgjGOm/SgSnSMFwDMD/H/iI98txd3za4bbxYiU2QnuBBwCO5nQdqbyoeP
	 e06o2eXnn/y9WvDB8F291sqMPPzf1Agm81tJ/wKvNNZMl4f1mygbHWEdkCJK4E45Q/
	 crTZV0zEIlrxO+tIE6dKkjL/4KNCls4D05ZpzSw5rJbJZ8CvT2deJjp8svYnDt0nvh
	 8ZUSAM0McWh7S9VSh3I9vUeKdie3gkxe68Lkgy7fIrXMiJErhzZ3KrrLTdc1IueIFu
	 iv1CkUMV35aEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85D2553B18;
	Mon, 14 Dec 2026 11:09:57 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Subject: [PATCH net-next v2 0/2] ipv6: do not confirm the neighbour on
 ICMPv6 PMTU updates
Date: Mon, 14 Dec 2026 11:09:55 +0000
Message-Id: <20261214-ipv6-pmtu-no-neigh-confirm-v2-0-fff8fa689613@jamessawyer.co.uk>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBREr2L+2k9ogwVdeQ/DAsoHPoaWtAUhh
 LsLeAGXk5l5Myt4ckweHpcVHE3s2ZpdyOsFdFuYhpCrXYOMpRJSSORhUjj0YURj0RA3LWpranY
 9ZiopqluiyzSVsAMGRzXPJ/wFhsIenwPkP8ePZUc6HOwj27IP1i3nj0mcjX8mJ4EC4zrOYiUzV
 ab3Z1f05H3xWchF2kbjG/Jt274VMUMA6AAAAA==
X-Change-ID: 20261212-ipv6-pmtu-no-neigh-confirm-864ad54cb772
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Xin Long <lucien.xin@gmail.com>
Cc: netdev@vger.kernel.org, quic@lists.linux.dev, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797246597; l=1023;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=QIAHsZ39z2n0MLWXRR2616szA/setWbEpiyWMQNysi4=;
 b=ji3+pOLK1v7asNj65bsUOwO3cSg1+TTE1HJ89fG/SWl4J5QU7z93EWaJiXW/+ZLjJL/09FMKo
 3iqS7LZMFdjAbYtothyVXNNYMjsst8K3UPT1Oy33eEsfgNT2k2tpRQX
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk

This applies on its own and on top of Vladimir Vdovin's "ipv6: Cache
pmtu for all paths of a multipath route" v6, which changes the
exception handling in __ip6_rt_update_pmtu() but not the neighbour
confirm.

---
Changes in v2:
- Add 2/2: QUIC's ICMP PMTU handler confirms the neighbour the same
  way (Sashiko). Not reachable in net-next until QUIC sockets can be
  connected; tested with Xin Long's posted socket series applied.
- 1/2 is unchanged.
- Link to v1: https://patch.msgid.link/20261212-ipv6-pmtu-no-neigh-confirm-v1-1-0f0806286b79@jamessawyer.co.uk

---
James Sawyer (2):
      ipv6: do not confirm the neighbour on ICMPv6 PMTU updates
      quic: do not confirm the neighbour on ICMP PMTU updates

 net/ipv6/route.c  | 6 +++++-
 net/quic/packet.c | 2 +-
 2 files changed, 6 insertions(+), 2 deletions(-)
---
base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
change-id: 20261212-ipv6-pmtu-no-neigh-confirm-864ad54cb772

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>



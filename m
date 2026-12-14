Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246718;
	b=Sek1pYvcjE2yMSli6vRZIDLuDIeKJxUlaK1vR2vol2QsN4imnZ/rm6q4kYApdH/R5MDK
	 xKaZDRx4WIN1ej4kdeQPNjT45dsc0KEMIdKyH0RLZ0pTbDGlcnvd3NSBIGglWnO9PX04j
	 q3qCTeOvMENQGghd5xAYP8wTz4Yd0OFAPUQqAmfXbGd8Y+eKwtLPqmlAnecl3rLwD7bU7
	 YEKdO/wYwN5spyEENkOWMhZkSXm435Z6oHkp6sHk/cnnR807ioUE8YzwL1kx4B6+1le6t
	 pgC4OaKkeMQJUf1n334XCChhlz3IgOapQ6poIXTrHFX2yBJF5O5k6W/tbSf/4Kf18mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=3tjIEGdfGV8rPaOHMK89EPR9HKaaE0CI2BuhjaHDusdnoYdqQo7NzgjOXu8ioghMuQi3
	 Modhp35wc3QE9QXO0eJR1PXjt2zOr0PyoUZXpe52BfLNsg6YTWWK1k1sCwc9dKO9wJgp3
	 +r1x0Df47Mr051zlXl+O1J309qsSrby/qVLpPmJ8wOPS+3wLbPu22fDAataP/fSsY9Iv8
	 hRfYGKTqPShP5zHAE2bcJuTS5sgBdhreA3HZ3z2JoRGpxC+/MdZ7/kk0Ke1m13F+ddQvr
	 rzo/CD3TFMjZs246ow6p9ucUxkrAEIUxBTDb0pBdAmKmkmuZ1r4hMWEYVUzl//6a+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMhaTQ+b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9EB606A6A1;
	Mon, 14 Dec 2026 11:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMhaTQ+b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B0F1F00936;
	Mon, 14 Dec 2026 11:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246718;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XMhaTQ+bEsejzABzmXHXU04VeAfy9Tfc3FBO+1aj+4zswh6nwItBffm7Tt85m3Hhc
	 raH4L6AVC4WhhF3Cz6pM1ZOvrgwNmsHrMCBtaQhqPujb0QldOLIHmo8oLmqeaf1PbZ
	 yt+B0Gs6UtOUKUjCveQc+aUrh9smTzxTSYmbe/QQOhENSxZ6ALEiNplfMqglloA0hM
	 P/o3/nr1v3Lg3aM/6i4yKCLbmrHJy7zjfpsYhFpfhNc+WPRxhyE/bHfVZ7CJ5+3gzj
	 xr8fYENn6efBp/MczDmPxLdXNa7ZJCipAHIHT0qA4WMVqJb0tjNWPL2vYrfMq9HeGm
	 5PxkQur/lPPfQ==
From: netdev-bot+sinfo@kernel.org
To: james@jamessawyer.co.uk
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Xin Long <lucien.xin@gmail.com>, netdev@vger.kernel.org, quic@lists.linux.dev
Subject: Re: [PATCH net-next v2 0/2] ipv6: do not confirm the neighbour on
 ICMPv6 PMTU updates
Date: Mon, 14 Dec 2026 11:11:57 +0000
Message-ID: <179724671746.3294.11974973003305487331@kernel.org>
In-Reply-To:
 <20261214-ipv6-pmtu-no-neigh-confirm-v2-0-fff8fa689613@jamessawyer.co.uk>
References:
 <20261214-ipv6-pmtu-no-neigh-confirm-v2-0-fff8fa689613@jamessawyer.co.uk>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: quic@lists.linux.dev
List-Id: <quic.lists.linux.dev>
List-Post: <mailto:quic@lists.linux.dev>
List-Help: <mailto:quic+help@lists.linux.dev>
List-Subscribe: <mailto:quic+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:quic+unsubscribe@lists.linux.dev>
List-Owner: <mailto:quic+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

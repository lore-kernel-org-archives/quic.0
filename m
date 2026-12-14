Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797264765;
	b=GALAuS/3+LaFWX8FZYgmO+SuSqIb/xi+rwsd/r7cBD/c29TauuGAj73IA90uQVr2KOzC
	 eGX8r29v2vj/saNWD0aUGlukXJDYKy0E4bB/cfd+F432C0HgHpT0ffj62Z9flMOH9yX95
	 TAuc/aU2cyPEzqdsG/+io3TvQ3IgHSmGJuZlkakMRqmzyYCyhwsFWX2li5Y4qcSRU/ym8
	 E5ud91ylO/I9JQJhI88vStvEHmNIpC6iG0s1PM3LytUcO1+TBsd6X7Sx6C+bE6SLruaw5
	 HzMoXCGjxhUxso4VjaqV1A7lmuPiq3O2RaEJ/f5cRiew/eFJQBcdYoQws7AVFY8ipKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y1woXg0ifmqrEMI6NzljPDRMTFmZvEd90sQE2Gwx/Jw=;
	b=04e4i/h+VkIOMJg1XDo4WKNBZ2605BMSPAbx1IxJtYlBH1vBCi2+3TzpGhUk0lkJUC1M
	 R7WWI5X7BovJrjkUH+DsU+qgO01TmxIyttA6qvQLEhAaxamREiXV4N2ACwohEaehf2zNw
	 eouA1sI+3gpZdbrWqFO21I6TYmfdq80GGF1OIdGiH03eZf7FFbNepdiDPyJCETzFyqi8x
	 zlNoOkHetaTJ8hs5sQJ6dtPWKFMhR9GxTTdjtc//7P/kutpC7OXoJunyWzYiUCkv0zaH6
	 vQbcA9GA45KMblbTroICqNz7D2cHNMOwx3MNWHNqfUfzciRr8wLM8gGPRv7crLS8QmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eh7Wp66f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4E9606A338
	for <quic@lists.linux.dev>; Mon, 14 Dec 2026 16:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4E9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eh7Wp66f
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1787038b3a.3
        for <quic@lists.linux.dev>; Mon, 14 Dec 2026 08:12:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797264765; cv=none;
        d=google.com; s=arc-20260327;
        b=owl0ytv7rfuTc8mwialOnKkQ1SCoPL6oTQOwqGA65+2acDsPO+DHMCGXn2mFE4RU2w
         ACbASPREddLWElQCJIa1lpVxf2cIuKvwOkghFf3C0M7ZFh49bqIrHaBfQsc+8pempT+G
         VrQY9izs8zARB6duT9aytc3ypVdt6yK1KM+O/l3hu+E+9Gnxw6lfakYr0mbprRpuzENY
         yKBe4AQ3bMLtSMfahIDS8t75TfI6/r9hTNlgo7fhBsRxP56Zoqbw3obTAz6dNhUCA0td
         w+/ZXuR5Ee/5DrrzT3q9T121aC8spIR7xCWDhHVCWmvcYHk+aSHn858Vka9AlOzuIdiR
         QZpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y1woXg0ifmqrEMI6NzljPDRMTFmZvEd90sQE2Gwx/Jw=;
        fh=S0xFA8PAM5jjzNX8l/tvR0FSoSMD6GJ4dhXXR+TnBxE=;
        b=lOIT7uIqh/96psdC/EJ/zguRVgnK6G789Uy1fbA1lcEwmk+j7HMtgjBh3lSUR9IM+D
         YUCuDNeDOnKFIJQ9Ik69xmAA5K4zDL/pVdMWOfOpjSp8JcCledHATEcoXR0jwY4ddAYv
         ggpcq5yMPJEMDhJksU5c27boIXI7sB1NdFXp/TrwI4ZuXMhpGpq3l/T3C2yaGEe8fX7O
         pOB8amC0ZLiGQHIVu57PtuYO0IGk7BC1eua9FU5/OmiebDH0Q9FH/ad972JYvvqPxkEx
         /O7py0ZusQa1FDE6VRlqpjDcmBJdmAqldBCrVlVlyw2OIK8rthjscOuF4+t39B8QcqhT
         82zw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264765; x=1797869565; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y1woXg0ifmqrEMI6NzljPDRMTFmZvEd90sQE2Gwx/Jw=;
        b=eh7Wp66fTHqEACwJ7Ej/WqPsBLTzQp7eVbbGefqC2deTCulkCvUX+KqskfHK6xN3XC
         s4CclHqJlUTE8lWiin1RJlHGi5nO89NB/2rjamJoEwipGI4TuT63Msp4NhAVcJSDbUu+
         /rDwoLy/a/x/kr4nVh3+r6EqPpSP6+cRIGhCNNvVaAWVFsttMCOeshZ2fXZYcFJWw6g4
         AHwaVLynKRslWAOyrtuAf8/99QN/i+g7gHqMNV1n5mEyyW0ztqDS2KRFkZXquVmYmvbn
         ehxFMIKG50G4s9IYeSpj6QG2vyGwThIZgJ5S2+thE0BjEgEuwSicdICJwJvRGgsxJF6z
         1T3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264765; x=1797869565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1woXg0ifmqrEMI6NzljPDRMTFmZvEd90sQE2Gwx/Jw=;
        b=sK7QIYn4Jtipm3XSbleBzC2I88LoG3NV+PQq7yi5VJrK+7T2qGabvj07kSMpJt7O4v
         6PrVn/LKbbtIWsGrC35F+mA2KsfnqKcvEnGSifxB5egPgDCF7irWLblQVSnydLtdPeL3
         s0aXqJ5RfKfnkY6wKP0s58Ovj7K0yqgZ55V8fANFp79FrXhAWrpzRFrP6DYDZYT/HEoo
         Se9uQkxx5kTvLUP7M+05G9CsAy9+rlHWxOasX53KK+tUTHERoQuOl3HlnF6YpbnFD6xG
         SHfC4rBYDx5GTNk20ewMqhI26w3UfblsIMiFi7O5DmBf5BlAfMgv2MVttnpAlPWI/K0O
         QF6w==
X-Forwarded-Encrypted: i=1; AL+hErH0oHYOnOsn00Pe0In4RHGMt2kMCElztL5zWCqXPJUBnr6DtkYGIOr82VKizzX82PGCEdCa@lists.linux.dev
X-Gm-Message-State: AB4q+uFlmnShxSicjCMZyT/ogtpVQx+vC3v988ATKnyz5d/eUY3VoAPV
	8CTXCHkkWaQ/WUING7SKGaCF0qldKnfX2x0Tbj+odakIGS5ndfnVDaqIqHL75PDGKMvDUDHWAo9
	PLjkSuWPSw6W3+5nNpjT/vedu/gZWi8k=
X-Gm-Gg: AZFdTZeyRj6f3j94+rnhtFXwxd5RH3bs7jqLMadL2X65fDXAMT5jkK5vzclvrk2+3/L
	htF/TAbWFI4RAtLTkZqL8ltJIlvovs6h1nyAUvqJaA0FLDymPKLuCQvgDQjKQPNFue0W55/oZ1x
	+66YWS4R+27g93kRF9sSSFbjlnNnh902y+9PRQvOl+xqNV2c+WK2EgY/eRXdWQ6qoF5NVjfAQO4
	ZBGgzoli2C2Az26g4Mxdvv0/xfaBJUiCIS3AfZi8S8irfuM/CAQq8WEjxwE5ZZsa2sGqwbWUqk8
	+H5CnsQiDsIhKeXLq6CzDXGtG3WoNVJ6xcpsIKqo2P01jyAkJb7vtLdtx9Uq49jbIHzuCE77kAc
	0X4eXlfrGcEt1F8YftKhGlrbP3OV7ZkIqoeRfGDEuh2lqrZfOsBpE+RjE0FIjEc774qmnZfeqak
	lH83mLATJVdpEJ39hWOUKqB330++NXV8MLNYBc
X-Received: by 2002:a05:6a00:8007:b0:8e1:5aff:bf02 with SMTP id
 d2e1a72fcca58-8e9e6fe020dmr5267436b3a.4.1797264764580; Mon, 14 Dec 2026
 08:12:44 -0800 (PST)
X-Mailing-List: quic@lists.linux.dev
List-Id: <quic.lists.linux.dev>
List-Post: <mailto:quic@lists.linux.dev>
List-Help: <mailto:quic+help@lists.linux.dev>
List-Subscribe: <mailto:quic+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:quic+unsubscribe@lists.linux.dev>
List-Owner: <mailto:quic+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214-ipv6-pmtu-no-neigh-confirm-v2-0-fff8fa689613@jamessawyer.co.uk>
 <20261214-ipv6-pmtu-no-neigh-confirm-v2-2-fff8fa689613@jamessawyer.co.uk>
In-Reply-To: <20261214-ipv6-pmtu-no-neigh-confirm-v2-2-fff8fa689613@jamessawyer.co.uk>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 14 Dec 2026 11:12:32 -0500
X-Gm-Features: Aa3M54qNOsZtXDsgRFg7x7tL5zuAMOQlOJMhASxzf1Ti33F5dPHXfSP2RV2eU9Y
Message-ID: <CADvbK_e1owygG6h44rs_VTHurygN+0pmv07LDmtk89o0Yk1B+A@mail.gmail.com>
Subject: Re: [PATCH net-next v2 2/2] quic: do not confirm the neighbour on
 ICMP PMTU updates
To: james@jamessawyer.co.uk
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	quic@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:09=E2=80=AFAM James Sawyer via B4 Relay
<devnull+james.jamessawyer.co.uk@kernel.org> wrote:
>
> From: James Sawyer <james@jamessawyer.co.uk>
>
> quic_packet_rcv_err_pmtu() passes confirm_neigh =3D true to
> dst->ops->update_pmtu() when PLPMTUD is off, which is the default
> (plpmtud_probe_interval 0). The ICMP error reaches it from
> quic_udp_err() after an address-only socket lookup and nothing else:
> there is no connection ID or packet number check, so the quoted packet
> can be forged by anyone who knows the 4-tuple. For IPv6 this confirms
> the next hop towards the quoted destination, the same problem as in
> ip6_update_pmtu() fixed by the previous patch, and it would undo that
> fix for QUIC sockets since udpv6_err() reaches the encap handler after
> ip6_update_pmtu(). IPv4 ignores confirm_neigh.
>
> In net-next this path is not reachable yet, because quic_bind() and
> quic_connect() still return -EOPNOTSUPP. With the posted "net:
> implement QUIC data path, socket APIs, and documentation" series
> applied, a connected client socket reaches it without a handshake. One
> forged Packet Too Big quoting that socket's 4-tuple then reset the
> confirmed age of the client's next hop to 1 s in 4 of 4 tries. With
> this patch it stayed unconfirmed in 4 of 4, and a Packet Too Big
> quoting a 4-tuple with no socket confirmed nothing on either kernel.
> The series is at
> https://lore.kernel.org/all/cover.1797120240.git.lucien.xin@gmail.com/
>

Since this issue is not urgent and cannot be reproduced at the moment, and
the second QUIC patch series will take some time to review, could you
create a PR at https://github.com/lxin/quic to track it?

Please hold off on posting it until the series has been applied.

Thanks!

> Pass false, as the tunnel and ICMP paths do.
>
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> ---
>  net/quic/packet.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/quic/packet.c b/net/quic/packet.c
> index 919745d95440..c9e5fc514b47 100644
> --- a/net/quic/packet.c
> +++ b/net/quic/packet.c
> @@ -138,7 +138,7 @@ void quic_packet_rcv_err_pmtu(struct sock *sk)
>
>                 dst =3D __sk_dst_get(sk);
>                 if (dst) {
> -                       dst->ops->update_pmtu(dst, sk, NULL, info, true);
> +                       dst->ops->update_pmtu(dst, sk, NULL, info, false)=
;
>                         /* Invalidate cached dst. Next quic_packet_route(=
)
>                          * during transmission will pick up the updated M=
TU
>                          * from the newly created route exception and cal=
l
>
> --
> 2.56.0
>
>

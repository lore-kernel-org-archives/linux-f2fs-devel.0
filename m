Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E841606A335
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 30 Dec 2026 13:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=EzEFIu+y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Bmuler0t;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Al0vVLHu;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BciYkyck
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:To:Message-ID:Date:From:In-Reply-To:References:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=YR6vjEN0kMs8hMKHOvwguui6wW4jGZ+gtRCAOeouMeE=; b=EzEFIu+yVCFM3lIOJO774CUSaS
	5Vm1ukfc+LosV1PZXJ7xMfIaxrZO9b5Q/KnWsGwin4c8QbCBH30vGmjM9V85Be5OuaqYxJjioTdOa
	ViL68wP2OXcNcFptKIYpalbn27VpthYGlU9R4MT+eWoAsTE5+poZUSGgsH3sTYRcsuzw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xithu-000000001qf-2HI1;
	Wed, 30 Dec 2026 13:27:10 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <nzzhao.sigma@gmail.com>) id 1xitht-000000001qZ-2364
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:27:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-Transfer-Encoding
 :Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xJu3Hvcr//7mGDzt/LRsOsSyA2z806ZveSZ6Bilu1Z0=; b=Bmuler0t5fjc3++PS+eIfDd6to
 mzuLHLqEE1MtfBesfCAuqaVwu9GSX6QxC3d9c77gNOVfBIgD9C7ICqZhlopuaIqAW9cdzLr/97v/Q
 Upv2+UTQovi7bSedQrAmd8uFfYTqtAjzd0P56fOWLN3okW8KTQWvFJ+oKaFQsNJ/H4BA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
 MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=xJu3Hvcr//7mGDzt/LRsOsSyA2z806ZveSZ6Bilu1Z0=; b=Al0vVLHujPJNOXR85DI63gOGj9
 ZsTE63XQZ0foZ7Ij2BmMYIOXUurOp7jcU4cnUEb1YYKOpZYSQp2130GFYaQctjBtZdXnNrAzohJOF
 d3DfggoqCgxfrkfee+pdobSaDqFsr4R+07FqoDNVyr5PWpfu9jWl/Hxg17FTPhTT9lVo=;
Received: from mail-dy2-f6.google.com ([74.125.229.6])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiths-000000002jo-3Tei
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:27:09 +0000
Received: by mail-dy2-f6.google.com with SMTP id
 5a478bee46e88-38d75e27ae4so456631eec.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 05:27:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798637223; cv=none;
 d=google.com; s=arc-20260327;
 b=s1MhClKugxhpvehGwZxRSukULwoP7n7zxGhkBqKc971QvqFl3A442kuoii2rWnRCno
 aiSJ1eo4i7W4mt5xWy9QHCzeSNf5Xr6PggJBGA6xa6I+LAYPkoaDAVNgASc1dghXoTqC
 EhZaroSEMGIdazACabSCd7alKKRVI60iy+inWf4zGf0cKD2TIpCry4gDEzaR90fpmTsz
 DeIbgVG4FB/ifN8Jl+i9uvYp3eLaPilMGrxZxP9RyLOWTjDMI+3jFwlGE3bwwmKHkh0o
 tjRwU7XESdtblrdNUnjDUBiqtLukoU35FbNNbHJx0ObpT6jwQqUc2LoeB5LW0ZdoKgTF
 kTWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=xJu3Hvcr//7mGDzt/LRsOsSyA2z806ZveSZ6Bilu1Z0=;
 fh=4kGbLquacslKE1JtLqk8uPufg9UJ89y4GSt8Wv0f7Xg=;
 b=TN/zBo7cL0HZZsRgcKBuP/4IalgY5HPzvMLglBL5l1ZChn3WK87/MizM7tQUMu3TwH
 HneE2+b2FGagsgK3uIkub3oDlCYFSUvTBvfab1udciGVXyrbzdKmsVBQVsv4zYIfDP86
 4UmTu4SVtriOeM/LZ+HFaPv8PVAo+L1vF8rNcXnLVUYHyYTMCJ4ka3IwwJNE86+nnNVx
 iG8NpTYfEnk/VTXgX9MtUVjw5dEkpNC53VkOkZdaUh9yubhmQyD/qyQaVhe/4qmBsKdF
 Qp83xTLfo6/cEZMH1lgNZlbdh0EBVaWXCpgLodKpjNV4gpD80XaRoai7sa3TrP4zByjZ
 51Wg==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798637223; x=1799242023; darn=lists.sourceforge.net;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xJu3Hvcr//7mGDzt/LRsOsSyA2z806ZveSZ6Bilu1Z0=;
 b=BciYkyckCLvkOvsOq5TCGDZnqAyVo4dsSdrsDQ3ekGkduK/gzVAD6mUgdnknv1UpDB
 sDzMOqw83lEtt9kDrqhuQmq1pdRjvLMXo1fqFeWAo1zv53PtxDbmA515Hraxu6YLuKZk
 ddh7wenRNI9QNeiHFXfbWgPOO7du0raJgkN0oRaJmVjLgQWVWjzXnJTqbhuMR+N1sVGD
 4lE9y/n7kRJPwJl3taeJUZfATZ3JPfDg5/7dZvObOyeYO9Lw1MjJX55E3AiRpE6cZBAW
 N0trkaK+/ZfJtYTITaXk/YIKBjfYO3aA4QO6C2K8dPiZM9zXYoJ+z+Z2uIAlpIxzNj/q
 v2Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798637223; x=1799242023;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xJu3Hvcr//7mGDzt/LRsOsSyA2z806ZveSZ6Bilu1Z0=;
 b=vPia3+7ZLGylCL0pULrZpdvXXhjcZ0BVBtXd6B4GpvLJAMNsLAL3YfKJ9geeuY1oUI
 q7nu9Yux3Tp58v9S6Zop60WwW86JEqllnEmdSbEAk8XUmkcAmetlgn4WVEcnqUyix/OD
 LDmOL/ehFMe3euqtxXFez7sy0yHaFxhl0cVotwIbU42sJYph+KGobnXtKD8fdloHgaRo
 vhQYAoylehexZNakegC/3wYnjG6JAE+MYsWAgxavAlTXAZTvkKI6iQ2TYelxwRrEYuxO
 jSORZEEVxFjR0bI+a7iHShXsg1dUj8WFncccbesGy2yJOG/0ztgqYFvgBvSaixkDsqyo
 GtzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErElTSHLXYo64mlkkZLzGdpU5hcM9gf7DHcpgJ9H4WyOWKIAXQZk0AW2/QQeFl9r1LbPwvXzr+cKJPFEFM+Y7Fng@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFvd5yB8tXLcKGptDH7pJi9wdiPnedGZc19GgdxbOkRTySxkaaI
 bk6+oeraaSGcC7rkaDskDo3IbywkcEzM/h4CLPHg6BFKsVcXUMmzcUvsSAGBlRqJRTaEJdz//Wq
 T56zXLQirzD5Upa9VpSi68jdmdb1TT5Q=
X-Gm-Gg: AZFdTZeDU11Y06Jhd3A/VQQjjLQDhNvWyXcneGWNOQcSZm9Hw6MNLBuf9y6szhcEZOX
 8AgegZKyEbW7U/+MUrYWQFF7j6/CBjTWiM+NqnxcAB+mHLXCNH2M703F8SXtC6pljcbVeiB2tFS
 yYK4KJl4zE4kJ83uBLSnVPAinvT7Cauk6r588hotPSsmDST9BStp+5DsuLJJqkyAuedS5E4DPpy
 VXu7HOJuI3CIGVlhk50/pjG4dm3w/TCmPbEhNsNAL9AQsPRCn3sleE5Jx4rYaN8O0bveU7iS/yj
 c//u1YAkC5S9/vI7IeXLoxs6QMjtWKRbxL0jG8P3PTQT7/NU3Gw/LdZGfFDBoaJGYST/4HZSshZ
 ad+Sm5vf09C9+yn1/nX99+5yPqG51wdjDfXCyw4mJipRYzKeFFNbpO9DC7o90MOvePsjj6GHnIn
 tqByAp
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id
 5a478bee46e88-38b278826acmr36311665eec.13.1798637223071; Wed, 30 Dec 2026
 05:27:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225121931.2460982-1-holyting07@gmail.com>
 <20261225121931.2460982-2-holyting07@gmail.com>
 <20261227101532.349085-1-nzzhao.sigma@gmail.com>
 <CAMB6_Zicbd0NRKabLe21xme29tGntepXuwDqqiCCrEzyDLHJzA@mail.gmail.com>
In-Reply-To: <CAMB6_Zicbd0NRKabLe21xme29tGntepXuwDqqiCCrEzyDLHJzA@mail.gmail.com>
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Date: Wed, 30 Dec 2026 21:26:51 +0800
X-Gm-Features: Aa3M54p-id3oDOXWunar5m1yqAqFJ7AKixfQPtubMjpR8ZgK3nsNTy91DpT_cfU
Message-ID: <CAMLCH1FmuYT-hz=_rxqsK-A8Nbrv3VcL4LZZjsxQRRvBPUPJxA@mail.gmail.com>
To: =?UTF-8?B?7J206rK97J6s?= <holyting07@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xiths-000000002jo-3Tei
Subject: Re: [f2fs-dev] [PATCH 2/2] f2fs: update blocks in place while
 direct I/O is using them
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kyungjae:

>> /* no dirty, no writeback tag */

> The dirty tag is still set here. folio_clear_dirty_for_io() clears
> the folio's dirty flag but leaves the xarray tag in place. So the
> range writeback can still find the folio and wait for its lock.

Oh my god, I missed that. Thanks for pointing it out.


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

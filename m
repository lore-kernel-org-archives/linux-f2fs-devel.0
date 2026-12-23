Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACE1606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HQMgP1DI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=NpdzLLlF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MZXg8eAu;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQun2HE4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=N3OXou91GhUUvOIXOU6/S8KPzCSl9HbTyqAMAUvTXhA=; b=HQMgP1DI2mlUi7
	yQzaUkxbYNZ2980mWPp01mUEjtZ0ZeGt3NZZo0KbgEiL5BXLjGJ+pCHFh/u32rCwJ3Mt4mVnZqhsp
	i9UL8t7fyU50fVak/1n4XAQcRYlfYfh/Y9Oi8E+clPNAocTAsEwpnrvMIriqj/eTMviuh+7w4p2bC
	Pzc=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xgHbN-000000002G8-3QnX;
	Wed, 23 Dec 2026 08:21:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xgHbM-000000002G1-2hLP
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 08:21:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4DQwj2Z7SV3DC6ijKyTYP/nOQ/sNnzIMpsWxoT1K5c4=; b=NpdzLLlF2Ww9FkYKGKDzXnQN/K
 auAK9CKO3uZqp+BGC9F1Nn3eLoP6e6TVzH5viYltM4j9hvMa/H6zNoOFlUjFAOD5zDOhhHDd3usXw
 Skz9SXysQkrAQGRlOO/UP8mUHDUJEK86YCSx5b5Si4v6KmCBPCkR/9MWcln1+NHr7C/o=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4DQwj2Z7SV3DC6ijKyTYP/nOQ/sNnzIMpsWxoT1K5c4=; b=MZXg8eAuBe74934HGN7P5CtTPe
 ETHs1vBxL0SoxgugKwrSCnfYokpK2rYQ2d+vUH5hmB0bov19GFb/NLo/gQp4SSHBRQg6HBSrn05Ii
 I8fzydlRn56Qt9B4C5Q04hAOWacafAlaD6y14QZ+8jXkTNT16CKEjlm2orYpONBjeBUY=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xgHbL-000000004nm-1030
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 08:21:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A1F8660D0E;
 Wed, 23 Dec 2026 08:21:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 506B11F000D9;
 Wed, 23 Dec 2026 08:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798014089;
 bh=4DQwj2Z7SV3DC6ijKyTYP/nOQ/sNnzIMpsWxoT1K5c4=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=OQun2HE4+SQUqPn1vPdL/wdqNyNpqjkg3QzT+WHcdxAlQsDOumI0EmsWSFNTljVob
 DlwY12Viw76meBTeD/Gbrwj59HlYUCbNQeMo17oC0XXO+pdULigIX92MCFU9zhC2HP
 E4BEQQ8UAW9s5Tv+neTZHPGJwcwJGWGEeqISJHVIJMkTKTrN9AHAcH0rbXRX9fxXnV
 e8gK8Gi4blXJGTkeZmFS5Ql3f3z8dTxcnxLlJ+LV3u+xYGSh/0arLwwKMgOIWcAVmU
 MT+py4JFbi2fdmJQAInN9m4pIEzpYtAUUVm+QhcDd7YeOiY1BgNSnbdBPwn0fczsyo
 3HCQXArx9m+nQ==
Message-ID: <808a48a5-7262-4027-99b8-95a6e6ee9dba@kernel.org>
Date: Wed, 23 Dec 2026 16:21:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: daejun7.park@samsung.com, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261223-f2fs-iostat-period-v1-1-6da0da21fc90@samsung.com>
Content-Language: en-US
In-Reply-To: <20261223-f2fs-iostat-period-v1-1-6da0da21fc90@samsung.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgHbL-000000004nm-1030
Subject: Re: [f2fs-dev] [PATCH] f2fs: fix the maximum iostat period
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: pdaejun@gmail.com, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 15:06, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> The comment above MAX_IOSTAT_PERIOD_MS says that the maximum is 1 day,
> but the value is 8640000 ms, which is 2.4 hours. Writing a longer period
> to iostat_period_ms fails with -EINVAL.
> 
> Add the missing zero.
> 

Cc: stable@vger.kernel.org

> Fixes: 2bc4bea33848 ("f2fs: add tracepoint for f2fs iostat")
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

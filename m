Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDEF2606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=L+mCZdo8;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YBVDCT42;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Nz0HBo9P;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpse45uI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K1jKRWH54AcwFST2UX8WxjJ5r+037qlHvTFRdIc2aBI=; b=L+mCZdo82cJbt1Ip7EoTuOMiks
	houACo6DH/SMKpJKNSPCzUl6oLlZ2HaamfizZqeslGqt+INsWn6YMZJNJhx8/1w0vzdnAvzSbNQYI
	G/TxNYPbPZMXWO4QEIDUbhUZ5vrwUbfD2AA3dafpPH7DSSiY+RgNsxs14mSaMWO5pMkE=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xc5nb-000000000OA-050s;
	Fri, 11 Dec 2026 18:56:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <sashal@kernel.org>) id 1xc5nZ-000000000O3-1WbP
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 18:56:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QJmmDLT46VkJEHILe2uT1CSm4UnfP4/46MI66l3gTvw=; b=YBVDCT42vdRmPEOvwDnXFlZAFK
 9vap9gO+tnocbe/noNar2oF5zRcJcbLlVLKA2A6usll+rt+hPSOvs29Yz9k3A8FsKD7HVgfiK+zbU
 wvW1bxrzwlDHqTSDPPiUdua2DGqC5a2OXoBL7fQNQNuk0fe4323HInbZs1I2qhvxaoVQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=QJmmDLT46VkJEHILe2uT1CSm4UnfP4/46MI66l3gTvw=; b=Nz0HBo9PSWWYpH1uUFyI8AGrbG
 WUZob2Kstd51Lk7z3ICzUw7nIxFqGD3gIy6c+cyuSTRqIj1ucbavwW9NDFHP3hBPeHQudh8POA8qU
 cAvlIwcTvE3AplD0Lb01mUc7JM61SZIdj601uK8RQMQzRcyL8Ue2ZImaGJZiNzXnfhUI=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xc5nZ-0000000038b-02M6
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 18:56:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B5B743771;
 Fri, 11 Dec 2026 18:56:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 952111F0156A;
 Fri, 11 Dec 2026 18:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797015407;
 bh=QJmmDLT46VkJEHILe2uT1CSm4UnfP4/46MI66l3gTvw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Mpse45uIjvDBzuoHUSpolMbCwlcDmYSHuvk4dSBOXTEpoFGQs5ylNvM6YbXFNsrEm
 zgzsF4XjBGp5ZOHtm0OfLAu2W6o1oeeEj57WSQoKglfAoWzZVXDlr3nhHCmgskeQLd
 0ArMQ5gWXQmxPfouQflCo7Sb6jp7Uzpzr9d/ZMqqsBrcpvDNT1Hd/FDQC3OxSv94X1
 37MGuGXvy/jq9si7cAnaZFApeqRJqeKy34W8kj82o2ByA6bfE3gh2PB7cnoIRzXRwA
 dRFmQRTFF8xM6WfJxZGnqA1aVdhNNsUMzVoGRuzQ6Yw2jCBmMcS8fz/IsNdh+T4tPL
 ZumfgTv/BjdLw==
To: stable@vger.kernel.org
Date: Fri, 11 Dec 2026 13:56:20 -0500
Message-ID: <2026-12-11-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-f2fs-61-v1-1-116ebd509feb@certik.com>
References: <20261211-f2fs-61-v1-1-116ebd509feb@certik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xc5nZ-0000000038b-02M6
Subject: Re: [f2fs-dev] [PATCH 6.1.y] f2fs: fix incorrect FI_NO_EXTENT
 handling in __destroy_extent_node()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Sasha Levin via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Sasha Levin <sashal@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
 Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
 Yongpeng Yang <yangyongpeng@xiaomi.com>, Dickson Wu <dickson.wu@certik.com>,
 linux-f2fs-devel@lists.sourceforge.net, Jaegeuk Kim <jaegeuk@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [PATCH 6.1.y] f2fs: fix incorrect FI_NO_EXTENT handling in __destroy_extent_node()
>
> commit 1f70ddb28a3c71df124da5fa4040c808116d6bb9 upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

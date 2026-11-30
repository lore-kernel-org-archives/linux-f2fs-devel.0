Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54CB606A320
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Z3yqbuCC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BfPsYaiD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=eCgzmWZ7;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoJY46rA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vCQI05sMk+kPj/1vsUEyBHMrvcMPKRwYtRcFRfqPxDE=; b=Z3yqbuCCu64m8m
	2uAIsYt8ognZYB2vdZTufkVrw5OkPOcgAc3/V/V6Q2Sci/mXv8Ezie5J1E8Lpa4Itp0WLCpJZVaau
	K9KW1Sgc3rfbtdhxqBWwjzh+wuKFM3jkWYrUym1fefOkEjKUNAjqD/71E9zNApNSpFuxs14apwW3e
	b1w=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xXxaf-000000006TD-2Idf;
	Mon, 30 Nov 2026 09:22:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xXxaf-000000006T7-0kDx
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:22:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 Cc:References:To:Subject:From:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YzcJLLxUTFTT8ZssSG75C1KBvz4iunaXFv9AWqvb43k=; b=BfPsYaiDTlFkbTuQDdGrZjwUM7
 Hw4RvBv/FDwH0+Lpj4ymHxLgn/nhdG7dCyWEtQr9wfyt4inYOlNMVYbAtByhg3hn8FW4Uuqf1J8Zd
 LkM6jUdHI/Y3oivxRVzGBWfmQn5MlcpToIu+0iblQBJo1VdK7zJaBG0gZL834ty3c6Nk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:Cc:References:To:
 Subject:From:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=YzcJLLxUTFTT8ZssSG75C1KBvz4iunaXFv9AWqvb43k=; b=eCgzmWZ7zSmbzav25mBxMW3DJx
 Aenm2UKtK03nYMpWFhe1q6UyLN1oTO3osQD6/RwOPYp/nt42LP1yRESH82e8oaGzrzSsfXB12xt3p
 AI8jFaNCiRPT7tE987yLcjlnCeZ5OzT6eqqivVb/fBrbAZOfaS01EpMms0VtEWlpJWMc=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXxad-000000000eU-3RWF
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:22:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7586144644
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 09:22:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54ED11F00899;
 Mon, 30 Nov 2026 09:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796030541;
 bh=YzcJLLxUTFTT8ZssSG75C1KBvz4iunaXFv9AWqvb43k=;
 h=Date:From:Subject:To:References:Cc:In-Reply-To;
 b=DoJY46rA4kAGDmkum+YgDSL5tLq6ytbevZrdETJY5DUrXphq8AC3iq03I7QPuBMBA
 9WJfTgk9CqjPzax9gPWipjFa+KxchooIEI3Ea9yWWYV0sRlMyPKATI8Dv2Ykj2of+U
 TYHKawikqagCEbumwMzMnbsdMEu4nGDsmPwLs3QkbIFBVDYM7Uw4tqvOlHn8hXQgoW
 ehX6ji+7Ss9ozD1mLQNl2TGOh6PMkKnfi6ogDWLpCBJUH1Re75uaoRkRWuUdaufEvP
 UUsZXy14k66lqVqQrhOFM5jI8RbLn+zyYdR/L8uocXD0yh+IKl7ovDjv01DmVRiXpX
 rmFomnDLQ0+iQ==
Message-ID: <8d94f038-0e73-4a6b-9aec-0cc74ab204eb@kernel.org>
Date: Mon, 30 Nov 2026 17:22:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Zorro Lang <zlang@kernel.org>
References: <cover.1791272793.git.asj@kernel.org>
 <98450cf50f0b962f4b6c2b0a16ec10c47362bccd.1791272793.git.asj@kernel.org>
 <awSNZ_Zn4tAT-xYS@zlang-mailbox>
Content-Language: en-US
In-Reply-To: <awSNZ_Zn4tAT-xYS@zlang-mailbox>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXxad-000000000eU-3RWF
Subject: Re: [f2fs-dev] [PATCH 11/21] fstests: verify statfs f_fsid is
 derived from the filesystem UUID
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Anand Jain via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Anand Jain <asj@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-btrfs@vger.kernel.org, fstests@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


>> +_require_uuid_based_fsid
>     ^^^^^
>> +
>> +_fixed_by_fs_commit btrfs 72de4807ba84 \
>> +	"btrfs: derive f_fsid with dev_t only when temp_fsid is active"
>> +
>> +_scratch_mkfs_uuid >> $seqres.full 2>&1 || _fail "mkfs failed"
>     ^^^^^
> I noticed this function supports f2fs, whereas _require_uuid_based_fsid above
> doesn't. Since both functions are introduced in this patchset, I'm wondering
> if you intend to run this test case on f2fs or not.


No, this test is not intended to run on f2fs (or xfs).

_scratch_mkfs_uuid() is a generic helper for formatting a filesystem
with a known UUID, so it supports f2fs, ext4, xfs, and btrfs for reuse
across tests.

_require_uuid_based_fsid(), on the other hand, is about how statfs
derives f_fsid. As noted in its comment:

# Require a filesystem whose statfs f_fsid is derived from the filesystem
# UUID only, so that it is stable across devices and mounts.

Unlike btrfs and ext4, f2fs (and xfs) derives f_fsid from both the
UUID and dev_t, so f_fsid cannot be predicted from the UUID alone
across scratch devices. This test is specifically motivated by the
recent regression fixed in btrfs (72de4807ba84).

Thanks, Anand


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A36F606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G6K6G+7g;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jOUK0g2c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=V86akSno;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHrn/ylC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FtQJPrmhegWQs/iwE9v/NgQuZ3b439C99D8RrSHpkbo=; b=G6K6G+7gDzx1Gc
	SGgQUNbIKTSYtOi0VflVpJ+ypHB4Rsq6/kN+AqEtymxEodgnvjZ9i7u0ntCfTWyRTSUKyi594G1yh
	gojOcfbFinHwrcSghTB8nZy7JqtDdkXrKRew+gYKyf2QfyHthjgyyC1Xsp3HBfMb8HqKTMEaRJrtt
	288=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGKY-0000000048c-0KId;
	Wed, 09 Dec 2026 11:59:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGKX-0000000048W-2dNh
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 11:59:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/BfnppCVUOYUfHs61sV4oMlDolQsEWjh8f1HpMsZ6aY=; b=jOUK0g2cKRLba1RWmlHwrX1e8i
 S9qicY1iG7ZCLCa/kd9mdT249jY9c6C/nNxmzjzqkNNQqV2ieuO6AcGo6L8gRB0JAIjsuO5ULSIpP
 w8DpzxFCV5hqHuVnR/zM/UogRqQeklSPNPhS6XtLH2RiEy2bMGHlkIa7BRKAFaiRbO64=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/BfnppCVUOYUfHs61sV4oMlDolQsEWjh8f1HpMsZ6aY=; b=V86akSnod9ZMRaCentOvNzR+HR
 dPNZXvE8UzoPVmGqEuRMhhTfOr59tirtJBst7Cn7eU9pz/T7Xna9sRZ1UEUc6z87s39SGIJF0AWC9
 G7sx+u8VmJm5O/aSfsGy+XJjSmIpijAUZZud9eX0Av7UCEyPJeznF+C7Zn7bhEGfmwdQ=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGKW-0000000029d-1BIz
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 11:59:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E104140A50;
 Wed,  9 Dec 2026 11:59:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53961F0092B;
 Wed,  9 Dec 2026 11:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796817562;
 bh=/BfnppCVUOYUfHs61sV4oMlDolQsEWjh8f1HpMsZ6aY=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=NHrn/ylCXS3u9NEJePtY8DPsE+ptcqz9Bee4EWitHXUPveOs73l8qiHmIno1zuLlA
 l07ymtMboD+JJLmHhx0TEYUzhrpSdLDsrg8AlMnwrZtmjVn7Up3ZJvj9PYYa+N/QWL
 i4OCR+2k+aoYXq5hM4Fx7XDHnhzs3xwQD1Wm08hCUxx5klasp6bB2FS9AZ6/rceDrd
 lWaggww5INVLLW9/znu95xSWxcWv+7o7pDqBtSr+YcFAZvolYg8ATcfyw13jyat5nU
 Iw7fN5OdYNjkW0vs3WPMZ21xyY8NfYWCahh2Eg83/fnpu+4K+HKfSb9TKU2O+WRJ+U
 OqcljQoz3QYIQ==
Message-ID: <cdef5e85-634c-4891-86cf-b60d0d1f26f9@kernel.org>
Date: Wed, 9 Dec 2026 19:59:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daeho Jeong <daeho43@gmail.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, kernel-team@android.com
References: <20261119204229.3895622-1-daeho43@gmail.com>
Content-Language: en-US
In-Reply-To: <20261119204229.3895622-1-daeho43@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbGKW-0000000029d-1BIz
Subject: Re: [f2fs-dev] [PATCH] f2fs: let f2fs_write_cache_pages() flush a
 partially written folio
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
Cc: Daeho Jeong <daehojeong@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 04:42, Daeho Jeong wrote:
> From: Daeho Jeong <daehojeong@google.com>
> 
> f2fs_write_single_data_page() writes a multi-block folio block by block,
> so it can fail after it put some of the blocks into the merged bio. It
> does not report them on an error, and f2fs_write_raw_pages() does not
> count a folio that failed, so f2fs_write_cache_pages() may not flush the
> bio at the end and the folio stays under writeback. For that reason
> f2fs_write_single_data_page() flushes the bio by itself on an error.
> 
> Report the submitted blocks on an error as well, and count them in
> f2fs_write_raw_pages() before its error handling. Then
> f2fs_write_cache_pages() flushes the bio as it does after a successful
> write, which is also what f2fs_write_cache_folios() does, and the flush
> in f2fs_write_single_data_page() can go.
> 
> Suggested-by: Chao Yu <chao@kernel.org>
> Signed-off-by: Daeho Jeong <daehojeong@google.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

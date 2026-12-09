Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2260606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=I39OFqs4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Dm+spEnC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GI5R7hFd;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJ5aHCPg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IOF73lS3ecqRNEn904wuUEySumUYzBVBEW9Lpff7th0=; b=I39OFqs4VfcAeh
	fH42w1J5S1fFklDB8QUr6uLaudfzkTRHCKzKHtqXNcP995b0xBOc8udAZ2eKFnWbxU7I7/rrTN3tO
	CKXv5pO3wbojQ76ABAQMj1TgEW8fQwi/LCwNyINF9g3yUib/oHTCnihE7MNYOEM10Yg3+waDkEL0M
	1yQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbE7v-000000001ZZ-3PAZ;
	Wed, 09 Dec 2026 09:38:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbE7t-000000001ZR-0Vp0
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 09:38:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=b120EQAstwhV39KWlGn03L5fQhRbQh3MYZHICpASQKE=; b=Dm+spEnC7Ouwdbtyo6SN2FssXB
 CrtcvvmKWeGB1k/IL1kZprm90txvMY8PY8tc5wfC/kTzT5ITcm+kPo+qr+uV7BIy8mEKEU72jGFem
 qOckPiekH4oAfc/Z2aXb3J10wq+3wa8dZehd+Y63xDGXNQRy72xIs4hUvF07l8hgaJQM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=b120EQAstwhV39KWlGn03L5fQhRbQh3MYZHICpASQKE=; b=GI5R7hFdV8OvRcp28c+gdk90ML
 Ho4BvDHC/uCwjifIrTFEi3LUV8ijon++wkqnhZ0495q1SWgiMsLy97AJNsczGQA9gHal2vQNwlNYB
 EkwjQOhCZDN43Ui2mJW0ZVKZZu6H+XqOZnR+AD0jvUtIHj/P/jlQqnyj0xbBcp9bw2o0=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbE7o-000000007u3-3JFi
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 09:38:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6A7E64453C;
 Wed,  9 Dec 2026 09:38:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6DB71F0092B;
 Wed,  9 Dec 2026 09:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796809087;
 bh=b120EQAstwhV39KWlGn03L5fQhRbQh3MYZHICpASQKE=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=HJ5aHCPgG2LhiERp2h+FGC8m68wIAm/M+BdE4R95mk6z1nCOVt7SAOE4kwjhqjgUa
 O4ZGNe1ULCzJH+AAnUNBV7EfpWIVrSZVHs22e7TSuyshf1LD/NJNsHDtb/BgflN2Gh
 qwopyBGypHWODBigJ2hIziSo12H5UuIcjoAYiIXOqOU7aEw7GZO8Fgq1GSrv6zU6SC
 T4keTlacdjUSOWIEOInokbIMM4MRQlyuk6YAZKg2HbqMVWve0J/2PGDO1D6h/7wiO3
 kuWMgOOU0Rb0XErSbBivW6VUp0qvRyLQf3l1QUss+sLDntn0Ux5eV+1ooFx0NWXPe7
 rBfFsKODCX5fg==
Message-ID: <0c41d909-c549-4c74-a21b-18783bcce375@kernel.org>
Date: Wed, 9 Dec 2026 17:38:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Kurt Lin <lylin1023@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
Content-Language: en-US
In-Reply-To: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbE7o-000000007u3-3JFi
Subject: Re: [f2fs-dev] [PATCH] f2fs: let memory-failure remove poisoned
 page-cache folios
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
Cc: Miaohe Lin <linmiaohe@huawei.com>, linux-kernel@vger.kernel.org,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 linux-f2fs-devel@lists.sourceforge.net, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 01:15, Kurt Lin wrote:
> f2fs_dblock_aops has no ->error_remove_folio(). memory_failure() then
> falls back to mapping_evict_folio(), which cannot remove a dirty folio.
> So when a dirty f2fs page-cache page is hard-poisoned, recovery fails:
> 
>   Memory failure: 0x6289: Failed to invalidate
>   Memory failure: 0x6289: recovery action for dirty LRU page: Failed
> 
> madvise(MADV_HWPOISON) returns -EBUSY and the poisoned folio stays in
> the page cache. read() keeps returning its contents without an error,
> and the next fsync() writes it back to disk before reporting -EIO. With
> a real memory error, the kernel keeps reading the poisoned memory.
> 
> Set ->error_remove_folio() to generic_error_remove_folio(), as ext4,
> xfs, btrfs and others do. The folio is then truncated at the time of
> the error, and f2fs_invalidate_folio() drops its dirty accounting:
> 
>   Memory failure: 0x742b: recovery action for dirty LRU page: Recovered
> 
> madvise() returns 0 and nothing is written back. fsync() still reports
> -EIO, and an atomic write with a poisoned page still fails to commit
> with -EIO and is rolled back.
> 
> Found and tested with the help of an AI coding assistant.
> 
> Signed-off-by: Kurt Lin <lylin1023@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

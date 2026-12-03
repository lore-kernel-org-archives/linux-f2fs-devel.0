Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CC6606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Thu,  3 Dec 2026 06:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Enm2lJm9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IcTaxcpV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JrC93aLZ;
	dkim=neutral header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wdWAi/2p;
	dkim=neutral header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wdWAi/2p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:Date:Message-ID:
	References:To:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OOg1O0GMp3tZu48EXQM4oJT6ywe2LMFErcdShKfMXcU=; b=Enm2lJm9QIpnzN
	lOw9w5j6/kqrcHEBMmU7iwx8svaWqXaH/HkMGMprg2YExbyvCuBpTYMdSKXC2B/X7stJQJElhNIYY
	J/bn/xQINehIkFurMJrPiDGCqjeC9Wdu+4txEox8AWDX992A1L7m5lK942k475d+OOecoITC5kqY1
	dtk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xZ0Th-000000002Ao-1Da4;
	Thu, 03 Dec 2026 06:39:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <linmiaohe@huawei.com>) id 1xZ0Te-000000002Ag-2T3k
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 06:39:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 MIME-Version:Date:Message-ID:From:References:CC:To:Subject:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h0E7gtvwDlU1s0XQQG4E9CfB3MaDFbZYJBgfnFlzdLs=; b=IcTaxcpVFpe+toZTfPk4+st324
 LpaZxCpGJxk46Q/tLEOAh70LGOI68ZC5767DBV8chgwWfy20qldAWiCHkOIeudUdPedwY0VH1eDQi
 aTI9cKFYomlAq3AnbfLU+z3VUIQ3eaOpJ9Jj8NozDdNjw5QSzs/QJ4CGgGY4OkXW3DMI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:MIME-Version:Date:
 Message-ID:From:References:CC:To:Subject:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h0E7gtvwDlU1s0XQQG4E9CfB3MaDFbZYJBgfnFlzdLs=; b=JrC93aLZj8vHNs00GEuPzE1DI0
 nr7b1T/tPb4XQdLZ3ZiFw3kWbMSRW0zFUzFSi5mbDuKhHnOdE3Q+oLUFm5zW8LtSWX+ZuXLqQXsIE
 Zs4PeKXh3eEyxKyVEW9R+WjnBg+t3g7TzpOVAqJegTneWRXDaTqVYopqwLBGsY+NhXyo=;
Received: from szxga04-in.huawei.com ([45.249.212.190])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xZ0Tc-000000003ki-256q
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 03 Dec 2026 06:39:34 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=h0E7gtvwDlU1s0XQQG4E9CfB3MaDFbZYJBgfnFlzdLs=;
 b=wdWAi/2pUXzoSlbdjLQT+MIqc6iUuPK2rRmnFgoqMGQMUUYMbCBkDQIkvShkw39+BUgM2XiCU
 ADibDmnIn2ijz8bow9tH+w2UU88nbRnU56My5aGHAlnXP+hH4L5aRCZynPAfqPaLeTlUtoY6NYB
 qbL9LYbluSxDZJmr+Cu6L6g=
Received: from canpmsgout05.his.huawei.com (unknown [172.19.92.145])
 by szxga04-in.huawei.com (SkyGuard) with ESMTPS id 4jg4j81jb9z126MMV
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Thu,  3 Dec 2026 14:39:08 +0800 (CST)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=h0E7gtvwDlU1s0XQQG4E9CfB3MaDFbZYJBgfnFlzdLs=;
 b=wdWAi/2pUXzoSlbdjLQT+MIqc6iUuPK2rRmnFgoqMGQMUUYMbCBkDQIkvShkw39+BUgM2XiCU
 ADibDmnIn2ijz8bow9tH+w2UU88nbRnU56My5aGHAlnXP+hH4L5aRCZynPAfqPaLeTlUtoY6NYB
 qbL9LYbluSxDZJmr+Cu6L6g=
Received: from mail.maildlp.com (unknown [172.19.162.197])
 by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jg4hQ3P5Lz12LG5;
 Thu,  3 Dec 2026 14:38:30 +0800 (CST)
Received: from whupemk100004.china.huawei.com (unknown [7.152.185.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 0D60940579;
 Thu,  3 Dec 2026 14:39:14 +0800 (CST)
Received: from [10.173.98.163] (10.173.98.163) by
 whupemk100004.china.huawei.com (7.152.185.74) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 14:39:12 +0800
To: Kurt Lin <lylin1023@gmail.com>
References: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
Message-ID: <45aac4ce-c2f4-f513-4f2d-958c729b0db9@huawei.com>
Date: Thu, 3 Dec 2026 14:39:12 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.6.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
Content-Language: en-US
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemk100004.china.huawei.com (7.152.185.74)
X-Spam-Score: -3.1 (---)
X-Headers-End: 1xZ0Tc-000000003ki-256q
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
From: Miaohe Lin via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Miaohe Lin <linmiaohe@huawei.com>
Cc: linux-kernel@vger.kernel.org, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 linux-f2fs-devel@lists.sourceforge.net, linux-mm@kvack.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/12/2 1:15, Kurt Lin wrote:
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

Reviewed-by: Miaohe Lin <linmiaohe@huawei.com>

Thanks.
.


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

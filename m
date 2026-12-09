Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B4E606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=juLQnP3L;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=g/Jsya3m;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Tjj6Fqll;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2PWAdMw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d+QBp52sMVT3Diu+Ipwyee5r5qYRh3wJmUD78SCau4U=; b=juLQnP3LSfAdxG
	kYYrKjSIntoGw0xYyS1WXwP3jemZqFkEthnCvwBj5DRuCRq/2GC7ro6yAQlqcg0zme6/qTDziOSwr
	I7V5FduAN1TX7IMgx8+AHxd3UkkkE47ay5df65F8wRtpdspmC1H9zIjJktn/sIAbjvYm6xnSmhTr9
	JG0=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGh2-0000000040y-1Nod;
	Wed, 09 Dec 2026 12:22:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGh1-0000000040q-431A
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:22:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l4yITPTBD+SLvCfbdYB2Gbx8tkBFBRM2vzjJXNVYJyM=; b=g/Jsya3mCi8EzMv813SC0h3jOJ
 EpGk8L0R8Aw0txG9JWdjPogkD1NdwgW333yN+PoIvKFB2Zu9SI2HmeD305+rxMbM4EbXzyqNYP6bD
 SpAZFUfI/bune5tHwXeGXPhuhM2e4yjNA+WiJ8wlQqCSULudYBoEzr7mCpFBzgMz1P1k=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l4yITPTBD+SLvCfbdYB2Gbx8tkBFBRM2vzjJXNVYJyM=; b=Tjj6FqllhAewkY0GIe0zG3+BNd
 UoPWVTDI8MMjRlXDKJ+wfr+q4u4NUO02GiSYdADlMVUQAM3SPGGzy2Z3TLce9ITs9gsPDEUCLealF
 mNJ1fm+wWgDKH+tev6T4/gLvbn3naImwNB1k14SaK3qIpSFsdEQOEmjbweIxpY3HV0f0=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGgz-000000002a4-0mb7
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:22:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DBE8E45134;
 Wed,  9 Dec 2026 12:22:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040871F00936;
 Wed,  9 Dec 2026 12:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796818955;
 bh=l4yITPTBD+SLvCfbdYB2Gbx8tkBFBRM2vzjJXNVYJyM=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=W2PWAdMwgryEzCjY16J4472XiQAht2Vd7twWpadf2YYYVWSprowxrE0ir83hhJJiL
 /8OeZnmxkaXm49e2ipY3IphQe52TrYRomSUQ72DkMS3qF3sP/MtSDIZnQe8VsvQwXE
 X0JEROzUsefbPesif+O99FRrwbjblPyMpz6CBi2aWbuib2/xBnI+B9uUANZY4mRjZn
 xVrqf1J1HzJULJ1QkIJEyaX9paHs2zbvPKrcO/X1fbxR7baTOwG5kP8wCg06JJiyyT
 KVg/58cwlO7JDBHMuYDT8g+DXydjYzKk6rD0IU3/FYDnc0hkZ4EVGR6uxLfoQfDQSE
 0tnrel+S5KDYQ==
Message-ID: <286a9ab2-a2ce-448e-986a-2bc9058320d3@kernel.org>
Date: Wed, 9 Dec 2026 20:22:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261117173757.15066-1-dennylin0707@gmail.com>
Content-Language: en-US
In-Reply-To: <20261117173757.15066-1-dennylin0707@gmail.com>
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbGgz-000000002a4-0mb7
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject immutable and append-only files
 in move range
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
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/18/26 01:37, Hungyu Lin wrote:
> F2FS_IOC_MOVE_RANGE only checks that both files are open for writing. It
> does not look at the inode flags, so it replaces blocks of the
> destination file and punches blocks out of the source file even if the
> file is append-only or immutable.
> 
> An append-only file can be opened for writing with O_APPEND, so a user
> with write permission on such a file can overwrite or remove the data
> that is already there, which ftruncate() and fallocate() do not allow.
> For an immutable file the same works through a file descriptor that was
> opened for writing before the flag was set, although f2fs_write_checks()
> refuses writes through it.
> 
> Return -EPERM if either file is immutable or append-only.
> 
> Fixes: 4dd6f977fc77 ("f2fs: support an ioctl to move a range of data blocks")
> Cc: stable@kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

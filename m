Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED806606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gANU0a/6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jG9D09zh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=I06GbhnX;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBXdxIdE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A1GnXXvzM8hqV5uKDlFEHvlczv/p5ZnmRcnSmkrYoCE=; b=gANU0a/6NB0Rgx
	4lnaaFqOCJ0PIIwwbxXB4UdgIPtxoSqBlWcVY6Uk679Q7fwoE0kfQRd4hn0bN0cJkEXSP0xAysBX7
	4PQAr8FLUMxDMq/V7bpRyIpVic+FOQz59sT9bO4eyWkP5sPo5hPggXhX9wM9OymDj5Wfx7S0V+2ll
	y8g=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xbGhT-000000005AQ-2nAm;
	Wed, 09 Dec 2026 12:23:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xbGhS-000000005AJ-1fLu
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:23:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=30qg4FKt4KROlEo77Xet05nO7uqD0GgTXj00gufTc2w=; b=jG9D09zh0uzpIzQoNqRNnqoTB1
 9blmOUZJzEn7gM1p7mjTSopm+d1JJhPaB2+Wi3YjyCD5wajgs8zJLJFotreBz4aeBQOCZyJO90YrD
 6uSPQM2WXV824wFp0dRqhssdLR6Z86hPgMnhb9YRlUtYkcrkLId86japXE2ZFdTuQtkA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=30qg4FKt4KROlEo77Xet05nO7uqD0GgTXj00gufTc2w=; b=I06GbhnXkqx47TwVzo5KuBG6cH
 5K/TM/m7yyjxwK6aX6Jpk2dV3COX9lprlz0V0ujTx9L0xeXYMAq9maA7Eq19SvkohQI3UXLkD98OU
 8JEf7Z055Jf9i5gfb8SXf8RYQRWbYMCotZ6UPD/QJT8KktqJEp3yLKuCw+2L4gzDODlQ=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xbGhR-000000000kp-3xrO
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 09 Dec 2026 12:23:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4DF7561FB3;
 Wed,  9 Dec 2026 12:23:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27381F00936;
 Wed,  9 Dec 2026 12:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796818984;
 bh=30qg4FKt4KROlEo77Xet05nO7uqD0GgTXj00gufTc2w=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=XBXdxIdEOAW49LYXwgSRzCbuU/rBRJPymrakyUo0IxbJUHb7QqsBYjSZ3phamaGSa
 AzWk9vWTAb7T7zk+c3PFn6DSUdyRivqBVYpri5K/P6BJZ6Lod/kTnygq4ZsyoeHulA
 GjQQgVJbHCnw8rQIMUz1Padh8ffYgI6bAXSERccb/IQCtxsukub8CAeV1/i9ghxe2/
 ZynxOGBCrVmnzp9AQ+iALO5Yu9yupeO8tq87ox6Jyf/CtNXal/ie1azoHsNUYyfyR9
 JhLVFfecrdsxanC+SK2kJuwpuUC7lIAwuriBdQuI5zR6m7dD1r/DbSNzv/PCfP3hdN
 43TJmBlPEiJqA==
Message-ID: <f5c16dbf-a2bc-4282-b08a-5cd0e4862ea0@kernel.org>
Date: Wed, 9 Dec 2026 20:23:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Hungyu Lin <dennylin0707@gmail.com>, jaegeuk@kernel.org
References: <20261119130814.79404-1-dennylin0707@gmail.com>
Content-Language: en-US
In-Reply-To: <20261119130814.79404-1-dennylin0707@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xbGhR-000000000kp-3xrO
Subject: Re: [f2fs-dev] [PATCH] f2fs: reject immutable and append-only files
 in secure trim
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
Cc: linux-kernel@vger.kernel.org, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/19/26 21:08, Hungyu Lin wrote:
> F2FS_IOC_SEC_TRIM_FILE only checks that the file is open for writing. It
> does not look at the inode flags, so it discards or zeroes the blocks of
> the file even if the file is append-only or immutable.
> 
> An append-only file can be opened for writing with O_APPEND, so a user
> with write permission on such a file can erase the data that is already
> there, which ftruncate() and fallocate() do not allow. For an immutable
> file the same works through a file descriptor that was opened for
> writing before the flag was set, although f2fs_write_checks() refuses
> writes through it.
> 
> Return -EPERM if the file is immutable or append-only.
> 
> Fixes: 9af846486d78 ("f2fs: add F2FS_IOC_SEC_TRIM_FILE ioctl")
> Cc: stable@kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel

Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D624F606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=BSqhL/9k;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h2ixQ1RD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=R2qDN2Nu;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gW/+FJfh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y5xtPAZQGU0ugBaWwDueQSYwS/I7vPMshwRxQRQ7GI8=; b=BSqhL/9k8umNHk
	nk4kCEPP/4SG83AnSUXjPX5TJejcnId/lm9ySstuFlL5hqb3xPJyKHrmdtceV6XIIj7dNoYG1Kg/R
	ndXYhKC9ZkUWphoLcXIled/jWexyBdAVczGKUp7i+HlwkZ5Jsi5ZnXzzdBUaj4KX5uGFT8Ita/eLJ
	a5g=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdKSa-000000001YL-2WXB;
	Tue, 15 Dec 2026 04:48:20 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xdKST-000000001YB-3L6r
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:48:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:To:Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SOd5FNmmaPXJmV393eDvunfZNkubpYjbpB/aWVCRopI=; b=h2ixQ1RDINKiOAKf/1IxH7EIMq
 Pvp+QWozDgYyjPGtTAqcc/5OCzBeaRH0yR566QZhQEz6D6XS8jC7GTCwTSxBatpDPo9OyQKX/l27I
 oyfl48LzoXF/cm9BHpmvz91/Q0eWYCjl54Ll/j/MVsJyZxbaPz6GiElZqXz6jsBObzGE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:To:
 Subject:Cc:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=SOd5FNmmaPXJmV393eDvunfZNkubpYjbpB/aWVCRopI=; b=R2qDN2Nu0PMSvE6tJb8AHPo6aS
 VFFsqqx21NTXBlGLjYGl4XgJq4TFRPSx3L3awyAG48aaBvkwIkLsTZnXppN/bL6tyAIHarwuF9E0R
 RURNICG3WDHXTj4WMzSGivg1Kq6cEPhbUipT5JQQqnfyZ3tD3BDIoflTn2R1+XC6Xo8s=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xdKSS-000000005xq-1u70
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 04:48:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C9B8060D6E;
 Tue, 15 Dec 2026 04:48:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8DD1F00936;
 Tue, 15 Dec 2026 04:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797310086;
 bh=SOd5FNmmaPXJmV393eDvunfZNkubpYjbpB/aWVCRopI=;
 h=Date:Cc:Subject:To:References:From:In-Reply-To;
 b=gW/+FJfhR5VJsbfKT/+2HOjf8gnPt4GRB3RVQutk2hCUIGRCyYR//oeKEzayAJHF9
 /7POM/CKRHDSyUiqae+BvdJPwhgBDnL8cQhNdnNTlPVFvPaP2T+l/QEdMHApMsHRD7
 +zJjziecqVumisl6XnlT71+9XrkQlIzKvEmCDGlX2L+js/kpd2A7yGIQE2Xocq44nO
 15vksx+At5qYI29ozeQ0j1XNbnC7hB8euqd///S45u8AS4ht6rJJp68ZnqIJUrNBkB
 2MnicDG2Zd4olY+XNvaY2HyuI5CYVaXwyrUMeVQbPB7ieAS3c/RJJ3OtL5Q0aF+UI7
 BYmbKRFkxDbEA==
Message-ID: <fa5535fb-5596-49f6-83f1-8cb32d192efe@kernel.org>
Date: Tue, 15 Dec 2026 12:48:03 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Zhan Xusheng <zhanxusheng1024@gmail.com>, jaegeuk@kernel.org
References: <20261209020959.752505-1-zhanxusheng1024@gmail.com>
Content-Language: en-US
In-Reply-To: <20261209020959.752505-1-zhanxusheng1024@gmail.com>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdKSS-000000005xq-1u70
Subject: Re: [f2fs-dev] [PATCH] f2fs: don't WARN on a dentry of a missing
 inode in roll-forward recovery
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
Cc: zhanxusheng@xiaomi.com, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Guikun Yang <yangguikun19@qq.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 10:09, Zhan Xusheng wrote:
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
> 
> When roll-forward recovery puts back the name of an fsynced inode,
> recover_dentry() looks the name up in the parent directory and, if
> another inode has it, loads that inode to unlink it.  If that inode
> fails to load, for example because its NAT entry is missing on a
> corrupted image, the WARN_ON(1) fires at mount, which panics a machine
> booted with panic_on_warn.  The error is already returned and recovery
> fails.
> 
> To reproduce, create a file, sync, remove it, create and fsync another
> file with the same name, crash, and clear the block address of the old
> inode in the NAT journal of the checkpoint pack.  The next mount gives:
> 
>   WARNING: fs/f2fs/recovery.c:231 at f2fs_recover_fsync_data
> 
> Print a warning instead.
> 
> Reported-by: Guikun Yang <yangguikun19@qq.com>
> Closes: https://lore.kernel.org/all/tencent_BB8EEFED1178A776D3B5A8151FED28F55407@qq.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
